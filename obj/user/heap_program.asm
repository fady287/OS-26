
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
  800066:	e8 2b 18 00 00       	call   801896 <malloc>
  80006b:	83 c4 10             	add    $0x10,%esp
  80006e:	89 45 cc             	mov    %eax,-0x34(%ebp)

		char *y = malloc(sizeof( char)*size) ;
  800071:	83 ec 0c             	sub    $0xc,%esp
  800074:	ff 75 d0             	pushl  -0x30(%ebp)
  800077:	e8 1a 18 00 00       	call   801896 <malloc>
  80007c:	83 c4 10             	add    $0x10,%esp
  80007f:	89 45 c8             	mov    %eax,-0x38(%ebp)


		int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  800082:	e8 e5 1f 00 00       	call   80206c <sys_pf_calculate_allocated_pages>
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
  8000ec:	e8 ef 19 00 00       	call   801ae0 <free>
  8000f1:	83 c4 10             	add    $0x10,%esp
		free(y);
  8000f4:	83 ec 0c             	sub    $0xc,%esp
  8000f7:	ff 75 c8             	pushl  -0x38(%ebp)
  8000fa:	e8 e1 19 00 00       	call   801ae0 <free>
  8000ff:	83 c4 10             	add    $0x10,%esp

		///		cprintf("%d\n",sys_pf_calculate_allocated_pages() - usedDiskPages);
		///assert((sys_pf_calculate_allocated_pages() - usedDiskPages) == 5 ); //4 pages + 1 table, that was not in WS

		int freePages = sys_calculate_free_frames();
  800102:	e8 1a 1f 00 00       	call   802021 <sys_calculate_free_frames>
  800107:	89 45 bc             	mov    %eax,-0x44(%ebp)
		x = malloc(sizeof(char)*size) ;
  80010a:	83 ec 0c             	sub    $0xc,%esp
  80010d:	ff 75 d0             	pushl  -0x30(%ebp)
  800110:	e8 81 17 00 00       	call   801896 <malloc>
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
  800152:	bb 3c 33 80 00       	mov    $0x80333c,%ebx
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
  80018c:	8b 98 84 05 00 00    	mov    0x584(%eax),%ebx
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
  8001c2:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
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
  8001dd:	68 40 32 80 00       	push   $0x803240
  8001e2:	6a 4c                	push   $0x4c
  8001e4:	68 a1 32 80 00       	push   $0x8032a1
  8001e9:	e8 d7 02 00 00       	call   8004c5 <_panic>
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
  8001fe:	e8 1e 1e 00 00       	call   802021 <sys_calculate_free_frames>
  800203:	29 c3                	sub    %eax,%ebx
  800205:	89 d8                	mov    %ebx,%eax
  800207:	83 f8 06             	cmp    $0x6,%eax
  80020a:	74 23                	je     80022f <_main+0x1f7>
  80020c:	8b 5d bc             	mov    -0x44(%ebp),%ebx
  80020f:	e8 0d 1e 00 00       	call   802021 <sys_calculate_free_frames>
  800214:	29 c3                	sub    %eax,%ebx
  800216:	89 d8                	mov    %ebx,%eax
  800218:	83 ec 0c             	sub    $0xc,%esp
  80021b:	6a 08                	push   $0x8
  80021d:	50                   	push   %eax
  80021e:	68 b8 32 80 00       	push   $0x8032b8
  800223:	6a 4f                	push   $0x4f
  800225:	68 a1 32 80 00       	push   $0x8032a1
  80022a:	e8 96 02 00 00       	call   8004c5 <_panic>
	}

	cprintf("Congratulations!! test HEAP_PROGRAM completed successfully.\n");
  80022f:	83 ec 0c             	sub    $0xc,%esp
  800232:	68 fc 32 80 00       	push   $0x8032fc
  800237:	e8 57 05 00 00       	call   800793 <cprintf>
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
  800254:	e8 90 1f 00 00       	call   8021e9 <sys_getenvindex>
  800259:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80025c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80025f:	89 d0                	mov    %edx,%eax
  800261:	c1 e0 03             	shl    $0x3,%eax
  800264:	01 d0                	add    %edx,%eax
  800266:	c1 e0 07             	shl    $0x7,%eax
  800269:	01 d0                	add    %edx,%eax
  80026b:	c1 e0 02             	shl    $0x2,%eax
  80026e:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800273:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800278:	a1 20 40 80 00       	mov    0x804020,%eax
  80027d:	8a 40 18             	mov    0x18(%eax),%al
  800280:	84 c0                	test   %al,%al
  800282:	74 0d                	je     800291 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800284:	a1 20 40 80 00       	mov    0x804020,%eax
  800289:	83 c0 18             	add    $0x18,%eax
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
  8002b9:	0f 84 d4 01 00 00    	je     800493 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8002bf:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8002c5:	bb d3 34 80 00       	mov    $0x8034d3,%ebx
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
  8002fd:	e8 e7 20 00 00       	call   8023e9 <sys_utilities>
  800302:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800305:	e8 67 1c 00 00       	call   801f71 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80030a:	83 ec 0c             	sub    $0xc,%esp
  80030d:	68 70 33 80 00       	push   $0x803370
  800312:	e8 7c 04 00 00       	call   800793 <cprintf>
  800317:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80031a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80031d:	85 c0                	test   %eax,%eax
  80031f:	74 58                	je     800379 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800321:	e8 e1 20 00 00       	call   802407 <sys_get_optimal_num_faults>
  800326:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800329:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80032f:	bb 37 35 80 00       	mov    $0x803537,%ebx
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
  80035c:	e8 88 20 00 00       	call   8023e9 <sys_utilities>
  800361:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800364:	83 ec 08             	sub    $0x8,%esp
  800367:	ff 75 dc             	pushl  -0x24(%ebp)
  80036a:	68 98 33 80 00       	push   $0x803398
  80036f:	e8 1f 04 00 00       	call   800793 <cprintf>
  800374:	83 c4 10             	add    $0x10,%esp
  800377:	eb 59                	jmp    8003d2 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800379:	a1 20 40 80 00       	mov    0x804020,%eax
  80037e:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800384:	a1 20 40 80 00       	mov    0x804020,%eax
  800389:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80038f:	83 ec 04             	sub    $0x4,%esp
  800392:	52                   	push   %edx
  800393:	50                   	push   %eax
  800394:	68 bc 33 80 00       	push   $0x8033bc
  800399:	e8 f5 03 00 00       	call   800793 <cprintf>
  80039e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003a1:	a1 20 40 80 00       	mov    0x804020,%eax
  8003a6:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8003ac:	a1 20 40 80 00       	mov    0x804020,%eax
  8003b1:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8003b7:	a1 20 40 80 00       	mov    0x804020,%eax
  8003bc:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8003c2:	51                   	push   %ecx
  8003c3:	52                   	push   %edx
  8003c4:	50                   	push   %eax
  8003c5:	68 e8 33 80 00       	push   $0x8033e8
  8003ca:	e8 c4 03 00 00       	call   800793 <cprintf>
  8003cf:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8003d2:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d7:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8003dd:	83 ec 08             	sub    $0x8,%esp
  8003e0:	50                   	push   %eax
  8003e1:	68 45 34 80 00       	push   $0x803445
  8003e6:	e8 a8 03 00 00       	call   800793 <cprintf>
  8003eb:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8003ee:	83 ec 0c             	sub    $0xc,%esp
  8003f1:	68 5e 34 80 00       	push   $0x80345e
  8003f6:	e8 98 03 00 00       	call   800793 <cprintf>
  8003fb:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8003fe:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800405:	eb 29                	jmp    800430 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800407:	a1 20 40 80 00       	mov    0x804020,%eax
  80040c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80040f:	81 c2 74 04 00 00    	add    $0x474,%edx
  800415:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800419:	83 ec 04             	sub    $0x4,%esp
  80041c:	50                   	push   %eax
  80041d:	ff 75 e4             	pushl  -0x1c(%ebp)
  800420:	68 7a 34 80 00       	push   $0x80347a
  800425:	e8 69 03 00 00       	call   800793 <cprintf>
  80042a:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80042d:	ff 45 e4             	incl   -0x1c(%ebp)
  800430:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800434:	7e d1                	jle    800407 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800436:	83 ec 0c             	sub    $0xc,%esp
  800439:	68 89 34 80 00       	push   $0x803489
  80043e:	e8 50 03 00 00       	call   800793 <cprintf>
  800443:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800446:	a1 20 40 80 00       	mov    0x804020,%eax
  80044b:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800451:	83 ec 08             	sub    $0x8,%esp
  800454:	50                   	push   %eax
  800455:	68 90 34 80 00       	push   $0x803490
  80045a:	e8 34 03 00 00       	call   800793 <cprintf>
  80045f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800462:	a1 20 40 80 00       	mov    0x804020,%eax
  800467:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  80046d:	83 ec 08             	sub    $0x8,%esp
  800470:	50                   	push   %eax
  800471:	68 b0 34 80 00       	push   $0x8034b0
  800476:	e8 18 03 00 00       	call   800793 <cprintf>
  80047b:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80047e:	83 ec 0c             	sub    $0xc,%esp
  800481:	68 70 33 80 00       	push   $0x803370
  800486:	e8 08 03 00 00       	call   800793 <cprintf>
  80048b:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80048e:	e8 f8 1a 00 00       	call   801f8b <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800493:	e8 1f 00 00 00       	call   8004b7 <exit>
}
  800498:	90                   	nop
  800499:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80049c:	5b                   	pop    %ebx
  80049d:	5e                   	pop    %esi
  80049e:	5f                   	pop    %edi
  80049f:	5d                   	pop    %ebp
  8004a0:	c3                   	ret    

008004a1 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004a1:	55                   	push   %ebp
  8004a2:	89 e5                	mov    %esp,%ebp
  8004a4:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004a7:	83 ec 0c             	sub    $0xc,%esp
  8004aa:	6a 00                	push   $0x0
  8004ac:	e8 04 1d 00 00       	call   8021b5 <sys_destroy_env>
  8004b1:	83 c4 10             	add    $0x10,%esp
}
  8004b4:	90                   	nop
  8004b5:	c9                   	leave  
  8004b6:	c3                   	ret    

008004b7 <exit>:

void
exit(void)
{
  8004b7:	55                   	push   %ebp
  8004b8:	89 e5                	mov    %esp,%ebp
  8004ba:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004bd:	e8 59 1d 00 00       	call   80221b <sys_exit_env>
}
  8004c2:	90                   	nop
  8004c3:	c9                   	leave  
  8004c4:	c3                   	ret    

008004c5 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8004c5:	55                   	push   %ebp
  8004c6:	89 e5                	mov    %esp,%ebp
  8004c8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8004cb:	8d 45 10             	lea    0x10(%ebp),%eax
  8004ce:	83 c0 04             	add    $0x4,%eax
  8004d1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8004d4:	a1 28 41 80 00       	mov    0x804128,%eax
  8004d9:	85 c0                	test   %eax,%eax
  8004db:	74 16                	je     8004f3 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8004dd:	a1 28 41 80 00       	mov    0x804128,%eax
  8004e2:	83 ec 08             	sub    $0x8,%esp
  8004e5:	50                   	push   %eax
  8004e6:	68 9c 35 80 00       	push   $0x80359c
  8004eb:	e8 a3 02 00 00       	call   800793 <cprintf>
  8004f0:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8004f3:	a1 04 40 80 00       	mov    0x804004,%eax
  8004f8:	83 ec 0c             	sub    $0xc,%esp
  8004fb:	ff 75 0c             	pushl  0xc(%ebp)
  8004fe:	ff 75 08             	pushl  0x8(%ebp)
  800501:	50                   	push   %eax
  800502:	68 a4 35 80 00       	push   $0x8035a4
  800507:	6a 74                	push   $0x74
  800509:	e8 b2 02 00 00       	call   8007c0 <cprintf_colored>
  80050e:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800511:	8b 45 10             	mov    0x10(%ebp),%eax
  800514:	83 ec 08             	sub    $0x8,%esp
  800517:	ff 75 f4             	pushl  -0xc(%ebp)
  80051a:	50                   	push   %eax
  80051b:	e8 04 02 00 00       	call   800724 <vcprintf>
  800520:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800523:	83 ec 08             	sub    $0x8,%esp
  800526:	6a 00                	push   $0x0
  800528:	68 cc 35 80 00       	push   $0x8035cc
  80052d:	e8 f2 01 00 00       	call   800724 <vcprintf>
  800532:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800535:	e8 7d ff ff ff       	call   8004b7 <exit>

	// should not return here
	while (1) ;
  80053a:	eb fe                	jmp    80053a <_panic+0x75>

0080053c <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80053c:	55                   	push   %ebp
  80053d:	89 e5                	mov    %esp,%ebp
  80053f:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800542:	a1 20 40 80 00       	mov    0x804020,%eax
  800547:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80054d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800550:	39 c2                	cmp    %eax,%edx
  800552:	74 14                	je     800568 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800554:	83 ec 04             	sub    $0x4,%esp
  800557:	68 d0 35 80 00       	push   $0x8035d0
  80055c:	6a 26                	push   $0x26
  80055e:	68 1c 36 80 00       	push   $0x80361c
  800563:	e8 5d ff ff ff       	call   8004c5 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800568:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80056f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800576:	e9 c5 00 00 00       	jmp    800640 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80057b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80057e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800585:	8b 45 08             	mov    0x8(%ebp),%eax
  800588:	01 d0                	add    %edx,%eax
  80058a:	8b 00                	mov    (%eax),%eax
  80058c:	85 c0                	test   %eax,%eax
  80058e:	75 08                	jne    800598 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800590:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800593:	e9 a5 00 00 00       	jmp    80063d <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800598:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80059f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005a6:	eb 69                	jmp    800611 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8005a8:	a1 20 40 80 00       	mov    0x804020,%eax
  8005ad:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8005b3:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005b6:	89 d0                	mov    %edx,%eax
  8005b8:	01 c0                	add    %eax,%eax
  8005ba:	01 d0                	add    %edx,%eax
  8005bc:	c1 e0 03             	shl    $0x3,%eax
  8005bf:	01 c8                	add    %ecx,%eax
  8005c1:	8a 40 04             	mov    0x4(%eax),%al
  8005c4:	84 c0                	test   %al,%al
  8005c6:	75 46                	jne    80060e <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8005c8:	a1 20 40 80 00       	mov    0x804020,%eax
  8005cd:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8005d3:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005d6:	89 d0                	mov    %edx,%eax
  8005d8:	01 c0                	add    %eax,%eax
  8005da:	01 d0                	add    %edx,%eax
  8005dc:	c1 e0 03             	shl    $0x3,%eax
  8005df:	01 c8                	add    %ecx,%eax
  8005e1:	8b 00                	mov    (%eax),%eax
  8005e3:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8005e6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005e9:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8005ee:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8005f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005f3:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fd:	01 c8                	add    %ecx,%eax
  8005ff:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800601:	39 c2                	cmp    %eax,%edx
  800603:	75 09                	jne    80060e <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800605:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80060c:	eb 15                	jmp    800623 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80060e:	ff 45 e8             	incl   -0x18(%ebp)
  800611:	a1 20 40 80 00       	mov    0x804020,%eax
  800616:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80061c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80061f:	39 c2                	cmp    %eax,%edx
  800621:	77 85                	ja     8005a8 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800623:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800627:	75 14                	jne    80063d <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800629:	83 ec 04             	sub    $0x4,%esp
  80062c:	68 28 36 80 00       	push   $0x803628
  800631:	6a 3a                	push   $0x3a
  800633:	68 1c 36 80 00       	push   $0x80361c
  800638:	e8 88 fe ff ff       	call   8004c5 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80063d:	ff 45 f0             	incl   -0x10(%ebp)
  800640:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800643:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800646:	0f 8c 2f ff ff ff    	jl     80057b <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80064c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800653:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80065a:	eb 26                	jmp    800682 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80065c:	a1 20 40 80 00       	mov    0x804020,%eax
  800661:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800667:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80066a:	89 d0                	mov    %edx,%eax
  80066c:	01 c0                	add    %eax,%eax
  80066e:	01 d0                	add    %edx,%eax
  800670:	c1 e0 03             	shl    $0x3,%eax
  800673:	01 c8                	add    %ecx,%eax
  800675:	8a 40 04             	mov    0x4(%eax),%al
  800678:	3c 01                	cmp    $0x1,%al
  80067a:	75 03                	jne    80067f <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80067c:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80067f:	ff 45 e0             	incl   -0x20(%ebp)
  800682:	a1 20 40 80 00       	mov    0x804020,%eax
  800687:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80068d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800690:	39 c2                	cmp    %eax,%edx
  800692:	77 c8                	ja     80065c <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800694:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800697:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80069a:	74 14                	je     8006b0 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80069c:	83 ec 04             	sub    $0x4,%esp
  80069f:	68 7c 36 80 00       	push   $0x80367c
  8006a4:	6a 44                	push   $0x44
  8006a6:	68 1c 36 80 00       	push   $0x80361c
  8006ab:	e8 15 fe ff ff       	call   8004c5 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8006b0:	90                   	nop
  8006b1:	c9                   	leave  
  8006b2:	c3                   	ret    

008006b3 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8006b3:	55                   	push   %ebp
  8006b4:	89 e5                	mov    %esp,%ebp
  8006b6:	53                   	push   %ebx
  8006b7:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8006ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006bd:	8b 00                	mov    (%eax),%eax
  8006bf:	8d 48 01             	lea    0x1(%eax),%ecx
  8006c2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006c5:	89 0a                	mov    %ecx,(%edx)
  8006c7:	8b 55 08             	mov    0x8(%ebp),%edx
  8006ca:	88 d1                	mov    %dl,%cl
  8006cc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006cf:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8006d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006d6:	8b 00                	mov    (%eax),%eax
  8006d8:	3d ff 00 00 00       	cmp    $0xff,%eax
  8006dd:	75 30                	jne    80070f <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8006df:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  8006e5:	a0 40 40 80 00       	mov    0x804040,%al
  8006ea:	0f b6 c0             	movzbl %al,%eax
  8006ed:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8006f0:	8b 09                	mov    (%ecx),%ecx
  8006f2:	89 cb                	mov    %ecx,%ebx
  8006f4:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8006f7:	83 c1 08             	add    $0x8,%ecx
  8006fa:	52                   	push   %edx
  8006fb:	50                   	push   %eax
  8006fc:	53                   	push   %ebx
  8006fd:	51                   	push   %ecx
  8006fe:	e8 2a 18 00 00       	call   801f2d <sys_cputs>
  800703:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800706:	8b 45 0c             	mov    0xc(%ebp),%eax
  800709:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80070f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800712:	8b 40 04             	mov    0x4(%eax),%eax
  800715:	8d 50 01             	lea    0x1(%eax),%edx
  800718:	8b 45 0c             	mov    0xc(%ebp),%eax
  80071b:	89 50 04             	mov    %edx,0x4(%eax)
}
  80071e:	90                   	nop
  80071f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800722:	c9                   	leave  
  800723:	c3                   	ret    

00800724 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800724:	55                   	push   %ebp
  800725:	89 e5                	mov    %esp,%ebp
  800727:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80072d:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800734:	00 00 00 
	b.cnt = 0;
  800737:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80073e:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800741:	ff 75 0c             	pushl  0xc(%ebp)
  800744:	ff 75 08             	pushl  0x8(%ebp)
  800747:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80074d:	50                   	push   %eax
  80074e:	68 b3 06 80 00       	push   $0x8006b3
  800753:	e8 5a 02 00 00       	call   8009b2 <vprintfmt>
  800758:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80075b:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800761:	a0 40 40 80 00       	mov    0x804040,%al
  800766:	0f b6 c0             	movzbl %al,%eax
  800769:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80076f:	52                   	push   %edx
  800770:	50                   	push   %eax
  800771:	51                   	push   %ecx
  800772:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800778:	83 c0 08             	add    $0x8,%eax
  80077b:	50                   	push   %eax
  80077c:	e8 ac 17 00 00       	call   801f2d <sys_cputs>
  800781:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800784:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  80078b:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800791:	c9                   	leave  
  800792:	c3                   	ret    

00800793 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800793:	55                   	push   %ebp
  800794:	89 e5                	mov    %esp,%ebp
  800796:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800799:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8007a0:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007a3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a9:	83 ec 08             	sub    $0x8,%esp
  8007ac:	ff 75 f4             	pushl  -0xc(%ebp)
  8007af:	50                   	push   %eax
  8007b0:	e8 6f ff ff ff       	call   800724 <vcprintf>
  8007b5:	83 c4 10             	add    $0x10,%esp
  8007b8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8007bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007be:	c9                   	leave  
  8007bf:	c3                   	ret    

008007c0 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8007c0:	55                   	push   %ebp
  8007c1:	89 e5                	mov    %esp,%ebp
  8007c3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007c6:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8007cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d0:	c1 e0 08             	shl    $0x8,%eax
  8007d3:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  8007d8:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007db:	83 c0 04             	add    $0x4,%eax
  8007de:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007e4:	83 ec 08             	sub    $0x8,%esp
  8007e7:	ff 75 f4             	pushl  -0xc(%ebp)
  8007ea:	50                   	push   %eax
  8007eb:	e8 34 ff ff ff       	call   800724 <vcprintf>
  8007f0:	83 c4 10             	add    $0x10,%esp
  8007f3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8007f6:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  8007fd:	07 00 00 

	return cnt;
  800800:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800803:	c9                   	leave  
  800804:	c3                   	ret    

00800805 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800805:	55                   	push   %ebp
  800806:	89 e5                	mov    %esp,%ebp
  800808:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80080b:	e8 61 17 00 00       	call   801f71 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800810:	8d 45 0c             	lea    0xc(%ebp),%eax
  800813:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800816:	8b 45 08             	mov    0x8(%ebp),%eax
  800819:	83 ec 08             	sub    $0x8,%esp
  80081c:	ff 75 f4             	pushl  -0xc(%ebp)
  80081f:	50                   	push   %eax
  800820:	e8 ff fe ff ff       	call   800724 <vcprintf>
  800825:	83 c4 10             	add    $0x10,%esp
  800828:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80082b:	e8 5b 17 00 00       	call   801f8b <sys_unlock_cons>
	return cnt;
  800830:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800833:	c9                   	leave  
  800834:	c3                   	ret    

00800835 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800835:	55                   	push   %ebp
  800836:	89 e5                	mov    %esp,%ebp
  800838:	53                   	push   %ebx
  800839:	83 ec 14             	sub    $0x14,%esp
  80083c:	8b 45 10             	mov    0x10(%ebp),%eax
  80083f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800842:	8b 45 14             	mov    0x14(%ebp),%eax
  800845:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800848:	8b 45 18             	mov    0x18(%ebp),%eax
  80084b:	ba 00 00 00 00       	mov    $0x0,%edx
  800850:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800853:	77 55                	ja     8008aa <printnum+0x75>
  800855:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800858:	72 05                	jb     80085f <printnum+0x2a>
  80085a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80085d:	77 4b                	ja     8008aa <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80085f:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800862:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800865:	8b 45 18             	mov    0x18(%ebp),%eax
  800868:	ba 00 00 00 00       	mov    $0x0,%edx
  80086d:	52                   	push   %edx
  80086e:	50                   	push   %eax
  80086f:	ff 75 f4             	pushl  -0xc(%ebp)
  800872:	ff 75 f0             	pushl  -0x10(%ebp)
  800875:	e8 52 27 00 00       	call   802fcc <__udivdi3>
  80087a:	83 c4 10             	add    $0x10,%esp
  80087d:	83 ec 04             	sub    $0x4,%esp
  800880:	ff 75 20             	pushl  0x20(%ebp)
  800883:	53                   	push   %ebx
  800884:	ff 75 18             	pushl  0x18(%ebp)
  800887:	52                   	push   %edx
  800888:	50                   	push   %eax
  800889:	ff 75 0c             	pushl  0xc(%ebp)
  80088c:	ff 75 08             	pushl  0x8(%ebp)
  80088f:	e8 a1 ff ff ff       	call   800835 <printnum>
  800894:	83 c4 20             	add    $0x20,%esp
  800897:	eb 1a                	jmp    8008b3 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800899:	83 ec 08             	sub    $0x8,%esp
  80089c:	ff 75 0c             	pushl  0xc(%ebp)
  80089f:	ff 75 20             	pushl  0x20(%ebp)
  8008a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a5:	ff d0                	call   *%eax
  8008a7:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8008aa:	ff 4d 1c             	decl   0x1c(%ebp)
  8008ad:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8008b1:	7f e6                	jg     800899 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8008b3:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8008b6:	bb 00 00 00 00       	mov    $0x0,%ebx
  8008bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008be:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008c1:	53                   	push   %ebx
  8008c2:	51                   	push   %ecx
  8008c3:	52                   	push   %edx
  8008c4:	50                   	push   %eax
  8008c5:	e8 12 28 00 00       	call   8030dc <__umoddi3>
  8008ca:	83 c4 10             	add    $0x10,%esp
  8008cd:	05 f4 38 80 00       	add    $0x8038f4,%eax
  8008d2:	8a 00                	mov    (%eax),%al
  8008d4:	0f be c0             	movsbl %al,%eax
  8008d7:	83 ec 08             	sub    $0x8,%esp
  8008da:	ff 75 0c             	pushl  0xc(%ebp)
  8008dd:	50                   	push   %eax
  8008de:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e1:	ff d0                	call   *%eax
  8008e3:	83 c4 10             	add    $0x10,%esp
}
  8008e6:	90                   	nop
  8008e7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8008ea:	c9                   	leave  
  8008eb:	c3                   	ret    

008008ec <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8008ec:	55                   	push   %ebp
  8008ed:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8008ef:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8008f3:	7e 1c                	jle    800911 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8008f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f8:	8b 00                	mov    (%eax),%eax
  8008fa:	8d 50 08             	lea    0x8(%eax),%edx
  8008fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800900:	89 10                	mov    %edx,(%eax)
  800902:	8b 45 08             	mov    0x8(%ebp),%eax
  800905:	8b 00                	mov    (%eax),%eax
  800907:	83 e8 08             	sub    $0x8,%eax
  80090a:	8b 50 04             	mov    0x4(%eax),%edx
  80090d:	8b 00                	mov    (%eax),%eax
  80090f:	eb 40                	jmp    800951 <getuint+0x65>
	else if (lflag)
  800911:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800915:	74 1e                	je     800935 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800917:	8b 45 08             	mov    0x8(%ebp),%eax
  80091a:	8b 00                	mov    (%eax),%eax
  80091c:	8d 50 04             	lea    0x4(%eax),%edx
  80091f:	8b 45 08             	mov    0x8(%ebp),%eax
  800922:	89 10                	mov    %edx,(%eax)
  800924:	8b 45 08             	mov    0x8(%ebp),%eax
  800927:	8b 00                	mov    (%eax),%eax
  800929:	83 e8 04             	sub    $0x4,%eax
  80092c:	8b 00                	mov    (%eax),%eax
  80092e:	ba 00 00 00 00       	mov    $0x0,%edx
  800933:	eb 1c                	jmp    800951 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800935:	8b 45 08             	mov    0x8(%ebp),%eax
  800938:	8b 00                	mov    (%eax),%eax
  80093a:	8d 50 04             	lea    0x4(%eax),%edx
  80093d:	8b 45 08             	mov    0x8(%ebp),%eax
  800940:	89 10                	mov    %edx,(%eax)
  800942:	8b 45 08             	mov    0x8(%ebp),%eax
  800945:	8b 00                	mov    (%eax),%eax
  800947:	83 e8 04             	sub    $0x4,%eax
  80094a:	8b 00                	mov    (%eax),%eax
  80094c:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800951:	5d                   	pop    %ebp
  800952:	c3                   	ret    

00800953 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800953:	55                   	push   %ebp
  800954:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800956:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80095a:	7e 1c                	jle    800978 <getint+0x25>
		return va_arg(*ap, long long);
  80095c:	8b 45 08             	mov    0x8(%ebp),%eax
  80095f:	8b 00                	mov    (%eax),%eax
  800961:	8d 50 08             	lea    0x8(%eax),%edx
  800964:	8b 45 08             	mov    0x8(%ebp),%eax
  800967:	89 10                	mov    %edx,(%eax)
  800969:	8b 45 08             	mov    0x8(%ebp),%eax
  80096c:	8b 00                	mov    (%eax),%eax
  80096e:	83 e8 08             	sub    $0x8,%eax
  800971:	8b 50 04             	mov    0x4(%eax),%edx
  800974:	8b 00                	mov    (%eax),%eax
  800976:	eb 38                	jmp    8009b0 <getint+0x5d>
	else if (lflag)
  800978:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80097c:	74 1a                	je     800998 <getint+0x45>
		return va_arg(*ap, long);
  80097e:	8b 45 08             	mov    0x8(%ebp),%eax
  800981:	8b 00                	mov    (%eax),%eax
  800983:	8d 50 04             	lea    0x4(%eax),%edx
  800986:	8b 45 08             	mov    0x8(%ebp),%eax
  800989:	89 10                	mov    %edx,(%eax)
  80098b:	8b 45 08             	mov    0x8(%ebp),%eax
  80098e:	8b 00                	mov    (%eax),%eax
  800990:	83 e8 04             	sub    $0x4,%eax
  800993:	8b 00                	mov    (%eax),%eax
  800995:	99                   	cltd   
  800996:	eb 18                	jmp    8009b0 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800998:	8b 45 08             	mov    0x8(%ebp),%eax
  80099b:	8b 00                	mov    (%eax),%eax
  80099d:	8d 50 04             	lea    0x4(%eax),%edx
  8009a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a3:	89 10                	mov    %edx,(%eax)
  8009a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a8:	8b 00                	mov    (%eax),%eax
  8009aa:	83 e8 04             	sub    $0x4,%eax
  8009ad:	8b 00                	mov    (%eax),%eax
  8009af:	99                   	cltd   
}
  8009b0:	5d                   	pop    %ebp
  8009b1:	c3                   	ret    

008009b2 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8009b2:	55                   	push   %ebp
  8009b3:	89 e5                	mov    %esp,%ebp
  8009b5:	56                   	push   %esi
  8009b6:	53                   	push   %ebx
  8009b7:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009ba:	eb 17                	jmp    8009d3 <vprintfmt+0x21>
			if (ch == '\0')
  8009bc:	85 db                	test   %ebx,%ebx
  8009be:	0f 84 c1 03 00 00    	je     800d85 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8009c4:	83 ec 08             	sub    $0x8,%esp
  8009c7:	ff 75 0c             	pushl  0xc(%ebp)
  8009ca:	53                   	push   %ebx
  8009cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ce:	ff d0                	call   *%eax
  8009d0:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009d3:	8b 45 10             	mov    0x10(%ebp),%eax
  8009d6:	8d 50 01             	lea    0x1(%eax),%edx
  8009d9:	89 55 10             	mov    %edx,0x10(%ebp)
  8009dc:	8a 00                	mov    (%eax),%al
  8009de:	0f b6 d8             	movzbl %al,%ebx
  8009e1:	83 fb 25             	cmp    $0x25,%ebx
  8009e4:	75 d6                	jne    8009bc <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8009e6:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8009ea:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8009f1:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8009f8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8009ff:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a06:	8b 45 10             	mov    0x10(%ebp),%eax
  800a09:	8d 50 01             	lea    0x1(%eax),%edx
  800a0c:	89 55 10             	mov    %edx,0x10(%ebp)
  800a0f:	8a 00                	mov    (%eax),%al
  800a11:	0f b6 d8             	movzbl %al,%ebx
  800a14:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a17:	83 f8 5b             	cmp    $0x5b,%eax
  800a1a:	0f 87 3d 03 00 00    	ja     800d5d <vprintfmt+0x3ab>
  800a20:	8b 04 85 18 39 80 00 	mov    0x803918(,%eax,4),%eax
  800a27:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a29:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a2d:	eb d7                	jmp    800a06 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a2f:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a33:	eb d1                	jmp    800a06 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a35:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a3c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a3f:	89 d0                	mov    %edx,%eax
  800a41:	c1 e0 02             	shl    $0x2,%eax
  800a44:	01 d0                	add    %edx,%eax
  800a46:	01 c0                	add    %eax,%eax
  800a48:	01 d8                	add    %ebx,%eax
  800a4a:	83 e8 30             	sub    $0x30,%eax
  800a4d:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a50:	8b 45 10             	mov    0x10(%ebp),%eax
  800a53:	8a 00                	mov    (%eax),%al
  800a55:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a58:	83 fb 2f             	cmp    $0x2f,%ebx
  800a5b:	7e 3e                	jle    800a9b <vprintfmt+0xe9>
  800a5d:	83 fb 39             	cmp    $0x39,%ebx
  800a60:	7f 39                	jg     800a9b <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a62:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800a65:	eb d5                	jmp    800a3c <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800a67:	8b 45 14             	mov    0x14(%ebp),%eax
  800a6a:	83 c0 04             	add    $0x4,%eax
  800a6d:	89 45 14             	mov    %eax,0x14(%ebp)
  800a70:	8b 45 14             	mov    0x14(%ebp),%eax
  800a73:	83 e8 04             	sub    $0x4,%eax
  800a76:	8b 00                	mov    (%eax),%eax
  800a78:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800a7b:	eb 1f                	jmp    800a9c <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800a7d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a81:	79 83                	jns    800a06 <vprintfmt+0x54>
				width = 0;
  800a83:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800a8a:	e9 77 ff ff ff       	jmp    800a06 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800a8f:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800a96:	e9 6b ff ff ff       	jmp    800a06 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800a9b:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800a9c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aa0:	0f 89 60 ff ff ff    	jns    800a06 <vprintfmt+0x54>
				width = precision, precision = -1;
  800aa6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800aa9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800aac:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800ab3:	e9 4e ff ff ff       	jmp    800a06 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800ab8:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800abb:	e9 46 ff ff ff       	jmp    800a06 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800ac0:	8b 45 14             	mov    0x14(%ebp),%eax
  800ac3:	83 c0 04             	add    $0x4,%eax
  800ac6:	89 45 14             	mov    %eax,0x14(%ebp)
  800ac9:	8b 45 14             	mov    0x14(%ebp),%eax
  800acc:	83 e8 04             	sub    $0x4,%eax
  800acf:	8b 00                	mov    (%eax),%eax
  800ad1:	83 ec 08             	sub    $0x8,%esp
  800ad4:	ff 75 0c             	pushl  0xc(%ebp)
  800ad7:	50                   	push   %eax
  800ad8:	8b 45 08             	mov    0x8(%ebp),%eax
  800adb:	ff d0                	call   *%eax
  800add:	83 c4 10             	add    $0x10,%esp
			break;
  800ae0:	e9 9b 02 00 00       	jmp    800d80 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800ae5:	8b 45 14             	mov    0x14(%ebp),%eax
  800ae8:	83 c0 04             	add    $0x4,%eax
  800aeb:	89 45 14             	mov    %eax,0x14(%ebp)
  800aee:	8b 45 14             	mov    0x14(%ebp),%eax
  800af1:	83 e8 04             	sub    $0x4,%eax
  800af4:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800af6:	85 db                	test   %ebx,%ebx
  800af8:	79 02                	jns    800afc <vprintfmt+0x14a>
				err = -err;
  800afa:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800afc:	83 fb 64             	cmp    $0x64,%ebx
  800aff:	7f 0b                	jg     800b0c <vprintfmt+0x15a>
  800b01:	8b 34 9d 60 37 80 00 	mov    0x803760(,%ebx,4),%esi
  800b08:	85 f6                	test   %esi,%esi
  800b0a:	75 19                	jne    800b25 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b0c:	53                   	push   %ebx
  800b0d:	68 05 39 80 00       	push   $0x803905
  800b12:	ff 75 0c             	pushl  0xc(%ebp)
  800b15:	ff 75 08             	pushl  0x8(%ebp)
  800b18:	e8 70 02 00 00       	call   800d8d <printfmt>
  800b1d:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b20:	e9 5b 02 00 00       	jmp    800d80 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b25:	56                   	push   %esi
  800b26:	68 0e 39 80 00       	push   $0x80390e
  800b2b:	ff 75 0c             	pushl  0xc(%ebp)
  800b2e:	ff 75 08             	pushl  0x8(%ebp)
  800b31:	e8 57 02 00 00       	call   800d8d <printfmt>
  800b36:	83 c4 10             	add    $0x10,%esp
			break;
  800b39:	e9 42 02 00 00       	jmp    800d80 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b3e:	8b 45 14             	mov    0x14(%ebp),%eax
  800b41:	83 c0 04             	add    $0x4,%eax
  800b44:	89 45 14             	mov    %eax,0x14(%ebp)
  800b47:	8b 45 14             	mov    0x14(%ebp),%eax
  800b4a:	83 e8 04             	sub    $0x4,%eax
  800b4d:	8b 30                	mov    (%eax),%esi
  800b4f:	85 f6                	test   %esi,%esi
  800b51:	75 05                	jne    800b58 <vprintfmt+0x1a6>
				p = "(null)";
  800b53:	be 11 39 80 00       	mov    $0x803911,%esi
			if (width > 0 && padc != '-')
  800b58:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b5c:	7e 6d                	jle    800bcb <vprintfmt+0x219>
  800b5e:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800b62:	74 67                	je     800bcb <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800b64:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b67:	83 ec 08             	sub    $0x8,%esp
  800b6a:	50                   	push   %eax
  800b6b:	56                   	push   %esi
  800b6c:	e8 1e 03 00 00       	call   800e8f <strnlen>
  800b71:	83 c4 10             	add    $0x10,%esp
  800b74:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800b77:	eb 16                	jmp    800b8f <vprintfmt+0x1dd>
					putch(padc, putdat);
  800b79:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800b7d:	83 ec 08             	sub    $0x8,%esp
  800b80:	ff 75 0c             	pushl  0xc(%ebp)
  800b83:	50                   	push   %eax
  800b84:	8b 45 08             	mov    0x8(%ebp),%eax
  800b87:	ff d0                	call   *%eax
  800b89:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800b8c:	ff 4d e4             	decl   -0x1c(%ebp)
  800b8f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b93:	7f e4                	jg     800b79 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b95:	eb 34                	jmp    800bcb <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800b97:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800b9b:	74 1c                	je     800bb9 <vprintfmt+0x207>
  800b9d:	83 fb 1f             	cmp    $0x1f,%ebx
  800ba0:	7e 05                	jle    800ba7 <vprintfmt+0x1f5>
  800ba2:	83 fb 7e             	cmp    $0x7e,%ebx
  800ba5:	7e 12                	jle    800bb9 <vprintfmt+0x207>
					putch('?', putdat);
  800ba7:	83 ec 08             	sub    $0x8,%esp
  800baa:	ff 75 0c             	pushl  0xc(%ebp)
  800bad:	6a 3f                	push   $0x3f
  800baf:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb2:	ff d0                	call   *%eax
  800bb4:	83 c4 10             	add    $0x10,%esp
  800bb7:	eb 0f                	jmp    800bc8 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800bb9:	83 ec 08             	sub    $0x8,%esp
  800bbc:	ff 75 0c             	pushl  0xc(%ebp)
  800bbf:	53                   	push   %ebx
  800bc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc3:	ff d0                	call   *%eax
  800bc5:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bc8:	ff 4d e4             	decl   -0x1c(%ebp)
  800bcb:	89 f0                	mov    %esi,%eax
  800bcd:	8d 70 01             	lea    0x1(%eax),%esi
  800bd0:	8a 00                	mov    (%eax),%al
  800bd2:	0f be d8             	movsbl %al,%ebx
  800bd5:	85 db                	test   %ebx,%ebx
  800bd7:	74 24                	je     800bfd <vprintfmt+0x24b>
  800bd9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800bdd:	78 b8                	js     800b97 <vprintfmt+0x1e5>
  800bdf:	ff 4d e0             	decl   -0x20(%ebp)
  800be2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800be6:	79 af                	jns    800b97 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800be8:	eb 13                	jmp    800bfd <vprintfmt+0x24b>
				putch(' ', putdat);
  800bea:	83 ec 08             	sub    $0x8,%esp
  800bed:	ff 75 0c             	pushl  0xc(%ebp)
  800bf0:	6a 20                	push   $0x20
  800bf2:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf5:	ff d0                	call   *%eax
  800bf7:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800bfa:	ff 4d e4             	decl   -0x1c(%ebp)
  800bfd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c01:	7f e7                	jg     800bea <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c03:	e9 78 01 00 00       	jmp    800d80 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c08:	83 ec 08             	sub    $0x8,%esp
  800c0b:	ff 75 e8             	pushl  -0x18(%ebp)
  800c0e:	8d 45 14             	lea    0x14(%ebp),%eax
  800c11:	50                   	push   %eax
  800c12:	e8 3c fd ff ff       	call   800953 <getint>
  800c17:	83 c4 10             	add    $0x10,%esp
  800c1a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c1d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c23:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c26:	85 d2                	test   %edx,%edx
  800c28:	79 23                	jns    800c4d <vprintfmt+0x29b>
				putch('-', putdat);
  800c2a:	83 ec 08             	sub    $0x8,%esp
  800c2d:	ff 75 0c             	pushl  0xc(%ebp)
  800c30:	6a 2d                	push   $0x2d
  800c32:	8b 45 08             	mov    0x8(%ebp),%eax
  800c35:	ff d0                	call   *%eax
  800c37:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c3a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c3d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c40:	f7 d8                	neg    %eax
  800c42:	83 d2 00             	adc    $0x0,%edx
  800c45:	f7 da                	neg    %edx
  800c47:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c4a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c4d:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c54:	e9 bc 00 00 00       	jmp    800d15 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c59:	83 ec 08             	sub    $0x8,%esp
  800c5c:	ff 75 e8             	pushl  -0x18(%ebp)
  800c5f:	8d 45 14             	lea    0x14(%ebp),%eax
  800c62:	50                   	push   %eax
  800c63:	e8 84 fc ff ff       	call   8008ec <getuint>
  800c68:	83 c4 10             	add    $0x10,%esp
  800c6b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c6e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800c71:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c78:	e9 98 00 00 00       	jmp    800d15 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800c7d:	83 ec 08             	sub    $0x8,%esp
  800c80:	ff 75 0c             	pushl  0xc(%ebp)
  800c83:	6a 58                	push   $0x58
  800c85:	8b 45 08             	mov    0x8(%ebp),%eax
  800c88:	ff d0                	call   *%eax
  800c8a:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c8d:	83 ec 08             	sub    $0x8,%esp
  800c90:	ff 75 0c             	pushl  0xc(%ebp)
  800c93:	6a 58                	push   $0x58
  800c95:	8b 45 08             	mov    0x8(%ebp),%eax
  800c98:	ff d0                	call   *%eax
  800c9a:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c9d:	83 ec 08             	sub    $0x8,%esp
  800ca0:	ff 75 0c             	pushl  0xc(%ebp)
  800ca3:	6a 58                	push   $0x58
  800ca5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca8:	ff d0                	call   *%eax
  800caa:	83 c4 10             	add    $0x10,%esp
			break;
  800cad:	e9 ce 00 00 00       	jmp    800d80 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800cb2:	83 ec 08             	sub    $0x8,%esp
  800cb5:	ff 75 0c             	pushl  0xc(%ebp)
  800cb8:	6a 30                	push   $0x30
  800cba:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbd:	ff d0                	call   *%eax
  800cbf:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800cc2:	83 ec 08             	sub    $0x8,%esp
  800cc5:	ff 75 0c             	pushl  0xc(%ebp)
  800cc8:	6a 78                	push   $0x78
  800cca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccd:	ff d0                	call   *%eax
  800ccf:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800cd2:	8b 45 14             	mov    0x14(%ebp),%eax
  800cd5:	83 c0 04             	add    $0x4,%eax
  800cd8:	89 45 14             	mov    %eax,0x14(%ebp)
  800cdb:	8b 45 14             	mov    0x14(%ebp),%eax
  800cde:	83 e8 04             	sub    $0x4,%eax
  800ce1:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800ce3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ce6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800ced:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800cf4:	eb 1f                	jmp    800d15 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800cf6:	83 ec 08             	sub    $0x8,%esp
  800cf9:	ff 75 e8             	pushl  -0x18(%ebp)
  800cfc:	8d 45 14             	lea    0x14(%ebp),%eax
  800cff:	50                   	push   %eax
  800d00:	e8 e7 fb ff ff       	call   8008ec <getuint>
  800d05:	83 c4 10             	add    $0x10,%esp
  800d08:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d0b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d0e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d15:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d19:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d1c:	83 ec 04             	sub    $0x4,%esp
  800d1f:	52                   	push   %edx
  800d20:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d23:	50                   	push   %eax
  800d24:	ff 75 f4             	pushl  -0xc(%ebp)
  800d27:	ff 75 f0             	pushl  -0x10(%ebp)
  800d2a:	ff 75 0c             	pushl  0xc(%ebp)
  800d2d:	ff 75 08             	pushl  0x8(%ebp)
  800d30:	e8 00 fb ff ff       	call   800835 <printnum>
  800d35:	83 c4 20             	add    $0x20,%esp
			break;
  800d38:	eb 46                	jmp    800d80 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d3a:	83 ec 08             	sub    $0x8,%esp
  800d3d:	ff 75 0c             	pushl  0xc(%ebp)
  800d40:	53                   	push   %ebx
  800d41:	8b 45 08             	mov    0x8(%ebp),%eax
  800d44:	ff d0                	call   *%eax
  800d46:	83 c4 10             	add    $0x10,%esp
			break;
  800d49:	eb 35                	jmp    800d80 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d4b:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800d52:	eb 2c                	jmp    800d80 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d54:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800d5b:	eb 23                	jmp    800d80 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d5d:	83 ec 08             	sub    $0x8,%esp
  800d60:	ff 75 0c             	pushl  0xc(%ebp)
  800d63:	6a 25                	push   $0x25
  800d65:	8b 45 08             	mov    0x8(%ebp),%eax
  800d68:	ff d0                	call   *%eax
  800d6a:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800d6d:	ff 4d 10             	decl   0x10(%ebp)
  800d70:	eb 03                	jmp    800d75 <vprintfmt+0x3c3>
  800d72:	ff 4d 10             	decl   0x10(%ebp)
  800d75:	8b 45 10             	mov    0x10(%ebp),%eax
  800d78:	48                   	dec    %eax
  800d79:	8a 00                	mov    (%eax),%al
  800d7b:	3c 25                	cmp    $0x25,%al
  800d7d:	75 f3                	jne    800d72 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800d7f:	90                   	nop
		}
	}
  800d80:	e9 35 fc ff ff       	jmp    8009ba <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800d85:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800d86:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d89:	5b                   	pop    %ebx
  800d8a:	5e                   	pop    %esi
  800d8b:	5d                   	pop    %ebp
  800d8c:	c3                   	ret    

00800d8d <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800d8d:	55                   	push   %ebp
  800d8e:	89 e5                	mov    %esp,%ebp
  800d90:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800d93:	8d 45 10             	lea    0x10(%ebp),%eax
  800d96:	83 c0 04             	add    $0x4,%eax
  800d99:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800d9c:	8b 45 10             	mov    0x10(%ebp),%eax
  800d9f:	ff 75 f4             	pushl  -0xc(%ebp)
  800da2:	50                   	push   %eax
  800da3:	ff 75 0c             	pushl  0xc(%ebp)
  800da6:	ff 75 08             	pushl  0x8(%ebp)
  800da9:	e8 04 fc ff ff       	call   8009b2 <vprintfmt>
  800dae:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800db1:	90                   	nop
  800db2:	c9                   	leave  
  800db3:	c3                   	ret    

00800db4 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800db4:	55                   	push   %ebp
  800db5:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800db7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dba:	8b 40 08             	mov    0x8(%eax),%eax
  800dbd:	8d 50 01             	lea    0x1(%eax),%edx
  800dc0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc3:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800dc6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc9:	8b 10                	mov    (%eax),%edx
  800dcb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dce:	8b 40 04             	mov    0x4(%eax),%eax
  800dd1:	39 c2                	cmp    %eax,%edx
  800dd3:	73 12                	jae    800de7 <sprintputch+0x33>
		*b->buf++ = ch;
  800dd5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd8:	8b 00                	mov    (%eax),%eax
  800dda:	8d 48 01             	lea    0x1(%eax),%ecx
  800ddd:	8b 55 0c             	mov    0xc(%ebp),%edx
  800de0:	89 0a                	mov    %ecx,(%edx)
  800de2:	8b 55 08             	mov    0x8(%ebp),%edx
  800de5:	88 10                	mov    %dl,(%eax)
}
  800de7:	90                   	nop
  800de8:	5d                   	pop    %ebp
  800de9:	c3                   	ret    

00800dea <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800dea:	55                   	push   %ebp
  800deb:	89 e5                	mov    %esp,%ebp
  800ded:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800df0:	8b 45 08             	mov    0x8(%ebp),%eax
  800df3:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800df6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df9:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dfc:	8b 45 08             	mov    0x8(%ebp),%eax
  800dff:	01 d0                	add    %edx,%eax
  800e01:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e04:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e0b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e0f:	74 06                	je     800e17 <vsnprintf+0x2d>
  800e11:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e15:	7f 07                	jg     800e1e <vsnprintf+0x34>
		return -E_INVAL;
  800e17:	b8 03 00 00 00       	mov    $0x3,%eax
  800e1c:	eb 20                	jmp    800e3e <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e1e:	ff 75 14             	pushl  0x14(%ebp)
  800e21:	ff 75 10             	pushl  0x10(%ebp)
  800e24:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e27:	50                   	push   %eax
  800e28:	68 b4 0d 80 00       	push   $0x800db4
  800e2d:	e8 80 fb ff ff       	call   8009b2 <vprintfmt>
  800e32:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e35:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e38:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e3b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e3e:	c9                   	leave  
  800e3f:	c3                   	ret    

00800e40 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e40:	55                   	push   %ebp
  800e41:	89 e5                	mov    %esp,%ebp
  800e43:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e46:	8d 45 10             	lea    0x10(%ebp),%eax
  800e49:	83 c0 04             	add    $0x4,%eax
  800e4c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e4f:	8b 45 10             	mov    0x10(%ebp),%eax
  800e52:	ff 75 f4             	pushl  -0xc(%ebp)
  800e55:	50                   	push   %eax
  800e56:	ff 75 0c             	pushl  0xc(%ebp)
  800e59:	ff 75 08             	pushl  0x8(%ebp)
  800e5c:	e8 89 ff ff ff       	call   800dea <vsnprintf>
  800e61:	83 c4 10             	add    $0x10,%esp
  800e64:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800e67:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e6a:	c9                   	leave  
  800e6b:	c3                   	ret    

00800e6c <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800e6c:	55                   	push   %ebp
  800e6d:	89 e5                	mov    %esp,%ebp
  800e6f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800e72:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e79:	eb 06                	jmp    800e81 <strlen+0x15>
		n++;
  800e7b:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e7e:	ff 45 08             	incl   0x8(%ebp)
  800e81:	8b 45 08             	mov    0x8(%ebp),%eax
  800e84:	8a 00                	mov    (%eax),%al
  800e86:	84 c0                	test   %al,%al
  800e88:	75 f1                	jne    800e7b <strlen+0xf>
		n++;
	return n;
  800e8a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e8d:	c9                   	leave  
  800e8e:	c3                   	ret    

00800e8f <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800e8f:	55                   	push   %ebp
  800e90:	89 e5                	mov    %esp,%ebp
  800e92:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e95:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e9c:	eb 09                	jmp    800ea7 <strnlen+0x18>
		n++;
  800e9e:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ea1:	ff 45 08             	incl   0x8(%ebp)
  800ea4:	ff 4d 0c             	decl   0xc(%ebp)
  800ea7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800eab:	74 09                	je     800eb6 <strnlen+0x27>
  800ead:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb0:	8a 00                	mov    (%eax),%al
  800eb2:	84 c0                	test   %al,%al
  800eb4:	75 e8                	jne    800e9e <strnlen+0xf>
		n++;
	return n;
  800eb6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800eb9:	c9                   	leave  
  800eba:	c3                   	ret    

00800ebb <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ebb:	55                   	push   %ebp
  800ebc:	89 e5                	mov    %esp,%ebp
  800ebe:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ec1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ec7:	90                   	nop
  800ec8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecb:	8d 50 01             	lea    0x1(%eax),%edx
  800ece:	89 55 08             	mov    %edx,0x8(%ebp)
  800ed1:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ed4:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ed7:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800eda:	8a 12                	mov    (%edx),%dl
  800edc:	88 10                	mov    %dl,(%eax)
  800ede:	8a 00                	mov    (%eax),%al
  800ee0:	84 c0                	test   %al,%al
  800ee2:	75 e4                	jne    800ec8 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800ee4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ee7:	c9                   	leave  
  800ee8:	c3                   	ret    

00800ee9 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800ee9:	55                   	push   %ebp
  800eea:	89 e5                	mov    %esp,%ebp
  800eec:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800eef:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800ef5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800efc:	eb 1f                	jmp    800f1d <strncpy+0x34>
		*dst++ = *src;
  800efe:	8b 45 08             	mov    0x8(%ebp),%eax
  800f01:	8d 50 01             	lea    0x1(%eax),%edx
  800f04:	89 55 08             	mov    %edx,0x8(%ebp)
  800f07:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f0a:	8a 12                	mov    (%edx),%dl
  800f0c:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f11:	8a 00                	mov    (%eax),%al
  800f13:	84 c0                	test   %al,%al
  800f15:	74 03                	je     800f1a <strncpy+0x31>
			src++;
  800f17:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f1a:	ff 45 fc             	incl   -0x4(%ebp)
  800f1d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f20:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f23:	72 d9                	jb     800efe <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f25:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f28:	c9                   	leave  
  800f29:	c3                   	ret    

00800f2a <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f2a:	55                   	push   %ebp
  800f2b:	89 e5                	mov    %esp,%ebp
  800f2d:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f30:	8b 45 08             	mov    0x8(%ebp),%eax
  800f33:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f36:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f3a:	74 30                	je     800f6c <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f3c:	eb 16                	jmp    800f54 <strlcpy+0x2a>
			*dst++ = *src++;
  800f3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f41:	8d 50 01             	lea    0x1(%eax),%edx
  800f44:	89 55 08             	mov    %edx,0x8(%ebp)
  800f47:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f4a:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f4d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f50:	8a 12                	mov    (%edx),%dl
  800f52:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f54:	ff 4d 10             	decl   0x10(%ebp)
  800f57:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f5b:	74 09                	je     800f66 <strlcpy+0x3c>
  800f5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f60:	8a 00                	mov    (%eax),%al
  800f62:	84 c0                	test   %al,%al
  800f64:	75 d8                	jne    800f3e <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800f66:	8b 45 08             	mov    0x8(%ebp),%eax
  800f69:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800f6c:	8b 55 08             	mov    0x8(%ebp),%edx
  800f6f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f72:	29 c2                	sub    %eax,%edx
  800f74:	89 d0                	mov    %edx,%eax
}
  800f76:	c9                   	leave  
  800f77:	c3                   	ret    

00800f78 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800f78:	55                   	push   %ebp
  800f79:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f7b:	eb 06                	jmp    800f83 <strcmp+0xb>
		p++, q++;
  800f7d:	ff 45 08             	incl   0x8(%ebp)
  800f80:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800f83:	8b 45 08             	mov    0x8(%ebp),%eax
  800f86:	8a 00                	mov    (%eax),%al
  800f88:	84 c0                	test   %al,%al
  800f8a:	74 0e                	je     800f9a <strcmp+0x22>
  800f8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8f:	8a 10                	mov    (%eax),%dl
  800f91:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f94:	8a 00                	mov    (%eax),%al
  800f96:	38 c2                	cmp    %al,%dl
  800f98:	74 e3                	je     800f7d <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800f9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9d:	8a 00                	mov    (%eax),%al
  800f9f:	0f b6 d0             	movzbl %al,%edx
  800fa2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fa5:	8a 00                	mov    (%eax),%al
  800fa7:	0f b6 c0             	movzbl %al,%eax
  800faa:	29 c2                	sub    %eax,%edx
  800fac:	89 d0                	mov    %edx,%eax
}
  800fae:	5d                   	pop    %ebp
  800faf:	c3                   	ret    

00800fb0 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800fb0:	55                   	push   %ebp
  800fb1:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800fb3:	eb 09                	jmp    800fbe <strncmp+0xe>
		n--, p++, q++;
  800fb5:	ff 4d 10             	decl   0x10(%ebp)
  800fb8:	ff 45 08             	incl   0x8(%ebp)
  800fbb:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800fbe:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fc2:	74 17                	je     800fdb <strncmp+0x2b>
  800fc4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc7:	8a 00                	mov    (%eax),%al
  800fc9:	84 c0                	test   %al,%al
  800fcb:	74 0e                	je     800fdb <strncmp+0x2b>
  800fcd:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd0:	8a 10                	mov    (%eax),%dl
  800fd2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd5:	8a 00                	mov    (%eax),%al
  800fd7:	38 c2                	cmp    %al,%dl
  800fd9:	74 da                	je     800fb5 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800fdb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fdf:	75 07                	jne    800fe8 <strncmp+0x38>
		return 0;
  800fe1:	b8 00 00 00 00       	mov    $0x0,%eax
  800fe6:	eb 14                	jmp    800ffc <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800fe8:	8b 45 08             	mov    0x8(%ebp),%eax
  800feb:	8a 00                	mov    (%eax),%al
  800fed:	0f b6 d0             	movzbl %al,%edx
  800ff0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff3:	8a 00                	mov    (%eax),%al
  800ff5:	0f b6 c0             	movzbl %al,%eax
  800ff8:	29 c2                	sub    %eax,%edx
  800ffa:	89 d0                	mov    %edx,%eax
}
  800ffc:	5d                   	pop    %ebp
  800ffd:	c3                   	ret    

00800ffe <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ffe:	55                   	push   %ebp
  800fff:	89 e5                	mov    %esp,%ebp
  801001:	83 ec 04             	sub    $0x4,%esp
  801004:	8b 45 0c             	mov    0xc(%ebp),%eax
  801007:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80100a:	eb 12                	jmp    80101e <strchr+0x20>
		if (*s == c)
  80100c:	8b 45 08             	mov    0x8(%ebp),%eax
  80100f:	8a 00                	mov    (%eax),%al
  801011:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801014:	75 05                	jne    80101b <strchr+0x1d>
			return (char *) s;
  801016:	8b 45 08             	mov    0x8(%ebp),%eax
  801019:	eb 11                	jmp    80102c <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80101b:	ff 45 08             	incl   0x8(%ebp)
  80101e:	8b 45 08             	mov    0x8(%ebp),%eax
  801021:	8a 00                	mov    (%eax),%al
  801023:	84 c0                	test   %al,%al
  801025:	75 e5                	jne    80100c <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801027:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80102c:	c9                   	leave  
  80102d:	c3                   	ret    

0080102e <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80102e:	55                   	push   %ebp
  80102f:	89 e5                	mov    %esp,%ebp
  801031:	83 ec 04             	sub    $0x4,%esp
  801034:	8b 45 0c             	mov    0xc(%ebp),%eax
  801037:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80103a:	eb 0d                	jmp    801049 <strfind+0x1b>
		if (*s == c)
  80103c:	8b 45 08             	mov    0x8(%ebp),%eax
  80103f:	8a 00                	mov    (%eax),%al
  801041:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801044:	74 0e                	je     801054 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801046:	ff 45 08             	incl   0x8(%ebp)
  801049:	8b 45 08             	mov    0x8(%ebp),%eax
  80104c:	8a 00                	mov    (%eax),%al
  80104e:	84 c0                	test   %al,%al
  801050:	75 ea                	jne    80103c <strfind+0xe>
  801052:	eb 01                	jmp    801055 <strfind+0x27>
		if (*s == c)
			break;
  801054:	90                   	nop
	return (char *) s;
  801055:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801058:	c9                   	leave  
  801059:	c3                   	ret    

0080105a <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80105a:	55                   	push   %ebp
  80105b:	89 e5                	mov    %esp,%ebp
  80105d:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801060:	8b 45 08             	mov    0x8(%ebp),%eax
  801063:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801066:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80106a:	76 63                	jbe    8010cf <memset+0x75>
		uint64 data_block = c;
  80106c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106f:	99                   	cltd   
  801070:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801073:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801076:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801079:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80107c:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801080:	c1 e0 08             	shl    $0x8,%eax
  801083:	09 45 f0             	or     %eax,-0x10(%ebp)
  801086:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801089:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80108c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80108f:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801093:	c1 e0 10             	shl    $0x10,%eax
  801096:	09 45 f0             	or     %eax,-0x10(%ebp)
  801099:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80109c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80109f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010a2:	89 c2                	mov    %eax,%edx
  8010a4:	b8 00 00 00 00       	mov    $0x0,%eax
  8010a9:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010ac:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8010af:	eb 18                	jmp    8010c9 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8010b1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010b4:	8d 41 08             	lea    0x8(%ecx),%eax
  8010b7:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8010ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010bd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010c0:	89 01                	mov    %eax,(%ecx)
  8010c2:	89 51 04             	mov    %edx,0x4(%ecx)
  8010c5:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8010c9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010cd:	77 e2                	ja     8010b1 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8010cf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010d3:	74 23                	je     8010f8 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8010d5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d8:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010db:	eb 0e                	jmp    8010eb <memset+0x91>
			*p8++ = (uint8)c;
  8010dd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010e0:	8d 50 01             	lea    0x1(%eax),%edx
  8010e3:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010e6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8010e9:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8010eb:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ee:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010f1:	89 55 10             	mov    %edx,0x10(%ebp)
  8010f4:	85 c0                	test   %eax,%eax
  8010f6:	75 e5                	jne    8010dd <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8010f8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010fb:	c9                   	leave  
  8010fc:	c3                   	ret    

008010fd <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8010fd:	55                   	push   %ebp
  8010fe:	89 e5                	mov    %esp,%ebp
  801100:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801103:	8b 45 0c             	mov    0xc(%ebp),%eax
  801106:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801109:	8b 45 08             	mov    0x8(%ebp),%eax
  80110c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80110f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801113:	76 24                	jbe    801139 <memcpy+0x3c>
		while(n >= 8){
  801115:	eb 1c                	jmp    801133 <memcpy+0x36>
			*d64 = *s64;
  801117:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80111a:	8b 50 04             	mov    0x4(%eax),%edx
  80111d:	8b 00                	mov    (%eax),%eax
  80111f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801122:	89 01                	mov    %eax,(%ecx)
  801124:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801127:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80112b:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80112f:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801133:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801137:	77 de                	ja     801117 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801139:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80113d:	74 31                	je     801170 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80113f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801142:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801145:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801148:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80114b:	eb 16                	jmp    801163 <memcpy+0x66>
			*d8++ = *s8++;
  80114d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801150:	8d 50 01             	lea    0x1(%eax),%edx
  801153:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801156:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801159:	8d 4a 01             	lea    0x1(%edx),%ecx
  80115c:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80115f:	8a 12                	mov    (%edx),%dl
  801161:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801163:	8b 45 10             	mov    0x10(%ebp),%eax
  801166:	8d 50 ff             	lea    -0x1(%eax),%edx
  801169:	89 55 10             	mov    %edx,0x10(%ebp)
  80116c:	85 c0                	test   %eax,%eax
  80116e:	75 dd                	jne    80114d <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801170:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801173:	c9                   	leave  
  801174:	c3                   	ret    

00801175 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801175:	55                   	push   %ebp
  801176:	89 e5                	mov    %esp,%ebp
  801178:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80117b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80117e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801181:	8b 45 08             	mov    0x8(%ebp),%eax
  801184:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801187:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80118a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80118d:	73 50                	jae    8011df <memmove+0x6a>
  80118f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801192:	8b 45 10             	mov    0x10(%ebp),%eax
  801195:	01 d0                	add    %edx,%eax
  801197:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80119a:	76 43                	jbe    8011df <memmove+0x6a>
		s += n;
  80119c:	8b 45 10             	mov    0x10(%ebp),%eax
  80119f:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a5:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8011a8:	eb 10                	jmp    8011ba <memmove+0x45>
			*--d = *--s;
  8011aa:	ff 4d f8             	decl   -0x8(%ebp)
  8011ad:	ff 4d fc             	decl   -0x4(%ebp)
  8011b0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011b3:	8a 10                	mov    (%eax),%dl
  8011b5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011b8:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8011ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8011bd:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011c0:	89 55 10             	mov    %edx,0x10(%ebp)
  8011c3:	85 c0                	test   %eax,%eax
  8011c5:	75 e3                	jne    8011aa <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8011c7:	eb 23                	jmp    8011ec <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8011c9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011cc:	8d 50 01             	lea    0x1(%eax),%edx
  8011cf:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8011d2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011d5:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011d8:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8011db:	8a 12                	mov    (%edx),%dl
  8011dd:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8011df:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011e5:	89 55 10             	mov    %edx,0x10(%ebp)
  8011e8:	85 c0                	test   %eax,%eax
  8011ea:	75 dd                	jne    8011c9 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8011ec:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011ef:	c9                   	leave  
  8011f0:	c3                   	ret    

008011f1 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8011f1:	55                   	push   %ebp
  8011f2:	89 e5                	mov    %esp,%ebp
  8011f4:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8011f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8011fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801200:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801203:	eb 2a                	jmp    80122f <memcmp+0x3e>
		if (*s1 != *s2)
  801205:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801208:	8a 10                	mov    (%eax),%dl
  80120a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80120d:	8a 00                	mov    (%eax),%al
  80120f:	38 c2                	cmp    %al,%dl
  801211:	74 16                	je     801229 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801213:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801216:	8a 00                	mov    (%eax),%al
  801218:	0f b6 d0             	movzbl %al,%edx
  80121b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80121e:	8a 00                	mov    (%eax),%al
  801220:	0f b6 c0             	movzbl %al,%eax
  801223:	29 c2                	sub    %eax,%edx
  801225:	89 d0                	mov    %edx,%eax
  801227:	eb 18                	jmp    801241 <memcmp+0x50>
		s1++, s2++;
  801229:	ff 45 fc             	incl   -0x4(%ebp)
  80122c:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80122f:	8b 45 10             	mov    0x10(%ebp),%eax
  801232:	8d 50 ff             	lea    -0x1(%eax),%edx
  801235:	89 55 10             	mov    %edx,0x10(%ebp)
  801238:	85 c0                	test   %eax,%eax
  80123a:	75 c9                	jne    801205 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80123c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801241:	c9                   	leave  
  801242:	c3                   	ret    

00801243 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801243:	55                   	push   %ebp
  801244:	89 e5                	mov    %esp,%ebp
  801246:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801249:	8b 55 08             	mov    0x8(%ebp),%edx
  80124c:	8b 45 10             	mov    0x10(%ebp),%eax
  80124f:	01 d0                	add    %edx,%eax
  801251:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801254:	eb 15                	jmp    80126b <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801256:	8b 45 08             	mov    0x8(%ebp),%eax
  801259:	8a 00                	mov    (%eax),%al
  80125b:	0f b6 d0             	movzbl %al,%edx
  80125e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801261:	0f b6 c0             	movzbl %al,%eax
  801264:	39 c2                	cmp    %eax,%edx
  801266:	74 0d                	je     801275 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801268:	ff 45 08             	incl   0x8(%ebp)
  80126b:	8b 45 08             	mov    0x8(%ebp),%eax
  80126e:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801271:	72 e3                	jb     801256 <memfind+0x13>
  801273:	eb 01                	jmp    801276 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801275:	90                   	nop
	return (void *) s;
  801276:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801279:	c9                   	leave  
  80127a:	c3                   	ret    

0080127b <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80127b:	55                   	push   %ebp
  80127c:	89 e5                	mov    %esp,%ebp
  80127e:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801281:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801288:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80128f:	eb 03                	jmp    801294 <strtol+0x19>
		s++;
  801291:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801294:	8b 45 08             	mov    0x8(%ebp),%eax
  801297:	8a 00                	mov    (%eax),%al
  801299:	3c 20                	cmp    $0x20,%al
  80129b:	74 f4                	je     801291 <strtol+0x16>
  80129d:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a0:	8a 00                	mov    (%eax),%al
  8012a2:	3c 09                	cmp    $0x9,%al
  8012a4:	74 eb                	je     801291 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a9:	8a 00                	mov    (%eax),%al
  8012ab:	3c 2b                	cmp    $0x2b,%al
  8012ad:	75 05                	jne    8012b4 <strtol+0x39>
		s++;
  8012af:	ff 45 08             	incl   0x8(%ebp)
  8012b2:	eb 13                	jmp    8012c7 <strtol+0x4c>
	else if (*s == '-')
  8012b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b7:	8a 00                	mov    (%eax),%al
  8012b9:	3c 2d                	cmp    $0x2d,%al
  8012bb:	75 0a                	jne    8012c7 <strtol+0x4c>
		s++, neg = 1;
  8012bd:	ff 45 08             	incl   0x8(%ebp)
  8012c0:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8012c7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012cb:	74 06                	je     8012d3 <strtol+0x58>
  8012cd:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8012d1:	75 20                	jne    8012f3 <strtol+0x78>
  8012d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d6:	8a 00                	mov    (%eax),%al
  8012d8:	3c 30                	cmp    $0x30,%al
  8012da:	75 17                	jne    8012f3 <strtol+0x78>
  8012dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012df:	40                   	inc    %eax
  8012e0:	8a 00                	mov    (%eax),%al
  8012e2:	3c 78                	cmp    $0x78,%al
  8012e4:	75 0d                	jne    8012f3 <strtol+0x78>
		s += 2, base = 16;
  8012e6:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8012ea:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8012f1:	eb 28                	jmp    80131b <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8012f3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012f7:	75 15                	jne    80130e <strtol+0x93>
  8012f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fc:	8a 00                	mov    (%eax),%al
  8012fe:	3c 30                	cmp    $0x30,%al
  801300:	75 0c                	jne    80130e <strtol+0x93>
		s++, base = 8;
  801302:	ff 45 08             	incl   0x8(%ebp)
  801305:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80130c:	eb 0d                	jmp    80131b <strtol+0xa0>
	else if (base == 0)
  80130e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801312:	75 07                	jne    80131b <strtol+0xa0>
		base = 10;
  801314:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80131b:	8b 45 08             	mov    0x8(%ebp),%eax
  80131e:	8a 00                	mov    (%eax),%al
  801320:	3c 2f                	cmp    $0x2f,%al
  801322:	7e 19                	jle    80133d <strtol+0xc2>
  801324:	8b 45 08             	mov    0x8(%ebp),%eax
  801327:	8a 00                	mov    (%eax),%al
  801329:	3c 39                	cmp    $0x39,%al
  80132b:	7f 10                	jg     80133d <strtol+0xc2>
			dig = *s - '0';
  80132d:	8b 45 08             	mov    0x8(%ebp),%eax
  801330:	8a 00                	mov    (%eax),%al
  801332:	0f be c0             	movsbl %al,%eax
  801335:	83 e8 30             	sub    $0x30,%eax
  801338:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80133b:	eb 42                	jmp    80137f <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80133d:	8b 45 08             	mov    0x8(%ebp),%eax
  801340:	8a 00                	mov    (%eax),%al
  801342:	3c 60                	cmp    $0x60,%al
  801344:	7e 19                	jle    80135f <strtol+0xe4>
  801346:	8b 45 08             	mov    0x8(%ebp),%eax
  801349:	8a 00                	mov    (%eax),%al
  80134b:	3c 7a                	cmp    $0x7a,%al
  80134d:	7f 10                	jg     80135f <strtol+0xe4>
			dig = *s - 'a' + 10;
  80134f:	8b 45 08             	mov    0x8(%ebp),%eax
  801352:	8a 00                	mov    (%eax),%al
  801354:	0f be c0             	movsbl %al,%eax
  801357:	83 e8 57             	sub    $0x57,%eax
  80135a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80135d:	eb 20                	jmp    80137f <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80135f:	8b 45 08             	mov    0x8(%ebp),%eax
  801362:	8a 00                	mov    (%eax),%al
  801364:	3c 40                	cmp    $0x40,%al
  801366:	7e 39                	jle    8013a1 <strtol+0x126>
  801368:	8b 45 08             	mov    0x8(%ebp),%eax
  80136b:	8a 00                	mov    (%eax),%al
  80136d:	3c 5a                	cmp    $0x5a,%al
  80136f:	7f 30                	jg     8013a1 <strtol+0x126>
			dig = *s - 'A' + 10;
  801371:	8b 45 08             	mov    0x8(%ebp),%eax
  801374:	8a 00                	mov    (%eax),%al
  801376:	0f be c0             	movsbl %al,%eax
  801379:	83 e8 37             	sub    $0x37,%eax
  80137c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80137f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801382:	3b 45 10             	cmp    0x10(%ebp),%eax
  801385:	7d 19                	jge    8013a0 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801387:	ff 45 08             	incl   0x8(%ebp)
  80138a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80138d:	0f af 45 10          	imul   0x10(%ebp),%eax
  801391:	89 c2                	mov    %eax,%edx
  801393:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801396:	01 d0                	add    %edx,%eax
  801398:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80139b:	e9 7b ff ff ff       	jmp    80131b <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8013a0:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013a1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013a5:	74 08                	je     8013af <strtol+0x134>
		*endptr = (char *) s;
  8013a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013aa:	8b 55 08             	mov    0x8(%ebp),%edx
  8013ad:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8013af:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013b3:	74 07                	je     8013bc <strtol+0x141>
  8013b5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013b8:	f7 d8                	neg    %eax
  8013ba:	eb 03                	jmp    8013bf <strtol+0x144>
  8013bc:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013bf:	c9                   	leave  
  8013c0:	c3                   	ret    

008013c1 <ltostr>:

void
ltostr(long value, char *str)
{
  8013c1:	55                   	push   %ebp
  8013c2:	89 e5                	mov    %esp,%ebp
  8013c4:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8013c7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8013ce:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8013d5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013d9:	79 13                	jns    8013ee <ltostr+0x2d>
	{
		neg = 1;
  8013db:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8013e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e5:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8013e8:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8013eb:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8013ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f1:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8013f6:	99                   	cltd   
  8013f7:	f7 f9                	idiv   %ecx
  8013f9:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8013fc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013ff:	8d 50 01             	lea    0x1(%eax),%edx
  801402:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801405:	89 c2                	mov    %eax,%edx
  801407:	8b 45 0c             	mov    0xc(%ebp),%eax
  80140a:	01 d0                	add    %edx,%eax
  80140c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80140f:	83 c2 30             	add    $0x30,%edx
  801412:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801414:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801417:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80141c:	f7 e9                	imul   %ecx
  80141e:	c1 fa 02             	sar    $0x2,%edx
  801421:	89 c8                	mov    %ecx,%eax
  801423:	c1 f8 1f             	sar    $0x1f,%eax
  801426:	29 c2                	sub    %eax,%edx
  801428:	89 d0                	mov    %edx,%eax
  80142a:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80142d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801431:	75 bb                	jne    8013ee <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801433:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80143a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80143d:	48                   	dec    %eax
  80143e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801441:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801445:	74 3d                	je     801484 <ltostr+0xc3>
		start = 1 ;
  801447:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80144e:	eb 34                	jmp    801484 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801450:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801453:	8b 45 0c             	mov    0xc(%ebp),%eax
  801456:	01 d0                	add    %edx,%eax
  801458:	8a 00                	mov    (%eax),%al
  80145a:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80145d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801460:	8b 45 0c             	mov    0xc(%ebp),%eax
  801463:	01 c2                	add    %eax,%edx
  801465:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801468:	8b 45 0c             	mov    0xc(%ebp),%eax
  80146b:	01 c8                	add    %ecx,%eax
  80146d:	8a 00                	mov    (%eax),%al
  80146f:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801471:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801474:	8b 45 0c             	mov    0xc(%ebp),%eax
  801477:	01 c2                	add    %eax,%edx
  801479:	8a 45 eb             	mov    -0x15(%ebp),%al
  80147c:	88 02                	mov    %al,(%edx)
		start++ ;
  80147e:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801481:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801484:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801487:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80148a:	7c c4                	jl     801450 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80148c:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80148f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801492:	01 d0                	add    %edx,%eax
  801494:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801497:	90                   	nop
  801498:	c9                   	leave  
  801499:	c3                   	ret    

0080149a <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80149a:	55                   	push   %ebp
  80149b:	89 e5                	mov    %esp,%ebp
  80149d:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8014a0:	ff 75 08             	pushl  0x8(%ebp)
  8014a3:	e8 c4 f9 ff ff       	call   800e6c <strlen>
  8014a8:	83 c4 04             	add    $0x4,%esp
  8014ab:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8014ae:	ff 75 0c             	pushl  0xc(%ebp)
  8014b1:	e8 b6 f9 ff ff       	call   800e6c <strlen>
  8014b6:	83 c4 04             	add    $0x4,%esp
  8014b9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8014bc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8014c3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014ca:	eb 17                	jmp    8014e3 <strcconcat+0x49>
		final[s] = str1[s] ;
  8014cc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d2:	01 c2                	add    %eax,%edx
  8014d4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014da:	01 c8                	add    %ecx,%eax
  8014dc:	8a 00                	mov    (%eax),%al
  8014de:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8014e0:	ff 45 fc             	incl   -0x4(%ebp)
  8014e3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014e6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8014e9:	7c e1                	jl     8014cc <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8014eb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8014f2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8014f9:	eb 1f                	jmp    80151a <strcconcat+0x80>
		final[s++] = str2[i] ;
  8014fb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014fe:	8d 50 01             	lea    0x1(%eax),%edx
  801501:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801504:	89 c2                	mov    %eax,%edx
  801506:	8b 45 10             	mov    0x10(%ebp),%eax
  801509:	01 c2                	add    %eax,%edx
  80150b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80150e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801511:	01 c8                	add    %ecx,%eax
  801513:	8a 00                	mov    (%eax),%al
  801515:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801517:	ff 45 f8             	incl   -0x8(%ebp)
  80151a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80151d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801520:	7c d9                	jl     8014fb <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801522:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801525:	8b 45 10             	mov    0x10(%ebp),%eax
  801528:	01 d0                	add    %edx,%eax
  80152a:	c6 00 00             	movb   $0x0,(%eax)
}
  80152d:	90                   	nop
  80152e:	c9                   	leave  
  80152f:	c3                   	ret    

00801530 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801530:	55                   	push   %ebp
  801531:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801533:	8b 45 14             	mov    0x14(%ebp),%eax
  801536:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80153c:	8b 45 14             	mov    0x14(%ebp),%eax
  80153f:	8b 00                	mov    (%eax),%eax
  801541:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801548:	8b 45 10             	mov    0x10(%ebp),%eax
  80154b:	01 d0                	add    %edx,%eax
  80154d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801553:	eb 0c                	jmp    801561 <strsplit+0x31>
			*string++ = 0;
  801555:	8b 45 08             	mov    0x8(%ebp),%eax
  801558:	8d 50 01             	lea    0x1(%eax),%edx
  80155b:	89 55 08             	mov    %edx,0x8(%ebp)
  80155e:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801561:	8b 45 08             	mov    0x8(%ebp),%eax
  801564:	8a 00                	mov    (%eax),%al
  801566:	84 c0                	test   %al,%al
  801568:	74 18                	je     801582 <strsplit+0x52>
  80156a:	8b 45 08             	mov    0x8(%ebp),%eax
  80156d:	8a 00                	mov    (%eax),%al
  80156f:	0f be c0             	movsbl %al,%eax
  801572:	50                   	push   %eax
  801573:	ff 75 0c             	pushl  0xc(%ebp)
  801576:	e8 83 fa ff ff       	call   800ffe <strchr>
  80157b:	83 c4 08             	add    $0x8,%esp
  80157e:	85 c0                	test   %eax,%eax
  801580:	75 d3                	jne    801555 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801582:	8b 45 08             	mov    0x8(%ebp),%eax
  801585:	8a 00                	mov    (%eax),%al
  801587:	84 c0                	test   %al,%al
  801589:	74 5a                	je     8015e5 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80158b:	8b 45 14             	mov    0x14(%ebp),%eax
  80158e:	8b 00                	mov    (%eax),%eax
  801590:	83 f8 0f             	cmp    $0xf,%eax
  801593:	75 07                	jne    80159c <strsplit+0x6c>
		{
			return 0;
  801595:	b8 00 00 00 00       	mov    $0x0,%eax
  80159a:	eb 66                	jmp    801602 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80159c:	8b 45 14             	mov    0x14(%ebp),%eax
  80159f:	8b 00                	mov    (%eax),%eax
  8015a1:	8d 48 01             	lea    0x1(%eax),%ecx
  8015a4:	8b 55 14             	mov    0x14(%ebp),%edx
  8015a7:	89 0a                	mov    %ecx,(%edx)
  8015a9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8015b3:	01 c2                	add    %eax,%edx
  8015b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b8:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015ba:	eb 03                	jmp    8015bf <strsplit+0x8f>
			string++;
  8015bc:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c2:	8a 00                	mov    (%eax),%al
  8015c4:	84 c0                	test   %al,%al
  8015c6:	74 8b                	je     801553 <strsplit+0x23>
  8015c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015cb:	8a 00                	mov    (%eax),%al
  8015cd:	0f be c0             	movsbl %al,%eax
  8015d0:	50                   	push   %eax
  8015d1:	ff 75 0c             	pushl  0xc(%ebp)
  8015d4:	e8 25 fa ff ff       	call   800ffe <strchr>
  8015d9:	83 c4 08             	add    $0x8,%esp
  8015dc:	85 c0                	test   %eax,%eax
  8015de:	74 dc                	je     8015bc <strsplit+0x8c>
			string++;
	}
  8015e0:	e9 6e ff ff ff       	jmp    801553 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8015e5:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8015e6:	8b 45 14             	mov    0x14(%ebp),%eax
  8015e9:	8b 00                	mov    (%eax),%eax
  8015eb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8015f5:	01 d0                	add    %edx,%eax
  8015f7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8015fd:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801602:	c9                   	leave  
  801603:	c3                   	ret    

00801604 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801604:	55                   	push   %ebp
  801605:	89 e5                	mov    %esp,%ebp
  801607:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80160a:	8b 45 08             	mov    0x8(%ebp),%eax
  80160d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801610:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801617:	eb 4a                	jmp    801663 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801619:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80161c:	8b 45 08             	mov    0x8(%ebp),%eax
  80161f:	01 c2                	add    %eax,%edx
  801621:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801624:	8b 45 0c             	mov    0xc(%ebp),%eax
  801627:	01 c8                	add    %ecx,%eax
  801629:	8a 00                	mov    (%eax),%al
  80162b:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80162d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801630:	8b 45 0c             	mov    0xc(%ebp),%eax
  801633:	01 d0                	add    %edx,%eax
  801635:	8a 00                	mov    (%eax),%al
  801637:	3c 40                	cmp    $0x40,%al
  801639:	7e 25                	jle    801660 <str2lower+0x5c>
  80163b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80163e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801641:	01 d0                	add    %edx,%eax
  801643:	8a 00                	mov    (%eax),%al
  801645:	3c 5a                	cmp    $0x5a,%al
  801647:	7f 17                	jg     801660 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801649:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80164c:	8b 45 08             	mov    0x8(%ebp),%eax
  80164f:	01 d0                	add    %edx,%eax
  801651:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801654:	8b 55 08             	mov    0x8(%ebp),%edx
  801657:	01 ca                	add    %ecx,%edx
  801659:	8a 12                	mov    (%edx),%dl
  80165b:	83 c2 20             	add    $0x20,%edx
  80165e:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801660:	ff 45 fc             	incl   -0x4(%ebp)
  801663:	ff 75 0c             	pushl  0xc(%ebp)
  801666:	e8 01 f8 ff ff       	call   800e6c <strlen>
  80166b:	83 c4 04             	add    $0x4,%esp
  80166e:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801671:	7f a6                	jg     801619 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801673:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801676:	c9                   	leave  
  801677:	c3                   	ret    

00801678 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801678:	55                   	push   %ebp
  801679:	89 e5                	mov    %esp,%ebp
  80167b:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80167e:	a1 10 40 80 00       	mov    0x804010,%eax
  801683:	85 c0                	test   %eax,%eax
  801685:	74 2d                	je     8016b4 <uheap_init+0x3c>
	{
		buddy_init();
  801687:	e8 e9 0d 00 00       	call   802475 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  80168c:	e8 93 0c 00 00       	call   802324 <sys_get_uheap_strategy>
  801691:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801696:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  80169d:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8016a0:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  8016a7:	00 00 80 
		__firstTimeFlag = 0;
  8016aa:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  8016b1:	00 00 00 
	}
}
  8016b4:	90                   	nop
  8016b5:	c9                   	leave  
  8016b6:	c3                   	ret    

008016b7 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8016b7:	55                   	push   %ebp
  8016b8:	89 e5                	mov    %esp,%ebp
  8016ba:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8016bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8016c3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016c6:	05 00 00 00 80       	add    $0x80000000,%eax
  8016cb:	c1 e8 0c             	shr    $0xc,%eax
  8016ce:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8016d1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016d4:	c9                   	leave  
  8016d5:	c3                   	ret    

008016d6 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8016d6:	55                   	push   %ebp
  8016d7:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8016d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016dc:	05 00 00 08 00       	add    $0x80000,%eax
  8016e1:	c1 e0 0c             	shl    $0xc,%eax
}
  8016e4:	5d                   	pop    %ebp
  8016e5:	c3                   	ret    

008016e6 <uremgap>:

void uremgap(uint32 curgap)
{
  8016e6:	55                   	push   %ebp
  8016e7:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8016e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ec:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8016f3:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8016f8:	74 1d                	je     801717 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8016fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fd:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801704:	8b 55 08             	mov    0x8(%ebp),%edx
  801707:	8b 14 95 a0 41 98 00 	mov    0x9841a0(,%edx,4),%edx
  80170e:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
  801715:	eb 0f                	jmp    801726 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801717:	8b 45 08             	mov    0x8(%ebp),%eax
  80171a:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801721:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801726:	8b 45 08             	mov    0x8(%ebp),%eax
  801729:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801730:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801735:	74 1d                	je     801754 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801737:	8b 45 08             	mov    0x8(%ebp),%eax
  80173a:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801741:	8b 55 08             	mov    0x8(%ebp),%edx
  801744:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  80174b:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801752:	eb 0f                	jmp    801763 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801754:	8b 45 08             	mov    0x8(%ebp),%eax
  801757:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80175e:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801763:	8b 45 08             	mov    0x8(%ebp),%eax
  801766:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  80176d:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801771:	8b 45 08             	mov    0x8(%ebp),%eax
  801774:	c7 04 85 a0 41 98 00 	movl   $0xa0000000,0x9841a0(,%eax,4)
  80177b:	00 00 00 a0 
}
  80177f:	90                   	nop
  801780:	5d                   	pop    %ebp
  801781:	c3                   	ret    

00801782 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801782:	55                   	push   %ebp
  801783:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801785:	8b 45 0c             	mov    0xc(%ebp),%eax
  801788:	8b 55 08             	mov    0x8(%ebp),%edx
  80178b:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)

    if (idxafter == UMAXXING)
  801792:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801799:	75 1a                	jne    8017b5 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  80179b:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8017a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017a4:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        UFirstGap = curgap;
  8017ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017ae:	a3 08 40 80 00       	mov    %eax,0x804008
  8017b3:	eb 21                	jmp    8017d6 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8017b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b8:	8b 14 85 80 41 90 00 	mov    0x904180(,%eax,4),%edx
  8017bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017c2:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        unext[idxafter] = curgap;
  8017c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017cf:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8017d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017d9:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8017e0:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8017e5:	74 16                	je     8017fd <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8017e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017ea:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8017f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017f4:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
    else
        ULastGap = curgap;
}
  8017fb:	eb 08                	jmp    801805 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  8017fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801800:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801805:	90                   	nop
  801806:	5d                   	pop    %ebp
  801807:	c3                   	ret    

00801808 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801808:	55                   	push   %ebp
  801809:	89 e5                	mov    %esp,%ebp
  80180b:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  80180e:	83 ec 0c             	sub    $0xc,%esp
  801811:	68 00 10 00 00       	push   $0x1000
  801816:	e8 7b 00 00 00       	call   801896 <malloc>
  80181b:	83 c4 10             	add    $0x10,%esp
  80181e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801821:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801825:	75 07                	jne    80182e <create_buddy_space+0x26>
  801827:	b8 00 00 00 00       	mov    $0x0,%eax
  80182c:	eb 22                	jmp    801850 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80182e:	83 ec 0c             	sub    $0xc,%esp
  801831:	ff 75 f4             	pushl  -0xc(%ebp)
  801834:	e8 7e fe ff ff       	call   8016b7 <ugetindex>
  801839:	83 c4 10             	add    $0x10,%esp
  80183c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  80183f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801842:	c7 04 85 c0 41 a0 00 	movl   $0x1,0xa041c0(,%eax,4)
  801849:	01 00 00 00 
	return va;
  80184d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801850:	c9                   	leave  
  801851:	c3                   	ret    

00801852 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801852:	55                   	push   %ebp
  801853:	89 e5                	mov    %esp,%ebp
  801855:	83 ec 18             	sub    $0x18,%esp
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  801858:	8b 45 08             	mov    0x8(%ebp),%eax
  80185b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80185e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801861:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801866:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  801869:	ff 75 08             	pushl  0x8(%ebp)
  80186c:	e8 46 fe ff ff       	call   8016b7 <ugetindex>
  801871:	83 c4 04             	add    $0x4,%esp
  801874:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  801877:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80187a:	c7 04 85 c0 41 a0 00 	movl   $0x0,0xa041c0(,%eax,4)
  801881:	00 00 00 00 
	free(va);
  801885:	83 ec 0c             	sub    $0xc,%esp
  801888:	ff 75 08             	pushl  0x8(%ebp)
  80188b:	e8 50 02 00 00       	call   801ae0 <free>
  801890:	83 c4 10             	add    $0x10,%esp
}
  801893:	90                   	nop
  801894:	c9                   	leave  
  801895:	c3                   	ret    

00801896 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801896:	55                   	push   %ebp
  801897:	89 e5                	mov    %esp,%ebp
  801899:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80189c:	e8 d7 fd ff ff       	call   801678 <uheap_init>
	if (size == 0) return NULL ;
  8018a1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018a5:	75 0a                	jne    8018b1 <malloc+0x1b>
  8018a7:	b8 00 00 00 00       	mov    $0x0,%eax
  8018ac:	e9 2d 02 00 00       	jmp    801ade <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8018b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b4:	83 c0 0a             	add    $0xa,%eax
  8018b7:	3d 00 08 00 00       	cmp    $0x800,%eax
  8018bc:	77 13                	ja     8018d1 <malloc+0x3b>
  8018be:	83 ec 0c             	sub    $0xc,%esp
  8018c1:	ff 75 08             	pushl  0x8(%ebp)
  8018c4:	e8 66 0c 00 00       	call   80252f <alloc_block>
  8018c9:	83 c4 10             	add    $0x10,%esp
  8018cc:	e9 0d 02 00 00       	jmp    801ade <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  8018d1:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8018d8:	8b 55 08             	mov    0x8(%ebp),%edx
  8018db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018de:	01 d0                	add    %edx,%eax
  8018e0:	48                   	dec    %eax
  8018e1:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8018e4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018e7:	ba 00 00 00 00       	mov    $0x0,%edx
  8018ec:	f7 75 ec             	divl   -0x14(%ebp)
  8018ef:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018f2:	29 d0                	sub    %edx,%eax
  8018f4:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8018f7:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8018fe:	76 0a                	jbe    80190a <malloc+0x74>
  801900:	b8 00 00 00 00       	mov    $0x0,%eax
  801905:	e9 d4 01 00 00       	jmp    801ade <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  80190a:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801911:	a1 08 40 80 00       	mov    0x804008,%eax
  801916:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801919:	eb 4b                	jmp    801966 <malloc+0xd0>
	{
		if(usz[cur] == size){
  80191b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80191e:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801925:	3b 45 08             	cmp    0x8(%ebp),%eax
  801928:	75 08                	jne    801932 <malloc+0x9c>
			mx = cur;
  80192a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80192d:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801930:	eb 3d                	jmp    80196f <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801932:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801939:	74 18                	je     801953 <malloc+0xbd>
  80193b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80193e:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801945:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801948:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80194f:	39 c2                	cmp    %eax,%edx
  801951:	73 06                	jae    801959 <malloc+0xc3>
  801953:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801956:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801959:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80195c:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801963:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801966:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80196d:	75 ac                	jne    80191b <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80196f:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801976:	0f 84 a3 00 00 00    	je     801a1f <malloc+0x189>
  80197c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80197f:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801986:	3b 45 08             	cmp    0x8(%ebp),%eax
  801989:	0f 86 90 00 00 00    	jbe    801a1f <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  80198f:	83 ec 0c             	sub    $0xc,%esp
  801992:	ff 75 f0             	pushl  -0x10(%ebp)
  801995:	e8 3c fd ff ff       	call   8016d6 <ugetaddr>
  80199a:	83 c4 10             	add    $0x10,%esp
  80199d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8019a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019a3:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8019aa:	2b 45 08             	sub    0x8(%ebp),%eax
  8019ad:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8019b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b3:	c1 e8 0c             	shr    $0xc,%eax
  8019b6:	89 c2                	mov    %eax,%edx
  8019b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019bb:	01 d0                	add    %edx,%eax
  8019bd:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8019c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019c3:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8019ca:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8019cd:	83 ec 0c             	sub    $0xc,%esp
  8019d0:	ff 75 f0             	pushl  -0x10(%ebp)
  8019d3:	e8 0e fd ff ff       	call   8016e6 <uremgap>
  8019d8:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8019db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019de:	8b 55 08             	mov    0x8(%ebp),%edx
  8019e1:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		usz[newadd] = newsz;
  8019e8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019eb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8019ee:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uaddgap(prv, newadd);
  8019f5:	83 ec 08             	sub    $0x8,%esp
  8019f8:	ff 75 dc             	pushl  -0x24(%ebp)
  8019fb:	ff 75 d8             	pushl  -0x28(%ebp)
  8019fe:	e8 7f fd ff ff       	call   801782 <uaddgap>
  801a03:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801a06:	83 ec 08             	sub    $0x8,%esp
  801a09:	ff 75 08             	pushl  0x8(%ebp)
  801a0c:	ff 75 e4             	pushl  -0x1c(%ebp)
  801a0f:	e8 45 0a 00 00       	call   802459 <sys_allocate_user_mem>
  801a14:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a17:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801a1a:	e9 bf 00 00 00       	jmp    801ade <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801a1f:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801a26:	74 51                	je     801a79 <malloc+0x1e3>
  801a28:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a2b:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a32:	3b 45 08             	cmp    0x8(%ebp),%eax
  801a35:	75 42                	jne    801a79 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801a37:	83 ec 0c             	sub    $0xc,%esp
  801a3a:	ff 75 f0             	pushl  -0x10(%ebp)
  801a3d:	e8 94 fc ff ff       	call   8016d6 <ugetaddr>
  801a42:	83 c4 10             	add    $0x10,%esp
  801a45:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801a48:	83 ec 0c             	sub    $0xc,%esp
  801a4b:	ff 75 f0             	pushl  -0x10(%ebp)
  801a4e:	e8 93 fc ff ff       	call   8016e6 <uremgap>
  801a53:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801a56:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a59:	8b 55 08             	mov    0x8(%ebp),%edx
  801a5c:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801a63:	83 ec 08             	sub    $0x8,%esp
  801a66:	ff 75 08             	pushl  0x8(%ebp)
  801a69:	ff 75 d4             	pushl  -0x2c(%ebp)
  801a6c:	e8 e8 09 00 00       	call   802459 <sys_allocate_user_mem>
  801a71:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a74:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a77:	eb 65                	jmp    801ade <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801a79:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a7e:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801a83:	29 c2                	sub    %eax,%edx
  801a85:	89 d0                	mov    %edx,%eax
  801a87:	3b 45 08             	cmp    0x8(%ebp),%eax
  801a8a:	73 07                	jae    801a93 <malloc+0x1fd>
  801a8c:	b8 00 00 00 00       	mov    $0x0,%eax
  801a91:	eb 4b                	jmp    801ade <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801a93:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a98:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801a9b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a9e:	83 ec 0c             	sub    $0xc,%esp
  801aa1:	50                   	push   %eax
  801aa2:	e8 10 fc ff ff       	call   8016b7 <ugetindex>
  801aa7:	83 c4 10             	add    $0x10,%esp
  801aaa:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801aad:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801ab0:	8b 55 08             	mov    0x8(%ebp),%edx
  801ab3:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uheapPageAllocBreak += size;
  801aba:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801ac0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac3:	01 d0                	add    %edx,%eax
  801ac5:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801aca:	83 ec 08             	sub    $0x8,%esp
  801acd:	ff 75 08             	pushl  0x8(%ebp)
  801ad0:	ff 75 d0             	pushl  -0x30(%ebp)
  801ad3:	e8 81 09 00 00       	call   802459 <sys_allocate_user_mem>
  801ad8:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801adb:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801ade:	c9                   	leave  
  801adf:	c3                   	ret    

00801ae0 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801ae0:	55                   	push   %ebp
  801ae1:	89 e5                	mov    %esp,%ebp
  801ae3:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801ae6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae9:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801aec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801aef:	85 c0                	test   %eax,%eax
  801af1:	0f 89 fd 01 00 00    	jns    801cf4 <free+0x214>
  801af7:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801afc:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801aff:	0f 83 ef 01 00 00    	jae    801cf4 <free+0x214>
  801b05:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801b09:	0f 84 e5 01 00 00    	je     801cf4 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801b0f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b12:	50                   	push   %eax
  801b13:	e8 9f fb ff ff       	call   8016b7 <ugetindex>
  801b18:	83 c4 04             	add    $0x4,%esp
  801b1b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801b1e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b21:	8b 04 85 c0 41 a0 00 	mov    0xa041c0(,%eax,4),%eax
  801b28:	85 c0                	test   %eax,%eax
  801b2a:	74 13                	je     801b3f <free+0x5f>
		free_block(virtual_address);
  801b2c:	83 ec 0c             	sub    $0xc,%esp
  801b2f:	ff 75 08             	pushl  0x8(%ebp)
  801b32:	e8 ae 0e 00 00       	call   8029e5 <free_block>
  801b37:	83 c4 10             	add    $0x10,%esp
		return;
  801b3a:	e9 b9 01 00 00       	jmp    801cf8 <free+0x218>
	}
	uint32 size = usz[index];
  801b3f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b42:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b49:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801b4c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b4f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801b52:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801b59:	a1 08 40 80 00       	mov    0x804008,%eax
  801b5e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b61:	eb 1b                	jmp    801b7e <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801b63:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b66:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b69:	73 1e                	jae    801b89 <free+0xa9>
  801b6b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b6e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801b71:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b74:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801b7b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b7e:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801b85:	75 dc                	jne    801b63 <free+0x83>
  801b87:	eb 01                	jmp    801b8a <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801b89:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801b8a:	83 ec 08             	sub    $0x8,%esp
  801b8d:	ff 75 e0             	pushl  -0x20(%ebp)
  801b90:	ff 75 f0             	pushl  -0x10(%ebp)
  801b93:	e8 ea fb ff ff       	call   801782 <uaddgap>
  801b98:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801b9b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b9e:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ba5:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801ba8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bab:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801bb2:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801bb5:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801bbc:	74 55                	je     801c13 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801bbe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bc1:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801bc8:	c1 e8 0c             	shr    $0xc,%eax
  801bcb:	89 c2                	mov    %eax,%edx
  801bcd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bd0:	01 d0                	add    %edx,%eax
  801bd2:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801bd5:	75 3c                	jne    801c13 <free+0x133>
			usz[cur] += usz[nxt];
  801bd7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bda:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801be1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801be4:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801beb:	01 c2                	add    %eax,%edx
  801bed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bf0:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[nxt] = 0;
  801bf7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801bfa:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801c01:	00 00 00 00 
			uremgap(nxt);
  801c05:	83 ec 0c             	sub    $0xc,%esp
  801c08:	ff 75 dc             	pushl  -0x24(%ebp)
  801c0b:	e8 d6 fa ff ff       	call   8016e6 <uremgap>
  801c10:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801c13:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801c1a:	74 5b                	je     801c77 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801c1c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c1f:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801c26:	c1 e8 0c             	shr    $0xc,%eax
  801c29:	89 c2                	mov    %eax,%edx
  801c2b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c2e:	01 d0                	add    %edx,%eax
  801c30:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801c33:	75 42                	jne    801c77 <free+0x197>
			usz[prv] += usz[cur];
  801c35:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c38:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801c3f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c42:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801c49:	01 c2                	add    %eax,%edx
  801c4b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c4e:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[cur] = 0;
  801c55:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c58:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801c5f:	00 00 00 00 
			uremgap(cur);
  801c63:	83 ec 0c             	sub    $0xc,%esp
  801c66:	ff 75 e0             	pushl  -0x20(%ebp)
  801c69:	e8 78 fa ff ff       	call   8016e6 <uremgap>
  801c6e:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801c71:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c74:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801c77:	83 ec 08             	sub    $0x8,%esp
  801c7a:	ff 75 e4             	pushl  -0x1c(%ebp)
  801c7d:	ff 75 ec             	pushl  -0x14(%ebp)
  801c80:	e8 b8 07 00 00       	call   80243d <sys_free_user_mem>
  801c85:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801c88:	eb 5c                	jmp    801ce6 <free+0x206>
		uint32 tmp = ULastGap;
  801c8a:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c8f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c92:	83 ec 0c             	sub    $0xc,%esp
  801c95:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c98:	e8 39 fa ff ff       	call   8016d6 <ugetaddr>
  801c9d:	83 c4 10             	add    $0x10,%esp
  801ca0:	89 c2                	mov    %eax,%edx
  801ca2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ca5:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801cac:	01 c2                	add    %eax,%edx
  801cae:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801cb3:	39 c2                	cmp    %eax,%edx
  801cb5:	75 40                	jne    801cf7 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801cb7:	83 ec 0c             	sub    $0xc,%esp
  801cba:	ff 75 d4             	pushl  -0x2c(%ebp)
  801cbd:	e8 14 fa ff ff       	call   8016d6 <ugetaddr>
  801cc2:	83 c4 10             	add    $0x10,%esp
  801cc5:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801cca:	83 ec 0c             	sub    $0xc,%esp
  801ccd:	ff 75 d4             	pushl  -0x2c(%ebp)
  801cd0:	e8 11 fa ff ff       	call   8016e6 <uremgap>
  801cd5:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801cd8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801cdb:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801ce2:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801ce6:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801ceb:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cf0:	75 98                	jne    801c8a <free+0x1aa>
  801cf2:	eb 04                	jmp    801cf8 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801cf4:	90                   	nop
  801cf5:	eb 01                	jmp    801cf8 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801cf7:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801cf8:	c9                   	leave  
  801cf9:	c3                   	ret    

00801cfa <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801cfa:	55                   	push   %ebp
  801cfb:	89 e5                	mov    %esp,%ebp
  801cfd:	83 ec 38             	sub    $0x38,%esp
  801d00:	8b 45 10             	mov    0x10(%ebp),%eax
  801d03:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d06:	e8 6d f9 ff ff       	call   801678 <uheap_init>
	if (size == 0) return NULL ;
  801d0b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d0f:	75 0a                	jne    801d1b <smalloc+0x21>
  801d11:	b8 00 00 00 00       	mov    $0x0,%eax
  801d16:	e9 93 00 00 00       	jmp    801dae <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801d1b:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801d22:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d25:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d28:	01 d0                	add    %edx,%eax
  801d2a:	48                   	dec    %eax
  801d2b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801d2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d31:	ba 00 00 00 00       	mov    $0x0,%edx
  801d36:	f7 75 f4             	divl   -0xc(%ebp)
  801d39:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d3c:	29 d0                	sub    %edx,%eax
  801d3e:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801d41:	83 ec 0c             	sub    $0xc,%esp
  801d44:	ff 75 ec             	pushl  -0x14(%ebp)
  801d47:	e8 4a fb ff ff       	call   801896 <malloc>
  801d4c:	83 c4 10             	add    $0x10,%esp
  801d4f:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d52:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d56:	75 07                	jne    801d5f <smalloc+0x65>
  801d58:	b8 00 00 00 00       	mov    $0x0,%eax
  801d5d:	eb 4f                	jmp    801dae <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801d5f:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801d63:	ff 75 e8             	pushl  -0x18(%ebp)
  801d66:	50                   	push   %eax
  801d67:	ff 75 0c             	pushl  0xc(%ebp)
  801d6a:	ff 75 08             	pushl  0x8(%ebp)
  801d6d:	e8 87 03 00 00       	call   8020f9 <sys_create_shared_object>
  801d72:	83 c4 10             	add    $0x10,%esp
  801d75:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  801d78:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d7c:	7f 15                	jg     801d93 <smalloc+0x99>
		free(va);
  801d7e:	83 ec 0c             	sub    $0xc,%esp
  801d81:	ff 75 e8             	pushl  -0x18(%ebp)
  801d84:	e8 57 fd ff ff       	call   801ae0 <free>
  801d89:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801d8c:	b8 00 00 00 00       	mov    $0x0,%eax
  801d91:	eb 1b                	jmp    801dae <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  801d93:	83 ec 0c             	sub    $0xc,%esp
  801d96:	ff 75 e8             	pushl  -0x18(%ebp)
  801d99:	e8 19 f9 ff ff       	call   8016b7 <ugetindex>
  801d9e:	83 c4 10             	add    $0x10,%esp
  801da1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801da4:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801dab:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801dae:	c9                   	leave  
  801daf:	c3                   	ret    

00801db0 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801db0:	55                   	push   %ebp
  801db1:	89 e5                	mov    %esp,%ebp
  801db3:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801db6:	e8 bd f8 ff ff       	call   801678 <uheap_init>
	//==============================================================
	int size = 0;
  801dbb:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801dc2:	8b 45 08             	mov    0x8(%ebp),%eax
  801dc5:	83 ec 04             	sub    $0x4,%esp
  801dc8:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801dcb:	52                   	push   %edx
  801dcc:	ff 75 0c             	pushl  0xc(%ebp)
  801dcf:	50                   	push   %eax
  801dd0:	e8 4e 03 00 00       	call   802123 <sys_get_share_info>
  801dd5:	83 c4 10             	add    $0x10,%esp
  801dd8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  801ddb:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ddf:	7f 0a                	jg     801deb <sget+0x3b>
  801de1:	b8 00 00 00 00       	mov    $0x0,%eax
  801de6:	e9 91 00 00 00       	jmp    801e7c <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  801deb:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801df2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801df5:	89 c2                	mov    %eax,%edx
  801df7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dfa:	01 d0                	add    %edx,%eax
  801dfc:	48                   	dec    %eax
  801dfd:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801e00:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e03:	ba 00 00 00 00       	mov    $0x0,%edx
  801e08:	f7 75 f0             	divl   -0x10(%ebp)
  801e0b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e0e:	29 d0                	sub    %edx,%eax
  801e10:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801e13:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e16:	83 ec 0c             	sub    $0xc,%esp
  801e19:	50                   	push   %eax
  801e1a:	e8 77 fa ff ff       	call   801896 <malloc>
  801e1f:	83 c4 10             	add    $0x10,%esp
  801e22:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801e25:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801e29:	75 07                	jne    801e32 <sget+0x82>
  801e2b:	b8 00 00 00 00       	mov    $0x0,%eax
  801e30:	eb 4a                	jmp    801e7c <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  801e32:	83 ec 08             	sub    $0x8,%esp
  801e35:	ff 75 e8             	pushl  -0x18(%ebp)
  801e38:	ff 75 f4             	pushl  -0xc(%ebp)
  801e3b:	e8 01 03 00 00       	call   802141 <sys_get_shared_object>
  801e40:	83 c4 10             	add    $0x10,%esp
  801e43:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  801e46:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801e4a:	74 15                	je     801e61 <sget+0xb1>
		free(va);
  801e4c:	83 ec 0c             	sub    $0xc,%esp
  801e4f:	ff 75 e8             	pushl  -0x18(%ebp)
  801e52:	e8 89 fc ff ff       	call   801ae0 <free>
  801e57:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801e5a:	b8 00 00 00 00       	mov    $0x0,%eax
  801e5f:	eb 1b                	jmp    801e7c <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  801e61:	83 ec 0c             	sub    $0xc,%esp
  801e64:	ff 75 e8             	pushl  -0x18(%ebp)
  801e67:	e8 4b f8 ff ff       	call   8016b7 <ugetindex>
  801e6c:	83 c4 10             	add    $0x10,%esp
  801e6f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e72:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801e79:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801e7c:	c9                   	leave  
  801e7d:	c3                   	ret    

00801e7e <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801e7e:	55                   	push   %ebp
  801e7f:	89 e5                	mov    %esp,%ebp
  801e81:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  801e84:	8b 45 08             	mov    0x8(%ebp),%eax
  801e87:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801e8a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e8d:	85 c0                	test   %eax,%eax
  801e8f:	79 6b                	jns    801efc <sfree+0x7e>
  801e91:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801e96:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801e99:	73 61                	jae    801efc <sfree+0x7e>
  801e9b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e9e:	25 ff 0f 00 00       	and    $0xfff,%eax
  801ea3:	85 c0                	test   %eax,%eax
  801ea5:	75 55                	jne    801efc <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  801ea7:	ff 75 08             	pushl  0x8(%ebp)
  801eaa:	e8 08 f8 ff ff       	call   8016b7 <ugetindex>
  801eaf:	83 c4 04             	add    $0x4,%esp
  801eb2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  801eb5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eb8:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ebf:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801ec2:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801ec6:	74 37                	je     801eff <sfree+0x81>
  801ec8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ecb:	83 ec 08             	sub    $0x8,%esp
  801ece:	ff 75 08             	pushl  0x8(%ebp)
  801ed1:	50                   	push   %eax
  801ed2:	e8 87 02 00 00       	call   80215e <sys_delete_shared_object>
  801ed7:	83 c4 10             	add    $0x10,%esp
  801eda:	85 c0                	test   %eax,%eax
  801edc:	75 21                	jne    801eff <sfree+0x81>
	Shared_ID[i]=0;
  801ede:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee1:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801ee8:	00 00 00 00 
	free(virtual_address);
  801eec:	83 ec 0c             	sub    $0xc,%esp
  801eef:	ff 75 08             	pushl  0x8(%ebp)
  801ef2:	e8 e9 fb ff ff       	call   801ae0 <free>
  801ef7:	83 c4 10             	add    $0x10,%esp
  801efa:	eb 04                	jmp    801f00 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801efc:	90                   	nop
  801efd:	eb 01                	jmp    801f00 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801eff:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  801f00:	c9                   	leave  
  801f01:	c3                   	ret    

00801f02 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801f02:	55                   	push   %ebp
  801f03:	89 e5                	mov    %esp,%ebp
  801f05:	57                   	push   %edi
  801f06:	56                   	push   %esi
  801f07:	53                   	push   %ebx
  801f08:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801f0b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f0e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f11:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801f14:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801f17:	8b 7d 18             	mov    0x18(%ebp),%edi
  801f1a:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801f1d:	cd 30                	int    $0x30
  801f1f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801f22:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801f25:	83 c4 10             	add    $0x10,%esp
  801f28:	5b                   	pop    %ebx
  801f29:	5e                   	pop    %esi
  801f2a:	5f                   	pop    %edi
  801f2b:	5d                   	pop    %ebp
  801f2c:	c3                   	ret    

00801f2d <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801f2d:	55                   	push   %ebp
  801f2e:	89 e5                	mov    %esp,%ebp
  801f30:	83 ec 04             	sub    $0x4,%esp
  801f33:	8b 45 10             	mov    0x10(%ebp),%eax
  801f36:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801f39:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f3c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f40:	8b 45 08             	mov    0x8(%ebp),%eax
  801f43:	6a 00                	push   $0x0
  801f45:	51                   	push   %ecx
  801f46:	52                   	push   %edx
  801f47:	ff 75 0c             	pushl  0xc(%ebp)
  801f4a:	50                   	push   %eax
  801f4b:	6a 00                	push   $0x0
  801f4d:	e8 b0 ff ff ff       	call   801f02 <syscall>
  801f52:	83 c4 18             	add    $0x18,%esp
}
  801f55:	90                   	nop
  801f56:	c9                   	leave  
  801f57:	c3                   	ret    

00801f58 <sys_cgetc>:

int
sys_cgetc(void)
{
  801f58:	55                   	push   %ebp
  801f59:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801f5b:	6a 00                	push   $0x0
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 00                	push   $0x0
  801f61:	6a 00                	push   $0x0
  801f63:	6a 00                	push   $0x0
  801f65:	6a 02                	push   $0x2
  801f67:	e8 96 ff ff ff       	call   801f02 <syscall>
  801f6c:	83 c4 18             	add    $0x18,%esp
}
  801f6f:	c9                   	leave  
  801f70:	c3                   	ret    

00801f71 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801f71:	55                   	push   %ebp
  801f72:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801f74:	6a 00                	push   $0x0
  801f76:	6a 00                	push   $0x0
  801f78:	6a 00                	push   $0x0
  801f7a:	6a 00                	push   $0x0
  801f7c:	6a 00                	push   $0x0
  801f7e:	6a 03                	push   $0x3
  801f80:	e8 7d ff ff ff       	call   801f02 <syscall>
  801f85:	83 c4 18             	add    $0x18,%esp
}
  801f88:	90                   	nop
  801f89:	c9                   	leave  
  801f8a:	c3                   	ret    

00801f8b <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801f8b:	55                   	push   %ebp
  801f8c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801f8e:	6a 00                	push   $0x0
  801f90:	6a 00                	push   $0x0
  801f92:	6a 00                	push   $0x0
  801f94:	6a 00                	push   $0x0
  801f96:	6a 00                	push   $0x0
  801f98:	6a 04                	push   $0x4
  801f9a:	e8 63 ff ff ff       	call   801f02 <syscall>
  801f9f:	83 c4 18             	add    $0x18,%esp
}
  801fa2:	90                   	nop
  801fa3:	c9                   	leave  
  801fa4:	c3                   	ret    

00801fa5 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801fa5:	55                   	push   %ebp
  801fa6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801fa8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fab:	8b 45 08             	mov    0x8(%ebp),%eax
  801fae:	6a 00                	push   $0x0
  801fb0:	6a 00                	push   $0x0
  801fb2:	6a 00                	push   $0x0
  801fb4:	52                   	push   %edx
  801fb5:	50                   	push   %eax
  801fb6:	6a 08                	push   $0x8
  801fb8:	e8 45 ff ff ff       	call   801f02 <syscall>
  801fbd:	83 c4 18             	add    $0x18,%esp
}
  801fc0:	c9                   	leave  
  801fc1:	c3                   	ret    

00801fc2 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801fc2:	55                   	push   %ebp
  801fc3:	89 e5                	mov    %esp,%ebp
  801fc5:	56                   	push   %esi
  801fc6:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801fc7:	8b 75 18             	mov    0x18(%ebp),%esi
  801fca:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801fcd:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801fd0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fd3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd6:	56                   	push   %esi
  801fd7:	53                   	push   %ebx
  801fd8:	51                   	push   %ecx
  801fd9:	52                   	push   %edx
  801fda:	50                   	push   %eax
  801fdb:	6a 09                	push   $0x9
  801fdd:	e8 20 ff ff ff       	call   801f02 <syscall>
  801fe2:	83 c4 18             	add    $0x18,%esp
}
  801fe5:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801fe8:	5b                   	pop    %ebx
  801fe9:	5e                   	pop    %esi
  801fea:	5d                   	pop    %ebp
  801feb:	c3                   	ret    

00801fec <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801fec:	55                   	push   %ebp
  801fed:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801fef:	6a 00                	push   $0x0
  801ff1:	6a 00                	push   $0x0
  801ff3:	6a 00                	push   $0x0
  801ff5:	6a 00                	push   $0x0
  801ff7:	ff 75 08             	pushl  0x8(%ebp)
  801ffa:	6a 0a                	push   $0xa
  801ffc:	e8 01 ff ff ff       	call   801f02 <syscall>
  802001:	83 c4 18             	add    $0x18,%esp
}
  802004:	c9                   	leave  
  802005:	c3                   	ret    

00802006 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802006:	55                   	push   %ebp
  802007:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802009:	6a 00                	push   $0x0
  80200b:	6a 00                	push   $0x0
  80200d:	6a 00                	push   $0x0
  80200f:	ff 75 0c             	pushl  0xc(%ebp)
  802012:	ff 75 08             	pushl  0x8(%ebp)
  802015:	6a 0b                	push   $0xb
  802017:	e8 e6 fe ff ff       	call   801f02 <syscall>
  80201c:	83 c4 18             	add    $0x18,%esp
}
  80201f:	c9                   	leave  
  802020:	c3                   	ret    

00802021 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802021:	55                   	push   %ebp
  802022:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802024:	6a 00                	push   $0x0
  802026:	6a 00                	push   $0x0
  802028:	6a 00                	push   $0x0
  80202a:	6a 00                	push   $0x0
  80202c:	6a 00                	push   $0x0
  80202e:	6a 0c                	push   $0xc
  802030:	e8 cd fe ff ff       	call   801f02 <syscall>
  802035:	83 c4 18             	add    $0x18,%esp
}
  802038:	c9                   	leave  
  802039:	c3                   	ret    

0080203a <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80203a:	55                   	push   %ebp
  80203b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80203d:	6a 00                	push   $0x0
  80203f:	6a 00                	push   $0x0
  802041:	6a 00                	push   $0x0
  802043:	6a 00                	push   $0x0
  802045:	6a 00                	push   $0x0
  802047:	6a 0d                	push   $0xd
  802049:	e8 b4 fe ff ff       	call   801f02 <syscall>
  80204e:	83 c4 18             	add    $0x18,%esp
}
  802051:	c9                   	leave  
  802052:	c3                   	ret    

00802053 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802053:	55                   	push   %ebp
  802054:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802056:	6a 00                	push   $0x0
  802058:	6a 00                	push   $0x0
  80205a:	6a 00                	push   $0x0
  80205c:	6a 00                	push   $0x0
  80205e:	6a 00                	push   $0x0
  802060:	6a 0e                	push   $0xe
  802062:	e8 9b fe ff ff       	call   801f02 <syscall>
  802067:	83 c4 18             	add    $0x18,%esp
}
  80206a:	c9                   	leave  
  80206b:	c3                   	ret    

0080206c <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80206c:	55                   	push   %ebp
  80206d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80206f:	6a 00                	push   $0x0
  802071:	6a 00                	push   $0x0
  802073:	6a 00                	push   $0x0
  802075:	6a 00                	push   $0x0
  802077:	6a 00                	push   $0x0
  802079:	6a 0f                	push   $0xf
  80207b:	e8 82 fe ff ff       	call   801f02 <syscall>
  802080:	83 c4 18             	add    $0x18,%esp
}
  802083:	c9                   	leave  
  802084:	c3                   	ret    

00802085 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802085:	55                   	push   %ebp
  802086:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802088:	6a 00                	push   $0x0
  80208a:	6a 00                	push   $0x0
  80208c:	6a 00                	push   $0x0
  80208e:	6a 00                	push   $0x0
  802090:	ff 75 08             	pushl  0x8(%ebp)
  802093:	6a 10                	push   $0x10
  802095:	e8 68 fe ff ff       	call   801f02 <syscall>
  80209a:	83 c4 18             	add    $0x18,%esp
}
  80209d:	c9                   	leave  
  80209e:	c3                   	ret    

0080209f <sys_scarce_memory>:

void sys_scarce_memory()
{
  80209f:	55                   	push   %ebp
  8020a0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8020a2:	6a 00                	push   $0x0
  8020a4:	6a 00                	push   $0x0
  8020a6:	6a 00                	push   $0x0
  8020a8:	6a 00                	push   $0x0
  8020aa:	6a 00                	push   $0x0
  8020ac:	6a 11                	push   $0x11
  8020ae:	e8 4f fe ff ff       	call   801f02 <syscall>
  8020b3:	83 c4 18             	add    $0x18,%esp
}
  8020b6:	90                   	nop
  8020b7:	c9                   	leave  
  8020b8:	c3                   	ret    

008020b9 <sys_cputc>:

void
sys_cputc(const char c)
{
  8020b9:	55                   	push   %ebp
  8020ba:	89 e5                	mov    %esp,%ebp
  8020bc:	83 ec 04             	sub    $0x4,%esp
  8020bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8020c2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8020c5:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8020c9:	6a 00                	push   $0x0
  8020cb:	6a 00                	push   $0x0
  8020cd:	6a 00                	push   $0x0
  8020cf:	6a 00                	push   $0x0
  8020d1:	50                   	push   %eax
  8020d2:	6a 01                	push   $0x1
  8020d4:	e8 29 fe ff ff       	call   801f02 <syscall>
  8020d9:	83 c4 18             	add    $0x18,%esp
}
  8020dc:	90                   	nop
  8020dd:	c9                   	leave  
  8020de:	c3                   	ret    

008020df <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8020df:	55                   	push   %ebp
  8020e0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8020e2:	6a 00                	push   $0x0
  8020e4:	6a 00                	push   $0x0
  8020e6:	6a 00                	push   $0x0
  8020e8:	6a 00                	push   $0x0
  8020ea:	6a 00                	push   $0x0
  8020ec:	6a 14                	push   $0x14
  8020ee:	e8 0f fe ff ff       	call   801f02 <syscall>
  8020f3:	83 c4 18             	add    $0x18,%esp
}
  8020f6:	90                   	nop
  8020f7:	c9                   	leave  
  8020f8:	c3                   	ret    

008020f9 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8020f9:	55                   	push   %ebp
  8020fa:	89 e5                	mov    %esp,%ebp
  8020fc:	83 ec 04             	sub    $0x4,%esp
  8020ff:	8b 45 10             	mov    0x10(%ebp),%eax
  802102:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802105:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802108:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80210c:	8b 45 08             	mov    0x8(%ebp),%eax
  80210f:	6a 00                	push   $0x0
  802111:	51                   	push   %ecx
  802112:	52                   	push   %edx
  802113:	ff 75 0c             	pushl  0xc(%ebp)
  802116:	50                   	push   %eax
  802117:	6a 15                	push   $0x15
  802119:	e8 e4 fd ff ff       	call   801f02 <syscall>
  80211e:	83 c4 18             	add    $0x18,%esp
}
  802121:	c9                   	leave  
  802122:	c3                   	ret    

00802123 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802123:	55                   	push   %ebp
  802124:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802126:	8b 55 10             	mov    0x10(%ebp),%edx
  802129:	8b 45 0c             	mov    0xc(%ebp),%eax
  80212c:	6a 00                	push   $0x0
  80212e:	6a 00                	push   $0x0
  802130:	52                   	push   %edx
  802131:	50                   	push   %eax
  802132:	ff 75 08             	pushl  0x8(%ebp)
  802135:	6a 16                	push   $0x16
  802137:	e8 c6 fd ff ff       	call   801f02 <syscall>
  80213c:	83 c4 18             	add    $0x18,%esp
}
  80213f:	c9                   	leave  
  802140:	c3                   	ret    

00802141 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802141:	55                   	push   %ebp
  802142:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802144:	8b 55 0c             	mov    0xc(%ebp),%edx
  802147:	8b 45 08             	mov    0x8(%ebp),%eax
  80214a:	6a 00                	push   $0x0
  80214c:	6a 00                	push   $0x0
  80214e:	6a 00                	push   $0x0
  802150:	52                   	push   %edx
  802151:	50                   	push   %eax
  802152:	6a 17                	push   $0x17
  802154:	e8 a9 fd ff ff       	call   801f02 <syscall>
  802159:	83 c4 18             	add    $0x18,%esp
}
  80215c:	c9                   	leave  
  80215d:	c3                   	ret    

0080215e <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80215e:	55                   	push   %ebp
  80215f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802161:	8b 55 0c             	mov    0xc(%ebp),%edx
  802164:	8b 45 08             	mov    0x8(%ebp),%eax
  802167:	6a 00                	push   $0x0
  802169:	6a 00                	push   $0x0
  80216b:	6a 00                	push   $0x0
  80216d:	52                   	push   %edx
  80216e:	50                   	push   %eax
  80216f:	6a 18                	push   $0x18
  802171:	e8 8c fd ff ff       	call   801f02 <syscall>
  802176:	83 c4 18             	add    $0x18,%esp
}
  802179:	c9                   	leave  
  80217a:	c3                   	ret    

0080217b <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80217b:	55                   	push   %ebp
  80217c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80217e:	8b 45 08             	mov    0x8(%ebp),%eax
  802181:	6a 00                	push   $0x0
  802183:	ff 75 14             	pushl  0x14(%ebp)
  802186:	ff 75 10             	pushl  0x10(%ebp)
  802189:	ff 75 0c             	pushl  0xc(%ebp)
  80218c:	50                   	push   %eax
  80218d:	6a 19                	push   $0x19
  80218f:	e8 6e fd ff ff       	call   801f02 <syscall>
  802194:	83 c4 18             	add    $0x18,%esp
}
  802197:	c9                   	leave  
  802198:	c3                   	ret    

00802199 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802199:	55                   	push   %ebp
  80219a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80219c:	8b 45 08             	mov    0x8(%ebp),%eax
  80219f:	6a 00                	push   $0x0
  8021a1:	6a 00                	push   $0x0
  8021a3:	6a 00                	push   $0x0
  8021a5:	6a 00                	push   $0x0
  8021a7:	50                   	push   %eax
  8021a8:	6a 1a                	push   $0x1a
  8021aa:	e8 53 fd ff ff       	call   801f02 <syscall>
  8021af:	83 c4 18             	add    $0x18,%esp
}
  8021b2:	90                   	nop
  8021b3:	c9                   	leave  
  8021b4:	c3                   	ret    

008021b5 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8021b5:	55                   	push   %ebp
  8021b6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8021b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8021bb:	6a 00                	push   $0x0
  8021bd:	6a 00                	push   $0x0
  8021bf:	6a 00                	push   $0x0
  8021c1:	6a 00                	push   $0x0
  8021c3:	50                   	push   %eax
  8021c4:	6a 1b                	push   $0x1b
  8021c6:	e8 37 fd ff ff       	call   801f02 <syscall>
  8021cb:	83 c4 18             	add    $0x18,%esp
}
  8021ce:	c9                   	leave  
  8021cf:	c3                   	ret    

008021d0 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8021d0:	55                   	push   %ebp
  8021d1:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8021d3:	6a 00                	push   $0x0
  8021d5:	6a 00                	push   $0x0
  8021d7:	6a 00                	push   $0x0
  8021d9:	6a 00                	push   $0x0
  8021db:	6a 00                	push   $0x0
  8021dd:	6a 05                	push   $0x5
  8021df:	e8 1e fd ff ff       	call   801f02 <syscall>
  8021e4:	83 c4 18             	add    $0x18,%esp
}
  8021e7:	c9                   	leave  
  8021e8:	c3                   	ret    

008021e9 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8021e9:	55                   	push   %ebp
  8021ea:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8021ec:	6a 00                	push   $0x0
  8021ee:	6a 00                	push   $0x0
  8021f0:	6a 00                	push   $0x0
  8021f2:	6a 00                	push   $0x0
  8021f4:	6a 00                	push   $0x0
  8021f6:	6a 06                	push   $0x6
  8021f8:	e8 05 fd ff ff       	call   801f02 <syscall>
  8021fd:	83 c4 18             	add    $0x18,%esp
}
  802200:	c9                   	leave  
  802201:	c3                   	ret    

00802202 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802202:	55                   	push   %ebp
  802203:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802205:	6a 00                	push   $0x0
  802207:	6a 00                	push   $0x0
  802209:	6a 00                	push   $0x0
  80220b:	6a 00                	push   $0x0
  80220d:	6a 00                	push   $0x0
  80220f:	6a 07                	push   $0x7
  802211:	e8 ec fc ff ff       	call   801f02 <syscall>
  802216:	83 c4 18             	add    $0x18,%esp
}
  802219:	c9                   	leave  
  80221a:	c3                   	ret    

0080221b <sys_exit_env>:


void sys_exit_env(void)
{
  80221b:	55                   	push   %ebp
  80221c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80221e:	6a 00                	push   $0x0
  802220:	6a 00                	push   $0x0
  802222:	6a 00                	push   $0x0
  802224:	6a 00                	push   $0x0
  802226:	6a 00                	push   $0x0
  802228:	6a 1c                	push   $0x1c
  80222a:	e8 d3 fc ff ff       	call   801f02 <syscall>
  80222f:	83 c4 18             	add    $0x18,%esp
}
  802232:	90                   	nop
  802233:	c9                   	leave  
  802234:	c3                   	ret    

00802235 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802235:	55                   	push   %ebp
  802236:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802238:	6a 00                	push   $0x0
  80223a:	6a 00                	push   $0x0
  80223c:	ff 75 10             	pushl  0x10(%ebp)
  80223f:	ff 75 0c             	pushl  0xc(%ebp)
  802242:	ff 75 08             	pushl  0x8(%ebp)
  802245:	6a 13                	push   $0x13
  802247:	e8 b6 fc ff ff       	call   801f02 <syscall>
  80224c:	83 c4 18             	add    $0x18,%esp
	return ;
  80224f:	90                   	nop
}
  802250:	c9                   	leave  
  802251:	c3                   	ret    

00802252 <sys_rcr2>:
uint32 sys_rcr2()
{
  802252:	55                   	push   %ebp
  802253:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802255:	6a 00                	push   $0x0
  802257:	6a 00                	push   $0x0
  802259:	6a 00                	push   $0x0
  80225b:	6a 00                	push   $0x0
  80225d:	6a 00                	push   $0x0
  80225f:	6a 1e                	push   $0x1e
  802261:	e8 9c fc ff ff       	call   801f02 <syscall>
  802266:	83 c4 18             	add    $0x18,%esp
}
  802269:	c9                   	leave  
  80226a:	c3                   	ret    

0080226b <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80226b:	55                   	push   %ebp
  80226c:	89 e5                	mov    %esp,%ebp
  80226e:	83 ec 04             	sub    $0x4,%esp
  802271:	8b 45 08             	mov    0x8(%ebp),%eax
  802274:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802277:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80227b:	6a 00                	push   $0x0
  80227d:	6a 00                	push   $0x0
  80227f:	6a 00                	push   $0x0
  802281:	6a 00                	push   $0x0
  802283:	50                   	push   %eax
  802284:	6a 1f                	push   $0x1f
  802286:	e8 77 fc ff ff       	call   801f02 <syscall>
  80228b:	83 c4 18             	add    $0x18,%esp
	return ;
  80228e:	90                   	nop
}
  80228f:	c9                   	leave  
  802290:	c3                   	ret    

00802291 <rsttst>:
void rsttst()
{
  802291:	55                   	push   %ebp
  802292:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802294:	6a 00                	push   $0x0
  802296:	6a 00                	push   $0x0
  802298:	6a 00                	push   $0x0
  80229a:	6a 00                	push   $0x0
  80229c:	6a 00                	push   $0x0
  80229e:	6a 21                	push   $0x21
  8022a0:	e8 5d fc ff ff       	call   801f02 <syscall>
  8022a5:	83 c4 18             	add    $0x18,%esp
	return ;
  8022a8:	90                   	nop
}
  8022a9:	c9                   	leave  
  8022aa:	c3                   	ret    

008022ab <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8022ab:	55                   	push   %ebp
  8022ac:	89 e5                	mov    %esp,%ebp
  8022ae:	83 ec 04             	sub    $0x4,%esp
  8022b1:	8b 45 14             	mov    0x14(%ebp),%eax
  8022b4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8022b7:	8b 55 18             	mov    0x18(%ebp),%edx
  8022ba:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8022be:	52                   	push   %edx
  8022bf:	50                   	push   %eax
  8022c0:	ff 75 10             	pushl  0x10(%ebp)
  8022c3:	ff 75 0c             	pushl  0xc(%ebp)
  8022c6:	ff 75 08             	pushl  0x8(%ebp)
  8022c9:	6a 20                	push   $0x20
  8022cb:	e8 32 fc ff ff       	call   801f02 <syscall>
  8022d0:	83 c4 18             	add    $0x18,%esp
	return ;
  8022d3:	90                   	nop
}
  8022d4:	c9                   	leave  
  8022d5:	c3                   	ret    

008022d6 <chktst>:
void chktst(uint32 n)
{
  8022d6:	55                   	push   %ebp
  8022d7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8022d9:	6a 00                	push   $0x0
  8022db:	6a 00                	push   $0x0
  8022dd:	6a 00                	push   $0x0
  8022df:	6a 00                	push   $0x0
  8022e1:	ff 75 08             	pushl  0x8(%ebp)
  8022e4:	6a 22                	push   $0x22
  8022e6:	e8 17 fc ff ff       	call   801f02 <syscall>
  8022eb:	83 c4 18             	add    $0x18,%esp
	return ;
  8022ee:	90                   	nop
}
  8022ef:	c9                   	leave  
  8022f0:	c3                   	ret    

008022f1 <inctst>:

void inctst()
{
  8022f1:	55                   	push   %ebp
  8022f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8022f4:	6a 00                	push   $0x0
  8022f6:	6a 00                	push   $0x0
  8022f8:	6a 00                	push   $0x0
  8022fa:	6a 00                	push   $0x0
  8022fc:	6a 00                	push   $0x0
  8022fe:	6a 23                	push   $0x23
  802300:	e8 fd fb ff ff       	call   801f02 <syscall>
  802305:	83 c4 18             	add    $0x18,%esp
	return ;
  802308:	90                   	nop
}
  802309:	c9                   	leave  
  80230a:	c3                   	ret    

0080230b <gettst>:
uint32 gettst()
{
  80230b:	55                   	push   %ebp
  80230c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80230e:	6a 00                	push   $0x0
  802310:	6a 00                	push   $0x0
  802312:	6a 00                	push   $0x0
  802314:	6a 00                	push   $0x0
  802316:	6a 00                	push   $0x0
  802318:	6a 24                	push   $0x24
  80231a:	e8 e3 fb ff ff       	call   801f02 <syscall>
  80231f:	83 c4 18             	add    $0x18,%esp
}
  802322:	c9                   	leave  
  802323:	c3                   	ret    

00802324 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802324:	55                   	push   %ebp
  802325:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802327:	6a 00                	push   $0x0
  802329:	6a 00                	push   $0x0
  80232b:	6a 00                	push   $0x0
  80232d:	6a 00                	push   $0x0
  80232f:	6a 00                	push   $0x0
  802331:	6a 25                	push   $0x25
  802333:	e8 ca fb ff ff       	call   801f02 <syscall>
  802338:	83 c4 18             	add    $0x18,%esp
  80233b:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802340:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802345:	c9                   	leave  
  802346:	c3                   	ret    

00802347 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802347:	55                   	push   %ebp
  802348:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80234a:	8b 45 08             	mov    0x8(%ebp),%eax
  80234d:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802352:	6a 00                	push   $0x0
  802354:	6a 00                	push   $0x0
  802356:	6a 00                	push   $0x0
  802358:	6a 00                	push   $0x0
  80235a:	ff 75 08             	pushl  0x8(%ebp)
  80235d:	6a 26                	push   $0x26
  80235f:	e8 9e fb ff ff       	call   801f02 <syscall>
  802364:	83 c4 18             	add    $0x18,%esp
	return ;
  802367:	90                   	nop
}
  802368:	c9                   	leave  
  802369:	c3                   	ret    

0080236a <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80236a:	55                   	push   %ebp
  80236b:	89 e5                	mov    %esp,%ebp
  80236d:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80236e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802371:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802374:	8b 55 0c             	mov    0xc(%ebp),%edx
  802377:	8b 45 08             	mov    0x8(%ebp),%eax
  80237a:	6a 00                	push   $0x0
  80237c:	53                   	push   %ebx
  80237d:	51                   	push   %ecx
  80237e:	52                   	push   %edx
  80237f:	50                   	push   %eax
  802380:	6a 27                	push   $0x27
  802382:	e8 7b fb ff ff       	call   801f02 <syscall>
  802387:	83 c4 18             	add    $0x18,%esp
}
  80238a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80238d:	c9                   	leave  
  80238e:	c3                   	ret    

0080238f <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80238f:	55                   	push   %ebp
  802390:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802392:	8b 55 0c             	mov    0xc(%ebp),%edx
  802395:	8b 45 08             	mov    0x8(%ebp),%eax
  802398:	6a 00                	push   $0x0
  80239a:	6a 00                	push   $0x0
  80239c:	6a 00                	push   $0x0
  80239e:	52                   	push   %edx
  80239f:	50                   	push   %eax
  8023a0:	6a 28                	push   $0x28
  8023a2:	e8 5b fb ff ff       	call   801f02 <syscall>
  8023a7:	83 c4 18             	add    $0x18,%esp
}
  8023aa:	c9                   	leave  
  8023ab:	c3                   	ret    

008023ac <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8023ac:	55                   	push   %ebp
  8023ad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8023af:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8023b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8023b8:	6a 00                	push   $0x0
  8023ba:	51                   	push   %ecx
  8023bb:	ff 75 10             	pushl  0x10(%ebp)
  8023be:	52                   	push   %edx
  8023bf:	50                   	push   %eax
  8023c0:	6a 29                	push   $0x29
  8023c2:	e8 3b fb ff ff       	call   801f02 <syscall>
  8023c7:	83 c4 18             	add    $0x18,%esp
}
  8023ca:	c9                   	leave  
  8023cb:	c3                   	ret    

008023cc <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8023cc:	55                   	push   %ebp
  8023cd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8023cf:	6a 00                	push   $0x0
  8023d1:	6a 00                	push   $0x0
  8023d3:	ff 75 10             	pushl  0x10(%ebp)
  8023d6:	ff 75 0c             	pushl  0xc(%ebp)
  8023d9:	ff 75 08             	pushl  0x8(%ebp)
  8023dc:	6a 12                	push   $0x12
  8023de:	e8 1f fb ff ff       	call   801f02 <syscall>
  8023e3:	83 c4 18             	add    $0x18,%esp
	return ;
  8023e6:	90                   	nop
}
  8023e7:	c9                   	leave  
  8023e8:	c3                   	ret    

008023e9 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8023e9:	55                   	push   %ebp
  8023ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8023ec:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f2:	6a 00                	push   $0x0
  8023f4:	6a 00                	push   $0x0
  8023f6:	6a 00                	push   $0x0
  8023f8:	52                   	push   %edx
  8023f9:	50                   	push   %eax
  8023fa:	6a 2a                	push   $0x2a
  8023fc:	e8 01 fb ff ff       	call   801f02 <syscall>
  802401:	83 c4 18             	add    $0x18,%esp
	return;
  802404:	90                   	nop
}
  802405:	c9                   	leave  
  802406:	c3                   	ret    

00802407 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802407:	55                   	push   %ebp
  802408:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80240a:	6a 00                	push   $0x0
  80240c:	6a 00                	push   $0x0
  80240e:	6a 00                	push   $0x0
  802410:	6a 00                	push   $0x0
  802412:	6a 00                	push   $0x0
  802414:	6a 2b                	push   $0x2b
  802416:	e8 e7 fa ff ff       	call   801f02 <syscall>
  80241b:	83 c4 18             	add    $0x18,%esp
}
  80241e:	c9                   	leave  
  80241f:	c3                   	ret    

00802420 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802420:	55                   	push   %ebp
  802421:	89 e5                	mov    %esp,%ebp
  802423:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802426:	83 ec 04             	sub    $0x4,%esp
  802429:	68 88 3a 80 00       	push   $0x803a88
  80242e:	68 0a 01 00 00       	push   $0x10a
  802433:	68 98 3a 80 00       	push   $0x803a98
  802438:	e8 88 e0 ff ff       	call   8004c5 <_panic>

0080243d <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80243d:	55                   	push   %ebp
  80243e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802440:	6a 00                	push   $0x0
  802442:	6a 00                	push   $0x0
  802444:	6a 00                	push   $0x0
  802446:	ff 75 0c             	pushl  0xc(%ebp)
  802449:	ff 75 08             	pushl  0x8(%ebp)
  80244c:	6a 33                	push   $0x33
  80244e:	e8 af fa ff ff       	call   801f02 <syscall>
  802453:	83 c4 18             	add    $0x18,%esp
	return;
  802456:	90                   	nop
}
  802457:	c9                   	leave  
  802458:	c3                   	ret    

00802459 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802459:	55                   	push   %ebp
  80245a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80245c:	6a 00                	push   $0x0
  80245e:	6a 00                	push   $0x0
  802460:	6a 00                	push   $0x0
  802462:	ff 75 0c             	pushl  0xc(%ebp)
  802465:	ff 75 08             	pushl  0x8(%ebp)
  802468:	6a 34                	push   $0x34
  80246a:	e8 93 fa ff ff       	call   801f02 <syscall>
  80246f:	83 c4 18             	add    $0x18,%esp
	return ;
  802472:	90                   	nop
}
  802473:	c9                   	leave  
  802474:	c3                   	ret    

00802475 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802475:	55                   	push   %ebp
  802476:	89 e5                	mov    %esp,%ebp
  802478:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80247b:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802482:	eb 36                	jmp    8024ba <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802484:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802487:	c1 e0 04             	shl    $0x4,%eax
  80248a:	05 60 40 80 00       	add    $0x804060,%eax
  80248f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802495:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802498:	c1 e0 04             	shl    $0x4,%eax
  80249b:	05 64 40 80 00       	add    $0x804064,%eax
  8024a0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8024a6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8024a9:	c1 e0 04             	shl    $0x4,%eax
  8024ac:	05 6c 40 80 00       	add    $0x80406c,%eax
  8024b1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8024b7:	ff 45 fc             	incl   -0x4(%ebp)
  8024ba:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8024be:	7e c4                	jle    802484 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8024c0:	90                   	nop
  8024c1:	c9                   	leave  
  8024c2:	c3                   	ret    

008024c3 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8024c3:	55                   	push   %ebp
  8024c4:	89 e5                	mov    %esp,%ebp
  8024c6:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8024c9:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8024d0:	eb 24                	jmp    8024f6 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8024d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024d5:	c1 e0 04             	shl    $0x4,%eax
  8024d8:	05 6c 40 80 00       	add    $0x80406c,%eax
  8024dd:	8b 00                	mov    (%eax),%eax
  8024df:	83 ec 04             	sub    $0x4,%esp
  8024e2:	50                   	push   %eax
  8024e3:	ff 75 f4             	pushl  -0xc(%ebp)
  8024e6:	68 a8 3a 80 00       	push   $0x803aa8
  8024eb:	e8 a3 e2 ff ff       	call   800793 <cprintf>
  8024f0:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8024f3:	ff 45 f4             	incl   -0xc(%ebp)
  8024f6:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8024fa:	7e d6                	jle    8024d2 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8024fc:	90                   	nop
  8024fd:	c9                   	leave  
  8024fe:	c3                   	ret    

008024ff <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8024ff:	55                   	push   %ebp
  802500:	89 e5                	mov    %esp,%ebp
  802502:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802505:	8b 45 08             	mov    0x8(%ebp),%eax
  802508:	83 e8 0a             	sub    $0xa,%eax
  80250b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  80250e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802511:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802514:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802517:	8a 00                	mov    (%eax),%al
  802519:	0f b6 c0             	movzbl %al,%eax
  80251c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  80251f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802522:	ba 01 00 00 00       	mov    $0x1,%edx
  802527:	88 c1                	mov    %al,%cl
  802529:	d3 e2                	shl    %cl,%edx
  80252b:	89 d0                	mov    %edx,%eax

}
  80252d:	c9                   	leave  
  80252e:	c3                   	ret    

0080252f <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  80252f:	55                   	push   %ebp
  802530:	89 e5                	mov    %esp,%ebp
  802532:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802535:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802539:	75 0a                	jne    802545 <alloc_block+0x16>
  80253b:	b8 00 00 00 00       	mov    $0x0,%eax
  802540:	e9 9e 04 00 00       	jmp    8029e3 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802545:	8b 45 08             	mov    0x8(%ebp),%eax
  802548:	83 c0 0a             	add    $0xa,%eax
  80254b:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80254e:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802555:	eb 1e                	jmp    802575 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802557:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80255a:	ba 01 00 00 00       	mov    $0x1,%edx
  80255f:	88 c1                	mov    %al,%cl
  802561:	d3 e2                	shl    %cl,%edx
  802563:	89 d0                	mov    %edx,%eax
  802565:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802568:	72 08                	jb     802572 <alloc_block+0x43>
			level=i;
  80256a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80256d:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802570:	eb 09                	jmp    80257b <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802572:	ff 45 f0             	incl   -0x10(%ebp)
  802575:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802579:	7e dc                	jle    802557 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80257b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802582:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802585:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802588:	eb 23                	jmp    8025ad <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  80258a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80258d:	c1 e0 04             	shl    $0x4,%eax
  802590:	05 6c 40 80 00       	add    $0x80406c,%eax
  802595:	8b 00                	mov    (%eax),%eax
  802597:	85 c0                	test   %eax,%eax
  802599:	74 0f                	je     8025aa <alloc_block+0x7b>
			found = 1;
  80259b:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8025a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8025a5:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8025a8:	eb 09                	jmp    8025b3 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8025aa:	ff 45 e4             	incl   -0x1c(%ebp)
  8025ad:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8025b1:	7e d7                	jle    80258a <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8025b3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8025b7:	0f 85 4e 03 00 00    	jne    80290b <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8025bd:	e8 46 f2 ff ff       	call   801808 <create_buddy_space>
  8025c2:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8025c5:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8025c9:	75 0a                	jne    8025d5 <alloc_block+0xa6>
  8025cb:	b8 00 00 00 00       	mov    $0x0,%eax
  8025d0:	e9 0e 04 00 00       	jmp    8029e3 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8025d5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8025d8:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8025db:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8025de:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8025e1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8025e4:	05 00 08 00 00       	add    $0x800,%eax
  8025e9:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8025ec:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8025ef:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8025f2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025f5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8025f9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025fc:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8025ff:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802602:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802606:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802609:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80260c:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802610:	75 14                	jne    802626 <alloc_block+0xf7>
  802612:	83 ec 04             	sub    $0x4,%esp
  802615:	68 b8 3a 80 00       	push   $0x803ab8
  80261a:	6a 5a                	push   $0x5a
  80261c:	68 db 3a 80 00       	push   $0x803adb
  802621:	e8 9f de ff ff       	call   8004c5 <_panic>
  802626:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80262c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80262f:	89 50 02             	mov    %edx,0x2(%eax)
  802632:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802635:	8b 40 02             	mov    0x2(%eax),%eax
  802638:	85 c0                	test   %eax,%eax
  80263a:	74 0d                	je     802649 <alloc_block+0x11a>
  80263c:	a1 10 41 80 00       	mov    0x804110,%eax
  802641:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802644:	89 50 06             	mov    %edx,0x6(%eax)
  802647:	eb 08                	jmp    802651 <alloc_block+0x122>
  802649:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80264c:	a3 14 41 80 00       	mov    %eax,0x804114
  802651:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802654:	a3 10 41 80 00       	mov    %eax,0x804110
  802659:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80265c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802663:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802668:	40                   	inc    %eax
  802669:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  80266e:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802672:	75 14                	jne    802688 <alloc_block+0x159>
  802674:	83 ec 04             	sub    $0x4,%esp
  802677:	68 b8 3a 80 00       	push   $0x803ab8
  80267c:	6a 5b                	push   $0x5b
  80267e:	68 db 3a 80 00       	push   $0x803adb
  802683:	e8 3d de ff ff       	call   8004c5 <_panic>
  802688:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80268e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802691:	89 50 02             	mov    %edx,0x2(%eax)
  802694:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802697:	8b 40 02             	mov    0x2(%eax),%eax
  80269a:	85 c0                	test   %eax,%eax
  80269c:	74 0d                	je     8026ab <alloc_block+0x17c>
  80269e:	a1 10 41 80 00       	mov    0x804110,%eax
  8026a3:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8026a6:	89 50 06             	mov    %edx,0x6(%eax)
  8026a9:	eb 08                	jmp    8026b3 <alloc_block+0x184>
  8026ab:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026ae:	a3 14 41 80 00       	mov    %eax,0x804114
  8026b3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026b6:	a3 10 41 80 00       	mov    %eax,0x804110
  8026bb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026be:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026c5:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8026ca:	40                   	inc    %eax
  8026cb:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  8026d0:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8026d7:	e9 2f 02 00 00       	jmp    80290b <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8026dc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026df:	c1 e0 04             	shl    $0x4,%eax
  8026e2:	05 60 40 80 00       	add    $0x804060,%eax
  8026e7:	8b 00                	mov    (%eax),%eax
  8026e9:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8026ec:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8026f0:	75 14                	jne    802706 <alloc_block+0x1d7>
  8026f2:	83 ec 04             	sub    $0x4,%esp
  8026f5:	68 f3 3a 80 00       	push   $0x803af3
  8026fa:	6a 62                	push   $0x62
  8026fc:	68 db 3a 80 00       	push   $0x803adb
  802701:	e8 bf dd ff ff       	call   8004c5 <_panic>
  802706:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802709:	8b 40 02             	mov    0x2(%eax),%eax
  80270c:	85 c0                	test   %eax,%eax
  80270e:	74 11                	je     802721 <alloc_block+0x1f2>
  802710:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802713:	8b 40 02             	mov    0x2(%eax),%eax
  802716:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802719:	8b 52 06             	mov    0x6(%edx),%edx
  80271c:	89 50 06             	mov    %edx,0x6(%eax)
  80271f:	eb 14                	jmp    802735 <alloc_block+0x206>
  802721:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802724:	8b 40 06             	mov    0x6(%eax),%eax
  802727:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80272a:	c1 e2 04             	shl    $0x4,%edx
  80272d:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802733:	89 02                	mov    %eax,(%edx)
  802735:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802738:	8b 40 06             	mov    0x6(%eax),%eax
  80273b:	85 c0                	test   %eax,%eax
  80273d:	74 11                	je     802750 <alloc_block+0x221>
  80273f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802742:	8b 40 06             	mov    0x6(%eax),%eax
  802745:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802748:	8b 52 02             	mov    0x2(%edx),%edx
  80274b:	89 50 02             	mov    %edx,0x2(%eax)
  80274e:	eb 14                	jmp    802764 <alloc_block+0x235>
  802750:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802753:	8b 40 02             	mov    0x2(%eax),%eax
  802756:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802759:	c1 e2 04             	shl    $0x4,%edx
  80275c:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802762:	89 02                	mov    %eax,(%edx)
  802764:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802767:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80276e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802771:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802778:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80277b:	c1 e0 04             	shl    $0x4,%eax
  80277e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802783:	8b 00                	mov    (%eax),%eax
  802785:	8d 50 ff             	lea    -0x1(%eax),%edx
  802788:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80278b:	c1 e0 04             	shl    $0x4,%eax
  80278e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802793:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802795:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802798:	48                   	dec    %eax
  802799:	ba 01 00 00 00       	mov    $0x1,%edx
  80279e:	88 c1                	mov    %al,%cl
  8027a0:	d3 e2                	shl    %cl,%edx
  8027a2:	89 d0                	mov    %edx,%eax
  8027a4:	89 c2                	mov    %eax,%edx
  8027a6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027a9:	31 d0                	xor    %edx,%eax
  8027ab:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8027ae:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027b1:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8027b4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027b7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027ba:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027bd:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8027bf:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027c2:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8027c6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027c9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  8027cd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027d0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027d3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027d6:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  8027d8:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8027dc:	75 14                	jne    8027f2 <alloc_block+0x2c3>
  8027de:	83 ec 04             	sub    $0x4,%esp
  8027e1:	68 b8 3a 80 00       	push   $0x803ab8
  8027e6:	6a 69                	push   $0x69
  8027e8:	68 db 3a 80 00       	push   $0x803adb
  8027ed:	e8 d3 dc ff ff       	call   8004c5 <_panic>
  8027f2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027f5:	48                   	dec    %eax
  8027f6:	c1 e0 04             	shl    $0x4,%eax
  8027f9:	05 60 40 80 00       	add    $0x804060,%eax
  8027fe:	8b 10                	mov    (%eax),%edx
  802800:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802803:	89 50 02             	mov    %edx,0x2(%eax)
  802806:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802809:	8b 40 02             	mov    0x2(%eax),%eax
  80280c:	85 c0                	test   %eax,%eax
  80280e:	74 16                	je     802826 <alloc_block+0x2f7>
  802810:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802813:	48                   	dec    %eax
  802814:	c1 e0 04             	shl    $0x4,%eax
  802817:	05 60 40 80 00       	add    $0x804060,%eax
  80281c:	8b 00                	mov    (%eax),%eax
  80281e:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802821:	89 50 06             	mov    %edx,0x6(%eax)
  802824:	eb 12                	jmp    802838 <alloc_block+0x309>
  802826:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802829:	48                   	dec    %eax
  80282a:	c1 e0 04             	shl    $0x4,%eax
  80282d:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802833:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802836:	89 02                	mov    %eax,(%edx)
  802838:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80283b:	48                   	dec    %eax
  80283c:	c1 e0 04             	shl    $0x4,%eax
  80283f:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802845:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802848:	89 02                	mov    %eax,(%edx)
  80284a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80284d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802854:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802857:	48                   	dec    %eax
  802858:	89 c2                	mov    %eax,%edx
  80285a:	c1 e2 04             	shl    $0x4,%edx
  80285d:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802863:	8b 12                	mov    (%edx),%edx
  802865:	42                   	inc    %edx
  802866:	c1 e0 04             	shl    $0x4,%eax
  802869:	05 6c 40 80 00       	add    $0x80406c,%eax
  80286e:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802870:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802874:	75 14                	jne    80288a <alloc_block+0x35b>
  802876:	83 ec 04             	sub    $0x4,%esp
  802879:	68 b8 3a 80 00       	push   $0x803ab8
  80287e:	6a 6a                	push   $0x6a
  802880:	68 db 3a 80 00       	push   $0x803adb
  802885:	e8 3b dc ff ff       	call   8004c5 <_panic>
  80288a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80288d:	48                   	dec    %eax
  80288e:	c1 e0 04             	shl    $0x4,%eax
  802891:	05 60 40 80 00       	add    $0x804060,%eax
  802896:	8b 10                	mov    (%eax),%edx
  802898:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80289b:	89 50 02             	mov    %edx,0x2(%eax)
  80289e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8028a1:	8b 40 02             	mov    0x2(%eax),%eax
  8028a4:	85 c0                	test   %eax,%eax
  8028a6:	74 16                	je     8028be <alloc_block+0x38f>
  8028a8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8028ab:	48                   	dec    %eax
  8028ac:	c1 e0 04             	shl    $0x4,%eax
  8028af:	05 60 40 80 00       	add    $0x804060,%eax
  8028b4:	8b 00                	mov    (%eax),%eax
  8028b6:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8028b9:	89 50 06             	mov    %edx,0x6(%eax)
  8028bc:	eb 12                	jmp    8028d0 <alloc_block+0x3a1>
  8028be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8028c1:	48                   	dec    %eax
  8028c2:	c1 e0 04             	shl    $0x4,%eax
  8028c5:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8028cb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8028ce:	89 02                	mov    %eax,(%edx)
  8028d0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8028d3:	48                   	dec    %eax
  8028d4:	c1 e0 04             	shl    $0x4,%eax
  8028d7:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8028dd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8028e0:	89 02                	mov    %eax,(%edx)
  8028e2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8028e5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028ec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8028ef:	48                   	dec    %eax
  8028f0:	89 c2                	mov    %eax,%edx
  8028f2:	c1 e2 04             	shl    $0x4,%edx
  8028f5:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8028fb:	8b 12                	mov    (%edx),%edx
  8028fd:	42                   	inc    %edx
  8028fe:	c1 e0 04             	shl    $0x4,%eax
  802901:	05 6c 40 80 00       	add    $0x80406c,%eax
  802906:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802908:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80290b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80290e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802911:	0f 87 c5 fd ff ff    	ja     8026dc <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802917:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80291a:	c1 e0 04             	shl    $0x4,%eax
  80291d:	05 60 40 80 00       	add    $0x804060,%eax
  802922:	8b 00                	mov    (%eax),%eax
  802924:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802927:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80292b:	75 14                	jne    802941 <alloc_block+0x412>
  80292d:	83 ec 04             	sub    $0x4,%esp
  802930:	68 f3 3a 80 00       	push   $0x803af3
  802935:	6a 6e                	push   $0x6e
  802937:	68 db 3a 80 00       	push   $0x803adb
  80293c:	e8 84 db ff ff       	call   8004c5 <_panic>
  802941:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802944:	8b 40 02             	mov    0x2(%eax),%eax
  802947:	85 c0                	test   %eax,%eax
  802949:	74 11                	je     80295c <alloc_block+0x42d>
  80294b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80294e:	8b 40 02             	mov    0x2(%eax),%eax
  802951:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802954:	8b 52 06             	mov    0x6(%edx),%edx
  802957:	89 50 06             	mov    %edx,0x6(%eax)
  80295a:	eb 14                	jmp    802970 <alloc_block+0x441>
  80295c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80295f:	8b 40 06             	mov    0x6(%eax),%eax
  802962:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802965:	c1 e2 04             	shl    $0x4,%edx
  802968:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80296e:	89 02                	mov    %eax,(%edx)
  802970:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802973:	8b 40 06             	mov    0x6(%eax),%eax
  802976:	85 c0                	test   %eax,%eax
  802978:	74 11                	je     80298b <alloc_block+0x45c>
  80297a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80297d:	8b 40 06             	mov    0x6(%eax),%eax
  802980:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802983:	8b 52 02             	mov    0x2(%edx),%edx
  802986:	89 50 02             	mov    %edx,0x2(%eax)
  802989:	eb 14                	jmp    80299f <alloc_block+0x470>
  80298b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80298e:	8b 40 02             	mov    0x2(%eax),%eax
  802991:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802994:	c1 e2 04             	shl    $0x4,%edx
  802997:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80299d:	89 02                	mov    %eax,(%edx)
  80299f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8029a2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8029a9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8029ac:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b6:	c1 e0 04             	shl    $0x4,%eax
  8029b9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029be:	8b 00                	mov    (%eax),%eax
  8029c0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029c6:	c1 e0 04             	shl    $0x4,%eax
  8029c9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029ce:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8029d0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8029d3:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8029d7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8029da:	83 c0 0a             	add    $0xa,%eax
  8029dd:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8029e0:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8029e3:	c9                   	leave  
  8029e4:	c3                   	ret    

008029e5 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8029e5:	55                   	push   %ebp
  8029e6:	89 e5                	mov    %esp,%ebp
  8029e8:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8029eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ee:	83 e8 0a             	sub    $0xa,%eax
  8029f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8029f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029f7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8029fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029fd:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802a01:	e9 1a 01 00 00       	jmp    802b20 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802a06:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a09:	83 c0 0a             	add    $0xa,%eax
  802a0c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802a0f:	ff 75 ec             	pushl  -0x14(%ebp)
  802a12:	e8 e8 fa ff ff       	call   8024ff <get_block_size>
  802a17:	83 c4 04             	add    $0x4,%esp
  802a1a:	33 45 f4             	xor    -0xc(%ebp),%eax
  802a1d:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802a20:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802a23:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802a26:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a29:	8a 40 01             	mov    0x1(%eax),%al
  802a2c:	3c 01                	cmp    $0x1,%al
  802a2e:	0f 85 f9 00 00 00    	jne    802b2d <free_block+0x148>
  802a34:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a37:	8a 10                	mov    (%eax),%dl
  802a39:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a3c:	8a 00                	mov    (%eax),%al
  802a3e:	38 c2                	cmp    %al,%dl
  802a40:	0f 85 e7 00 00 00    	jne    802b2d <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802a46:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802a49:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802a4c:	73 06                	jae    802a54 <free_block+0x6f>
  802a4e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802a51:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802a54:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802a58:	75 17                	jne    802a71 <free_block+0x8c>
  802a5a:	83 ec 04             	sub    $0x4,%esp
  802a5d:	68 f3 3a 80 00       	push   $0x803af3
  802a62:	68 83 00 00 00       	push   $0x83
  802a67:	68 db 3a 80 00       	push   $0x803adb
  802a6c:	e8 54 da ff ff       	call   8004c5 <_panic>
  802a71:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a74:	8b 40 02             	mov    0x2(%eax),%eax
  802a77:	85 c0                	test   %eax,%eax
  802a79:	74 11                	je     802a8c <free_block+0xa7>
  802a7b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a7e:	8b 40 02             	mov    0x2(%eax),%eax
  802a81:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a84:	8b 52 06             	mov    0x6(%edx),%edx
  802a87:	89 50 06             	mov    %edx,0x6(%eax)
  802a8a:	eb 19                	jmp    802aa5 <free_block+0xc0>
  802a8c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a8f:	8a 00                	mov    (%eax),%al
  802a91:	0f b6 d0             	movzbl %al,%edx
  802a94:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a97:	8b 40 06             	mov    0x6(%eax),%eax
  802a9a:	c1 e2 04             	shl    $0x4,%edx
  802a9d:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802aa3:	89 02                	mov    %eax,(%edx)
  802aa5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802aa8:	8b 40 06             	mov    0x6(%eax),%eax
  802aab:	85 c0                	test   %eax,%eax
  802aad:	74 11                	je     802ac0 <free_block+0xdb>
  802aaf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ab2:	8b 40 06             	mov    0x6(%eax),%eax
  802ab5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802ab8:	8b 52 02             	mov    0x2(%edx),%edx
  802abb:	89 50 02             	mov    %edx,0x2(%eax)
  802abe:	eb 19                	jmp    802ad9 <free_block+0xf4>
  802ac0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ac3:	8a 00                	mov    (%eax),%al
  802ac5:	0f b6 d0             	movzbl %al,%edx
  802ac8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802acb:	8b 40 02             	mov    0x2(%eax),%eax
  802ace:	c1 e2 04             	shl    $0x4,%edx
  802ad1:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802ad7:	89 02                	mov    %eax,(%edx)
  802ad9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802adc:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ae3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ae6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802aed:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802af0:	8a 00                	mov    (%eax),%al
  802af2:	0f b6 c0             	movzbl %al,%eax
  802af5:	89 c2                	mov    %eax,%edx
  802af7:	c1 e2 04             	shl    $0x4,%edx
  802afa:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802b00:	8b 12                	mov    (%edx),%edx
  802b02:	4a                   	dec    %edx
  802b03:	c1 e0 04             	shl    $0x4,%eax
  802b06:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b0b:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802b0d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b10:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802b13:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b16:	8a 00                	mov    (%eax),%al
  802b18:	8d 50 01             	lea    0x1(%eax),%edx
  802b1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b1e:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802b20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b23:	8a 00                	mov    (%eax),%al
  802b25:	3c 0b                	cmp    $0xb,%al
  802b27:	0f 86 d9 fe ff ff    	jbe    802a06 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802b2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b30:	8a 00                	mov    (%eax),%al
  802b32:	3c 0b                	cmp    $0xb,%al
  802b34:	76 1c                	jbe    802b52 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802b36:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b39:	83 c0 0a             	add    $0xa,%eax
  802b3c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802b3f:	83 ec 0c             	sub    $0xc,%esp
  802b42:	ff 75 e0             	pushl  -0x20(%ebp)
  802b45:	e8 08 ed ff ff       	call   801852 <delete_buddy_space>
  802b4a:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802b4d:	e9 af 00 00 00       	jmp    802c01 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802b52:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802b56:	75 17                	jne    802b6f <free_block+0x18a>
  802b58:	83 ec 04             	sub    $0x4,%esp
  802b5b:	68 b8 3a 80 00       	push   $0x803ab8
  802b60:	68 8d 00 00 00       	push   $0x8d
  802b65:	68 db 3a 80 00       	push   $0x803adb
  802b6a:	e8 56 d9 ff ff       	call   8004c5 <_panic>
  802b6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b72:	8a 00                	mov    (%eax),%al
  802b74:	0f b6 c0             	movzbl %al,%eax
  802b77:	c1 e0 04             	shl    $0x4,%eax
  802b7a:	05 60 40 80 00       	add    $0x804060,%eax
  802b7f:	8b 10                	mov    (%eax),%edx
  802b81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b84:	89 50 02             	mov    %edx,0x2(%eax)
  802b87:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b8a:	8b 40 02             	mov    0x2(%eax),%eax
  802b8d:	85 c0                	test   %eax,%eax
  802b8f:	74 1a                	je     802bab <free_block+0x1c6>
  802b91:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b94:	8a 00                	mov    (%eax),%al
  802b96:	0f b6 c0             	movzbl %al,%eax
  802b99:	c1 e0 04             	shl    $0x4,%eax
  802b9c:	05 60 40 80 00       	add    $0x804060,%eax
  802ba1:	8b 00                	mov    (%eax),%eax
  802ba3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ba6:	89 50 06             	mov    %edx,0x6(%eax)
  802ba9:	eb 16                	jmp    802bc1 <free_block+0x1dc>
  802bab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bae:	8a 00                	mov    (%eax),%al
  802bb0:	0f b6 c0             	movzbl %al,%eax
  802bb3:	c1 e0 04             	shl    $0x4,%eax
  802bb6:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802bbc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bbf:	89 02                	mov    %eax,(%edx)
  802bc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bc4:	8a 00                	mov    (%eax),%al
  802bc6:	0f b6 c0             	movzbl %al,%eax
  802bc9:	c1 e0 04             	shl    $0x4,%eax
  802bcc:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802bd2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bd5:	89 02                	mov    %eax,(%edx)
  802bd7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bda:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802be1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802be4:	8a 00                	mov    (%eax),%al
  802be6:	0f b6 c0             	movzbl %al,%eax
  802be9:	89 c2                	mov    %eax,%edx
  802beb:	c1 e2 04             	shl    $0x4,%edx
  802bee:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802bf4:	8b 12                	mov    (%edx),%edx
  802bf6:	42                   	inc    %edx
  802bf7:	c1 e0 04             	shl    $0x4,%eax
  802bfa:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bff:	89 10                	mov    %edx,(%eax)
}
  802c01:	90                   	nop
  802c02:	c9                   	leave  
  802c03:	c3                   	ret    

00802c04 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802c04:	55                   	push   %ebp
  802c05:	89 e5                	mov    %esp,%ebp
  802c07:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802c0a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c0e:	75 13                	jne    802c23 <realloc_block+0x1f>
  802c10:	83 ec 0c             	sub    $0xc,%esp
  802c13:	ff 75 0c             	pushl  0xc(%ebp)
  802c16:	e8 14 f9 ff ff       	call   80252f <alloc_block>
  802c1b:	83 c4 10             	add    $0x10,%esp
  802c1e:	e9 a7 03 00 00       	jmp    802fca <realloc_block+0x3c6>
	if(newSize==0){
  802c23:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802c27:	75 18                	jne    802c41 <realloc_block+0x3d>
		free_block(va);
  802c29:	83 ec 0c             	sub    $0xc,%esp
  802c2c:	ff 75 08             	pushl  0x8(%ebp)
  802c2f:	e8 b1 fd ff ff       	call   8029e5 <free_block>
  802c34:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802c37:	b8 00 00 00 00       	mov    $0x0,%eax
  802c3c:	e9 89 03 00 00       	jmp    802fca <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802c41:	8b 45 08             	mov    0x8(%ebp),%eax
  802c44:	83 e8 0a             	sub    $0xa,%eax
  802c47:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802c4a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c4d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802c50:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c53:	83 c0 0a             	add    $0xa,%eax
  802c56:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802c59:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802c60:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802c67:	eb 1e                	jmp    802c87 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802c69:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c6c:	ba 01 00 00 00       	mov    $0x1,%edx
  802c71:	88 c1                	mov    %al,%cl
  802c73:	d3 e2                	shl    %cl,%edx
  802c75:	89 d0                	mov    %edx,%eax
  802c77:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802c7a:	72 08                	jb     802c84 <realloc_block+0x80>
			needed_level=i;
  802c7c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c7f:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802c82:	eb 09                	jmp    802c8d <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802c84:	ff 45 f0             	incl   -0x10(%ebp)
  802c87:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802c8b:	7e dc                	jle    802c69 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802c8d:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802c91:	75 0a                	jne    802c9d <realloc_block+0x99>
  802c93:	b8 00 00 00 00       	mov    $0x0,%eax
  802c98:	e9 2d 03 00 00       	jmp    802fca <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802c9d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ca0:	8a 00                	mov    (%eax),%al
  802ca2:	0f b6 c0             	movzbl %al,%eax
  802ca5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ca8:	0f 8c 0b 01 00 00    	jl     802db9 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802cae:	e9 ed 00 00 00       	jmp    802da0 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802cb3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cb6:	8a 00                	mov    (%eax),%al
  802cb8:	0f b6 c0             	movzbl %al,%eax
  802cbb:	48                   	dec    %eax
  802cbc:	ba 01 00 00 00       	mov    $0x1,%edx
  802cc1:	88 c1                	mov    %al,%cl
  802cc3:	d3 e2                	shl    %cl,%edx
  802cc5:	89 d0                	mov    %edx,%eax
  802cc7:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802cca:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802ccd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802cd0:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802cd3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cd6:	8a 00                	mov    (%eax),%al
  802cd8:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cdb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cde:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802ce0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ce3:	8a 10                	mov    (%eax),%dl
  802ce5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ce8:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802cea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ced:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802cf1:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802cf5:	75 17                	jne    802d0e <realloc_block+0x10a>
  802cf7:	83 ec 04             	sub    $0x4,%esp
  802cfa:	68 b8 3a 80 00       	push   $0x803ab8
  802cff:	68 b4 00 00 00       	push   $0xb4
  802d04:	68 db 3a 80 00       	push   $0x803adb
  802d09:	e8 b7 d7 ff ff       	call   8004c5 <_panic>
  802d0e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d11:	8a 00                	mov    (%eax),%al
  802d13:	0f b6 c0             	movzbl %al,%eax
  802d16:	c1 e0 04             	shl    $0x4,%eax
  802d19:	05 60 40 80 00       	add    $0x804060,%eax
  802d1e:	8b 10                	mov    (%eax),%edx
  802d20:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d23:	89 50 02             	mov    %edx,0x2(%eax)
  802d26:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d29:	8b 40 02             	mov    0x2(%eax),%eax
  802d2c:	85 c0                	test   %eax,%eax
  802d2e:	74 1a                	je     802d4a <realloc_block+0x146>
  802d30:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d33:	8a 00                	mov    (%eax),%al
  802d35:	0f b6 c0             	movzbl %al,%eax
  802d38:	c1 e0 04             	shl    $0x4,%eax
  802d3b:	05 60 40 80 00       	add    $0x804060,%eax
  802d40:	8b 00                	mov    (%eax),%eax
  802d42:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802d45:	89 50 06             	mov    %edx,0x6(%eax)
  802d48:	eb 16                	jmp    802d60 <realloc_block+0x15c>
  802d4a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d4d:	8a 00                	mov    (%eax),%al
  802d4f:	0f b6 c0             	movzbl %al,%eax
  802d52:	c1 e0 04             	shl    $0x4,%eax
  802d55:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802d5b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d5e:	89 02                	mov    %eax,(%edx)
  802d60:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d63:	8a 00                	mov    (%eax),%al
  802d65:	0f b6 c0             	movzbl %al,%eax
  802d68:	c1 e0 04             	shl    $0x4,%eax
  802d6b:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802d71:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d74:	89 02                	mov    %eax,(%edx)
  802d76:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d79:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d80:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d83:	8a 00                	mov    (%eax),%al
  802d85:	0f b6 c0             	movzbl %al,%eax
  802d88:	89 c2                	mov    %eax,%edx
  802d8a:	c1 e2 04             	shl    $0x4,%edx
  802d8d:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802d93:	8b 12                	mov    (%edx),%edx
  802d95:	42                   	inc    %edx
  802d96:	c1 e0 04             	shl    $0x4,%eax
  802d99:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d9e:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802da0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802da3:	8a 00                	mov    (%eax),%al
  802da5:	0f b6 c0             	movzbl %al,%eax
  802da8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802dab:	0f 8f 02 ff ff ff    	jg     802cb3 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802db1:	8b 45 08             	mov    0x8(%ebp),%eax
  802db4:	e9 11 02 00 00       	jmp    802fca <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802db9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dbc:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802dbf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802dc2:	8a 00                	mov    (%eax),%al
  802dc4:	0f b6 c0             	movzbl %al,%eax
  802dc7:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802dca:	eb 42                	jmp    802e0e <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802dcc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802dcf:	ba 01 00 00 00       	mov    $0x1,%edx
  802dd4:	88 c1                	mov    %al,%cl
  802dd6:	d3 e2                	shl    %cl,%edx
  802dd8:	89 d0                	mov    %edx,%eax
  802dda:	33 45 ec             	xor    -0x14(%ebp),%eax
  802ddd:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802de0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802de3:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802de6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802de9:	8a 40 01             	mov    0x1(%eax),%al
  802dec:	3c 01                	cmp    $0x1,%al
  802dee:	75 26                	jne    802e16 <realloc_block+0x212>
  802df0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802df3:	8a 00                	mov    (%eax),%al
  802df5:	0f b6 c0             	movzbl %al,%eax
  802df8:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802dfb:	75 19                	jne    802e16 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802dfd:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802e00:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e03:	73 06                	jae    802e0b <realloc_block+0x207>
  802e05:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802e08:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802e0b:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802e0e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e11:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e14:	7c b6                	jl     802dcc <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802e16:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e19:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e1c:	0f 85 56 01 00 00    	jne    802f78 <realloc_block+0x374>
		check_address=address;
  802e22:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e25:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802e28:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e2b:	8a 00                	mov    (%eax),%al
  802e2d:	0f b6 c0             	movzbl %al,%eax
  802e30:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802e33:	e9 e4 00 00 00       	jmp    802f1c <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802e38:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e3b:	ba 01 00 00 00       	mov    $0x1,%edx
  802e40:	88 c1                	mov    %al,%cl
  802e42:	d3 e2                	shl    %cl,%edx
  802e44:	89 d0                	mov    %edx,%eax
  802e46:	33 45 ec             	xor    -0x14(%ebp),%eax
  802e49:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802e4c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e4f:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802e52:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802e56:	75 17                	jne    802e6f <realloc_block+0x26b>
  802e58:	83 ec 04             	sub    $0x4,%esp
  802e5b:	68 f3 3a 80 00       	push   $0x803af3
  802e60:	68 ca 00 00 00       	push   $0xca
  802e65:	68 db 3a 80 00       	push   $0x803adb
  802e6a:	e8 56 d6 ff ff       	call   8004c5 <_panic>
  802e6f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e72:	8b 40 02             	mov    0x2(%eax),%eax
  802e75:	85 c0                	test   %eax,%eax
  802e77:	74 11                	je     802e8a <realloc_block+0x286>
  802e79:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e7c:	8b 40 02             	mov    0x2(%eax),%eax
  802e7f:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802e82:	8b 52 06             	mov    0x6(%edx),%edx
  802e85:	89 50 06             	mov    %edx,0x6(%eax)
  802e88:	eb 19                	jmp    802ea3 <realloc_block+0x29f>
  802e8a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e8d:	8a 00                	mov    (%eax),%al
  802e8f:	0f b6 d0             	movzbl %al,%edx
  802e92:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e95:	8b 40 06             	mov    0x6(%eax),%eax
  802e98:	c1 e2 04             	shl    $0x4,%edx
  802e9b:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802ea1:	89 02                	mov    %eax,(%edx)
  802ea3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ea6:	8b 40 06             	mov    0x6(%eax),%eax
  802ea9:	85 c0                	test   %eax,%eax
  802eab:	74 11                	je     802ebe <realloc_block+0x2ba>
  802ead:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802eb0:	8b 40 06             	mov    0x6(%eax),%eax
  802eb3:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802eb6:	8b 52 02             	mov    0x2(%edx),%edx
  802eb9:	89 50 02             	mov    %edx,0x2(%eax)
  802ebc:	eb 19                	jmp    802ed7 <realloc_block+0x2d3>
  802ebe:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ec1:	8a 00                	mov    (%eax),%al
  802ec3:	0f b6 d0             	movzbl %al,%edx
  802ec6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ec9:	8b 40 02             	mov    0x2(%eax),%eax
  802ecc:	c1 e2 04             	shl    $0x4,%edx
  802ecf:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802ed5:	89 02                	mov    %eax,(%edx)
  802ed7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802eda:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ee1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ee4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802eeb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802eee:	8a 00                	mov    (%eax),%al
  802ef0:	0f b6 c0             	movzbl %al,%eax
  802ef3:	89 c2                	mov    %eax,%edx
  802ef5:	c1 e2 04             	shl    $0x4,%edx
  802ef8:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802efe:	8b 12                	mov    (%edx),%edx
  802f00:	4a                   	dec    %edx
  802f01:	c1 e0 04             	shl    $0x4,%eax
  802f04:	05 6c 40 80 00       	add    $0x80406c,%eax
  802f09:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802f0b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f0e:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802f11:	73 06                	jae    802f19 <realloc_block+0x315>
  802f13:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f16:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802f19:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802f1c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f1f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f22:	0f 8c 10 ff ff ff    	jl     802e38 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802f28:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f2b:	83 c0 0a             	add    $0xa,%eax
  802f2e:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802f31:	8b 45 08             	mov    0x8(%ebp),%eax
  802f34:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802f37:	74 23                	je     802f5c <realloc_block+0x358>
  802f39:	83 ec 0c             	sub    $0xc,%esp
  802f3c:	ff 75 08             	pushl  0x8(%ebp)
  802f3f:	e8 bb f5 ff ff       	call   8024ff <get_block_size>
  802f44:	83 c4 10             	add    $0x10,%esp
  802f47:	83 e8 0a             	sub    $0xa,%eax
  802f4a:	83 ec 04             	sub    $0x4,%esp
  802f4d:	50                   	push   %eax
  802f4e:	ff 75 08             	pushl  0x8(%ebp)
  802f51:	ff 75 c0             	pushl  -0x40(%ebp)
  802f54:	e8 1c e2 ff ff       	call   801175 <memmove>
  802f59:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802f5c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f5f:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802f62:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f65:	88 c2                	mov    %al,%dl
  802f67:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f6a:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802f6c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f6f:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802f73:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f76:	eb 52                	jmp    802fca <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802f78:	83 ec 0c             	sub    $0xc,%esp
  802f7b:	ff 75 0c             	pushl  0xc(%ebp)
  802f7e:	e8 ac f5 ff ff       	call   80252f <alloc_block>
  802f83:	83 c4 10             	add    $0x10,%esp
  802f86:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802f89:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802f8d:	74 36                	je     802fc5 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802f8f:	83 ec 0c             	sub    $0xc,%esp
  802f92:	ff 75 08             	pushl  0x8(%ebp)
  802f95:	e8 65 f5 ff ff       	call   8024ff <get_block_size>
  802f9a:	83 c4 10             	add    $0x10,%esp
  802f9d:	83 e8 0a             	sub    $0xa,%eax
  802fa0:	83 ec 04             	sub    $0x4,%esp
  802fa3:	50                   	push   %eax
  802fa4:	ff 75 08             	pushl  0x8(%ebp)
  802fa7:	ff 75 b8             	pushl  -0x48(%ebp)
  802faa:	e8 4e e1 ff ff       	call   8010fd <memcpy>
  802faf:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802fb2:	83 ec 0c             	sub    $0xc,%esp
  802fb5:	ff 75 08             	pushl  0x8(%ebp)
  802fb8:	e8 28 fa ff ff       	call   8029e5 <free_block>
  802fbd:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802fc0:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802fc3:	eb 05                	jmp    802fca <realloc_block+0x3c6>
	}
	return NULL;
  802fc5:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802fca:	c9                   	leave  
  802fcb:	c3                   	ret    

00802fcc <__udivdi3>:
  802fcc:	55                   	push   %ebp
  802fcd:	57                   	push   %edi
  802fce:	56                   	push   %esi
  802fcf:	53                   	push   %ebx
  802fd0:	83 ec 1c             	sub    $0x1c,%esp
  802fd3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802fd7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802fdb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802fdf:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802fe3:	89 ca                	mov    %ecx,%edx
  802fe5:	89 f8                	mov    %edi,%eax
  802fe7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802feb:	85 f6                	test   %esi,%esi
  802fed:	75 2d                	jne    80301c <__udivdi3+0x50>
  802fef:	39 cf                	cmp    %ecx,%edi
  802ff1:	77 65                	ja     803058 <__udivdi3+0x8c>
  802ff3:	89 fd                	mov    %edi,%ebp
  802ff5:	85 ff                	test   %edi,%edi
  802ff7:	75 0b                	jne    803004 <__udivdi3+0x38>
  802ff9:	b8 01 00 00 00       	mov    $0x1,%eax
  802ffe:	31 d2                	xor    %edx,%edx
  803000:	f7 f7                	div    %edi
  803002:	89 c5                	mov    %eax,%ebp
  803004:	31 d2                	xor    %edx,%edx
  803006:	89 c8                	mov    %ecx,%eax
  803008:	f7 f5                	div    %ebp
  80300a:	89 c1                	mov    %eax,%ecx
  80300c:	89 d8                	mov    %ebx,%eax
  80300e:	f7 f5                	div    %ebp
  803010:	89 cf                	mov    %ecx,%edi
  803012:	89 fa                	mov    %edi,%edx
  803014:	83 c4 1c             	add    $0x1c,%esp
  803017:	5b                   	pop    %ebx
  803018:	5e                   	pop    %esi
  803019:	5f                   	pop    %edi
  80301a:	5d                   	pop    %ebp
  80301b:	c3                   	ret    
  80301c:	39 ce                	cmp    %ecx,%esi
  80301e:	77 28                	ja     803048 <__udivdi3+0x7c>
  803020:	0f bd fe             	bsr    %esi,%edi
  803023:	83 f7 1f             	xor    $0x1f,%edi
  803026:	75 40                	jne    803068 <__udivdi3+0x9c>
  803028:	39 ce                	cmp    %ecx,%esi
  80302a:	72 0a                	jb     803036 <__udivdi3+0x6a>
  80302c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803030:	0f 87 9e 00 00 00    	ja     8030d4 <__udivdi3+0x108>
  803036:	b8 01 00 00 00       	mov    $0x1,%eax
  80303b:	89 fa                	mov    %edi,%edx
  80303d:	83 c4 1c             	add    $0x1c,%esp
  803040:	5b                   	pop    %ebx
  803041:	5e                   	pop    %esi
  803042:	5f                   	pop    %edi
  803043:	5d                   	pop    %ebp
  803044:	c3                   	ret    
  803045:	8d 76 00             	lea    0x0(%esi),%esi
  803048:	31 ff                	xor    %edi,%edi
  80304a:	31 c0                	xor    %eax,%eax
  80304c:	89 fa                	mov    %edi,%edx
  80304e:	83 c4 1c             	add    $0x1c,%esp
  803051:	5b                   	pop    %ebx
  803052:	5e                   	pop    %esi
  803053:	5f                   	pop    %edi
  803054:	5d                   	pop    %ebp
  803055:	c3                   	ret    
  803056:	66 90                	xchg   %ax,%ax
  803058:	89 d8                	mov    %ebx,%eax
  80305a:	f7 f7                	div    %edi
  80305c:	31 ff                	xor    %edi,%edi
  80305e:	89 fa                	mov    %edi,%edx
  803060:	83 c4 1c             	add    $0x1c,%esp
  803063:	5b                   	pop    %ebx
  803064:	5e                   	pop    %esi
  803065:	5f                   	pop    %edi
  803066:	5d                   	pop    %ebp
  803067:	c3                   	ret    
  803068:	bd 20 00 00 00       	mov    $0x20,%ebp
  80306d:	89 eb                	mov    %ebp,%ebx
  80306f:	29 fb                	sub    %edi,%ebx
  803071:	89 f9                	mov    %edi,%ecx
  803073:	d3 e6                	shl    %cl,%esi
  803075:	89 c5                	mov    %eax,%ebp
  803077:	88 d9                	mov    %bl,%cl
  803079:	d3 ed                	shr    %cl,%ebp
  80307b:	89 e9                	mov    %ebp,%ecx
  80307d:	09 f1                	or     %esi,%ecx
  80307f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803083:	89 f9                	mov    %edi,%ecx
  803085:	d3 e0                	shl    %cl,%eax
  803087:	89 c5                	mov    %eax,%ebp
  803089:	89 d6                	mov    %edx,%esi
  80308b:	88 d9                	mov    %bl,%cl
  80308d:	d3 ee                	shr    %cl,%esi
  80308f:	89 f9                	mov    %edi,%ecx
  803091:	d3 e2                	shl    %cl,%edx
  803093:	8b 44 24 08          	mov    0x8(%esp),%eax
  803097:	88 d9                	mov    %bl,%cl
  803099:	d3 e8                	shr    %cl,%eax
  80309b:	09 c2                	or     %eax,%edx
  80309d:	89 d0                	mov    %edx,%eax
  80309f:	89 f2                	mov    %esi,%edx
  8030a1:	f7 74 24 0c          	divl   0xc(%esp)
  8030a5:	89 d6                	mov    %edx,%esi
  8030a7:	89 c3                	mov    %eax,%ebx
  8030a9:	f7 e5                	mul    %ebp
  8030ab:	39 d6                	cmp    %edx,%esi
  8030ad:	72 19                	jb     8030c8 <__udivdi3+0xfc>
  8030af:	74 0b                	je     8030bc <__udivdi3+0xf0>
  8030b1:	89 d8                	mov    %ebx,%eax
  8030b3:	31 ff                	xor    %edi,%edi
  8030b5:	e9 58 ff ff ff       	jmp    803012 <__udivdi3+0x46>
  8030ba:	66 90                	xchg   %ax,%ax
  8030bc:	8b 54 24 08          	mov    0x8(%esp),%edx
  8030c0:	89 f9                	mov    %edi,%ecx
  8030c2:	d3 e2                	shl    %cl,%edx
  8030c4:	39 c2                	cmp    %eax,%edx
  8030c6:	73 e9                	jae    8030b1 <__udivdi3+0xe5>
  8030c8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8030cb:	31 ff                	xor    %edi,%edi
  8030cd:	e9 40 ff ff ff       	jmp    803012 <__udivdi3+0x46>
  8030d2:	66 90                	xchg   %ax,%ax
  8030d4:	31 c0                	xor    %eax,%eax
  8030d6:	e9 37 ff ff ff       	jmp    803012 <__udivdi3+0x46>
  8030db:	90                   	nop

008030dc <__umoddi3>:
  8030dc:	55                   	push   %ebp
  8030dd:	57                   	push   %edi
  8030de:	56                   	push   %esi
  8030df:	53                   	push   %ebx
  8030e0:	83 ec 1c             	sub    $0x1c,%esp
  8030e3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8030e7:	8b 74 24 34          	mov    0x34(%esp),%esi
  8030eb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8030ef:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8030f3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8030f7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8030fb:	89 f3                	mov    %esi,%ebx
  8030fd:	89 fa                	mov    %edi,%edx
  8030ff:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803103:	89 34 24             	mov    %esi,(%esp)
  803106:	85 c0                	test   %eax,%eax
  803108:	75 1a                	jne    803124 <__umoddi3+0x48>
  80310a:	39 f7                	cmp    %esi,%edi
  80310c:	0f 86 a2 00 00 00    	jbe    8031b4 <__umoddi3+0xd8>
  803112:	89 c8                	mov    %ecx,%eax
  803114:	89 f2                	mov    %esi,%edx
  803116:	f7 f7                	div    %edi
  803118:	89 d0                	mov    %edx,%eax
  80311a:	31 d2                	xor    %edx,%edx
  80311c:	83 c4 1c             	add    $0x1c,%esp
  80311f:	5b                   	pop    %ebx
  803120:	5e                   	pop    %esi
  803121:	5f                   	pop    %edi
  803122:	5d                   	pop    %ebp
  803123:	c3                   	ret    
  803124:	39 f0                	cmp    %esi,%eax
  803126:	0f 87 ac 00 00 00    	ja     8031d8 <__umoddi3+0xfc>
  80312c:	0f bd e8             	bsr    %eax,%ebp
  80312f:	83 f5 1f             	xor    $0x1f,%ebp
  803132:	0f 84 ac 00 00 00    	je     8031e4 <__umoddi3+0x108>
  803138:	bf 20 00 00 00       	mov    $0x20,%edi
  80313d:	29 ef                	sub    %ebp,%edi
  80313f:	89 fe                	mov    %edi,%esi
  803141:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803145:	89 e9                	mov    %ebp,%ecx
  803147:	d3 e0                	shl    %cl,%eax
  803149:	89 d7                	mov    %edx,%edi
  80314b:	89 f1                	mov    %esi,%ecx
  80314d:	d3 ef                	shr    %cl,%edi
  80314f:	09 c7                	or     %eax,%edi
  803151:	89 e9                	mov    %ebp,%ecx
  803153:	d3 e2                	shl    %cl,%edx
  803155:	89 14 24             	mov    %edx,(%esp)
  803158:	89 d8                	mov    %ebx,%eax
  80315a:	d3 e0                	shl    %cl,%eax
  80315c:	89 c2                	mov    %eax,%edx
  80315e:	8b 44 24 08          	mov    0x8(%esp),%eax
  803162:	d3 e0                	shl    %cl,%eax
  803164:	89 44 24 04          	mov    %eax,0x4(%esp)
  803168:	8b 44 24 08          	mov    0x8(%esp),%eax
  80316c:	89 f1                	mov    %esi,%ecx
  80316e:	d3 e8                	shr    %cl,%eax
  803170:	09 d0                	or     %edx,%eax
  803172:	d3 eb                	shr    %cl,%ebx
  803174:	89 da                	mov    %ebx,%edx
  803176:	f7 f7                	div    %edi
  803178:	89 d3                	mov    %edx,%ebx
  80317a:	f7 24 24             	mull   (%esp)
  80317d:	89 c6                	mov    %eax,%esi
  80317f:	89 d1                	mov    %edx,%ecx
  803181:	39 d3                	cmp    %edx,%ebx
  803183:	0f 82 87 00 00 00    	jb     803210 <__umoddi3+0x134>
  803189:	0f 84 91 00 00 00    	je     803220 <__umoddi3+0x144>
  80318f:	8b 54 24 04          	mov    0x4(%esp),%edx
  803193:	29 f2                	sub    %esi,%edx
  803195:	19 cb                	sbb    %ecx,%ebx
  803197:	89 d8                	mov    %ebx,%eax
  803199:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80319d:	d3 e0                	shl    %cl,%eax
  80319f:	89 e9                	mov    %ebp,%ecx
  8031a1:	d3 ea                	shr    %cl,%edx
  8031a3:	09 d0                	or     %edx,%eax
  8031a5:	89 e9                	mov    %ebp,%ecx
  8031a7:	d3 eb                	shr    %cl,%ebx
  8031a9:	89 da                	mov    %ebx,%edx
  8031ab:	83 c4 1c             	add    $0x1c,%esp
  8031ae:	5b                   	pop    %ebx
  8031af:	5e                   	pop    %esi
  8031b0:	5f                   	pop    %edi
  8031b1:	5d                   	pop    %ebp
  8031b2:	c3                   	ret    
  8031b3:	90                   	nop
  8031b4:	89 fd                	mov    %edi,%ebp
  8031b6:	85 ff                	test   %edi,%edi
  8031b8:	75 0b                	jne    8031c5 <__umoddi3+0xe9>
  8031ba:	b8 01 00 00 00       	mov    $0x1,%eax
  8031bf:	31 d2                	xor    %edx,%edx
  8031c1:	f7 f7                	div    %edi
  8031c3:	89 c5                	mov    %eax,%ebp
  8031c5:	89 f0                	mov    %esi,%eax
  8031c7:	31 d2                	xor    %edx,%edx
  8031c9:	f7 f5                	div    %ebp
  8031cb:	89 c8                	mov    %ecx,%eax
  8031cd:	f7 f5                	div    %ebp
  8031cf:	89 d0                	mov    %edx,%eax
  8031d1:	e9 44 ff ff ff       	jmp    80311a <__umoddi3+0x3e>
  8031d6:	66 90                	xchg   %ax,%ax
  8031d8:	89 c8                	mov    %ecx,%eax
  8031da:	89 f2                	mov    %esi,%edx
  8031dc:	83 c4 1c             	add    $0x1c,%esp
  8031df:	5b                   	pop    %ebx
  8031e0:	5e                   	pop    %esi
  8031e1:	5f                   	pop    %edi
  8031e2:	5d                   	pop    %ebp
  8031e3:	c3                   	ret    
  8031e4:	3b 04 24             	cmp    (%esp),%eax
  8031e7:	72 06                	jb     8031ef <__umoddi3+0x113>
  8031e9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8031ed:	77 0f                	ja     8031fe <__umoddi3+0x122>
  8031ef:	89 f2                	mov    %esi,%edx
  8031f1:	29 f9                	sub    %edi,%ecx
  8031f3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8031f7:	89 14 24             	mov    %edx,(%esp)
  8031fa:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8031fe:	8b 44 24 04          	mov    0x4(%esp),%eax
  803202:	8b 14 24             	mov    (%esp),%edx
  803205:	83 c4 1c             	add    $0x1c,%esp
  803208:	5b                   	pop    %ebx
  803209:	5e                   	pop    %esi
  80320a:	5f                   	pop    %edi
  80320b:	5d                   	pop    %ebp
  80320c:	c3                   	ret    
  80320d:	8d 76 00             	lea    0x0(%esi),%esi
  803210:	2b 04 24             	sub    (%esp),%eax
  803213:	19 fa                	sbb    %edi,%edx
  803215:	89 d1                	mov    %edx,%ecx
  803217:	89 c6                	mov    %eax,%esi
  803219:	e9 71 ff ff ff       	jmp    80318f <__umoddi3+0xb3>
  80321e:	66 90                	xchg   %ax,%ax
  803220:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803224:	72 ea                	jb     803210 <__umoddi3+0x134>
  803226:	89 d9                	mov    %ebx,%ecx
  803228:	e9 62 ff ff ff       	jmp    80318f <__umoddi3+0xb3>
