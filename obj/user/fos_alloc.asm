
obj/user/fos_alloc:     file format elf32-i386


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
  800031:	e8 02 01 00 00       	call   800138 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>


void _main(void)
{	
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 18             	sub    $0x18,%esp
	//uint32 size = 2*1024*1024 +120*4096+1;
	//uint32 size = 1*1024*1024 + 256*1024;
	//uint32 size = 1*1024*1024;
	uint32 size = 100;
  80003e:	c7 45 f0 64 00 00 00 	movl   $0x64,-0x10(%ebp)

	unsigned char *x = malloc(sizeof(unsigned char)*size) ;
  800045:	83 ec 0c             	sub    $0xc,%esp
  800048:	ff 75 f0             	pushl  -0x10(%ebp)
  80004b:	e8 37 15 00 00       	call   801587 <malloc>
  800050:	83 c4 10             	add    $0x10,%esp
  800053:	89 45 ec             	mov    %eax,-0x14(%ebp)
	atomic_cprintf("x allocated at %x\n",x);
  800056:	83 ec 08             	sub    $0x8,%esp
  800059:	ff 75 ec             	pushl  -0x14(%ebp)
  80005c:	68 80 30 80 00       	push   $0x803080
  800061:	e8 a1 04 00 00       	call   800507 <atomic_cprintf>
  800066:	83 c4 10             	add    $0x10,%esp

	//unsigned char *z = malloc(sizeof(unsigned char)*size) ;
	//cprintf("z allocated at %x\n",z);
	
	int i ;
	for (i = 0 ; i < size ; i++)
  800069:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800070:	eb 20                	jmp    800092 <_main+0x5a>
	{
		x[i] = i%256 ;
  800072:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800075:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800078:	01 c2                	add    %eax,%edx
  80007a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80007d:	25 ff 00 00 80       	and    $0x800000ff,%eax
  800082:	85 c0                	test   %eax,%eax
  800084:	79 07                	jns    80008d <_main+0x55>
  800086:	48                   	dec    %eax
  800087:	0d 00 ff ff ff       	or     $0xffffff00,%eax
  80008c:	40                   	inc    %eax
  80008d:	88 02                	mov    %al,(%edx)

	//unsigned char *z = malloc(sizeof(unsigned char)*size) ;
	//cprintf("z allocated at %x\n",z);
	
	int i ;
	for (i = 0 ; i < size ; i++)
  80008f:	ff 45 f4             	incl   -0xc(%ebp)
  800092:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800095:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800098:	72 d8                	jb     800072 <_main+0x3a>
		////z[i] = (int)(x[i]  * y[i]);
		////z[i] = i%256;
	}

	
	for (i = size-7 ; i < size ; i++)
  80009a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80009d:	83 e8 07             	sub    $0x7,%eax
  8000a0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8000a3:	eb 24                	jmp    8000c9 <_main+0x91>
		atomic_cprintf("x[%d] = %d\n",i, x[i]);
  8000a5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8000a8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000ab:	01 d0                	add    %edx,%eax
  8000ad:	8a 00                	mov    (%eax),%al
  8000af:	0f b6 c0             	movzbl %al,%eax
  8000b2:	83 ec 04             	sub    $0x4,%esp
  8000b5:	50                   	push   %eax
  8000b6:	ff 75 f4             	pushl  -0xc(%ebp)
  8000b9:	68 93 30 80 00       	push   $0x803093
  8000be:	e8 44 04 00 00       	call   800507 <atomic_cprintf>
  8000c3:	83 c4 10             	add    $0x10,%esp
		////z[i] = (int)(x[i]  * y[i]);
		////z[i] = i%256;
	}

	
	for (i = size-7 ; i < size ; i++)
  8000c6:	ff 45 f4             	incl   -0xc(%ebp)
  8000c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000cc:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8000cf:	72 d4                	jb     8000a5 <_main+0x6d>
		atomic_cprintf("x[%d] = %d\n",i, x[i]);
	
	free(x);
  8000d1:	83 ec 0c             	sub    $0xc,%esp
  8000d4:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d7:	e8 f5 16 00 00       	call   8017d1 <free>
  8000dc:	83 c4 10             	add    $0x10,%esp

	x = malloc(sizeof(unsigned char)*size) ;
  8000df:	83 ec 0c             	sub    $0xc,%esp
  8000e2:	ff 75 f0             	pushl  -0x10(%ebp)
  8000e5:	e8 9d 14 00 00       	call   801587 <malloc>
  8000ea:	83 c4 10             	add    $0x10,%esp
  8000ed:	89 45 ec             	mov    %eax,-0x14(%ebp)
	
	for (i = size-7 ; i < size ; i++)
  8000f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000f3:	83 e8 07             	sub    $0x7,%eax
  8000f6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8000f9:	eb 24                	jmp    80011f <_main+0xe7>
	{
		atomic_cprintf("x[%d] = %d\n",i,x[i]);
  8000fb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8000fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800101:	01 d0                	add    %edx,%eax
  800103:	8a 00                	mov    (%eax),%al
  800105:	0f b6 c0             	movzbl %al,%eax
  800108:	83 ec 04             	sub    $0x4,%esp
  80010b:	50                   	push   %eax
  80010c:	ff 75 f4             	pushl  -0xc(%ebp)
  80010f:	68 93 30 80 00       	push   $0x803093
  800114:	e8 ee 03 00 00       	call   800507 <atomic_cprintf>
  800119:	83 c4 10             	add    $0x10,%esp
	
	free(x);

	x = malloc(sizeof(unsigned char)*size) ;
	
	for (i = size-7 ; i < size ; i++)
  80011c:	ff 45 f4             	incl   -0xc(%ebp)
  80011f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800122:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800125:	72 d4                	jb     8000fb <_main+0xc3>
	{
		atomic_cprintf("x[%d] = %d\n",i,x[i]);
	}

	free(x);
  800127:	83 ec 0c             	sub    $0xc,%esp
  80012a:	ff 75 ec             	pushl  -0x14(%ebp)
  80012d:	e8 9f 16 00 00       	call   8017d1 <free>
  800132:	83 c4 10             	add    $0x10,%esp
	
	return;	
  800135:	90                   	nop
}
  800136:	c9                   	leave  
  800137:	c3                   	ret    

00800138 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800138:	55                   	push   %ebp
  800139:	89 e5                	mov    %esp,%ebp
  80013b:	57                   	push   %edi
  80013c:	56                   	push   %esi
  80013d:	53                   	push   %ebx
  80013e:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800144:	e8 f5 1c 00 00       	call   801e3e <sys_getenvindex>
  800149:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80014c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80014f:	89 d0                	mov    %edx,%eax
  800151:	c1 e0 03             	shl    $0x3,%eax
  800154:	01 d0                	add    %edx,%eax
  800156:	c1 e0 07             	shl    $0x7,%eax
  800159:	01 d0                	add    %edx,%eax
  80015b:	c1 e0 02             	shl    $0x2,%eax
  80015e:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800163:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800168:	a1 20 40 80 00       	mov    0x804020,%eax
  80016d:	8a 40 18             	mov    0x18(%eax),%al
  800170:	84 c0                	test   %al,%al
  800172:	74 0d                	je     800181 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800174:	a1 20 40 80 00       	mov    0x804020,%eax
  800179:	83 c0 18             	add    $0x18,%eax
  80017c:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800181:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800185:	7e 0a                	jle    800191 <libmain+0x59>
		binaryname = argv[0];
  800187:	8b 45 0c             	mov    0xc(%ebp),%eax
  80018a:	8b 00                	mov    (%eax),%eax
  80018c:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800191:	83 ec 08             	sub    $0x8,%esp
  800194:	ff 75 0c             	pushl  0xc(%ebp)
  800197:	ff 75 08             	pushl  0x8(%ebp)
  80019a:	e8 99 fe ff ff       	call   800038 <_main>
  80019f:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001a2:	a1 00 40 80 00       	mov    0x804000,%eax
  8001a7:	85 c0                	test   %eax,%eax
  8001a9:	0f 84 d4 01 00 00    	je     800383 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001af:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001b5:	bb 1b 32 80 00       	mov    $0x80321b,%ebx
  8001ba:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001bf:	89 c7                	mov    %eax,%edi
  8001c1:	89 de                	mov    %ebx,%esi
  8001c3:	89 d1                	mov    %edx,%ecx
  8001c5:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001c7:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8001cd:	b9 56 00 00 00       	mov    $0x56,%ecx
  8001d2:	b0 00                	mov    $0x0,%al
  8001d4:	89 d7                	mov    %edx,%edi
  8001d6:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8001d8:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8001df:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8001e2:	83 ec 08             	sub    $0x8,%esp
  8001e5:	50                   	push   %eax
  8001e6:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001ec:	50                   	push   %eax
  8001ed:	e8 4c 1e 00 00       	call   80203e <sys_utilities>
  8001f2:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001f5:	e8 cc 19 00 00       	call   801bc6 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001fa:	83 ec 0c             	sub    $0xc,%esp
  8001fd:	68 b8 30 80 00       	push   $0x8030b8
  800202:	e8 8e 02 00 00       	call   800495 <cprintf>
  800207:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80020a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80020d:	85 c0                	test   %eax,%eax
  80020f:	74 58                	je     800269 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800211:	e8 46 1e 00 00       	call   80205c <sys_get_optimal_num_faults>
  800216:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800219:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80021f:	bb 7f 32 80 00       	mov    $0x80327f,%ebx
  800224:	ba 11 00 00 00       	mov    $0x11,%edx
  800229:	89 c7                	mov    %eax,%edi
  80022b:	89 de                	mov    %ebx,%esi
  80022d:	89 d1                	mov    %edx,%ecx
  80022f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800231:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800234:	b9 53 00 00 00       	mov    $0x53,%ecx
  800239:	b0 00                	mov    $0x0,%al
  80023b:	89 d7                	mov    %edx,%edi
  80023d:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80023f:	83 ec 08             	sub    $0x8,%esp
  800242:	ff 75 dc             	pushl  -0x24(%ebp)
  800245:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80024b:	50                   	push   %eax
  80024c:	e8 ed 1d 00 00       	call   80203e <sys_utilities>
  800251:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800254:	83 ec 08             	sub    $0x8,%esp
  800257:	ff 75 dc             	pushl  -0x24(%ebp)
  80025a:	68 e0 30 80 00       	push   $0x8030e0
  80025f:	e8 31 02 00 00       	call   800495 <cprintf>
  800264:	83 c4 10             	add    $0x10,%esp
  800267:	eb 59                	jmp    8002c2 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800269:	a1 20 40 80 00       	mov    0x804020,%eax
  80026e:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800274:	a1 20 40 80 00       	mov    0x804020,%eax
  800279:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80027f:	83 ec 04             	sub    $0x4,%esp
  800282:	52                   	push   %edx
  800283:	50                   	push   %eax
  800284:	68 04 31 80 00       	push   $0x803104
  800289:	e8 07 02 00 00       	call   800495 <cprintf>
  80028e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800291:	a1 20 40 80 00       	mov    0x804020,%eax
  800296:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80029c:	a1 20 40 80 00       	mov    0x804020,%eax
  8002a1:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8002a7:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ac:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002b2:	51                   	push   %ecx
  8002b3:	52                   	push   %edx
  8002b4:	50                   	push   %eax
  8002b5:	68 30 31 80 00       	push   $0x803130
  8002ba:	e8 d6 01 00 00       	call   800495 <cprintf>
  8002bf:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002c2:	a1 20 40 80 00       	mov    0x804020,%eax
  8002c7:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8002cd:	83 ec 08             	sub    $0x8,%esp
  8002d0:	50                   	push   %eax
  8002d1:	68 8d 31 80 00       	push   $0x80318d
  8002d6:	e8 ba 01 00 00       	call   800495 <cprintf>
  8002db:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8002de:	83 ec 0c             	sub    $0xc,%esp
  8002e1:	68 a6 31 80 00       	push   $0x8031a6
  8002e6:	e8 aa 01 00 00       	call   800495 <cprintf>
  8002eb:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002ee:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002f5:	eb 29                	jmp    800320 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002f7:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002ff:	81 c2 74 04 00 00    	add    $0x474,%edx
  800305:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800309:	83 ec 04             	sub    $0x4,%esp
  80030c:	50                   	push   %eax
  80030d:	ff 75 e4             	pushl  -0x1c(%ebp)
  800310:	68 c2 31 80 00       	push   $0x8031c2
  800315:	e8 7b 01 00 00       	call   800495 <cprintf>
  80031a:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80031d:	ff 45 e4             	incl   -0x1c(%ebp)
  800320:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800324:	7e d1                	jle    8002f7 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800326:	83 ec 0c             	sub    $0xc,%esp
  800329:	68 d1 31 80 00       	push   $0x8031d1
  80032e:	e8 62 01 00 00       	call   800495 <cprintf>
  800333:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800336:	a1 20 40 80 00       	mov    0x804020,%eax
  80033b:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800341:	83 ec 08             	sub    $0x8,%esp
  800344:	50                   	push   %eax
  800345:	68 d8 31 80 00       	push   $0x8031d8
  80034a:	e8 46 01 00 00       	call   800495 <cprintf>
  80034f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800352:	a1 20 40 80 00       	mov    0x804020,%eax
  800357:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  80035d:	83 ec 08             	sub    $0x8,%esp
  800360:	50                   	push   %eax
  800361:	68 f8 31 80 00       	push   $0x8031f8
  800366:	e8 2a 01 00 00       	call   800495 <cprintf>
  80036b:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80036e:	83 ec 0c             	sub    $0xc,%esp
  800371:	68 b8 30 80 00       	push   $0x8030b8
  800376:	e8 1a 01 00 00       	call   800495 <cprintf>
  80037b:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80037e:	e8 5d 18 00 00       	call   801be0 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800383:	e8 1f 00 00 00       	call   8003a7 <exit>
}
  800388:	90                   	nop
  800389:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80038c:	5b                   	pop    %ebx
  80038d:	5e                   	pop    %esi
  80038e:	5f                   	pop    %edi
  80038f:	5d                   	pop    %ebp
  800390:	c3                   	ret    

00800391 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800391:	55                   	push   %ebp
  800392:	89 e5                	mov    %esp,%ebp
  800394:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800397:	83 ec 0c             	sub    $0xc,%esp
  80039a:	6a 00                	push   $0x0
  80039c:	e8 69 1a 00 00       	call   801e0a <sys_destroy_env>
  8003a1:	83 c4 10             	add    $0x10,%esp
}
  8003a4:	90                   	nop
  8003a5:	c9                   	leave  
  8003a6:	c3                   	ret    

008003a7 <exit>:

void
exit(void)
{
  8003a7:	55                   	push   %ebp
  8003a8:	89 e5                	mov    %esp,%ebp
  8003aa:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003ad:	e8 be 1a 00 00       	call   801e70 <sys_exit_env>
}
  8003b2:	90                   	nop
  8003b3:	c9                   	leave  
  8003b4:	c3                   	ret    

008003b5 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8003b5:	55                   	push   %ebp
  8003b6:	89 e5                	mov    %esp,%ebp
  8003b8:	53                   	push   %ebx
  8003b9:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8003bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003bf:	8b 00                	mov    (%eax),%eax
  8003c1:	8d 48 01             	lea    0x1(%eax),%ecx
  8003c4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003c7:	89 0a                	mov    %ecx,(%edx)
  8003c9:	8b 55 08             	mov    0x8(%ebp),%edx
  8003cc:	88 d1                	mov    %dl,%cl
  8003ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003d1:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8003d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003d8:	8b 00                	mov    (%eax),%eax
  8003da:	3d ff 00 00 00       	cmp    $0xff,%eax
  8003df:	75 30                	jne    800411 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8003e1:	8b 15 28 41 80 00    	mov    0x804128,%edx
  8003e7:	a0 40 40 80 00       	mov    0x804040,%al
  8003ec:	0f b6 c0             	movzbl %al,%eax
  8003ef:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003f2:	8b 09                	mov    (%ecx),%ecx
  8003f4:	89 cb                	mov    %ecx,%ebx
  8003f6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003f9:	83 c1 08             	add    $0x8,%ecx
  8003fc:	52                   	push   %edx
  8003fd:	50                   	push   %eax
  8003fe:	53                   	push   %ebx
  8003ff:	51                   	push   %ecx
  800400:	e8 7d 17 00 00       	call   801b82 <sys_cputs>
  800405:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800408:	8b 45 0c             	mov    0xc(%ebp),%eax
  80040b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800411:	8b 45 0c             	mov    0xc(%ebp),%eax
  800414:	8b 40 04             	mov    0x4(%eax),%eax
  800417:	8d 50 01             	lea    0x1(%eax),%edx
  80041a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80041d:	89 50 04             	mov    %edx,0x4(%eax)
}
  800420:	90                   	nop
  800421:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800424:	c9                   	leave  
  800425:	c3                   	ret    

00800426 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800426:	55                   	push   %ebp
  800427:	89 e5                	mov    %esp,%ebp
  800429:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80042f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800436:	00 00 00 
	b.cnt = 0;
  800439:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800440:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800443:	ff 75 0c             	pushl  0xc(%ebp)
  800446:	ff 75 08             	pushl  0x8(%ebp)
  800449:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80044f:	50                   	push   %eax
  800450:	68 b5 03 80 00       	push   $0x8003b5
  800455:	e8 5a 02 00 00       	call   8006b4 <vprintfmt>
  80045a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80045d:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800463:	a0 40 40 80 00       	mov    0x804040,%al
  800468:	0f b6 c0             	movzbl %al,%eax
  80046b:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800471:	52                   	push   %edx
  800472:	50                   	push   %eax
  800473:	51                   	push   %ecx
  800474:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80047a:	83 c0 08             	add    $0x8,%eax
  80047d:	50                   	push   %eax
  80047e:	e8 ff 16 00 00       	call   801b82 <sys_cputs>
  800483:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800486:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  80048d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800493:	c9                   	leave  
  800494:	c3                   	ret    

00800495 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800495:	55                   	push   %ebp
  800496:	89 e5                	mov    %esp,%ebp
  800498:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80049b:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8004a2:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8004a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ab:	83 ec 08             	sub    $0x8,%esp
  8004ae:	ff 75 f4             	pushl  -0xc(%ebp)
  8004b1:	50                   	push   %eax
  8004b2:	e8 6f ff ff ff       	call   800426 <vcprintf>
  8004b7:	83 c4 10             	add    $0x10,%esp
  8004ba:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8004bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004c0:	c9                   	leave  
  8004c1:	c3                   	ret    

008004c2 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8004c2:	55                   	push   %ebp
  8004c3:	89 e5                	mov    %esp,%ebp
  8004c5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8004c8:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8004cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8004d2:	c1 e0 08             	shl    $0x8,%eax
  8004d5:	a3 28 41 80 00       	mov    %eax,0x804128
	va_start(ap, fmt);
  8004da:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004dd:	83 c0 04             	add    $0x4,%eax
  8004e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8004e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004e6:	83 ec 08             	sub    $0x8,%esp
  8004e9:	ff 75 f4             	pushl  -0xc(%ebp)
  8004ec:	50                   	push   %eax
  8004ed:	e8 34 ff ff ff       	call   800426 <vcprintf>
  8004f2:	83 c4 10             	add    $0x10,%esp
  8004f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8004f8:	c7 05 28 41 80 00 00 	movl   $0x700,0x804128
  8004ff:	07 00 00 

	return cnt;
  800502:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800505:	c9                   	leave  
  800506:	c3                   	ret    

00800507 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800507:	55                   	push   %ebp
  800508:	89 e5                	mov    %esp,%ebp
  80050a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80050d:	e8 b4 16 00 00       	call   801bc6 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800512:	8d 45 0c             	lea    0xc(%ebp),%eax
  800515:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800518:	8b 45 08             	mov    0x8(%ebp),%eax
  80051b:	83 ec 08             	sub    $0x8,%esp
  80051e:	ff 75 f4             	pushl  -0xc(%ebp)
  800521:	50                   	push   %eax
  800522:	e8 ff fe ff ff       	call   800426 <vcprintf>
  800527:	83 c4 10             	add    $0x10,%esp
  80052a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80052d:	e8 ae 16 00 00       	call   801be0 <sys_unlock_cons>
	return cnt;
  800532:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800535:	c9                   	leave  
  800536:	c3                   	ret    

00800537 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800537:	55                   	push   %ebp
  800538:	89 e5                	mov    %esp,%ebp
  80053a:	53                   	push   %ebx
  80053b:	83 ec 14             	sub    $0x14,%esp
  80053e:	8b 45 10             	mov    0x10(%ebp),%eax
  800541:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800544:	8b 45 14             	mov    0x14(%ebp),%eax
  800547:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80054a:	8b 45 18             	mov    0x18(%ebp),%eax
  80054d:	ba 00 00 00 00       	mov    $0x0,%edx
  800552:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800555:	77 55                	ja     8005ac <printnum+0x75>
  800557:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80055a:	72 05                	jb     800561 <printnum+0x2a>
  80055c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80055f:	77 4b                	ja     8005ac <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800561:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800564:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800567:	8b 45 18             	mov    0x18(%ebp),%eax
  80056a:	ba 00 00 00 00       	mov    $0x0,%edx
  80056f:	52                   	push   %edx
  800570:	50                   	push   %eax
  800571:	ff 75 f4             	pushl  -0xc(%ebp)
  800574:	ff 75 f0             	pushl  -0x10(%ebp)
  800577:	e8 94 28 00 00       	call   802e10 <__udivdi3>
  80057c:	83 c4 10             	add    $0x10,%esp
  80057f:	83 ec 04             	sub    $0x4,%esp
  800582:	ff 75 20             	pushl  0x20(%ebp)
  800585:	53                   	push   %ebx
  800586:	ff 75 18             	pushl  0x18(%ebp)
  800589:	52                   	push   %edx
  80058a:	50                   	push   %eax
  80058b:	ff 75 0c             	pushl  0xc(%ebp)
  80058e:	ff 75 08             	pushl  0x8(%ebp)
  800591:	e8 a1 ff ff ff       	call   800537 <printnum>
  800596:	83 c4 20             	add    $0x20,%esp
  800599:	eb 1a                	jmp    8005b5 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80059b:	83 ec 08             	sub    $0x8,%esp
  80059e:	ff 75 0c             	pushl  0xc(%ebp)
  8005a1:	ff 75 20             	pushl  0x20(%ebp)
  8005a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a7:	ff d0                	call   *%eax
  8005a9:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8005ac:	ff 4d 1c             	decl   0x1c(%ebp)
  8005af:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8005b3:	7f e6                	jg     80059b <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8005b5:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8005b8:	bb 00 00 00 00       	mov    $0x0,%ebx
  8005bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005c0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8005c3:	53                   	push   %ebx
  8005c4:	51                   	push   %ecx
  8005c5:	52                   	push   %edx
  8005c6:	50                   	push   %eax
  8005c7:	e8 54 29 00 00       	call   802f20 <__umoddi3>
  8005cc:	83 c4 10             	add    $0x10,%esp
  8005cf:	05 14 35 80 00       	add    $0x803514,%eax
  8005d4:	8a 00                	mov    (%eax),%al
  8005d6:	0f be c0             	movsbl %al,%eax
  8005d9:	83 ec 08             	sub    $0x8,%esp
  8005dc:	ff 75 0c             	pushl  0xc(%ebp)
  8005df:	50                   	push   %eax
  8005e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e3:	ff d0                	call   *%eax
  8005e5:	83 c4 10             	add    $0x10,%esp
}
  8005e8:	90                   	nop
  8005e9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005ec:	c9                   	leave  
  8005ed:	c3                   	ret    

008005ee <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8005ee:	55                   	push   %ebp
  8005ef:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005f1:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005f5:	7e 1c                	jle    800613 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8005f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fa:	8b 00                	mov    (%eax),%eax
  8005fc:	8d 50 08             	lea    0x8(%eax),%edx
  8005ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800602:	89 10                	mov    %edx,(%eax)
  800604:	8b 45 08             	mov    0x8(%ebp),%eax
  800607:	8b 00                	mov    (%eax),%eax
  800609:	83 e8 08             	sub    $0x8,%eax
  80060c:	8b 50 04             	mov    0x4(%eax),%edx
  80060f:	8b 00                	mov    (%eax),%eax
  800611:	eb 40                	jmp    800653 <getuint+0x65>
	else if (lflag)
  800613:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800617:	74 1e                	je     800637 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800619:	8b 45 08             	mov    0x8(%ebp),%eax
  80061c:	8b 00                	mov    (%eax),%eax
  80061e:	8d 50 04             	lea    0x4(%eax),%edx
  800621:	8b 45 08             	mov    0x8(%ebp),%eax
  800624:	89 10                	mov    %edx,(%eax)
  800626:	8b 45 08             	mov    0x8(%ebp),%eax
  800629:	8b 00                	mov    (%eax),%eax
  80062b:	83 e8 04             	sub    $0x4,%eax
  80062e:	8b 00                	mov    (%eax),%eax
  800630:	ba 00 00 00 00       	mov    $0x0,%edx
  800635:	eb 1c                	jmp    800653 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800637:	8b 45 08             	mov    0x8(%ebp),%eax
  80063a:	8b 00                	mov    (%eax),%eax
  80063c:	8d 50 04             	lea    0x4(%eax),%edx
  80063f:	8b 45 08             	mov    0x8(%ebp),%eax
  800642:	89 10                	mov    %edx,(%eax)
  800644:	8b 45 08             	mov    0x8(%ebp),%eax
  800647:	8b 00                	mov    (%eax),%eax
  800649:	83 e8 04             	sub    $0x4,%eax
  80064c:	8b 00                	mov    (%eax),%eax
  80064e:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800653:	5d                   	pop    %ebp
  800654:	c3                   	ret    

00800655 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800655:	55                   	push   %ebp
  800656:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800658:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80065c:	7e 1c                	jle    80067a <getint+0x25>
		return va_arg(*ap, long long);
  80065e:	8b 45 08             	mov    0x8(%ebp),%eax
  800661:	8b 00                	mov    (%eax),%eax
  800663:	8d 50 08             	lea    0x8(%eax),%edx
  800666:	8b 45 08             	mov    0x8(%ebp),%eax
  800669:	89 10                	mov    %edx,(%eax)
  80066b:	8b 45 08             	mov    0x8(%ebp),%eax
  80066e:	8b 00                	mov    (%eax),%eax
  800670:	83 e8 08             	sub    $0x8,%eax
  800673:	8b 50 04             	mov    0x4(%eax),%edx
  800676:	8b 00                	mov    (%eax),%eax
  800678:	eb 38                	jmp    8006b2 <getint+0x5d>
	else if (lflag)
  80067a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80067e:	74 1a                	je     80069a <getint+0x45>
		return va_arg(*ap, long);
  800680:	8b 45 08             	mov    0x8(%ebp),%eax
  800683:	8b 00                	mov    (%eax),%eax
  800685:	8d 50 04             	lea    0x4(%eax),%edx
  800688:	8b 45 08             	mov    0x8(%ebp),%eax
  80068b:	89 10                	mov    %edx,(%eax)
  80068d:	8b 45 08             	mov    0x8(%ebp),%eax
  800690:	8b 00                	mov    (%eax),%eax
  800692:	83 e8 04             	sub    $0x4,%eax
  800695:	8b 00                	mov    (%eax),%eax
  800697:	99                   	cltd   
  800698:	eb 18                	jmp    8006b2 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80069a:	8b 45 08             	mov    0x8(%ebp),%eax
  80069d:	8b 00                	mov    (%eax),%eax
  80069f:	8d 50 04             	lea    0x4(%eax),%edx
  8006a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a5:	89 10                	mov    %edx,(%eax)
  8006a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8006aa:	8b 00                	mov    (%eax),%eax
  8006ac:	83 e8 04             	sub    $0x4,%eax
  8006af:	8b 00                	mov    (%eax),%eax
  8006b1:	99                   	cltd   
}
  8006b2:	5d                   	pop    %ebp
  8006b3:	c3                   	ret    

008006b4 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8006b4:	55                   	push   %ebp
  8006b5:	89 e5                	mov    %esp,%ebp
  8006b7:	56                   	push   %esi
  8006b8:	53                   	push   %ebx
  8006b9:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006bc:	eb 17                	jmp    8006d5 <vprintfmt+0x21>
			if (ch == '\0')
  8006be:	85 db                	test   %ebx,%ebx
  8006c0:	0f 84 c1 03 00 00    	je     800a87 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8006c6:	83 ec 08             	sub    $0x8,%esp
  8006c9:	ff 75 0c             	pushl  0xc(%ebp)
  8006cc:	53                   	push   %ebx
  8006cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8006d0:	ff d0                	call   *%eax
  8006d2:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8006d8:	8d 50 01             	lea    0x1(%eax),%edx
  8006db:	89 55 10             	mov    %edx,0x10(%ebp)
  8006de:	8a 00                	mov    (%eax),%al
  8006e0:	0f b6 d8             	movzbl %al,%ebx
  8006e3:	83 fb 25             	cmp    $0x25,%ebx
  8006e6:	75 d6                	jne    8006be <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8006e8:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8006ec:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8006f3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8006fa:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800701:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800708:	8b 45 10             	mov    0x10(%ebp),%eax
  80070b:	8d 50 01             	lea    0x1(%eax),%edx
  80070e:	89 55 10             	mov    %edx,0x10(%ebp)
  800711:	8a 00                	mov    (%eax),%al
  800713:	0f b6 d8             	movzbl %al,%ebx
  800716:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800719:	83 f8 5b             	cmp    $0x5b,%eax
  80071c:	0f 87 3d 03 00 00    	ja     800a5f <vprintfmt+0x3ab>
  800722:	8b 04 85 38 35 80 00 	mov    0x803538(,%eax,4),%eax
  800729:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80072b:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80072f:	eb d7                	jmp    800708 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800731:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800735:	eb d1                	jmp    800708 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800737:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80073e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800741:	89 d0                	mov    %edx,%eax
  800743:	c1 e0 02             	shl    $0x2,%eax
  800746:	01 d0                	add    %edx,%eax
  800748:	01 c0                	add    %eax,%eax
  80074a:	01 d8                	add    %ebx,%eax
  80074c:	83 e8 30             	sub    $0x30,%eax
  80074f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800752:	8b 45 10             	mov    0x10(%ebp),%eax
  800755:	8a 00                	mov    (%eax),%al
  800757:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80075a:	83 fb 2f             	cmp    $0x2f,%ebx
  80075d:	7e 3e                	jle    80079d <vprintfmt+0xe9>
  80075f:	83 fb 39             	cmp    $0x39,%ebx
  800762:	7f 39                	jg     80079d <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800764:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800767:	eb d5                	jmp    80073e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800769:	8b 45 14             	mov    0x14(%ebp),%eax
  80076c:	83 c0 04             	add    $0x4,%eax
  80076f:	89 45 14             	mov    %eax,0x14(%ebp)
  800772:	8b 45 14             	mov    0x14(%ebp),%eax
  800775:	83 e8 04             	sub    $0x4,%eax
  800778:	8b 00                	mov    (%eax),%eax
  80077a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80077d:	eb 1f                	jmp    80079e <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80077f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800783:	79 83                	jns    800708 <vprintfmt+0x54>
				width = 0;
  800785:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80078c:	e9 77 ff ff ff       	jmp    800708 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800791:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800798:	e9 6b ff ff ff       	jmp    800708 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80079d:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80079e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007a2:	0f 89 60 ff ff ff    	jns    800708 <vprintfmt+0x54>
				width = precision, precision = -1;
  8007a8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007ab:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8007ae:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8007b5:	e9 4e ff ff ff       	jmp    800708 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8007ba:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8007bd:	e9 46 ff ff ff       	jmp    800708 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8007c2:	8b 45 14             	mov    0x14(%ebp),%eax
  8007c5:	83 c0 04             	add    $0x4,%eax
  8007c8:	89 45 14             	mov    %eax,0x14(%ebp)
  8007cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8007ce:	83 e8 04             	sub    $0x4,%eax
  8007d1:	8b 00                	mov    (%eax),%eax
  8007d3:	83 ec 08             	sub    $0x8,%esp
  8007d6:	ff 75 0c             	pushl  0xc(%ebp)
  8007d9:	50                   	push   %eax
  8007da:	8b 45 08             	mov    0x8(%ebp),%eax
  8007dd:	ff d0                	call   *%eax
  8007df:	83 c4 10             	add    $0x10,%esp
			break;
  8007e2:	e9 9b 02 00 00       	jmp    800a82 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8007e7:	8b 45 14             	mov    0x14(%ebp),%eax
  8007ea:	83 c0 04             	add    $0x4,%eax
  8007ed:	89 45 14             	mov    %eax,0x14(%ebp)
  8007f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8007f3:	83 e8 04             	sub    $0x4,%eax
  8007f6:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8007f8:	85 db                	test   %ebx,%ebx
  8007fa:	79 02                	jns    8007fe <vprintfmt+0x14a>
				err = -err;
  8007fc:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8007fe:	83 fb 64             	cmp    $0x64,%ebx
  800801:	7f 0b                	jg     80080e <vprintfmt+0x15a>
  800803:	8b 34 9d 80 33 80 00 	mov    0x803380(,%ebx,4),%esi
  80080a:	85 f6                	test   %esi,%esi
  80080c:	75 19                	jne    800827 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80080e:	53                   	push   %ebx
  80080f:	68 25 35 80 00       	push   $0x803525
  800814:	ff 75 0c             	pushl  0xc(%ebp)
  800817:	ff 75 08             	pushl  0x8(%ebp)
  80081a:	e8 70 02 00 00       	call   800a8f <printfmt>
  80081f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800822:	e9 5b 02 00 00       	jmp    800a82 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800827:	56                   	push   %esi
  800828:	68 2e 35 80 00       	push   $0x80352e
  80082d:	ff 75 0c             	pushl  0xc(%ebp)
  800830:	ff 75 08             	pushl  0x8(%ebp)
  800833:	e8 57 02 00 00       	call   800a8f <printfmt>
  800838:	83 c4 10             	add    $0x10,%esp
			break;
  80083b:	e9 42 02 00 00       	jmp    800a82 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800840:	8b 45 14             	mov    0x14(%ebp),%eax
  800843:	83 c0 04             	add    $0x4,%eax
  800846:	89 45 14             	mov    %eax,0x14(%ebp)
  800849:	8b 45 14             	mov    0x14(%ebp),%eax
  80084c:	83 e8 04             	sub    $0x4,%eax
  80084f:	8b 30                	mov    (%eax),%esi
  800851:	85 f6                	test   %esi,%esi
  800853:	75 05                	jne    80085a <vprintfmt+0x1a6>
				p = "(null)";
  800855:	be 31 35 80 00       	mov    $0x803531,%esi
			if (width > 0 && padc != '-')
  80085a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80085e:	7e 6d                	jle    8008cd <vprintfmt+0x219>
  800860:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800864:	74 67                	je     8008cd <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800866:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800869:	83 ec 08             	sub    $0x8,%esp
  80086c:	50                   	push   %eax
  80086d:	56                   	push   %esi
  80086e:	e8 1e 03 00 00       	call   800b91 <strnlen>
  800873:	83 c4 10             	add    $0x10,%esp
  800876:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800879:	eb 16                	jmp    800891 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80087b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80087f:	83 ec 08             	sub    $0x8,%esp
  800882:	ff 75 0c             	pushl  0xc(%ebp)
  800885:	50                   	push   %eax
  800886:	8b 45 08             	mov    0x8(%ebp),%eax
  800889:	ff d0                	call   *%eax
  80088b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80088e:	ff 4d e4             	decl   -0x1c(%ebp)
  800891:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800895:	7f e4                	jg     80087b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800897:	eb 34                	jmp    8008cd <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800899:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80089d:	74 1c                	je     8008bb <vprintfmt+0x207>
  80089f:	83 fb 1f             	cmp    $0x1f,%ebx
  8008a2:	7e 05                	jle    8008a9 <vprintfmt+0x1f5>
  8008a4:	83 fb 7e             	cmp    $0x7e,%ebx
  8008a7:	7e 12                	jle    8008bb <vprintfmt+0x207>
					putch('?', putdat);
  8008a9:	83 ec 08             	sub    $0x8,%esp
  8008ac:	ff 75 0c             	pushl  0xc(%ebp)
  8008af:	6a 3f                	push   $0x3f
  8008b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b4:	ff d0                	call   *%eax
  8008b6:	83 c4 10             	add    $0x10,%esp
  8008b9:	eb 0f                	jmp    8008ca <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8008bb:	83 ec 08             	sub    $0x8,%esp
  8008be:	ff 75 0c             	pushl  0xc(%ebp)
  8008c1:	53                   	push   %ebx
  8008c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c5:	ff d0                	call   *%eax
  8008c7:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8008ca:	ff 4d e4             	decl   -0x1c(%ebp)
  8008cd:	89 f0                	mov    %esi,%eax
  8008cf:	8d 70 01             	lea    0x1(%eax),%esi
  8008d2:	8a 00                	mov    (%eax),%al
  8008d4:	0f be d8             	movsbl %al,%ebx
  8008d7:	85 db                	test   %ebx,%ebx
  8008d9:	74 24                	je     8008ff <vprintfmt+0x24b>
  8008db:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8008df:	78 b8                	js     800899 <vprintfmt+0x1e5>
  8008e1:	ff 4d e0             	decl   -0x20(%ebp)
  8008e4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8008e8:	79 af                	jns    800899 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008ea:	eb 13                	jmp    8008ff <vprintfmt+0x24b>
				putch(' ', putdat);
  8008ec:	83 ec 08             	sub    $0x8,%esp
  8008ef:	ff 75 0c             	pushl  0xc(%ebp)
  8008f2:	6a 20                	push   $0x20
  8008f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f7:	ff d0                	call   *%eax
  8008f9:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008fc:	ff 4d e4             	decl   -0x1c(%ebp)
  8008ff:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800903:	7f e7                	jg     8008ec <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800905:	e9 78 01 00 00       	jmp    800a82 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80090a:	83 ec 08             	sub    $0x8,%esp
  80090d:	ff 75 e8             	pushl  -0x18(%ebp)
  800910:	8d 45 14             	lea    0x14(%ebp),%eax
  800913:	50                   	push   %eax
  800914:	e8 3c fd ff ff       	call   800655 <getint>
  800919:	83 c4 10             	add    $0x10,%esp
  80091c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80091f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800922:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800925:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800928:	85 d2                	test   %edx,%edx
  80092a:	79 23                	jns    80094f <vprintfmt+0x29b>
				putch('-', putdat);
  80092c:	83 ec 08             	sub    $0x8,%esp
  80092f:	ff 75 0c             	pushl  0xc(%ebp)
  800932:	6a 2d                	push   $0x2d
  800934:	8b 45 08             	mov    0x8(%ebp),%eax
  800937:	ff d0                	call   *%eax
  800939:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80093c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80093f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800942:	f7 d8                	neg    %eax
  800944:	83 d2 00             	adc    $0x0,%edx
  800947:	f7 da                	neg    %edx
  800949:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80094c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80094f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800956:	e9 bc 00 00 00       	jmp    800a17 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80095b:	83 ec 08             	sub    $0x8,%esp
  80095e:	ff 75 e8             	pushl  -0x18(%ebp)
  800961:	8d 45 14             	lea    0x14(%ebp),%eax
  800964:	50                   	push   %eax
  800965:	e8 84 fc ff ff       	call   8005ee <getuint>
  80096a:	83 c4 10             	add    $0x10,%esp
  80096d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800970:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800973:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80097a:	e9 98 00 00 00       	jmp    800a17 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80097f:	83 ec 08             	sub    $0x8,%esp
  800982:	ff 75 0c             	pushl  0xc(%ebp)
  800985:	6a 58                	push   $0x58
  800987:	8b 45 08             	mov    0x8(%ebp),%eax
  80098a:	ff d0                	call   *%eax
  80098c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80098f:	83 ec 08             	sub    $0x8,%esp
  800992:	ff 75 0c             	pushl  0xc(%ebp)
  800995:	6a 58                	push   $0x58
  800997:	8b 45 08             	mov    0x8(%ebp),%eax
  80099a:	ff d0                	call   *%eax
  80099c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80099f:	83 ec 08             	sub    $0x8,%esp
  8009a2:	ff 75 0c             	pushl  0xc(%ebp)
  8009a5:	6a 58                	push   $0x58
  8009a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009aa:	ff d0                	call   *%eax
  8009ac:	83 c4 10             	add    $0x10,%esp
			break;
  8009af:	e9 ce 00 00 00       	jmp    800a82 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8009b4:	83 ec 08             	sub    $0x8,%esp
  8009b7:	ff 75 0c             	pushl  0xc(%ebp)
  8009ba:	6a 30                	push   $0x30
  8009bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8009bf:	ff d0                	call   *%eax
  8009c1:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8009c4:	83 ec 08             	sub    $0x8,%esp
  8009c7:	ff 75 0c             	pushl  0xc(%ebp)
  8009ca:	6a 78                	push   $0x78
  8009cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cf:	ff d0                	call   *%eax
  8009d1:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8009d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d7:	83 c0 04             	add    $0x4,%eax
  8009da:	89 45 14             	mov    %eax,0x14(%ebp)
  8009dd:	8b 45 14             	mov    0x14(%ebp),%eax
  8009e0:	83 e8 04             	sub    $0x4,%eax
  8009e3:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8009e5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009e8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8009ef:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8009f6:	eb 1f                	jmp    800a17 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8009f8:	83 ec 08             	sub    $0x8,%esp
  8009fb:	ff 75 e8             	pushl  -0x18(%ebp)
  8009fe:	8d 45 14             	lea    0x14(%ebp),%eax
  800a01:	50                   	push   %eax
  800a02:	e8 e7 fb ff ff       	call   8005ee <getuint>
  800a07:	83 c4 10             	add    $0x10,%esp
  800a0a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a0d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800a10:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800a17:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800a1b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a1e:	83 ec 04             	sub    $0x4,%esp
  800a21:	52                   	push   %edx
  800a22:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a25:	50                   	push   %eax
  800a26:	ff 75 f4             	pushl  -0xc(%ebp)
  800a29:	ff 75 f0             	pushl  -0x10(%ebp)
  800a2c:	ff 75 0c             	pushl  0xc(%ebp)
  800a2f:	ff 75 08             	pushl  0x8(%ebp)
  800a32:	e8 00 fb ff ff       	call   800537 <printnum>
  800a37:	83 c4 20             	add    $0x20,%esp
			break;
  800a3a:	eb 46                	jmp    800a82 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800a3c:	83 ec 08             	sub    $0x8,%esp
  800a3f:	ff 75 0c             	pushl  0xc(%ebp)
  800a42:	53                   	push   %ebx
  800a43:	8b 45 08             	mov    0x8(%ebp),%eax
  800a46:	ff d0                	call   *%eax
  800a48:	83 c4 10             	add    $0x10,%esp
			break;
  800a4b:	eb 35                	jmp    800a82 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800a4d:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800a54:	eb 2c                	jmp    800a82 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a56:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800a5d:	eb 23                	jmp    800a82 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a5f:	83 ec 08             	sub    $0x8,%esp
  800a62:	ff 75 0c             	pushl  0xc(%ebp)
  800a65:	6a 25                	push   $0x25
  800a67:	8b 45 08             	mov    0x8(%ebp),%eax
  800a6a:	ff d0                	call   *%eax
  800a6c:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a6f:	ff 4d 10             	decl   0x10(%ebp)
  800a72:	eb 03                	jmp    800a77 <vprintfmt+0x3c3>
  800a74:	ff 4d 10             	decl   0x10(%ebp)
  800a77:	8b 45 10             	mov    0x10(%ebp),%eax
  800a7a:	48                   	dec    %eax
  800a7b:	8a 00                	mov    (%eax),%al
  800a7d:	3c 25                	cmp    $0x25,%al
  800a7f:	75 f3                	jne    800a74 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a81:	90                   	nop
		}
	}
  800a82:	e9 35 fc ff ff       	jmp    8006bc <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a87:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a88:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a8b:	5b                   	pop    %ebx
  800a8c:	5e                   	pop    %esi
  800a8d:	5d                   	pop    %ebp
  800a8e:	c3                   	ret    

00800a8f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a8f:	55                   	push   %ebp
  800a90:	89 e5                	mov    %esp,%ebp
  800a92:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a95:	8d 45 10             	lea    0x10(%ebp),%eax
  800a98:	83 c0 04             	add    $0x4,%eax
  800a9b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a9e:	8b 45 10             	mov    0x10(%ebp),%eax
  800aa1:	ff 75 f4             	pushl  -0xc(%ebp)
  800aa4:	50                   	push   %eax
  800aa5:	ff 75 0c             	pushl  0xc(%ebp)
  800aa8:	ff 75 08             	pushl  0x8(%ebp)
  800aab:	e8 04 fc ff ff       	call   8006b4 <vprintfmt>
  800ab0:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800ab3:	90                   	nop
  800ab4:	c9                   	leave  
  800ab5:	c3                   	ret    

00800ab6 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800ab6:	55                   	push   %ebp
  800ab7:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800ab9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800abc:	8b 40 08             	mov    0x8(%eax),%eax
  800abf:	8d 50 01             	lea    0x1(%eax),%edx
  800ac2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ac5:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800ac8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800acb:	8b 10                	mov    (%eax),%edx
  800acd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ad0:	8b 40 04             	mov    0x4(%eax),%eax
  800ad3:	39 c2                	cmp    %eax,%edx
  800ad5:	73 12                	jae    800ae9 <sprintputch+0x33>
		*b->buf++ = ch;
  800ad7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ada:	8b 00                	mov    (%eax),%eax
  800adc:	8d 48 01             	lea    0x1(%eax),%ecx
  800adf:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ae2:	89 0a                	mov    %ecx,(%edx)
  800ae4:	8b 55 08             	mov    0x8(%ebp),%edx
  800ae7:	88 10                	mov    %dl,(%eax)
}
  800ae9:	90                   	nop
  800aea:	5d                   	pop    %ebp
  800aeb:	c3                   	ret    

00800aec <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800aec:	55                   	push   %ebp
  800aed:	89 e5                	mov    %esp,%ebp
  800aef:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800af2:	8b 45 08             	mov    0x8(%ebp),%eax
  800af5:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800af8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800afb:	8d 50 ff             	lea    -0x1(%eax),%edx
  800afe:	8b 45 08             	mov    0x8(%ebp),%eax
  800b01:	01 d0                	add    %edx,%eax
  800b03:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b06:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800b0d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b11:	74 06                	je     800b19 <vsnprintf+0x2d>
  800b13:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b17:	7f 07                	jg     800b20 <vsnprintf+0x34>
		return -E_INVAL;
  800b19:	b8 03 00 00 00       	mov    $0x3,%eax
  800b1e:	eb 20                	jmp    800b40 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800b20:	ff 75 14             	pushl  0x14(%ebp)
  800b23:	ff 75 10             	pushl  0x10(%ebp)
  800b26:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800b29:	50                   	push   %eax
  800b2a:	68 b6 0a 80 00       	push   $0x800ab6
  800b2f:	e8 80 fb ff ff       	call   8006b4 <vprintfmt>
  800b34:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800b37:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b3a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800b3d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800b40:	c9                   	leave  
  800b41:	c3                   	ret    

00800b42 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800b42:	55                   	push   %ebp
  800b43:	89 e5                	mov    %esp,%ebp
  800b45:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800b48:	8d 45 10             	lea    0x10(%ebp),%eax
  800b4b:	83 c0 04             	add    $0x4,%eax
  800b4e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800b51:	8b 45 10             	mov    0x10(%ebp),%eax
  800b54:	ff 75 f4             	pushl  -0xc(%ebp)
  800b57:	50                   	push   %eax
  800b58:	ff 75 0c             	pushl  0xc(%ebp)
  800b5b:	ff 75 08             	pushl  0x8(%ebp)
  800b5e:	e8 89 ff ff ff       	call   800aec <vsnprintf>
  800b63:	83 c4 10             	add    $0x10,%esp
  800b66:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800b69:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b6c:	c9                   	leave  
  800b6d:	c3                   	ret    

00800b6e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800b6e:	55                   	push   %ebp
  800b6f:	89 e5                	mov    %esp,%ebp
  800b71:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800b74:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b7b:	eb 06                	jmp    800b83 <strlen+0x15>
		n++;
  800b7d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800b80:	ff 45 08             	incl   0x8(%ebp)
  800b83:	8b 45 08             	mov    0x8(%ebp),%eax
  800b86:	8a 00                	mov    (%eax),%al
  800b88:	84 c0                	test   %al,%al
  800b8a:	75 f1                	jne    800b7d <strlen+0xf>
		n++;
	return n;
  800b8c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b8f:	c9                   	leave  
  800b90:	c3                   	ret    

00800b91 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b91:	55                   	push   %ebp
  800b92:	89 e5                	mov    %esp,%ebp
  800b94:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b97:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b9e:	eb 09                	jmp    800ba9 <strnlen+0x18>
		n++;
  800ba0:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ba3:	ff 45 08             	incl   0x8(%ebp)
  800ba6:	ff 4d 0c             	decl   0xc(%ebp)
  800ba9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800bad:	74 09                	je     800bb8 <strnlen+0x27>
  800baf:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb2:	8a 00                	mov    (%eax),%al
  800bb4:	84 c0                	test   %al,%al
  800bb6:	75 e8                	jne    800ba0 <strnlen+0xf>
		n++;
	return n;
  800bb8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800bbb:	c9                   	leave  
  800bbc:	c3                   	ret    

00800bbd <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800bbd:	55                   	push   %ebp
  800bbe:	89 e5                	mov    %esp,%ebp
  800bc0:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800bc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800bc9:	90                   	nop
  800bca:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcd:	8d 50 01             	lea    0x1(%eax),%edx
  800bd0:	89 55 08             	mov    %edx,0x8(%ebp)
  800bd3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bd6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800bd9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800bdc:	8a 12                	mov    (%edx),%dl
  800bde:	88 10                	mov    %dl,(%eax)
  800be0:	8a 00                	mov    (%eax),%al
  800be2:	84 c0                	test   %al,%al
  800be4:	75 e4                	jne    800bca <strcpy+0xd>
		/* do nothing */;
	return ret;
  800be6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800be9:	c9                   	leave  
  800bea:	c3                   	ret    

00800beb <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800beb:	55                   	push   %ebp
  800bec:	89 e5                	mov    %esp,%ebp
  800bee:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800bf1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800bf7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800bfe:	eb 1f                	jmp    800c1f <strncpy+0x34>
		*dst++ = *src;
  800c00:	8b 45 08             	mov    0x8(%ebp),%eax
  800c03:	8d 50 01             	lea    0x1(%eax),%edx
  800c06:	89 55 08             	mov    %edx,0x8(%ebp)
  800c09:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c0c:	8a 12                	mov    (%edx),%dl
  800c0e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800c10:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c13:	8a 00                	mov    (%eax),%al
  800c15:	84 c0                	test   %al,%al
  800c17:	74 03                	je     800c1c <strncpy+0x31>
			src++;
  800c19:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800c1c:	ff 45 fc             	incl   -0x4(%ebp)
  800c1f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c22:	3b 45 10             	cmp    0x10(%ebp),%eax
  800c25:	72 d9                	jb     800c00 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800c27:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800c2a:	c9                   	leave  
  800c2b:	c3                   	ret    

00800c2c <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800c2c:	55                   	push   %ebp
  800c2d:	89 e5                	mov    %esp,%ebp
  800c2f:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800c32:	8b 45 08             	mov    0x8(%ebp),%eax
  800c35:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800c38:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c3c:	74 30                	je     800c6e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800c3e:	eb 16                	jmp    800c56 <strlcpy+0x2a>
			*dst++ = *src++;
  800c40:	8b 45 08             	mov    0x8(%ebp),%eax
  800c43:	8d 50 01             	lea    0x1(%eax),%edx
  800c46:	89 55 08             	mov    %edx,0x8(%ebp)
  800c49:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c4c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800c4f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800c52:	8a 12                	mov    (%edx),%dl
  800c54:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800c56:	ff 4d 10             	decl   0x10(%ebp)
  800c59:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c5d:	74 09                	je     800c68 <strlcpy+0x3c>
  800c5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c62:	8a 00                	mov    (%eax),%al
  800c64:	84 c0                	test   %al,%al
  800c66:	75 d8                	jne    800c40 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800c68:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800c6e:	8b 55 08             	mov    0x8(%ebp),%edx
  800c71:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c74:	29 c2                	sub    %eax,%edx
  800c76:	89 d0                	mov    %edx,%eax
}
  800c78:	c9                   	leave  
  800c79:	c3                   	ret    

00800c7a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800c7a:	55                   	push   %ebp
  800c7b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800c7d:	eb 06                	jmp    800c85 <strcmp+0xb>
		p++, q++;
  800c7f:	ff 45 08             	incl   0x8(%ebp)
  800c82:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800c85:	8b 45 08             	mov    0x8(%ebp),%eax
  800c88:	8a 00                	mov    (%eax),%al
  800c8a:	84 c0                	test   %al,%al
  800c8c:	74 0e                	je     800c9c <strcmp+0x22>
  800c8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c91:	8a 10                	mov    (%eax),%dl
  800c93:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c96:	8a 00                	mov    (%eax),%al
  800c98:	38 c2                	cmp    %al,%dl
  800c9a:	74 e3                	je     800c7f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9f:	8a 00                	mov    (%eax),%al
  800ca1:	0f b6 d0             	movzbl %al,%edx
  800ca4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca7:	8a 00                	mov    (%eax),%al
  800ca9:	0f b6 c0             	movzbl %al,%eax
  800cac:	29 c2                	sub    %eax,%edx
  800cae:	89 d0                	mov    %edx,%eax
}
  800cb0:	5d                   	pop    %ebp
  800cb1:	c3                   	ret    

00800cb2 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800cb2:	55                   	push   %ebp
  800cb3:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800cb5:	eb 09                	jmp    800cc0 <strncmp+0xe>
		n--, p++, q++;
  800cb7:	ff 4d 10             	decl   0x10(%ebp)
  800cba:	ff 45 08             	incl   0x8(%ebp)
  800cbd:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800cc0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cc4:	74 17                	je     800cdd <strncmp+0x2b>
  800cc6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc9:	8a 00                	mov    (%eax),%al
  800ccb:	84 c0                	test   %al,%al
  800ccd:	74 0e                	je     800cdd <strncmp+0x2b>
  800ccf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd2:	8a 10                	mov    (%eax),%dl
  800cd4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd7:	8a 00                	mov    (%eax),%al
  800cd9:	38 c2                	cmp    %al,%dl
  800cdb:	74 da                	je     800cb7 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800cdd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ce1:	75 07                	jne    800cea <strncmp+0x38>
		return 0;
  800ce3:	b8 00 00 00 00       	mov    $0x0,%eax
  800ce8:	eb 14                	jmp    800cfe <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800cea:	8b 45 08             	mov    0x8(%ebp),%eax
  800ced:	8a 00                	mov    (%eax),%al
  800cef:	0f b6 d0             	movzbl %al,%edx
  800cf2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf5:	8a 00                	mov    (%eax),%al
  800cf7:	0f b6 c0             	movzbl %al,%eax
  800cfa:	29 c2                	sub    %eax,%edx
  800cfc:	89 d0                	mov    %edx,%eax
}
  800cfe:	5d                   	pop    %ebp
  800cff:	c3                   	ret    

00800d00 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800d00:	55                   	push   %ebp
  800d01:	89 e5                	mov    %esp,%ebp
  800d03:	83 ec 04             	sub    $0x4,%esp
  800d06:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d09:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800d0c:	eb 12                	jmp    800d20 <strchr+0x20>
		if (*s == c)
  800d0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d11:	8a 00                	mov    (%eax),%al
  800d13:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800d16:	75 05                	jne    800d1d <strchr+0x1d>
			return (char *) s;
  800d18:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1b:	eb 11                	jmp    800d2e <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800d1d:	ff 45 08             	incl   0x8(%ebp)
  800d20:	8b 45 08             	mov    0x8(%ebp),%eax
  800d23:	8a 00                	mov    (%eax),%al
  800d25:	84 c0                	test   %al,%al
  800d27:	75 e5                	jne    800d0e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800d29:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800d2e:	c9                   	leave  
  800d2f:	c3                   	ret    

00800d30 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800d30:	55                   	push   %ebp
  800d31:	89 e5                	mov    %esp,%ebp
  800d33:	83 ec 04             	sub    $0x4,%esp
  800d36:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d39:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800d3c:	eb 0d                	jmp    800d4b <strfind+0x1b>
		if (*s == c)
  800d3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d41:	8a 00                	mov    (%eax),%al
  800d43:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800d46:	74 0e                	je     800d56 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800d48:	ff 45 08             	incl   0x8(%ebp)
  800d4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4e:	8a 00                	mov    (%eax),%al
  800d50:	84 c0                	test   %al,%al
  800d52:	75 ea                	jne    800d3e <strfind+0xe>
  800d54:	eb 01                	jmp    800d57 <strfind+0x27>
		if (*s == c)
			break;
  800d56:	90                   	nop
	return (char *) s;
  800d57:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d5a:	c9                   	leave  
  800d5b:	c3                   	ret    

00800d5c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800d5c:	55                   	push   %ebp
  800d5d:	89 e5                	mov    %esp,%ebp
  800d5f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800d62:	8b 45 08             	mov    0x8(%ebp),%eax
  800d65:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800d68:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d6c:	76 63                	jbe    800dd1 <memset+0x75>
		uint64 data_block = c;
  800d6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d71:	99                   	cltd   
  800d72:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d75:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800d78:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d7b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d7e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800d82:	c1 e0 08             	shl    $0x8,%eax
  800d85:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d88:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d8b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d8e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d91:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d95:	c1 e0 10             	shl    $0x10,%eax
  800d98:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d9b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800da1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800da4:	89 c2                	mov    %eax,%edx
  800da6:	b8 00 00 00 00       	mov    $0x0,%eax
  800dab:	09 45 f0             	or     %eax,-0x10(%ebp)
  800dae:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800db1:	eb 18                	jmp    800dcb <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800db3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800db6:	8d 41 08             	lea    0x8(%ecx),%eax
  800db9:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800dbc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dbf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dc2:	89 01                	mov    %eax,(%ecx)
  800dc4:	89 51 04             	mov    %edx,0x4(%ecx)
  800dc7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800dcb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800dcf:	77 e2                	ja     800db3 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800dd1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dd5:	74 23                	je     800dfa <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800dd7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dda:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ddd:	eb 0e                	jmp    800ded <memset+0x91>
			*p8++ = (uint8)c;
  800ddf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800de2:	8d 50 01             	lea    0x1(%eax),%edx
  800de5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800de8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800deb:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800ded:	8b 45 10             	mov    0x10(%ebp),%eax
  800df0:	8d 50 ff             	lea    -0x1(%eax),%edx
  800df3:	89 55 10             	mov    %edx,0x10(%ebp)
  800df6:	85 c0                	test   %eax,%eax
  800df8:	75 e5                	jne    800ddf <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800dfa:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800dfd:	c9                   	leave  
  800dfe:	c3                   	ret    

00800dff <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800dff:	55                   	push   %ebp
  800e00:	89 e5                	mov    %esp,%ebp
  800e02:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800e05:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e08:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800e0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800e11:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800e15:	76 24                	jbe    800e3b <memcpy+0x3c>
		while(n >= 8){
  800e17:	eb 1c                	jmp    800e35 <memcpy+0x36>
			*d64 = *s64;
  800e19:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e1c:	8b 50 04             	mov    0x4(%eax),%edx
  800e1f:	8b 00                	mov    (%eax),%eax
  800e21:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800e24:	89 01                	mov    %eax,(%ecx)
  800e26:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800e29:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800e2d:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800e31:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800e35:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800e39:	77 de                	ja     800e19 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800e3b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e3f:	74 31                	je     800e72 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800e41:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e44:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800e47:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800e4d:	eb 16                	jmp    800e65 <memcpy+0x66>
			*d8++ = *s8++;
  800e4f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e52:	8d 50 01             	lea    0x1(%eax),%edx
  800e55:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800e58:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e5b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e5e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800e61:	8a 12                	mov    (%edx),%dl
  800e63:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800e65:	8b 45 10             	mov    0x10(%ebp),%eax
  800e68:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e6b:	89 55 10             	mov    %edx,0x10(%ebp)
  800e6e:	85 c0                	test   %eax,%eax
  800e70:	75 dd                	jne    800e4f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800e72:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e75:	c9                   	leave  
  800e76:	c3                   	ret    

00800e77 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800e77:	55                   	push   %ebp
  800e78:	89 e5                	mov    %esp,%ebp
  800e7a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800e7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e80:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800e83:	8b 45 08             	mov    0x8(%ebp),%eax
  800e86:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800e89:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e8c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e8f:	73 50                	jae    800ee1 <memmove+0x6a>
  800e91:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e94:	8b 45 10             	mov    0x10(%ebp),%eax
  800e97:	01 d0                	add    %edx,%eax
  800e99:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e9c:	76 43                	jbe    800ee1 <memmove+0x6a>
		s += n;
  800e9e:	8b 45 10             	mov    0x10(%ebp),%eax
  800ea1:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800ea4:	8b 45 10             	mov    0x10(%ebp),%eax
  800ea7:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800eaa:	eb 10                	jmp    800ebc <memmove+0x45>
			*--d = *--s;
  800eac:	ff 4d f8             	decl   -0x8(%ebp)
  800eaf:	ff 4d fc             	decl   -0x4(%ebp)
  800eb2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800eb5:	8a 10                	mov    (%eax),%dl
  800eb7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800eba:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800ebc:	8b 45 10             	mov    0x10(%ebp),%eax
  800ebf:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ec2:	89 55 10             	mov    %edx,0x10(%ebp)
  800ec5:	85 c0                	test   %eax,%eax
  800ec7:	75 e3                	jne    800eac <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800ec9:	eb 23                	jmp    800eee <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800ecb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ece:	8d 50 01             	lea    0x1(%eax),%edx
  800ed1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ed4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800ed7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800eda:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800edd:	8a 12                	mov    (%edx),%dl
  800edf:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800ee1:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee4:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ee7:	89 55 10             	mov    %edx,0x10(%ebp)
  800eea:	85 c0                	test   %eax,%eax
  800eec:	75 dd                	jne    800ecb <memmove+0x54>
			*d++ = *s++;

	return dst;
  800eee:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ef1:	c9                   	leave  
  800ef2:	c3                   	ret    

00800ef3 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800ef3:	55                   	push   %ebp
  800ef4:	89 e5                	mov    %esp,%ebp
  800ef6:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800ef9:	8b 45 08             	mov    0x8(%ebp),%eax
  800efc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800eff:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f02:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800f05:	eb 2a                	jmp    800f31 <memcmp+0x3e>
		if (*s1 != *s2)
  800f07:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f0a:	8a 10                	mov    (%eax),%dl
  800f0c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f0f:	8a 00                	mov    (%eax),%al
  800f11:	38 c2                	cmp    %al,%dl
  800f13:	74 16                	je     800f2b <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800f15:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f18:	8a 00                	mov    (%eax),%al
  800f1a:	0f b6 d0             	movzbl %al,%edx
  800f1d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f20:	8a 00                	mov    (%eax),%al
  800f22:	0f b6 c0             	movzbl %al,%eax
  800f25:	29 c2                	sub    %eax,%edx
  800f27:	89 d0                	mov    %edx,%eax
  800f29:	eb 18                	jmp    800f43 <memcmp+0x50>
		s1++, s2++;
  800f2b:	ff 45 fc             	incl   -0x4(%ebp)
  800f2e:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800f31:	8b 45 10             	mov    0x10(%ebp),%eax
  800f34:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f37:	89 55 10             	mov    %edx,0x10(%ebp)
  800f3a:	85 c0                	test   %eax,%eax
  800f3c:	75 c9                	jne    800f07 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800f3e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f43:	c9                   	leave  
  800f44:	c3                   	ret    

00800f45 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800f45:	55                   	push   %ebp
  800f46:	89 e5                	mov    %esp,%ebp
  800f48:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800f4b:	8b 55 08             	mov    0x8(%ebp),%edx
  800f4e:	8b 45 10             	mov    0x10(%ebp),%eax
  800f51:	01 d0                	add    %edx,%eax
  800f53:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800f56:	eb 15                	jmp    800f6d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800f58:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5b:	8a 00                	mov    (%eax),%al
  800f5d:	0f b6 d0             	movzbl %al,%edx
  800f60:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f63:	0f b6 c0             	movzbl %al,%eax
  800f66:	39 c2                	cmp    %eax,%edx
  800f68:	74 0d                	je     800f77 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800f6a:	ff 45 08             	incl   0x8(%ebp)
  800f6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f70:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800f73:	72 e3                	jb     800f58 <memfind+0x13>
  800f75:	eb 01                	jmp    800f78 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800f77:	90                   	nop
	return (void *) s;
  800f78:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f7b:	c9                   	leave  
  800f7c:	c3                   	ret    

00800f7d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800f7d:	55                   	push   %ebp
  800f7e:	89 e5                	mov    %esp,%ebp
  800f80:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800f83:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800f8a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f91:	eb 03                	jmp    800f96 <strtol+0x19>
		s++;
  800f93:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f96:	8b 45 08             	mov    0x8(%ebp),%eax
  800f99:	8a 00                	mov    (%eax),%al
  800f9b:	3c 20                	cmp    $0x20,%al
  800f9d:	74 f4                	je     800f93 <strtol+0x16>
  800f9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa2:	8a 00                	mov    (%eax),%al
  800fa4:	3c 09                	cmp    $0x9,%al
  800fa6:	74 eb                	je     800f93 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fab:	8a 00                	mov    (%eax),%al
  800fad:	3c 2b                	cmp    $0x2b,%al
  800faf:	75 05                	jne    800fb6 <strtol+0x39>
		s++;
  800fb1:	ff 45 08             	incl   0x8(%ebp)
  800fb4:	eb 13                	jmp    800fc9 <strtol+0x4c>
	else if (*s == '-')
  800fb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb9:	8a 00                	mov    (%eax),%al
  800fbb:	3c 2d                	cmp    $0x2d,%al
  800fbd:	75 0a                	jne    800fc9 <strtol+0x4c>
		s++, neg = 1;
  800fbf:	ff 45 08             	incl   0x8(%ebp)
  800fc2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800fc9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fcd:	74 06                	je     800fd5 <strtol+0x58>
  800fcf:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800fd3:	75 20                	jne    800ff5 <strtol+0x78>
  800fd5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd8:	8a 00                	mov    (%eax),%al
  800fda:	3c 30                	cmp    $0x30,%al
  800fdc:	75 17                	jne    800ff5 <strtol+0x78>
  800fde:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe1:	40                   	inc    %eax
  800fe2:	8a 00                	mov    (%eax),%al
  800fe4:	3c 78                	cmp    $0x78,%al
  800fe6:	75 0d                	jne    800ff5 <strtol+0x78>
		s += 2, base = 16;
  800fe8:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800fec:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800ff3:	eb 28                	jmp    80101d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800ff5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ff9:	75 15                	jne    801010 <strtol+0x93>
  800ffb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffe:	8a 00                	mov    (%eax),%al
  801000:	3c 30                	cmp    $0x30,%al
  801002:	75 0c                	jne    801010 <strtol+0x93>
		s++, base = 8;
  801004:	ff 45 08             	incl   0x8(%ebp)
  801007:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80100e:	eb 0d                	jmp    80101d <strtol+0xa0>
	else if (base == 0)
  801010:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801014:	75 07                	jne    80101d <strtol+0xa0>
		base = 10;
  801016:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80101d:	8b 45 08             	mov    0x8(%ebp),%eax
  801020:	8a 00                	mov    (%eax),%al
  801022:	3c 2f                	cmp    $0x2f,%al
  801024:	7e 19                	jle    80103f <strtol+0xc2>
  801026:	8b 45 08             	mov    0x8(%ebp),%eax
  801029:	8a 00                	mov    (%eax),%al
  80102b:	3c 39                	cmp    $0x39,%al
  80102d:	7f 10                	jg     80103f <strtol+0xc2>
			dig = *s - '0';
  80102f:	8b 45 08             	mov    0x8(%ebp),%eax
  801032:	8a 00                	mov    (%eax),%al
  801034:	0f be c0             	movsbl %al,%eax
  801037:	83 e8 30             	sub    $0x30,%eax
  80103a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80103d:	eb 42                	jmp    801081 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80103f:	8b 45 08             	mov    0x8(%ebp),%eax
  801042:	8a 00                	mov    (%eax),%al
  801044:	3c 60                	cmp    $0x60,%al
  801046:	7e 19                	jle    801061 <strtol+0xe4>
  801048:	8b 45 08             	mov    0x8(%ebp),%eax
  80104b:	8a 00                	mov    (%eax),%al
  80104d:	3c 7a                	cmp    $0x7a,%al
  80104f:	7f 10                	jg     801061 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801051:	8b 45 08             	mov    0x8(%ebp),%eax
  801054:	8a 00                	mov    (%eax),%al
  801056:	0f be c0             	movsbl %al,%eax
  801059:	83 e8 57             	sub    $0x57,%eax
  80105c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80105f:	eb 20                	jmp    801081 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801061:	8b 45 08             	mov    0x8(%ebp),%eax
  801064:	8a 00                	mov    (%eax),%al
  801066:	3c 40                	cmp    $0x40,%al
  801068:	7e 39                	jle    8010a3 <strtol+0x126>
  80106a:	8b 45 08             	mov    0x8(%ebp),%eax
  80106d:	8a 00                	mov    (%eax),%al
  80106f:	3c 5a                	cmp    $0x5a,%al
  801071:	7f 30                	jg     8010a3 <strtol+0x126>
			dig = *s - 'A' + 10;
  801073:	8b 45 08             	mov    0x8(%ebp),%eax
  801076:	8a 00                	mov    (%eax),%al
  801078:	0f be c0             	movsbl %al,%eax
  80107b:	83 e8 37             	sub    $0x37,%eax
  80107e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801081:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801084:	3b 45 10             	cmp    0x10(%ebp),%eax
  801087:	7d 19                	jge    8010a2 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801089:	ff 45 08             	incl   0x8(%ebp)
  80108c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80108f:	0f af 45 10          	imul   0x10(%ebp),%eax
  801093:	89 c2                	mov    %eax,%edx
  801095:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801098:	01 d0                	add    %edx,%eax
  80109a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80109d:	e9 7b ff ff ff       	jmp    80101d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8010a2:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8010a3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8010a7:	74 08                	je     8010b1 <strtol+0x134>
		*endptr = (char *) s;
  8010a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ac:	8b 55 08             	mov    0x8(%ebp),%edx
  8010af:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8010b1:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010b5:	74 07                	je     8010be <strtol+0x141>
  8010b7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ba:	f7 d8                	neg    %eax
  8010bc:	eb 03                	jmp    8010c1 <strtol+0x144>
  8010be:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8010c1:	c9                   	leave  
  8010c2:	c3                   	ret    

008010c3 <ltostr>:

void
ltostr(long value, char *str)
{
  8010c3:	55                   	push   %ebp
  8010c4:	89 e5                	mov    %esp,%ebp
  8010c6:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8010c9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8010d0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8010d7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010db:	79 13                	jns    8010f0 <ltostr+0x2d>
	{
		neg = 1;
  8010dd:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8010e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e7:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8010ea:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8010ed:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8010f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f3:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8010f8:	99                   	cltd   
  8010f9:	f7 f9                	idiv   %ecx
  8010fb:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8010fe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801101:	8d 50 01             	lea    0x1(%eax),%edx
  801104:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801107:	89 c2                	mov    %eax,%edx
  801109:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110c:	01 d0                	add    %edx,%eax
  80110e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801111:	83 c2 30             	add    $0x30,%edx
  801114:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801116:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801119:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80111e:	f7 e9                	imul   %ecx
  801120:	c1 fa 02             	sar    $0x2,%edx
  801123:	89 c8                	mov    %ecx,%eax
  801125:	c1 f8 1f             	sar    $0x1f,%eax
  801128:	29 c2                	sub    %eax,%edx
  80112a:	89 d0                	mov    %edx,%eax
  80112c:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80112f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801133:	75 bb                	jne    8010f0 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801135:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80113c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80113f:	48                   	dec    %eax
  801140:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801143:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801147:	74 3d                	je     801186 <ltostr+0xc3>
		start = 1 ;
  801149:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801150:	eb 34                	jmp    801186 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801152:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801155:	8b 45 0c             	mov    0xc(%ebp),%eax
  801158:	01 d0                	add    %edx,%eax
  80115a:	8a 00                	mov    (%eax),%al
  80115c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80115f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801162:	8b 45 0c             	mov    0xc(%ebp),%eax
  801165:	01 c2                	add    %eax,%edx
  801167:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80116a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80116d:	01 c8                	add    %ecx,%eax
  80116f:	8a 00                	mov    (%eax),%al
  801171:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801173:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801176:	8b 45 0c             	mov    0xc(%ebp),%eax
  801179:	01 c2                	add    %eax,%edx
  80117b:	8a 45 eb             	mov    -0x15(%ebp),%al
  80117e:	88 02                	mov    %al,(%edx)
		start++ ;
  801180:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801183:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801186:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801189:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80118c:	7c c4                	jl     801152 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80118e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801191:	8b 45 0c             	mov    0xc(%ebp),%eax
  801194:	01 d0                	add    %edx,%eax
  801196:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801199:	90                   	nop
  80119a:	c9                   	leave  
  80119b:	c3                   	ret    

0080119c <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80119c:	55                   	push   %ebp
  80119d:	89 e5                	mov    %esp,%ebp
  80119f:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8011a2:	ff 75 08             	pushl  0x8(%ebp)
  8011a5:	e8 c4 f9 ff ff       	call   800b6e <strlen>
  8011aa:	83 c4 04             	add    $0x4,%esp
  8011ad:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8011b0:	ff 75 0c             	pushl  0xc(%ebp)
  8011b3:	e8 b6 f9 ff ff       	call   800b6e <strlen>
  8011b8:	83 c4 04             	add    $0x4,%esp
  8011bb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8011be:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8011c5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8011cc:	eb 17                	jmp    8011e5 <strcconcat+0x49>
		final[s] = str1[s] ;
  8011ce:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d4:	01 c2                	add    %eax,%edx
  8011d6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8011d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dc:	01 c8                	add    %ecx,%eax
  8011de:	8a 00                	mov    (%eax),%al
  8011e0:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8011e2:	ff 45 fc             	incl   -0x4(%ebp)
  8011e5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011e8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8011eb:	7c e1                	jl     8011ce <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8011ed:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8011f4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8011fb:	eb 1f                	jmp    80121c <strcconcat+0x80>
		final[s++] = str2[i] ;
  8011fd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801200:	8d 50 01             	lea    0x1(%eax),%edx
  801203:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801206:	89 c2                	mov    %eax,%edx
  801208:	8b 45 10             	mov    0x10(%ebp),%eax
  80120b:	01 c2                	add    %eax,%edx
  80120d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801210:	8b 45 0c             	mov    0xc(%ebp),%eax
  801213:	01 c8                	add    %ecx,%eax
  801215:	8a 00                	mov    (%eax),%al
  801217:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801219:	ff 45 f8             	incl   -0x8(%ebp)
  80121c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80121f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801222:	7c d9                	jl     8011fd <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801224:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801227:	8b 45 10             	mov    0x10(%ebp),%eax
  80122a:	01 d0                	add    %edx,%eax
  80122c:	c6 00 00             	movb   $0x0,(%eax)
}
  80122f:	90                   	nop
  801230:	c9                   	leave  
  801231:	c3                   	ret    

00801232 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801232:	55                   	push   %ebp
  801233:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801235:	8b 45 14             	mov    0x14(%ebp),%eax
  801238:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80123e:	8b 45 14             	mov    0x14(%ebp),%eax
  801241:	8b 00                	mov    (%eax),%eax
  801243:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80124a:	8b 45 10             	mov    0x10(%ebp),%eax
  80124d:	01 d0                	add    %edx,%eax
  80124f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801255:	eb 0c                	jmp    801263 <strsplit+0x31>
			*string++ = 0;
  801257:	8b 45 08             	mov    0x8(%ebp),%eax
  80125a:	8d 50 01             	lea    0x1(%eax),%edx
  80125d:	89 55 08             	mov    %edx,0x8(%ebp)
  801260:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801263:	8b 45 08             	mov    0x8(%ebp),%eax
  801266:	8a 00                	mov    (%eax),%al
  801268:	84 c0                	test   %al,%al
  80126a:	74 18                	je     801284 <strsplit+0x52>
  80126c:	8b 45 08             	mov    0x8(%ebp),%eax
  80126f:	8a 00                	mov    (%eax),%al
  801271:	0f be c0             	movsbl %al,%eax
  801274:	50                   	push   %eax
  801275:	ff 75 0c             	pushl  0xc(%ebp)
  801278:	e8 83 fa ff ff       	call   800d00 <strchr>
  80127d:	83 c4 08             	add    $0x8,%esp
  801280:	85 c0                	test   %eax,%eax
  801282:	75 d3                	jne    801257 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801284:	8b 45 08             	mov    0x8(%ebp),%eax
  801287:	8a 00                	mov    (%eax),%al
  801289:	84 c0                	test   %al,%al
  80128b:	74 5a                	je     8012e7 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80128d:	8b 45 14             	mov    0x14(%ebp),%eax
  801290:	8b 00                	mov    (%eax),%eax
  801292:	83 f8 0f             	cmp    $0xf,%eax
  801295:	75 07                	jne    80129e <strsplit+0x6c>
		{
			return 0;
  801297:	b8 00 00 00 00       	mov    $0x0,%eax
  80129c:	eb 66                	jmp    801304 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80129e:	8b 45 14             	mov    0x14(%ebp),%eax
  8012a1:	8b 00                	mov    (%eax),%eax
  8012a3:	8d 48 01             	lea    0x1(%eax),%ecx
  8012a6:	8b 55 14             	mov    0x14(%ebp),%edx
  8012a9:	89 0a                	mov    %ecx,(%edx)
  8012ab:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8012b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8012b5:	01 c2                	add    %eax,%edx
  8012b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ba:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8012bc:	eb 03                	jmp    8012c1 <strsplit+0x8f>
			string++;
  8012be:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8012c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c4:	8a 00                	mov    (%eax),%al
  8012c6:	84 c0                	test   %al,%al
  8012c8:	74 8b                	je     801255 <strsplit+0x23>
  8012ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cd:	8a 00                	mov    (%eax),%al
  8012cf:	0f be c0             	movsbl %al,%eax
  8012d2:	50                   	push   %eax
  8012d3:	ff 75 0c             	pushl  0xc(%ebp)
  8012d6:	e8 25 fa ff ff       	call   800d00 <strchr>
  8012db:	83 c4 08             	add    $0x8,%esp
  8012de:	85 c0                	test   %eax,%eax
  8012e0:	74 dc                	je     8012be <strsplit+0x8c>
			string++;
	}
  8012e2:	e9 6e ff ff ff       	jmp    801255 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8012e7:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8012e8:	8b 45 14             	mov    0x14(%ebp),%eax
  8012eb:	8b 00                	mov    (%eax),%eax
  8012ed:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8012f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8012f7:	01 d0                	add    %edx,%eax
  8012f9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8012ff:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801304:	c9                   	leave  
  801305:	c3                   	ret    

00801306 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801306:	55                   	push   %ebp
  801307:	89 e5                	mov    %esp,%ebp
  801309:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80130c:	8b 45 08             	mov    0x8(%ebp),%eax
  80130f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801312:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801319:	eb 4a                	jmp    801365 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80131b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80131e:	8b 45 08             	mov    0x8(%ebp),%eax
  801321:	01 c2                	add    %eax,%edx
  801323:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801326:	8b 45 0c             	mov    0xc(%ebp),%eax
  801329:	01 c8                	add    %ecx,%eax
  80132b:	8a 00                	mov    (%eax),%al
  80132d:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80132f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801332:	8b 45 0c             	mov    0xc(%ebp),%eax
  801335:	01 d0                	add    %edx,%eax
  801337:	8a 00                	mov    (%eax),%al
  801339:	3c 40                	cmp    $0x40,%al
  80133b:	7e 25                	jle    801362 <str2lower+0x5c>
  80133d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801340:	8b 45 0c             	mov    0xc(%ebp),%eax
  801343:	01 d0                	add    %edx,%eax
  801345:	8a 00                	mov    (%eax),%al
  801347:	3c 5a                	cmp    $0x5a,%al
  801349:	7f 17                	jg     801362 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80134b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80134e:	8b 45 08             	mov    0x8(%ebp),%eax
  801351:	01 d0                	add    %edx,%eax
  801353:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801356:	8b 55 08             	mov    0x8(%ebp),%edx
  801359:	01 ca                	add    %ecx,%edx
  80135b:	8a 12                	mov    (%edx),%dl
  80135d:	83 c2 20             	add    $0x20,%edx
  801360:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801362:	ff 45 fc             	incl   -0x4(%ebp)
  801365:	ff 75 0c             	pushl  0xc(%ebp)
  801368:	e8 01 f8 ff ff       	call   800b6e <strlen>
  80136d:	83 c4 04             	add    $0x4,%esp
  801370:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801373:	7f a6                	jg     80131b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801375:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801378:	c9                   	leave  
  801379:	c3                   	ret    

0080137a <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  80137a:	55                   	push   %ebp
  80137b:	89 e5                	mov    %esp,%ebp
  80137d:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801380:	a1 10 40 80 00       	mov    0x804010,%eax
  801385:	85 c0                	test   %eax,%eax
  801387:	74 2d                	je     8013b6 <uheap_init+0x3c>
	{
		buddy_init();
  801389:	e8 3c 0d 00 00       	call   8020ca <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  80138e:	e8 e6 0b 00 00       	call   801f79 <sys_get_uheap_strategy>
  801393:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801398:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  80139f:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8013a2:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  8013a9:	00 00 80 
		__firstTimeFlag = 0;
  8013ac:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  8013b3:	00 00 00 
	}
}
  8013b6:	90                   	nop
  8013b7:	c9                   	leave  
  8013b8:	c3                   	ret    

008013b9 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8013b9:	55                   	push   %ebp
  8013ba:	89 e5                	mov    %esp,%ebp
  8013bc:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8013bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8013c5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013c8:	05 00 00 00 80       	add    $0x80000000,%eax
  8013cd:	c1 e8 0c             	shr    $0xc,%eax
  8013d0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8013d3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013d6:	c9                   	leave  
  8013d7:	c3                   	ret    

008013d8 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8013d8:	55                   	push   %ebp
  8013d9:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8013db:	8b 45 08             	mov    0x8(%ebp),%eax
  8013de:	05 00 00 08 00       	add    $0x80000,%eax
  8013e3:	c1 e0 0c             	shl    $0xc,%eax
}
  8013e6:	5d                   	pop    %ebp
  8013e7:	c3                   	ret    

008013e8 <uremgap>:

void uremgap(uint32 curgap)
{
  8013e8:	55                   	push   %ebp
  8013e9:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8013eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ee:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8013f5:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8013fa:	74 1d                	je     801419 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8013fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ff:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801406:	8b 55 08             	mov    0x8(%ebp),%edx
  801409:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  801410:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801417:	eb 0f                	jmp    801428 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801419:	8b 45 08             	mov    0x8(%ebp),%eax
  80141c:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801423:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801428:	8b 45 08             	mov    0x8(%ebp),%eax
  80142b:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801432:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801437:	74 1d                	je     801456 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801439:	8b 45 08             	mov    0x8(%ebp),%eax
  80143c:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801443:	8b 55 08             	mov    0x8(%ebp),%edx
  801446:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  80144d:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  801454:	eb 0f                	jmp    801465 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801456:	8b 45 08             	mov    0x8(%ebp),%eax
  801459:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801460:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801465:	8b 45 08             	mov    0x8(%ebp),%eax
  801468:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  80146f:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801473:	8b 45 08             	mov    0x8(%ebp),%eax
  801476:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  80147d:	00 00 00 a0 
}
  801481:	90                   	nop
  801482:	5d                   	pop    %ebp
  801483:	c3                   	ret    

00801484 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801484:	55                   	push   %ebp
  801485:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801487:	8b 45 0c             	mov    0xc(%ebp),%eax
  80148a:	8b 55 08             	mov    0x8(%ebp),%edx
  80148d:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  801494:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  80149b:	75 1a                	jne    8014b7 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  80149d:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8014a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a6:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  8014ad:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b0:	a3 08 40 80 00       	mov    %eax,0x804008
  8014b5:	eb 21                	jmp    8014d8 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8014b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ba:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  8014c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c4:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  8014cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014d1:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8014d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014db:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8014e2:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8014e7:	74 16                	je     8014ff <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8014e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ec:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8014f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014f6:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    else
        ULastGap = curgap;
}
  8014fd:	eb 08                	jmp    801507 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  8014ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801502:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801507:	90                   	nop
  801508:	5d                   	pop    %ebp
  801509:	c3                   	ret    

0080150a <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80150a:	55                   	push   %ebp
  80150b:	89 e5                	mov    %esp,%ebp
  80150d:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801510:	83 ec 0c             	sub    $0xc,%esp
  801513:	68 00 10 00 00       	push   $0x1000
  801518:	e8 6a 00 00 00       	call   801587 <malloc>
  80151d:	83 c4 10             	add    $0x10,%esp
  801520:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801523:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801527:	75 07                	jne    801530 <create_buddy_space+0x26>
  801529:	b8 00 00 00 00       	mov    $0x0,%eax
  80152e:	eb 22                	jmp    801552 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801530:	83 ec 0c             	sub    $0xc,%esp
  801533:	ff 75 f4             	pushl  -0xc(%ebp)
  801536:	e8 7e fe ff ff       	call   8013b9 <ugetindex>
  80153b:	83 c4 10             	add    $0x10,%esp
  80153e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801541:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801544:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
  80154b:	01 00 00 00 
	return va;
  80154f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801552:	c9                   	leave  
  801553:	c3                   	ret    

00801554 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801554:	55                   	push   %ebp
  801555:	89 e5                	mov    %esp,%ebp
  801557:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  80155a:	ff 75 08             	pushl  0x8(%ebp)
  80155d:	e8 57 fe ff ff       	call   8013b9 <ugetindex>
  801562:	83 c4 04             	add    $0x4,%esp
  801565:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801568:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80156b:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  801572:	00 00 00 00 
	free(va);
  801576:	83 ec 0c             	sub    $0xc,%esp
  801579:	ff 75 08             	pushl  0x8(%ebp)
  80157c:	e8 50 02 00 00       	call   8017d1 <free>
  801581:	83 c4 10             	add    $0x10,%esp
}
  801584:	90                   	nop
  801585:	c9                   	leave  
  801586:	c3                   	ret    

00801587 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801587:	55                   	push   %ebp
  801588:	89 e5                	mov    %esp,%ebp
  80158a:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80158d:	e8 e8 fd ff ff       	call   80137a <uheap_init>
	if (size == 0) return NULL ;
  801592:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801596:	75 0a                	jne    8015a2 <malloc+0x1b>
  801598:	b8 00 00 00 00       	mov    $0x0,%eax
  80159d:	e9 2d 02 00 00       	jmp    8017cf <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8015a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a5:	83 c0 0a             	add    $0xa,%eax
  8015a8:	3d 00 08 00 00       	cmp    $0x800,%eax
  8015ad:	77 13                	ja     8015c2 <malloc+0x3b>
  8015af:	83 ec 0c             	sub    $0xc,%esp
  8015b2:	ff 75 08             	pushl  0x8(%ebp)
  8015b5:	e8 ca 0b 00 00       	call   802184 <alloc_block>
  8015ba:	83 c4 10             	add    $0x10,%esp
  8015bd:	e9 0d 02 00 00       	jmp    8017cf <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  8015c2:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8015c9:	8b 55 08             	mov    0x8(%ebp),%edx
  8015cc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015cf:	01 d0                	add    %edx,%eax
  8015d1:	48                   	dec    %eax
  8015d2:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8015d5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8015d8:	ba 00 00 00 00       	mov    $0x0,%edx
  8015dd:	f7 75 ec             	divl   -0x14(%ebp)
  8015e0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8015e3:	29 d0                	sub    %edx,%eax
  8015e5:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8015e8:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8015ef:	76 0a                	jbe    8015fb <malloc+0x74>
  8015f1:	b8 00 00 00 00       	mov    $0x0,%eax
  8015f6:	e9 d4 01 00 00       	jmp    8017cf <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  8015fb:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801602:	a1 08 40 80 00       	mov    0x804008,%eax
  801607:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80160a:	eb 4b                	jmp    801657 <malloc+0xd0>
	{
		if(usz[cur] == size){
  80160c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80160f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801616:	3b 45 08             	cmp    0x8(%ebp),%eax
  801619:	75 08                	jne    801623 <malloc+0x9c>
			mx = cur;
  80161b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80161e:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801621:	eb 3d                	jmp    801660 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801623:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80162a:	74 18                	je     801644 <malloc+0xbd>
  80162c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80162f:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801636:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801639:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801640:	39 c2                	cmp    %eax,%edx
  801642:	73 06                	jae    80164a <malloc+0xc3>
  801644:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801647:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80164a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80164d:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801654:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801657:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80165e:	75 ac                	jne    80160c <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801660:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801667:	0f 84 a3 00 00 00    	je     801710 <malloc+0x189>
  80166d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801670:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801677:	3b 45 08             	cmp    0x8(%ebp),%eax
  80167a:	0f 86 90 00 00 00    	jbe    801710 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801680:	83 ec 0c             	sub    $0xc,%esp
  801683:	ff 75 f0             	pushl  -0x10(%ebp)
  801686:	e8 4d fd ff ff       	call   8013d8 <ugetaddr>
  80168b:	83 c4 10             	add    $0x10,%esp
  80168e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801691:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801694:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80169b:	2b 45 08             	sub    0x8(%ebp),%eax
  80169e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8016a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a4:	c1 e8 0c             	shr    $0xc,%eax
  8016a7:	89 c2                	mov    %eax,%edx
  8016a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016ac:	01 d0                	add    %edx,%eax
  8016ae:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8016b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016b4:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8016bb:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8016be:	83 ec 0c             	sub    $0xc,%esp
  8016c1:	ff 75 f0             	pushl  -0x10(%ebp)
  8016c4:	e8 1f fd ff ff       	call   8013e8 <uremgap>
  8016c9:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8016cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016cf:	8b 55 08             	mov    0x8(%ebp),%edx
  8016d2:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  8016d9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8016dc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8016df:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  8016e6:	83 ec 08             	sub    $0x8,%esp
  8016e9:	ff 75 dc             	pushl  -0x24(%ebp)
  8016ec:	ff 75 d8             	pushl  -0x28(%ebp)
  8016ef:	e8 90 fd ff ff       	call   801484 <uaddgap>
  8016f4:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8016f7:	83 ec 08             	sub    $0x8,%esp
  8016fa:	ff 75 08             	pushl  0x8(%ebp)
  8016fd:	ff 75 e4             	pushl  -0x1c(%ebp)
  801700:	e8 a9 09 00 00       	call   8020ae <sys_allocate_user_mem>
  801705:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801708:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80170b:	e9 bf 00 00 00       	jmp    8017cf <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801710:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801717:	74 51                	je     80176a <malloc+0x1e3>
  801719:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80171c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801723:	3b 45 08             	cmp    0x8(%ebp),%eax
  801726:	75 42                	jne    80176a <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801728:	83 ec 0c             	sub    $0xc,%esp
  80172b:	ff 75 f0             	pushl  -0x10(%ebp)
  80172e:	e8 a5 fc ff ff       	call   8013d8 <ugetaddr>
  801733:	83 c4 10             	add    $0x10,%esp
  801736:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801739:	83 ec 0c             	sub    $0xc,%esp
  80173c:	ff 75 f0             	pushl  -0x10(%ebp)
  80173f:	e8 a4 fc ff ff       	call   8013e8 <uremgap>
  801744:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801747:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80174a:	8b 55 08             	mov    0x8(%ebp),%edx
  80174d:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801754:	83 ec 08             	sub    $0x8,%esp
  801757:	ff 75 08             	pushl  0x8(%ebp)
  80175a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80175d:	e8 4c 09 00 00       	call   8020ae <sys_allocate_user_mem>
  801762:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801765:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801768:	eb 65                	jmp    8017cf <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80176a:	a1 4c 40 80 00       	mov    0x80404c,%eax
  80176f:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801774:	29 c2                	sub    %eax,%edx
  801776:	89 d0                	mov    %edx,%eax
  801778:	3b 45 08             	cmp    0x8(%ebp),%eax
  80177b:	73 07                	jae    801784 <malloc+0x1fd>
  80177d:	b8 00 00 00 00       	mov    $0x0,%eax
  801782:	eb 4b                	jmp    8017cf <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801784:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801789:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80178c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80178f:	83 ec 0c             	sub    $0xc,%esp
  801792:	50                   	push   %eax
  801793:	e8 21 fc ff ff       	call   8013b9 <ugetindex>
  801798:	83 c4 10             	add    $0x10,%esp
  80179b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80179e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8017a1:	8b 55 08             	mov    0x8(%ebp),%edx
  8017a4:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  8017ab:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8017b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b4:	01 d0                	add    %edx,%eax
  8017b6:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  8017bb:	83 ec 08             	sub    $0x8,%esp
  8017be:	ff 75 08             	pushl  0x8(%ebp)
  8017c1:	ff 75 d0             	pushl  -0x30(%ebp)
  8017c4:	e8 e5 08 00 00       	call   8020ae <sys_allocate_user_mem>
  8017c9:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8017cc:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8017cf:	c9                   	leave  
  8017d0:	c3                   	ret    

008017d1 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8017d1:	55                   	push   %ebp
  8017d2:	89 e5                	mov    %esp,%ebp
  8017d4:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8017d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017da:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8017dd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017e0:	85 c0                	test   %eax,%eax
  8017e2:	0f 89 fd 01 00 00    	jns    8019e5 <free+0x214>
  8017e8:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8017ed:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8017f0:	0f 83 ef 01 00 00    	jae    8019e5 <free+0x214>
  8017f6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8017fa:	0f 84 e5 01 00 00    	je     8019e5 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801800:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801803:	50                   	push   %eax
  801804:	e8 b0 fb ff ff       	call   8013b9 <ugetindex>
  801809:	83 c4 04             	add    $0x4,%esp
  80180c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  80180f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801812:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801819:	85 c0                	test   %eax,%eax
  80181b:	74 13                	je     801830 <free+0x5f>
		free_block(virtual_address);
  80181d:	83 ec 0c             	sub    $0xc,%esp
  801820:	ff 75 08             	pushl  0x8(%ebp)
  801823:	e8 12 0e 00 00       	call   80263a <free_block>
  801828:	83 c4 10             	add    $0x10,%esp
		return;
  80182b:	e9 b9 01 00 00       	jmp    8019e9 <free+0x218>
	}
	uint32 size = usz[index];
  801830:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801833:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80183a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80183d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801840:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801843:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80184a:	a1 08 40 80 00       	mov    0x804008,%eax
  80184f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801852:	eb 1b                	jmp    80186f <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801854:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801857:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80185a:	73 1e                	jae    80187a <free+0xa9>
  80185c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80185f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801862:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801865:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80186c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80186f:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801876:	75 dc                	jne    801854 <free+0x83>
  801878:	eb 01                	jmp    80187b <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80187a:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80187b:	83 ec 08             	sub    $0x8,%esp
  80187e:	ff 75 e0             	pushl  -0x20(%ebp)
  801881:	ff 75 f0             	pushl  -0x10(%ebp)
  801884:	e8 fb fb ff ff       	call   801484 <uaddgap>
  801889:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80188c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80188f:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801896:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801899:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80189c:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8018a3:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8018a6:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8018ad:	74 55                	je     801904 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8018af:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018b2:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018b9:	c1 e8 0c             	shr    $0xc,%eax
  8018bc:	89 c2                	mov    %eax,%edx
  8018be:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018c1:	01 d0                	add    %edx,%eax
  8018c3:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8018c6:	75 3c                	jne    801904 <free+0x133>
			usz[cur] += usz[nxt];
  8018c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018cb:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  8018d2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018d5:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018dc:	01 c2                	add    %eax,%edx
  8018de:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018e1:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  8018e8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018eb:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8018f2:	00 00 00 00 
			uremgap(nxt);
  8018f6:	83 ec 0c             	sub    $0xc,%esp
  8018f9:	ff 75 dc             	pushl  -0x24(%ebp)
  8018fc:	e8 e7 fa ff ff       	call   8013e8 <uremgap>
  801901:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801904:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80190b:	74 5b                	je     801968 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80190d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801910:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801917:	c1 e8 0c             	shr    $0xc,%eax
  80191a:	89 c2                	mov    %eax,%edx
  80191c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80191f:	01 d0                	add    %edx,%eax
  801921:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801924:	75 42                	jne    801968 <free+0x197>
			usz[prv] += usz[cur];
  801926:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801929:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801930:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801933:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80193a:	01 c2                	add    %eax,%edx
  80193c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80193f:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801946:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801949:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801950:	00 00 00 00 
			uremgap(cur);
  801954:	83 ec 0c             	sub    $0xc,%esp
  801957:	ff 75 e0             	pushl  -0x20(%ebp)
  80195a:	e8 89 fa ff ff       	call   8013e8 <uremgap>
  80195f:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801962:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801965:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801968:	83 ec 08             	sub    $0x8,%esp
  80196b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80196e:	ff 75 ec             	pushl  -0x14(%ebp)
  801971:	e8 1c 07 00 00       	call   802092 <sys_free_user_mem>
  801976:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801979:	eb 5c                	jmp    8019d7 <free+0x206>
		uint32 tmp = ULastGap;
  80197b:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801980:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801983:	83 ec 0c             	sub    $0xc,%esp
  801986:	ff 75 d4             	pushl  -0x2c(%ebp)
  801989:	e8 4a fa ff ff       	call   8013d8 <ugetaddr>
  80198e:	83 c4 10             	add    $0x10,%esp
  801991:	89 c2                	mov    %eax,%edx
  801993:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801996:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80199d:	01 c2                	add    %eax,%edx
  80199f:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019a4:	39 c2                	cmp    %eax,%edx
  8019a6:	75 40                	jne    8019e8 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8019a8:	83 ec 0c             	sub    $0xc,%esp
  8019ab:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019ae:	e8 25 fa ff ff       	call   8013d8 <ugetaddr>
  8019b3:	83 c4 10             	add    $0x10,%esp
  8019b6:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  8019bb:	83 ec 0c             	sub    $0xc,%esp
  8019be:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019c1:	e8 22 fa ff ff       	call   8013e8 <uremgap>
  8019c6:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8019c9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019cc:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8019d3:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8019d7:	a1 0c 40 80 00       	mov    0x80400c,%eax
  8019dc:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8019e1:	75 98                	jne    80197b <free+0x1aa>
  8019e3:	eb 04                	jmp    8019e9 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8019e5:	90                   	nop
  8019e6:	eb 01                	jmp    8019e9 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8019e8:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8019e9:	c9                   	leave  
  8019ea:	c3                   	ret    

008019eb <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8019eb:	55                   	push   %ebp
  8019ec:	89 e5                	mov    %esp,%ebp
  8019ee:	83 ec 38             	sub    $0x38,%esp
  8019f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f4:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8019f7:	e8 7e f9 ff ff       	call   80137a <uheap_init>
	if (size == 0) return NULL ;
  8019fc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801a00:	75 0a                	jne    801a0c <smalloc+0x21>
  801a02:	b8 00 00 00 00       	mov    $0x0,%eax
  801a07:	e9 87 00 00 00       	jmp    801a93 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801a0c:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801a13:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a16:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a19:	01 d0                	add    %edx,%eax
  801a1b:	48                   	dec    %eax
  801a1c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801a1f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a22:	ba 00 00 00 00       	mov    $0x0,%edx
  801a27:	f7 75 f4             	divl   -0xc(%ebp)
  801a2a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a2d:	29 d0                	sub    %edx,%eax
  801a2f:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801a32:	83 ec 0c             	sub    $0xc,%esp
  801a35:	ff 75 ec             	pushl  -0x14(%ebp)
  801a38:	e8 4a fb ff ff       	call   801587 <malloc>
  801a3d:	83 c4 10             	add    $0x10,%esp
  801a40:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801a43:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801a47:	75 07                	jne    801a50 <smalloc+0x65>
  801a49:	b8 00 00 00 00       	mov    $0x0,%eax
  801a4e:	eb 43                	jmp    801a93 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801a50:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801a54:	ff 75 e8             	pushl  -0x18(%ebp)
  801a57:	50                   	push   %eax
  801a58:	ff 75 0c             	pushl  0xc(%ebp)
  801a5b:	ff 75 08             	pushl  0x8(%ebp)
  801a5e:	e8 eb 02 00 00       	call   801d4e <sys_create_shared_object>
  801a63:	83 c4 10             	add    $0x10,%esp
  801a66:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801a69:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801a6d:	74 0c                	je     801a7b <smalloc+0x90>
  801a6f:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801a73:	74 06                	je     801a7b <smalloc+0x90>
  801a75:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801a79:	75 15                	jne    801a90 <smalloc+0xa5>
		free(va);
  801a7b:	83 ec 0c             	sub    $0xc,%esp
  801a7e:	ff 75 e8             	pushl  -0x18(%ebp)
  801a81:	e8 4b fd ff ff       	call   8017d1 <free>
  801a86:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801a89:	b8 00 00 00 00       	mov    $0x0,%eax
  801a8e:	eb 03                	jmp    801a93 <smalloc+0xa8>
	}
	return va;
  801a90:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801a93:	c9                   	leave  
  801a94:	c3                   	ret    

00801a95 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801a95:	55                   	push   %ebp
  801a96:	89 e5                	mov    %esp,%ebp
  801a98:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801a9b:	e8 da f8 ff ff       	call   80137a <uheap_init>
	//==============================================================
	int size = 0;
  801aa0:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801aa7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aaa:	83 ec 04             	sub    $0x4,%esp
  801aad:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801ab0:	52                   	push   %edx
  801ab1:	ff 75 0c             	pushl  0xc(%ebp)
  801ab4:	50                   	push   %eax
  801ab5:	e8 be 02 00 00       	call   801d78 <sys_get_share_info>
  801aba:	83 c4 10             	add    $0x10,%esp
  801abd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801ac0:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801ac4:	75 07                	jne    801acd <sget+0x38>
  801ac6:	b8 00 00 00 00       	mov    $0x0,%eax
  801acb:	eb 6b                	jmp    801b38 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801acd:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801ad4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ad7:	89 c2                	mov    %eax,%edx
  801ad9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801adc:	01 d0                	add    %edx,%eax
  801ade:	48                   	dec    %eax
  801adf:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801ae2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ae5:	ba 00 00 00 00       	mov    $0x0,%edx
  801aea:	f7 75 f0             	divl   -0x10(%ebp)
  801aed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801af0:	29 d0                	sub    %edx,%eax
  801af2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801af5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801af8:	83 ec 0c             	sub    $0xc,%esp
  801afb:	50                   	push   %eax
  801afc:	e8 86 fa ff ff       	call   801587 <malloc>
  801b01:	83 c4 10             	add    $0x10,%esp
  801b04:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801b07:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801b0b:	75 07                	jne    801b14 <sget+0x7f>
  801b0d:	b8 00 00 00 00       	mov    $0x0,%eax
  801b12:	eb 24                	jmp    801b38 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801b14:	83 ec 08             	sub    $0x8,%esp
  801b17:	ff 75 e8             	pushl  -0x18(%ebp)
  801b1a:	ff 75 f4             	pushl  -0xc(%ebp)
  801b1d:	e8 74 02 00 00       	call   801d96 <sys_get_shared_object>
  801b22:	83 c4 10             	add    $0x10,%esp
  801b25:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801b28:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801b2c:	75 05                	jne    801b33 <sget+0x9e>
  801b2e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b31:	eb 05                	jmp    801b38 <sget+0xa3>
	else return NULL;
  801b33:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801b38:	c9                   	leave  
  801b39:	c3                   	ret    

00801b3a <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801b3a:	55                   	push   %ebp
  801b3b:	89 e5                	mov    %esp,%ebp
  801b3d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801b40:	83 ec 04             	sub    $0x4,%esp
  801b43:	68 a8 36 80 00       	push   $0x8036a8
  801b48:	68 0f 01 00 00       	push   $0x10f
  801b4d:	68 cc 36 80 00       	push   $0x8036cc
  801b52:	e8 ca 10 00 00       	call   802c21 <_panic>

00801b57 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801b57:	55                   	push   %ebp
  801b58:	89 e5                	mov    %esp,%ebp
  801b5a:	57                   	push   %edi
  801b5b:	56                   	push   %esi
  801b5c:	53                   	push   %ebx
  801b5d:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801b60:	8b 45 08             	mov    0x8(%ebp),%eax
  801b63:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b66:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b69:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b6c:	8b 7d 18             	mov    0x18(%ebp),%edi
  801b6f:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801b72:	cd 30                	int    $0x30
  801b74:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801b77:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801b7a:	83 c4 10             	add    $0x10,%esp
  801b7d:	5b                   	pop    %ebx
  801b7e:	5e                   	pop    %esi
  801b7f:	5f                   	pop    %edi
  801b80:	5d                   	pop    %ebp
  801b81:	c3                   	ret    

00801b82 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801b82:	55                   	push   %ebp
  801b83:	89 e5                	mov    %esp,%ebp
  801b85:	83 ec 04             	sub    $0x4,%esp
  801b88:	8b 45 10             	mov    0x10(%ebp),%eax
  801b8b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801b8e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b91:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801b95:	8b 45 08             	mov    0x8(%ebp),%eax
  801b98:	6a 00                	push   $0x0
  801b9a:	51                   	push   %ecx
  801b9b:	52                   	push   %edx
  801b9c:	ff 75 0c             	pushl  0xc(%ebp)
  801b9f:	50                   	push   %eax
  801ba0:	6a 00                	push   $0x0
  801ba2:	e8 b0 ff ff ff       	call   801b57 <syscall>
  801ba7:	83 c4 18             	add    $0x18,%esp
}
  801baa:	90                   	nop
  801bab:	c9                   	leave  
  801bac:	c3                   	ret    

00801bad <sys_cgetc>:

int
sys_cgetc(void)
{
  801bad:	55                   	push   %ebp
  801bae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801bb0:	6a 00                	push   $0x0
  801bb2:	6a 00                	push   $0x0
  801bb4:	6a 00                	push   $0x0
  801bb6:	6a 00                	push   $0x0
  801bb8:	6a 00                	push   $0x0
  801bba:	6a 02                	push   $0x2
  801bbc:	e8 96 ff ff ff       	call   801b57 <syscall>
  801bc1:	83 c4 18             	add    $0x18,%esp
}
  801bc4:	c9                   	leave  
  801bc5:	c3                   	ret    

00801bc6 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801bc6:	55                   	push   %ebp
  801bc7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801bc9:	6a 00                	push   $0x0
  801bcb:	6a 00                	push   $0x0
  801bcd:	6a 00                	push   $0x0
  801bcf:	6a 00                	push   $0x0
  801bd1:	6a 00                	push   $0x0
  801bd3:	6a 03                	push   $0x3
  801bd5:	e8 7d ff ff ff       	call   801b57 <syscall>
  801bda:	83 c4 18             	add    $0x18,%esp
}
  801bdd:	90                   	nop
  801bde:	c9                   	leave  
  801bdf:	c3                   	ret    

00801be0 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801be0:	55                   	push   %ebp
  801be1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801be3:	6a 00                	push   $0x0
  801be5:	6a 00                	push   $0x0
  801be7:	6a 00                	push   $0x0
  801be9:	6a 00                	push   $0x0
  801beb:	6a 00                	push   $0x0
  801bed:	6a 04                	push   $0x4
  801bef:	e8 63 ff ff ff       	call   801b57 <syscall>
  801bf4:	83 c4 18             	add    $0x18,%esp
}
  801bf7:	90                   	nop
  801bf8:	c9                   	leave  
  801bf9:	c3                   	ret    

00801bfa <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801bfa:	55                   	push   %ebp
  801bfb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801bfd:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c00:	8b 45 08             	mov    0x8(%ebp),%eax
  801c03:	6a 00                	push   $0x0
  801c05:	6a 00                	push   $0x0
  801c07:	6a 00                	push   $0x0
  801c09:	52                   	push   %edx
  801c0a:	50                   	push   %eax
  801c0b:	6a 08                	push   $0x8
  801c0d:	e8 45 ff ff ff       	call   801b57 <syscall>
  801c12:	83 c4 18             	add    $0x18,%esp
}
  801c15:	c9                   	leave  
  801c16:	c3                   	ret    

00801c17 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801c17:	55                   	push   %ebp
  801c18:	89 e5                	mov    %esp,%ebp
  801c1a:	56                   	push   %esi
  801c1b:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801c1c:	8b 75 18             	mov    0x18(%ebp),%esi
  801c1f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c22:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c25:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c28:	8b 45 08             	mov    0x8(%ebp),%eax
  801c2b:	56                   	push   %esi
  801c2c:	53                   	push   %ebx
  801c2d:	51                   	push   %ecx
  801c2e:	52                   	push   %edx
  801c2f:	50                   	push   %eax
  801c30:	6a 09                	push   $0x9
  801c32:	e8 20 ff ff ff       	call   801b57 <syscall>
  801c37:	83 c4 18             	add    $0x18,%esp
}
  801c3a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801c3d:	5b                   	pop    %ebx
  801c3e:	5e                   	pop    %esi
  801c3f:	5d                   	pop    %ebp
  801c40:	c3                   	ret    

00801c41 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801c41:	55                   	push   %ebp
  801c42:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801c44:	6a 00                	push   $0x0
  801c46:	6a 00                	push   $0x0
  801c48:	6a 00                	push   $0x0
  801c4a:	6a 00                	push   $0x0
  801c4c:	ff 75 08             	pushl  0x8(%ebp)
  801c4f:	6a 0a                	push   $0xa
  801c51:	e8 01 ff ff ff       	call   801b57 <syscall>
  801c56:	83 c4 18             	add    $0x18,%esp
}
  801c59:	c9                   	leave  
  801c5a:	c3                   	ret    

00801c5b <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801c5b:	55                   	push   %ebp
  801c5c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801c5e:	6a 00                	push   $0x0
  801c60:	6a 00                	push   $0x0
  801c62:	6a 00                	push   $0x0
  801c64:	ff 75 0c             	pushl  0xc(%ebp)
  801c67:	ff 75 08             	pushl  0x8(%ebp)
  801c6a:	6a 0b                	push   $0xb
  801c6c:	e8 e6 fe ff ff       	call   801b57 <syscall>
  801c71:	83 c4 18             	add    $0x18,%esp
}
  801c74:	c9                   	leave  
  801c75:	c3                   	ret    

00801c76 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801c76:	55                   	push   %ebp
  801c77:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801c79:	6a 00                	push   $0x0
  801c7b:	6a 00                	push   $0x0
  801c7d:	6a 00                	push   $0x0
  801c7f:	6a 00                	push   $0x0
  801c81:	6a 00                	push   $0x0
  801c83:	6a 0c                	push   $0xc
  801c85:	e8 cd fe ff ff       	call   801b57 <syscall>
  801c8a:	83 c4 18             	add    $0x18,%esp
}
  801c8d:	c9                   	leave  
  801c8e:	c3                   	ret    

00801c8f <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801c8f:	55                   	push   %ebp
  801c90:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801c92:	6a 00                	push   $0x0
  801c94:	6a 00                	push   $0x0
  801c96:	6a 00                	push   $0x0
  801c98:	6a 00                	push   $0x0
  801c9a:	6a 00                	push   $0x0
  801c9c:	6a 0d                	push   $0xd
  801c9e:	e8 b4 fe ff ff       	call   801b57 <syscall>
  801ca3:	83 c4 18             	add    $0x18,%esp
}
  801ca6:	c9                   	leave  
  801ca7:	c3                   	ret    

00801ca8 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801ca8:	55                   	push   %ebp
  801ca9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801cab:	6a 00                	push   $0x0
  801cad:	6a 00                	push   $0x0
  801caf:	6a 00                	push   $0x0
  801cb1:	6a 00                	push   $0x0
  801cb3:	6a 00                	push   $0x0
  801cb5:	6a 0e                	push   $0xe
  801cb7:	e8 9b fe ff ff       	call   801b57 <syscall>
  801cbc:	83 c4 18             	add    $0x18,%esp
}
  801cbf:	c9                   	leave  
  801cc0:	c3                   	ret    

00801cc1 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801cc1:	55                   	push   %ebp
  801cc2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801cc4:	6a 00                	push   $0x0
  801cc6:	6a 00                	push   $0x0
  801cc8:	6a 00                	push   $0x0
  801cca:	6a 00                	push   $0x0
  801ccc:	6a 00                	push   $0x0
  801cce:	6a 0f                	push   $0xf
  801cd0:	e8 82 fe ff ff       	call   801b57 <syscall>
  801cd5:	83 c4 18             	add    $0x18,%esp
}
  801cd8:	c9                   	leave  
  801cd9:	c3                   	ret    

00801cda <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801cda:	55                   	push   %ebp
  801cdb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801cdd:	6a 00                	push   $0x0
  801cdf:	6a 00                	push   $0x0
  801ce1:	6a 00                	push   $0x0
  801ce3:	6a 00                	push   $0x0
  801ce5:	ff 75 08             	pushl  0x8(%ebp)
  801ce8:	6a 10                	push   $0x10
  801cea:	e8 68 fe ff ff       	call   801b57 <syscall>
  801cef:	83 c4 18             	add    $0x18,%esp
}
  801cf2:	c9                   	leave  
  801cf3:	c3                   	ret    

00801cf4 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801cf4:	55                   	push   %ebp
  801cf5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801cf7:	6a 00                	push   $0x0
  801cf9:	6a 00                	push   $0x0
  801cfb:	6a 00                	push   $0x0
  801cfd:	6a 00                	push   $0x0
  801cff:	6a 00                	push   $0x0
  801d01:	6a 11                	push   $0x11
  801d03:	e8 4f fe ff ff       	call   801b57 <syscall>
  801d08:	83 c4 18             	add    $0x18,%esp
}
  801d0b:	90                   	nop
  801d0c:	c9                   	leave  
  801d0d:	c3                   	ret    

00801d0e <sys_cputc>:

void
sys_cputc(const char c)
{
  801d0e:	55                   	push   %ebp
  801d0f:	89 e5                	mov    %esp,%ebp
  801d11:	83 ec 04             	sub    $0x4,%esp
  801d14:	8b 45 08             	mov    0x8(%ebp),%eax
  801d17:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801d1a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801d1e:	6a 00                	push   $0x0
  801d20:	6a 00                	push   $0x0
  801d22:	6a 00                	push   $0x0
  801d24:	6a 00                	push   $0x0
  801d26:	50                   	push   %eax
  801d27:	6a 01                	push   $0x1
  801d29:	e8 29 fe ff ff       	call   801b57 <syscall>
  801d2e:	83 c4 18             	add    $0x18,%esp
}
  801d31:	90                   	nop
  801d32:	c9                   	leave  
  801d33:	c3                   	ret    

00801d34 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801d34:	55                   	push   %ebp
  801d35:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801d37:	6a 00                	push   $0x0
  801d39:	6a 00                	push   $0x0
  801d3b:	6a 00                	push   $0x0
  801d3d:	6a 00                	push   $0x0
  801d3f:	6a 00                	push   $0x0
  801d41:	6a 14                	push   $0x14
  801d43:	e8 0f fe ff ff       	call   801b57 <syscall>
  801d48:	83 c4 18             	add    $0x18,%esp
}
  801d4b:	90                   	nop
  801d4c:	c9                   	leave  
  801d4d:	c3                   	ret    

00801d4e <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801d4e:	55                   	push   %ebp
  801d4f:	89 e5                	mov    %esp,%ebp
  801d51:	83 ec 04             	sub    $0x4,%esp
  801d54:	8b 45 10             	mov    0x10(%ebp),%eax
  801d57:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801d5a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d5d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d61:	8b 45 08             	mov    0x8(%ebp),%eax
  801d64:	6a 00                	push   $0x0
  801d66:	51                   	push   %ecx
  801d67:	52                   	push   %edx
  801d68:	ff 75 0c             	pushl  0xc(%ebp)
  801d6b:	50                   	push   %eax
  801d6c:	6a 15                	push   $0x15
  801d6e:	e8 e4 fd ff ff       	call   801b57 <syscall>
  801d73:	83 c4 18             	add    $0x18,%esp
}
  801d76:	c9                   	leave  
  801d77:	c3                   	ret    

00801d78 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801d78:	55                   	push   %ebp
  801d79:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801d7b:	8b 55 10             	mov    0x10(%ebp),%edx
  801d7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d81:	6a 00                	push   $0x0
  801d83:	6a 00                	push   $0x0
  801d85:	52                   	push   %edx
  801d86:	50                   	push   %eax
  801d87:	ff 75 08             	pushl  0x8(%ebp)
  801d8a:	6a 16                	push   $0x16
  801d8c:	e8 c6 fd ff ff       	call   801b57 <syscall>
  801d91:	83 c4 18             	add    $0x18,%esp
}
  801d94:	c9                   	leave  
  801d95:	c3                   	ret    

00801d96 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801d96:	55                   	push   %ebp
  801d97:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801d99:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d9c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d9f:	6a 00                	push   $0x0
  801da1:	6a 00                	push   $0x0
  801da3:	6a 00                	push   $0x0
  801da5:	52                   	push   %edx
  801da6:	50                   	push   %eax
  801da7:	6a 17                	push   $0x17
  801da9:	e8 a9 fd ff ff       	call   801b57 <syscall>
  801dae:	83 c4 18             	add    $0x18,%esp
}
  801db1:	c9                   	leave  
  801db2:	c3                   	ret    

00801db3 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801db3:	55                   	push   %ebp
  801db4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801db6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801db9:	8b 45 08             	mov    0x8(%ebp),%eax
  801dbc:	6a 00                	push   $0x0
  801dbe:	6a 00                	push   $0x0
  801dc0:	6a 00                	push   $0x0
  801dc2:	52                   	push   %edx
  801dc3:	50                   	push   %eax
  801dc4:	6a 18                	push   $0x18
  801dc6:	e8 8c fd ff ff       	call   801b57 <syscall>
  801dcb:	83 c4 18             	add    $0x18,%esp
}
  801dce:	c9                   	leave  
  801dcf:	c3                   	ret    

00801dd0 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801dd0:	55                   	push   %ebp
  801dd1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801dd3:	8b 45 08             	mov    0x8(%ebp),%eax
  801dd6:	6a 00                	push   $0x0
  801dd8:	ff 75 14             	pushl  0x14(%ebp)
  801ddb:	ff 75 10             	pushl  0x10(%ebp)
  801dde:	ff 75 0c             	pushl  0xc(%ebp)
  801de1:	50                   	push   %eax
  801de2:	6a 19                	push   $0x19
  801de4:	e8 6e fd ff ff       	call   801b57 <syscall>
  801de9:	83 c4 18             	add    $0x18,%esp
}
  801dec:	c9                   	leave  
  801ded:	c3                   	ret    

00801dee <sys_run_env>:

void sys_run_env(int32 envId)
{
  801dee:	55                   	push   %ebp
  801def:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801df1:	8b 45 08             	mov    0x8(%ebp),%eax
  801df4:	6a 00                	push   $0x0
  801df6:	6a 00                	push   $0x0
  801df8:	6a 00                	push   $0x0
  801dfa:	6a 00                	push   $0x0
  801dfc:	50                   	push   %eax
  801dfd:	6a 1a                	push   $0x1a
  801dff:	e8 53 fd ff ff       	call   801b57 <syscall>
  801e04:	83 c4 18             	add    $0x18,%esp
}
  801e07:	90                   	nop
  801e08:	c9                   	leave  
  801e09:	c3                   	ret    

00801e0a <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801e0a:	55                   	push   %ebp
  801e0b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801e0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801e10:	6a 00                	push   $0x0
  801e12:	6a 00                	push   $0x0
  801e14:	6a 00                	push   $0x0
  801e16:	6a 00                	push   $0x0
  801e18:	50                   	push   %eax
  801e19:	6a 1b                	push   $0x1b
  801e1b:	e8 37 fd ff ff       	call   801b57 <syscall>
  801e20:	83 c4 18             	add    $0x18,%esp
}
  801e23:	c9                   	leave  
  801e24:	c3                   	ret    

00801e25 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801e25:	55                   	push   %ebp
  801e26:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801e28:	6a 00                	push   $0x0
  801e2a:	6a 00                	push   $0x0
  801e2c:	6a 00                	push   $0x0
  801e2e:	6a 00                	push   $0x0
  801e30:	6a 00                	push   $0x0
  801e32:	6a 05                	push   $0x5
  801e34:	e8 1e fd ff ff       	call   801b57 <syscall>
  801e39:	83 c4 18             	add    $0x18,%esp
}
  801e3c:	c9                   	leave  
  801e3d:	c3                   	ret    

00801e3e <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801e3e:	55                   	push   %ebp
  801e3f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801e41:	6a 00                	push   $0x0
  801e43:	6a 00                	push   $0x0
  801e45:	6a 00                	push   $0x0
  801e47:	6a 00                	push   $0x0
  801e49:	6a 00                	push   $0x0
  801e4b:	6a 06                	push   $0x6
  801e4d:	e8 05 fd ff ff       	call   801b57 <syscall>
  801e52:	83 c4 18             	add    $0x18,%esp
}
  801e55:	c9                   	leave  
  801e56:	c3                   	ret    

00801e57 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801e57:	55                   	push   %ebp
  801e58:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801e5a:	6a 00                	push   $0x0
  801e5c:	6a 00                	push   $0x0
  801e5e:	6a 00                	push   $0x0
  801e60:	6a 00                	push   $0x0
  801e62:	6a 00                	push   $0x0
  801e64:	6a 07                	push   $0x7
  801e66:	e8 ec fc ff ff       	call   801b57 <syscall>
  801e6b:	83 c4 18             	add    $0x18,%esp
}
  801e6e:	c9                   	leave  
  801e6f:	c3                   	ret    

00801e70 <sys_exit_env>:


void sys_exit_env(void)
{
  801e70:	55                   	push   %ebp
  801e71:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801e73:	6a 00                	push   $0x0
  801e75:	6a 00                	push   $0x0
  801e77:	6a 00                	push   $0x0
  801e79:	6a 00                	push   $0x0
  801e7b:	6a 00                	push   $0x0
  801e7d:	6a 1c                	push   $0x1c
  801e7f:	e8 d3 fc ff ff       	call   801b57 <syscall>
  801e84:	83 c4 18             	add    $0x18,%esp
}
  801e87:	90                   	nop
  801e88:	c9                   	leave  
  801e89:	c3                   	ret    

00801e8a <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801e8a:	55                   	push   %ebp
  801e8b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801e8d:	6a 00                	push   $0x0
  801e8f:	6a 00                	push   $0x0
  801e91:	ff 75 10             	pushl  0x10(%ebp)
  801e94:	ff 75 0c             	pushl  0xc(%ebp)
  801e97:	ff 75 08             	pushl  0x8(%ebp)
  801e9a:	6a 13                	push   $0x13
  801e9c:	e8 b6 fc ff ff       	call   801b57 <syscall>
  801ea1:	83 c4 18             	add    $0x18,%esp
	return ;
  801ea4:	90                   	nop
}
  801ea5:	c9                   	leave  
  801ea6:	c3                   	ret    

00801ea7 <sys_rcr2>:
uint32 sys_rcr2()
{
  801ea7:	55                   	push   %ebp
  801ea8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801eaa:	6a 00                	push   $0x0
  801eac:	6a 00                	push   $0x0
  801eae:	6a 00                	push   $0x0
  801eb0:	6a 00                	push   $0x0
  801eb2:	6a 00                	push   $0x0
  801eb4:	6a 1e                	push   $0x1e
  801eb6:	e8 9c fc ff ff       	call   801b57 <syscall>
  801ebb:	83 c4 18             	add    $0x18,%esp
}
  801ebe:	c9                   	leave  
  801ebf:	c3                   	ret    

00801ec0 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801ec0:	55                   	push   %ebp
  801ec1:	89 e5                	mov    %esp,%ebp
  801ec3:	83 ec 04             	sub    $0x4,%esp
  801ec6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801ecc:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801ed0:	6a 00                	push   $0x0
  801ed2:	6a 00                	push   $0x0
  801ed4:	6a 00                	push   $0x0
  801ed6:	6a 00                	push   $0x0
  801ed8:	50                   	push   %eax
  801ed9:	6a 1f                	push   $0x1f
  801edb:	e8 77 fc ff ff       	call   801b57 <syscall>
  801ee0:	83 c4 18             	add    $0x18,%esp
	return ;
  801ee3:	90                   	nop
}
  801ee4:	c9                   	leave  
  801ee5:	c3                   	ret    

00801ee6 <rsttst>:
void rsttst()
{
  801ee6:	55                   	push   %ebp
  801ee7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801ee9:	6a 00                	push   $0x0
  801eeb:	6a 00                	push   $0x0
  801eed:	6a 00                	push   $0x0
  801eef:	6a 00                	push   $0x0
  801ef1:	6a 00                	push   $0x0
  801ef3:	6a 21                	push   $0x21
  801ef5:	e8 5d fc ff ff       	call   801b57 <syscall>
  801efa:	83 c4 18             	add    $0x18,%esp
	return ;
  801efd:	90                   	nop
}
  801efe:	c9                   	leave  
  801eff:	c3                   	ret    

00801f00 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801f00:	55                   	push   %ebp
  801f01:	89 e5                	mov    %esp,%ebp
  801f03:	83 ec 04             	sub    $0x4,%esp
  801f06:	8b 45 14             	mov    0x14(%ebp),%eax
  801f09:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801f0c:	8b 55 18             	mov    0x18(%ebp),%edx
  801f0f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f13:	52                   	push   %edx
  801f14:	50                   	push   %eax
  801f15:	ff 75 10             	pushl  0x10(%ebp)
  801f18:	ff 75 0c             	pushl  0xc(%ebp)
  801f1b:	ff 75 08             	pushl  0x8(%ebp)
  801f1e:	6a 20                	push   $0x20
  801f20:	e8 32 fc ff ff       	call   801b57 <syscall>
  801f25:	83 c4 18             	add    $0x18,%esp
	return ;
  801f28:	90                   	nop
}
  801f29:	c9                   	leave  
  801f2a:	c3                   	ret    

00801f2b <chktst>:
void chktst(uint32 n)
{
  801f2b:	55                   	push   %ebp
  801f2c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801f2e:	6a 00                	push   $0x0
  801f30:	6a 00                	push   $0x0
  801f32:	6a 00                	push   $0x0
  801f34:	6a 00                	push   $0x0
  801f36:	ff 75 08             	pushl  0x8(%ebp)
  801f39:	6a 22                	push   $0x22
  801f3b:	e8 17 fc ff ff       	call   801b57 <syscall>
  801f40:	83 c4 18             	add    $0x18,%esp
	return ;
  801f43:	90                   	nop
}
  801f44:	c9                   	leave  
  801f45:	c3                   	ret    

00801f46 <inctst>:

void inctst()
{
  801f46:	55                   	push   %ebp
  801f47:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801f49:	6a 00                	push   $0x0
  801f4b:	6a 00                	push   $0x0
  801f4d:	6a 00                	push   $0x0
  801f4f:	6a 00                	push   $0x0
  801f51:	6a 00                	push   $0x0
  801f53:	6a 23                	push   $0x23
  801f55:	e8 fd fb ff ff       	call   801b57 <syscall>
  801f5a:	83 c4 18             	add    $0x18,%esp
	return ;
  801f5d:	90                   	nop
}
  801f5e:	c9                   	leave  
  801f5f:	c3                   	ret    

00801f60 <gettst>:
uint32 gettst()
{
  801f60:	55                   	push   %ebp
  801f61:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801f63:	6a 00                	push   $0x0
  801f65:	6a 00                	push   $0x0
  801f67:	6a 00                	push   $0x0
  801f69:	6a 00                	push   $0x0
  801f6b:	6a 00                	push   $0x0
  801f6d:	6a 24                	push   $0x24
  801f6f:	e8 e3 fb ff ff       	call   801b57 <syscall>
  801f74:	83 c4 18             	add    $0x18,%esp
}
  801f77:	c9                   	leave  
  801f78:	c3                   	ret    

00801f79 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801f79:	55                   	push   %ebp
  801f7a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801f7c:	6a 00                	push   $0x0
  801f7e:	6a 00                	push   $0x0
  801f80:	6a 00                	push   $0x0
  801f82:	6a 00                	push   $0x0
  801f84:	6a 00                	push   $0x0
  801f86:	6a 25                	push   $0x25
  801f88:	e8 ca fb ff ff       	call   801b57 <syscall>
  801f8d:	83 c4 18             	add    $0x18,%esp
  801f90:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  801f95:	a1 48 40 80 00       	mov    0x804048,%eax
}
  801f9a:	c9                   	leave  
  801f9b:	c3                   	ret    

00801f9c <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801f9c:	55                   	push   %ebp
  801f9d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801f9f:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa2:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801fa7:	6a 00                	push   $0x0
  801fa9:	6a 00                	push   $0x0
  801fab:	6a 00                	push   $0x0
  801fad:	6a 00                	push   $0x0
  801faf:	ff 75 08             	pushl  0x8(%ebp)
  801fb2:	6a 26                	push   $0x26
  801fb4:	e8 9e fb ff ff       	call   801b57 <syscall>
  801fb9:	83 c4 18             	add    $0x18,%esp
	return ;
  801fbc:	90                   	nop
}
  801fbd:	c9                   	leave  
  801fbe:	c3                   	ret    

00801fbf <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801fbf:	55                   	push   %ebp
  801fc0:	89 e5                	mov    %esp,%ebp
  801fc2:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801fc3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801fc6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801fc9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fcc:	8b 45 08             	mov    0x8(%ebp),%eax
  801fcf:	6a 00                	push   $0x0
  801fd1:	53                   	push   %ebx
  801fd2:	51                   	push   %ecx
  801fd3:	52                   	push   %edx
  801fd4:	50                   	push   %eax
  801fd5:	6a 27                	push   $0x27
  801fd7:	e8 7b fb ff ff       	call   801b57 <syscall>
  801fdc:	83 c4 18             	add    $0x18,%esp
}
  801fdf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801fe2:	c9                   	leave  
  801fe3:	c3                   	ret    

00801fe4 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801fe4:	55                   	push   %ebp
  801fe5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801fe7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fea:	8b 45 08             	mov    0x8(%ebp),%eax
  801fed:	6a 00                	push   $0x0
  801fef:	6a 00                	push   $0x0
  801ff1:	6a 00                	push   $0x0
  801ff3:	52                   	push   %edx
  801ff4:	50                   	push   %eax
  801ff5:	6a 28                	push   $0x28
  801ff7:	e8 5b fb ff ff       	call   801b57 <syscall>
  801ffc:	83 c4 18             	add    $0x18,%esp
}
  801fff:	c9                   	leave  
  802000:	c3                   	ret    

00802001 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802001:	55                   	push   %ebp
  802002:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802004:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802007:	8b 55 0c             	mov    0xc(%ebp),%edx
  80200a:	8b 45 08             	mov    0x8(%ebp),%eax
  80200d:	6a 00                	push   $0x0
  80200f:	51                   	push   %ecx
  802010:	ff 75 10             	pushl  0x10(%ebp)
  802013:	52                   	push   %edx
  802014:	50                   	push   %eax
  802015:	6a 29                	push   $0x29
  802017:	e8 3b fb ff ff       	call   801b57 <syscall>
  80201c:	83 c4 18             	add    $0x18,%esp
}
  80201f:	c9                   	leave  
  802020:	c3                   	ret    

00802021 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802021:	55                   	push   %ebp
  802022:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802024:	6a 00                	push   $0x0
  802026:	6a 00                	push   $0x0
  802028:	ff 75 10             	pushl  0x10(%ebp)
  80202b:	ff 75 0c             	pushl  0xc(%ebp)
  80202e:	ff 75 08             	pushl  0x8(%ebp)
  802031:	6a 12                	push   $0x12
  802033:	e8 1f fb ff ff       	call   801b57 <syscall>
  802038:	83 c4 18             	add    $0x18,%esp
	return ;
  80203b:	90                   	nop
}
  80203c:	c9                   	leave  
  80203d:	c3                   	ret    

0080203e <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80203e:	55                   	push   %ebp
  80203f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802041:	8b 55 0c             	mov    0xc(%ebp),%edx
  802044:	8b 45 08             	mov    0x8(%ebp),%eax
  802047:	6a 00                	push   $0x0
  802049:	6a 00                	push   $0x0
  80204b:	6a 00                	push   $0x0
  80204d:	52                   	push   %edx
  80204e:	50                   	push   %eax
  80204f:	6a 2a                	push   $0x2a
  802051:	e8 01 fb ff ff       	call   801b57 <syscall>
  802056:	83 c4 18             	add    $0x18,%esp
	return;
  802059:	90                   	nop
}
  80205a:	c9                   	leave  
  80205b:	c3                   	ret    

0080205c <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80205c:	55                   	push   %ebp
  80205d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80205f:	6a 00                	push   $0x0
  802061:	6a 00                	push   $0x0
  802063:	6a 00                	push   $0x0
  802065:	6a 00                	push   $0x0
  802067:	6a 00                	push   $0x0
  802069:	6a 2b                	push   $0x2b
  80206b:	e8 e7 fa ff ff       	call   801b57 <syscall>
  802070:	83 c4 18             	add    $0x18,%esp
}
  802073:	c9                   	leave  
  802074:	c3                   	ret    

00802075 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802075:	55                   	push   %ebp
  802076:	89 e5                	mov    %esp,%ebp
  802078:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80207b:	83 ec 04             	sub    $0x4,%esp
  80207e:	68 d8 36 80 00       	push   $0x8036d8
  802083:	68 0a 01 00 00       	push   $0x10a
  802088:	68 e8 36 80 00       	push   $0x8036e8
  80208d:	e8 8f 0b 00 00       	call   802c21 <_panic>

00802092 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802092:	55                   	push   %ebp
  802093:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802095:	6a 00                	push   $0x0
  802097:	6a 00                	push   $0x0
  802099:	6a 00                	push   $0x0
  80209b:	ff 75 0c             	pushl  0xc(%ebp)
  80209e:	ff 75 08             	pushl  0x8(%ebp)
  8020a1:	6a 33                	push   $0x33
  8020a3:	e8 af fa ff ff       	call   801b57 <syscall>
  8020a8:	83 c4 18             	add    $0x18,%esp
	return;
  8020ab:	90                   	nop
}
  8020ac:	c9                   	leave  
  8020ad:	c3                   	ret    

008020ae <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8020ae:	55                   	push   %ebp
  8020af:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8020b1:	6a 00                	push   $0x0
  8020b3:	6a 00                	push   $0x0
  8020b5:	6a 00                	push   $0x0
  8020b7:	ff 75 0c             	pushl  0xc(%ebp)
  8020ba:	ff 75 08             	pushl  0x8(%ebp)
  8020bd:	6a 34                	push   $0x34
  8020bf:	e8 93 fa ff ff       	call   801b57 <syscall>
  8020c4:	83 c4 18             	add    $0x18,%esp
	return ;
  8020c7:	90                   	nop
}
  8020c8:	c9                   	leave  
  8020c9:	c3                   	ret    

008020ca <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8020ca:	55                   	push   %ebp
  8020cb:	89 e5                	mov    %esp,%ebp
  8020cd:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8020d0:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8020d7:	eb 36                	jmp    80210f <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8020d9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8020dc:	c1 e0 04             	shl    $0x4,%eax
  8020df:	05 60 40 80 00       	add    $0x804060,%eax
  8020e4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8020ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8020ed:	c1 e0 04             	shl    $0x4,%eax
  8020f0:	05 64 40 80 00       	add    $0x804064,%eax
  8020f5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8020fb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8020fe:	c1 e0 04             	shl    $0x4,%eax
  802101:	05 6c 40 80 00       	add    $0x80406c,%eax
  802106:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80210c:	ff 45 fc             	incl   -0x4(%ebp)
  80210f:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802113:	7e c4                	jle    8020d9 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802115:	90                   	nop
  802116:	c9                   	leave  
  802117:	c3                   	ret    

00802118 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802118:	55                   	push   %ebp
  802119:	89 e5                	mov    %esp,%ebp
  80211b:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80211e:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802125:	eb 24                	jmp    80214b <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802127:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80212a:	c1 e0 04             	shl    $0x4,%eax
  80212d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802132:	8b 00                	mov    (%eax),%eax
  802134:	83 ec 04             	sub    $0x4,%esp
  802137:	50                   	push   %eax
  802138:	ff 75 f4             	pushl  -0xc(%ebp)
  80213b:	68 f8 36 80 00       	push   $0x8036f8
  802140:	e8 50 e3 ff ff       	call   800495 <cprintf>
  802145:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802148:	ff 45 f4             	incl   -0xc(%ebp)
  80214b:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80214f:	7e d6                	jle    802127 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802151:	90                   	nop
  802152:	c9                   	leave  
  802153:	c3                   	ret    

00802154 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802154:	55                   	push   %ebp
  802155:	89 e5                	mov    %esp,%ebp
  802157:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80215a:	8b 45 08             	mov    0x8(%ebp),%eax
  80215d:	83 e8 0a             	sub    $0xa,%eax
  802160:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802163:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802166:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802169:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80216c:	8a 00                	mov    (%eax),%al
  80216e:	0f b6 c0             	movzbl %al,%eax
  802171:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802174:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802177:	ba 01 00 00 00       	mov    $0x1,%edx
  80217c:	88 c1                	mov    %al,%cl
  80217e:	d3 e2                	shl    %cl,%edx
  802180:	89 d0                	mov    %edx,%eax

}
  802182:	c9                   	leave  
  802183:	c3                   	ret    

00802184 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802184:	55                   	push   %ebp
  802185:	89 e5                	mov    %esp,%ebp
  802187:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  80218a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80218e:	75 0a                	jne    80219a <alloc_block+0x16>
  802190:	b8 00 00 00 00       	mov    $0x0,%eax
  802195:	e9 9e 04 00 00       	jmp    802638 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  80219a:	8b 45 08             	mov    0x8(%ebp),%eax
  80219d:	83 c0 0a             	add    $0xa,%eax
  8021a0:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8021a3:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8021aa:	eb 1e                	jmp    8021ca <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8021ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021af:	ba 01 00 00 00       	mov    $0x1,%edx
  8021b4:	88 c1                	mov    %al,%cl
  8021b6:	d3 e2                	shl    %cl,%edx
  8021b8:	89 d0                	mov    %edx,%eax
  8021ba:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8021bd:	72 08                	jb     8021c7 <alloc_block+0x43>
			level=i;
  8021bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021c2:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8021c5:	eb 09                	jmp    8021d0 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8021c7:	ff 45 f0             	incl   -0x10(%ebp)
  8021ca:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8021ce:	7e dc                	jle    8021ac <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8021d0:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8021d7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021da:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8021dd:	eb 23                	jmp    802202 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8021df:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021e2:	c1 e0 04             	shl    $0x4,%eax
  8021e5:	05 6c 40 80 00       	add    $0x80406c,%eax
  8021ea:	8b 00                	mov    (%eax),%eax
  8021ec:	85 c0                	test   %eax,%eax
  8021ee:	74 0f                	je     8021ff <alloc_block+0x7b>
			found = 1;
  8021f0:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8021f7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021fa:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8021fd:	eb 09                	jmp    802208 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8021ff:	ff 45 e4             	incl   -0x1c(%ebp)
  802202:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802206:	7e d7                	jle    8021df <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802208:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80220c:	0f 85 4e 03 00 00    	jne    802560 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802212:	e8 f3 f2 ff ff       	call   80150a <create_buddy_space>
  802217:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80221a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80221e:	75 0a                	jne    80222a <alloc_block+0xa6>
  802220:	b8 00 00 00 00       	mov    $0x0,%eax
  802225:	e9 0e 04 00 00       	jmp    802638 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80222a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80222d:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802230:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802233:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802236:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802239:	05 00 08 00 00       	add    $0x800,%eax
  80223e:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802241:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802244:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802247:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80224a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80224e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802251:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802254:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802257:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80225b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80225e:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802261:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802265:	75 14                	jne    80227b <alloc_block+0xf7>
  802267:	83 ec 04             	sub    $0x4,%esp
  80226a:	68 08 37 80 00       	push   $0x803708
  80226f:	6a 5a                	push   $0x5a
  802271:	68 2b 37 80 00       	push   $0x80372b
  802276:	e8 a6 09 00 00       	call   802c21 <_panic>
  80227b:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802281:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802284:	89 50 02             	mov    %edx,0x2(%eax)
  802287:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80228a:	8b 40 02             	mov    0x2(%eax),%eax
  80228d:	85 c0                	test   %eax,%eax
  80228f:	74 0d                	je     80229e <alloc_block+0x11a>
  802291:	a1 10 41 80 00       	mov    0x804110,%eax
  802296:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802299:	89 50 06             	mov    %edx,0x6(%eax)
  80229c:	eb 08                	jmp    8022a6 <alloc_block+0x122>
  80229e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022a1:	a3 14 41 80 00       	mov    %eax,0x804114
  8022a6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022a9:	a3 10 41 80 00       	mov    %eax,0x804110
  8022ae:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022b1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8022b8:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8022bd:	40                   	inc    %eax
  8022be:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8022c3:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8022c7:	75 14                	jne    8022dd <alloc_block+0x159>
  8022c9:	83 ec 04             	sub    $0x4,%esp
  8022cc:	68 08 37 80 00       	push   $0x803708
  8022d1:	6a 5b                	push   $0x5b
  8022d3:	68 2b 37 80 00       	push   $0x80372b
  8022d8:	e8 44 09 00 00       	call   802c21 <_panic>
  8022dd:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8022e3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022e6:	89 50 02             	mov    %edx,0x2(%eax)
  8022e9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022ec:	8b 40 02             	mov    0x2(%eax),%eax
  8022ef:	85 c0                	test   %eax,%eax
  8022f1:	74 0d                	je     802300 <alloc_block+0x17c>
  8022f3:	a1 10 41 80 00       	mov    0x804110,%eax
  8022f8:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8022fb:	89 50 06             	mov    %edx,0x6(%eax)
  8022fe:	eb 08                	jmp    802308 <alloc_block+0x184>
  802300:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802303:	a3 14 41 80 00       	mov    %eax,0x804114
  802308:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80230b:	a3 10 41 80 00       	mov    %eax,0x804110
  802310:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802313:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80231a:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80231f:	40                   	inc    %eax
  802320:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  802325:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80232c:	e9 2f 02 00 00       	jmp    802560 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802331:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802334:	c1 e0 04             	shl    $0x4,%eax
  802337:	05 60 40 80 00       	add    $0x804060,%eax
  80233c:	8b 00                	mov    (%eax),%eax
  80233e:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802341:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802345:	75 14                	jne    80235b <alloc_block+0x1d7>
  802347:	83 ec 04             	sub    $0x4,%esp
  80234a:	68 43 37 80 00       	push   $0x803743
  80234f:	6a 62                	push   $0x62
  802351:	68 2b 37 80 00       	push   $0x80372b
  802356:	e8 c6 08 00 00       	call   802c21 <_panic>
  80235b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80235e:	8b 40 02             	mov    0x2(%eax),%eax
  802361:	85 c0                	test   %eax,%eax
  802363:	74 11                	je     802376 <alloc_block+0x1f2>
  802365:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802368:	8b 40 02             	mov    0x2(%eax),%eax
  80236b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80236e:	8b 52 06             	mov    0x6(%edx),%edx
  802371:	89 50 06             	mov    %edx,0x6(%eax)
  802374:	eb 14                	jmp    80238a <alloc_block+0x206>
  802376:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802379:	8b 40 06             	mov    0x6(%eax),%eax
  80237c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80237f:	c1 e2 04             	shl    $0x4,%edx
  802382:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802388:	89 02                	mov    %eax,(%edx)
  80238a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80238d:	8b 40 06             	mov    0x6(%eax),%eax
  802390:	85 c0                	test   %eax,%eax
  802392:	74 11                	je     8023a5 <alloc_block+0x221>
  802394:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802397:	8b 40 06             	mov    0x6(%eax),%eax
  80239a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80239d:	8b 52 02             	mov    0x2(%edx),%edx
  8023a0:	89 50 02             	mov    %edx,0x2(%eax)
  8023a3:	eb 14                	jmp    8023b9 <alloc_block+0x235>
  8023a5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023a8:	8b 40 02             	mov    0x2(%eax),%eax
  8023ab:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8023ae:	c1 e2 04             	shl    $0x4,%edx
  8023b1:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8023b7:	89 02                	mov    %eax,(%edx)
  8023b9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023bc:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8023c3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023c6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8023cd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023d0:	c1 e0 04             	shl    $0x4,%eax
  8023d3:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023d8:	8b 00                	mov    (%eax),%eax
  8023da:	8d 50 ff             	lea    -0x1(%eax),%edx
  8023dd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023e0:	c1 e0 04             	shl    $0x4,%eax
  8023e3:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023e8:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8023ea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023ed:	48                   	dec    %eax
  8023ee:	ba 01 00 00 00       	mov    $0x1,%edx
  8023f3:	88 c1                	mov    %al,%cl
  8023f5:	d3 e2                	shl    %cl,%edx
  8023f7:	89 d0                	mov    %edx,%eax
  8023f9:	89 c2                	mov    %eax,%edx
  8023fb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023fe:	31 d0                	xor    %edx,%eax
  802400:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802403:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802406:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802409:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80240c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80240f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802412:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802414:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802417:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80241b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80241e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802422:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802425:	8d 50 ff             	lea    -0x1(%eax),%edx
  802428:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80242b:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80242d:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802431:	75 14                	jne    802447 <alloc_block+0x2c3>
  802433:	83 ec 04             	sub    $0x4,%esp
  802436:	68 08 37 80 00       	push   $0x803708
  80243b:	6a 69                	push   $0x69
  80243d:	68 2b 37 80 00       	push   $0x80372b
  802442:	e8 da 07 00 00       	call   802c21 <_panic>
  802447:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80244a:	48                   	dec    %eax
  80244b:	c1 e0 04             	shl    $0x4,%eax
  80244e:	05 60 40 80 00       	add    $0x804060,%eax
  802453:	8b 10                	mov    (%eax),%edx
  802455:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802458:	89 50 02             	mov    %edx,0x2(%eax)
  80245b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80245e:	8b 40 02             	mov    0x2(%eax),%eax
  802461:	85 c0                	test   %eax,%eax
  802463:	74 16                	je     80247b <alloc_block+0x2f7>
  802465:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802468:	48                   	dec    %eax
  802469:	c1 e0 04             	shl    $0x4,%eax
  80246c:	05 60 40 80 00       	add    $0x804060,%eax
  802471:	8b 00                	mov    (%eax),%eax
  802473:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802476:	89 50 06             	mov    %edx,0x6(%eax)
  802479:	eb 12                	jmp    80248d <alloc_block+0x309>
  80247b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80247e:	48                   	dec    %eax
  80247f:	c1 e0 04             	shl    $0x4,%eax
  802482:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802488:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80248b:	89 02                	mov    %eax,(%edx)
  80248d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802490:	48                   	dec    %eax
  802491:	c1 e0 04             	shl    $0x4,%eax
  802494:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80249a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80249d:	89 02                	mov    %eax,(%edx)
  80249f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024a2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024a9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024ac:	48                   	dec    %eax
  8024ad:	89 c2                	mov    %eax,%edx
  8024af:	c1 e2 04             	shl    $0x4,%edx
  8024b2:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8024b8:	8b 12                	mov    (%edx),%edx
  8024ba:	42                   	inc    %edx
  8024bb:	c1 e0 04             	shl    $0x4,%eax
  8024be:	05 6c 40 80 00       	add    $0x80406c,%eax
  8024c3:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8024c5:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8024c9:	75 14                	jne    8024df <alloc_block+0x35b>
  8024cb:	83 ec 04             	sub    $0x4,%esp
  8024ce:	68 08 37 80 00       	push   $0x803708
  8024d3:	6a 6a                	push   $0x6a
  8024d5:	68 2b 37 80 00       	push   $0x80372b
  8024da:	e8 42 07 00 00       	call   802c21 <_panic>
  8024df:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024e2:	48                   	dec    %eax
  8024e3:	c1 e0 04             	shl    $0x4,%eax
  8024e6:	05 60 40 80 00       	add    $0x804060,%eax
  8024eb:	8b 10                	mov    (%eax),%edx
  8024ed:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024f0:	89 50 02             	mov    %edx,0x2(%eax)
  8024f3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024f6:	8b 40 02             	mov    0x2(%eax),%eax
  8024f9:	85 c0                	test   %eax,%eax
  8024fb:	74 16                	je     802513 <alloc_block+0x38f>
  8024fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802500:	48                   	dec    %eax
  802501:	c1 e0 04             	shl    $0x4,%eax
  802504:	05 60 40 80 00       	add    $0x804060,%eax
  802509:	8b 00                	mov    (%eax),%eax
  80250b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80250e:	89 50 06             	mov    %edx,0x6(%eax)
  802511:	eb 12                	jmp    802525 <alloc_block+0x3a1>
  802513:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802516:	48                   	dec    %eax
  802517:	c1 e0 04             	shl    $0x4,%eax
  80251a:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802520:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802523:	89 02                	mov    %eax,(%edx)
  802525:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802528:	48                   	dec    %eax
  802529:	c1 e0 04             	shl    $0x4,%eax
  80252c:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802532:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802535:	89 02                	mov    %eax,(%edx)
  802537:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80253a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802541:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802544:	48                   	dec    %eax
  802545:	89 c2                	mov    %eax,%edx
  802547:	c1 e2 04             	shl    $0x4,%edx
  80254a:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802550:	8b 12                	mov    (%edx),%edx
  802552:	42                   	inc    %edx
  802553:	c1 e0 04             	shl    $0x4,%eax
  802556:	05 6c 40 80 00       	add    $0x80406c,%eax
  80255b:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80255d:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802560:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802563:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802566:	0f 87 c5 fd ff ff    	ja     802331 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80256c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80256f:	c1 e0 04             	shl    $0x4,%eax
  802572:	05 60 40 80 00       	add    $0x804060,%eax
  802577:	8b 00                	mov    (%eax),%eax
  802579:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80257c:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802580:	75 14                	jne    802596 <alloc_block+0x412>
  802582:	83 ec 04             	sub    $0x4,%esp
  802585:	68 43 37 80 00       	push   $0x803743
  80258a:	6a 6e                	push   $0x6e
  80258c:	68 2b 37 80 00       	push   $0x80372b
  802591:	e8 8b 06 00 00       	call   802c21 <_panic>
  802596:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802599:	8b 40 02             	mov    0x2(%eax),%eax
  80259c:	85 c0                	test   %eax,%eax
  80259e:	74 11                	je     8025b1 <alloc_block+0x42d>
  8025a0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025a3:	8b 40 02             	mov    0x2(%eax),%eax
  8025a6:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8025a9:	8b 52 06             	mov    0x6(%edx),%edx
  8025ac:	89 50 06             	mov    %edx,0x6(%eax)
  8025af:	eb 14                	jmp    8025c5 <alloc_block+0x441>
  8025b1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025b4:	8b 40 06             	mov    0x6(%eax),%eax
  8025b7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8025ba:	c1 e2 04             	shl    $0x4,%edx
  8025bd:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8025c3:	89 02                	mov    %eax,(%edx)
  8025c5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025c8:	8b 40 06             	mov    0x6(%eax),%eax
  8025cb:	85 c0                	test   %eax,%eax
  8025cd:	74 11                	je     8025e0 <alloc_block+0x45c>
  8025cf:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025d2:	8b 40 06             	mov    0x6(%eax),%eax
  8025d5:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8025d8:	8b 52 02             	mov    0x2(%edx),%edx
  8025db:	89 50 02             	mov    %edx,0x2(%eax)
  8025de:	eb 14                	jmp    8025f4 <alloc_block+0x470>
  8025e0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025e3:	8b 40 02             	mov    0x2(%eax),%eax
  8025e6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8025e9:	c1 e2 04             	shl    $0x4,%edx
  8025ec:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8025f2:	89 02                	mov    %eax,(%edx)
  8025f4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025f7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8025fe:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802601:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802608:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80260b:	c1 e0 04             	shl    $0x4,%eax
  80260e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802613:	8b 00                	mov    (%eax),%eax
  802615:	8d 50 ff             	lea    -0x1(%eax),%edx
  802618:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80261b:	c1 e0 04             	shl    $0x4,%eax
  80261e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802623:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802625:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802628:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80262c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80262f:	83 c0 0a             	add    $0xa,%eax
  802632:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802635:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802638:	c9                   	leave  
  802639:	c3                   	ret    

0080263a <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80263a:	55                   	push   %ebp
  80263b:	89 e5                	mov    %esp,%ebp
  80263d:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802640:	8b 45 08             	mov    0x8(%ebp),%eax
  802643:	83 e8 0a             	sub    $0xa,%eax
  802646:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802649:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80264c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80264f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802652:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802656:	e9 1a 01 00 00       	jmp    802775 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80265b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80265e:	83 c0 0a             	add    $0xa,%eax
  802661:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802664:	ff 75 ec             	pushl  -0x14(%ebp)
  802667:	e8 e8 fa ff ff       	call   802154 <get_block_size>
  80266c:	83 c4 04             	add    $0x4,%esp
  80266f:	33 45 f4             	xor    -0xc(%ebp),%eax
  802672:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802675:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802678:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80267b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80267e:	8a 40 01             	mov    0x1(%eax),%al
  802681:	3c 01                	cmp    $0x1,%al
  802683:	0f 85 f9 00 00 00    	jne    802782 <free_block+0x148>
  802689:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80268c:	8a 10                	mov    (%eax),%dl
  80268e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802691:	8a 00                	mov    (%eax),%al
  802693:	38 c2                	cmp    %al,%dl
  802695:	0f 85 e7 00 00 00    	jne    802782 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80269b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80269e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8026a1:	73 06                	jae    8026a9 <free_block+0x6f>
  8026a3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026a6:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8026a9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8026ad:	75 17                	jne    8026c6 <free_block+0x8c>
  8026af:	83 ec 04             	sub    $0x4,%esp
  8026b2:	68 43 37 80 00       	push   $0x803743
  8026b7:	68 83 00 00 00       	push   $0x83
  8026bc:	68 2b 37 80 00       	push   $0x80372b
  8026c1:	e8 5b 05 00 00       	call   802c21 <_panic>
  8026c6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026c9:	8b 40 02             	mov    0x2(%eax),%eax
  8026cc:	85 c0                	test   %eax,%eax
  8026ce:	74 11                	je     8026e1 <free_block+0xa7>
  8026d0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026d3:	8b 40 02             	mov    0x2(%eax),%eax
  8026d6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8026d9:	8b 52 06             	mov    0x6(%edx),%edx
  8026dc:	89 50 06             	mov    %edx,0x6(%eax)
  8026df:	eb 19                	jmp    8026fa <free_block+0xc0>
  8026e1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026e4:	8a 00                	mov    (%eax),%al
  8026e6:	0f b6 d0             	movzbl %al,%edx
  8026e9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026ec:	8b 40 06             	mov    0x6(%eax),%eax
  8026ef:	c1 e2 04             	shl    $0x4,%edx
  8026f2:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8026f8:	89 02                	mov    %eax,(%edx)
  8026fa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026fd:	8b 40 06             	mov    0x6(%eax),%eax
  802700:	85 c0                	test   %eax,%eax
  802702:	74 11                	je     802715 <free_block+0xdb>
  802704:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802707:	8b 40 06             	mov    0x6(%eax),%eax
  80270a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80270d:	8b 52 02             	mov    0x2(%edx),%edx
  802710:	89 50 02             	mov    %edx,0x2(%eax)
  802713:	eb 19                	jmp    80272e <free_block+0xf4>
  802715:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802718:	8a 00                	mov    (%eax),%al
  80271a:	0f b6 d0             	movzbl %al,%edx
  80271d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802720:	8b 40 02             	mov    0x2(%eax),%eax
  802723:	c1 e2 04             	shl    $0x4,%edx
  802726:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80272c:	89 02                	mov    %eax,(%edx)
  80272e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802731:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802738:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80273b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802742:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802745:	8a 00                	mov    (%eax),%al
  802747:	0f b6 c0             	movzbl %al,%eax
  80274a:	89 c2                	mov    %eax,%edx
  80274c:	c1 e2 04             	shl    $0x4,%edx
  80274f:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802755:	8b 12                	mov    (%edx),%edx
  802757:	4a                   	dec    %edx
  802758:	c1 e0 04             	shl    $0x4,%eax
  80275b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802760:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802762:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802765:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802768:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80276b:	8a 00                	mov    (%eax),%al
  80276d:	8d 50 01             	lea    0x1(%eax),%edx
  802770:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802773:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802775:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802778:	8a 00                	mov    (%eax),%al
  80277a:	3c 0b                	cmp    $0xb,%al
  80277c:	0f 86 d9 fe ff ff    	jbe    80265b <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802782:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802785:	8a 00                	mov    (%eax),%al
  802787:	3c 0b                	cmp    $0xb,%al
  802789:	76 1c                	jbe    8027a7 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80278b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80278e:	83 c0 0a             	add    $0xa,%eax
  802791:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802794:	83 ec 0c             	sub    $0xc,%esp
  802797:	ff 75 e0             	pushl  -0x20(%ebp)
  80279a:	e8 b5 ed ff ff       	call   801554 <delete_buddy_space>
  80279f:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8027a2:	e9 af 00 00 00       	jmp    802856 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8027a7:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8027ab:	75 17                	jne    8027c4 <free_block+0x18a>
  8027ad:	83 ec 04             	sub    $0x4,%esp
  8027b0:	68 08 37 80 00       	push   $0x803708
  8027b5:	68 8d 00 00 00       	push   $0x8d
  8027ba:	68 2b 37 80 00       	push   $0x80372b
  8027bf:	e8 5d 04 00 00       	call   802c21 <_panic>
  8027c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027c7:	8a 00                	mov    (%eax),%al
  8027c9:	0f b6 c0             	movzbl %al,%eax
  8027cc:	c1 e0 04             	shl    $0x4,%eax
  8027cf:	05 60 40 80 00       	add    $0x804060,%eax
  8027d4:	8b 10                	mov    (%eax),%edx
  8027d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027d9:	89 50 02             	mov    %edx,0x2(%eax)
  8027dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027df:	8b 40 02             	mov    0x2(%eax),%eax
  8027e2:	85 c0                	test   %eax,%eax
  8027e4:	74 1a                	je     802800 <free_block+0x1c6>
  8027e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027e9:	8a 00                	mov    (%eax),%al
  8027eb:	0f b6 c0             	movzbl %al,%eax
  8027ee:	c1 e0 04             	shl    $0x4,%eax
  8027f1:	05 60 40 80 00       	add    $0x804060,%eax
  8027f6:	8b 00                	mov    (%eax),%eax
  8027f8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8027fb:	89 50 06             	mov    %edx,0x6(%eax)
  8027fe:	eb 16                	jmp    802816 <free_block+0x1dc>
  802800:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802803:	8a 00                	mov    (%eax),%al
  802805:	0f b6 c0             	movzbl %al,%eax
  802808:	c1 e0 04             	shl    $0x4,%eax
  80280b:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802811:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802814:	89 02                	mov    %eax,(%edx)
  802816:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802819:	8a 00                	mov    (%eax),%al
  80281b:	0f b6 c0             	movzbl %al,%eax
  80281e:	c1 e0 04             	shl    $0x4,%eax
  802821:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802827:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80282a:	89 02                	mov    %eax,(%edx)
  80282c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80282f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802836:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802839:	8a 00                	mov    (%eax),%al
  80283b:	0f b6 c0             	movzbl %al,%eax
  80283e:	89 c2                	mov    %eax,%edx
  802840:	c1 e2 04             	shl    $0x4,%edx
  802843:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802849:	8b 12                	mov    (%edx),%edx
  80284b:	42                   	inc    %edx
  80284c:	c1 e0 04             	shl    $0x4,%eax
  80284f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802854:	89 10                	mov    %edx,(%eax)
}
  802856:	90                   	nop
  802857:	c9                   	leave  
  802858:	c3                   	ret    

00802859 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802859:	55                   	push   %ebp
  80285a:	89 e5                	mov    %esp,%ebp
  80285c:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  80285f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802863:	75 13                	jne    802878 <realloc_block+0x1f>
  802865:	83 ec 0c             	sub    $0xc,%esp
  802868:	ff 75 0c             	pushl  0xc(%ebp)
  80286b:	e8 14 f9 ff ff       	call   802184 <alloc_block>
  802870:	83 c4 10             	add    $0x10,%esp
  802873:	e9 a7 03 00 00       	jmp    802c1f <realloc_block+0x3c6>
	if(newSize==0){
  802878:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80287c:	75 18                	jne    802896 <realloc_block+0x3d>
		free_block(va);
  80287e:	83 ec 0c             	sub    $0xc,%esp
  802881:	ff 75 08             	pushl  0x8(%ebp)
  802884:	e8 b1 fd ff ff       	call   80263a <free_block>
  802889:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80288c:	b8 00 00 00 00       	mov    $0x0,%eax
  802891:	e9 89 03 00 00       	jmp    802c1f <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802896:	8b 45 08             	mov    0x8(%ebp),%eax
  802899:	83 e8 0a             	sub    $0xa,%eax
  80289c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80289f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028a2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  8028a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028a8:	83 c0 0a             	add    $0xa,%eax
  8028ab:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  8028ae:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8028b5:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8028bc:	eb 1e                	jmp    8028dc <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  8028be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028c1:	ba 01 00 00 00       	mov    $0x1,%edx
  8028c6:	88 c1                	mov    %al,%cl
  8028c8:	d3 e2                	shl    %cl,%edx
  8028ca:	89 d0                	mov    %edx,%eax
  8028cc:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8028cf:	72 08                	jb     8028d9 <realloc_block+0x80>
			needed_level=i;
  8028d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028d4:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8028d7:	eb 09                	jmp    8028e2 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8028d9:	ff 45 f0             	incl   -0x10(%ebp)
  8028dc:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8028e0:	7e dc                	jle    8028be <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  8028e2:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8028e6:	75 0a                	jne    8028f2 <realloc_block+0x99>
  8028e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8028ed:	e9 2d 03 00 00       	jmp    802c1f <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  8028f2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028f5:	8a 00                	mov    (%eax),%al
  8028f7:	0f b6 c0             	movzbl %al,%eax
  8028fa:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8028fd:	0f 8c 0b 01 00 00    	jl     802a0e <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802903:	e9 ed 00 00 00       	jmp    8029f5 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802908:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80290b:	8a 00                	mov    (%eax),%al
  80290d:	0f b6 c0             	movzbl %al,%eax
  802910:	48                   	dec    %eax
  802911:	ba 01 00 00 00       	mov    $0x1,%edx
  802916:	88 c1                	mov    %al,%cl
  802918:	d3 e2                	shl    %cl,%edx
  80291a:	89 d0                	mov    %edx,%eax
  80291c:	33 45 e4             	xor    -0x1c(%ebp),%eax
  80291f:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802922:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802925:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802928:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80292b:	8a 00                	mov    (%eax),%al
  80292d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802930:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802933:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802935:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802938:	8a 10                	mov    (%eax),%dl
  80293a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80293d:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  80293f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802942:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802946:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80294a:	75 17                	jne    802963 <realloc_block+0x10a>
  80294c:	83 ec 04             	sub    $0x4,%esp
  80294f:	68 08 37 80 00       	push   $0x803708
  802954:	68 b4 00 00 00       	push   $0xb4
  802959:	68 2b 37 80 00       	push   $0x80372b
  80295e:	e8 be 02 00 00       	call   802c21 <_panic>
  802963:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802966:	8a 00                	mov    (%eax),%al
  802968:	0f b6 c0             	movzbl %al,%eax
  80296b:	c1 e0 04             	shl    $0x4,%eax
  80296e:	05 60 40 80 00       	add    $0x804060,%eax
  802973:	8b 10                	mov    (%eax),%edx
  802975:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802978:	89 50 02             	mov    %edx,0x2(%eax)
  80297b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80297e:	8b 40 02             	mov    0x2(%eax),%eax
  802981:	85 c0                	test   %eax,%eax
  802983:	74 1a                	je     80299f <realloc_block+0x146>
  802985:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802988:	8a 00                	mov    (%eax),%al
  80298a:	0f b6 c0             	movzbl %al,%eax
  80298d:	c1 e0 04             	shl    $0x4,%eax
  802990:	05 60 40 80 00       	add    $0x804060,%eax
  802995:	8b 00                	mov    (%eax),%eax
  802997:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80299a:	89 50 06             	mov    %edx,0x6(%eax)
  80299d:	eb 16                	jmp    8029b5 <realloc_block+0x15c>
  80299f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029a2:	8a 00                	mov    (%eax),%al
  8029a4:	0f b6 c0             	movzbl %al,%eax
  8029a7:	c1 e0 04             	shl    $0x4,%eax
  8029aa:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8029b0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029b3:	89 02                	mov    %eax,(%edx)
  8029b5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029b8:	8a 00                	mov    (%eax),%al
  8029ba:	0f b6 c0             	movzbl %al,%eax
  8029bd:	c1 e0 04             	shl    $0x4,%eax
  8029c0:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8029c6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029c9:	89 02                	mov    %eax,(%edx)
  8029cb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029ce:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029d5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029d8:	8a 00                	mov    (%eax),%al
  8029da:	0f b6 c0             	movzbl %al,%eax
  8029dd:	89 c2                	mov    %eax,%edx
  8029df:	c1 e2 04             	shl    $0x4,%edx
  8029e2:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8029e8:	8b 12                	mov    (%edx),%edx
  8029ea:	42                   	inc    %edx
  8029eb:	c1 e0 04             	shl    $0x4,%eax
  8029ee:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029f3:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8029f5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029f8:	8a 00                	mov    (%eax),%al
  8029fa:	0f b6 c0             	movzbl %al,%eax
  8029fd:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802a00:	0f 8f 02 ff ff ff    	jg     802908 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802a06:	8b 45 08             	mov    0x8(%ebp),%eax
  802a09:	e9 11 02 00 00       	jmp    802c1f <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802a0e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a11:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802a14:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a17:	8a 00                	mov    (%eax),%al
  802a19:	0f b6 c0             	movzbl %al,%eax
  802a1c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802a1f:	eb 42                	jmp    802a63 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802a21:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802a24:	ba 01 00 00 00       	mov    $0x1,%edx
  802a29:	88 c1                	mov    %al,%cl
  802a2b:	d3 e2                	shl    %cl,%edx
  802a2d:	89 d0                	mov    %edx,%eax
  802a2f:	33 45 ec             	xor    -0x14(%ebp),%eax
  802a32:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802a35:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a38:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802a3b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a3e:	8a 40 01             	mov    0x1(%eax),%al
  802a41:	3c 01                	cmp    $0x1,%al
  802a43:	75 26                	jne    802a6b <realloc_block+0x212>
  802a45:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a48:	8a 00                	mov    (%eax),%al
  802a4a:	0f b6 c0             	movzbl %al,%eax
  802a4d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802a50:	75 19                	jne    802a6b <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802a52:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a55:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802a58:	73 06                	jae    802a60 <realloc_block+0x207>
  802a5a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a5d:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802a60:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802a63:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802a66:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802a69:	7c b6                	jl     802a21 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802a6b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802a6e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802a71:	0f 85 56 01 00 00    	jne    802bcd <realloc_block+0x374>
		check_address=address;
  802a77:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a7a:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802a7d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a80:	8a 00                	mov    (%eax),%al
  802a82:	0f b6 c0             	movzbl %al,%eax
  802a85:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802a88:	e9 e4 00 00 00       	jmp    802b71 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802a8d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802a90:	ba 01 00 00 00       	mov    $0x1,%edx
  802a95:	88 c1                	mov    %al,%cl
  802a97:	d3 e2                	shl    %cl,%edx
  802a99:	89 d0                	mov    %edx,%eax
  802a9b:	33 45 ec             	xor    -0x14(%ebp),%eax
  802a9e:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802aa1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802aa4:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802aa7:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802aab:	75 17                	jne    802ac4 <realloc_block+0x26b>
  802aad:	83 ec 04             	sub    $0x4,%esp
  802ab0:	68 43 37 80 00       	push   $0x803743
  802ab5:	68 ca 00 00 00       	push   $0xca
  802aba:	68 2b 37 80 00       	push   $0x80372b
  802abf:	e8 5d 01 00 00       	call   802c21 <_panic>
  802ac4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ac7:	8b 40 02             	mov    0x2(%eax),%eax
  802aca:	85 c0                	test   %eax,%eax
  802acc:	74 11                	je     802adf <realloc_block+0x286>
  802ace:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ad1:	8b 40 02             	mov    0x2(%eax),%eax
  802ad4:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802ad7:	8b 52 06             	mov    0x6(%edx),%edx
  802ada:	89 50 06             	mov    %edx,0x6(%eax)
  802add:	eb 19                	jmp    802af8 <realloc_block+0x29f>
  802adf:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ae2:	8a 00                	mov    (%eax),%al
  802ae4:	0f b6 d0             	movzbl %al,%edx
  802ae7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802aea:	8b 40 06             	mov    0x6(%eax),%eax
  802aed:	c1 e2 04             	shl    $0x4,%edx
  802af0:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802af6:	89 02                	mov    %eax,(%edx)
  802af8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802afb:	8b 40 06             	mov    0x6(%eax),%eax
  802afe:	85 c0                	test   %eax,%eax
  802b00:	74 11                	je     802b13 <realloc_block+0x2ba>
  802b02:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b05:	8b 40 06             	mov    0x6(%eax),%eax
  802b08:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802b0b:	8b 52 02             	mov    0x2(%edx),%edx
  802b0e:	89 50 02             	mov    %edx,0x2(%eax)
  802b11:	eb 19                	jmp    802b2c <realloc_block+0x2d3>
  802b13:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b16:	8a 00                	mov    (%eax),%al
  802b18:	0f b6 d0             	movzbl %al,%edx
  802b1b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b1e:	8b 40 02             	mov    0x2(%eax),%eax
  802b21:	c1 e2 04             	shl    $0x4,%edx
  802b24:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802b2a:	89 02                	mov    %eax,(%edx)
  802b2c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b2f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802b36:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b39:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b40:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b43:	8a 00                	mov    (%eax),%al
  802b45:	0f b6 c0             	movzbl %al,%eax
  802b48:	89 c2                	mov    %eax,%edx
  802b4a:	c1 e2 04             	shl    $0x4,%edx
  802b4d:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802b53:	8b 12                	mov    (%edx),%edx
  802b55:	4a                   	dec    %edx
  802b56:	c1 e0 04             	shl    $0x4,%eax
  802b59:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b5e:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802b60:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b63:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802b66:	73 06                	jae    802b6e <realloc_block+0x315>
  802b68:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b6b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802b6e:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802b71:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802b74:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b77:	0f 8c 10 ff ff ff    	jl     802a8d <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802b7d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b80:	83 c0 0a             	add    $0xa,%eax
  802b83:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802b86:	8b 45 08             	mov    0x8(%ebp),%eax
  802b89:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802b8c:	74 23                	je     802bb1 <realloc_block+0x358>
  802b8e:	83 ec 0c             	sub    $0xc,%esp
  802b91:	ff 75 08             	pushl  0x8(%ebp)
  802b94:	e8 bb f5 ff ff       	call   802154 <get_block_size>
  802b99:	83 c4 10             	add    $0x10,%esp
  802b9c:	83 e8 0a             	sub    $0xa,%eax
  802b9f:	83 ec 04             	sub    $0x4,%esp
  802ba2:	50                   	push   %eax
  802ba3:	ff 75 08             	pushl  0x8(%ebp)
  802ba6:	ff 75 c0             	pushl  -0x40(%ebp)
  802ba9:	e8 c9 e2 ff ff       	call   800e77 <memmove>
  802bae:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802bb1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bb4:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802bb7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bba:	88 c2                	mov    %al,%dl
  802bbc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802bbf:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802bc1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802bc4:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802bc8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bcb:	eb 52                	jmp    802c1f <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802bcd:	83 ec 0c             	sub    $0xc,%esp
  802bd0:	ff 75 0c             	pushl  0xc(%ebp)
  802bd3:	e8 ac f5 ff ff       	call   802184 <alloc_block>
  802bd8:	83 c4 10             	add    $0x10,%esp
  802bdb:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802bde:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802be2:	74 36                	je     802c1a <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802be4:	83 ec 0c             	sub    $0xc,%esp
  802be7:	ff 75 08             	pushl  0x8(%ebp)
  802bea:	e8 65 f5 ff ff       	call   802154 <get_block_size>
  802bef:	83 c4 10             	add    $0x10,%esp
  802bf2:	83 e8 0a             	sub    $0xa,%eax
  802bf5:	83 ec 04             	sub    $0x4,%esp
  802bf8:	50                   	push   %eax
  802bf9:	ff 75 08             	pushl  0x8(%ebp)
  802bfc:	ff 75 b8             	pushl  -0x48(%ebp)
  802bff:	e8 fb e1 ff ff       	call   800dff <memcpy>
  802c04:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802c07:	83 ec 0c             	sub    $0xc,%esp
  802c0a:	ff 75 08             	pushl  0x8(%ebp)
  802c0d:	e8 28 fa ff ff       	call   80263a <free_block>
  802c12:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802c15:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802c18:	eb 05                	jmp    802c1f <realloc_block+0x3c6>
	}
	return NULL;
  802c1a:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802c1f:	c9                   	leave  
  802c20:	c3                   	ret    

00802c21 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802c21:	55                   	push   %ebp
  802c22:	89 e5                	mov    %esp,%ebp
  802c24:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802c27:	8d 45 10             	lea    0x10(%ebp),%eax
  802c2a:	83 c0 04             	add    $0x4,%eax
  802c2d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802c30:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802c35:	85 c0                	test   %eax,%eax
  802c37:	74 16                	je     802c4f <_panic+0x2e>
		cprintf("%s: ", argv0);
  802c39:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802c3e:	83 ec 08             	sub    $0x8,%esp
  802c41:	50                   	push   %eax
  802c42:	68 64 37 80 00       	push   $0x803764
  802c47:	e8 49 d8 ff ff       	call   800495 <cprintf>
  802c4c:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802c4f:	a1 04 40 80 00       	mov    0x804004,%eax
  802c54:	83 ec 0c             	sub    $0xc,%esp
  802c57:	ff 75 0c             	pushl  0xc(%ebp)
  802c5a:	ff 75 08             	pushl  0x8(%ebp)
  802c5d:	50                   	push   %eax
  802c5e:	68 6c 37 80 00       	push   $0x80376c
  802c63:	6a 74                	push   $0x74
  802c65:	e8 58 d8 ff ff       	call   8004c2 <cprintf_colored>
  802c6a:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802c6d:	8b 45 10             	mov    0x10(%ebp),%eax
  802c70:	83 ec 08             	sub    $0x8,%esp
  802c73:	ff 75 f4             	pushl  -0xc(%ebp)
  802c76:	50                   	push   %eax
  802c77:	e8 aa d7 ff ff       	call   800426 <vcprintf>
  802c7c:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802c7f:	83 ec 08             	sub    $0x8,%esp
  802c82:	6a 00                	push   $0x0
  802c84:	68 94 37 80 00       	push   $0x803794
  802c89:	e8 98 d7 ff ff       	call   800426 <vcprintf>
  802c8e:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802c91:	e8 11 d7 ff ff       	call   8003a7 <exit>

	// should not return here
	while (1) ;
  802c96:	eb fe                	jmp    802c96 <_panic+0x75>

00802c98 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802c98:	55                   	push   %ebp
  802c99:	89 e5                	mov    %esp,%ebp
  802c9b:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802c9e:	a1 20 40 80 00       	mov    0x804020,%eax
  802ca3:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802ca9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cac:	39 c2                	cmp    %eax,%edx
  802cae:	74 14                	je     802cc4 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802cb0:	83 ec 04             	sub    $0x4,%esp
  802cb3:	68 98 37 80 00       	push   $0x803798
  802cb8:	6a 26                	push   $0x26
  802cba:	68 e4 37 80 00       	push   $0x8037e4
  802cbf:	e8 5d ff ff ff       	call   802c21 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802cc4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802ccb:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802cd2:	e9 c5 00 00 00       	jmp    802d9c <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802cd7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cda:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802ce1:	8b 45 08             	mov    0x8(%ebp),%eax
  802ce4:	01 d0                	add    %edx,%eax
  802ce6:	8b 00                	mov    (%eax),%eax
  802ce8:	85 c0                	test   %eax,%eax
  802cea:	75 08                	jne    802cf4 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802cec:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802cef:	e9 a5 00 00 00       	jmp    802d99 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802cf4:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802cfb:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802d02:	eb 69                	jmp    802d6d <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802d04:	a1 20 40 80 00       	mov    0x804020,%eax
  802d09:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802d0f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802d12:	89 d0                	mov    %edx,%eax
  802d14:	01 c0                	add    %eax,%eax
  802d16:	01 d0                	add    %edx,%eax
  802d18:	c1 e0 03             	shl    $0x3,%eax
  802d1b:	01 c8                	add    %ecx,%eax
  802d1d:	8a 40 04             	mov    0x4(%eax),%al
  802d20:	84 c0                	test   %al,%al
  802d22:	75 46                	jne    802d6a <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802d24:	a1 20 40 80 00       	mov    0x804020,%eax
  802d29:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802d2f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802d32:	89 d0                	mov    %edx,%eax
  802d34:	01 c0                	add    %eax,%eax
  802d36:	01 d0                	add    %edx,%eax
  802d38:	c1 e0 03             	shl    $0x3,%eax
  802d3b:	01 c8                	add    %ecx,%eax
  802d3d:	8b 00                	mov    (%eax),%eax
  802d3f:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802d42:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802d45:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802d4a:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802d4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d4f:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802d56:	8b 45 08             	mov    0x8(%ebp),%eax
  802d59:	01 c8                	add    %ecx,%eax
  802d5b:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802d5d:	39 c2                	cmp    %eax,%edx
  802d5f:	75 09                	jne    802d6a <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802d61:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802d68:	eb 15                	jmp    802d7f <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802d6a:	ff 45 e8             	incl   -0x18(%ebp)
  802d6d:	a1 20 40 80 00       	mov    0x804020,%eax
  802d72:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802d78:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d7b:	39 c2                	cmp    %eax,%edx
  802d7d:	77 85                	ja     802d04 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802d7f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802d83:	75 14                	jne    802d99 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802d85:	83 ec 04             	sub    $0x4,%esp
  802d88:	68 f0 37 80 00       	push   $0x8037f0
  802d8d:	6a 3a                	push   $0x3a
  802d8f:	68 e4 37 80 00       	push   $0x8037e4
  802d94:	e8 88 fe ff ff       	call   802c21 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802d99:	ff 45 f0             	incl   -0x10(%ebp)
  802d9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d9f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802da2:	0f 8c 2f ff ff ff    	jl     802cd7 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802da8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802daf:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802db6:	eb 26                	jmp    802dde <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802db8:	a1 20 40 80 00       	mov    0x804020,%eax
  802dbd:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802dc3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802dc6:	89 d0                	mov    %edx,%eax
  802dc8:	01 c0                	add    %eax,%eax
  802dca:	01 d0                	add    %edx,%eax
  802dcc:	c1 e0 03             	shl    $0x3,%eax
  802dcf:	01 c8                	add    %ecx,%eax
  802dd1:	8a 40 04             	mov    0x4(%eax),%al
  802dd4:	3c 01                	cmp    $0x1,%al
  802dd6:	75 03                	jne    802ddb <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802dd8:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802ddb:	ff 45 e0             	incl   -0x20(%ebp)
  802dde:	a1 20 40 80 00       	mov    0x804020,%eax
  802de3:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802de9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802dec:	39 c2                	cmp    %eax,%edx
  802dee:	77 c8                	ja     802db8 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802df0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802df3:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802df6:	74 14                	je     802e0c <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802df8:	83 ec 04             	sub    $0x4,%esp
  802dfb:	68 44 38 80 00       	push   $0x803844
  802e00:	6a 44                	push   $0x44
  802e02:	68 e4 37 80 00       	push   $0x8037e4
  802e07:	e8 15 fe ff ff       	call   802c21 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802e0c:	90                   	nop
  802e0d:	c9                   	leave  
  802e0e:	c3                   	ret    
  802e0f:	90                   	nop

00802e10 <__udivdi3>:
  802e10:	55                   	push   %ebp
  802e11:	57                   	push   %edi
  802e12:	56                   	push   %esi
  802e13:	53                   	push   %ebx
  802e14:	83 ec 1c             	sub    $0x1c,%esp
  802e17:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802e1b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802e1f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802e23:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802e27:	89 ca                	mov    %ecx,%edx
  802e29:	89 f8                	mov    %edi,%eax
  802e2b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802e2f:	85 f6                	test   %esi,%esi
  802e31:	75 2d                	jne    802e60 <__udivdi3+0x50>
  802e33:	39 cf                	cmp    %ecx,%edi
  802e35:	77 65                	ja     802e9c <__udivdi3+0x8c>
  802e37:	89 fd                	mov    %edi,%ebp
  802e39:	85 ff                	test   %edi,%edi
  802e3b:	75 0b                	jne    802e48 <__udivdi3+0x38>
  802e3d:	b8 01 00 00 00       	mov    $0x1,%eax
  802e42:	31 d2                	xor    %edx,%edx
  802e44:	f7 f7                	div    %edi
  802e46:	89 c5                	mov    %eax,%ebp
  802e48:	31 d2                	xor    %edx,%edx
  802e4a:	89 c8                	mov    %ecx,%eax
  802e4c:	f7 f5                	div    %ebp
  802e4e:	89 c1                	mov    %eax,%ecx
  802e50:	89 d8                	mov    %ebx,%eax
  802e52:	f7 f5                	div    %ebp
  802e54:	89 cf                	mov    %ecx,%edi
  802e56:	89 fa                	mov    %edi,%edx
  802e58:	83 c4 1c             	add    $0x1c,%esp
  802e5b:	5b                   	pop    %ebx
  802e5c:	5e                   	pop    %esi
  802e5d:	5f                   	pop    %edi
  802e5e:	5d                   	pop    %ebp
  802e5f:	c3                   	ret    
  802e60:	39 ce                	cmp    %ecx,%esi
  802e62:	77 28                	ja     802e8c <__udivdi3+0x7c>
  802e64:	0f bd fe             	bsr    %esi,%edi
  802e67:	83 f7 1f             	xor    $0x1f,%edi
  802e6a:	75 40                	jne    802eac <__udivdi3+0x9c>
  802e6c:	39 ce                	cmp    %ecx,%esi
  802e6e:	72 0a                	jb     802e7a <__udivdi3+0x6a>
  802e70:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802e74:	0f 87 9e 00 00 00    	ja     802f18 <__udivdi3+0x108>
  802e7a:	b8 01 00 00 00       	mov    $0x1,%eax
  802e7f:	89 fa                	mov    %edi,%edx
  802e81:	83 c4 1c             	add    $0x1c,%esp
  802e84:	5b                   	pop    %ebx
  802e85:	5e                   	pop    %esi
  802e86:	5f                   	pop    %edi
  802e87:	5d                   	pop    %ebp
  802e88:	c3                   	ret    
  802e89:	8d 76 00             	lea    0x0(%esi),%esi
  802e8c:	31 ff                	xor    %edi,%edi
  802e8e:	31 c0                	xor    %eax,%eax
  802e90:	89 fa                	mov    %edi,%edx
  802e92:	83 c4 1c             	add    $0x1c,%esp
  802e95:	5b                   	pop    %ebx
  802e96:	5e                   	pop    %esi
  802e97:	5f                   	pop    %edi
  802e98:	5d                   	pop    %ebp
  802e99:	c3                   	ret    
  802e9a:	66 90                	xchg   %ax,%ax
  802e9c:	89 d8                	mov    %ebx,%eax
  802e9e:	f7 f7                	div    %edi
  802ea0:	31 ff                	xor    %edi,%edi
  802ea2:	89 fa                	mov    %edi,%edx
  802ea4:	83 c4 1c             	add    $0x1c,%esp
  802ea7:	5b                   	pop    %ebx
  802ea8:	5e                   	pop    %esi
  802ea9:	5f                   	pop    %edi
  802eaa:	5d                   	pop    %ebp
  802eab:	c3                   	ret    
  802eac:	bd 20 00 00 00       	mov    $0x20,%ebp
  802eb1:	89 eb                	mov    %ebp,%ebx
  802eb3:	29 fb                	sub    %edi,%ebx
  802eb5:	89 f9                	mov    %edi,%ecx
  802eb7:	d3 e6                	shl    %cl,%esi
  802eb9:	89 c5                	mov    %eax,%ebp
  802ebb:	88 d9                	mov    %bl,%cl
  802ebd:	d3 ed                	shr    %cl,%ebp
  802ebf:	89 e9                	mov    %ebp,%ecx
  802ec1:	09 f1                	or     %esi,%ecx
  802ec3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802ec7:	89 f9                	mov    %edi,%ecx
  802ec9:	d3 e0                	shl    %cl,%eax
  802ecb:	89 c5                	mov    %eax,%ebp
  802ecd:	89 d6                	mov    %edx,%esi
  802ecf:	88 d9                	mov    %bl,%cl
  802ed1:	d3 ee                	shr    %cl,%esi
  802ed3:	89 f9                	mov    %edi,%ecx
  802ed5:	d3 e2                	shl    %cl,%edx
  802ed7:	8b 44 24 08          	mov    0x8(%esp),%eax
  802edb:	88 d9                	mov    %bl,%cl
  802edd:	d3 e8                	shr    %cl,%eax
  802edf:	09 c2                	or     %eax,%edx
  802ee1:	89 d0                	mov    %edx,%eax
  802ee3:	89 f2                	mov    %esi,%edx
  802ee5:	f7 74 24 0c          	divl   0xc(%esp)
  802ee9:	89 d6                	mov    %edx,%esi
  802eeb:	89 c3                	mov    %eax,%ebx
  802eed:	f7 e5                	mul    %ebp
  802eef:	39 d6                	cmp    %edx,%esi
  802ef1:	72 19                	jb     802f0c <__udivdi3+0xfc>
  802ef3:	74 0b                	je     802f00 <__udivdi3+0xf0>
  802ef5:	89 d8                	mov    %ebx,%eax
  802ef7:	31 ff                	xor    %edi,%edi
  802ef9:	e9 58 ff ff ff       	jmp    802e56 <__udivdi3+0x46>
  802efe:	66 90                	xchg   %ax,%ax
  802f00:	8b 54 24 08          	mov    0x8(%esp),%edx
  802f04:	89 f9                	mov    %edi,%ecx
  802f06:	d3 e2                	shl    %cl,%edx
  802f08:	39 c2                	cmp    %eax,%edx
  802f0a:	73 e9                	jae    802ef5 <__udivdi3+0xe5>
  802f0c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802f0f:	31 ff                	xor    %edi,%edi
  802f11:	e9 40 ff ff ff       	jmp    802e56 <__udivdi3+0x46>
  802f16:	66 90                	xchg   %ax,%ax
  802f18:	31 c0                	xor    %eax,%eax
  802f1a:	e9 37 ff ff ff       	jmp    802e56 <__udivdi3+0x46>
  802f1f:	90                   	nop

00802f20 <__umoddi3>:
  802f20:	55                   	push   %ebp
  802f21:	57                   	push   %edi
  802f22:	56                   	push   %esi
  802f23:	53                   	push   %ebx
  802f24:	83 ec 1c             	sub    $0x1c,%esp
  802f27:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802f2b:	8b 74 24 34          	mov    0x34(%esp),%esi
  802f2f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802f33:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802f37:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802f3b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802f3f:	89 f3                	mov    %esi,%ebx
  802f41:	89 fa                	mov    %edi,%edx
  802f43:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802f47:	89 34 24             	mov    %esi,(%esp)
  802f4a:	85 c0                	test   %eax,%eax
  802f4c:	75 1a                	jne    802f68 <__umoddi3+0x48>
  802f4e:	39 f7                	cmp    %esi,%edi
  802f50:	0f 86 a2 00 00 00    	jbe    802ff8 <__umoddi3+0xd8>
  802f56:	89 c8                	mov    %ecx,%eax
  802f58:	89 f2                	mov    %esi,%edx
  802f5a:	f7 f7                	div    %edi
  802f5c:	89 d0                	mov    %edx,%eax
  802f5e:	31 d2                	xor    %edx,%edx
  802f60:	83 c4 1c             	add    $0x1c,%esp
  802f63:	5b                   	pop    %ebx
  802f64:	5e                   	pop    %esi
  802f65:	5f                   	pop    %edi
  802f66:	5d                   	pop    %ebp
  802f67:	c3                   	ret    
  802f68:	39 f0                	cmp    %esi,%eax
  802f6a:	0f 87 ac 00 00 00    	ja     80301c <__umoddi3+0xfc>
  802f70:	0f bd e8             	bsr    %eax,%ebp
  802f73:	83 f5 1f             	xor    $0x1f,%ebp
  802f76:	0f 84 ac 00 00 00    	je     803028 <__umoddi3+0x108>
  802f7c:	bf 20 00 00 00       	mov    $0x20,%edi
  802f81:	29 ef                	sub    %ebp,%edi
  802f83:	89 fe                	mov    %edi,%esi
  802f85:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802f89:	89 e9                	mov    %ebp,%ecx
  802f8b:	d3 e0                	shl    %cl,%eax
  802f8d:	89 d7                	mov    %edx,%edi
  802f8f:	89 f1                	mov    %esi,%ecx
  802f91:	d3 ef                	shr    %cl,%edi
  802f93:	09 c7                	or     %eax,%edi
  802f95:	89 e9                	mov    %ebp,%ecx
  802f97:	d3 e2                	shl    %cl,%edx
  802f99:	89 14 24             	mov    %edx,(%esp)
  802f9c:	89 d8                	mov    %ebx,%eax
  802f9e:	d3 e0                	shl    %cl,%eax
  802fa0:	89 c2                	mov    %eax,%edx
  802fa2:	8b 44 24 08          	mov    0x8(%esp),%eax
  802fa6:	d3 e0                	shl    %cl,%eax
  802fa8:	89 44 24 04          	mov    %eax,0x4(%esp)
  802fac:	8b 44 24 08          	mov    0x8(%esp),%eax
  802fb0:	89 f1                	mov    %esi,%ecx
  802fb2:	d3 e8                	shr    %cl,%eax
  802fb4:	09 d0                	or     %edx,%eax
  802fb6:	d3 eb                	shr    %cl,%ebx
  802fb8:	89 da                	mov    %ebx,%edx
  802fba:	f7 f7                	div    %edi
  802fbc:	89 d3                	mov    %edx,%ebx
  802fbe:	f7 24 24             	mull   (%esp)
  802fc1:	89 c6                	mov    %eax,%esi
  802fc3:	89 d1                	mov    %edx,%ecx
  802fc5:	39 d3                	cmp    %edx,%ebx
  802fc7:	0f 82 87 00 00 00    	jb     803054 <__umoddi3+0x134>
  802fcd:	0f 84 91 00 00 00    	je     803064 <__umoddi3+0x144>
  802fd3:	8b 54 24 04          	mov    0x4(%esp),%edx
  802fd7:	29 f2                	sub    %esi,%edx
  802fd9:	19 cb                	sbb    %ecx,%ebx
  802fdb:	89 d8                	mov    %ebx,%eax
  802fdd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802fe1:	d3 e0                	shl    %cl,%eax
  802fe3:	89 e9                	mov    %ebp,%ecx
  802fe5:	d3 ea                	shr    %cl,%edx
  802fe7:	09 d0                	or     %edx,%eax
  802fe9:	89 e9                	mov    %ebp,%ecx
  802feb:	d3 eb                	shr    %cl,%ebx
  802fed:	89 da                	mov    %ebx,%edx
  802fef:	83 c4 1c             	add    $0x1c,%esp
  802ff2:	5b                   	pop    %ebx
  802ff3:	5e                   	pop    %esi
  802ff4:	5f                   	pop    %edi
  802ff5:	5d                   	pop    %ebp
  802ff6:	c3                   	ret    
  802ff7:	90                   	nop
  802ff8:	89 fd                	mov    %edi,%ebp
  802ffa:	85 ff                	test   %edi,%edi
  802ffc:	75 0b                	jne    803009 <__umoddi3+0xe9>
  802ffe:	b8 01 00 00 00       	mov    $0x1,%eax
  803003:	31 d2                	xor    %edx,%edx
  803005:	f7 f7                	div    %edi
  803007:	89 c5                	mov    %eax,%ebp
  803009:	89 f0                	mov    %esi,%eax
  80300b:	31 d2                	xor    %edx,%edx
  80300d:	f7 f5                	div    %ebp
  80300f:	89 c8                	mov    %ecx,%eax
  803011:	f7 f5                	div    %ebp
  803013:	89 d0                	mov    %edx,%eax
  803015:	e9 44 ff ff ff       	jmp    802f5e <__umoddi3+0x3e>
  80301a:	66 90                	xchg   %ax,%ax
  80301c:	89 c8                	mov    %ecx,%eax
  80301e:	89 f2                	mov    %esi,%edx
  803020:	83 c4 1c             	add    $0x1c,%esp
  803023:	5b                   	pop    %ebx
  803024:	5e                   	pop    %esi
  803025:	5f                   	pop    %edi
  803026:	5d                   	pop    %ebp
  803027:	c3                   	ret    
  803028:	3b 04 24             	cmp    (%esp),%eax
  80302b:	72 06                	jb     803033 <__umoddi3+0x113>
  80302d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803031:	77 0f                	ja     803042 <__umoddi3+0x122>
  803033:	89 f2                	mov    %esi,%edx
  803035:	29 f9                	sub    %edi,%ecx
  803037:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80303b:	89 14 24             	mov    %edx,(%esp)
  80303e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803042:	8b 44 24 04          	mov    0x4(%esp),%eax
  803046:	8b 14 24             	mov    (%esp),%edx
  803049:	83 c4 1c             	add    $0x1c,%esp
  80304c:	5b                   	pop    %ebx
  80304d:	5e                   	pop    %esi
  80304e:	5f                   	pop    %edi
  80304f:	5d                   	pop    %ebp
  803050:	c3                   	ret    
  803051:	8d 76 00             	lea    0x0(%esi),%esi
  803054:	2b 04 24             	sub    (%esp),%eax
  803057:	19 fa                	sbb    %edi,%edx
  803059:	89 d1                	mov    %edx,%ecx
  80305b:	89 c6                	mov    %eax,%esi
  80305d:	e9 71 ff ff ff       	jmp    802fd3 <__umoddi3+0xb3>
  803062:	66 90                	xchg   %ax,%ax
  803064:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803068:	72 ea                	jb     803054 <__umoddi3+0x134>
  80306a:	89 d9                	mov    %ebx,%ecx
  80306c:	e9 62 ff ff ff       	jmp    802fd3 <__umoddi3+0xb3>
