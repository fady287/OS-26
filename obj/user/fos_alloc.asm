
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
  80005c:	68 20 31 80 00       	push   $0x803120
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
  8000b9:	68 33 31 80 00       	push   $0x803133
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
  80010f:	68 33 31 80 00       	push   $0x803133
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
  800144:	e8 91 1d 00 00       	call   801eda <sys_getenvindex>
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
  8001b5:	bb bb 32 80 00       	mov    $0x8032bb,%ebx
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
  8001ed:	e8 e8 1e 00 00       	call   8020da <sys_utilities>
  8001f2:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001f5:	e8 68 1a 00 00       	call   801c62 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001fa:	83 ec 0c             	sub    $0xc,%esp
  8001fd:	68 58 31 80 00       	push   $0x803158
  800202:	e8 8e 02 00 00       	call   800495 <cprintf>
  800207:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80020a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80020d:	85 c0                	test   %eax,%eax
  80020f:	74 58                	je     800269 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800211:	e8 e2 1e 00 00       	call   8020f8 <sys_get_optimal_num_faults>
  800216:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800219:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80021f:	bb 1f 33 80 00       	mov    $0x80331f,%ebx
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
  80024c:	e8 89 1e 00 00       	call   8020da <sys_utilities>
  800251:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800254:	83 ec 08             	sub    $0x8,%esp
  800257:	ff 75 dc             	pushl  -0x24(%ebp)
  80025a:	68 80 31 80 00       	push   $0x803180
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
  800284:	68 a4 31 80 00       	push   $0x8031a4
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
  8002b5:	68 d0 31 80 00       	push   $0x8031d0
  8002ba:	e8 d6 01 00 00       	call   800495 <cprintf>
  8002bf:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002c2:	a1 20 40 80 00       	mov    0x804020,%eax
  8002c7:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8002cd:	83 ec 08             	sub    $0x8,%esp
  8002d0:	50                   	push   %eax
  8002d1:	68 2d 32 80 00       	push   $0x80322d
  8002d6:	e8 ba 01 00 00       	call   800495 <cprintf>
  8002db:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8002de:	83 ec 0c             	sub    $0xc,%esp
  8002e1:	68 46 32 80 00       	push   $0x803246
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
  800310:	68 62 32 80 00       	push   $0x803262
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
  800329:	68 71 32 80 00       	push   $0x803271
  80032e:	e8 62 01 00 00       	call   800495 <cprintf>
  800333:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800336:	a1 20 40 80 00       	mov    0x804020,%eax
  80033b:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800341:	83 ec 08             	sub    $0x8,%esp
  800344:	50                   	push   %eax
  800345:	68 78 32 80 00       	push   $0x803278
  80034a:	e8 46 01 00 00       	call   800495 <cprintf>
  80034f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800352:	a1 20 40 80 00       	mov    0x804020,%eax
  800357:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  80035d:	83 ec 08             	sub    $0x8,%esp
  800360:	50                   	push   %eax
  800361:	68 98 32 80 00       	push   $0x803298
  800366:	e8 2a 01 00 00       	call   800495 <cprintf>
  80036b:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80036e:	83 ec 0c             	sub    $0xc,%esp
  800371:	68 58 31 80 00       	push   $0x803158
  800376:	e8 1a 01 00 00       	call   800495 <cprintf>
  80037b:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80037e:	e8 f9 18 00 00       	call   801c7c <sys_unlock_cons>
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
  80039c:	e8 05 1b 00 00       	call   801ea6 <sys_destroy_env>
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
  8003ad:	e8 5a 1b 00 00       	call   801f0c <sys_exit_env>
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
  800400:	e8 19 18 00 00       	call   801c1e <sys_cputs>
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
  80047e:	e8 9b 17 00 00       	call   801c1e <sys_cputs>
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
  80050d:	e8 50 17 00 00       	call   801c62 <sys_lock_cons>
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
  80052d:	e8 4a 17 00 00       	call   801c7c <sys_unlock_cons>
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
  800577:	e8 30 29 00 00       	call   802eac <__udivdi3>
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
  8005c7:	e8 f0 29 00 00       	call   802fbc <__umoddi3>
  8005cc:	83 c4 10             	add    $0x10,%esp
  8005cf:	05 b4 35 80 00       	add    $0x8035b4,%eax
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
  800722:	8b 04 85 d8 35 80 00 	mov    0x8035d8(,%eax,4),%eax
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
  800803:	8b 34 9d 20 34 80 00 	mov    0x803420(,%ebx,4),%esi
  80080a:	85 f6                	test   %esi,%esi
  80080c:	75 19                	jne    800827 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80080e:	53                   	push   %ebx
  80080f:	68 c5 35 80 00       	push   $0x8035c5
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
  800828:	68 ce 35 80 00       	push   $0x8035ce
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
  800855:	be d1 35 80 00       	mov    $0x8035d1,%esi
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
  801389:	e8 d8 0d 00 00       	call   802166 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  80138e:	e8 82 0c 00 00       	call   802015 <sys_get_uheap_strategy>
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
  8013ee:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8013f5:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8013fa:	74 1d                	je     801419 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8013fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ff:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801406:	8b 55 08             	mov    0x8(%ebp),%edx
  801409:	8b 14 95 a0 41 98 00 	mov    0x9841a0(,%edx,4),%edx
  801410:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
  801417:	eb 0f                	jmp    801428 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801419:	8b 45 08             	mov    0x8(%ebp),%eax
  80141c:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801423:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801428:	8b 45 08             	mov    0x8(%ebp),%eax
  80142b:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801432:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801437:	74 1d                	je     801456 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801439:	8b 45 08             	mov    0x8(%ebp),%eax
  80143c:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801443:	8b 55 08             	mov    0x8(%ebp),%edx
  801446:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  80144d:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801454:	eb 0f                	jmp    801465 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801456:	8b 45 08             	mov    0x8(%ebp),%eax
  801459:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801460:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801465:	8b 45 08             	mov    0x8(%ebp),%eax
  801468:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  80146f:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801473:	8b 45 08             	mov    0x8(%ebp),%eax
  801476:	c7 04 85 a0 41 98 00 	movl   $0xa0000000,0x9841a0(,%eax,4)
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
  80148d:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)

    if (idxafter == UMAXXING)
  801494:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  80149b:	75 1a                	jne    8014b7 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  80149d:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8014a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a6:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        UFirstGap = curgap;
  8014ad:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b0:	a3 08 40 80 00       	mov    %eax,0x804008
  8014b5:	eb 21                	jmp    8014d8 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8014b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ba:	8b 14 85 80 41 90 00 	mov    0x904180(,%eax,4),%edx
  8014c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c4:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        unext[idxafter] = curgap;
  8014cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014d1:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8014d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014db:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8014e2:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8014e7:	74 16                	je     8014ff <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8014e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ec:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8014f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014f6:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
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
  801544:	c7 04 85 c0 41 a0 00 	movl   $0x1,0xa041c0(,%eax,4)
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
  80156b:	c7 04 85 c0 41 a0 00 	movl   $0x0,0xa041c0(,%eax,4)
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
  8015b5:	e8 66 0c 00 00       	call   802220 <alloc_block>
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
  80160f:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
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
  80162f:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801636:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801639:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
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
  80164d:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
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
  801670:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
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
  801694:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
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
  8016b4:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8016bb:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8016be:	83 ec 0c             	sub    $0xc,%esp
  8016c1:	ff 75 f0             	pushl  -0x10(%ebp)
  8016c4:	e8 1f fd ff ff       	call   8013e8 <uremgap>
  8016c9:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8016cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016cf:	8b 55 08             	mov    0x8(%ebp),%edx
  8016d2:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		usz[newadd] = newsz;
  8016d9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8016dc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8016df:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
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
  801700:	e8 45 0a 00 00       	call   80214a <sys_allocate_user_mem>
  801705:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801708:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80170b:	e9 bf 00 00 00       	jmp    8017cf <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801710:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801717:	74 51                	je     80176a <malloc+0x1e3>
  801719:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80171c:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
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
  80174d:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801754:	83 ec 08             	sub    $0x8,%esp
  801757:	ff 75 08             	pushl  0x8(%ebp)
  80175a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80175d:	e8 e8 09 00 00       	call   80214a <sys_allocate_user_mem>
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
  8017a4:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uheapPageAllocBreak += size;
  8017ab:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8017b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b4:	01 d0                	add    %edx,%eax
  8017b6:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  8017bb:	83 ec 08             	sub    $0x8,%esp
  8017be:	ff 75 08             	pushl  0x8(%ebp)
  8017c1:	ff 75 d0             	pushl  -0x30(%ebp)
  8017c4:	e8 81 09 00 00       	call   80214a <sys_allocate_user_mem>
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
  801812:	8b 04 85 c0 41 a0 00 	mov    0xa041c0(,%eax,4),%eax
  801819:	85 c0                	test   %eax,%eax
  80181b:	74 13                	je     801830 <free+0x5f>
		free_block(virtual_address);
  80181d:	83 ec 0c             	sub    $0xc,%esp
  801820:	ff 75 08             	pushl  0x8(%ebp)
  801823:	e8 ae 0e 00 00       	call   8026d6 <free_block>
  801828:	83 c4 10             	add    $0x10,%esp
		return;
  80182b:	e9 b9 01 00 00       	jmp    8019e9 <free+0x218>
	}
	uint32 size = usz[index];
  801830:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801833:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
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
  801865:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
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
  80188f:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801896:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801899:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80189c:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8018a3:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8018a6:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8018ad:	74 55                	je     801904 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8018af:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018b2:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018b9:	c1 e8 0c             	shr    $0xc,%eax
  8018bc:	89 c2                	mov    %eax,%edx
  8018be:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018c1:	01 d0                	add    %edx,%eax
  8018c3:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8018c6:	75 3c                	jne    801904 <free+0x133>
			usz[cur] += usz[nxt];
  8018c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018cb:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  8018d2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018d5:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018dc:	01 c2                	add    %eax,%edx
  8018de:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018e1:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[nxt] = 0;
  8018e8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018eb:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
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
  801910:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801917:	c1 e8 0c             	shr    $0xc,%eax
  80191a:	89 c2                	mov    %eax,%edx
  80191c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80191f:	01 d0                	add    %edx,%eax
  801921:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801924:	75 42                	jne    801968 <free+0x197>
			usz[prv] += usz[cur];
  801926:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801929:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801930:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801933:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80193a:	01 c2                	add    %eax,%edx
  80193c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80193f:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[cur] = 0;
  801946:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801949:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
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
  801971:	e8 b8 07 00 00       	call   80212e <sys_free_user_mem>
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
  801996:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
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
  8019cc:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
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
  801a07:	e9 93 00 00 00       	jmp    801a9f <smalloc+0xb4>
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
  801a4e:	eb 4f                	jmp    801a9f <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801a50:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801a54:	ff 75 e8             	pushl  -0x18(%ebp)
  801a57:	50                   	push   %eax
  801a58:	ff 75 0c             	pushl  0xc(%ebp)
  801a5b:	ff 75 08             	pushl  0x8(%ebp)
  801a5e:	e8 87 03 00 00       	call   801dea <sys_create_shared_object>
  801a63:	83 c4 10             	add    $0x10,%esp
  801a66:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  801a69:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801a6d:	7f 15                	jg     801a84 <smalloc+0x99>
		free(va);
  801a6f:	83 ec 0c             	sub    $0xc,%esp
  801a72:	ff 75 e8             	pushl  -0x18(%ebp)
  801a75:	e8 57 fd ff ff       	call   8017d1 <free>
  801a7a:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801a7d:	b8 00 00 00 00       	mov    $0x0,%eax
  801a82:	eb 1b                	jmp    801a9f <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  801a84:	83 ec 0c             	sub    $0xc,%esp
  801a87:	ff 75 e8             	pushl  -0x18(%ebp)
  801a8a:	e8 2a f9 ff ff       	call   8013b9 <ugetindex>
  801a8f:	83 c4 10             	add    $0x10,%esp
  801a92:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801a95:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801a9c:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801a9f:	c9                   	leave  
  801aa0:	c3                   	ret    

00801aa1 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801aa1:	55                   	push   %ebp
  801aa2:	89 e5                	mov    %esp,%ebp
  801aa4:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801aa7:	e8 ce f8 ff ff       	call   80137a <uheap_init>
	//==============================================================
	int size = 0;
  801aac:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801ab3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab6:	83 ec 04             	sub    $0x4,%esp
  801ab9:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801abc:	52                   	push   %edx
  801abd:	ff 75 0c             	pushl  0xc(%ebp)
  801ac0:	50                   	push   %eax
  801ac1:	e8 4e 03 00 00       	call   801e14 <sys_get_share_info>
  801ac6:	83 c4 10             	add    $0x10,%esp
  801ac9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  801acc:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ad0:	7f 0a                	jg     801adc <sget+0x3b>
  801ad2:	b8 00 00 00 00       	mov    $0x0,%eax
  801ad7:	e9 91 00 00 00       	jmp    801b6d <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  801adc:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801ae3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ae6:	89 c2                	mov    %eax,%edx
  801ae8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801aeb:	01 d0                	add    %edx,%eax
  801aed:	48                   	dec    %eax
  801aee:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801af1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801af4:	ba 00 00 00 00       	mov    $0x0,%edx
  801af9:	f7 75 f0             	divl   -0x10(%ebp)
  801afc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801aff:	29 d0                	sub    %edx,%eax
  801b01:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801b04:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b07:	83 ec 0c             	sub    $0xc,%esp
  801b0a:	50                   	push   %eax
  801b0b:	e8 77 fa ff ff       	call   801587 <malloc>
  801b10:	83 c4 10             	add    $0x10,%esp
  801b13:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801b16:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801b1a:	75 07                	jne    801b23 <sget+0x82>
  801b1c:	b8 00 00 00 00       	mov    $0x0,%eax
  801b21:	eb 4a                	jmp    801b6d <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  801b23:	83 ec 08             	sub    $0x8,%esp
  801b26:	ff 75 e8             	pushl  -0x18(%ebp)
  801b29:	ff 75 f4             	pushl  -0xc(%ebp)
  801b2c:	e8 01 03 00 00       	call   801e32 <sys_get_shared_object>
  801b31:	83 c4 10             	add    $0x10,%esp
  801b34:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  801b37:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801b3b:	74 15                	je     801b52 <sget+0xb1>
		free(va);
  801b3d:	83 ec 0c             	sub    $0xc,%esp
  801b40:	ff 75 e8             	pushl  -0x18(%ebp)
  801b43:	e8 89 fc ff ff       	call   8017d1 <free>
  801b48:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801b4b:	b8 00 00 00 00       	mov    $0x0,%eax
  801b50:	eb 1b                	jmp    801b6d <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  801b52:	83 ec 0c             	sub    $0xc,%esp
  801b55:	ff 75 e8             	pushl  -0x18(%ebp)
  801b58:	e8 5c f8 ff ff       	call   8013b9 <ugetindex>
  801b5d:	83 c4 10             	add    $0x10,%esp
  801b60:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b63:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801b6a:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801b6d:	c9                   	leave  
  801b6e:	c3                   	ret    

00801b6f <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801b6f:	55                   	push   %ebp
  801b70:	89 e5                	mov    %esp,%ebp
  801b72:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  801b75:	8b 45 08             	mov    0x8(%ebp),%eax
  801b78:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801b7b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b7e:	85 c0                	test   %eax,%eax
  801b80:	79 6b                	jns    801bed <sfree+0x7e>
  801b82:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801b87:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801b8a:	73 61                	jae    801bed <sfree+0x7e>
  801b8c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b8f:	25 ff 0f 00 00       	and    $0xfff,%eax
  801b94:	85 c0                	test   %eax,%eax
  801b96:	75 55                	jne    801bed <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  801b98:	ff 75 08             	pushl  0x8(%ebp)
  801b9b:	e8 19 f8 ff ff       	call   8013b9 <ugetindex>
  801ba0:	83 c4 04             	add    $0x4,%esp
  801ba3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  801ba6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ba9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bb0:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801bb3:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801bb7:	74 37                	je     801bf0 <sfree+0x81>
  801bb9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801bbc:	83 ec 08             	sub    $0x8,%esp
  801bbf:	ff 75 08             	pushl  0x8(%ebp)
  801bc2:	50                   	push   %eax
  801bc3:	e8 87 02 00 00       	call   801e4f <sys_delete_shared_object>
  801bc8:	83 c4 10             	add    $0x10,%esp
  801bcb:	85 c0                	test   %eax,%eax
  801bcd:	75 21                	jne    801bf0 <sfree+0x81>
	Shared_ID[i]=0;
  801bcf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bd2:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801bd9:	00 00 00 00 
	free(virtual_address);
  801bdd:	83 ec 0c             	sub    $0xc,%esp
  801be0:	ff 75 08             	pushl  0x8(%ebp)
  801be3:	e8 e9 fb ff ff       	call   8017d1 <free>
  801be8:	83 c4 10             	add    $0x10,%esp
  801beb:	eb 04                	jmp    801bf1 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801bed:	90                   	nop
  801bee:	eb 01                	jmp    801bf1 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801bf0:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  801bf1:	c9                   	leave  
  801bf2:	c3                   	ret    

00801bf3 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801bf3:	55                   	push   %ebp
  801bf4:	89 e5                	mov    %esp,%ebp
  801bf6:	57                   	push   %edi
  801bf7:	56                   	push   %esi
  801bf8:	53                   	push   %ebx
  801bf9:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801bfc:	8b 45 08             	mov    0x8(%ebp),%eax
  801bff:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c02:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c05:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c08:	8b 7d 18             	mov    0x18(%ebp),%edi
  801c0b:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801c0e:	cd 30                	int    $0x30
  801c10:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801c13:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801c16:	83 c4 10             	add    $0x10,%esp
  801c19:	5b                   	pop    %ebx
  801c1a:	5e                   	pop    %esi
  801c1b:	5f                   	pop    %edi
  801c1c:	5d                   	pop    %ebp
  801c1d:	c3                   	ret    

00801c1e <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801c1e:	55                   	push   %ebp
  801c1f:	89 e5                	mov    %esp,%ebp
  801c21:	83 ec 04             	sub    $0x4,%esp
  801c24:	8b 45 10             	mov    0x10(%ebp),%eax
  801c27:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801c2a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801c2d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801c31:	8b 45 08             	mov    0x8(%ebp),%eax
  801c34:	6a 00                	push   $0x0
  801c36:	51                   	push   %ecx
  801c37:	52                   	push   %edx
  801c38:	ff 75 0c             	pushl  0xc(%ebp)
  801c3b:	50                   	push   %eax
  801c3c:	6a 00                	push   $0x0
  801c3e:	e8 b0 ff ff ff       	call   801bf3 <syscall>
  801c43:	83 c4 18             	add    $0x18,%esp
}
  801c46:	90                   	nop
  801c47:	c9                   	leave  
  801c48:	c3                   	ret    

00801c49 <sys_cgetc>:

int
sys_cgetc(void)
{
  801c49:	55                   	push   %ebp
  801c4a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801c4c:	6a 00                	push   $0x0
  801c4e:	6a 00                	push   $0x0
  801c50:	6a 00                	push   $0x0
  801c52:	6a 00                	push   $0x0
  801c54:	6a 00                	push   $0x0
  801c56:	6a 02                	push   $0x2
  801c58:	e8 96 ff ff ff       	call   801bf3 <syscall>
  801c5d:	83 c4 18             	add    $0x18,%esp
}
  801c60:	c9                   	leave  
  801c61:	c3                   	ret    

00801c62 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801c62:	55                   	push   %ebp
  801c63:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801c65:	6a 00                	push   $0x0
  801c67:	6a 00                	push   $0x0
  801c69:	6a 00                	push   $0x0
  801c6b:	6a 00                	push   $0x0
  801c6d:	6a 00                	push   $0x0
  801c6f:	6a 03                	push   $0x3
  801c71:	e8 7d ff ff ff       	call   801bf3 <syscall>
  801c76:	83 c4 18             	add    $0x18,%esp
}
  801c79:	90                   	nop
  801c7a:	c9                   	leave  
  801c7b:	c3                   	ret    

00801c7c <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801c7c:	55                   	push   %ebp
  801c7d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801c7f:	6a 00                	push   $0x0
  801c81:	6a 00                	push   $0x0
  801c83:	6a 00                	push   $0x0
  801c85:	6a 00                	push   $0x0
  801c87:	6a 00                	push   $0x0
  801c89:	6a 04                	push   $0x4
  801c8b:	e8 63 ff ff ff       	call   801bf3 <syscall>
  801c90:	83 c4 18             	add    $0x18,%esp
}
  801c93:	90                   	nop
  801c94:	c9                   	leave  
  801c95:	c3                   	ret    

00801c96 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801c96:	55                   	push   %ebp
  801c97:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801c99:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c9c:	8b 45 08             	mov    0x8(%ebp),%eax
  801c9f:	6a 00                	push   $0x0
  801ca1:	6a 00                	push   $0x0
  801ca3:	6a 00                	push   $0x0
  801ca5:	52                   	push   %edx
  801ca6:	50                   	push   %eax
  801ca7:	6a 08                	push   $0x8
  801ca9:	e8 45 ff ff ff       	call   801bf3 <syscall>
  801cae:	83 c4 18             	add    $0x18,%esp
}
  801cb1:	c9                   	leave  
  801cb2:	c3                   	ret    

00801cb3 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801cb3:	55                   	push   %ebp
  801cb4:	89 e5                	mov    %esp,%ebp
  801cb6:	56                   	push   %esi
  801cb7:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801cb8:	8b 75 18             	mov    0x18(%ebp),%esi
  801cbb:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801cbe:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801cc1:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cc4:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc7:	56                   	push   %esi
  801cc8:	53                   	push   %ebx
  801cc9:	51                   	push   %ecx
  801cca:	52                   	push   %edx
  801ccb:	50                   	push   %eax
  801ccc:	6a 09                	push   $0x9
  801cce:	e8 20 ff ff ff       	call   801bf3 <syscall>
  801cd3:	83 c4 18             	add    $0x18,%esp
}
  801cd6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801cd9:	5b                   	pop    %ebx
  801cda:	5e                   	pop    %esi
  801cdb:	5d                   	pop    %ebp
  801cdc:	c3                   	ret    

00801cdd <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801cdd:	55                   	push   %ebp
  801cde:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801ce0:	6a 00                	push   $0x0
  801ce2:	6a 00                	push   $0x0
  801ce4:	6a 00                	push   $0x0
  801ce6:	6a 00                	push   $0x0
  801ce8:	ff 75 08             	pushl  0x8(%ebp)
  801ceb:	6a 0a                	push   $0xa
  801ced:	e8 01 ff ff ff       	call   801bf3 <syscall>
  801cf2:	83 c4 18             	add    $0x18,%esp
}
  801cf5:	c9                   	leave  
  801cf6:	c3                   	ret    

00801cf7 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801cf7:	55                   	push   %ebp
  801cf8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801cfa:	6a 00                	push   $0x0
  801cfc:	6a 00                	push   $0x0
  801cfe:	6a 00                	push   $0x0
  801d00:	ff 75 0c             	pushl  0xc(%ebp)
  801d03:	ff 75 08             	pushl  0x8(%ebp)
  801d06:	6a 0b                	push   $0xb
  801d08:	e8 e6 fe ff ff       	call   801bf3 <syscall>
  801d0d:	83 c4 18             	add    $0x18,%esp
}
  801d10:	c9                   	leave  
  801d11:	c3                   	ret    

00801d12 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801d12:	55                   	push   %ebp
  801d13:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801d15:	6a 00                	push   $0x0
  801d17:	6a 00                	push   $0x0
  801d19:	6a 00                	push   $0x0
  801d1b:	6a 00                	push   $0x0
  801d1d:	6a 00                	push   $0x0
  801d1f:	6a 0c                	push   $0xc
  801d21:	e8 cd fe ff ff       	call   801bf3 <syscall>
  801d26:	83 c4 18             	add    $0x18,%esp
}
  801d29:	c9                   	leave  
  801d2a:	c3                   	ret    

00801d2b <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801d2b:	55                   	push   %ebp
  801d2c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801d2e:	6a 00                	push   $0x0
  801d30:	6a 00                	push   $0x0
  801d32:	6a 00                	push   $0x0
  801d34:	6a 00                	push   $0x0
  801d36:	6a 00                	push   $0x0
  801d38:	6a 0d                	push   $0xd
  801d3a:	e8 b4 fe ff ff       	call   801bf3 <syscall>
  801d3f:	83 c4 18             	add    $0x18,%esp
}
  801d42:	c9                   	leave  
  801d43:	c3                   	ret    

00801d44 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801d44:	55                   	push   %ebp
  801d45:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801d47:	6a 00                	push   $0x0
  801d49:	6a 00                	push   $0x0
  801d4b:	6a 00                	push   $0x0
  801d4d:	6a 00                	push   $0x0
  801d4f:	6a 00                	push   $0x0
  801d51:	6a 0e                	push   $0xe
  801d53:	e8 9b fe ff ff       	call   801bf3 <syscall>
  801d58:	83 c4 18             	add    $0x18,%esp
}
  801d5b:	c9                   	leave  
  801d5c:	c3                   	ret    

00801d5d <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801d5d:	55                   	push   %ebp
  801d5e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801d60:	6a 00                	push   $0x0
  801d62:	6a 00                	push   $0x0
  801d64:	6a 00                	push   $0x0
  801d66:	6a 00                	push   $0x0
  801d68:	6a 00                	push   $0x0
  801d6a:	6a 0f                	push   $0xf
  801d6c:	e8 82 fe ff ff       	call   801bf3 <syscall>
  801d71:	83 c4 18             	add    $0x18,%esp
}
  801d74:	c9                   	leave  
  801d75:	c3                   	ret    

00801d76 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801d76:	55                   	push   %ebp
  801d77:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801d79:	6a 00                	push   $0x0
  801d7b:	6a 00                	push   $0x0
  801d7d:	6a 00                	push   $0x0
  801d7f:	6a 00                	push   $0x0
  801d81:	ff 75 08             	pushl  0x8(%ebp)
  801d84:	6a 10                	push   $0x10
  801d86:	e8 68 fe ff ff       	call   801bf3 <syscall>
  801d8b:	83 c4 18             	add    $0x18,%esp
}
  801d8e:	c9                   	leave  
  801d8f:	c3                   	ret    

00801d90 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801d90:	55                   	push   %ebp
  801d91:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801d93:	6a 00                	push   $0x0
  801d95:	6a 00                	push   $0x0
  801d97:	6a 00                	push   $0x0
  801d99:	6a 00                	push   $0x0
  801d9b:	6a 00                	push   $0x0
  801d9d:	6a 11                	push   $0x11
  801d9f:	e8 4f fe ff ff       	call   801bf3 <syscall>
  801da4:	83 c4 18             	add    $0x18,%esp
}
  801da7:	90                   	nop
  801da8:	c9                   	leave  
  801da9:	c3                   	ret    

00801daa <sys_cputc>:

void
sys_cputc(const char c)
{
  801daa:	55                   	push   %ebp
  801dab:	89 e5                	mov    %esp,%ebp
  801dad:	83 ec 04             	sub    $0x4,%esp
  801db0:	8b 45 08             	mov    0x8(%ebp),%eax
  801db3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801db6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801dba:	6a 00                	push   $0x0
  801dbc:	6a 00                	push   $0x0
  801dbe:	6a 00                	push   $0x0
  801dc0:	6a 00                	push   $0x0
  801dc2:	50                   	push   %eax
  801dc3:	6a 01                	push   $0x1
  801dc5:	e8 29 fe ff ff       	call   801bf3 <syscall>
  801dca:	83 c4 18             	add    $0x18,%esp
}
  801dcd:	90                   	nop
  801dce:	c9                   	leave  
  801dcf:	c3                   	ret    

00801dd0 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801dd0:	55                   	push   %ebp
  801dd1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801dd3:	6a 00                	push   $0x0
  801dd5:	6a 00                	push   $0x0
  801dd7:	6a 00                	push   $0x0
  801dd9:	6a 00                	push   $0x0
  801ddb:	6a 00                	push   $0x0
  801ddd:	6a 14                	push   $0x14
  801ddf:	e8 0f fe ff ff       	call   801bf3 <syscall>
  801de4:	83 c4 18             	add    $0x18,%esp
}
  801de7:	90                   	nop
  801de8:	c9                   	leave  
  801de9:	c3                   	ret    

00801dea <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801dea:	55                   	push   %ebp
  801deb:	89 e5                	mov    %esp,%ebp
  801ded:	83 ec 04             	sub    $0x4,%esp
  801df0:	8b 45 10             	mov    0x10(%ebp),%eax
  801df3:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801df6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801df9:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801dfd:	8b 45 08             	mov    0x8(%ebp),%eax
  801e00:	6a 00                	push   $0x0
  801e02:	51                   	push   %ecx
  801e03:	52                   	push   %edx
  801e04:	ff 75 0c             	pushl  0xc(%ebp)
  801e07:	50                   	push   %eax
  801e08:	6a 15                	push   $0x15
  801e0a:	e8 e4 fd ff ff       	call   801bf3 <syscall>
  801e0f:	83 c4 18             	add    $0x18,%esp
}
  801e12:	c9                   	leave  
  801e13:	c3                   	ret    

00801e14 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801e14:	55                   	push   %ebp
  801e15:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801e17:	8b 55 10             	mov    0x10(%ebp),%edx
  801e1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e1d:	6a 00                	push   $0x0
  801e1f:	6a 00                	push   $0x0
  801e21:	52                   	push   %edx
  801e22:	50                   	push   %eax
  801e23:	ff 75 08             	pushl  0x8(%ebp)
  801e26:	6a 16                	push   $0x16
  801e28:	e8 c6 fd ff ff       	call   801bf3 <syscall>
  801e2d:	83 c4 18             	add    $0x18,%esp
}
  801e30:	c9                   	leave  
  801e31:	c3                   	ret    

00801e32 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801e32:	55                   	push   %ebp
  801e33:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801e35:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e38:	8b 45 08             	mov    0x8(%ebp),%eax
  801e3b:	6a 00                	push   $0x0
  801e3d:	6a 00                	push   $0x0
  801e3f:	6a 00                	push   $0x0
  801e41:	52                   	push   %edx
  801e42:	50                   	push   %eax
  801e43:	6a 17                	push   $0x17
  801e45:	e8 a9 fd ff ff       	call   801bf3 <syscall>
  801e4a:	83 c4 18             	add    $0x18,%esp
}
  801e4d:	c9                   	leave  
  801e4e:	c3                   	ret    

00801e4f <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801e4f:	55                   	push   %ebp
  801e50:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801e52:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e55:	8b 45 08             	mov    0x8(%ebp),%eax
  801e58:	6a 00                	push   $0x0
  801e5a:	6a 00                	push   $0x0
  801e5c:	6a 00                	push   $0x0
  801e5e:	52                   	push   %edx
  801e5f:	50                   	push   %eax
  801e60:	6a 18                	push   $0x18
  801e62:	e8 8c fd ff ff       	call   801bf3 <syscall>
  801e67:	83 c4 18             	add    $0x18,%esp
}
  801e6a:	c9                   	leave  
  801e6b:	c3                   	ret    

00801e6c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801e6c:	55                   	push   %ebp
  801e6d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801e6f:	8b 45 08             	mov    0x8(%ebp),%eax
  801e72:	6a 00                	push   $0x0
  801e74:	ff 75 14             	pushl  0x14(%ebp)
  801e77:	ff 75 10             	pushl  0x10(%ebp)
  801e7a:	ff 75 0c             	pushl  0xc(%ebp)
  801e7d:	50                   	push   %eax
  801e7e:	6a 19                	push   $0x19
  801e80:	e8 6e fd ff ff       	call   801bf3 <syscall>
  801e85:	83 c4 18             	add    $0x18,%esp
}
  801e88:	c9                   	leave  
  801e89:	c3                   	ret    

00801e8a <sys_run_env>:

void sys_run_env(int32 envId)
{
  801e8a:	55                   	push   %ebp
  801e8b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801e8d:	8b 45 08             	mov    0x8(%ebp),%eax
  801e90:	6a 00                	push   $0x0
  801e92:	6a 00                	push   $0x0
  801e94:	6a 00                	push   $0x0
  801e96:	6a 00                	push   $0x0
  801e98:	50                   	push   %eax
  801e99:	6a 1a                	push   $0x1a
  801e9b:	e8 53 fd ff ff       	call   801bf3 <syscall>
  801ea0:	83 c4 18             	add    $0x18,%esp
}
  801ea3:	90                   	nop
  801ea4:	c9                   	leave  
  801ea5:	c3                   	ret    

00801ea6 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801ea6:	55                   	push   %ebp
  801ea7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801ea9:	8b 45 08             	mov    0x8(%ebp),%eax
  801eac:	6a 00                	push   $0x0
  801eae:	6a 00                	push   $0x0
  801eb0:	6a 00                	push   $0x0
  801eb2:	6a 00                	push   $0x0
  801eb4:	50                   	push   %eax
  801eb5:	6a 1b                	push   $0x1b
  801eb7:	e8 37 fd ff ff       	call   801bf3 <syscall>
  801ebc:	83 c4 18             	add    $0x18,%esp
}
  801ebf:	c9                   	leave  
  801ec0:	c3                   	ret    

00801ec1 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801ec1:	55                   	push   %ebp
  801ec2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801ec4:	6a 00                	push   $0x0
  801ec6:	6a 00                	push   $0x0
  801ec8:	6a 00                	push   $0x0
  801eca:	6a 00                	push   $0x0
  801ecc:	6a 00                	push   $0x0
  801ece:	6a 05                	push   $0x5
  801ed0:	e8 1e fd ff ff       	call   801bf3 <syscall>
  801ed5:	83 c4 18             	add    $0x18,%esp
}
  801ed8:	c9                   	leave  
  801ed9:	c3                   	ret    

00801eda <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801eda:	55                   	push   %ebp
  801edb:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801edd:	6a 00                	push   $0x0
  801edf:	6a 00                	push   $0x0
  801ee1:	6a 00                	push   $0x0
  801ee3:	6a 00                	push   $0x0
  801ee5:	6a 00                	push   $0x0
  801ee7:	6a 06                	push   $0x6
  801ee9:	e8 05 fd ff ff       	call   801bf3 <syscall>
  801eee:	83 c4 18             	add    $0x18,%esp
}
  801ef1:	c9                   	leave  
  801ef2:	c3                   	ret    

00801ef3 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801ef3:	55                   	push   %ebp
  801ef4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801ef6:	6a 00                	push   $0x0
  801ef8:	6a 00                	push   $0x0
  801efa:	6a 00                	push   $0x0
  801efc:	6a 00                	push   $0x0
  801efe:	6a 00                	push   $0x0
  801f00:	6a 07                	push   $0x7
  801f02:	e8 ec fc ff ff       	call   801bf3 <syscall>
  801f07:	83 c4 18             	add    $0x18,%esp
}
  801f0a:	c9                   	leave  
  801f0b:	c3                   	ret    

00801f0c <sys_exit_env>:


void sys_exit_env(void)
{
  801f0c:	55                   	push   %ebp
  801f0d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801f0f:	6a 00                	push   $0x0
  801f11:	6a 00                	push   $0x0
  801f13:	6a 00                	push   $0x0
  801f15:	6a 00                	push   $0x0
  801f17:	6a 00                	push   $0x0
  801f19:	6a 1c                	push   $0x1c
  801f1b:	e8 d3 fc ff ff       	call   801bf3 <syscall>
  801f20:	83 c4 18             	add    $0x18,%esp
}
  801f23:	90                   	nop
  801f24:	c9                   	leave  
  801f25:	c3                   	ret    

00801f26 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801f26:	55                   	push   %ebp
  801f27:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801f29:	6a 00                	push   $0x0
  801f2b:	6a 00                	push   $0x0
  801f2d:	ff 75 10             	pushl  0x10(%ebp)
  801f30:	ff 75 0c             	pushl  0xc(%ebp)
  801f33:	ff 75 08             	pushl  0x8(%ebp)
  801f36:	6a 13                	push   $0x13
  801f38:	e8 b6 fc ff ff       	call   801bf3 <syscall>
  801f3d:	83 c4 18             	add    $0x18,%esp
	return ;
  801f40:	90                   	nop
}
  801f41:	c9                   	leave  
  801f42:	c3                   	ret    

00801f43 <sys_rcr2>:
uint32 sys_rcr2()
{
  801f43:	55                   	push   %ebp
  801f44:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801f46:	6a 00                	push   $0x0
  801f48:	6a 00                	push   $0x0
  801f4a:	6a 00                	push   $0x0
  801f4c:	6a 00                	push   $0x0
  801f4e:	6a 00                	push   $0x0
  801f50:	6a 1e                	push   $0x1e
  801f52:	e8 9c fc ff ff       	call   801bf3 <syscall>
  801f57:	83 c4 18             	add    $0x18,%esp
}
  801f5a:	c9                   	leave  
  801f5b:	c3                   	ret    

00801f5c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801f5c:	55                   	push   %ebp
  801f5d:	89 e5                	mov    %esp,%ebp
  801f5f:	83 ec 04             	sub    $0x4,%esp
  801f62:	8b 45 08             	mov    0x8(%ebp),%eax
  801f65:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801f68:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801f6c:	6a 00                	push   $0x0
  801f6e:	6a 00                	push   $0x0
  801f70:	6a 00                	push   $0x0
  801f72:	6a 00                	push   $0x0
  801f74:	50                   	push   %eax
  801f75:	6a 1f                	push   $0x1f
  801f77:	e8 77 fc ff ff       	call   801bf3 <syscall>
  801f7c:	83 c4 18             	add    $0x18,%esp
	return ;
  801f7f:	90                   	nop
}
  801f80:	c9                   	leave  
  801f81:	c3                   	ret    

00801f82 <rsttst>:
void rsttst()
{
  801f82:	55                   	push   %ebp
  801f83:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801f85:	6a 00                	push   $0x0
  801f87:	6a 00                	push   $0x0
  801f89:	6a 00                	push   $0x0
  801f8b:	6a 00                	push   $0x0
  801f8d:	6a 00                	push   $0x0
  801f8f:	6a 21                	push   $0x21
  801f91:	e8 5d fc ff ff       	call   801bf3 <syscall>
  801f96:	83 c4 18             	add    $0x18,%esp
	return ;
  801f99:	90                   	nop
}
  801f9a:	c9                   	leave  
  801f9b:	c3                   	ret    

00801f9c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801f9c:	55                   	push   %ebp
  801f9d:	89 e5                	mov    %esp,%ebp
  801f9f:	83 ec 04             	sub    $0x4,%esp
  801fa2:	8b 45 14             	mov    0x14(%ebp),%eax
  801fa5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801fa8:	8b 55 18             	mov    0x18(%ebp),%edx
  801fab:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801faf:	52                   	push   %edx
  801fb0:	50                   	push   %eax
  801fb1:	ff 75 10             	pushl  0x10(%ebp)
  801fb4:	ff 75 0c             	pushl  0xc(%ebp)
  801fb7:	ff 75 08             	pushl  0x8(%ebp)
  801fba:	6a 20                	push   $0x20
  801fbc:	e8 32 fc ff ff       	call   801bf3 <syscall>
  801fc1:	83 c4 18             	add    $0x18,%esp
	return ;
  801fc4:	90                   	nop
}
  801fc5:	c9                   	leave  
  801fc6:	c3                   	ret    

00801fc7 <chktst>:
void chktst(uint32 n)
{
  801fc7:	55                   	push   %ebp
  801fc8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801fca:	6a 00                	push   $0x0
  801fcc:	6a 00                	push   $0x0
  801fce:	6a 00                	push   $0x0
  801fd0:	6a 00                	push   $0x0
  801fd2:	ff 75 08             	pushl  0x8(%ebp)
  801fd5:	6a 22                	push   $0x22
  801fd7:	e8 17 fc ff ff       	call   801bf3 <syscall>
  801fdc:	83 c4 18             	add    $0x18,%esp
	return ;
  801fdf:	90                   	nop
}
  801fe0:	c9                   	leave  
  801fe1:	c3                   	ret    

00801fe2 <inctst>:

void inctst()
{
  801fe2:	55                   	push   %ebp
  801fe3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801fe5:	6a 00                	push   $0x0
  801fe7:	6a 00                	push   $0x0
  801fe9:	6a 00                	push   $0x0
  801feb:	6a 00                	push   $0x0
  801fed:	6a 00                	push   $0x0
  801fef:	6a 23                	push   $0x23
  801ff1:	e8 fd fb ff ff       	call   801bf3 <syscall>
  801ff6:	83 c4 18             	add    $0x18,%esp
	return ;
  801ff9:	90                   	nop
}
  801ffa:	c9                   	leave  
  801ffb:	c3                   	ret    

00801ffc <gettst>:
uint32 gettst()
{
  801ffc:	55                   	push   %ebp
  801ffd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801fff:	6a 00                	push   $0x0
  802001:	6a 00                	push   $0x0
  802003:	6a 00                	push   $0x0
  802005:	6a 00                	push   $0x0
  802007:	6a 00                	push   $0x0
  802009:	6a 24                	push   $0x24
  80200b:	e8 e3 fb ff ff       	call   801bf3 <syscall>
  802010:	83 c4 18             	add    $0x18,%esp
}
  802013:	c9                   	leave  
  802014:	c3                   	ret    

00802015 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802015:	55                   	push   %ebp
  802016:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802018:	6a 00                	push   $0x0
  80201a:	6a 00                	push   $0x0
  80201c:	6a 00                	push   $0x0
  80201e:	6a 00                	push   $0x0
  802020:	6a 00                	push   $0x0
  802022:	6a 25                	push   $0x25
  802024:	e8 ca fb ff ff       	call   801bf3 <syscall>
  802029:	83 c4 18             	add    $0x18,%esp
  80202c:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802031:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802036:	c9                   	leave  
  802037:	c3                   	ret    

00802038 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802038:	55                   	push   %ebp
  802039:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80203b:	8b 45 08             	mov    0x8(%ebp),%eax
  80203e:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802043:	6a 00                	push   $0x0
  802045:	6a 00                	push   $0x0
  802047:	6a 00                	push   $0x0
  802049:	6a 00                	push   $0x0
  80204b:	ff 75 08             	pushl  0x8(%ebp)
  80204e:	6a 26                	push   $0x26
  802050:	e8 9e fb ff ff       	call   801bf3 <syscall>
  802055:	83 c4 18             	add    $0x18,%esp
	return ;
  802058:	90                   	nop
}
  802059:	c9                   	leave  
  80205a:	c3                   	ret    

0080205b <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80205b:	55                   	push   %ebp
  80205c:	89 e5                	mov    %esp,%ebp
  80205e:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80205f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802062:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802065:	8b 55 0c             	mov    0xc(%ebp),%edx
  802068:	8b 45 08             	mov    0x8(%ebp),%eax
  80206b:	6a 00                	push   $0x0
  80206d:	53                   	push   %ebx
  80206e:	51                   	push   %ecx
  80206f:	52                   	push   %edx
  802070:	50                   	push   %eax
  802071:	6a 27                	push   $0x27
  802073:	e8 7b fb ff ff       	call   801bf3 <syscall>
  802078:	83 c4 18             	add    $0x18,%esp
}
  80207b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80207e:	c9                   	leave  
  80207f:	c3                   	ret    

00802080 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802080:	55                   	push   %ebp
  802081:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802083:	8b 55 0c             	mov    0xc(%ebp),%edx
  802086:	8b 45 08             	mov    0x8(%ebp),%eax
  802089:	6a 00                	push   $0x0
  80208b:	6a 00                	push   $0x0
  80208d:	6a 00                	push   $0x0
  80208f:	52                   	push   %edx
  802090:	50                   	push   %eax
  802091:	6a 28                	push   $0x28
  802093:	e8 5b fb ff ff       	call   801bf3 <syscall>
  802098:	83 c4 18             	add    $0x18,%esp
}
  80209b:	c9                   	leave  
  80209c:	c3                   	ret    

0080209d <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80209d:	55                   	push   %ebp
  80209e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8020a0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8020a3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8020a9:	6a 00                	push   $0x0
  8020ab:	51                   	push   %ecx
  8020ac:	ff 75 10             	pushl  0x10(%ebp)
  8020af:	52                   	push   %edx
  8020b0:	50                   	push   %eax
  8020b1:	6a 29                	push   $0x29
  8020b3:	e8 3b fb ff ff       	call   801bf3 <syscall>
  8020b8:	83 c4 18             	add    $0x18,%esp
}
  8020bb:	c9                   	leave  
  8020bc:	c3                   	ret    

008020bd <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8020bd:	55                   	push   %ebp
  8020be:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8020c0:	6a 00                	push   $0x0
  8020c2:	6a 00                	push   $0x0
  8020c4:	ff 75 10             	pushl  0x10(%ebp)
  8020c7:	ff 75 0c             	pushl  0xc(%ebp)
  8020ca:	ff 75 08             	pushl  0x8(%ebp)
  8020cd:	6a 12                	push   $0x12
  8020cf:	e8 1f fb ff ff       	call   801bf3 <syscall>
  8020d4:	83 c4 18             	add    $0x18,%esp
	return ;
  8020d7:	90                   	nop
}
  8020d8:	c9                   	leave  
  8020d9:	c3                   	ret    

008020da <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8020da:	55                   	push   %ebp
  8020db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8020dd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8020e3:	6a 00                	push   $0x0
  8020e5:	6a 00                	push   $0x0
  8020e7:	6a 00                	push   $0x0
  8020e9:	52                   	push   %edx
  8020ea:	50                   	push   %eax
  8020eb:	6a 2a                	push   $0x2a
  8020ed:	e8 01 fb ff ff       	call   801bf3 <syscall>
  8020f2:	83 c4 18             	add    $0x18,%esp
	return;
  8020f5:	90                   	nop
}
  8020f6:	c9                   	leave  
  8020f7:	c3                   	ret    

008020f8 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8020f8:	55                   	push   %ebp
  8020f9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8020fb:	6a 00                	push   $0x0
  8020fd:	6a 00                	push   $0x0
  8020ff:	6a 00                	push   $0x0
  802101:	6a 00                	push   $0x0
  802103:	6a 00                	push   $0x0
  802105:	6a 2b                	push   $0x2b
  802107:	e8 e7 fa ff ff       	call   801bf3 <syscall>
  80210c:	83 c4 18             	add    $0x18,%esp
}
  80210f:	c9                   	leave  
  802110:	c3                   	ret    

00802111 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802111:	55                   	push   %ebp
  802112:	89 e5                	mov    %esp,%ebp
  802114:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802117:	83 ec 04             	sub    $0x4,%esp
  80211a:	68 48 37 80 00       	push   $0x803748
  80211f:	68 0a 01 00 00       	push   $0x10a
  802124:	68 58 37 80 00       	push   $0x803758
  802129:	e8 8f 0b 00 00       	call   802cbd <_panic>

0080212e <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80212e:	55                   	push   %ebp
  80212f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802131:	6a 00                	push   $0x0
  802133:	6a 00                	push   $0x0
  802135:	6a 00                	push   $0x0
  802137:	ff 75 0c             	pushl  0xc(%ebp)
  80213a:	ff 75 08             	pushl  0x8(%ebp)
  80213d:	6a 33                	push   $0x33
  80213f:	e8 af fa ff ff       	call   801bf3 <syscall>
  802144:	83 c4 18             	add    $0x18,%esp
	return;
  802147:	90                   	nop
}
  802148:	c9                   	leave  
  802149:	c3                   	ret    

0080214a <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80214a:	55                   	push   %ebp
  80214b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80214d:	6a 00                	push   $0x0
  80214f:	6a 00                	push   $0x0
  802151:	6a 00                	push   $0x0
  802153:	ff 75 0c             	pushl  0xc(%ebp)
  802156:	ff 75 08             	pushl  0x8(%ebp)
  802159:	6a 34                	push   $0x34
  80215b:	e8 93 fa ff ff       	call   801bf3 <syscall>
  802160:	83 c4 18             	add    $0x18,%esp
	return ;
  802163:	90                   	nop
}
  802164:	c9                   	leave  
  802165:	c3                   	ret    

00802166 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802166:	55                   	push   %ebp
  802167:	89 e5                	mov    %esp,%ebp
  802169:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80216c:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802173:	eb 36                	jmp    8021ab <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802175:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802178:	c1 e0 04             	shl    $0x4,%eax
  80217b:	05 60 40 80 00       	add    $0x804060,%eax
  802180:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802186:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802189:	c1 e0 04             	shl    $0x4,%eax
  80218c:	05 64 40 80 00       	add    $0x804064,%eax
  802191:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802197:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80219a:	c1 e0 04             	shl    $0x4,%eax
  80219d:	05 6c 40 80 00       	add    $0x80406c,%eax
  8021a2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8021a8:	ff 45 fc             	incl   -0x4(%ebp)
  8021ab:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8021af:	7e c4                	jle    802175 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8021b1:	90                   	nop
  8021b2:	c9                   	leave  
  8021b3:	c3                   	ret    

008021b4 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8021b4:	55                   	push   %ebp
  8021b5:	89 e5                	mov    %esp,%ebp
  8021b7:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8021ba:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8021c1:	eb 24                	jmp    8021e7 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8021c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021c6:	c1 e0 04             	shl    $0x4,%eax
  8021c9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8021ce:	8b 00                	mov    (%eax),%eax
  8021d0:	83 ec 04             	sub    $0x4,%esp
  8021d3:	50                   	push   %eax
  8021d4:	ff 75 f4             	pushl  -0xc(%ebp)
  8021d7:	68 68 37 80 00       	push   $0x803768
  8021dc:	e8 b4 e2 ff ff       	call   800495 <cprintf>
  8021e1:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8021e4:	ff 45 f4             	incl   -0xc(%ebp)
  8021e7:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8021eb:	7e d6                	jle    8021c3 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8021ed:	90                   	nop
  8021ee:	c9                   	leave  
  8021ef:	c3                   	ret    

008021f0 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8021f0:	55                   	push   %ebp
  8021f1:	89 e5                	mov    %esp,%ebp
  8021f3:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8021f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f9:	83 e8 0a             	sub    $0xa,%eax
  8021fc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8021ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802202:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802205:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802208:	8a 00                	mov    (%eax),%al
  80220a:	0f b6 c0             	movzbl %al,%eax
  80220d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802210:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802213:	ba 01 00 00 00       	mov    $0x1,%edx
  802218:	88 c1                	mov    %al,%cl
  80221a:	d3 e2                	shl    %cl,%edx
  80221c:	89 d0                	mov    %edx,%eax

}
  80221e:	c9                   	leave  
  80221f:	c3                   	ret    

00802220 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802220:	55                   	push   %ebp
  802221:	89 e5                	mov    %esp,%ebp
  802223:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802226:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80222a:	75 0a                	jne    802236 <alloc_block+0x16>
  80222c:	b8 00 00 00 00       	mov    $0x0,%eax
  802231:	e9 9e 04 00 00       	jmp    8026d4 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802236:	8b 45 08             	mov    0x8(%ebp),%eax
  802239:	83 c0 0a             	add    $0xa,%eax
  80223c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80223f:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802246:	eb 1e                	jmp    802266 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802248:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80224b:	ba 01 00 00 00       	mov    $0x1,%edx
  802250:	88 c1                	mov    %al,%cl
  802252:	d3 e2                	shl    %cl,%edx
  802254:	89 d0                	mov    %edx,%eax
  802256:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802259:	72 08                	jb     802263 <alloc_block+0x43>
			level=i;
  80225b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80225e:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802261:	eb 09                	jmp    80226c <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802263:	ff 45 f0             	incl   -0x10(%ebp)
  802266:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80226a:	7e dc                	jle    802248 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80226c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802273:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802276:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802279:	eb 23                	jmp    80229e <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  80227b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80227e:	c1 e0 04             	shl    $0x4,%eax
  802281:	05 6c 40 80 00       	add    $0x80406c,%eax
  802286:	8b 00                	mov    (%eax),%eax
  802288:	85 c0                	test   %eax,%eax
  80228a:	74 0f                	je     80229b <alloc_block+0x7b>
			found = 1;
  80228c:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802293:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802296:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802299:	eb 09                	jmp    8022a4 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80229b:	ff 45 e4             	incl   -0x1c(%ebp)
  80229e:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8022a2:	7e d7                	jle    80227b <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8022a4:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8022a8:	0f 85 4e 03 00 00    	jne    8025fc <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8022ae:	e8 57 f2 ff ff       	call   80150a <create_buddy_space>
  8022b3:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8022b6:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8022ba:	75 0a                	jne    8022c6 <alloc_block+0xa6>
  8022bc:	b8 00 00 00 00       	mov    $0x0,%eax
  8022c1:	e9 0e 04 00 00       	jmp    8026d4 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8022c6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8022c9:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8022cc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8022cf:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8022d2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8022d5:	05 00 08 00 00       	add    $0x800,%eax
  8022da:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8022dd:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8022e0:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8022e3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022e6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8022ea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022ed:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8022f0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022f3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8022f7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022fa:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8022fd:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802301:	75 14                	jne    802317 <alloc_block+0xf7>
  802303:	83 ec 04             	sub    $0x4,%esp
  802306:	68 78 37 80 00       	push   $0x803778
  80230b:	6a 5a                	push   $0x5a
  80230d:	68 9b 37 80 00       	push   $0x80379b
  802312:	e8 a6 09 00 00       	call   802cbd <_panic>
  802317:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80231d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802320:	89 50 02             	mov    %edx,0x2(%eax)
  802323:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802326:	8b 40 02             	mov    0x2(%eax),%eax
  802329:	85 c0                	test   %eax,%eax
  80232b:	74 0d                	je     80233a <alloc_block+0x11a>
  80232d:	a1 10 41 80 00       	mov    0x804110,%eax
  802332:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802335:	89 50 06             	mov    %edx,0x6(%eax)
  802338:	eb 08                	jmp    802342 <alloc_block+0x122>
  80233a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80233d:	a3 14 41 80 00       	mov    %eax,0x804114
  802342:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802345:	a3 10 41 80 00       	mov    %eax,0x804110
  80234a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80234d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802354:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802359:	40                   	inc    %eax
  80235a:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  80235f:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802363:	75 14                	jne    802379 <alloc_block+0x159>
  802365:	83 ec 04             	sub    $0x4,%esp
  802368:	68 78 37 80 00       	push   $0x803778
  80236d:	6a 5b                	push   $0x5b
  80236f:	68 9b 37 80 00       	push   $0x80379b
  802374:	e8 44 09 00 00       	call   802cbd <_panic>
  802379:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80237f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802382:	89 50 02             	mov    %edx,0x2(%eax)
  802385:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802388:	8b 40 02             	mov    0x2(%eax),%eax
  80238b:	85 c0                	test   %eax,%eax
  80238d:	74 0d                	je     80239c <alloc_block+0x17c>
  80238f:	a1 10 41 80 00       	mov    0x804110,%eax
  802394:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802397:	89 50 06             	mov    %edx,0x6(%eax)
  80239a:	eb 08                	jmp    8023a4 <alloc_block+0x184>
  80239c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80239f:	a3 14 41 80 00       	mov    %eax,0x804114
  8023a4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023a7:	a3 10 41 80 00       	mov    %eax,0x804110
  8023ac:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023af:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8023b6:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8023bb:	40                   	inc    %eax
  8023bc:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  8023c1:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8023c8:	e9 2f 02 00 00       	jmp    8025fc <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8023cd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023d0:	c1 e0 04             	shl    $0x4,%eax
  8023d3:	05 60 40 80 00       	add    $0x804060,%eax
  8023d8:	8b 00                	mov    (%eax),%eax
  8023da:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8023dd:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8023e1:	75 14                	jne    8023f7 <alloc_block+0x1d7>
  8023e3:	83 ec 04             	sub    $0x4,%esp
  8023e6:	68 b3 37 80 00       	push   $0x8037b3
  8023eb:	6a 62                	push   $0x62
  8023ed:	68 9b 37 80 00       	push   $0x80379b
  8023f2:	e8 c6 08 00 00       	call   802cbd <_panic>
  8023f7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023fa:	8b 40 02             	mov    0x2(%eax),%eax
  8023fd:	85 c0                	test   %eax,%eax
  8023ff:	74 11                	je     802412 <alloc_block+0x1f2>
  802401:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802404:	8b 40 02             	mov    0x2(%eax),%eax
  802407:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80240a:	8b 52 06             	mov    0x6(%edx),%edx
  80240d:	89 50 06             	mov    %edx,0x6(%eax)
  802410:	eb 14                	jmp    802426 <alloc_block+0x206>
  802412:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802415:	8b 40 06             	mov    0x6(%eax),%eax
  802418:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80241b:	c1 e2 04             	shl    $0x4,%edx
  80241e:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802424:	89 02                	mov    %eax,(%edx)
  802426:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802429:	8b 40 06             	mov    0x6(%eax),%eax
  80242c:	85 c0                	test   %eax,%eax
  80242e:	74 11                	je     802441 <alloc_block+0x221>
  802430:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802433:	8b 40 06             	mov    0x6(%eax),%eax
  802436:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802439:	8b 52 02             	mov    0x2(%edx),%edx
  80243c:	89 50 02             	mov    %edx,0x2(%eax)
  80243f:	eb 14                	jmp    802455 <alloc_block+0x235>
  802441:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802444:	8b 40 02             	mov    0x2(%eax),%eax
  802447:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80244a:	c1 e2 04             	shl    $0x4,%edx
  80244d:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802453:	89 02                	mov    %eax,(%edx)
  802455:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802458:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80245f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802462:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802469:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80246c:	c1 e0 04             	shl    $0x4,%eax
  80246f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802474:	8b 00                	mov    (%eax),%eax
  802476:	8d 50 ff             	lea    -0x1(%eax),%edx
  802479:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80247c:	c1 e0 04             	shl    $0x4,%eax
  80247f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802484:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802486:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802489:	48                   	dec    %eax
  80248a:	ba 01 00 00 00       	mov    $0x1,%edx
  80248f:	88 c1                	mov    %al,%cl
  802491:	d3 e2                	shl    %cl,%edx
  802493:	89 d0                	mov    %edx,%eax
  802495:	89 c2                	mov    %eax,%edx
  802497:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80249a:	31 d0                	xor    %edx,%eax
  80249c:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  80249f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8024a2:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8024a5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024a8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8024ab:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024ae:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8024b0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024b3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8024b7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024ba:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  8024be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024c1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8024c4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024c7:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  8024c9:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8024cd:	75 14                	jne    8024e3 <alloc_block+0x2c3>
  8024cf:	83 ec 04             	sub    $0x4,%esp
  8024d2:	68 78 37 80 00       	push   $0x803778
  8024d7:	6a 69                	push   $0x69
  8024d9:	68 9b 37 80 00       	push   $0x80379b
  8024de:	e8 da 07 00 00       	call   802cbd <_panic>
  8024e3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024e6:	48                   	dec    %eax
  8024e7:	c1 e0 04             	shl    $0x4,%eax
  8024ea:	05 60 40 80 00       	add    $0x804060,%eax
  8024ef:	8b 10                	mov    (%eax),%edx
  8024f1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024f4:	89 50 02             	mov    %edx,0x2(%eax)
  8024f7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024fa:	8b 40 02             	mov    0x2(%eax),%eax
  8024fd:	85 c0                	test   %eax,%eax
  8024ff:	74 16                	je     802517 <alloc_block+0x2f7>
  802501:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802504:	48                   	dec    %eax
  802505:	c1 e0 04             	shl    $0x4,%eax
  802508:	05 60 40 80 00       	add    $0x804060,%eax
  80250d:	8b 00                	mov    (%eax),%eax
  80250f:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802512:	89 50 06             	mov    %edx,0x6(%eax)
  802515:	eb 12                	jmp    802529 <alloc_block+0x309>
  802517:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80251a:	48                   	dec    %eax
  80251b:	c1 e0 04             	shl    $0x4,%eax
  80251e:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802524:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802527:	89 02                	mov    %eax,(%edx)
  802529:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80252c:	48                   	dec    %eax
  80252d:	c1 e0 04             	shl    $0x4,%eax
  802530:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802536:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802539:	89 02                	mov    %eax,(%edx)
  80253b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80253e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802545:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802548:	48                   	dec    %eax
  802549:	89 c2                	mov    %eax,%edx
  80254b:	c1 e2 04             	shl    $0x4,%edx
  80254e:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802554:	8b 12                	mov    (%edx),%edx
  802556:	42                   	inc    %edx
  802557:	c1 e0 04             	shl    $0x4,%eax
  80255a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80255f:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802561:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802565:	75 14                	jne    80257b <alloc_block+0x35b>
  802567:	83 ec 04             	sub    $0x4,%esp
  80256a:	68 78 37 80 00       	push   $0x803778
  80256f:	6a 6a                	push   $0x6a
  802571:	68 9b 37 80 00       	push   $0x80379b
  802576:	e8 42 07 00 00       	call   802cbd <_panic>
  80257b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80257e:	48                   	dec    %eax
  80257f:	c1 e0 04             	shl    $0x4,%eax
  802582:	05 60 40 80 00       	add    $0x804060,%eax
  802587:	8b 10                	mov    (%eax),%edx
  802589:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80258c:	89 50 02             	mov    %edx,0x2(%eax)
  80258f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802592:	8b 40 02             	mov    0x2(%eax),%eax
  802595:	85 c0                	test   %eax,%eax
  802597:	74 16                	je     8025af <alloc_block+0x38f>
  802599:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80259c:	48                   	dec    %eax
  80259d:	c1 e0 04             	shl    $0x4,%eax
  8025a0:	05 60 40 80 00       	add    $0x804060,%eax
  8025a5:	8b 00                	mov    (%eax),%eax
  8025a7:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025aa:	89 50 06             	mov    %edx,0x6(%eax)
  8025ad:	eb 12                	jmp    8025c1 <alloc_block+0x3a1>
  8025af:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025b2:	48                   	dec    %eax
  8025b3:	c1 e0 04             	shl    $0x4,%eax
  8025b6:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8025bc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025bf:	89 02                	mov    %eax,(%edx)
  8025c1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025c4:	48                   	dec    %eax
  8025c5:	c1 e0 04             	shl    $0x4,%eax
  8025c8:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8025ce:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025d1:	89 02                	mov    %eax,(%edx)
  8025d3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025d6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025dd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025e0:	48                   	dec    %eax
  8025e1:	89 c2                	mov    %eax,%edx
  8025e3:	c1 e2 04             	shl    $0x4,%edx
  8025e6:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8025ec:	8b 12                	mov    (%edx),%edx
  8025ee:	42                   	inc    %edx
  8025ef:	c1 e0 04             	shl    $0x4,%eax
  8025f2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025f7:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8025f9:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8025fc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025ff:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802602:	0f 87 c5 fd ff ff    	ja     8023cd <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802608:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80260b:	c1 e0 04             	shl    $0x4,%eax
  80260e:	05 60 40 80 00       	add    $0x804060,%eax
  802613:	8b 00                	mov    (%eax),%eax
  802615:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802618:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80261c:	75 14                	jne    802632 <alloc_block+0x412>
  80261e:	83 ec 04             	sub    $0x4,%esp
  802621:	68 b3 37 80 00       	push   $0x8037b3
  802626:	6a 6e                	push   $0x6e
  802628:	68 9b 37 80 00       	push   $0x80379b
  80262d:	e8 8b 06 00 00       	call   802cbd <_panic>
  802632:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802635:	8b 40 02             	mov    0x2(%eax),%eax
  802638:	85 c0                	test   %eax,%eax
  80263a:	74 11                	je     80264d <alloc_block+0x42d>
  80263c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80263f:	8b 40 02             	mov    0x2(%eax),%eax
  802642:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802645:	8b 52 06             	mov    0x6(%edx),%edx
  802648:	89 50 06             	mov    %edx,0x6(%eax)
  80264b:	eb 14                	jmp    802661 <alloc_block+0x441>
  80264d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802650:	8b 40 06             	mov    0x6(%eax),%eax
  802653:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802656:	c1 e2 04             	shl    $0x4,%edx
  802659:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80265f:	89 02                	mov    %eax,(%edx)
  802661:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802664:	8b 40 06             	mov    0x6(%eax),%eax
  802667:	85 c0                	test   %eax,%eax
  802669:	74 11                	je     80267c <alloc_block+0x45c>
  80266b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80266e:	8b 40 06             	mov    0x6(%eax),%eax
  802671:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802674:	8b 52 02             	mov    0x2(%edx),%edx
  802677:	89 50 02             	mov    %edx,0x2(%eax)
  80267a:	eb 14                	jmp    802690 <alloc_block+0x470>
  80267c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80267f:	8b 40 02             	mov    0x2(%eax),%eax
  802682:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802685:	c1 e2 04             	shl    $0x4,%edx
  802688:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80268e:	89 02                	mov    %eax,(%edx)
  802690:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802693:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80269a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80269d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026a7:	c1 e0 04             	shl    $0x4,%eax
  8026aa:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026af:	8b 00                	mov    (%eax),%eax
  8026b1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026b7:	c1 e0 04             	shl    $0x4,%eax
  8026ba:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026bf:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8026c1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026c4:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8026c8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026cb:	83 c0 0a             	add    $0xa,%eax
  8026ce:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8026d1:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8026d4:	c9                   	leave  
  8026d5:	c3                   	ret    

008026d6 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8026d6:	55                   	push   %ebp
  8026d7:	89 e5                	mov    %esp,%ebp
  8026d9:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8026dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8026df:	83 e8 0a             	sub    $0xa,%eax
  8026e2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8026e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8026eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026ee:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8026f2:	e9 1a 01 00 00       	jmp    802811 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8026f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026fa:	83 c0 0a             	add    $0xa,%eax
  8026fd:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802700:	ff 75 ec             	pushl  -0x14(%ebp)
  802703:	e8 e8 fa ff ff       	call   8021f0 <get_block_size>
  802708:	83 c4 04             	add    $0x4,%esp
  80270b:	33 45 f4             	xor    -0xc(%ebp),%eax
  80270e:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802711:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802714:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802717:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80271a:	8a 40 01             	mov    0x1(%eax),%al
  80271d:	3c 01                	cmp    $0x1,%al
  80271f:	0f 85 f9 00 00 00    	jne    80281e <free_block+0x148>
  802725:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802728:	8a 10                	mov    (%eax),%dl
  80272a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80272d:	8a 00                	mov    (%eax),%al
  80272f:	38 c2                	cmp    %al,%dl
  802731:	0f 85 e7 00 00 00    	jne    80281e <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802737:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80273a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80273d:	73 06                	jae    802745 <free_block+0x6f>
  80273f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802742:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802745:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802749:	75 17                	jne    802762 <free_block+0x8c>
  80274b:	83 ec 04             	sub    $0x4,%esp
  80274e:	68 b3 37 80 00       	push   $0x8037b3
  802753:	68 83 00 00 00       	push   $0x83
  802758:	68 9b 37 80 00       	push   $0x80379b
  80275d:	e8 5b 05 00 00       	call   802cbd <_panic>
  802762:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802765:	8b 40 02             	mov    0x2(%eax),%eax
  802768:	85 c0                	test   %eax,%eax
  80276a:	74 11                	je     80277d <free_block+0xa7>
  80276c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80276f:	8b 40 02             	mov    0x2(%eax),%eax
  802772:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802775:	8b 52 06             	mov    0x6(%edx),%edx
  802778:	89 50 06             	mov    %edx,0x6(%eax)
  80277b:	eb 19                	jmp    802796 <free_block+0xc0>
  80277d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802780:	8a 00                	mov    (%eax),%al
  802782:	0f b6 d0             	movzbl %al,%edx
  802785:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802788:	8b 40 06             	mov    0x6(%eax),%eax
  80278b:	c1 e2 04             	shl    $0x4,%edx
  80278e:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802794:	89 02                	mov    %eax,(%edx)
  802796:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802799:	8b 40 06             	mov    0x6(%eax),%eax
  80279c:	85 c0                	test   %eax,%eax
  80279e:	74 11                	je     8027b1 <free_block+0xdb>
  8027a0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027a3:	8b 40 06             	mov    0x6(%eax),%eax
  8027a6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8027a9:	8b 52 02             	mov    0x2(%edx),%edx
  8027ac:	89 50 02             	mov    %edx,0x2(%eax)
  8027af:	eb 19                	jmp    8027ca <free_block+0xf4>
  8027b1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027b4:	8a 00                	mov    (%eax),%al
  8027b6:	0f b6 d0             	movzbl %al,%edx
  8027b9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027bc:	8b 40 02             	mov    0x2(%eax),%eax
  8027bf:	c1 e2 04             	shl    $0x4,%edx
  8027c2:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8027c8:	89 02                	mov    %eax,(%edx)
  8027ca:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027cd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8027d4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027d7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027de:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027e1:	8a 00                	mov    (%eax),%al
  8027e3:	0f b6 c0             	movzbl %al,%eax
  8027e6:	89 c2                	mov    %eax,%edx
  8027e8:	c1 e2 04             	shl    $0x4,%edx
  8027eb:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8027f1:	8b 12                	mov    (%edx),%edx
  8027f3:	4a                   	dec    %edx
  8027f4:	c1 e0 04             	shl    $0x4,%eax
  8027f7:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027fc:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8027fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802801:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802804:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802807:	8a 00                	mov    (%eax),%al
  802809:	8d 50 01             	lea    0x1(%eax),%edx
  80280c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80280f:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802811:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802814:	8a 00                	mov    (%eax),%al
  802816:	3c 0b                	cmp    $0xb,%al
  802818:	0f 86 d9 fe ff ff    	jbe    8026f7 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80281e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802821:	8a 00                	mov    (%eax),%al
  802823:	3c 0b                	cmp    $0xb,%al
  802825:	76 1c                	jbe    802843 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802827:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80282a:	83 c0 0a             	add    $0xa,%eax
  80282d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802830:	83 ec 0c             	sub    $0xc,%esp
  802833:	ff 75 e0             	pushl  -0x20(%ebp)
  802836:	e8 19 ed ff ff       	call   801554 <delete_buddy_space>
  80283b:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80283e:	e9 af 00 00 00       	jmp    8028f2 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802843:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802847:	75 17                	jne    802860 <free_block+0x18a>
  802849:	83 ec 04             	sub    $0x4,%esp
  80284c:	68 78 37 80 00       	push   $0x803778
  802851:	68 8d 00 00 00       	push   $0x8d
  802856:	68 9b 37 80 00       	push   $0x80379b
  80285b:	e8 5d 04 00 00       	call   802cbd <_panic>
  802860:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802863:	8a 00                	mov    (%eax),%al
  802865:	0f b6 c0             	movzbl %al,%eax
  802868:	c1 e0 04             	shl    $0x4,%eax
  80286b:	05 60 40 80 00       	add    $0x804060,%eax
  802870:	8b 10                	mov    (%eax),%edx
  802872:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802875:	89 50 02             	mov    %edx,0x2(%eax)
  802878:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80287b:	8b 40 02             	mov    0x2(%eax),%eax
  80287e:	85 c0                	test   %eax,%eax
  802880:	74 1a                	je     80289c <free_block+0x1c6>
  802882:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802885:	8a 00                	mov    (%eax),%al
  802887:	0f b6 c0             	movzbl %al,%eax
  80288a:	c1 e0 04             	shl    $0x4,%eax
  80288d:	05 60 40 80 00       	add    $0x804060,%eax
  802892:	8b 00                	mov    (%eax),%eax
  802894:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802897:	89 50 06             	mov    %edx,0x6(%eax)
  80289a:	eb 16                	jmp    8028b2 <free_block+0x1dc>
  80289c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80289f:	8a 00                	mov    (%eax),%al
  8028a1:	0f b6 c0             	movzbl %al,%eax
  8028a4:	c1 e0 04             	shl    $0x4,%eax
  8028a7:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8028ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028b0:	89 02                	mov    %eax,(%edx)
  8028b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028b5:	8a 00                	mov    (%eax),%al
  8028b7:	0f b6 c0             	movzbl %al,%eax
  8028ba:	c1 e0 04             	shl    $0x4,%eax
  8028bd:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8028c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028c6:	89 02                	mov    %eax,(%edx)
  8028c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028cb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028d5:	8a 00                	mov    (%eax),%al
  8028d7:	0f b6 c0             	movzbl %al,%eax
  8028da:	89 c2                	mov    %eax,%edx
  8028dc:	c1 e2 04             	shl    $0x4,%edx
  8028df:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8028e5:	8b 12                	mov    (%edx),%edx
  8028e7:	42                   	inc    %edx
  8028e8:	c1 e0 04             	shl    $0x4,%eax
  8028eb:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028f0:	89 10                	mov    %edx,(%eax)
}
  8028f2:	90                   	nop
  8028f3:	c9                   	leave  
  8028f4:	c3                   	ret    

008028f5 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8028f5:	55                   	push   %ebp
  8028f6:	89 e5                	mov    %esp,%ebp
  8028f8:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  8028fb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8028ff:	75 13                	jne    802914 <realloc_block+0x1f>
  802901:	83 ec 0c             	sub    $0xc,%esp
  802904:	ff 75 0c             	pushl  0xc(%ebp)
  802907:	e8 14 f9 ff ff       	call   802220 <alloc_block>
  80290c:	83 c4 10             	add    $0x10,%esp
  80290f:	e9 a7 03 00 00       	jmp    802cbb <realloc_block+0x3c6>
	if(newSize==0){
  802914:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802918:	75 18                	jne    802932 <realloc_block+0x3d>
		free_block(va);
  80291a:	83 ec 0c             	sub    $0xc,%esp
  80291d:	ff 75 08             	pushl  0x8(%ebp)
  802920:	e8 b1 fd ff ff       	call   8026d6 <free_block>
  802925:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802928:	b8 00 00 00 00       	mov    $0x0,%eax
  80292d:	e9 89 03 00 00       	jmp    802cbb <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802932:	8b 45 08             	mov    0x8(%ebp),%eax
  802935:	83 e8 0a             	sub    $0xa,%eax
  802938:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80293b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80293e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802941:	8b 45 0c             	mov    0xc(%ebp),%eax
  802944:	83 c0 0a             	add    $0xa,%eax
  802947:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  80294a:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802951:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802958:	eb 1e                	jmp    802978 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  80295a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80295d:	ba 01 00 00 00       	mov    $0x1,%edx
  802962:	88 c1                	mov    %al,%cl
  802964:	d3 e2                	shl    %cl,%edx
  802966:	89 d0                	mov    %edx,%eax
  802968:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80296b:	72 08                	jb     802975 <realloc_block+0x80>
			needed_level=i;
  80296d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802970:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802973:	eb 09                	jmp    80297e <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802975:	ff 45 f0             	incl   -0x10(%ebp)
  802978:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80297c:	7e dc                	jle    80295a <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  80297e:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802982:	75 0a                	jne    80298e <realloc_block+0x99>
  802984:	b8 00 00 00 00       	mov    $0x0,%eax
  802989:	e9 2d 03 00 00       	jmp    802cbb <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  80298e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802991:	8a 00                	mov    (%eax),%al
  802993:	0f b6 c0             	movzbl %al,%eax
  802996:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802999:	0f 8c 0b 01 00 00    	jl     802aaa <realloc_block+0x1b5>
		while(cur->level>needed_level){
  80299f:	e9 ed 00 00 00       	jmp    802a91 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  8029a4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029a7:	8a 00                	mov    (%eax),%al
  8029a9:	0f b6 c0             	movzbl %al,%eax
  8029ac:	48                   	dec    %eax
  8029ad:	ba 01 00 00 00       	mov    $0x1,%edx
  8029b2:	88 c1                	mov    %al,%cl
  8029b4:	d3 e2                	shl    %cl,%edx
  8029b6:	89 d0                	mov    %edx,%eax
  8029b8:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8029bb:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8029be:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8029c1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8029c4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029c7:	8a 00                	mov    (%eax),%al
  8029c9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029cc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029cf:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8029d1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029d4:	8a 10                	mov    (%eax),%dl
  8029d6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029d9:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8029db:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029de:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8029e2:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8029e6:	75 17                	jne    8029ff <realloc_block+0x10a>
  8029e8:	83 ec 04             	sub    $0x4,%esp
  8029eb:	68 78 37 80 00       	push   $0x803778
  8029f0:	68 b4 00 00 00       	push   $0xb4
  8029f5:	68 9b 37 80 00       	push   $0x80379b
  8029fa:	e8 be 02 00 00       	call   802cbd <_panic>
  8029ff:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a02:	8a 00                	mov    (%eax),%al
  802a04:	0f b6 c0             	movzbl %al,%eax
  802a07:	c1 e0 04             	shl    $0x4,%eax
  802a0a:	05 60 40 80 00       	add    $0x804060,%eax
  802a0f:	8b 10                	mov    (%eax),%edx
  802a11:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a14:	89 50 02             	mov    %edx,0x2(%eax)
  802a17:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a1a:	8b 40 02             	mov    0x2(%eax),%eax
  802a1d:	85 c0                	test   %eax,%eax
  802a1f:	74 1a                	je     802a3b <realloc_block+0x146>
  802a21:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a24:	8a 00                	mov    (%eax),%al
  802a26:	0f b6 c0             	movzbl %al,%eax
  802a29:	c1 e0 04             	shl    $0x4,%eax
  802a2c:	05 60 40 80 00       	add    $0x804060,%eax
  802a31:	8b 00                	mov    (%eax),%eax
  802a33:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802a36:	89 50 06             	mov    %edx,0x6(%eax)
  802a39:	eb 16                	jmp    802a51 <realloc_block+0x15c>
  802a3b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a3e:	8a 00                	mov    (%eax),%al
  802a40:	0f b6 c0             	movzbl %al,%eax
  802a43:	c1 e0 04             	shl    $0x4,%eax
  802a46:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802a4c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a4f:	89 02                	mov    %eax,(%edx)
  802a51:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a54:	8a 00                	mov    (%eax),%al
  802a56:	0f b6 c0             	movzbl %al,%eax
  802a59:	c1 e0 04             	shl    $0x4,%eax
  802a5c:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802a62:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a65:	89 02                	mov    %eax,(%edx)
  802a67:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a6a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a71:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a74:	8a 00                	mov    (%eax),%al
  802a76:	0f b6 c0             	movzbl %al,%eax
  802a79:	89 c2                	mov    %eax,%edx
  802a7b:	c1 e2 04             	shl    $0x4,%edx
  802a7e:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a84:	8b 12                	mov    (%edx),%edx
  802a86:	42                   	inc    %edx
  802a87:	c1 e0 04             	shl    $0x4,%eax
  802a8a:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a8f:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802a91:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a94:	8a 00                	mov    (%eax),%al
  802a96:	0f b6 c0             	movzbl %al,%eax
  802a99:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802a9c:	0f 8f 02 ff ff ff    	jg     8029a4 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802aa2:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa5:	e9 11 02 00 00       	jmp    802cbb <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802aaa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802aad:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802ab0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ab3:	8a 00                	mov    (%eax),%al
  802ab5:	0f b6 c0             	movzbl %al,%eax
  802ab8:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802abb:	eb 42                	jmp    802aff <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802abd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ac0:	ba 01 00 00 00       	mov    $0x1,%edx
  802ac5:	88 c1                	mov    %al,%cl
  802ac7:	d3 e2                	shl    %cl,%edx
  802ac9:	89 d0                	mov    %edx,%eax
  802acb:	33 45 ec             	xor    -0x14(%ebp),%eax
  802ace:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802ad1:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802ad4:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802ad7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ada:	8a 40 01             	mov    0x1(%eax),%al
  802add:	3c 01                	cmp    $0x1,%al
  802adf:	75 26                	jne    802b07 <realloc_block+0x212>
  802ae1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ae4:	8a 00                	mov    (%eax),%al
  802ae6:	0f b6 c0             	movzbl %al,%eax
  802ae9:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802aec:	75 19                	jne    802b07 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802aee:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802af1:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802af4:	73 06                	jae    802afc <realloc_block+0x207>
  802af6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802af9:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802afc:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802aff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802b02:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b05:	7c b6                	jl     802abd <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802b07:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802b0a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b0d:	0f 85 56 01 00 00    	jne    802c69 <realloc_block+0x374>
		check_address=address;
  802b13:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b16:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802b19:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b1c:	8a 00                	mov    (%eax),%al
  802b1e:	0f b6 c0             	movzbl %al,%eax
  802b21:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802b24:	e9 e4 00 00 00       	jmp    802c0d <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802b29:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802b2c:	ba 01 00 00 00       	mov    $0x1,%edx
  802b31:	88 c1                	mov    %al,%cl
  802b33:	d3 e2                	shl    %cl,%edx
  802b35:	89 d0                	mov    %edx,%eax
  802b37:	33 45 ec             	xor    -0x14(%ebp),%eax
  802b3a:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802b3d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b40:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802b43:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802b47:	75 17                	jne    802b60 <realloc_block+0x26b>
  802b49:	83 ec 04             	sub    $0x4,%esp
  802b4c:	68 b3 37 80 00       	push   $0x8037b3
  802b51:	68 ca 00 00 00       	push   $0xca
  802b56:	68 9b 37 80 00       	push   $0x80379b
  802b5b:	e8 5d 01 00 00       	call   802cbd <_panic>
  802b60:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b63:	8b 40 02             	mov    0x2(%eax),%eax
  802b66:	85 c0                	test   %eax,%eax
  802b68:	74 11                	je     802b7b <realloc_block+0x286>
  802b6a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b6d:	8b 40 02             	mov    0x2(%eax),%eax
  802b70:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802b73:	8b 52 06             	mov    0x6(%edx),%edx
  802b76:	89 50 06             	mov    %edx,0x6(%eax)
  802b79:	eb 19                	jmp    802b94 <realloc_block+0x29f>
  802b7b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b7e:	8a 00                	mov    (%eax),%al
  802b80:	0f b6 d0             	movzbl %al,%edx
  802b83:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b86:	8b 40 06             	mov    0x6(%eax),%eax
  802b89:	c1 e2 04             	shl    $0x4,%edx
  802b8c:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802b92:	89 02                	mov    %eax,(%edx)
  802b94:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b97:	8b 40 06             	mov    0x6(%eax),%eax
  802b9a:	85 c0                	test   %eax,%eax
  802b9c:	74 11                	je     802baf <realloc_block+0x2ba>
  802b9e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ba1:	8b 40 06             	mov    0x6(%eax),%eax
  802ba4:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802ba7:	8b 52 02             	mov    0x2(%edx),%edx
  802baa:	89 50 02             	mov    %edx,0x2(%eax)
  802bad:	eb 19                	jmp    802bc8 <realloc_block+0x2d3>
  802baf:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bb2:	8a 00                	mov    (%eax),%al
  802bb4:	0f b6 d0             	movzbl %al,%edx
  802bb7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bba:	8b 40 02             	mov    0x2(%eax),%eax
  802bbd:	c1 e2 04             	shl    $0x4,%edx
  802bc0:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802bc6:	89 02                	mov    %eax,(%edx)
  802bc8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bcb:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802bd2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bd5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bdc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bdf:	8a 00                	mov    (%eax),%al
  802be1:	0f b6 c0             	movzbl %al,%eax
  802be4:	89 c2                	mov    %eax,%edx
  802be6:	c1 e2 04             	shl    $0x4,%edx
  802be9:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802bef:	8b 12                	mov    (%edx),%edx
  802bf1:	4a                   	dec    %edx
  802bf2:	c1 e0 04             	shl    $0x4,%eax
  802bf5:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bfa:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802bfc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bff:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c02:	73 06                	jae    802c0a <realloc_block+0x315>
  802c04:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c07:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802c0a:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802c0d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c10:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c13:	0f 8c 10 ff ff ff    	jl     802b29 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802c19:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c1c:	83 c0 0a             	add    $0xa,%eax
  802c1f:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802c22:	8b 45 08             	mov    0x8(%ebp),%eax
  802c25:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802c28:	74 23                	je     802c4d <realloc_block+0x358>
  802c2a:	83 ec 0c             	sub    $0xc,%esp
  802c2d:	ff 75 08             	pushl  0x8(%ebp)
  802c30:	e8 bb f5 ff ff       	call   8021f0 <get_block_size>
  802c35:	83 c4 10             	add    $0x10,%esp
  802c38:	83 e8 0a             	sub    $0xa,%eax
  802c3b:	83 ec 04             	sub    $0x4,%esp
  802c3e:	50                   	push   %eax
  802c3f:	ff 75 08             	pushl  0x8(%ebp)
  802c42:	ff 75 c0             	pushl  -0x40(%ebp)
  802c45:	e8 2d e2 ff ff       	call   800e77 <memmove>
  802c4a:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802c4d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c50:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802c53:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c56:	88 c2                	mov    %al,%dl
  802c58:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c5b:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802c5d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c60:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802c64:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c67:	eb 52                	jmp    802cbb <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802c69:	83 ec 0c             	sub    $0xc,%esp
  802c6c:	ff 75 0c             	pushl  0xc(%ebp)
  802c6f:	e8 ac f5 ff ff       	call   802220 <alloc_block>
  802c74:	83 c4 10             	add    $0x10,%esp
  802c77:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802c7a:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802c7e:	74 36                	je     802cb6 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802c80:	83 ec 0c             	sub    $0xc,%esp
  802c83:	ff 75 08             	pushl  0x8(%ebp)
  802c86:	e8 65 f5 ff ff       	call   8021f0 <get_block_size>
  802c8b:	83 c4 10             	add    $0x10,%esp
  802c8e:	83 e8 0a             	sub    $0xa,%eax
  802c91:	83 ec 04             	sub    $0x4,%esp
  802c94:	50                   	push   %eax
  802c95:	ff 75 08             	pushl  0x8(%ebp)
  802c98:	ff 75 b8             	pushl  -0x48(%ebp)
  802c9b:	e8 5f e1 ff ff       	call   800dff <memcpy>
  802ca0:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802ca3:	83 ec 0c             	sub    $0xc,%esp
  802ca6:	ff 75 08             	pushl  0x8(%ebp)
  802ca9:	e8 28 fa ff ff       	call   8026d6 <free_block>
  802cae:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802cb1:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802cb4:	eb 05                	jmp    802cbb <realloc_block+0x3c6>
	}
	return NULL;
  802cb6:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802cbb:	c9                   	leave  
  802cbc:	c3                   	ret    

00802cbd <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802cbd:	55                   	push   %ebp
  802cbe:	89 e5                	mov    %esp,%ebp
  802cc0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802cc3:	8d 45 10             	lea    0x10(%ebp),%eax
  802cc6:	83 c0 04             	add    $0x4,%eax
  802cc9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802ccc:	a1 d4 41 a8 00       	mov    0xa841d4,%eax
  802cd1:	85 c0                	test   %eax,%eax
  802cd3:	74 16                	je     802ceb <_panic+0x2e>
		cprintf("%s: ", argv0);
  802cd5:	a1 d4 41 a8 00       	mov    0xa841d4,%eax
  802cda:	83 ec 08             	sub    $0x8,%esp
  802cdd:	50                   	push   %eax
  802cde:	68 d4 37 80 00       	push   $0x8037d4
  802ce3:	e8 ad d7 ff ff       	call   800495 <cprintf>
  802ce8:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802ceb:	a1 04 40 80 00       	mov    0x804004,%eax
  802cf0:	83 ec 0c             	sub    $0xc,%esp
  802cf3:	ff 75 0c             	pushl  0xc(%ebp)
  802cf6:	ff 75 08             	pushl  0x8(%ebp)
  802cf9:	50                   	push   %eax
  802cfa:	68 dc 37 80 00       	push   $0x8037dc
  802cff:	6a 74                	push   $0x74
  802d01:	e8 bc d7 ff ff       	call   8004c2 <cprintf_colored>
  802d06:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802d09:	8b 45 10             	mov    0x10(%ebp),%eax
  802d0c:	83 ec 08             	sub    $0x8,%esp
  802d0f:	ff 75 f4             	pushl  -0xc(%ebp)
  802d12:	50                   	push   %eax
  802d13:	e8 0e d7 ff ff       	call   800426 <vcprintf>
  802d18:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802d1b:	83 ec 08             	sub    $0x8,%esp
  802d1e:	6a 00                	push   $0x0
  802d20:	68 04 38 80 00       	push   $0x803804
  802d25:	e8 fc d6 ff ff       	call   800426 <vcprintf>
  802d2a:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802d2d:	e8 75 d6 ff ff       	call   8003a7 <exit>

	// should not return here
	while (1) ;
  802d32:	eb fe                	jmp    802d32 <_panic+0x75>

00802d34 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802d34:	55                   	push   %ebp
  802d35:	89 e5                	mov    %esp,%ebp
  802d37:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802d3a:	a1 20 40 80 00       	mov    0x804020,%eax
  802d3f:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802d45:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d48:	39 c2                	cmp    %eax,%edx
  802d4a:	74 14                	je     802d60 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802d4c:	83 ec 04             	sub    $0x4,%esp
  802d4f:	68 08 38 80 00       	push   $0x803808
  802d54:	6a 26                	push   $0x26
  802d56:	68 54 38 80 00       	push   $0x803854
  802d5b:	e8 5d ff ff ff       	call   802cbd <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802d60:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802d67:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802d6e:	e9 c5 00 00 00       	jmp    802e38 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802d73:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d76:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802d7d:	8b 45 08             	mov    0x8(%ebp),%eax
  802d80:	01 d0                	add    %edx,%eax
  802d82:	8b 00                	mov    (%eax),%eax
  802d84:	85 c0                	test   %eax,%eax
  802d86:	75 08                	jne    802d90 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802d88:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802d8b:	e9 a5 00 00 00       	jmp    802e35 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802d90:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802d97:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802d9e:	eb 69                	jmp    802e09 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802da0:	a1 20 40 80 00       	mov    0x804020,%eax
  802da5:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802dab:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802dae:	89 d0                	mov    %edx,%eax
  802db0:	01 c0                	add    %eax,%eax
  802db2:	01 d0                	add    %edx,%eax
  802db4:	c1 e0 03             	shl    $0x3,%eax
  802db7:	01 c8                	add    %ecx,%eax
  802db9:	8a 40 04             	mov    0x4(%eax),%al
  802dbc:	84 c0                	test   %al,%al
  802dbe:	75 46                	jne    802e06 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802dc0:	a1 20 40 80 00       	mov    0x804020,%eax
  802dc5:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802dcb:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802dce:	89 d0                	mov    %edx,%eax
  802dd0:	01 c0                	add    %eax,%eax
  802dd2:	01 d0                	add    %edx,%eax
  802dd4:	c1 e0 03             	shl    $0x3,%eax
  802dd7:	01 c8                	add    %ecx,%eax
  802dd9:	8b 00                	mov    (%eax),%eax
  802ddb:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802dde:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802de1:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802de6:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802de8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802deb:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802df2:	8b 45 08             	mov    0x8(%ebp),%eax
  802df5:	01 c8                	add    %ecx,%eax
  802df7:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802df9:	39 c2                	cmp    %eax,%edx
  802dfb:	75 09                	jne    802e06 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802dfd:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802e04:	eb 15                	jmp    802e1b <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802e06:	ff 45 e8             	incl   -0x18(%ebp)
  802e09:	a1 20 40 80 00       	mov    0x804020,%eax
  802e0e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802e14:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e17:	39 c2                	cmp    %eax,%edx
  802e19:	77 85                	ja     802da0 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802e1b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802e1f:	75 14                	jne    802e35 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802e21:	83 ec 04             	sub    $0x4,%esp
  802e24:	68 60 38 80 00       	push   $0x803860
  802e29:	6a 3a                	push   $0x3a
  802e2b:	68 54 38 80 00       	push   $0x803854
  802e30:	e8 88 fe ff ff       	call   802cbd <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802e35:	ff 45 f0             	incl   -0x10(%ebp)
  802e38:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e3b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802e3e:	0f 8c 2f ff ff ff    	jl     802d73 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802e44:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802e4b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802e52:	eb 26                	jmp    802e7a <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802e54:	a1 20 40 80 00       	mov    0x804020,%eax
  802e59:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802e5f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802e62:	89 d0                	mov    %edx,%eax
  802e64:	01 c0                	add    %eax,%eax
  802e66:	01 d0                	add    %edx,%eax
  802e68:	c1 e0 03             	shl    $0x3,%eax
  802e6b:	01 c8                	add    %ecx,%eax
  802e6d:	8a 40 04             	mov    0x4(%eax),%al
  802e70:	3c 01                	cmp    $0x1,%al
  802e72:	75 03                	jne    802e77 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802e74:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802e77:	ff 45 e0             	incl   -0x20(%ebp)
  802e7a:	a1 20 40 80 00       	mov    0x804020,%eax
  802e7f:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802e85:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e88:	39 c2                	cmp    %eax,%edx
  802e8a:	77 c8                	ja     802e54 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802e8c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e8f:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802e92:	74 14                	je     802ea8 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802e94:	83 ec 04             	sub    $0x4,%esp
  802e97:	68 b4 38 80 00       	push   $0x8038b4
  802e9c:	6a 44                	push   $0x44
  802e9e:	68 54 38 80 00       	push   $0x803854
  802ea3:	e8 15 fe ff ff       	call   802cbd <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802ea8:	90                   	nop
  802ea9:	c9                   	leave  
  802eaa:	c3                   	ret    
  802eab:	90                   	nop

00802eac <__udivdi3>:
  802eac:	55                   	push   %ebp
  802ead:	57                   	push   %edi
  802eae:	56                   	push   %esi
  802eaf:	53                   	push   %ebx
  802eb0:	83 ec 1c             	sub    $0x1c,%esp
  802eb3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802eb7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802ebb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802ebf:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802ec3:	89 ca                	mov    %ecx,%edx
  802ec5:	89 f8                	mov    %edi,%eax
  802ec7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802ecb:	85 f6                	test   %esi,%esi
  802ecd:	75 2d                	jne    802efc <__udivdi3+0x50>
  802ecf:	39 cf                	cmp    %ecx,%edi
  802ed1:	77 65                	ja     802f38 <__udivdi3+0x8c>
  802ed3:	89 fd                	mov    %edi,%ebp
  802ed5:	85 ff                	test   %edi,%edi
  802ed7:	75 0b                	jne    802ee4 <__udivdi3+0x38>
  802ed9:	b8 01 00 00 00       	mov    $0x1,%eax
  802ede:	31 d2                	xor    %edx,%edx
  802ee0:	f7 f7                	div    %edi
  802ee2:	89 c5                	mov    %eax,%ebp
  802ee4:	31 d2                	xor    %edx,%edx
  802ee6:	89 c8                	mov    %ecx,%eax
  802ee8:	f7 f5                	div    %ebp
  802eea:	89 c1                	mov    %eax,%ecx
  802eec:	89 d8                	mov    %ebx,%eax
  802eee:	f7 f5                	div    %ebp
  802ef0:	89 cf                	mov    %ecx,%edi
  802ef2:	89 fa                	mov    %edi,%edx
  802ef4:	83 c4 1c             	add    $0x1c,%esp
  802ef7:	5b                   	pop    %ebx
  802ef8:	5e                   	pop    %esi
  802ef9:	5f                   	pop    %edi
  802efa:	5d                   	pop    %ebp
  802efb:	c3                   	ret    
  802efc:	39 ce                	cmp    %ecx,%esi
  802efe:	77 28                	ja     802f28 <__udivdi3+0x7c>
  802f00:	0f bd fe             	bsr    %esi,%edi
  802f03:	83 f7 1f             	xor    $0x1f,%edi
  802f06:	75 40                	jne    802f48 <__udivdi3+0x9c>
  802f08:	39 ce                	cmp    %ecx,%esi
  802f0a:	72 0a                	jb     802f16 <__udivdi3+0x6a>
  802f0c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802f10:	0f 87 9e 00 00 00    	ja     802fb4 <__udivdi3+0x108>
  802f16:	b8 01 00 00 00       	mov    $0x1,%eax
  802f1b:	89 fa                	mov    %edi,%edx
  802f1d:	83 c4 1c             	add    $0x1c,%esp
  802f20:	5b                   	pop    %ebx
  802f21:	5e                   	pop    %esi
  802f22:	5f                   	pop    %edi
  802f23:	5d                   	pop    %ebp
  802f24:	c3                   	ret    
  802f25:	8d 76 00             	lea    0x0(%esi),%esi
  802f28:	31 ff                	xor    %edi,%edi
  802f2a:	31 c0                	xor    %eax,%eax
  802f2c:	89 fa                	mov    %edi,%edx
  802f2e:	83 c4 1c             	add    $0x1c,%esp
  802f31:	5b                   	pop    %ebx
  802f32:	5e                   	pop    %esi
  802f33:	5f                   	pop    %edi
  802f34:	5d                   	pop    %ebp
  802f35:	c3                   	ret    
  802f36:	66 90                	xchg   %ax,%ax
  802f38:	89 d8                	mov    %ebx,%eax
  802f3a:	f7 f7                	div    %edi
  802f3c:	31 ff                	xor    %edi,%edi
  802f3e:	89 fa                	mov    %edi,%edx
  802f40:	83 c4 1c             	add    $0x1c,%esp
  802f43:	5b                   	pop    %ebx
  802f44:	5e                   	pop    %esi
  802f45:	5f                   	pop    %edi
  802f46:	5d                   	pop    %ebp
  802f47:	c3                   	ret    
  802f48:	bd 20 00 00 00       	mov    $0x20,%ebp
  802f4d:	89 eb                	mov    %ebp,%ebx
  802f4f:	29 fb                	sub    %edi,%ebx
  802f51:	89 f9                	mov    %edi,%ecx
  802f53:	d3 e6                	shl    %cl,%esi
  802f55:	89 c5                	mov    %eax,%ebp
  802f57:	88 d9                	mov    %bl,%cl
  802f59:	d3 ed                	shr    %cl,%ebp
  802f5b:	89 e9                	mov    %ebp,%ecx
  802f5d:	09 f1                	or     %esi,%ecx
  802f5f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802f63:	89 f9                	mov    %edi,%ecx
  802f65:	d3 e0                	shl    %cl,%eax
  802f67:	89 c5                	mov    %eax,%ebp
  802f69:	89 d6                	mov    %edx,%esi
  802f6b:	88 d9                	mov    %bl,%cl
  802f6d:	d3 ee                	shr    %cl,%esi
  802f6f:	89 f9                	mov    %edi,%ecx
  802f71:	d3 e2                	shl    %cl,%edx
  802f73:	8b 44 24 08          	mov    0x8(%esp),%eax
  802f77:	88 d9                	mov    %bl,%cl
  802f79:	d3 e8                	shr    %cl,%eax
  802f7b:	09 c2                	or     %eax,%edx
  802f7d:	89 d0                	mov    %edx,%eax
  802f7f:	89 f2                	mov    %esi,%edx
  802f81:	f7 74 24 0c          	divl   0xc(%esp)
  802f85:	89 d6                	mov    %edx,%esi
  802f87:	89 c3                	mov    %eax,%ebx
  802f89:	f7 e5                	mul    %ebp
  802f8b:	39 d6                	cmp    %edx,%esi
  802f8d:	72 19                	jb     802fa8 <__udivdi3+0xfc>
  802f8f:	74 0b                	je     802f9c <__udivdi3+0xf0>
  802f91:	89 d8                	mov    %ebx,%eax
  802f93:	31 ff                	xor    %edi,%edi
  802f95:	e9 58 ff ff ff       	jmp    802ef2 <__udivdi3+0x46>
  802f9a:	66 90                	xchg   %ax,%ax
  802f9c:	8b 54 24 08          	mov    0x8(%esp),%edx
  802fa0:	89 f9                	mov    %edi,%ecx
  802fa2:	d3 e2                	shl    %cl,%edx
  802fa4:	39 c2                	cmp    %eax,%edx
  802fa6:	73 e9                	jae    802f91 <__udivdi3+0xe5>
  802fa8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802fab:	31 ff                	xor    %edi,%edi
  802fad:	e9 40 ff ff ff       	jmp    802ef2 <__udivdi3+0x46>
  802fb2:	66 90                	xchg   %ax,%ax
  802fb4:	31 c0                	xor    %eax,%eax
  802fb6:	e9 37 ff ff ff       	jmp    802ef2 <__udivdi3+0x46>
  802fbb:	90                   	nop

00802fbc <__umoddi3>:
  802fbc:	55                   	push   %ebp
  802fbd:	57                   	push   %edi
  802fbe:	56                   	push   %esi
  802fbf:	53                   	push   %ebx
  802fc0:	83 ec 1c             	sub    $0x1c,%esp
  802fc3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802fc7:	8b 74 24 34          	mov    0x34(%esp),%esi
  802fcb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802fcf:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802fd3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802fd7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802fdb:	89 f3                	mov    %esi,%ebx
  802fdd:	89 fa                	mov    %edi,%edx
  802fdf:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802fe3:	89 34 24             	mov    %esi,(%esp)
  802fe6:	85 c0                	test   %eax,%eax
  802fe8:	75 1a                	jne    803004 <__umoddi3+0x48>
  802fea:	39 f7                	cmp    %esi,%edi
  802fec:	0f 86 a2 00 00 00    	jbe    803094 <__umoddi3+0xd8>
  802ff2:	89 c8                	mov    %ecx,%eax
  802ff4:	89 f2                	mov    %esi,%edx
  802ff6:	f7 f7                	div    %edi
  802ff8:	89 d0                	mov    %edx,%eax
  802ffa:	31 d2                	xor    %edx,%edx
  802ffc:	83 c4 1c             	add    $0x1c,%esp
  802fff:	5b                   	pop    %ebx
  803000:	5e                   	pop    %esi
  803001:	5f                   	pop    %edi
  803002:	5d                   	pop    %ebp
  803003:	c3                   	ret    
  803004:	39 f0                	cmp    %esi,%eax
  803006:	0f 87 ac 00 00 00    	ja     8030b8 <__umoddi3+0xfc>
  80300c:	0f bd e8             	bsr    %eax,%ebp
  80300f:	83 f5 1f             	xor    $0x1f,%ebp
  803012:	0f 84 ac 00 00 00    	je     8030c4 <__umoddi3+0x108>
  803018:	bf 20 00 00 00       	mov    $0x20,%edi
  80301d:	29 ef                	sub    %ebp,%edi
  80301f:	89 fe                	mov    %edi,%esi
  803021:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803025:	89 e9                	mov    %ebp,%ecx
  803027:	d3 e0                	shl    %cl,%eax
  803029:	89 d7                	mov    %edx,%edi
  80302b:	89 f1                	mov    %esi,%ecx
  80302d:	d3 ef                	shr    %cl,%edi
  80302f:	09 c7                	or     %eax,%edi
  803031:	89 e9                	mov    %ebp,%ecx
  803033:	d3 e2                	shl    %cl,%edx
  803035:	89 14 24             	mov    %edx,(%esp)
  803038:	89 d8                	mov    %ebx,%eax
  80303a:	d3 e0                	shl    %cl,%eax
  80303c:	89 c2                	mov    %eax,%edx
  80303e:	8b 44 24 08          	mov    0x8(%esp),%eax
  803042:	d3 e0                	shl    %cl,%eax
  803044:	89 44 24 04          	mov    %eax,0x4(%esp)
  803048:	8b 44 24 08          	mov    0x8(%esp),%eax
  80304c:	89 f1                	mov    %esi,%ecx
  80304e:	d3 e8                	shr    %cl,%eax
  803050:	09 d0                	or     %edx,%eax
  803052:	d3 eb                	shr    %cl,%ebx
  803054:	89 da                	mov    %ebx,%edx
  803056:	f7 f7                	div    %edi
  803058:	89 d3                	mov    %edx,%ebx
  80305a:	f7 24 24             	mull   (%esp)
  80305d:	89 c6                	mov    %eax,%esi
  80305f:	89 d1                	mov    %edx,%ecx
  803061:	39 d3                	cmp    %edx,%ebx
  803063:	0f 82 87 00 00 00    	jb     8030f0 <__umoddi3+0x134>
  803069:	0f 84 91 00 00 00    	je     803100 <__umoddi3+0x144>
  80306f:	8b 54 24 04          	mov    0x4(%esp),%edx
  803073:	29 f2                	sub    %esi,%edx
  803075:	19 cb                	sbb    %ecx,%ebx
  803077:	89 d8                	mov    %ebx,%eax
  803079:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80307d:	d3 e0                	shl    %cl,%eax
  80307f:	89 e9                	mov    %ebp,%ecx
  803081:	d3 ea                	shr    %cl,%edx
  803083:	09 d0                	or     %edx,%eax
  803085:	89 e9                	mov    %ebp,%ecx
  803087:	d3 eb                	shr    %cl,%ebx
  803089:	89 da                	mov    %ebx,%edx
  80308b:	83 c4 1c             	add    $0x1c,%esp
  80308e:	5b                   	pop    %ebx
  80308f:	5e                   	pop    %esi
  803090:	5f                   	pop    %edi
  803091:	5d                   	pop    %ebp
  803092:	c3                   	ret    
  803093:	90                   	nop
  803094:	89 fd                	mov    %edi,%ebp
  803096:	85 ff                	test   %edi,%edi
  803098:	75 0b                	jne    8030a5 <__umoddi3+0xe9>
  80309a:	b8 01 00 00 00       	mov    $0x1,%eax
  80309f:	31 d2                	xor    %edx,%edx
  8030a1:	f7 f7                	div    %edi
  8030a3:	89 c5                	mov    %eax,%ebp
  8030a5:	89 f0                	mov    %esi,%eax
  8030a7:	31 d2                	xor    %edx,%edx
  8030a9:	f7 f5                	div    %ebp
  8030ab:	89 c8                	mov    %ecx,%eax
  8030ad:	f7 f5                	div    %ebp
  8030af:	89 d0                	mov    %edx,%eax
  8030b1:	e9 44 ff ff ff       	jmp    802ffa <__umoddi3+0x3e>
  8030b6:	66 90                	xchg   %ax,%ax
  8030b8:	89 c8                	mov    %ecx,%eax
  8030ba:	89 f2                	mov    %esi,%edx
  8030bc:	83 c4 1c             	add    $0x1c,%esp
  8030bf:	5b                   	pop    %ebx
  8030c0:	5e                   	pop    %esi
  8030c1:	5f                   	pop    %edi
  8030c2:	5d                   	pop    %ebp
  8030c3:	c3                   	ret    
  8030c4:	3b 04 24             	cmp    (%esp),%eax
  8030c7:	72 06                	jb     8030cf <__umoddi3+0x113>
  8030c9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8030cd:	77 0f                	ja     8030de <__umoddi3+0x122>
  8030cf:	89 f2                	mov    %esi,%edx
  8030d1:	29 f9                	sub    %edi,%ecx
  8030d3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8030d7:	89 14 24             	mov    %edx,(%esp)
  8030da:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8030de:	8b 44 24 04          	mov    0x4(%esp),%eax
  8030e2:	8b 14 24             	mov    (%esp),%edx
  8030e5:	83 c4 1c             	add    $0x1c,%esp
  8030e8:	5b                   	pop    %ebx
  8030e9:	5e                   	pop    %esi
  8030ea:	5f                   	pop    %edi
  8030eb:	5d                   	pop    %ebp
  8030ec:	c3                   	ret    
  8030ed:	8d 76 00             	lea    0x0(%esi),%esi
  8030f0:	2b 04 24             	sub    (%esp),%eax
  8030f3:	19 fa                	sbb    %edi,%edx
  8030f5:	89 d1                	mov    %edx,%ecx
  8030f7:	89 c6                	mov    %eax,%esi
  8030f9:	e9 71 ff ff ff       	jmp    80306f <__umoddi3+0xb3>
  8030fe:	66 90                	xchg   %ax,%ax
  803100:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803104:	72 ea                	jb     8030f0 <__umoddi3+0x134>
  803106:	89 d9                	mov    %ebx,%ecx
  803108:	e9 62 ff ff ff       	jmp    80306f <__umoddi3+0xb3>
