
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
  800066:	e8 fe 17 00 00       	call   801869 <malloc>
  80006b:	83 c4 10             	add    $0x10,%esp
  80006e:	89 45 cc             	mov    %eax,-0x34(%ebp)

		char *y = malloc(sizeof( char)*size) ;
  800071:	83 ec 0c             	sub    $0xc,%esp
  800074:	ff 75 d0             	pushl  -0x30(%ebp)
  800077:	e8 ed 17 00 00       	call   801869 <malloc>
  80007c:	83 c4 10             	add    $0x10,%esp
  80007f:	89 45 c8             	mov    %eax,-0x38(%ebp)


		int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  800082:	e8 18 1f 00 00       	call   801f9f <sys_pf_calculate_allocated_pages>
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
  8000ec:	e8 be 19 00 00       	call   801aaf <free>
  8000f1:	83 c4 10             	add    $0x10,%esp
		free(y);
  8000f4:	83 ec 0c             	sub    $0xc,%esp
  8000f7:	ff 75 c8             	pushl  -0x38(%ebp)
  8000fa:	e8 b0 19 00 00       	call   801aaf <free>
  8000ff:	83 c4 10             	add    $0x10,%esp

		///		cprintf("%d\n",sys_pf_calculate_allocated_pages() - usedDiskPages);
		///assert((sys_pf_calculate_allocated_pages() - usedDiskPages) == 5 ); //4 pages + 1 table, that was not in WS

		int freePages = sys_calculate_free_frames();
  800102:	e8 4d 1e 00 00       	call   801f54 <sys_calculate_free_frames>
  800107:	89 45 bc             	mov    %eax,-0x44(%ebp)
		x = malloc(sizeof(char)*size) ;
  80010a:	83 ec 0c             	sub    $0xc,%esp
  80010d:	ff 75 d0             	pushl  -0x30(%ebp)
  800110:	e8 54 17 00 00       	call   801869 <malloc>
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
  8001dd:	68 c0 2d 80 00       	push   $0x802dc0
  8001e2:	6a 4c                	push   $0x4c
  8001e4:	68 21 2e 80 00       	push   $0x802e21
  8001e9:	e8 bb 02 00 00       	call   8004a9 <_panic>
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
  8001fe:	e8 51 1d 00 00       	call   801f54 <sys_calculate_free_frames>
  800203:	29 c3                	sub    %eax,%ebx
  800205:	89 d8                	mov    %ebx,%eax
  800207:	83 f8 06             	cmp    $0x6,%eax
  80020a:	74 23                	je     80022f <_main+0x1f7>
  80020c:	8b 5d bc             	mov    -0x44(%ebp),%ebx
  80020f:	e8 40 1d 00 00       	call   801f54 <sys_calculate_free_frames>
  800214:	29 c3                	sub    %eax,%ebx
  800216:	89 d8                	mov    %ebx,%eax
  800218:	83 ec 0c             	sub    $0xc,%esp
  80021b:	6a 08                	push   $0x8
  80021d:	50                   	push   %eax
  80021e:	68 38 2e 80 00       	push   $0x802e38
  800223:	6a 4f                	push   $0x4f
  800225:	68 21 2e 80 00       	push   $0x802e21
  80022a:	e8 7a 02 00 00       	call   8004a9 <_panic>
	}

	cprintf("Congratulations!! test HEAP_PROGRAM completed successfully.\n");
  80022f:	83 ec 0c             	sub    $0xc,%esp
  800232:	68 7c 2e 80 00       	push   $0x802e7c
  800237:	e8 3b 05 00 00       	call   800777 <cprintf>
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
  800254:	e8 c3 1e 00 00       	call   80211c <sys_getenvindex>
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
  8002b9:	0f 84 b8 01 00 00    	je     800477 <libmain+0x22f>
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
  8002fd:	e8 1a 20 00 00       	call   80231c <sys_utilities>
  800302:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800305:	e8 9a 1b 00 00       	call   801ea4 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80030a:	83 ec 0c             	sub    $0xc,%esp
  80030d:	68 f0 2e 80 00       	push   $0x802ef0
  800312:	e8 60 04 00 00       	call   800777 <cprintf>
  800317:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80031a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80031d:	85 c0                	test   %eax,%eax
  80031f:	74 58                	je     800379 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800321:	e8 14 20 00 00       	call   80233a <sys_get_optimal_num_faults>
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
  80035c:	e8 bb 1f 00 00       	call   80231c <sys_utilities>
  800361:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800364:	83 ec 08             	sub    $0x8,%esp
  800367:	ff 75 dc             	pushl  -0x24(%ebp)
  80036a:	68 18 2f 80 00       	push   $0x802f18
  80036f:	e8 03 04 00 00       	call   800777 <cprintf>
  800374:	83 c4 10             	add    $0x10,%esp
  800377:	eb 59                	jmp    8003d2 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800379:	a1 20 40 80 00       	mov    0x804020,%eax
  80037e:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800384:	a1 20 40 80 00       	mov    0x804020,%eax
  800389:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80038f:	83 ec 04             	sub    $0x4,%esp
  800392:	52                   	push   %edx
  800393:	50                   	push   %eax
  800394:	68 3c 2f 80 00       	push   $0x802f3c
  800399:	e8 d9 03 00 00       	call   800777 <cprintf>
  80039e:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003a1:	a1 20 40 80 00       	mov    0x804020,%eax
  8003a6:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8003ac:	a1 20 40 80 00       	mov    0x804020,%eax
  8003b1:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8003b7:	a1 20 40 80 00       	mov    0x804020,%eax
  8003bc:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8003c2:	51                   	push   %ecx
  8003c3:	52                   	push   %edx
  8003c4:	50                   	push   %eax
  8003c5:	68 64 2f 80 00       	push   $0x802f64
  8003ca:	e8 a8 03 00 00       	call   800777 <cprintf>
  8003cf:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8003d2:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d7:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8003dd:	83 ec 08             	sub    $0x8,%esp
  8003e0:	50                   	push   %eax
  8003e1:	68 bc 2f 80 00       	push   $0x802fbc
  8003e6:	e8 8c 03 00 00       	call   800777 <cprintf>
  8003eb:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8003ee:	83 ec 0c             	sub    $0xc,%esp
  8003f1:	68 d0 2f 80 00       	push   $0x802fd0
  8003f6:	e8 7c 03 00 00       	call   800777 <cprintf>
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
  800420:	68 e7 2f 80 00       	push   $0x802fe7
  800425:	e8 4d 03 00 00       	call   800777 <cprintf>
  80042a:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80042d:	ff 45 e4             	incl   -0x1c(%ebp)
  800430:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800434:	7e d1                	jle    800407 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800436:	83 ec 0c             	sub    $0xc,%esp
  800439:	68 f6 2f 80 00       	push   $0x802ff6
  80043e:	e8 34 03 00 00       	call   800777 <cprintf>
  800443:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800446:	a1 20 40 80 00       	mov    0x804020,%eax
  80044b:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800451:	83 ec 08             	sub    $0x8,%esp
  800454:	50                   	push   %eax
  800455:	68 fa 2f 80 00       	push   $0x802ffa
  80045a:	e8 18 03 00 00       	call   800777 <cprintf>
  80045f:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800462:	83 ec 0c             	sub    $0xc,%esp
  800465:	68 f0 2e 80 00       	push   $0x802ef0
  80046a:	e8 08 03 00 00       	call   800777 <cprintf>
  80046f:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800472:	e8 47 1a 00 00       	call   801ebe <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800477:	e8 1f 00 00 00       	call   80049b <exit>
}
  80047c:	90                   	nop
  80047d:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800480:	5b                   	pop    %ebx
  800481:	5e                   	pop    %esi
  800482:	5f                   	pop    %edi
  800483:	5d                   	pop    %ebp
  800484:	c3                   	ret    

00800485 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800485:	55                   	push   %ebp
  800486:	89 e5                	mov    %esp,%ebp
  800488:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80048b:	83 ec 0c             	sub    $0xc,%esp
  80048e:	6a 00                	push   $0x0
  800490:	e8 53 1c 00 00       	call   8020e8 <sys_destroy_env>
  800495:	83 c4 10             	add    $0x10,%esp
}
  800498:	90                   	nop
  800499:	c9                   	leave  
  80049a:	c3                   	ret    

0080049b <exit>:

void
exit(void)
{
  80049b:	55                   	push   %ebp
  80049c:	89 e5                	mov    %esp,%ebp
  80049e:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004a1:	e8 a8 1c 00 00       	call   80214e <sys_exit_env>
}
  8004a6:	90                   	nop
  8004a7:	c9                   	leave  
  8004a8:	c3                   	ret    

008004a9 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8004a9:	55                   	push   %ebp
  8004aa:	89 e5                	mov    %esp,%ebp
  8004ac:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8004af:	8d 45 10             	lea    0x10(%ebp),%eax
  8004b2:	83 c0 04             	add    $0x4,%eax
  8004b5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8004b8:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8004bd:	85 c0                	test   %eax,%eax
  8004bf:	74 16                	je     8004d7 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8004c1:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8004c6:	83 ec 08             	sub    $0x8,%esp
  8004c9:	50                   	push   %eax
  8004ca:	68 dc 30 80 00       	push   $0x8030dc
  8004cf:	e8 a3 02 00 00       	call   800777 <cprintf>
  8004d4:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8004d7:	a1 04 40 80 00       	mov    0x804004,%eax
  8004dc:	83 ec 0c             	sub    $0xc,%esp
  8004df:	ff 75 0c             	pushl  0xc(%ebp)
  8004e2:	ff 75 08             	pushl  0x8(%ebp)
  8004e5:	50                   	push   %eax
  8004e6:	68 e4 30 80 00       	push   $0x8030e4
  8004eb:	6a 74                	push   $0x74
  8004ed:	e8 b2 02 00 00       	call   8007a4 <cprintf_colored>
  8004f2:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8004f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8004f8:	83 ec 08             	sub    $0x8,%esp
  8004fb:	ff 75 f4             	pushl  -0xc(%ebp)
  8004fe:	50                   	push   %eax
  8004ff:	e8 04 02 00 00       	call   800708 <vcprintf>
  800504:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800507:	83 ec 08             	sub    $0x8,%esp
  80050a:	6a 00                	push   $0x0
  80050c:	68 0c 31 80 00       	push   $0x80310c
  800511:	e8 f2 01 00 00       	call   800708 <vcprintf>
  800516:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800519:	e8 7d ff ff ff       	call   80049b <exit>

	// should not return here
	while (1) ;
  80051e:	eb fe                	jmp    80051e <_panic+0x75>

00800520 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800520:	55                   	push   %ebp
  800521:	89 e5                	mov    %esp,%ebp
  800523:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800526:	a1 20 40 80 00       	mov    0x804020,%eax
  80052b:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800531:	8b 45 0c             	mov    0xc(%ebp),%eax
  800534:	39 c2                	cmp    %eax,%edx
  800536:	74 14                	je     80054c <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800538:	83 ec 04             	sub    $0x4,%esp
  80053b:	68 10 31 80 00       	push   $0x803110
  800540:	6a 26                	push   $0x26
  800542:	68 5c 31 80 00       	push   $0x80315c
  800547:	e8 5d ff ff ff       	call   8004a9 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80054c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800553:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80055a:	e9 c5 00 00 00       	jmp    800624 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80055f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800562:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800569:	8b 45 08             	mov    0x8(%ebp),%eax
  80056c:	01 d0                	add    %edx,%eax
  80056e:	8b 00                	mov    (%eax),%eax
  800570:	85 c0                	test   %eax,%eax
  800572:	75 08                	jne    80057c <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800574:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800577:	e9 a5 00 00 00       	jmp    800621 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80057c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800583:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80058a:	eb 69                	jmp    8005f5 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80058c:	a1 20 40 80 00       	mov    0x804020,%eax
  800591:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800597:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80059a:	89 d0                	mov    %edx,%eax
  80059c:	01 c0                	add    %eax,%eax
  80059e:	01 d0                	add    %edx,%eax
  8005a0:	c1 e0 03             	shl    $0x3,%eax
  8005a3:	01 c8                	add    %ecx,%eax
  8005a5:	8a 40 04             	mov    0x4(%eax),%al
  8005a8:	84 c0                	test   %al,%al
  8005aa:	75 46                	jne    8005f2 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8005ac:	a1 20 40 80 00       	mov    0x804020,%eax
  8005b1:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8005b7:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005ba:	89 d0                	mov    %edx,%eax
  8005bc:	01 c0                	add    %eax,%eax
  8005be:	01 d0                	add    %edx,%eax
  8005c0:	c1 e0 03             	shl    $0x3,%eax
  8005c3:	01 c8                	add    %ecx,%eax
  8005c5:	8b 00                	mov    (%eax),%eax
  8005c7:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8005ca:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005cd:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8005d2:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8005d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005d7:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005de:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e1:	01 c8                	add    %ecx,%eax
  8005e3:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8005e5:	39 c2                	cmp    %eax,%edx
  8005e7:	75 09                	jne    8005f2 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8005e9:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8005f0:	eb 15                	jmp    800607 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005f2:	ff 45 e8             	incl   -0x18(%ebp)
  8005f5:	a1 20 40 80 00       	mov    0x804020,%eax
  8005fa:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800600:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800603:	39 c2                	cmp    %eax,%edx
  800605:	77 85                	ja     80058c <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800607:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80060b:	75 14                	jne    800621 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80060d:	83 ec 04             	sub    $0x4,%esp
  800610:	68 68 31 80 00       	push   $0x803168
  800615:	6a 3a                	push   $0x3a
  800617:	68 5c 31 80 00       	push   $0x80315c
  80061c:	e8 88 fe ff ff       	call   8004a9 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800621:	ff 45 f0             	incl   -0x10(%ebp)
  800624:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800627:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80062a:	0f 8c 2f ff ff ff    	jl     80055f <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800630:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800637:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80063e:	eb 26                	jmp    800666 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800640:	a1 20 40 80 00       	mov    0x804020,%eax
  800645:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80064b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80064e:	89 d0                	mov    %edx,%eax
  800650:	01 c0                	add    %eax,%eax
  800652:	01 d0                	add    %edx,%eax
  800654:	c1 e0 03             	shl    $0x3,%eax
  800657:	01 c8                	add    %ecx,%eax
  800659:	8a 40 04             	mov    0x4(%eax),%al
  80065c:	3c 01                	cmp    $0x1,%al
  80065e:	75 03                	jne    800663 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800660:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800663:	ff 45 e0             	incl   -0x20(%ebp)
  800666:	a1 20 40 80 00       	mov    0x804020,%eax
  80066b:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800671:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800674:	39 c2                	cmp    %eax,%edx
  800676:	77 c8                	ja     800640 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800678:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80067b:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80067e:	74 14                	je     800694 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800680:	83 ec 04             	sub    $0x4,%esp
  800683:	68 bc 31 80 00       	push   $0x8031bc
  800688:	6a 44                	push   $0x44
  80068a:	68 5c 31 80 00       	push   $0x80315c
  80068f:	e8 15 fe ff ff       	call   8004a9 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800694:	90                   	nop
  800695:	c9                   	leave  
  800696:	c3                   	ret    

00800697 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800697:	55                   	push   %ebp
  800698:	89 e5                	mov    %esp,%ebp
  80069a:	53                   	push   %ebx
  80069b:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80069e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006a1:	8b 00                	mov    (%eax),%eax
  8006a3:	8d 48 01             	lea    0x1(%eax),%ecx
  8006a6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006a9:	89 0a                	mov    %ecx,(%edx)
  8006ab:	8b 55 08             	mov    0x8(%ebp),%edx
  8006ae:	88 d1                	mov    %dl,%cl
  8006b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006b3:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8006b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006ba:	8b 00                	mov    (%eax),%eax
  8006bc:	3d ff 00 00 00       	cmp    $0xff,%eax
  8006c1:	75 30                	jne    8006f3 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8006c3:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  8006c9:	a0 40 40 80 00       	mov    0x804040,%al
  8006ce:	0f b6 c0             	movzbl %al,%eax
  8006d1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8006d4:	8b 09                	mov    (%ecx),%ecx
  8006d6:	89 cb                	mov    %ecx,%ebx
  8006d8:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8006db:	83 c1 08             	add    $0x8,%ecx
  8006de:	52                   	push   %edx
  8006df:	50                   	push   %eax
  8006e0:	53                   	push   %ebx
  8006e1:	51                   	push   %ecx
  8006e2:	e8 79 17 00 00       	call   801e60 <sys_cputs>
  8006e7:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8006ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006ed:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8006f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006f6:	8b 40 04             	mov    0x4(%eax),%eax
  8006f9:	8d 50 01             	lea    0x1(%eax),%edx
  8006fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006ff:	89 50 04             	mov    %edx,0x4(%eax)
}
  800702:	90                   	nop
  800703:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800706:	c9                   	leave  
  800707:	c3                   	ret    

00800708 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800708:	55                   	push   %ebp
  800709:	89 e5                	mov    %esp,%ebp
  80070b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800711:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800718:	00 00 00 
	b.cnt = 0;
  80071b:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800722:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800725:	ff 75 0c             	pushl  0xc(%ebp)
  800728:	ff 75 08             	pushl  0x8(%ebp)
  80072b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800731:	50                   	push   %eax
  800732:	68 97 06 80 00       	push   $0x800697
  800737:	e8 5a 02 00 00       	call   800996 <vprintfmt>
  80073c:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80073f:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800745:	a0 40 40 80 00       	mov    0x804040,%al
  80074a:	0f b6 c0             	movzbl %al,%eax
  80074d:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800753:	52                   	push   %edx
  800754:	50                   	push   %eax
  800755:	51                   	push   %ecx
  800756:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80075c:	83 c0 08             	add    $0x8,%eax
  80075f:	50                   	push   %eax
  800760:	e8 fb 16 00 00       	call   801e60 <sys_cputs>
  800765:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800768:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  80076f:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800775:	c9                   	leave  
  800776:	c3                   	ret    

00800777 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800777:	55                   	push   %ebp
  800778:	89 e5                	mov    %esp,%ebp
  80077a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80077d:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800784:	8d 45 0c             	lea    0xc(%ebp),%eax
  800787:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80078a:	8b 45 08             	mov    0x8(%ebp),%eax
  80078d:	83 ec 08             	sub    $0x8,%esp
  800790:	ff 75 f4             	pushl  -0xc(%ebp)
  800793:	50                   	push   %eax
  800794:	e8 6f ff ff ff       	call   800708 <vcprintf>
  800799:	83 c4 10             	add    $0x10,%esp
  80079c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80079f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007a2:	c9                   	leave  
  8007a3:	c3                   	ret    

008007a4 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8007a4:	55                   	push   %ebp
  8007a5:	89 e5                	mov    %esp,%ebp
  8007a7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007aa:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8007b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b4:	c1 e0 08             	shl    $0x8,%eax
  8007b7:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  8007bc:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007bf:	83 c0 04             	add    $0x4,%eax
  8007c2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007c8:	83 ec 08             	sub    $0x8,%esp
  8007cb:	ff 75 f4             	pushl  -0xc(%ebp)
  8007ce:	50                   	push   %eax
  8007cf:	e8 34 ff ff ff       	call   800708 <vcprintf>
  8007d4:	83 c4 10             	add    $0x10,%esp
  8007d7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8007da:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  8007e1:	07 00 00 

	return cnt;
  8007e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007e7:	c9                   	leave  
  8007e8:	c3                   	ret    

008007e9 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8007e9:	55                   	push   %ebp
  8007ea:	89 e5                	mov    %esp,%ebp
  8007ec:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8007ef:	e8 b0 16 00 00       	call   801ea4 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8007f4:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007f7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8007fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fd:	83 ec 08             	sub    $0x8,%esp
  800800:	ff 75 f4             	pushl  -0xc(%ebp)
  800803:	50                   	push   %eax
  800804:	e8 ff fe ff ff       	call   800708 <vcprintf>
  800809:	83 c4 10             	add    $0x10,%esp
  80080c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80080f:	e8 aa 16 00 00       	call   801ebe <sys_unlock_cons>
	return cnt;
  800814:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800817:	c9                   	leave  
  800818:	c3                   	ret    

00800819 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800819:	55                   	push   %ebp
  80081a:	89 e5                	mov    %esp,%ebp
  80081c:	53                   	push   %ebx
  80081d:	83 ec 14             	sub    $0x14,%esp
  800820:	8b 45 10             	mov    0x10(%ebp),%eax
  800823:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800826:	8b 45 14             	mov    0x14(%ebp),%eax
  800829:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80082c:	8b 45 18             	mov    0x18(%ebp),%eax
  80082f:	ba 00 00 00 00       	mov    $0x0,%edx
  800834:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800837:	77 55                	ja     80088e <printnum+0x75>
  800839:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80083c:	72 05                	jb     800843 <printnum+0x2a>
  80083e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800841:	77 4b                	ja     80088e <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800843:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800846:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800849:	8b 45 18             	mov    0x18(%ebp),%eax
  80084c:	ba 00 00 00 00       	mov    $0x0,%edx
  800851:	52                   	push   %edx
  800852:	50                   	push   %eax
  800853:	ff 75 f4             	pushl  -0xc(%ebp)
  800856:	ff 75 f0             	pushl  -0x10(%ebp)
  800859:	e8 f6 22 00 00       	call   802b54 <__udivdi3>
  80085e:	83 c4 10             	add    $0x10,%esp
  800861:	83 ec 04             	sub    $0x4,%esp
  800864:	ff 75 20             	pushl  0x20(%ebp)
  800867:	53                   	push   %ebx
  800868:	ff 75 18             	pushl  0x18(%ebp)
  80086b:	52                   	push   %edx
  80086c:	50                   	push   %eax
  80086d:	ff 75 0c             	pushl  0xc(%ebp)
  800870:	ff 75 08             	pushl  0x8(%ebp)
  800873:	e8 a1 ff ff ff       	call   800819 <printnum>
  800878:	83 c4 20             	add    $0x20,%esp
  80087b:	eb 1a                	jmp    800897 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80087d:	83 ec 08             	sub    $0x8,%esp
  800880:	ff 75 0c             	pushl  0xc(%ebp)
  800883:	ff 75 20             	pushl  0x20(%ebp)
  800886:	8b 45 08             	mov    0x8(%ebp),%eax
  800889:	ff d0                	call   *%eax
  80088b:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80088e:	ff 4d 1c             	decl   0x1c(%ebp)
  800891:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800895:	7f e6                	jg     80087d <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800897:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80089a:	bb 00 00 00 00       	mov    $0x0,%ebx
  80089f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008a2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008a5:	53                   	push   %ebx
  8008a6:	51                   	push   %ecx
  8008a7:	52                   	push   %edx
  8008a8:	50                   	push   %eax
  8008a9:	e8 b6 23 00 00       	call   802c64 <__umoddi3>
  8008ae:	83 c4 10             	add    $0x10,%esp
  8008b1:	05 34 34 80 00       	add    $0x803434,%eax
  8008b6:	8a 00                	mov    (%eax),%al
  8008b8:	0f be c0             	movsbl %al,%eax
  8008bb:	83 ec 08             	sub    $0x8,%esp
  8008be:	ff 75 0c             	pushl  0xc(%ebp)
  8008c1:	50                   	push   %eax
  8008c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c5:	ff d0                	call   *%eax
  8008c7:	83 c4 10             	add    $0x10,%esp
}
  8008ca:	90                   	nop
  8008cb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8008ce:	c9                   	leave  
  8008cf:	c3                   	ret    

008008d0 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8008d0:	55                   	push   %ebp
  8008d1:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8008d3:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8008d7:	7e 1c                	jle    8008f5 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8008d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008dc:	8b 00                	mov    (%eax),%eax
  8008de:	8d 50 08             	lea    0x8(%eax),%edx
  8008e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e4:	89 10                	mov    %edx,(%eax)
  8008e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e9:	8b 00                	mov    (%eax),%eax
  8008eb:	83 e8 08             	sub    $0x8,%eax
  8008ee:	8b 50 04             	mov    0x4(%eax),%edx
  8008f1:	8b 00                	mov    (%eax),%eax
  8008f3:	eb 40                	jmp    800935 <getuint+0x65>
	else if (lflag)
  8008f5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8008f9:	74 1e                	je     800919 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8008fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8008fe:	8b 00                	mov    (%eax),%eax
  800900:	8d 50 04             	lea    0x4(%eax),%edx
  800903:	8b 45 08             	mov    0x8(%ebp),%eax
  800906:	89 10                	mov    %edx,(%eax)
  800908:	8b 45 08             	mov    0x8(%ebp),%eax
  80090b:	8b 00                	mov    (%eax),%eax
  80090d:	83 e8 04             	sub    $0x4,%eax
  800910:	8b 00                	mov    (%eax),%eax
  800912:	ba 00 00 00 00       	mov    $0x0,%edx
  800917:	eb 1c                	jmp    800935 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800919:	8b 45 08             	mov    0x8(%ebp),%eax
  80091c:	8b 00                	mov    (%eax),%eax
  80091e:	8d 50 04             	lea    0x4(%eax),%edx
  800921:	8b 45 08             	mov    0x8(%ebp),%eax
  800924:	89 10                	mov    %edx,(%eax)
  800926:	8b 45 08             	mov    0x8(%ebp),%eax
  800929:	8b 00                	mov    (%eax),%eax
  80092b:	83 e8 04             	sub    $0x4,%eax
  80092e:	8b 00                	mov    (%eax),%eax
  800930:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800935:	5d                   	pop    %ebp
  800936:	c3                   	ret    

00800937 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800937:	55                   	push   %ebp
  800938:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80093a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80093e:	7e 1c                	jle    80095c <getint+0x25>
		return va_arg(*ap, long long);
  800940:	8b 45 08             	mov    0x8(%ebp),%eax
  800943:	8b 00                	mov    (%eax),%eax
  800945:	8d 50 08             	lea    0x8(%eax),%edx
  800948:	8b 45 08             	mov    0x8(%ebp),%eax
  80094b:	89 10                	mov    %edx,(%eax)
  80094d:	8b 45 08             	mov    0x8(%ebp),%eax
  800950:	8b 00                	mov    (%eax),%eax
  800952:	83 e8 08             	sub    $0x8,%eax
  800955:	8b 50 04             	mov    0x4(%eax),%edx
  800958:	8b 00                	mov    (%eax),%eax
  80095a:	eb 38                	jmp    800994 <getint+0x5d>
	else if (lflag)
  80095c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800960:	74 1a                	je     80097c <getint+0x45>
		return va_arg(*ap, long);
  800962:	8b 45 08             	mov    0x8(%ebp),%eax
  800965:	8b 00                	mov    (%eax),%eax
  800967:	8d 50 04             	lea    0x4(%eax),%edx
  80096a:	8b 45 08             	mov    0x8(%ebp),%eax
  80096d:	89 10                	mov    %edx,(%eax)
  80096f:	8b 45 08             	mov    0x8(%ebp),%eax
  800972:	8b 00                	mov    (%eax),%eax
  800974:	83 e8 04             	sub    $0x4,%eax
  800977:	8b 00                	mov    (%eax),%eax
  800979:	99                   	cltd   
  80097a:	eb 18                	jmp    800994 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80097c:	8b 45 08             	mov    0x8(%ebp),%eax
  80097f:	8b 00                	mov    (%eax),%eax
  800981:	8d 50 04             	lea    0x4(%eax),%edx
  800984:	8b 45 08             	mov    0x8(%ebp),%eax
  800987:	89 10                	mov    %edx,(%eax)
  800989:	8b 45 08             	mov    0x8(%ebp),%eax
  80098c:	8b 00                	mov    (%eax),%eax
  80098e:	83 e8 04             	sub    $0x4,%eax
  800991:	8b 00                	mov    (%eax),%eax
  800993:	99                   	cltd   
}
  800994:	5d                   	pop    %ebp
  800995:	c3                   	ret    

00800996 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800996:	55                   	push   %ebp
  800997:	89 e5                	mov    %esp,%ebp
  800999:	56                   	push   %esi
  80099a:	53                   	push   %ebx
  80099b:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80099e:	eb 17                	jmp    8009b7 <vprintfmt+0x21>
			if (ch == '\0')
  8009a0:	85 db                	test   %ebx,%ebx
  8009a2:	0f 84 c1 03 00 00    	je     800d69 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8009a8:	83 ec 08             	sub    $0x8,%esp
  8009ab:	ff 75 0c             	pushl  0xc(%ebp)
  8009ae:	53                   	push   %ebx
  8009af:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b2:	ff d0                	call   *%eax
  8009b4:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8009ba:	8d 50 01             	lea    0x1(%eax),%edx
  8009bd:	89 55 10             	mov    %edx,0x10(%ebp)
  8009c0:	8a 00                	mov    (%eax),%al
  8009c2:	0f b6 d8             	movzbl %al,%ebx
  8009c5:	83 fb 25             	cmp    $0x25,%ebx
  8009c8:	75 d6                	jne    8009a0 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8009ca:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8009ce:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8009d5:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8009dc:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8009e3:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8009ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8009ed:	8d 50 01             	lea    0x1(%eax),%edx
  8009f0:	89 55 10             	mov    %edx,0x10(%ebp)
  8009f3:	8a 00                	mov    (%eax),%al
  8009f5:	0f b6 d8             	movzbl %al,%ebx
  8009f8:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8009fb:	83 f8 5b             	cmp    $0x5b,%eax
  8009fe:	0f 87 3d 03 00 00    	ja     800d41 <vprintfmt+0x3ab>
  800a04:	8b 04 85 58 34 80 00 	mov    0x803458(,%eax,4),%eax
  800a0b:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a0d:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a11:	eb d7                	jmp    8009ea <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a13:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a17:	eb d1                	jmp    8009ea <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a19:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a20:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a23:	89 d0                	mov    %edx,%eax
  800a25:	c1 e0 02             	shl    $0x2,%eax
  800a28:	01 d0                	add    %edx,%eax
  800a2a:	01 c0                	add    %eax,%eax
  800a2c:	01 d8                	add    %ebx,%eax
  800a2e:	83 e8 30             	sub    $0x30,%eax
  800a31:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a34:	8b 45 10             	mov    0x10(%ebp),%eax
  800a37:	8a 00                	mov    (%eax),%al
  800a39:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a3c:	83 fb 2f             	cmp    $0x2f,%ebx
  800a3f:	7e 3e                	jle    800a7f <vprintfmt+0xe9>
  800a41:	83 fb 39             	cmp    $0x39,%ebx
  800a44:	7f 39                	jg     800a7f <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a46:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800a49:	eb d5                	jmp    800a20 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800a4b:	8b 45 14             	mov    0x14(%ebp),%eax
  800a4e:	83 c0 04             	add    $0x4,%eax
  800a51:	89 45 14             	mov    %eax,0x14(%ebp)
  800a54:	8b 45 14             	mov    0x14(%ebp),%eax
  800a57:	83 e8 04             	sub    $0x4,%eax
  800a5a:	8b 00                	mov    (%eax),%eax
  800a5c:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800a5f:	eb 1f                	jmp    800a80 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800a61:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a65:	79 83                	jns    8009ea <vprintfmt+0x54>
				width = 0;
  800a67:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800a6e:	e9 77 ff ff ff       	jmp    8009ea <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800a73:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800a7a:	e9 6b ff ff ff       	jmp    8009ea <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800a7f:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800a80:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a84:	0f 89 60 ff ff ff    	jns    8009ea <vprintfmt+0x54>
				width = precision, precision = -1;
  800a8a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a8d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800a90:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800a97:	e9 4e ff ff ff       	jmp    8009ea <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800a9c:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800a9f:	e9 46 ff ff ff       	jmp    8009ea <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800aa4:	8b 45 14             	mov    0x14(%ebp),%eax
  800aa7:	83 c0 04             	add    $0x4,%eax
  800aaa:	89 45 14             	mov    %eax,0x14(%ebp)
  800aad:	8b 45 14             	mov    0x14(%ebp),%eax
  800ab0:	83 e8 04             	sub    $0x4,%eax
  800ab3:	8b 00                	mov    (%eax),%eax
  800ab5:	83 ec 08             	sub    $0x8,%esp
  800ab8:	ff 75 0c             	pushl  0xc(%ebp)
  800abb:	50                   	push   %eax
  800abc:	8b 45 08             	mov    0x8(%ebp),%eax
  800abf:	ff d0                	call   *%eax
  800ac1:	83 c4 10             	add    $0x10,%esp
			break;
  800ac4:	e9 9b 02 00 00       	jmp    800d64 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800ac9:	8b 45 14             	mov    0x14(%ebp),%eax
  800acc:	83 c0 04             	add    $0x4,%eax
  800acf:	89 45 14             	mov    %eax,0x14(%ebp)
  800ad2:	8b 45 14             	mov    0x14(%ebp),%eax
  800ad5:	83 e8 04             	sub    $0x4,%eax
  800ad8:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800ada:	85 db                	test   %ebx,%ebx
  800adc:	79 02                	jns    800ae0 <vprintfmt+0x14a>
				err = -err;
  800ade:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800ae0:	83 fb 64             	cmp    $0x64,%ebx
  800ae3:	7f 0b                	jg     800af0 <vprintfmt+0x15a>
  800ae5:	8b 34 9d a0 32 80 00 	mov    0x8032a0(,%ebx,4),%esi
  800aec:	85 f6                	test   %esi,%esi
  800aee:	75 19                	jne    800b09 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800af0:	53                   	push   %ebx
  800af1:	68 45 34 80 00       	push   $0x803445
  800af6:	ff 75 0c             	pushl  0xc(%ebp)
  800af9:	ff 75 08             	pushl  0x8(%ebp)
  800afc:	e8 70 02 00 00       	call   800d71 <printfmt>
  800b01:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b04:	e9 5b 02 00 00       	jmp    800d64 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b09:	56                   	push   %esi
  800b0a:	68 4e 34 80 00       	push   $0x80344e
  800b0f:	ff 75 0c             	pushl  0xc(%ebp)
  800b12:	ff 75 08             	pushl  0x8(%ebp)
  800b15:	e8 57 02 00 00       	call   800d71 <printfmt>
  800b1a:	83 c4 10             	add    $0x10,%esp
			break;
  800b1d:	e9 42 02 00 00       	jmp    800d64 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b22:	8b 45 14             	mov    0x14(%ebp),%eax
  800b25:	83 c0 04             	add    $0x4,%eax
  800b28:	89 45 14             	mov    %eax,0x14(%ebp)
  800b2b:	8b 45 14             	mov    0x14(%ebp),%eax
  800b2e:	83 e8 04             	sub    $0x4,%eax
  800b31:	8b 30                	mov    (%eax),%esi
  800b33:	85 f6                	test   %esi,%esi
  800b35:	75 05                	jne    800b3c <vprintfmt+0x1a6>
				p = "(null)";
  800b37:	be 51 34 80 00       	mov    $0x803451,%esi
			if (width > 0 && padc != '-')
  800b3c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b40:	7e 6d                	jle    800baf <vprintfmt+0x219>
  800b42:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800b46:	74 67                	je     800baf <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800b48:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b4b:	83 ec 08             	sub    $0x8,%esp
  800b4e:	50                   	push   %eax
  800b4f:	56                   	push   %esi
  800b50:	e8 1e 03 00 00       	call   800e73 <strnlen>
  800b55:	83 c4 10             	add    $0x10,%esp
  800b58:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800b5b:	eb 16                	jmp    800b73 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800b5d:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800b61:	83 ec 08             	sub    $0x8,%esp
  800b64:	ff 75 0c             	pushl  0xc(%ebp)
  800b67:	50                   	push   %eax
  800b68:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6b:	ff d0                	call   *%eax
  800b6d:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800b70:	ff 4d e4             	decl   -0x1c(%ebp)
  800b73:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b77:	7f e4                	jg     800b5d <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b79:	eb 34                	jmp    800baf <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800b7b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800b7f:	74 1c                	je     800b9d <vprintfmt+0x207>
  800b81:	83 fb 1f             	cmp    $0x1f,%ebx
  800b84:	7e 05                	jle    800b8b <vprintfmt+0x1f5>
  800b86:	83 fb 7e             	cmp    $0x7e,%ebx
  800b89:	7e 12                	jle    800b9d <vprintfmt+0x207>
					putch('?', putdat);
  800b8b:	83 ec 08             	sub    $0x8,%esp
  800b8e:	ff 75 0c             	pushl  0xc(%ebp)
  800b91:	6a 3f                	push   $0x3f
  800b93:	8b 45 08             	mov    0x8(%ebp),%eax
  800b96:	ff d0                	call   *%eax
  800b98:	83 c4 10             	add    $0x10,%esp
  800b9b:	eb 0f                	jmp    800bac <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800b9d:	83 ec 08             	sub    $0x8,%esp
  800ba0:	ff 75 0c             	pushl  0xc(%ebp)
  800ba3:	53                   	push   %ebx
  800ba4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba7:	ff d0                	call   *%eax
  800ba9:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bac:	ff 4d e4             	decl   -0x1c(%ebp)
  800baf:	89 f0                	mov    %esi,%eax
  800bb1:	8d 70 01             	lea    0x1(%eax),%esi
  800bb4:	8a 00                	mov    (%eax),%al
  800bb6:	0f be d8             	movsbl %al,%ebx
  800bb9:	85 db                	test   %ebx,%ebx
  800bbb:	74 24                	je     800be1 <vprintfmt+0x24b>
  800bbd:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800bc1:	78 b8                	js     800b7b <vprintfmt+0x1e5>
  800bc3:	ff 4d e0             	decl   -0x20(%ebp)
  800bc6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800bca:	79 af                	jns    800b7b <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800bcc:	eb 13                	jmp    800be1 <vprintfmt+0x24b>
				putch(' ', putdat);
  800bce:	83 ec 08             	sub    $0x8,%esp
  800bd1:	ff 75 0c             	pushl  0xc(%ebp)
  800bd4:	6a 20                	push   $0x20
  800bd6:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd9:	ff d0                	call   *%eax
  800bdb:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800bde:	ff 4d e4             	decl   -0x1c(%ebp)
  800be1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800be5:	7f e7                	jg     800bce <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800be7:	e9 78 01 00 00       	jmp    800d64 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800bec:	83 ec 08             	sub    $0x8,%esp
  800bef:	ff 75 e8             	pushl  -0x18(%ebp)
  800bf2:	8d 45 14             	lea    0x14(%ebp),%eax
  800bf5:	50                   	push   %eax
  800bf6:	e8 3c fd ff ff       	call   800937 <getint>
  800bfb:	83 c4 10             	add    $0x10,%esp
  800bfe:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c01:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c04:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c07:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c0a:	85 d2                	test   %edx,%edx
  800c0c:	79 23                	jns    800c31 <vprintfmt+0x29b>
				putch('-', putdat);
  800c0e:	83 ec 08             	sub    $0x8,%esp
  800c11:	ff 75 0c             	pushl  0xc(%ebp)
  800c14:	6a 2d                	push   $0x2d
  800c16:	8b 45 08             	mov    0x8(%ebp),%eax
  800c19:	ff d0                	call   *%eax
  800c1b:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c1e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c21:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c24:	f7 d8                	neg    %eax
  800c26:	83 d2 00             	adc    $0x0,%edx
  800c29:	f7 da                	neg    %edx
  800c2b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c2e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c31:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c38:	e9 bc 00 00 00       	jmp    800cf9 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c3d:	83 ec 08             	sub    $0x8,%esp
  800c40:	ff 75 e8             	pushl  -0x18(%ebp)
  800c43:	8d 45 14             	lea    0x14(%ebp),%eax
  800c46:	50                   	push   %eax
  800c47:	e8 84 fc ff ff       	call   8008d0 <getuint>
  800c4c:	83 c4 10             	add    $0x10,%esp
  800c4f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c52:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800c55:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c5c:	e9 98 00 00 00       	jmp    800cf9 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800c61:	83 ec 08             	sub    $0x8,%esp
  800c64:	ff 75 0c             	pushl  0xc(%ebp)
  800c67:	6a 58                	push   $0x58
  800c69:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6c:	ff d0                	call   *%eax
  800c6e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c71:	83 ec 08             	sub    $0x8,%esp
  800c74:	ff 75 0c             	pushl  0xc(%ebp)
  800c77:	6a 58                	push   $0x58
  800c79:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7c:	ff d0                	call   *%eax
  800c7e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c81:	83 ec 08             	sub    $0x8,%esp
  800c84:	ff 75 0c             	pushl  0xc(%ebp)
  800c87:	6a 58                	push   $0x58
  800c89:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8c:	ff d0                	call   *%eax
  800c8e:	83 c4 10             	add    $0x10,%esp
			break;
  800c91:	e9 ce 00 00 00       	jmp    800d64 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800c96:	83 ec 08             	sub    $0x8,%esp
  800c99:	ff 75 0c             	pushl  0xc(%ebp)
  800c9c:	6a 30                	push   $0x30
  800c9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca1:	ff d0                	call   *%eax
  800ca3:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800ca6:	83 ec 08             	sub    $0x8,%esp
  800ca9:	ff 75 0c             	pushl  0xc(%ebp)
  800cac:	6a 78                	push   $0x78
  800cae:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb1:	ff d0                	call   *%eax
  800cb3:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800cb6:	8b 45 14             	mov    0x14(%ebp),%eax
  800cb9:	83 c0 04             	add    $0x4,%eax
  800cbc:	89 45 14             	mov    %eax,0x14(%ebp)
  800cbf:	8b 45 14             	mov    0x14(%ebp),%eax
  800cc2:	83 e8 04             	sub    $0x4,%eax
  800cc5:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800cc7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cca:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800cd1:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800cd8:	eb 1f                	jmp    800cf9 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800cda:	83 ec 08             	sub    $0x8,%esp
  800cdd:	ff 75 e8             	pushl  -0x18(%ebp)
  800ce0:	8d 45 14             	lea    0x14(%ebp),%eax
  800ce3:	50                   	push   %eax
  800ce4:	e8 e7 fb ff ff       	call   8008d0 <getuint>
  800ce9:	83 c4 10             	add    $0x10,%esp
  800cec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cef:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800cf2:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800cf9:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800cfd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d00:	83 ec 04             	sub    $0x4,%esp
  800d03:	52                   	push   %edx
  800d04:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d07:	50                   	push   %eax
  800d08:	ff 75 f4             	pushl  -0xc(%ebp)
  800d0b:	ff 75 f0             	pushl  -0x10(%ebp)
  800d0e:	ff 75 0c             	pushl  0xc(%ebp)
  800d11:	ff 75 08             	pushl  0x8(%ebp)
  800d14:	e8 00 fb ff ff       	call   800819 <printnum>
  800d19:	83 c4 20             	add    $0x20,%esp
			break;
  800d1c:	eb 46                	jmp    800d64 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d1e:	83 ec 08             	sub    $0x8,%esp
  800d21:	ff 75 0c             	pushl  0xc(%ebp)
  800d24:	53                   	push   %ebx
  800d25:	8b 45 08             	mov    0x8(%ebp),%eax
  800d28:	ff d0                	call   *%eax
  800d2a:	83 c4 10             	add    $0x10,%esp
			break;
  800d2d:	eb 35                	jmp    800d64 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d2f:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800d36:	eb 2c                	jmp    800d64 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d38:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800d3f:	eb 23                	jmp    800d64 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d41:	83 ec 08             	sub    $0x8,%esp
  800d44:	ff 75 0c             	pushl  0xc(%ebp)
  800d47:	6a 25                	push   $0x25
  800d49:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4c:	ff d0                	call   *%eax
  800d4e:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800d51:	ff 4d 10             	decl   0x10(%ebp)
  800d54:	eb 03                	jmp    800d59 <vprintfmt+0x3c3>
  800d56:	ff 4d 10             	decl   0x10(%ebp)
  800d59:	8b 45 10             	mov    0x10(%ebp),%eax
  800d5c:	48                   	dec    %eax
  800d5d:	8a 00                	mov    (%eax),%al
  800d5f:	3c 25                	cmp    $0x25,%al
  800d61:	75 f3                	jne    800d56 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800d63:	90                   	nop
		}
	}
  800d64:	e9 35 fc ff ff       	jmp    80099e <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800d69:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800d6a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d6d:	5b                   	pop    %ebx
  800d6e:	5e                   	pop    %esi
  800d6f:	5d                   	pop    %ebp
  800d70:	c3                   	ret    

00800d71 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800d71:	55                   	push   %ebp
  800d72:	89 e5                	mov    %esp,%ebp
  800d74:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800d77:	8d 45 10             	lea    0x10(%ebp),%eax
  800d7a:	83 c0 04             	add    $0x4,%eax
  800d7d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800d80:	8b 45 10             	mov    0x10(%ebp),%eax
  800d83:	ff 75 f4             	pushl  -0xc(%ebp)
  800d86:	50                   	push   %eax
  800d87:	ff 75 0c             	pushl  0xc(%ebp)
  800d8a:	ff 75 08             	pushl  0x8(%ebp)
  800d8d:	e8 04 fc ff ff       	call   800996 <vprintfmt>
  800d92:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800d95:	90                   	nop
  800d96:	c9                   	leave  
  800d97:	c3                   	ret    

00800d98 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800d98:	55                   	push   %ebp
  800d99:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800d9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d9e:	8b 40 08             	mov    0x8(%eax),%eax
  800da1:	8d 50 01             	lea    0x1(%eax),%edx
  800da4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800da7:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800daa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dad:	8b 10                	mov    (%eax),%edx
  800daf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800db2:	8b 40 04             	mov    0x4(%eax),%eax
  800db5:	39 c2                	cmp    %eax,%edx
  800db7:	73 12                	jae    800dcb <sprintputch+0x33>
		*b->buf++ = ch;
  800db9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dbc:	8b 00                	mov    (%eax),%eax
  800dbe:	8d 48 01             	lea    0x1(%eax),%ecx
  800dc1:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dc4:	89 0a                	mov    %ecx,(%edx)
  800dc6:	8b 55 08             	mov    0x8(%ebp),%edx
  800dc9:	88 10                	mov    %dl,(%eax)
}
  800dcb:	90                   	nop
  800dcc:	5d                   	pop    %ebp
  800dcd:	c3                   	ret    

00800dce <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800dce:	55                   	push   %ebp
  800dcf:	89 e5                	mov    %esp,%ebp
  800dd1:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800dd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd7:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800dda:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ddd:	8d 50 ff             	lea    -0x1(%eax),%edx
  800de0:	8b 45 08             	mov    0x8(%ebp),%eax
  800de3:	01 d0                	add    %edx,%eax
  800de5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800de8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800def:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800df3:	74 06                	je     800dfb <vsnprintf+0x2d>
  800df5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800df9:	7f 07                	jg     800e02 <vsnprintf+0x34>
		return -E_INVAL;
  800dfb:	b8 03 00 00 00       	mov    $0x3,%eax
  800e00:	eb 20                	jmp    800e22 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e02:	ff 75 14             	pushl  0x14(%ebp)
  800e05:	ff 75 10             	pushl  0x10(%ebp)
  800e08:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e0b:	50                   	push   %eax
  800e0c:	68 98 0d 80 00       	push   $0x800d98
  800e11:	e8 80 fb ff ff       	call   800996 <vprintfmt>
  800e16:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e19:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e1c:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e1f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e22:	c9                   	leave  
  800e23:	c3                   	ret    

00800e24 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e24:	55                   	push   %ebp
  800e25:	89 e5                	mov    %esp,%ebp
  800e27:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e2a:	8d 45 10             	lea    0x10(%ebp),%eax
  800e2d:	83 c0 04             	add    $0x4,%eax
  800e30:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e33:	8b 45 10             	mov    0x10(%ebp),%eax
  800e36:	ff 75 f4             	pushl  -0xc(%ebp)
  800e39:	50                   	push   %eax
  800e3a:	ff 75 0c             	pushl  0xc(%ebp)
  800e3d:	ff 75 08             	pushl  0x8(%ebp)
  800e40:	e8 89 ff ff ff       	call   800dce <vsnprintf>
  800e45:	83 c4 10             	add    $0x10,%esp
  800e48:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800e4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e4e:	c9                   	leave  
  800e4f:	c3                   	ret    

00800e50 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800e50:	55                   	push   %ebp
  800e51:	89 e5                	mov    %esp,%ebp
  800e53:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800e56:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e5d:	eb 06                	jmp    800e65 <strlen+0x15>
		n++;
  800e5f:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e62:	ff 45 08             	incl   0x8(%ebp)
  800e65:	8b 45 08             	mov    0x8(%ebp),%eax
  800e68:	8a 00                	mov    (%eax),%al
  800e6a:	84 c0                	test   %al,%al
  800e6c:	75 f1                	jne    800e5f <strlen+0xf>
		n++;
	return n;
  800e6e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e71:	c9                   	leave  
  800e72:	c3                   	ret    

00800e73 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800e73:	55                   	push   %ebp
  800e74:	89 e5                	mov    %esp,%ebp
  800e76:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e79:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e80:	eb 09                	jmp    800e8b <strnlen+0x18>
		n++;
  800e82:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e85:	ff 45 08             	incl   0x8(%ebp)
  800e88:	ff 4d 0c             	decl   0xc(%ebp)
  800e8b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e8f:	74 09                	je     800e9a <strnlen+0x27>
  800e91:	8b 45 08             	mov    0x8(%ebp),%eax
  800e94:	8a 00                	mov    (%eax),%al
  800e96:	84 c0                	test   %al,%al
  800e98:	75 e8                	jne    800e82 <strnlen+0xf>
		n++;
	return n;
  800e9a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e9d:	c9                   	leave  
  800e9e:	c3                   	ret    

00800e9f <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e9f:	55                   	push   %ebp
  800ea0:	89 e5                	mov    %esp,%ebp
  800ea2:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ea5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800eab:	90                   	nop
  800eac:	8b 45 08             	mov    0x8(%ebp),%eax
  800eaf:	8d 50 01             	lea    0x1(%eax),%edx
  800eb2:	89 55 08             	mov    %edx,0x8(%ebp)
  800eb5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800eb8:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ebb:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ebe:	8a 12                	mov    (%edx),%dl
  800ec0:	88 10                	mov    %dl,(%eax)
  800ec2:	8a 00                	mov    (%eax),%al
  800ec4:	84 c0                	test   %al,%al
  800ec6:	75 e4                	jne    800eac <strcpy+0xd>
		/* do nothing */;
	return ret;
  800ec8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ecb:	c9                   	leave  
  800ecc:	c3                   	ret    

00800ecd <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800ecd:	55                   	push   %ebp
  800ece:	89 e5                	mov    %esp,%ebp
  800ed0:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800ed3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800ed9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ee0:	eb 1f                	jmp    800f01 <strncpy+0x34>
		*dst++ = *src;
  800ee2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee5:	8d 50 01             	lea    0x1(%eax),%edx
  800ee8:	89 55 08             	mov    %edx,0x8(%ebp)
  800eeb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800eee:	8a 12                	mov    (%edx),%dl
  800ef0:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800ef2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef5:	8a 00                	mov    (%eax),%al
  800ef7:	84 c0                	test   %al,%al
  800ef9:	74 03                	je     800efe <strncpy+0x31>
			src++;
  800efb:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800efe:	ff 45 fc             	incl   -0x4(%ebp)
  800f01:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f04:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f07:	72 d9                	jb     800ee2 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f09:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f0c:	c9                   	leave  
  800f0d:	c3                   	ret    

00800f0e <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f0e:	55                   	push   %ebp
  800f0f:	89 e5                	mov    %esp,%ebp
  800f11:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f14:	8b 45 08             	mov    0x8(%ebp),%eax
  800f17:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f1a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f1e:	74 30                	je     800f50 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f20:	eb 16                	jmp    800f38 <strlcpy+0x2a>
			*dst++ = *src++;
  800f22:	8b 45 08             	mov    0x8(%ebp),%eax
  800f25:	8d 50 01             	lea    0x1(%eax),%edx
  800f28:	89 55 08             	mov    %edx,0x8(%ebp)
  800f2b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f2e:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f31:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f34:	8a 12                	mov    (%edx),%dl
  800f36:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f38:	ff 4d 10             	decl   0x10(%ebp)
  800f3b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f3f:	74 09                	je     800f4a <strlcpy+0x3c>
  800f41:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f44:	8a 00                	mov    (%eax),%al
  800f46:	84 c0                	test   %al,%al
  800f48:	75 d8                	jne    800f22 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800f4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4d:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800f50:	8b 55 08             	mov    0x8(%ebp),%edx
  800f53:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f56:	29 c2                	sub    %eax,%edx
  800f58:	89 d0                	mov    %edx,%eax
}
  800f5a:	c9                   	leave  
  800f5b:	c3                   	ret    

00800f5c <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800f5c:	55                   	push   %ebp
  800f5d:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f5f:	eb 06                	jmp    800f67 <strcmp+0xb>
		p++, q++;
  800f61:	ff 45 08             	incl   0x8(%ebp)
  800f64:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800f67:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6a:	8a 00                	mov    (%eax),%al
  800f6c:	84 c0                	test   %al,%al
  800f6e:	74 0e                	je     800f7e <strcmp+0x22>
  800f70:	8b 45 08             	mov    0x8(%ebp),%eax
  800f73:	8a 10                	mov    (%eax),%dl
  800f75:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f78:	8a 00                	mov    (%eax),%al
  800f7a:	38 c2                	cmp    %al,%dl
  800f7c:	74 e3                	je     800f61 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800f7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f81:	8a 00                	mov    (%eax),%al
  800f83:	0f b6 d0             	movzbl %al,%edx
  800f86:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f89:	8a 00                	mov    (%eax),%al
  800f8b:	0f b6 c0             	movzbl %al,%eax
  800f8e:	29 c2                	sub    %eax,%edx
  800f90:	89 d0                	mov    %edx,%eax
}
  800f92:	5d                   	pop    %ebp
  800f93:	c3                   	ret    

00800f94 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800f94:	55                   	push   %ebp
  800f95:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800f97:	eb 09                	jmp    800fa2 <strncmp+0xe>
		n--, p++, q++;
  800f99:	ff 4d 10             	decl   0x10(%ebp)
  800f9c:	ff 45 08             	incl   0x8(%ebp)
  800f9f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800fa2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa6:	74 17                	je     800fbf <strncmp+0x2b>
  800fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fab:	8a 00                	mov    (%eax),%al
  800fad:	84 c0                	test   %al,%al
  800faf:	74 0e                	je     800fbf <strncmp+0x2b>
  800fb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb4:	8a 10                	mov    (%eax),%dl
  800fb6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb9:	8a 00                	mov    (%eax),%al
  800fbb:	38 c2                	cmp    %al,%dl
  800fbd:	74 da                	je     800f99 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800fbf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fc3:	75 07                	jne    800fcc <strncmp+0x38>
		return 0;
  800fc5:	b8 00 00 00 00       	mov    $0x0,%eax
  800fca:	eb 14                	jmp    800fe0 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800fcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcf:	8a 00                	mov    (%eax),%al
  800fd1:	0f b6 d0             	movzbl %al,%edx
  800fd4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd7:	8a 00                	mov    (%eax),%al
  800fd9:	0f b6 c0             	movzbl %al,%eax
  800fdc:	29 c2                	sub    %eax,%edx
  800fde:	89 d0                	mov    %edx,%eax
}
  800fe0:	5d                   	pop    %ebp
  800fe1:	c3                   	ret    

00800fe2 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800fe2:	55                   	push   %ebp
  800fe3:	89 e5                	mov    %esp,%ebp
  800fe5:	83 ec 04             	sub    $0x4,%esp
  800fe8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800feb:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800fee:	eb 12                	jmp    801002 <strchr+0x20>
		if (*s == c)
  800ff0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff3:	8a 00                	mov    (%eax),%al
  800ff5:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ff8:	75 05                	jne    800fff <strchr+0x1d>
			return (char *) s;
  800ffa:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffd:	eb 11                	jmp    801010 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800fff:	ff 45 08             	incl   0x8(%ebp)
  801002:	8b 45 08             	mov    0x8(%ebp),%eax
  801005:	8a 00                	mov    (%eax),%al
  801007:	84 c0                	test   %al,%al
  801009:	75 e5                	jne    800ff0 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80100b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801010:	c9                   	leave  
  801011:	c3                   	ret    

00801012 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801012:	55                   	push   %ebp
  801013:	89 e5                	mov    %esp,%ebp
  801015:	83 ec 04             	sub    $0x4,%esp
  801018:	8b 45 0c             	mov    0xc(%ebp),%eax
  80101b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80101e:	eb 0d                	jmp    80102d <strfind+0x1b>
		if (*s == c)
  801020:	8b 45 08             	mov    0x8(%ebp),%eax
  801023:	8a 00                	mov    (%eax),%al
  801025:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801028:	74 0e                	je     801038 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80102a:	ff 45 08             	incl   0x8(%ebp)
  80102d:	8b 45 08             	mov    0x8(%ebp),%eax
  801030:	8a 00                	mov    (%eax),%al
  801032:	84 c0                	test   %al,%al
  801034:	75 ea                	jne    801020 <strfind+0xe>
  801036:	eb 01                	jmp    801039 <strfind+0x27>
		if (*s == c)
			break;
  801038:	90                   	nop
	return (char *) s;
  801039:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80103c:	c9                   	leave  
  80103d:	c3                   	ret    

0080103e <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80103e:	55                   	push   %ebp
  80103f:	89 e5                	mov    %esp,%ebp
  801041:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801044:	8b 45 08             	mov    0x8(%ebp),%eax
  801047:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80104a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80104e:	76 63                	jbe    8010b3 <memset+0x75>
		uint64 data_block = c;
  801050:	8b 45 0c             	mov    0xc(%ebp),%eax
  801053:	99                   	cltd   
  801054:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801057:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80105a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80105d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801060:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801064:	c1 e0 08             	shl    $0x8,%eax
  801067:	09 45 f0             	or     %eax,-0x10(%ebp)
  80106a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80106d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801070:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801073:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801077:	c1 e0 10             	shl    $0x10,%eax
  80107a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80107d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801080:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801083:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801086:	89 c2                	mov    %eax,%edx
  801088:	b8 00 00 00 00       	mov    $0x0,%eax
  80108d:	09 45 f0             	or     %eax,-0x10(%ebp)
  801090:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801093:	eb 18                	jmp    8010ad <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801095:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801098:	8d 41 08             	lea    0x8(%ecx),%eax
  80109b:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80109e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010a1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010a4:	89 01                	mov    %eax,(%ecx)
  8010a6:	89 51 04             	mov    %edx,0x4(%ecx)
  8010a9:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8010ad:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010b1:	77 e2                	ja     801095 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8010b3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010b7:	74 23                	je     8010dc <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8010b9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010bc:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010bf:	eb 0e                	jmp    8010cf <memset+0x91>
			*p8++ = (uint8)c;
  8010c1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010c4:	8d 50 01             	lea    0x1(%eax),%edx
  8010c7:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010ca:	8b 55 0c             	mov    0xc(%ebp),%edx
  8010cd:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8010cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010d5:	89 55 10             	mov    %edx,0x10(%ebp)
  8010d8:	85 c0                	test   %eax,%eax
  8010da:	75 e5                	jne    8010c1 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8010dc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010df:	c9                   	leave  
  8010e0:	c3                   	ret    

008010e1 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8010e1:	55                   	push   %ebp
  8010e2:	89 e5                	mov    %esp,%ebp
  8010e4:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8010e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ea:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8010ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8010f3:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010f7:	76 24                	jbe    80111d <memcpy+0x3c>
		while(n >= 8){
  8010f9:	eb 1c                	jmp    801117 <memcpy+0x36>
			*d64 = *s64;
  8010fb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010fe:	8b 50 04             	mov    0x4(%eax),%edx
  801101:	8b 00                	mov    (%eax),%eax
  801103:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801106:	89 01                	mov    %eax,(%ecx)
  801108:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80110b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80110f:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801113:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801117:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80111b:	77 de                	ja     8010fb <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80111d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801121:	74 31                	je     801154 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801123:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801126:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801129:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80112c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80112f:	eb 16                	jmp    801147 <memcpy+0x66>
			*d8++ = *s8++;
  801131:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801134:	8d 50 01             	lea    0x1(%eax),%edx
  801137:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80113a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80113d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801140:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801143:	8a 12                	mov    (%edx),%dl
  801145:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801147:	8b 45 10             	mov    0x10(%ebp),%eax
  80114a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80114d:	89 55 10             	mov    %edx,0x10(%ebp)
  801150:	85 c0                	test   %eax,%eax
  801152:	75 dd                	jne    801131 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801154:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801157:	c9                   	leave  
  801158:	c3                   	ret    

00801159 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801159:	55                   	push   %ebp
  80115a:	89 e5                	mov    %esp,%ebp
  80115c:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80115f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801162:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801165:	8b 45 08             	mov    0x8(%ebp),%eax
  801168:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80116b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80116e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801171:	73 50                	jae    8011c3 <memmove+0x6a>
  801173:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801176:	8b 45 10             	mov    0x10(%ebp),%eax
  801179:	01 d0                	add    %edx,%eax
  80117b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80117e:	76 43                	jbe    8011c3 <memmove+0x6a>
		s += n;
  801180:	8b 45 10             	mov    0x10(%ebp),%eax
  801183:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801186:	8b 45 10             	mov    0x10(%ebp),%eax
  801189:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80118c:	eb 10                	jmp    80119e <memmove+0x45>
			*--d = *--s;
  80118e:	ff 4d f8             	decl   -0x8(%ebp)
  801191:	ff 4d fc             	decl   -0x4(%ebp)
  801194:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801197:	8a 10                	mov    (%eax),%dl
  801199:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80119c:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80119e:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011a4:	89 55 10             	mov    %edx,0x10(%ebp)
  8011a7:	85 c0                	test   %eax,%eax
  8011a9:	75 e3                	jne    80118e <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8011ab:	eb 23                	jmp    8011d0 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8011ad:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011b0:	8d 50 01             	lea    0x1(%eax),%edx
  8011b3:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8011b6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011b9:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011bc:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8011bf:	8a 12                	mov    (%edx),%dl
  8011c1:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8011c3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011c6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011c9:	89 55 10             	mov    %edx,0x10(%ebp)
  8011cc:	85 c0                	test   %eax,%eax
  8011ce:	75 dd                	jne    8011ad <memmove+0x54>
			*d++ = *s++;

	return dst;
  8011d0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011d3:	c9                   	leave  
  8011d4:	c3                   	ret    

008011d5 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8011d5:	55                   	push   %ebp
  8011d6:	89 e5                	mov    %esp,%ebp
  8011d8:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8011db:	8b 45 08             	mov    0x8(%ebp),%eax
  8011de:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8011e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011e4:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8011e7:	eb 2a                	jmp    801213 <memcmp+0x3e>
		if (*s1 != *s2)
  8011e9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ec:	8a 10                	mov    (%eax),%dl
  8011ee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011f1:	8a 00                	mov    (%eax),%al
  8011f3:	38 c2                	cmp    %al,%dl
  8011f5:	74 16                	je     80120d <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8011f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011fa:	8a 00                	mov    (%eax),%al
  8011fc:	0f b6 d0             	movzbl %al,%edx
  8011ff:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801202:	8a 00                	mov    (%eax),%al
  801204:	0f b6 c0             	movzbl %al,%eax
  801207:	29 c2                	sub    %eax,%edx
  801209:	89 d0                	mov    %edx,%eax
  80120b:	eb 18                	jmp    801225 <memcmp+0x50>
		s1++, s2++;
  80120d:	ff 45 fc             	incl   -0x4(%ebp)
  801210:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801213:	8b 45 10             	mov    0x10(%ebp),%eax
  801216:	8d 50 ff             	lea    -0x1(%eax),%edx
  801219:	89 55 10             	mov    %edx,0x10(%ebp)
  80121c:	85 c0                	test   %eax,%eax
  80121e:	75 c9                	jne    8011e9 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801220:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801225:	c9                   	leave  
  801226:	c3                   	ret    

00801227 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801227:	55                   	push   %ebp
  801228:	89 e5                	mov    %esp,%ebp
  80122a:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80122d:	8b 55 08             	mov    0x8(%ebp),%edx
  801230:	8b 45 10             	mov    0x10(%ebp),%eax
  801233:	01 d0                	add    %edx,%eax
  801235:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801238:	eb 15                	jmp    80124f <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80123a:	8b 45 08             	mov    0x8(%ebp),%eax
  80123d:	8a 00                	mov    (%eax),%al
  80123f:	0f b6 d0             	movzbl %al,%edx
  801242:	8b 45 0c             	mov    0xc(%ebp),%eax
  801245:	0f b6 c0             	movzbl %al,%eax
  801248:	39 c2                	cmp    %eax,%edx
  80124a:	74 0d                	je     801259 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80124c:	ff 45 08             	incl   0x8(%ebp)
  80124f:	8b 45 08             	mov    0x8(%ebp),%eax
  801252:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801255:	72 e3                	jb     80123a <memfind+0x13>
  801257:	eb 01                	jmp    80125a <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801259:	90                   	nop
	return (void *) s;
  80125a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80125d:	c9                   	leave  
  80125e:	c3                   	ret    

0080125f <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80125f:	55                   	push   %ebp
  801260:	89 e5                	mov    %esp,%ebp
  801262:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801265:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80126c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801273:	eb 03                	jmp    801278 <strtol+0x19>
		s++;
  801275:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801278:	8b 45 08             	mov    0x8(%ebp),%eax
  80127b:	8a 00                	mov    (%eax),%al
  80127d:	3c 20                	cmp    $0x20,%al
  80127f:	74 f4                	je     801275 <strtol+0x16>
  801281:	8b 45 08             	mov    0x8(%ebp),%eax
  801284:	8a 00                	mov    (%eax),%al
  801286:	3c 09                	cmp    $0x9,%al
  801288:	74 eb                	je     801275 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80128a:	8b 45 08             	mov    0x8(%ebp),%eax
  80128d:	8a 00                	mov    (%eax),%al
  80128f:	3c 2b                	cmp    $0x2b,%al
  801291:	75 05                	jne    801298 <strtol+0x39>
		s++;
  801293:	ff 45 08             	incl   0x8(%ebp)
  801296:	eb 13                	jmp    8012ab <strtol+0x4c>
	else if (*s == '-')
  801298:	8b 45 08             	mov    0x8(%ebp),%eax
  80129b:	8a 00                	mov    (%eax),%al
  80129d:	3c 2d                	cmp    $0x2d,%al
  80129f:	75 0a                	jne    8012ab <strtol+0x4c>
		s++, neg = 1;
  8012a1:	ff 45 08             	incl   0x8(%ebp)
  8012a4:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8012ab:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012af:	74 06                	je     8012b7 <strtol+0x58>
  8012b1:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8012b5:	75 20                	jne    8012d7 <strtol+0x78>
  8012b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ba:	8a 00                	mov    (%eax),%al
  8012bc:	3c 30                	cmp    $0x30,%al
  8012be:	75 17                	jne    8012d7 <strtol+0x78>
  8012c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c3:	40                   	inc    %eax
  8012c4:	8a 00                	mov    (%eax),%al
  8012c6:	3c 78                	cmp    $0x78,%al
  8012c8:	75 0d                	jne    8012d7 <strtol+0x78>
		s += 2, base = 16;
  8012ca:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8012ce:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8012d5:	eb 28                	jmp    8012ff <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8012d7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012db:	75 15                	jne    8012f2 <strtol+0x93>
  8012dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e0:	8a 00                	mov    (%eax),%al
  8012e2:	3c 30                	cmp    $0x30,%al
  8012e4:	75 0c                	jne    8012f2 <strtol+0x93>
		s++, base = 8;
  8012e6:	ff 45 08             	incl   0x8(%ebp)
  8012e9:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8012f0:	eb 0d                	jmp    8012ff <strtol+0xa0>
	else if (base == 0)
  8012f2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012f6:	75 07                	jne    8012ff <strtol+0xa0>
		base = 10;
  8012f8:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8012ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801302:	8a 00                	mov    (%eax),%al
  801304:	3c 2f                	cmp    $0x2f,%al
  801306:	7e 19                	jle    801321 <strtol+0xc2>
  801308:	8b 45 08             	mov    0x8(%ebp),%eax
  80130b:	8a 00                	mov    (%eax),%al
  80130d:	3c 39                	cmp    $0x39,%al
  80130f:	7f 10                	jg     801321 <strtol+0xc2>
			dig = *s - '0';
  801311:	8b 45 08             	mov    0x8(%ebp),%eax
  801314:	8a 00                	mov    (%eax),%al
  801316:	0f be c0             	movsbl %al,%eax
  801319:	83 e8 30             	sub    $0x30,%eax
  80131c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80131f:	eb 42                	jmp    801363 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801321:	8b 45 08             	mov    0x8(%ebp),%eax
  801324:	8a 00                	mov    (%eax),%al
  801326:	3c 60                	cmp    $0x60,%al
  801328:	7e 19                	jle    801343 <strtol+0xe4>
  80132a:	8b 45 08             	mov    0x8(%ebp),%eax
  80132d:	8a 00                	mov    (%eax),%al
  80132f:	3c 7a                	cmp    $0x7a,%al
  801331:	7f 10                	jg     801343 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801333:	8b 45 08             	mov    0x8(%ebp),%eax
  801336:	8a 00                	mov    (%eax),%al
  801338:	0f be c0             	movsbl %al,%eax
  80133b:	83 e8 57             	sub    $0x57,%eax
  80133e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801341:	eb 20                	jmp    801363 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801343:	8b 45 08             	mov    0x8(%ebp),%eax
  801346:	8a 00                	mov    (%eax),%al
  801348:	3c 40                	cmp    $0x40,%al
  80134a:	7e 39                	jle    801385 <strtol+0x126>
  80134c:	8b 45 08             	mov    0x8(%ebp),%eax
  80134f:	8a 00                	mov    (%eax),%al
  801351:	3c 5a                	cmp    $0x5a,%al
  801353:	7f 30                	jg     801385 <strtol+0x126>
			dig = *s - 'A' + 10;
  801355:	8b 45 08             	mov    0x8(%ebp),%eax
  801358:	8a 00                	mov    (%eax),%al
  80135a:	0f be c0             	movsbl %al,%eax
  80135d:	83 e8 37             	sub    $0x37,%eax
  801360:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801363:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801366:	3b 45 10             	cmp    0x10(%ebp),%eax
  801369:	7d 19                	jge    801384 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80136b:	ff 45 08             	incl   0x8(%ebp)
  80136e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801371:	0f af 45 10          	imul   0x10(%ebp),%eax
  801375:	89 c2                	mov    %eax,%edx
  801377:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80137a:	01 d0                	add    %edx,%eax
  80137c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80137f:	e9 7b ff ff ff       	jmp    8012ff <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801384:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801385:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801389:	74 08                	je     801393 <strtol+0x134>
		*endptr = (char *) s;
  80138b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80138e:	8b 55 08             	mov    0x8(%ebp),%edx
  801391:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801393:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801397:	74 07                	je     8013a0 <strtol+0x141>
  801399:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80139c:	f7 d8                	neg    %eax
  80139e:	eb 03                	jmp    8013a3 <strtol+0x144>
  8013a0:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013a3:	c9                   	leave  
  8013a4:	c3                   	ret    

008013a5 <ltostr>:

void
ltostr(long value, char *str)
{
  8013a5:	55                   	push   %ebp
  8013a6:	89 e5                	mov    %esp,%ebp
  8013a8:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8013ab:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8013b2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8013b9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013bd:	79 13                	jns    8013d2 <ltostr+0x2d>
	{
		neg = 1;
  8013bf:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8013c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c9:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8013cc:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8013cf:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8013d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d5:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8013da:	99                   	cltd   
  8013db:	f7 f9                	idiv   %ecx
  8013dd:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8013e0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013e3:	8d 50 01             	lea    0x1(%eax),%edx
  8013e6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8013e9:	89 c2                	mov    %eax,%edx
  8013eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ee:	01 d0                	add    %edx,%eax
  8013f0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013f3:	83 c2 30             	add    $0x30,%edx
  8013f6:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8013f8:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8013fb:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801400:	f7 e9                	imul   %ecx
  801402:	c1 fa 02             	sar    $0x2,%edx
  801405:	89 c8                	mov    %ecx,%eax
  801407:	c1 f8 1f             	sar    $0x1f,%eax
  80140a:	29 c2                	sub    %eax,%edx
  80140c:	89 d0                	mov    %edx,%eax
  80140e:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801411:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801415:	75 bb                	jne    8013d2 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801417:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80141e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801421:	48                   	dec    %eax
  801422:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801425:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801429:	74 3d                	je     801468 <ltostr+0xc3>
		start = 1 ;
  80142b:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801432:	eb 34                	jmp    801468 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801434:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801437:	8b 45 0c             	mov    0xc(%ebp),%eax
  80143a:	01 d0                	add    %edx,%eax
  80143c:	8a 00                	mov    (%eax),%al
  80143e:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801441:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801444:	8b 45 0c             	mov    0xc(%ebp),%eax
  801447:	01 c2                	add    %eax,%edx
  801449:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80144c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80144f:	01 c8                	add    %ecx,%eax
  801451:	8a 00                	mov    (%eax),%al
  801453:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801455:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801458:	8b 45 0c             	mov    0xc(%ebp),%eax
  80145b:	01 c2                	add    %eax,%edx
  80145d:	8a 45 eb             	mov    -0x15(%ebp),%al
  801460:	88 02                	mov    %al,(%edx)
		start++ ;
  801462:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801465:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801468:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80146b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80146e:	7c c4                	jl     801434 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801470:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801473:	8b 45 0c             	mov    0xc(%ebp),%eax
  801476:	01 d0                	add    %edx,%eax
  801478:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80147b:	90                   	nop
  80147c:	c9                   	leave  
  80147d:	c3                   	ret    

0080147e <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80147e:	55                   	push   %ebp
  80147f:	89 e5                	mov    %esp,%ebp
  801481:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801484:	ff 75 08             	pushl  0x8(%ebp)
  801487:	e8 c4 f9 ff ff       	call   800e50 <strlen>
  80148c:	83 c4 04             	add    $0x4,%esp
  80148f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801492:	ff 75 0c             	pushl  0xc(%ebp)
  801495:	e8 b6 f9 ff ff       	call   800e50 <strlen>
  80149a:	83 c4 04             	add    $0x4,%esp
  80149d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8014a0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8014a7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014ae:	eb 17                	jmp    8014c7 <strcconcat+0x49>
		final[s] = str1[s] ;
  8014b0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8014b6:	01 c2                	add    %eax,%edx
  8014b8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014be:	01 c8                	add    %ecx,%eax
  8014c0:	8a 00                	mov    (%eax),%al
  8014c2:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8014c4:	ff 45 fc             	incl   -0x4(%ebp)
  8014c7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014ca:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8014cd:	7c e1                	jl     8014b0 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8014cf:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8014d6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8014dd:	eb 1f                	jmp    8014fe <strcconcat+0x80>
		final[s++] = str2[i] ;
  8014df:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014e2:	8d 50 01             	lea    0x1(%eax),%edx
  8014e5:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8014e8:	89 c2                	mov    %eax,%edx
  8014ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ed:	01 c2                	add    %eax,%edx
  8014ef:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8014f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f5:	01 c8                	add    %ecx,%eax
  8014f7:	8a 00                	mov    (%eax),%al
  8014f9:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8014fb:	ff 45 f8             	incl   -0x8(%ebp)
  8014fe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801501:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801504:	7c d9                	jl     8014df <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801506:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801509:	8b 45 10             	mov    0x10(%ebp),%eax
  80150c:	01 d0                	add    %edx,%eax
  80150e:	c6 00 00             	movb   $0x0,(%eax)
}
  801511:	90                   	nop
  801512:	c9                   	leave  
  801513:	c3                   	ret    

00801514 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801514:	55                   	push   %ebp
  801515:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801517:	8b 45 14             	mov    0x14(%ebp),%eax
  80151a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801520:	8b 45 14             	mov    0x14(%ebp),%eax
  801523:	8b 00                	mov    (%eax),%eax
  801525:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80152c:	8b 45 10             	mov    0x10(%ebp),%eax
  80152f:	01 d0                	add    %edx,%eax
  801531:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801537:	eb 0c                	jmp    801545 <strsplit+0x31>
			*string++ = 0;
  801539:	8b 45 08             	mov    0x8(%ebp),%eax
  80153c:	8d 50 01             	lea    0x1(%eax),%edx
  80153f:	89 55 08             	mov    %edx,0x8(%ebp)
  801542:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801545:	8b 45 08             	mov    0x8(%ebp),%eax
  801548:	8a 00                	mov    (%eax),%al
  80154a:	84 c0                	test   %al,%al
  80154c:	74 18                	je     801566 <strsplit+0x52>
  80154e:	8b 45 08             	mov    0x8(%ebp),%eax
  801551:	8a 00                	mov    (%eax),%al
  801553:	0f be c0             	movsbl %al,%eax
  801556:	50                   	push   %eax
  801557:	ff 75 0c             	pushl  0xc(%ebp)
  80155a:	e8 83 fa ff ff       	call   800fe2 <strchr>
  80155f:	83 c4 08             	add    $0x8,%esp
  801562:	85 c0                	test   %eax,%eax
  801564:	75 d3                	jne    801539 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801566:	8b 45 08             	mov    0x8(%ebp),%eax
  801569:	8a 00                	mov    (%eax),%al
  80156b:	84 c0                	test   %al,%al
  80156d:	74 5a                	je     8015c9 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80156f:	8b 45 14             	mov    0x14(%ebp),%eax
  801572:	8b 00                	mov    (%eax),%eax
  801574:	83 f8 0f             	cmp    $0xf,%eax
  801577:	75 07                	jne    801580 <strsplit+0x6c>
		{
			return 0;
  801579:	b8 00 00 00 00       	mov    $0x0,%eax
  80157e:	eb 66                	jmp    8015e6 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801580:	8b 45 14             	mov    0x14(%ebp),%eax
  801583:	8b 00                	mov    (%eax),%eax
  801585:	8d 48 01             	lea    0x1(%eax),%ecx
  801588:	8b 55 14             	mov    0x14(%ebp),%edx
  80158b:	89 0a                	mov    %ecx,(%edx)
  80158d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801594:	8b 45 10             	mov    0x10(%ebp),%eax
  801597:	01 c2                	add    %eax,%edx
  801599:	8b 45 08             	mov    0x8(%ebp),%eax
  80159c:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80159e:	eb 03                	jmp    8015a3 <strsplit+0x8f>
			string++;
  8015a0:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a6:	8a 00                	mov    (%eax),%al
  8015a8:	84 c0                	test   %al,%al
  8015aa:	74 8b                	je     801537 <strsplit+0x23>
  8015ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8015af:	8a 00                	mov    (%eax),%al
  8015b1:	0f be c0             	movsbl %al,%eax
  8015b4:	50                   	push   %eax
  8015b5:	ff 75 0c             	pushl  0xc(%ebp)
  8015b8:	e8 25 fa ff ff       	call   800fe2 <strchr>
  8015bd:	83 c4 08             	add    $0x8,%esp
  8015c0:	85 c0                	test   %eax,%eax
  8015c2:	74 dc                	je     8015a0 <strsplit+0x8c>
			string++;
	}
  8015c4:	e9 6e ff ff ff       	jmp    801537 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8015c9:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8015ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8015cd:	8b 00                	mov    (%eax),%eax
  8015cf:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d9:	01 d0                	add    %edx,%eax
  8015db:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8015e1:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8015e6:	c9                   	leave  
  8015e7:	c3                   	ret    

008015e8 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8015e8:	55                   	push   %ebp
  8015e9:	89 e5                	mov    %esp,%ebp
  8015eb:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8015ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8015f4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8015fb:	eb 4a                	jmp    801647 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8015fd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801600:	8b 45 08             	mov    0x8(%ebp),%eax
  801603:	01 c2                	add    %eax,%edx
  801605:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801608:	8b 45 0c             	mov    0xc(%ebp),%eax
  80160b:	01 c8                	add    %ecx,%eax
  80160d:	8a 00                	mov    (%eax),%al
  80160f:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801611:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801614:	8b 45 0c             	mov    0xc(%ebp),%eax
  801617:	01 d0                	add    %edx,%eax
  801619:	8a 00                	mov    (%eax),%al
  80161b:	3c 40                	cmp    $0x40,%al
  80161d:	7e 25                	jle    801644 <str2lower+0x5c>
  80161f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801622:	8b 45 0c             	mov    0xc(%ebp),%eax
  801625:	01 d0                	add    %edx,%eax
  801627:	8a 00                	mov    (%eax),%al
  801629:	3c 5a                	cmp    $0x5a,%al
  80162b:	7f 17                	jg     801644 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80162d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801630:	8b 45 08             	mov    0x8(%ebp),%eax
  801633:	01 d0                	add    %edx,%eax
  801635:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801638:	8b 55 08             	mov    0x8(%ebp),%edx
  80163b:	01 ca                	add    %ecx,%edx
  80163d:	8a 12                	mov    (%edx),%dl
  80163f:	83 c2 20             	add    $0x20,%edx
  801642:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801644:	ff 45 fc             	incl   -0x4(%ebp)
  801647:	ff 75 0c             	pushl  0xc(%ebp)
  80164a:	e8 01 f8 ff ff       	call   800e50 <strlen>
  80164f:	83 c4 04             	add    $0x4,%esp
  801652:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801655:	7f a6                	jg     8015fd <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801657:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80165a:	c9                   	leave  
  80165b:	c3                   	ret    

0080165c <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  80165c:	55                   	push   %ebp
  80165d:	89 e5                	mov    %esp,%ebp
  80165f:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801662:	a1 10 40 80 00       	mov    0x804010,%eax
  801667:	85 c0                	test   %eax,%eax
  801669:	74 2d                	je     801698 <uheap_init+0x3c>
	{
		buddy_init();
  80166b:	e8 38 0d 00 00       	call   8023a8 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801670:	e8 e2 0b 00 00       	call   802257 <sys_get_uheap_strategy>
  801675:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  80167a:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801681:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801684:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  80168b:	00 00 80 
		__firstTimeFlag = 0;
  80168e:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801695:	00 00 00 
	}
}
  801698:	90                   	nop
  801699:	c9                   	leave  
  80169a:	c3                   	ret    

0080169b <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  80169b:	55                   	push   %ebp
  80169c:	89 e5                	mov    %esp,%ebp
  80169e:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8016a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8016a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016aa:	05 00 00 00 80       	add    $0x80000000,%eax
  8016af:	c1 e8 0c             	shr    $0xc,%eax
  8016b2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8016b5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016b8:	c9                   	leave  
  8016b9:	c3                   	ret    

008016ba <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8016ba:	55                   	push   %ebp
  8016bb:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8016bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c0:	05 00 00 08 00       	add    $0x80000,%eax
  8016c5:	c1 e0 0c             	shl    $0xc,%eax
}
  8016c8:	5d                   	pop    %ebp
  8016c9:	c3                   	ret    

008016ca <uremgap>:

void uremgap(uint32 curgap)
{
  8016ca:	55                   	push   %ebp
  8016cb:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8016cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d0:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8016d7:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8016dc:	74 1d                	je     8016fb <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8016de:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e1:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8016e8:	8b 55 08             	mov    0x8(%ebp),%edx
  8016eb:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  8016f2:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  8016f9:	eb 0f                	jmp    80170a <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  8016fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fe:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801705:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  80170a:	8b 45 08             	mov    0x8(%ebp),%eax
  80170d:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801714:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801719:	74 1d                	je     801738 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80171b:	8b 45 08             	mov    0x8(%ebp),%eax
  80171e:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801725:	8b 55 08             	mov    0x8(%ebp),%edx
  801728:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  80172f:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801736:	eb 0f                	jmp    801747 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801738:	8b 45 08             	mov    0x8(%ebp),%eax
  80173b:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801742:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801747:	8b 45 08             	mov    0x8(%ebp),%eax
  80174a:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801751:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801755:	8b 45 08             	mov    0x8(%ebp),%eax
  801758:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  80175f:	00 00 00 a0 
}
  801763:	90                   	nop
  801764:	5d                   	pop    %ebp
  801765:	c3                   	ret    

00801766 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801766:	55                   	push   %ebp
  801767:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801769:	8b 45 0c             	mov    0xc(%ebp),%eax
  80176c:	8b 55 08             	mov    0x8(%ebp),%edx
  80176f:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801776:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  80177d:	75 1a                	jne    801799 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  80177f:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801785:	8b 45 0c             	mov    0xc(%ebp),%eax
  801788:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  80178f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801792:	a3 08 40 80 00       	mov    %eax,0x804008
  801797:	eb 21                	jmp    8017ba <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801799:	8b 45 08             	mov    0x8(%ebp),%eax
  80179c:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  8017a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017a6:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  8017ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017b3:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8017ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017bd:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8017c4:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8017c9:	74 16                	je     8017e1 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8017cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017ce:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8017d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017d8:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  8017df:	eb 08                	jmp    8017e9 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  8017e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017e4:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  8017e9:	90                   	nop
  8017ea:	5d                   	pop    %ebp
  8017eb:	c3                   	ret    

008017ec <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8017ec:	55                   	push   %ebp
  8017ed:	89 e5                	mov    %esp,%ebp
  8017ef:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  8017f2:	83 ec 0c             	sub    $0xc,%esp
  8017f5:	68 00 10 00 00       	push   $0x1000
  8017fa:	e8 6a 00 00 00       	call   801869 <malloc>
  8017ff:	83 c4 10             	add    $0x10,%esp
  801802:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801805:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801809:	75 07                	jne    801812 <create_buddy_space+0x26>
  80180b:	b8 00 00 00 00       	mov    $0x0,%eax
  801810:	eb 22                	jmp    801834 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801812:	83 ec 0c             	sub    $0xc,%esp
  801815:	ff 75 f4             	pushl  -0xc(%ebp)
  801818:	e8 7e fe ff ff       	call   80169b <ugetindex>
  80181d:	83 c4 10             	add    $0x10,%esp
  801820:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801823:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801826:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  80182d:	01 00 00 00 
	return va;
  801831:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801834:	c9                   	leave  
  801835:	c3                   	ret    

00801836 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801836:	55                   	push   %ebp
  801837:	89 e5                	mov    %esp,%ebp
  801839:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  80183c:	ff 75 08             	pushl  0x8(%ebp)
  80183f:	e8 57 fe ff ff       	call   80169b <ugetindex>
  801844:	83 c4 04             	add    $0x4,%esp
  801847:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  80184a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80184d:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801854:	00 00 00 00 
	free(va);
  801858:	83 ec 0c             	sub    $0xc,%esp
  80185b:	ff 75 08             	pushl  0x8(%ebp)
  80185e:	e8 4c 02 00 00       	call   801aaf <free>
  801863:	83 c4 10             	add    $0x10,%esp
}
  801866:	90                   	nop
  801867:	c9                   	leave  
  801868:	c3                   	ret    

00801869 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801869:	55                   	push   %ebp
  80186a:	89 e5                	mov    %esp,%ebp
  80186c:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80186f:	e8 e8 fd ff ff       	call   80165c <uheap_init>
	if (size == 0) return NULL ;
  801874:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801878:	75 0a                	jne    801884 <malloc+0x1b>
  80187a:	b8 00 00 00 00       	mov    $0x0,%eax
  80187f:	e9 29 02 00 00       	jmp    801aad <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801884:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  80188b:	77 13                	ja     8018a0 <malloc+0x37>
  80188d:	83 ec 0c             	sub    $0xc,%esp
  801890:	ff 75 08             	pushl  0x8(%ebp)
  801893:	e8 ca 0b 00 00       	call   802462 <alloc_block>
  801898:	83 c4 10             	add    $0x10,%esp
  80189b:	e9 0d 02 00 00       	jmp    801aad <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8018a0:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8018a7:	76 0a                	jbe    8018b3 <malloc+0x4a>
  8018a9:	b8 00 00 00 00       	mov    $0x0,%eax
  8018ae:	e9 fa 01 00 00       	jmp    801aad <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8018b3:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8018ba:	8b 55 08             	mov    0x8(%ebp),%edx
  8018bd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018c0:	01 d0                	add    %edx,%eax
  8018c2:	48                   	dec    %eax
  8018c3:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8018c6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018c9:	ba 00 00 00 00       	mov    $0x0,%edx
  8018ce:	f7 75 ec             	divl   -0x14(%ebp)
  8018d1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018d4:	29 d0                	sub    %edx,%eax
  8018d6:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8018d9:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8018e0:	a1 08 40 80 00       	mov    0x804008,%eax
  8018e5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018e8:	eb 4b                	jmp    801935 <malloc+0xcc>
	{
		if(usz[cur] == size){
  8018ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018ed:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8018f4:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018f7:	75 08                	jne    801901 <malloc+0x98>
			mx = cur;
  8018f9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018fc:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8018ff:	eb 3d                	jmp    80193e <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801901:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801908:	74 18                	je     801922 <malloc+0xb9>
  80190a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80190d:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801914:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801917:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80191e:	39 c2                	cmp    %eax,%edx
  801920:	73 06                	jae    801928 <malloc+0xbf>
  801922:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801925:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801928:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80192b:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801932:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801935:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80193c:	75 ac                	jne    8018ea <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80193e:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801945:	0f 84 a3 00 00 00    	je     8019ee <malloc+0x185>
  80194b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80194e:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801955:	3b 45 08             	cmp    0x8(%ebp),%eax
  801958:	0f 86 90 00 00 00    	jbe    8019ee <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  80195e:	83 ec 0c             	sub    $0xc,%esp
  801961:	ff 75 f0             	pushl  -0x10(%ebp)
  801964:	e8 51 fd ff ff       	call   8016ba <ugetaddr>
  801969:	83 c4 10             	add    $0x10,%esp
  80196c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  80196f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801972:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801979:	2b 45 08             	sub    0x8(%ebp),%eax
  80197c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  80197f:	8b 45 08             	mov    0x8(%ebp),%eax
  801982:	c1 e8 0c             	shr    $0xc,%eax
  801985:	89 c2                	mov    %eax,%edx
  801987:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80198a:	01 d0                	add    %edx,%eax
  80198c:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  80198f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801992:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801999:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80199c:	83 ec 0c             	sub    $0xc,%esp
  80199f:	ff 75 f0             	pushl  -0x10(%ebp)
  8019a2:	e8 23 fd ff ff       	call   8016ca <uremgap>
  8019a7:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8019aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019ad:	8b 55 08             	mov    0x8(%ebp),%edx
  8019b0:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  8019b7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019ba:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8019bd:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  8019c4:	83 ec 08             	sub    $0x8,%esp
  8019c7:	ff 75 dc             	pushl  -0x24(%ebp)
  8019ca:	ff 75 d8             	pushl  -0x28(%ebp)
  8019cd:	e8 94 fd ff ff       	call   801766 <uaddgap>
  8019d2:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8019d5:	83 ec 08             	sub    $0x8,%esp
  8019d8:	ff 75 08             	pushl  0x8(%ebp)
  8019db:	ff 75 e4             	pushl  -0x1c(%ebp)
  8019de:	e8 a9 09 00 00       	call   80238c <sys_allocate_user_mem>
  8019e3:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019e6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8019e9:	e9 bf 00 00 00       	jmp    801aad <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8019ee:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8019f5:	74 51                	je     801a48 <malloc+0x1df>
  8019f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019fa:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a01:	3b 45 08             	cmp    0x8(%ebp),%eax
  801a04:	75 42                	jne    801a48 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801a06:	83 ec 0c             	sub    $0xc,%esp
  801a09:	ff 75 f0             	pushl  -0x10(%ebp)
  801a0c:	e8 a9 fc ff ff       	call   8016ba <ugetaddr>
  801a11:	83 c4 10             	add    $0x10,%esp
  801a14:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801a17:	83 ec 0c             	sub    $0xc,%esp
  801a1a:	ff 75 f0             	pushl  -0x10(%ebp)
  801a1d:	e8 a8 fc ff ff       	call   8016ca <uremgap>
  801a22:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801a25:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a28:	8b 55 08             	mov    0x8(%ebp),%edx
  801a2b:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801a32:	83 ec 08             	sub    $0x8,%esp
  801a35:	ff 75 08             	pushl  0x8(%ebp)
  801a38:	ff 75 d4             	pushl  -0x2c(%ebp)
  801a3b:	e8 4c 09 00 00       	call   80238c <sys_allocate_user_mem>
  801a40:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a43:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a46:	eb 65                	jmp    801aad <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801a48:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801a4d:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801a52:	29 c2                	sub    %eax,%edx
  801a54:	89 d0                	mov    %edx,%eax
  801a56:	3b 45 08             	cmp    0x8(%ebp),%eax
  801a59:	73 07                	jae    801a62 <malloc+0x1f9>
  801a5b:	b8 00 00 00 00       	mov    $0x0,%eax
  801a60:	eb 4b                	jmp    801aad <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801a62:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801a67:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801a6a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a6d:	83 ec 0c             	sub    $0xc,%esp
  801a70:	50                   	push   %eax
  801a71:	e8 25 fc ff ff       	call   80169b <ugetindex>
  801a76:	83 c4 10             	add    $0x10,%esp
  801a79:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801a7c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a7f:	8b 55 08             	mov    0x8(%ebp),%edx
  801a82:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801a89:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  801a8f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a92:	01 d0                	add    %edx,%eax
  801a94:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801a99:	83 ec 08             	sub    $0x8,%esp
  801a9c:	ff 75 08             	pushl  0x8(%ebp)
  801a9f:	ff 75 d0             	pushl  -0x30(%ebp)
  801aa2:	e8 e5 08 00 00       	call   80238c <sys_allocate_user_mem>
  801aa7:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801aaa:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801aad:	c9                   	leave  
  801aae:	c3                   	ret    

00801aaf <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801aaf:	55                   	push   %ebp
  801ab0:	89 e5                	mov    %esp,%ebp
  801ab2:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801ab5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab8:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801abb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801abe:	85 c0                	test   %eax,%eax
  801ac0:	0f 89 fd 01 00 00    	jns    801cc3 <free+0x214>
  801ac6:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801acb:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801ace:	0f 83 ef 01 00 00    	jae    801cc3 <free+0x214>
  801ad4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801ad8:	0f 84 e5 01 00 00    	je     801cc3 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801ade:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ae1:	50                   	push   %eax
  801ae2:	e8 b4 fb ff ff       	call   80169b <ugetindex>
  801ae7:	83 c4 04             	add    $0x4,%esp
  801aea:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801aed:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801af0:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801af7:	85 c0                	test   %eax,%eax
  801af9:	74 13                	je     801b0e <free+0x5f>
		free_block(virtual_address);
  801afb:	83 ec 0c             	sub    $0xc,%esp
  801afe:	ff 75 08             	pushl  0x8(%ebp)
  801b01:	e8 12 0e 00 00       	call   802918 <free_block>
  801b06:	83 c4 10             	add    $0x10,%esp
		return;
  801b09:	e9 b9 01 00 00       	jmp    801cc7 <free+0x218>
	}
	uint32 size = usz[index];
  801b0e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b11:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b18:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801b1b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b1e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801b21:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801b28:	a1 08 40 80 00       	mov    0x804008,%eax
  801b2d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b30:	eb 1b                	jmp    801b4d <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801b32:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b35:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b38:	73 1e                	jae    801b58 <free+0xa9>
  801b3a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b3d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801b40:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b43:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801b4a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b4d:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801b54:	75 dc                	jne    801b32 <free+0x83>
  801b56:	eb 01                	jmp    801b59 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801b58:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801b59:	83 ec 08             	sub    $0x8,%esp
  801b5c:	ff 75 e0             	pushl  -0x20(%ebp)
  801b5f:	ff 75 f0             	pushl  -0x10(%ebp)
  801b62:	e8 ff fb ff ff       	call   801766 <uaddgap>
  801b67:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801b6a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b6d:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801b74:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801b77:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b7a:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801b81:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801b84:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801b8b:	74 55                	je     801be2 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801b8d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b90:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b97:	c1 e8 0c             	shr    $0xc,%eax
  801b9a:	89 c2                	mov    %eax,%edx
  801b9c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b9f:	01 d0                	add    %edx,%eax
  801ba1:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801ba4:	75 3c                	jne    801be2 <free+0x133>
			usz[cur] += usz[nxt];
  801ba6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ba9:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801bb0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801bb3:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801bba:	01 c2                	add    %eax,%edx
  801bbc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bbf:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  801bc6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801bc9:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801bd0:	00 00 00 00 
			uremgap(nxt);
  801bd4:	83 ec 0c             	sub    $0xc,%esp
  801bd7:	ff 75 dc             	pushl  -0x24(%ebp)
  801bda:	e8 eb fa ff ff       	call   8016ca <uremgap>
  801bdf:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801be2:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801be9:	74 5b                	je     801c46 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801beb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bee:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801bf5:	c1 e8 0c             	shr    $0xc,%eax
  801bf8:	89 c2                	mov    %eax,%edx
  801bfa:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bfd:	01 d0                	add    %edx,%eax
  801bff:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801c02:	75 42                	jne    801c46 <free+0x197>
			usz[prv] += usz[cur];
  801c04:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c07:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801c0e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c11:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801c18:	01 c2                	add    %eax,%edx
  801c1a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c1d:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  801c24:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c27:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801c2e:	00 00 00 00 
			uremgap(cur);
  801c32:	83 ec 0c             	sub    $0xc,%esp
  801c35:	ff 75 e0             	pushl  -0x20(%ebp)
  801c38:	e8 8d fa ff ff       	call   8016ca <uremgap>
  801c3d:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801c40:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c43:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801c46:	83 ec 08             	sub    $0x8,%esp
  801c49:	ff 75 e4             	pushl  -0x1c(%ebp)
  801c4c:	ff 75 ec             	pushl  -0x14(%ebp)
  801c4f:	e8 1c 07 00 00       	call   802370 <sys_free_user_mem>
  801c54:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801c57:	eb 5c                	jmp    801cb5 <free+0x206>
		uint32 tmp = ULastGap;
  801c59:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c5e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c61:	83 ec 0c             	sub    $0xc,%esp
  801c64:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c67:	e8 4e fa ff ff       	call   8016ba <ugetaddr>
  801c6c:	83 c4 10             	add    $0x10,%esp
  801c6f:	89 c2                	mov    %eax,%edx
  801c71:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c74:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801c7b:	01 c2                	add    %eax,%edx
  801c7d:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801c82:	39 c2                	cmp    %eax,%edx
  801c84:	75 40                	jne    801cc6 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801c86:	83 ec 0c             	sub    $0xc,%esp
  801c89:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c8c:	e8 29 fa ff ff       	call   8016ba <ugetaddr>
  801c91:	83 c4 10             	add    $0x10,%esp
  801c94:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  801c99:	83 ec 0c             	sub    $0xc,%esp
  801c9c:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c9f:	e8 26 fa ff ff       	call   8016ca <uremgap>
  801ca4:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801ca7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801caa:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801cb1:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801cb5:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801cba:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cbf:	75 98                	jne    801c59 <free+0x1aa>
  801cc1:	eb 04                	jmp    801cc7 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801cc3:	90                   	nop
  801cc4:	eb 01                	jmp    801cc7 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801cc6:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801cc7:	c9                   	leave  
  801cc8:	c3                   	ret    

00801cc9 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801cc9:	55                   	push   %ebp
  801cca:	89 e5                	mov    %esp,%ebp
  801ccc:	83 ec 38             	sub    $0x38,%esp
  801ccf:	8b 45 10             	mov    0x10(%ebp),%eax
  801cd2:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cd5:	e8 82 f9 ff ff       	call   80165c <uheap_init>
	if (size == 0) return NULL ;
  801cda:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801cde:	75 0a                	jne    801cea <smalloc+0x21>
  801ce0:	b8 00 00 00 00       	mov    $0x0,%eax
  801ce5:	e9 87 00 00 00       	jmp    801d71 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801cea:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801cf1:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cf4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cf7:	01 d0                	add    %edx,%eax
  801cf9:	48                   	dec    %eax
  801cfa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801cfd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d00:	ba 00 00 00 00       	mov    $0x0,%edx
  801d05:	f7 75 f4             	divl   -0xc(%ebp)
  801d08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d0b:	29 d0                	sub    %edx,%eax
  801d0d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801d10:	83 ec 0c             	sub    $0xc,%esp
  801d13:	ff 75 ec             	pushl  -0x14(%ebp)
  801d16:	e8 4e fb ff ff       	call   801869 <malloc>
  801d1b:	83 c4 10             	add    $0x10,%esp
  801d1e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d21:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d25:	75 07                	jne    801d2e <smalloc+0x65>
  801d27:	b8 00 00 00 00       	mov    $0x0,%eax
  801d2c:	eb 43                	jmp    801d71 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801d2e:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801d32:	ff 75 e8             	pushl  -0x18(%ebp)
  801d35:	50                   	push   %eax
  801d36:	ff 75 0c             	pushl  0xc(%ebp)
  801d39:	ff 75 08             	pushl  0x8(%ebp)
  801d3c:	e8 eb 02 00 00       	call   80202c <sys_create_shared_object>
  801d41:	83 c4 10             	add    $0x10,%esp
  801d44:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801d47:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801d4b:	74 0c                	je     801d59 <smalloc+0x90>
  801d4d:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801d51:	74 06                	je     801d59 <smalloc+0x90>
  801d53:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801d57:	75 15                	jne    801d6e <smalloc+0xa5>
		free(va);
  801d59:	83 ec 0c             	sub    $0xc,%esp
  801d5c:	ff 75 e8             	pushl  -0x18(%ebp)
  801d5f:	e8 4b fd ff ff       	call   801aaf <free>
  801d64:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801d67:	b8 00 00 00 00       	mov    $0x0,%eax
  801d6c:	eb 03                	jmp    801d71 <smalloc+0xa8>
	}
	return va;
  801d6e:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801d71:	c9                   	leave  
  801d72:	c3                   	ret    

00801d73 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801d73:	55                   	push   %ebp
  801d74:	89 e5                	mov    %esp,%ebp
  801d76:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d79:	e8 de f8 ff ff       	call   80165c <uheap_init>
	//==============================================================
	int size = 0;
  801d7e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801d85:	8b 45 08             	mov    0x8(%ebp),%eax
  801d88:	83 ec 04             	sub    $0x4,%esp
  801d8b:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801d8e:	52                   	push   %edx
  801d8f:	ff 75 0c             	pushl  0xc(%ebp)
  801d92:	50                   	push   %eax
  801d93:	e8 be 02 00 00       	call   802056 <sys_get_share_info>
  801d98:	83 c4 10             	add    $0x10,%esp
  801d9b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801d9e:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801da2:	75 07                	jne    801dab <sget+0x38>
  801da4:	b8 00 00 00 00       	mov    $0x0,%eax
  801da9:	eb 6b                	jmp    801e16 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801dab:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801db2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801db5:	89 c2                	mov    %eax,%edx
  801db7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dba:	01 d0                	add    %edx,%eax
  801dbc:	48                   	dec    %eax
  801dbd:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801dc0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801dc3:	ba 00 00 00 00       	mov    $0x0,%edx
  801dc8:	f7 75 f0             	divl   -0x10(%ebp)
  801dcb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801dce:	29 d0                	sub    %edx,%eax
  801dd0:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801dd3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801dd6:	83 ec 0c             	sub    $0xc,%esp
  801dd9:	50                   	push   %eax
  801dda:	e8 8a fa ff ff       	call   801869 <malloc>
  801ddf:	83 c4 10             	add    $0x10,%esp
  801de2:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801de5:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801de9:	75 07                	jne    801df2 <sget+0x7f>
  801deb:	b8 00 00 00 00       	mov    $0x0,%eax
  801df0:	eb 24                	jmp    801e16 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801df2:	83 ec 08             	sub    $0x8,%esp
  801df5:	ff 75 e8             	pushl  -0x18(%ebp)
  801df8:	ff 75 f4             	pushl  -0xc(%ebp)
  801dfb:	e8 74 02 00 00       	call   802074 <sys_get_shared_object>
  801e00:	83 c4 10             	add    $0x10,%esp
  801e03:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801e06:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801e0a:	75 05                	jne    801e11 <sget+0x9e>
  801e0c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e0f:	eb 05                	jmp    801e16 <sget+0xa3>
	else return NULL;
  801e11:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801e16:	c9                   	leave  
  801e17:	c3                   	ret    

00801e18 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801e18:	55                   	push   %ebp
  801e19:	89 e5                	mov    %esp,%ebp
  801e1b:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801e1e:	83 ec 04             	sub    $0x4,%esp
  801e21:	68 c8 35 80 00       	push   $0x8035c8
  801e26:	68 0b 01 00 00       	push   $0x10b
  801e2b:	68 ec 35 80 00       	push   $0x8035ec
  801e30:	e8 74 e6 ff ff       	call   8004a9 <_panic>

00801e35 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801e35:	55                   	push   %ebp
  801e36:	89 e5                	mov    %esp,%ebp
  801e38:	57                   	push   %edi
  801e39:	56                   	push   %esi
  801e3a:	53                   	push   %ebx
  801e3b:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801e3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e41:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e44:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e47:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e4a:	8b 7d 18             	mov    0x18(%ebp),%edi
  801e4d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801e50:	cd 30                	int    $0x30
  801e52:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801e55:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e58:	83 c4 10             	add    $0x10,%esp
  801e5b:	5b                   	pop    %ebx
  801e5c:	5e                   	pop    %esi
  801e5d:	5f                   	pop    %edi
  801e5e:	5d                   	pop    %ebp
  801e5f:	c3                   	ret    

00801e60 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801e60:	55                   	push   %ebp
  801e61:	89 e5                	mov    %esp,%ebp
  801e63:	83 ec 04             	sub    $0x4,%esp
  801e66:	8b 45 10             	mov    0x10(%ebp),%eax
  801e69:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801e6c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e6f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e73:	8b 45 08             	mov    0x8(%ebp),%eax
  801e76:	6a 00                	push   $0x0
  801e78:	51                   	push   %ecx
  801e79:	52                   	push   %edx
  801e7a:	ff 75 0c             	pushl  0xc(%ebp)
  801e7d:	50                   	push   %eax
  801e7e:	6a 00                	push   $0x0
  801e80:	e8 b0 ff ff ff       	call   801e35 <syscall>
  801e85:	83 c4 18             	add    $0x18,%esp
}
  801e88:	90                   	nop
  801e89:	c9                   	leave  
  801e8a:	c3                   	ret    

00801e8b <sys_cgetc>:

int
sys_cgetc(void)
{
  801e8b:	55                   	push   %ebp
  801e8c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801e8e:	6a 00                	push   $0x0
  801e90:	6a 00                	push   $0x0
  801e92:	6a 00                	push   $0x0
  801e94:	6a 00                	push   $0x0
  801e96:	6a 00                	push   $0x0
  801e98:	6a 02                	push   $0x2
  801e9a:	e8 96 ff ff ff       	call   801e35 <syscall>
  801e9f:	83 c4 18             	add    $0x18,%esp
}
  801ea2:	c9                   	leave  
  801ea3:	c3                   	ret    

00801ea4 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801ea4:	55                   	push   %ebp
  801ea5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801ea7:	6a 00                	push   $0x0
  801ea9:	6a 00                	push   $0x0
  801eab:	6a 00                	push   $0x0
  801ead:	6a 00                	push   $0x0
  801eaf:	6a 00                	push   $0x0
  801eb1:	6a 03                	push   $0x3
  801eb3:	e8 7d ff ff ff       	call   801e35 <syscall>
  801eb8:	83 c4 18             	add    $0x18,%esp
}
  801ebb:	90                   	nop
  801ebc:	c9                   	leave  
  801ebd:	c3                   	ret    

00801ebe <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801ebe:	55                   	push   %ebp
  801ebf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801ec1:	6a 00                	push   $0x0
  801ec3:	6a 00                	push   $0x0
  801ec5:	6a 00                	push   $0x0
  801ec7:	6a 00                	push   $0x0
  801ec9:	6a 00                	push   $0x0
  801ecb:	6a 04                	push   $0x4
  801ecd:	e8 63 ff ff ff       	call   801e35 <syscall>
  801ed2:	83 c4 18             	add    $0x18,%esp
}
  801ed5:	90                   	nop
  801ed6:	c9                   	leave  
  801ed7:	c3                   	ret    

00801ed8 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801ed8:	55                   	push   %ebp
  801ed9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801edb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ede:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee1:	6a 00                	push   $0x0
  801ee3:	6a 00                	push   $0x0
  801ee5:	6a 00                	push   $0x0
  801ee7:	52                   	push   %edx
  801ee8:	50                   	push   %eax
  801ee9:	6a 08                	push   $0x8
  801eeb:	e8 45 ff ff ff       	call   801e35 <syscall>
  801ef0:	83 c4 18             	add    $0x18,%esp
}
  801ef3:	c9                   	leave  
  801ef4:	c3                   	ret    

00801ef5 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801ef5:	55                   	push   %ebp
  801ef6:	89 e5                	mov    %esp,%ebp
  801ef8:	56                   	push   %esi
  801ef9:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801efa:	8b 75 18             	mov    0x18(%ebp),%esi
  801efd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801f00:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801f03:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f06:	8b 45 08             	mov    0x8(%ebp),%eax
  801f09:	56                   	push   %esi
  801f0a:	53                   	push   %ebx
  801f0b:	51                   	push   %ecx
  801f0c:	52                   	push   %edx
  801f0d:	50                   	push   %eax
  801f0e:	6a 09                	push   $0x9
  801f10:	e8 20 ff ff ff       	call   801e35 <syscall>
  801f15:	83 c4 18             	add    $0x18,%esp
}
  801f18:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801f1b:	5b                   	pop    %ebx
  801f1c:	5e                   	pop    %esi
  801f1d:	5d                   	pop    %ebp
  801f1e:	c3                   	ret    

00801f1f <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801f1f:	55                   	push   %ebp
  801f20:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801f22:	6a 00                	push   $0x0
  801f24:	6a 00                	push   $0x0
  801f26:	6a 00                	push   $0x0
  801f28:	6a 00                	push   $0x0
  801f2a:	ff 75 08             	pushl  0x8(%ebp)
  801f2d:	6a 0a                	push   $0xa
  801f2f:	e8 01 ff ff ff       	call   801e35 <syscall>
  801f34:	83 c4 18             	add    $0x18,%esp
}
  801f37:	c9                   	leave  
  801f38:	c3                   	ret    

00801f39 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801f39:	55                   	push   %ebp
  801f3a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801f3c:	6a 00                	push   $0x0
  801f3e:	6a 00                	push   $0x0
  801f40:	6a 00                	push   $0x0
  801f42:	ff 75 0c             	pushl  0xc(%ebp)
  801f45:	ff 75 08             	pushl  0x8(%ebp)
  801f48:	6a 0b                	push   $0xb
  801f4a:	e8 e6 fe ff ff       	call   801e35 <syscall>
  801f4f:	83 c4 18             	add    $0x18,%esp
}
  801f52:	c9                   	leave  
  801f53:	c3                   	ret    

00801f54 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801f54:	55                   	push   %ebp
  801f55:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801f57:	6a 00                	push   $0x0
  801f59:	6a 00                	push   $0x0
  801f5b:	6a 00                	push   $0x0
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 00                	push   $0x0
  801f61:	6a 0c                	push   $0xc
  801f63:	e8 cd fe ff ff       	call   801e35 <syscall>
  801f68:	83 c4 18             	add    $0x18,%esp
}
  801f6b:	c9                   	leave  
  801f6c:	c3                   	ret    

00801f6d <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801f6d:	55                   	push   %ebp
  801f6e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801f70:	6a 00                	push   $0x0
  801f72:	6a 00                	push   $0x0
  801f74:	6a 00                	push   $0x0
  801f76:	6a 00                	push   $0x0
  801f78:	6a 00                	push   $0x0
  801f7a:	6a 0d                	push   $0xd
  801f7c:	e8 b4 fe ff ff       	call   801e35 <syscall>
  801f81:	83 c4 18             	add    $0x18,%esp
}
  801f84:	c9                   	leave  
  801f85:	c3                   	ret    

00801f86 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801f86:	55                   	push   %ebp
  801f87:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801f89:	6a 00                	push   $0x0
  801f8b:	6a 00                	push   $0x0
  801f8d:	6a 00                	push   $0x0
  801f8f:	6a 00                	push   $0x0
  801f91:	6a 00                	push   $0x0
  801f93:	6a 0e                	push   $0xe
  801f95:	e8 9b fe ff ff       	call   801e35 <syscall>
  801f9a:	83 c4 18             	add    $0x18,%esp
}
  801f9d:	c9                   	leave  
  801f9e:	c3                   	ret    

00801f9f <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801f9f:	55                   	push   %ebp
  801fa0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801fa2:	6a 00                	push   $0x0
  801fa4:	6a 00                	push   $0x0
  801fa6:	6a 00                	push   $0x0
  801fa8:	6a 00                	push   $0x0
  801faa:	6a 00                	push   $0x0
  801fac:	6a 0f                	push   $0xf
  801fae:	e8 82 fe ff ff       	call   801e35 <syscall>
  801fb3:	83 c4 18             	add    $0x18,%esp
}
  801fb6:	c9                   	leave  
  801fb7:	c3                   	ret    

00801fb8 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801fb8:	55                   	push   %ebp
  801fb9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801fbb:	6a 00                	push   $0x0
  801fbd:	6a 00                	push   $0x0
  801fbf:	6a 00                	push   $0x0
  801fc1:	6a 00                	push   $0x0
  801fc3:	ff 75 08             	pushl  0x8(%ebp)
  801fc6:	6a 10                	push   $0x10
  801fc8:	e8 68 fe ff ff       	call   801e35 <syscall>
  801fcd:	83 c4 18             	add    $0x18,%esp
}
  801fd0:	c9                   	leave  
  801fd1:	c3                   	ret    

00801fd2 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801fd2:	55                   	push   %ebp
  801fd3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801fd5:	6a 00                	push   $0x0
  801fd7:	6a 00                	push   $0x0
  801fd9:	6a 00                	push   $0x0
  801fdb:	6a 00                	push   $0x0
  801fdd:	6a 00                	push   $0x0
  801fdf:	6a 11                	push   $0x11
  801fe1:	e8 4f fe ff ff       	call   801e35 <syscall>
  801fe6:	83 c4 18             	add    $0x18,%esp
}
  801fe9:	90                   	nop
  801fea:	c9                   	leave  
  801feb:	c3                   	ret    

00801fec <sys_cputc>:

void
sys_cputc(const char c)
{
  801fec:	55                   	push   %ebp
  801fed:	89 e5                	mov    %esp,%ebp
  801fef:	83 ec 04             	sub    $0x4,%esp
  801ff2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801ff8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ffc:	6a 00                	push   $0x0
  801ffe:	6a 00                	push   $0x0
  802000:	6a 00                	push   $0x0
  802002:	6a 00                	push   $0x0
  802004:	50                   	push   %eax
  802005:	6a 01                	push   $0x1
  802007:	e8 29 fe ff ff       	call   801e35 <syscall>
  80200c:	83 c4 18             	add    $0x18,%esp
}
  80200f:	90                   	nop
  802010:	c9                   	leave  
  802011:	c3                   	ret    

00802012 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802012:	55                   	push   %ebp
  802013:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802015:	6a 00                	push   $0x0
  802017:	6a 00                	push   $0x0
  802019:	6a 00                	push   $0x0
  80201b:	6a 00                	push   $0x0
  80201d:	6a 00                	push   $0x0
  80201f:	6a 14                	push   $0x14
  802021:	e8 0f fe ff ff       	call   801e35 <syscall>
  802026:	83 c4 18             	add    $0x18,%esp
}
  802029:	90                   	nop
  80202a:	c9                   	leave  
  80202b:	c3                   	ret    

0080202c <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80202c:	55                   	push   %ebp
  80202d:	89 e5                	mov    %esp,%ebp
  80202f:	83 ec 04             	sub    $0x4,%esp
  802032:	8b 45 10             	mov    0x10(%ebp),%eax
  802035:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802038:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80203b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80203f:	8b 45 08             	mov    0x8(%ebp),%eax
  802042:	6a 00                	push   $0x0
  802044:	51                   	push   %ecx
  802045:	52                   	push   %edx
  802046:	ff 75 0c             	pushl  0xc(%ebp)
  802049:	50                   	push   %eax
  80204a:	6a 15                	push   $0x15
  80204c:	e8 e4 fd ff ff       	call   801e35 <syscall>
  802051:	83 c4 18             	add    $0x18,%esp
}
  802054:	c9                   	leave  
  802055:	c3                   	ret    

00802056 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802056:	55                   	push   %ebp
  802057:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802059:	8b 55 10             	mov    0x10(%ebp),%edx
  80205c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80205f:	6a 00                	push   $0x0
  802061:	6a 00                	push   $0x0
  802063:	52                   	push   %edx
  802064:	50                   	push   %eax
  802065:	ff 75 08             	pushl  0x8(%ebp)
  802068:	6a 16                	push   $0x16
  80206a:	e8 c6 fd ff ff       	call   801e35 <syscall>
  80206f:	83 c4 18             	add    $0x18,%esp
}
  802072:	c9                   	leave  
  802073:	c3                   	ret    

00802074 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802074:	55                   	push   %ebp
  802075:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802077:	8b 55 0c             	mov    0xc(%ebp),%edx
  80207a:	8b 45 08             	mov    0x8(%ebp),%eax
  80207d:	6a 00                	push   $0x0
  80207f:	6a 00                	push   $0x0
  802081:	6a 00                	push   $0x0
  802083:	52                   	push   %edx
  802084:	50                   	push   %eax
  802085:	6a 17                	push   $0x17
  802087:	e8 a9 fd ff ff       	call   801e35 <syscall>
  80208c:	83 c4 18             	add    $0x18,%esp
}
  80208f:	c9                   	leave  
  802090:	c3                   	ret    

00802091 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802091:	55                   	push   %ebp
  802092:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802094:	8b 55 0c             	mov    0xc(%ebp),%edx
  802097:	8b 45 08             	mov    0x8(%ebp),%eax
  80209a:	6a 00                	push   $0x0
  80209c:	6a 00                	push   $0x0
  80209e:	6a 00                	push   $0x0
  8020a0:	52                   	push   %edx
  8020a1:	50                   	push   %eax
  8020a2:	6a 18                	push   $0x18
  8020a4:	e8 8c fd ff ff       	call   801e35 <syscall>
  8020a9:	83 c4 18             	add    $0x18,%esp
}
  8020ac:	c9                   	leave  
  8020ad:	c3                   	ret    

008020ae <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8020ae:	55                   	push   %ebp
  8020af:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8020b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8020b4:	6a 00                	push   $0x0
  8020b6:	ff 75 14             	pushl  0x14(%ebp)
  8020b9:	ff 75 10             	pushl  0x10(%ebp)
  8020bc:	ff 75 0c             	pushl  0xc(%ebp)
  8020bf:	50                   	push   %eax
  8020c0:	6a 19                	push   $0x19
  8020c2:	e8 6e fd ff ff       	call   801e35 <syscall>
  8020c7:	83 c4 18             	add    $0x18,%esp
}
  8020ca:	c9                   	leave  
  8020cb:	c3                   	ret    

008020cc <sys_run_env>:

void sys_run_env(int32 envId)
{
  8020cc:	55                   	push   %ebp
  8020cd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8020cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8020d2:	6a 00                	push   $0x0
  8020d4:	6a 00                	push   $0x0
  8020d6:	6a 00                	push   $0x0
  8020d8:	6a 00                	push   $0x0
  8020da:	50                   	push   %eax
  8020db:	6a 1a                	push   $0x1a
  8020dd:	e8 53 fd ff ff       	call   801e35 <syscall>
  8020e2:	83 c4 18             	add    $0x18,%esp
}
  8020e5:	90                   	nop
  8020e6:	c9                   	leave  
  8020e7:	c3                   	ret    

008020e8 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8020e8:	55                   	push   %ebp
  8020e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8020eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ee:	6a 00                	push   $0x0
  8020f0:	6a 00                	push   $0x0
  8020f2:	6a 00                	push   $0x0
  8020f4:	6a 00                	push   $0x0
  8020f6:	50                   	push   %eax
  8020f7:	6a 1b                	push   $0x1b
  8020f9:	e8 37 fd ff ff       	call   801e35 <syscall>
  8020fe:	83 c4 18             	add    $0x18,%esp
}
  802101:	c9                   	leave  
  802102:	c3                   	ret    

00802103 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802103:	55                   	push   %ebp
  802104:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802106:	6a 00                	push   $0x0
  802108:	6a 00                	push   $0x0
  80210a:	6a 00                	push   $0x0
  80210c:	6a 00                	push   $0x0
  80210e:	6a 00                	push   $0x0
  802110:	6a 05                	push   $0x5
  802112:	e8 1e fd ff ff       	call   801e35 <syscall>
  802117:	83 c4 18             	add    $0x18,%esp
}
  80211a:	c9                   	leave  
  80211b:	c3                   	ret    

0080211c <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80211c:	55                   	push   %ebp
  80211d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80211f:	6a 00                	push   $0x0
  802121:	6a 00                	push   $0x0
  802123:	6a 00                	push   $0x0
  802125:	6a 00                	push   $0x0
  802127:	6a 00                	push   $0x0
  802129:	6a 06                	push   $0x6
  80212b:	e8 05 fd ff ff       	call   801e35 <syscall>
  802130:	83 c4 18             	add    $0x18,%esp
}
  802133:	c9                   	leave  
  802134:	c3                   	ret    

00802135 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802135:	55                   	push   %ebp
  802136:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802138:	6a 00                	push   $0x0
  80213a:	6a 00                	push   $0x0
  80213c:	6a 00                	push   $0x0
  80213e:	6a 00                	push   $0x0
  802140:	6a 00                	push   $0x0
  802142:	6a 07                	push   $0x7
  802144:	e8 ec fc ff ff       	call   801e35 <syscall>
  802149:	83 c4 18             	add    $0x18,%esp
}
  80214c:	c9                   	leave  
  80214d:	c3                   	ret    

0080214e <sys_exit_env>:


void sys_exit_env(void)
{
  80214e:	55                   	push   %ebp
  80214f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802151:	6a 00                	push   $0x0
  802153:	6a 00                	push   $0x0
  802155:	6a 00                	push   $0x0
  802157:	6a 00                	push   $0x0
  802159:	6a 00                	push   $0x0
  80215b:	6a 1c                	push   $0x1c
  80215d:	e8 d3 fc ff ff       	call   801e35 <syscall>
  802162:	83 c4 18             	add    $0x18,%esp
}
  802165:	90                   	nop
  802166:	c9                   	leave  
  802167:	c3                   	ret    

00802168 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802168:	55                   	push   %ebp
  802169:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80216b:	6a 00                	push   $0x0
  80216d:	6a 00                	push   $0x0
  80216f:	ff 75 10             	pushl  0x10(%ebp)
  802172:	ff 75 0c             	pushl  0xc(%ebp)
  802175:	ff 75 08             	pushl  0x8(%ebp)
  802178:	6a 13                	push   $0x13
  80217a:	e8 b6 fc ff ff       	call   801e35 <syscall>
  80217f:	83 c4 18             	add    $0x18,%esp
	return ;
  802182:	90                   	nop
}
  802183:	c9                   	leave  
  802184:	c3                   	ret    

00802185 <sys_rcr2>:
uint32 sys_rcr2()
{
  802185:	55                   	push   %ebp
  802186:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802188:	6a 00                	push   $0x0
  80218a:	6a 00                	push   $0x0
  80218c:	6a 00                	push   $0x0
  80218e:	6a 00                	push   $0x0
  802190:	6a 00                	push   $0x0
  802192:	6a 1e                	push   $0x1e
  802194:	e8 9c fc ff ff       	call   801e35 <syscall>
  802199:	83 c4 18             	add    $0x18,%esp
}
  80219c:	c9                   	leave  
  80219d:	c3                   	ret    

0080219e <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80219e:	55                   	push   %ebp
  80219f:	89 e5                	mov    %esp,%ebp
  8021a1:	83 ec 04             	sub    $0x4,%esp
  8021a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8021aa:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8021ae:	6a 00                	push   $0x0
  8021b0:	6a 00                	push   $0x0
  8021b2:	6a 00                	push   $0x0
  8021b4:	6a 00                	push   $0x0
  8021b6:	50                   	push   %eax
  8021b7:	6a 1f                	push   $0x1f
  8021b9:	e8 77 fc ff ff       	call   801e35 <syscall>
  8021be:	83 c4 18             	add    $0x18,%esp
	return ;
  8021c1:	90                   	nop
}
  8021c2:	c9                   	leave  
  8021c3:	c3                   	ret    

008021c4 <rsttst>:
void rsttst()
{
  8021c4:	55                   	push   %ebp
  8021c5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8021c7:	6a 00                	push   $0x0
  8021c9:	6a 00                	push   $0x0
  8021cb:	6a 00                	push   $0x0
  8021cd:	6a 00                	push   $0x0
  8021cf:	6a 00                	push   $0x0
  8021d1:	6a 21                	push   $0x21
  8021d3:	e8 5d fc ff ff       	call   801e35 <syscall>
  8021d8:	83 c4 18             	add    $0x18,%esp
	return ;
  8021db:	90                   	nop
}
  8021dc:	c9                   	leave  
  8021dd:	c3                   	ret    

008021de <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8021de:	55                   	push   %ebp
  8021df:	89 e5                	mov    %esp,%ebp
  8021e1:	83 ec 04             	sub    $0x4,%esp
  8021e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8021e7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8021ea:	8b 55 18             	mov    0x18(%ebp),%edx
  8021ed:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8021f1:	52                   	push   %edx
  8021f2:	50                   	push   %eax
  8021f3:	ff 75 10             	pushl  0x10(%ebp)
  8021f6:	ff 75 0c             	pushl  0xc(%ebp)
  8021f9:	ff 75 08             	pushl  0x8(%ebp)
  8021fc:	6a 20                	push   $0x20
  8021fe:	e8 32 fc ff ff       	call   801e35 <syscall>
  802203:	83 c4 18             	add    $0x18,%esp
	return ;
  802206:	90                   	nop
}
  802207:	c9                   	leave  
  802208:	c3                   	ret    

00802209 <chktst>:
void chktst(uint32 n)
{
  802209:	55                   	push   %ebp
  80220a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80220c:	6a 00                	push   $0x0
  80220e:	6a 00                	push   $0x0
  802210:	6a 00                	push   $0x0
  802212:	6a 00                	push   $0x0
  802214:	ff 75 08             	pushl  0x8(%ebp)
  802217:	6a 22                	push   $0x22
  802219:	e8 17 fc ff ff       	call   801e35 <syscall>
  80221e:	83 c4 18             	add    $0x18,%esp
	return ;
  802221:	90                   	nop
}
  802222:	c9                   	leave  
  802223:	c3                   	ret    

00802224 <inctst>:

void inctst()
{
  802224:	55                   	push   %ebp
  802225:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802227:	6a 00                	push   $0x0
  802229:	6a 00                	push   $0x0
  80222b:	6a 00                	push   $0x0
  80222d:	6a 00                	push   $0x0
  80222f:	6a 00                	push   $0x0
  802231:	6a 23                	push   $0x23
  802233:	e8 fd fb ff ff       	call   801e35 <syscall>
  802238:	83 c4 18             	add    $0x18,%esp
	return ;
  80223b:	90                   	nop
}
  80223c:	c9                   	leave  
  80223d:	c3                   	ret    

0080223e <gettst>:
uint32 gettst()
{
  80223e:	55                   	push   %ebp
  80223f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802241:	6a 00                	push   $0x0
  802243:	6a 00                	push   $0x0
  802245:	6a 00                	push   $0x0
  802247:	6a 00                	push   $0x0
  802249:	6a 00                	push   $0x0
  80224b:	6a 24                	push   $0x24
  80224d:	e8 e3 fb ff ff       	call   801e35 <syscall>
  802252:	83 c4 18             	add    $0x18,%esp
}
  802255:	c9                   	leave  
  802256:	c3                   	ret    

00802257 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802257:	55                   	push   %ebp
  802258:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80225a:	6a 00                	push   $0x0
  80225c:	6a 00                	push   $0x0
  80225e:	6a 00                	push   $0x0
  802260:	6a 00                	push   $0x0
  802262:	6a 00                	push   $0x0
  802264:	6a 25                	push   $0x25
  802266:	e8 ca fb ff ff       	call   801e35 <syscall>
  80226b:	83 c4 18             	add    $0x18,%esp
  80226e:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  802273:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  802278:	c9                   	leave  
  802279:	c3                   	ret    

0080227a <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80227a:	55                   	push   %ebp
  80227b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80227d:	8b 45 08             	mov    0x8(%ebp),%eax
  802280:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802285:	6a 00                	push   $0x0
  802287:	6a 00                	push   $0x0
  802289:	6a 00                	push   $0x0
  80228b:	6a 00                	push   $0x0
  80228d:	ff 75 08             	pushl  0x8(%ebp)
  802290:	6a 26                	push   $0x26
  802292:	e8 9e fb ff ff       	call   801e35 <syscall>
  802297:	83 c4 18             	add    $0x18,%esp
	return ;
  80229a:	90                   	nop
}
  80229b:	c9                   	leave  
  80229c:	c3                   	ret    

0080229d <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80229d:	55                   	push   %ebp
  80229e:	89 e5                	mov    %esp,%ebp
  8022a0:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8022a1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022a4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022a7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ad:	6a 00                	push   $0x0
  8022af:	53                   	push   %ebx
  8022b0:	51                   	push   %ecx
  8022b1:	52                   	push   %edx
  8022b2:	50                   	push   %eax
  8022b3:	6a 27                	push   $0x27
  8022b5:	e8 7b fb ff ff       	call   801e35 <syscall>
  8022ba:	83 c4 18             	add    $0x18,%esp
}
  8022bd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8022c0:	c9                   	leave  
  8022c1:	c3                   	ret    

008022c2 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8022c2:	55                   	push   %ebp
  8022c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8022c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022cb:	6a 00                	push   $0x0
  8022cd:	6a 00                	push   $0x0
  8022cf:	6a 00                	push   $0x0
  8022d1:	52                   	push   %edx
  8022d2:	50                   	push   %eax
  8022d3:	6a 28                	push   $0x28
  8022d5:	e8 5b fb ff ff       	call   801e35 <syscall>
  8022da:	83 c4 18             	add    $0x18,%esp
}
  8022dd:	c9                   	leave  
  8022de:	c3                   	ret    

008022df <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8022df:	55                   	push   %ebp
  8022e0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8022e2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8022e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022eb:	6a 00                	push   $0x0
  8022ed:	51                   	push   %ecx
  8022ee:	ff 75 10             	pushl  0x10(%ebp)
  8022f1:	52                   	push   %edx
  8022f2:	50                   	push   %eax
  8022f3:	6a 29                	push   $0x29
  8022f5:	e8 3b fb ff ff       	call   801e35 <syscall>
  8022fa:	83 c4 18             	add    $0x18,%esp
}
  8022fd:	c9                   	leave  
  8022fe:	c3                   	ret    

008022ff <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8022ff:	55                   	push   %ebp
  802300:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802302:	6a 00                	push   $0x0
  802304:	6a 00                	push   $0x0
  802306:	ff 75 10             	pushl  0x10(%ebp)
  802309:	ff 75 0c             	pushl  0xc(%ebp)
  80230c:	ff 75 08             	pushl  0x8(%ebp)
  80230f:	6a 12                	push   $0x12
  802311:	e8 1f fb ff ff       	call   801e35 <syscall>
  802316:	83 c4 18             	add    $0x18,%esp
	return ;
  802319:	90                   	nop
}
  80231a:	c9                   	leave  
  80231b:	c3                   	ret    

0080231c <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80231c:	55                   	push   %ebp
  80231d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80231f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802322:	8b 45 08             	mov    0x8(%ebp),%eax
  802325:	6a 00                	push   $0x0
  802327:	6a 00                	push   $0x0
  802329:	6a 00                	push   $0x0
  80232b:	52                   	push   %edx
  80232c:	50                   	push   %eax
  80232d:	6a 2a                	push   $0x2a
  80232f:	e8 01 fb ff ff       	call   801e35 <syscall>
  802334:	83 c4 18             	add    $0x18,%esp
	return;
  802337:	90                   	nop
}
  802338:	c9                   	leave  
  802339:	c3                   	ret    

0080233a <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80233a:	55                   	push   %ebp
  80233b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80233d:	6a 00                	push   $0x0
  80233f:	6a 00                	push   $0x0
  802341:	6a 00                	push   $0x0
  802343:	6a 00                	push   $0x0
  802345:	6a 00                	push   $0x0
  802347:	6a 2b                	push   $0x2b
  802349:	e8 e7 fa ff ff       	call   801e35 <syscall>
  80234e:	83 c4 18             	add    $0x18,%esp
}
  802351:	c9                   	leave  
  802352:	c3                   	ret    

00802353 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802353:	55                   	push   %ebp
  802354:	89 e5                	mov    %esp,%ebp
  802356:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802359:	83 ec 04             	sub    $0x4,%esp
  80235c:	68 f8 35 80 00       	push   $0x8035f8
  802361:	68 0a 01 00 00       	push   $0x10a
  802366:	68 08 36 80 00       	push   $0x803608
  80236b:	e8 39 e1 ff ff       	call   8004a9 <_panic>

00802370 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802370:	55                   	push   %ebp
  802371:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802373:	6a 00                	push   $0x0
  802375:	6a 00                	push   $0x0
  802377:	6a 00                	push   $0x0
  802379:	ff 75 0c             	pushl  0xc(%ebp)
  80237c:	ff 75 08             	pushl  0x8(%ebp)
  80237f:	6a 33                	push   $0x33
  802381:	e8 af fa ff ff       	call   801e35 <syscall>
  802386:	83 c4 18             	add    $0x18,%esp
	return;
  802389:	90                   	nop
}
  80238a:	c9                   	leave  
  80238b:	c3                   	ret    

0080238c <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80238c:	55                   	push   %ebp
  80238d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80238f:	6a 00                	push   $0x0
  802391:	6a 00                	push   $0x0
  802393:	6a 00                	push   $0x0
  802395:	ff 75 0c             	pushl  0xc(%ebp)
  802398:	ff 75 08             	pushl  0x8(%ebp)
  80239b:	6a 34                	push   $0x34
  80239d:	e8 93 fa ff ff       	call   801e35 <syscall>
  8023a2:	83 c4 18             	add    $0x18,%esp
	return ;
  8023a5:	90                   	nop
}
  8023a6:	c9                   	leave  
  8023a7:	c3                   	ret    

008023a8 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8023a8:	55                   	push   %ebp
  8023a9:	89 e5                	mov    %esp,%ebp
  8023ab:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8023ae:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8023b5:	eb 36                	jmp    8023ed <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8023b7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023ba:	c1 e0 04             	shl    $0x4,%eax
  8023bd:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8023c2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8023c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023cb:	c1 e0 04             	shl    $0x4,%eax
  8023ce:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  8023d3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8023d9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023dc:	c1 e0 04             	shl    $0x4,%eax
  8023df:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8023e4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8023ea:	ff 45 fc             	incl   -0x4(%ebp)
  8023ed:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8023f1:	7e c4                	jle    8023b7 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8023f3:	90                   	nop
  8023f4:	c9                   	leave  
  8023f5:	c3                   	ret    

008023f6 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8023f6:	55                   	push   %ebp
  8023f7:	89 e5                	mov    %esp,%ebp
  8023f9:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8023fc:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802403:	eb 24                	jmp    802429 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802405:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802408:	c1 e0 04             	shl    $0x4,%eax
  80240b:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802410:	8b 00                	mov    (%eax),%eax
  802412:	83 ec 04             	sub    $0x4,%esp
  802415:	50                   	push   %eax
  802416:	ff 75 f4             	pushl  -0xc(%ebp)
  802419:	68 18 36 80 00       	push   $0x803618
  80241e:	e8 54 e3 ff ff       	call   800777 <cprintf>
  802423:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802426:	ff 45 f4             	incl   -0xc(%ebp)
  802429:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80242d:	7e d6                	jle    802405 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80242f:	90                   	nop
  802430:	c9                   	leave  
  802431:	c3                   	ret    

00802432 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802432:	55                   	push   %ebp
  802433:	89 e5                	mov    %esp,%ebp
  802435:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802438:	8b 45 08             	mov    0x8(%ebp),%eax
  80243b:	83 e8 0a             	sub    $0xa,%eax
  80243e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802441:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802444:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802447:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80244a:	8a 00                	mov    (%eax),%al
  80244c:	0f b6 c0             	movzbl %al,%eax
  80244f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802452:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802455:	ba 01 00 00 00       	mov    $0x1,%edx
  80245a:	88 c1                	mov    %al,%cl
  80245c:	d3 e2                	shl    %cl,%edx
  80245e:	89 d0                	mov    %edx,%eax

}
  802460:	c9                   	leave  
  802461:	c3                   	ret    

00802462 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802462:	55                   	push   %ebp
  802463:	89 e5                	mov    %esp,%ebp
  802465:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802468:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80246c:	75 0a                	jne    802478 <alloc_block+0x16>
  80246e:	b8 00 00 00 00       	mov    $0x0,%eax
  802473:	e9 9e 04 00 00       	jmp    802916 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802478:	8b 45 08             	mov    0x8(%ebp),%eax
  80247b:	83 c0 0a             	add    $0xa,%eax
  80247e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802481:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802488:	eb 1e                	jmp    8024a8 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  80248a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80248d:	ba 01 00 00 00       	mov    $0x1,%edx
  802492:	88 c1                	mov    %al,%cl
  802494:	d3 e2                	shl    %cl,%edx
  802496:	89 d0                	mov    %edx,%eax
  802498:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80249b:	72 08                	jb     8024a5 <alloc_block+0x43>
			level=i;
  80249d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024a0:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8024a3:	eb 09                	jmp    8024ae <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8024a5:	ff 45 f0             	incl   -0x10(%ebp)
  8024a8:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8024ac:	7e dc                	jle    80248a <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8024ae:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8024b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024b8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8024bb:	eb 23                	jmp    8024e0 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8024bd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024c0:	c1 e0 04             	shl    $0x4,%eax
  8024c3:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8024c8:	8b 00                	mov    (%eax),%eax
  8024ca:	85 c0                	test   %eax,%eax
  8024cc:	74 0f                	je     8024dd <alloc_block+0x7b>
			found = 1;
  8024ce:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8024d5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024d8:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8024db:	eb 09                	jmp    8024e6 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8024dd:	ff 45 e4             	incl   -0x1c(%ebp)
  8024e0:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8024e4:	7e d7                	jle    8024bd <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8024e6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8024ea:	0f 85 4e 03 00 00    	jne    80283e <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8024f0:	e8 f7 f2 ff ff       	call   8017ec <create_buddy_space>
  8024f5:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8024f8:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8024fc:	75 0a                	jne    802508 <alloc_block+0xa6>
  8024fe:	b8 00 00 00 00       	mov    $0x0,%eax
  802503:	e9 0e 04 00 00       	jmp    802916 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802508:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80250b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80250e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802511:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802514:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802517:	05 00 08 00 00       	add    $0x800,%eax
  80251c:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80251f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802522:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802525:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802528:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80252c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80252f:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802532:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802535:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802539:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80253c:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80253f:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802543:	75 14                	jne    802559 <alloc_block+0xf7>
  802545:	83 ec 04             	sub    $0x4,%esp
  802548:	68 28 36 80 00       	push   $0x803628
  80254d:	6a 5a                	push   $0x5a
  80254f:	68 4b 36 80 00       	push   $0x80364b
  802554:	e8 50 df ff ff       	call   8004a9 <_panic>
  802559:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  80255f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802562:	89 50 02             	mov    %edx,0x2(%eax)
  802565:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802568:	8b 40 02             	mov    0x2(%eax),%eax
  80256b:	85 c0                	test   %eax,%eax
  80256d:	74 0d                	je     80257c <alloc_block+0x11a>
  80256f:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802574:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802577:	89 50 06             	mov    %edx,0x6(%eax)
  80257a:	eb 08                	jmp    802584 <alloc_block+0x122>
  80257c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80257f:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802584:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802587:	a3 90 41 a0 00       	mov    %eax,0xa04190
  80258c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80258f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802596:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  80259b:	40                   	inc    %eax
  80259c:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8025a1:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8025a5:	75 14                	jne    8025bb <alloc_block+0x159>
  8025a7:	83 ec 04             	sub    $0x4,%esp
  8025aa:	68 28 36 80 00       	push   $0x803628
  8025af:	6a 5b                	push   $0x5b
  8025b1:	68 4b 36 80 00       	push   $0x80364b
  8025b6:	e8 ee de ff ff       	call   8004a9 <_panic>
  8025bb:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8025c1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025c4:	89 50 02             	mov    %edx,0x2(%eax)
  8025c7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025ca:	8b 40 02             	mov    0x2(%eax),%eax
  8025cd:	85 c0                	test   %eax,%eax
  8025cf:	74 0d                	je     8025de <alloc_block+0x17c>
  8025d1:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8025d6:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8025d9:	89 50 06             	mov    %edx,0x6(%eax)
  8025dc:	eb 08                	jmp    8025e6 <alloc_block+0x184>
  8025de:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025e1:	a3 94 41 a0 00       	mov    %eax,0xa04194
  8025e6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025e9:	a3 90 41 a0 00       	mov    %eax,0xa04190
  8025ee:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025f1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025f8:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  8025fd:	40                   	inc    %eax
  8025fe:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802603:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80260a:	e9 2f 02 00 00       	jmp    80283e <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  80260f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802612:	c1 e0 04             	shl    $0x4,%eax
  802615:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80261a:	8b 00                	mov    (%eax),%eax
  80261c:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  80261f:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802623:	75 14                	jne    802639 <alloc_block+0x1d7>
  802625:	83 ec 04             	sub    $0x4,%esp
  802628:	68 63 36 80 00       	push   $0x803663
  80262d:	6a 62                	push   $0x62
  80262f:	68 4b 36 80 00       	push   $0x80364b
  802634:	e8 70 de ff ff       	call   8004a9 <_panic>
  802639:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80263c:	8b 40 02             	mov    0x2(%eax),%eax
  80263f:	85 c0                	test   %eax,%eax
  802641:	74 11                	je     802654 <alloc_block+0x1f2>
  802643:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802646:	8b 40 02             	mov    0x2(%eax),%eax
  802649:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80264c:	8b 52 06             	mov    0x6(%edx),%edx
  80264f:	89 50 06             	mov    %edx,0x6(%eax)
  802652:	eb 14                	jmp    802668 <alloc_block+0x206>
  802654:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802657:	8b 40 06             	mov    0x6(%eax),%eax
  80265a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80265d:	c1 e2 04             	shl    $0x4,%edx
  802660:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802666:	89 02                	mov    %eax,(%edx)
  802668:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80266b:	8b 40 06             	mov    0x6(%eax),%eax
  80266e:	85 c0                	test   %eax,%eax
  802670:	74 11                	je     802683 <alloc_block+0x221>
  802672:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802675:	8b 40 06             	mov    0x6(%eax),%eax
  802678:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80267b:	8b 52 02             	mov    0x2(%edx),%edx
  80267e:	89 50 02             	mov    %edx,0x2(%eax)
  802681:	eb 14                	jmp    802697 <alloc_block+0x235>
  802683:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802686:	8b 40 02             	mov    0x2(%eax),%eax
  802689:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80268c:	c1 e2 04             	shl    $0x4,%edx
  80268f:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802695:	89 02                	mov    %eax,(%edx)
  802697:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80269a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8026a1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026a4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026ab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ae:	c1 e0 04             	shl    $0x4,%eax
  8026b1:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8026b6:	8b 00                	mov    (%eax),%eax
  8026b8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026bb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026be:	c1 e0 04             	shl    $0x4,%eax
  8026c1:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8026c6:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8026c8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026cb:	48                   	dec    %eax
  8026cc:	ba 01 00 00 00       	mov    $0x1,%edx
  8026d1:	88 c1                	mov    %al,%cl
  8026d3:	d3 e2                	shl    %cl,%edx
  8026d5:	89 d0                	mov    %edx,%eax
  8026d7:	89 c2                	mov    %eax,%edx
  8026d9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026dc:	31 d0                	xor    %edx,%eax
  8026de:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8026e1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8026e4:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8026e7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ea:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026ed:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026f0:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8026f2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026f5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8026f9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026fc:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802700:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802703:	8d 50 ff             	lea    -0x1(%eax),%edx
  802706:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802709:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80270b:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80270f:	75 14                	jne    802725 <alloc_block+0x2c3>
  802711:	83 ec 04             	sub    $0x4,%esp
  802714:	68 28 36 80 00       	push   $0x803628
  802719:	6a 69                	push   $0x69
  80271b:	68 4b 36 80 00       	push   $0x80364b
  802720:	e8 84 dd ff ff       	call   8004a9 <_panic>
  802725:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802728:	48                   	dec    %eax
  802729:	c1 e0 04             	shl    $0x4,%eax
  80272c:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802731:	8b 10                	mov    (%eax),%edx
  802733:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802736:	89 50 02             	mov    %edx,0x2(%eax)
  802739:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80273c:	8b 40 02             	mov    0x2(%eax),%eax
  80273f:	85 c0                	test   %eax,%eax
  802741:	74 16                	je     802759 <alloc_block+0x2f7>
  802743:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802746:	48                   	dec    %eax
  802747:	c1 e0 04             	shl    $0x4,%eax
  80274a:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80274f:	8b 00                	mov    (%eax),%eax
  802751:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802754:	89 50 06             	mov    %edx,0x6(%eax)
  802757:	eb 12                	jmp    80276b <alloc_block+0x309>
  802759:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80275c:	48                   	dec    %eax
  80275d:	c1 e0 04             	shl    $0x4,%eax
  802760:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802766:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802769:	89 02                	mov    %eax,(%edx)
  80276b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80276e:	48                   	dec    %eax
  80276f:	c1 e0 04             	shl    $0x4,%eax
  802772:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802778:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80277b:	89 02                	mov    %eax,(%edx)
  80277d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802780:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802787:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80278a:	48                   	dec    %eax
  80278b:	89 c2                	mov    %eax,%edx
  80278d:	c1 e2 04             	shl    $0x4,%edx
  802790:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802796:	8b 12                	mov    (%edx),%edx
  802798:	42                   	inc    %edx
  802799:	c1 e0 04             	shl    $0x4,%eax
  80279c:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8027a1:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8027a3:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8027a7:	75 14                	jne    8027bd <alloc_block+0x35b>
  8027a9:	83 ec 04             	sub    $0x4,%esp
  8027ac:	68 28 36 80 00       	push   $0x803628
  8027b1:	6a 6a                	push   $0x6a
  8027b3:	68 4b 36 80 00       	push   $0x80364b
  8027b8:	e8 ec dc ff ff       	call   8004a9 <_panic>
  8027bd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027c0:	48                   	dec    %eax
  8027c1:	c1 e0 04             	shl    $0x4,%eax
  8027c4:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8027c9:	8b 10                	mov    (%eax),%edx
  8027cb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027ce:	89 50 02             	mov    %edx,0x2(%eax)
  8027d1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027d4:	8b 40 02             	mov    0x2(%eax),%eax
  8027d7:	85 c0                	test   %eax,%eax
  8027d9:	74 16                	je     8027f1 <alloc_block+0x38f>
  8027db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027de:	48                   	dec    %eax
  8027df:	c1 e0 04             	shl    $0x4,%eax
  8027e2:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8027e7:	8b 00                	mov    (%eax),%eax
  8027e9:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8027ec:	89 50 06             	mov    %edx,0x6(%eax)
  8027ef:	eb 12                	jmp    802803 <alloc_block+0x3a1>
  8027f1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027f4:	48                   	dec    %eax
  8027f5:	c1 e0 04             	shl    $0x4,%eax
  8027f8:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8027fe:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802801:	89 02                	mov    %eax,(%edx)
  802803:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802806:	48                   	dec    %eax
  802807:	c1 e0 04             	shl    $0x4,%eax
  80280a:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802810:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802813:	89 02                	mov    %eax,(%edx)
  802815:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802818:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80281f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802822:	48                   	dec    %eax
  802823:	89 c2                	mov    %eax,%edx
  802825:	c1 e2 04             	shl    $0x4,%edx
  802828:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80282e:	8b 12                	mov    (%edx),%edx
  802830:	42                   	inc    %edx
  802831:	c1 e0 04             	shl    $0x4,%eax
  802834:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802839:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80283b:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80283e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802841:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802844:	0f 87 c5 fd ff ff    	ja     80260f <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80284a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80284d:	c1 e0 04             	shl    $0x4,%eax
  802850:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802855:	8b 00                	mov    (%eax),%eax
  802857:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80285a:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80285e:	75 14                	jne    802874 <alloc_block+0x412>
  802860:	83 ec 04             	sub    $0x4,%esp
  802863:	68 63 36 80 00       	push   $0x803663
  802868:	6a 6e                	push   $0x6e
  80286a:	68 4b 36 80 00       	push   $0x80364b
  80286f:	e8 35 dc ff ff       	call   8004a9 <_panic>
  802874:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802877:	8b 40 02             	mov    0x2(%eax),%eax
  80287a:	85 c0                	test   %eax,%eax
  80287c:	74 11                	je     80288f <alloc_block+0x42d>
  80287e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802881:	8b 40 02             	mov    0x2(%eax),%eax
  802884:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802887:	8b 52 06             	mov    0x6(%edx),%edx
  80288a:	89 50 06             	mov    %edx,0x6(%eax)
  80288d:	eb 14                	jmp    8028a3 <alloc_block+0x441>
  80288f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802892:	8b 40 06             	mov    0x6(%eax),%eax
  802895:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802898:	c1 e2 04             	shl    $0x4,%edx
  80289b:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8028a1:	89 02                	mov    %eax,(%edx)
  8028a3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028a6:	8b 40 06             	mov    0x6(%eax),%eax
  8028a9:	85 c0                	test   %eax,%eax
  8028ab:	74 11                	je     8028be <alloc_block+0x45c>
  8028ad:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028b0:	8b 40 06             	mov    0x6(%eax),%eax
  8028b3:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8028b6:	8b 52 02             	mov    0x2(%edx),%edx
  8028b9:	89 50 02             	mov    %edx,0x2(%eax)
  8028bc:	eb 14                	jmp    8028d2 <alloc_block+0x470>
  8028be:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028c1:	8b 40 02             	mov    0x2(%eax),%eax
  8028c4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028c7:	c1 e2 04             	shl    $0x4,%edx
  8028ca:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  8028d0:	89 02                	mov    %eax,(%edx)
  8028d2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028d5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028dc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028df:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028e9:	c1 e0 04             	shl    $0x4,%eax
  8028ec:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8028f1:	8b 00                	mov    (%eax),%eax
  8028f3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028f9:	c1 e0 04             	shl    $0x4,%eax
  8028fc:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802901:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802903:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802906:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80290a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80290d:	83 c0 0a             	add    $0xa,%eax
  802910:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802913:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802916:	c9                   	leave  
  802917:	c3                   	ret    

00802918 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802918:	55                   	push   %ebp
  802919:	89 e5                	mov    %esp,%ebp
  80291b:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80291e:	8b 45 08             	mov    0x8(%ebp),%eax
  802921:	83 e8 0a             	sub    $0xa,%eax
  802924:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802927:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80292a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80292d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802930:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802934:	e9 1a 01 00 00       	jmp    802a53 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802939:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80293c:	83 c0 0a             	add    $0xa,%eax
  80293f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802942:	ff 75 ec             	pushl  -0x14(%ebp)
  802945:	e8 e8 fa ff ff       	call   802432 <get_block_size>
  80294a:	83 c4 04             	add    $0x4,%esp
  80294d:	33 45 f4             	xor    -0xc(%ebp),%eax
  802950:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802953:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802956:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802959:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80295c:	8a 40 01             	mov    0x1(%eax),%al
  80295f:	3c 01                	cmp    $0x1,%al
  802961:	0f 85 f9 00 00 00    	jne    802a60 <free_block+0x148>
  802967:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80296a:	8a 10                	mov    (%eax),%dl
  80296c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80296f:	8a 00                	mov    (%eax),%al
  802971:	38 c2                	cmp    %al,%dl
  802973:	0f 85 e7 00 00 00    	jne    802a60 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802979:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80297c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80297f:	73 06                	jae    802987 <free_block+0x6f>
  802981:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802984:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802987:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80298b:	75 17                	jne    8029a4 <free_block+0x8c>
  80298d:	83 ec 04             	sub    $0x4,%esp
  802990:	68 63 36 80 00       	push   $0x803663
  802995:	68 83 00 00 00       	push   $0x83
  80299a:	68 4b 36 80 00       	push   $0x80364b
  80299f:	e8 05 db ff ff       	call   8004a9 <_panic>
  8029a4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029a7:	8b 40 02             	mov    0x2(%eax),%eax
  8029aa:	85 c0                	test   %eax,%eax
  8029ac:	74 11                	je     8029bf <free_block+0xa7>
  8029ae:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029b1:	8b 40 02             	mov    0x2(%eax),%eax
  8029b4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8029b7:	8b 52 06             	mov    0x6(%edx),%edx
  8029ba:	89 50 06             	mov    %edx,0x6(%eax)
  8029bd:	eb 19                	jmp    8029d8 <free_block+0xc0>
  8029bf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029c2:	8a 00                	mov    (%eax),%al
  8029c4:	0f b6 d0             	movzbl %al,%edx
  8029c7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029ca:	8b 40 06             	mov    0x6(%eax),%eax
  8029cd:	c1 e2 04             	shl    $0x4,%edx
  8029d0:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8029d6:	89 02                	mov    %eax,(%edx)
  8029d8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029db:	8b 40 06             	mov    0x6(%eax),%eax
  8029de:	85 c0                	test   %eax,%eax
  8029e0:	74 11                	je     8029f3 <free_block+0xdb>
  8029e2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029e5:	8b 40 06             	mov    0x6(%eax),%eax
  8029e8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8029eb:	8b 52 02             	mov    0x2(%edx),%edx
  8029ee:	89 50 02             	mov    %edx,0x2(%eax)
  8029f1:	eb 19                	jmp    802a0c <free_block+0xf4>
  8029f3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029f6:	8a 00                	mov    (%eax),%al
  8029f8:	0f b6 d0             	movzbl %al,%edx
  8029fb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029fe:	8b 40 02             	mov    0x2(%eax),%eax
  802a01:	c1 e2 04             	shl    $0x4,%edx
  802a04:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802a0a:	89 02                	mov    %eax,(%edx)
  802a0c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a0f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a16:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a19:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a20:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a23:	8a 00                	mov    (%eax),%al
  802a25:	0f b6 c0             	movzbl %al,%eax
  802a28:	89 c2                	mov    %eax,%edx
  802a2a:	c1 e2 04             	shl    $0x4,%edx
  802a2d:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802a33:	8b 12                	mov    (%edx),%edx
  802a35:	4a                   	dec    %edx
  802a36:	c1 e0 04             	shl    $0x4,%eax
  802a39:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802a3e:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802a40:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a43:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802a46:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a49:	8a 00                	mov    (%eax),%al
  802a4b:	8d 50 01             	lea    0x1(%eax),%edx
  802a4e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a51:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802a53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a56:	8a 00                	mov    (%eax),%al
  802a58:	3c 0b                	cmp    $0xb,%al
  802a5a:	0f 86 d9 fe ff ff    	jbe    802939 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802a60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a63:	8a 00                	mov    (%eax),%al
  802a65:	3c 0b                	cmp    $0xb,%al
  802a67:	76 1c                	jbe    802a85 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802a69:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a6c:	83 c0 0a             	add    $0xa,%eax
  802a6f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802a72:	83 ec 0c             	sub    $0xc,%esp
  802a75:	ff 75 e0             	pushl  -0x20(%ebp)
  802a78:	e8 b9 ed ff ff       	call   801836 <delete_buddy_space>
  802a7d:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802a80:	e9 af 00 00 00       	jmp    802b34 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802a85:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802a89:	75 17                	jne    802aa2 <free_block+0x18a>
  802a8b:	83 ec 04             	sub    $0x4,%esp
  802a8e:	68 28 36 80 00       	push   $0x803628
  802a93:	68 8d 00 00 00       	push   $0x8d
  802a98:	68 4b 36 80 00       	push   $0x80364b
  802a9d:	e8 07 da ff ff       	call   8004a9 <_panic>
  802aa2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aa5:	8a 00                	mov    (%eax),%al
  802aa7:	0f b6 c0             	movzbl %al,%eax
  802aaa:	c1 e0 04             	shl    $0x4,%eax
  802aad:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ab2:	8b 10                	mov    (%eax),%edx
  802ab4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ab7:	89 50 02             	mov    %edx,0x2(%eax)
  802aba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802abd:	8b 40 02             	mov    0x2(%eax),%eax
  802ac0:	85 c0                	test   %eax,%eax
  802ac2:	74 1a                	je     802ade <free_block+0x1c6>
  802ac4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac7:	8a 00                	mov    (%eax),%al
  802ac9:	0f b6 c0             	movzbl %al,%eax
  802acc:	c1 e0 04             	shl    $0x4,%eax
  802acf:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ad4:	8b 00                	mov    (%eax),%eax
  802ad6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ad9:	89 50 06             	mov    %edx,0x6(%eax)
  802adc:	eb 16                	jmp    802af4 <free_block+0x1dc>
  802ade:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ae1:	8a 00                	mov    (%eax),%al
  802ae3:	0f b6 c0             	movzbl %al,%eax
  802ae6:	c1 e0 04             	shl    $0x4,%eax
  802ae9:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802aef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802af2:	89 02                	mov    %eax,(%edx)
  802af4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802af7:	8a 00                	mov    (%eax),%al
  802af9:	0f b6 c0             	movzbl %al,%eax
  802afc:	c1 e0 04             	shl    $0x4,%eax
  802aff:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802b05:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b08:	89 02                	mov    %eax,(%edx)
  802b0a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b0d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b14:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b17:	8a 00                	mov    (%eax),%al
  802b19:	0f b6 c0             	movzbl %al,%eax
  802b1c:	89 c2                	mov    %eax,%edx
  802b1e:	c1 e2 04             	shl    $0x4,%edx
  802b21:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802b27:	8b 12                	mov    (%edx),%edx
  802b29:	42                   	inc    %edx
  802b2a:	c1 e0 04             	shl    $0x4,%eax
  802b2d:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802b32:	89 10                	mov    %edx,(%eax)
}
  802b34:	90                   	nop
  802b35:	c9                   	leave  
  802b36:	c3                   	ret    

00802b37 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802b37:	55                   	push   %ebp
  802b38:	89 e5                	mov    %esp,%ebp
  802b3a:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802b3d:	83 ec 04             	sub    $0x4,%esp
  802b40:	68 84 36 80 00       	push   $0x803684
  802b45:	68 9c 00 00 00       	push   $0x9c
  802b4a:	68 4b 36 80 00       	push   $0x80364b
  802b4f:	e8 55 d9 ff ff       	call   8004a9 <_panic>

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
