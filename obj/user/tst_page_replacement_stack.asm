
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
  800049:	e8 18 16 00 00       	call   801666 <sys_calculate_free_frames>
  80004e:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages();
  800051:	e8 5b 16 00 00       	call   8016b1 <sys_pf_calculate_allocated_pages>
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
  800083:	68 20 1d 80 00       	push   $0x801d20
  800088:	6a 03                	push   $0x3
  80008a:	e8 00 06 00 00       	call   80068f <cprintf_colored>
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
  8000af:	68 5c 1d 80 00       	push   $0x801d5c
  8000b4:	6a 1a                	push   $0x1a
  8000b6:	68 8c 1d 80 00       	push   $0x801d8c
  8000bb:	e8 d4 02 00 00       	call   800394 <_panic>
		arr[i] = -1 ;


	cprintf_colored(TEXT_cyan, "%~\nchecking REPLACEMENT fault handling of STACK pages... \n");
	{
		for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8000c0:	81 45 f4 00 08 00 00 	addl   $0x800,-0xc(%ebp)
  8000c7:	81 7d f4 ff 9f 00 00 	cmpl   $0x9fff,-0xc(%ebp)
  8000ce:	7e cb                	jle    80009b <_main+0x63>
			if( arr[i] != -1) panic("modified stack page(s) not restored correctly");

		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  10) panic("Unexpected extra/less pages have been added to page file");
  8000d0:	e8 dc 15 00 00       	call   8016b1 <sys_pf_calculate_allocated_pages>
  8000d5:	2b 45 e8             	sub    -0x18(%ebp),%eax
  8000d8:	83 f8 0a             	cmp    $0xa,%eax
  8000db:	74 14                	je     8000f1 <_main+0xb9>
  8000dd:	83 ec 04             	sub    $0x4,%esp
  8000e0:	68 b0 1d 80 00       	push   $0x801db0
  8000e5:	6a 1c                	push   $0x1c
  8000e7:	68 8c 1d 80 00       	push   $0x801d8c
  8000ec:	e8 a3 02 00 00       	call   800394 <_panic>

		if( (freePages - (sys_calculate_free_frames() + sys_calculate_modified_frames())) != 0 ) panic("Extra memory are wrongly allocated... It's REplacement: expected that no extra frames are allocated");
  8000f1:	e8 70 15 00 00       	call   801666 <sys_calculate_free_frames>
  8000f6:	89 c3                	mov    %eax,%ebx
  8000f8:	e8 82 15 00 00       	call   80167f <sys_calculate_modified_frames>
  8000fd:	8d 14 03             	lea    (%ebx,%eax,1),%edx
  800100:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800103:	39 c2                	cmp    %eax,%edx
  800105:	74 14                	je     80011b <_main+0xe3>
  800107:	83 ec 04             	sub    $0x4,%esp
  80010a:	68 ec 1d 80 00       	push   $0x801dec
  80010f:	6a 1e                	push   $0x1e
  800111:	68 8c 1d 80 00       	push   $0x801d8c
  800116:	e8 79 02 00 00       	call   800394 <_panic>
	}//consider tables of PF, disk pages

	cprintf_colored(TEXT_light_green, "%~\nCongratulations: stack pages created, modified and read is completed successfully\n\n");
  80011b:	83 ec 08             	sub    $0x8,%esp
  80011e:	68 50 1e 80 00       	push   $0x801e50
  800123:	6a 0a                	push   $0xa
  800125:	e8 65 05 00 00       	call   80068f <cprintf_colored>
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
  80013f:	e8 ea 16 00 00       	call   80182e <sys_getenvindex>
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
  8001a4:	0f 84 b8 01 00 00    	je     800362 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001aa:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001b0:	bb e4 1f 80 00       	mov    $0x801fe4,%ebx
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
  8001e8:	e8 41 18 00 00       	call   801a2e <sys_utilities>
  8001ed:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001f0:	e8 c1 13 00 00       	call   8015b6 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001f5:	83 ec 0c             	sub    $0xc,%esp
  8001f8:	68 c0 1e 80 00       	push   $0x801ec0
  8001fd:	e8 60 04 00 00       	call   800662 <cprintf>
  800202:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800205:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800208:	85 c0                	test   %eax,%eax
  80020a:	74 58                	je     800264 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80020c:	e8 3b 18 00 00       	call   801a4c <sys_get_optimal_num_faults>
  800211:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800214:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80021a:	bb 48 20 80 00       	mov    $0x802048,%ebx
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
  800247:	e8 e2 17 00 00       	call   801a2e <sys_utilities>
  80024c:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80024f:	83 ec 08             	sub    $0x8,%esp
  800252:	ff 75 dc             	pushl  -0x24(%ebp)
  800255:	68 e8 1e 80 00       	push   $0x801ee8
  80025a:	e8 03 04 00 00       	call   800662 <cprintf>
  80025f:	83 c4 10             	add    $0x10,%esp
  800262:	eb 59                	jmp    8002bd <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800264:	a1 20 30 80 00       	mov    0x803020,%eax
  800269:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80026f:	a1 20 30 80 00       	mov    0x803020,%eax
  800274:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80027a:	83 ec 04             	sub    $0x4,%esp
  80027d:	52                   	push   %edx
  80027e:	50                   	push   %eax
  80027f:	68 0c 1f 80 00       	push   $0x801f0c
  800284:	e8 d9 03 00 00       	call   800662 <cprintf>
  800289:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80028c:	a1 20 30 80 00       	mov    0x803020,%eax
  800291:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800297:	a1 20 30 80 00       	mov    0x803020,%eax
  80029c:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8002a2:	a1 20 30 80 00       	mov    0x803020,%eax
  8002a7:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002ad:	51                   	push   %ecx
  8002ae:	52                   	push   %edx
  8002af:	50                   	push   %eax
  8002b0:	68 34 1f 80 00       	push   $0x801f34
  8002b5:	e8 a8 03 00 00       	call   800662 <cprintf>
  8002ba:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8002bd:	a1 20 30 80 00       	mov    0x803020,%eax
  8002c2:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8002c8:	83 ec 08             	sub    $0x8,%esp
  8002cb:	50                   	push   %eax
  8002cc:	68 8c 1f 80 00       	push   $0x801f8c
  8002d1:	e8 8c 03 00 00       	call   800662 <cprintf>
  8002d6:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8002d9:	83 ec 0c             	sub    $0xc,%esp
  8002dc:	68 a0 1f 80 00       	push   $0x801fa0
  8002e1:	e8 7c 03 00 00       	call   800662 <cprintf>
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
  80030b:	68 b7 1f 80 00       	push   $0x801fb7
  800310:	e8 4d 03 00 00       	call   800662 <cprintf>
  800315:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800318:	ff 45 e4             	incl   -0x1c(%ebp)
  80031b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80031f:	7e d1                	jle    8002f2 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800321:	83 ec 0c             	sub    $0xc,%esp
  800324:	68 c6 1f 80 00       	push   $0x801fc6
  800329:	e8 34 03 00 00       	call   800662 <cprintf>
  80032e:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800331:	a1 20 30 80 00       	mov    0x803020,%eax
  800336:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80033c:	83 ec 08             	sub    $0x8,%esp
  80033f:	50                   	push   %eax
  800340:	68 ca 1f 80 00       	push   $0x801fca
  800345:	e8 18 03 00 00       	call   800662 <cprintf>
  80034a:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80034d:	83 ec 0c             	sub    $0xc,%esp
  800350:	68 c0 1e 80 00       	push   $0x801ec0
  800355:	e8 08 03 00 00       	call   800662 <cprintf>
  80035a:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80035d:	e8 6e 12 00 00       	call   8015d0 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800362:	e8 1f 00 00 00       	call   800386 <exit>
}
  800367:	90                   	nop
  800368:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80036b:	5b                   	pop    %ebx
  80036c:	5e                   	pop    %esi
  80036d:	5f                   	pop    %edi
  80036e:	5d                   	pop    %ebp
  80036f:	c3                   	ret    

00800370 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800370:	55                   	push   %ebp
  800371:	89 e5                	mov    %esp,%ebp
  800373:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800376:	83 ec 0c             	sub    $0xc,%esp
  800379:	6a 00                	push   $0x0
  80037b:	e8 7a 14 00 00       	call   8017fa <sys_destroy_env>
  800380:	83 c4 10             	add    $0x10,%esp
}
  800383:	90                   	nop
  800384:	c9                   	leave  
  800385:	c3                   	ret    

00800386 <exit>:

void
exit(void)
{
  800386:	55                   	push   %ebp
  800387:	89 e5                	mov    %esp,%ebp
  800389:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80038c:	e8 cf 14 00 00       	call   801860 <sys_exit_env>
}
  800391:	90                   	nop
  800392:	c9                   	leave  
  800393:	c3                   	ret    

00800394 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800394:	55                   	push   %ebp
  800395:	89 e5                	mov    %esp,%ebp
  800397:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80039a:	8d 45 10             	lea    0x10(%ebp),%eax
  80039d:	83 c0 04             	add    $0x4,%eax
  8003a0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003a3:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  8003a8:	85 c0                	test   %eax,%eax
  8003aa:	74 16                	je     8003c2 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003ac:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  8003b1:	83 ec 08             	sub    $0x8,%esp
  8003b4:	50                   	push   %eax
  8003b5:	68 ac 20 80 00       	push   $0x8020ac
  8003ba:	e8 a3 02 00 00       	call   800662 <cprintf>
  8003bf:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8003c2:	a1 04 30 80 00       	mov    0x803004,%eax
  8003c7:	83 ec 0c             	sub    $0xc,%esp
  8003ca:	ff 75 0c             	pushl  0xc(%ebp)
  8003cd:	ff 75 08             	pushl  0x8(%ebp)
  8003d0:	50                   	push   %eax
  8003d1:	68 b4 20 80 00       	push   $0x8020b4
  8003d6:	6a 74                	push   $0x74
  8003d8:	e8 b2 02 00 00       	call   80068f <cprintf_colored>
  8003dd:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8003e0:	8b 45 10             	mov    0x10(%ebp),%eax
  8003e3:	83 ec 08             	sub    $0x8,%esp
  8003e6:	ff 75 f4             	pushl  -0xc(%ebp)
  8003e9:	50                   	push   %eax
  8003ea:	e8 04 02 00 00       	call   8005f3 <vcprintf>
  8003ef:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8003f2:	83 ec 08             	sub    $0x8,%esp
  8003f5:	6a 00                	push   $0x0
  8003f7:	68 dc 20 80 00       	push   $0x8020dc
  8003fc:	e8 f2 01 00 00       	call   8005f3 <vcprintf>
  800401:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800404:	e8 7d ff ff ff       	call   800386 <exit>

	// should not return here
	while (1) ;
  800409:	eb fe                	jmp    800409 <_panic+0x75>

0080040b <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80040b:	55                   	push   %ebp
  80040c:	89 e5                	mov    %esp,%ebp
  80040e:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800411:	a1 20 30 80 00       	mov    0x803020,%eax
  800416:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80041c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80041f:	39 c2                	cmp    %eax,%edx
  800421:	74 14                	je     800437 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800423:	83 ec 04             	sub    $0x4,%esp
  800426:	68 e0 20 80 00       	push   $0x8020e0
  80042b:	6a 26                	push   $0x26
  80042d:	68 2c 21 80 00       	push   $0x80212c
  800432:	e8 5d ff ff ff       	call   800394 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800437:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80043e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800445:	e9 c5 00 00 00       	jmp    80050f <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80044a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80044d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800454:	8b 45 08             	mov    0x8(%ebp),%eax
  800457:	01 d0                	add    %edx,%eax
  800459:	8b 00                	mov    (%eax),%eax
  80045b:	85 c0                	test   %eax,%eax
  80045d:	75 08                	jne    800467 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80045f:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800462:	e9 a5 00 00 00       	jmp    80050c <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800467:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80046e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800475:	eb 69                	jmp    8004e0 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800477:	a1 20 30 80 00       	mov    0x803020,%eax
  80047c:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800482:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800485:	89 d0                	mov    %edx,%eax
  800487:	01 c0                	add    %eax,%eax
  800489:	01 d0                	add    %edx,%eax
  80048b:	c1 e0 03             	shl    $0x3,%eax
  80048e:	01 c8                	add    %ecx,%eax
  800490:	8a 40 04             	mov    0x4(%eax),%al
  800493:	84 c0                	test   %al,%al
  800495:	75 46                	jne    8004dd <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800497:	a1 20 30 80 00       	mov    0x803020,%eax
  80049c:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004a2:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004a5:	89 d0                	mov    %edx,%eax
  8004a7:	01 c0                	add    %eax,%eax
  8004a9:	01 d0                	add    %edx,%eax
  8004ab:	c1 e0 03             	shl    $0x3,%eax
  8004ae:	01 c8                	add    %ecx,%eax
  8004b0:	8b 00                	mov    (%eax),%eax
  8004b2:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004b5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004b8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8004bd:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8004bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004c2:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8004c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8004cc:	01 c8                	add    %ecx,%eax
  8004ce:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004d0:	39 c2                	cmp    %eax,%edx
  8004d2:	75 09                	jne    8004dd <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8004d4:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8004db:	eb 15                	jmp    8004f2 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004dd:	ff 45 e8             	incl   -0x18(%ebp)
  8004e0:	a1 20 30 80 00       	mov    0x803020,%eax
  8004e5:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8004eb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8004ee:	39 c2                	cmp    %eax,%edx
  8004f0:	77 85                	ja     800477 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8004f2:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8004f6:	75 14                	jne    80050c <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8004f8:	83 ec 04             	sub    $0x4,%esp
  8004fb:	68 38 21 80 00       	push   $0x802138
  800500:	6a 3a                	push   $0x3a
  800502:	68 2c 21 80 00       	push   $0x80212c
  800507:	e8 88 fe ff ff       	call   800394 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80050c:	ff 45 f0             	incl   -0x10(%ebp)
  80050f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800512:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800515:	0f 8c 2f ff ff ff    	jl     80044a <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80051b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800522:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800529:	eb 26                	jmp    800551 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80052b:	a1 20 30 80 00       	mov    0x803020,%eax
  800530:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800536:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800539:	89 d0                	mov    %edx,%eax
  80053b:	01 c0                	add    %eax,%eax
  80053d:	01 d0                	add    %edx,%eax
  80053f:	c1 e0 03             	shl    $0x3,%eax
  800542:	01 c8                	add    %ecx,%eax
  800544:	8a 40 04             	mov    0x4(%eax),%al
  800547:	3c 01                	cmp    $0x1,%al
  800549:	75 03                	jne    80054e <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80054b:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80054e:	ff 45 e0             	incl   -0x20(%ebp)
  800551:	a1 20 30 80 00       	mov    0x803020,%eax
  800556:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80055c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80055f:	39 c2                	cmp    %eax,%edx
  800561:	77 c8                	ja     80052b <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800563:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800566:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800569:	74 14                	je     80057f <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80056b:	83 ec 04             	sub    $0x4,%esp
  80056e:	68 8c 21 80 00       	push   $0x80218c
  800573:	6a 44                	push   $0x44
  800575:	68 2c 21 80 00       	push   $0x80212c
  80057a:	e8 15 fe ff ff       	call   800394 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80057f:	90                   	nop
  800580:	c9                   	leave  
  800581:	c3                   	ret    

00800582 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800582:	55                   	push   %ebp
  800583:	89 e5                	mov    %esp,%ebp
  800585:	53                   	push   %ebx
  800586:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800589:	8b 45 0c             	mov    0xc(%ebp),%eax
  80058c:	8b 00                	mov    (%eax),%eax
  80058e:	8d 48 01             	lea    0x1(%eax),%ecx
  800591:	8b 55 0c             	mov    0xc(%ebp),%edx
  800594:	89 0a                	mov    %ecx,(%edx)
  800596:	8b 55 08             	mov    0x8(%ebp),%edx
  800599:	88 d1                	mov    %dl,%cl
  80059b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80059e:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005a5:	8b 00                	mov    (%eax),%eax
  8005a7:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005ac:	75 30                	jne    8005de <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005ae:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  8005b4:	a0 40 30 80 00       	mov    0x803040,%al
  8005b9:	0f b6 c0             	movzbl %al,%eax
  8005bc:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005bf:	8b 09                	mov    (%ecx),%ecx
  8005c1:	89 cb                	mov    %ecx,%ebx
  8005c3:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005c6:	83 c1 08             	add    $0x8,%ecx
  8005c9:	52                   	push   %edx
  8005ca:	50                   	push   %eax
  8005cb:	53                   	push   %ebx
  8005cc:	51                   	push   %ecx
  8005cd:	e8 a0 0f 00 00       	call   801572 <sys_cputs>
  8005d2:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005d8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e1:	8b 40 04             	mov    0x4(%eax),%eax
  8005e4:	8d 50 01             	lea    0x1(%eax),%edx
  8005e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ea:	89 50 04             	mov    %edx,0x4(%eax)
}
  8005ed:	90                   	nop
  8005ee:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005f1:	c9                   	leave  
  8005f2:	c3                   	ret    

008005f3 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8005f3:	55                   	push   %ebp
  8005f4:	89 e5                	mov    %esp,%ebp
  8005f6:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8005fc:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800603:	00 00 00 
	b.cnt = 0;
  800606:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80060d:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800610:	ff 75 0c             	pushl  0xc(%ebp)
  800613:	ff 75 08             	pushl  0x8(%ebp)
  800616:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80061c:	50                   	push   %eax
  80061d:	68 82 05 80 00       	push   $0x800582
  800622:	e8 5a 02 00 00       	call   800881 <vprintfmt>
  800627:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80062a:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  800630:	a0 40 30 80 00       	mov    0x803040,%al
  800635:	0f b6 c0             	movzbl %al,%eax
  800638:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80063e:	52                   	push   %edx
  80063f:	50                   	push   %eax
  800640:	51                   	push   %ecx
  800641:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800647:	83 c0 08             	add    $0x8,%eax
  80064a:	50                   	push   %eax
  80064b:	e8 22 0f 00 00       	call   801572 <sys_cputs>
  800650:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800653:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80065a:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800660:	c9                   	leave  
  800661:	c3                   	ret    

00800662 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800662:	55                   	push   %ebp
  800663:	89 e5                	mov    %esp,%ebp
  800665:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800668:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80066f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800672:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800675:	8b 45 08             	mov    0x8(%ebp),%eax
  800678:	83 ec 08             	sub    $0x8,%esp
  80067b:	ff 75 f4             	pushl  -0xc(%ebp)
  80067e:	50                   	push   %eax
  80067f:	e8 6f ff ff ff       	call   8005f3 <vcprintf>
  800684:	83 c4 10             	add    $0x10,%esp
  800687:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80068a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80068d:	c9                   	leave  
  80068e:	c3                   	ret    

0080068f <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80068f:	55                   	push   %ebp
  800690:	89 e5                	mov    %esp,%ebp
  800692:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800695:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80069c:	8b 45 08             	mov    0x8(%ebp),%eax
  80069f:	c1 e0 08             	shl    $0x8,%eax
  8006a2:	a3 ac 31 a0 00       	mov    %eax,0xa031ac
	va_start(ap, fmt);
  8006a7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006aa:	83 c0 04             	add    $0x4,%eax
  8006ad:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006b3:	83 ec 08             	sub    $0x8,%esp
  8006b6:	ff 75 f4             	pushl  -0xc(%ebp)
  8006b9:	50                   	push   %eax
  8006ba:	e8 34 ff ff ff       	call   8005f3 <vcprintf>
  8006bf:	83 c4 10             	add    $0x10,%esp
  8006c2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006c5:	c7 05 ac 31 a0 00 00 	movl   $0x700,0xa031ac
  8006cc:	07 00 00 

	return cnt;
  8006cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006d2:	c9                   	leave  
  8006d3:	c3                   	ret    

008006d4 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006d4:	55                   	push   %ebp
  8006d5:	89 e5                	mov    %esp,%ebp
  8006d7:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8006da:	e8 d7 0e 00 00       	call   8015b6 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006df:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006e2:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8006e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e8:	83 ec 08             	sub    $0x8,%esp
  8006eb:	ff 75 f4             	pushl  -0xc(%ebp)
  8006ee:	50                   	push   %eax
  8006ef:	e8 ff fe ff ff       	call   8005f3 <vcprintf>
  8006f4:	83 c4 10             	add    $0x10,%esp
  8006f7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8006fa:	e8 d1 0e 00 00       	call   8015d0 <sys_unlock_cons>
	return cnt;
  8006ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800702:	c9                   	leave  
  800703:	c3                   	ret    

00800704 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800704:	55                   	push   %ebp
  800705:	89 e5                	mov    %esp,%ebp
  800707:	53                   	push   %ebx
  800708:	83 ec 14             	sub    $0x14,%esp
  80070b:	8b 45 10             	mov    0x10(%ebp),%eax
  80070e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800711:	8b 45 14             	mov    0x14(%ebp),%eax
  800714:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800717:	8b 45 18             	mov    0x18(%ebp),%eax
  80071a:	ba 00 00 00 00       	mov    $0x0,%edx
  80071f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800722:	77 55                	ja     800779 <printnum+0x75>
  800724:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800727:	72 05                	jb     80072e <printnum+0x2a>
  800729:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80072c:	77 4b                	ja     800779 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80072e:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800731:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800734:	8b 45 18             	mov    0x18(%ebp),%eax
  800737:	ba 00 00 00 00       	mov    $0x0,%edx
  80073c:	52                   	push   %edx
  80073d:	50                   	push   %eax
  80073e:	ff 75 f4             	pushl  -0xc(%ebp)
  800741:	ff 75 f0             	pushl  -0x10(%ebp)
  800744:	e8 73 13 00 00       	call   801abc <__udivdi3>
  800749:	83 c4 10             	add    $0x10,%esp
  80074c:	83 ec 04             	sub    $0x4,%esp
  80074f:	ff 75 20             	pushl  0x20(%ebp)
  800752:	53                   	push   %ebx
  800753:	ff 75 18             	pushl  0x18(%ebp)
  800756:	52                   	push   %edx
  800757:	50                   	push   %eax
  800758:	ff 75 0c             	pushl  0xc(%ebp)
  80075b:	ff 75 08             	pushl  0x8(%ebp)
  80075e:	e8 a1 ff ff ff       	call   800704 <printnum>
  800763:	83 c4 20             	add    $0x20,%esp
  800766:	eb 1a                	jmp    800782 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800768:	83 ec 08             	sub    $0x8,%esp
  80076b:	ff 75 0c             	pushl  0xc(%ebp)
  80076e:	ff 75 20             	pushl  0x20(%ebp)
  800771:	8b 45 08             	mov    0x8(%ebp),%eax
  800774:	ff d0                	call   *%eax
  800776:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800779:	ff 4d 1c             	decl   0x1c(%ebp)
  80077c:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800780:	7f e6                	jg     800768 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800782:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800785:	bb 00 00 00 00       	mov    $0x0,%ebx
  80078a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80078d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800790:	53                   	push   %ebx
  800791:	51                   	push   %ecx
  800792:	52                   	push   %edx
  800793:	50                   	push   %eax
  800794:	e8 33 14 00 00       	call   801bcc <__umoddi3>
  800799:	83 c4 10             	add    $0x10,%esp
  80079c:	05 f4 23 80 00       	add    $0x8023f4,%eax
  8007a1:	8a 00                	mov    (%eax),%al
  8007a3:	0f be c0             	movsbl %al,%eax
  8007a6:	83 ec 08             	sub    $0x8,%esp
  8007a9:	ff 75 0c             	pushl  0xc(%ebp)
  8007ac:	50                   	push   %eax
  8007ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b0:	ff d0                	call   *%eax
  8007b2:	83 c4 10             	add    $0x10,%esp
}
  8007b5:	90                   	nop
  8007b6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007b9:	c9                   	leave  
  8007ba:	c3                   	ret    

008007bb <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007bb:	55                   	push   %ebp
  8007bc:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007be:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007c2:	7e 1c                	jle    8007e0 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c7:	8b 00                	mov    (%eax),%eax
  8007c9:	8d 50 08             	lea    0x8(%eax),%edx
  8007cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cf:	89 10                	mov    %edx,(%eax)
  8007d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d4:	8b 00                	mov    (%eax),%eax
  8007d6:	83 e8 08             	sub    $0x8,%eax
  8007d9:	8b 50 04             	mov    0x4(%eax),%edx
  8007dc:	8b 00                	mov    (%eax),%eax
  8007de:	eb 40                	jmp    800820 <getuint+0x65>
	else if (lflag)
  8007e0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007e4:	74 1e                	je     800804 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8007e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e9:	8b 00                	mov    (%eax),%eax
  8007eb:	8d 50 04             	lea    0x4(%eax),%edx
  8007ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f1:	89 10                	mov    %edx,(%eax)
  8007f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f6:	8b 00                	mov    (%eax),%eax
  8007f8:	83 e8 04             	sub    $0x4,%eax
  8007fb:	8b 00                	mov    (%eax),%eax
  8007fd:	ba 00 00 00 00       	mov    $0x0,%edx
  800802:	eb 1c                	jmp    800820 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800804:	8b 45 08             	mov    0x8(%ebp),%eax
  800807:	8b 00                	mov    (%eax),%eax
  800809:	8d 50 04             	lea    0x4(%eax),%edx
  80080c:	8b 45 08             	mov    0x8(%ebp),%eax
  80080f:	89 10                	mov    %edx,(%eax)
  800811:	8b 45 08             	mov    0x8(%ebp),%eax
  800814:	8b 00                	mov    (%eax),%eax
  800816:	83 e8 04             	sub    $0x4,%eax
  800819:	8b 00                	mov    (%eax),%eax
  80081b:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800820:	5d                   	pop    %ebp
  800821:	c3                   	ret    

00800822 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800822:	55                   	push   %ebp
  800823:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800825:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800829:	7e 1c                	jle    800847 <getint+0x25>
		return va_arg(*ap, long long);
  80082b:	8b 45 08             	mov    0x8(%ebp),%eax
  80082e:	8b 00                	mov    (%eax),%eax
  800830:	8d 50 08             	lea    0x8(%eax),%edx
  800833:	8b 45 08             	mov    0x8(%ebp),%eax
  800836:	89 10                	mov    %edx,(%eax)
  800838:	8b 45 08             	mov    0x8(%ebp),%eax
  80083b:	8b 00                	mov    (%eax),%eax
  80083d:	83 e8 08             	sub    $0x8,%eax
  800840:	8b 50 04             	mov    0x4(%eax),%edx
  800843:	8b 00                	mov    (%eax),%eax
  800845:	eb 38                	jmp    80087f <getint+0x5d>
	else if (lflag)
  800847:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80084b:	74 1a                	je     800867 <getint+0x45>
		return va_arg(*ap, long);
  80084d:	8b 45 08             	mov    0x8(%ebp),%eax
  800850:	8b 00                	mov    (%eax),%eax
  800852:	8d 50 04             	lea    0x4(%eax),%edx
  800855:	8b 45 08             	mov    0x8(%ebp),%eax
  800858:	89 10                	mov    %edx,(%eax)
  80085a:	8b 45 08             	mov    0x8(%ebp),%eax
  80085d:	8b 00                	mov    (%eax),%eax
  80085f:	83 e8 04             	sub    $0x4,%eax
  800862:	8b 00                	mov    (%eax),%eax
  800864:	99                   	cltd   
  800865:	eb 18                	jmp    80087f <getint+0x5d>
	else
		return va_arg(*ap, int);
  800867:	8b 45 08             	mov    0x8(%ebp),%eax
  80086a:	8b 00                	mov    (%eax),%eax
  80086c:	8d 50 04             	lea    0x4(%eax),%edx
  80086f:	8b 45 08             	mov    0x8(%ebp),%eax
  800872:	89 10                	mov    %edx,(%eax)
  800874:	8b 45 08             	mov    0x8(%ebp),%eax
  800877:	8b 00                	mov    (%eax),%eax
  800879:	83 e8 04             	sub    $0x4,%eax
  80087c:	8b 00                	mov    (%eax),%eax
  80087e:	99                   	cltd   
}
  80087f:	5d                   	pop    %ebp
  800880:	c3                   	ret    

00800881 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800881:	55                   	push   %ebp
  800882:	89 e5                	mov    %esp,%ebp
  800884:	56                   	push   %esi
  800885:	53                   	push   %ebx
  800886:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800889:	eb 17                	jmp    8008a2 <vprintfmt+0x21>
			if (ch == '\0')
  80088b:	85 db                	test   %ebx,%ebx
  80088d:	0f 84 c1 03 00 00    	je     800c54 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800893:	83 ec 08             	sub    $0x8,%esp
  800896:	ff 75 0c             	pushl  0xc(%ebp)
  800899:	53                   	push   %ebx
  80089a:	8b 45 08             	mov    0x8(%ebp),%eax
  80089d:	ff d0                	call   *%eax
  80089f:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8008a5:	8d 50 01             	lea    0x1(%eax),%edx
  8008a8:	89 55 10             	mov    %edx,0x10(%ebp)
  8008ab:	8a 00                	mov    (%eax),%al
  8008ad:	0f b6 d8             	movzbl %al,%ebx
  8008b0:	83 fb 25             	cmp    $0x25,%ebx
  8008b3:	75 d6                	jne    80088b <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008b5:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008b9:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008c0:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008c7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008ce:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8008d8:	8d 50 01             	lea    0x1(%eax),%edx
  8008db:	89 55 10             	mov    %edx,0x10(%ebp)
  8008de:	8a 00                	mov    (%eax),%al
  8008e0:	0f b6 d8             	movzbl %al,%ebx
  8008e3:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8008e6:	83 f8 5b             	cmp    $0x5b,%eax
  8008e9:	0f 87 3d 03 00 00    	ja     800c2c <vprintfmt+0x3ab>
  8008ef:	8b 04 85 18 24 80 00 	mov    0x802418(,%eax,4),%eax
  8008f6:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8008f8:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8008fc:	eb d7                	jmp    8008d5 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8008fe:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800902:	eb d1                	jmp    8008d5 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800904:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80090b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80090e:	89 d0                	mov    %edx,%eax
  800910:	c1 e0 02             	shl    $0x2,%eax
  800913:	01 d0                	add    %edx,%eax
  800915:	01 c0                	add    %eax,%eax
  800917:	01 d8                	add    %ebx,%eax
  800919:	83 e8 30             	sub    $0x30,%eax
  80091c:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80091f:	8b 45 10             	mov    0x10(%ebp),%eax
  800922:	8a 00                	mov    (%eax),%al
  800924:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800927:	83 fb 2f             	cmp    $0x2f,%ebx
  80092a:	7e 3e                	jle    80096a <vprintfmt+0xe9>
  80092c:	83 fb 39             	cmp    $0x39,%ebx
  80092f:	7f 39                	jg     80096a <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800931:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800934:	eb d5                	jmp    80090b <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800936:	8b 45 14             	mov    0x14(%ebp),%eax
  800939:	83 c0 04             	add    $0x4,%eax
  80093c:	89 45 14             	mov    %eax,0x14(%ebp)
  80093f:	8b 45 14             	mov    0x14(%ebp),%eax
  800942:	83 e8 04             	sub    $0x4,%eax
  800945:	8b 00                	mov    (%eax),%eax
  800947:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80094a:	eb 1f                	jmp    80096b <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80094c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800950:	79 83                	jns    8008d5 <vprintfmt+0x54>
				width = 0;
  800952:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800959:	e9 77 ff ff ff       	jmp    8008d5 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80095e:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800965:	e9 6b ff ff ff       	jmp    8008d5 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80096a:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80096b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80096f:	0f 89 60 ff ff ff    	jns    8008d5 <vprintfmt+0x54>
				width = precision, precision = -1;
  800975:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800978:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80097b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800982:	e9 4e ff ff ff       	jmp    8008d5 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800987:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80098a:	e9 46 ff ff ff       	jmp    8008d5 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80098f:	8b 45 14             	mov    0x14(%ebp),%eax
  800992:	83 c0 04             	add    $0x4,%eax
  800995:	89 45 14             	mov    %eax,0x14(%ebp)
  800998:	8b 45 14             	mov    0x14(%ebp),%eax
  80099b:	83 e8 04             	sub    $0x4,%eax
  80099e:	8b 00                	mov    (%eax),%eax
  8009a0:	83 ec 08             	sub    $0x8,%esp
  8009a3:	ff 75 0c             	pushl  0xc(%ebp)
  8009a6:	50                   	push   %eax
  8009a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009aa:	ff d0                	call   *%eax
  8009ac:	83 c4 10             	add    $0x10,%esp
			break;
  8009af:	e9 9b 02 00 00       	jmp    800c4f <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009b4:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b7:	83 c0 04             	add    $0x4,%eax
  8009ba:	89 45 14             	mov    %eax,0x14(%ebp)
  8009bd:	8b 45 14             	mov    0x14(%ebp),%eax
  8009c0:	83 e8 04             	sub    $0x4,%eax
  8009c3:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009c5:	85 db                	test   %ebx,%ebx
  8009c7:	79 02                	jns    8009cb <vprintfmt+0x14a>
				err = -err;
  8009c9:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009cb:	83 fb 64             	cmp    $0x64,%ebx
  8009ce:	7f 0b                	jg     8009db <vprintfmt+0x15a>
  8009d0:	8b 34 9d 60 22 80 00 	mov    0x802260(,%ebx,4),%esi
  8009d7:	85 f6                	test   %esi,%esi
  8009d9:	75 19                	jne    8009f4 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009db:	53                   	push   %ebx
  8009dc:	68 05 24 80 00       	push   $0x802405
  8009e1:	ff 75 0c             	pushl  0xc(%ebp)
  8009e4:	ff 75 08             	pushl  0x8(%ebp)
  8009e7:	e8 70 02 00 00       	call   800c5c <printfmt>
  8009ec:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8009ef:	e9 5b 02 00 00       	jmp    800c4f <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8009f4:	56                   	push   %esi
  8009f5:	68 0e 24 80 00       	push   $0x80240e
  8009fa:	ff 75 0c             	pushl  0xc(%ebp)
  8009fd:	ff 75 08             	pushl  0x8(%ebp)
  800a00:	e8 57 02 00 00       	call   800c5c <printfmt>
  800a05:	83 c4 10             	add    $0x10,%esp
			break;
  800a08:	e9 42 02 00 00       	jmp    800c4f <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a0d:	8b 45 14             	mov    0x14(%ebp),%eax
  800a10:	83 c0 04             	add    $0x4,%eax
  800a13:	89 45 14             	mov    %eax,0x14(%ebp)
  800a16:	8b 45 14             	mov    0x14(%ebp),%eax
  800a19:	83 e8 04             	sub    $0x4,%eax
  800a1c:	8b 30                	mov    (%eax),%esi
  800a1e:	85 f6                	test   %esi,%esi
  800a20:	75 05                	jne    800a27 <vprintfmt+0x1a6>
				p = "(null)";
  800a22:	be 11 24 80 00       	mov    $0x802411,%esi
			if (width > 0 && padc != '-')
  800a27:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a2b:	7e 6d                	jle    800a9a <vprintfmt+0x219>
  800a2d:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a31:	74 67                	je     800a9a <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a33:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a36:	83 ec 08             	sub    $0x8,%esp
  800a39:	50                   	push   %eax
  800a3a:	56                   	push   %esi
  800a3b:	e8 1e 03 00 00       	call   800d5e <strnlen>
  800a40:	83 c4 10             	add    $0x10,%esp
  800a43:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a46:	eb 16                	jmp    800a5e <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a48:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a4c:	83 ec 08             	sub    $0x8,%esp
  800a4f:	ff 75 0c             	pushl  0xc(%ebp)
  800a52:	50                   	push   %eax
  800a53:	8b 45 08             	mov    0x8(%ebp),%eax
  800a56:	ff d0                	call   *%eax
  800a58:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a5b:	ff 4d e4             	decl   -0x1c(%ebp)
  800a5e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a62:	7f e4                	jg     800a48 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a64:	eb 34                	jmp    800a9a <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a66:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a6a:	74 1c                	je     800a88 <vprintfmt+0x207>
  800a6c:	83 fb 1f             	cmp    $0x1f,%ebx
  800a6f:	7e 05                	jle    800a76 <vprintfmt+0x1f5>
  800a71:	83 fb 7e             	cmp    $0x7e,%ebx
  800a74:	7e 12                	jle    800a88 <vprintfmt+0x207>
					putch('?', putdat);
  800a76:	83 ec 08             	sub    $0x8,%esp
  800a79:	ff 75 0c             	pushl  0xc(%ebp)
  800a7c:	6a 3f                	push   $0x3f
  800a7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a81:	ff d0                	call   *%eax
  800a83:	83 c4 10             	add    $0x10,%esp
  800a86:	eb 0f                	jmp    800a97 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a88:	83 ec 08             	sub    $0x8,%esp
  800a8b:	ff 75 0c             	pushl  0xc(%ebp)
  800a8e:	53                   	push   %ebx
  800a8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a92:	ff d0                	call   *%eax
  800a94:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a97:	ff 4d e4             	decl   -0x1c(%ebp)
  800a9a:	89 f0                	mov    %esi,%eax
  800a9c:	8d 70 01             	lea    0x1(%eax),%esi
  800a9f:	8a 00                	mov    (%eax),%al
  800aa1:	0f be d8             	movsbl %al,%ebx
  800aa4:	85 db                	test   %ebx,%ebx
  800aa6:	74 24                	je     800acc <vprintfmt+0x24b>
  800aa8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800aac:	78 b8                	js     800a66 <vprintfmt+0x1e5>
  800aae:	ff 4d e0             	decl   -0x20(%ebp)
  800ab1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ab5:	79 af                	jns    800a66 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ab7:	eb 13                	jmp    800acc <vprintfmt+0x24b>
				putch(' ', putdat);
  800ab9:	83 ec 08             	sub    $0x8,%esp
  800abc:	ff 75 0c             	pushl  0xc(%ebp)
  800abf:	6a 20                	push   $0x20
  800ac1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac4:	ff d0                	call   *%eax
  800ac6:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ac9:	ff 4d e4             	decl   -0x1c(%ebp)
  800acc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ad0:	7f e7                	jg     800ab9 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800ad2:	e9 78 01 00 00       	jmp    800c4f <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800ad7:	83 ec 08             	sub    $0x8,%esp
  800ada:	ff 75 e8             	pushl  -0x18(%ebp)
  800add:	8d 45 14             	lea    0x14(%ebp),%eax
  800ae0:	50                   	push   %eax
  800ae1:	e8 3c fd ff ff       	call   800822 <getint>
  800ae6:	83 c4 10             	add    $0x10,%esp
  800ae9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800aec:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800aef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800af2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800af5:	85 d2                	test   %edx,%edx
  800af7:	79 23                	jns    800b1c <vprintfmt+0x29b>
				putch('-', putdat);
  800af9:	83 ec 08             	sub    $0x8,%esp
  800afc:	ff 75 0c             	pushl  0xc(%ebp)
  800aff:	6a 2d                	push   $0x2d
  800b01:	8b 45 08             	mov    0x8(%ebp),%eax
  800b04:	ff d0                	call   *%eax
  800b06:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b09:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b0c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b0f:	f7 d8                	neg    %eax
  800b11:	83 d2 00             	adc    $0x0,%edx
  800b14:	f7 da                	neg    %edx
  800b16:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b19:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b1c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b23:	e9 bc 00 00 00       	jmp    800be4 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b28:	83 ec 08             	sub    $0x8,%esp
  800b2b:	ff 75 e8             	pushl  -0x18(%ebp)
  800b2e:	8d 45 14             	lea    0x14(%ebp),%eax
  800b31:	50                   	push   %eax
  800b32:	e8 84 fc ff ff       	call   8007bb <getuint>
  800b37:	83 c4 10             	add    $0x10,%esp
  800b3a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b3d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b40:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b47:	e9 98 00 00 00       	jmp    800be4 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b4c:	83 ec 08             	sub    $0x8,%esp
  800b4f:	ff 75 0c             	pushl  0xc(%ebp)
  800b52:	6a 58                	push   $0x58
  800b54:	8b 45 08             	mov    0x8(%ebp),%eax
  800b57:	ff d0                	call   *%eax
  800b59:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b5c:	83 ec 08             	sub    $0x8,%esp
  800b5f:	ff 75 0c             	pushl  0xc(%ebp)
  800b62:	6a 58                	push   $0x58
  800b64:	8b 45 08             	mov    0x8(%ebp),%eax
  800b67:	ff d0                	call   *%eax
  800b69:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b6c:	83 ec 08             	sub    $0x8,%esp
  800b6f:	ff 75 0c             	pushl  0xc(%ebp)
  800b72:	6a 58                	push   $0x58
  800b74:	8b 45 08             	mov    0x8(%ebp),%eax
  800b77:	ff d0                	call   *%eax
  800b79:	83 c4 10             	add    $0x10,%esp
			break;
  800b7c:	e9 ce 00 00 00       	jmp    800c4f <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b81:	83 ec 08             	sub    $0x8,%esp
  800b84:	ff 75 0c             	pushl  0xc(%ebp)
  800b87:	6a 30                	push   $0x30
  800b89:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8c:	ff d0                	call   *%eax
  800b8e:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b91:	83 ec 08             	sub    $0x8,%esp
  800b94:	ff 75 0c             	pushl  0xc(%ebp)
  800b97:	6a 78                	push   $0x78
  800b99:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9c:	ff d0                	call   *%eax
  800b9e:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800ba1:	8b 45 14             	mov    0x14(%ebp),%eax
  800ba4:	83 c0 04             	add    $0x4,%eax
  800ba7:	89 45 14             	mov    %eax,0x14(%ebp)
  800baa:	8b 45 14             	mov    0x14(%ebp),%eax
  800bad:	83 e8 04             	sub    $0x4,%eax
  800bb0:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bb2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bb5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800bbc:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800bc3:	eb 1f                	jmp    800be4 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800bc5:	83 ec 08             	sub    $0x8,%esp
  800bc8:	ff 75 e8             	pushl  -0x18(%ebp)
  800bcb:	8d 45 14             	lea    0x14(%ebp),%eax
  800bce:	50                   	push   %eax
  800bcf:	e8 e7 fb ff ff       	call   8007bb <getuint>
  800bd4:	83 c4 10             	add    $0x10,%esp
  800bd7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bda:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800bdd:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800be4:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800be8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800beb:	83 ec 04             	sub    $0x4,%esp
  800bee:	52                   	push   %edx
  800bef:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bf2:	50                   	push   %eax
  800bf3:	ff 75 f4             	pushl  -0xc(%ebp)
  800bf6:	ff 75 f0             	pushl  -0x10(%ebp)
  800bf9:	ff 75 0c             	pushl  0xc(%ebp)
  800bfc:	ff 75 08             	pushl  0x8(%ebp)
  800bff:	e8 00 fb ff ff       	call   800704 <printnum>
  800c04:	83 c4 20             	add    $0x20,%esp
			break;
  800c07:	eb 46                	jmp    800c4f <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c09:	83 ec 08             	sub    $0x8,%esp
  800c0c:	ff 75 0c             	pushl  0xc(%ebp)
  800c0f:	53                   	push   %ebx
  800c10:	8b 45 08             	mov    0x8(%ebp),%eax
  800c13:	ff d0                	call   *%eax
  800c15:	83 c4 10             	add    $0x10,%esp
			break;
  800c18:	eb 35                	jmp    800c4f <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c1a:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800c21:	eb 2c                	jmp    800c4f <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c23:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800c2a:	eb 23                	jmp    800c4f <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c2c:	83 ec 08             	sub    $0x8,%esp
  800c2f:	ff 75 0c             	pushl  0xc(%ebp)
  800c32:	6a 25                	push   $0x25
  800c34:	8b 45 08             	mov    0x8(%ebp),%eax
  800c37:	ff d0                	call   *%eax
  800c39:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c3c:	ff 4d 10             	decl   0x10(%ebp)
  800c3f:	eb 03                	jmp    800c44 <vprintfmt+0x3c3>
  800c41:	ff 4d 10             	decl   0x10(%ebp)
  800c44:	8b 45 10             	mov    0x10(%ebp),%eax
  800c47:	48                   	dec    %eax
  800c48:	8a 00                	mov    (%eax),%al
  800c4a:	3c 25                	cmp    $0x25,%al
  800c4c:	75 f3                	jne    800c41 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c4e:	90                   	nop
		}
	}
  800c4f:	e9 35 fc ff ff       	jmp    800889 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c54:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c55:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c58:	5b                   	pop    %ebx
  800c59:	5e                   	pop    %esi
  800c5a:	5d                   	pop    %ebp
  800c5b:	c3                   	ret    

00800c5c <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c5c:	55                   	push   %ebp
  800c5d:	89 e5                	mov    %esp,%ebp
  800c5f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c62:	8d 45 10             	lea    0x10(%ebp),%eax
  800c65:	83 c0 04             	add    $0x4,%eax
  800c68:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c6b:	8b 45 10             	mov    0x10(%ebp),%eax
  800c6e:	ff 75 f4             	pushl  -0xc(%ebp)
  800c71:	50                   	push   %eax
  800c72:	ff 75 0c             	pushl  0xc(%ebp)
  800c75:	ff 75 08             	pushl  0x8(%ebp)
  800c78:	e8 04 fc ff ff       	call   800881 <vprintfmt>
  800c7d:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c80:	90                   	nop
  800c81:	c9                   	leave  
  800c82:	c3                   	ret    

00800c83 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c83:	55                   	push   %ebp
  800c84:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c86:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c89:	8b 40 08             	mov    0x8(%eax),%eax
  800c8c:	8d 50 01             	lea    0x1(%eax),%edx
  800c8f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c92:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c95:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c98:	8b 10                	mov    (%eax),%edx
  800c9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9d:	8b 40 04             	mov    0x4(%eax),%eax
  800ca0:	39 c2                	cmp    %eax,%edx
  800ca2:	73 12                	jae    800cb6 <sprintputch+0x33>
		*b->buf++ = ch;
  800ca4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca7:	8b 00                	mov    (%eax),%eax
  800ca9:	8d 48 01             	lea    0x1(%eax),%ecx
  800cac:	8b 55 0c             	mov    0xc(%ebp),%edx
  800caf:	89 0a                	mov    %ecx,(%edx)
  800cb1:	8b 55 08             	mov    0x8(%ebp),%edx
  800cb4:	88 10                	mov    %dl,(%eax)
}
  800cb6:	90                   	nop
  800cb7:	5d                   	pop    %ebp
  800cb8:	c3                   	ret    

00800cb9 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800cb9:	55                   	push   %ebp
  800cba:	89 e5                	mov    %esp,%ebp
  800cbc:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800cbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc2:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800cc5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cc8:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ccb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cce:	01 d0                	add    %edx,%eax
  800cd0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cd3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800cda:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cde:	74 06                	je     800ce6 <vsnprintf+0x2d>
  800ce0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ce4:	7f 07                	jg     800ced <vsnprintf+0x34>
		return -E_INVAL;
  800ce6:	b8 03 00 00 00       	mov    $0x3,%eax
  800ceb:	eb 20                	jmp    800d0d <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800ced:	ff 75 14             	pushl  0x14(%ebp)
  800cf0:	ff 75 10             	pushl  0x10(%ebp)
  800cf3:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800cf6:	50                   	push   %eax
  800cf7:	68 83 0c 80 00       	push   $0x800c83
  800cfc:	e8 80 fb ff ff       	call   800881 <vprintfmt>
  800d01:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d04:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d07:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d0a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d0d:	c9                   	leave  
  800d0e:	c3                   	ret    

00800d0f <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d0f:	55                   	push   %ebp
  800d10:	89 e5                	mov    %esp,%ebp
  800d12:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d15:	8d 45 10             	lea    0x10(%ebp),%eax
  800d18:	83 c0 04             	add    $0x4,%eax
  800d1b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d1e:	8b 45 10             	mov    0x10(%ebp),%eax
  800d21:	ff 75 f4             	pushl  -0xc(%ebp)
  800d24:	50                   	push   %eax
  800d25:	ff 75 0c             	pushl  0xc(%ebp)
  800d28:	ff 75 08             	pushl  0x8(%ebp)
  800d2b:	e8 89 ff ff ff       	call   800cb9 <vsnprintf>
  800d30:	83 c4 10             	add    $0x10,%esp
  800d33:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d36:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d39:	c9                   	leave  
  800d3a:	c3                   	ret    

00800d3b <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d3b:	55                   	push   %ebp
  800d3c:	89 e5                	mov    %esp,%ebp
  800d3e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d41:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d48:	eb 06                	jmp    800d50 <strlen+0x15>
		n++;
  800d4a:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d4d:	ff 45 08             	incl   0x8(%ebp)
  800d50:	8b 45 08             	mov    0x8(%ebp),%eax
  800d53:	8a 00                	mov    (%eax),%al
  800d55:	84 c0                	test   %al,%al
  800d57:	75 f1                	jne    800d4a <strlen+0xf>
		n++;
	return n;
  800d59:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d5c:	c9                   	leave  
  800d5d:	c3                   	ret    

00800d5e <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d5e:	55                   	push   %ebp
  800d5f:	89 e5                	mov    %esp,%ebp
  800d61:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d64:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d6b:	eb 09                	jmp    800d76 <strnlen+0x18>
		n++;
  800d6d:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d70:	ff 45 08             	incl   0x8(%ebp)
  800d73:	ff 4d 0c             	decl   0xc(%ebp)
  800d76:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d7a:	74 09                	je     800d85 <strnlen+0x27>
  800d7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7f:	8a 00                	mov    (%eax),%al
  800d81:	84 c0                	test   %al,%al
  800d83:	75 e8                	jne    800d6d <strnlen+0xf>
		n++;
	return n;
  800d85:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d88:	c9                   	leave  
  800d89:	c3                   	ret    

00800d8a <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d8a:	55                   	push   %ebp
  800d8b:	89 e5                	mov    %esp,%ebp
  800d8d:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d90:	8b 45 08             	mov    0x8(%ebp),%eax
  800d93:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d96:	90                   	nop
  800d97:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9a:	8d 50 01             	lea    0x1(%eax),%edx
  800d9d:	89 55 08             	mov    %edx,0x8(%ebp)
  800da0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800da3:	8d 4a 01             	lea    0x1(%edx),%ecx
  800da6:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800da9:	8a 12                	mov    (%edx),%dl
  800dab:	88 10                	mov    %dl,(%eax)
  800dad:	8a 00                	mov    (%eax),%al
  800daf:	84 c0                	test   %al,%al
  800db1:	75 e4                	jne    800d97 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800db3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800db6:	c9                   	leave  
  800db7:	c3                   	ret    

00800db8 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800db8:	55                   	push   %ebp
  800db9:	89 e5                	mov    %esp,%ebp
  800dbb:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800dbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800dc4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dcb:	eb 1f                	jmp    800dec <strncpy+0x34>
		*dst++ = *src;
  800dcd:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd0:	8d 50 01             	lea    0x1(%eax),%edx
  800dd3:	89 55 08             	mov    %edx,0x8(%ebp)
  800dd6:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dd9:	8a 12                	mov    (%edx),%dl
  800ddb:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800ddd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800de0:	8a 00                	mov    (%eax),%al
  800de2:	84 c0                	test   %al,%al
  800de4:	74 03                	je     800de9 <strncpy+0x31>
			src++;
  800de6:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800de9:	ff 45 fc             	incl   -0x4(%ebp)
  800dec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800def:	3b 45 10             	cmp    0x10(%ebp),%eax
  800df2:	72 d9                	jb     800dcd <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800df4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800df7:	c9                   	leave  
  800df8:	c3                   	ret    

00800df9 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800df9:	55                   	push   %ebp
  800dfa:	89 e5                	mov    %esp,%ebp
  800dfc:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800dff:	8b 45 08             	mov    0x8(%ebp),%eax
  800e02:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e05:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e09:	74 30                	je     800e3b <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e0b:	eb 16                	jmp    800e23 <strlcpy+0x2a>
			*dst++ = *src++;
  800e0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e10:	8d 50 01             	lea    0x1(%eax),%edx
  800e13:	89 55 08             	mov    %edx,0x8(%ebp)
  800e16:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e19:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e1c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e1f:	8a 12                	mov    (%edx),%dl
  800e21:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e23:	ff 4d 10             	decl   0x10(%ebp)
  800e26:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e2a:	74 09                	je     800e35 <strlcpy+0x3c>
  800e2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e2f:	8a 00                	mov    (%eax),%al
  800e31:	84 c0                	test   %al,%al
  800e33:	75 d8                	jne    800e0d <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e35:	8b 45 08             	mov    0x8(%ebp),%eax
  800e38:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e3b:	8b 55 08             	mov    0x8(%ebp),%edx
  800e3e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e41:	29 c2                	sub    %eax,%edx
  800e43:	89 d0                	mov    %edx,%eax
}
  800e45:	c9                   	leave  
  800e46:	c3                   	ret    

00800e47 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e47:	55                   	push   %ebp
  800e48:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e4a:	eb 06                	jmp    800e52 <strcmp+0xb>
		p++, q++;
  800e4c:	ff 45 08             	incl   0x8(%ebp)
  800e4f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e52:	8b 45 08             	mov    0x8(%ebp),%eax
  800e55:	8a 00                	mov    (%eax),%al
  800e57:	84 c0                	test   %al,%al
  800e59:	74 0e                	je     800e69 <strcmp+0x22>
  800e5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5e:	8a 10                	mov    (%eax),%dl
  800e60:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e63:	8a 00                	mov    (%eax),%al
  800e65:	38 c2                	cmp    %al,%dl
  800e67:	74 e3                	je     800e4c <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e69:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6c:	8a 00                	mov    (%eax),%al
  800e6e:	0f b6 d0             	movzbl %al,%edx
  800e71:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e74:	8a 00                	mov    (%eax),%al
  800e76:	0f b6 c0             	movzbl %al,%eax
  800e79:	29 c2                	sub    %eax,%edx
  800e7b:	89 d0                	mov    %edx,%eax
}
  800e7d:	5d                   	pop    %ebp
  800e7e:	c3                   	ret    

00800e7f <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e7f:	55                   	push   %ebp
  800e80:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e82:	eb 09                	jmp    800e8d <strncmp+0xe>
		n--, p++, q++;
  800e84:	ff 4d 10             	decl   0x10(%ebp)
  800e87:	ff 45 08             	incl   0x8(%ebp)
  800e8a:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e8d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e91:	74 17                	je     800eaa <strncmp+0x2b>
  800e93:	8b 45 08             	mov    0x8(%ebp),%eax
  800e96:	8a 00                	mov    (%eax),%al
  800e98:	84 c0                	test   %al,%al
  800e9a:	74 0e                	je     800eaa <strncmp+0x2b>
  800e9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9f:	8a 10                	mov    (%eax),%dl
  800ea1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea4:	8a 00                	mov    (%eax),%al
  800ea6:	38 c2                	cmp    %al,%dl
  800ea8:	74 da                	je     800e84 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800eaa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eae:	75 07                	jne    800eb7 <strncmp+0x38>
		return 0;
  800eb0:	b8 00 00 00 00       	mov    $0x0,%eax
  800eb5:	eb 14                	jmp    800ecb <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800eb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eba:	8a 00                	mov    (%eax),%al
  800ebc:	0f b6 d0             	movzbl %al,%edx
  800ebf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec2:	8a 00                	mov    (%eax),%al
  800ec4:	0f b6 c0             	movzbl %al,%eax
  800ec7:	29 c2                	sub    %eax,%edx
  800ec9:	89 d0                	mov    %edx,%eax
}
  800ecb:	5d                   	pop    %ebp
  800ecc:	c3                   	ret    

00800ecd <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ecd:	55                   	push   %ebp
  800ece:	89 e5                	mov    %esp,%ebp
  800ed0:	83 ec 04             	sub    $0x4,%esp
  800ed3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed6:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ed9:	eb 12                	jmp    800eed <strchr+0x20>
		if (*s == c)
  800edb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ede:	8a 00                	mov    (%eax),%al
  800ee0:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ee3:	75 05                	jne    800eea <strchr+0x1d>
			return (char *) s;
  800ee5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee8:	eb 11                	jmp    800efb <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800eea:	ff 45 08             	incl   0x8(%ebp)
  800eed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef0:	8a 00                	mov    (%eax),%al
  800ef2:	84 c0                	test   %al,%al
  800ef4:	75 e5                	jne    800edb <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800ef6:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800efb:	c9                   	leave  
  800efc:	c3                   	ret    

00800efd <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800efd:	55                   	push   %ebp
  800efe:	89 e5                	mov    %esp,%ebp
  800f00:	83 ec 04             	sub    $0x4,%esp
  800f03:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f06:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f09:	eb 0d                	jmp    800f18 <strfind+0x1b>
		if (*s == c)
  800f0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0e:	8a 00                	mov    (%eax),%al
  800f10:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f13:	74 0e                	je     800f23 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f15:	ff 45 08             	incl   0x8(%ebp)
  800f18:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1b:	8a 00                	mov    (%eax),%al
  800f1d:	84 c0                	test   %al,%al
  800f1f:	75 ea                	jne    800f0b <strfind+0xe>
  800f21:	eb 01                	jmp    800f24 <strfind+0x27>
		if (*s == c)
			break;
  800f23:	90                   	nop
	return (char *) s;
  800f24:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f27:	c9                   	leave  
  800f28:	c3                   	ret    

00800f29 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f29:	55                   	push   %ebp
  800f2a:	89 e5                	mov    %esp,%ebp
  800f2c:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f32:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f35:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f39:	76 63                	jbe    800f9e <memset+0x75>
		uint64 data_block = c;
  800f3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f3e:	99                   	cltd   
  800f3f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f42:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f45:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f48:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f4b:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f4f:	c1 e0 08             	shl    $0x8,%eax
  800f52:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f55:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f58:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f5b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f5e:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f62:	c1 e0 10             	shl    $0x10,%eax
  800f65:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f68:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f6b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f6e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f71:	89 c2                	mov    %eax,%edx
  800f73:	b8 00 00 00 00       	mov    $0x0,%eax
  800f78:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f7b:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f7e:	eb 18                	jmp    800f98 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f80:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f83:	8d 41 08             	lea    0x8(%ecx),%eax
  800f86:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f89:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f8c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f8f:	89 01                	mov    %eax,(%ecx)
  800f91:	89 51 04             	mov    %edx,0x4(%ecx)
  800f94:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f98:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f9c:	77 e2                	ja     800f80 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f9e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa2:	74 23                	je     800fc7 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fa4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fa7:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800faa:	eb 0e                	jmp    800fba <memset+0x91>
			*p8++ = (uint8)c;
  800fac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800faf:	8d 50 01             	lea    0x1(%eax),%edx
  800fb2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fb5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fb8:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fba:	8b 45 10             	mov    0x10(%ebp),%eax
  800fbd:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fc0:	89 55 10             	mov    %edx,0x10(%ebp)
  800fc3:	85 c0                	test   %eax,%eax
  800fc5:	75 e5                	jne    800fac <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fc7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fca:	c9                   	leave  
  800fcb:	c3                   	ret    

00800fcc <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fcc:	55                   	push   %ebp
  800fcd:	89 e5                	mov    %esp,%ebp
  800fcf:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fd2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fd8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fdb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fde:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fe2:	76 24                	jbe    801008 <memcpy+0x3c>
		while(n >= 8){
  800fe4:	eb 1c                	jmp    801002 <memcpy+0x36>
			*d64 = *s64;
  800fe6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fe9:	8b 50 04             	mov    0x4(%eax),%edx
  800fec:	8b 00                	mov    (%eax),%eax
  800fee:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800ff1:	89 01                	mov    %eax,(%ecx)
  800ff3:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800ff6:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800ffa:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800ffe:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801002:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801006:	77 de                	ja     800fe6 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801008:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80100c:	74 31                	je     80103f <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80100e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801011:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801014:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801017:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80101a:	eb 16                	jmp    801032 <memcpy+0x66>
			*d8++ = *s8++;
  80101c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80101f:	8d 50 01             	lea    0x1(%eax),%edx
  801022:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801025:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801028:	8d 4a 01             	lea    0x1(%edx),%ecx
  80102b:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80102e:	8a 12                	mov    (%edx),%dl
  801030:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801032:	8b 45 10             	mov    0x10(%ebp),%eax
  801035:	8d 50 ff             	lea    -0x1(%eax),%edx
  801038:	89 55 10             	mov    %edx,0x10(%ebp)
  80103b:	85 c0                	test   %eax,%eax
  80103d:	75 dd                	jne    80101c <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80103f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801042:	c9                   	leave  
  801043:	c3                   	ret    

00801044 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801044:	55                   	push   %ebp
  801045:	89 e5                	mov    %esp,%ebp
  801047:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80104a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80104d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801050:	8b 45 08             	mov    0x8(%ebp),%eax
  801053:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801056:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801059:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80105c:	73 50                	jae    8010ae <memmove+0x6a>
  80105e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801061:	8b 45 10             	mov    0x10(%ebp),%eax
  801064:	01 d0                	add    %edx,%eax
  801066:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801069:	76 43                	jbe    8010ae <memmove+0x6a>
		s += n;
  80106b:	8b 45 10             	mov    0x10(%ebp),%eax
  80106e:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801071:	8b 45 10             	mov    0x10(%ebp),%eax
  801074:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801077:	eb 10                	jmp    801089 <memmove+0x45>
			*--d = *--s;
  801079:	ff 4d f8             	decl   -0x8(%ebp)
  80107c:	ff 4d fc             	decl   -0x4(%ebp)
  80107f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801082:	8a 10                	mov    (%eax),%dl
  801084:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801087:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801089:	8b 45 10             	mov    0x10(%ebp),%eax
  80108c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80108f:	89 55 10             	mov    %edx,0x10(%ebp)
  801092:	85 c0                	test   %eax,%eax
  801094:	75 e3                	jne    801079 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801096:	eb 23                	jmp    8010bb <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801098:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80109b:	8d 50 01             	lea    0x1(%eax),%edx
  80109e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010a1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010a4:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010a7:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010aa:	8a 12                	mov    (%edx),%dl
  8010ac:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8010b1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010b4:	89 55 10             	mov    %edx,0x10(%ebp)
  8010b7:	85 c0                	test   %eax,%eax
  8010b9:	75 dd                	jne    801098 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010bb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010be:	c9                   	leave  
  8010bf:	c3                   	ret    

008010c0 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010c0:	55                   	push   %ebp
  8010c1:	89 e5                	mov    %esp,%ebp
  8010c3:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010cf:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010d2:	eb 2a                	jmp    8010fe <memcmp+0x3e>
		if (*s1 != *s2)
  8010d4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d7:	8a 10                	mov    (%eax),%dl
  8010d9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010dc:	8a 00                	mov    (%eax),%al
  8010de:	38 c2                	cmp    %al,%dl
  8010e0:	74 16                	je     8010f8 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010e2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010e5:	8a 00                	mov    (%eax),%al
  8010e7:	0f b6 d0             	movzbl %al,%edx
  8010ea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ed:	8a 00                	mov    (%eax),%al
  8010ef:	0f b6 c0             	movzbl %al,%eax
  8010f2:	29 c2                	sub    %eax,%edx
  8010f4:	89 d0                	mov    %edx,%eax
  8010f6:	eb 18                	jmp    801110 <memcmp+0x50>
		s1++, s2++;
  8010f8:	ff 45 fc             	incl   -0x4(%ebp)
  8010fb:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010fe:	8b 45 10             	mov    0x10(%ebp),%eax
  801101:	8d 50 ff             	lea    -0x1(%eax),%edx
  801104:	89 55 10             	mov    %edx,0x10(%ebp)
  801107:	85 c0                	test   %eax,%eax
  801109:	75 c9                	jne    8010d4 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80110b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801110:	c9                   	leave  
  801111:	c3                   	ret    

00801112 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801112:	55                   	push   %ebp
  801113:	89 e5                	mov    %esp,%ebp
  801115:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801118:	8b 55 08             	mov    0x8(%ebp),%edx
  80111b:	8b 45 10             	mov    0x10(%ebp),%eax
  80111e:	01 d0                	add    %edx,%eax
  801120:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801123:	eb 15                	jmp    80113a <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801125:	8b 45 08             	mov    0x8(%ebp),%eax
  801128:	8a 00                	mov    (%eax),%al
  80112a:	0f b6 d0             	movzbl %al,%edx
  80112d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801130:	0f b6 c0             	movzbl %al,%eax
  801133:	39 c2                	cmp    %eax,%edx
  801135:	74 0d                	je     801144 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801137:	ff 45 08             	incl   0x8(%ebp)
  80113a:	8b 45 08             	mov    0x8(%ebp),%eax
  80113d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801140:	72 e3                	jb     801125 <memfind+0x13>
  801142:	eb 01                	jmp    801145 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801144:	90                   	nop
	return (void *) s;
  801145:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801148:	c9                   	leave  
  801149:	c3                   	ret    

0080114a <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80114a:	55                   	push   %ebp
  80114b:	89 e5                	mov    %esp,%ebp
  80114d:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801150:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801157:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80115e:	eb 03                	jmp    801163 <strtol+0x19>
		s++;
  801160:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801163:	8b 45 08             	mov    0x8(%ebp),%eax
  801166:	8a 00                	mov    (%eax),%al
  801168:	3c 20                	cmp    $0x20,%al
  80116a:	74 f4                	je     801160 <strtol+0x16>
  80116c:	8b 45 08             	mov    0x8(%ebp),%eax
  80116f:	8a 00                	mov    (%eax),%al
  801171:	3c 09                	cmp    $0x9,%al
  801173:	74 eb                	je     801160 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801175:	8b 45 08             	mov    0x8(%ebp),%eax
  801178:	8a 00                	mov    (%eax),%al
  80117a:	3c 2b                	cmp    $0x2b,%al
  80117c:	75 05                	jne    801183 <strtol+0x39>
		s++;
  80117e:	ff 45 08             	incl   0x8(%ebp)
  801181:	eb 13                	jmp    801196 <strtol+0x4c>
	else if (*s == '-')
  801183:	8b 45 08             	mov    0x8(%ebp),%eax
  801186:	8a 00                	mov    (%eax),%al
  801188:	3c 2d                	cmp    $0x2d,%al
  80118a:	75 0a                	jne    801196 <strtol+0x4c>
		s++, neg = 1;
  80118c:	ff 45 08             	incl   0x8(%ebp)
  80118f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801196:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80119a:	74 06                	je     8011a2 <strtol+0x58>
  80119c:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011a0:	75 20                	jne    8011c2 <strtol+0x78>
  8011a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a5:	8a 00                	mov    (%eax),%al
  8011a7:	3c 30                	cmp    $0x30,%al
  8011a9:	75 17                	jne    8011c2 <strtol+0x78>
  8011ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ae:	40                   	inc    %eax
  8011af:	8a 00                	mov    (%eax),%al
  8011b1:	3c 78                	cmp    $0x78,%al
  8011b3:	75 0d                	jne    8011c2 <strtol+0x78>
		s += 2, base = 16;
  8011b5:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011b9:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011c0:	eb 28                	jmp    8011ea <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011c2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011c6:	75 15                	jne    8011dd <strtol+0x93>
  8011c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cb:	8a 00                	mov    (%eax),%al
  8011cd:	3c 30                	cmp    $0x30,%al
  8011cf:	75 0c                	jne    8011dd <strtol+0x93>
		s++, base = 8;
  8011d1:	ff 45 08             	incl   0x8(%ebp)
  8011d4:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011db:	eb 0d                	jmp    8011ea <strtol+0xa0>
	else if (base == 0)
  8011dd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011e1:	75 07                	jne    8011ea <strtol+0xa0>
		base = 10;
  8011e3:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ed:	8a 00                	mov    (%eax),%al
  8011ef:	3c 2f                	cmp    $0x2f,%al
  8011f1:	7e 19                	jle    80120c <strtol+0xc2>
  8011f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f6:	8a 00                	mov    (%eax),%al
  8011f8:	3c 39                	cmp    $0x39,%al
  8011fa:	7f 10                	jg     80120c <strtol+0xc2>
			dig = *s - '0';
  8011fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ff:	8a 00                	mov    (%eax),%al
  801201:	0f be c0             	movsbl %al,%eax
  801204:	83 e8 30             	sub    $0x30,%eax
  801207:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80120a:	eb 42                	jmp    80124e <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80120c:	8b 45 08             	mov    0x8(%ebp),%eax
  80120f:	8a 00                	mov    (%eax),%al
  801211:	3c 60                	cmp    $0x60,%al
  801213:	7e 19                	jle    80122e <strtol+0xe4>
  801215:	8b 45 08             	mov    0x8(%ebp),%eax
  801218:	8a 00                	mov    (%eax),%al
  80121a:	3c 7a                	cmp    $0x7a,%al
  80121c:	7f 10                	jg     80122e <strtol+0xe4>
			dig = *s - 'a' + 10;
  80121e:	8b 45 08             	mov    0x8(%ebp),%eax
  801221:	8a 00                	mov    (%eax),%al
  801223:	0f be c0             	movsbl %al,%eax
  801226:	83 e8 57             	sub    $0x57,%eax
  801229:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80122c:	eb 20                	jmp    80124e <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80122e:	8b 45 08             	mov    0x8(%ebp),%eax
  801231:	8a 00                	mov    (%eax),%al
  801233:	3c 40                	cmp    $0x40,%al
  801235:	7e 39                	jle    801270 <strtol+0x126>
  801237:	8b 45 08             	mov    0x8(%ebp),%eax
  80123a:	8a 00                	mov    (%eax),%al
  80123c:	3c 5a                	cmp    $0x5a,%al
  80123e:	7f 30                	jg     801270 <strtol+0x126>
			dig = *s - 'A' + 10;
  801240:	8b 45 08             	mov    0x8(%ebp),%eax
  801243:	8a 00                	mov    (%eax),%al
  801245:	0f be c0             	movsbl %al,%eax
  801248:	83 e8 37             	sub    $0x37,%eax
  80124b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80124e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801251:	3b 45 10             	cmp    0x10(%ebp),%eax
  801254:	7d 19                	jge    80126f <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801256:	ff 45 08             	incl   0x8(%ebp)
  801259:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80125c:	0f af 45 10          	imul   0x10(%ebp),%eax
  801260:	89 c2                	mov    %eax,%edx
  801262:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801265:	01 d0                	add    %edx,%eax
  801267:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80126a:	e9 7b ff ff ff       	jmp    8011ea <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80126f:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801270:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801274:	74 08                	je     80127e <strtol+0x134>
		*endptr = (char *) s;
  801276:	8b 45 0c             	mov    0xc(%ebp),%eax
  801279:	8b 55 08             	mov    0x8(%ebp),%edx
  80127c:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80127e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801282:	74 07                	je     80128b <strtol+0x141>
  801284:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801287:	f7 d8                	neg    %eax
  801289:	eb 03                	jmp    80128e <strtol+0x144>
  80128b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80128e:	c9                   	leave  
  80128f:	c3                   	ret    

00801290 <ltostr>:

void
ltostr(long value, char *str)
{
  801290:	55                   	push   %ebp
  801291:	89 e5                	mov    %esp,%ebp
  801293:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801296:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80129d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012a4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012a8:	79 13                	jns    8012bd <ltostr+0x2d>
	{
		neg = 1;
  8012aa:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b4:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012b7:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012ba:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c0:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012c5:	99                   	cltd   
  8012c6:	f7 f9                	idiv   %ecx
  8012c8:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ce:	8d 50 01             	lea    0x1(%eax),%edx
  8012d1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012d4:	89 c2                	mov    %eax,%edx
  8012d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d9:	01 d0                	add    %edx,%eax
  8012db:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012de:	83 c2 30             	add    $0x30,%edx
  8012e1:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012e3:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012e6:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012eb:	f7 e9                	imul   %ecx
  8012ed:	c1 fa 02             	sar    $0x2,%edx
  8012f0:	89 c8                	mov    %ecx,%eax
  8012f2:	c1 f8 1f             	sar    $0x1f,%eax
  8012f5:	29 c2                	sub    %eax,%edx
  8012f7:	89 d0                	mov    %edx,%eax
  8012f9:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012fc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801300:	75 bb                	jne    8012bd <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801302:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801309:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80130c:	48                   	dec    %eax
  80130d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801310:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801314:	74 3d                	je     801353 <ltostr+0xc3>
		start = 1 ;
  801316:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80131d:	eb 34                	jmp    801353 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80131f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801322:	8b 45 0c             	mov    0xc(%ebp),%eax
  801325:	01 d0                	add    %edx,%eax
  801327:	8a 00                	mov    (%eax),%al
  801329:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80132c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80132f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801332:	01 c2                	add    %eax,%edx
  801334:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801337:	8b 45 0c             	mov    0xc(%ebp),%eax
  80133a:	01 c8                	add    %ecx,%eax
  80133c:	8a 00                	mov    (%eax),%al
  80133e:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801340:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801343:	8b 45 0c             	mov    0xc(%ebp),%eax
  801346:	01 c2                	add    %eax,%edx
  801348:	8a 45 eb             	mov    -0x15(%ebp),%al
  80134b:	88 02                	mov    %al,(%edx)
		start++ ;
  80134d:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801350:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801353:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801356:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801359:	7c c4                	jl     80131f <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80135b:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80135e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801361:	01 d0                	add    %edx,%eax
  801363:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801366:	90                   	nop
  801367:	c9                   	leave  
  801368:	c3                   	ret    

00801369 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801369:	55                   	push   %ebp
  80136a:	89 e5                	mov    %esp,%ebp
  80136c:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80136f:	ff 75 08             	pushl  0x8(%ebp)
  801372:	e8 c4 f9 ff ff       	call   800d3b <strlen>
  801377:	83 c4 04             	add    $0x4,%esp
  80137a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80137d:	ff 75 0c             	pushl  0xc(%ebp)
  801380:	e8 b6 f9 ff ff       	call   800d3b <strlen>
  801385:	83 c4 04             	add    $0x4,%esp
  801388:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80138b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801392:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801399:	eb 17                	jmp    8013b2 <strcconcat+0x49>
		final[s] = str1[s] ;
  80139b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80139e:	8b 45 10             	mov    0x10(%ebp),%eax
  8013a1:	01 c2                	add    %eax,%edx
  8013a3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a9:	01 c8                	add    %ecx,%eax
  8013ab:	8a 00                	mov    (%eax),%al
  8013ad:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013af:	ff 45 fc             	incl   -0x4(%ebp)
  8013b2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013b5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013b8:	7c e1                	jl     80139b <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013ba:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013c1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013c8:	eb 1f                	jmp    8013e9 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013ca:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013cd:	8d 50 01             	lea    0x1(%eax),%edx
  8013d0:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013d3:	89 c2                	mov    %eax,%edx
  8013d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8013d8:	01 c2                	add    %eax,%edx
  8013da:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e0:	01 c8                	add    %ecx,%eax
  8013e2:	8a 00                	mov    (%eax),%al
  8013e4:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013e6:	ff 45 f8             	incl   -0x8(%ebp)
  8013e9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013ec:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013ef:	7c d9                	jl     8013ca <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013f1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8013f7:	01 d0                	add    %edx,%eax
  8013f9:	c6 00 00             	movb   $0x0,(%eax)
}
  8013fc:	90                   	nop
  8013fd:	c9                   	leave  
  8013fe:	c3                   	ret    

008013ff <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013ff:	55                   	push   %ebp
  801400:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801402:	8b 45 14             	mov    0x14(%ebp),%eax
  801405:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80140b:	8b 45 14             	mov    0x14(%ebp),%eax
  80140e:	8b 00                	mov    (%eax),%eax
  801410:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801417:	8b 45 10             	mov    0x10(%ebp),%eax
  80141a:	01 d0                	add    %edx,%eax
  80141c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801422:	eb 0c                	jmp    801430 <strsplit+0x31>
			*string++ = 0;
  801424:	8b 45 08             	mov    0x8(%ebp),%eax
  801427:	8d 50 01             	lea    0x1(%eax),%edx
  80142a:	89 55 08             	mov    %edx,0x8(%ebp)
  80142d:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801430:	8b 45 08             	mov    0x8(%ebp),%eax
  801433:	8a 00                	mov    (%eax),%al
  801435:	84 c0                	test   %al,%al
  801437:	74 18                	je     801451 <strsplit+0x52>
  801439:	8b 45 08             	mov    0x8(%ebp),%eax
  80143c:	8a 00                	mov    (%eax),%al
  80143e:	0f be c0             	movsbl %al,%eax
  801441:	50                   	push   %eax
  801442:	ff 75 0c             	pushl  0xc(%ebp)
  801445:	e8 83 fa ff ff       	call   800ecd <strchr>
  80144a:	83 c4 08             	add    $0x8,%esp
  80144d:	85 c0                	test   %eax,%eax
  80144f:	75 d3                	jne    801424 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801451:	8b 45 08             	mov    0x8(%ebp),%eax
  801454:	8a 00                	mov    (%eax),%al
  801456:	84 c0                	test   %al,%al
  801458:	74 5a                	je     8014b4 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80145a:	8b 45 14             	mov    0x14(%ebp),%eax
  80145d:	8b 00                	mov    (%eax),%eax
  80145f:	83 f8 0f             	cmp    $0xf,%eax
  801462:	75 07                	jne    80146b <strsplit+0x6c>
		{
			return 0;
  801464:	b8 00 00 00 00       	mov    $0x0,%eax
  801469:	eb 66                	jmp    8014d1 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80146b:	8b 45 14             	mov    0x14(%ebp),%eax
  80146e:	8b 00                	mov    (%eax),%eax
  801470:	8d 48 01             	lea    0x1(%eax),%ecx
  801473:	8b 55 14             	mov    0x14(%ebp),%edx
  801476:	89 0a                	mov    %ecx,(%edx)
  801478:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80147f:	8b 45 10             	mov    0x10(%ebp),%eax
  801482:	01 c2                	add    %eax,%edx
  801484:	8b 45 08             	mov    0x8(%ebp),%eax
  801487:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801489:	eb 03                	jmp    80148e <strsplit+0x8f>
			string++;
  80148b:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80148e:	8b 45 08             	mov    0x8(%ebp),%eax
  801491:	8a 00                	mov    (%eax),%al
  801493:	84 c0                	test   %al,%al
  801495:	74 8b                	je     801422 <strsplit+0x23>
  801497:	8b 45 08             	mov    0x8(%ebp),%eax
  80149a:	8a 00                	mov    (%eax),%al
  80149c:	0f be c0             	movsbl %al,%eax
  80149f:	50                   	push   %eax
  8014a0:	ff 75 0c             	pushl  0xc(%ebp)
  8014a3:	e8 25 fa ff ff       	call   800ecd <strchr>
  8014a8:	83 c4 08             	add    $0x8,%esp
  8014ab:	85 c0                	test   %eax,%eax
  8014ad:	74 dc                	je     80148b <strsplit+0x8c>
			string++;
	}
  8014af:	e9 6e ff ff ff       	jmp    801422 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014b4:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014b5:	8b 45 14             	mov    0x14(%ebp),%eax
  8014b8:	8b 00                	mov    (%eax),%eax
  8014ba:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8014c4:	01 d0                	add    %edx,%eax
  8014c6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014cc:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014d1:	c9                   	leave  
  8014d2:	c3                   	ret    

008014d3 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014d3:	55                   	push   %ebp
  8014d4:	89 e5                	mov    %esp,%ebp
  8014d6:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014dc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014df:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014e6:	eb 4a                	jmp    801532 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014e8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ee:	01 c2                	add    %eax,%edx
  8014f0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f6:	01 c8                	add    %ecx,%eax
  8014f8:	8a 00                	mov    (%eax),%al
  8014fa:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014fc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801502:	01 d0                	add    %edx,%eax
  801504:	8a 00                	mov    (%eax),%al
  801506:	3c 40                	cmp    $0x40,%al
  801508:	7e 25                	jle    80152f <str2lower+0x5c>
  80150a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80150d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801510:	01 d0                	add    %edx,%eax
  801512:	8a 00                	mov    (%eax),%al
  801514:	3c 5a                	cmp    $0x5a,%al
  801516:	7f 17                	jg     80152f <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801518:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80151b:	8b 45 08             	mov    0x8(%ebp),%eax
  80151e:	01 d0                	add    %edx,%eax
  801520:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801523:	8b 55 08             	mov    0x8(%ebp),%edx
  801526:	01 ca                	add    %ecx,%edx
  801528:	8a 12                	mov    (%edx),%dl
  80152a:	83 c2 20             	add    $0x20,%edx
  80152d:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80152f:	ff 45 fc             	incl   -0x4(%ebp)
  801532:	ff 75 0c             	pushl  0xc(%ebp)
  801535:	e8 01 f8 ff ff       	call   800d3b <strlen>
  80153a:	83 c4 04             	add    $0x4,%esp
  80153d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801540:	7f a6                	jg     8014e8 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801542:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801545:	c9                   	leave  
  801546:	c3                   	ret    

00801547 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801547:	55                   	push   %ebp
  801548:	89 e5                	mov    %esp,%ebp
  80154a:	57                   	push   %edi
  80154b:	56                   	push   %esi
  80154c:	53                   	push   %ebx
  80154d:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801550:	8b 45 08             	mov    0x8(%ebp),%eax
  801553:	8b 55 0c             	mov    0xc(%ebp),%edx
  801556:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801559:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80155c:	8b 7d 18             	mov    0x18(%ebp),%edi
  80155f:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801562:	cd 30                	int    $0x30
  801564:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801567:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80156a:	83 c4 10             	add    $0x10,%esp
  80156d:	5b                   	pop    %ebx
  80156e:	5e                   	pop    %esi
  80156f:	5f                   	pop    %edi
  801570:	5d                   	pop    %ebp
  801571:	c3                   	ret    

00801572 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801572:	55                   	push   %ebp
  801573:	89 e5                	mov    %esp,%ebp
  801575:	83 ec 04             	sub    $0x4,%esp
  801578:	8b 45 10             	mov    0x10(%ebp),%eax
  80157b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80157e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801581:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801585:	8b 45 08             	mov    0x8(%ebp),%eax
  801588:	6a 00                	push   $0x0
  80158a:	51                   	push   %ecx
  80158b:	52                   	push   %edx
  80158c:	ff 75 0c             	pushl  0xc(%ebp)
  80158f:	50                   	push   %eax
  801590:	6a 00                	push   $0x0
  801592:	e8 b0 ff ff ff       	call   801547 <syscall>
  801597:	83 c4 18             	add    $0x18,%esp
}
  80159a:	90                   	nop
  80159b:	c9                   	leave  
  80159c:	c3                   	ret    

0080159d <sys_cgetc>:

int
sys_cgetc(void)
{
  80159d:	55                   	push   %ebp
  80159e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8015a0:	6a 00                	push   $0x0
  8015a2:	6a 00                	push   $0x0
  8015a4:	6a 00                	push   $0x0
  8015a6:	6a 00                	push   $0x0
  8015a8:	6a 00                	push   $0x0
  8015aa:	6a 02                	push   $0x2
  8015ac:	e8 96 ff ff ff       	call   801547 <syscall>
  8015b1:	83 c4 18             	add    $0x18,%esp
}
  8015b4:	c9                   	leave  
  8015b5:	c3                   	ret    

008015b6 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015b6:	55                   	push   %ebp
  8015b7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015b9:	6a 00                	push   $0x0
  8015bb:	6a 00                	push   $0x0
  8015bd:	6a 00                	push   $0x0
  8015bf:	6a 00                	push   $0x0
  8015c1:	6a 00                	push   $0x0
  8015c3:	6a 03                	push   $0x3
  8015c5:	e8 7d ff ff ff       	call   801547 <syscall>
  8015ca:	83 c4 18             	add    $0x18,%esp
}
  8015cd:	90                   	nop
  8015ce:	c9                   	leave  
  8015cf:	c3                   	ret    

008015d0 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015d0:	55                   	push   %ebp
  8015d1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015d3:	6a 00                	push   $0x0
  8015d5:	6a 00                	push   $0x0
  8015d7:	6a 00                	push   $0x0
  8015d9:	6a 00                	push   $0x0
  8015db:	6a 00                	push   $0x0
  8015dd:	6a 04                	push   $0x4
  8015df:	e8 63 ff ff ff       	call   801547 <syscall>
  8015e4:	83 c4 18             	add    $0x18,%esp
}
  8015e7:	90                   	nop
  8015e8:	c9                   	leave  
  8015e9:	c3                   	ret    

008015ea <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015ea:	55                   	push   %ebp
  8015eb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8015ed:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f3:	6a 00                	push   $0x0
  8015f5:	6a 00                	push   $0x0
  8015f7:	6a 00                	push   $0x0
  8015f9:	52                   	push   %edx
  8015fa:	50                   	push   %eax
  8015fb:	6a 08                	push   $0x8
  8015fd:	e8 45 ff ff ff       	call   801547 <syscall>
  801602:	83 c4 18             	add    $0x18,%esp
}
  801605:	c9                   	leave  
  801606:	c3                   	ret    

00801607 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801607:	55                   	push   %ebp
  801608:	89 e5                	mov    %esp,%ebp
  80160a:	56                   	push   %esi
  80160b:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80160c:	8b 75 18             	mov    0x18(%ebp),%esi
  80160f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801612:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801615:	8b 55 0c             	mov    0xc(%ebp),%edx
  801618:	8b 45 08             	mov    0x8(%ebp),%eax
  80161b:	56                   	push   %esi
  80161c:	53                   	push   %ebx
  80161d:	51                   	push   %ecx
  80161e:	52                   	push   %edx
  80161f:	50                   	push   %eax
  801620:	6a 09                	push   $0x9
  801622:	e8 20 ff ff ff       	call   801547 <syscall>
  801627:	83 c4 18             	add    $0x18,%esp
}
  80162a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80162d:	5b                   	pop    %ebx
  80162e:	5e                   	pop    %esi
  80162f:	5d                   	pop    %ebp
  801630:	c3                   	ret    

00801631 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801631:	55                   	push   %ebp
  801632:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801634:	6a 00                	push   $0x0
  801636:	6a 00                	push   $0x0
  801638:	6a 00                	push   $0x0
  80163a:	6a 00                	push   $0x0
  80163c:	ff 75 08             	pushl  0x8(%ebp)
  80163f:	6a 0a                	push   $0xa
  801641:	e8 01 ff ff ff       	call   801547 <syscall>
  801646:	83 c4 18             	add    $0x18,%esp
}
  801649:	c9                   	leave  
  80164a:	c3                   	ret    

0080164b <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80164b:	55                   	push   %ebp
  80164c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80164e:	6a 00                	push   $0x0
  801650:	6a 00                	push   $0x0
  801652:	6a 00                	push   $0x0
  801654:	ff 75 0c             	pushl  0xc(%ebp)
  801657:	ff 75 08             	pushl  0x8(%ebp)
  80165a:	6a 0b                	push   $0xb
  80165c:	e8 e6 fe ff ff       	call   801547 <syscall>
  801661:	83 c4 18             	add    $0x18,%esp
}
  801664:	c9                   	leave  
  801665:	c3                   	ret    

00801666 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801666:	55                   	push   %ebp
  801667:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801669:	6a 00                	push   $0x0
  80166b:	6a 00                	push   $0x0
  80166d:	6a 00                	push   $0x0
  80166f:	6a 00                	push   $0x0
  801671:	6a 00                	push   $0x0
  801673:	6a 0c                	push   $0xc
  801675:	e8 cd fe ff ff       	call   801547 <syscall>
  80167a:	83 c4 18             	add    $0x18,%esp
}
  80167d:	c9                   	leave  
  80167e:	c3                   	ret    

0080167f <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80167f:	55                   	push   %ebp
  801680:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801682:	6a 00                	push   $0x0
  801684:	6a 00                	push   $0x0
  801686:	6a 00                	push   $0x0
  801688:	6a 00                	push   $0x0
  80168a:	6a 00                	push   $0x0
  80168c:	6a 0d                	push   $0xd
  80168e:	e8 b4 fe ff ff       	call   801547 <syscall>
  801693:	83 c4 18             	add    $0x18,%esp
}
  801696:	c9                   	leave  
  801697:	c3                   	ret    

00801698 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801698:	55                   	push   %ebp
  801699:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80169b:	6a 00                	push   $0x0
  80169d:	6a 00                	push   $0x0
  80169f:	6a 00                	push   $0x0
  8016a1:	6a 00                	push   $0x0
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 0e                	push   $0xe
  8016a7:	e8 9b fe ff ff       	call   801547 <syscall>
  8016ac:	83 c4 18             	add    $0x18,%esp
}
  8016af:	c9                   	leave  
  8016b0:	c3                   	ret    

008016b1 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016b1:	55                   	push   %ebp
  8016b2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016b4:	6a 00                	push   $0x0
  8016b6:	6a 00                	push   $0x0
  8016b8:	6a 00                	push   $0x0
  8016ba:	6a 00                	push   $0x0
  8016bc:	6a 00                	push   $0x0
  8016be:	6a 0f                	push   $0xf
  8016c0:	e8 82 fe ff ff       	call   801547 <syscall>
  8016c5:	83 c4 18             	add    $0x18,%esp
}
  8016c8:	c9                   	leave  
  8016c9:	c3                   	ret    

008016ca <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016ca:	55                   	push   %ebp
  8016cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016cd:	6a 00                	push   $0x0
  8016cf:	6a 00                	push   $0x0
  8016d1:	6a 00                	push   $0x0
  8016d3:	6a 00                	push   $0x0
  8016d5:	ff 75 08             	pushl  0x8(%ebp)
  8016d8:	6a 10                	push   $0x10
  8016da:	e8 68 fe ff ff       	call   801547 <syscall>
  8016df:	83 c4 18             	add    $0x18,%esp
}
  8016e2:	c9                   	leave  
  8016e3:	c3                   	ret    

008016e4 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016e4:	55                   	push   %ebp
  8016e5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016e7:	6a 00                	push   $0x0
  8016e9:	6a 00                	push   $0x0
  8016eb:	6a 00                	push   $0x0
  8016ed:	6a 00                	push   $0x0
  8016ef:	6a 00                	push   $0x0
  8016f1:	6a 11                	push   $0x11
  8016f3:	e8 4f fe ff ff       	call   801547 <syscall>
  8016f8:	83 c4 18             	add    $0x18,%esp
}
  8016fb:	90                   	nop
  8016fc:	c9                   	leave  
  8016fd:	c3                   	ret    

008016fe <sys_cputc>:

void
sys_cputc(const char c)
{
  8016fe:	55                   	push   %ebp
  8016ff:	89 e5                	mov    %esp,%ebp
  801701:	83 ec 04             	sub    $0x4,%esp
  801704:	8b 45 08             	mov    0x8(%ebp),%eax
  801707:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80170a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80170e:	6a 00                	push   $0x0
  801710:	6a 00                	push   $0x0
  801712:	6a 00                	push   $0x0
  801714:	6a 00                	push   $0x0
  801716:	50                   	push   %eax
  801717:	6a 01                	push   $0x1
  801719:	e8 29 fe ff ff       	call   801547 <syscall>
  80171e:	83 c4 18             	add    $0x18,%esp
}
  801721:	90                   	nop
  801722:	c9                   	leave  
  801723:	c3                   	ret    

00801724 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801724:	55                   	push   %ebp
  801725:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801727:	6a 00                	push   $0x0
  801729:	6a 00                	push   $0x0
  80172b:	6a 00                	push   $0x0
  80172d:	6a 00                	push   $0x0
  80172f:	6a 00                	push   $0x0
  801731:	6a 14                	push   $0x14
  801733:	e8 0f fe ff ff       	call   801547 <syscall>
  801738:	83 c4 18             	add    $0x18,%esp
}
  80173b:	90                   	nop
  80173c:	c9                   	leave  
  80173d:	c3                   	ret    

0080173e <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80173e:	55                   	push   %ebp
  80173f:	89 e5                	mov    %esp,%ebp
  801741:	83 ec 04             	sub    $0x4,%esp
  801744:	8b 45 10             	mov    0x10(%ebp),%eax
  801747:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80174a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80174d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801751:	8b 45 08             	mov    0x8(%ebp),%eax
  801754:	6a 00                	push   $0x0
  801756:	51                   	push   %ecx
  801757:	52                   	push   %edx
  801758:	ff 75 0c             	pushl  0xc(%ebp)
  80175b:	50                   	push   %eax
  80175c:	6a 15                	push   $0x15
  80175e:	e8 e4 fd ff ff       	call   801547 <syscall>
  801763:	83 c4 18             	add    $0x18,%esp
}
  801766:	c9                   	leave  
  801767:	c3                   	ret    

00801768 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801768:	55                   	push   %ebp
  801769:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80176b:	8b 55 10             	mov    0x10(%ebp),%edx
  80176e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801771:	6a 00                	push   $0x0
  801773:	6a 00                	push   $0x0
  801775:	52                   	push   %edx
  801776:	50                   	push   %eax
  801777:	ff 75 08             	pushl  0x8(%ebp)
  80177a:	6a 16                	push   $0x16
  80177c:	e8 c6 fd ff ff       	call   801547 <syscall>
  801781:	83 c4 18             	add    $0x18,%esp
}
  801784:	c9                   	leave  
  801785:	c3                   	ret    

00801786 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801786:	55                   	push   %ebp
  801787:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801789:	8b 55 0c             	mov    0xc(%ebp),%edx
  80178c:	8b 45 08             	mov    0x8(%ebp),%eax
  80178f:	6a 00                	push   $0x0
  801791:	6a 00                	push   $0x0
  801793:	6a 00                	push   $0x0
  801795:	52                   	push   %edx
  801796:	50                   	push   %eax
  801797:	6a 17                	push   $0x17
  801799:	e8 a9 fd ff ff       	call   801547 <syscall>
  80179e:	83 c4 18             	add    $0x18,%esp
}
  8017a1:	c9                   	leave  
  8017a2:	c3                   	ret    

008017a3 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8017a3:	55                   	push   %ebp
  8017a4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017a6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ac:	6a 00                	push   $0x0
  8017ae:	6a 00                	push   $0x0
  8017b0:	6a 00                	push   $0x0
  8017b2:	52                   	push   %edx
  8017b3:	50                   	push   %eax
  8017b4:	6a 18                	push   $0x18
  8017b6:	e8 8c fd ff ff       	call   801547 <syscall>
  8017bb:	83 c4 18             	add    $0x18,%esp
}
  8017be:	c9                   	leave  
  8017bf:	c3                   	ret    

008017c0 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8017c0:	55                   	push   %ebp
  8017c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c6:	6a 00                	push   $0x0
  8017c8:	ff 75 14             	pushl  0x14(%ebp)
  8017cb:	ff 75 10             	pushl  0x10(%ebp)
  8017ce:	ff 75 0c             	pushl  0xc(%ebp)
  8017d1:	50                   	push   %eax
  8017d2:	6a 19                	push   $0x19
  8017d4:	e8 6e fd ff ff       	call   801547 <syscall>
  8017d9:	83 c4 18             	add    $0x18,%esp
}
  8017dc:	c9                   	leave  
  8017dd:	c3                   	ret    

008017de <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017de:	55                   	push   %ebp
  8017df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e4:	6a 00                	push   $0x0
  8017e6:	6a 00                	push   $0x0
  8017e8:	6a 00                	push   $0x0
  8017ea:	6a 00                	push   $0x0
  8017ec:	50                   	push   %eax
  8017ed:	6a 1a                	push   $0x1a
  8017ef:	e8 53 fd ff ff       	call   801547 <syscall>
  8017f4:	83 c4 18             	add    $0x18,%esp
}
  8017f7:	90                   	nop
  8017f8:	c9                   	leave  
  8017f9:	c3                   	ret    

008017fa <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8017fa:	55                   	push   %ebp
  8017fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8017fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801800:	6a 00                	push   $0x0
  801802:	6a 00                	push   $0x0
  801804:	6a 00                	push   $0x0
  801806:	6a 00                	push   $0x0
  801808:	50                   	push   %eax
  801809:	6a 1b                	push   $0x1b
  80180b:	e8 37 fd ff ff       	call   801547 <syscall>
  801810:	83 c4 18             	add    $0x18,%esp
}
  801813:	c9                   	leave  
  801814:	c3                   	ret    

00801815 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801815:	55                   	push   %ebp
  801816:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801818:	6a 00                	push   $0x0
  80181a:	6a 00                	push   $0x0
  80181c:	6a 00                	push   $0x0
  80181e:	6a 00                	push   $0x0
  801820:	6a 00                	push   $0x0
  801822:	6a 05                	push   $0x5
  801824:	e8 1e fd ff ff       	call   801547 <syscall>
  801829:	83 c4 18             	add    $0x18,%esp
}
  80182c:	c9                   	leave  
  80182d:	c3                   	ret    

0080182e <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80182e:	55                   	push   %ebp
  80182f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801831:	6a 00                	push   $0x0
  801833:	6a 00                	push   $0x0
  801835:	6a 00                	push   $0x0
  801837:	6a 00                	push   $0x0
  801839:	6a 00                	push   $0x0
  80183b:	6a 06                	push   $0x6
  80183d:	e8 05 fd ff ff       	call   801547 <syscall>
  801842:	83 c4 18             	add    $0x18,%esp
}
  801845:	c9                   	leave  
  801846:	c3                   	ret    

00801847 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801847:	55                   	push   %ebp
  801848:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80184a:	6a 00                	push   $0x0
  80184c:	6a 00                	push   $0x0
  80184e:	6a 00                	push   $0x0
  801850:	6a 00                	push   $0x0
  801852:	6a 00                	push   $0x0
  801854:	6a 07                	push   $0x7
  801856:	e8 ec fc ff ff       	call   801547 <syscall>
  80185b:	83 c4 18             	add    $0x18,%esp
}
  80185e:	c9                   	leave  
  80185f:	c3                   	ret    

00801860 <sys_exit_env>:


void sys_exit_env(void)
{
  801860:	55                   	push   %ebp
  801861:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801863:	6a 00                	push   $0x0
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	6a 00                	push   $0x0
  80186b:	6a 00                	push   $0x0
  80186d:	6a 1c                	push   $0x1c
  80186f:	e8 d3 fc ff ff       	call   801547 <syscall>
  801874:	83 c4 18             	add    $0x18,%esp
}
  801877:	90                   	nop
  801878:	c9                   	leave  
  801879:	c3                   	ret    

0080187a <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80187a:	55                   	push   %ebp
  80187b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80187d:	6a 00                	push   $0x0
  80187f:	6a 00                	push   $0x0
  801881:	ff 75 10             	pushl  0x10(%ebp)
  801884:	ff 75 0c             	pushl  0xc(%ebp)
  801887:	ff 75 08             	pushl  0x8(%ebp)
  80188a:	6a 13                	push   $0x13
  80188c:	e8 b6 fc ff ff       	call   801547 <syscall>
  801891:	83 c4 18             	add    $0x18,%esp
	return ;
  801894:	90                   	nop
}
  801895:	c9                   	leave  
  801896:	c3                   	ret    

00801897 <sys_rcr2>:
uint32 sys_rcr2()
{
  801897:	55                   	push   %ebp
  801898:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80189a:	6a 00                	push   $0x0
  80189c:	6a 00                	push   $0x0
  80189e:	6a 00                	push   $0x0
  8018a0:	6a 00                	push   $0x0
  8018a2:	6a 00                	push   $0x0
  8018a4:	6a 1e                	push   $0x1e
  8018a6:	e8 9c fc ff ff       	call   801547 <syscall>
  8018ab:	83 c4 18             	add    $0x18,%esp
}
  8018ae:	c9                   	leave  
  8018af:	c3                   	ret    

008018b0 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8018b0:	55                   	push   %ebp
  8018b1:	89 e5                	mov    %esp,%ebp
  8018b3:	83 ec 04             	sub    $0x4,%esp
  8018b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8018bc:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8018c0:	6a 00                	push   $0x0
  8018c2:	6a 00                	push   $0x0
  8018c4:	6a 00                	push   $0x0
  8018c6:	6a 00                	push   $0x0
  8018c8:	50                   	push   %eax
  8018c9:	6a 1f                	push   $0x1f
  8018cb:	e8 77 fc ff ff       	call   801547 <syscall>
  8018d0:	83 c4 18             	add    $0x18,%esp
	return ;
  8018d3:	90                   	nop
}
  8018d4:	c9                   	leave  
  8018d5:	c3                   	ret    

008018d6 <rsttst>:
void rsttst()
{
  8018d6:	55                   	push   %ebp
  8018d7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018d9:	6a 00                	push   $0x0
  8018db:	6a 00                	push   $0x0
  8018dd:	6a 00                	push   $0x0
  8018df:	6a 00                	push   $0x0
  8018e1:	6a 00                	push   $0x0
  8018e3:	6a 21                	push   $0x21
  8018e5:	e8 5d fc ff ff       	call   801547 <syscall>
  8018ea:	83 c4 18             	add    $0x18,%esp
	return ;
  8018ed:	90                   	nop
}
  8018ee:	c9                   	leave  
  8018ef:	c3                   	ret    

008018f0 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8018f0:	55                   	push   %ebp
  8018f1:	89 e5                	mov    %esp,%ebp
  8018f3:	83 ec 04             	sub    $0x4,%esp
  8018f6:	8b 45 14             	mov    0x14(%ebp),%eax
  8018f9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8018fc:	8b 55 18             	mov    0x18(%ebp),%edx
  8018ff:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801903:	52                   	push   %edx
  801904:	50                   	push   %eax
  801905:	ff 75 10             	pushl  0x10(%ebp)
  801908:	ff 75 0c             	pushl  0xc(%ebp)
  80190b:	ff 75 08             	pushl  0x8(%ebp)
  80190e:	6a 20                	push   $0x20
  801910:	e8 32 fc ff ff       	call   801547 <syscall>
  801915:	83 c4 18             	add    $0x18,%esp
	return ;
  801918:	90                   	nop
}
  801919:	c9                   	leave  
  80191a:	c3                   	ret    

0080191b <chktst>:
void chktst(uint32 n)
{
  80191b:	55                   	push   %ebp
  80191c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80191e:	6a 00                	push   $0x0
  801920:	6a 00                	push   $0x0
  801922:	6a 00                	push   $0x0
  801924:	6a 00                	push   $0x0
  801926:	ff 75 08             	pushl  0x8(%ebp)
  801929:	6a 22                	push   $0x22
  80192b:	e8 17 fc ff ff       	call   801547 <syscall>
  801930:	83 c4 18             	add    $0x18,%esp
	return ;
  801933:	90                   	nop
}
  801934:	c9                   	leave  
  801935:	c3                   	ret    

00801936 <inctst>:

void inctst()
{
  801936:	55                   	push   %ebp
  801937:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801939:	6a 00                	push   $0x0
  80193b:	6a 00                	push   $0x0
  80193d:	6a 00                	push   $0x0
  80193f:	6a 00                	push   $0x0
  801941:	6a 00                	push   $0x0
  801943:	6a 23                	push   $0x23
  801945:	e8 fd fb ff ff       	call   801547 <syscall>
  80194a:	83 c4 18             	add    $0x18,%esp
	return ;
  80194d:	90                   	nop
}
  80194e:	c9                   	leave  
  80194f:	c3                   	ret    

00801950 <gettst>:
uint32 gettst()
{
  801950:	55                   	push   %ebp
  801951:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801953:	6a 00                	push   $0x0
  801955:	6a 00                	push   $0x0
  801957:	6a 00                	push   $0x0
  801959:	6a 00                	push   $0x0
  80195b:	6a 00                	push   $0x0
  80195d:	6a 24                	push   $0x24
  80195f:	e8 e3 fb ff ff       	call   801547 <syscall>
  801964:	83 c4 18             	add    $0x18,%esp
}
  801967:	c9                   	leave  
  801968:	c3                   	ret    

00801969 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801969:	55                   	push   %ebp
  80196a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80196c:	6a 00                	push   $0x0
  80196e:	6a 00                	push   $0x0
  801970:	6a 00                	push   $0x0
  801972:	6a 00                	push   $0x0
  801974:	6a 00                	push   $0x0
  801976:	6a 25                	push   $0x25
  801978:	e8 ca fb ff ff       	call   801547 <syscall>
  80197d:	83 c4 18             	add    $0x18,%esp
  801980:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  801985:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  80198a:	c9                   	leave  
  80198b:	c3                   	ret    

0080198c <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80198c:	55                   	push   %ebp
  80198d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80198f:	8b 45 08             	mov    0x8(%ebp),%eax
  801992:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801997:	6a 00                	push   $0x0
  801999:	6a 00                	push   $0x0
  80199b:	6a 00                	push   $0x0
  80199d:	6a 00                	push   $0x0
  80199f:	ff 75 08             	pushl  0x8(%ebp)
  8019a2:	6a 26                	push   $0x26
  8019a4:	e8 9e fb ff ff       	call   801547 <syscall>
  8019a9:	83 c4 18             	add    $0x18,%esp
	return ;
  8019ac:	90                   	nop
}
  8019ad:	c9                   	leave  
  8019ae:	c3                   	ret    

008019af <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8019af:	55                   	push   %ebp
  8019b0:	89 e5                	mov    %esp,%ebp
  8019b2:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019b3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019b6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8019bf:	6a 00                	push   $0x0
  8019c1:	53                   	push   %ebx
  8019c2:	51                   	push   %ecx
  8019c3:	52                   	push   %edx
  8019c4:	50                   	push   %eax
  8019c5:	6a 27                	push   $0x27
  8019c7:	e8 7b fb ff ff       	call   801547 <syscall>
  8019cc:	83 c4 18             	add    $0x18,%esp
}
  8019cf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019d2:	c9                   	leave  
  8019d3:	c3                   	ret    

008019d4 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019d4:	55                   	push   %ebp
  8019d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019d7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019da:	8b 45 08             	mov    0x8(%ebp),%eax
  8019dd:	6a 00                	push   $0x0
  8019df:	6a 00                	push   $0x0
  8019e1:	6a 00                	push   $0x0
  8019e3:	52                   	push   %edx
  8019e4:	50                   	push   %eax
  8019e5:	6a 28                	push   $0x28
  8019e7:	e8 5b fb ff ff       	call   801547 <syscall>
  8019ec:	83 c4 18             	add    $0x18,%esp
}
  8019ef:	c9                   	leave  
  8019f0:	c3                   	ret    

008019f1 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8019f1:	55                   	push   %ebp
  8019f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8019f4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019f7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8019fd:	6a 00                	push   $0x0
  8019ff:	51                   	push   %ecx
  801a00:	ff 75 10             	pushl  0x10(%ebp)
  801a03:	52                   	push   %edx
  801a04:	50                   	push   %eax
  801a05:	6a 29                	push   $0x29
  801a07:	e8 3b fb ff ff       	call   801547 <syscall>
  801a0c:	83 c4 18             	add    $0x18,%esp
}
  801a0f:	c9                   	leave  
  801a10:	c3                   	ret    

00801a11 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a11:	55                   	push   %ebp
  801a12:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a14:	6a 00                	push   $0x0
  801a16:	6a 00                	push   $0x0
  801a18:	ff 75 10             	pushl  0x10(%ebp)
  801a1b:	ff 75 0c             	pushl  0xc(%ebp)
  801a1e:	ff 75 08             	pushl  0x8(%ebp)
  801a21:	6a 12                	push   $0x12
  801a23:	e8 1f fb ff ff       	call   801547 <syscall>
  801a28:	83 c4 18             	add    $0x18,%esp
	return ;
  801a2b:	90                   	nop
}
  801a2c:	c9                   	leave  
  801a2d:	c3                   	ret    

00801a2e <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a2e:	55                   	push   %ebp
  801a2f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a31:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a34:	8b 45 08             	mov    0x8(%ebp),%eax
  801a37:	6a 00                	push   $0x0
  801a39:	6a 00                	push   $0x0
  801a3b:	6a 00                	push   $0x0
  801a3d:	52                   	push   %edx
  801a3e:	50                   	push   %eax
  801a3f:	6a 2a                	push   $0x2a
  801a41:	e8 01 fb ff ff       	call   801547 <syscall>
  801a46:	83 c4 18             	add    $0x18,%esp
	return;
  801a49:	90                   	nop
}
  801a4a:	c9                   	leave  
  801a4b:	c3                   	ret    

00801a4c <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a4c:	55                   	push   %ebp
  801a4d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a4f:	6a 00                	push   $0x0
  801a51:	6a 00                	push   $0x0
  801a53:	6a 00                	push   $0x0
  801a55:	6a 00                	push   $0x0
  801a57:	6a 00                	push   $0x0
  801a59:	6a 2b                	push   $0x2b
  801a5b:	e8 e7 fa ff ff       	call   801547 <syscall>
  801a60:	83 c4 18             	add    $0x18,%esp
}
  801a63:	c9                   	leave  
  801a64:	c3                   	ret    

00801a65 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a65:	55                   	push   %ebp
  801a66:	89 e5                	mov    %esp,%ebp
  801a68:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a6b:	83 ec 04             	sub    $0x4,%esp
  801a6e:	68 88 25 80 00       	push   $0x802588
  801a73:	68 0a 01 00 00       	push   $0x10a
  801a78:	68 98 25 80 00       	push   $0x802598
  801a7d:	e8 12 e9 ff ff       	call   800394 <_panic>

00801a82 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a82:	55                   	push   %ebp
  801a83:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a85:	6a 00                	push   $0x0
  801a87:	6a 00                	push   $0x0
  801a89:	6a 00                	push   $0x0
  801a8b:	ff 75 0c             	pushl  0xc(%ebp)
  801a8e:	ff 75 08             	pushl  0x8(%ebp)
  801a91:	6a 33                	push   $0x33
  801a93:	e8 af fa ff ff       	call   801547 <syscall>
  801a98:	83 c4 18             	add    $0x18,%esp
	return;
  801a9b:	90                   	nop
}
  801a9c:	c9                   	leave  
  801a9d:	c3                   	ret    

00801a9e <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a9e:	55                   	push   %ebp
  801a9f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801aa1:	6a 00                	push   $0x0
  801aa3:	6a 00                	push   $0x0
  801aa5:	6a 00                	push   $0x0
  801aa7:	ff 75 0c             	pushl  0xc(%ebp)
  801aaa:	ff 75 08             	pushl  0x8(%ebp)
  801aad:	6a 34                	push   $0x34
  801aaf:	e8 93 fa ff ff       	call   801547 <syscall>
  801ab4:	83 c4 18             	add    $0x18,%esp
	return ;
  801ab7:	90                   	nop
}
  801ab8:	c9                   	leave  
  801ab9:	c3                   	ret    
  801aba:	66 90                	xchg   %ax,%ax

00801abc <__udivdi3>:
  801abc:	55                   	push   %ebp
  801abd:	57                   	push   %edi
  801abe:	56                   	push   %esi
  801abf:	53                   	push   %ebx
  801ac0:	83 ec 1c             	sub    $0x1c,%esp
  801ac3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801ac7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801acb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801acf:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801ad3:	89 ca                	mov    %ecx,%edx
  801ad5:	89 f8                	mov    %edi,%eax
  801ad7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801adb:	85 f6                	test   %esi,%esi
  801add:	75 2d                	jne    801b0c <__udivdi3+0x50>
  801adf:	39 cf                	cmp    %ecx,%edi
  801ae1:	77 65                	ja     801b48 <__udivdi3+0x8c>
  801ae3:	89 fd                	mov    %edi,%ebp
  801ae5:	85 ff                	test   %edi,%edi
  801ae7:	75 0b                	jne    801af4 <__udivdi3+0x38>
  801ae9:	b8 01 00 00 00       	mov    $0x1,%eax
  801aee:	31 d2                	xor    %edx,%edx
  801af0:	f7 f7                	div    %edi
  801af2:	89 c5                	mov    %eax,%ebp
  801af4:	31 d2                	xor    %edx,%edx
  801af6:	89 c8                	mov    %ecx,%eax
  801af8:	f7 f5                	div    %ebp
  801afa:	89 c1                	mov    %eax,%ecx
  801afc:	89 d8                	mov    %ebx,%eax
  801afe:	f7 f5                	div    %ebp
  801b00:	89 cf                	mov    %ecx,%edi
  801b02:	89 fa                	mov    %edi,%edx
  801b04:	83 c4 1c             	add    $0x1c,%esp
  801b07:	5b                   	pop    %ebx
  801b08:	5e                   	pop    %esi
  801b09:	5f                   	pop    %edi
  801b0a:	5d                   	pop    %ebp
  801b0b:	c3                   	ret    
  801b0c:	39 ce                	cmp    %ecx,%esi
  801b0e:	77 28                	ja     801b38 <__udivdi3+0x7c>
  801b10:	0f bd fe             	bsr    %esi,%edi
  801b13:	83 f7 1f             	xor    $0x1f,%edi
  801b16:	75 40                	jne    801b58 <__udivdi3+0x9c>
  801b18:	39 ce                	cmp    %ecx,%esi
  801b1a:	72 0a                	jb     801b26 <__udivdi3+0x6a>
  801b1c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801b20:	0f 87 9e 00 00 00    	ja     801bc4 <__udivdi3+0x108>
  801b26:	b8 01 00 00 00       	mov    $0x1,%eax
  801b2b:	89 fa                	mov    %edi,%edx
  801b2d:	83 c4 1c             	add    $0x1c,%esp
  801b30:	5b                   	pop    %ebx
  801b31:	5e                   	pop    %esi
  801b32:	5f                   	pop    %edi
  801b33:	5d                   	pop    %ebp
  801b34:	c3                   	ret    
  801b35:	8d 76 00             	lea    0x0(%esi),%esi
  801b38:	31 ff                	xor    %edi,%edi
  801b3a:	31 c0                	xor    %eax,%eax
  801b3c:	89 fa                	mov    %edi,%edx
  801b3e:	83 c4 1c             	add    $0x1c,%esp
  801b41:	5b                   	pop    %ebx
  801b42:	5e                   	pop    %esi
  801b43:	5f                   	pop    %edi
  801b44:	5d                   	pop    %ebp
  801b45:	c3                   	ret    
  801b46:	66 90                	xchg   %ax,%ax
  801b48:	89 d8                	mov    %ebx,%eax
  801b4a:	f7 f7                	div    %edi
  801b4c:	31 ff                	xor    %edi,%edi
  801b4e:	89 fa                	mov    %edi,%edx
  801b50:	83 c4 1c             	add    $0x1c,%esp
  801b53:	5b                   	pop    %ebx
  801b54:	5e                   	pop    %esi
  801b55:	5f                   	pop    %edi
  801b56:	5d                   	pop    %ebp
  801b57:	c3                   	ret    
  801b58:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b5d:	89 eb                	mov    %ebp,%ebx
  801b5f:	29 fb                	sub    %edi,%ebx
  801b61:	89 f9                	mov    %edi,%ecx
  801b63:	d3 e6                	shl    %cl,%esi
  801b65:	89 c5                	mov    %eax,%ebp
  801b67:	88 d9                	mov    %bl,%cl
  801b69:	d3 ed                	shr    %cl,%ebp
  801b6b:	89 e9                	mov    %ebp,%ecx
  801b6d:	09 f1                	or     %esi,%ecx
  801b6f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b73:	89 f9                	mov    %edi,%ecx
  801b75:	d3 e0                	shl    %cl,%eax
  801b77:	89 c5                	mov    %eax,%ebp
  801b79:	89 d6                	mov    %edx,%esi
  801b7b:	88 d9                	mov    %bl,%cl
  801b7d:	d3 ee                	shr    %cl,%esi
  801b7f:	89 f9                	mov    %edi,%ecx
  801b81:	d3 e2                	shl    %cl,%edx
  801b83:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b87:	88 d9                	mov    %bl,%cl
  801b89:	d3 e8                	shr    %cl,%eax
  801b8b:	09 c2                	or     %eax,%edx
  801b8d:	89 d0                	mov    %edx,%eax
  801b8f:	89 f2                	mov    %esi,%edx
  801b91:	f7 74 24 0c          	divl   0xc(%esp)
  801b95:	89 d6                	mov    %edx,%esi
  801b97:	89 c3                	mov    %eax,%ebx
  801b99:	f7 e5                	mul    %ebp
  801b9b:	39 d6                	cmp    %edx,%esi
  801b9d:	72 19                	jb     801bb8 <__udivdi3+0xfc>
  801b9f:	74 0b                	je     801bac <__udivdi3+0xf0>
  801ba1:	89 d8                	mov    %ebx,%eax
  801ba3:	31 ff                	xor    %edi,%edi
  801ba5:	e9 58 ff ff ff       	jmp    801b02 <__udivdi3+0x46>
  801baa:	66 90                	xchg   %ax,%ax
  801bac:	8b 54 24 08          	mov    0x8(%esp),%edx
  801bb0:	89 f9                	mov    %edi,%ecx
  801bb2:	d3 e2                	shl    %cl,%edx
  801bb4:	39 c2                	cmp    %eax,%edx
  801bb6:	73 e9                	jae    801ba1 <__udivdi3+0xe5>
  801bb8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801bbb:	31 ff                	xor    %edi,%edi
  801bbd:	e9 40 ff ff ff       	jmp    801b02 <__udivdi3+0x46>
  801bc2:	66 90                	xchg   %ax,%ax
  801bc4:	31 c0                	xor    %eax,%eax
  801bc6:	e9 37 ff ff ff       	jmp    801b02 <__udivdi3+0x46>
  801bcb:	90                   	nop

00801bcc <__umoddi3>:
  801bcc:	55                   	push   %ebp
  801bcd:	57                   	push   %edi
  801bce:	56                   	push   %esi
  801bcf:	53                   	push   %ebx
  801bd0:	83 ec 1c             	sub    $0x1c,%esp
  801bd3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801bd7:	8b 74 24 34          	mov    0x34(%esp),%esi
  801bdb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801bdf:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801be3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801be7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801beb:	89 f3                	mov    %esi,%ebx
  801bed:	89 fa                	mov    %edi,%edx
  801bef:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801bf3:	89 34 24             	mov    %esi,(%esp)
  801bf6:	85 c0                	test   %eax,%eax
  801bf8:	75 1a                	jne    801c14 <__umoddi3+0x48>
  801bfa:	39 f7                	cmp    %esi,%edi
  801bfc:	0f 86 a2 00 00 00    	jbe    801ca4 <__umoddi3+0xd8>
  801c02:	89 c8                	mov    %ecx,%eax
  801c04:	89 f2                	mov    %esi,%edx
  801c06:	f7 f7                	div    %edi
  801c08:	89 d0                	mov    %edx,%eax
  801c0a:	31 d2                	xor    %edx,%edx
  801c0c:	83 c4 1c             	add    $0x1c,%esp
  801c0f:	5b                   	pop    %ebx
  801c10:	5e                   	pop    %esi
  801c11:	5f                   	pop    %edi
  801c12:	5d                   	pop    %ebp
  801c13:	c3                   	ret    
  801c14:	39 f0                	cmp    %esi,%eax
  801c16:	0f 87 ac 00 00 00    	ja     801cc8 <__umoddi3+0xfc>
  801c1c:	0f bd e8             	bsr    %eax,%ebp
  801c1f:	83 f5 1f             	xor    $0x1f,%ebp
  801c22:	0f 84 ac 00 00 00    	je     801cd4 <__umoddi3+0x108>
  801c28:	bf 20 00 00 00       	mov    $0x20,%edi
  801c2d:	29 ef                	sub    %ebp,%edi
  801c2f:	89 fe                	mov    %edi,%esi
  801c31:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801c35:	89 e9                	mov    %ebp,%ecx
  801c37:	d3 e0                	shl    %cl,%eax
  801c39:	89 d7                	mov    %edx,%edi
  801c3b:	89 f1                	mov    %esi,%ecx
  801c3d:	d3 ef                	shr    %cl,%edi
  801c3f:	09 c7                	or     %eax,%edi
  801c41:	89 e9                	mov    %ebp,%ecx
  801c43:	d3 e2                	shl    %cl,%edx
  801c45:	89 14 24             	mov    %edx,(%esp)
  801c48:	89 d8                	mov    %ebx,%eax
  801c4a:	d3 e0                	shl    %cl,%eax
  801c4c:	89 c2                	mov    %eax,%edx
  801c4e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c52:	d3 e0                	shl    %cl,%eax
  801c54:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c58:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c5c:	89 f1                	mov    %esi,%ecx
  801c5e:	d3 e8                	shr    %cl,%eax
  801c60:	09 d0                	or     %edx,%eax
  801c62:	d3 eb                	shr    %cl,%ebx
  801c64:	89 da                	mov    %ebx,%edx
  801c66:	f7 f7                	div    %edi
  801c68:	89 d3                	mov    %edx,%ebx
  801c6a:	f7 24 24             	mull   (%esp)
  801c6d:	89 c6                	mov    %eax,%esi
  801c6f:	89 d1                	mov    %edx,%ecx
  801c71:	39 d3                	cmp    %edx,%ebx
  801c73:	0f 82 87 00 00 00    	jb     801d00 <__umoddi3+0x134>
  801c79:	0f 84 91 00 00 00    	je     801d10 <__umoddi3+0x144>
  801c7f:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c83:	29 f2                	sub    %esi,%edx
  801c85:	19 cb                	sbb    %ecx,%ebx
  801c87:	89 d8                	mov    %ebx,%eax
  801c89:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c8d:	d3 e0                	shl    %cl,%eax
  801c8f:	89 e9                	mov    %ebp,%ecx
  801c91:	d3 ea                	shr    %cl,%edx
  801c93:	09 d0                	or     %edx,%eax
  801c95:	89 e9                	mov    %ebp,%ecx
  801c97:	d3 eb                	shr    %cl,%ebx
  801c99:	89 da                	mov    %ebx,%edx
  801c9b:	83 c4 1c             	add    $0x1c,%esp
  801c9e:	5b                   	pop    %ebx
  801c9f:	5e                   	pop    %esi
  801ca0:	5f                   	pop    %edi
  801ca1:	5d                   	pop    %ebp
  801ca2:	c3                   	ret    
  801ca3:	90                   	nop
  801ca4:	89 fd                	mov    %edi,%ebp
  801ca6:	85 ff                	test   %edi,%edi
  801ca8:	75 0b                	jne    801cb5 <__umoddi3+0xe9>
  801caa:	b8 01 00 00 00       	mov    $0x1,%eax
  801caf:	31 d2                	xor    %edx,%edx
  801cb1:	f7 f7                	div    %edi
  801cb3:	89 c5                	mov    %eax,%ebp
  801cb5:	89 f0                	mov    %esi,%eax
  801cb7:	31 d2                	xor    %edx,%edx
  801cb9:	f7 f5                	div    %ebp
  801cbb:	89 c8                	mov    %ecx,%eax
  801cbd:	f7 f5                	div    %ebp
  801cbf:	89 d0                	mov    %edx,%eax
  801cc1:	e9 44 ff ff ff       	jmp    801c0a <__umoddi3+0x3e>
  801cc6:	66 90                	xchg   %ax,%ax
  801cc8:	89 c8                	mov    %ecx,%eax
  801cca:	89 f2                	mov    %esi,%edx
  801ccc:	83 c4 1c             	add    $0x1c,%esp
  801ccf:	5b                   	pop    %ebx
  801cd0:	5e                   	pop    %esi
  801cd1:	5f                   	pop    %edi
  801cd2:	5d                   	pop    %ebp
  801cd3:	c3                   	ret    
  801cd4:	3b 04 24             	cmp    (%esp),%eax
  801cd7:	72 06                	jb     801cdf <__umoddi3+0x113>
  801cd9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801cdd:	77 0f                	ja     801cee <__umoddi3+0x122>
  801cdf:	89 f2                	mov    %esi,%edx
  801ce1:	29 f9                	sub    %edi,%ecx
  801ce3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801ce7:	89 14 24             	mov    %edx,(%esp)
  801cea:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801cee:	8b 44 24 04          	mov    0x4(%esp),%eax
  801cf2:	8b 14 24             	mov    (%esp),%edx
  801cf5:	83 c4 1c             	add    $0x1c,%esp
  801cf8:	5b                   	pop    %ebx
  801cf9:	5e                   	pop    %esi
  801cfa:	5f                   	pop    %edi
  801cfb:	5d                   	pop    %ebp
  801cfc:	c3                   	ret    
  801cfd:	8d 76 00             	lea    0x0(%esi),%esi
  801d00:	2b 04 24             	sub    (%esp),%eax
  801d03:	19 fa                	sbb    %edi,%edx
  801d05:	89 d1                	mov    %edx,%ecx
  801d07:	89 c6                	mov    %eax,%esi
  801d09:	e9 71 ff ff ff       	jmp    801c7f <__umoddi3+0xb3>
  801d0e:	66 90                	xchg   %ax,%ax
  801d10:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801d14:	72 ea                	jb     801d00 <__umoddi3+0x134>
  801d16:	89 d9                	mov    %ebx,%ecx
  801d18:	e9 62 ff ff ff       	jmp    801c7f <__umoddi3+0xb3>
