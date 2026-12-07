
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
  80004b:	e8 48 15 00 00       	call   801598 <malloc>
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
  8000d7:	e8 06 17 00 00       	call   8017e2 <free>
  8000dc:	83 c4 10             	add    $0x10,%esp

	x = malloc(sizeof(unsigned char)*size) ;
  8000df:	83 ec 0c             	sub    $0xc,%esp
  8000e2:	ff 75 f0             	pushl  -0x10(%ebp)
  8000e5:	e8 ae 14 00 00       	call   801598 <malloc>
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
  80012d:	e8 b0 16 00 00       	call   8017e2 <free>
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
  800144:	e8 a2 1d 00 00       	call   801eeb <sys_getenvindex>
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
  8001ed:	e8 f9 1e 00 00       	call   8020eb <sys_utilities>
  8001f2:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001f5:	e8 79 1a 00 00       	call   801c73 <sys_lock_cons>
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
  800211:	e8 f3 1e 00 00       	call   802109 <sys_get_optimal_num_faults>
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
  80024c:	e8 9a 1e 00 00       	call   8020eb <sys_utilities>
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
  80037e:	e8 0a 19 00 00       	call   801c8d <sys_unlock_cons>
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
  80039c:	e8 16 1b 00 00       	call   801eb7 <sys_destroy_env>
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
  8003ad:	e8 6b 1b 00 00       	call   801f1d <sys_exit_env>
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
  800400:	e8 2a 18 00 00       	call   801c2f <sys_cputs>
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
  80047e:	e8 ac 17 00 00       	call   801c2f <sys_cputs>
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
  80050d:	e8 61 17 00 00       	call   801c73 <sys_lock_cons>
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
  80052d:	e8 5b 17 00 00       	call   801c8d <sys_unlock_cons>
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
  800577:	e8 40 29 00 00       	call   802ebc <__udivdi3>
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
  8005c7:	e8 00 2a 00 00       	call   802fcc <__umoddi3>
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
  801389:	e8 e9 0d 00 00       	call   802177 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  80138e:	e8 93 0c 00 00       	call   802026 <sys_get_uheap_strategy>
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
  801518:	e8 7b 00 00 00       	call   801598 <malloc>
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
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  80155a:	8b 45 08             	mov    0x8(%ebp),%eax
  80155d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801560:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801563:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801568:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  80156b:	ff 75 08             	pushl  0x8(%ebp)
  80156e:	e8 46 fe ff ff       	call   8013b9 <ugetindex>
  801573:	83 c4 04             	add    $0x4,%esp
  801576:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  801579:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80157c:	c7 04 85 c0 41 a0 00 	movl   $0x0,0xa041c0(,%eax,4)
  801583:	00 00 00 00 
	free(va);
  801587:	83 ec 0c             	sub    $0xc,%esp
  80158a:	ff 75 08             	pushl  0x8(%ebp)
  80158d:	e8 50 02 00 00       	call   8017e2 <free>
  801592:	83 c4 10             	add    $0x10,%esp
}
  801595:	90                   	nop
  801596:	c9                   	leave  
  801597:	c3                   	ret    

00801598 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801598:	55                   	push   %ebp
  801599:	89 e5                	mov    %esp,%ebp
  80159b:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80159e:	e8 d7 fd ff ff       	call   80137a <uheap_init>
	if (size == 0) return NULL ;
  8015a3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8015a7:	75 0a                	jne    8015b3 <malloc+0x1b>
  8015a9:	b8 00 00 00 00       	mov    $0x0,%eax
  8015ae:	e9 2d 02 00 00       	jmp    8017e0 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8015b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b6:	83 c0 0a             	add    $0xa,%eax
  8015b9:	3d 00 08 00 00       	cmp    $0x800,%eax
  8015be:	77 13                	ja     8015d3 <malloc+0x3b>
  8015c0:	83 ec 0c             	sub    $0xc,%esp
  8015c3:	ff 75 08             	pushl  0x8(%ebp)
  8015c6:	e8 66 0c 00 00       	call   802231 <alloc_block>
  8015cb:	83 c4 10             	add    $0x10,%esp
  8015ce:	e9 0d 02 00 00       	jmp    8017e0 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  8015d3:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8015da:	8b 55 08             	mov    0x8(%ebp),%edx
  8015dd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015e0:	01 d0                	add    %edx,%eax
  8015e2:	48                   	dec    %eax
  8015e3:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8015e6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8015e9:	ba 00 00 00 00       	mov    $0x0,%edx
  8015ee:	f7 75 ec             	divl   -0x14(%ebp)
  8015f1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8015f4:	29 d0                	sub    %edx,%eax
  8015f6:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8015f9:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801600:	76 0a                	jbe    80160c <malloc+0x74>
  801602:	b8 00 00 00 00       	mov    $0x0,%eax
  801607:	e9 d4 01 00 00       	jmp    8017e0 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  80160c:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801613:	a1 08 40 80 00       	mov    0x804008,%eax
  801618:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80161b:	eb 4b                	jmp    801668 <malloc+0xd0>
	{
		if(usz[cur] == size){
  80161d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801620:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801627:	3b 45 08             	cmp    0x8(%ebp),%eax
  80162a:	75 08                	jne    801634 <malloc+0x9c>
			mx = cur;
  80162c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80162f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801632:	eb 3d                	jmp    801671 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801634:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80163b:	74 18                	je     801655 <malloc+0xbd>
  80163d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801640:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801647:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80164a:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801651:	39 c2                	cmp    %eax,%edx
  801653:	73 06                	jae    80165b <malloc+0xc3>
  801655:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801658:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80165b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80165e:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801665:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801668:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80166f:	75 ac                	jne    80161d <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801671:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801678:	0f 84 a3 00 00 00    	je     801721 <malloc+0x189>
  80167e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801681:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801688:	3b 45 08             	cmp    0x8(%ebp),%eax
  80168b:	0f 86 90 00 00 00    	jbe    801721 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801691:	83 ec 0c             	sub    $0xc,%esp
  801694:	ff 75 f0             	pushl  -0x10(%ebp)
  801697:	e8 3c fd ff ff       	call   8013d8 <ugetaddr>
  80169c:	83 c4 10             	add    $0x10,%esp
  80169f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8016a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016a5:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8016ac:	2b 45 08             	sub    0x8(%ebp),%eax
  8016af:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8016b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b5:	c1 e8 0c             	shr    $0xc,%eax
  8016b8:	89 c2                	mov    %eax,%edx
  8016ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016bd:	01 d0                	add    %edx,%eax
  8016bf:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8016c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016c5:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8016cc:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8016cf:	83 ec 0c             	sub    $0xc,%esp
  8016d2:	ff 75 f0             	pushl  -0x10(%ebp)
  8016d5:	e8 0e fd ff ff       	call   8013e8 <uremgap>
  8016da:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8016dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016e0:	8b 55 08             	mov    0x8(%ebp),%edx
  8016e3:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		usz[newadd] = newsz;
  8016ea:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8016ed:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8016f0:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uaddgap(prv, newadd);
  8016f7:	83 ec 08             	sub    $0x8,%esp
  8016fa:	ff 75 dc             	pushl  -0x24(%ebp)
  8016fd:	ff 75 d8             	pushl  -0x28(%ebp)
  801700:	e8 7f fd ff ff       	call   801484 <uaddgap>
  801705:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801708:	83 ec 08             	sub    $0x8,%esp
  80170b:	ff 75 08             	pushl  0x8(%ebp)
  80170e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801711:	e8 45 0a 00 00       	call   80215b <sys_allocate_user_mem>
  801716:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801719:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80171c:	e9 bf 00 00 00       	jmp    8017e0 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801721:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801728:	74 51                	je     80177b <malloc+0x1e3>
  80172a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80172d:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801734:	3b 45 08             	cmp    0x8(%ebp),%eax
  801737:	75 42                	jne    80177b <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801739:	83 ec 0c             	sub    $0xc,%esp
  80173c:	ff 75 f0             	pushl  -0x10(%ebp)
  80173f:	e8 94 fc ff ff       	call   8013d8 <ugetaddr>
  801744:	83 c4 10             	add    $0x10,%esp
  801747:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80174a:	83 ec 0c             	sub    $0xc,%esp
  80174d:	ff 75 f0             	pushl  -0x10(%ebp)
  801750:	e8 93 fc ff ff       	call   8013e8 <uremgap>
  801755:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801758:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80175b:	8b 55 08             	mov    0x8(%ebp),%edx
  80175e:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801765:	83 ec 08             	sub    $0x8,%esp
  801768:	ff 75 08             	pushl  0x8(%ebp)
  80176b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80176e:	e8 e8 09 00 00       	call   80215b <sys_allocate_user_mem>
  801773:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801776:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801779:	eb 65                	jmp    8017e0 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80177b:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801780:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801785:	29 c2                	sub    %eax,%edx
  801787:	89 d0                	mov    %edx,%eax
  801789:	3b 45 08             	cmp    0x8(%ebp),%eax
  80178c:	73 07                	jae    801795 <malloc+0x1fd>
  80178e:	b8 00 00 00 00       	mov    $0x0,%eax
  801793:	eb 4b                	jmp    8017e0 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801795:	a1 4c 40 80 00       	mov    0x80404c,%eax
  80179a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80179d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8017a0:	83 ec 0c             	sub    $0xc,%esp
  8017a3:	50                   	push   %eax
  8017a4:	e8 10 fc ff ff       	call   8013b9 <ugetindex>
  8017a9:	83 c4 10             	add    $0x10,%esp
  8017ac:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8017af:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8017b2:	8b 55 08             	mov    0x8(%ebp),%edx
  8017b5:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uheapPageAllocBreak += size;
  8017bc:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8017c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c5:	01 d0                	add    %edx,%eax
  8017c7:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  8017cc:	83 ec 08             	sub    $0x8,%esp
  8017cf:	ff 75 08             	pushl  0x8(%ebp)
  8017d2:	ff 75 d0             	pushl  -0x30(%ebp)
  8017d5:	e8 81 09 00 00       	call   80215b <sys_allocate_user_mem>
  8017da:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8017dd:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8017e0:	c9                   	leave  
  8017e1:	c3                   	ret    

008017e2 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8017e2:	55                   	push   %ebp
  8017e3:	89 e5                	mov    %esp,%ebp
  8017e5:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8017e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017eb:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8017ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017f1:	85 c0                	test   %eax,%eax
  8017f3:	0f 89 fd 01 00 00    	jns    8019f6 <free+0x214>
  8017f9:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8017fe:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801801:	0f 83 ef 01 00 00    	jae    8019f6 <free+0x214>
  801807:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80180b:	0f 84 e5 01 00 00    	je     8019f6 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801811:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801814:	50                   	push   %eax
  801815:	e8 9f fb ff ff       	call   8013b9 <ugetindex>
  80181a:	83 c4 04             	add    $0x4,%esp
  80181d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801820:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801823:	8b 04 85 c0 41 a0 00 	mov    0xa041c0(,%eax,4),%eax
  80182a:	85 c0                	test   %eax,%eax
  80182c:	74 13                	je     801841 <free+0x5f>
		free_block(virtual_address);
  80182e:	83 ec 0c             	sub    $0xc,%esp
  801831:	ff 75 08             	pushl  0x8(%ebp)
  801834:	e8 ae 0e 00 00       	call   8026e7 <free_block>
  801839:	83 c4 10             	add    $0x10,%esp
		return;
  80183c:	e9 b9 01 00 00       	jmp    8019fa <free+0x218>
	}
	uint32 size = usz[index];
  801841:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801844:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80184b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80184e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801851:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801854:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80185b:	a1 08 40 80 00       	mov    0x804008,%eax
  801860:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801863:	eb 1b                	jmp    801880 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801865:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801868:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80186b:	73 1e                	jae    80188b <free+0xa9>
  80186d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801870:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801873:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801876:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80187d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801880:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801887:	75 dc                	jne    801865 <free+0x83>
  801889:	eb 01                	jmp    80188c <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80188b:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80188c:	83 ec 08             	sub    $0x8,%esp
  80188f:	ff 75 e0             	pushl  -0x20(%ebp)
  801892:	ff 75 f0             	pushl  -0x10(%ebp)
  801895:	e8 ea fb ff ff       	call   801484 <uaddgap>
  80189a:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80189d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018a0:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8018a7:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8018aa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018ad:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8018b4:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8018b7:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8018be:	74 55                	je     801915 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8018c0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018c3:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018ca:	c1 e8 0c             	shr    $0xc,%eax
  8018cd:	89 c2                	mov    %eax,%edx
  8018cf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018d2:	01 d0                	add    %edx,%eax
  8018d4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8018d7:	75 3c                	jne    801915 <free+0x133>
			usz[cur] += usz[nxt];
  8018d9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018dc:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  8018e3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018e6:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018ed:	01 c2                	add    %eax,%edx
  8018ef:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018f2:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[nxt] = 0;
  8018f9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018fc:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801903:	00 00 00 00 
			uremgap(nxt);
  801907:	83 ec 0c             	sub    $0xc,%esp
  80190a:	ff 75 dc             	pushl  -0x24(%ebp)
  80190d:	e8 d6 fa ff ff       	call   8013e8 <uremgap>
  801912:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801915:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80191c:	74 5b                	je     801979 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80191e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801921:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801928:	c1 e8 0c             	shr    $0xc,%eax
  80192b:	89 c2                	mov    %eax,%edx
  80192d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801930:	01 d0                	add    %edx,%eax
  801932:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801935:	75 42                	jne    801979 <free+0x197>
			usz[prv] += usz[cur];
  801937:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80193a:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801941:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801944:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80194b:	01 c2                	add    %eax,%edx
  80194d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801950:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[cur] = 0;
  801957:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80195a:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801961:	00 00 00 00 
			uremgap(cur);
  801965:	83 ec 0c             	sub    $0xc,%esp
  801968:	ff 75 e0             	pushl  -0x20(%ebp)
  80196b:	e8 78 fa ff ff       	call   8013e8 <uremgap>
  801970:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801973:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801976:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801979:	83 ec 08             	sub    $0x8,%esp
  80197c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80197f:	ff 75 ec             	pushl  -0x14(%ebp)
  801982:	e8 b8 07 00 00       	call   80213f <sys_free_user_mem>
  801987:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80198a:	eb 5c                	jmp    8019e8 <free+0x206>
		uint32 tmp = ULastGap;
  80198c:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801991:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801994:	83 ec 0c             	sub    $0xc,%esp
  801997:	ff 75 d4             	pushl  -0x2c(%ebp)
  80199a:	e8 39 fa ff ff       	call   8013d8 <ugetaddr>
  80199f:	83 c4 10             	add    $0x10,%esp
  8019a2:	89 c2                	mov    %eax,%edx
  8019a4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019a7:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8019ae:	01 c2                	add    %eax,%edx
  8019b0:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019b5:	39 c2                	cmp    %eax,%edx
  8019b7:	75 40                	jne    8019f9 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8019b9:	83 ec 0c             	sub    $0xc,%esp
  8019bc:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019bf:	e8 14 fa ff ff       	call   8013d8 <ugetaddr>
  8019c4:	83 c4 10             	add    $0x10,%esp
  8019c7:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  8019cc:	83 ec 0c             	sub    $0xc,%esp
  8019cf:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019d2:	e8 11 fa ff ff       	call   8013e8 <uremgap>
  8019d7:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8019da:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019dd:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  8019e4:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8019e8:	a1 0c 40 80 00       	mov    0x80400c,%eax
  8019ed:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8019f2:	75 98                	jne    80198c <free+0x1aa>
  8019f4:	eb 04                	jmp    8019fa <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8019f6:	90                   	nop
  8019f7:	eb 01                	jmp    8019fa <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8019f9:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8019fa:	c9                   	leave  
  8019fb:	c3                   	ret    

008019fc <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8019fc:	55                   	push   %ebp
  8019fd:	89 e5                	mov    %esp,%ebp
  8019ff:	83 ec 38             	sub    $0x38,%esp
  801a02:	8b 45 10             	mov    0x10(%ebp),%eax
  801a05:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801a08:	e8 6d f9 ff ff       	call   80137a <uheap_init>
	if (size == 0) return NULL ;
  801a0d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801a11:	75 0a                	jne    801a1d <smalloc+0x21>
  801a13:	b8 00 00 00 00       	mov    $0x0,%eax
  801a18:	e9 93 00 00 00       	jmp    801ab0 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801a1d:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801a24:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a27:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a2a:	01 d0                	add    %edx,%eax
  801a2c:	48                   	dec    %eax
  801a2d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801a30:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a33:	ba 00 00 00 00       	mov    $0x0,%edx
  801a38:	f7 75 f4             	divl   -0xc(%ebp)
  801a3b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a3e:	29 d0                	sub    %edx,%eax
  801a40:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801a43:	83 ec 0c             	sub    $0xc,%esp
  801a46:	ff 75 ec             	pushl  -0x14(%ebp)
  801a49:	e8 4a fb ff ff       	call   801598 <malloc>
  801a4e:	83 c4 10             	add    $0x10,%esp
  801a51:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801a54:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801a58:	75 07                	jne    801a61 <smalloc+0x65>
  801a5a:	b8 00 00 00 00       	mov    $0x0,%eax
  801a5f:	eb 4f                	jmp    801ab0 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801a61:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801a65:	ff 75 e8             	pushl  -0x18(%ebp)
  801a68:	50                   	push   %eax
  801a69:	ff 75 0c             	pushl  0xc(%ebp)
  801a6c:	ff 75 08             	pushl  0x8(%ebp)
  801a6f:	e8 87 03 00 00       	call   801dfb <sys_create_shared_object>
  801a74:	83 c4 10             	add    $0x10,%esp
  801a77:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  801a7a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801a7e:	7f 15                	jg     801a95 <smalloc+0x99>
		free(va);
  801a80:	83 ec 0c             	sub    $0xc,%esp
  801a83:	ff 75 e8             	pushl  -0x18(%ebp)
  801a86:	e8 57 fd ff ff       	call   8017e2 <free>
  801a8b:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801a8e:	b8 00 00 00 00       	mov    $0x0,%eax
  801a93:	eb 1b                	jmp    801ab0 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  801a95:	83 ec 0c             	sub    $0xc,%esp
  801a98:	ff 75 e8             	pushl  -0x18(%ebp)
  801a9b:	e8 19 f9 ff ff       	call   8013b9 <ugetindex>
  801aa0:	83 c4 10             	add    $0x10,%esp
  801aa3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801aa6:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801aad:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801ab0:	c9                   	leave  
  801ab1:	c3                   	ret    

00801ab2 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801ab2:	55                   	push   %ebp
  801ab3:	89 e5                	mov    %esp,%ebp
  801ab5:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801ab8:	e8 bd f8 ff ff       	call   80137a <uheap_init>
	//==============================================================
	int size = 0;
  801abd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801ac4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac7:	83 ec 04             	sub    $0x4,%esp
  801aca:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801acd:	52                   	push   %edx
  801ace:	ff 75 0c             	pushl  0xc(%ebp)
  801ad1:	50                   	push   %eax
  801ad2:	e8 4e 03 00 00       	call   801e25 <sys_get_share_info>
  801ad7:	83 c4 10             	add    $0x10,%esp
  801ada:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  801add:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ae1:	7f 0a                	jg     801aed <sget+0x3b>
  801ae3:	b8 00 00 00 00       	mov    $0x0,%eax
  801ae8:	e9 91 00 00 00       	jmp    801b7e <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  801aed:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801af4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801af7:	89 c2                	mov    %eax,%edx
  801af9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801afc:	01 d0                	add    %edx,%eax
  801afe:	48                   	dec    %eax
  801aff:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801b02:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b05:	ba 00 00 00 00       	mov    $0x0,%edx
  801b0a:	f7 75 f0             	divl   -0x10(%ebp)
  801b0d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b10:	29 d0                	sub    %edx,%eax
  801b12:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801b15:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b18:	83 ec 0c             	sub    $0xc,%esp
  801b1b:	50                   	push   %eax
  801b1c:	e8 77 fa ff ff       	call   801598 <malloc>
  801b21:	83 c4 10             	add    $0x10,%esp
  801b24:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801b27:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801b2b:	75 07                	jne    801b34 <sget+0x82>
  801b2d:	b8 00 00 00 00       	mov    $0x0,%eax
  801b32:	eb 4a                	jmp    801b7e <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  801b34:	83 ec 08             	sub    $0x8,%esp
  801b37:	ff 75 e8             	pushl  -0x18(%ebp)
  801b3a:	ff 75 f4             	pushl  -0xc(%ebp)
  801b3d:	e8 01 03 00 00       	call   801e43 <sys_get_shared_object>
  801b42:	83 c4 10             	add    $0x10,%esp
  801b45:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  801b48:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801b4c:	74 15                	je     801b63 <sget+0xb1>
		free(va);
  801b4e:	83 ec 0c             	sub    $0xc,%esp
  801b51:	ff 75 e8             	pushl  -0x18(%ebp)
  801b54:	e8 89 fc ff ff       	call   8017e2 <free>
  801b59:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801b5c:	b8 00 00 00 00       	mov    $0x0,%eax
  801b61:	eb 1b                	jmp    801b7e <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  801b63:	83 ec 0c             	sub    $0xc,%esp
  801b66:	ff 75 e8             	pushl  -0x18(%ebp)
  801b69:	e8 4b f8 ff ff       	call   8013b9 <ugetindex>
  801b6e:	83 c4 10             	add    $0x10,%esp
  801b71:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b74:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801b7b:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801b7e:	c9                   	leave  
  801b7f:	c3                   	ret    

00801b80 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801b80:	55                   	push   %ebp
  801b81:	89 e5                	mov    %esp,%ebp
  801b83:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  801b86:	8b 45 08             	mov    0x8(%ebp),%eax
  801b89:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801b8c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b8f:	85 c0                	test   %eax,%eax
  801b91:	79 6b                	jns    801bfe <sfree+0x7e>
  801b93:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801b98:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801b9b:	73 61                	jae    801bfe <sfree+0x7e>
  801b9d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ba0:	25 ff 0f 00 00       	and    $0xfff,%eax
  801ba5:	85 c0                	test   %eax,%eax
  801ba7:	75 55                	jne    801bfe <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  801ba9:	ff 75 08             	pushl  0x8(%ebp)
  801bac:	e8 08 f8 ff ff       	call   8013b9 <ugetindex>
  801bb1:	83 c4 04             	add    $0x4,%esp
  801bb4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  801bb7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bba:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bc1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801bc4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801bc8:	74 37                	je     801c01 <sfree+0x81>
  801bca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801bcd:	83 ec 08             	sub    $0x8,%esp
  801bd0:	ff 75 08             	pushl  0x8(%ebp)
  801bd3:	50                   	push   %eax
  801bd4:	e8 87 02 00 00       	call   801e60 <sys_delete_shared_object>
  801bd9:	83 c4 10             	add    $0x10,%esp
  801bdc:	85 c0                	test   %eax,%eax
  801bde:	75 21                	jne    801c01 <sfree+0x81>
	Shared_ID[i]=0;
  801be0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801be3:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801bea:	00 00 00 00 
	free(virtual_address);
  801bee:	83 ec 0c             	sub    $0xc,%esp
  801bf1:	ff 75 08             	pushl  0x8(%ebp)
  801bf4:	e8 e9 fb ff ff       	call   8017e2 <free>
  801bf9:	83 c4 10             	add    $0x10,%esp
  801bfc:	eb 04                	jmp    801c02 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801bfe:	90                   	nop
  801bff:	eb 01                	jmp    801c02 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801c01:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  801c02:	c9                   	leave  
  801c03:	c3                   	ret    

00801c04 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801c04:	55                   	push   %ebp
  801c05:	89 e5                	mov    %esp,%ebp
  801c07:	57                   	push   %edi
  801c08:	56                   	push   %esi
  801c09:	53                   	push   %ebx
  801c0a:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801c0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c10:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c13:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c16:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c19:	8b 7d 18             	mov    0x18(%ebp),%edi
  801c1c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801c1f:	cd 30                	int    $0x30
  801c21:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801c24:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801c27:	83 c4 10             	add    $0x10,%esp
  801c2a:	5b                   	pop    %ebx
  801c2b:	5e                   	pop    %esi
  801c2c:	5f                   	pop    %edi
  801c2d:	5d                   	pop    %ebp
  801c2e:	c3                   	ret    

00801c2f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801c2f:	55                   	push   %ebp
  801c30:	89 e5                	mov    %esp,%ebp
  801c32:	83 ec 04             	sub    $0x4,%esp
  801c35:	8b 45 10             	mov    0x10(%ebp),%eax
  801c38:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801c3b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801c3e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801c42:	8b 45 08             	mov    0x8(%ebp),%eax
  801c45:	6a 00                	push   $0x0
  801c47:	51                   	push   %ecx
  801c48:	52                   	push   %edx
  801c49:	ff 75 0c             	pushl  0xc(%ebp)
  801c4c:	50                   	push   %eax
  801c4d:	6a 00                	push   $0x0
  801c4f:	e8 b0 ff ff ff       	call   801c04 <syscall>
  801c54:	83 c4 18             	add    $0x18,%esp
}
  801c57:	90                   	nop
  801c58:	c9                   	leave  
  801c59:	c3                   	ret    

00801c5a <sys_cgetc>:

int
sys_cgetc(void)
{
  801c5a:	55                   	push   %ebp
  801c5b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801c5d:	6a 00                	push   $0x0
  801c5f:	6a 00                	push   $0x0
  801c61:	6a 00                	push   $0x0
  801c63:	6a 00                	push   $0x0
  801c65:	6a 00                	push   $0x0
  801c67:	6a 02                	push   $0x2
  801c69:	e8 96 ff ff ff       	call   801c04 <syscall>
  801c6e:	83 c4 18             	add    $0x18,%esp
}
  801c71:	c9                   	leave  
  801c72:	c3                   	ret    

00801c73 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801c73:	55                   	push   %ebp
  801c74:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801c76:	6a 00                	push   $0x0
  801c78:	6a 00                	push   $0x0
  801c7a:	6a 00                	push   $0x0
  801c7c:	6a 00                	push   $0x0
  801c7e:	6a 00                	push   $0x0
  801c80:	6a 03                	push   $0x3
  801c82:	e8 7d ff ff ff       	call   801c04 <syscall>
  801c87:	83 c4 18             	add    $0x18,%esp
}
  801c8a:	90                   	nop
  801c8b:	c9                   	leave  
  801c8c:	c3                   	ret    

00801c8d <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801c8d:	55                   	push   %ebp
  801c8e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801c90:	6a 00                	push   $0x0
  801c92:	6a 00                	push   $0x0
  801c94:	6a 00                	push   $0x0
  801c96:	6a 00                	push   $0x0
  801c98:	6a 00                	push   $0x0
  801c9a:	6a 04                	push   $0x4
  801c9c:	e8 63 ff ff ff       	call   801c04 <syscall>
  801ca1:	83 c4 18             	add    $0x18,%esp
}
  801ca4:	90                   	nop
  801ca5:	c9                   	leave  
  801ca6:	c3                   	ret    

00801ca7 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801ca7:	55                   	push   %ebp
  801ca8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801caa:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cad:	8b 45 08             	mov    0x8(%ebp),%eax
  801cb0:	6a 00                	push   $0x0
  801cb2:	6a 00                	push   $0x0
  801cb4:	6a 00                	push   $0x0
  801cb6:	52                   	push   %edx
  801cb7:	50                   	push   %eax
  801cb8:	6a 08                	push   $0x8
  801cba:	e8 45 ff ff ff       	call   801c04 <syscall>
  801cbf:	83 c4 18             	add    $0x18,%esp
}
  801cc2:	c9                   	leave  
  801cc3:	c3                   	ret    

00801cc4 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801cc4:	55                   	push   %ebp
  801cc5:	89 e5                	mov    %esp,%ebp
  801cc7:	56                   	push   %esi
  801cc8:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801cc9:	8b 75 18             	mov    0x18(%ebp),%esi
  801ccc:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801ccf:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801cd2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cd5:	8b 45 08             	mov    0x8(%ebp),%eax
  801cd8:	56                   	push   %esi
  801cd9:	53                   	push   %ebx
  801cda:	51                   	push   %ecx
  801cdb:	52                   	push   %edx
  801cdc:	50                   	push   %eax
  801cdd:	6a 09                	push   $0x9
  801cdf:	e8 20 ff ff ff       	call   801c04 <syscall>
  801ce4:	83 c4 18             	add    $0x18,%esp
}
  801ce7:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801cea:	5b                   	pop    %ebx
  801ceb:	5e                   	pop    %esi
  801cec:	5d                   	pop    %ebp
  801ced:	c3                   	ret    

00801cee <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801cee:	55                   	push   %ebp
  801cef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801cf1:	6a 00                	push   $0x0
  801cf3:	6a 00                	push   $0x0
  801cf5:	6a 00                	push   $0x0
  801cf7:	6a 00                	push   $0x0
  801cf9:	ff 75 08             	pushl  0x8(%ebp)
  801cfc:	6a 0a                	push   $0xa
  801cfe:	e8 01 ff ff ff       	call   801c04 <syscall>
  801d03:	83 c4 18             	add    $0x18,%esp
}
  801d06:	c9                   	leave  
  801d07:	c3                   	ret    

00801d08 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801d08:	55                   	push   %ebp
  801d09:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801d0b:	6a 00                	push   $0x0
  801d0d:	6a 00                	push   $0x0
  801d0f:	6a 00                	push   $0x0
  801d11:	ff 75 0c             	pushl  0xc(%ebp)
  801d14:	ff 75 08             	pushl  0x8(%ebp)
  801d17:	6a 0b                	push   $0xb
  801d19:	e8 e6 fe ff ff       	call   801c04 <syscall>
  801d1e:	83 c4 18             	add    $0x18,%esp
}
  801d21:	c9                   	leave  
  801d22:	c3                   	ret    

00801d23 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801d23:	55                   	push   %ebp
  801d24:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801d26:	6a 00                	push   $0x0
  801d28:	6a 00                	push   $0x0
  801d2a:	6a 00                	push   $0x0
  801d2c:	6a 00                	push   $0x0
  801d2e:	6a 00                	push   $0x0
  801d30:	6a 0c                	push   $0xc
  801d32:	e8 cd fe ff ff       	call   801c04 <syscall>
  801d37:	83 c4 18             	add    $0x18,%esp
}
  801d3a:	c9                   	leave  
  801d3b:	c3                   	ret    

00801d3c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801d3c:	55                   	push   %ebp
  801d3d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801d3f:	6a 00                	push   $0x0
  801d41:	6a 00                	push   $0x0
  801d43:	6a 00                	push   $0x0
  801d45:	6a 00                	push   $0x0
  801d47:	6a 00                	push   $0x0
  801d49:	6a 0d                	push   $0xd
  801d4b:	e8 b4 fe ff ff       	call   801c04 <syscall>
  801d50:	83 c4 18             	add    $0x18,%esp
}
  801d53:	c9                   	leave  
  801d54:	c3                   	ret    

00801d55 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801d55:	55                   	push   %ebp
  801d56:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801d58:	6a 00                	push   $0x0
  801d5a:	6a 00                	push   $0x0
  801d5c:	6a 00                	push   $0x0
  801d5e:	6a 00                	push   $0x0
  801d60:	6a 00                	push   $0x0
  801d62:	6a 0e                	push   $0xe
  801d64:	e8 9b fe ff ff       	call   801c04 <syscall>
  801d69:	83 c4 18             	add    $0x18,%esp
}
  801d6c:	c9                   	leave  
  801d6d:	c3                   	ret    

00801d6e <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801d6e:	55                   	push   %ebp
  801d6f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801d71:	6a 00                	push   $0x0
  801d73:	6a 00                	push   $0x0
  801d75:	6a 00                	push   $0x0
  801d77:	6a 00                	push   $0x0
  801d79:	6a 00                	push   $0x0
  801d7b:	6a 0f                	push   $0xf
  801d7d:	e8 82 fe ff ff       	call   801c04 <syscall>
  801d82:	83 c4 18             	add    $0x18,%esp
}
  801d85:	c9                   	leave  
  801d86:	c3                   	ret    

00801d87 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801d87:	55                   	push   %ebp
  801d88:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801d8a:	6a 00                	push   $0x0
  801d8c:	6a 00                	push   $0x0
  801d8e:	6a 00                	push   $0x0
  801d90:	6a 00                	push   $0x0
  801d92:	ff 75 08             	pushl  0x8(%ebp)
  801d95:	6a 10                	push   $0x10
  801d97:	e8 68 fe ff ff       	call   801c04 <syscall>
  801d9c:	83 c4 18             	add    $0x18,%esp
}
  801d9f:	c9                   	leave  
  801da0:	c3                   	ret    

00801da1 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801da1:	55                   	push   %ebp
  801da2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801da4:	6a 00                	push   $0x0
  801da6:	6a 00                	push   $0x0
  801da8:	6a 00                	push   $0x0
  801daa:	6a 00                	push   $0x0
  801dac:	6a 00                	push   $0x0
  801dae:	6a 11                	push   $0x11
  801db0:	e8 4f fe ff ff       	call   801c04 <syscall>
  801db5:	83 c4 18             	add    $0x18,%esp
}
  801db8:	90                   	nop
  801db9:	c9                   	leave  
  801dba:	c3                   	ret    

00801dbb <sys_cputc>:

void
sys_cputc(const char c)
{
  801dbb:	55                   	push   %ebp
  801dbc:	89 e5                	mov    %esp,%ebp
  801dbe:	83 ec 04             	sub    $0x4,%esp
  801dc1:	8b 45 08             	mov    0x8(%ebp),%eax
  801dc4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801dc7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801dcb:	6a 00                	push   $0x0
  801dcd:	6a 00                	push   $0x0
  801dcf:	6a 00                	push   $0x0
  801dd1:	6a 00                	push   $0x0
  801dd3:	50                   	push   %eax
  801dd4:	6a 01                	push   $0x1
  801dd6:	e8 29 fe ff ff       	call   801c04 <syscall>
  801ddb:	83 c4 18             	add    $0x18,%esp
}
  801dde:	90                   	nop
  801ddf:	c9                   	leave  
  801de0:	c3                   	ret    

00801de1 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801de1:	55                   	push   %ebp
  801de2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801de4:	6a 00                	push   $0x0
  801de6:	6a 00                	push   $0x0
  801de8:	6a 00                	push   $0x0
  801dea:	6a 00                	push   $0x0
  801dec:	6a 00                	push   $0x0
  801dee:	6a 14                	push   $0x14
  801df0:	e8 0f fe ff ff       	call   801c04 <syscall>
  801df5:	83 c4 18             	add    $0x18,%esp
}
  801df8:	90                   	nop
  801df9:	c9                   	leave  
  801dfa:	c3                   	ret    

00801dfb <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801dfb:	55                   	push   %ebp
  801dfc:	89 e5                	mov    %esp,%ebp
  801dfe:	83 ec 04             	sub    $0x4,%esp
  801e01:	8b 45 10             	mov    0x10(%ebp),%eax
  801e04:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801e07:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e0a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e0e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e11:	6a 00                	push   $0x0
  801e13:	51                   	push   %ecx
  801e14:	52                   	push   %edx
  801e15:	ff 75 0c             	pushl  0xc(%ebp)
  801e18:	50                   	push   %eax
  801e19:	6a 15                	push   $0x15
  801e1b:	e8 e4 fd ff ff       	call   801c04 <syscall>
  801e20:	83 c4 18             	add    $0x18,%esp
}
  801e23:	c9                   	leave  
  801e24:	c3                   	ret    

00801e25 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801e25:	55                   	push   %ebp
  801e26:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801e28:	8b 55 10             	mov    0x10(%ebp),%edx
  801e2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e2e:	6a 00                	push   $0x0
  801e30:	6a 00                	push   $0x0
  801e32:	52                   	push   %edx
  801e33:	50                   	push   %eax
  801e34:	ff 75 08             	pushl  0x8(%ebp)
  801e37:	6a 16                	push   $0x16
  801e39:	e8 c6 fd ff ff       	call   801c04 <syscall>
  801e3e:	83 c4 18             	add    $0x18,%esp
}
  801e41:	c9                   	leave  
  801e42:	c3                   	ret    

00801e43 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801e43:	55                   	push   %ebp
  801e44:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801e46:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e49:	8b 45 08             	mov    0x8(%ebp),%eax
  801e4c:	6a 00                	push   $0x0
  801e4e:	6a 00                	push   $0x0
  801e50:	6a 00                	push   $0x0
  801e52:	52                   	push   %edx
  801e53:	50                   	push   %eax
  801e54:	6a 17                	push   $0x17
  801e56:	e8 a9 fd ff ff       	call   801c04 <syscall>
  801e5b:	83 c4 18             	add    $0x18,%esp
}
  801e5e:	c9                   	leave  
  801e5f:	c3                   	ret    

00801e60 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801e60:	55                   	push   %ebp
  801e61:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801e63:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e66:	8b 45 08             	mov    0x8(%ebp),%eax
  801e69:	6a 00                	push   $0x0
  801e6b:	6a 00                	push   $0x0
  801e6d:	6a 00                	push   $0x0
  801e6f:	52                   	push   %edx
  801e70:	50                   	push   %eax
  801e71:	6a 18                	push   $0x18
  801e73:	e8 8c fd ff ff       	call   801c04 <syscall>
  801e78:	83 c4 18             	add    $0x18,%esp
}
  801e7b:	c9                   	leave  
  801e7c:	c3                   	ret    

00801e7d <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801e7d:	55                   	push   %ebp
  801e7e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801e80:	8b 45 08             	mov    0x8(%ebp),%eax
  801e83:	6a 00                	push   $0x0
  801e85:	ff 75 14             	pushl  0x14(%ebp)
  801e88:	ff 75 10             	pushl  0x10(%ebp)
  801e8b:	ff 75 0c             	pushl  0xc(%ebp)
  801e8e:	50                   	push   %eax
  801e8f:	6a 19                	push   $0x19
  801e91:	e8 6e fd ff ff       	call   801c04 <syscall>
  801e96:	83 c4 18             	add    $0x18,%esp
}
  801e99:	c9                   	leave  
  801e9a:	c3                   	ret    

00801e9b <sys_run_env>:

void sys_run_env(int32 envId)
{
  801e9b:	55                   	push   %ebp
  801e9c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801e9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801ea1:	6a 00                	push   $0x0
  801ea3:	6a 00                	push   $0x0
  801ea5:	6a 00                	push   $0x0
  801ea7:	6a 00                	push   $0x0
  801ea9:	50                   	push   %eax
  801eaa:	6a 1a                	push   $0x1a
  801eac:	e8 53 fd ff ff       	call   801c04 <syscall>
  801eb1:	83 c4 18             	add    $0x18,%esp
}
  801eb4:	90                   	nop
  801eb5:	c9                   	leave  
  801eb6:	c3                   	ret    

00801eb7 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801eb7:	55                   	push   %ebp
  801eb8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801eba:	8b 45 08             	mov    0x8(%ebp),%eax
  801ebd:	6a 00                	push   $0x0
  801ebf:	6a 00                	push   $0x0
  801ec1:	6a 00                	push   $0x0
  801ec3:	6a 00                	push   $0x0
  801ec5:	50                   	push   %eax
  801ec6:	6a 1b                	push   $0x1b
  801ec8:	e8 37 fd ff ff       	call   801c04 <syscall>
  801ecd:	83 c4 18             	add    $0x18,%esp
}
  801ed0:	c9                   	leave  
  801ed1:	c3                   	ret    

00801ed2 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801ed2:	55                   	push   %ebp
  801ed3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801ed5:	6a 00                	push   $0x0
  801ed7:	6a 00                	push   $0x0
  801ed9:	6a 00                	push   $0x0
  801edb:	6a 00                	push   $0x0
  801edd:	6a 00                	push   $0x0
  801edf:	6a 05                	push   $0x5
  801ee1:	e8 1e fd ff ff       	call   801c04 <syscall>
  801ee6:	83 c4 18             	add    $0x18,%esp
}
  801ee9:	c9                   	leave  
  801eea:	c3                   	ret    

00801eeb <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801eeb:	55                   	push   %ebp
  801eec:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801eee:	6a 00                	push   $0x0
  801ef0:	6a 00                	push   $0x0
  801ef2:	6a 00                	push   $0x0
  801ef4:	6a 00                	push   $0x0
  801ef6:	6a 00                	push   $0x0
  801ef8:	6a 06                	push   $0x6
  801efa:	e8 05 fd ff ff       	call   801c04 <syscall>
  801eff:	83 c4 18             	add    $0x18,%esp
}
  801f02:	c9                   	leave  
  801f03:	c3                   	ret    

00801f04 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801f04:	55                   	push   %ebp
  801f05:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801f07:	6a 00                	push   $0x0
  801f09:	6a 00                	push   $0x0
  801f0b:	6a 00                	push   $0x0
  801f0d:	6a 00                	push   $0x0
  801f0f:	6a 00                	push   $0x0
  801f11:	6a 07                	push   $0x7
  801f13:	e8 ec fc ff ff       	call   801c04 <syscall>
  801f18:	83 c4 18             	add    $0x18,%esp
}
  801f1b:	c9                   	leave  
  801f1c:	c3                   	ret    

00801f1d <sys_exit_env>:


void sys_exit_env(void)
{
  801f1d:	55                   	push   %ebp
  801f1e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801f20:	6a 00                	push   $0x0
  801f22:	6a 00                	push   $0x0
  801f24:	6a 00                	push   $0x0
  801f26:	6a 00                	push   $0x0
  801f28:	6a 00                	push   $0x0
  801f2a:	6a 1c                	push   $0x1c
  801f2c:	e8 d3 fc ff ff       	call   801c04 <syscall>
  801f31:	83 c4 18             	add    $0x18,%esp
}
  801f34:	90                   	nop
  801f35:	c9                   	leave  
  801f36:	c3                   	ret    

00801f37 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801f37:	55                   	push   %ebp
  801f38:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801f3a:	6a 00                	push   $0x0
  801f3c:	6a 00                	push   $0x0
  801f3e:	ff 75 10             	pushl  0x10(%ebp)
  801f41:	ff 75 0c             	pushl  0xc(%ebp)
  801f44:	ff 75 08             	pushl  0x8(%ebp)
  801f47:	6a 13                	push   $0x13
  801f49:	e8 b6 fc ff ff       	call   801c04 <syscall>
  801f4e:	83 c4 18             	add    $0x18,%esp
	return ;
  801f51:	90                   	nop
}
  801f52:	c9                   	leave  
  801f53:	c3                   	ret    

00801f54 <sys_rcr2>:
uint32 sys_rcr2()
{
  801f54:	55                   	push   %ebp
  801f55:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801f57:	6a 00                	push   $0x0
  801f59:	6a 00                	push   $0x0
  801f5b:	6a 00                	push   $0x0
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 00                	push   $0x0
  801f61:	6a 1e                	push   $0x1e
  801f63:	e8 9c fc ff ff       	call   801c04 <syscall>
  801f68:	83 c4 18             	add    $0x18,%esp
}
  801f6b:	c9                   	leave  
  801f6c:	c3                   	ret    

00801f6d <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801f6d:	55                   	push   %ebp
  801f6e:	89 e5                	mov    %esp,%ebp
  801f70:	83 ec 04             	sub    $0x4,%esp
  801f73:	8b 45 08             	mov    0x8(%ebp),%eax
  801f76:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801f79:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801f7d:	6a 00                	push   $0x0
  801f7f:	6a 00                	push   $0x0
  801f81:	6a 00                	push   $0x0
  801f83:	6a 00                	push   $0x0
  801f85:	50                   	push   %eax
  801f86:	6a 1f                	push   $0x1f
  801f88:	e8 77 fc ff ff       	call   801c04 <syscall>
  801f8d:	83 c4 18             	add    $0x18,%esp
	return ;
  801f90:	90                   	nop
}
  801f91:	c9                   	leave  
  801f92:	c3                   	ret    

00801f93 <rsttst>:
void rsttst()
{
  801f93:	55                   	push   %ebp
  801f94:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801f96:	6a 00                	push   $0x0
  801f98:	6a 00                	push   $0x0
  801f9a:	6a 00                	push   $0x0
  801f9c:	6a 00                	push   $0x0
  801f9e:	6a 00                	push   $0x0
  801fa0:	6a 21                	push   $0x21
  801fa2:	e8 5d fc ff ff       	call   801c04 <syscall>
  801fa7:	83 c4 18             	add    $0x18,%esp
	return ;
  801faa:	90                   	nop
}
  801fab:	c9                   	leave  
  801fac:	c3                   	ret    

00801fad <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801fad:	55                   	push   %ebp
  801fae:	89 e5                	mov    %esp,%ebp
  801fb0:	83 ec 04             	sub    $0x4,%esp
  801fb3:	8b 45 14             	mov    0x14(%ebp),%eax
  801fb6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801fb9:	8b 55 18             	mov    0x18(%ebp),%edx
  801fbc:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801fc0:	52                   	push   %edx
  801fc1:	50                   	push   %eax
  801fc2:	ff 75 10             	pushl  0x10(%ebp)
  801fc5:	ff 75 0c             	pushl  0xc(%ebp)
  801fc8:	ff 75 08             	pushl  0x8(%ebp)
  801fcb:	6a 20                	push   $0x20
  801fcd:	e8 32 fc ff ff       	call   801c04 <syscall>
  801fd2:	83 c4 18             	add    $0x18,%esp
	return ;
  801fd5:	90                   	nop
}
  801fd6:	c9                   	leave  
  801fd7:	c3                   	ret    

00801fd8 <chktst>:
void chktst(uint32 n)
{
  801fd8:	55                   	push   %ebp
  801fd9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801fdb:	6a 00                	push   $0x0
  801fdd:	6a 00                	push   $0x0
  801fdf:	6a 00                	push   $0x0
  801fe1:	6a 00                	push   $0x0
  801fe3:	ff 75 08             	pushl  0x8(%ebp)
  801fe6:	6a 22                	push   $0x22
  801fe8:	e8 17 fc ff ff       	call   801c04 <syscall>
  801fed:	83 c4 18             	add    $0x18,%esp
	return ;
  801ff0:	90                   	nop
}
  801ff1:	c9                   	leave  
  801ff2:	c3                   	ret    

00801ff3 <inctst>:

void inctst()
{
  801ff3:	55                   	push   %ebp
  801ff4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801ff6:	6a 00                	push   $0x0
  801ff8:	6a 00                	push   $0x0
  801ffa:	6a 00                	push   $0x0
  801ffc:	6a 00                	push   $0x0
  801ffe:	6a 00                	push   $0x0
  802000:	6a 23                	push   $0x23
  802002:	e8 fd fb ff ff       	call   801c04 <syscall>
  802007:	83 c4 18             	add    $0x18,%esp
	return ;
  80200a:	90                   	nop
}
  80200b:	c9                   	leave  
  80200c:	c3                   	ret    

0080200d <gettst>:
uint32 gettst()
{
  80200d:	55                   	push   %ebp
  80200e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802010:	6a 00                	push   $0x0
  802012:	6a 00                	push   $0x0
  802014:	6a 00                	push   $0x0
  802016:	6a 00                	push   $0x0
  802018:	6a 00                	push   $0x0
  80201a:	6a 24                	push   $0x24
  80201c:	e8 e3 fb ff ff       	call   801c04 <syscall>
  802021:	83 c4 18             	add    $0x18,%esp
}
  802024:	c9                   	leave  
  802025:	c3                   	ret    

00802026 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802026:	55                   	push   %ebp
  802027:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802029:	6a 00                	push   $0x0
  80202b:	6a 00                	push   $0x0
  80202d:	6a 00                	push   $0x0
  80202f:	6a 00                	push   $0x0
  802031:	6a 00                	push   $0x0
  802033:	6a 25                	push   $0x25
  802035:	e8 ca fb ff ff       	call   801c04 <syscall>
  80203a:	83 c4 18             	add    $0x18,%esp
  80203d:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802042:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802047:	c9                   	leave  
  802048:	c3                   	ret    

00802049 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802049:	55                   	push   %ebp
  80204a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80204c:	8b 45 08             	mov    0x8(%ebp),%eax
  80204f:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802054:	6a 00                	push   $0x0
  802056:	6a 00                	push   $0x0
  802058:	6a 00                	push   $0x0
  80205a:	6a 00                	push   $0x0
  80205c:	ff 75 08             	pushl  0x8(%ebp)
  80205f:	6a 26                	push   $0x26
  802061:	e8 9e fb ff ff       	call   801c04 <syscall>
  802066:	83 c4 18             	add    $0x18,%esp
	return ;
  802069:	90                   	nop
}
  80206a:	c9                   	leave  
  80206b:	c3                   	ret    

0080206c <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80206c:	55                   	push   %ebp
  80206d:	89 e5                	mov    %esp,%ebp
  80206f:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802070:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802073:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802076:	8b 55 0c             	mov    0xc(%ebp),%edx
  802079:	8b 45 08             	mov    0x8(%ebp),%eax
  80207c:	6a 00                	push   $0x0
  80207e:	53                   	push   %ebx
  80207f:	51                   	push   %ecx
  802080:	52                   	push   %edx
  802081:	50                   	push   %eax
  802082:	6a 27                	push   $0x27
  802084:	e8 7b fb ff ff       	call   801c04 <syscall>
  802089:	83 c4 18             	add    $0x18,%esp
}
  80208c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80208f:	c9                   	leave  
  802090:	c3                   	ret    

00802091 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802091:	55                   	push   %ebp
  802092:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802094:	8b 55 0c             	mov    0xc(%ebp),%edx
  802097:	8b 45 08             	mov    0x8(%ebp),%eax
  80209a:	6a 00                	push   $0x0
  80209c:	6a 00                	push   $0x0
  80209e:	6a 00                	push   $0x0
  8020a0:	52                   	push   %edx
  8020a1:	50                   	push   %eax
  8020a2:	6a 28                	push   $0x28
  8020a4:	e8 5b fb ff ff       	call   801c04 <syscall>
  8020a9:	83 c4 18             	add    $0x18,%esp
}
  8020ac:	c9                   	leave  
  8020ad:	c3                   	ret    

008020ae <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8020ae:	55                   	push   %ebp
  8020af:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8020b1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8020b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ba:	6a 00                	push   $0x0
  8020bc:	51                   	push   %ecx
  8020bd:	ff 75 10             	pushl  0x10(%ebp)
  8020c0:	52                   	push   %edx
  8020c1:	50                   	push   %eax
  8020c2:	6a 29                	push   $0x29
  8020c4:	e8 3b fb ff ff       	call   801c04 <syscall>
  8020c9:	83 c4 18             	add    $0x18,%esp
}
  8020cc:	c9                   	leave  
  8020cd:	c3                   	ret    

008020ce <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8020ce:	55                   	push   %ebp
  8020cf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8020d1:	6a 00                	push   $0x0
  8020d3:	6a 00                	push   $0x0
  8020d5:	ff 75 10             	pushl  0x10(%ebp)
  8020d8:	ff 75 0c             	pushl  0xc(%ebp)
  8020db:	ff 75 08             	pushl  0x8(%ebp)
  8020de:	6a 12                	push   $0x12
  8020e0:	e8 1f fb ff ff       	call   801c04 <syscall>
  8020e5:	83 c4 18             	add    $0x18,%esp
	return ;
  8020e8:	90                   	nop
}
  8020e9:	c9                   	leave  
  8020ea:	c3                   	ret    

008020eb <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8020eb:	55                   	push   %ebp
  8020ec:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8020ee:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8020f4:	6a 00                	push   $0x0
  8020f6:	6a 00                	push   $0x0
  8020f8:	6a 00                	push   $0x0
  8020fa:	52                   	push   %edx
  8020fb:	50                   	push   %eax
  8020fc:	6a 2a                	push   $0x2a
  8020fe:	e8 01 fb ff ff       	call   801c04 <syscall>
  802103:	83 c4 18             	add    $0x18,%esp
	return;
  802106:	90                   	nop
}
  802107:	c9                   	leave  
  802108:	c3                   	ret    

00802109 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802109:	55                   	push   %ebp
  80210a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80210c:	6a 00                	push   $0x0
  80210e:	6a 00                	push   $0x0
  802110:	6a 00                	push   $0x0
  802112:	6a 00                	push   $0x0
  802114:	6a 00                	push   $0x0
  802116:	6a 2b                	push   $0x2b
  802118:	e8 e7 fa ff ff       	call   801c04 <syscall>
  80211d:	83 c4 18             	add    $0x18,%esp
}
  802120:	c9                   	leave  
  802121:	c3                   	ret    

00802122 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802122:	55                   	push   %ebp
  802123:	89 e5                	mov    %esp,%ebp
  802125:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802128:	83 ec 04             	sub    $0x4,%esp
  80212b:	68 48 37 80 00       	push   $0x803748
  802130:	68 0a 01 00 00       	push   $0x10a
  802135:	68 58 37 80 00       	push   $0x803758
  80213a:	e8 8f 0b 00 00       	call   802cce <_panic>

0080213f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80213f:	55                   	push   %ebp
  802140:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802142:	6a 00                	push   $0x0
  802144:	6a 00                	push   $0x0
  802146:	6a 00                	push   $0x0
  802148:	ff 75 0c             	pushl  0xc(%ebp)
  80214b:	ff 75 08             	pushl  0x8(%ebp)
  80214e:	6a 33                	push   $0x33
  802150:	e8 af fa ff ff       	call   801c04 <syscall>
  802155:	83 c4 18             	add    $0x18,%esp
	return;
  802158:	90                   	nop
}
  802159:	c9                   	leave  
  80215a:	c3                   	ret    

0080215b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80215b:	55                   	push   %ebp
  80215c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80215e:	6a 00                	push   $0x0
  802160:	6a 00                	push   $0x0
  802162:	6a 00                	push   $0x0
  802164:	ff 75 0c             	pushl  0xc(%ebp)
  802167:	ff 75 08             	pushl  0x8(%ebp)
  80216a:	6a 34                	push   $0x34
  80216c:	e8 93 fa ff ff       	call   801c04 <syscall>
  802171:	83 c4 18             	add    $0x18,%esp
	return ;
  802174:	90                   	nop
}
  802175:	c9                   	leave  
  802176:	c3                   	ret    

00802177 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802177:	55                   	push   %ebp
  802178:	89 e5                	mov    %esp,%ebp
  80217a:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80217d:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802184:	eb 36                	jmp    8021bc <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802186:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802189:	c1 e0 04             	shl    $0x4,%eax
  80218c:	05 60 40 80 00       	add    $0x804060,%eax
  802191:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802197:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80219a:	c1 e0 04             	shl    $0x4,%eax
  80219d:	05 64 40 80 00       	add    $0x804064,%eax
  8021a2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8021a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8021ab:	c1 e0 04             	shl    $0x4,%eax
  8021ae:	05 6c 40 80 00       	add    $0x80406c,%eax
  8021b3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8021b9:	ff 45 fc             	incl   -0x4(%ebp)
  8021bc:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8021c0:	7e c4                	jle    802186 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8021c2:	90                   	nop
  8021c3:	c9                   	leave  
  8021c4:	c3                   	ret    

008021c5 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8021c5:	55                   	push   %ebp
  8021c6:	89 e5                	mov    %esp,%ebp
  8021c8:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8021cb:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8021d2:	eb 24                	jmp    8021f8 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8021d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021d7:	c1 e0 04             	shl    $0x4,%eax
  8021da:	05 6c 40 80 00       	add    $0x80406c,%eax
  8021df:	8b 00                	mov    (%eax),%eax
  8021e1:	83 ec 04             	sub    $0x4,%esp
  8021e4:	50                   	push   %eax
  8021e5:	ff 75 f4             	pushl  -0xc(%ebp)
  8021e8:	68 68 37 80 00       	push   $0x803768
  8021ed:	e8 a3 e2 ff ff       	call   800495 <cprintf>
  8021f2:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8021f5:	ff 45 f4             	incl   -0xc(%ebp)
  8021f8:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8021fc:	7e d6                	jle    8021d4 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8021fe:	90                   	nop
  8021ff:	c9                   	leave  
  802200:	c3                   	ret    

00802201 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802201:	55                   	push   %ebp
  802202:	89 e5                	mov    %esp,%ebp
  802204:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802207:	8b 45 08             	mov    0x8(%ebp),%eax
  80220a:	83 e8 0a             	sub    $0xa,%eax
  80220d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802210:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802213:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802216:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802219:	8a 00                	mov    (%eax),%al
  80221b:	0f b6 c0             	movzbl %al,%eax
  80221e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802221:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802224:	ba 01 00 00 00       	mov    $0x1,%edx
  802229:	88 c1                	mov    %al,%cl
  80222b:	d3 e2                	shl    %cl,%edx
  80222d:	89 d0                	mov    %edx,%eax

}
  80222f:	c9                   	leave  
  802230:	c3                   	ret    

00802231 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802231:	55                   	push   %ebp
  802232:	89 e5                	mov    %esp,%ebp
  802234:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802237:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80223b:	75 0a                	jne    802247 <alloc_block+0x16>
  80223d:	b8 00 00 00 00       	mov    $0x0,%eax
  802242:	e9 9e 04 00 00       	jmp    8026e5 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802247:	8b 45 08             	mov    0x8(%ebp),%eax
  80224a:	83 c0 0a             	add    $0xa,%eax
  80224d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802250:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802257:	eb 1e                	jmp    802277 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802259:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80225c:	ba 01 00 00 00       	mov    $0x1,%edx
  802261:	88 c1                	mov    %al,%cl
  802263:	d3 e2                	shl    %cl,%edx
  802265:	89 d0                	mov    %edx,%eax
  802267:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80226a:	72 08                	jb     802274 <alloc_block+0x43>
			level=i;
  80226c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80226f:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802272:	eb 09                	jmp    80227d <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802274:	ff 45 f0             	incl   -0x10(%ebp)
  802277:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80227b:	7e dc                	jle    802259 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80227d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802284:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802287:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80228a:	eb 23                	jmp    8022af <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  80228c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80228f:	c1 e0 04             	shl    $0x4,%eax
  802292:	05 6c 40 80 00       	add    $0x80406c,%eax
  802297:	8b 00                	mov    (%eax),%eax
  802299:	85 c0                	test   %eax,%eax
  80229b:	74 0f                	je     8022ac <alloc_block+0x7b>
			found = 1;
  80229d:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8022a4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8022a7:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8022aa:	eb 09                	jmp    8022b5 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8022ac:	ff 45 e4             	incl   -0x1c(%ebp)
  8022af:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8022b3:	7e d7                	jle    80228c <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8022b5:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8022b9:	0f 85 4e 03 00 00    	jne    80260d <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8022bf:	e8 46 f2 ff ff       	call   80150a <create_buddy_space>
  8022c4:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8022c7:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8022cb:	75 0a                	jne    8022d7 <alloc_block+0xa6>
  8022cd:	b8 00 00 00 00       	mov    $0x0,%eax
  8022d2:	e9 0e 04 00 00       	jmp    8026e5 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8022d7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8022da:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8022dd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8022e0:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8022e3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8022e6:	05 00 08 00 00       	add    $0x800,%eax
  8022eb:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8022ee:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8022f1:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8022f4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022f7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8022fb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022fe:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802301:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802304:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802308:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80230b:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80230e:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802312:	75 14                	jne    802328 <alloc_block+0xf7>
  802314:	83 ec 04             	sub    $0x4,%esp
  802317:	68 78 37 80 00       	push   $0x803778
  80231c:	6a 5a                	push   $0x5a
  80231e:	68 9b 37 80 00       	push   $0x80379b
  802323:	e8 a6 09 00 00       	call   802cce <_panic>
  802328:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80232e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802331:	89 50 02             	mov    %edx,0x2(%eax)
  802334:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802337:	8b 40 02             	mov    0x2(%eax),%eax
  80233a:	85 c0                	test   %eax,%eax
  80233c:	74 0d                	je     80234b <alloc_block+0x11a>
  80233e:	a1 10 41 80 00       	mov    0x804110,%eax
  802343:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802346:	89 50 06             	mov    %edx,0x6(%eax)
  802349:	eb 08                	jmp    802353 <alloc_block+0x122>
  80234b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80234e:	a3 14 41 80 00       	mov    %eax,0x804114
  802353:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802356:	a3 10 41 80 00       	mov    %eax,0x804110
  80235b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80235e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802365:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80236a:	40                   	inc    %eax
  80236b:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802370:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802374:	75 14                	jne    80238a <alloc_block+0x159>
  802376:	83 ec 04             	sub    $0x4,%esp
  802379:	68 78 37 80 00       	push   $0x803778
  80237e:	6a 5b                	push   $0x5b
  802380:	68 9b 37 80 00       	push   $0x80379b
  802385:	e8 44 09 00 00       	call   802cce <_panic>
  80238a:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802390:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802393:	89 50 02             	mov    %edx,0x2(%eax)
  802396:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802399:	8b 40 02             	mov    0x2(%eax),%eax
  80239c:	85 c0                	test   %eax,%eax
  80239e:	74 0d                	je     8023ad <alloc_block+0x17c>
  8023a0:	a1 10 41 80 00       	mov    0x804110,%eax
  8023a5:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8023a8:	89 50 06             	mov    %edx,0x6(%eax)
  8023ab:	eb 08                	jmp    8023b5 <alloc_block+0x184>
  8023ad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023b0:	a3 14 41 80 00       	mov    %eax,0x804114
  8023b5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023b8:	a3 10 41 80 00       	mov    %eax,0x804110
  8023bd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023c0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8023c7:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8023cc:	40                   	inc    %eax
  8023cd:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  8023d2:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8023d9:	e9 2f 02 00 00       	jmp    80260d <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8023de:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023e1:	c1 e0 04             	shl    $0x4,%eax
  8023e4:	05 60 40 80 00       	add    $0x804060,%eax
  8023e9:	8b 00                	mov    (%eax),%eax
  8023eb:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8023ee:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8023f2:	75 14                	jne    802408 <alloc_block+0x1d7>
  8023f4:	83 ec 04             	sub    $0x4,%esp
  8023f7:	68 b3 37 80 00       	push   $0x8037b3
  8023fc:	6a 62                	push   $0x62
  8023fe:	68 9b 37 80 00       	push   $0x80379b
  802403:	e8 c6 08 00 00       	call   802cce <_panic>
  802408:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80240b:	8b 40 02             	mov    0x2(%eax),%eax
  80240e:	85 c0                	test   %eax,%eax
  802410:	74 11                	je     802423 <alloc_block+0x1f2>
  802412:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802415:	8b 40 02             	mov    0x2(%eax),%eax
  802418:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80241b:	8b 52 06             	mov    0x6(%edx),%edx
  80241e:	89 50 06             	mov    %edx,0x6(%eax)
  802421:	eb 14                	jmp    802437 <alloc_block+0x206>
  802423:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802426:	8b 40 06             	mov    0x6(%eax),%eax
  802429:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80242c:	c1 e2 04             	shl    $0x4,%edx
  80242f:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802435:	89 02                	mov    %eax,(%edx)
  802437:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80243a:	8b 40 06             	mov    0x6(%eax),%eax
  80243d:	85 c0                	test   %eax,%eax
  80243f:	74 11                	je     802452 <alloc_block+0x221>
  802441:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802444:	8b 40 06             	mov    0x6(%eax),%eax
  802447:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80244a:	8b 52 02             	mov    0x2(%edx),%edx
  80244d:	89 50 02             	mov    %edx,0x2(%eax)
  802450:	eb 14                	jmp    802466 <alloc_block+0x235>
  802452:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802455:	8b 40 02             	mov    0x2(%eax),%eax
  802458:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80245b:	c1 e2 04             	shl    $0x4,%edx
  80245e:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802464:	89 02                	mov    %eax,(%edx)
  802466:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802469:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802470:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802473:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80247a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80247d:	c1 e0 04             	shl    $0x4,%eax
  802480:	05 6c 40 80 00       	add    $0x80406c,%eax
  802485:	8b 00                	mov    (%eax),%eax
  802487:	8d 50 ff             	lea    -0x1(%eax),%edx
  80248a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80248d:	c1 e0 04             	shl    $0x4,%eax
  802490:	05 6c 40 80 00       	add    $0x80406c,%eax
  802495:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802497:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80249a:	48                   	dec    %eax
  80249b:	ba 01 00 00 00       	mov    $0x1,%edx
  8024a0:	88 c1                	mov    %al,%cl
  8024a2:	d3 e2                	shl    %cl,%edx
  8024a4:	89 d0                	mov    %edx,%eax
  8024a6:	89 c2                	mov    %eax,%edx
  8024a8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024ab:	31 d0                	xor    %edx,%eax
  8024ad:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8024b0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8024b3:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8024b6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024b9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8024bc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024bf:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8024c1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024c4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8024c8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024cb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  8024cf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024d2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8024d5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024d8:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  8024da:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8024de:	75 14                	jne    8024f4 <alloc_block+0x2c3>
  8024e0:	83 ec 04             	sub    $0x4,%esp
  8024e3:	68 78 37 80 00       	push   $0x803778
  8024e8:	6a 69                	push   $0x69
  8024ea:	68 9b 37 80 00       	push   $0x80379b
  8024ef:	e8 da 07 00 00       	call   802cce <_panic>
  8024f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024f7:	48                   	dec    %eax
  8024f8:	c1 e0 04             	shl    $0x4,%eax
  8024fb:	05 60 40 80 00       	add    $0x804060,%eax
  802500:	8b 10                	mov    (%eax),%edx
  802502:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802505:	89 50 02             	mov    %edx,0x2(%eax)
  802508:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80250b:	8b 40 02             	mov    0x2(%eax),%eax
  80250e:	85 c0                	test   %eax,%eax
  802510:	74 16                	je     802528 <alloc_block+0x2f7>
  802512:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802515:	48                   	dec    %eax
  802516:	c1 e0 04             	shl    $0x4,%eax
  802519:	05 60 40 80 00       	add    $0x804060,%eax
  80251e:	8b 00                	mov    (%eax),%eax
  802520:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802523:	89 50 06             	mov    %edx,0x6(%eax)
  802526:	eb 12                	jmp    80253a <alloc_block+0x309>
  802528:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80252b:	48                   	dec    %eax
  80252c:	c1 e0 04             	shl    $0x4,%eax
  80252f:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802535:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802538:	89 02                	mov    %eax,(%edx)
  80253a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80253d:	48                   	dec    %eax
  80253e:	c1 e0 04             	shl    $0x4,%eax
  802541:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802547:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80254a:	89 02                	mov    %eax,(%edx)
  80254c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80254f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802556:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802559:	48                   	dec    %eax
  80255a:	89 c2                	mov    %eax,%edx
  80255c:	c1 e2 04             	shl    $0x4,%edx
  80255f:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802565:	8b 12                	mov    (%edx),%edx
  802567:	42                   	inc    %edx
  802568:	c1 e0 04             	shl    $0x4,%eax
  80256b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802570:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802572:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802576:	75 14                	jne    80258c <alloc_block+0x35b>
  802578:	83 ec 04             	sub    $0x4,%esp
  80257b:	68 78 37 80 00       	push   $0x803778
  802580:	6a 6a                	push   $0x6a
  802582:	68 9b 37 80 00       	push   $0x80379b
  802587:	e8 42 07 00 00       	call   802cce <_panic>
  80258c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80258f:	48                   	dec    %eax
  802590:	c1 e0 04             	shl    $0x4,%eax
  802593:	05 60 40 80 00       	add    $0x804060,%eax
  802598:	8b 10                	mov    (%eax),%edx
  80259a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80259d:	89 50 02             	mov    %edx,0x2(%eax)
  8025a0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025a3:	8b 40 02             	mov    0x2(%eax),%eax
  8025a6:	85 c0                	test   %eax,%eax
  8025a8:	74 16                	je     8025c0 <alloc_block+0x38f>
  8025aa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025ad:	48                   	dec    %eax
  8025ae:	c1 e0 04             	shl    $0x4,%eax
  8025b1:	05 60 40 80 00       	add    $0x804060,%eax
  8025b6:	8b 00                	mov    (%eax),%eax
  8025b8:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025bb:	89 50 06             	mov    %edx,0x6(%eax)
  8025be:	eb 12                	jmp    8025d2 <alloc_block+0x3a1>
  8025c0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025c3:	48                   	dec    %eax
  8025c4:	c1 e0 04             	shl    $0x4,%eax
  8025c7:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8025cd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025d0:	89 02                	mov    %eax,(%edx)
  8025d2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025d5:	48                   	dec    %eax
  8025d6:	c1 e0 04             	shl    $0x4,%eax
  8025d9:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8025df:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025e2:	89 02                	mov    %eax,(%edx)
  8025e4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025e7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f1:	48                   	dec    %eax
  8025f2:	89 c2                	mov    %eax,%edx
  8025f4:	c1 e2 04             	shl    $0x4,%edx
  8025f7:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8025fd:	8b 12                	mov    (%edx),%edx
  8025ff:	42                   	inc    %edx
  802600:	c1 e0 04             	shl    $0x4,%eax
  802603:	05 6c 40 80 00       	add    $0x80406c,%eax
  802608:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80260a:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80260d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802610:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802613:	0f 87 c5 fd ff ff    	ja     8023de <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802619:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80261c:	c1 e0 04             	shl    $0x4,%eax
  80261f:	05 60 40 80 00       	add    $0x804060,%eax
  802624:	8b 00                	mov    (%eax),%eax
  802626:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802629:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80262d:	75 14                	jne    802643 <alloc_block+0x412>
  80262f:	83 ec 04             	sub    $0x4,%esp
  802632:	68 b3 37 80 00       	push   $0x8037b3
  802637:	6a 6e                	push   $0x6e
  802639:	68 9b 37 80 00       	push   $0x80379b
  80263e:	e8 8b 06 00 00       	call   802cce <_panic>
  802643:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802646:	8b 40 02             	mov    0x2(%eax),%eax
  802649:	85 c0                	test   %eax,%eax
  80264b:	74 11                	je     80265e <alloc_block+0x42d>
  80264d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802650:	8b 40 02             	mov    0x2(%eax),%eax
  802653:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802656:	8b 52 06             	mov    0x6(%edx),%edx
  802659:	89 50 06             	mov    %edx,0x6(%eax)
  80265c:	eb 14                	jmp    802672 <alloc_block+0x441>
  80265e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802661:	8b 40 06             	mov    0x6(%eax),%eax
  802664:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802667:	c1 e2 04             	shl    $0x4,%edx
  80266a:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802670:	89 02                	mov    %eax,(%edx)
  802672:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802675:	8b 40 06             	mov    0x6(%eax),%eax
  802678:	85 c0                	test   %eax,%eax
  80267a:	74 11                	je     80268d <alloc_block+0x45c>
  80267c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80267f:	8b 40 06             	mov    0x6(%eax),%eax
  802682:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802685:	8b 52 02             	mov    0x2(%edx),%edx
  802688:	89 50 02             	mov    %edx,0x2(%eax)
  80268b:	eb 14                	jmp    8026a1 <alloc_block+0x470>
  80268d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802690:	8b 40 02             	mov    0x2(%eax),%eax
  802693:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802696:	c1 e2 04             	shl    $0x4,%edx
  802699:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80269f:	89 02                	mov    %eax,(%edx)
  8026a1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026a4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8026ab:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026ae:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026b8:	c1 e0 04             	shl    $0x4,%eax
  8026bb:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026c0:	8b 00                	mov    (%eax),%eax
  8026c2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026c5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026c8:	c1 e0 04             	shl    $0x4,%eax
  8026cb:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026d0:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8026d2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026d5:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8026d9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026dc:	83 c0 0a             	add    $0xa,%eax
  8026df:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8026e2:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8026e5:	c9                   	leave  
  8026e6:	c3                   	ret    

008026e7 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8026e7:	55                   	push   %ebp
  8026e8:	89 e5                	mov    %esp,%ebp
  8026ea:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8026ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f0:	83 e8 0a             	sub    $0xa,%eax
  8026f3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8026f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026f9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8026fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026ff:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802703:	e9 1a 01 00 00       	jmp    802822 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802708:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80270b:	83 c0 0a             	add    $0xa,%eax
  80270e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802711:	ff 75 ec             	pushl  -0x14(%ebp)
  802714:	e8 e8 fa ff ff       	call   802201 <get_block_size>
  802719:	83 c4 04             	add    $0x4,%esp
  80271c:	33 45 f4             	xor    -0xc(%ebp),%eax
  80271f:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802722:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802725:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802728:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80272b:	8a 40 01             	mov    0x1(%eax),%al
  80272e:	3c 01                	cmp    $0x1,%al
  802730:	0f 85 f9 00 00 00    	jne    80282f <free_block+0x148>
  802736:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802739:	8a 10                	mov    (%eax),%dl
  80273b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80273e:	8a 00                	mov    (%eax),%al
  802740:	38 c2                	cmp    %al,%dl
  802742:	0f 85 e7 00 00 00    	jne    80282f <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802748:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80274b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80274e:	73 06                	jae    802756 <free_block+0x6f>
  802750:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802753:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802756:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80275a:	75 17                	jne    802773 <free_block+0x8c>
  80275c:	83 ec 04             	sub    $0x4,%esp
  80275f:	68 b3 37 80 00       	push   $0x8037b3
  802764:	68 83 00 00 00       	push   $0x83
  802769:	68 9b 37 80 00       	push   $0x80379b
  80276e:	e8 5b 05 00 00       	call   802cce <_panic>
  802773:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802776:	8b 40 02             	mov    0x2(%eax),%eax
  802779:	85 c0                	test   %eax,%eax
  80277b:	74 11                	je     80278e <free_block+0xa7>
  80277d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802780:	8b 40 02             	mov    0x2(%eax),%eax
  802783:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802786:	8b 52 06             	mov    0x6(%edx),%edx
  802789:	89 50 06             	mov    %edx,0x6(%eax)
  80278c:	eb 19                	jmp    8027a7 <free_block+0xc0>
  80278e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802791:	8a 00                	mov    (%eax),%al
  802793:	0f b6 d0             	movzbl %al,%edx
  802796:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802799:	8b 40 06             	mov    0x6(%eax),%eax
  80279c:	c1 e2 04             	shl    $0x4,%edx
  80279f:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8027a5:	89 02                	mov    %eax,(%edx)
  8027a7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027aa:	8b 40 06             	mov    0x6(%eax),%eax
  8027ad:	85 c0                	test   %eax,%eax
  8027af:	74 11                	je     8027c2 <free_block+0xdb>
  8027b1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027b4:	8b 40 06             	mov    0x6(%eax),%eax
  8027b7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8027ba:	8b 52 02             	mov    0x2(%edx),%edx
  8027bd:	89 50 02             	mov    %edx,0x2(%eax)
  8027c0:	eb 19                	jmp    8027db <free_block+0xf4>
  8027c2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027c5:	8a 00                	mov    (%eax),%al
  8027c7:	0f b6 d0             	movzbl %al,%edx
  8027ca:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027cd:	8b 40 02             	mov    0x2(%eax),%eax
  8027d0:	c1 e2 04             	shl    $0x4,%edx
  8027d3:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8027d9:	89 02                	mov    %eax,(%edx)
  8027db:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027de:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8027e5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027e8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027ef:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027f2:	8a 00                	mov    (%eax),%al
  8027f4:	0f b6 c0             	movzbl %al,%eax
  8027f7:	89 c2                	mov    %eax,%edx
  8027f9:	c1 e2 04             	shl    $0x4,%edx
  8027fc:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802802:	8b 12                	mov    (%edx),%edx
  802804:	4a                   	dec    %edx
  802805:	c1 e0 04             	shl    $0x4,%eax
  802808:	05 6c 40 80 00       	add    $0x80406c,%eax
  80280d:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80280f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802812:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802815:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802818:	8a 00                	mov    (%eax),%al
  80281a:	8d 50 01             	lea    0x1(%eax),%edx
  80281d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802820:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802822:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802825:	8a 00                	mov    (%eax),%al
  802827:	3c 0b                	cmp    $0xb,%al
  802829:	0f 86 d9 fe ff ff    	jbe    802708 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80282f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802832:	8a 00                	mov    (%eax),%al
  802834:	3c 0b                	cmp    $0xb,%al
  802836:	76 1c                	jbe    802854 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802838:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80283b:	83 c0 0a             	add    $0xa,%eax
  80283e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802841:	83 ec 0c             	sub    $0xc,%esp
  802844:	ff 75 e0             	pushl  -0x20(%ebp)
  802847:	e8 08 ed ff ff       	call   801554 <delete_buddy_space>
  80284c:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80284f:	e9 af 00 00 00       	jmp    802903 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802854:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802858:	75 17                	jne    802871 <free_block+0x18a>
  80285a:	83 ec 04             	sub    $0x4,%esp
  80285d:	68 78 37 80 00       	push   $0x803778
  802862:	68 8d 00 00 00       	push   $0x8d
  802867:	68 9b 37 80 00       	push   $0x80379b
  80286c:	e8 5d 04 00 00       	call   802cce <_panic>
  802871:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802874:	8a 00                	mov    (%eax),%al
  802876:	0f b6 c0             	movzbl %al,%eax
  802879:	c1 e0 04             	shl    $0x4,%eax
  80287c:	05 60 40 80 00       	add    $0x804060,%eax
  802881:	8b 10                	mov    (%eax),%edx
  802883:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802886:	89 50 02             	mov    %edx,0x2(%eax)
  802889:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80288c:	8b 40 02             	mov    0x2(%eax),%eax
  80288f:	85 c0                	test   %eax,%eax
  802891:	74 1a                	je     8028ad <free_block+0x1c6>
  802893:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802896:	8a 00                	mov    (%eax),%al
  802898:	0f b6 c0             	movzbl %al,%eax
  80289b:	c1 e0 04             	shl    $0x4,%eax
  80289e:	05 60 40 80 00       	add    $0x804060,%eax
  8028a3:	8b 00                	mov    (%eax),%eax
  8028a5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8028a8:	89 50 06             	mov    %edx,0x6(%eax)
  8028ab:	eb 16                	jmp    8028c3 <free_block+0x1dc>
  8028ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028b0:	8a 00                	mov    (%eax),%al
  8028b2:	0f b6 c0             	movzbl %al,%eax
  8028b5:	c1 e0 04             	shl    $0x4,%eax
  8028b8:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8028be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028c1:	89 02                	mov    %eax,(%edx)
  8028c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028c6:	8a 00                	mov    (%eax),%al
  8028c8:	0f b6 c0             	movzbl %al,%eax
  8028cb:	c1 e0 04             	shl    $0x4,%eax
  8028ce:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8028d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028d7:	89 02                	mov    %eax,(%edx)
  8028d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028dc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028e6:	8a 00                	mov    (%eax),%al
  8028e8:	0f b6 c0             	movzbl %al,%eax
  8028eb:	89 c2                	mov    %eax,%edx
  8028ed:	c1 e2 04             	shl    $0x4,%edx
  8028f0:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8028f6:	8b 12                	mov    (%edx),%edx
  8028f8:	42                   	inc    %edx
  8028f9:	c1 e0 04             	shl    $0x4,%eax
  8028fc:	05 6c 40 80 00       	add    $0x80406c,%eax
  802901:	89 10                	mov    %edx,(%eax)
}
  802903:	90                   	nop
  802904:	c9                   	leave  
  802905:	c3                   	ret    

00802906 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802906:	55                   	push   %ebp
  802907:	89 e5                	mov    %esp,%ebp
  802909:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  80290c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802910:	75 13                	jne    802925 <realloc_block+0x1f>
  802912:	83 ec 0c             	sub    $0xc,%esp
  802915:	ff 75 0c             	pushl  0xc(%ebp)
  802918:	e8 14 f9 ff ff       	call   802231 <alloc_block>
  80291d:	83 c4 10             	add    $0x10,%esp
  802920:	e9 a7 03 00 00       	jmp    802ccc <realloc_block+0x3c6>
	if(newSize==0){
  802925:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802929:	75 18                	jne    802943 <realloc_block+0x3d>
		free_block(va);
  80292b:	83 ec 0c             	sub    $0xc,%esp
  80292e:	ff 75 08             	pushl  0x8(%ebp)
  802931:	e8 b1 fd ff ff       	call   8026e7 <free_block>
  802936:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802939:	b8 00 00 00 00       	mov    $0x0,%eax
  80293e:	e9 89 03 00 00       	jmp    802ccc <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802943:	8b 45 08             	mov    0x8(%ebp),%eax
  802946:	83 e8 0a             	sub    $0xa,%eax
  802949:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80294c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80294f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802952:	8b 45 0c             	mov    0xc(%ebp),%eax
  802955:	83 c0 0a             	add    $0xa,%eax
  802958:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  80295b:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802962:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802969:	eb 1e                	jmp    802989 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  80296b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80296e:	ba 01 00 00 00       	mov    $0x1,%edx
  802973:	88 c1                	mov    %al,%cl
  802975:	d3 e2                	shl    %cl,%edx
  802977:	89 d0                	mov    %edx,%eax
  802979:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80297c:	72 08                	jb     802986 <realloc_block+0x80>
			needed_level=i;
  80297e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802981:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802984:	eb 09                	jmp    80298f <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802986:	ff 45 f0             	incl   -0x10(%ebp)
  802989:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80298d:	7e dc                	jle    80296b <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  80298f:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802993:	75 0a                	jne    80299f <realloc_block+0x99>
  802995:	b8 00 00 00 00       	mov    $0x0,%eax
  80299a:	e9 2d 03 00 00       	jmp    802ccc <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  80299f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029a2:	8a 00                	mov    (%eax),%al
  8029a4:	0f b6 c0             	movzbl %al,%eax
  8029a7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8029aa:	0f 8c 0b 01 00 00    	jl     802abb <realloc_block+0x1b5>
		while(cur->level>needed_level){
  8029b0:	e9 ed 00 00 00       	jmp    802aa2 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  8029b5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029b8:	8a 00                	mov    (%eax),%al
  8029ba:	0f b6 c0             	movzbl %al,%eax
  8029bd:	48                   	dec    %eax
  8029be:	ba 01 00 00 00       	mov    $0x1,%edx
  8029c3:	88 c1                	mov    %al,%cl
  8029c5:	d3 e2                	shl    %cl,%edx
  8029c7:	89 d0                	mov    %edx,%eax
  8029c9:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8029cc:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8029cf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8029d2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8029d5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029d8:	8a 00                	mov    (%eax),%al
  8029da:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029dd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029e0:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8029e2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029e5:	8a 10                	mov    (%eax),%dl
  8029e7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029ea:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8029ec:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029ef:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8029f3:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8029f7:	75 17                	jne    802a10 <realloc_block+0x10a>
  8029f9:	83 ec 04             	sub    $0x4,%esp
  8029fc:	68 78 37 80 00       	push   $0x803778
  802a01:	68 b4 00 00 00       	push   $0xb4
  802a06:	68 9b 37 80 00       	push   $0x80379b
  802a0b:	e8 be 02 00 00       	call   802cce <_panic>
  802a10:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a13:	8a 00                	mov    (%eax),%al
  802a15:	0f b6 c0             	movzbl %al,%eax
  802a18:	c1 e0 04             	shl    $0x4,%eax
  802a1b:	05 60 40 80 00       	add    $0x804060,%eax
  802a20:	8b 10                	mov    (%eax),%edx
  802a22:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a25:	89 50 02             	mov    %edx,0x2(%eax)
  802a28:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a2b:	8b 40 02             	mov    0x2(%eax),%eax
  802a2e:	85 c0                	test   %eax,%eax
  802a30:	74 1a                	je     802a4c <realloc_block+0x146>
  802a32:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a35:	8a 00                	mov    (%eax),%al
  802a37:	0f b6 c0             	movzbl %al,%eax
  802a3a:	c1 e0 04             	shl    $0x4,%eax
  802a3d:	05 60 40 80 00       	add    $0x804060,%eax
  802a42:	8b 00                	mov    (%eax),%eax
  802a44:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802a47:	89 50 06             	mov    %edx,0x6(%eax)
  802a4a:	eb 16                	jmp    802a62 <realloc_block+0x15c>
  802a4c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a4f:	8a 00                	mov    (%eax),%al
  802a51:	0f b6 c0             	movzbl %al,%eax
  802a54:	c1 e0 04             	shl    $0x4,%eax
  802a57:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802a5d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a60:	89 02                	mov    %eax,(%edx)
  802a62:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a65:	8a 00                	mov    (%eax),%al
  802a67:	0f b6 c0             	movzbl %al,%eax
  802a6a:	c1 e0 04             	shl    $0x4,%eax
  802a6d:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802a73:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a76:	89 02                	mov    %eax,(%edx)
  802a78:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a7b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a82:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a85:	8a 00                	mov    (%eax),%al
  802a87:	0f b6 c0             	movzbl %al,%eax
  802a8a:	89 c2                	mov    %eax,%edx
  802a8c:	c1 e2 04             	shl    $0x4,%edx
  802a8f:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a95:	8b 12                	mov    (%edx),%edx
  802a97:	42                   	inc    %edx
  802a98:	c1 e0 04             	shl    $0x4,%eax
  802a9b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802aa0:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802aa2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802aa5:	8a 00                	mov    (%eax),%al
  802aa7:	0f b6 c0             	movzbl %al,%eax
  802aaa:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802aad:	0f 8f 02 ff ff ff    	jg     8029b5 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802ab3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ab6:	e9 11 02 00 00       	jmp    802ccc <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802abb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802abe:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802ac1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ac4:	8a 00                	mov    (%eax),%al
  802ac6:	0f b6 c0             	movzbl %al,%eax
  802ac9:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802acc:	eb 42                	jmp    802b10 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802ace:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ad1:	ba 01 00 00 00       	mov    $0x1,%edx
  802ad6:	88 c1                	mov    %al,%cl
  802ad8:	d3 e2                	shl    %cl,%edx
  802ada:	89 d0                	mov    %edx,%eax
  802adc:	33 45 ec             	xor    -0x14(%ebp),%eax
  802adf:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802ae2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802ae5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802ae8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802aeb:	8a 40 01             	mov    0x1(%eax),%al
  802aee:	3c 01                	cmp    $0x1,%al
  802af0:	75 26                	jne    802b18 <realloc_block+0x212>
  802af2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802af5:	8a 00                	mov    (%eax),%al
  802af7:	0f b6 c0             	movzbl %al,%eax
  802afa:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802afd:	75 19                	jne    802b18 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802aff:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802b02:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802b05:	73 06                	jae    802b0d <realloc_block+0x207>
  802b07:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802b0a:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802b0d:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802b10:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802b13:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b16:	7c b6                	jl     802ace <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802b18:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802b1b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b1e:	0f 85 56 01 00 00    	jne    802c7a <realloc_block+0x374>
		check_address=address;
  802b24:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b27:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802b2a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b2d:	8a 00                	mov    (%eax),%al
  802b2f:	0f b6 c0             	movzbl %al,%eax
  802b32:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802b35:	e9 e4 00 00 00       	jmp    802c1e <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802b3a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802b3d:	ba 01 00 00 00       	mov    $0x1,%edx
  802b42:	88 c1                	mov    %al,%cl
  802b44:	d3 e2                	shl    %cl,%edx
  802b46:	89 d0                	mov    %edx,%eax
  802b48:	33 45 ec             	xor    -0x14(%ebp),%eax
  802b4b:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802b4e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b51:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802b54:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802b58:	75 17                	jne    802b71 <realloc_block+0x26b>
  802b5a:	83 ec 04             	sub    $0x4,%esp
  802b5d:	68 b3 37 80 00       	push   $0x8037b3
  802b62:	68 ca 00 00 00       	push   $0xca
  802b67:	68 9b 37 80 00       	push   $0x80379b
  802b6c:	e8 5d 01 00 00       	call   802cce <_panic>
  802b71:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b74:	8b 40 02             	mov    0x2(%eax),%eax
  802b77:	85 c0                	test   %eax,%eax
  802b79:	74 11                	je     802b8c <realloc_block+0x286>
  802b7b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b7e:	8b 40 02             	mov    0x2(%eax),%eax
  802b81:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802b84:	8b 52 06             	mov    0x6(%edx),%edx
  802b87:	89 50 06             	mov    %edx,0x6(%eax)
  802b8a:	eb 19                	jmp    802ba5 <realloc_block+0x29f>
  802b8c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b8f:	8a 00                	mov    (%eax),%al
  802b91:	0f b6 d0             	movzbl %al,%edx
  802b94:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b97:	8b 40 06             	mov    0x6(%eax),%eax
  802b9a:	c1 e2 04             	shl    $0x4,%edx
  802b9d:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802ba3:	89 02                	mov    %eax,(%edx)
  802ba5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ba8:	8b 40 06             	mov    0x6(%eax),%eax
  802bab:	85 c0                	test   %eax,%eax
  802bad:	74 11                	je     802bc0 <realloc_block+0x2ba>
  802baf:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bb2:	8b 40 06             	mov    0x6(%eax),%eax
  802bb5:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802bb8:	8b 52 02             	mov    0x2(%edx),%edx
  802bbb:	89 50 02             	mov    %edx,0x2(%eax)
  802bbe:	eb 19                	jmp    802bd9 <realloc_block+0x2d3>
  802bc0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bc3:	8a 00                	mov    (%eax),%al
  802bc5:	0f b6 d0             	movzbl %al,%edx
  802bc8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bcb:	8b 40 02             	mov    0x2(%eax),%eax
  802bce:	c1 e2 04             	shl    $0x4,%edx
  802bd1:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802bd7:	89 02                	mov    %eax,(%edx)
  802bd9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bdc:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802be3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802be6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bed:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bf0:	8a 00                	mov    (%eax),%al
  802bf2:	0f b6 c0             	movzbl %al,%eax
  802bf5:	89 c2                	mov    %eax,%edx
  802bf7:	c1 e2 04             	shl    $0x4,%edx
  802bfa:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802c00:	8b 12                	mov    (%edx),%edx
  802c02:	4a                   	dec    %edx
  802c03:	c1 e0 04             	shl    $0x4,%eax
  802c06:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c0b:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802c0d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c10:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c13:	73 06                	jae    802c1b <realloc_block+0x315>
  802c15:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c18:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802c1b:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802c1e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c21:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c24:	0f 8c 10 ff ff ff    	jl     802b3a <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802c2a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c2d:	83 c0 0a             	add    $0xa,%eax
  802c30:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802c33:	8b 45 08             	mov    0x8(%ebp),%eax
  802c36:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802c39:	74 23                	je     802c5e <realloc_block+0x358>
  802c3b:	83 ec 0c             	sub    $0xc,%esp
  802c3e:	ff 75 08             	pushl  0x8(%ebp)
  802c41:	e8 bb f5 ff ff       	call   802201 <get_block_size>
  802c46:	83 c4 10             	add    $0x10,%esp
  802c49:	83 e8 0a             	sub    $0xa,%eax
  802c4c:	83 ec 04             	sub    $0x4,%esp
  802c4f:	50                   	push   %eax
  802c50:	ff 75 08             	pushl  0x8(%ebp)
  802c53:	ff 75 c0             	pushl  -0x40(%ebp)
  802c56:	e8 1c e2 ff ff       	call   800e77 <memmove>
  802c5b:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802c5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c61:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802c64:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c67:	88 c2                	mov    %al,%dl
  802c69:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c6c:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802c6e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c71:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802c75:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c78:	eb 52                	jmp    802ccc <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802c7a:	83 ec 0c             	sub    $0xc,%esp
  802c7d:	ff 75 0c             	pushl  0xc(%ebp)
  802c80:	e8 ac f5 ff ff       	call   802231 <alloc_block>
  802c85:	83 c4 10             	add    $0x10,%esp
  802c88:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802c8b:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802c8f:	74 36                	je     802cc7 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802c91:	83 ec 0c             	sub    $0xc,%esp
  802c94:	ff 75 08             	pushl  0x8(%ebp)
  802c97:	e8 65 f5 ff ff       	call   802201 <get_block_size>
  802c9c:	83 c4 10             	add    $0x10,%esp
  802c9f:	83 e8 0a             	sub    $0xa,%eax
  802ca2:	83 ec 04             	sub    $0x4,%esp
  802ca5:	50                   	push   %eax
  802ca6:	ff 75 08             	pushl  0x8(%ebp)
  802ca9:	ff 75 b8             	pushl  -0x48(%ebp)
  802cac:	e8 4e e1 ff ff       	call   800dff <memcpy>
  802cb1:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802cb4:	83 ec 0c             	sub    $0xc,%esp
  802cb7:	ff 75 08             	pushl  0x8(%ebp)
  802cba:	e8 28 fa ff ff       	call   8026e7 <free_block>
  802cbf:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802cc2:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802cc5:	eb 05                	jmp    802ccc <realloc_block+0x3c6>
	}
	return NULL;
  802cc7:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802ccc:	c9                   	leave  
  802ccd:	c3                   	ret    

00802cce <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802cce:	55                   	push   %ebp
  802ccf:	89 e5                	mov    %esp,%ebp
  802cd1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802cd4:	8d 45 10             	lea    0x10(%ebp),%eax
  802cd7:	83 c0 04             	add    $0x4,%eax
  802cda:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802cdd:	a1 d4 41 a8 00       	mov    0xa841d4,%eax
  802ce2:	85 c0                	test   %eax,%eax
  802ce4:	74 16                	je     802cfc <_panic+0x2e>
		cprintf("%s: ", argv0);
  802ce6:	a1 d4 41 a8 00       	mov    0xa841d4,%eax
  802ceb:	83 ec 08             	sub    $0x8,%esp
  802cee:	50                   	push   %eax
  802cef:	68 d4 37 80 00       	push   $0x8037d4
  802cf4:	e8 9c d7 ff ff       	call   800495 <cprintf>
  802cf9:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802cfc:	a1 04 40 80 00       	mov    0x804004,%eax
  802d01:	83 ec 0c             	sub    $0xc,%esp
  802d04:	ff 75 0c             	pushl  0xc(%ebp)
  802d07:	ff 75 08             	pushl  0x8(%ebp)
  802d0a:	50                   	push   %eax
  802d0b:	68 dc 37 80 00       	push   $0x8037dc
  802d10:	6a 74                	push   $0x74
  802d12:	e8 ab d7 ff ff       	call   8004c2 <cprintf_colored>
  802d17:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802d1a:	8b 45 10             	mov    0x10(%ebp),%eax
  802d1d:	83 ec 08             	sub    $0x8,%esp
  802d20:	ff 75 f4             	pushl  -0xc(%ebp)
  802d23:	50                   	push   %eax
  802d24:	e8 fd d6 ff ff       	call   800426 <vcprintf>
  802d29:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802d2c:	83 ec 08             	sub    $0x8,%esp
  802d2f:	6a 00                	push   $0x0
  802d31:	68 04 38 80 00       	push   $0x803804
  802d36:	e8 eb d6 ff ff       	call   800426 <vcprintf>
  802d3b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802d3e:	e8 64 d6 ff ff       	call   8003a7 <exit>

	// should not return here
	while (1) ;
  802d43:	eb fe                	jmp    802d43 <_panic+0x75>

00802d45 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802d45:	55                   	push   %ebp
  802d46:	89 e5                	mov    %esp,%ebp
  802d48:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802d4b:	a1 20 40 80 00       	mov    0x804020,%eax
  802d50:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802d56:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d59:	39 c2                	cmp    %eax,%edx
  802d5b:	74 14                	je     802d71 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802d5d:	83 ec 04             	sub    $0x4,%esp
  802d60:	68 08 38 80 00       	push   $0x803808
  802d65:	6a 26                	push   $0x26
  802d67:	68 54 38 80 00       	push   $0x803854
  802d6c:	e8 5d ff ff ff       	call   802cce <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802d71:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802d78:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802d7f:	e9 c5 00 00 00       	jmp    802e49 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802d84:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d87:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802d8e:	8b 45 08             	mov    0x8(%ebp),%eax
  802d91:	01 d0                	add    %edx,%eax
  802d93:	8b 00                	mov    (%eax),%eax
  802d95:	85 c0                	test   %eax,%eax
  802d97:	75 08                	jne    802da1 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802d99:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802d9c:	e9 a5 00 00 00       	jmp    802e46 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802da1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802da8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802daf:	eb 69                	jmp    802e1a <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802db1:	a1 20 40 80 00       	mov    0x804020,%eax
  802db6:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802dbc:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802dbf:	89 d0                	mov    %edx,%eax
  802dc1:	01 c0                	add    %eax,%eax
  802dc3:	01 d0                	add    %edx,%eax
  802dc5:	c1 e0 03             	shl    $0x3,%eax
  802dc8:	01 c8                	add    %ecx,%eax
  802dca:	8a 40 04             	mov    0x4(%eax),%al
  802dcd:	84 c0                	test   %al,%al
  802dcf:	75 46                	jne    802e17 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802dd1:	a1 20 40 80 00       	mov    0x804020,%eax
  802dd6:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802ddc:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802ddf:	89 d0                	mov    %edx,%eax
  802de1:	01 c0                	add    %eax,%eax
  802de3:	01 d0                	add    %edx,%eax
  802de5:	c1 e0 03             	shl    $0x3,%eax
  802de8:	01 c8                	add    %ecx,%eax
  802dea:	8b 00                	mov    (%eax),%eax
  802dec:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802def:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802df2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802df7:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802df9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dfc:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802e03:	8b 45 08             	mov    0x8(%ebp),%eax
  802e06:	01 c8                	add    %ecx,%eax
  802e08:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802e0a:	39 c2                	cmp    %eax,%edx
  802e0c:	75 09                	jne    802e17 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802e0e:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802e15:	eb 15                	jmp    802e2c <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802e17:	ff 45 e8             	incl   -0x18(%ebp)
  802e1a:	a1 20 40 80 00       	mov    0x804020,%eax
  802e1f:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802e25:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e28:	39 c2                	cmp    %eax,%edx
  802e2a:	77 85                	ja     802db1 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802e2c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802e30:	75 14                	jne    802e46 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802e32:	83 ec 04             	sub    $0x4,%esp
  802e35:	68 60 38 80 00       	push   $0x803860
  802e3a:	6a 3a                	push   $0x3a
  802e3c:	68 54 38 80 00       	push   $0x803854
  802e41:	e8 88 fe ff ff       	call   802cce <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802e46:	ff 45 f0             	incl   -0x10(%ebp)
  802e49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e4c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802e4f:	0f 8c 2f ff ff ff    	jl     802d84 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802e55:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802e5c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802e63:	eb 26                	jmp    802e8b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802e65:	a1 20 40 80 00       	mov    0x804020,%eax
  802e6a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802e70:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802e73:	89 d0                	mov    %edx,%eax
  802e75:	01 c0                	add    %eax,%eax
  802e77:	01 d0                	add    %edx,%eax
  802e79:	c1 e0 03             	shl    $0x3,%eax
  802e7c:	01 c8                	add    %ecx,%eax
  802e7e:	8a 40 04             	mov    0x4(%eax),%al
  802e81:	3c 01                	cmp    $0x1,%al
  802e83:	75 03                	jne    802e88 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802e85:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802e88:	ff 45 e0             	incl   -0x20(%ebp)
  802e8b:	a1 20 40 80 00       	mov    0x804020,%eax
  802e90:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802e96:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e99:	39 c2                	cmp    %eax,%edx
  802e9b:	77 c8                	ja     802e65 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802e9d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ea0:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802ea3:	74 14                	je     802eb9 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802ea5:	83 ec 04             	sub    $0x4,%esp
  802ea8:	68 b4 38 80 00       	push   $0x8038b4
  802ead:	6a 44                	push   $0x44
  802eaf:	68 54 38 80 00       	push   $0x803854
  802eb4:	e8 15 fe ff ff       	call   802cce <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802eb9:	90                   	nop
  802eba:	c9                   	leave  
  802ebb:	c3                   	ret    

00802ebc <__udivdi3>:
  802ebc:	55                   	push   %ebp
  802ebd:	57                   	push   %edi
  802ebe:	56                   	push   %esi
  802ebf:	53                   	push   %ebx
  802ec0:	83 ec 1c             	sub    $0x1c,%esp
  802ec3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802ec7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802ecb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802ecf:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802ed3:	89 ca                	mov    %ecx,%edx
  802ed5:	89 f8                	mov    %edi,%eax
  802ed7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802edb:	85 f6                	test   %esi,%esi
  802edd:	75 2d                	jne    802f0c <__udivdi3+0x50>
  802edf:	39 cf                	cmp    %ecx,%edi
  802ee1:	77 65                	ja     802f48 <__udivdi3+0x8c>
  802ee3:	89 fd                	mov    %edi,%ebp
  802ee5:	85 ff                	test   %edi,%edi
  802ee7:	75 0b                	jne    802ef4 <__udivdi3+0x38>
  802ee9:	b8 01 00 00 00       	mov    $0x1,%eax
  802eee:	31 d2                	xor    %edx,%edx
  802ef0:	f7 f7                	div    %edi
  802ef2:	89 c5                	mov    %eax,%ebp
  802ef4:	31 d2                	xor    %edx,%edx
  802ef6:	89 c8                	mov    %ecx,%eax
  802ef8:	f7 f5                	div    %ebp
  802efa:	89 c1                	mov    %eax,%ecx
  802efc:	89 d8                	mov    %ebx,%eax
  802efe:	f7 f5                	div    %ebp
  802f00:	89 cf                	mov    %ecx,%edi
  802f02:	89 fa                	mov    %edi,%edx
  802f04:	83 c4 1c             	add    $0x1c,%esp
  802f07:	5b                   	pop    %ebx
  802f08:	5e                   	pop    %esi
  802f09:	5f                   	pop    %edi
  802f0a:	5d                   	pop    %ebp
  802f0b:	c3                   	ret    
  802f0c:	39 ce                	cmp    %ecx,%esi
  802f0e:	77 28                	ja     802f38 <__udivdi3+0x7c>
  802f10:	0f bd fe             	bsr    %esi,%edi
  802f13:	83 f7 1f             	xor    $0x1f,%edi
  802f16:	75 40                	jne    802f58 <__udivdi3+0x9c>
  802f18:	39 ce                	cmp    %ecx,%esi
  802f1a:	72 0a                	jb     802f26 <__udivdi3+0x6a>
  802f1c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802f20:	0f 87 9e 00 00 00    	ja     802fc4 <__udivdi3+0x108>
  802f26:	b8 01 00 00 00       	mov    $0x1,%eax
  802f2b:	89 fa                	mov    %edi,%edx
  802f2d:	83 c4 1c             	add    $0x1c,%esp
  802f30:	5b                   	pop    %ebx
  802f31:	5e                   	pop    %esi
  802f32:	5f                   	pop    %edi
  802f33:	5d                   	pop    %ebp
  802f34:	c3                   	ret    
  802f35:	8d 76 00             	lea    0x0(%esi),%esi
  802f38:	31 ff                	xor    %edi,%edi
  802f3a:	31 c0                	xor    %eax,%eax
  802f3c:	89 fa                	mov    %edi,%edx
  802f3e:	83 c4 1c             	add    $0x1c,%esp
  802f41:	5b                   	pop    %ebx
  802f42:	5e                   	pop    %esi
  802f43:	5f                   	pop    %edi
  802f44:	5d                   	pop    %ebp
  802f45:	c3                   	ret    
  802f46:	66 90                	xchg   %ax,%ax
  802f48:	89 d8                	mov    %ebx,%eax
  802f4a:	f7 f7                	div    %edi
  802f4c:	31 ff                	xor    %edi,%edi
  802f4e:	89 fa                	mov    %edi,%edx
  802f50:	83 c4 1c             	add    $0x1c,%esp
  802f53:	5b                   	pop    %ebx
  802f54:	5e                   	pop    %esi
  802f55:	5f                   	pop    %edi
  802f56:	5d                   	pop    %ebp
  802f57:	c3                   	ret    
  802f58:	bd 20 00 00 00       	mov    $0x20,%ebp
  802f5d:	89 eb                	mov    %ebp,%ebx
  802f5f:	29 fb                	sub    %edi,%ebx
  802f61:	89 f9                	mov    %edi,%ecx
  802f63:	d3 e6                	shl    %cl,%esi
  802f65:	89 c5                	mov    %eax,%ebp
  802f67:	88 d9                	mov    %bl,%cl
  802f69:	d3 ed                	shr    %cl,%ebp
  802f6b:	89 e9                	mov    %ebp,%ecx
  802f6d:	09 f1                	or     %esi,%ecx
  802f6f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802f73:	89 f9                	mov    %edi,%ecx
  802f75:	d3 e0                	shl    %cl,%eax
  802f77:	89 c5                	mov    %eax,%ebp
  802f79:	89 d6                	mov    %edx,%esi
  802f7b:	88 d9                	mov    %bl,%cl
  802f7d:	d3 ee                	shr    %cl,%esi
  802f7f:	89 f9                	mov    %edi,%ecx
  802f81:	d3 e2                	shl    %cl,%edx
  802f83:	8b 44 24 08          	mov    0x8(%esp),%eax
  802f87:	88 d9                	mov    %bl,%cl
  802f89:	d3 e8                	shr    %cl,%eax
  802f8b:	09 c2                	or     %eax,%edx
  802f8d:	89 d0                	mov    %edx,%eax
  802f8f:	89 f2                	mov    %esi,%edx
  802f91:	f7 74 24 0c          	divl   0xc(%esp)
  802f95:	89 d6                	mov    %edx,%esi
  802f97:	89 c3                	mov    %eax,%ebx
  802f99:	f7 e5                	mul    %ebp
  802f9b:	39 d6                	cmp    %edx,%esi
  802f9d:	72 19                	jb     802fb8 <__udivdi3+0xfc>
  802f9f:	74 0b                	je     802fac <__udivdi3+0xf0>
  802fa1:	89 d8                	mov    %ebx,%eax
  802fa3:	31 ff                	xor    %edi,%edi
  802fa5:	e9 58 ff ff ff       	jmp    802f02 <__udivdi3+0x46>
  802faa:	66 90                	xchg   %ax,%ax
  802fac:	8b 54 24 08          	mov    0x8(%esp),%edx
  802fb0:	89 f9                	mov    %edi,%ecx
  802fb2:	d3 e2                	shl    %cl,%edx
  802fb4:	39 c2                	cmp    %eax,%edx
  802fb6:	73 e9                	jae    802fa1 <__udivdi3+0xe5>
  802fb8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802fbb:	31 ff                	xor    %edi,%edi
  802fbd:	e9 40 ff ff ff       	jmp    802f02 <__udivdi3+0x46>
  802fc2:	66 90                	xchg   %ax,%ax
  802fc4:	31 c0                	xor    %eax,%eax
  802fc6:	e9 37 ff ff ff       	jmp    802f02 <__udivdi3+0x46>
  802fcb:	90                   	nop

00802fcc <__umoddi3>:
  802fcc:	55                   	push   %ebp
  802fcd:	57                   	push   %edi
  802fce:	56                   	push   %esi
  802fcf:	53                   	push   %ebx
  802fd0:	83 ec 1c             	sub    $0x1c,%esp
  802fd3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802fd7:	8b 74 24 34          	mov    0x34(%esp),%esi
  802fdb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802fdf:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802fe3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802fe7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802feb:	89 f3                	mov    %esi,%ebx
  802fed:	89 fa                	mov    %edi,%edx
  802fef:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802ff3:	89 34 24             	mov    %esi,(%esp)
  802ff6:	85 c0                	test   %eax,%eax
  802ff8:	75 1a                	jne    803014 <__umoddi3+0x48>
  802ffa:	39 f7                	cmp    %esi,%edi
  802ffc:	0f 86 a2 00 00 00    	jbe    8030a4 <__umoddi3+0xd8>
  803002:	89 c8                	mov    %ecx,%eax
  803004:	89 f2                	mov    %esi,%edx
  803006:	f7 f7                	div    %edi
  803008:	89 d0                	mov    %edx,%eax
  80300a:	31 d2                	xor    %edx,%edx
  80300c:	83 c4 1c             	add    $0x1c,%esp
  80300f:	5b                   	pop    %ebx
  803010:	5e                   	pop    %esi
  803011:	5f                   	pop    %edi
  803012:	5d                   	pop    %ebp
  803013:	c3                   	ret    
  803014:	39 f0                	cmp    %esi,%eax
  803016:	0f 87 ac 00 00 00    	ja     8030c8 <__umoddi3+0xfc>
  80301c:	0f bd e8             	bsr    %eax,%ebp
  80301f:	83 f5 1f             	xor    $0x1f,%ebp
  803022:	0f 84 ac 00 00 00    	je     8030d4 <__umoddi3+0x108>
  803028:	bf 20 00 00 00       	mov    $0x20,%edi
  80302d:	29 ef                	sub    %ebp,%edi
  80302f:	89 fe                	mov    %edi,%esi
  803031:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803035:	89 e9                	mov    %ebp,%ecx
  803037:	d3 e0                	shl    %cl,%eax
  803039:	89 d7                	mov    %edx,%edi
  80303b:	89 f1                	mov    %esi,%ecx
  80303d:	d3 ef                	shr    %cl,%edi
  80303f:	09 c7                	or     %eax,%edi
  803041:	89 e9                	mov    %ebp,%ecx
  803043:	d3 e2                	shl    %cl,%edx
  803045:	89 14 24             	mov    %edx,(%esp)
  803048:	89 d8                	mov    %ebx,%eax
  80304a:	d3 e0                	shl    %cl,%eax
  80304c:	89 c2                	mov    %eax,%edx
  80304e:	8b 44 24 08          	mov    0x8(%esp),%eax
  803052:	d3 e0                	shl    %cl,%eax
  803054:	89 44 24 04          	mov    %eax,0x4(%esp)
  803058:	8b 44 24 08          	mov    0x8(%esp),%eax
  80305c:	89 f1                	mov    %esi,%ecx
  80305e:	d3 e8                	shr    %cl,%eax
  803060:	09 d0                	or     %edx,%eax
  803062:	d3 eb                	shr    %cl,%ebx
  803064:	89 da                	mov    %ebx,%edx
  803066:	f7 f7                	div    %edi
  803068:	89 d3                	mov    %edx,%ebx
  80306a:	f7 24 24             	mull   (%esp)
  80306d:	89 c6                	mov    %eax,%esi
  80306f:	89 d1                	mov    %edx,%ecx
  803071:	39 d3                	cmp    %edx,%ebx
  803073:	0f 82 87 00 00 00    	jb     803100 <__umoddi3+0x134>
  803079:	0f 84 91 00 00 00    	je     803110 <__umoddi3+0x144>
  80307f:	8b 54 24 04          	mov    0x4(%esp),%edx
  803083:	29 f2                	sub    %esi,%edx
  803085:	19 cb                	sbb    %ecx,%ebx
  803087:	89 d8                	mov    %ebx,%eax
  803089:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80308d:	d3 e0                	shl    %cl,%eax
  80308f:	89 e9                	mov    %ebp,%ecx
  803091:	d3 ea                	shr    %cl,%edx
  803093:	09 d0                	or     %edx,%eax
  803095:	89 e9                	mov    %ebp,%ecx
  803097:	d3 eb                	shr    %cl,%ebx
  803099:	89 da                	mov    %ebx,%edx
  80309b:	83 c4 1c             	add    $0x1c,%esp
  80309e:	5b                   	pop    %ebx
  80309f:	5e                   	pop    %esi
  8030a0:	5f                   	pop    %edi
  8030a1:	5d                   	pop    %ebp
  8030a2:	c3                   	ret    
  8030a3:	90                   	nop
  8030a4:	89 fd                	mov    %edi,%ebp
  8030a6:	85 ff                	test   %edi,%edi
  8030a8:	75 0b                	jne    8030b5 <__umoddi3+0xe9>
  8030aa:	b8 01 00 00 00       	mov    $0x1,%eax
  8030af:	31 d2                	xor    %edx,%edx
  8030b1:	f7 f7                	div    %edi
  8030b3:	89 c5                	mov    %eax,%ebp
  8030b5:	89 f0                	mov    %esi,%eax
  8030b7:	31 d2                	xor    %edx,%edx
  8030b9:	f7 f5                	div    %ebp
  8030bb:	89 c8                	mov    %ecx,%eax
  8030bd:	f7 f5                	div    %ebp
  8030bf:	89 d0                	mov    %edx,%eax
  8030c1:	e9 44 ff ff ff       	jmp    80300a <__umoddi3+0x3e>
  8030c6:	66 90                	xchg   %ax,%ax
  8030c8:	89 c8                	mov    %ecx,%eax
  8030ca:	89 f2                	mov    %esi,%edx
  8030cc:	83 c4 1c             	add    $0x1c,%esp
  8030cf:	5b                   	pop    %ebx
  8030d0:	5e                   	pop    %esi
  8030d1:	5f                   	pop    %edi
  8030d2:	5d                   	pop    %ebp
  8030d3:	c3                   	ret    
  8030d4:	3b 04 24             	cmp    (%esp),%eax
  8030d7:	72 06                	jb     8030df <__umoddi3+0x113>
  8030d9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8030dd:	77 0f                	ja     8030ee <__umoddi3+0x122>
  8030df:	89 f2                	mov    %esi,%edx
  8030e1:	29 f9                	sub    %edi,%ecx
  8030e3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8030e7:	89 14 24             	mov    %edx,(%esp)
  8030ea:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8030ee:	8b 44 24 04          	mov    0x4(%esp),%eax
  8030f2:	8b 14 24             	mov    (%esp),%edx
  8030f5:	83 c4 1c             	add    $0x1c,%esp
  8030f8:	5b                   	pop    %ebx
  8030f9:	5e                   	pop    %esi
  8030fa:	5f                   	pop    %edi
  8030fb:	5d                   	pop    %ebp
  8030fc:	c3                   	ret    
  8030fd:	8d 76 00             	lea    0x0(%esi),%esi
  803100:	2b 04 24             	sub    (%esp),%eax
  803103:	19 fa                	sbb    %edi,%edx
  803105:	89 d1                	mov    %edx,%ecx
  803107:	89 c6                	mov    %eax,%esi
  803109:	e9 71 ff ff ff       	jmp    80307f <__umoddi3+0xb3>
  80310e:	66 90                	xchg   %ax,%ax
  803110:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803114:	72 ea                	jb     803100 <__umoddi3+0x134>
  803116:	89 d9                	mov    %ebx,%ecx
  803118:	e9 62 ff ff ff       	jmp    80307f <__umoddi3+0xb3>
