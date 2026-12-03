
obj/user/heap_program:     file format elf32-i386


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
  800031:	e8 12 02 00 00       	call   800248 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
/* *********************************************************** */

#include <inc/lib.h>

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	83 ec 5c             	sub    $0x5c,%esp
	int kilo = 1024;
  800041:	c7 45 d8 00 04 00 00 	movl   $0x400,-0x28(%ebp)
	int Mega = 1024*1024;
  800048:	c7 45 d4 00 00 10 00 	movl   $0x100000,-0x2c(%ebp)

	/// testing freeHeap()
	{
		uint32 size = 13*Mega;
  80004f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  800052:	89 d0                	mov    %edx,%eax
  800054:	01 c0                	add    %eax,%eax
  800056:	01 d0                	add    %edx,%eax
  800058:	c1 e0 02             	shl    $0x2,%eax
  80005b:	01 d0                	add    %edx,%eax
  80005d:	89 45 d0             	mov    %eax,-0x30(%ebp)
		char *x = malloc(sizeof( char)*size) ;
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	ff 75 d0             	pushl  -0x30(%ebp)
  800066:	e8 fd 17 00 00       	call   801868 <malloc>
  80006b:	83 c4 10             	add    $0x10,%esp
  80006e:	89 45 cc             	mov    %eax,-0x34(%ebp)

		char *y = malloc(sizeof( char)*size) ;
  800071:	83 ec 0c             	sub    $0xc,%esp
  800074:	ff 75 d0             	pushl  -0x30(%ebp)
  800077:	e8 ec 17 00 00       	call   801868 <malloc>
  80007c:	83 c4 10             	add    $0x10,%esp
  80007f:	89 45 c8             	mov    %eax,-0x38(%ebp)


		int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  800082:	e8 17 1f 00 00       	call   801f9e <sys_pf_calculate_allocated_pages>
  800087:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		x[1]=-1;
  80008a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80008d:	40                   	inc    %eax
  80008e:	c6 00 ff             	movb   $0xff,(%eax)

		x[5*Mega]=-1;
  800091:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  800094:	89 d0                	mov    %edx,%eax
  800096:	c1 e0 02             	shl    $0x2,%eax
  800099:	01 d0                	add    %edx,%eax
  80009b:	89 c2                	mov    %eax,%edx
  80009d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8000a0:	01 d0                	add    %edx,%eax
  8000a2:	c6 00 ff             	movb   $0xff,(%eax)

		//Access VA 0x200000
		int *p1 = (int *)0x200000 ;
  8000a5:	c7 45 c0 00 00 20 00 	movl   $0x200000,-0x40(%ebp)
		*p1 = -1 ;
  8000ac:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8000af:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)

		y[1*Mega]=-1;
  8000b5:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8000b8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8000bb:	01 d0                	add    %edx,%eax
  8000bd:	c6 00 ff             	movb   $0xff,(%eax)

		x[8*Mega] = -1;
  8000c0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8000c3:	c1 e0 03             	shl    $0x3,%eax
  8000c6:	89 c2                	mov    %eax,%edx
  8000c8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8000cb:	01 d0                	add    %edx,%eax
  8000cd:	c6 00 ff             	movb   $0xff,(%eax)

		x[12*Mega]=-1;
  8000d0:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8000d3:	89 d0                	mov    %edx,%eax
  8000d5:	01 c0                	add    %eax,%eax
  8000d7:	01 d0                	add    %edx,%eax
  8000d9:	c1 e0 02             	shl    $0x2,%eax
  8000dc:	89 c2                	mov    %eax,%edx
  8000de:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8000e1:	01 d0                	add    %edx,%eax
  8000e3:	c6 00 ff             	movb   $0xff,(%eax)


		//int usedDiskPages = sys_pf_calculate_allocated_pages() ;


		free(x);
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	ff 75 cc             	pushl  -0x34(%ebp)
  8000ec:	e8 bd 19 00 00       	call   801aae <free>
  8000f1:	83 c4 10             	add    $0x10,%esp
		free(y);
  8000f4:	83 ec 0c             	sub    $0xc,%esp
  8000f7:	ff 75 c8             	pushl  -0x38(%ebp)
  8000fa:	e8 af 19 00 00       	call   801aae <free>
  8000ff:	83 c4 10             	add    $0x10,%esp

		///		cprintf("%d\n",sys_pf_calculate_allocated_pages() - usedDiskPages);
		///assert((sys_pf_calculate_allocated_pages() - usedDiskPages) == 5 ); //4 pages + 1 table, that was not in WS

		int freePages = sys_calculate_free_frames();
  800102:	e8 4c 1e 00 00       	call   801f53 <sys_calculate_free_frames>
  800107:	89 45 bc             	mov    %eax,-0x44(%ebp)
		x = malloc(sizeof(char)*size) ;
  80010a:	83 ec 0c             	sub    $0xc,%esp
  80010d:	ff 75 d0             	pushl  -0x30(%ebp)
  800110:	e8 53 17 00 00       	call   801868 <malloc>
  800115:	83 c4 10             	add    $0x10,%esp
  800118:	89 45 cc             	mov    %eax,-0x34(%ebp)

		//Access VA 0x200000
		*p1 = -1 ;
  80011b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80011e:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)


		x[1]=-2;
  800124:	8b 45 cc             	mov    -0x34(%ebp),%eax
  800127:	40                   	inc    %eax
  800128:	c6 00 fe             	movb   $0xfe,(%eax)

		x[5*Mega]=-2;
  80012b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80012e:	89 d0                	mov    %edx,%eax
  800130:	c1 e0 02             	shl    $0x2,%eax
  800133:	01 d0                	add    %edx,%eax
  800135:	89 c2                	mov    %eax,%edx
  800137:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80013a:	01 d0                	add    %edx,%eax
  80013c:	c6 00 fe             	movb   $0xfe,(%eax)

		x[8*Mega] = -2;
  80013f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800142:	c1 e0 03             	shl    $0x3,%eax
  800145:	89 c2                	mov    %eax,%edx
  800147:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80014a:	01 d0                	add    %edx,%eax
  80014c:	c6 00 fe             	movb   $0xfe,(%eax)

//		x[12*Mega]=-2;

		uint32 pageWSEntries[7] = {0x80000000, 0x80500000, 0x80800000, 0x800000, 0x803000, 0x200000, 0xeebfd000};
  80014f:	8d 45 9c             	lea    -0x64(%ebp),%eax
  800152:	bb bc 2e 80 00       	mov    $0x802ebc,%ebx
  800157:	ba 07 00 00 00       	mov    $0x7,%edx
  80015c:	89 c7                	mov    %eax,%edi
  80015e:	89 de                	mov    %ebx,%esi
  800160:	89 d1                	mov    %edx,%ecx
  800162:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)

		int i = 0, j ;
  800164:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
		for (; i < 7; i++)
  80016b:	e9 81 00 00 00       	jmp    8001f1 <_main+0x1b9>
		{
			int found = 0 ;
  800170:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			for (j=0; j < (myEnv->page_WS_max_size); j++)
  800177:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80017e:	eb 3d                	jmp    8001bd <_main+0x185>
			{
				if (pageWSEntries[i] == ROUNDDOWN(myEnv->__uptr_pws[j].virtual_address,PAGE_SIZE) )
  800180:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800183:	8b 4c 85 9c          	mov    -0x64(%ebp,%eax,4),%ecx
  800187:	a1 20 40 80 00       	mov    0x804020,%eax
  80018c:	8b 98 7c 05 00 00    	mov    0x57c(%eax),%ebx
  800192:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800195:	89 d0                	mov    %edx,%eax
  800197:	01 c0                	add    %eax,%eax
  800199:	01 d0                	add    %edx,%eax
  80019b:	c1 e0 03             	shl    $0x3,%eax
  80019e:	01 d8                	add    %ebx,%eax
  8001a0:	8b 00                	mov    (%eax),%eax
  8001a2:	89 45 b8             	mov    %eax,-0x48(%ebp)
  8001a5:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8001a8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8001ad:	39 c1                	cmp    %eax,%ecx
  8001af:	75 09                	jne    8001ba <_main+0x182>
				{
					found = 1 ;
  8001b1:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
					break;
  8001b8:	eb 15                	jmp    8001cf <_main+0x197>

		int i = 0, j ;
		for (; i < 7; i++)
		{
			int found = 0 ;
			for (j=0; j < (myEnv->page_WS_max_size); j++)
  8001ba:	ff 45 e0             	incl   -0x20(%ebp)
  8001bd:	a1 20 40 80 00       	mov    0x804020,%eax
  8001c2:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8001c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8001cb:	39 c2                	cmp    %eax,%edx
  8001cd:	77 b1                	ja     800180 <_main+0x148>
				{
					found = 1 ;
					break;
				}
			}
			if (!found)
  8001cf:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8001d3:	75 19                	jne    8001ee <_main+0x1b6>
				panic("PAGE Placement algorithm failed after applying freeHeap. Page at VA %x is expected but not found", pageWSEntries[i]);
  8001d5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001d8:	8b 44 85 9c          	mov    -0x64(%ebp,%eax,4),%eax
  8001dc:	50                   	push   %eax
  8001dd:	68 c0 2d 80 00       	push   $0x802dc0
  8001e2:	6a 4c                	push   $0x4c
  8001e4:	68 21 2e 80 00       	push   $0x802e21
  8001e9:	e8 ba 02 00 00       	call   8004a8 <_panic>
//		x[12*Mega]=-2;

		uint32 pageWSEntries[7] = {0x80000000, 0x80500000, 0x80800000, 0x800000, 0x803000, 0x200000, 0xeebfd000};

		int i = 0, j ;
		for (; i < 7; i++)
  8001ee:	ff 45 e4             	incl   -0x1c(%ebp)
  8001f1:	83 7d e4 06          	cmpl   $0x6,-0x1c(%ebp)
  8001f5:	0f 8e 75 ff ff ff    	jle    800170 <_main+0x138>
			}
			if (!found)
				panic("PAGE Placement algorithm failed after applying freeHeap. Page at VA %x is expected but not found", pageWSEntries[i]);
		}

		if( (freePages - sys_calculate_free_frames() ) != 6 ) panic("Extra/Less memory are wrongly allocated. diff = %d, expected = %d", freePages - sys_calculate_free_frames(), 8);
  8001fb:	8b 5d bc             	mov    -0x44(%ebp),%ebx
  8001fe:	e8 50 1d 00 00       	call   801f53 <sys_calculate_free_frames>
  800203:	29 c3                	sub    %eax,%ebx
  800205:	89 d8                	mov    %ebx,%eax
  800207:	83 f8 06             	cmp    $0x6,%eax
  80020a:	74 23                	je     80022f <_main+0x1f7>
  80020c:	8b 5d bc             	mov    -0x44(%ebp),%ebx
  80020f:	e8 3f 1d 00 00       	call   801f53 <sys_calculate_free_frames>
  800214:	29 c3                	sub    %eax,%ebx
  800216:	89 d8                	mov    %ebx,%eax
  800218:	83 ec 0c             	sub    $0xc,%esp
  80021b:	6a 08                	push   $0x8
  80021d:	50                   	push   %eax
  80021e:	68 38 2e 80 00       	push   $0x802e38
  800223:	6a 4f                	push   $0x4f
  800225:	68 21 2e 80 00       	push   $0x802e21
  80022a:	e8 79 02 00 00       	call   8004a8 <_panic>
	}

	cprintf("Congratulations!! test HEAP_PROGRAM completed successfully.\n");
  80022f:	83 ec 0c             	sub    $0xc,%esp
  800232:	68 7c 2e 80 00       	push   $0x802e7c
  800237:	e8 3a 05 00 00       	call   800776 <cprintf>
  80023c:	83 c4 10             	add    $0x10,%esp


	return;
  80023f:	90                   	nop
}
  800240:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800243:	5b                   	pop    %ebx
  800244:	5e                   	pop    %esi
  800245:	5f                   	pop    %edi
  800246:	5d                   	pop    %ebp
  800247:	c3                   	ret    

00800248 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800248:	55                   	push   %ebp
  800249:	89 e5                	mov    %esp,%ebp
  80024b:	57                   	push   %edi
  80024c:	56                   	push   %esi
  80024d:	53                   	push   %ebx
  80024e:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800254:	e8 c2 1e 00 00       	call   80211b <sys_getenvindex>
  800259:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80025c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80025f:	89 d0                	mov    %edx,%eax
  800261:	c1 e0 03             	shl    $0x3,%eax
  800264:	01 d0                	add    %edx,%eax
  800266:	c1 e0 07             	shl    $0x7,%eax
  800269:	29 d0                	sub    %edx,%eax
  80026b:	c1 e0 02             	shl    $0x2,%eax
  80026e:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800273:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800278:	a1 20 40 80 00       	mov    0x804020,%eax
  80027d:	8a 40 10             	mov    0x10(%eax),%al
  800280:	84 c0                	test   %al,%al
  800282:	74 0d                	je     800291 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800284:	a1 20 40 80 00       	mov    0x804020,%eax
  800289:	83 c0 10             	add    $0x10,%eax
  80028c:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800291:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800295:	7e 0a                	jle    8002a1 <libmain+0x59>
		binaryname = argv[0];
  800297:	8b 45 0c             	mov    0xc(%ebp),%eax
  80029a:	8b 00                	mov    (%eax),%eax
  80029c:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8002a1:	83 ec 08             	sub    $0x8,%esp
  8002a4:	ff 75 0c             	pushl  0xc(%ebp)
  8002a7:	ff 75 08             	pushl  0x8(%ebp)
  8002aa:	e8 89 fd ff ff       	call   800038 <_main>
  8002af:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8002b2:	a1 00 40 80 00       	mov    0x804000,%eax
  8002b7:	85 c0                	test   %eax,%eax
  8002b9:	0f 84 b7 01 00 00    	je     800476 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8002bf:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8002c5:	bb 14 30 80 00       	mov    $0x803014,%ebx
  8002ca:	ba 0e 00 00 00       	mov    $0xe,%edx
  8002cf:	89 c7                	mov    %eax,%edi
  8002d1:	89 de                	mov    %ebx,%esi
  8002d3:	89 d1                	mov    %edx,%ecx
  8002d5:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8002d7:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8002dd:	b9 56 00 00 00       	mov    $0x56,%ecx
  8002e2:	b0 00                	mov    $0x0,%al
  8002e4:	89 d7                	mov    %edx,%edi
  8002e6:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8002e8:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8002ef:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8002f2:	83 ec 08             	sub    $0x8,%esp
  8002f5:	50                   	push   %eax
  8002f6:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8002fc:	50                   	push   %eax
  8002fd:	e8 19 20 00 00       	call   80231b <sys_utilities>
  800302:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800305:	e8 99 1b 00 00       	call   801ea3 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80030a:	83 ec 0c             	sub    $0xc,%esp
  80030d:	68 f0 2e 80 00       	push   $0x802ef0
  800312:	e8 5f 04 00 00       	call   800776 <cprintf>
  800317:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80031a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80031d:	85 c0                	test   %eax,%eax
  80031f:	74 58                	je     800379 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800321:	e8 13 20 00 00       	call   802339 <sys_get_optimal_num_faults>
  800326:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800329:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80032f:	bb 78 30 80 00       	mov    $0x803078,%ebx
  800334:	ba 11 00 00 00       	mov    $0x11,%edx
  800339:	89 c7                	mov    %eax,%edi
  80033b:	89 de                	mov    %ebx,%esi
  80033d:	89 d1                	mov    %edx,%ecx
  80033f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800341:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800344:	b9 53 00 00 00       	mov    $0x53,%ecx
  800349:	b0 00                	mov    $0x0,%al
  80034b:	89 d7                	mov    %edx,%edi
  80034d:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80034f:	83 ec 08             	sub    $0x8,%esp
  800352:	ff 75 dc             	pushl  -0x24(%ebp)
  800355:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80035b:	50                   	push   %eax
  80035c:	e8 ba 1f 00 00       	call   80231b <sys_utilities>
  800361:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800364:	83 ec 08             	sub    $0x8,%esp
  800367:	ff 75 dc             	pushl  -0x24(%ebp)
  80036a:	68 18 2f 80 00       	push   $0x802f18
  80036f:	e8 02 04 00 00       	call   800776 <cprintf>
  800374:	83 c4 10             	add    $0x10,%esp
  800377:	eb 59                	jmp    8003d2 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800379:	a1 20 40 80 00       	mov    0x804020,%eax
  80037e:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800384:	a1 20 40 80 00       	mov    0x804020,%eax
  800389:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  80038f:	83 ec 04             	sub    $0x4,%esp
  800392:	52                   	push   %edx
  800393:	50                   	push   %eax
  800394:	68 3c 2f 80 00       	push   $0x802f3c
  800399:	e8 d8 03 00 00       	call   800776 <cprintf>
  80039e:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003a1:	a1 20 40 80 00       	mov    0x804020,%eax
  8003a6:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  8003ac:	a1 20 40 80 00       	mov    0x804020,%eax
  8003b1:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  8003b7:	a1 20 40 80 00       	mov    0x804020,%eax
  8003bc:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8003c2:	51                   	push   %ecx
  8003c3:	52                   	push   %edx
  8003c4:	50                   	push   %eax
  8003c5:	68 64 2f 80 00       	push   $0x802f64
  8003ca:	e8 a7 03 00 00       	call   800776 <cprintf>
  8003cf:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8003d2:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d7:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8003dd:	83 ec 08             	sub    $0x8,%esp
  8003e0:	50                   	push   %eax
  8003e1:	68 bc 2f 80 00       	push   $0x802fbc
  8003e6:	e8 8b 03 00 00       	call   800776 <cprintf>
  8003eb:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8003ee:	83 ec 0c             	sub    $0xc,%esp
  8003f1:	68 d0 2f 80 00       	push   $0x802fd0
  8003f6:	e8 7b 03 00 00       	call   800776 <cprintf>
  8003fb:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8003fe:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800405:	eb 28                	jmp    80042f <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800407:	a1 20 40 80 00       	mov    0x804020,%eax
  80040c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80040f:	81 c2 74 04 00 00    	add    $0x474,%edx
  800415:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800418:	83 ec 04             	sub    $0x4,%esp
  80041b:	50                   	push   %eax
  80041c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80041f:	68 e7 2f 80 00       	push   $0x802fe7
  800424:	e8 4d 03 00 00       	call   800776 <cprintf>
  800429:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80042c:	ff 45 e4             	incl   -0x1c(%ebp)
  80042f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800433:	7e d2                	jle    800407 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800435:	83 ec 0c             	sub    $0xc,%esp
  800438:	68 f6 2f 80 00       	push   $0x802ff6
  80043d:	e8 34 03 00 00       	call   800776 <cprintf>
  800442:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800445:	a1 20 40 80 00       	mov    0x804020,%eax
  80044a:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800450:	83 ec 08             	sub    $0x8,%esp
  800453:	50                   	push   %eax
  800454:	68 fa 2f 80 00       	push   $0x802ffa
  800459:	e8 18 03 00 00       	call   800776 <cprintf>
  80045e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800461:	83 ec 0c             	sub    $0xc,%esp
  800464:	68 f0 2e 80 00       	push   $0x802ef0
  800469:	e8 08 03 00 00       	call   800776 <cprintf>
  80046e:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800471:	e8 47 1a 00 00       	call   801ebd <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800476:	e8 1f 00 00 00       	call   80049a <exit>
}
  80047b:	90                   	nop
  80047c:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80047f:	5b                   	pop    %ebx
  800480:	5e                   	pop    %esi
  800481:	5f                   	pop    %edi
  800482:	5d                   	pop    %ebp
  800483:	c3                   	ret    

00800484 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800484:	55                   	push   %ebp
  800485:	89 e5                	mov    %esp,%ebp
  800487:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80048a:	83 ec 0c             	sub    $0xc,%esp
  80048d:	6a 00                	push   $0x0
  80048f:	e8 53 1c 00 00       	call   8020e7 <sys_destroy_env>
  800494:	83 c4 10             	add    $0x10,%esp
}
  800497:	90                   	nop
  800498:	c9                   	leave  
  800499:	c3                   	ret    

0080049a <exit>:

void
exit(void)
{
  80049a:	55                   	push   %ebp
  80049b:	89 e5                	mov    %esp,%ebp
  80049d:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004a0:	e8 a8 1c 00 00       	call   80214d <sys_exit_env>
}
  8004a5:	90                   	nop
  8004a6:	c9                   	leave  
  8004a7:	c3                   	ret    

008004a8 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8004a8:	55                   	push   %ebp
  8004a9:	89 e5                	mov    %esp,%ebp
  8004ab:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8004ae:	8d 45 10             	lea    0x10(%ebp),%eax
  8004b1:	83 c0 04             	add    $0x4,%eax
  8004b4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8004b7:	a1 28 41 80 00       	mov    0x804128,%eax
  8004bc:	85 c0                	test   %eax,%eax
  8004be:	74 16                	je     8004d6 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8004c0:	a1 28 41 80 00       	mov    0x804128,%eax
  8004c5:	83 ec 08             	sub    $0x8,%esp
  8004c8:	50                   	push   %eax
  8004c9:	68 dc 30 80 00       	push   $0x8030dc
  8004ce:	e8 a3 02 00 00       	call   800776 <cprintf>
  8004d3:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8004d6:	a1 04 40 80 00       	mov    0x804004,%eax
  8004db:	83 ec 0c             	sub    $0xc,%esp
  8004de:	ff 75 0c             	pushl  0xc(%ebp)
  8004e1:	ff 75 08             	pushl  0x8(%ebp)
  8004e4:	50                   	push   %eax
  8004e5:	68 e4 30 80 00       	push   $0x8030e4
  8004ea:	6a 74                	push   $0x74
  8004ec:	e8 b2 02 00 00       	call   8007a3 <cprintf_colored>
  8004f1:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8004f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8004f7:	83 ec 08             	sub    $0x8,%esp
  8004fa:	ff 75 f4             	pushl  -0xc(%ebp)
  8004fd:	50                   	push   %eax
  8004fe:	e8 04 02 00 00       	call   800707 <vcprintf>
  800503:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800506:	83 ec 08             	sub    $0x8,%esp
  800509:	6a 00                	push   $0x0
  80050b:	68 0c 31 80 00       	push   $0x80310c
  800510:	e8 f2 01 00 00       	call   800707 <vcprintf>
  800515:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800518:	e8 7d ff ff ff       	call   80049a <exit>

	// should not return here
	while (1) ;
  80051d:	eb fe                	jmp    80051d <_panic+0x75>

0080051f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80051f:	55                   	push   %ebp
  800520:	89 e5                	mov    %esp,%ebp
  800522:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800525:	a1 20 40 80 00       	mov    0x804020,%eax
  80052a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800530:	8b 45 0c             	mov    0xc(%ebp),%eax
  800533:	39 c2                	cmp    %eax,%edx
  800535:	74 14                	je     80054b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800537:	83 ec 04             	sub    $0x4,%esp
  80053a:	68 10 31 80 00       	push   $0x803110
  80053f:	6a 26                	push   $0x26
  800541:	68 5c 31 80 00       	push   $0x80315c
  800546:	e8 5d ff ff ff       	call   8004a8 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80054b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800552:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800559:	e9 c5 00 00 00       	jmp    800623 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80055e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800561:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800568:	8b 45 08             	mov    0x8(%ebp),%eax
  80056b:	01 d0                	add    %edx,%eax
  80056d:	8b 00                	mov    (%eax),%eax
  80056f:	85 c0                	test   %eax,%eax
  800571:	75 08                	jne    80057b <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800573:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800576:	e9 a5 00 00 00       	jmp    800620 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80057b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800582:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800589:	eb 69                	jmp    8005f4 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80058b:	a1 20 40 80 00       	mov    0x804020,%eax
  800590:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800596:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800599:	89 d0                	mov    %edx,%eax
  80059b:	01 c0                	add    %eax,%eax
  80059d:	01 d0                	add    %edx,%eax
  80059f:	c1 e0 03             	shl    $0x3,%eax
  8005a2:	01 c8                	add    %ecx,%eax
  8005a4:	8a 40 04             	mov    0x4(%eax),%al
  8005a7:	84 c0                	test   %al,%al
  8005a9:	75 46                	jne    8005f1 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8005ab:	a1 20 40 80 00       	mov    0x804020,%eax
  8005b0:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005b6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005b9:	89 d0                	mov    %edx,%eax
  8005bb:	01 c0                	add    %eax,%eax
  8005bd:	01 d0                	add    %edx,%eax
  8005bf:	c1 e0 03             	shl    $0x3,%eax
  8005c2:	01 c8                	add    %ecx,%eax
  8005c4:	8b 00                	mov    (%eax),%eax
  8005c6:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8005c9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005cc:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8005d1:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8005d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005d6:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e0:	01 c8                	add    %ecx,%eax
  8005e2:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8005e4:	39 c2                	cmp    %eax,%edx
  8005e6:	75 09                	jne    8005f1 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8005e8:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8005ef:	eb 15                	jmp    800606 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005f1:	ff 45 e8             	incl   -0x18(%ebp)
  8005f4:	a1 20 40 80 00       	mov    0x804020,%eax
  8005f9:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005ff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800602:	39 c2                	cmp    %eax,%edx
  800604:	77 85                	ja     80058b <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800606:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80060a:	75 14                	jne    800620 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80060c:	83 ec 04             	sub    $0x4,%esp
  80060f:	68 68 31 80 00       	push   $0x803168
  800614:	6a 3a                	push   $0x3a
  800616:	68 5c 31 80 00       	push   $0x80315c
  80061b:	e8 88 fe ff ff       	call   8004a8 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800620:	ff 45 f0             	incl   -0x10(%ebp)
  800623:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800626:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800629:	0f 8c 2f ff ff ff    	jl     80055e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80062f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800636:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80063d:	eb 26                	jmp    800665 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80063f:	a1 20 40 80 00       	mov    0x804020,%eax
  800644:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80064a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80064d:	89 d0                	mov    %edx,%eax
  80064f:	01 c0                	add    %eax,%eax
  800651:	01 d0                	add    %edx,%eax
  800653:	c1 e0 03             	shl    $0x3,%eax
  800656:	01 c8                	add    %ecx,%eax
  800658:	8a 40 04             	mov    0x4(%eax),%al
  80065b:	3c 01                	cmp    $0x1,%al
  80065d:	75 03                	jne    800662 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80065f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800662:	ff 45 e0             	incl   -0x20(%ebp)
  800665:	a1 20 40 80 00       	mov    0x804020,%eax
  80066a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800670:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800673:	39 c2                	cmp    %eax,%edx
  800675:	77 c8                	ja     80063f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800677:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80067a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80067d:	74 14                	je     800693 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80067f:	83 ec 04             	sub    $0x4,%esp
  800682:	68 bc 31 80 00       	push   $0x8031bc
  800687:	6a 44                	push   $0x44
  800689:	68 5c 31 80 00       	push   $0x80315c
  80068e:	e8 15 fe ff ff       	call   8004a8 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800693:	90                   	nop
  800694:	c9                   	leave  
  800695:	c3                   	ret    

00800696 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800696:	55                   	push   %ebp
  800697:	89 e5                	mov    %esp,%ebp
  800699:	53                   	push   %ebx
  80069a:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80069d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006a0:	8b 00                	mov    (%eax),%eax
  8006a2:	8d 48 01             	lea    0x1(%eax),%ecx
  8006a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006a8:	89 0a                	mov    %ecx,(%edx)
  8006aa:	8b 55 08             	mov    0x8(%ebp),%edx
  8006ad:	88 d1                	mov    %dl,%cl
  8006af:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006b2:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8006b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006b9:	8b 00                	mov    (%eax),%eax
  8006bb:	3d ff 00 00 00       	cmp    $0xff,%eax
  8006c0:	75 30                	jne    8006f2 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8006c2:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  8006c8:	a0 40 40 80 00       	mov    0x804040,%al
  8006cd:	0f b6 c0             	movzbl %al,%eax
  8006d0:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8006d3:	8b 09                	mov    (%ecx),%ecx
  8006d5:	89 cb                	mov    %ecx,%ebx
  8006d7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8006da:	83 c1 08             	add    $0x8,%ecx
  8006dd:	52                   	push   %edx
  8006de:	50                   	push   %eax
  8006df:	53                   	push   %ebx
  8006e0:	51                   	push   %ecx
  8006e1:	e8 79 17 00 00       	call   801e5f <sys_cputs>
  8006e6:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8006e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006ec:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8006f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006f5:	8b 40 04             	mov    0x4(%eax),%eax
  8006f8:	8d 50 01             	lea    0x1(%eax),%edx
  8006fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006fe:	89 50 04             	mov    %edx,0x4(%eax)
}
  800701:	90                   	nop
  800702:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800705:	c9                   	leave  
  800706:	c3                   	ret    

00800707 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800707:	55                   	push   %ebp
  800708:	89 e5                	mov    %esp,%ebp
  80070a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800710:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800717:	00 00 00 
	b.cnt = 0;
  80071a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800721:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800724:	ff 75 0c             	pushl  0xc(%ebp)
  800727:	ff 75 08             	pushl  0x8(%ebp)
  80072a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800730:	50                   	push   %eax
  800731:	68 96 06 80 00       	push   $0x800696
  800736:	e8 5a 02 00 00       	call   800995 <vprintfmt>
  80073b:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80073e:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800744:	a0 40 40 80 00       	mov    0x804040,%al
  800749:	0f b6 c0             	movzbl %al,%eax
  80074c:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800752:	52                   	push   %edx
  800753:	50                   	push   %eax
  800754:	51                   	push   %ecx
  800755:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80075b:	83 c0 08             	add    $0x8,%eax
  80075e:	50                   	push   %eax
  80075f:	e8 fb 16 00 00       	call   801e5f <sys_cputs>
  800764:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800767:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  80076e:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800774:	c9                   	leave  
  800775:	c3                   	ret    

00800776 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800776:	55                   	push   %ebp
  800777:	89 e5                	mov    %esp,%ebp
  800779:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80077c:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800783:	8d 45 0c             	lea    0xc(%ebp),%eax
  800786:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800789:	8b 45 08             	mov    0x8(%ebp),%eax
  80078c:	83 ec 08             	sub    $0x8,%esp
  80078f:	ff 75 f4             	pushl  -0xc(%ebp)
  800792:	50                   	push   %eax
  800793:	e8 6f ff ff ff       	call   800707 <vcprintf>
  800798:	83 c4 10             	add    $0x10,%esp
  80079b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80079e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007a1:	c9                   	leave  
  8007a2:	c3                   	ret    

008007a3 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8007a3:	55                   	push   %ebp
  8007a4:	89 e5                	mov    %esp,%ebp
  8007a6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007a9:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8007b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b3:	c1 e0 08             	shl    $0x8,%eax
  8007b6:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  8007bb:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007be:	83 c0 04             	add    $0x4,%eax
  8007c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007c7:	83 ec 08             	sub    $0x8,%esp
  8007ca:	ff 75 f4             	pushl  -0xc(%ebp)
  8007cd:	50                   	push   %eax
  8007ce:	e8 34 ff ff ff       	call   800707 <vcprintf>
  8007d3:	83 c4 10             	add    $0x10,%esp
  8007d6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8007d9:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  8007e0:	07 00 00 

	return cnt;
  8007e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007e6:	c9                   	leave  
  8007e7:	c3                   	ret    

008007e8 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8007e8:	55                   	push   %ebp
  8007e9:	89 e5                	mov    %esp,%ebp
  8007eb:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8007ee:	e8 b0 16 00 00       	call   801ea3 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8007f3:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007f6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8007f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fc:	83 ec 08             	sub    $0x8,%esp
  8007ff:	ff 75 f4             	pushl  -0xc(%ebp)
  800802:	50                   	push   %eax
  800803:	e8 ff fe ff ff       	call   800707 <vcprintf>
  800808:	83 c4 10             	add    $0x10,%esp
  80080b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80080e:	e8 aa 16 00 00       	call   801ebd <sys_unlock_cons>
	return cnt;
  800813:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800816:	c9                   	leave  
  800817:	c3                   	ret    

00800818 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800818:	55                   	push   %ebp
  800819:	89 e5                	mov    %esp,%ebp
  80081b:	53                   	push   %ebx
  80081c:	83 ec 14             	sub    $0x14,%esp
  80081f:	8b 45 10             	mov    0x10(%ebp),%eax
  800822:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800825:	8b 45 14             	mov    0x14(%ebp),%eax
  800828:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80082b:	8b 45 18             	mov    0x18(%ebp),%eax
  80082e:	ba 00 00 00 00       	mov    $0x0,%edx
  800833:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800836:	77 55                	ja     80088d <printnum+0x75>
  800838:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80083b:	72 05                	jb     800842 <printnum+0x2a>
  80083d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800840:	77 4b                	ja     80088d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800842:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800845:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800848:	8b 45 18             	mov    0x18(%ebp),%eax
  80084b:	ba 00 00 00 00       	mov    $0x0,%edx
  800850:	52                   	push   %edx
  800851:	50                   	push   %eax
  800852:	ff 75 f4             	pushl  -0xc(%ebp)
  800855:	ff 75 f0             	pushl  -0x10(%ebp)
  800858:	e8 f7 22 00 00       	call   802b54 <__udivdi3>
  80085d:	83 c4 10             	add    $0x10,%esp
  800860:	83 ec 04             	sub    $0x4,%esp
  800863:	ff 75 20             	pushl  0x20(%ebp)
  800866:	53                   	push   %ebx
  800867:	ff 75 18             	pushl  0x18(%ebp)
  80086a:	52                   	push   %edx
  80086b:	50                   	push   %eax
  80086c:	ff 75 0c             	pushl  0xc(%ebp)
  80086f:	ff 75 08             	pushl  0x8(%ebp)
  800872:	e8 a1 ff ff ff       	call   800818 <printnum>
  800877:	83 c4 20             	add    $0x20,%esp
  80087a:	eb 1a                	jmp    800896 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80087c:	83 ec 08             	sub    $0x8,%esp
  80087f:	ff 75 0c             	pushl  0xc(%ebp)
  800882:	ff 75 20             	pushl  0x20(%ebp)
  800885:	8b 45 08             	mov    0x8(%ebp),%eax
  800888:	ff d0                	call   *%eax
  80088a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80088d:	ff 4d 1c             	decl   0x1c(%ebp)
  800890:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800894:	7f e6                	jg     80087c <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800896:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800899:	bb 00 00 00 00       	mov    $0x0,%ebx
  80089e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008a1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008a4:	53                   	push   %ebx
  8008a5:	51                   	push   %ecx
  8008a6:	52                   	push   %edx
  8008a7:	50                   	push   %eax
  8008a8:	e8 b7 23 00 00       	call   802c64 <__umoddi3>
  8008ad:	83 c4 10             	add    $0x10,%esp
  8008b0:	05 34 34 80 00       	add    $0x803434,%eax
  8008b5:	8a 00                	mov    (%eax),%al
  8008b7:	0f be c0             	movsbl %al,%eax
  8008ba:	83 ec 08             	sub    $0x8,%esp
  8008bd:	ff 75 0c             	pushl  0xc(%ebp)
  8008c0:	50                   	push   %eax
  8008c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c4:	ff d0                	call   *%eax
  8008c6:	83 c4 10             	add    $0x10,%esp
}
  8008c9:	90                   	nop
  8008ca:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8008cd:	c9                   	leave  
  8008ce:	c3                   	ret    

008008cf <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8008cf:	55                   	push   %ebp
  8008d0:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8008d2:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8008d6:	7e 1c                	jle    8008f4 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8008d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008db:	8b 00                	mov    (%eax),%eax
  8008dd:	8d 50 08             	lea    0x8(%eax),%edx
  8008e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e3:	89 10                	mov    %edx,(%eax)
  8008e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e8:	8b 00                	mov    (%eax),%eax
  8008ea:	83 e8 08             	sub    $0x8,%eax
  8008ed:	8b 50 04             	mov    0x4(%eax),%edx
  8008f0:	8b 00                	mov    (%eax),%eax
  8008f2:	eb 40                	jmp    800934 <getuint+0x65>
	else if (lflag)
  8008f4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8008f8:	74 1e                	je     800918 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8008fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8008fd:	8b 00                	mov    (%eax),%eax
  8008ff:	8d 50 04             	lea    0x4(%eax),%edx
  800902:	8b 45 08             	mov    0x8(%ebp),%eax
  800905:	89 10                	mov    %edx,(%eax)
  800907:	8b 45 08             	mov    0x8(%ebp),%eax
  80090a:	8b 00                	mov    (%eax),%eax
  80090c:	83 e8 04             	sub    $0x4,%eax
  80090f:	8b 00                	mov    (%eax),%eax
  800911:	ba 00 00 00 00       	mov    $0x0,%edx
  800916:	eb 1c                	jmp    800934 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800918:	8b 45 08             	mov    0x8(%ebp),%eax
  80091b:	8b 00                	mov    (%eax),%eax
  80091d:	8d 50 04             	lea    0x4(%eax),%edx
  800920:	8b 45 08             	mov    0x8(%ebp),%eax
  800923:	89 10                	mov    %edx,(%eax)
  800925:	8b 45 08             	mov    0x8(%ebp),%eax
  800928:	8b 00                	mov    (%eax),%eax
  80092a:	83 e8 04             	sub    $0x4,%eax
  80092d:	8b 00                	mov    (%eax),%eax
  80092f:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800934:	5d                   	pop    %ebp
  800935:	c3                   	ret    

00800936 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800936:	55                   	push   %ebp
  800937:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800939:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80093d:	7e 1c                	jle    80095b <getint+0x25>
		return va_arg(*ap, long long);
  80093f:	8b 45 08             	mov    0x8(%ebp),%eax
  800942:	8b 00                	mov    (%eax),%eax
  800944:	8d 50 08             	lea    0x8(%eax),%edx
  800947:	8b 45 08             	mov    0x8(%ebp),%eax
  80094a:	89 10                	mov    %edx,(%eax)
  80094c:	8b 45 08             	mov    0x8(%ebp),%eax
  80094f:	8b 00                	mov    (%eax),%eax
  800951:	83 e8 08             	sub    $0x8,%eax
  800954:	8b 50 04             	mov    0x4(%eax),%edx
  800957:	8b 00                	mov    (%eax),%eax
  800959:	eb 38                	jmp    800993 <getint+0x5d>
	else if (lflag)
  80095b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80095f:	74 1a                	je     80097b <getint+0x45>
		return va_arg(*ap, long);
  800961:	8b 45 08             	mov    0x8(%ebp),%eax
  800964:	8b 00                	mov    (%eax),%eax
  800966:	8d 50 04             	lea    0x4(%eax),%edx
  800969:	8b 45 08             	mov    0x8(%ebp),%eax
  80096c:	89 10                	mov    %edx,(%eax)
  80096e:	8b 45 08             	mov    0x8(%ebp),%eax
  800971:	8b 00                	mov    (%eax),%eax
  800973:	83 e8 04             	sub    $0x4,%eax
  800976:	8b 00                	mov    (%eax),%eax
  800978:	99                   	cltd   
  800979:	eb 18                	jmp    800993 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80097b:	8b 45 08             	mov    0x8(%ebp),%eax
  80097e:	8b 00                	mov    (%eax),%eax
  800980:	8d 50 04             	lea    0x4(%eax),%edx
  800983:	8b 45 08             	mov    0x8(%ebp),%eax
  800986:	89 10                	mov    %edx,(%eax)
  800988:	8b 45 08             	mov    0x8(%ebp),%eax
  80098b:	8b 00                	mov    (%eax),%eax
  80098d:	83 e8 04             	sub    $0x4,%eax
  800990:	8b 00                	mov    (%eax),%eax
  800992:	99                   	cltd   
}
  800993:	5d                   	pop    %ebp
  800994:	c3                   	ret    

00800995 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800995:	55                   	push   %ebp
  800996:	89 e5                	mov    %esp,%ebp
  800998:	56                   	push   %esi
  800999:	53                   	push   %ebx
  80099a:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80099d:	eb 17                	jmp    8009b6 <vprintfmt+0x21>
			if (ch == '\0')
  80099f:	85 db                	test   %ebx,%ebx
  8009a1:	0f 84 c1 03 00 00    	je     800d68 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8009a7:	83 ec 08             	sub    $0x8,%esp
  8009aa:	ff 75 0c             	pushl  0xc(%ebp)
  8009ad:	53                   	push   %ebx
  8009ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b1:	ff d0                	call   *%eax
  8009b3:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8009b9:	8d 50 01             	lea    0x1(%eax),%edx
  8009bc:	89 55 10             	mov    %edx,0x10(%ebp)
  8009bf:	8a 00                	mov    (%eax),%al
  8009c1:	0f b6 d8             	movzbl %al,%ebx
  8009c4:	83 fb 25             	cmp    $0x25,%ebx
  8009c7:	75 d6                	jne    80099f <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8009c9:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8009cd:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8009d4:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8009db:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8009e2:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8009e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8009ec:	8d 50 01             	lea    0x1(%eax),%edx
  8009ef:	89 55 10             	mov    %edx,0x10(%ebp)
  8009f2:	8a 00                	mov    (%eax),%al
  8009f4:	0f b6 d8             	movzbl %al,%ebx
  8009f7:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8009fa:	83 f8 5b             	cmp    $0x5b,%eax
  8009fd:	0f 87 3d 03 00 00    	ja     800d40 <vprintfmt+0x3ab>
  800a03:	8b 04 85 58 34 80 00 	mov    0x803458(,%eax,4),%eax
  800a0a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a0c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a10:	eb d7                	jmp    8009e9 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a12:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a16:	eb d1                	jmp    8009e9 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a18:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a1f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a22:	89 d0                	mov    %edx,%eax
  800a24:	c1 e0 02             	shl    $0x2,%eax
  800a27:	01 d0                	add    %edx,%eax
  800a29:	01 c0                	add    %eax,%eax
  800a2b:	01 d8                	add    %ebx,%eax
  800a2d:	83 e8 30             	sub    $0x30,%eax
  800a30:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a33:	8b 45 10             	mov    0x10(%ebp),%eax
  800a36:	8a 00                	mov    (%eax),%al
  800a38:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a3b:	83 fb 2f             	cmp    $0x2f,%ebx
  800a3e:	7e 3e                	jle    800a7e <vprintfmt+0xe9>
  800a40:	83 fb 39             	cmp    $0x39,%ebx
  800a43:	7f 39                	jg     800a7e <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a45:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800a48:	eb d5                	jmp    800a1f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800a4a:	8b 45 14             	mov    0x14(%ebp),%eax
  800a4d:	83 c0 04             	add    $0x4,%eax
  800a50:	89 45 14             	mov    %eax,0x14(%ebp)
  800a53:	8b 45 14             	mov    0x14(%ebp),%eax
  800a56:	83 e8 04             	sub    $0x4,%eax
  800a59:	8b 00                	mov    (%eax),%eax
  800a5b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800a5e:	eb 1f                	jmp    800a7f <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800a60:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a64:	79 83                	jns    8009e9 <vprintfmt+0x54>
				width = 0;
  800a66:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800a6d:	e9 77 ff ff ff       	jmp    8009e9 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800a72:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800a79:	e9 6b ff ff ff       	jmp    8009e9 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800a7e:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800a7f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a83:	0f 89 60 ff ff ff    	jns    8009e9 <vprintfmt+0x54>
				width = precision, precision = -1;
  800a89:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a8c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800a8f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800a96:	e9 4e ff ff ff       	jmp    8009e9 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800a9b:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800a9e:	e9 46 ff ff ff       	jmp    8009e9 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800aa3:	8b 45 14             	mov    0x14(%ebp),%eax
  800aa6:	83 c0 04             	add    $0x4,%eax
  800aa9:	89 45 14             	mov    %eax,0x14(%ebp)
  800aac:	8b 45 14             	mov    0x14(%ebp),%eax
  800aaf:	83 e8 04             	sub    $0x4,%eax
  800ab2:	8b 00                	mov    (%eax),%eax
  800ab4:	83 ec 08             	sub    $0x8,%esp
  800ab7:	ff 75 0c             	pushl  0xc(%ebp)
  800aba:	50                   	push   %eax
  800abb:	8b 45 08             	mov    0x8(%ebp),%eax
  800abe:	ff d0                	call   *%eax
  800ac0:	83 c4 10             	add    $0x10,%esp
			break;
  800ac3:	e9 9b 02 00 00       	jmp    800d63 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800ac8:	8b 45 14             	mov    0x14(%ebp),%eax
  800acb:	83 c0 04             	add    $0x4,%eax
  800ace:	89 45 14             	mov    %eax,0x14(%ebp)
  800ad1:	8b 45 14             	mov    0x14(%ebp),%eax
  800ad4:	83 e8 04             	sub    $0x4,%eax
  800ad7:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800ad9:	85 db                	test   %ebx,%ebx
  800adb:	79 02                	jns    800adf <vprintfmt+0x14a>
				err = -err;
  800add:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800adf:	83 fb 64             	cmp    $0x64,%ebx
  800ae2:	7f 0b                	jg     800aef <vprintfmt+0x15a>
  800ae4:	8b 34 9d a0 32 80 00 	mov    0x8032a0(,%ebx,4),%esi
  800aeb:	85 f6                	test   %esi,%esi
  800aed:	75 19                	jne    800b08 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800aef:	53                   	push   %ebx
  800af0:	68 45 34 80 00       	push   $0x803445
  800af5:	ff 75 0c             	pushl  0xc(%ebp)
  800af8:	ff 75 08             	pushl  0x8(%ebp)
  800afb:	e8 70 02 00 00       	call   800d70 <printfmt>
  800b00:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b03:	e9 5b 02 00 00       	jmp    800d63 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b08:	56                   	push   %esi
  800b09:	68 4e 34 80 00       	push   $0x80344e
  800b0e:	ff 75 0c             	pushl  0xc(%ebp)
  800b11:	ff 75 08             	pushl  0x8(%ebp)
  800b14:	e8 57 02 00 00       	call   800d70 <printfmt>
  800b19:	83 c4 10             	add    $0x10,%esp
			break;
  800b1c:	e9 42 02 00 00       	jmp    800d63 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b21:	8b 45 14             	mov    0x14(%ebp),%eax
  800b24:	83 c0 04             	add    $0x4,%eax
  800b27:	89 45 14             	mov    %eax,0x14(%ebp)
  800b2a:	8b 45 14             	mov    0x14(%ebp),%eax
  800b2d:	83 e8 04             	sub    $0x4,%eax
  800b30:	8b 30                	mov    (%eax),%esi
  800b32:	85 f6                	test   %esi,%esi
  800b34:	75 05                	jne    800b3b <vprintfmt+0x1a6>
				p = "(null)";
  800b36:	be 51 34 80 00       	mov    $0x803451,%esi
			if (width > 0 && padc != '-')
  800b3b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b3f:	7e 6d                	jle    800bae <vprintfmt+0x219>
  800b41:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800b45:	74 67                	je     800bae <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800b47:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b4a:	83 ec 08             	sub    $0x8,%esp
  800b4d:	50                   	push   %eax
  800b4e:	56                   	push   %esi
  800b4f:	e8 1e 03 00 00       	call   800e72 <strnlen>
  800b54:	83 c4 10             	add    $0x10,%esp
  800b57:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800b5a:	eb 16                	jmp    800b72 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800b5c:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800b60:	83 ec 08             	sub    $0x8,%esp
  800b63:	ff 75 0c             	pushl  0xc(%ebp)
  800b66:	50                   	push   %eax
  800b67:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6a:	ff d0                	call   *%eax
  800b6c:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800b6f:	ff 4d e4             	decl   -0x1c(%ebp)
  800b72:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b76:	7f e4                	jg     800b5c <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b78:	eb 34                	jmp    800bae <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800b7a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800b7e:	74 1c                	je     800b9c <vprintfmt+0x207>
  800b80:	83 fb 1f             	cmp    $0x1f,%ebx
  800b83:	7e 05                	jle    800b8a <vprintfmt+0x1f5>
  800b85:	83 fb 7e             	cmp    $0x7e,%ebx
  800b88:	7e 12                	jle    800b9c <vprintfmt+0x207>
					putch('?', putdat);
  800b8a:	83 ec 08             	sub    $0x8,%esp
  800b8d:	ff 75 0c             	pushl  0xc(%ebp)
  800b90:	6a 3f                	push   $0x3f
  800b92:	8b 45 08             	mov    0x8(%ebp),%eax
  800b95:	ff d0                	call   *%eax
  800b97:	83 c4 10             	add    $0x10,%esp
  800b9a:	eb 0f                	jmp    800bab <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800b9c:	83 ec 08             	sub    $0x8,%esp
  800b9f:	ff 75 0c             	pushl  0xc(%ebp)
  800ba2:	53                   	push   %ebx
  800ba3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba6:	ff d0                	call   *%eax
  800ba8:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bab:	ff 4d e4             	decl   -0x1c(%ebp)
  800bae:	89 f0                	mov    %esi,%eax
  800bb0:	8d 70 01             	lea    0x1(%eax),%esi
  800bb3:	8a 00                	mov    (%eax),%al
  800bb5:	0f be d8             	movsbl %al,%ebx
  800bb8:	85 db                	test   %ebx,%ebx
  800bba:	74 24                	je     800be0 <vprintfmt+0x24b>
  800bbc:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800bc0:	78 b8                	js     800b7a <vprintfmt+0x1e5>
  800bc2:	ff 4d e0             	decl   -0x20(%ebp)
  800bc5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800bc9:	79 af                	jns    800b7a <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800bcb:	eb 13                	jmp    800be0 <vprintfmt+0x24b>
				putch(' ', putdat);
  800bcd:	83 ec 08             	sub    $0x8,%esp
  800bd0:	ff 75 0c             	pushl  0xc(%ebp)
  800bd3:	6a 20                	push   $0x20
  800bd5:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd8:	ff d0                	call   *%eax
  800bda:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800bdd:	ff 4d e4             	decl   -0x1c(%ebp)
  800be0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800be4:	7f e7                	jg     800bcd <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800be6:	e9 78 01 00 00       	jmp    800d63 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800beb:	83 ec 08             	sub    $0x8,%esp
  800bee:	ff 75 e8             	pushl  -0x18(%ebp)
  800bf1:	8d 45 14             	lea    0x14(%ebp),%eax
  800bf4:	50                   	push   %eax
  800bf5:	e8 3c fd ff ff       	call   800936 <getint>
  800bfa:	83 c4 10             	add    $0x10,%esp
  800bfd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c00:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c03:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c06:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c09:	85 d2                	test   %edx,%edx
  800c0b:	79 23                	jns    800c30 <vprintfmt+0x29b>
				putch('-', putdat);
  800c0d:	83 ec 08             	sub    $0x8,%esp
  800c10:	ff 75 0c             	pushl  0xc(%ebp)
  800c13:	6a 2d                	push   $0x2d
  800c15:	8b 45 08             	mov    0x8(%ebp),%eax
  800c18:	ff d0                	call   *%eax
  800c1a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c20:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c23:	f7 d8                	neg    %eax
  800c25:	83 d2 00             	adc    $0x0,%edx
  800c28:	f7 da                	neg    %edx
  800c2a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c2d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c30:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c37:	e9 bc 00 00 00       	jmp    800cf8 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c3c:	83 ec 08             	sub    $0x8,%esp
  800c3f:	ff 75 e8             	pushl  -0x18(%ebp)
  800c42:	8d 45 14             	lea    0x14(%ebp),%eax
  800c45:	50                   	push   %eax
  800c46:	e8 84 fc ff ff       	call   8008cf <getuint>
  800c4b:	83 c4 10             	add    $0x10,%esp
  800c4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c51:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800c54:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c5b:	e9 98 00 00 00       	jmp    800cf8 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800c60:	83 ec 08             	sub    $0x8,%esp
  800c63:	ff 75 0c             	pushl  0xc(%ebp)
  800c66:	6a 58                	push   $0x58
  800c68:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6b:	ff d0                	call   *%eax
  800c6d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c70:	83 ec 08             	sub    $0x8,%esp
  800c73:	ff 75 0c             	pushl  0xc(%ebp)
  800c76:	6a 58                	push   $0x58
  800c78:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7b:	ff d0                	call   *%eax
  800c7d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c80:	83 ec 08             	sub    $0x8,%esp
  800c83:	ff 75 0c             	pushl  0xc(%ebp)
  800c86:	6a 58                	push   $0x58
  800c88:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8b:	ff d0                	call   *%eax
  800c8d:	83 c4 10             	add    $0x10,%esp
			break;
  800c90:	e9 ce 00 00 00       	jmp    800d63 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800c95:	83 ec 08             	sub    $0x8,%esp
  800c98:	ff 75 0c             	pushl  0xc(%ebp)
  800c9b:	6a 30                	push   $0x30
  800c9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca0:	ff d0                	call   *%eax
  800ca2:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800ca5:	83 ec 08             	sub    $0x8,%esp
  800ca8:	ff 75 0c             	pushl  0xc(%ebp)
  800cab:	6a 78                	push   $0x78
  800cad:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb0:	ff d0                	call   *%eax
  800cb2:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800cb5:	8b 45 14             	mov    0x14(%ebp),%eax
  800cb8:	83 c0 04             	add    $0x4,%eax
  800cbb:	89 45 14             	mov    %eax,0x14(%ebp)
  800cbe:	8b 45 14             	mov    0x14(%ebp),%eax
  800cc1:	83 e8 04             	sub    $0x4,%eax
  800cc4:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800cc6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cc9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800cd0:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800cd7:	eb 1f                	jmp    800cf8 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800cd9:	83 ec 08             	sub    $0x8,%esp
  800cdc:	ff 75 e8             	pushl  -0x18(%ebp)
  800cdf:	8d 45 14             	lea    0x14(%ebp),%eax
  800ce2:	50                   	push   %eax
  800ce3:	e8 e7 fb ff ff       	call   8008cf <getuint>
  800ce8:	83 c4 10             	add    $0x10,%esp
  800ceb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cee:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800cf1:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800cf8:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800cfc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800cff:	83 ec 04             	sub    $0x4,%esp
  800d02:	52                   	push   %edx
  800d03:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d06:	50                   	push   %eax
  800d07:	ff 75 f4             	pushl  -0xc(%ebp)
  800d0a:	ff 75 f0             	pushl  -0x10(%ebp)
  800d0d:	ff 75 0c             	pushl  0xc(%ebp)
  800d10:	ff 75 08             	pushl  0x8(%ebp)
  800d13:	e8 00 fb ff ff       	call   800818 <printnum>
  800d18:	83 c4 20             	add    $0x20,%esp
			break;
  800d1b:	eb 46                	jmp    800d63 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d1d:	83 ec 08             	sub    $0x8,%esp
  800d20:	ff 75 0c             	pushl  0xc(%ebp)
  800d23:	53                   	push   %ebx
  800d24:	8b 45 08             	mov    0x8(%ebp),%eax
  800d27:	ff d0                	call   *%eax
  800d29:	83 c4 10             	add    $0x10,%esp
			break;
  800d2c:	eb 35                	jmp    800d63 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d2e:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800d35:	eb 2c                	jmp    800d63 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d37:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800d3e:	eb 23                	jmp    800d63 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d40:	83 ec 08             	sub    $0x8,%esp
  800d43:	ff 75 0c             	pushl  0xc(%ebp)
  800d46:	6a 25                	push   $0x25
  800d48:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4b:	ff d0                	call   *%eax
  800d4d:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800d50:	ff 4d 10             	decl   0x10(%ebp)
  800d53:	eb 03                	jmp    800d58 <vprintfmt+0x3c3>
  800d55:	ff 4d 10             	decl   0x10(%ebp)
  800d58:	8b 45 10             	mov    0x10(%ebp),%eax
  800d5b:	48                   	dec    %eax
  800d5c:	8a 00                	mov    (%eax),%al
  800d5e:	3c 25                	cmp    $0x25,%al
  800d60:	75 f3                	jne    800d55 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800d62:	90                   	nop
		}
	}
  800d63:	e9 35 fc ff ff       	jmp    80099d <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800d68:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800d69:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d6c:	5b                   	pop    %ebx
  800d6d:	5e                   	pop    %esi
  800d6e:	5d                   	pop    %ebp
  800d6f:	c3                   	ret    

00800d70 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800d70:	55                   	push   %ebp
  800d71:	89 e5                	mov    %esp,%ebp
  800d73:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800d76:	8d 45 10             	lea    0x10(%ebp),%eax
  800d79:	83 c0 04             	add    $0x4,%eax
  800d7c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800d7f:	8b 45 10             	mov    0x10(%ebp),%eax
  800d82:	ff 75 f4             	pushl  -0xc(%ebp)
  800d85:	50                   	push   %eax
  800d86:	ff 75 0c             	pushl  0xc(%ebp)
  800d89:	ff 75 08             	pushl  0x8(%ebp)
  800d8c:	e8 04 fc ff ff       	call   800995 <vprintfmt>
  800d91:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800d94:	90                   	nop
  800d95:	c9                   	leave  
  800d96:	c3                   	ret    

00800d97 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800d97:	55                   	push   %ebp
  800d98:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800d9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d9d:	8b 40 08             	mov    0x8(%eax),%eax
  800da0:	8d 50 01             	lea    0x1(%eax),%edx
  800da3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800da6:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800da9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dac:	8b 10                	mov    (%eax),%edx
  800dae:	8b 45 0c             	mov    0xc(%ebp),%eax
  800db1:	8b 40 04             	mov    0x4(%eax),%eax
  800db4:	39 c2                	cmp    %eax,%edx
  800db6:	73 12                	jae    800dca <sprintputch+0x33>
		*b->buf++ = ch;
  800db8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dbb:	8b 00                	mov    (%eax),%eax
  800dbd:	8d 48 01             	lea    0x1(%eax),%ecx
  800dc0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dc3:	89 0a                	mov    %ecx,(%edx)
  800dc5:	8b 55 08             	mov    0x8(%ebp),%edx
  800dc8:	88 10                	mov    %dl,(%eax)
}
  800dca:	90                   	nop
  800dcb:	5d                   	pop    %ebp
  800dcc:	c3                   	ret    

00800dcd <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800dcd:	55                   	push   %ebp
  800dce:	89 e5                	mov    %esp,%ebp
  800dd0:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800dd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800dd9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ddc:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ddf:	8b 45 08             	mov    0x8(%ebp),%eax
  800de2:	01 d0                	add    %edx,%eax
  800de4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800de7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800dee:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800df2:	74 06                	je     800dfa <vsnprintf+0x2d>
  800df4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800df8:	7f 07                	jg     800e01 <vsnprintf+0x34>
		return -E_INVAL;
  800dfa:	b8 03 00 00 00       	mov    $0x3,%eax
  800dff:	eb 20                	jmp    800e21 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e01:	ff 75 14             	pushl  0x14(%ebp)
  800e04:	ff 75 10             	pushl  0x10(%ebp)
  800e07:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e0a:	50                   	push   %eax
  800e0b:	68 97 0d 80 00       	push   $0x800d97
  800e10:	e8 80 fb ff ff       	call   800995 <vprintfmt>
  800e15:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e18:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e1b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e1e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e21:	c9                   	leave  
  800e22:	c3                   	ret    

00800e23 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e23:	55                   	push   %ebp
  800e24:	89 e5                	mov    %esp,%ebp
  800e26:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e29:	8d 45 10             	lea    0x10(%ebp),%eax
  800e2c:	83 c0 04             	add    $0x4,%eax
  800e2f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e32:	8b 45 10             	mov    0x10(%ebp),%eax
  800e35:	ff 75 f4             	pushl  -0xc(%ebp)
  800e38:	50                   	push   %eax
  800e39:	ff 75 0c             	pushl  0xc(%ebp)
  800e3c:	ff 75 08             	pushl  0x8(%ebp)
  800e3f:	e8 89 ff ff ff       	call   800dcd <vsnprintf>
  800e44:	83 c4 10             	add    $0x10,%esp
  800e47:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800e4a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e4d:	c9                   	leave  
  800e4e:	c3                   	ret    

00800e4f <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800e4f:	55                   	push   %ebp
  800e50:	89 e5                	mov    %esp,%ebp
  800e52:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800e55:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e5c:	eb 06                	jmp    800e64 <strlen+0x15>
		n++;
  800e5e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e61:	ff 45 08             	incl   0x8(%ebp)
  800e64:	8b 45 08             	mov    0x8(%ebp),%eax
  800e67:	8a 00                	mov    (%eax),%al
  800e69:	84 c0                	test   %al,%al
  800e6b:	75 f1                	jne    800e5e <strlen+0xf>
		n++;
	return n;
  800e6d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e70:	c9                   	leave  
  800e71:	c3                   	ret    

00800e72 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800e72:	55                   	push   %ebp
  800e73:	89 e5                	mov    %esp,%ebp
  800e75:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e78:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e7f:	eb 09                	jmp    800e8a <strnlen+0x18>
		n++;
  800e81:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e84:	ff 45 08             	incl   0x8(%ebp)
  800e87:	ff 4d 0c             	decl   0xc(%ebp)
  800e8a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e8e:	74 09                	je     800e99 <strnlen+0x27>
  800e90:	8b 45 08             	mov    0x8(%ebp),%eax
  800e93:	8a 00                	mov    (%eax),%al
  800e95:	84 c0                	test   %al,%al
  800e97:	75 e8                	jne    800e81 <strnlen+0xf>
		n++;
	return n;
  800e99:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e9c:	c9                   	leave  
  800e9d:	c3                   	ret    

00800e9e <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e9e:	55                   	push   %ebp
  800e9f:	89 e5                	mov    %esp,%ebp
  800ea1:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ea4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800eaa:	90                   	nop
  800eab:	8b 45 08             	mov    0x8(%ebp),%eax
  800eae:	8d 50 01             	lea    0x1(%eax),%edx
  800eb1:	89 55 08             	mov    %edx,0x8(%ebp)
  800eb4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800eb7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800eba:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ebd:	8a 12                	mov    (%edx),%dl
  800ebf:	88 10                	mov    %dl,(%eax)
  800ec1:	8a 00                	mov    (%eax),%al
  800ec3:	84 c0                	test   %al,%al
  800ec5:	75 e4                	jne    800eab <strcpy+0xd>
		/* do nothing */;
	return ret;
  800ec7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800eca:	c9                   	leave  
  800ecb:	c3                   	ret    

00800ecc <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800ecc:	55                   	push   %ebp
  800ecd:	89 e5                	mov    %esp,%ebp
  800ecf:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800ed2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800ed8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800edf:	eb 1f                	jmp    800f00 <strncpy+0x34>
		*dst++ = *src;
  800ee1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee4:	8d 50 01             	lea    0x1(%eax),%edx
  800ee7:	89 55 08             	mov    %edx,0x8(%ebp)
  800eea:	8b 55 0c             	mov    0xc(%ebp),%edx
  800eed:	8a 12                	mov    (%edx),%dl
  800eef:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800ef1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef4:	8a 00                	mov    (%eax),%al
  800ef6:	84 c0                	test   %al,%al
  800ef8:	74 03                	je     800efd <strncpy+0x31>
			src++;
  800efa:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800efd:	ff 45 fc             	incl   -0x4(%ebp)
  800f00:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f03:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f06:	72 d9                	jb     800ee1 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f08:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f0b:	c9                   	leave  
  800f0c:	c3                   	ret    

00800f0d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f0d:	55                   	push   %ebp
  800f0e:	89 e5                	mov    %esp,%ebp
  800f10:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f13:	8b 45 08             	mov    0x8(%ebp),%eax
  800f16:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f19:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f1d:	74 30                	je     800f4f <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f1f:	eb 16                	jmp    800f37 <strlcpy+0x2a>
			*dst++ = *src++;
  800f21:	8b 45 08             	mov    0x8(%ebp),%eax
  800f24:	8d 50 01             	lea    0x1(%eax),%edx
  800f27:	89 55 08             	mov    %edx,0x8(%ebp)
  800f2a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f2d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f30:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f33:	8a 12                	mov    (%edx),%dl
  800f35:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f37:	ff 4d 10             	decl   0x10(%ebp)
  800f3a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f3e:	74 09                	je     800f49 <strlcpy+0x3c>
  800f40:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f43:	8a 00                	mov    (%eax),%al
  800f45:	84 c0                	test   %al,%al
  800f47:	75 d8                	jne    800f21 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800f49:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4c:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800f4f:	8b 55 08             	mov    0x8(%ebp),%edx
  800f52:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f55:	29 c2                	sub    %eax,%edx
  800f57:	89 d0                	mov    %edx,%eax
}
  800f59:	c9                   	leave  
  800f5a:	c3                   	ret    

00800f5b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800f5b:	55                   	push   %ebp
  800f5c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f5e:	eb 06                	jmp    800f66 <strcmp+0xb>
		p++, q++;
  800f60:	ff 45 08             	incl   0x8(%ebp)
  800f63:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800f66:	8b 45 08             	mov    0x8(%ebp),%eax
  800f69:	8a 00                	mov    (%eax),%al
  800f6b:	84 c0                	test   %al,%al
  800f6d:	74 0e                	je     800f7d <strcmp+0x22>
  800f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f72:	8a 10                	mov    (%eax),%dl
  800f74:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f77:	8a 00                	mov    (%eax),%al
  800f79:	38 c2                	cmp    %al,%dl
  800f7b:	74 e3                	je     800f60 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800f7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f80:	8a 00                	mov    (%eax),%al
  800f82:	0f b6 d0             	movzbl %al,%edx
  800f85:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f88:	8a 00                	mov    (%eax),%al
  800f8a:	0f b6 c0             	movzbl %al,%eax
  800f8d:	29 c2                	sub    %eax,%edx
  800f8f:	89 d0                	mov    %edx,%eax
}
  800f91:	5d                   	pop    %ebp
  800f92:	c3                   	ret    

00800f93 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800f93:	55                   	push   %ebp
  800f94:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800f96:	eb 09                	jmp    800fa1 <strncmp+0xe>
		n--, p++, q++;
  800f98:	ff 4d 10             	decl   0x10(%ebp)
  800f9b:	ff 45 08             	incl   0x8(%ebp)
  800f9e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800fa1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa5:	74 17                	je     800fbe <strncmp+0x2b>
  800fa7:	8b 45 08             	mov    0x8(%ebp),%eax
  800faa:	8a 00                	mov    (%eax),%al
  800fac:	84 c0                	test   %al,%al
  800fae:	74 0e                	je     800fbe <strncmp+0x2b>
  800fb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb3:	8a 10                	mov    (%eax),%dl
  800fb5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb8:	8a 00                	mov    (%eax),%al
  800fba:	38 c2                	cmp    %al,%dl
  800fbc:	74 da                	je     800f98 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800fbe:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fc2:	75 07                	jne    800fcb <strncmp+0x38>
		return 0;
  800fc4:	b8 00 00 00 00       	mov    $0x0,%eax
  800fc9:	eb 14                	jmp    800fdf <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800fcb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fce:	8a 00                	mov    (%eax),%al
  800fd0:	0f b6 d0             	movzbl %al,%edx
  800fd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd6:	8a 00                	mov    (%eax),%al
  800fd8:	0f b6 c0             	movzbl %al,%eax
  800fdb:	29 c2                	sub    %eax,%edx
  800fdd:	89 d0                	mov    %edx,%eax
}
  800fdf:	5d                   	pop    %ebp
  800fe0:	c3                   	ret    

00800fe1 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800fe1:	55                   	push   %ebp
  800fe2:	89 e5                	mov    %esp,%ebp
  800fe4:	83 ec 04             	sub    $0x4,%esp
  800fe7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fea:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800fed:	eb 12                	jmp    801001 <strchr+0x20>
		if (*s == c)
  800fef:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff2:	8a 00                	mov    (%eax),%al
  800ff4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ff7:	75 05                	jne    800ffe <strchr+0x1d>
			return (char *) s;
  800ff9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffc:	eb 11                	jmp    80100f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ffe:	ff 45 08             	incl   0x8(%ebp)
  801001:	8b 45 08             	mov    0x8(%ebp),%eax
  801004:	8a 00                	mov    (%eax),%al
  801006:	84 c0                	test   %al,%al
  801008:	75 e5                	jne    800fef <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80100a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80100f:	c9                   	leave  
  801010:	c3                   	ret    

00801011 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801011:	55                   	push   %ebp
  801012:	89 e5                	mov    %esp,%ebp
  801014:	83 ec 04             	sub    $0x4,%esp
  801017:	8b 45 0c             	mov    0xc(%ebp),%eax
  80101a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80101d:	eb 0d                	jmp    80102c <strfind+0x1b>
		if (*s == c)
  80101f:	8b 45 08             	mov    0x8(%ebp),%eax
  801022:	8a 00                	mov    (%eax),%al
  801024:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801027:	74 0e                	je     801037 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801029:	ff 45 08             	incl   0x8(%ebp)
  80102c:	8b 45 08             	mov    0x8(%ebp),%eax
  80102f:	8a 00                	mov    (%eax),%al
  801031:	84 c0                	test   %al,%al
  801033:	75 ea                	jne    80101f <strfind+0xe>
  801035:	eb 01                	jmp    801038 <strfind+0x27>
		if (*s == c)
			break;
  801037:	90                   	nop
	return (char *) s;
  801038:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80103b:	c9                   	leave  
  80103c:	c3                   	ret    

0080103d <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80103d:	55                   	push   %ebp
  80103e:	89 e5                	mov    %esp,%ebp
  801040:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801043:	8b 45 08             	mov    0x8(%ebp),%eax
  801046:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801049:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80104d:	76 63                	jbe    8010b2 <memset+0x75>
		uint64 data_block = c;
  80104f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801052:	99                   	cltd   
  801053:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801056:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801059:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80105c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80105f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801063:	c1 e0 08             	shl    $0x8,%eax
  801066:	09 45 f0             	or     %eax,-0x10(%ebp)
  801069:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80106c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80106f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801072:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801076:	c1 e0 10             	shl    $0x10,%eax
  801079:	09 45 f0             	or     %eax,-0x10(%ebp)
  80107c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80107f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801082:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801085:	89 c2                	mov    %eax,%edx
  801087:	b8 00 00 00 00       	mov    $0x0,%eax
  80108c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80108f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801092:	eb 18                	jmp    8010ac <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801094:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801097:	8d 41 08             	lea    0x8(%ecx),%eax
  80109a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80109d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010a0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010a3:	89 01                	mov    %eax,(%ecx)
  8010a5:	89 51 04             	mov    %edx,0x4(%ecx)
  8010a8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8010ac:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010b0:	77 e2                	ja     801094 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8010b2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010b6:	74 23                	je     8010db <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8010b8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010bb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010be:	eb 0e                	jmp    8010ce <memset+0x91>
			*p8++ = (uint8)c;
  8010c0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010c3:	8d 50 01             	lea    0x1(%eax),%edx
  8010c6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8010cc:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8010ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010d4:	89 55 10             	mov    %edx,0x10(%ebp)
  8010d7:	85 c0                	test   %eax,%eax
  8010d9:	75 e5                	jne    8010c0 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8010db:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010de:	c9                   	leave  
  8010df:	c3                   	ret    

008010e0 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8010e0:	55                   	push   %ebp
  8010e1:	89 e5                	mov    %esp,%ebp
  8010e3:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8010e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8010ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ef:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8010f2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010f6:	76 24                	jbe    80111c <memcpy+0x3c>
		while(n >= 8){
  8010f8:	eb 1c                	jmp    801116 <memcpy+0x36>
			*d64 = *s64;
  8010fa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010fd:	8b 50 04             	mov    0x4(%eax),%edx
  801100:	8b 00                	mov    (%eax),%eax
  801102:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801105:	89 01                	mov    %eax,(%ecx)
  801107:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80110a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80110e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801112:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801116:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80111a:	77 de                	ja     8010fa <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80111c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801120:	74 31                	je     801153 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801122:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801125:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801128:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80112b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80112e:	eb 16                	jmp    801146 <memcpy+0x66>
			*d8++ = *s8++;
  801130:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801133:	8d 50 01             	lea    0x1(%eax),%edx
  801136:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801139:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80113c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80113f:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801142:	8a 12                	mov    (%edx),%dl
  801144:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801146:	8b 45 10             	mov    0x10(%ebp),%eax
  801149:	8d 50 ff             	lea    -0x1(%eax),%edx
  80114c:	89 55 10             	mov    %edx,0x10(%ebp)
  80114f:	85 c0                	test   %eax,%eax
  801151:	75 dd                	jne    801130 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801153:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801156:	c9                   	leave  
  801157:	c3                   	ret    

00801158 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801158:	55                   	push   %ebp
  801159:	89 e5                	mov    %esp,%ebp
  80115b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80115e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801161:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801164:	8b 45 08             	mov    0x8(%ebp),%eax
  801167:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80116a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80116d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801170:	73 50                	jae    8011c2 <memmove+0x6a>
  801172:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801175:	8b 45 10             	mov    0x10(%ebp),%eax
  801178:	01 d0                	add    %edx,%eax
  80117a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80117d:	76 43                	jbe    8011c2 <memmove+0x6a>
		s += n;
  80117f:	8b 45 10             	mov    0x10(%ebp),%eax
  801182:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801185:	8b 45 10             	mov    0x10(%ebp),%eax
  801188:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80118b:	eb 10                	jmp    80119d <memmove+0x45>
			*--d = *--s;
  80118d:	ff 4d f8             	decl   -0x8(%ebp)
  801190:	ff 4d fc             	decl   -0x4(%ebp)
  801193:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801196:	8a 10                	mov    (%eax),%dl
  801198:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80119b:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80119d:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011a3:	89 55 10             	mov    %edx,0x10(%ebp)
  8011a6:	85 c0                	test   %eax,%eax
  8011a8:	75 e3                	jne    80118d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8011aa:	eb 23                	jmp    8011cf <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8011ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011af:	8d 50 01             	lea    0x1(%eax),%edx
  8011b2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8011b5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011b8:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011bb:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8011be:	8a 12                	mov    (%edx),%dl
  8011c0:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8011c2:	8b 45 10             	mov    0x10(%ebp),%eax
  8011c5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011c8:	89 55 10             	mov    %edx,0x10(%ebp)
  8011cb:	85 c0                	test   %eax,%eax
  8011cd:	75 dd                	jne    8011ac <memmove+0x54>
			*d++ = *s++;

	return dst;
  8011cf:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011d2:	c9                   	leave  
  8011d3:	c3                   	ret    

008011d4 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8011d4:	55                   	push   %ebp
  8011d5:	89 e5                	mov    %esp,%ebp
  8011d7:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8011da:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8011e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011e3:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8011e6:	eb 2a                	jmp    801212 <memcmp+0x3e>
		if (*s1 != *s2)
  8011e8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011eb:	8a 10                	mov    (%eax),%dl
  8011ed:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011f0:	8a 00                	mov    (%eax),%al
  8011f2:	38 c2                	cmp    %al,%dl
  8011f4:	74 16                	je     80120c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8011f6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011f9:	8a 00                	mov    (%eax),%al
  8011fb:	0f b6 d0             	movzbl %al,%edx
  8011fe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801201:	8a 00                	mov    (%eax),%al
  801203:	0f b6 c0             	movzbl %al,%eax
  801206:	29 c2                	sub    %eax,%edx
  801208:	89 d0                	mov    %edx,%eax
  80120a:	eb 18                	jmp    801224 <memcmp+0x50>
		s1++, s2++;
  80120c:	ff 45 fc             	incl   -0x4(%ebp)
  80120f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801212:	8b 45 10             	mov    0x10(%ebp),%eax
  801215:	8d 50 ff             	lea    -0x1(%eax),%edx
  801218:	89 55 10             	mov    %edx,0x10(%ebp)
  80121b:	85 c0                	test   %eax,%eax
  80121d:	75 c9                	jne    8011e8 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80121f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801224:	c9                   	leave  
  801225:	c3                   	ret    

00801226 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801226:	55                   	push   %ebp
  801227:	89 e5                	mov    %esp,%ebp
  801229:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80122c:	8b 55 08             	mov    0x8(%ebp),%edx
  80122f:	8b 45 10             	mov    0x10(%ebp),%eax
  801232:	01 d0                	add    %edx,%eax
  801234:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801237:	eb 15                	jmp    80124e <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801239:	8b 45 08             	mov    0x8(%ebp),%eax
  80123c:	8a 00                	mov    (%eax),%al
  80123e:	0f b6 d0             	movzbl %al,%edx
  801241:	8b 45 0c             	mov    0xc(%ebp),%eax
  801244:	0f b6 c0             	movzbl %al,%eax
  801247:	39 c2                	cmp    %eax,%edx
  801249:	74 0d                	je     801258 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80124b:	ff 45 08             	incl   0x8(%ebp)
  80124e:	8b 45 08             	mov    0x8(%ebp),%eax
  801251:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801254:	72 e3                	jb     801239 <memfind+0x13>
  801256:	eb 01                	jmp    801259 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801258:	90                   	nop
	return (void *) s;
  801259:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80125c:	c9                   	leave  
  80125d:	c3                   	ret    

0080125e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80125e:	55                   	push   %ebp
  80125f:	89 e5                	mov    %esp,%ebp
  801261:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801264:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80126b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801272:	eb 03                	jmp    801277 <strtol+0x19>
		s++;
  801274:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801277:	8b 45 08             	mov    0x8(%ebp),%eax
  80127a:	8a 00                	mov    (%eax),%al
  80127c:	3c 20                	cmp    $0x20,%al
  80127e:	74 f4                	je     801274 <strtol+0x16>
  801280:	8b 45 08             	mov    0x8(%ebp),%eax
  801283:	8a 00                	mov    (%eax),%al
  801285:	3c 09                	cmp    $0x9,%al
  801287:	74 eb                	je     801274 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801289:	8b 45 08             	mov    0x8(%ebp),%eax
  80128c:	8a 00                	mov    (%eax),%al
  80128e:	3c 2b                	cmp    $0x2b,%al
  801290:	75 05                	jne    801297 <strtol+0x39>
		s++;
  801292:	ff 45 08             	incl   0x8(%ebp)
  801295:	eb 13                	jmp    8012aa <strtol+0x4c>
	else if (*s == '-')
  801297:	8b 45 08             	mov    0x8(%ebp),%eax
  80129a:	8a 00                	mov    (%eax),%al
  80129c:	3c 2d                	cmp    $0x2d,%al
  80129e:	75 0a                	jne    8012aa <strtol+0x4c>
		s++, neg = 1;
  8012a0:	ff 45 08             	incl   0x8(%ebp)
  8012a3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8012aa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012ae:	74 06                	je     8012b6 <strtol+0x58>
  8012b0:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8012b4:	75 20                	jne    8012d6 <strtol+0x78>
  8012b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b9:	8a 00                	mov    (%eax),%al
  8012bb:	3c 30                	cmp    $0x30,%al
  8012bd:	75 17                	jne    8012d6 <strtol+0x78>
  8012bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c2:	40                   	inc    %eax
  8012c3:	8a 00                	mov    (%eax),%al
  8012c5:	3c 78                	cmp    $0x78,%al
  8012c7:	75 0d                	jne    8012d6 <strtol+0x78>
		s += 2, base = 16;
  8012c9:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8012cd:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8012d4:	eb 28                	jmp    8012fe <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8012d6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012da:	75 15                	jne    8012f1 <strtol+0x93>
  8012dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012df:	8a 00                	mov    (%eax),%al
  8012e1:	3c 30                	cmp    $0x30,%al
  8012e3:	75 0c                	jne    8012f1 <strtol+0x93>
		s++, base = 8;
  8012e5:	ff 45 08             	incl   0x8(%ebp)
  8012e8:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8012ef:	eb 0d                	jmp    8012fe <strtol+0xa0>
	else if (base == 0)
  8012f1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012f5:	75 07                	jne    8012fe <strtol+0xa0>
		base = 10;
  8012f7:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8012fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801301:	8a 00                	mov    (%eax),%al
  801303:	3c 2f                	cmp    $0x2f,%al
  801305:	7e 19                	jle    801320 <strtol+0xc2>
  801307:	8b 45 08             	mov    0x8(%ebp),%eax
  80130a:	8a 00                	mov    (%eax),%al
  80130c:	3c 39                	cmp    $0x39,%al
  80130e:	7f 10                	jg     801320 <strtol+0xc2>
			dig = *s - '0';
  801310:	8b 45 08             	mov    0x8(%ebp),%eax
  801313:	8a 00                	mov    (%eax),%al
  801315:	0f be c0             	movsbl %al,%eax
  801318:	83 e8 30             	sub    $0x30,%eax
  80131b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80131e:	eb 42                	jmp    801362 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801320:	8b 45 08             	mov    0x8(%ebp),%eax
  801323:	8a 00                	mov    (%eax),%al
  801325:	3c 60                	cmp    $0x60,%al
  801327:	7e 19                	jle    801342 <strtol+0xe4>
  801329:	8b 45 08             	mov    0x8(%ebp),%eax
  80132c:	8a 00                	mov    (%eax),%al
  80132e:	3c 7a                	cmp    $0x7a,%al
  801330:	7f 10                	jg     801342 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801332:	8b 45 08             	mov    0x8(%ebp),%eax
  801335:	8a 00                	mov    (%eax),%al
  801337:	0f be c0             	movsbl %al,%eax
  80133a:	83 e8 57             	sub    $0x57,%eax
  80133d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801340:	eb 20                	jmp    801362 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801342:	8b 45 08             	mov    0x8(%ebp),%eax
  801345:	8a 00                	mov    (%eax),%al
  801347:	3c 40                	cmp    $0x40,%al
  801349:	7e 39                	jle    801384 <strtol+0x126>
  80134b:	8b 45 08             	mov    0x8(%ebp),%eax
  80134e:	8a 00                	mov    (%eax),%al
  801350:	3c 5a                	cmp    $0x5a,%al
  801352:	7f 30                	jg     801384 <strtol+0x126>
			dig = *s - 'A' + 10;
  801354:	8b 45 08             	mov    0x8(%ebp),%eax
  801357:	8a 00                	mov    (%eax),%al
  801359:	0f be c0             	movsbl %al,%eax
  80135c:	83 e8 37             	sub    $0x37,%eax
  80135f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801362:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801365:	3b 45 10             	cmp    0x10(%ebp),%eax
  801368:	7d 19                	jge    801383 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80136a:	ff 45 08             	incl   0x8(%ebp)
  80136d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801370:	0f af 45 10          	imul   0x10(%ebp),%eax
  801374:	89 c2                	mov    %eax,%edx
  801376:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801379:	01 d0                	add    %edx,%eax
  80137b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80137e:	e9 7b ff ff ff       	jmp    8012fe <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801383:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801384:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801388:	74 08                	je     801392 <strtol+0x134>
		*endptr = (char *) s;
  80138a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80138d:	8b 55 08             	mov    0x8(%ebp),%edx
  801390:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801392:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801396:	74 07                	je     80139f <strtol+0x141>
  801398:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80139b:	f7 d8                	neg    %eax
  80139d:	eb 03                	jmp    8013a2 <strtol+0x144>
  80139f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013a2:	c9                   	leave  
  8013a3:	c3                   	ret    

008013a4 <ltostr>:

void
ltostr(long value, char *str)
{
  8013a4:	55                   	push   %ebp
  8013a5:	89 e5                	mov    %esp,%ebp
  8013a7:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8013aa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8013b1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8013b8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013bc:	79 13                	jns    8013d1 <ltostr+0x2d>
	{
		neg = 1;
  8013be:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8013c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c8:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8013cb:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8013ce:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8013d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d4:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8013d9:	99                   	cltd   
  8013da:	f7 f9                	idiv   %ecx
  8013dc:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8013df:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013e2:	8d 50 01             	lea    0x1(%eax),%edx
  8013e5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8013e8:	89 c2                	mov    %eax,%edx
  8013ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ed:	01 d0                	add    %edx,%eax
  8013ef:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013f2:	83 c2 30             	add    $0x30,%edx
  8013f5:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8013f7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8013fa:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8013ff:	f7 e9                	imul   %ecx
  801401:	c1 fa 02             	sar    $0x2,%edx
  801404:	89 c8                	mov    %ecx,%eax
  801406:	c1 f8 1f             	sar    $0x1f,%eax
  801409:	29 c2                	sub    %eax,%edx
  80140b:	89 d0                	mov    %edx,%eax
  80140d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801410:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801414:	75 bb                	jne    8013d1 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801416:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80141d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801420:	48                   	dec    %eax
  801421:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801424:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801428:	74 3d                	je     801467 <ltostr+0xc3>
		start = 1 ;
  80142a:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801431:	eb 34                	jmp    801467 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801433:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801436:	8b 45 0c             	mov    0xc(%ebp),%eax
  801439:	01 d0                	add    %edx,%eax
  80143b:	8a 00                	mov    (%eax),%al
  80143d:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801440:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801443:	8b 45 0c             	mov    0xc(%ebp),%eax
  801446:	01 c2                	add    %eax,%edx
  801448:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80144b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80144e:	01 c8                	add    %ecx,%eax
  801450:	8a 00                	mov    (%eax),%al
  801452:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801454:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801457:	8b 45 0c             	mov    0xc(%ebp),%eax
  80145a:	01 c2                	add    %eax,%edx
  80145c:	8a 45 eb             	mov    -0x15(%ebp),%al
  80145f:	88 02                	mov    %al,(%edx)
		start++ ;
  801461:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801464:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801467:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80146a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80146d:	7c c4                	jl     801433 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80146f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801472:	8b 45 0c             	mov    0xc(%ebp),%eax
  801475:	01 d0                	add    %edx,%eax
  801477:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80147a:	90                   	nop
  80147b:	c9                   	leave  
  80147c:	c3                   	ret    

0080147d <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80147d:	55                   	push   %ebp
  80147e:	89 e5                	mov    %esp,%ebp
  801480:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801483:	ff 75 08             	pushl  0x8(%ebp)
  801486:	e8 c4 f9 ff ff       	call   800e4f <strlen>
  80148b:	83 c4 04             	add    $0x4,%esp
  80148e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801491:	ff 75 0c             	pushl  0xc(%ebp)
  801494:	e8 b6 f9 ff ff       	call   800e4f <strlen>
  801499:	83 c4 04             	add    $0x4,%esp
  80149c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80149f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8014a6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014ad:	eb 17                	jmp    8014c6 <strcconcat+0x49>
		final[s] = str1[s] ;
  8014af:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8014b5:	01 c2                	add    %eax,%edx
  8014b7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bd:	01 c8                	add    %ecx,%eax
  8014bf:	8a 00                	mov    (%eax),%al
  8014c1:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8014c3:	ff 45 fc             	incl   -0x4(%ebp)
  8014c6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014c9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8014cc:	7c e1                	jl     8014af <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8014ce:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8014d5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8014dc:	eb 1f                	jmp    8014fd <strcconcat+0x80>
		final[s++] = str2[i] ;
  8014de:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014e1:	8d 50 01             	lea    0x1(%eax),%edx
  8014e4:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8014e7:	89 c2                	mov    %eax,%edx
  8014e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ec:	01 c2                	add    %eax,%edx
  8014ee:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8014f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f4:	01 c8                	add    %ecx,%eax
  8014f6:	8a 00                	mov    (%eax),%al
  8014f8:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8014fa:	ff 45 f8             	incl   -0x8(%ebp)
  8014fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801500:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801503:	7c d9                	jl     8014de <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801505:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801508:	8b 45 10             	mov    0x10(%ebp),%eax
  80150b:	01 d0                	add    %edx,%eax
  80150d:	c6 00 00             	movb   $0x0,(%eax)
}
  801510:	90                   	nop
  801511:	c9                   	leave  
  801512:	c3                   	ret    

00801513 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801513:	55                   	push   %ebp
  801514:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801516:	8b 45 14             	mov    0x14(%ebp),%eax
  801519:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80151f:	8b 45 14             	mov    0x14(%ebp),%eax
  801522:	8b 00                	mov    (%eax),%eax
  801524:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80152b:	8b 45 10             	mov    0x10(%ebp),%eax
  80152e:	01 d0                	add    %edx,%eax
  801530:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801536:	eb 0c                	jmp    801544 <strsplit+0x31>
			*string++ = 0;
  801538:	8b 45 08             	mov    0x8(%ebp),%eax
  80153b:	8d 50 01             	lea    0x1(%eax),%edx
  80153e:	89 55 08             	mov    %edx,0x8(%ebp)
  801541:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801544:	8b 45 08             	mov    0x8(%ebp),%eax
  801547:	8a 00                	mov    (%eax),%al
  801549:	84 c0                	test   %al,%al
  80154b:	74 18                	je     801565 <strsplit+0x52>
  80154d:	8b 45 08             	mov    0x8(%ebp),%eax
  801550:	8a 00                	mov    (%eax),%al
  801552:	0f be c0             	movsbl %al,%eax
  801555:	50                   	push   %eax
  801556:	ff 75 0c             	pushl  0xc(%ebp)
  801559:	e8 83 fa ff ff       	call   800fe1 <strchr>
  80155e:	83 c4 08             	add    $0x8,%esp
  801561:	85 c0                	test   %eax,%eax
  801563:	75 d3                	jne    801538 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801565:	8b 45 08             	mov    0x8(%ebp),%eax
  801568:	8a 00                	mov    (%eax),%al
  80156a:	84 c0                	test   %al,%al
  80156c:	74 5a                	je     8015c8 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80156e:	8b 45 14             	mov    0x14(%ebp),%eax
  801571:	8b 00                	mov    (%eax),%eax
  801573:	83 f8 0f             	cmp    $0xf,%eax
  801576:	75 07                	jne    80157f <strsplit+0x6c>
		{
			return 0;
  801578:	b8 00 00 00 00       	mov    $0x0,%eax
  80157d:	eb 66                	jmp    8015e5 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80157f:	8b 45 14             	mov    0x14(%ebp),%eax
  801582:	8b 00                	mov    (%eax),%eax
  801584:	8d 48 01             	lea    0x1(%eax),%ecx
  801587:	8b 55 14             	mov    0x14(%ebp),%edx
  80158a:	89 0a                	mov    %ecx,(%edx)
  80158c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801593:	8b 45 10             	mov    0x10(%ebp),%eax
  801596:	01 c2                	add    %eax,%edx
  801598:	8b 45 08             	mov    0x8(%ebp),%eax
  80159b:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80159d:	eb 03                	jmp    8015a2 <strsplit+0x8f>
			string++;
  80159f:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a5:	8a 00                	mov    (%eax),%al
  8015a7:	84 c0                	test   %al,%al
  8015a9:	74 8b                	je     801536 <strsplit+0x23>
  8015ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ae:	8a 00                	mov    (%eax),%al
  8015b0:	0f be c0             	movsbl %al,%eax
  8015b3:	50                   	push   %eax
  8015b4:	ff 75 0c             	pushl  0xc(%ebp)
  8015b7:	e8 25 fa ff ff       	call   800fe1 <strchr>
  8015bc:	83 c4 08             	add    $0x8,%esp
  8015bf:	85 c0                	test   %eax,%eax
  8015c1:	74 dc                	je     80159f <strsplit+0x8c>
			string++;
	}
  8015c3:	e9 6e ff ff ff       	jmp    801536 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8015c8:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8015c9:	8b 45 14             	mov    0x14(%ebp),%eax
  8015cc:	8b 00                	mov    (%eax),%eax
  8015ce:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d8:	01 d0                	add    %edx,%eax
  8015da:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8015e0:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8015e5:	c9                   	leave  
  8015e6:	c3                   	ret    

008015e7 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8015e7:	55                   	push   %ebp
  8015e8:	89 e5                	mov    %esp,%ebp
  8015ea:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8015ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8015f3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8015fa:	eb 4a                	jmp    801646 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8015fc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801602:	01 c2                	add    %eax,%edx
  801604:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801607:	8b 45 0c             	mov    0xc(%ebp),%eax
  80160a:	01 c8                	add    %ecx,%eax
  80160c:	8a 00                	mov    (%eax),%al
  80160e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801610:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801613:	8b 45 0c             	mov    0xc(%ebp),%eax
  801616:	01 d0                	add    %edx,%eax
  801618:	8a 00                	mov    (%eax),%al
  80161a:	3c 40                	cmp    $0x40,%al
  80161c:	7e 25                	jle    801643 <str2lower+0x5c>
  80161e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801621:	8b 45 0c             	mov    0xc(%ebp),%eax
  801624:	01 d0                	add    %edx,%eax
  801626:	8a 00                	mov    (%eax),%al
  801628:	3c 5a                	cmp    $0x5a,%al
  80162a:	7f 17                	jg     801643 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80162c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80162f:	8b 45 08             	mov    0x8(%ebp),%eax
  801632:	01 d0                	add    %edx,%eax
  801634:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801637:	8b 55 08             	mov    0x8(%ebp),%edx
  80163a:	01 ca                	add    %ecx,%edx
  80163c:	8a 12                	mov    (%edx),%dl
  80163e:	83 c2 20             	add    $0x20,%edx
  801641:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801643:	ff 45 fc             	incl   -0x4(%ebp)
  801646:	ff 75 0c             	pushl  0xc(%ebp)
  801649:	e8 01 f8 ff ff       	call   800e4f <strlen>
  80164e:	83 c4 04             	add    $0x4,%esp
  801651:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801654:	7f a6                	jg     8015fc <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801656:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801659:	c9                   	leave  
  80165a:	c3                   	ret    

0080165b <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  80165b:	55                   	push   %ebp
  80165c:	89 e5                	mov    %esp,%ebp
  80165e:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801661:	a1 10 40 80 00       	mov    0x804010,%eax
  801666:	85 c0                	test   %eax,%eax
  801668:	74 2d                	je     801697 <uheap_init+0x3c>
	{
		buddy_init();
  80166a:	e8 38 0d 00 00       	call   8023a7 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  80166f:	e8 e2 0b 00 00       	call   802256 <sys_get_uheap_strategy>
  801674:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801679:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801680:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801683:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  80168a:	00 00 80 
		__firstTimeFlag = 0;
  80168d:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801694:	00 00 00 
	}
}
  801697:	90                   	nop
  801698:	c9                   	leave  
  801699:	c3                   	ret    

0080169a <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  80169a:	55                   	push   %ebp
  80169b:	89 e5                	mov    %esp,%ebp
  80169d:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8016a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8016a6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016a9:	05 00 00 00 80       	add    $0x80000000,%eax
  8016ae:	c1 e8 0c             	shr    $0xc,%eax
  8016b1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8016b4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016b7:	c9                   	leave  
  8016b8:	c3                   	ret    

008016b9 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8016b9:	55                   	push   %ebp
  8016ba:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8016bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bf:	05 00 00 08 00       	add    $0x80000,%eax
  8016c4:	c1 e0 0c             	shl    $0xc,%eax
}
  8016c7:	5d                   	pop    %ebp
  8016c8:	c3                   	ret    

008016c9 <uremgap>:

void uremgap(uint32 curgap)
{
  8016c9:	55                   	push   %ebp
  8016ca:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8016cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cf:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8016d6:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8016db:	74 1d                	je     8016fa <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8016dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e0:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8016e7:	8b 55 08             	mov    0x8(%ebp),%edx
  8016ea:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  8016f1:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  8016f8:	eb 0f                	jmp    801709 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  8016fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fd:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801704:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801709:	8b 45 08             	mov    0x8(%ebp),%eax
  80170c:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801713:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801718:	74 1d                	je     801737 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80171a:	8b 45 08             	mov    0x8(%ebp),%eax
  80171d:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801724:	8b 55 08             	mov    0x8(%ebp),%edx
  801727:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  80172e:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  801735:	eb 0f                	jmp    801746 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801737:	8b 45 08             	mov    0x8(%ebp),%eax
  80173a:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801741:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801746:	8b 45 08             	mov    0x8(%ebp),%eax
  801749:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  801750:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801754:	8b 45 08             	mov    0x8(%ebp),%eax
  801757:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  80175e:	00 00 00 a0 
}
  801762:	90                   	nop
  801763:	5d                   	pop    %ebp
  801764:	c3                   	ret    

00801765 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801765:	55                   	push   %ebp
  801766:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801768:	8b 45 0c             	mov    0xc(%ebp),%eax
  80176b:	8b 55 08             	mov    0x8(%ebp),%edx
  80176e:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  801775:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  80177c:	75 1a                	jne    801798 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  80177e:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801784:	8b 45 0c             	mov    0xc(%ebp),%eax
  801787:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  80178e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801791:	a3 08 40 80 00       	mov    %eax,0x804008
  801796:	eb 21                	jmp    8017b9 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801798:	8b 45 08             	mov    0x8(%ebp),%eax
  80179b:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  8017a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017a5:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  8017ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8017af:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017b2:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8017b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017bc:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8017c3:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8017c8:	74 16                	je     8017e0 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8017ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017cd:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8017d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017d7:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    else
        ULastGap = curgap;
}
  8017de:	eb 08                	jmp    8017e8 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  8017e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017e3:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  8017e8:	90                   	nop
  8017e9:	5d                   	pop    %ebp
  8017ea:	c3                   	ret    

008017eb <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8017eb:	55                   	push   %ebp
  8017ec:	89 e5                	mov    %esp,%ebp
  8017ee:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  8017f1:	83 ec 0c             	sub    $0xc,%esp
  8017f4:	68 00 10 00 00       	push   $0x1000
  8017f9:	e8 6a 00 00 00       	call   801868 <malloc>
  8017fe:	83 c4 10             	add    $0x10,%esp
  801801:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801804:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801808:	75 07                	jne    801811 <create_buddy_space+0x26>
  80180a:	b8 00 00 00 00       	mov    $0x0,%eax
  80180f:	eb 22                	jmp    801833 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801811:	83 ec 0c             	sub    $0xc,%esp
  801814:	ff 75 f4             	pushl  -0xc(%ebp)
  801817:	e8 7e fe ff ff       	call   80169a <ugetindex>
  80181c:	83 c4 10             	add    $0x10,%esp
  80181f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801822:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801825:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
  80182c:	01 00 00 00 
	return va;
  801830:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801833:	c9                   	leave  
  801834:	c3                   	ret    

00801835 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801835:	55                   	push   %ebp
  801836:	89 e5                	mov    %esp,%ebp
  801838:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  80183b:	ff 75 08             	pushl  0x8(%ebp)
  80183e:	e8 57 fe ff ff       	call   80169a <ugetindex>
  801843:	83 c4 04             	add    $0x4,%esp
  801846:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801849:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80184c:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  801853:	00 00 00 00 
	free(va);
  801857:	83 ec 0c             	sub    $0xc,%esp
  80185a:	ff 75 08             	pushl  0x8(%ebp)
  80185d:	e8 4c 02 00 00       	call   801aae <free>
  801862:	83 c4 10             	add    $0x10,%esp
}
  801865:	90                   	nop
  801866:	c9                   	leave  
  801867:	c3                   	ret    

00801868 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801868:	55                   	push   %ebp
  801869:	89 e5                	mov    %esp,%ebp
  80186b:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80186e:	e8 e8 fd ff ff       	call   80165b <uheap_init>
	if (size == 0) return NULL ;
  801873:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801877:	75 0a                	jne    801883 <malloc+0x1b>
  801879:	b8 00 00 00 00       	mov    $0x0,%eax
  80187e:	e9 29 02 00 00       	jmp    801aac <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801883:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  80188a:	77 13                	ja     80189f <malloc+0x37>
  80188c:	83 ec 0c             	sub    $0xc,%esp
  80188f:	ff 75 08             	pushl  0x8(%ebp)
  801892:	e8 ca 0b 00 00       	call   802461 <alloc_block>
  801897:	83 c4 10             	add    $0x10,%esp
  80189a:	e9 0d 02 00 00       	jmp    801aac <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80189f:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8018a6:	76 0a                	jbe    8018b2 <malloc+0x4a>
  8018a8:	b8 00 00 00 00       	mov    $0x0,%eax
  8018ad:	e9 fa 01 00 00       	jmp    801aac <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8018b2:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8018b9:	8b 55 08             	mov    0x8(%ebp),%edx
  8018bc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018bf:	01 d0                	add    %edx,%eax
  8018c1:	48                   	dec    %eax
  8018c2:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8018c5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018c8:	ba 00 00 00 00       	mov    $0x0,%edx
  8018cd:	f7 75 ec             	divl   -0x14(%ebp)
  8018d0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018d3:	29 d0                	sub    %edx,%eax
  8018d5:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8018d8:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8018df:	a1 08 40 80 00       	mov    0x804008,%eax
  8018e4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018e7:	eb 4b                	jmp    801934 <malloc+0xcc>
	{
		if(usz[cur] == size){
  8018e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018ec:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018f3:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018f6:	75 08                	jne    801900 <malloc+0x98>
			mx = cur;
  8018f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018fb:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8018fe:	eb 3d                	jmp    80193d <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801900:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801907:	74 18                	je     801921 <malloc+0xb9>
  801909:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80190c:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801913:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801916:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80191d:	39 c2                	cmp    %eax,%edx
  80191f:	73 06                	jae    801927 <malloc+0xbf>
  801921:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801924:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801927:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80192a:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801931:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801934:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80193b:	75 ac                	jne    8018e9 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80193d:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801944:	0f 84 a3 00 00 00    	je     8019ed <malloc+0x185>
  80194a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80194d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801954:	3b 45 08             	cmp    0x8(%ebp),%eax
  801957:	0f 86 90 00 00 00    	jbe    8019ed <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  80195d:	83 ec 0c             	sub    $0xc,%esp
  801960:	ff 75 f0             	pushl  -0x10(%ebp)
  801963:	e8 51 fd ff ff       	call   8016b9 <ugetaddr>
  801968:	83 c4 10             	add    $0x10,%esp
  80196b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  80196e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801971:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801978:	2b 45 08             	sub    0x8(%ebp),%eax
  80197b:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  80197e:	8b 45 08             	mov    0x8(%ebp),%eax
  801981:	c1 e8 0c             	shr    $0xc,%eax
  801984:	89 c2                	mov    %eax,%edx
  801986:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801989:	01 d0                	add    %edx,%eax
  80198b:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  80198e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801991:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801998:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80199b:	83 ec 0c             	sub    $0xc,%esp
  80199e:	ff 75 f0             	pushl  -0x10(%ebp)
  8019a1:	e8 23 fd ff ff       	call   8016c9 <uremgap>
  8019a6:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8019a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019ac:	8b 55 08             	mov    0x8(%ebp),%edx
  8019af:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  8019b6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019b9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8019bc:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  8019c3:	83 ec 08             	sub    $0x8,%esp
  8019c6:	ff 75 dc             	pushl  -0x24(%ebp)
  8019c9:	ff 75 d8             	pushl  -0x28(%ebp)
  8019cc:	e8 94 fd ff ff       	call   801765 <uaddgap>
  8019d1:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8019d4:	83 ec 08             	sub    $0x8,%esp
  8019d7:	ff 75 08             	pushl  0x8(%ebp)
  8019da:	ff 75 e4             	pushl  -0x1c(%ebp)
  8019dd:	e8 a9 09 00 00       	call   80238b <sys_allocate_user_mem>
  8019e2:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019e5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8019e8:	e9 bf 00 00 00       	jmp    801aac <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8019ed:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8019f4:	74 51                	je     801a47 <malloc+0x1df>
  8019f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019f9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a00:	3b 45 08             	cmp    0x8(%ebp),%eax
  801a03:	75 42                	jne    801a47 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801a05:	83 ec 0c             	sub    $0xc,%esp
  801a08:	ff 75 f0             	pushl  -0x10(%ebp)
  801a0b:	e8 a9 fc ff ff       	call   8016b9 <ugetaddr>
  801a10:	83 c4 10             	add    $0x10,%esp
  801a13:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801a16:	83 ec 0c             	sub    $0xc,%esp
  801a19:	ff 75 f0             	pushl  -0x10(%ebp)
  801a1c:	e8 a8 fc ff ff       	call   8016c9 <uremgap>
  801a21:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801a24:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a27:	8b 55 08             	mov    0x8(%ebp),%edx
  801a2a:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801a31:	83 ec 08             	sub    $0x8,%esp
  801a34:	ff 75 08             	pushl  0x8(%ebp)
  801a37:	ff 75 d4             	pushl  -0x2c(%ebp)
  801a3a:	e8 4c 09 00 00       	call   80238b <sys_allocate_user_mem>
  801a3f:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a42:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a45:	eb 65                	jmp    801aac <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801a47:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a4c:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801a51:	29 c2                	sub    %eax,%edx
  801a53:	89 d0                	mov    %edx,%eax
  801a55:	3b 45 08             	cmp    0x8(%ebp),%eax
  801a58:	73 07                	jae    801a61 <malloc+0x1f9>
  801a5a:	b8 00 00 00 00       	mov    $0x0,%eax
  801a5f:	eb 4b                	jmp    801aac <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801a61:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a66:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801a69:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a6c:	83 ec 0c             	sub    $0xc,%esp
  801a6f:	50                   	push   %eax
  801a70:	e8 25 fc ff ff       	call   80169a <ugetindex>
  801a75:	83 c4 10             	add    $0x10,%esp
  801a78:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801a7b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a7e:	8b 55 08             	mov    0x8(%ebp),%edx
  801a81:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  801a88:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801a8e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a91:	01 d0                	add    %edx,%eax
  801a93:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801a98:	83 ec 08             	sub    $0x8,%esp
  801a9b:	ff 75 08             	pushl  0x8(%ebp)
  801a9e:	ff 75 d0             	pushl  -0x30(%ebp)
  801aa1:	e8 e5 08 00 00       	call   80238b <sys_allocate_user_mem>
  801aa6:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801aa9:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801aac:	c9                   	leave  
  801aad:	c3                   	ret    

00801aae <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801aae:	55                   	push   %ebp
  801aaf:	89 e5                	mov    %esp,%ebp
  801ab1:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801ab4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab7:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801aba:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801abd:	85 c0                	test   %eax,%eax
  801abf:	0f 89 fd 01 00 00    	jns    801cc2 <free+0x214>
  801ac5:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801aca:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801acd:	0f 83 ef 01 00 00    	jae    801cc2 <free+0x214>
  801ad3:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801ad7:	0f 84 e5 01 00 00    	je     801cc2 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801add:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ae0:	50                   	push   %eax
  801ae1:	e8 b4 fb ff ff       	call   80169a <ugetindex>
  801ae6:	83 c4 04             	add    $0x4,%esp
  801ae9:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801aec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801aef:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801af6:	85 c0                	test   %eax,%eax
  801af8:	74 13                	je     801b0d <free+0x5f>
		free_block(virtual_address);
  801afa:	83 ec 0c             	sub    $0xc,%esp
  801afd:	ff 75 08             	pushl  0x8(%ebp)
  801b00:	e8 12 0e 00 00       	call   802917 <free_block>
  801b05:	83 c4 10             	add    $0x10,%esp
		return;
  801b08:	e9 b9 01 00 00       	jmp    801cc6 <free+0x218>
	}
	uint32 size = usz[index];
  801b0d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b10:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b17:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801b1a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b1d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801b20:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801b27:	a1 08 40 80 00       	mov    0x804008,%eax
  801b2c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b2f:	eb 1b                	jmp    801b4c <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801b31:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b34:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b37:	73 1e                	jae    801b57 <free+0xa9>
  801b39:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b3c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801b3f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b42:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b49:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b4c:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801b53:	75 dc                	jne    801b31 <free+0x83>
  801b55:	eb 01                	jmp    801b58 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801b57:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801b58:	83 ec 08             	sub    $0x8,%esp
  801b5b:	ff 75 e0             	pushl  -0x20(%ebp)
  801b5e:	ff 75 f0             	pushl  -0x10(%ebp)
  801b61:	e8 ff fb ff ff       	call   801765 <uaddgap>
  801b66:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801b69:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b6c:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b73:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801b76:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b79:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801b80:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801b83:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801b8a:	74 55                	je     801be1 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801b8c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b8f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b96:	c1 e8 0c             	shr    $0xc,%eax
  801b99:	89 c2                	mov    %eax,%edx
  801b9b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b9e:	01 d0                	add    %edx,%eax
  801ba0:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801ba3:	75 3c                	jne    801be1 <free+0x133>
			usz[cur] += usz[nxt];
  801ba5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ba8:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801baf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801bb2:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bb9:	01 c2                	add    %eax,%edx
  801bbb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bbe:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801bc5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801bc8:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801bcf:	00 00 00 00 
			uremgap(nxt);
  801bd3:	83 ec 0c             	sub    $0xc,%esp
  801bd6:	ff 75 dc             	pushl  -0x24(%ebp)
  801bd9:	e8 eb fa ff ff       	call   8016c9 <uremgap>
  801bde:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801be1:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801be8:	74 5b                	je     801c45 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801bea:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bed:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bf4:	c1 e8 0c             	shr    $0xc,%eax
  801bf7:	89 c2                	mov    %eax,%edx
  801bf9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bfc:	01 d0                	add    %edx,%eax
  801bfe:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801c01:	75 42                	jne    801c45 <free+0x197>
			usz[prv] += usz[cur];
  801c03:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c06:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801c0d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c10:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c17:	01 c2                	add    %eax,%edx
  801c19:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c1c:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801c23:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c26:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c2d:	00 00 00 00 
			uremgap(cur);
  801c31:	83 ec 0c             	sub    $0xc,%esp
  801c34:	ff 75 e0             	pushl  -0x20(%ebp)
  801c37:	e8 8d fa ff ff       	call   8016c9 <uremgap>
  801c3c:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801c3f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c42:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801c45:	83 ec 08             	sub    $0x8,%esp
  801c48:	ff 75 e4             	pushl  -0x1c(%ebp)
  801c4b:	ff 75 ec             	pushl  -0x14(%ebp)
  801c4e:	e8 1c 07 00 00       	call   80236f <sys_free_user_mem>
  801c53:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801c56:	eb 5c                	jmp    801cb4 <free+0x206>
		uint32 tmp = ULastGap;
  801c58:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c5d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c60:	83 ec 0c             	sub    $0xc,%esp
  801c63:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c66:	e8 4e fa ff ff       	call   8016b9 <ugetaddr>
  801c6b:	83 c4 10             	add    $0x10,%esp
  801c6e:	89 c2                	mov    %eax,%edx
  801c70:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c73:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c7a:	01 c2                	add    %eax,%edx
  801c7c:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801c81:	39 c2                	cmp    %eax,%edx
  801c83:	75 40                	jne    801cc5 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801c85:	83 ec 0c             	sub    $0xc,%esp
  801c88:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c8b:	e8 29 fa ff ff       	call   8016b9 <ugetaddr>
  801c90:	83 c4 10             	add    $0x10,%esp
  801c93:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801c98:	83 ec 0c             	sub    $0xc,%esp
  801c9b:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c9e:	e8 26 fa ff ff       	call   8016c9 <uremgap>
  801ca3:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801ca6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ca9:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801cb0:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801cb4:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801cb9:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cbe:	75 98                	jne    801c58 <free+0x1aa>
  801cc0:	eb 04                	jmp    801cc6 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801cc2:	90                   	nop
  801cc3:	eb 01                	jmp    801cc6 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801cc5:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801cc6:	c9                   	leave  
  801cc7:	c3                   	ret    

00801cc8 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801cc8:	55                   	push   %ebp
  801cc9:	89 e5                	mov    %esp,%ebp
  801ccb:	83 ec 38             	sub    $0x38,%esp
  801cce:	8b 45 10             	mov    0x10(%ebp),%eax
  801cd1:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cd4:	e8 82 f9 ff ff       	call   80165b <uheap_init>
	if (size == 0) return NULL ;
  801cd9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801cdd:	75 0a                	jne    801ce9 <smalloc+0x21>
  801cdf:	b8 00 00 00 00       	mov    $0x0,%eax
  801ce4:	e9 87 00 00 00       	jmp    801d70 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801ce9:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801cf0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cf3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cf6:	01 d0                	add    %edx,%eax
  801cf8:	48                   	dec    %eax
  801cf9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801cfc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cff:	ba 00 00 00 00       	mov    $0x0,%edx
  801d04:	f7 75 f4             	divl   -0xc(%ebp)
  801d07:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d0a:	29 d0                	sub    %edx,%eax
  801d0c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801d0f:	83 ec 0c             	sub    $0xc,%esp
  801d12:	ff 75 ec             	pushl  -0x14(%ebp)
  801d15:	e8 4e fb ff ff       	call   801868 <malloc>
  801d1a:	83 c4 10             	add    $0x10,%esp
  801d1d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d20:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d24:	75 07                	jne    801d2d <smalloc+0x65>
  801d26:	b8 00 00 00 00       	mov    $0x0,%eax
  801d2b:	eb 43                	jmp    801d70 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801d2d:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801d31:	ff 75 e8             	pushl  -0x18(%ebp)
  801d34:	50                   	push   %eax
  801d35:	ff 75 0c             	pushl  0xc(%ebp)
  801d38:	ff 75 08             	pushl  0x8(%ebp)
  801d3b:	e8 eb 02 00 00       	call   80202b <sys_create_shared_object>
  801d40:	83 c4 10             	add    $0x10,%esp
  801d43:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801d46:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801d4a:	74 0c                	je     801d58 <smalloc+0x90>
  801d4c:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801d50:	74 06                	je     801d58 <smalloc+0x90>
  801d52:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801d56:	75 15                	jne    801d6d <smalloc+0xa5>
		free(va);
  801d58:	83 ec 0c             	sub    $0xc,%esp
  801d5b:	ff 75 e8             	pushl  -0x18(%ebp)
  801d5e:	e8 4b fd ff ff       	call   801aae <free>
  801d63:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801d66:	b8 00 00 00 00       	mov    $0x0,%eax
  801d6b:	eb 03                	jmp    801d70 <smalloc+0xa8>
	}
	return va;
  801d6d:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801d70:	c9                   	leave  
  801d71:	c3                   	ret    

00801d72 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801d72:	55                   	push   %ebp
  801d73:	89 e5                	mov    %esp,%ebp
  801d75:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d78:	e8 de f8 ff ff       	call   80165b <uheap_init>
	//==============================================================
	int size = 0;
  801d7d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801d84:	8b 45 08             	mov    0x8(%ebp),%eax
  801d87:	83 ec 04             	sub    $0x4,%esp
  801d8a:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801d8d:	52                   	push   %edx
  801d8e:	ff 75 0c             	pushl  0xc(%ebp)
  801d91:	50                   	push   %eax
  801d92:	e8 be 02 00 00       	call   802055 <sys_get_share_info>
  801d97:	83 c4 10             	add    $0x10,%esp
  801d9a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801d9d:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801da1:	75 07                	jne    801daa <sget+0x38>
  801da3:	b8 00 00 00 00       	mov    $0x0,%eax
  801da8:	eb 6b                	jmp    801e15 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801daa:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801db1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801db4:	89 c2                	mov    %eax,%edx
  801db6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801db9:	01 d0                	add    %edx,%eax
  801dbb:	48                   	dec    %eax
  801dbc:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801dbf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801dc2:	ba 00 00 00 00       	mov    $0x0,%edx
  801dc7:	f7 75 f0             	divl   -0x10(%ebp)
  801dca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801dcd:	29 d0                	sub    %edx,%eax
  801dcf:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801dd2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801dd5:	83 ec 0c             	sub    $0xc,%esp
  801dd8:	50                   	push   %eax
  801dd9:	e8 8a fa ff ff       	call   801868 <malloc>
  801dde:	83 c4 10             	add    $0x10,%esp
  801de1:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801de4:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801de8:	75 07                	jne    801df1 <sget+0x7f>
  801dea:	b8 00 00 00 00       	mov    $0x0,%eax
  801def:	eb 24                	jmp    801e15 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801df1:	83 ec 08             	sub    $0x8,%esp
  801df4:	ff 75 e8             	pushl  -0x18(%ebp)
  801df7:	ff 75 f4             	pushl  -0xc(%ebp)
  801dfa:	e8 74 02 00 00       	call   802073 <sys_get_shared_object>
  801dff:	83 c4 10             	add    $0x10,%esp
  801e02:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801e05:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801e09:	75 05                	jne    801e10 <sget+0x9e>
  801e0b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e0e:	eb 05                	jmp    801e15 <sget+0xa3>
	else return NULL;
  801e10:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801e15:	c9                   	leave  
  801e16:	c3                   	ret    

00801e17 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801e17:	55                   	push   %ebp
  801e18:	89 e5                	mov    %esp,%ebp
  801e1a:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801e1d:	83 ec 04             	sub    $0x4,%esp
  801e20:	68 c8 35 80 00       	push   $0x8035c8
  801e25:	68 10 01 00 00       	push   $0x110
  801e2a:	68 ec 35 80 00       	push   $0x8035ec
  801e2f:	e8 74 e6 ff ff       	call   8004a8 <_panic>

00801e34 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801e34:	55                   	push   %ebp
  801e35:	89 e5                	mov    %esp,%ebp
  801e37:	57                   	push   %edi
  801e38:	56                   	push   %esi
  801e39:	53                   	push   %ebx
  801e3a:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801e3d:	8b 45 08             	mov    0x8(%ebp),%eax
  801e40:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e43:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e46:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e49:	8b 7d 18             	mov    0x18(%ebp),%edi
  801e4c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801e4f:	cd 30                	int    $0x30
  801e51:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801e54:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e57:	83 c4 10             	add    $0x10,%esp
  801e5a:	5b                   	pop    %ebx
  801e5b:	5e                   	pop    %esi
  801e5c:	5f                   	pop    %edi
  801e5d:	5d                   	pop    %ebp
  801e5e:	c3                   	ret    

00801e5f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801e5f:	55                   	push   %ebp
  801e60:	89 e5                	mov    %esp,%ebp
  801e62:	83 ec 04             	sub    $0x4,%esp
  801e65:	8b 45 10             	mov    0x10(%ebp),%eax
  801e68:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801e6b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e6e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e72:	8b 45 08             	mov    0x8(%ebp),%eax
  801e75:	6a 00                	push   $0x0
  801e77:	51                   	push   %ecx
  801e78:	52                   	push   %edx
  801e79:	ff 75 0c             	pushl  0xc(%ebp)
  801e7c:	50                   	push   %eax
  801e7d:	6a 00                	push   $0x0
  801e7f:	e8 b0 ff ff ff       	call   801e34 <syscall>
  801e84:	83 c4 18             	add    $0x18,%esp
}
  801e87:	90                   	nop
  801e88:	c9                   	leave  
  801e89:	c3                   	ret    

00801e8a <sys_cgetc>:

int
sys_cgetc(void)
{
  801e8a:	55                   	push   %ebp
  801e8b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801e8d:	6a 00                	push   $0x0
  801e8f:	6a 00                	push   $0x0
  801e91:	6a 00                	push   $0x0
  801e93:	6a 00                	push   $0x0
  801e95:	6a 00                	push   $0x0
  801e97:	6a 02                	push   $0x2
  801e99:	e8 96 ff ff ff       	call   801e34 <syscall>
  801e9e:	83 c4 18             	add    $0x18,%esp
}
  801ea1:	c9                   	leave  
  801ea2:	c3                   	ret    

00801ea3 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801ea3:	55                   	push   %ebp
  801ea4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801ea6:	6a 00                	push   $0x0
  801ea8:	6a 00                	push   $0x0
  801eaa:	6a 00                	push   $0x0
  801eac:	6a 00                	push   $0x0
  801eae:	6a 00                	push   $0x0
  801eb0:	6a 03                	push   $0x3
  801eb2:	e8 7d ff ff ff       	call   801e34 <syscall>
  801eb7:	83 c4 18             	add    $0x18,%esp
}
  801eba:	90                   	nop
  801ebb:	c9                   	leave  
  801ebc:	c3                   	ret    

00801ebd <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801ebd:	55                   	push   %ebp
  801ebe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801ec0:	6a 00                	push   $0x0
  801ec2:	6a 00                	push   $0x0
  801ec4:	6a 00                	push   $0x0
  801ec6:	6a 00                	push   $0x0
  801ec8:	6a 00                	push   $0x0
  801eca:	6a 04                	push   $0x4
  801ecc:	e8 63 ff ff ff       	call   801e34 <syscall>
  801ed1:	83 c4 18             	add    $0x18,%esp
}
  801ed4:	90                   	nop
  801ed5:	c9                   	leave  
  801ed6:	c3                   	ret    

00801ed7 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801ed7:	55                   	push   %ebp
  801ed8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801eda:	8b 55 0c             	mov    0xc(%ebp),%edx
  801edd:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee0:	6a 00                	push   $0x0
  801ee2:	6a 00                	push   $0x0
  801ee4:	6a 00                	push   $0x0
  801ee6:	52                   	push   %edx
  801ee7:	50                   	push   %eax
  801ee8:	6a 08                	push   $0x8
  801eea:	e8 45 ff ff ff       	call   801e34 <syscall>
  801eef:	83 c4 18             	add    $0x18,%esp
}
  801ef2:	c9                   	leave  
  801ef3:	c3                   	ret    

00801ef4 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801ef4:	55                   	push   %ebp
  801ef5:	89 e5                	mov    %esp,%ebp
  801ef7:	56                   	push   %esi
  801ef8:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801ef9:	8b 75 18             	mov    0x18(%ebp),%esi
  801efc:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801eff:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801f02:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f05:	8b 45 08             	mov    0x8(%ebp),%eax
  801f08:	56                   	push   %esi
  801f09:	53                   	push   %ebx
  801f0a:	51                   	push   %ecx
  801f0b:	52                   	push   %edx
  801f0c:	50                   	push   %eax
  801f0d:	6a 09                	push   $0x9
  801f0f:	e8 20 ff ff ff       	call   801e34 <syscall>
  801f14:	83 c4 18             	add    $0x18,%esp
}
  801f17:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801f1a:	5b                   	pop    %ebx
  801f1b:	5e                   	pop    %esi
  801f1c:	5d                   	pop    %ebp
  801f1d:	c3                   	ret    

00801f1e <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801f1e:	55                   	push   %ebp
  801f1f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801f21:	6a 00                	push   $0x0
  801f23:	6a 00                	push   $0x0
  801f25:	6a 00                	push   $0x0
  801f27:	6a 00                	push   $0x0
  801f29:	ff 75 08             	pushl  0x8(%ebp)
  801f2c:	6a 0a                	push   $0xa
  801f2e:	e8 01 ff ff ff       	call   801e34 <syscall>
  801f33:	83 c4 18             	add    $0x18,%esp
}
  801f36:	c9                   	leave  
  801f37:	c3                   	ret    

00801f38 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801f38:	55                   	push   %ebp
  801f39:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801f3b:	6a 00                	push   $0x0
  801f3d:	6a 00                	push   $0x0
  801f3f:	6a 00                	push   $0x0
  801f41:	ff 75 0c             	pushl  0xc(%ebp)
  801f44:	ff 75 08             	pushl  0x8(%ebp)
  801f47:	6a 0b                	push   $0xb
  801f49:	e8 e6 fe ff ff       	call   801e34 <syscall>
  801f4e:	83 c4 18             	add    $0x18,%esp
}
  801f51:	c9                   	leave  
  801f52:	c3                   	ret    

00801f53 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801f53:	55                   	push   %ebp
  801f54:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801f56:	6a 00                	push   $0x0
  801f58:	6a 00                	push   $0x0
  801f5a:	6a 00                	push   $0x0
  801f5c:	6a 00                	push   $0x0
  801f5e:	6a 00                	push   $0x0
  801f60:	6a 0c                	push   $0xc
  801f62:	e8 cd fe ff ff       	call   801e34 <syscall>
  801f67:	83 c4 18             	add    $0x18,%esp
}
  801f6a:	c9                   	leave  
  801f6b:	c3                   	ret    

00801f6c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801f6c:	55                   	push   %ebp
  801f6d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801f6f:	6a 00                	push   $0x0
  801f71:	6a 00                	push   $0x0
  801f73:	6a 00                	push   $0x0
  801f75:	6a 00                	push   $0x0
  801f77:	6a 00                	push   $0x0
  801f79:	6a 0d                	push   $0xd
  801f7b:	e8 b4 fe ff ff       	call   801e34 <syscall>
  801f80:	83 c4 18             	add    $0x18,%esp
}
  801f83:	c9                   	leave  
  801f84:	c3                   	ret    

00801f85 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801f85:	55                   	push   %ebp
  801f86:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801f88:	6a 00                	push   $0x0
  801f8a:	6a 00                	push   $0x0
  801f8c:	6a 00                	push   $0x0
  801f8e:	6a 00                	push   $0x0
  801f90:	6a 00                	push   $0x0
  801f92:	6a 0e                	push   $0xe
  801f94:	e8 9b fe ff ff       	call   801e34 <syscall>
  801f99:	83 c4 18             	add    $0x18,%esp
}
  801f9c:	c9                   	leave  
  801f9d:	c3                   	ret    

00801f9e <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801f9e:	55                   	push   %ebp
  801f9f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801fa1:	6a 00                	push   $0x0
  801fa3:	6a 00                	push   $0x0
  801fa5:	6a 00                	push   $0x0
  801fa7:	6a 00                	push   $0x0
  801fa9:	6a 00                	push   $0x0
  801fab:	6a 0f                	push   $0xf
  801fad:	e8 82 fe ff ff       	call   801e34 <syscall>
  801fb2:	83 c4 18             	add    $0x18,%esp
}
  801fb5:	c9                   	leave  
  801fb6:	c3                   	ret    

00801fb7 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801fb7:	55                   	push   %ebp
  801fb8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801fba:	6a 00                	push   $0x0
  801fbc:	6a 00                	push   $0x0
  801fbe:	6a 00                	push   $0x0
  801fc0:	6a 00                	push   $0x0
  801fc2:	ff 75 08             	pushl  0x8(%ebp)
  801fc5:	6a 10                	push   $0x10
  801fc7:	e8 68 fe ff ff       	call   801e34 <syscall>
  801fcc:	83 c4 18             	add    $0x18,%esp
}
  801fcf:	c9                   	leave  
  801fd0:	c3                   	ret    

00801fd1 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801fd1:	55                   	push   %ebp
  801fd2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801fd4:	6a 00                	push   $0x0
  801fd6:	6a 00                	push   $0x0
  801fd8:	6a 00                	push   $0x0
  801fda:	6a 00                	push   $0x0
  801fdc:	6a 00                	push   $0x0
  801fde:	6a 11                	push   $0x11
  801fe0:	e8 4f fe ff ff       	call   801e34 <syscall>
  801fe5:	83 c4 18             	add    $0x18,%esp
}
  801fe8:	90                   	nop
  801fe9:	c9                   	leave  
  801fea:	c3                   	ret    

00801feb <sys_cputc>:

void
sys_cputc(const char c)
{
  801feb:	55                   	push   %ebp
  801fec:	89 e5                	mov    %esp,%ebp
  801fee:	83 ec 04             	sub    $0x4,%esp
  801ff1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801ff7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ffb:	6a 00                	push   $0x0
  801ffd:	6a 00                	push   $0x0
  801fff:	6a 00                	push   $0x0
  802001:	6a 00                	push   $0x0
  802003:	50                   	push   %eax
  802004:	6a 01                	push   $0x1
  802006:	e8 29 fe ff ff       	call   801e34 <syscall>
  80200b:	83 c4 18             	add    $0x18,%esp
}
  80200e:	90                   	nop
  80200f:	c9                   	leave  
  802010:	c3                   	ret    

00802011 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802011:	55                   	push   %ebp
  802012:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802014:	6a 00                	push   $0x0
  802016:	6a 00                	push   $0x0
  802018:	6a 00                	push   $0x0
  80201a:	6a 00                	push   $0x0
  80201c:	6a 00                	push   $0x0
  80201e:	6a 14                	push   $0x14
  802020:	e8 0f fe ff ff       	call   801e34 <syscall>
  802025:	83 c4 18             	add    $0x18,%esp
}
  802028:	90                   	nop
  802029:	c9                   	leave  
  80202a:	c3                   	ret    

0080202b <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80202b:	55                   	push   %ebp
  80202c:	89 e5                	mov    %esp,%ebp
  80202e:	83 ec 04             	sub    $0x4,%esp
  802031:	8b 45 10             	mov    0x10(%ebp),%eax
  802034:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802037:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80203a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80203e:	8b 45 08             	mov    0x8(%ebp),%eax
  802041:	6a 00                	push   $0x0
  802043:	51                   	push   %ecx
  802044:	52                   	push   %edx
  802045:	ff 75 0c             	pushl  0xc(%ebp)
  802048:	50                   	push   %eax
  802049:	6a 15                	push   $0x15
  80204b:	e8 e4 fd ff ff       	call   801e34 <syscall>
  802050:	83 c4 18             	add    $0x18,%esp
}
  802053:	c9                   	leave  
  802054:	c3                   	ret    

00802055 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802055:	55                   	push   %ebp
  802056:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802058:	8b 55 10             	mov    0x10(%ebp),%edx
  80205b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80205e:	6a 00                	push   $0x0
  802060:	6a 00                	push   $0x0
  802062:	52                   	push   %edx
  802063:	50                   	push   %eax
  802064:	ff 75 08             	pushl  0x8(%ebp)
  802067:	6a 16                	push   $0x16
  802069:	e8 c6 fd ff ff       	call   801e34 <syscall>
  80206e:	83 c4 18             	add    $0x18,%esp
}
  802071:	c9                   	leave  
  802072:	c3                   	ret    

00802073 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802073:	55                   	push   %ebp
  802074:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802076:	8b 55 0c             	mov    0xc(%ebp),%edx
  802079:	8b 45 08             	mov    0x8(%ebp),%eax
  80207c:	6a 00                	push   $0x0
  80207e:	6a 00                	push   $0x0
  802080:	6a 00                	push   $0x0
  802082:	52                   	push   %edx
  802083:	50                   	push   %eax
  802084:	6a 17                	push   $0x17
  802086:	e8 a9 fd ff ff       	call   801e34 <syscall>
  80208b:	83 c4 18             	add    $0x18,%esp
}
  80208e:	c9                   	leave  
  80208f:	c3                   	ret    

00802090 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802090:	55                   	push   %ebp
  802091:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802093:	8b 55 0c             	mov    0xc(%ebp),%edx
  802096:	8b 45 08             	mov    0x8(%ebp),%eax
  802099:	6a 00                	push   $0x0
  80209b:	6a 00                	push   $0x0
  80209d:	6a 00                	push   $0x0
  80209f:	52                   	push   %edx
  8020a0:	50                   	push   %eax
  8020a1:	6a 18                	push   $0x18
  8020a3:	e8 8c fd ff ff       	call   801e34 <syscall>
  8020a8:	83 c4 18             	add    $0x18,%esp
}
  8020ab:	c9                   	leave  
  8020ac:	c3                   	ret    

008020ad <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8020ad:	55                   	push   %ebp
  8020ae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8020b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8020b3:	6a 00                	push   $0x0
  8020b5:	ff 75 14             	pushl  0x14(%ebp)
  8020b8:	ff 75 10             	pushl  0x10(%ebp)
  8020bb:	ff 75 0c             	pushl  0xc(%ebp)
  8020be:	50                   	push   %eax
  8020bf:	6a 19                	push   $0x19
  8020c1:	e8 6e fd ff ff       	call   801e34 <syscall>
  8020c6:	83 c4 18             	add    $0x18,%esp
}
  8020c9:	c9                   	leave  
  8020ca:	c3                   	ret    

008020cb <sys_run_env>:

void sys_run_env(int32 envId)
{
  8020cb:	55                   	push   %ebp
  8020cc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8020ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8020d1:	6a 00                	push   $0x0
  8020d3:	6a 00                	push   $0x0
  8020d5:	6a 00                	push   $0x0
  8020d7:	6a 00                	push   $0x0
  8020d9:	50                   	push   %eax
  8020da:	6a 1a                	push   $0x1a
  8020dc:	e8 53 fd ff ff       	call   801e34 <syscall>
  8020e1:	83 c4 18             	add    $0x18,%esp
}
  8020e4:	90                   	nop
  8020e5:	c9                   	leave  
  8020e6:	c3                   	ret    

008020e7 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8020e7:	55                   	push   %ebp
  8020e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8020ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ed:	6a 00                	push   $0x0
  8020ef:	6a 00                	push   $0x0
  8020f1:	6a 00                	push   $0x0
  8020f3:	6a 00                	push   $0x0
  8020f5:	50                   	push   %eax
  8020f6:	6a 1b                	push   $0x1b
  8020f8:	e8 37 fd ff ff       	call   801e34 <syscall>
  8020fd:	83 c4 18             	add    $0x18,%esp
}
  802100:	c9                   	leave  
  802101:	c3                   	ret    

00802102 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802102:	55                   	push   %ebp
  802103:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802105:	6a 00                	push   $0x0
  802107:	6a 00                	push   $0x0
  802109:	6a 00                	push   $0x0
  80210b:	6a 00                	push   $0x0
  80210d:	6a 00                	push   $0x0
  80210f:	6a 05                	push   $0x5
  802111:	e8 1e fd ff ff       	call   801e34 <syscall>
  802116:	83 c4 18             	add    $0x18,%esp
}
  802119:	c9                   	leave  
  80211a:	c3                   	ret    

0080211b <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80211b:	55                   	push   %ebp
  80211c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80211e:	6a 00                	push   $0x0
  802120:	6a 00                	push   $0x0
  802122:	6a 00                	push   $0x0
  802124:	6a 00                	push   $0x0
  802126:	6a 00                	push   $0x0
  802128:	6a 06                	push   $0x6
  80212a:	e8 05 fd ff ff       	call   801e34 <syscall>
  80212f:	83 c4 18             	add    $0x18,%esp
}
  802132:	c9                   	leave  
  802133:	c3                   	ret    

00802134 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802134:	55                   	push   %ebp
  802135:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802137:	6a 00                	push   $0x0
  802139:	6a 00                	push   $0x0
  80213b:	6a 00                	push   $0x0
  80213d:	6a 00                	push   $0x0
  80213f:	6a 00                	push   $0x0
  802141:	6a 07                	push   $0x7
  802143:	e8 ec fc ff ff       	call   801e34 <syscall>
  802148:	83 c4 18             	add    $0x18,%esp
}
  80214b:	c9                   	leave  
  80214c:	c3                   	ret    

0080214d <sys_exit_env>:


void sys_exit_env(void)
{
  80214d:	55                   	push   %ebp
  80214e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802150:	6a 00                	push   $0x0
  802152:	6a 00                	push   $0x0
  802154:	6a 00                	push   $0x0
  802156:	6a 00                	push   $0x0
  802158:	6a 00                	push   $0x0
  80215a:	6a 1c                	push   $0x1c
  80215c:	e8 d3 fc ff ff       	call   801e34 <syscall>
  802161:	83 c4 18             	add    $0x18,%esp
}
  802164:	90                   	nop
  802165:	c9                   	leave  
  802166:	c3                   	ret    

00802167 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802167:	55                   	push   %ebp
  802168:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80216a:	6a 00                	push   $0x0
  80216c:	6a 00                	push   $0x0
  80216e:	ff 75 10             	pushl  0x10(%ebp)
  802171:	ff 75 0c             	pushl  0xc(%ebp)
  802174:	ff 75 08             	pushl  0x8(%ebp)
  802177:	6a 13                	push   $0x13
  802179:	e8 b6 fc ff ff       	call   801e34 <syscall>
  80217e:	83 c4 18             	add    $0x18,%esp
	return ;
  802181:	90                   	nop
}
  802182:	c9                   	leave  
  802183:	c3                   	ret    

00802184 <sys_rcr2>:
uint32 sys_rcr2()
{
  802184:	55                   	push   %ebp
  802185:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802187:	6a 00                	push   $0x0
  802189:	6a 00                	push   $0x0
  80218b:	6a 00                	push   $0x0
  80218d:	6a 00                	push   $0x0
  80218f:	6a 00                	push   $0x0
  802191:	6a 1e                	push   $0x1e
  802193:	e8 9c fc ff ff       	call   801e34 <syscall>
  802198:	83 c4 18             	add    $0x18,%esp
}
  80219b:	c9                   	leave  
  80219c:	c3                   	ret    

0080219d <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80219d:	55                   	push   %ebp
  80219e:	89 e5                	mov    %esp,%ebp
  8021a0:	83 ec 04             	sub    $0x4,%esp
  8021a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8021a9:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8021ad:	6a 00                	push   $0x0
  8021af:	6a 00                	push   $0x0
  8021b1:	6a 00                	push   $0x0
  8021b3:	6a 00                	push   $0x0
  8021b5:	50                   	push   %eax
  8021b6:	6a 1f                	push   $0x1f
  8021b8:	e8 77 fc ff ff       	call   801e34 <syscall>
  8021bd:	83 c4 18             	add    $0x18,%esp
	return ;
  8021c0:	90                   	nop
}
  8021c1:	c9                   	leave  
  8021c2:	c3                   	ret    

008021c3 <rsttst>:
void rsttst()
{
  8021c3:	55                   	push   %ebp
  8021c4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8021c6:	6a 00                	push   $0x0
  8021c8:	6a 00                	push   $0x0
  8021ca:	6a 00                	push   $0x0
  8021cc:	6a 00                	push   $0x0
  8021ce:	6a 00                	push   $0x0
  8021d0:	6a 21                	push   $0x21
  8021d2:	e8 5d fc ff ff       	call   801e34 <syscall>
  8021d7:	83 c4 18             	add    $0x18,%esp
	return ;
  8021da:	90                   	nop
}
  8021db:	c9                   	leave  
  8021dc:	c3                   	ret    

008021dd <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8021dd:	55                   	push   %ebp
  8021de:	89 e5                	mov    %esp,%ebp
  8021e0:	83 ec 04             	sub    $0x4,%esp
  8021e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8021e6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8021e9:	8b 55 18             	mov    0x18(%ebp),%edx
  8021ec:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8021f0:	52                   	push   %edx
  8021f1:	50                   	push   %eax
  8021f2:	ff 75 10             	pushl  0x10(%ebp)
  8021f5:	ff 75 0c             	pushl  0xc(%ebp)
  8021f8:	ff 75 08             	pushl  0x8(%ebp)
  8021fb:	6a 20                	push   $0x20
  8021fd:	e8 32 fc ff ff       	call   801e34 <syscall>
  802202:	83 c4 18             	add    $0x18,%esp
	return ;
  802205:	90                   	nop
}
  802206:	c9                   	leave  
  802207:	c3                   	ret    

00802208 <chktst>:
void chktst(uint32 n)
{
  802208:	55                   	push   %ebp
  802209:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80220b:	6a 00                	push   $0x0
  80220d:	6a 00                	push   $0x0
  80220f:	6a 00                	push   $0x0
  802211:	6a 00                	push   $0x0
  802213:	ff 75 08             	pushl  0x8(%ebp)
  802216:	6a 22                	push   $0x22
  802218:	e8 17 fc ff ff       	call   801e34 <syscall>
  80221d:	83 c4 18             	add    $0x18,%esp
	return ;
  802220:	90                   	nop
}
  802221:	c9                   	leave  
  802222:	c3                   	ret    

00802223 <inctst>:

void inctst()
{
  802223:	55                   	push   %ebp
  802224:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802226:	6a 00                	push   $0x0
  802228:	6a 00                	push   $0x0
  80222a:	6a 00                	push   $0x0
  80222c:	6a 00                	push   $0x0
  80222e:	6a 00                	push   $0x0
  802230:	6a 23                	push   $0x23
  802232:	e8 fd fb ff ff       	call   801e34 <syscall>
  802237:	83 c4 18             	add    $0x18,%esp
	return ;
  80223a:	90                   	nop
}
  80223b:	c9                   	leave  
  80223c:	c3                   	ret    

0080223d <gettst>:
uint32 gettst()
{
  80223d:	55                   	push   %ebp
  80223e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802240:	6a 00                	push   $0x0
  802242:	6a 00                	push   $0x0
  802244:	6a 00                	push   $0x0
  802246:	6a 00                	push   $0x0
  802248:	6a 00                	push   $0x0
  80224a:	6a 24                	push   $0x24
  80224c:	e8 e3 fb ff ff       	call   801e34 <syscall>
  802251:	83 c4 18             	add    $0x18,%esp
}
  802254:	c9                   	leave  
  802255:	c3                   	ret    

00802256 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802256:	55                   	push   %ebp
  802257:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802259:	6a 00                	push   $0x0
  80225b:	6a 00                	push   $0x0
  80225d:	6a 00                	push   $0x0
  80225f:	6a 00                	push   $0x0
  802261:	6a 00                	push   $0x0
  802263:	6a 25                	push   $0x25
  802265:	e8 ca fb ff ff       	call   801e34 <syscall>
  80226a:	83 c4 18             	add    $0x18,%esp
  80226d:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802272:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802277:	c9                   	leave  
  802278:	c3                   	ret    

00802279 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802279:	55                   	push   %ebp
  80227a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80227c:	8b 45 08             	mov    0x8(%ebp),%eax
  80227f:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802284:	6a 00                	push   $0x0
  802286:	6a 00                	push   $0x0
  802288:	6a 00                	push   $0x0
  80228a:	6a 00                	push   $0x0
  80228c:	ff 75 08             	pushl  0x8(%ebp)
  80228f:	6a 26                	push   $0x26
  802291:	e8 9e fb ff ff       	call   801e34 <syscall>
  802296:	83 c4 18             	add    $0x18,%esp
	return ;
  802299:	90                   	nop
}
  80229a:	c9                   	leave  
  80229b:	c3                   	ret    

0080229c <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80229c:	55                   	push   %ebp
  80229d:	89 e5                	mov    %esp,%ebp
  80229f:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8022a0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022a3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022a6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ac:	6a 00                	push   $0x0
  8022ae:	53                   	push   %ebx
  8022af:	51                   	push   %ecx
  8022b0:	52                   	push   %edx
  8022b1:	50                   	push   %eax
  8022b2:	6a 27                	push   $0x27
  8022b4:	e8 7b fb ff ff       	call   801e34 <syscall>
  8022b9:	83 c4 18             	add    $0x18,%esp
}
  8022bc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8022bf:	c9                   	leave  
  8022c0:	c3                   	ret    

008022c1 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8022c1:	55                   	push   %ebp
  8022c2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8022c4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ca:	6a 00                	push   $0x0
  8022cc:	6a 00                	push   $0x0
  8022ce:	6a 00                	push   $0x0
  8022d0:	52                   	push   %edx
  8022d1:	50                   	push   %eax
  8022d2:	6a 28                	push   $0x28
  8022d4:	e8 5b fb ff ff       	call   801e34 <syscall>
  8022d9:	83 c4 18             	add    $0x18,%esp
}
  8022dc:	c9                   	leave  
  8022dd:	c3                   	ret    

008022de <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8022de:	55                   	push   %ebp
  8022df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8022e1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8022e4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ea:	6a 00                	push   $0x0
  8022ec:	51                   	push   %ecx
  8022ed:	ff 75 10             	pushl  0x10(%ebp)
  8022f0:	52                   	push   %edx
  8022f1:	50                   	push   %eax
  8022f2:	6a 29                	push   $0x29
  8022f4:	e8 3b fb ff ff       	call   801e34 <syscall>
  8022f9:	83 c4 18             	add    $0x18,%esp
}
  8022fc:	c9                   	leave  
  8022fd:	c3                   	ret    

008022fe <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8022fe:	55                   	push   %ebp
  8022ff:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802301:	6a 00                	push   $0x0
  802303:	6a 00                	push   $0x0
  802305:	ff 75 10             	pushl  0x10(%ebp)
  802308:	ff 75 0c             	pushl  0xc(%ebp)
  80230b:	ff 75 08             	pushl  0x8(%ebp)
  80230e:	6a 12                	push   $0x12
  802310:	e8 1f fb ff ff       	call   801e34 <syscall>
  802315:	83 c4 18             	add    $0x18,%esp
	return ;
  802318:	90                   	nop
}
  802319:	c9                   	leave  
  80231a:	c3                   	ret    

0080231b <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80231b:	55                   	push   %ebp
  80231c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80231e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802321:	8b 45 08             	mov    0x8(%ebp),%eax
  802324:	6a 00                	push   $0x0
  802326:	6a 00                	push   $0x0
  802328:	6a 00                	push   $0x0
  80232a:	52                   	push   %edx
  80232b:	50                   	push   %eax
  80232c:	6a 2a                	push   $0x2a
  80232e:	e8 01 fb ff ff       	call   801e34 <syscall>
  802333:	83 c4 18             	add    $0x18,%esp
	return;
  802336:	90                   	nop
}
  802337:	c9                   	leave  
  802338:	c3                   	ret    

00802339 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802339:	55                   	push   %ebp
  80233a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80233c:	6a 00                	push   $0x0
  80233e:	6a 00                	push   $0x0
  802340:	6a 00                	push   $0x0
  802342:	6a 00                	push   $0x0
  802344:	6a 00                	push   $0x0
  802346:	6a 2b                	push   $0x2b
  802348:	e8 e7 fa ff ff       	call   801e34 <syscall>
  80234d:	83 c4 18             	add    $0x18,%esp
}
  802350:	c9                   	leave  
  802351:	c3                   	ret    

00802352 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802352:	55                   	push   %ebp
  802353:	89 e5                	mov    %esp,%ebp
  802355:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802358:	83 ec 04             	sub    $0x4,%esp
  80235b:	68 f8 35 80 00       	push   $0x8035f8
  802360:	68 0a 01 00 00       	push   $0x10a
  802365:	68 08 36 80 00       	push   $0x803608
  80236a:	e8 39 e1 ff ff       	call   8004a8 <_panic>

0080236f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80236f:	55                   	push   %ebp
  802370:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802372:	6a 00                	push   $0x0
  802374:	6a 00                	push   $0x0
  802376:	6a 00                	push   $0x0
  802378:	ff 75 0c             	pushl  0xc(%ebp)
  80237b:	ff 75 08             	pushl  0x8(%ebp)
  80237e:	6a 33                	push   $0x33
  802380:	e8 af fa ff ff       	call   801e34 <syscall>
  802385:	83 c4 18             	add    $0x18,%esp
	return;
  802388:	90                   	nop
}
  802389:	c9                   	leave  
  80238a:	c3                   	ret    

0080238b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80238b:	55                   	push   %ebp
  80238c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80238e:	6a 00                	push   $0x0
  802390:	6a 00                	push   $0x0
  802392:	6a 00                	push   $0x0
  802394:	ff 75 0c             	pushl  0xc(%ebp)
  802397:	ff 75 08             	pushl  0x8(%ebp)
  80239a:	6a 34                	push   $0x34
  80239c:	e8 93 fa ff ff       	call   801e34 <syscall>
  8023a1:	83 c4 18             	add    $0x18,%esp
	return ;
  8023a4:	90                   	nop
}
  8023a5:	c9                   	leave  
  8023a6:	c3                   	ret    

008023a7 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8023a7:	55                   	push   %ebp
  8023a8:	89 e5                	mov    %esp,%ebp
  8023aa:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8023ad:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8023b4:	eb 36                	jmp    8023ec <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8023b6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023b9:	c1 e0 04             	shl    $0x4,%eax
  8023bc:	05 60 40 80 00       	add    $0x804060,%eax
  8023c1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8023c7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023ca:	c1 e0 04             	shl    $0x4,%eax
  8023cd:	05 64 40 80 00       	add    $0x804064,%eax
  8023d2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8023d8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023db:	c1 e0 04             	shl    $0x4,%eax
  8023de:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023e3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8023e9:	ff 45 fc             	incl   -0x4(%ebp)
  8023ec:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8023f0:	7e c4                	jle    8023b6 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8023f2:	90                   	nop
  8023f3:	c9                   	leave  
  8023f4:	c3                   	ret    

008023f5 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8023f5:	55                   	push   %ebp
  8023f6:	89 e5                	mov    %esp,%ebp
  8023f8:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8023fb:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802402:	eb 24                	jmp    802428 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802404:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802407:	c1 e0 04             	shl    $0x4,%eax
  80240a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80240f:	8b 00                	mov    (%eax),%eax
  802411:	83 ec 04             	sub    $0x4,%esp
  802414:	50                   	push   %eax
  802415:	ff 75 f4             	pushl  -0xc(%ebp)
  802418:	68 18 36 80 00       	push   $0x803618
  80241d:	e8 54 e3 ff ff       	call   800776 <cprintf>
  802422:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802425:	ff 45 f4             	incl   -0xc(%ebp)
  802428:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80242c:	7e d6                	jle    802404 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80242e:	90                   	nop
  80242f:	c9                   	leave  
  802430:	c3                   	ret    

00802431 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802431:	55                   	push   %ebp
  802432:	89 e5                	mov    %esp,%ebp
  802434:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802437:	8b 45 08             	mov    0x8(%ebp),%eax
  80243a:	83 e8 0a             	sub    $0xa,%eax
  80243d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802440:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802443:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802446:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802449:	8a 00                	mov    (%eax),%al
  80244b:	0f b6 c0             	movzbl %al,%eax
  80244e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802451:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802454:	ba 01 00 00 00       	mov    $0x1,%edx
  802459:	88 c1                	mov    %al,%cl
  80245b:	d3 e2                	shl    %cl,%edx
  80245d:	89 d0                	mov    %edx,%eax

}
  80245f:	c9                   	leave  
  802460:	c3                   	ret    

00802461 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802461:	55                   	push   %ebp
  802462:	89 e5                	mov    %esp,%ebp
  802464:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802467:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80246b:	75 0a                	jne    802477 <alloc_block+0x16>
  80246d:	b8 00 00 00 00       	mov    $0x0,%eax
  802472:	e9 9e 04 00 00       	jmp    802915 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802477:	8b 45 08             	mov    0x8(%ebp),%eax
  80247a:	83 c0 0a             	add    $0xa,%eax
  80247d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802480:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802487:	eb 1e                	jmp    8024a7 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802489:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80248c:	ba 01 00 00 00       	mov    $0x1,%edx
  802491:	88 c1                	mov    %al,%cl
  802493:	d3 e2                	shl    %cl,%edx
  802495:	89 d0                	mov    %edx,%eax
  802497:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80249a:	72 08                	jb     8024a4 <alloc_block+0x43>
			level=i;
  80249c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80249f:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8024a2:	eb 09                	jmp    8024ad <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8024a4:	ff 45 f0             	incl   -0x10(%ebp)
  8024a7:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8024ab:	7e dc                	jle    802489 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8024ad:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8024b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024b7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8024ba:	eb 23                	jmp    8024df <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8024bc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024bf:	c1 e0 04             	shl    $0x4,%eax
  8024c2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8024c7:	8b 00                	mov    (%eax),%eax
  8024c9:	85 c0                	test   %eax,%eax
  8024cb:	74 0f                	je     8024dc <alloc_block+0x7b>
			found = 1;
  8024cd:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8024d4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024d7:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8024da:	eb 09                	jmp    8024e5 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8024dc:	ff 45 e4             	incl   -0x1c(%ebp)
  8024df:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8024e3:	7e d7                	jle    8024bc <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8024e5:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8024e9:	0f 85 4e 03 00 00    	jne    80283d <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8024ef:	e8 f7 f2 ff ff       	call   8017eb <create_buddy_space>
  8024f4:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8024f7:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8024fb:	75 0a                	jne    802507 <alloc_block+0xa6>
  8024fd:	b8 00 00 00 00       	mov    $0x0,%eax
  802502:	e9 0e 04 00 00       	jmp    802915 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802507:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80250a:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80250d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802510:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802513:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802516:	05 00 08 00 00       	add    $0x800,%eax
  80251b:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80251e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802521:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802524:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802527:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80252b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80252e:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802531:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802534:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802538:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80253b:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80253e:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802542:	75 14                	jne    802558 <alloc_block+0xf7>
  802544:	83 ec 04             	sub    $0x4,%esp
  802547:	68 28 36 80 00       	push   $0x803628
  80254c:	6a 5a                	push   $0x5a
  80254e:	68 4b 36 80 00       	push   $0x80364b
  802553:	e8 50 df ff ff       	call   8004a8 <_panic>
  802558:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80255e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802561:	89 50 02             	mov    %edx,0x2(%eax)
  802564:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802567:	8b 40 02             	mov    0x2(%eax),%eax
  80256a:	85 c0                	test   %eax,%eax
  80256c:	74 0d                	je     80257b <alloc_block+0x11a>
  80256e:	a1 10 41 80 00       	mov    0x804110,%eax
  802573:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802576:	89 50 06             	mov    %edx,0x6(%eax)
  802579:	eb 08                	jmp    802583 <alloc_block+0x122>
  80257b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80257e:	a3 14 41 80 00       	mov    %eax,0x804114
  802583:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802586:	a3 10 41 80 00       	mov    %eax,0x804110
  80258b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80258e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802595:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80259a:	40                   	inc    %eax
  80259b:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8025a0:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8025a4:	75 14                	jne    8025ba <alloc_block+0x159>
  8025a6:	83 ec 04             	sub    $0x4,%esp
  8025a9:	68 28 36 80 00       	push   $0x803628
  8025ae:	6a 5b                	push   $0x5b
  8025b0:	68 4b 36 80 00       	push   $0x80364b
  8025b5:	e8 ee de ff ff       	call   8004a8 <_panic>
  8025ba:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8025c0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025c3:	89 50 02             	mov    %edx,0x2(%eax)
  8025c6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025c9:	8b 40 02             	mov    0x2(%eax),%eax
  8025cc:	85 c0                	test   %eax,%eax
  8025ce:	74 0d                	je     8025dd <alloc_block+0x17c>
  8025d0:	a1 10 41 80 00       	mov    0x804110,%eax
  8025d5:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8025d8:	89 50 06             	mov    %edx,0x6(%eax)
  8025db:	eb 08                	jmp    8025e5 <alloc_block+0x184>
  8025dd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025e0:	a3 14 41 80 00       	mov    %eax,0x804114
  8025e5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025e8:	a3 10 41 80 00       	mov    %eax,0x804110
  8025ed:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025f0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025f7:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8025fc:	40                   	inc    %eax
  8025fd:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  802602:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802609:	e9 2f 02 00 00       	jmp    80283d <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  80260e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802611:	c1 e0 04             	shl    $0x4,%eax
  802614:	05 60 40 80 00       	add    $0x804060,%eax
  802619:	8b 00                	mov    (%eax),%eax
  80261b:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  80261e:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802622:	75 14                	jne    802638 <alloc_block+0x1d7>
  802624:	83 ec 04             	sub    $0x4,%esp
  802627:	68 63 36 80 00       	push   $0x803663
  80262c:	6a 62                	push   $0x62
  80262e:	68 4b 36 80 00       	push   $0x80364b
  802633:	e8 70 de ff ff       	call   8004a8 <_panic>
  802638:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80263b:	8b 40 02             	mov    0x2(%eax),%eax
  80263e:	85 c0                	test   %eax,%eax
  802640:	74 11                	je     802653 <alloc_block+0x1f2>
  802642:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802645:	8b 40 02             	mov    0x2(%eax),%eax
  802648:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80264b:	8b 52 06             	mov    0x6(%edx),%edx
  80264e:	89 50 06             	mov    %edx,0x6(%eax)
  802651:	eb 14                	jmp    802667 <alloc_block+0x206>
  802653:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802656:	8b 40 06             	mov    0x6(%eax),%eax
  802659:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80265c:	c1 e2 04             	shl    $0x4,%edx
  80265f:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802665:	89 02                	mov    %eax,(%edx)
  802667:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80266a:	8b 40 06             	mov    0x6(%eax),%eax
  80266d:	85 c0                	test   %eax,%eax
  80266f:	74 11                	je     802682 <alloc_block+0x221>
  802671:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802674:	8b 40 06             	mov    0x6(%eax),%eax
  802677:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80267a:	8b 52 02             	mov    0x2(%edx),%edx
  80267d:	89 50 02             	mov    %edx,0x2(%eax)
  802680:	eb 14                	jmp    802696 <alloc_block+0x235>
  802682:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802685:	8b 40 02             	mov    0x2(%eax),%eax
  802688:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80268b:	c1 e2 04             	shl    $0x4,%edx
  80268e:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802694:	89 02                	mov    %eax,(%edx)
  802696:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802699:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8026a0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026a3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026aa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ad:	c1 e0 04             	shl    $0x4,%eax
  8026b0:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026b5:	8b 00                	mov    (%eax),%eax
  8026b7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026ba:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026bd:	c1 e0 04             	shl    $0x4,%eax
  8026c0:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026c5:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8026c7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ca:	48                   	dec    %eax
  8026cb:	ba 01 00 00 00       	mov    $0x1,%edx
  8026d0:	88 c1                	mov    %al,%cl
  8026d2:	d3 e2                	shl    %cl,%edx
  8026d4:	89 d0                	mov    %edx,%eax
  8026d6:	89 c2                	mov    %eax,%edx
  8026d8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026db:	31 d0                	xor    %edx,%eax
  8026dd:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8026e0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8026e3:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8026e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026e9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026ec:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026ef:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8026f1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026f4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8026f8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026fb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  8026ff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802702:	8d 50 ff             	lea    -0x1(%eax),%edx
  802705:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802708:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80270a:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80270e:	75 14                	jne    802724 <alloc_block+0x2c3>
  802710:	83 ec 04             	sub    $0x4,%esp
  802713:	68 28 36 80 00       	push   $0x803628
  802718:	6a 69                	push   $0x69
  80271a:	68 4b 36 80 00       	push   $0x80364b
  80271f:	e8 84 dd ff ff       	call   8004a8 <_panic>
  802724:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802727:	48                   	dec    %eax
  802728:	c1 e0 04             	shl    $0x4,%eax
  80272b:	05 60 40 80 00       	add    $0x804060,%eax
  802730:	8b 10                	mov    (%eax),%edx
  802732:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802735:	89 50 02             	mov    %edx,0x2(%eax)
  802738:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80273b:	8b 40 02             	mov    0x2(%eax),%eax
  80273e:	85 c0                	test   %eax,%eax
  802740:	74 16                	je     802758 <alloc_block+0x2f7>
  802742:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802745:	48                   	dec    %eax
  802746:	c1 e0 04             	shl    $0x4,%eax
  802749:	05 60 40 80 00       	add    $0x804060,%eax
  80274e:	8b 00                	mov    (%eax),%eax
  802750:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802753:	89 50 06             	mov    %edx,0x6(%eax)
  802756:	eb 12                	jmp    80276a <alloc_block+0x309>
  802758:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80275b:	48                   	dec    %eax
  80275c:	c1 e0 04             	shl    $0x4,%eax
  80275f:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802765:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802768:	89 02                	mov    %eax,(%edx)
  80276a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80276d:	48                   	dec    %eax
  80276e:	c1 e0 04             	shl    $0x4,%eax
  802771:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802777:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80277a:	89 02                	mov    %eax,(%edx)
  80277c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80277f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802786:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802789:	48                   	dec    %eax
  80278a:	89 c2                	mov    %eax,%edx
  80278c:	c1 e2 04             	shl    $0x4,%edx
  80278f:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802795:	8b 12                	mov    (%edx),%edx
  802797:	42                   	inc    %edx
  802798:	c1 e0 04             	shl    $0x4,%eax
  80279b:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027a0:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8027a2:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8027a6:	75 14                	jne    8027bc <alloc_block+0x35b>
  8027a8:	83 ec 04             	sub    $0x4,%esp
  8027ab:	68 28 36 80 00       	push   $0x803628
  8027b0:	6a 6a                	push   $0x6a
  8027b2:	68 4b 36 80 00       	push   $0x80364b
  8027b7:	e8 ec dc ff ff       	call   8004a8 <_panic>
  8027bc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027bf:	48                   	dec    %eax
  8027c0:	c1 e0 04             	shl    $0x4,%eax
  8027c3:	05 60 40 80 00       	add    $0x804060,%eax
  8027c8:	8b 10                	mov    (%eax),%edx
  8027ca:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027cd:	89 50 02             	mov    %edx,0x2(%eax)
  8027d0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027d3:	8b 40 02             	mov    0x2(%eax),%eax
  8027d6:	85 c0                	test   %eax,%eax
  8027d8:	74 16                	je     8027f0 <alloc_block+0x38f>
  8027da:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027dd:	48                   	dec    %eax
  8027de:	c1 e0 04             	shl    $0x4,%eax
  8027e1:	05 60 40 80 00       	add    $0x804060,%eax
  8027e6:	8b 00                	mov    (%eax),%eax
  8027e8:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8027eb:	89 50 06             	mov    %edx,0x6(%eax)
  8027ee:	eb 12                	jmp    802802 <alloc_block+0x3a1>
  8027f0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027f3:	48                   	dec    %eax
  8027f4:	c1 e0 04             	shl    $0x4,%eax
  8027f7:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8027fd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802800:	89 02                	mov    %eax,(%edx)
  802802:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802805:	48                   	dec    %eax
  802806:	c1 e0 04             	shl    $0x4,%eax
  802809:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80280f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802812:	89 02                	mov    %eax,(%edx)
  802814:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802817:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80281e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802821:	48                   	dec    %eax
  802822:	89 c2                	mov    %eax,%edx
  802824:	c1 e2 04             	shl    $0x4,%edx
  802827:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80282d:	8b 12                	mov    (%edx),%edx
  80282f:	42                   	inc    %edx
  802830:	c1 e0 04             	shl    $0x4,%eax
  802833:	05 6c 40 80 00       	add    $0x80406c,%eax
  802838:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80283a:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80283d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802840:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802843:	0f 87 c5 fd ff ff    	ja     80260e <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802849:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80284c:	c1 e0 04             	shl    $0x4,%eax
  80284f:	05 60 40 80 00       	add    $0x804060,%eax
  802854:	8b 00                	mov    (%eax),%eax
  802856:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802859:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80285d:	75 14                	jne    802873 <alloc_block+0x412>
  80285f:	83 ec 04             	sub    $0x4,%esp
  802862:	68 63 36 80 00       	push   $0x803663
  802867:	6a 6e                	push   $0x6e
  802869:	68 4b 36 80 00       	push   $0x80364b
  80286e:	e8 35 dc ff ff       	call   8004a8 <_panic>
  802873:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802876:	8b 40 02             	mov    0x2(%eax),%eax
  802879:	85 c0                	test   %eax,%eax
  80287b:	74 11                	je     80288e <alloc_block+0x42d>
  80287d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802880:	8b 40 02             	mov    0x2(%eax),%eax
  802883:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802886:	8b 52 06             	mov    0x6(%edx),%edx
  802889:	89 50 06             	mov    %edx,0x6(%eax)
  80288c:	eb 14                	jmp    8028a2 <alloc_block+0x441>
  80288e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802891:	8b 40 06             	mov    0x6(%eax),%eax
  802894:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802897:	c1 e2 04             	shl    $0x4,%edx
  80289a:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8028a0:	89 02                	mov    %eax,(%edx)
  8028a2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028a5:	8b 40 06             	mov    0x6(%eax),%eax
  8028a8:	85 c0                	test   %eax,%eax
  8028aa:	74 11                	je     8028bd <alloc_block+0x45c>
  8028ac:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028af:	8b 40 06             	mov    0x6(%eax),%eax
  8028b2:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8028b5:	8b 52 02             	mov    0x2(%edx),%edx
  8028b8:	89 50 02             	mov    %edx,0x2(%eax)
  8028bb:	eb 14                	jmp    8028d1 <alloc_block+0x470>
  8028bd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028c0:	8b 40 02             	mov    0x2(%eax),%eax
  8028c3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028c6:	c1 e2 04             	shl    $0x4,%edx
  8028c9:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8028cf:	89 02                	mov    %eax,(%edx)
  8028d1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028d4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028db:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028de:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028e8:	c1 e0 04             	shl    $0x4,%eax
  8028eb:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028f0:	8b 00                	mov    (%eax),%eax
  8028f2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028f8:	c1 e0 04             	shl    $0x4,%eax
  8028fb:	05 6c 40 80 00       	add    $0x80406c,%eax
  802900:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802902:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802905:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802909:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80290c:	83 c0 0a             	add    $0xa,%eax
  80290f:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802912:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802915:	c9                   	leave  
  802916:	c3                   	ret    

00802917 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802917:	55                   	push   %ebp
  802918:	89 e5                	mov    %esp,%ebp
  80291a:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80291d:	8b 45 08             	mov    0x8(%ebp),%eax
  802920:	83 e8 0a             	sub    $0xa,%eax
  802923:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802926:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802929:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80292c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80292f:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802933:	e9 1a 01 00 00       	jmp    802a52 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802938:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80293b:	83 c0 0a             	add    $0xa,%eax
  80293e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802941:	ff 75 ec             	pushl  -0x14(%ebp)
  802944:	e8 e8 fa ff ff       	call   802431 <get_block_size>
  802949:	83 c4 04             	add    $0x4,%esp
  80294c:	33 45 f4             	xor    -0xc(%ebp),%eax
  80294f:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802952:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802955:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802958:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80295b:	8a 40 01             	mov    0x1(%eax),%al
  80295e:	3c 01                	cmp    $0x1,%al
  802960:	0f 85 f9 00 00 00    	jne    802a5f <free_block+0x148>
  802966:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802969:	8a 10                	mov    (%eax),%dl
  80296b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80296e:	8a 00                	mov    (%eax),%al
  802970:	38 c2                	cmp    %al,%dl
  802972:	0f 85 e7 00 00 00    	jne    802a5f <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802978:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80297b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80297e:	73 06                	jae    802986 <free_block+0x6f>
  802980:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802983:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802986:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80298a:	75 17                	jne    8029a3 <free_block+0x8c>
  80298c:	83 ec 04             	sub    $0x4,%esp
  80298f:	68 63 36 80 00       	push   $0x803663
  802994:	68 83 00 00 00       	push   $0x83
  802999:	68 4b 36 80 00       	push   $0x80364b
  80299e:	e8 05 db ff ff       	call   8004a8 <_panic>
  8029a3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029a6:	8b 40 02             	mov    0x2(%eax),%eax
  8029a9:	85 c0                	test   %eax,%eax
  8029ab:	74 11                	je     8029be <free_block+0xa7>
  8029ad:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029b0:	8b 40 02             	mov    0x2(%eax),%eax
  8029b3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8029b6:	8b 52 06             	mov    0x6(%edx),%edx
  8029b9:	89 50 06             	mov    %edx,0x6(%eax)
  8029bc:	eb 19                	jmp    8029d7 <free_block+0xc0>
  8029be:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029c1:	8a 00                	mov    (%eax),%al
  8029c3:	0f b6 d0             	movzbl %al,%edx
  8029c6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029c9:	8b 40 06             	mov    0x6(%eax),%eax
  8029cc:	c1 e2 04             	shl    $0x4,%edx
  8029cf:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8029d5:	89 02                	mov    %eax,(%edx)
  8029d7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029da:	8b 40 06             	mov    0x6(%eax),%eax
  8029dd:	85 c0                	test   %eax,%eax
  8029df:	74 11                	je     8029f2 <free_block+0xdb>
  8029e1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029e4:	8b 40 06             	mov    0x6(%eax),%eax
  8029e7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8029ea:	8b 52 02             	mov    0x2(%edx),%edx
  8029ed:	89 50 02             	mov    %edx,0x2(%eax)
  8029f0:	eb 19                	jmp    802a0b <free_block+0xf4>
  8029f2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029f5:	8a 00                	mov    (%eax),%al
  8029f7:	0f b6 d0             	movzbl %al,%edx
  8029fa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029fd:	8b 40 02             	mov    0x2(%eax),%eax
  802a00:	c1 e2 04             	shl    $0x4,%edx
  802a03:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802a09:	89 02                	mov    %eax,(%edx)
  802a0b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a0e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a15:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a18:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a1f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a22:	8a 00                	mov    (%eax),%al
  802a24:	0f b6 c0             	movzbl %al,%eax
  802a27:	89 c2                	mov    %eax,%edx
  802a29:	c1 e2 04             	shl    $0x4,%edx
  802a2c:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a32:	8b 12                	mov    (%edx),%edx
  802a34:	4a                   	dec    %edx
  802a35:	c1 e0 04             	shl    $0x4,%eax
  802a38:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a3d:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802a3f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a42:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802a45:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a48:	8a 00                	mov    (%eax),%al
  802a4a:	8d 50 01             	lea    0x1(%eax),%edx
  802a4d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a50:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802a52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a55:	8a 00                	mov    (%eax),%al
  802a57:	3c 0b                	cmp    $0xb,%al
  802a59:	0f 86 d9 fe ff ff    	jbe    802938 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802a5f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a62:	8a 00                	mov    (%eax),%al
  802a64:	3c 0b                	cmp    $0xb,%al
  802a66:	76 1c                	jbe    802a84 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802a68:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a6b:	83 c0 0a             	add    $0xa,%eax
  802a6e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802a71:	83 ec 0c             	sub    $0xc,%esp
  802a74:	ff 75 e0             	pushl  -0x20(%ebp)
  802a77:	e8 b9 ed ff ff       	call   801835 <delete_buddy_space>
  802a7c:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802a7f:	e9 af 00 00 00       	jmp    802b33 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802a84:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802a88:	75 17                	jne    802aa1 <free_block+0x18a>
  802a8a:	83 ec 04             	sub    $0x4,%esp
  802a8d:	68 28 36 80 00       	push   $0x803628
  802a92:	68 8d 00 00 00       	push   $0x8d
  802a97:	68 4b 36 80 00       	push   $0x80364b
  802a9c:	e8 07 da ff ff       	call   8004a8 <_panic>
  802aa1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aa4:	8a 00                	mov    (%eax),%al
  802aa6:	0f b6 c0             	movzbl %al,%eax
  802aa9:	c1 e0 04             	shl    $0x4,%eax
  802aac:	05 60 40 80 00       	add    $0x804060,%eax
  802ab1:	8b 10                	mov    (%eax),%edx
  802ab3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ab6:	89 50 02             	mov    %edx,0x2(%eax)
  802ab9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802abc:	8b 40 02             	mov    0x2(%eax),%eax
  802abf:	85 c0                	test   %eax,%eax
  802ac1:	74 1a                	je     802add <free_block+0x1c6>
  802ac3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac6:	8a 00                	mov    (%eax),%al
  802ac8:	0f b6 c0             	movzbl %al,%eax
  802acb:	c1 e0 04             	shl    $0x4,%eax
  802ace:	05 60 40 80 00       	add    $0x804060,%eax
  802ad3:	8b 00                	mov    (%eax),%eax
  802ad5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ad8:	89 50 06             	mov    %edx,0x6(%eax)
  802adb:	eb 16                	jmp    802af3 <free_block+0x1dc>
  802add:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ae0:	8a 00                	mov    (%eax),%al
  802ae2:	0f b6 c0             	movzbl %al,%eax
  802ae5:	c1 e0 04             	shl    $0x4,%eax
  802ae8:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802aee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802af1:	89 02                	mov    %eax,(%edx)
  802af3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802af6:	8a 00                	mov    (%eax),%al
  802af8:	0f b6 c0             	movzbl %al,%eax
  802afb:	c1 e0 04             	shl    $0x4,%eax
  802afe:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802b04:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b07:	89 02                	mov    %eax,(%edx)
  802b09:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b0c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b13:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b16:	8a 00                	mov    (%eax),%al
  802b18:	0f b6 c0             	movzbl %al,%eax
  802b1b:	89 c2                	mov    %eax,%edx
  802b1d:	c1 e2 04             	shl    $0x4,%edx
  802b20:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802b26:	8b 12                	mov    (%edx),%edx
  802b28:	42                   	inc    %edx
  802b29:	c1 e0 04             	shl    $0x4,%eax
  802b2c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b31:	89 10                	mov    %edx,(%eax)
}
  802b33:	90                   	nop
  802b34:	c9                   	leave  
  802b35:	c3                   	ret    

00802b36 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802b36:	55                   	push   %ebp
  802b37:	89 e5                	mov    %esp,%ebp
  802b39:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802b3c:	83 ec 04             	sub    $0x4,%esp
  802b3f:	68 84 36 80 00       	push   $0x803684
  802b44:	68 9c 00 00 00       	push   $0x9c
  802b49:	68 4b 36 80 00       	push   $0x80364b
  802b4e:	e8 55 d9 ff ff       	call   8004a8 <_panic>
  802b53:	90                   	nop

00802b54 <__udivdi3>:
  802b54:	55                   	push   %ebp
  802b55:	57                   	push   %edi
  802b56:	56                   	push   %esi
  802b57:	53                   	push   %ebx
  802b58:	83 ec 1c             	sub    $0x1c,%esp
  802b5b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802b5f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802b63:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802b67:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802b6b:	89 ca                	mov    %ecx,%edx
  802b6d:	89 f8                	mov    %edi,%eax
  802b6f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802b73:	85 f6                	test   %esi,%esi
  802b75:	75 2d                	jne    802ba4 <__udivdi3+0x50>
  802b77:	39 cf                	cmp    %ecx,%edi
  802b79:	77 65                	ja     802be0 <__udivdi3+0x8c>
  802b7b:	89 fd                	mov    %edi,%ebp
  802b7d:	85 ff                	test   %edi,%edi
  802b7f:	75 0b                	jne    802b8c <__udivdi3+0x38>
  802b81:	b8 01 00 00 00       	mov    $0x1,%eax
  802b86:	31 d2                	xor    %edx,%edx
  802b88:	f7 f7                	div    %edi
  802b8a:	89 c5                	mov    %eax,%ebp
  802b8c:	31 d2                	xor    %edx,%edx
  802b8e:	89 c8                	mov    %ecx,%eax
  802b90:	f7 f5                	div    %ebp
  802b92:	89 c1                	mov    %eax,%ecx
  802b94:	89 d8                	mov    %ebx,%eax
  802b96:	f7 f5                	div    %ebp
  802b98:	89 cf                	mov    %ecx,%edi
  802b9a:	89 fa                	mov    %edi,%edx
  802b9c:	83 c4 1c             	add    $0x1c,%esp
  802b9f:	5b                   	pop    %ebx
  802ba0:	5e                   	pop    %esi
  802ba1:	5f                   	pop    %edi
  802ba2:	5d                   	pop    %ebp
  802ba3:	c3                   	ret    
  802ba4:	39 ce                	cmp    %ecx,%esi
  802ba6:	77 28                	ja     802bd0 <__udivdi3+0x7c>
  802ba8:	0f bd fe             	bsr    %esi,%edi
  802bab:	83 f7 1f             	xor    $0x1f,%edi
  802bae:	75 40                	jne    802bf0 <__udivdi3+0x9c>
  802bb0:	39 ce                	cmp    %ecx,%esi
  802bb2:	72 0a                	jb     802bbe <__udivdi3+0x6a>
  802bb4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802bb8:	0f 87 9e 00 00 00    	ja     802c5c <__udivdi3+0x108>
  802bbe:	b8 01 00 00 00       	mov    $0x1,%eax
  802bc3:	89 fa                	mov    %edi,%edx
  802bc5:	83 c4 1c             	add    $0x1c,%esp
  802bc8:	5b                   	pop    %ebx
  802bc9:	5e                   	pop    %esi
  802bca:	5f                   	pop    %edi
  802bcb:	5d                   	pop    %ebp
  802bcc:	c3                   	ret    
  802bcd:	8d 76 00             	lea    0x0(%esi),%esi
  802bd0:	31 ff                	xor    %edi,%edi
  802bd2:	31 c0                	xor    %eax,%eax
  802bd4:	89 fa                	mov    %edi,%edx
  802bd6:	83 c4 1c             	add    $0x1c,%esp
  802bd9:	5b                   	pop    %ebx
  802bda:	5e                   	pop    %esi
  802bdb:	5f                   	pop    %edi
  802bdc:	5d                   	pop    %ebp
  802bdd:	c3                   	ret    
  802bde:	66 90                	xchg   %ax,%ax
  802be0:	89 d8                	mov    %ebx,%eax
  802be2:	f7 f7                	div    %edi
  802be4:	31 ff                	xor    %edi,%edi
  802be6:	89 fa                	mov    %edi,%edx
  802be8:	83 c4 1c             	add    $0x1c,%esp
  802beb:	5b                   	pop    %ebx
  802bec:	5e                   	pop    %esi
  802bed:	5f                   	pop    %edi
  802bee:	5d                   	pop    %ebp
  802bef:	c3                   	ret    
  802bf0:	bd 20 00 00 00       	mov    $0x20,%ebp
  802bf5:	89 eb                	mov    %ebp,%ebx
  802bf7:	29 fb                	sub    %edi,%ebx
  802bf9:	89 f9                	mov    %edi,%ecx
  802bfb:	d3 e6                	shl    %cl,%esi
  802bfd:	89 c5                	mov    %eax,%ebp
  802bff:	88 d9                	mov    %bl,%cl
  802c01:	d3 ed                	shr    %cl,%ebp
  802c03:	89 e9                	mov    %ebp,%ecx
  802c05:	09 f1                	or     %esi,%ecx
  802c07:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802c0b:	89 f9                	mov    %edi,%ecx
  802c0d:	d3 e0                	shl    %cl,%eax
  802c0f:	89 c5                	mov    %eax,%ebp
  802c11:	89 d6                	mov    %edx,%esi
  802c13:	88 d9                	mov    %bl,%cl
  802c15:	d3 ee                	shr    %cl,%esi
  802c17:	89 f9                	mov    %edi,%ecx
  802c19:	d3 e2                	shl    %cl,%edx
  802c1b:	8b 44 24 08          	mov    0x8(%esp),%eax
  802c1f:	88 d9                	mov    %bl,%cl
  802c21:	d3 e8                	shr    %cl,%eax
  802c23:	09 c2                	or     %eax,%edx
  802c25:	89 d0                	mov    %edx,%eax
  802c27:	89 f2                	mov    %esi,%edx
  802c29:	f7 74 24 0c          	divl   0xc(%esp)
  802c2d:	89 d6                	mov    %edx,%esi
  802c2f:	89 c3                	mov    %eax,%ebx
  802c31:	f7 e5                	mul    %ebp
  802c33:	39 d6                	cmp    %edx,%esi
  802c35:	72 19                	jb     802c50 <__udivdi3+0xfc>
  802c37:	74 0b                	je     802c44 <__udivdi3+0xf0>
  802c39:	89 d8                	mov    %ebx,%eax
  802c3b:	31 ff                	xor    %edi,%edi
  802c3d:	e9 58 ff ff ff       	jmp    802b9a <__udivdi3+0x46>
  802c42:	66 90                	xchg   %ax,%ax
  802c44:	8b 54 24 08          	mov    0x8(%esp),%edx
  802c48:	89 f9                	mov    %edi,%ecx
  802c4a:	d3 e2                	shl    %cl,%edx
  802c4c:	39 c2                	cmp    %eax,%edx
  802c4e:	73 e9                	jae    802c39 <__udivdi3+0xe5>
  802c50:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802c53:	31 ff                	xor    %edi,%edi
  802c55:	e9 40 ff ff ff       	jmp    802b9a <__udivdi3+0x46>
  802c5a:	66 90                	xchg   %ax,%ax
  802c5c:	31 c0                	xor    %eax,%eax
  802c5e:	e9 37 ff ff ff       	jmp    802b9a <__udivdi3+0x46>
  802c63:	90                   	nop

00802c64 <__umoddi3>:
  802c64:	55                   	push   %ebp
  802c65:	57                   	push   %edi
  802c66:	56                   	push   %esi
  802c67:	53                   	push   %ebx
  802c68:	83 ec 1c             	sub    $0x1c,%esp
  802c6b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802c6f:	8b 74 24 34          	mov    0x34(%esp),%esi
  802c73:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802c77:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802c7b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802c7f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802c83:	89 f3                	mov    %esi,%ebx
  802c85:	89 fa                	mov    %edi,%edx
  802c87:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802c8b:	89 34 24             	mov    %esi,(%esp)
  802c8e:	85 c0                	test   %eax,%eax
  802c90:	75 1a                	jne    802cac <__umoddi3+0x48>
  802c92:	39 f7                	cmp    %esi,%edi
  802c94:	0f 86 a2 00 00 00    	jbe    802d3c <__umoddi3+0xd8>
  802c9a:	89 c8                	mov    %ecx,%eax
  802c9c:	89 f2                	mov    %esi,%edx
  802c9e:	f7 f7                	div    %edi
  802ca0:	89 d0                	mov    %edx,%eax
  802ca2:	31 d2                	xor    %edx,%edx
  802ca4:	83 c4 1c             	add    $0x1c,%esp
  802ca7:	5b                   	pop    %ebx
  802ca8:	5e                   	pop    %esi
  802ca9:	5f                   	pop    %edi
  802caa:	5d                   	pop    %ebp
  802cab:	c3                   	ret    
  802cac:	39 f0                	cmp    %esi,%eax
  802cae:	0f 87 ac 00 00 00    	ja     802d60 <__umoddi3+0xfc>
  802cb4:	0f bd e8             	bsr    %eax,%ebp
  802cb7:	83 f5 1f             	xor    $0x1f,%ebp
  802cba:	0f 84 ac 00 00 00    	je     802d6c <__umoddi3+0x108>
  802cc0:	bf 20 00 00 00       	mov    $0x20,%edi
  802cc5:	29 ef                	sub    %ebp,%edi
  802cc7:	89 fe                	mov    %edi,%esi
  802cc9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802ccd:	89 e9                	mov    %ebp,%ecx
  802ccf:	d3 e0                	shl    %cl,%eax
  802cd1:	89 d7                	mov    %edx,%edi
  802cd3:	89 f1                	mov    %esi,%ecx
  802cd5:	d3 ef                	shr    %cl,%edi
  802cd7:	09 c7                	or     %eax,%edi
  802cd9:	89 e9                	mov    %ebp,%ecx
  802cdb:	d3 e2                	shl    %cl,%edx
  802cdd:	89 14 24             	mov    %edx,(%esp)
  802ce0:	89 d8                	mov    %ebx,%eax
  802ce2:	d3 e0                	shl    %cl,%eax
  802ce4:	89 c2                	mov    %eax,%edx
  802ce6:	8b 44 24 08          	mov    0x8(%esp),%eax
  802cea:	d3 e0                	shl    %cl,%eax
  802cec:	89 44 24 04          	mov    %eax,0x4(%esp)
  802cf0:	8b 44 24 08          	mov    0x8(%esp),%eax
  802cf4:	89 f1                	mov    %esi,%ecx
  802cf6:	d3 e8                	shr    %cl,%eax
  802cf8:	09 d0                	or     %edx,%eax
  802cfa:	d3 eb                	shr    %cl,%ebx
  802cfc:	89 da                	mov    %ebx,%edx
  802cfe:	f7 f7                	div    %edi
  802d00:	89 d3                	mov    %edx,%ebx
  802d02:	f7 24 24             	mull   (%esp)
  802d05:	89 c6                	mov    %eax,%esi
  802d07:	89 d1                	mov    %edx,%ecx
  802d09:	39 d3                	cmp    %edx,%ebx
  802d0b:	0f 82 87 00 00 00    	jb     802d98 <__umoddi3+0x134>
  802d11:	0f 84 91 00 00 00    	je     802da8 <__umoddi3+0x144>
  802d17:	8b 54 24 04          	mov    0x4(%esp),%edx
  802d1b:	29 f2                	sub    %esi,%edx
  802d1d:	19 cb                	sbb    %ecx,%ebx
  802d1f:	89 d8                	mov    %ebx,%eax
  802d21:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802d25:	d3 e0                	shl    %cl,%eax
  802d27:	89 e9                	mov    %ebp,%ecx
  802d29:	d3 ea                	shr    %cl,%edx
  802d2b:	09 d0                	or     %edx,%eax
  802d2d:	89 e9                	mov    %ebp,%ecx
  802d2f:	d3 eb                	shr    %cl,%ebx
  802d31:	89 da                	mov    %ebx,%edx
  802d33:	83 c4 1c             	add    $0x1c,%esp
  802d36:	5b                   	pop    %ebx
  802d37:	5e                   	pop    %esi
  802d38:	5f                   	pop    %edi
  802d39:	5d                   	pop    %ebp
  802d3a:	c3                   	ret    
  802d3b:	90                   	nop
  802d3c:	89 fd                	mov    %edi,%ebp
  802d3e:	85 ff                	test   %edi,%edi
  802d40:	75 0b                	jne    802d4d <__umoddi3+0xe9>
  802d42:	b8 01 00 00 00       	mov    $0x1,%eax
  802d47:	31 d2                	xor    %edx,%edx
  802d49:	f7 f7                	div    %edi
  802d4b:	89 c5                	mov    %eax,%ebp
  802d4d:	89 f0                	mov    %esi,%eax
  802d4f:	31 d2                	xor    %edx,%edx
  802d51:	f7 f5                	div    %ebp
  802d53:	89 c8                	mov    %ecx,%eax
  802d55:	f7 f5                	div    %ebp
  802d57:	89 d0                	mov    %edx,%eax
  802d59:	e9 44 ff ff ff       	jmp    802ca2 <__umoddi3+0x3e>
  802d5e:	66 90                	xchg   %ax,%ax
  802d60:	89 c8                	mov    %ecx,%eax
  802d62:	89 f2                	mov    %esi,%edx
  802d64:	83 c4 1c             	add    $0x1c,%esp
  802d67:	5b                   	pop    %ebx
  802d68:	5e                   	pop    %esi
  802d69:	5f                   	pop    %edi
  802d6a:	5d                   	pop    %ebp
  802d6b:	c3                   	ret    
  802d6c:	3b 04 24             	cmp    (%esp),%eax
  802d6f:	72 06                	jb     802d77 <__umoddi3+0x113>
  802d71:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802d75:	77 0f                	ja     802d86 <__umoddi3+0x122>
  802d77:	89 f2                	mov    %esi,%edx
  802d79:	29 f9                	sub    %edi,%ecx
  802d7b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802d7f:	89 14 24             	mov    %edx,(%esp)
  802d82:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802d86:	8b 44 24 04          	mov    0x4(%esp),%eax
  802d8a:	8b 14 24             	mov    (%esp),%edx
  802d8d:	83 c4 1c             	add    $0x1c,%esp
  802d90:	5b                   	pop    %ebx
  802d91:	5e                   	pop    %esi
  802d92:	5f                   	pop    %edi
  802d93:	5d                   	pop    %ebp
  802d94:	c3                   	ret    
  802d95:	8d 76 00             	lea    0x0(%esi),%esi
  802d98:	2b 04 24             	sub    (%esp),%eax
  802d9b:	19 fa                	sbb    %edi,%edx
  802d9d:	89 d1                	mov    %edx,%ecx
  802d9f:	89 c6                	mov    %eax,%esi
  802da1:	e9 71 ff ff ff       	jmp    802d17 <__umoddi3+0xb3>
  802da6:	66 90                	xchg   %ax,%ax
  802da8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802dac:	72 ea                	jb     802d98 <__umoddi3+0x134>
  802dae:	89 d9                	mov    %ebx,%ecx
  802db0:	e9 62 ff ff ff       	jmp    802d17 <__umoddi3+0xb3>
