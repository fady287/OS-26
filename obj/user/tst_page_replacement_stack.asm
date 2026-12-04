
obj/user/tst_page_replacement_stack:     file format elf32-i386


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
  800031:	e8 fd 00 00 00       	call   800133 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
/************************************************************/

#include <inc/lib.h>

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	53                   	push   %ebx
  80003c:	81 ec 14 a0 00 00    	sub    $0xa014,%esp
	int8 arr[PAGE_SIZE*10];

	uint32 kilo = 1024;
  800042:	c7 45 f0 00 04 00 00 	movl   $0x400,-0x10(%ebp)

//	cprintf("envID = %d\n",envID);

	int freePages = sys_calculate_free_frames();
  800049:	e8 34 16 00 00       	call   801682 <sys_calculate_free_frames>
  80004e:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages();
  800051:	e8 77 16 00 00       	call   8016cd <sys_pf_calculate_allocated_pages>
  800056:	89 45 e8             	mov    %eax,-0x18(%ebp)

	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  800059:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800060:	eb 15                	jmp    800077 <_main+0x3f>
		arr[i] = -1 ;
  800062:	8d 95 e8 5f ff ff    	lea    -0xa018(%ebp),%edx
  800068:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80006b:	01 d0                	add    %edx,%eax
  80006d:	c6 00 ff             	movb   $0xff,(%eax)

	int freePages = sys_calculate_free_frames();
	int usedDiskPages = sys_pf_calculate_allocated_pages();

	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  800070:	81 45 f4 00 08 00 00 	addl   $0x800,-0xc(%ebp)
  800077:	81 7d f4 ff 9f 00 00 	cmpl   $0x9fff,-0xc(%ebp)
  80007e:	7e e2                	jle    800062 <_main+0x2a>
		arr[i] = -1 ;


	cprintf_colored(TEXT_cyan, "%~\nchecking REPLACEMENT fault handling of STACK pages... \n");
  800080:	83 ec 08             	sub    $0x8,%esp
  800083:	68 40 1d 80 00       	push   $0x801d40
  800088:	6a 03                	push   $0x3
  80008a:	e8 1c 06 00 00       	call   8006ab <cprintf_colored>
  80008f:	83 c4 10             	add    $0x10,%esp
	{
		for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  800092:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800099:	eb 2c                	jmp    8000c7 <_main+0x8f>
			if( arr[i] != -1) panic("modified stack page(s) not restored correctly");
  80009b:	8d 95 e8 5f ff ff    	lea    -0xa018(%ebp),%edx
  8000a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000a4:	01 d0                	add    %edx,%eax
  8000a6:	8a 00                	mov    (%eax),%al
  8000a8:	3c ff                	cmp    $0xff,%al
  8000aa:	74 14                	je     8000c0 <_main+0x88>
  8000ac:	83 ec 04             	sub    $0x4,%esp
  8000af:	68 7c 1d 80 00       	push   $0x801d7c
  8000b4:	6a 1a                	push   $0x1a
  8000b6:	68 ac 1d 80 00       	push   $0x801dac
  8000bb:	e8 f0 02 00 00       	call   8003b0 <_panic>
		arr[i] = -1 ;


	cprintf_colored(TEXT_cyan, "%~\nchecking REPLACEMENT fault handling of STACK pages... \n");
	{
		for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8000c0:	81 45 f4 00 08 00 00 	addl   $0x800,-0xc(%ebp)
  8000c7:	81 7d f4 ff 9f 00 00 	cmpl   $0x9fff,-0xc(%ebp)
  8000ce:	7e cb                	jle    80009b <_main+0x63>
			if( arr[i] != -1) panic("modified stack page(s) not restored correctly");

		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  10) panic("Unexpected extra/less pages have been added to page file");
  8000d0:	e8 f8 15 00 00       	call   8016cd <sys_pf_calculate_allocated_pages>
  8000d5:	2b 45 e8             	sub    -0x18(%ebp),%eax
  8000d8:	83 f8 0a             	cmp    $0xa,%eax
  8000db:	74 14                	je     8000f1 <_main+0xb9>
  8000dd:	83 ec 04             	sub    $0x4,%esp
  8000e0:	68 d0 1d 80 00       	push   $0x801dd0
  8000e5:	6a 1c                	push   $0x1c
  8000e7:	68 ac 1d 80 00       	push   $0x801dac
  8000ec:	e8 bf 02 00 00       	call   8003b0 <_panic>

		if( (freePages - (sys_calculate_free_frames() + sys_calculate_modified_frames())) != 0 ) panic("Extra memory are wrongly allocated... It's REplacement: expected that no extra frames are allocated");
  8000f1:	e8 8c 15 00 00       	call   801682 <sys_calculate_free_frames>
  8000f6:	89 c3                	mov    %eax,%ebx
  8000f8:	e8 9e 15 00 00       	call   80169b <sys_calculate_modified_frames>
  8000fd:	8d 14 03             	lea    (%ebx,%eax,1),%edx
  800100:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800103:	39 c2                	cmp    %eax,%edx
  800105:	74 14                	je     80011b <_main+0xe3>
  800107:	83 ec 04             	sub    $0x4,%esp
  80010a:	68 0c 1e 80 00       	push   $0x801e0c
  80010f:	6a 1e                	push   $0x1e
  800111:	68 ac 1d 80 00       	push   $0x801dac
  800116:	e8 95 02 00 00       	call   8003b0 <_panic>
	}//consider tables of PF, disk pages

	cprintf_colored(TEXT_light_green, "%~\nCongratulations: stack pages created, modified and read is completed successfully\n\n");
  80011b:	83 ec 08             	sub    $0x8,%esp
  80011e:	68 70 1e 80 00       	push   $0x801e70
  800123:	6a 0a                	push   $0xa
  800125:	e8 81 05 00 00       	call   8006ab <cprintf_colored>
  80012a:	83 c4 10             	add    $0x10,%esp


	return;
  80012d:	90                   	nop
}
  80012e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800131:	c9                   	leave  
  800132:	c3                   	ret    

00800133 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800133:	55                   	push   %ebp
  800134:	89 e5                	mov    %esp,%ebp
  800136:	57                   	push   %edi
  800137:	56                   	push   %esi
  800138:	53                   	push   %ebx
  800139:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80013f:	e8 06 17 00 00       	call   80184a <sys_getenvindex>
  800144:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800147:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80014a:	89 d0                	mov    %edx,%eax
  80014c:	c1 e0 03             	shl    $0x3,%eax
  80014f:	01 d0                	add    %edx,%eax
  800151:	c1 e0 07             	shl    $0x7,%eax
  800154:	01 d0                	add    %edx,%eax
  800156:	c1 e0 02             	shl    $0x2,%eax
  800159:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80015e:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800163:	a1 20 30 80 00       	mov    0x803020,%eax
  800168:	8a 40 18             	mov    0x18(%eax),%al
  80016b:	84 c0                	test   %al,%al
  80016d:	74 0d                	je     80017c <libmain+0x49>
		binaryname = myEnv->prog_name;
  80016f:	a1 20 30 80 00       	mov    0x803020,%eax
  800174:	83 c0 18             	add    $0x18,%eax
  800177:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80017c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800180:	7e 0a                	jle    80018c <libmain+0x59>
		binaryname = argv[0];
  800182:	8b 45 0c             	mov    0xc(%ebp),%eax
  800185:	8b 00                	mov    (%eax),%eax
  800187:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  80018c:	83 ec 08             	sub    $0x8,%esp
  80018f:	ff 75 0c             	pushl  0xc(%ebp)
  800192:	ff 75 08             	pushl  0x8(%ebp)
  800195:	e8 9e fe ff ff       	call   800038 <_main>
  80019a:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80019d:	a1 00 30 80 00       	mov    0x803000,%eax
  8001a2:	85 c0                	test   %eax,%eax
  8001a4:	0f 84 d4 01 00 00    	je     80037e <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001aa:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001b0:	bb 43 20 80 00       	mov    $0x802043,%ebx
  8001b5:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001ba:	89 c7                	mov    %eax,%edi
  8001bc:	89 de                	mov    %ebx,%esi
  8001be:	89 d1                	mov    %edx,%ecx
  8001c0:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001c2:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8001c8:	b9 56 00 00 00       	mov    $0x56,%ecx
  8001cd:	b0 00                	mov    $0x0,%al
  8001cf:	89 d7                	mov    %edx,%edi
  8001d1:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8001d3:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8001da:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8001dd:	83 ec 08             	sub    $0x8,%esp
  8001e0:	50                   	push   %eax
  8001e1:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001e7:	50                   	push   %eax
  8001e8:	e8 5d 18 00 00       	call   801a4a <sys_utilities>
  8001ed:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001f0:	e8 dd 13 00 00       	call   8015d2 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001f5:	83 ec 0c             	sub    $0xc,%esp
  8001f8:	68 e0 1e 80 00       	push   $0x801ee0
  8001fd:	e8 7c 04 00 00       	call   80067e <cprintf>
  800202:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800205:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800208:	85 c0                	test   %eax,%eax
  80020a:	74 58                	je     800264 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80020c:	e8 57 18 00 00       	call   801a68 <sys_get_optimal_num_faults>
  800211:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800214:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80021a:	bb a7 20 80 00       	mov    $0x8020a7,%ebx
  80021f:	ba 11 00 00 00       	mov    $0x11,%edx
  800224:	89 c7                	mov    %eax,%edi
  800226:	89 de                	mov    %ebx,%esi
  800228:	89 d1                	mov    %edx,%ecx
  80022a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80022c:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80022f:	b9 53 00 00 00       	mov    $0x53,%ecx
  800234:	b0 00                	mov    $0x0,%al
  800236:	89 d7                	mov    %edx,%edi
  800238:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80023a:	83 ec 08             	sub    $0x8,%esp
  80023d:	ff 75 dc             	pushl  -0x24(%ebp)
  800240:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800246:	50                   	push   %eax
  800247:	e8 fe 17 00 00       	call   801a4a <sys_utilities>
  80024c:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80024f:	83 ec 08             	sub    $0x8,%esp
  800252:	ff 75 dc             	pushl  -0x24(%ebp)
  800255:	68 08 1f 80 00       	push   $0x801f08
  80025a:	e8 1f 04 00 00       	call   80067e <cprintf>
  80025f:	83 c4 10             	add    $0x10,%esp
  800262:	eb 59                	jmp    8002bd <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800264:	a1 20 30 80 00       	mov    0x803020,%eax
  800269:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80026f:	a1 20 30 80 00       	mov    0x803020,%eax
  800274:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80027a:	83 ec 04             	sub    $0x4,%esp
  80027d:	52                   	push   %edx
  80027e:	50                   	push   %eax
  80027f:	68 2c 1f 80 00       	push   $0x801f2c
  800284:	e8 f5 03 00 00       	call   80067e <cprintf>
  800289:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80028c:	a1 20 30 80 00       	mov    0x803020,%eax
  800291:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800297:	a1 20 30 80 00       	mov    0x803020,%eax
  80029c:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8002a2:	a1 20 30 80 00       	mov    0x803020,%eax
  8002a7:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002ad:	51                   	push   %ecx
  8002ae:	52                   	push   %edx
  8002af:	50                   	push   %eax
  8002b0:	68 58 1f 80 00       	push   $0x801f58
  8002b5:	e8 c4 03 00 00       	call   80067e <cprintf>
  8002ba:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002bd:	a1 20 30 80 00       	mov    0x803020,%eax
  8002c2:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8002c8:	83 ec 08             	sub    $0x8,%esp
  8002cb:	50                   	push   %eax
  8002cc:	68 b5 1f 80 00       	push   $0x801fb5
  8002d1:	e8 a8 03 00 00       	call   80067e <cprintf>
  8002d6:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8002d9:	83 ec 0c             	sub    $0xc,%esp
  8002dc:	68 ce 1f 80 00       	push   $0x801fce
  8002e1:	e8 98 03 00 00       	call   80067e <cprintf>
  8002e6:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002e9:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002f0:	eb 29                	jmp    80031b <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002f2:	a1 20 30 80 00       	mov    0x803020,%eax
  8002f7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002fa:	81 c2 74 04 00 00    	add    $0x474,%edx
  800300:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800304:	83 ec 04             	sub    $0x4,%esp
  800307:	50                   	push   %eax
  800308:	ff 75 e4             	pushl  -0x1c(%ebp)
  80030b:	68 ea 1f 80 00       	push   $0x801fea
  800310:	e8 69 03 00 00       	call   80067e <cprintf>
  800315:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800318:	ff 45 e4             	incl   -0x1c(%ebp)
  80031b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80031f:	7e d1                	jle    8002f2 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800321:	83 ec 0c             	sub    $0xc,%esp
  800324:	68 f9 1f 80 00       	push   $0x801ff9
  800329:	e8 50 03 00 00       	call   80067e <cprintf>
  80032e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800331:	a1 20 30 80 00       	mov    0x803020,%eax
  800336:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80033c:	83 ec 08             	sub    $0x8,%esp
  80033f:	50                   	push   %eax
  800340:	68 00 20 80 00       	push   $0x802000
  800345:	e8 34 03 00 00       	call   80067e <cprintf>
  80034a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80034d:	a1 20 30 80 00       	mov    0x803020,%eax
  800352:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800358:	83 ec 08             	sub    $0x8,%esp
  80035b:	50                   	push   %eax
  80035c:	68 20 20 80 00       	push   $0x802020
  800361:	e8 18 03 00 00       	call   80067e <cprintf>
  800366:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800369:	83 ec 0c             	sub    $0xc,%esp
  80036c:	68 e0 1e 80 00       	push   $0x801ee0
  800371:	e8 08 03 00 00       	call   80067e <cprintf>
  800376:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800379:	e8 6e 12 00 00       	call   8015ec <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80037e:	e8 1f 00 00 00       	call   8003a2 <exit>
}
  800383:	90                   	nop
  800384:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800387:	5b                   	pop    %ebx
  800388:	5e                   	pop    %esi
  800389:	5f                   	pop    %edi
  80038a:	5d                   	pop    %ebp
  80038b:	c3                   	ret    

0080038c <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80038c:	55                   	push   %ebp
  80038d:	89 e5                	mov    %esp,%ebp
  80038f:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800392:	83 ec 0c             	sub    $0xc,%esp
  800395:	6a 00                	push   $0x0
  800397:	e8 7a 14 00 00       	call   801816 <sys_destroy_env>
  80039c:	83 c4 10             	add    $0x10,%esp
}
  80039f:	90                   	nop
  8003a0:	c9                   	leave  
  8003a1:	c3                   	ret    

008003a2 <exit>:

void
exit(void)
{
  8003a2:	55                   	push   %ebp
  8003a3:	89 e5                	mov    %esp,%ebp
  8003a5:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003a8:	e8 cf 14 00 00       	call   80187c <sys_exit_env>
}
  8003ad:	90                   	nop
  8003ae:	c9                   	leave  
  8003af:	c3                   	ret    

008003b0 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003b0:	55                   	push   %ebp
  8003b1:	89 e5                	mov    %esp,%ebp
  8003b3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003b6:	8d 45 10             	lea    0x10(%ebp),%eax
  8003b9:	83 c0 04             	add    $0x4,%eax
  8003bc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003bf:	a1 28 31 80 00       	mov    0x803128,%eax
  8003c4:	85 c0                	test   %eax,%eax
  8003c6:	74 16                	je     8003de <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003c8:	a1 28 31 80 00       	mov    0x803128,%eax
  8003cd:	83 ec 08             	sub    $0x8,%esp
  8003d0:	50                   	push   %eax
  8003d1:	68 0c 21 80 00       	push   $0x80210c
  8003d6:	e8 a3 02 00 00       	call   80067e <cprintf>
  8003db:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8003de:	a1 04 30 80 00       	mov    0x803004,%eax
  8003e3:	83 ec 0c             	sub    $0xc,%esp
  8003e6:	ff 75 0c             	pushl  0xc(%ebp)
  8003e9:	ff 75 08             	pushl  0x8(%ebp)
  8003ec:	50                   	push   %eax
  8003ed:	68 14 21 80 00       	push   $0x802114
  8003f2:	6a 74                	push   $0x74
  8003f4:	e8 b2 02 00 00       	call   8006ab <cprintf_colored>
  8003f9:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8003fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8003ff:	83 ec 08             	sub    $0x8,%esp
  800402:	ff 75 f4             	pushl  -0xc(%ebp)
  800405:	50                   	push   %eax
  800406:	e8 04 02 00 00       	call   80060f <vcprintf>
  80040b:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80040e:	83 ec 08             	sub    $0x8,%esp
  800411:	6a 00                	push   $0x0
  800413:	68 3c 21 80 00       	push   $0x80213c
  800418:	e8 f2 01 00 00       	call   80060f <vcprintf>
  80041d:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800420:	e8 7d ff ff ff       	call   8003a2 <exit>

	// should not return here
	while (1) ;
  800425:	eb fe                	jmp    800425 <_panic+0x75>

00800427 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800427:	55                   	push   %ebp
  800428:	89 e5                	mov    %esp,%ebp
  80042a:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80042d:	a1 20 30 80 00       	mov    0x803020,%eax
  800432:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800438:	8b 45 0c             	mov    0xc(%ebp),%eax
  80043b:	39 c2                	cmp    %eax,%edx
  80043d:	74 14                	je     800453 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80043f:	83 ec 04             	sub    $0x4,%esp
  800442:	68 40 21 80 00       	push   $0x802140
  800447:	6a 26                	push   $0x26
  800449:	68 8c 21 80 00       	push   $0x80218c
  80044e:	e8 5d ff ff ff       	call   8003b0 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800453:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80045a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800461:	e9 c5 00 00 00       	jmp    80052b <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800466:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800469:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800470:	8b 45 08             	mov    0x8(%ebp),%eax
  800473:	01 d0                	add    %edx,%eax
  800475:	8b 00                	mov    (%eax),%eax
  800477:	85 c0                	test   %eax,%eax
  800479:	75 08                	jne    800483 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80047b:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80047e:	e9 a5 00 00 00       	jmp    800528 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800483:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80048a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800491:	eb 69                	jmp    8004fc <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800493:	a1 20 30 80 00       	mov    0x803020,%eax
  800498:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80049e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004a1:	89 d0                	mov    %edx,%eax
  8004a3:	01 c0                	add    %eax,%eax
  8004a5:	01 d0                	add    %edx,%eax
  8004a7:	c1 e0 03             	shl    $0x3,%eax
  8004aa:	01 c8                	add    %ecx,%eax
  8004ac:	8a 40 04             	mov    0x4(%eax),%al
  8004af:	84 c0                	test   %al,%al
  8004b1:	75 46                	jne    8004f9 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004b3:	a1 20 30 80 00       	mov    0x803020,%eax
  8004b8:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004be:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004c1:	89 d0                	mov    %edx,%eax
  8004c3:	01 c0                	add    %eax,%eax
  8004c5:	01 d0                	add    %edx,%eax
  8004c7:	c1 e0 03             	shl    $0x3,%eax
  8004ca:	01 c8                	add    %ecx,%eax
  8004cc:	8b 00                	mov    (%eax),%eax
  8004ce:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004d1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004d4:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8004d9:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8004db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004de:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8004e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8004e8:	01 c8                	add    %ecx,%eax
  8004ea:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004ec:	39 c2                	cmp    %eax,%edx
  8004ee:	75 09                	jne    8004f9 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8004f0:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8004f7:	eb 15                	jmp    80050e <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004f9:	ff 45 e8             	incl   -0x18(%ebp)
  8004fc:	a1 20 30 80 00       	mov    0x803020,%eax
  800501:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800507:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80050a:	39 c2                	cmp    %eax,%edx
  80050c:	77 85                	ja     800493 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80050e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800512:	75 14                	jne    800528 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800514:	83 ec 04             	sub    $0x4,%esp
  800517:	68 98 21 80 00       	push   $0x802198
  80051c:	6a 3a                	push   $0x3a
  80051e:	68 8c 21 80 00       	push   $0x80218c
  800523:	e8 88 fe ff ff       	call   8003b0 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800528:	ff 45 f0             	incl   -0x10(%ebp)
  80052b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80052e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800531:	0f 8c 2f ff ff ff    	jl     800466 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800537:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80053e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800545:	eb 26                	jmp    80056d <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800547:	a1 20 30 80 00       	mov    0x803020,%eax
  80054c:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800552:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800555:	89 d0                	mov    %edx,%eax
  800557:	01 c0                	add    %eax,%eax
  800559:	01 d0                	add    %edx,%eax
  80055b:	c1 e0 03             	shl    $0x3,%eax
  80055e:	01 c8                	add    %ecx,%eax
  800560:	8a 40 04             	mov    0x4(%eax),%al
  800563:	3c 01                	cmp    $0x1,%al
  800565:	75 03                	jne    80056a <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800567:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80056a:	ff 45 e0             	incl   -0x20(%ebp)
  80056d:	a1 20 30 80 00       	mov    0x803020,%eax
  800572:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800578:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80057b:	39 c2                	cmp    %eax,%edx
  80057d:	77 c8                	ja     800547 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80057f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800582:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800585:	74 14                	je     80059b <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800587:	83 ec 04             	sub    $0x4,%esp
  80058a:	68 ec 21 80 00       	push   $0x8021ec
  80058f:	6a 44                	push   $0x44
  800591:	68 8c 21 80 00       	push   $0x80218c
  800596:	e8 15 fe ff ff       	call   8003b0 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80059b:	90                   	nop
  80059c:	c9                   	leave  
  80059d:	c3                   	ret    

0080059e <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80059e:	55                   	push   %ebp
  80059f:	89 e5                	mov    %esp,%ebp
  8005a1:	53                   	push   %ebx
  8005a2:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005a8:	8b 00                	mov    (%eax),%eax
  8005aa:	8d 48 01             	lea    0x1(%eax),%ecx
  8005ad:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005b0:	89 0a                	mov    %ecx,(%edx)
  8005b2:	8b 55 08             	mov    0x8(%ebp),%edx
  8005b5:	88 d1                	mov    %dl,%cl
  8005b7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005ba:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005c1:	8b 00                	mov    (%eax),%eax
  8005c3:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005c8:	75 30                	jne    8005fa <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005ca:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8005d0:	a0 40 30 80 00       	mov    0x803040,%al
  8005d5:	0f b6 c0             	movzbl %al,%eax
  8005d8:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005db:	8b 09                	mov    (%ecx),%ecx
  8005dd:	89 cb                	mov    %ecx,%ebx
  8005df:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005e2:	83 c1 08             	add    $0x8,%ecx
  8005e5:	52                   	push   %edx
  8005e6:	50                   	push   %eax
  8005e7:	53                   	push   %ebx
  8005e8:	51                   	push   %ecx
  8005e9:	e8 a0 0f 00 00       	call   80158e <sys_cputs>
  8005ee:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005f4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005fd:	8b 40 04             	mov    0x4(%eax),%eax
  800600:	8d 50 01             	lea    0x1(%eax),%edx
  800603:	8b 45 0c             	mov    0xc(%ebp),%eax
  800606:	89 50 04             	mov    %edx,0x4(%eax)
}
  800609:	90                   	nop
  80060a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80060d:	c9                   	leave  
  80060e:	c3                   	ret    

0080060f <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80060f:	55                   	push   %ebp
  800610:	89 e5                	mov    %esp,%ebp
  800612:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800618:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80061f:	00 00 00 
	b.cnt = 0;
  800622:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800629:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80062c:	ff 75 0c             	pushl  0xc(%ebp)
  80062f:	ff 75 08             	pushl  0x8(%ebp)
  800632:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800638:	50                   	push   %eax
  800639:	68 9e 05 80 00       	push   $0x80059e
  80063e:	e8 5a 02 00 00       	call   80089d <vprintfmt>
  800643:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800646:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80064c:	a0 40 30 80 00       	mov    0x803040,%al
  800651:	0f b6 c0             	movzbl %al,%eax
  800654:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80065a:	52                   	push   %edx
  80065b:	50                   	push   %eax
  80065c:	51                   	push   %ecx
  80065d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800663:	83 c0 08             	add    $0x8,%eax
  800666:	50                   	push   %eax
  800667:	e8 22 0f 00 00       	call   80158e <sys_cputs>
  80066c:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80066f:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800676:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80067c:	c9                   	leave  
  80067d:	c3                   	ret    

0080067e <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80067e:	55                   	push   %ebp
  80067f:	89 e5                	mov    %esp,%ebp
  800681:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800684:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80068b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80068e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800691:	8b 45 08             	mov    0x8(%ebp),%eax
  800694:	83 ec 08             	sub    $0x8,%esp
  800697:	ff 75 f4             	pushl  -0xc(%ebp)
  80069a:	50                   	push   %eax
  80069b:	e8 6f ff ff ff       	call   80060f <vcprintf>
  8006a0:	83 c4 10             	add    $0x10,%esp
  8006a3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006a9:	c9                   	leave  
  8006aa:	c3                   	ret    

008006ab <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006ab:	55                   	push   %ebp
  8006ac:	89 e5                	mov    %esp,%ebp
  8006ae:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006b1:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006bb:	c1 e0 08             	shl    $0x8,%eax
  8006be:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  8006c3:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006c6:	83 c0 04             	add    $0x4,%eax
  8006c9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006cf:	83 ec 08             	sub    $0x8,%esp
  8006d2:	ff 75 f4             	pushl  -0xc(%ebp)
  8006d5:	50                   	push   %eax
  8006d6:	e8 34 ff ff ff       	call   80060f <vcprintf>
  8006db:	83 c4 10             	add    $0x10,%esp
  8006de:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006e1:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  8006e8:	07 00 00 

	return cnt;
  8006eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006ee:	c9                   	leave  
  8006ef:	c3                   	ret    

008006f0 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006f0:	55                   	push   %ebp
  8006f1:	89 e5                	mov    %esp,%ebp
  8006f3:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8006f6:	e8 d7 0e 00 00       	call   8015d2 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006fb:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800701:	8b 45 08             	mov    0x8(%ebp),%eax
  800704:	83 ec 08             	sub    $0x8,%esp
  800707:	ff 75 f4             	pushl  -0xc(%ebp)
  80070a:	50                   	push   %eax
  80070b:	e8 ff fe ff ff       	call   80060f <vcprintf>
  800710:	83 c4 10             	add    $0x10,%esp
  800713:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800716:	e8 d1 0e 00 00       	call   8015ec <sys_unlock_cons>
	return cnt;
  80071b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80071e:	c9                   	leave  
  80071f:	c3                   	ret    

00800720 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800720:	55                   	push   %ebp
  800721:	89 e5                	mov    %esp,%ebp
  800723:	53                   	push   %ebx
  800724:	83 ec 14             	sub    $0x14,%esp
  800727:	8b 45 10             	mov    0x10(%ebp),%eax
  80072a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80072d:	8b 45 14             	mov    0x14(%ebp),%eax
  800730:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800733:	8b 45 18             	mov    0x18(%ebp),%eax
  800736:	ba 00 00 00 00       	mov    $0x0,%edx
  80073b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80073e:	77 55                	ja     800795 <printnum+0x75>
  800740:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800743:	72 05                	jb     80074a <printnum+0x2a>
  800745:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800748:	77 4b                	ja     800795 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80074a:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80074d:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800750:	8b 45 18             	mov    0x18(%ebp),%eax
  800753:	ba 00 00 00 00       	mov    $0x0,%edx
  800758:	52                   	push   %edx
  800759:	50                   	push   %eax
  80075a:	ff 75 f4             	pushl  -0xc(%ebp)
  80075d:	ff 75 f0             	pushl  -0x10(%ebp)
  800760:	e8 73 13 00 00       	call   801ad8 <__udivdi3>
  800765:	83 c4 10             	add    $0x10,%esp
  800768:	83 ec 04             	sub    $0x4,%esp
  80076b:	ff 75 20             	pushl  0x20(%ebp)
  80076e:	53                   	push   %ebx
  80076f:	ff 75 18             	pushl  0x18(%ebp)
  800772:	52                   	push   %edx
  800773:	50                   	push   %eax
  800774:	ff 75 0c             	pushl  0xc(%ebp)
  800777:	ff 75 08             	pushl  0x8(%ebp)
  80077a:	e8 a1 ff ff ff       	call   800720 <printnum>
  80077f:	83 c4 20             	add    $0x20,%esp
  800782:	eb 1a                	jmp    80079e <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800784:	83 ec 08             	sub    $0x8,%esp
  800787:	ff 75 0c             	pushl  0xc(%ebp)
  80078a:	ff 75 20             	pushl  0x20(%ebp)
  80078d:	8b 45 08             	mov    0x8(%ebp),%eax
  800790:	ff d0                	call   *%eax
  800792:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800795:	ff 4d 1c             	decl   0x1c(%ebp)
  800798:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80079c:	7f e6                	jg     800784 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80079e:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007a1:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007a9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007ac:	53                   	push   %ebx
  8007ad:	51                   	push   %ecx
  8007ae:	52                   	push   %edx
  8007af:	50                   	push   %eax
  8007b0:	e8 33 14 00 00       	call   801be8 <__umoddi3>
  8007b5:	83 c4 10             	add    $0x10,%esp
  8007b8:	05 54 24 80 00       	add    $0x802454,%eax
  8007bd:	8a 00                	mov    (%eax),%al
  8007bf:	0f be c0             	movsbl %al,%eax
  8007c2:	83 ec 08             	sub    $0x8,%esp
  8007c5:	ff 75 0c             	pushl  0xc(%ebp)
  8007c8:	50                   	push   %eax
  8007c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cc:	ff d0                	call   *%eax
  8007ce:	83 c4 10             	add    $0x10,%esp
}
  8007d1:	90                   	nop
  8007d2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007d5:	c9                   	leave  
  8007d6:	c3                   	ret    

008007d7 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007d7:	55                   	push   %ebp
  8007d8:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007da:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007de:	7e 1c                	jle    8007fc <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e3:	8b 00                	mov    (%eax),%eax
  8007e5:	8d 50 08             	lea    0x8(%eax),%edx
  8007e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007eb:	89 10                	mov    %edx,(%eax)
  8007ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f0:	8b 00                	mov    (%eax),%eax
  8007f2:	83 e8 08             	sub    $0x8,%eax
  8007f5:	8b 50 04             	mov    0x4(%eax),%edx
  8007f8:	8b 00                	mov    (%eax),%eax
  8007fa:	eb 40                	jmp    80083c <getuint+0x65>
	else if (lflag)
  8007fc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800800:	74 1e                	je     800820 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800802:	8b 45 08             	mov    0x8(%ebp),%eax
  800805:	8b 00                	mov    (%eax),%eax
  800807:	8d 50 04             	lea    0x4(%eax),%edx
  80080a:	8b 45 08             	mov    0x8(%ebp),%eax
  80080d:	89 10                	mov    %edx,(%eax)
  80080f:	8b 45 08             	mov    0x8(%ebp),%eax
  800812:	8b 00                	mov    (%eax),%eax
  800814:	83 e8 04             	sub    $0x4,%eax
  800817:	8b 00                	mov    (%eax),%eax
  800819:	ba 00 00 00 00       	mov    $0x0,%edx
  80081e:	eb 1c                	jmp    80083c <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800820:	8b 45 08             	mov    0x8(%ebp),%eax
  800823:	8b 00                	mov    (%eax),%eax
  800825:	8d 50 04             	lea    0x4(%eax),%edx
  800828:	8b 45 08             	mov    0x8(%ebp),%eax
  80082b:	89 10                	mov    %edx,(%eax)
  80082d:	8b 45 08             	mov    0x8(%ebp),%eax
  800830:	8b 00                	mov    (%eax),%eax
  800832:	83 e8 04             	sub    $0x4,%eax
  800835:	8b 00                	mov    (%eax),%eax
  800837:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80083c:	5d                   	pop    %ebp
  80083d:	c3                   	ret    

0080083e <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80083e:	55                   	push   %ebp
  80083f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800841:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800845:	7e 1c                	jle    800863 <getint+0x25>
		return va_arg(*ap, long long);
  800847:	8b 45 08             	mov    0x8(%ebp),%eax
  80084a:	8b 00                	mov    (%eax),%eax
  80084c:	8d 50 08             	lea    0x8(%eax),%edx
  80084f:	8b 45 08             	mov    0x8(%ebp),%eax
  800852:	89 10                	mov    %edx,(%eax)
  800854:	8b 45 08             	mov    0x8(%ebp),%eax
  800857:	8b 00                	mov    (%eax),%eax
  800859:	83 e8 08             	sub    $0x8,%eax
  80085c:	8b 50 04             	mov    0x4(%eax),%edx
  80085f:	8b 00                	mov    (%eax),%eax
  800861:	eb 38                	jmp    80089b <getint+0x5d>
	else if (lflag)
  800863:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800867:	74 1a                	je     800883 <getint+0x45>
		return va_arg(*ap, long);
  800869:	8b 45 08             	mov    0x8(%ebp),%eax
  80086c:	8b 00                	mov    (%eax),%eax
  80086e:	8d 50 04             	lea    0x4(%eax),%edx
  800871:	8b 45 08             	mov    0x8(%ebp),%eax
  800874:	89 10                	mov    %edx,(%eax)
  800876:	8b 45 08             	mov    0x8(%ebp),%eax
  800879:	8b 00                	mov    (%eax),%eax
  80087b:	83 e8 04             	sub    $0x4,%eax
  80087e:	8b 00                	mov    (%eax),%eax
  800880:	99                   	cltd   
  800881:	eb 18                	jmp    80089b <getint+0x5d>
	else
		return va_arg(*ap, int);
  800883:	8b 45 08             	mov    0x8(%ebp),%eax
  800886:	8b 00                	mov    (%eax),%eax
  800888:	8d 50 04             	lea    0x4(%eax),%edx
  80088b:	8b 45 08             	mov    0x8(%ebp),%eax
  80088e:	89 10                	mov    %edx,(%eax)
  800890:	8b 45 08             	mov    0x8(%ebp),%eax
  800893:	8b 00                	mov    (%eax),%eax
  800895:	83 e8 04             	sub    $0x4,%eax
  800898:	8b 00                	mov    (%eax),%eax
  80089a:	99                   	cltd   
}
  80089b:	5d                   	pop    %ebp
  80089c:	c3                   	ret    

0080089d <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80089d:	55                   	push   %ebp
  80089e:	89 e5                	mov    %esp,%ebp
  8008a0:	56                   	push   %esi
  8008a1:	53                   	push   %ebx
  8008a2:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008a5:	eb 17                	jmp    8008be <vprintfmt+0x21>
			if (ch == '\0')
  8008a7:	85 db                	test   %ebx,%ebx
  8008a9:	0f 84 c1 03 00 00    	je     800c70 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008af:	83 ec 08             	sub    $0x8,%esp
  8008b2:	ff 75 0c             	pushl  0xc(%ebp)
  8008b5:	53                   	push   %ebx
  8008b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b9:	ff d0                	call   *%eax
  8008bb:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008be:	8b 45 10             	mov    0x10(%ebp),%eax
  8008c1:	8d 50 01             	lea    0x1(%eax),%edx
  8008c4:	89 55 10             	mov    %edx,0x10(%ebp)
  8008c7:	8a 00                	mov    (%eax),%al
  8008c9:	0f b6 d8             	movzbl %al,%ebx
  8008cc:	83 fb 25             	cmp    $0x25,%ebx
  8008cf:	75 d6                	jne    8008a7 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008d1:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008d5:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008dc:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008e3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008ea:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8008f4:	8d 50 01             	lea    0x1(%eax),%edx
  8008f7:	89 55 10             	mov    %edx,0x10(%ebp)
  8008fa:	8a 00                	mov    (%eax),%al
  8008fc:	0f b6 d8             	movzbl %al,%ebx
  8008ff:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800902:	83 f8 5b             	cmp    $0x5b,%eax
  800905:	0f 87 3d 03 00 00    	ja     800c48 <vprintfmt+0x3ab>
  80090b:	8b 04 85 78 24 80 00 	mov    0x802478(,%eax,4),%eax
  800912:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800914:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800918:	eb d7                	jmp    8008f1 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80091a:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80091e:	eb d1                	jmp    8008f1 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800920:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800927:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80092a:	89 d0                	mov    %edx,%eax
  80092c:	c1 e0 02             	shl    $0x2,%eax
  80092f:	01 d0                	add    %edx,%eax
  800931:	01 c0                	add    %eax,%eax
  800933:	01 d8                	add    %ebx,%eax
  800935:	83 e8 30             	sub    $0x30,%eax
  800938:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80093b:	8b 45 10             	mov    0x10(%ebp),%eax
  80093e:	8a 00                	mov    (%eax),%al
  800940:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800943:	83 fb 2f             	cmp    $0x2f,%ebx
  800946:	7e 3e                	jle    800986 <vprintfmt+0xe9>
  800948:	83 fb 39             	cmp    $0x39,%ebx
  80094b:	7f 39                	jg     800986 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80094d:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800950:	eb d5                	jmp    800927 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800952:	8b 45 14             	mov    0x14(%ebp),%eax
  800955:	83 c0 04             	add    $0x4,%eax
  800958:	89 45 14             	mov    %eax,0x14(%ebp)
  80095b:	8b 45 14             	mov    0x14(%ebp),%eax
  80095e:	83 e8 04             	sub    $0x4,%eax
  800961:	8b 00                	mov    (%eax),%eax
  800963:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800966:	eb 1f                	jmp    800987 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800968:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80096c:	79 83                	jns    8008f1 <vprintfmt+0x54>
				width = 0;
  80096e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800975:	e9 77 ff ff ff       	jmp    8008f1 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80097a:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800981:	e9 6b ff ff ff       	jmp    8008f1 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800986:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800987:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80098b:	0f 89 60 ff ff ff    	jns    8008f1 <vprintfmt+0x54>
				width = precision, precision = -1;
  800991:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800994:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800997:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80099e:	e9 4e ff ff ff       	jmp    8008f1 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009a3:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009a6:	e9 46 ff ff ff       	jmp    8008f1 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009ab:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ae:	83 c0 04             	add    $0x4,%eax
  8009b1:	89 45 14             	mov    %eax,0x14(%ebp)
  8009b4:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b7:	83 e8 04             	sub    $0x4,%eax
  8009ba:	8b 00                	mov    (%eax),%eax
  8009bc:	83 ec 08             	sub    $0x8,%esp
  8009bf:	ff 75 0c             	pushl  0xc(%ebp)
  8009c2:	50                   	push   %eax
  8009c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c6:	ff d0                	call   *%eax
  8009c8:	83 c4 10             	add    $0x10,%esp
			break;
  8009cb:	e9 9b 02 00 00       	jmp    800c6b <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d3:	83 c0 04             	add    $0x4,%eax
  8009d6:	89 45 14             	mov    %eax,0x14(%ebp)
  8009d9:	8b 45 14             	mov    0x14(%ebp),%eax
  8009dc:	83 e8 04             	sub    $0x4,%eax
  8009df:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009e1:	85 db                	test   %ebx,%ebx
  8009e3:	79 02                	jns    8009e7 <vprintfmt+0x14a>
				err = -err;
  8009e5:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009e7:	83 fb 64             	cmp    $0x64,%ebx
  8009ea:	7f 0b                	jg     8009f7 <vprintfmt+0x15a>
  8009ec:	8b 34 9d c0 22 80 00 	mov    0x8022c0(,%ebx,4),%esi
  8009f3:	85 f6                	test   %esi,%esi
  8009f5:	75 19                	jne    800a10 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009f7:	53                   	push   %ebx
  8009f8:	68 65 24 80 00       	push   $0x802465
  8009fd:	ff 75 0c             	pushl  0xc(%ebp)
  800a00:	ff 75 08             	pushl  0x8(%ebp)
  800a03:	e8 70 02 00 00       	call   800c78 <printfmt>
  800a08:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a0b:	e9 5b 02 00 00       	jmp    800c6b <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a10:	56                   	push   %esi
  800a11:	68 6e 24 80 00       	push   $0x80246e
  800a16:	ff 75 0c             	pushl  0xc(%ebp)
  800a19:	ff 75 08             	pushl  0x8(%ebp)
  800a1c:	e8 57 02 00 00       	call   800c78 <printfmt>
  800a21:	83 c4 10             	add    $0x10,%esp
			break;
  800a24:	e9 42 02 00 00       	jmp    800c6b <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a29:	8b 45 14             	mov    0x14(%ebp),%eax
  800a2c:	83 c0 04             	add    $0x4,%eax
  800a2f:	89 45 14             	mov    %eax,0x14(%ebp)
  800a32:	8b 45 14             	mov    0x14(%ebp),%eax
  800a35:	83 e8 04             	sub    $0x4,%eax
  800a38:	8b 30                	mov    (%eax),%esi
  800a3a:	85 f6                	test   %esi,%esi
  800a3c:	75 05                	jne    800a43 <vprintfmt+0x1a6>
				p = "(null)";
  800a3e:	be 71 24 80 00       	mov    $0x802471,%esi
			if (width > 0 && padc != '-')
  800a43:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a47:	7e 6d                	jle    800ab6 <vprintfmt+0x219>
  800a49:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a4d:	74 67                	je     800ab6 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a4f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a52:	83 ec 08             	sub    $0x8,%esp
  800a55:	50                   	push   %eax
  800a56:	56                   	push   %esi
  800a57:	e8 1e 03 00 00       	call   800d7a <strnlen>
  800a5c:	83 c4 10             	add    $0x10,%esp
  800a5f:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a62:	eb 16                	jmp    800a7a <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a64:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a68:	83 ec 08             	sub    $0x8,%esp
  800a6b:	ff 75 0c             	pushl  0xc(%ebp)
  800a6e:	50                   	push   %eax
  800a6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a72:	ff d0                	call   *%eax
  800a74:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a77:	ff 4d e4             	decl   -0x1c(%ebp)
  800a7a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a7e:	7f e4                	jg     800a64 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a80:	eb 34                	jmp    800ab6 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a82:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a86:	74 1c                	je     800aa4 <vprintfmt+0x207>
  800a88:	83 fb 1f             	cmp    $0x1f,%ebx
  800a8b:	7e 05                	jle    800a92 <vprintfmt+0x1f5>
  800a8d:	83 fb 7e             	cmp    $0x7e,%ebx
  800a90:	7e 12                	jle    800aa4 <vprintfmt+0x207>
					putch('?', putdat);
  800a92:	83 ec 08             	sub    $0x8,%esp
  800a95:	ff 75 0c             	pushl  0xc(%ebp)
  800a98:	6a 3f                	push   $0x3f
  800a9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9d:	ff d0                	call   *%eax
  800a9f:	83 c4 10             	add    $0x10,%esp
  800aa2:	eb 0f                	jmp    800ab3 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800aa4:	83 ec 08             	sub    $0x8,%esp
  800aa7:	ff 75 0c             	pushl  0xc(%ebp)
  800aaa:	53                   	push   %ebx
  800aab:	8b 45 08             	mov    0x8(%ebp),%eax
  800aae:	ff d0                	call   *%eax
  800ab0:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800ab3:	ff 4d e4             	decl   -0x1c(%ebp)
  800ab6:	89 f0                	mov    %esi,%eax
  800ab8:	8d 70 01             	lea    0x1(%eax),%esi
  800abb:	8a 00                	mov    (%eax),%al
  800abd:	0f be d8             	movsbl %al,%ebx
  800ac0:	85 db                	test   %ebx,%ebx
  800ac2:	74 24                	je     800ae8 <vprintfmt+0x24b>
  800ac4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ac8:	78 b8                	js     800a82 <vprintfmt+0x1e5>
  800aca:	ff 4d e0             	decl   -0x20(%ebp)
  800acd:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ad1:	79 af                	jns    800a82 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ad3:	eb 13                	jmp    800ae8 <vprintfmt+0x24b>
				putch(' ', putdat);
  800ad5:	83 ec 08             	sub    $0x8,%esp
  800ad8:	ff 75 0c             	pushl  0xc(%ebp)
  800adb:	6a 20                	push   $0x20
  800add:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae0:	ff d0                	call   *%eax
  800ae2:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ae5:	ff 4d e4             	decl   -0x1c(%ebp)
  800ae8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aec:	7f e7                	jg     800ad5 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800aee:	e9 78 01 00 00       	jmp    800c6b <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800af3:	83 ec 08             	sub    $0x8,%esp
  800af6:	ff 75 e8             	pushl  -0x18(%ebp)
  800af9:	8d 45 14             	lea    0x14(%ebp),%eax
  800afc:	50                   	push   %eax
  800afd:	e8 3c fd ff ff       	call   80083e <getint>
  800b02:	83 c4 10             	add    $0x10,%esp
  800b05:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b08:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b0b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b0e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b11:	85 d2                	test   %edx,%edx
  800b13:	79 23                	jns    800b38 <vprintfmt+0x29b>
				putch('-', putdat);
  800b15:	83 ec 08             	sub    $0x8,%esp
  800b18:	ff 75 0c             	pushl  0xc(%ebp)
  800b1b:	6a 2d                	push   $0x2d
  800b1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b20:	ff d0                	call   *%eax
  800b22:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b25:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b28:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b2b:	f7 d8                	neg    %eax
  800b2d:	83 d2 00             	adc    $0x0,%edx
  800b30:	f7 da                	neg    %edx
  800b32:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b35:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b38:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b3f:	e9 bc 00 00 00       	jmp    800c00 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b44:	83 ec 08             	sub    $0x8,%esp
  800b47:	ff 75 e8             	pushl  -0x18(%ebp)
  800b4a:	8d 45 14             	lea    0x14(%ebp),%eax
  800b4d:	50                   	push   %eax
  800b4e:	e8 84 fc ff ff       	call   8007d7 <getuint>
  800b53:	83 c4 10             	add    $0x10,%esp
  800b56:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b59:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b5c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b63:	e9 98 00 00 00       	jmp    800c00 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b68:	83 ec 08             	sub    $0x8,%esp
  800b6b:	ff 75 0c             	pushl  0xc(%ebp)
  800b6e:	6a 58                	push   $0x58
  800b70:	8b 45 08             	mov    0x8(%ebp),%eax
  800b73:	ff d0                	call   *%eax
  800b75:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b78:	83 ec 08             	sub    $0x8,%esp
  800b7b:	ff 75 0c             	pushl  0xc(%ebp)
  800b7e:	6a 58                	push   $0x58
  800b80:	8b 45 08             	mov    0x8(%ebp),%eax
  800b83:	ff d0                	call   *%eax
  800b85:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b88:	83 ec 08             	sub    $0x8,%esp
  800b8b:	ff 75 0c             	pushl  0xc(%ebp)
  800b8e:	6a 58                	push   $0x58
  800b90:	8b 45 08             	mov    0x8(%ebp),%eax
  800b93:	ff d0                	call   *%eax
  800b95:	83 c4 10             	add    $0x10,%esp
			break;
  800b98:	e9 ce 00 00 00       	jmp    800c6b <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b9d:	83 ec 08             	sub    $0x8,%esp
  800ba0:	ff 75 0c             	pushl  0xc(%ebp)
  800ba3:	6a 30                	push   $0x30
  800ba5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba8:	ff d0                	call   *%eax
  800baa:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800bad:	83 ec 08             	sub    $0x8,%esp
  800bb0:	ff 75 0c             	pushl  0xc(%ebp)
  800bb3:	6a 78                	push   $0x78
  800bb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb8:	ff d0                	call   *%eax
  800bba:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bbd:	8b 45 14             	mov    0x14(%ebp),%eax
  800bc0:	83 c0 04             	add    $0x4,%eax
  800bc3:	89 45 14             	mov    %eax,0x14(%ebp)
  800bc6:	8b 45 14             	mov    0x14(%ebp),%eax
  800bc9:	83 e8 04             	sub    $0x4,%eax
  800bcc:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bce:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bd1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800bd8:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800bdf:	eb 1f                	jmp    800c00 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800be1:	83 ec 08             	sub    $0x8,%esp
  800be4:	ff 75 e8             	pushl  -0x18(%ebp)
  800be7:	8d 45 14             	lea    0x14(%ebp),%eax
  800bea:	50                   	push   %eax
  800beb:	e8 e7 fb ff ff       	call   8007d7 <getuint>
  800bf0:	83 c4 10             	add    $0x10,%esp
  800bf3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bf6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800bf9:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c00:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c04:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c07:	83 ec 04             	sub    $0x4,%esp
  800c0a:	52                   	push   %edx
  800c0b:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c0e:	50                   	push   %eax
  800c0f:	ff 75 f4             	pushl  -0xc(%ebp)
  800c12:	ff 75 f0             	pushl  -0x10(%ebp)
  800c15:	ff 75 0c             	pushl  0xc(%ebp)
  800c18:	ff 75 08             	pushl  0x8(%ebp)
  800c1b:	e8 00 fb ff ff       	call   800720 <printnum>
  800c20:	83 c4 20             	add    $0x20,%esp
			break;
  800c23:	eb 46                	jmp    800c6b <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c25:	83 ec 08             	sub    $0x8,%esp
  800c28:	ff 75 0c             	pushl  0xc(%ebp)
  800c2b:	53                   	push   %ebx
  800c2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2f:	ff d0                	call   *%eax
  800c31:	83 c4 10             	add    $0x10,%esp
			break;
  800c34:	eb 35                	jmp    800c6b <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c36:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800c3d:	eb 2c                	jmp    800c6b <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c3f:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800c46:	eb 23                	jmp    800c6b <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c48:	83 ec 08             	sub    $0x8,%esp
  800c4b:	ff 75 0c             	pushl  0xc(%ebp)
  800c4e:	6a 25                	push   $0x25
  800c50:	8b 45 08             	mov    0x8(%ebp),%eax
  800c53:	ff d0                	call   *%eax
  800c55:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c58:	ff 4d 10             	decl   0x10(%ebp)
  800c5b:	eb 03                	jmp    800c60 <vprintfmt+0x3c3>
  800c5d:	ff 4d 10             	decl   0x10(%ebp)
  800c60:	8b 45 10             	mov    0x10(%ebp),%eax
  800c63:	48                   	dec    %eax
  800c64:	8a 00                	mov    (%eax),%al
  800c66:	3c 25                	cmp    $0x25,%al
  800c68:	75 f3                	jne    800c5d <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c6a:	90                   	nop
		}
	}
  800c6b:	e9 35 fc ff ff       	jmp    8008a5 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c70:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c71:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c74:	5b                   	pop    %ebx
  800c75:	5e                   	pop    %esi
  800c76:	5d                   	pop    %ebp
  800c77:	c3                   	ret    

00800c78 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c78:	55                   	push   %ebp
  800c79:	89 e5                	mov    %esp,%ebp
  800c7b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c7e:	8d 45 10             	lea    0x10(%ebp),%eax
  800c81:	83 c0 04             	add    $0x4,%eax
  800c84:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c87:	8b 45 10             	mov    0x10(%ebp),%eax
  800c8a:	ff 75 f4             	pushl  -0xc(%ebp)
  800c8d:	50                   	push   %eax
  800c8e:	ff 75 0c             	pushl  0xc(%ebp)
  800c91:	ff 75 08             	pushl  0x8(%ebp)
  800c94:	e8 04 fc ff ff       	call   80089d <vprintfmt>
  800c99:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c9c:	90                   	nop
  800c9d:	c9                   	leave  
  800c9e:	c3                   	ret    

00800c9f <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c9f:	55                   	push   %ebp
  800ca0:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800ca2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca5:	8b 40 08             	mov    0x8(%eax),%eax
  800ca8:	8d 50 01             	lea    0x1(%eax),%edx
  800cab:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cae:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800cb1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb4:	8b 10                	mov    (%eax),%edx
  800cb6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb9:	8b 40 04             	mov    0x4(%eax),%eax
  800cbc:	39 c2                	cmp    %eax,%edx
  800cbe:	73 12                	jae    800cd2 <sprintputch+0x33>
		*b->buf++ = ch;
  800cc0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cc3:	8b 00                	mov    (%eax),%eax
  800cc5:	8d 48 01             	lea    0x1(%eax),%ecx
  800cc8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ccb:	89 0a                	mov    %ecx,(%edx)
  800ccd:	8b 55 08             	mov    0x8(%ebp),%edx
  800cd0:	88 10                	mov    %dl,(%eax)
}
  800cd2:	90                   	nop
  800cd3:	5d                   	pop    %ebp
  800cd4:	c3                   	ret    

00800cd5 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800cd5:	55                   	push   %ebp
  800cd6:	89 e5                	mov    %esp,%ebp
  800cd8:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800cdb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cde:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800ce1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce4:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ce7:	8b 45 08             	mov    0x8(%ebp),%eax
  800cea:	01 d0                	add    %edx,%eax
  800cec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cef:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800cf6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cfa:	74 06                	je     800d02 <vsnprintf+0x2d>
  800cfc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d00:	7f 07                	jg     800d09 <vsnprintf+0x34>
		return -E_INVAL;
  800d02:	b8 03 00 00 00       	mov    $0x3,%eax
  800d07:	eb 20                	jmp    800d29 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d09:	ff 75 14             	pushl  0x14(%ebp)
  800d0c:	ff 75 10             	pushl  0x10(%ebp)
  800d0f:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d12:	50                   	push   %eax
  800d13:	68 9f 0c 80 00       	push   $0x800c9f
  800d18:	e8 80 fb ff ff       	call   80089d <vprintfmt>
  800d1d:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d20:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d23:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d26:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d29:	c9                   	leave  
  800d2a:	c3                   	ret    

00800d2b <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d2b:	55                   	push   %ebp
  800d2c:	89 e5                	mov    %esp,%ebp
  800d2e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d31:	8d 45 10             	lea    0x10(%ebp),%eax
  800d34:	83 c0 04             	add    $0x4,%eax
  800d37:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d3a:	8b 45 10             	mov    0x10(%ebp),%eax
  800d3d:	ff 75 f4             	pushl  -0xc(%ebp)
  800d40:	50                   	push   %eax
  800d41:	ff 75 0c             	pushl  0xc(%ebp)
  800d44:	ff 75 08             	pushl  0x8(%ebp)
  800d47:	e8 89 ff ff ff       	call   800cd5 <vsnprintf>
  800d4c:	83 c4 10             	add    $0x10,%esp
  800d4f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d52:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d55:	c9                   	leave  
  800d56:	c3                   	ret    

00800d57 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d57:	55                   	push   %ebp
  800d58:	89 e5                	mov    %esp,%ebp
  800d5a:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d5d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d64:	eb 06                	jmp    800d6c <strlen+0x15>
		n++;
  800d66:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d69:	ff 45 08             	incl   0x8(%ebp)
  800d6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6f:	8a 00                	mov    (%eax),%al
  800d71:	84 c0                	test   %al,%al
  800d73:	75 f1                	jne    800d66 <strlen+0xf>
		n++;
	return n;
  800d75:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d78:	c9                   	leave  
  800d79:	c3                   	ret    

00800d7a <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d7a:	55                   	push   %ebp
  800d7b:	89 e5                	mov    %esp,%ebp
  800d7d:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d80:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d87:	eb 09                	jmp    800d92 <strnlen+0x18>
		n++;
  800d89:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d8c:	ff 45 08             	incl   0x8(%ebp)
  800d8f:	ff 4d 0c             	decl   0xc(%ebp)
  800d92:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d96:	74 09                	je     800da1 <strnlen+0x27>
  800d98:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9b:	8a 00                	mov    (%eax),%al
  800d9d:	84 c0                	test   %al,%al
  800d9f:	75 e8                	jne    800d89 <strnlen+0xf>
		n++;
	return n;
  800da1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800da4:	c9                   	leave  
  800da5:	c3                   	ret    

00800da6 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800da6:	55                   	push   %ebp
  800da7:	89 e5                	mov    %esp,%ebp
  800da9:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800dac:	8b 45 08             	mov    0x8(%ebp),%eax
  800daf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800db2:	90                   	nop
  800db3:	8b 45 08             	mov    0x8(%ebp),%eax
  800db6:	8d 50 01             	lea    0x1(%eax),%edx
  800db9:	89 55 08             	mov    %edx,0x8(%ebp)
  800dbc:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dbf:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dc2:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dc5:	8a 12                	mov    (%edx),%dl
  800dc7:	88 10                	mov    %dl,(%eax)
  800dc9:	8a 00                	mov    (%eax),%al
  800dcb:	84 c0                	test   %al,%al
  800dcd:	75 e4                	jne    800db3 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800dcf:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dd2:	c9                   	leave  
  800dd3:	c3                   	ret    

00800dd4 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800dd4:	55                   	push   %ebp
  800dd5:	89 e5                	mov    %esp,%ebp
  800dd7:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800dda:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800de0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800de7:	eb 1f                	jmp    800e08 <strncpy+0x34>
		*dst++ = *src;
  800de9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dec:	8d 50 01             	lea    0x1(%eax),%edx
  800def:	89 55 08             	mov    %edx,0x8(%ebp)
  800df2:	8b 55 0c             	mov    0xc(%ebp),%edx
  800df5:	8a 12                	mov    (%edx),%dl
  800df7:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800df9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dfc:	8a 00                	mov    (%eax),%al
  800dfe:	84 c0                	test   %al,%al
  800e00:	74 03                	je     800e05 <strncpy+0x31>
			src++;
  800e02:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e05:	ff 45 fc             	incl   -0x4(%ebp)
  800e08:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e0b:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e0e:	72 d9                	jb     800de9 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e10:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e13:	c9                   	leave  
  800e14:	c3                   	ret    

00800e15 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e15:	55                   	push   %ebp
  800e16:	89 e5                	mov    %esp,%ebp
  800e18:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e21:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e25:	74 30                	je     800e57 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e27:	eb 16                	jmp    800e3f <strlcpy+0x2a>
			*dst++ = *src++;
  800e29:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2c:	8d 50 01             	lea    0x1(%eax),%edx
  800e2f:	89 55 08             	mov    %edx,0x8(%ebp)
  800e32:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e35:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e38:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e3b:	8a 12                	mov    (%edx),%dl
  800e3d:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e3f:	ff 4d 10             	decl   0x10(%ebp)
  800e42:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e46:	74 09                	je     800e51 <strlcpy+0x3c>
  800e48:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e4b:	8a 00                	mov    (%eax),%al
  800e4d:	84 c0                	test   %al,%al
  800e4f:	75 d8                	jne    800e29 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e51:	8b 45 08             	mov    0x8(%ebp),%eax
  800e54:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e57:	8b 55 08             	mov    0x8(%ebp),%edx
  800e5a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e5d:	29 c2                	sub    %eax,%edx
  800e5f:	89 d0                	mov    %edx,%eax
}
  800e61:	c9                   	leave  
  800e62:	c3                   	ret    

00800e63 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e63:	55                   	push   %ebp
  800e64:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e66:	eb 06                	jmp    800e6e <strcmp+0xb>
		p++, q++;
  800e68:	ff 45 08             	incl   0x8(%ebp)
  800e6b:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e71:	8a 00                	mov    (%eax),%al
  800e73:	84 c0                	test   %al,%al
  800e75:	74 0e                	je     800e85 <strcmp+0x22>
  800e77:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7a:	8a 10                	mov    (%eax),%dl
  800e7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7f:	8a 00                	mov    (%eax),%al
  800e81:	38 c2                	cmp    %al,%dl
  800e83:	74 e3                	je     800e68 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e85:	8b 45 08             	mov    0x8(%ebp),%eax
  800e88:	8a 00                	mov    (%eax),%al
  800e8a:	0f b6 d0             	movzbl %al,%edx
  800e8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e90:	8a 00                	mov    (%eax),%al
  800e92:	0f b6 c0             	movzbl %al,%eax
  800e95:	29 c2                	sub    %eax,%edx
  800e97:	89 d0                	mov    %edx,%eax
}
  800e99:	5d                   	pop    %ebp
  800e9a:	c3                   	ret    

00800e9b <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e9b:	55                   	push   %ebp
  800e9c:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e9e:	eb 09                	jmp    800ea9 <strncmp+0xe>
		n--, p++, q++;
  800ea0:	ff 4d 10             	decl   0x10(%ebp)
  800ea3:	ff 45 08             	incl   0x8(%ebp)
  800ea6:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ea9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ead:	74 17                	je     800ec6 <strncmp+0x2b>
  800eaf:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb2:	8a 00                	mov    (%eax),%al
  800eb4:	84 c0                	test   %al,%al
  800eb6:	74 0e                	je     800ec6 <strncmp+0x2b>
  800eb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebb:	8a 10                	mov    (%eax),%dl
  800ebd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec0:	8a 00                	mov    (%eax),%al
  800ec2:	38 c2                	cmp    %al,%dl
  800ec4:	74 da                	je     800ea0 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800ec6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eca:	75 07                	jne    800ed3 <strncmp+0x38>
		return 0;
  800ecc:	b8 00 00 00 00       	mov    $0x0,%eax
  800ed1:	eb 14                	jmp    800ee7 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ed3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed6:	8a 00                	mov    (%eax),%al
  800ed8:	0f b6 d0             	movzbl %al,%edx
  800edb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ede:	8a 00                	mov    (%eax),%al
  800ee0:	0f b6 c0             	movzbl %al,%eax
  800ee3:	29 c2                	sub    %eax,%edx
  800ee5:	89 d0                	mov    %edx,%eax
}
  800ee7:	5d                   	pop    %ebp
  800ee8:	c3                   	ret    

00800ee9 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ee9:	55                   	push   %ebp
  800eea:	89 e5                	mov    %esp,%ebp
  800eec:	83 ec 04             	sub    $0x4,%esp
  800eef:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef2:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ef5:	eb 12                	jmp    800f09 <strchr+0x20>
		if (*s == c)
  800ef7:	8b 45 08             	mov    0x8(%ebp),%eax
  800efa:	8a 00                	mov    (%eax),%al
  800efc:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800eff:	75 05                	jne    800f06 <strchr+0x1d>
			return (char *) s;
  800f01:	8b 45 08             	mov    0x8(%ebp),%eax
  800f04:	eb 11                	jmp    800f17 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f06:	ff 45 08             	incl   0x8(%ebp)
  800f09:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0c:	8a 00                	mov    (%eax),%al
  800f0e:	84 c0                	test   %al,%al
  800f10:	75 e5                	jne    800ef7 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f12:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f17:	c9                   	leave  
  800f18:	c3                   	ret    

00800f19 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f19:	55                   	push   %ebp
  800f1a:	89 e5                	mov    %esp,%ebp
  800f1c:	83 ec 04             	sub    $0x4,%esp
  800f1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f22:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f25:	eb 0d                	jmp    800f34 <strfind+0x1b>
		if (*s == c)
  800f27:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2a:	8a 00                	mov    (%eax),%al
  800f2c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f2f:	74 0e                	je     800f3f <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f31:	ff 45 08             	incl   0x8(%ebp)
  800f34:	8b 45 08             	mov    0x8(%ebp),%eax
  800f37:	8a 00                	mov    (%eax),%al
  800f39:	84 c0                	test   %al,%al
  800f3b:	75 ea                	jne    800f27 <strfind+0xe>
  800f3d:	eb 01                	jmp    800f40 <strfind+0x27>
		if (*s == c)
			break;
  800f3f:	90                   	nop
	return (char *) s;
  800f40:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f43:	c9                   	leave  
  800f44:	c3                   	ret    

00800f45 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f45:	55                   	push   %ebp
  800f46:	89 e5                	mov    %esp,%ebp
  800f48:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f51:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f55:	76 63                	jbe    800fba <memset+0x75>
		uint64 data_block = c;
  800f57:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5a:	99                   	cltd   
  800f5b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f5e:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f61:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f64:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f67:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f6b:	c1 e0 08             	shl    $0x8,%eax
  800f6e:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f71:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f74:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f77:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f7a:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f7e:	c1 e0 10             	shl    $0x10,%eax
  800f81:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f84:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f87:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f8a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f8d:	89 c2                	mov    %eax,%edx
  800f8f:	b8 00 00 00 00       	mov    $0x0,%eax
  800f94:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f97:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f9a:	eb 18                	jmp    800fb4 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f9c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f9f:	8d 41 08             	lea    0x8(%ecx),%eax
  800fa2:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fa5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fa8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fab:	89 01                	mov    %eax,(%ecx)
  800fad:	89 51 04             	mov    %edx,0x4(%ecx)
  800fb0:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fb4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fb8:	77 e2                	ja     800f9c <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fba:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fbe:	74 23                	je     800fe3 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fc0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fc3:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fc6:	eb 0e                	jmp    800fd6 <memset+0x91>
			*p8++ = (uint8)c;
  800fc8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fcb:	8d 50 01             	lea    0x1(%eax),%edx
  800fce:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fd1:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fd4:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fd6:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd9:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fdc:	89 55 10             	mov    %edx,0x10(%ebp)
  800fdf:	85 c0                	test   %eax,%eax
  800fe1:	75 e5                	jne    800fc8 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fe3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fe6:	c9                   	leave  
  800fe7:	c3                   	ret    

00800fe8 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fe8:	55                   	push   %ebp
  800fe9:	89 e5                	mov    %esp,%ebp
  800feb:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fee:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800ff4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800ffa:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ffe:	76 24                	jbe    801024 <memcpy+0x3c>
		while(n >= 8){
  801000:	eb 1c                	jmp    80101e <memcpy+0x36>
			*d64 = *s64;
  801002:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801005:	8b 50 04             	mov    0x4(%eax),%edx
  801008:	8b 00                	mov    (%eax),%eax
  80100a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80100d:	89 01                	mov    %eax,(%ecx)
  80100f:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801012:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801016:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80101a:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80101e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801022:	77 de                	ja     801002 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801024:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801028:	74 31                	je     80105b <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80102a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80102d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801030:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801033:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801036:	eb 16                	jmp    80104e <memcpy+0x66>
			*d8++ = *s8++;
  801038:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80103b:	8d 50 01             	lea    0x1(%eax),%edx
  80103e:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801041:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801044:	8d 4a 01             	lea    0x1(%edx),%ecx
  801047:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80104a:	8a 12                	mov    (%edx),%dl
  80104c:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80104e:	8b 45 10             	mov    0x10(%ebp),%eax
  801051:	8d 50 ff             	lea    -0x1(%eax),%edx
  801054:	89 55 10             	mov    %edx,0x10(%ebp)
  801057:	85 c0                	test   %eax,%eax
  801059:	75 dd                	jne    801038 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80105b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80105e:	c9                   	leave  
  80105f:	c3                   	ret    

00801060 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801060:	55                   	push   %ebp
  801061:	89 e5                	mov    %esp,%ebp
  801063:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801066:	8b 45 0c             	mov    0xc(%ebp),%eax
  801069:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80106c:	8b 45 08             	mov    0x8(%ebp),%eax
  80106f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801072:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801075:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801078:	73 50                	jae    8010ca <memmove+0x6a>
  80107a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80107d:	8b 45 10             	mov    0x10(%ebp),%eax
  801080:	01 d0                	add    %edx,%eax
  801082:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801085:	76 43                	jbe    8010ca <memmove+0x6a>
		s += n;
  801087:	8b 45 10             	mov    0x10(%ebp),%eax
  80108a:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80108d:	8b 45 10             	mov    0x10(%ebp),%eax
  801090:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801093:	eb 10                	jmp    8010a5 <memmove+0x45>
			*--d = *--s;
  801095:	ff 4d f8             	decl   -0x8(%ebp)
  801098:	ff 4d fc             	decl   -0x4(%ebp)
  80109b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80109e:	8a 10                	mov    (%eax),%dl
  8010a0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010a3:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010ab:	89 55 10             	mov    %edx,0x10(%ebp)
  8010ae:	85 c0                	test   %eax,%eax
  8010b0:	75 e3                	jne    801095 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010b2:	eb 23                	jmp    8010d7 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010b4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010b7:	8d 50 01             	lea    0x1(%eax),%edx
  8010ba:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010bd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010c0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010c3:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010c6:	8a 12                	mov    (%edx),%dl
  8010c8:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010ca:	8b 45 10             	mov    0x10(%ebp),%eax
  8010cd:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010d0:	89 55 10             	mov    %edx,0x10(%ebp)
  8010d3:	85 c0                	test   %eax,%eax
  8010d5:	75 dd                	jne    8010b4 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010d7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010da:	c9                   	leave  
  8010db:	c3                   	ret    

008010dc <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010dc:	55                   	push   %ebp
  8010dd:	89 e5                	mov    %esp,%ebp
  8010df:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010eb:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010ee:	eb 2a                	jmp    80111a <memcmp+0x3e>
		if (*s1 != *s2)
  8010f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010f3:	8a 10                	mov    (%eax),%dl
  8010f5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010f8:	8a 00                	mov    (%eax),%al
  8010fa:	38 c2                	cmp    %al,%dl
  8010fc:	74 16                	je     801114 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010fe:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801101:	8a 00                	mov    (%eax),%al
  801103:	0f b6 d0             	movzbl %al,%edx
  801106:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801109:	8a 00                	mov    (%eax),%al
  80110b:	0f b6 c0             	movzbl %al,%eax
  80110e:	29 c2                	sub    %eax,%edx
  801110:	89 d0                	mov    %edx,%eax
  801112:	eb 18                	jmp    80112c <memcmp+0x50>
		s1++, s2++;
  801114:	ff 45 fc             	incl   -0x4(%ebp)
  801117:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80111a:	8b 45 10             	mov    0x10(%ebp),%eax
  80111d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801120:	89 55 10             	mov    %edx,0x10(%ebp)
  801123:	85 c0                	test   %eax,%eax
  801125:	75 c9                	jne    8010f0 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801127:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80112c:	c9                   	leave  
  80112d:	c3                   	ret    

0080112e <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80112e:	55                   	push   %ebp
  80112f:	89 e5                	mov    %esp,%ebp
  801131:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801134:	8b 55 08             	mov    0x8(%ebp),%edx
  801137:	8b 45 10             	mov    0x10(%ebp),%eax
  80113a:	01 d0                	add    %edx,%eax
  80113c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80113f:	eb 15                	jmp    801156 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801141:	8b 45 08             	mov    0x8(%ebp),%eax
  801144:	8a 00                	mov    (%eax),%al
  801146:	0f b6 d0             	movzbl %al,%edx
  801149:	8b 45 0c             	mov    0xc(%ebp),%eax
  80114c:	0f b6 c0             	movzbl %al,%eax
  80114f:	39 c2                	cmp    %eax,%edx
  801151:	74 0d                	je     801160 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801153:	ff 45 08             	incl   0x8(%ebp)
  801156:	8b 45 08             	mov    0x8(%ebp),%eax
  801159:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80115c:	72 e3                	jb     801141 <memfind+0x13>
  80115e:	eb 01                	jmp    801161 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801160:	90                   	nop
	return (void *) s;
  801161:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801164:	c9                   	leave  
  801165:	c3                   	ret    

00801166 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801166:	55                   	push   %ebp
  801167:	89 e5                	mov    %esp,%ebp
  801169:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80116c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801173:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80117a:	eb 03                	jmp    80117f <strtol+0x19>
		s++;
  80117c:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80117f:	8b 45 08             	mov    0x8(%ebp),%eax
  801182:	8a 00                	mov    (%eax),%al
  801184:	3c 20                	cmp    $0x20,%al
  801186:	74 f4                	je     80117c <strtol+0x16>
  801188:	8b 45 08             	mov    0x8(%ebp),%eax
  80118b:	8a 00                	mov    (%eax),%al
  80118d:	3c 09                	cmp    $0x9,%al
  80118f:	74 eb                	je     80117c <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801191:	8b 45 08             	mov    0x8(%ebp),%eax
  801194:	8a 00                	mov    (%eax),%al
  801196:	3c 2b                	cmp    $0x2b,%al
  801198:	75 05                	jne    80119f <strtol+0x39>
		s++;
  80119a:	ff 45 08             	incl   0x8(%ebp)
  80119d:	eb 13                	jmp    8011b2 <strtol+0x4c>
	else if (*s == '-')
  80119f:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a2:	8a 00                	mov    (%eax),%al
  8011a4:	3c 2d                	cmp    $0x2d,%al
  8011a6:	75 0a                	jne    8011b2 <strtol+0x4c>
		s++, neg = 1;
  8011a8:	ff 45 08             	incl   0x8(%ebp)
  8011ab:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011b2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011b6:	74 06                	je     8011be <strtol+0x58>
  8011b8:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011bc:	75 20                	jne    8011de <strtol+0x78>
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c1:	8a 00                	mov    (%eax),%al
  8011c3:	3c 30                	cmp    $0x30,%al
  8011c5:	75 17                	jne    8011de <strtol+0x78>
  8011c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ca:	40                   	inc    %eax
  8011cb:	8a 00                	mov    (%eax),%al
  8011cd:	3c 78                	cmp    $0x78,%al
  8011cf:	75 0d                	jne    8011de <strtol+0x78>
		s += 2, base = 16;
  8011d1:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011d5:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011dc:	eb 28                	jmp    801206 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011de:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011e2:	75 15                	jne    8011f9 <strtol+0x93>
  8011e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e7:	8a 00                	mov    (%eax),%al
  8011e9:	3c 30                	cmp    $0x30,%al
  8011eb:	75 0c                	jne    8011f9 <strtol+0x93>
		s++, base = 8;
  8011ed:	ff 45 08             	incl   0x8(%ebp)
  8011f0:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011f7:	eb 0d                	jmp    801206 <strtol+0xa0>
	else if (base == 0)
  8011f9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011fd:	75 07                	jne    801206 <strtol+0xa0>
		base = 10;
  8011ff:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801206:	8b 45 08             	mov    0x8(%ebp),%eax
  801209:	8a 00                	mov    (%eax),%al
  80120b:	3c 2f                	cmp    $0x2f,%al
  80120d:	7e 19                	jle    801228 <strtol+0xc2>
  80120f:	8b 45 08             	mov    0x8(%ebp),%eax
  801212:	8a 00                	mov    (%eax),%al
  801214:	3c 39                	cmp    $0x39,%al
  801216:	7f 10                	jg     801228 <strtol+0xc2>
			dig = *s - '0';
  801218:	8b 45 08             	mov    0x8(%ebp),%eax
  80121b:	8a 00                	mov    (%eax),%al
  80121d:	0f be c0             	movsbl %al,%eax
  801220:	83 e8 30             	sub    $0x30,%eax
  801223:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801226:	eb 42                	jmp    80126a <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801228:	8b 45 08             	mov    0x8(%ebp),%eax
  80122b:	8a 00                	mov    (%eax),%al
  80122d:	3c 60                	cmp    $0x60,%al
  80122f:	7e 19                	jle    80124a <strtol+0xe4>
  801231:	8b 45 08             	mov    0x8(%ebp),%eax
  801234:	8a 00                	mov    (%eax),%al
  801236:	3c 7a                	cmp    $0x7a,%al
  801238:	7f 10                	jg     80124a <strtol+0xe4>
			dig = *s - 'a' + 10;
  80123a:	8b 45 08             	mov    0x8(%ebp),%eax
  80123d:	8a 00                	mov    (%eax),%al
  80123f:	0f be c0             	movsbl %al,%eax
  801242:	83 e8 57             	sub    $0x57,%eax
  801245:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801248:	eb 20                	jmp    80126a <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80124a:	8b 45 08             	mov    0x8(%ebp),%eax
  80124d:	8a 00                	mov    (%eax),%al
  80124f:	3c 40                	cmp    $0x40,%al
  801251:	7e 39                	jle    80128c <strtol+0x126>
  801253:	8b 45 08             	mov    0x8(%ebp),%eax
  801256:	8a 00                	mov    (%eax),%al
  801258:	3c 5a                	cmp    $0x5a,%al
  80125a:	7f 30                	jg     80128c <strtol+0x126>
			dig = *s - 'A' + 10;
  80125c:	8b 45 08             	mov    0x8(%ebp),%eax
  80125f:	8a 00                	mov    (%eax),%al
  801261:	0f be c0             	movsbl %al,%eax
  801264:	83 e8 37             	sub    $0x37,%eax
  801267:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80126a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80126d:	3b 45 10             	cmp    0x10(%ebp),%eax
  801270:	7d 19                	jge    80128b <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801272:	ff 45 08             	incl   0x8(%ebp)
  801275:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801278:	0f af 45 10          	imul   0x10(%ebp),%eax
  80127c:	89 c2                	mov    %eax,%edx
  80127e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801281:	01 d0                	add    %edx,%eax
  801283:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801286:	e9 7b ff ff ff       	jmp    801206 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80128b:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80128c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801290:	74 08                	je     80129a <strtol+0x134>
		*endptr = (char *) s;
  801292:	8b 45 0c             	mov    0xc(%ebp),%eax
  801295:	8b 55 08             	mov    0x8(%ebp),%edx
  801298:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80129a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80129e:	74 07                	je     8012a7 <strtol+0x141>
  8012a0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012a3:	f7 d8                	neg    %eax
  8012a5:	eb 03                	jmp    8012aa <strtol+0x144>
  8012a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012aa:	c9                   	leave  
  8012ab:	c3                   	ret    

008012ac <ltostr>:

void
ltostr(long value, char *str)
{
  8012ac:	55                   	push   %ebp
  8012ad:	89 e5                	mov    %esp,%ebp
  8012af:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012b2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012b9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012c0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012c4:	79 13                	jns    8012d9 <ltostr+0x2d>
	{
		neg = 1;
  8012c6:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d0:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012d3:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012d6:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012dc:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012e1:	99                   	cltd   
  8012e2:	f7 f9                	idiv   %ecx
  8012e4:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ea:	8d 50 01             	lea    0x1(%eax),%edx
  8012ed:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012f0:	89 c2                	mov    %eax,%edx
  8012f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f5:	01 d0                	add    %edx,%eax
  8012f7:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012fa:	83 c2 30             	add    $0x30,%edx
  8012fd:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012ff:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801302:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801307:	f7 e9                	imul   %ecx
  801309:	c1 fa 02             	sar    $0x2,%edx
  80130c:	89 c8                	mov    %ecx,%eax
  80130e:	c1 f8 1f             	sar    $0x1f,%eax
  801311:	29 c2                	sub    %eax,%edx
  801313:	89 d0                	mov    %edx,%eax
  801315:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801318:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80131c:	75 bb                	jne    8012d9 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80131e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801325:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801328:	48                   	dec    %eax
  801329:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80132c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801330:	74 3d                	je     80136f <ltostr+0xc3>
		start = 1 ;
  801332:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801339:	eb 34                	jmp    80136f <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80133b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80133e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801341:	01 d0                	add    %edx,%eax
  801343:	8a 00                	mov    (%eax),%al
  801345:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801348:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80134b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80134e:	01 c2                	add    %eax,%edx
  801350:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801353:	8b 45 0c             	mov    0xc(%ebp),%eax
  801356:	01 c8                	add    %ecx,%eax
  801358:	8a 00                	mov    (%eax),%al
  80135a:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80135c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80135f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801362:	01 c2                	add    %eax,%edx
  801364:	8a 45 eb             	mov    -0x15(%ebp),%al
  801367:	88 02                	mov    %al,(%edx)
		start++ ;
  801369:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80136c:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80136f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801372:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801375:	7c c4                	jl     80133b <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801377:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80137a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80137d:	01 d0                	add    %edx,%eax
  80137f:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801382:	90                   	nop
  801383:	c9                   	leave  
  801384:	c3                   	ret    

00801385 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801385:	55                   	push   %ebp
  801386:	89 e5                	mov    %esp,%ebp
  801388:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80138b:	ff 75 08             	pushl  0x8(%ebp)
  80138e:	e8 c4 f9 ff ff       	call   800d57 <strlen>
  801393:	83 c4 04             	add    $0x4,%esp
  801396:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801399:	ff 75 0c             	pushl  0xc(%ebp)
  80139c:	e8 b6 f9 ff ff       	call   800d57 <strlen>
  8013a1:	83 c4 04             	add    $0x4,%esp
  8013a4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013a7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013ae:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013b5:	eb 17                	jmp    8013ce <strcconcat+0x49>
		final[s] = str1[s] ;
  8013b7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8013bd:	01 c2                	add    %eax,%edx
  8013bf:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c5:	01 c8                	add    %ecx,%eax
  8013c7:	8a 00                	mov    (%eax),%al
  8013c9:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013cb:	ff 45 fc             	incl   -0x4(%ebp)
  8013ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013d1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013d4:	7c e1                	jl     8013b7 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013d6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013dd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013e4:	eb 1f                	jmp    801405 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013e6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013e9:	8d 50 01             	lea    0x1(%eax),%edx
  8013ec:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013ef:	89 c2                	mov    %eax,%edx
  8013f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8013f4:	01 c2                	add    %eax,%edx
  8013f6:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013fc:	01 c8                	add    %ecx,%eax
  8013fe:	8a 00                	mov    (%eax),%al
  801400:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801402:	ff 45 f8             	incl   -0x8(%ebp)
  801405:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801408:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80140b:	7c d9                	jl     8013e6 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80140d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801410:	8b 45 10             	mov    0x10(%ebp),%eax
  801413:	01 d0                	add    %edx,%eax
  801415:	c6 00 00             	movb   $0x0,(%eax)
}
  801418:	90                   	nop
  801419:	c9                   	leave  
  80141a:	c3                   	ret    

0080141b <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80141b:	55                   	push   %ebp
  80141c:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80141e:	8b 45 14             	mov    0x14(%ebp),%eax
  801421:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801427:	8b 45 14             	mov    0x14(%ebp),%eax
  80142a:	8b 00                	mov    (%eax),%eax
  80142c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801433:	8b 45 10             	mov    0x10(%ebp),%eax
  801436:	01 d0                	add    %edx,%eax
  801438:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80143e:	eb 0c                	jmp    80144c <strsplit+0x31>
			*string++ = 0;
  801440:	8b 45 08             	mov    0x8(%ebp),%eax
  801443:	8d 50 01             	lea    0x1(%eax),%edx
  801446:	89 55 08             	mov    %edx,0x8(%ebp)
  801449:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80144c:	8b 45 08             	mov    0x8(%ebp),%eax
  80144f:	8a 00                	mov    (%eax),%al
  801451:	84 c0                	test   %al,%al
  801453:	74 18                	je     80146d <strsplit+0x52>
  801455:	8b 45 08             	mov    0x8(%ebp),%eax
  801458:	8a 00                	mov    (%eax),%al
  80145a:	0f be c0             	movsbl %al,%eax
  80145d:	50                   	push   %eax
  80145e:	ff 75 0c             	pushl  0xc(%ebp)
  801461:	e8 83 fa ff ff       	call   800ee9 <strchr>
  801466:	83 c4 08             	add    $0x8,%esp
  801469:	85 c0                	test   %eax,%eax
  80146b:	75 d3                	jne    801440 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80146d:	8b 45 08             	mov    0x8(%ebp),%eax
  801470:	8a 00                	mov    (%eax),%al
  801472:	84 c0                	test   %al,%al
  801474:	74 5a                	je     8014d0 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801476:	8b 45 14             	mov    0x14(%ebp),%eax
  801479:	8b 00                	mov    (%eax),%eax
  80147b:	83 f8 0f             	cmp    $0xf,%eax
  80147e:	75 07                	jne    801487 <strsplit+0x6c>
		{
			return 0;
  801480:	b8 00 00 00 00       	mov    $0x0,%eax
  801485:	eb 66                	jmp    8014ed <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801487:	8b 45 14             	mov    0x14(%ebp),%eax
  80148a:	8b 00                	mov    (%eax),%eax
  80148c:	8d 48 01             	lea    0x1(%eax),%ecx
  80148f:	8b 55 14             	mov    0x14(%ebp),%edx
  801492:	89 0a                	mov    %ecx,(%edx)
  801494:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80149b:	8b 45 10             	mov    0x10(%ebp),%eax
  80149e:	01 c2                	add    %eax,%edx
  8014a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a3:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014a5:	eb 03                	jmp    8014aa <strsplit+0x8f>
			string++;
  8014a7:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ad:	8a 00                	mov    (%eax),%al
  8014af:	84 c0                	test   %al,%al
  8014b1:	74 8b                	je     80143e <strsplit+0x23>
  8014b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b6:	8a 00                	mov    (%eax),%al
  8014b8:	0f be c0             	movsbl %al,%eax
  8014bb:	50                   	push   %eax
  8014bc:	ff 75 0c             	pushl  0xc(%ebp)
  8014bf:	e8 25 fa ff ff       	call   800ee9 <strchr>
  8014c4:	83 c4 08             	add    $0x8,%esp
  8014c7:	85 c0                	test   %eax,%eax
  8014c9:	74 dc                	je     8014a7 <strsplit+0x8c>
			string++;
	}
  8014cb:	e9 6e ff ff ff       	jmp    80143e <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014d0:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014d1:	8b 45 14             	mov    0x14(%ebp),%eax
  8014d4:	8b 00                	mov    (%eax),%eax
  8014d6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8014e0:	01 d0                	add    %edx,%eax
  8014e2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014e8:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014ed:	c9                   	leave  
  8014ee:	c3                   	ret    

008014ef <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014ef:	55                   	push   %ebp
  8014f0:	89 e5                	mov    %esp,%ebp
  8014f2:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014fb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801502:	eb 4a                	jmp    80154e <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801504:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801507:	8b 45 08             	mov    0x8(%ebp),%eax
  80150a:	01 c2                	add    %eax,%edx
  80150c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80150f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801512:	01 c8                	add    %ecx,%eax
  801514:	8a 00                	mov    (%eax),%al
  801516:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801518:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80151b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151e:	01 d0                	add    %edx,%eax
  801520:	8a 00                	mov    (%eax),%al
  801522:	3c 40                	cmp    $0x40,%al
  801524:	7e 25                	jle    80154b <str2lower+0x5c>
  801526:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801529:	8b 45 0c             	mov    0xc(%ebp),%eax
  80152c:	01 d0                	add    %edx,%eax
  80152e:	8a 00                	mov    (%eax),%al
  801530:	3c 5a                	cmp    $0x5a,%al
  801532:	7f 17                	jg     80154b <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801534:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801537:	8b 45 08             	mov    0x8(%ebp),%eax
  80153a:	01 d0                	add    %edx,%eax
  80153c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80153f:	8b 55 08             	mov    0x8(%ebp),%edx
  801542:	01 ca                	add    %ecx,%edx
  801544:	8a 12                	mov    (%edx),%dl
  801546:	83 c2 20             	add    $0x20,%edx
  801549:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80154b:	ff 45 fc             	incl   -0x4(%ebp)
  80154e:	ff 75 0c             	pushl  0xc(%ebp)
  801551:	e8 01 f8 ff ff       	call   800d57 <strlen>
  801556:	83 c4 04             	add    $0x4,%esp
  801559:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80155c:	7f a6                	jg     801504 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80155e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801561:	c9                   	leave  
  801562:	c3                   	ret    

00801563 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801563:	55                   	push   %ebp
  801564:	89 e5                	mov    %esp,%ebp
  801566:	57                   	push   %edi
  801567:	56                   	push   %esi
  801568:	53                   	push   %ebx
  801569:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80156c:	8b 45 08             	mov    0x8(%ebp),%eax
  80156f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801572:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801575:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801578:	8b 7d 18             	mov    0x18(%ebp),%edi
  80157b:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80157e:	cd 30                	int    $0x30
  801580:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801583:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801586:	83 c4 10             	add    $0x10,%esp
  801589:	5b                   	pop    %ebx
  80158a:	5e                   	pop    %esi
  80158b:	5f                   	pop    %edi
  80158c:	5d                   	pop    %ebp
  80158d:	c3                   	ret    

0080158e <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80158e:	55                   	push   %ebp
  80158f:	89 e5                	mov    %esp,%ebp
  801591:	83 ec 04             	sub    $0x4,%esp
  801594:	8b 45 10             	mov    0x10(%ebp),%eax
  801597:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80159a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80159d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8015a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a4:	6a 00                	push   $0x0
  8015a6:	51                   	push   %ecx
  8015a7:	52                   	push   %edx
  8015a8:	ff 75 0c             	pushl  0xc(%ebp)
  8015ab:	50                   	push   %eax
  8015ac:	6a 00                	push   $0x0
  8015ae:	e8 b0 ff ff ff       	call   801563 <syscall>
  8015b3:	83 c4 18             	add    $0x18,%esp
}
  8015b6:	90                   	nop
  8015b7:	c9                   	leave  
  8015b8:	c3                   	ret    

008015b9 <sys_cgetc>:

int
sys_cgetc(void)
{
  8015b9:	55                   	push   %ebp
  8015ba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8015bc:	6a 00                	push   $0x0
  8015be:	6a 00                	push   $0x0
  8015c0:	6a 00                	push   $0x0
  8015c2:	6a 00                	push   $0x0
  8015c4:	6a 00                	push   $0x0
  8015c6:	6a 02                	push   $0x2
  8015c8:	e8 96 ff ff ff       	call   801563 <syscall>
  8015cd:	83 c4 18             	add    $0x18,%esp
}
  8015d0:	c9                   	leave  
  8015d1:	c3                   	ret    

008015d2 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015d2:	55                   	push   %ebp
  8015d3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015d5:	6a 00                	push   $0x0
  8015d7:	6a 00                	push   $0x0
  8015d9:	6a 00                	push   $0x0
  8015db:	6a 00                	push   $0x0
  8015dd:	6a 00                	push   $0x0
  8015df:	6a 03                	push   $0x3
  8015e1:	e8 7d ff ff ff       	call   801563 <syscall>
  8015e6:	83 c4 18             	add    $0x18,%esp
}
  8015e9:	90                   	nop
  8015ea:	c9                   	leave  
  8015eb:	c3                   	ret    

008015ec <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015ec:	55                   	push   %ebp
  8015ed:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015ef:	6a 00                	push   $0x0
  8015f1:	6a 00                	push   $0x0
  8015f3:	6a 00                	push   $0x0
  8015f5:	6a 00                	push   $0x0
  8015f7:	6a 00                	push   $0x0
  8015f9:	6a 04                	push   $0x4
  8015fb:	e8 63 ff ff ff       	call   801563 <syscall>
  801600:	83 c4 18             	add    $0x18,%esp
}
  801603:	90                   	nop
  801604:	c9                   	leave  
  801605:	c3                   	ret    

00801606 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801606:	55                   	push   %ebp
  801607:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801609:	8b 55 0c             	mov    0xc(%ebp),%edx
  80160c:	8b 45 08             	mov    0x8(%ebp),%eax
  80160f:	6a 00                	push   $0x0
  801611:	6a 00                	push   $0x0
  801613:	6a 00                	push   $0x0
  801615:	52                   	push   %edx
  801616:	50                   	push   %eax
  801617:	6a 08                	push   $0x8
  801619:	e8 45 ff ff ff       	call   801563 <syscall>
  80161e:	83 c4 18             	add    $0x18,%esp
}
  801621:	c9                   	leave  
  801622:	c3                   	ret    

00801623 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801623:	55                   	push   %ebp
  801624:	89 e5                	mov    %esp,%ebp
  801626:	56                   	push   %esi
  801627:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801628:	8b 75 18             	mov    0x18(%ebp),%esi
  80162b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80162e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801631:	8b 55 0c             	mov    0xc(%ebp),%edx
  801634:	8b 45 08             	mov    0x8(%ebp),%eax
  801637:	56                   	push   %esi
  801638:	53                   	push   %ebx
  801639:	51                   	push   %ecx
  80163a:	52                   	push   %edx
  80163b:	50                   	push   %eax
  80163c:	6a 09                	push   $0x9
  80163e:	e8 20 ff ff ff       	call   801563 <syscall>
  801643:	83 c4 18             	add    $0x18,%esp
}
  801646:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801649:	5b                   	pop    %ebx
  80164a:	5e                   	pop    %esi
  80164b:	5d                   	pop    %ebp
  80164c:	c3                   	ret    

0080164d <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80164d:	55                   	push   %ebp
  80164e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801650:	6a 00                	push   $0x0
  801652:	6a 00                	push   $0x0
  801654:	6a 00                	push   $0x0
  801656:	6a 00                	push   $0x0
  801658:	ff 75 08             	pushl  0x8(%ebp)
  80165b:	6a 0a                	push   $0xa
  80165d:	e8 01 ff ff ff       	call   801563 <syscall>
  801662:	83 c4 18             	add    $0x18,%esp
}
  801665:	c9                   	leave  
  801666:	c3                   	ret    

00801667 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801667:	55                   	push   %ebp
  801668:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80166a:	6a 00                	push   $0x0
  80166c:	6a 00                	push   $0x0
  80166e:	6a 00                	push   $0x0
  801670:	ff 75 0c             	pushl  0xc(%ebp)
  801673:	ff 75 08             	pushl  0x8(%ebp)
  801676:	6a 0b                	push   $0xb
  801678:	e8 e6 fe ff ff       	call   801563 <syscall>
  80167d:	83 c4 18             	add    $0x18,%esp
}
  801680:	c9                   	leave  
  801681:	c3                   	ret    

00801682 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801682:	55                   	push   %ebp
  801683:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801685:	6a 00                	push   $0x0
  801687:	6a 00                	push   $0x0
  801689:	6a 00                	push   $0x0
  80168b:	6a 00                	push   $0x0
  80168d:	6a 00                	push   $0x0
  80168f:	6a 0c                	push   $0xc
  801691:	e8 cd fe ff ff       	call   801563 <syscall>
  801696:	83 c4 18             	add    $0x18,%esp
}
  801699:	c9                   	leave  
  80169a:	c3                   	ret    

0080169b <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80169b:	55                   	push   %ebp
  80169c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80169e:	6a 00                	push   $0x0
  8016a0:	6a 00                	push   $0x0
  8016a2:	6a 00                	push   $0x0
  8016a4:	6a 00                	push   $0x0
  8016a6:	6a 00                	push   $0x0
  8016a8:	6a 0d                	push   $0xd
  8016aa:	e8 b4 fe ff ff       	call   801563 <syscall>
  8016af:	83 c4 18             	add    $0x18,%esp
}
  8016b2:	c9                   	leave  
  8016b3:	c3                   	ret    

008016b4 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8016b4:	55                   	push   %ebp
  8016b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8016b7:	6a 00                	push   $0x0
  8016b9:	6a 00                	push   $0x0
  8016bb:	6a 00                	push   $0x0
  8016bd:	6a 00                	push   $0x0
  8016bf:	6a 00                	push   $0x0
  8016c1:	6a 0e                	push   $0xe
  8016c3:	e8 9b fe ff ff       	call   801563 <syscall>
  8016c8:	83 c4 18             	add    $0x18,%esp
}
  8016cb:	c9                   	leave  
  8016cc:	c3                   	ret    

008016cd <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016cd:	55                   	push   %ebp
  8016ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016d0:	6a 00                	push   $0x0
  8016d2:	6a 00                	push   $0x0
  8016d4:	6a 00                	push   $0x0
  8016d6:	6a 00                	push   $0x0
  8016d8:	6a 00                	push   $0x0
  8016da:	6a 0f                	push   $0xf
  8016dc:	e8 82 fe ff ff       	call   801563 <syscall>
  8016e1:	83 c4 18             	add    $0x18,%esp
}
  8016e4:	c9                   	leave  
  8016e5:	c3                   	ret    

008016e6 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016e6:	55                   	push   %ebp
  8016e7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016e9:	6a 00                	push   $0x0
  8016eb:	6a 00                	push   $0x0
  8016ed:	6a 00                	push   $0x0
  8016ef:	6a 00                	push   $0x0
  8016f1:	ff 75 08             	pushl  0x8(%ebp)
  8016f4:	6a 10                	push   $0x10
  8016f6:	e8 68 fe ff ff       	call   801563 <syscall>
  8016fb:	83 c4 18             	add    $0x18,%esp
}
  8016fe:	c9                   	leave  
  8016ff:	c3                   	ret    

00801700 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801700:	55                   	push   %ebp
  801701:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801703:	6a 00                	push   $0x0
  801705:	6a 00                	push   $0x0
  801707:	6a 00                	push   $0x0
  801709:	6a 00                	push   $0x0
  80170b:	6a 00                	push   $0x0
  80170d:	6a 11                	push   $0x11
  80170f:	e8 4f fe ff ff       	call   801563 <syscall>
  801714:	83 c4 18             	add    $0x18,%esp
}
  801717:	90                   	nop
  801718:	c9                   	leave  
  801719:	c3                   	ret    

0080171a <sys_cputc>:

void
sys_cputc(const char c)
{
  80171a:	55                   	push   %ebp
  80171b:	89 e5                	mov    %esp,%ebp
  80171d:	83 ec 04             	sub    $0x4,%esp
  801720:	8b 45 08             	mov    0x8(%ebp),%eax
  801723:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801726:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80172a:	6a 00                	push   $0x0
  80172c:	6a 00                	push   $0x0
  80172e:	6a 00                	push   $0x0
  801730:	6a 00                	push   $0x0
  801732:	50                   	push   %eax
  801733:	6a 01                	push   $0x1
  801735:	e8 29 fe ff ff       	call   801563 <syscall>
  80173a:	83 c4 18             	add    $0x18,%esp
}
  80173d:	90                   	nop
  80173e:	c9                   	leave  
  80173f:	c3                   	ret    

00801740 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801740:	55                   	push   %ebp
  801741:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801743:	6a 00                	push   $0x0
  801745:	6a 00                	push   $0x0
  801747:	6a 00                	push   $0x0
  801749:	6a 00                	push   $0x0
  80174b:	6a 00                	push   $0x0
  80174d:	6a 14                	push   $0x14
  80174f:	e8 0f fe ff ff       	call   801563 <syscall>
  801754:	83 c4 18             	add    $0x18,%esp
}
  801757:	90                   	nop
  801758:	c9                   	leave  
  801759:	c3                   	ret    

0080175a <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80175a:	55                   	push   %ebp
  80175b:	89 e5                	mov    %esp,%ebp
  80175d:	83 ec 04             	sub    $0x4,%esp
  801760:	8b 45 10             	mov    0x10(%ebp),%eax
  801763:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801766:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801769:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80176d:	8b 45 08             	mov    0x8(%ebp),%eax
  801770:	6a 00                	push   $0x0
  801772:	51                   	push   %ecx
  801773:	52                   	push   %edx
  801774:	ff 75 0c             	pushl  0xc(%ebp)
  801777:	50                   	push   %eax
  801778:	6a 15                	push   $0x15
  80177a:	e8 e4 fd ff ff       	call   801563 <syscall>
  80177f:	83 c4 18             	add    $0x18,%esp
}
  801782:	c9                   	leave  
  801783:	c3                   	ret    

00801784 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801784:	55                   	push   %ebp
  801785:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801787:	8b 55 10             	mov    0x10(%ebp),%edx
  80178a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80178d:	6a 00                	push   $0x0
  80178f:	6a 00                	push   $0x0
  801791:	52                   	push   %edx
  801792:	50                   	push   %eax
  801793:	ff 75 08             	pushl  0x8(%ebp)
  801796:	6a 16                	push   $0x16
  801798:	e8 c6 fd ff ff       	call   801563 <syscall>
  80179d:	83 c4 18             	add    $0x18,%esp
}
  8017a0:	c9                   	leave  
  8017a1:	c3                   	ret    

008017a2 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8017a2:	55                   	push   %ebp
  8017a3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ab:	6a 00                	push   $0x0
  8017ad:	6a 00                	push   $0x0
  8017af:	6a 00                	push   $0x0
  8017b1:	52                   	push   %edx
  8017b2:	50                   	push   %eax
  8017b3:	6a 17                	push   $0x17
  8017b5:	e8 a9 fd ff ff       	call   801563 <syscall>
  8017ba:	83 c4 18             	add    $0x18,%esp
}
  8017bd:	c9                   	leave  
  8017be:	c3                   	ret    

008017bf <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8017bf:	55                   	push   %ebp
  8017c0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017c2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c8:	6a 00                	push   $0x0
  8017ca:	6a 00                	push   $0x0
  8017cc:	6a 00                	push   $0x0
  8017ce:	52                   	push   %edx
  8017cf:	50                   	push   %eax
  8017d0:	6a 18                	push   $0x18
  8017d2:	e8 8c fd ff ff       	call   801563 <syscall>
  8017d7:	83 c4 18             	add    $0x18,%esp
}
  8017da:	c9                   	leave  
  8017db:	c3                   	ret    

008017dc <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8017dc:	55                   	push   %ebp
  8017dd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017df:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e2:	6a 00                	push   $0x0
  8017e4:	ff 75 14             	pushl  0x14(%ebp)
  8017e7:	ff 75 10             	pushl  0x10(%ebp)
  8017ea:	ff 75 0c             	pushl  0xc(%ebp)
  8017ed:	50                   	push   %eax
  8017ee:	6a 19                	push   $0x19
  8017f0:	e8 6e fd ff ff       	call   801563 <syscall>
  8017f5:	83 c4 18             	add    $0x18,%esp
}
  8017f8:	c9                   	leave  
  8017f9:	c3                   	ret    

008017fa <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017fa:	55                   	push   %ebp
  8017fb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801800:	6a 00                	push   $0x0
  801802:	6a 00                	push   $0x0
  801804:	6a 00                	push   $0x0
  801806:	6a 00                	push   $0x0
  801808:	50                   	push   %eax
  801809:	6a 1a                	push   $0x1a
  80180b:	e8 53 fd ff ff       	call   801563 <syscall>
  801810:	83 c4 18             	add    $0x18,%esp
}
  801813:	90                   	nop
  801814:	c9                   	leave  
  801815:	c3                   	ret    

00801816 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801816:	55                   	push   %ebp
  801817:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801819:	8b 45 08             	mov    0x8(%ebp),%eax
  80181c:	6a 00                	push   $0x0
  80181e:	6a 00                	push   $0x0
  801820:	6a 00                	push   $0x0
  801822:	6a 00                	push   $0x0
  801824:	50                   	push   %eax
  801825:	6a 1b                	push   $0x1b
  801827:	e8 37 fd ff ff       	call   801563 <syscall>
  80182c:	83 c4 18             	add    $0x18,%esp
}
  80182f:	c9                   	leave  
  801830:	c3                   	ret    

00801831 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801831:	55                   	push   %ebp
  801832:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801834:	6a 00                	push   $0x0
  801836:	6a 00                	push   $0x0
  801838:	6a 00                	push   $0x0
  80183a:	6a 00                	push   $0x0
  80183c:	6a 00                	push   $0x0
  80183e:	6a 05                	push   $0x5
  801840:	e8 1e fd ff ff       	call   801563 <syscall>
  801845:	83 c4 18             	add    $0x18,%esp
}
  801848:	c9                   	leave  
  801849:	c3                   	ret    

0080184a <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80184a:	55                   	push   %ebp
  80184b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80184d:	6a 00                	push   $0x0
  80184f:	6a 00                	push   $0x0
  801851:	6a 00                	push   $0x0
  801853:	6a 00                	push   $0x0
  801855:	6a 00                	push   $0x0
  801857:	6a 06                	push   $0x6
  801859:	e8 05 fd ff ff       	call   801563 <syscall>
  80185e:	83 c4 18             	add    $0x18,%esp
}
  801861:	c9                   	leave  
  801862:	c3                   	ret    

00801863 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801863:	55                   	push   %ebp
  801864:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801866:	6a 00                	push   $0x0
  801868:	6a 00                	push   $0x0
  80186a:	6a 00                	push   $0x0
  80186c:	6a 00                	push   $0x0
  80186e:	6a 00                	push   $0x0
  801870:	6a 07                	push   $0x7
  801872:	e8 ec fc ff ff       	call   801563 <syscall>
  801877:	83 c4 18             	add    $0x18,%esp
}
  80187a:	c9                   	leave  
  80187b:	c3                   	ret    

0080187c <sys_exit_env>:


void sys_exit_env(void)
{
  80187c:	55                   	push   %ebp
  80187d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80187f:	6a 00                	push   $0x0
  801881:	6a 00                	push   $0x0
  801883:	6a 00                	push   $0x0
  801885:	6a 00                	push   $0x0
  801887:	6a 00                	push   $0x0
  801889:	6a 1c                	push   $0x1c
  80188b:	e8 d3 fc ff ff       	call   801563 <syscall>
  801890:	83 c4 18             	add    $0x18,%esp
}
  801893:	90                   	nop
  801894:	c9                   	leave  
  801895:	c3                   	ret    

00801896 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801896:	55                   	push   %ebp
  801897:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801899:	6a 00                	push   $0x0
  80189b:	6a 00                	push   $0x0
  80189d:	ff 75 10             	pushl  0x10(%ebp)
  8018a0:	ff 75 0c             	pushl  0xc(%ebp)
  8018a3:	ff 75 08             	pushl  0x8(%ebp)
  8018a6:	6a 13                	push   $0x13
  8018a8:	e8 b6 fc ff ff       	call   801563 <syscall>
  8018ad:	83 c4 18             	add    $0x18,%esp
	return ;
  8018b0:	90                   	nop
}
  8018b1:	c9                   	leave  
  8018b2:	c3                   	ret    

008018b3 <sys_rcr2>:
uint32 sys_rcr2()
{
  8018b3:	55                   	push   %ebp
  8018b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8018b6:	6a 00                	push   $0x0
  8018b8:	6a 00                	push   $0x0
  8018ba:	6a 00                	push   $0x0
  8018bc:	6a 00                	push   $0x0
  8018be:	6a 00                	push   $0x0
  8018c0:	6a 1e                	push   $0x1e
  8018c2:	e8 9c fc ff ff       	call   801563 <syscall>
  8018c7:	83 c4 18             	add    $0x18,%esp
}
  8018ca:	c9                   	leave  
  8018cb:	c3                   	ret    

008018cc <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8018cc:	55                   	push   %ebp
  8018cd:	89 e5                	mov    %esp,%ebp
  8018cf:	83 ec 04             	sub    $0x4,%esp
  8018d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8018d8:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8018dc:	6a 00                	push   $0x0
  8018de:	6a 00                	push   $0x0
  8018e0:	6a 00                	push   $0x0
  8018e2:	6a 00                	push   $0x0
  8018e4:	50                   	push   %eax
  8018e5:	6a 1f                	push   $0x1f
  8018e7:	e8 77 fc ff ff       	call   801563 <syscall>
  8018ec:	83 c4 18             	add    $0x18,%esp
	return ;
  8018ef:	90                   	nop
}
  8018f0:	c9                   	leave  
  8018f1:	c3                   	ret    

008018f2 <rsttst>:
void rsttst()
{
  8018f2:	55                   	push   %ebp
  8018f3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018f5:	6a 00                	push   $0x0
  8018f7:	6a 00                	push   $0x0
  8018f9:	6a 00                	push   $0x0
  8018fb:	6a 00                	push   $0x0
  8018fd:	6a 00                	push   $0x0
  8018ff:	6a 21                	push   $0x21
  801901:	e8 5d fc ff ff       	call   801563 <syscall>
  801906:	83 c4 18             	add    $0x18,%esp
	return ;
  801909:	90                   	nop
}
  80190a:	c9                   	leave  
  80190b:	c3                   	ret    

0080190c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80190c:	55                   	push   %ebp
  80190d:	89 e5                	mov    %esp,%ebp
  80190f:	83 ec 04             	sub    $0x4,%esp
  801912:	8b 45 14             	mov    0x14(%ebp),%eax
  801915:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801918:	8b 55 18             	mov    0x18(%ebp),%edx
  80191b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80191f:	52                   	push   %edx
  801920:	50                   	push   %eax
  801921:	ff 75 10             	pushl  0x10(%ebp)
  801924:	ff 75 0c             	pushl  0xc(%ebp)
  801927:	ff 75 08             	pushl  0x8(%ebp)
  80192a:	6a 20                	push   $0x20
  80192c:	e8 32 fc ff ff       	call   801563 <syscall>
  801931:	83 c4 18             	add    $0x18,%esp
	return ;
  801934:	90                   	nop
}
  801935:	c9                   	leave  
  801936:	c3                   	ret    

00801937 <chktst>:
void chktst(uint32 n)
{
  801937:	55                   	push   %ebp
  801938:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80193a:	6a 00                	push   $0x0
  80193c:	6a 00                	push   $0x0
  80193e:	6a 00                	push   $0x0
  801940:	6a 00                	push   $0x0
  801942:	ff 75 08             	pushl  0x8(%ebp)
  801945:	6a 22                	push   $0x22
  801947:	e8 17 fc ff ff       	call   801563 <syscall>
  80194c:	83 c4 18             	add    $0x18,%esp
	return ;
  80194f:	90                   	nop
}
  801950:	c9                   	leave  
  801951:	c3                   	ret    

00801952 <inctst>:

void inctst()
{
  801952:	55                   	push   %ebp
  801953:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801955:	6a 00                	push   $0x0
  801957:	6a 00                	push   $0x0
  801959:	6a 00                	push   $0x0
  80195b:	6a 00                	push   $0x0
  80195d:	6a 00                	push   $0x0
  80195f:	6a 23                	push   $0x23
  801961:	e8 fd fb ff ff       	call   801563 <syscall>
  801966:	83 c4 18             	add    $0x18,%esp
	return ;
  801969:	90                   	nop
}
  80196a:	c9                   	leave  
  80196b:	c3                   	ret    

0080196c <gettst>:
uint32 gettst()
{
  80196c:	55                   	push   %ebp
  80196d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80196f:	6a 00                	push   $0x0
  801971:	6a 00                	push   $0x0
  801973:	6a 00                	push   $0x0
  801975:	6a 00                	push   $0x0
  801977:	6a 00                	push   $0x0
  801979:	6a 24                	push   $0x24
  80197b:	e8 e3 fb ff ff       	call   801563 <syscall>
  801980:	83 c4 18             	add    $0x18,%esp
}
  801983:	c9                   	leave  
  801984:	c3                   	ret    

00801985 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801985:	55                   	push   %ebp
  801986:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801988:	6a 00                	push   $0x0
  80198a:	6a 00                	push   $0x0
  80198c:	6a 00                	push   $0x0
  80198e:	6a 00                	push   $0x0
  801990:	6a 00                	push   $0x0
  801992:	6a 25                	push   $0x25
  801994:	e8 ca fb ff ff       	call   801563 <syscall>
  801999:	83 c4 18             	add    $0x18,%esp
  80199c:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  8019a1:	a1 48 30 80 00       	mov    0x803048,%eax
}
  8019a6:	c9                   	leave  
  8019a7:	c3                   	ret    

008019a8 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8019a8:	55                   	push   %ebp
  8019a9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8019ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ae:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8019b3:	6a 00                	push   $0x0
  8019b5:	6a 00                	push   $0x0
  8019b7:	6a 00                	push   $0x0
  8019b9:	6a 00                	push   $0x0
  8019bb:	ff 75 08             	pushl  0x8(%ebp)
  8019be:	6a 26                	push   $0x26
  8019c0:	e8 9e fb ff ff       	call   801563 <syscall>
  8019c5:	83 c4 18             	add    $0x18,%esp
	return ;
  8019c8:	90                   	nop
}
  8019c9:	c9                   	leave  
  8019ca:	c3                   	ret    

008019cb <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8019cb:	55                   	push   %ebp
  8019cc:	89 e5                	mov    %esp,%ebp
  8019ce:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019cf:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019d2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019db:	6a 00                	push   $0x0
  8019dd:	53                   	push   %ebx
  8019de:	51                   	push   %ecx
  8019df:	52                   	push   %edx
  8019e0:	50                   	push   %eax
  8019e1:	6a 27                	push   $0x27
  8019e3:	e8 7b fb ff ff       	call   801563 <syscall>
  8019e8:	83 c4 18             	add    $0x18,%esp
}
  8019eb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019ee:	c9                   	leave  
  8019ef:	c3                   	ret    

008019f0 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019f0:	55                   	push   %ebp
  8019f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f9:	6a 00                	push   $0x0
  8019fb:	6a 00                	push   $0x0
  8019fd:	6a 00                	push   $0x0
  8019ff:	52                   	push   %edx
  801a00:	50                   	push   %eax
  801a01:	6a 28                	push   $0x28
  801a03:	e8 5b fb ff ff       	call   801563 <syscall>
  801a08:	83 c4 18             	add    $0x18,%esp
}
  801a0b:	c9                   	leave  
  801a0c:	c3                   	ret    

00801a0d <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801a0d:	55                   	push   %ebp
  801a0e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801a10:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a13:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a16:	8b 45 08             	mov    0x8(%ebp),%eax
  801a19:	6a 00                	push   $0x0
  801a1b:	51                   	push   %ecx
  801a1c:	ff 75 10             	pushl  0x10(%ebp)
  801a1f:	52                   	push   %edx
  801a20:	50                   	push   %eax
  801a21:	6a 29                	push   $0x29
  801a23:	e8 3b fb ff ff       	call   801563 <syscall>
  801a28:	83 c4 18             	add    $0x18,%esp
}
  801a2b:	c9                   	leave  
  801a2c:	c3                   	ret    

00801a2d <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a2d:	55                   	push   %ebp
  801a2e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a30:	6a 00                	push   $0x0
  801a32:	6a 00                	push   $0x0
  801a34:	ff 75 10             	pushl  0x10(%ebp)
  801a37:	ff 75 0c             	pushl  0xc(%ebp)
  801a3a:	ff 75 08             	pushl  0x8(%ebp)
  801a3d:	6a 12                	push   $0x12
  801a3f:	e8 1f fb ff ff       	call   801563 <syscall>
  801a44:	83 c4 18             	add    $0x18,%esp
	return ;
  801a47:	90                   	nop
}
  801a48:	c9                   	leave  
  801a49:	c3                   	ret    

00801a4a <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a4a:	55                   	push   %ebp
  801a4b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a4d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a50:	8b 45 08             	mov    0x8(%ebp),%eax
  801a53:	6a 00                	push   $0x0
  801a55:	6a 00                	push   $0x0
  801a57:	6a 00                	push   $0x0
  801a59:	52                   	push   %edx
  801a5a:	50                   	push   %eax
  801a5b:	6a 2a                	push   $0x2a
  801a5d:	e8 01 fb ff ff       	call   801563 <syscall>
  801a62:	83 c4 18             	add    $0x18,%esp
	return;
  801a65:	90                   	nop
}
  801a66:	c9                   	leave  
  801a67:	c3                   	ret    

00801a68 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a68:	55                   	push   %ebp
  801a69:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a6b:	6a 00                	push   $0x0
  801a6d:	6a 00                	push   $0x0
  801a6f:	6a 00                	push   $0x0
  801a71:	6a 00                	push   $0x0
  801a73:	6a 00                	push   $0x0
  801a75:	6a 2b                	push   $0x2b
  801a77:	e8 e7 fa ff ff       	call   801563 <syscall>
  801a7c:	83 c4 18             	add    $0x18,%esp
}
  801a7f:	c9                   	leave  
  801a80:	c3                   	ret    

00801a81 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a81:	55                   	push   %ebp
  801a82:	89 e5                	mov    %esp,%ebp
  801a84:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a87:	83 ec 04             	sub    $0x4,%esp
  801a8a:	68 e8 25 80 00       	push   $0x8025e8
  801a8f:	68 0a 01 00 00       	push   $0x10a
  801a94:	68 f8 25 80 00       	push   $0x8025f8
  801a99:	e8 12 e9 ff ff       	call   8003b0 <_panic>

00801a9e <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a9e:	55                   	push   %ebp
  801a9f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801aa1:	6a 00                	push   $0x0
  801aa3:	6a 00                	push   $0x0
  801aa5:	6a 00                	push   $0x0
  801aa7:	ff 75 0c             	pushl  0xc(%ebp)
  801aaa:	ff 75 08             	pushl  0x8(%ebp)
  801aad:	6a 33                	push   $0x33
  801aaf:	e8 af fa ff ff       	call   801563 <syscall>
  801ab4:	83 c4 18             	add    $0x18,%esp
	return;
  801ab7:	90                   	nop
}
  801ab8:	c9                   	leave  
  801ab9:	c3                   	ret    

00801aba <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801aba:	55                   	push   %ebp
  801abb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801abd:	6a 00                	push   $0x0
  801abf:	6a 00                	push   $0x0
  801ac1:	6a 00                	push   $0x0
  801ac3:	ff 75 0c             	pushl  0xc(%ebp)
  801ac6:	ff 75 08             	pushl  0x8(%ebp)
  801ac9:	6a 34                	push   $0x34
  801acb:	e8 93 fa ff ff       	call   801563 <syscall>
  801ad0:	83 c4 18             	add    $0x18,%esp
	return ;
  801ad3:	90                   	nop
}
  801ad4:	c9                   	leave  
  801ad5:	c3                   	ret    
  801ad6:	66 90                	xchg   %ax,%ax

00801ad8 <__udivdi3>:
  801ad8:	55                   	push   %ebp
  801ad9:	57                   	push   %edi
  801ada:	56                   	push   %esi
  801adb:	53                   	push   %ebx
  801adc:	83 ec 1c             	sub    $0x1c,%esp
  801adf:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801ae3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801ae7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801aeb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801aef:	89 ca                	mov    %ecx,%edx
  801af1:	89 f8                	mov    %edi,%eax
  801af3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801af7:	85 f6                	test   %esi,%esi
  801af9:	75 2d                	jne    801b28 <__udivdi3+0x50>
  801afb:	39 cf                	cmp    %ecx,%edi
  801afd:	77 65                	ja     801b64 <__udivdi3+0x8c>
  801aff:	89 fd                	mov    %edi,%ebp
  801b01:	85 ff                	test   %edi,%edi
  801b03:	75 0b                	jne    801b10 <__udivdi3+0x38>
  801b05:	b8 01 00 00 00       	mov    $0x1,%eax
  801b0a:	31 d2                	xor    %edx,%edx
  801b0c:	f7 f7                	div    %edi
  801b0e:	89 c5                	mov    %eax,%ebp
  801b10:	31 d2                	xor    %edx,%edx
  801b12:	89 c8                	mov    %ecx,%eax
  801b14:	f7 f5                	div    %ebp
  801b16:	89 c1                	mov    %eax,%ecx
  801b18:	89 d8                	mov    %ebx,%eax
  801b1a:	f7 f5                	div    %ebp
  801b1c:	89 cf                	mov    %ecx,%edi
  801b1e:	89 fa                	mov    %edi,%edx
  801b20:	83 c4 1c             	add    $0x1c,%esp
  801b23:	5b                   	pop    %ebx
  801b24:	5e                   	pop    %esi
  801b25:	5f                   	pop    %edi
  801b26:	5d                   	pop    %ebp
  801b27:	c3                   	ret    
  801b28:	39 ce                	cmp    %ecx,%esi
  801b2a:	77 28                	ja     801b54 <__udivdi3+0x7c>
  801b2c:	0f bd fe             	bsr    %esi,%edi
  801b2f:	83 f7 1f             	xor    $0x1f,%edi
  801b32:	75 40                	jne    801b74 <__udivdi3+0x9c>
  801b34:	39 ce                	cmp    %ecx,%esi
  801b36:	72 0a                	jb     801b42 <__udivdi3+0x6a>
  801b38:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801b3c:	0f 87 9e 00 00 00    	ja     801be0 <__udivdi3+0x108>
  801b42:	b8 01 00 00 00       	mov    $0x1,%eax
  801b47:	89 fa                	mov    %edi,%edx
  801b49:	83 c4 1c             	add    $0x1c,%esp
  801b4c:	5b                   	pop    %ebx
  801b4d:	5e                   	pop    %esi
  801b4e:	5f                   	pop    %edi
  801b4f:	5d                   	pop    %ebp
  801b50:	c3                   	ret    
  801b51:	8d 76 00             	lea    0x0(%esi),%esi
  801b54:	31 ff                	xor    %edi,%edi
  801b56:	31 c0                	xor    %eax,%eax
  801b58:	89 fa                	mov    %edi,%edx
  801b5a:	83 c4 1c             	add    $0x1c,%esp
  801b5d:	5b                   	pop    %ebx
  801b5e:	5e                   	pop    %esi
  801b5f:	5f                   	pop    %edi
  801b60:	5d                   	pop    %ebp
  801b61:	c3                   	ret    
  801b62:	66 90                	xchg   %ax,%ax
  801b64:	89 d8                	mov    %ebx,%eax
  801b66:	f7 f7                	div    %edi
  801b68:	31 ff                	xor    %edi,%edi
  801b6a:	89 fa                	mov    %edi,%edx
  801b6c:	83 c4 1c             	add    $0x1c,%esp
  801b6f:	5b                   	pop    %ebx
  801b70:	5e                   	pop    %esi
  801b71:	5f                   	pop    %edi
  801b72:	5d                   	pop    %ebp
  801b73:	c3                   	ret    
  801b74:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b79:	89 eb                	mov    %ebp,%ebx
  801b7b:	29 fb                	sub    %edi,%ebx
  801b7d:	89 f9                	mov    %edi,%ecx
  801b7f:	d3 e6                	shl    %cl,%esi
  801b81:	89 c5                	mov    %eax,%ebp
  801b83:	88 d9                	mov    %bl,%cl
  801b85:	d3 ed                	shr    %cl,%ebp
  801b87:	89 e9                	mov    %ebp,%ecx
  801b89:	09 f1                	or     %esi,%ecx
  801b8b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b8f:	89 f9                	mov    %edi,%ecx
  801b91:	d3 e0                	shl    %cl,%eax
  801b93:	89 c5                	mov    %eax,%ebp
  801b95:	89 d6                	mov    %edx,%esi
  801b97:	88 d9                	mov    %bl,%cl
  801b99:	d3 ee                	shr    %cl,%esi
  801b9b:	89 f9                	mov    %edi,%ecx
  801b9d:	d3 e2                	shl    %cl,%edx
  801b9f:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ba3:	88 d9                	mov    %bl,%cl
  801ba5:	d3 e8                	shr    %cl,%eax
  801ba7:	09 c2                	or     %eax,%edx
  801ba9:	89 d0                	mov    %edx,%eax
  801bab:	89 f2                	mov    %esi,%edx
  801bad:	f7 74 24 0c          	divl   0xc(%esp)
  801bb1:	89 d6                	mov    %edx,%esi
  801bb3:	89 c3                	mov    %eax,%ebx
  801bb5:	f7 e5                	mul    %ebp
  801bb7:	39 d6                	cmp    %edx,%esi
  801bb9:	72 19                	jb     801bd4 <__udivdi3+0xfc>
  801bbb:	74 0b                	je     801bc8 <__udivdi3+0xf0>
  801bbd:	89 d8                	mov    %ebx,%eax
  801bbf:	31 ff                	xor    %edi,%edi
  801bc1:	e9 58 ff ff ff       	jmp    801b1e <__udivdi3+0x46>
  801bc6:	66 90                	xchg   %ax,%ax
  801bc8:	8b 54 24 08          	mov    0x8(%esp),%edx
  801bcc:	89 f9                	mov    %edi,%ecx
  801bce:	d3 e2                	shl    %cl,%edx
  801bd0:	39 c2                	cmp    %eax,%edx
  801bd2:	73 e9                	jae    801bbd <__udivdi3+0xe5>
  801bd4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801bd7:	31 ff                	xor    %edi,%edi
  801bd9:	e9 40 ff ff ff       	jmp    801b1e <__udivdi3+0x46>
  801bde:	66 90                	xchg   %ax,%ax
  801be0:	31 c0                	xor    %eax,%eax
  801be2:	e9 37 ff ff ff       	jmp    801b1e <__udivdi3+0x46>
  801be7:	90                   	nop

00801be8 <__umoddi3>:
  801be8:	55                   	push   %ebp
  801be9:	57                   	push   %edi
  801bea:	56                   	push   %esi
  801beb:	53                   	push   %ebx
  801bec:	83 ec 1c             	sub    $0x1c,%esp
  801bef:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801bf3:	8b 74 24 34          	mov    0x34(%esp),%esi
  801bf7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801bfb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801bff:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801c03:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801c07:	89 f3                	mov    %esi,%ebx
  801c09:	89 fa                	mov    %edi,%edx
  801c0b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c0f:	89 34 24             	mov    %esi,(%esp)
  801c12:	85 c0                	test   %eax,%eax
  801c14:	75 1a                	jne    801c30 <__umoddi3+0x48>
  801c16:	39 f7                	cmp    %esi,%edi
  801c18:	0f 86 a2 00 00 00    	jbe    801cc0 <__umoddi3+0xd8>
  801c1e:	89 c8                	mov    %ecx,%eax
  801c20:	89 f2                	mov    %esi,%edx
  801c22:	f7 f7                	div    %edi
  801c24:	89 d0                	mov    %edx,%eax
  801c26:	31 d2                	xor    %edx,%edx
  801c28:	83 c4 1c             	add    $0x1c,%esp
  801c2b:	5b                   	pop    %ebx
  801c2c:	5e                   	pop    %esi
  801c2d:	5f                   	pop    %edi
  801c2e:	5d                   	pop    %ebp
  801c2f:	c3                   	ret    
  801c30:	39 f0                	cmp    %esi,%eax
  801c32:	0f 87 ac 00 00 00    	ja     801ce4 <__umoddi3+0xfc>
  801c38:	0f bd e8             	bsr    %eax,%ebp
  801c3b:	83 f5 1f             	xor    $0x1f,%ebp
  801c3e:	0f 84 ac 00 00 00    	je     801cf0 <__umoddi3+0x108>
  801c44:	bf 20 00 00 00       	mov    $0x20,%edi
  801c49:	29 ef                	sub    %ebp,%edi
  801c4b:	89 fe                	mov    %edi,%esi
  801c4d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801c51:	89 e9                	mov    %ebp,%ecx
  801c53:	d3 e0                	shl    %cl,%eax
  801c55:	89 d7                	mov    %edx,%edi
  801c57:	89 f1                	mov    %esi,%ecx
  801c59:	d3 ef                	shr    %cl,%edi
  801c5b:	09 c7                	or     %eax,%edi
  801c5d:	89 e9                	mov    %ebp,%ecx
  801c5f:	d3 e2                	shl    %cl,%edx
  801c61:	89 14 24             	mov    %edx,(%esp)
  801c64:	89 d8                	mov    %ebx,%eax
  801c66:	d3 e0                	shl    %cl,%eax
  801c68:	89 c2                	mov    %eax,%edx
  801c6a:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c6e:	d3 e0                	shl    %cl,%eax
  801c70:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c74:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c78:	89 f1                	mov    %esi,%ecx
  801c7a:	d3 e8                	shr    %cl,%eax
  801c7c:	09 d0                	or     %edx,%eax
  801c7e:	d3 eb                	shr    %cl,%ebx
  801c80:	89 da                	mov    %ebx,%edx
  801c82:	f7 f7                	div    %edi
  801c84:	89 d3                	mov    %edx,%ebx
  801c86:	f7 24 24             	mull   (%esp)
  801c89:	89 c6                	mov    %eax,%esi
  801c8b:	89 d1                	mov    %edx,%ecx
  801c8d:	39 d3                	cmp    %edx,%ebx
  801c8f:	0f 82 87 00 00 00    	jb     801d1c <__umoddi3+0x134>
  801c95:	0f 84 91 00 00 00    	je     801d2c <__umoddi3+0x144>
  801c9b:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c9f:	29 f2                	sub    %esi,%edx
  801ca1:	19 cb                	sbb    %ecx,%ebx
  801ca3:	89 d8                	mov    %ebx,%eax
  801ca5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801ca9:	d3 e0                	shl    %cl,%eax
  801cab:	89 e9                	mov    %ebp,%ecx
  801cad:	d3 ea                	shr    %cl,%edx
  801caf:	09 d0                	or     %edx,%eax
  801cb1:	89 e9                	mov    %ebp,%ecx
  801cb3:	d3 eb                	shr    %cl,%ebx
  801cb5:	89 da                	mov    %ebx,%edx
  801cb7:	83 c4 1c             	add    $0x1c,%esp
  801cba:	5b                   	pop    %ebx
  801cbb:	5e                   	pop    %esi
  801cbc:	5f                   	pop    %edi
  801cbd:	5d                   	pop    %ebp
  801cbe:	c3                   	ret    
  801cbf:	90                   	nop
  801cc0:	89 fd                	mov    %edi,%ebp
  801cc2:	85 ff                	test   %edi,%edi
  801cc4:	75 0b                	jne    801cd1 <__umoddi3+0xe9>
  801cc6:	b8 01 00 00 00       	mov    $0x1,%eax
  801ccb:	31 d2                	xor    %edx,%edx
  801ccd:	f7 f7                	div    %edi
  801ccf:	89 c5                	mov    %eax,%ebp
  801cd1:	89 f0                	mov    %esi,%eax
  801cd3:	31 d2                	xor    %edx,%edx
  801cd5:	f7 f5                	div    %ebp
  801cd7:	89 c8                	mov    %ecx,%eax
  801cd9:	f7 f5                	div    %ebp
  801cdb:	89 d0                	mov    %edx,%eax
  801cdd:	e9 44 ff ff ff       	jmp    801c26 <__umoddi3+0x3e>
  801ce2:	66 90                	xchg   %ax,%ax
  801ce4:	89 c8                	mov    %ecx,%eax
  801ce6:	89 f2                	mov    %esi,%edx
  801ce8:	83 c4 1c             	add    $0x1c,%esp
  801ceb:	5b                   	pop    %ebx
  801cec:	5e                   	pop    %esi
  801ced:	5f                   	pop    %edi
  801cee:	5d                   	pop    %ebp
  801cef:	c3                   	ret    
  801cf0:	3b 04 24             	cmp    (%esp),%eax
  801cf3:	72 06                	jb     801cfb <__umoddi3+0x113>
  801cf5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801cf9:	77 0f                	ja     801d0a <__umoddi3+0x122>
  801cfb:	89 f2                	mov    %esi,%edx
  801cfd:	29 f9                	sub    %edi,%ecx
  801cff:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801d03:	89 14 24             	mov    %edx,(%esp)
  801d06:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801d0a:	8b 44 24 04          	mov    0x4(%esp),%eax
  801d0e:	8b 14 24             	mov    (%esp),%edx
  801d11:	83 c4 1c             	add    $0x1c,%esp
  801d14:	5b                   	pop    %ebx
  801d15:	5e                   	pop    %esi
  801d16:	5f                   	pop    %edi
  801d17:	5d                   	pop    %ebp
  801d18:	c3                   	ret    
  801d19:	8d 76 00             	lea    0x0(%esi),%esi
  801d1c:	2b 04 24             	sub    (%esp),%eax
  801d1f:	19 fa                	sbb    %edi,%edx
  801d21:	89 d1                	mov    %edx,%ecx
  801d23:	89 c6                	mov    %eax,%esi
  801d25:	e9 71 ff ff ff       	jmp    801c9b <__umoddi3+0xb3>
  801d2a:	66 90                	xchg   %ax,%ax
  801d2c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801d30:	72 ea                	jb     801d1c <__umoddi3+0x134>
  801d32:	89 d9                	mov    %ebx,%ecx
  801d34:	e9 62 ff ff ff       	jmp    801c9b <__umoddi3+0xb3>
