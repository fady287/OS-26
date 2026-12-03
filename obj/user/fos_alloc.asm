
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
  80004b:	e8 1a 15 00 00       	call   80156a <malloc>
  800050:	83 c4 10             	add    $0x10,%esp
  800053:	89 45 ec             	mov    %eax,-0x14(%ebp)
	atomic_cprintf("x allocated at %x\n",x);
  800056:	83 ec 08             	sub    $0x8,%esp
  800059:	ff 75 ec             	pushl  -0x14(%ebp)
  80005c:	68 c0 2c 80 00       	push   $0x802cc0
  800061:	e8 84 04 00 00       	call   8004ea <atomic_cprintf>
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
  8000b9:	68 d3 2c 80 00       	push   $0x802cd3
  8000be:	e8 27 04 00 00       	call   8004ea <atomic_cprintf>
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
  8000d7:	e8 d4 16 00 00       	call   8017b0 <free>
  8000dc:	83 c4 10             	add    $0x10,%esp

	x = malloc(sizeof(unsigned char)*size) ;
  8000df:	83 ec 0c             	sub    $0xc,%esp
  8000e2:	ff 75 f0             	pushl  -0x10(%ebp)
  8000e5:	e8 80 14 00 00       	call   80156a <malloc>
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
  80010f:	68 d3 2c 80 00       	push   $0x802cd3
  800114:	e8 d1 03 00 00       	call   8004ea <atomic_cprintf>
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
  80012d:	e8 7e 16 00 00       	call   8017b0 <free>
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
  800144:	e8 d4 1c 00 00       	call   801e1d <sys_getenvindex>
  800149:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80014c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80014f:	89 d0                	mov    %edx,%eax
  800151:	c1 e0 03             	shl    $0x3,%eax
  800154:	01 d0                	add    %edx,%eax
  800156:	c1 e0 07             	shl    $0x7,%eax
  800159:	29 d0                	sub    %edx,%eax
  80015b:	c1 e0 02             	shl    $0x2,%eax
  80015e:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800163:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800168:	a1 20 40 80 00       	mov    0x804020,%eax
  80016d:	8a 40 10             	mov    0x10(%eax),%al
  800170:	84 c0                	test   %al,%al
  800172:	74 0d                	je     800181 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800174:	a1 20 40 80 00       	mov    0x804020,%eax
  800179:	83 c0 10             	add    $0x10,%eax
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
  8001a9:	0f 84 b7 01 00 00    	je     800366 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001af:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001b5:	bb 1c 2e 80 00       	mov    $0x802e1c,%ebx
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
  8001ed:	e8 2b 1e 00 00       	call   80201d <sys_utilities>
  8001f2:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001f5:	e8 ab 19 00 00       	call   801ba5 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001fa:	83 ec 0c             	sub    $0xc,%esp
  8001fd:	68 f8 2c 80 00       	push   $0x802cf8
  800202:	e8 71 02 00 00       	call   800478 <cprintf>
  800207:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80020a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80020d:	85 c0                	test   %eax,%eax
  80020f:	74 58                	je     800269 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800211:	e8 25 1e 00 00       	call   80203b <sys_get_optimal_num_faults>
  800216:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800219:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80021f:	bb 80 2e 80 00       	mov    $0x802e80,%ebx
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
  80024c:	e8 cc 1d 00 00       	call   80201d <sys_utilities>
  800251:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800254:	83 ec 08             	sub    $0x8,%esp
  800257:	ff 75 dc             	pushl  -0x24(%ebp)
  80025a:	68 20 2d 80 00       	push   $0x802d20
  80025f:	e8 14 02 00 00       	call   800478 <cprintf>
  800264:	83 c4 10             	add    $0x10,%esp
  800267:	eb 59                	jmp    8002c2 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800269:	a1 20 40 80 00       	mov    0x804020,%eax
  80026e:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800274:	a1 20 40 80 00       	mov    0x804020,%eax
  800279:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  80027f:	83 ec 04             	sub    $0x4,%esp
  800282:	52                   	push   %edx
  800283:	50                   	push   %eax
  800284:	68 44 2d 80 00       	push   $0x802d44
  800289:	e8 ea 01 00 00       	call   800478 <cprintf>
  80028e:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800291:	a1 20 40 80 00       	mov    0x804020,%eax
  800296:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  80029c:	a1 20 40 80 00       	mov    0x804020,%eax
  8002a1:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  8002a7:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ac:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8002b2:	51                   	push   %ecx
  8002b3:	52                   	push   %edx
  8002b4:	50                   	push   %eax
  8002b5:	68 6c 2d 80 00       	push   $0x802d6c
  8002ba:	e8 b9 01 00 00       	call   800478 <cprintf>
  8002bf:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8002c2:	a1 20 40 80 00       	mov    0x804020,%eax
  8002c7:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8002cd:	83 ec 08             	sub    $0x8,%esp
  8002d0:	50                   	push   %eax
  8002d1:	68 c4 2d 80 00       	push   $0x802dc4
  8002d6:	e8 9d 01 00 00       	call   800478 <cprintf>
  8002db:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8002de:	83 ec 0c             	sub    $0xc,%esp
  8002e1:	68 d8 2d 80 00       	push   $0x802dd8
  8002e6:	e8 8d 01 00 00       	call   800478 <cprintf>
  8002eb:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002ee:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002f5:	eb 28                	jmp    80031f <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002f7:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002ff:	81 c2 74 04 00 00    	add    $0x474,%edx
  800305:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800308:	83 ec 04             	sub    $0x4,%esp
  80030b:	50                   	push   %eax
  80030c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80030f:	68 ef 2d 80 00       	push   $0x802def
  800314:	e8 5f 01 00 00       	call   800478 <cprintf>
  800319:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80031c:	ff 45 e4             	incl   -0x1c(%ebp)
  80031f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800323:	7e d2                	jle    8002f7 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800325:	83 ec 0c             	sub    $0xc,%esp
  800328:	68 fe 2d 80 00       	push   $0x802dfe
  80032d:	e8 46 01 00 00       	call   800478 <cprintf>
  800332:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800335:	a1 20 40 80 00       	mov    0x804020,%eax
  80033a:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800340:	83 ec 08             	sub    $0x8,%esp
  800343:	50                   	push   %eax
  800344:	68 02 2e 80 00       	push   $0x802e02
  800349:	e8 2a 01 00 00       	call   800478 <cprintf>
  80034e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800351:	83 ec 0c             	sub    $0xc,%esp
  800354:	68 f8 2c 80 00       	push   $0x802cf8
  800359:	e8 1a 01 00 00       	call   800478 <cprintf>
  80035e:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800361:	e8 59 18 00 00       	call   801bbf <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800366:	e8 1f 00 00 00       	call   80038a <exit>
}
  80036b:	90                   	nop
  80036c:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80036f:	5b                   	pop    %ebx
  800370:	5e                   	pop    %esi
  800371:	5f                   	pop    %edi
  800372:	5d                   	pop    %ebp
  800373:	c3                   	ret    

00800374 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800374:	55                   	push   %ebp
  800375:	89 e5                	mov    %esp,%ebp
  800377:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80037a:	83 ec 0c             	sub    $0xc,%esp
  80037d:	6a 00                	push   $0x0
  80037f:	e8 65 1a 00 00       	call   801de9 <sys_destroy_env>
  800384:	83 c4 10             	add    $0x10,%esp
}
  800387:	90                   	nop
  800388:	c9                   	leave  
  800389:	c3                   	ret    

0080038a <exit>:

void
exit(void)
{
  80038a:	55                   	push   %ebp
  80038b:	89 e5                	mov    %esp,%ebp
  80038d:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800390:	e8 ba 1a 00 00       	call   801e4f <sys_exit_env>
}
  800395:	90                   	nop
  800396:	c9                   	leave  
  800397:	c3                   	ret    

00800398 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800398:	55                   	push   %ebp
  800399:	89 e5                	mov    %esp,%ebp
  80039b:	53                   	push   %ebx
  80039c:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80039f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a2:	8b 00                	mov    (%eax),%eax
  8003a4:	8d 48 01             	lea    0x1(%eax),%ecx
  8003a7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003aa:	89 0a                	mov    %ecx,(%edx)
  8003ac:	8b 55 08             	mov    0x8(%ebp),%edx
  8003af:	88 d1                	mov    %dl,%cl
  8003b1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003b4:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8003b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003bb:	8b 00                	mov    (%eax),%eax
  8003bd:	3d ff 00 00 00       	cmp    $0xff,%eax
  8003c2:	75 30                	jne    8003f4 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8003c4:	8b 15 28 41 80 00    	mov    0x804128,%edx
  8003ca:	a0 40 40 80 00       	mov    0x804040,%al
  8003cf:	0f b6 c0             	movzbl %al,%eax
  8003d2:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003d5:	8b 09                	mov    (%ecx),%ecx
  8003d7:	89 cb                	mov    %ecx,%ebx
  8003d9:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003dc:	83 c1 08             	add    $0x8,%ecx
  8003df:	52                   	push   %edx
  8003e0:	50                   	push   %eax
  8003e1:	53                   	push   %ebx
  8003e2:	51                   	push   %ecx
  8003e3:	e8 79 17 00 00       	call   801b61 <sys_cputs>
  8003e8:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8003eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003ee:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003f7:	8b 40 04             	mov    0x4(%eax),%eax
  8003fa:	8d 50 01             	lea    0x1(%eax),%edx
  8003fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800400:	89 50 04             	mov    %edx,0x4(%eax)
}
  800403:	90                   	nop
  800404:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800407:	c9                   	leave  
  800408:	c3                   	ret    

00800409 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800409:	55                   	push   %ebp
  80040a:	89 e5                	mov    %esp,%ebp
  80040c:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800412:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800419:	00 00 00 
	b.cnt = 0;
  80041c:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800423:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800426:	ff 75 0c             	pushl  0xc(%ebp)
  800429:	ff 75 08             	pushl  0x8(%ebp)
  80042c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800432:	50                   	push   %eax
  800433:	68 98 03 80 00       	push   $0x800398
  800438:	e8 5a 02 00 00       	call   800697 <vprintfmt>
  80043d:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800440:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800446:	a0 40 40 80 00       	mov    0x804040,%al
  80044b:	0f b6 c0             	movzbl %al,%eax
  80044e:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800454:	52                   	push   %edx
  800455:	50                   	push   %eax
  800456:	51                   	push   %ecx
  800457:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80045d:	83 c0 08             	add    $0x8,%eax
  800460:	50                   	push   %eax
  800461:	e8 fb 16 00 00       	call   801b61 <sys_cputs>
  800466:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800469:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800470:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800476:	c9                   	leave  
  800477:	c3                   	ret    

00800478 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800478:	55                   	push   %ebp
  800479:	89 e5                	mov    %esp,%ebp
  80047b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80047e:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800485:	8d 45 0c             	lea    0xc(%ebp),%eax
  800488:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80048b:	8b 45 08             	mov    0x8(%ebp),%eax
  80048e:	83 ec 08             	sub    $0x8,%esp
  800491:	ff 75 f4             	pushl  -0xc(%ebp)
  800494:	50                   	push   %eax
  800495:	e8 6f ff ff ff       	call   800409 <vcprintf>
  80049a:	83 c4 10             	add    $0x10,%esp
  80049d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8004a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004a3:	c9                   	leave  
  8004a4:	c3                   	ret    

008004a5 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8004a5:	55                   	push   %ebp
  8004a6:	89 e5                	mov    %esp,%ebp
  8004a8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8004ab:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8004b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8004b5:	c1 e0 08             	shl    $0x8,%eax
  8004b8:	a3 28 41 80 00       	mov    %eax,0x804128
	va_start(ap, fmt);
  8004bd:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004c0:	83 c0 04             	add    $0x4,%eax
  8004c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8004c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004c9:	83 ec 08             	sub    $0x8,%esp
  8004cc:	ff 75 f4             	pushl  -0xc(%ebp)
  8004cf:	50                   	push   %eax
  8004d0:	e8 34 ff ff ff       	call   800409 <vcprintf>
  8004d5:	83 c4 10             	add    $0x10,%esp
  8004d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8004db:	c7 05 28 41 80 00 00 	movl   $0x700,0x804128
  8004e2:	07 00 00 

	return cnt;
  8004e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004e8:	c9                   	leave  
  8004e9:	c3                   	ret    

008004ea <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8004ea:	55                   	push   %ebp
  8004eb:	89 e5                	mov    %esp,%ebp
  8004ed:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8004f0:	e8 b0 16 00 00       	call   801ba5 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004f5:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004f8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8004fe:	83 ec 08             	sub    $0x8,%esp
  800501:	ff 75 f4             	pushl  -0xc(%ebp)
  800504:	50                   	push   %eax
  800505:	e8 ff fe ff ff       	call   800409 <vcprintf>
  80050a:	83 c4 10             	add    $0x10,%esp
  80050d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800510:	e8 aa 16 00 00       	call   801bbf <sys_unlock_cons>
	return cnt;
  800515:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800518:	c9                   	leave  
  800519:	c3                   	ret    

0080051a <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80051a:	55                   	push   %ebp
  80051b:	89 e5                	mov    %esp,%ebp
  80051d:	53                   	push   %ebx
  80051e:	83 ec 14             	sub    $0x14,%esp
  800521:	8b 45 10             	mov    0x10(%ebp),%eax
  800524:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800527:	8b 45 14             	mov    0x14(%ebp),%eax
  80052a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80052d:	8b 45 18             	mov    0x18(%ebp),%eax
  800530:	ba 00 00 00 00       	mov    $0x0,%edx
  800535:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800538:	77 55                	ja     80058f <printnum+0x75>
  80053a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80053d:	72 05                	jb     800544 <printnum+0x2a>
  80053f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800542:	77 4b                	ja     80058f <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800544:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800547:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80054a:	8b 45 18             	mov    0x18(%ebp),%eax
  80054d:	ba 00 00 00 00       	mov    $0x0,%edx
  800552:	52                   	push   %edx
  800553:	50                   	push   %eax
  800554:	ff 75 f4             	pushl  -0xc(%ebp)
  800557:	ff 75 f0             	pushl  -0x10(%ebp)
  80055a:	e8 e5 24 00 00       	call   802a44 <__udivdi3>
  80055f:	83 c4 10             	add    $0x10,%esp
  800562:	83 ec 04             	sub    $0x4,%esp
  800565:	ff 75 20             	pushl  0x20(%ebp)
  800568:	53                   	push   %ebx
  800569:	ff 75 18             	pushl  0x18(%ebp)
  80056c:	52                   	push   %edx
  80056d:	50                   	push   %eax
  80056e:	ff 75 0c             	pushl  0xc(%ebp)
  800571:	ff 75 08             	pushl  0x8(%ebp)
  800574:	e8 a1 ff ff ff       	call   80051a <printnum>
  800579:	83 c4 20             	add    $0x20,%esp
  80057c:	eb 1a                	jmp    800598 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80057e:	83 ec 08             	sub    $0x8,%esp
  800581:	ff 75 0c             	pushl  0xc(%ebp)
  800584:	ff 75 20             	pushl  0x20(%ebp)
  800587:	8b 45 08             	mov    0x8(%ebp),%eax
  80058a:	ff d0                	call   *%eax
  80058c:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80058f:	ff 4d 1c             	decl   0x1c(%ebp)
  800592:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800596:	7f e6                	jg     80057e <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800598:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80059b:	bb 00 00 00 00       	mov    $0x0,%ebx
  8005a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005a3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8005a6:	53                   	push   %ebx
  8005a7:	51                   	push   %ecx
  8005a8:	52                   	push   %edx
  8005a9:	50                   	push   %eax
  8005aa:	e8 a5 25 00 00       	call   802b54 <__umoddi3>
  8005af:	83 c4 10             	add    $0x10,%esp
  8005b2:	05 14 31 80 00       	add    $0x803114,%eax
  8005b7:	8a 00                	mov    (%eax),%al
  8005b9:	0f be c0             	movsbl %al,%eax
  8005bc:	83 ec 08             	sub    $0x8,%esp
  8005bf:	ff 75 0c             	pushl  0xc(%ebp)
  8005c2:	50                   	push   %eax
  8005c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c6:	ff d0                	call   *%eax
  8005c8:	83 c4 10             	add    $0x10,%esp
}
  8005cb:	90                   	nop
  8005cc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005cf:	c9                   	leave  
  8005d0:	c3                   	ret    

008005d1 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8005d1:	55                   	push   %ebp
  8005d2:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005d4:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005d8:	7e 1c                	jle    8005f6 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8005da:	8b 45 08             	mov    0x8(%ebp),%eax
  8005dd:	8b 00                	mov    (%eax),%eax
  8005df:	8d 50 08             	lea    0x8(%eax),%edx
  8005e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e5:	89 10                	mov    %edx,(%eax)
  8005e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ea:	8b 00                	mov    (%eax),%eax
  8005ec:	83 e8 08             	sub    $0x8,%eax
  8005ef:	8b 50 04             	mov    0x4(%eax),%edx
  8005f2:	8b 00                	mov    (%eax),%eax
  8005f4:	eb 40                	jmp    800636 <getuint+0x65>
	else if (lflag)
  8005f6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005fa:	74 1e                	je     80061a <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ff:	8b 00                	mov    (%eax),%eax
  800601:	8d 50 04             	lea    0x4(%eax),%edx
  800604:	8b 45 08             	mov    0x8(%ebp),%eax
  800607:	89 10                	mov    %edx,(%eax)
  800609:	8b 45 08             	mov    0x8(%ebp),%eax
  80060c:	8b 00                	mov    (%eax),%eax
  80060e:	83 e8 04             	sub    $0x4,%eax
  800611:	8b 00                	mov    (%eax),%eax
  800613:	ba 00 00 00 00       	mov    $0x0,%edx
  800618:	eb 1c                	jmp    800636 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80061a:	8b 45 08             	mov    0x8(%ebp),%eax
  80061d:	8b 00                	mov    (%eax),%eax
  80061f:	8d 50 04             	lea    0x4(%eax),%edx
  800622:	8b 45 08             	mov    0x8(%ebp),%eax
  800625:	89 10                	mov    %edx,(%eax)
  800627:	8b 45 08             	mov    0x8(%ebp),%eax
  80062a:	8b 00                	mov    (%eax),%eax
  80062c:	83 e8 04             	sub    $0x4,%eax
  80062f:	8b 00                	mov    (%eax),%eax
  800631:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800636:	5d                   	pop    %ebp
  800637:	c3                   	ret    

00800638 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800638:	55                   	push   %ebp
  800639:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80063b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80063f:	7e 1c                	jle    80065d <getint+0x25>
		return va_arg(*ap, long long);
  800641:	8b 45 08             	mov    0x8(%ebp),%eax
  800644:	8b 00                	mov    (%eax),%eax
  800646:	8d 50 08             	lea    0x8(%eax),%edx
  800649:	8b 45 08             	mov    0x8(%ebp),%eax
  80064c:	89 10                	mov    %edx,(%eax)
  80064e:	8b 45 08             	mov    0x8(%ebp),%eax
  800651:	8b 00                	mov    (%eax),%eax
  800653:	83 e8 08             	sub    $0x8,%eax
  800656:	8b 50 04             	mov    0x4(%eax),%edx
  800659:	8b 00                	mov    (%eax),%eax
  80065b:	eb 38                	jmp    800695 <getint+0x5d>
	else if (lflag)
  80065d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800661:	74 1a                	je     80067d <getint+0x45>
		return va_arg(*ap, long);
  800663:	8b 45 08             	mov    0x8(%ebp),%eax
  800666:	8b 00                	mov    (%eax),%eax
  800668:	8d 50 04             	lea    0x4(%eax),%edx
  80066b:	8b 45 08             	mov    0x8(%ebp),%eax
  80066e:	89 10                	mov    %edx,(%eax)
  800670:	8b 45 08             	mov    0x8(%ebp),%eax
  800673:	8b 00                	mov    (%eax),%eax
  800675:	83 e8 04             	sub    $0x4,%eax
  800678:	8b 00                	mov    (%eax),%eax
  80067a:	99                   	cltd   
  80067b:	eb 18                	jmp    800695 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80067d:	8b 45 08             	mov    0x8(%ebp),%eax
  800680:	8b 00                	mov    (%eax),%eax
  800682:	8d 50 04             	lea    0x4(%eax),%edx
  800685:	8b 45 08             	mov    0x8(%ebp),%eax
  800688:	89 10                	mov    %edx,(%eax)
  80068a:	8b 45 08             	mov    0x8(%ebp),%eax
  80068d:	8b 00                	mov    (%eax),%eax
  80068f:	83 e8 04             	sub    $0x4,%eax
  800692:	8b 00                	mov    (%eax),%eax
  800694:	99                   	cltd   
}
  800695:	5d                   	pop    %ebp
  800696:	c3                   	ret    

00800697 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800697:	55                   	push   %ebp
  800698:	89 e5                	mov    %esp,%ebp
  80069a:	56                   	push   %esi
  80069b:	53                   	push   %ebx
  80069c:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80069f:	eb 17                	jmp    8006b8 <vprintfmt+0x21>
			if (ch == '\0')
  8006a1:	85 db                	test   %ebx,%ebx
  8006a3:	0f 84 c1 03 00 00    	je     800a6a <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8006a9:	83 ec 08             	sub    $0x8,%esp
  8006ac:	ff 75 0c             	pushl  0xc(%ebp)
  8006af:	53                   	push   %ebx
  8006b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8006b3:	ff d0                	call   *%eax
  8006b5:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8006bb:	8d 50 01             	lea    0x1(%eax),%edx
  8006be:	89 55 10             	mov    %edx,0x10(%ebp)
  8006c1:	8a 00                	mov    (%eax),%al
  8006c3:	0f b6 d8             	movzbl %al,%ebx
  8006c6:	83 fb 25             	cmp    $0x25,%ebx
  8006c9:	75 d6                	jne    8006a1 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8006cb:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8006cf:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8006d6:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8006dd:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8006e4:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8006eb:	8b 45 10             	mov    0x10(%ebp),%eax
  8006ee:	8d 50 01             	lea    0x1(%eax),%edx
  8006f1:	89 55 10             	mov    %edx,0x10(%ebp)
  8006f4:	8a 00                	mov    (%eax),%al
  8006f6:	0f b6 d8             	movzbl %al,%ebx
  8006f9:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006fc:	83 f8 5b             	cmp    $0x5b,%eax
  8006ff:	0f 87 3d 03 00 00    	ja     800a42 <vprintfmt+0x3ab>
  800705:	8b 04 85 38 31 80 00 	mov    0x803138(,%eax,4),%eax
  80070c:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80070e:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800712:	eb d7                	jmp    8006eb <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800714:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800718:	eb d1                	jmp    8006eb <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80071a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800721:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800724:	89 d0                	mov    %edx,%eax
  800726:	c1 e0 02             	shl    $0x2,%eax
  800729:	01 d0                	add    %edx,%eax
  80072b:	01 c0                	add    %eax,%eax
  80072d:	01 d8                	add    %ebx,%eax
  80072f:	83 e8 30             	sub    $0x30,%eax
  800732:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800735:	8b 45 10             	mov    0x10(%ebp),%eax
  800738:	8a 00                	mov    (%eax),%al
  80073a:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80073d:	83 fb 2f             	cmp    $0x2f,%ebx
  800740:	7e 3e                	jle    800780 <vprintfmt+0xe9>
  800742:	83 fb 39             	cmp    $0x39,%ebx
  800745:	7f 39                	jg     800780 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800747:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80074a:	eb d5                	jmp    800721 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80074c:	8b 45 14             	mov    0x14(%ebp),%eax
  80074f:	83 c0 04             	add    $0x4,%eax
  800752:	89 45 14             	mov    %eax,0x14(%ebp)
  800755:	8b 45 14             	mov    0x14(%ebp),%eax
  800758:	83 e8 04             	sub    $0x4,%eax
  80075b:	8b 00                	mov    (%eax),%eax
  80075d:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800760:	eb 1f                	jmp    800781 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800762:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800766:	79 83                	jns    8006eb <vprintfmt+0x54>
				width = 0;
  800768:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80076f:	e9 77 ff ff ff       	jmp    8006eb <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800774:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80077b:	e9 6b ff ff ff       	jmp    8006eb <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800780:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800781:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800785:	0f 89 60 ff ff ff    	jns    8006eb <vprintfmt+0x54>
				width = precision, precision = -1;
  80078b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80078e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800791:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800798:	e9 4e ff ff ff       	jmp    8006eb <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80079d:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8007a0:	e9 46 ff ff ff       	jmp    8006eb <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8007a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8007a8:	83 c0 04             	add    $0x4,%eax
  8007ab:	89 45 14             	mov    %eax,0x14(%ebp)
  8007ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8007b1:	83 e8 04             	sub    $0x4,%eax
  8007b4:	8b 00                	mov    (%eax),%eax
  8007b6:	83 ec 08             	sub    $0x8,%esp
  8007b9:	ff 75 0c             	pushl  0xc(%ebp)
  8007bc:	50                   	push   %eax
  8007bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c0:	ff d0                	call   *%eax
  8007c2:	83 c4 10             	add    $0x10,%esp
			break;
  8007c5:	e9 9b 02 00 00       	jmp    800a65 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8007ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8007cd:	83 c0 04             	add    $0x4,%eax
  8007d0:	89 45 14             	mov    %eax,0x14(%ebp)
  8007d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8007d6:	83 e8 04             	sub    $0x4,%eax
  8007d9:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8007db:	85 db                	test   %ebx,%ebx
  8007dd:	79 02                	jns    8007e1 <vprintfmt+0x14a>
				err = -err;
  8007df:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8007e1:	83 fb 64             	cmp    $0x64,%ebx
  8007e4:	7f 0b                	jg     8007f1 <vprintfmt+0x15a>
  8007e6:	8b 34 9d 80 2f 80 00 	mov    0x802f80(,%ebx,4),%esi
  8007ed:	85 f6                	test   %esi,%esi
  8007ef:	75 19                	jne    80080a <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8007f1:	53                   	push   %ebx
  8007f2:	68 25 31 80 00       	push   $0x803125
  8007f7:	ff 75 0c             	pushl  0xc(%ebp)
  8007fa:	ff 75 08             	pushl  0x8(%ebp)
  8007fd:	e8 70 02 00 00       	call   800a72 <printfmt>
  800802:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800805:	e9 5b 02 00 00       	jmp    800a65 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80080a:	56                   	push   %esi
  80080b:	68 2e 31 80 00       	push   $0x80312e
  800810:	ff 75 0c             	pushl  0xc(%ebp)
  800813:	ff 75 08             	pushl  0x8(%ebp)
  800816:	e8 57 02 00 00       	call   800a72 <printfmt>
  80081b:	83 c4 10             	add    $0x10,%esp
			break;
  80081e:	e9 42 02 00 00       	jmp    800a65 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800823:	8b 45 14             	mov    0x14(%ebp),%eax
  800826:	83 c0 04             	add    $0x4,%eax
  800829:	89 45 14             	mov    %eax,0x14(%ebp)
  80082c:	8b 45 14             	mov    0x14(%ebp),%eax
  80082f:	83 e8 04             	sub    $0x4,%eax
  800832:	8b 30                	mov    (%eax),%esi
  800834:	85 f6                	test   %esi,%esi
  800836:	75 05                	jne    80083d <vprintfmt+0x1a6>
				p = "(null)";
  800838:	be 31 31 80 00       	mov    $0x803131,%esi
			if (width > 0 && padc != '-')
  80083d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800841:	7e 6d                	jle    8008b0 <vprintfmt+0x219>
  800843:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800847:	74 67                	je     8008b0 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800849:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80084c:	83 ec 08             	sub    $0x8,%esp
  80084f:	50                   	push   %eax
  800850:	56                   	push   %esi
  800851:	e8 1e 03 00 00       	call   800b74 <strnlen>
  800856:	83 c4 10             	add    $0x10,%esp
  800859:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80085c:	eb 16                	jmp    800874 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80085e:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800862:	83 ec 08             	sub    $0x8,%esp
  800865:	ff 75 0c             	pushl  0xc(%ebp)
  800868:	50                   	push   %eax
  800869:	8b 45 08             	mov    0x8(%ebp),%eax
  80086c:	ff d0                	call   *%eax
  80086e:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800871:	ff 4d e4             	decl   -0x1c(%ebp)
  800874:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800878:	7f e4                	jg     80085e <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80087a:	eb 34                	jmp    8008b0 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80087c:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800880:	74 1c                	je     80089e <vprintfmt+0x207>
  800882:	83 fb 1f             	cmp    $0x1f,%ebx
  800885:	7e 05                	jle    80088c <vprintfmt+0x1f5>
  800887:	83 fb 7e             	cmp    $0x7e,%ebx
  80088a:	7e 12                	jle    80089e <vprintfmt+0x207>
					putch('?', putdat);
  80088c:	83 ec 08             	sub    $0x8,%esp
  80088f:	ff 75 0c             	pushl  0xc(%ebp)
  800892:	6a 3f                	push   $0x3f
  800894:	8b 45 08             	mov    0x8(%ebp),%eax
  800897:	ff d0                	call   *%eax
  800899:	83 c4 10             	add    $0x10,%esp
  80089c:	eb 0f                	jmp    8008ad <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80089e:	83 ec 08             	sub    $0x8,%esp
  8008a1:	ff 75 0c             	pushl  0xc(%ebp)
  8008a4:	53                   	push   %ebx
  8008a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a8:	ff d0                	call   *%eax
  8008aa:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8008ad:	ff 4d e4             	decl   -0x1c(%ebp)
  8008b0:	89 f0                	mov    %esi,%eax
  8008b2:	8d 70 01             	lea    0x1(%eax),%esi
  8008b5:	8a 00                	mov    (%eax),%al
  8008b7:	0f be d8             	movsbl %al,%ebx
  8008ba:	85 db                	test   %ebx,%ebx
  8008bc:	74 24                	je     8008e2 <vprintfmt+0x24b>
  8008be:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8008c2:	78 b8                	js     80087c <vprintfmt+0x1e5>
  8008c4:	ff 4d e0             	decl   -0x20(%ebp)
  8008c7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8008cb:	79 af                	jns    80087c <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008cd:	eb 13                	jmp    8008e2 <vprintfmt+0x24b>
				putch(' ', putdat);
  8008cf:	83 ec 08             	sub    $0x8,%esp
  8008d2:	ff 75 0c             	pushl  0xc(%ebp)
  8008d5:	6a 20                	push   $0x20
  8008d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008da:	ff d0                	call   *%eax
  8008dc:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008df:	ff 4d e4             	decl   -0x1c(%ebp)
  8008e2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008e6:	7f e7                	jg     8008cf <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8008e8:	e9 78 01 00 00       	jmp    800a65 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8008ed:	83 ec 08             	sub    $0x8,%esp
  8008f0:	ff 75 e8             	pushl  -0x18(%ebp)
  8008f3:	8d 45 14             	lea    0x14(%ebp),%eax
  8008f6:	50                   	push   %eax
  8008f7:	e8 3c fd ff ff       	call   800638 <getint>
  8008fc:	83 c4 10             	add    $0x10,%esp
  8008ff:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800902:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800905:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800908:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80090b:	85 d2                	test   %edx,%edx
  80090d:	79 23                	jns    800932 <vprintfmt+0x29b>
				putch('-', putdat);
  80090f:	83 ec 08             	sub    $0x8,%esp
  800912:	ff 75 0c             	pushl  0xc(%ebp)
  800915:	6a 2d                	push   $0x2d
  800917:	8b 45 08             	mov    0x8(%ebp),%eax
  80091a:	ff d0                	call   *%eax
  80091c:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80091f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800922:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800925:	f7 d8                	neg    %eax
  800927:	83 d2 00             	adc    $0x0,%edx
  80092a:	f7 da                	neg    %edx
  80092c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80092f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800932:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800939:	e9 bc 00 00 00       	jmp    8009fa <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80093e:	83 ec 08             	sub    $0x8,%esp
  800941:	ff 75 e8             	pushl  -0x18(%ebp)
  800944:	8d 45 14             	lea    0x14(%ebp),%eax
  800947:	50                   	push   %eax
  800948:	e8 84 fc ff ff       	call   8005d1 <getuint>
  80094d:	83 c4 10             	add    $0x10,%esp
  800950:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800953:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800956:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80095d:	e9 98 00 00 00       	jmp    8009fa <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800962:	83 ec 08             	sub    $0x8,%esp
  800965:	ff 75 0c             	pushl  0xc(%ebp)
  800968:	6a 58                	push   $0x58
  80096a:	8b 45 08             	mov    0x8(%ebp),%eax
  80096d:	ff d0                	call   *%eax
  80096f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800972:	83 ec 08             	sub    $0x8,%esp
  800975:	ff 75 0c             	pushl  0xc(%ebp)
  800978:	6a 58                	push   $0x58
  80097a:	8b 45 08             	mov    0x8(%ebp),%eax
  80097d:	ff d0                	call   *%eax
  80097f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800982:	83 ec 08             	sub    $0x8,%esp
  800985:	ff 75 0c             	pushl  0xc(%ebp)
  800988:	6a 58                	push   $0x58
  80098a:	8b 45 08             	mov    0x8(%ebp),%eax
  80098d:	ff d0                	call   *%eax
  80098f:	83 c4 10             	add    $0x10,%esp
			break;
  800992:	e9 ce 00 00 00       	jmp    800a65 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800997:	83 ec 08             	sub    $0x8,%esp
  80099a:	ff 75 0c             	pushl  0xc(%ebp)
  80099d:	6a 30                	push   $0x30
  80099f:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a2:	ff d0                	call   *%eax
  8009a4:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8009a7:	83 ec 08             	sub    $0x8,%esp
  8009aa:	ff 75 0c             	pushl  0xc(%ebp)
  8009ad:	6a 78                	push   $0x78
  8009af:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b2:	ff d0                	call   *%eax
  8009b4:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8009b7:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ba:	83 c0 04             	add    $0x4,%eax
  8009bd:	89 45 14             	mov    %eax,0x14(%ebp)
  8009c0:	8b 45 14             	mov    0x14(%ebp),%eax
  8009c3:	83 e8 04             	sub    $0x4,%eax
  8009c6:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8009c8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009cb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8009d2:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8009d9:	eb 1f                	jmp    8009fa <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8009db:	83 ec 08             	sub    $0x8,%esp
  8009de:	ff 75 e8             	pushl  -0x18(%ebp)
  8009e1:	8d 45 14             	lea    0x14(%ebp),%eax
  8009e4:	50                   	push   %eax
  8009e5:	e8 e7 fb ff ff       	call   8005d1 <getuint>
  8009ea:	83 c4 10             	add    $0x10,%esp
  8009ed:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009f0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8009f3:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009fa:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a01:	83 ec 04             	sub    $0x4,%esp
  800a04:	52                   	push   %edx
  800a05:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a08:	50                   	push   %eax
  800a09:	ff 75 f4             	pushl  -0xc(%ebp)
  800a0c:	ff 75 f0             	pushl  -0x10(%ebp)
  800a0f:	ff 75 0c             	pushl  0xc(%ebp)
  800a12:	ff 75 08             	pushl  0x8(%ebp)
  800a15:	e8 00 fb ff ff       	call   80051a <printnum>
  800a1a:	83 c4 20             	add    $0x20,%esp
			break;
  800a1d:	eb 46                	jmp    800a65 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800a1f:	83 ec 08             	sub    $0x8,%esp
  800a22:	ff 75 0c             	pushl  0xc(%ebp)
  800a25:	53                   	push   %ebx
  800a26:	8b 45 08             	mov    0x8(%ebp),%eax
  800a29:	ff d0                	call   *%eax
  800a2b:	83 c4 10             	add    $0x10,%esp
			break;
  800a2e:	eb 35                	jmp    800a65 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800a30:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800a37:	eb 2c                	jmp    800a65 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a39:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800a40:	eb 23                	jmp    800a65 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a42:	83 ec 08             	sub    $0x8,%esp
  800a45:	ff 75 0c             	pushl  0xc(%ebp)
  800a48:	6a 25                	push   $0x25
  800a4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a4d:	ff d0                	call   *%eax
  800a4f:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a52:	ff 4d 10             	decl   0x10(%ebp)
  800a55:	eb 03                	jmp    800a5a <vprintfmt+0x3c3>
  800a57:	ff 4d 10             	decl   0x10(%ebp)
  800a5a:	8b 45 10             	mov    0x10(%ebp),%eax
  800a5d:	48                   	dec    %eax
  800a5e:	8a 00                	mov    (%eax),%al
  800a60:	3c 25                	cmp    $0x25,%al
  800a62:	75 f3                	jne    800a57 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a64:	90                   	nop
		}
	}
  800a65:	e9 35 fc ff ff       	jmp    80069f <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a6a:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a6b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a6e:	5b                   	pop    %ebx
  800a6f:	5e                   	pop    %esi
  800a70:	5d                   	pop    %ebp
  800a71:	c3                   	ret    

00800a72 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a72:	55                   	push   %ebp
  800a73:	89 e5                	mov    %esp,%ebp
  800a75:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a78:	8d 45 10             	lea    0x10(%ebp),%eax
  800a7b:	83 c0 04             	add    $0x4,%eax
  800a7e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a81:	8b 45 10             	mov    0x10(%ebp),%eax
  800a84:	ff 75 f4             	pushl  -0xc(%ebp)
  800a87:	50                   	push   %eax
  800a88:	ff 75 0c             	pushl  0xc(%ebp)
  800a8b:	ff 75 08             	pushl  0x8(%ebp)
  800a8e:	e8 04 fc ff ff       	call   800697 <vprintfmt>
  800a93:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a96:	90                   	nop
  800a97:	c9                   	leave  
  800a98:	c3                   	ret    

00800a99 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a99:	55                   	push   %ebp
  800a9a:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a9f:	8b 40 08             	mov    0x8(%eax),%eax
  800aa2:	8d 50 01             	lea    0x1(%eax),%edx
  800aa5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa8:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800aab:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aae:	8b 10                	mov    (%eax),%edx
  800ab0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ab3:	8b 40 04             	mov    0x4(%eax),%eax
  800ab6:	39 c2                	cmp    %eax,%edx
  800ab8:	73 12                	jae    800acc <sprintputch+0x33>
		*b->buf++ = ch;
  800aba:	8b 45 0c             	mov    0xc(%ebp),%eax
  800abd:	8b 00                	mov    (%eax),%eax
  800abf:	8d 48 01             	lea    0x1(%eax),%ecx
  800ac2:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ac5:	89 0a                	mov    %ecx,(%edx)
  800ac7:	8b 55 08             	mov    0x8(%ebp),%edx
  800aca:	88 10                	mov    %dl,(%eax)
}
  800acc:	90                   	nop
  800acd:	5d                   	pop    %ebp
  800ace:	c3                   	ret    

00800acf <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800acf:	55                   	push   %ebp
  800ad0:	89 e5                	mov    %esp,%ebp
  800ad2:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800ad5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad8:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800adb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ade:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ae1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae4:	01 d0                	add    %edx,%eax
  800ae6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ae9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800af0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800af4:	74 06                	je     800afc <vsnprintf+0x2d>
  800af6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800afa:	7f 07                	jg     800b03 <vsnprintf+0x34>
		return -E_INVAL;
  800afc:	b8 03 00 00 00       	mov    $0x3,%eax
  800b01:	eb 20                	jmp    800b23 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800b03:	ff 75 14             	pushl  0x14(%ebp)
  800b06:	ff 75 10             	pushl  0x10(%ebp)
  800b09:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800b0c:	50                   	push   %eax
  800b0d:	68 99 0a 80 00       	push   $0x800a99
  800b12:	e8 80 fb ff ff       	call   800697 <vprintfmt>
  800b17:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800b1a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b1d:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800b20:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800b23:	c9                   	leave  
  800b24:	c3                   	ret    

00800b25 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800b25:	55                   	push   %ebp
  800b26:	89 e5                	mov    %esp,%ebp
  800b28:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800b2b:	8d 45 10             	lea    0x10(%ebp),%eax
  800b2e:	83 c0 04             	add    $0x4,%eax
  800b31:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800b34:	8b 45 10             	mov    0x10(%ebp),%eax
  800b37:	ff 75 f4             	pushl  -0xc(%ebp)
  800b3a:	50                   	push   %eax
  800b3b:	ff 75 0c             	pushl  0xc(%ebp)
  800b3e:	ff 75 08             	pushl  0x8(%ebp)
  800b41:	e8 89 ff ff ff       	call   800acf <vsnprintf>
  800b46:	83 c4 10             	add    $0x10,%esp
  800b49:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800b4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b4f:	c9                   	leave  
  800b50:	c3                   	ret    

00800b51 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800b51:	55                   	push   %ebp
  800b52:	89 e5                	mov    %esp,%ebp
  800b54:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800b57:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b5e:	eb 06                	jmp    800b66 <strlen+0x15>
		n++;
  800b60:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800b63:	ff 45 08             	incl   0x8(%ebp)
  800b66:	8b 45 08             	mov    0x8(%ebp),%eax
  800b69:	8a 00                	mov    (%eax),%al
  800b6b:	84 c0                	test   %al,%al
  800b6d:	75 f1                	jne    800b60 <strlen+0xf>
		n++;
	return n;
  800b6f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b72:	c9                   	leave  
  800b73:	c3                   	ret    

00800b74 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b74:	55                   	push   %ebp
  800b75:	89 e5                	mov    %esp,%ebp
  800b77:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b7a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b81:	eb 09                	jmp    800b8c <strnlen+0x18>
		n++;
  800b83:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b86:	ff 45 08             	incl   0x8(%ebp)
  800b89:	ff 4d 0c             	decl   0xc(%ebp)
  800b8c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b90:	74 09                	je     800b9b <strnlen+0x27>
  800b92:	8b 45 08             	mov    0x8(%ebp),%eax
  800b95:	8a 00                	mov    (%eax),%al
  800b97:	84 c0                	test   %al,%al
  800b99:	75 e8                	jne    800b83 <strnlen+0xf>
		n++;
	return n;
  800b9b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b9e:	c9                   	leave  
  800b9f:	c3                   	ret    

00800ba0 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ba0:	55                   	push   %ebp
  800ba1:	89 e5                	mov    %esp,%ebp
  800ba3:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ba6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800bac:	90                   	nop
  800bad:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb0:	8d 50 01             	lea    0x1(%eax),%edx
  800bb3:	89 55 08             	mov    %edx,0x8(%ebp)
  800bb6:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bb9:	8d 4a 01             	lea    0x1(%edx),%ecx
  800bbc:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800bbf:	8a 12                	mov    (%edx),%dl
  800bc1:	88 10                	mov    %dl,(%eax)
  800bc3:	8a 00                	mov    (%eax),%al
  800bc5:	84 c0                	test   %al,%al
  800bc7:	75 e4                	jne    800bad <strcpy+0xd>
		/* do nothing */;
	return ret;
  800bc9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800bcc:	c9                   	leave  
  800bcd:	c3                   	ret    

00800bce <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800bce:	55                   	push   %ebp
  800bcf:	89 e5                	mov    %esp,%ebp
  800bd1:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800bd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800bda:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800be1:	eb 1f                	jmp    800c02 <strncpy+0x34>
		*dst++ = *src;
  800be3:	8b 45 08             	mov    0x8(%ebp),%eax
  800be6:	8d 50 01             	lea    0x1(%eax),%edx
  800be9:	89 55 08             	mov    %edx,0x8(%ebp)
  800bec:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bef:	8a 12                	mov    (%edx),%dl
  800bf1:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800bf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf6:	8a 00                	mov    (%eax),%al
  800bf8:	84 c0                	test   %al,%al
  800bfa:	74 03                	je     800bff <strncpy+0x31>
			src++;
  800bfc:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800bff:	ff 45 fc             	incl   -0x4(%ebp)
  800c02:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c05:	3b 45 10             	cmp    0x10(%ebp),%eax
  800c08:	72 d9                	jb     800be3 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800c0a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800c0d:	c9                   	leave  
  800c0e:	c3                   	ret    

00800c0f <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800c0f:	55                   	push   %ebp
  800c10:	89 e5                	mov    %esp,%ebp
  800c12:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800c15:	8b 45 08             	mov    0x8(%ebp),%eax
  800c18:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800c1b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c1f:	74 30                	je     800c51 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800c21:	eb 16                	jmp    800c39 <strlcpy+0x2a>
			*dst++ = *src++;
  800c23:	8b 45 08             	mov    0x8(%ebp),%eax
  800c26:	8d 50 01             	lea    0x1(%eax),%edx
  800c29:	89 55 08             	mov    %edx,0x8(%ebp)
  800c2c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c2f:	8d 4a 01             	lea    0x1(%edx),%ecx
  800c32:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800c35:	8a 12                	mov    (%edx),%dl
  800c37:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800c39:	ff 4d 10             	decl   0x10(%ebp)
  800c3c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c40:	74 09                	je     800c4b <strlcpy+0x3c>
  800c42:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c45:	8a 00                	mov    (%eax),%al
  800c47:	84 c0                	test   %al,%al
  800c49:	75 d8                	jne    800c23 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800c4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4e:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800c51:	8b 55 08             	mov    0x8(%ebp),%edx
  800c54:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c57:	29 c2                	sub    %eax,%edx
  800c59:	89 d0                	mov    %edx,%eax
}
  800c5b:	c9                   	leave  
  800c5c:	c3                   	ret    

00800c5d <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800c5d:	55                   	push   %ebp
  800c5e:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800c60:	eb 06                	jmp    800c68 <strcmp+0xb>
		p++, q++;
  800c62:	ff 45 08             	incl   0x8(%ebp)
  800c65:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800c68:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6b:	8a 00                	mov    (%eax),%al
  800c6d:	84 c0                	test   %al,%al
  800c6f:	74 0e                	je     800c7f <strcmp+0x22>
  800c71:	8b 45 08             	mov    0x8(%ebp),%eax
  800c74:	8a 10                	mov    (%eax),%dl
  800c76:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c79:	8a 00                	mov    (%eax),%al
  800c7b:	38 c2                	cmp    %al,%dl
  800c7d:	74 e3                	je     800c62 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c82:	8a 00                	mov    (%eax),%al
  800c84:	0f b6 d0             	movzbl %al,%edx
  800c87:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8a:	8a 00                	mov    (%eax),%al
  800c8c:	0f b6 c0             	movzbl %al,%eax
  800c8f:	29 c2                	sub    %eax,%edx
  800c91:	89 d0                	mov    %edx,%eax
}
  800c93:	5d                   	pop    %ebp
  800c94:	c3                   	ret    

00800c95 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c95:	55                   	push   %ebp
  800c96:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c98:	eb 09                	jmp    800ca3 <strncmp+0xe>
		n--, p++, q++;
  800c9a:	ff 4d 10             	decl   0x10(%ebp)
  800c9d:	ff 45 08             	incl   0x8(%ebp)
  800ca0:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ca3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ca7:	74 17                	je     800cc0 <strncmp+0x2b>
  800ca9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cac:	8a 00                	mov    (%eax),%al
  800cae:	84 c0                	test   %al,%al
  800cb0:	74 0e                	je     800cc0 <strncmp+0x2b>
  800cb2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb5:	8a 10                	mov    (%eax),%dl
  800cb7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cba:	8a 00                	mov    (%eax),%al
  800cbc:	38 c2                	cmp    %al,%dl
  800cbe:	74 da                	je     800c9a <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800cc0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cc4:	75 07                	jne    800ccd <strncmp+0x38>
		return 0;
  800cc6:	b8 00 00 00 00       	mov    $0x0,%eax
  800ccb:	eb 14                	jmp    800ce1 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ccd:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd0:	8a 00                	mov    (%eax),%al
  800cd2:	0f b6 d0             	movzbl %al,%edx
  800cd5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd8:	8a 00                	mov    (%eax),%al
  800cda:	0f b6 c0             	movzbl %al,%eax
  800cdd:	29 c2                	sub    %eax,%edx
  800cdf:	89 d0                	mov    %edx,%eax
}
  800ce1:	5d                   	pop    %ebp
  800ce2:	c3                   	ret    

00800ce3 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ce3:	55                   	push   %ebp
  800ce4:	89 e5                	mov    %esp,%ebp
  800ce6:	83 ec 04             	sub    $0x4,%esp
  800ce9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cec:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800cef:	eb 12                	jmp    800d03 <strchr+0x20>
		if (*s == c)
  800cf1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf4:	8a 00                	mov    (%eax),%al
  800cf6:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cf9:	75 05                	jne    800d00 <strchr+0x1d>
			return (char *) s;
  800cfb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfe:	eb 11                	jmp    800d11 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800d00:	ff 45 08             	incl   0x8(%ebp)
  800d03:	8b 45 08             	mov    0x8(%ebp),%eax
  800d06:	8a 00                	mov    (%eax),%al
  800d08:	84 c0                	test   %al,%al
  800d0a:	75 e5                	jne    800cf1 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800d0c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800d11:	c9                   	leave  
  800d12:	c3                   	ret    

00800d13 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800d13:	55                   	push   %ebp
  800d14:	89 e5                	mov    %esp,%ebp
  800d16:	83 ec 04             	sub    $0x4,%esp
  800d19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800d1f:	eb 0d                	jmp    800d2e <strfind+0x1b>
		if (*s == c)
  800d21:	8b 45 08             	mov    0x8(%ebp),%eax
  800d24:	8a 00                	mov    (%eax),%al
  800d26:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800d29:	74 0e                	je     800d39 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800d2b:	ff 45 08             	incl   0x8(%ebp)
  800d2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d31:	8a 00                	mov    (%eax),%al
  800d33:	84 c0                	test   %al,%al
  800d35:	75 ea                	jne    800d21 <strfind+0xe>
  800d37:	eb 01                	jmp    800d3a <strfind+0x27>
		if (*s == c)
			break;
  800d39:	90                   	nop
	return (char *) s;
  800d3a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d3d:	c9                   	leave  
  800d3e:	c3                   	ret    

00800d3f <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800d3f:	55                   	push   %ebp
  800d40:	89 e5                	mov    %esp,%ebp
  800d42:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800d45:	8b 45 08             	mov    0x8(%ebp),%eax
  800d48:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800d4b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d4f:	76 63                	jbe    800db4 <memset+0x75>
		uint64 data_block = c;
  800d51:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d54:	99                   	cltd   
  800d55:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d58:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800d5b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d5e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d61:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800d65:	c1 e0 08             	shl    $0x8,%eax
  800d68:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d6b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d71:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d74:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d78:	c1 e0 10             	shl    $0x10,%eax
  800d7b:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d7e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d84:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d87:	89 c2                	mov    %eax,%edx
  800d89:	b8 00 00 00 00       	mov    $0x0,%eax
  800d8e:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d91:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d94:	eb 18                	jmp    800dae <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d96:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d99:	8d 41 08             	lea    0x8(%ecx),%eax
  800d9c:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d9f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800da2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800da5:	89 01                	mov    %eax,(%ecx)
  800da7:	89 51 04             	mov    %edx,0x4(%ecx)
  800daa:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800dae:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800db2:	77 e2                	ja     800d96 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800db4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800db8:	74 23                	je     800ddd <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800dba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dbd:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800dc0:	eb 0e                	jmp    800dd0 <memset+0x91>
			*p8++ = (uint8)c;
  800dc2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dc5:	8d 50 01             	lea    0x1(%eax),%edx
  800dc8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800dcb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dce:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800dd0:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd3:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dd6:	89 55 10             	mov    %edx,0x10(%ebp)
  800dd9:	85 c0                	test   %eax,%eax
  800ddb:	75 e5                	jne    800dc2 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800ddd:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800de0:	c9                   	leave  
  800de1:	c3                   	ret    

00800de2 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800de2:	55                   	push   %ebp
  800de3:	89 e5                	mov    %esp,%ebp
  800de5:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800de8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800deb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800dee:	8b 45 08             	mov    0x8(%ebp),%eax
  800df1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800df4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800df8:	76 24                	jbe    800e1e <memcpy+0x3c>
		while(n >= 8){
  800dfa:	eb 1c                	jmp    800e18 <memcpy+0x36>
			*d64 = *s64;
  800dfc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dff:	8b 50 04             	mov    0x4(%eax),%edx
  800e02:	8b 00                	mov    (%eax),%eax
  800e04:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800e07:	89 01                	mov    %eax,(%ecx)
  800e09:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800e0c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800e10:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800e14:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800e18:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800e1c:	77 de                	ja     800dfc <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800e1e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e22:	74 31                	je     800e55 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800e24:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e27:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800e2a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e2d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800e30:	eb 16                	jmp    800e48 <memcpy+0x66>
			*d8++ = *s8++;
  800e32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e35:	8d 50 01             	lea    0x1(%eax),%edx
  800e38:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800e3b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e3e:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e41:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800e44:	8a 12                	mov    (%edx),%dl
  800e46:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800e48:	8b 45 10             	mov    0x10(%ebp),%eax
  800e4b:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e4e:	89 55 10             	mov    %edx,0x10(%ebp)
  800e51:	85 c0                	test   %eax,%eax
  800e53:	75 dd                	jne    800e32 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800e55:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e58:	c9                   	leave  
  800e59:	c3                   	ret    

00800e5a <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800e5a:	55                   	push   %ebp
  800e5b:	89 e5                	mov    %esp,%ebp
  800e5d:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800e60:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e63:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800e66:	8b 45 08             	mov    0x8(%ebp),%eax
  800e69:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800e6c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e6f:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e72:	73 50                	jae    800ec4 <memmove+0x6a>
  800e74:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e77:	8b 45 10             	mov    0x10(%ebp),%eax
  800e7a:	01 d0                	add    %edx,%eax
  800e7c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e7f:	76 43                	jbe    800ec4 <memmove+0x6a>
		s += n;
  800e81:	8b 45 10             	mov    0x10(%ebp),%eax
  800e84:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e87:	8b 45 10             	mov    0x10(%ebp),%eax
  800e8a:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e8d:	eb 10                	jmp    800e9f <memmove+0x45>
			*--d = *--s;
  800e8f:	ff 4d f8             	decl   -0x8(%ebp)
  800e92:	ff 4d fc             	decl   -0x4(%ebp)
  800e95:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e98:	8a 10                	mov    (%eax),%dl
  800e9a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e9d:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e9f:	8b 45 10             	mov    0x10(%ebp),%eax
  800ea2:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ea5:	89 55 10             	mov    %edx,0x10(%ebp)
  800ea8:	85 c0                	test   %eax,%eax
  800eaa:	75 e3                	jne    800e8f <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800eac:	eb 23                	jmp    800ed1 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800eae:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800eb1:	8d 50 01             	lea    0x1(%eax),%edx
  800eb4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800eb7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800eba:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ebd:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800ec0:	8a 12                	mov    (%edx),%dl
  800ec2:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800ec4:	8b 45 10             	mov    0x10(%ebp),%eax
  800ec7:	8d 50 ff             	lea    -0x1(%eax),%edx
  800eca:	89 55 10             	mov    %edx,0x10(%ebp)
  800ecd:	85 c0                	test   %eax,%eax
  800ecf:	75 dd                	jne    800eae <memmove+0x54>
			*d++ = *s++;

	return dst;
  800ed1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ed4:	c9                   	leave  
  800ed5:	c3                   	ret    

00800ed6 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800ed6:	55                   	push   %ebp
  800ed7:	89 e5                	mov    %esp,%ebp
  800ed9:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800edc:	8b 45 08             	mov    0x8(%ebp),%eax
  800edf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800ee2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee5:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800ee8:	eb 2a                	jmp    800f14 <memcmp+0x3e>
		if (*s1 != *s2)
  800eea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800eed:	8a 10                	mov    (%eax),%dl
  800eef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ef2:	8a 00                	mov    (%eax),%al
  800ef4:	38 c2                	cmp    %al,%dl
  800ef6:	74 16                	je     800f0e <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800ef8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800efb:	8a 00                	mov    (%eax),%al
  800efd:	0f b6 d0             	movzbl %al,%edx
  800f00:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f03:	8a 00                	mov    (%eax),%al
  800f05:	0f b6 c0             	movzbl %al,%eax
  800f08:	29 c2                	sub    %eax,%edx
  800f0a:	89 d0                	mov    %edx,%eax
  800f0c:	eb 18                	jmp    800f26 <memcmp+0x50>
		s1++, s2++;
  800f0e:	ff 45 fc             	incl   -0x4(%ebp)
  800f11:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800f14:	8b 45 10             	mov    0x10(%ebp),%eax
  800f17:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f1a:	89 55 10             	mov    %edx,0x10(%ebp)
  800f1d:	85 c0                	test   %eax,%eax
  800f1f:	75 c9                	jne    800eea <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800f21:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f26:	c9                   	leave  
  800f27:	c3                   	ret    

00800f28 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800f28:	55                   	push   %ebp
  800f29:	89 e5                	mov    %esp,%ebp
  800f2b:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800f2e:	8b 55 08             	mov    0x8(%ebp),%edx
  800f31:	8b 45 10             	mov    0x10(%ebp),%eax
  800f34:	01 d0                	add    %edx,%eax
  800f36:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800f39:	eb 15                	jmp    800f50 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800f3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3e:	8a 00                	mov    (%eax),%al
  800f40:	0f b6 d0             	movzbl %al,%edx
  800f43:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f46:	0f b6 c0             	movzbl %al,%eax
  800f49:	39 c2                	cmp    %eax,%edx
  800f4b:	74 0d                	je     800f5a <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800f4d:	ff 45 08             	incl   0x8(%ebp)
  800f50:	8b 45 08             	mov    0x8(%ebp),%eax
  800f53:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800f56:	72 e3                	jb     800f3b <memfind+0x13>
  800f58:	eb 01                	jmp    800f5b <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800f5a:	90                   	nop
	return (void *) s;
  800f5b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f5e:	c9                   	leave  
  800f5f:	c3                   	ret    

00800f60 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800f60:	55                   	push   %ebp
  800f61:	89 e5                	mov    %esp,%ebp
  800f63:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800f66:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800f6d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f74:	eb 03                	jmp    800f79 <strtol+0x19>
		s++;
  800f76:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f79:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7c:	8a 00                	mov    (%eax),%al
  800f7e:	3c 20                	cmp    $0x20,%al
  800f80:	74 f4                	je     800f76 <strtol+0x16>
  800f82:	8b 45 08             	mov    0x8(%ebp),%eax
  800f85:	8a 00                	mov    (%eax),%al
  800f87:	3c 09                	cmp    $0x9,%al
  800f89:	74 eb                	je     800f76 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8e:	8a 00                	mov    (%eax),%al
  800f90:	3c 2b                	cmp    $0x2b,%al
  800f92:	75 05                	jne    800f99 <strtol+0x39>
		s++;
  800f94:	ff 45 08             	incl   0x8(%ebp)
  800f97:	eb 13                	jmp    800fac <strtol+0x4c>
	else if (*s == '-')
  800f99:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9c:	8a 00                	mov    (%eax),%al
  800f9e:	3c 2d                	cmp    $0x2d,%al
  800fa0:	75 0a                	jne    800fac <strtol+0x4c>
		s++, neg = 1;
  800fa2:	ff 45 08             	incl   0x8(%ebp)
  800fa5:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800fac:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fb0:	74 06                	je     800fb8 <strtol+0x58>
  800fb2:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800fb6:	75 20                	jne    800fd8 <strtol+0x78>
  800fb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbb:	8a 00                	mov    (%eax),%al
  800fbd:	3c 30                	cmp    $0x30,%al
  800fbf:	75 17                	jne    800fd8 <strtol+0x78>
  800fc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc4:	40                   	inc    %eax
  800fc5:	8a 00                	mov    (%eax),%al
  800fc7:	3c 78                	cmp    $0x78,%al
  800fc9:	75 0d                	jne    800fd8 <strtol+0x78>
		s += 2, base = 16;
  800fcb:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800fcf:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800fd6:	eb 28                	jmp    801000 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800fd8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fdc:	75 15                	jne    800ff3 <strtol+0x93>
  800fde:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe1:	8a 00                	mov    (%eax),%al
  800fe3:	3c 30                	cmp    $0x30,%al
  800fe5:	75 0c                	jne    800ff3 <strtol+0x93>
		s++, base = 8;
  800fe7:	ff 45 08             	incl   0x8(%ebp)
  800fea:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800ff1:	eb 0d                	jmp    801000 <strtol+0xa0>
	else if (base == 0)
  800ff3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ff7:	75 07                	jne    801000 <strtol+0xa0>
		base = 10;
  800ff9:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801000:	8b 45 08             	mov    0x8(%ebp),%eax
  801003:	8a 00                	mov    (%eax),%al
  801005:	3c 2f                	cmp    $0x2f,%al
  801007:	7e 19                	jle    801022 <strtol+0xc2>
  801009:	8b 45 08             	mov    0x8(%ebp),%eax
  80100c:	8a 00                	mov    (%eax),%al
  80100e:	3c 39                	cmp    $0x39,%al
  801010:	7f 10                	jg     801022 <strtol+0xc2>
			dig = *s - '0';
  801012:	8b 45 08             	mov    0x8(%ebp),%eax
  801015:	8a 00                	mov    (%eax),%al
  801017:	0f be c0             	movsbl %al,%eax
  80101a:	83 e8 30             	sub    $0x30,%eax
  80101d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801020:	eb 42                	jmp    801064 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801022:	8b 45 08             	mov    0x8(%ebp),%eax
  801025:	8a 00                	mov    (%eax),%al
  801027:	3c 60                	cmp    $0x60,%al
  801029:	7e 19                	jle    801044 <strtol+0xe4>
  80102b:	8b 45 08             	mov    0x8(%ebp),%eax
  80102e:	8a 00                	mov    (%eax),%al
  801030:	3c 7a                	cmp    $0x7a,%al
  801032:	7f 10                	jg     801044 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801034:	8b 45 08             	mov    0x8(%ebp),%eax
  801037:	8a 00                	mov    (%eax),%al
  801039:	0f be c0             	movsbl %al,%eax
  80103c:	83 e8 57             	sub    $0x57,%eax
  80103f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801042:	eb 20                	jmp    801064 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801044:	8b 45 08             	mov    0x8(%ebp),%eax
  801047:	8a 00                	mov    (%eax),%al
  801049:	3c 40                	cmp    $0x40,%al
  80104b:	7e 39                	jle    801086 <strtol+0x126>
  80104d:	8b 45 08             	mov    0x8(%ebp),%eax
  801050:	8a 00                	mov    (%eax),%al
  801052:	3c 5a                	cmp    $0x5a,%al
  801054:	7f 30                	jg     801086 <strtol+0x126>
			dig = *s - 'A' + 10;
  801056:	8b 45 08             	mov    0x8(%ebp),%eax
  801059:	8a 00                	mov    (%eax),%al
  80105b:	0f be c0             	movsbl %al,%eax
  80105e:	83 e8 37             	sub    $0x37,%eax
  801061:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801064:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801067:	3b 45 10             	cmp    0x10(%ebp),%eax
  80106a:	7d 19                	jge    801085 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80106c:	ff 45 08             	incl   0x8(%ebp)
  80106f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801072:	0f af 45 10          	imul   0x10(%ebp),%eax
  801076:	89 c2                	mov    %eax,%edx
  801078:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80107b:	01 d0                	add    %edx,%eax
  80107d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801080:	e9 7b ff ff ff       	jmp    801000 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801085:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801086:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80108a:	74 08                	je     801094 <strtol+0x134>
		*endptr = (char *) s;
  80108c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80108f:	8b 55 08             	mov    0x8(%ebp),%edx
  801092:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801094:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801098:	74 07                	je     8010a1 <strtol+0x141>
  80109a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80109d:	f7 d8                	neg    %eax
  80109f:	eb 03                	jmp    8010a4 <strtol+0x144>
  8010a1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8010a4:	c9                   	leave  
  8010a5:	c3                   	ret    

008010a6 <ltostr>:

void
ltostr(long value, char *str)
{
  8010a6:	55                   	push   %ebp
  8010a7:	89 e5                	mov    %esp,%ebp
  8010a9:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8010ac:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8010b3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8010ba:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010be:	79 13                	jns    8010d3 <ltostr+0x2d>
	{
		neg = 1;
  8010c0:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8010c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ca:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8010cd:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8010d0:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8010d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d6:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8010db:	99                   	cltd   
  8010dc:	f7 f9                	idiv   %ecx
  8010de:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8010e1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010e4:	8d 50 01             	lea    0x1(%eax),%edx
  8010e7:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010ea:	89 c2                	mov    %eax,%edx
  8010ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ef:	01 d0                	add    %edx,%eax
  8010f1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8010f4:	83 c2 30             	add    $0x30,%edx
  8010f7:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8010f9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8010fc:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801101:	f7 e9                	imul   %ecx
  801103:	c1 fa 02             	sar    $0x2,%edx
  801106:	89 c8                	mov    %ecx,%eax
  801108:	c1 f8 1f             	sar    $0x1f,%eax
  80110b:	29 c2                	sub    %eax,%edx
  80110d:	89 d0                	mov    %edx,%eax
  80110f:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801112:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801116:	75 bb                	jne    8010d3 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801118:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80111f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801122:	48                   	dec    %eax
  801123:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801126:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80112a:	74 3d                	je     801169 <ltostr+0xc3>
		start = 1 ;
  80112c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801133:	eb 34                	jmp    801169 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801135:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801138:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113b:	01 d0                	add    %edx,%eax
  80113d:	8a 00                	mov    (%eax),%al
  80113f:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801142:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801145:	8b 45 0c             	mov    0xc(%ebp),%eax
  801148:	01 c2                	add    %eax,%edx
  80114a:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80114d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801150:	01 c8                	add    %ecx,%eax
  801152:	8a 00                	mov    (%eax),%al
  801154:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801156:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801159:	8b 45 0c             	mov    0xc(%ebp),%eax
  80115c:	01 c2                	add    %eax,%edx
  80115e:	8a 45 eb             	mov    -0x15(%ebp),%al
  801161:	88 02                	mov    %al,(%edx)
		start++ ;
  801163:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801166:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801169:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80116c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80116f:	7c c4                	jl     801135 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801171:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801174:	8b 45 0c             	mov    0xc(%ebp),%eax
  801177:	01 d0                	add    %edx,%eax
  801179:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80117c:	90                   	nop
  80117d:	c9                   	leave  
  80117e:	c3                   	ret    

0080117f <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80117f:	55                   	push   %ebp
  801180:	89 e5                	mov    %esp,%ebp
  801182:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801185:	ff 75 08             	pushl  0x8(%ebp)
  801188:	e8 c4 f9 ff ff       	call   800b51 <strlen>
  80118d:	83 c4 04             	add    $0x4,%esp
  801190:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801193:	ff 75 0c             	pushl  0xc(%ebp)
  801196:	e8 b6 f9 ff ff       	call   800b51 <strlen>
  80119b:	83 c4 04             	add    $0x4,%esp
  80119e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8011a1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8011a8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8011af:	eb 17                	jmp    8011c8 <strcconcat+0x49>
		final[s] = str1[s] ;
  8011b1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b7:	01 c2                	add    %eax,%edx
  8011b9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8011bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bf:	01 c8                	add    %ecx,%eax
  8011c1:	8a 00                	mov    (%eax),%al
  8011c3:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8011c5:	ff 45 fc             	incl   -0x4(%ebp)
  8011c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011cb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8011ce:	7c e1                	jl     8011b1 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8011d0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8011d7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8011de:	eb 1f                	jmp    8011ff <strcconcat+0x80>
		final[s++] = str2[i] ;
  8011e0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011e3:	8d 50 01             	lea    0x1(%eax),%edx
  8011e6:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8011e9:	89 c2                	mov    %eax,%edx
  8011eb:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ee:	01 c2                	add    %eax,%edx
  8011f0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011f6:	01 c8                	add    %ecx,%eax
  8011f8:	8a 00                	mov    (%eax),%al
  8011fa:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8011fc:	ff 45 f8             	incl   -0x8(%ebp)
  8011ff:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801202:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801205:	7c d9                	jl     8011e0 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801207:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80120a:	8b 45 10             	mov    0x10(%ebp),%eax
  80120d:	01 d0                	add    %edx,%eax
  80120f:	c6 00 00             	movb   $0x0,(%eax)
}
  801212:	90                   	nop
  801213:	c9                   	leave  
  801214:	c3                   	ret    

00801215 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801215:	55                   	push   %ebp
  801216:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801218:	8b 45 14             	mov    0x14(%ebp),%eax
  80121b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801221:	8b 45 14             	mov    0x14(%ebp),%eax
  801224:	8b 00                	mov    (%eax),%eax
  801226:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80122d:	8b 45 10             	mov    0x10(%ebp),%eax
  801230:	01 d0                	add    %edx,%eax
  801232:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801238:	eb 0c                	jmp    801246 <strsplit+0x31>
			*string++ = 0;
  80123a:	8b 45 08             	mov    0x8(%ebp),%eax
  80123d:	8d 50 01             	lea    0x1(%eax),%edx
  801240:	89 55 08             	mov    %edx,0x8(%ebp)
  801243:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801246:	8b 45 08             	mov    0x8(%ebp),%eax
  801249:	8a 00                	mov    (%eax),%al
  80124b:	84 c0                	test   %al,%al
  80124d:	74 18                	je     801267 <strsplit+0x52>
  80124f:	8b 45 08             	mov    0x8(%ebp),%eax
  801252:	8a 00                	mov    (%eax),%al
  801254:	0f be c0             	movsbl %al,%eax
  801257:	50                   	push   %eax
  801258:	ff 75 0c             	pushl  0xc(%ebp)
  80125b:	e8 83 fa ff ff       	call   800ce3 <strchr>
  801260:	83 c4 08             	add    $0x8,%esp
  801263:	85 c0                	test   %eax,%eax
  801265:	75 d3                	jne    80123a <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801267:	8b 45 08             	mov    0x8(%ebp),%eax
  80126a:	8a 00                	mov    (%eax),%al
  80126c:	84 c0                	test   %al,%al
  80126e:	74 5a                	je     8012ca <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801270:	8b 45 14             	mov    0x14(%ebp),%eax
  801273:	8b 00                	mov    (%eax),%eax
  801275:	83 f8 0f             	cmp    $0xf,%eax
  801278:	75 07                	jne    801281 <strsplit+0x6c>
		{
			return 0;
  80127a:	b8 00 00 00 00       	mov    $0x0,%eax
  80127f:	eb 66                	jmp    8012e7 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801281:	8b 45 14             	mov    0x14(%ebp),%eax
  801284:	8b 00                	mov    (%eax),%eax
  801286:	8d 48 01             	lea    0x1(%eax),%ecx
  801289:	8b 55 14             	mov    0x14(%ebp),%edx
  80128c:	89 0a                	mov    %ecx,(%edx)
  80128e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801295:	8b 45 10             	mov    0x10(%ebp),%eax
  801298:	01 c2                	add    %eax,%edx
  80129a:	8b 45 08             	mov    0x8(%ebp),%eax
  80129d:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80129f:	eb 03                	jmp    8012a4 <strsplit+0x8f>
			string++;
  8012a1:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8012a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a7:	8a 00                	mov    (%eax),%al
  8012a9:	84 c0                	test   %al,%al
  8012ab:	74 8b                	je     801238 <strsplit+0x23>
  8012ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b0:	8a 00                	mov    (%eax),%al
  8012b2:	0f be c0             	movsbl %al,%eax
  8012b5:	50                   	push   %eax
  8012b6:	ff 75 0c             	pushl  0xc(%ebp)
  8012b9:	e8 25 fa ff ff       	call   800ce3 <strchr>
  8012be:	83 c4 08             	add    $0x8,%esp
  8012c1:	85 c0                	test   %eax,%eax
  8012c3:	74 dc                	je     8012a1 <strsplit+0x8c>
			string++;
	}
  8012c5:	e9 6e ff ff ff       	jmp    801238 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8012ca:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8012cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8012ce:	8b 00                	mov    (%eax),%eax
  8012d0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8012d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8012da:	01 d0                	add    %edx,%eax
  8012dc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8012e2:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8012e7:	c9                   	leave  
  8012e8:	c3                   	ret    

008012e9 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8012e9:	55                   	push   %ebp
  8012ea:	89 e5                	mov    %esp,%ebp
  8012ec:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8012ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8012f5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012fc:	eb 4a                	jmp    801348 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8012fe:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801301:	8b 45 08             	mov    0x8(%ebp),%eax
  801304:	01 c2                	add    %eax,%edx
  801306:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801309:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130c:	01 c8                	add    %ecx,%eax
  80130e:	8a 00                	mov    (%eax),%al
  801310:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801312:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801315:	8b 45 0c             	mov    0xc(%ebp),%eax
  801318:	01 d0                	add    %edx,%eax
  80131a:	8a 00                	mov    (%eax),%al
  80131c:	3c 40                	cmp    $0x40,%al
  80131e:	7e 25                	jle    801345 <str2lower+0x5c>
  801320:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801323:	8b 45 0c             	mov    0xc(%ebp),%eax
  801326:	01 d0                	add    %edx,%eax
  801328:	8a 00                	mov    (%eax),%al
  80132a:	3c 5a                	cmp    $0x5a,%al
  80132c:	7f 17                	jg     801345 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80132e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801331:	8b 45 08             	mov    0x8(%ebp),%eax
  801334:	01 d0                	add    %edx,%eax
  801336:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801339:	8b 55 08             	mov    0x8(%ebp),%edx
  80133c:	01 ca                	add    %ecx,%edx
  80133e:	8a 12                	mov    (%edx),%dl
  801340:	83 c2 20             	add    $0x20,%edx
  801343:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801345:	ff 45 fc             	incl   -0x4(%ebp)
  801348:	ff 75 0c             	pushl  0xc(%ebp)
  80134b:	e8 01 f8 ff ff       	call   800b51 <strlen>
  801350:	83 c4 04             	add    $0x4,%esp
  801353:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801356:	7f a6                	jg     8012fe <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801358:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80135b:	c9                   	leave  
  80135c:	c3                   	ret    

0080135d <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  80135d:	55                   	push   %ebp
  80135e:	89 e5                	mov    %esp,%ebp
  801360:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801363:	a1 10 40 80 00       	mov    0x804010,%eax
  801368:	85 c0                	test   %eax,%eax
  80136a:	74 2d                	je     801399 <uheap_init+0x3c>
	{
		buddy_init();
  80136c:	e8 38 0d 00 00       	call   8020a9 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801371:	e8 e2 0b 00 00       	call   801f58 <sys_get_uheap_strategy>
  801376:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  80137b:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801382:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801385:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  80138c:	00 00 80 
		__firstTimeFlag = 0;
  80138f:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801396:	00 00 00 
	}
}
  801399:	90                   	nop
  80139a:	c9                   	leave  
  80139b:	c3                   	ret    

0080139c <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  80139c:	55                   	push   %ebp
  80139d:	89 e5                	mov    %esp,%ebp
  80139f:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8013a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8013a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013ab:	05 00 00 00 80       	add    $0x80000000,%eax
  8013b0:	c1 e8 0c             	shr    $0xc,%eax
  8013b3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8013b6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013b9:	c9                   	leave  
  8013ba:	c3                   	ret    

008013bb <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8013bb:	55                   	push   %ebp
  8013bc:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8013be:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c1:	05 00 00 08 00       	add    $0x80000,%eax
  8013c6:	c1 e0 0c             	shl    $0xc,%eax
}
  8013c9:	5d                   	pop    %ebp
  8013ca:	c3                   	ret    

008013cb <uremgap>:

void uremgap(uint32 curgap)
{
  8013cb:	55                   	push   %ebp
  8013cc:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8013ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d1:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8013d8:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8013dd:	74 1d                	je     8013fc <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8013df:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e2:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8013e9:	8b 55 08             	mov    0x8(%ebp),%edx
  8013ec:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  8013f3:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  8013fa:	eb 0f                	jmp    80140b <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  8013fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ff:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801406:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  80140b:	8b 45 08             	mov    0x8(%ebp),%eax
  80140e:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801415:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80141a:	74 1d                	je     801439 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80141c:	8b 45 08             	mov    0x8(%ebp),%eax
  80141f:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801426:	8b 55 08             	mov    0x8(%ebp),%edx
  801429:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  801430:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  801437:	eb 0f                	jmp    801448 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801439:	8b 45 08             	mov    0x8(%ebp),%eax
  80143c:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801443:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801448:	8b 45 08             	mov    0x8(%ebp),%eax
  80144b:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  801452:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801456:	8b 45 08             	mov    0x8(%ebp),%eax
  801459:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  801460:	00 00 00 a0 
}
  801464:	90                   	nop
  801465:	5d                   	pop    %ebp
  801466:	c3                   	ret    

00801467 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801467:	55                   	push   %ebp
  801468:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  80146a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80146d:	8b 55 08             	mov    0x8(%ebp),%edx
  801470:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  801477:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  80147e:	75 1a                	jne    80149a <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801480:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801486:	8b 45 0c             	mov    0xc(%ebp),%eax
  801489:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  801490:	8b 45 0c             	mov    0xc(%ebp),%eax
  801493:	a3 08 40 80 00       	mov    %eax,0x804008
  801498:	eb 21                	jmp    8014bb <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  80149a:	8b 45 08             	mov    0x8(%ebp),%eax
  80149d:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  8014a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a7:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  8014ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014b4:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8014bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014be:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8014c5:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8014ca:	74 16                	je     8014e2 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8014cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014cf:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8014d6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014d9:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    else
        ULastGap = curgap;
}
  8014e0:	eb 08                	jmp    8014ea <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  8014e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e5:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  8014ea:	90                   	nop
  8014eb:	5d                   	pop    %ebp
  8014ec:	c3                   	ret    

008014ed <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8014ed:	55                   	push   %ebp
  8014ee:	89 e5                	mov    %esp,%ebp
  8014f0:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  8014f3:	83 ec 0c             	sub    $0xc,%esp
  8014f6:	68 00 10 00 00       	push   $0x1000
  8014fb:	e8 6a 00 00 00       	call   80156a <malloc>
  801500:	83 c4 10             	add    $0x10,%esp
  801503:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801506:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80150a:	75 07                	jne    801513 <create_buddy_space+0x26>
  80150c:	b8 00 00 00 00       	mov    $0x0,%eax
  801511:	eb 22                	jmp    801535 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801513:	83 ec 0c             	sub    $0xc,%esp
  801516:	ff 75 f4             	pushl  -0xc(%ebp)
  801519:	e8 7e fe ff ff       	call   80139c <ugetindex>
  80151e:	83 c4 10             	add    $0x10,%esp
  801521:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801524:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801527:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
  80152e:	01 00 00 00 
	return va;
  801532:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801535:	c9                   	leave  
  801536:	c3                   	ret    

00801537 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801537:	55                   	push   %ebp
  801538:	89 e5                	mov    %esp,%ebp
  80153a:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  80153d:	ff 75 08             	pushl  0x8(%ebp)
  801540:	e8 57 fe ff ff       	call   80139c <ugetindex>
  801545:	83 c4 04             	add    $0x4,%esp
  801548:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  80154b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80154e:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  801555:	00 00 00 00 
	free(va);
  801559:	83 ec 0c             	sub    $0xc,%esp
  80155c:	ff 75 08             	pushl  0x8(%ebp)
  80155f:	e8 4c 02 00 00       	call   8017b0 <free>
  801564:	83 c4 10             	add    $0x10,%esp
}
  801567:	90                   	nop
  801568:	c9                   	leave  
  801569:	c3                   	ret    

0080156a <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80156a:	55                   	push   %ebp
  80156b:	89 e5                	mov    %esp,%ebp
  80156d:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801570:	e8 e8 fd ff ff       	call   80135d <uheap_init>
	if (size == 0) return NULL ;
  801575:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801579:	75 0a                	jne    801585 <malloc+0x1b>
  80157b:	b8 00 00 00 00       	mov    $0x0,%eax
  801580:	e9 29 02 00 00       	jmp    8017ae <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801585:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  80158c:	77 13                	ja     8015a1 <malloc+0x37>
  80158e:	83 ec 0c             	sub    $0xc,%esp
  801591:	ff 75 08             	pushl  0x8(%ebp)
  801594:	e8 ca 0b 00 00       	call   802163 <alloc_block>
  801599:	83 c4 10             	add    $0x10,%esp
  80159c:	e9 0d 02 00 00       	jmp    8017ae <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8015a1:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8015a8:	76 0a                	jbe    8015b4 <malloc+0x4a>
  8015aa:	b8 00 00 00 00       	mov    $0x0,%eax
  8015af:	e9 fa 01 00 00       	jmp    8017ae <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8015b4:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8015bb:	8b 55 08             	mov    0x8(%ebp),%edx
  8015be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015c1:	01 d0                	add    %edx,%eax
  8015c3:	48                   	dec    %eax
  8015c4:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8015c7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8015ca:	ba 00 00 00 00       	mov    $0x0,%edx
  8015cf:	f7 75 ec             	divl   -0x14(%ebp)
  8015d2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8015d5:	29 d0                	sub    %edx,%eax
  8015d7:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8015da:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8015e1:	a1 08 40 80 00       	mov    0x804008,%eax
  8015e6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8015e9:	eb 4b                	jmp    801636 <malloc+0xcc>
	{
		if(usz[cur] == size){
  8015eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015ee:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8015f5:	3b 45 08             	cmp    0x8(%ebp),%eax
  8015f8:	75 08                	jne    801602 <malloc+0x98>
			mx = cur;
  8015fa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015fd:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801600:	eb 3d                	jmp    80163f <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801602:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801609:	74 18                	je     801623 <malloc+0xb9>
  80160b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80160e:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801615:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801618:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80161f:	39 c2                	cmp    %eax,%edx
  801621:	73 06                	jae    801629 <malloc+0xbf>
  801623:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801626:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801629:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80162c:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801633:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801636:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80163d:	75 ac                	jne    8015eb <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80163f:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801646:	0f 84 a3 00 00 00    	je     8016ef <malloc+0x185>
  80164c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80164f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801656:	3b 45 08             	cmp    0x8(%ebp),%eax
  801659:	0f 86 90 00 00 00    	jbe    8016ef <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  80165f:	83 ec 0c             	sub    $0xc,%esp
  801662:	ff 75 f0             	pushl  -0x10(%ebp)
  801665:	e8 51 fd ff ff       	call   8013bb <ugetaddr>
  80166a:	83 c4 10             	add    $0x10,%esp
  80166d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801670:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801673:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80167a:	2b 45 08             	sub    0x8(%ebp),%eax
  80167d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801680:	8b 45 08             	mov    0x8(%ebp),%eax
  801683:	c1 e8 0c             	shr    $0xc,%eax
  801686:	89 c2                	mov    %eax,%edx
  801688:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80168b:	01 d0                	add    %edx,%eax
  80168d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801690:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801693:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80169a:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80169d:	83 ec 0c             	sub    $0xc,%esp
  8016a0:	ff 75 f0             	pushl  -0x10(%ebp)
  8016a3:	e8 23 fd ff ff       	call   8013cb <uremgap>
  8016a8:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8016ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016ae:	8b 55 08             	mov    0x8(%ebp),%edx
  8016b1:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  8016b8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8016bb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8016be:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  8016c5:	83 ec 08             	sub    $0x8,%esp
  8016c8:	ff 75 dc             	pushl  -0x24(%ebp)
  8016cb:	ff 75 d8             	pushl  -0x28(%ebp)
  8016ce:	e8 94 fd ff ff       	call   801467 <uaddgap>
  8016d3:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8016d6:	83 ec 08             	sub    $0x8,%esp
  8016d9:	ff 75 08             	pushl  0x8(%ebp)
  8016dc:	ff 75 e4             	pushl  -0x1c(%ebp)
  8016df:	e8 a9 09 00 00       	call   80208d <sys_allocate_user_mem>
  8016e4:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8016e7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8016ea:	e9 bf 00 00 00       	jmp    8017ae <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8016ef:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8016f6:	74 51                	je     801749 <malloc+0x1df>
  8016f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016fb:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801702:	3b 45 08             	cmp    0x8(%ebp),%eax
  801705:	75 42                	jne    801749 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801707:	83 ec 0c             	sub    $0xc,%esp
  80170a:	ff 75 f0             	pushl  -0x10(%ebp)
  80170d:	e8 a9 fc ff ff       	call   8013bb <ugetaddr>
  801712:	83 c4 10             	add    $0x10,%esp
  801715:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801718:	83 ec 0c             	sub    $0xc,%esp
  80171b:	ff 75 f0             	pushl  -0x10(%ebp)
  80171e:	e8 a8 fc ff ff       	call   8013cb <uremgap>
  801723:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801726:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801729:	8b 55 08             	mov    0x8(%ebp),%edx
  80172c:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801733:	83 ec 08             	sub    $0x8,%esp
  801736:	ff 75 08             	pushl  0x8(%ebp)
  801739:	ff 75 d4             	pushl  -0x2c(%ebp)
  80173c:	e8 4c 09 00 00       	call   80208d <sys_allocate_user_mem>
  801741:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801744:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801747:	eb 65                	jmp    8017ae <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801749:	a1 4c 40 80 00       	mov    0x80404c,%eax
  80174e:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801753:	29 c2                	sub    %eax,%edx
  801755:	89 d0                	mov    %edx,%eax
  801757:	3b 45 08             	cmp    0x8(%ebp),%eax
  80175a:	73 07                	jae    801763 <malloc+0x1f9>
  80175c:	b8 00 00 00 00       	mov    $0x0,%eax
  801761:	eb 4b                	jmp    8017ae <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801763:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801768:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80176b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80176e:	83 ec 0c             	sub    $0xc,%esp
  801771:	50                   	push   %eax
  801772:	e8 25 fc ff ff       	call   80139c <ugetindex>
  801777:	83 c4 10             	add    $0x10,%esp
  80177a:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80177d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801780:	8b 55 08             	mov    0x8(%ebp),%edx
  801783:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  80178a:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801790:	8b 45 08             	mov    0x8(%ebp),%eax
  801793:	01 d0                	add    %edx,%eax
  801795:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  80179a:	83 ec 08             	sub    $0x8,%esp
  80179d:	ff 75 08             	pushl  0x8(%ebp)
  8017a0:	ff 75 d0             	pushl  -0x30(%ebp)
  8017a3:	e8 e5 08 00 00       	call   80208d <sys_allocate_user_mem>
  8017a8:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8017ab:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8017ae:	c9                   	leave  
  8017af:	c3                   	ret    

008017b0 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8017b0:	55                   	push   %ebp
  8017b1:	89 e5                	mov    %esp,%ebp
  8017b3:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8017b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b9:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8017bc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017bf:	85 c0                	test   %eax,%eax
  8017c1:	0f 89 fd 01 00 00    	jns    8019c4 <free+0x214>
  8017c7:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8017cc:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8017cf:	0f 83 ef 01 00 00    	jae    8019c4 <free+0x214>
  8017d5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8017d9:	0f 84 e5 01 00 00    	je     8019c4 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8017df:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017e2:	50                   	push   %eax
  8017e3:	e8 b4 fb ff ff       	call   80139c <ugetindex>
  8017e8:	83 c4 04             	add    $0x4,%esp
  8017eb:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8017ee:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017f1:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8017f8:	85 c0                	test   %eax,%eax
  8017fa:	74 13                	je     80180f <free+0x5f>
		free_block(virtual_address);
  8017fc:	83 ec 0c             	sub    $0xc,%esp
  8017ff:	ff 75 08             	pushl  0x8(%ebp)
  801802:	e8 12 0e 00 00       	call   802619 <free_block>
  801807:	83 c4 10             	add    $0x10,%esp
		return;
  80180a:	e9 b9 01 00 00       	jmp    8019c8 <free+0x218>
	}
	uint32 size = usz[index];
  80180f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801812:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801819:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80181c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80181f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801822:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801829:	a1 08 40 80 00       	mov    0x804008,%eax
  80182e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801831:	eb 1b                	jmp    80184e <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801833:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801836:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801839:	73 1e                	jae    801859 <free+0xa9>
  80183b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80183e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801841:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801844:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80184b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80184e:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801855:	75 dc                	jne    801833 <free+0x83>
  801857:	eb 01                	jmp    80185a <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801859:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80185a:	83 ec 08             	sub    $0x8,%esp
  80185d:	ff 75 e0             	pushl  -0x20(%ebp)
  801860:	ff 75 f0             	pushl  -0x10(%ebp)
  801863:	e8 ff fb ff ff       	call   801467 <uaddgap>
  801868:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80186b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80186e:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801875:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801878:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80187b:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801882:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801885:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80188c:	74 55                	je     8018e3 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80188e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801891:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801898:	c1 e8 0c             	shr    $0xc,%eax
  80189b:	89 c2                	mov    %eax,%edx
  80189d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018a0:	01 d0                	add    %edx,%eax
  8018a2:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8018a5:	75 3c                	jne    8018e3 <free+0x133>
			usz[cur] += usz[nxt];
  8018a7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018aa:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  8018b1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018b4:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018bb:	01 c2                	add    %eax,%edx
  8018bd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018c0:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  8018c7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018ca:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8018d1:	00 00 00 00 
			uremgap(nxt);
  8018d5:	83 ec 0c             	sub    $0xc,%esp
  8018d8:	ff 75 dc             	pushl  -0x24(%ebp)
  8018db:	e8 eb fa ff ff       	call   8013cb <uremgap>
  8018e0:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8018e3:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8018ea:	74 5b                	je     801947 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8018ec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018ef:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018f6:	c1 e8 0c             	shr    $0xc,%eax
  8018f9:	89 c2                	mov    %eax,%edx
  8018fb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018fe:	01 d0                	add    %edx,%eax
  801900:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801903:	75 42                	jne    801947 <free+0x197>
			usz[prv] += usz[cur];
  801905:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801908:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  80190f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801912:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801919:	01 c2                	add    %eax,%edx
  80191b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80191e:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801925:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801928:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80192f:	00 00 00 00 
			uremgap(cur);
  801933:	83 ec 0c             	sub    $0xc,%esp
  801936:	ff 75 e0             	pushl  -0x20(%ebp)
  801939:	e8 8d fa ff ff       	call   8013cb <uremgap>
  80193e:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801941:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801944:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801947:	83 ec 08             	sub    $0x8,%esp
  80194a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80194d:	ff 75 ec             	pushl  -0x14(%ebp)
  801950:	e8 1c 07 00 00       	call   802071 <sys_free_user_mem>
  801955:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801958:	eb 5c                	jmp    8019b6 <free+0x206>
		uint32 tmp = ULastGap;
  80195a:	a1 0c 40 80 00       	mov    0x80400c,%eax
  80195f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801962:	83 ec 0c             	sub    $0xc,%esp
  801965:	ff 75 d4             	pushl  -0x2c(%ebp)
  801968:	e8 4e fa ff ff       	call   8013bb <ugetaddr>
  80196d:	83 c4 10             	add    $0x10,%esp
  801970:	89 c2                	mov    %eax,%edx
  801972:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801975:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80197c:	01 c2                	add    %eax,%edx
  80197e:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801983:	39 c2                	cmp    %eax,%edx
  801985:	75 40                	jne    8019c7 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801987:	83 ec 0c             	sub    $0xc,%esp
  80198a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80198d:	e8 29 fa ff ff       	call   8013bb <ugetaddr>
  801992:	83 c4 10             	add    $0x10,%esp
  801995:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  80199a:	83 ec 0c             	sub    $0xc,%esp
  80199d:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019a0:	e8 26 fa ff ff       	call   8013cb <uremgap>
  8019a5:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8019a8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019ab:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8019b2:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8019b6:	a1 0c 40 80 00       	mov    0x80400c,%eax
  8019bb:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8019c0:	75 98                	jne    80195a <free+0x1aa>
  8019c2:	eb 04                	jmp    8019c8 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8019c4:	90                   	nop
  8019c5:	eb 01                	jmp    8019c8 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8019c7:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8019c8:	c9                   	leave  
  8019c9:	c3                   	ret    

008019ca <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8019ca:	55                   	push   %ebp
  8019cb:	89 e5                	mov    %esp,%ebp
  8019cd:	83 ec 38             	sub    $0x38,%esp
  8019d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8019d3:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8019d6:	e8 82 f9 ff ff       	call   80135d <uheap_init>
	if (size == 0) return NULL ;
  8019db:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8019df:	75 0a                	jne    8019eb <smalloc+0x21>
  8019e1:	b8 00 00 00 00       	mov    $0x0,%eax
  8019e6:	e9 87 00 00 00       	jmp    801a72 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8019eb:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8019f2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019f8:	01 d0                	add    %edx,%eax
  8019fa:	48                   	dec    %eax
  8019fb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8019fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a01:	ba 00 00 00 00       	mov    $0x0,%edx
  801a06:	f7 75 f4             	divl   -0xc(%ebp)
  801a09:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a0c:	29 d0                	sub    %edx,%eax
  801a0e:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801a11:	83 ec 0c             	sub    $0xc,%esp
  801a14:	ff 75 ec             	pushl  -0x14(%ebp)
  801a17:	e8 4e fb ff ff       	call   80156a <malloc>
  801a1c:	83 c4 10             	add    $0x10,%esp
  801a1f:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801a22:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801a26:	75 07                	jne    801a2f <smalloc+0x65>
  801a28:	b8 00 00 00 00       	mov    $0x0,%eax
  801a2d:	eb 43                	jmp    801a72 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801a2f:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801a33:	ff 75 e8             	pushl  -0x18(%ebp)
  801a36:	50                   	push   %eax
  801a37:	ff 75 0c             	pushl  0xc(%ebp)
  801a3a:	ff 75 08             	pushl  0x8(%ebp)
  801a3d:	e8 eb 02 00 00       	call   801d2d <sys_create_shared_object>
  801a42:	83 c4 10             	add    $0x10,%esp
  801a45:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801a48:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801a4c:	74 0c                	je     801a5a <smalloc+0x90>
  801a4e:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801a52:	74 06                	je     801a5a <smalloc+0x90>
  801a54:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801a58:	75 15                	jne    801a6f <smalloc+0xa5>
		free(va);
  801a5a:	83 ec 0c             	sub    $0xc,%esp
  801a5d:	ff 75 e8             	pushl  -0x18(%ebp)
  801a60:	e8 4b fd ff ff       	call   8017b0 <free>
  801a65:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801a68:	b8 00 00 00 00       	mov    $0x0,%eax
  801a6d:	eb 03                	jmp    801a72 <smalloc+0xa8>
	}
	return va;
  801a6f:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801a72:	c9                   	leave  
  801a73:	c3                   	ret    

00801a74 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801a74:	55                   	push   %ebp
  801a75:	89 e5                	mov    %esp,%ebp
  801a77:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801a7a:	e8 de f8 ff ff       	call   80135d <uheap_init>
	//==============================================================
	int size = 0;
  801a7f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801a86:	8b 45 08             	mov    0x8(%ebp),%eax
  801a89:	83 ec 04             	sub    $0x4,%esp
  801a8c:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801a8f:	52                   	push   %edx
  801a90:	ff 75 0c             	pushl  0xc(%ebp)
  801a93:	50                   	push   %eax
  801a94:	e8 be 02 00 00       	call   801d57 <sys_get_share_info>
  801a99:	83 c4 10             	add    $0x10,%esp
  801a9c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801a9f:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801aa3:	75 07                	jne    801aac <sget+0x38>
  801aa5:	b8 00 00 00 00       	mov    $0x0,%eax
  801aaa:	eb 6b                	jmp    801b17 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801aac:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801ab3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ab6:	89 c2                	mov    %eax,%edx
  801ab8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801abb:	01 d0                	add    %edx,%eax
  801abd:	48                   	dec    %eax
  801abe:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801ac1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ac4:	ba 00 00 00 00       	mov    $0x0,%edx
  801ac9:	f7 75 f0             	divl   -0x10(%ebp)
  801acc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801acf:	29 d0                	sub    %edx,%eax
  801ad1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801ad4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ad7:	83 ec 0c             	sub    $0xc,%esp
  801ada:	50                   	push   %eax
  801adb:	e8 8a fa ff ff       	call   80156a <malloc>
  801ae0:	83 c4 10             	add    $0x10,%esp
  801ae3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801ae6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801aea:	75 07                	jne    801af3 <sget+0x7f>
  801aec:	b8 00 00 00 00       	mov    $0x0,%eax
  801af1:	eb 24                	jmp    801b17 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801af3:	83 ec 08             	sub    $0x8,%esp
  801af6:	ff 75 e8             	pushl  -0x18(%ebp)
  801af9:	ff 75 f4             	pushl  -0xc(%ebp)
  801afc:	e8 74 02 00 00       	call   801d75 <sys_get_shared_object>
  801b01:	83 c4 10             	add    $0x10,%esp
  801b04:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801b07:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801b0b:	75 05                	jne    801b12 <sget+0x9e>
  801b0d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b10:	eb 05                	jmp    801b17 <sget+0xa3>
	else return NULL;
  801b12:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801b17:	c9                   	leave  
  801b18:	c3                   	ret    

00801b19 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801b19:	55                   	push   %ebp
  801b1a:	89 e5                	mov    %esp,%ebp
  801b1c:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801b1f:	83 ec 04             	sub    $0x4,%esp
  801b22:	68 a8 32 80 00       	push   $0x8032a8
  801b27:	68 10 01 00 00       	push   $0x110
  801b2c:	68 cc 32 80 00       	push   $0x8032cc
  801b31:	e8 1f 0d 00 00       	call   802855 <_panic>

00801b36 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801b36:	55                   	push   %ebp
  801b37:	89 e5                	mov    %esp,%ebp
  801b39:	57                   	push   %edi
  801b3a:	56                   	push   %esi
  801b3b:	53                   	push   %ebx
  801b3c:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801b3f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b42:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b45:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b48:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b4b:	8b 7d 18             	mov    0x18(%ebp),%edi
  801b4e:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801b51:	cd 30                	int    $0x30
  801b53:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801b56:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801b59:	83 c4 10             	add    $0x10,%esp
  801b5c:	5b                   	pop    %ebx
  801b5d:	5e                   	pop    %esi
  801b5e:	5f                   	pop    %edi
  801b5f:	5d                   	pop    %ebp
  801b60:	c3                   	ret    

00801b61 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801b61:	55                   	push   %ebp
  801b62:	89 e5                	mov    %esp,%ebp
  801b64:	83 ec 04             	sub    $0x4,%esp
  801b67:	8b 45 10             	mov    0x10(%ebp),%eax
  801b6a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801b6d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b70:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801b74:	8b 45 08             	mov    0x8(%ebp),%eax
  801b77:	6a 00                	push   $0x0
  801b79:	51                   	push   %ecx
  801b7a:	52                   	push   %edx
  801b7b:	ff 75 0c             	pushl  0xc(%ebp)
  801b7e:	50                   	push   %eax
  801b7f:	6a 00                	push   $0x0
  801b81:	e8 b0 ff ff ff       	call   801b36 <syscall>
  801b86:	83 c4 18             	add    $0x18,%esp
}
  801b89:	90                   	nop
  801b8a:	c9                   	leave  
  801b8b:	c3                   	ret    

00801b8c <sys_cgetc>:

int
sys_cgetc(void)
{
  801b8c:	55                   	push   %ebp
  801b8d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801b8f:	6a 00                	push   $0x0
  801b91:	6a 00                	push   $0x0
  801b93:	6a 00                	push   $0x0
  801b95:	6a 00                	push   $0x0
  801b97:	6a 00                	push   $0x0
  801b99:	6a 02                	push   $0x2
  801b9b:	e8 96 ff ff ff       	call   801b36 <syscall>
  801ba0:	83 c4 18             	add    $0x18,%esp
}
  801ba3:	c9                   	leave  
  801ba4:	c3                   	ret    

00801ba5 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801ba5:	55                   	push   %ebp
  801ba6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801ba8:	6a 00                	push   $0x0
  801baa:	6a 00                	push   $0x0
  801bac:	6a 00                	push   $0x0
  801bae:	6a 00                	push   $0x0
  801bb0:	6a 00                	push   $0x0
  801bb2:	6a 03                	push   $0x3
  801bb4:	e8 7d ff ff ff       	call   801b36 <syscall>
  801bb9:	83 c4 18             	add    $0x18,%esp
}
  801bbc:	90                   	nop
  801bbd:	c9                   	leave  
  801bbe:	c3                   	ret    

00801bbf <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801bbf:	55                   	push   %ebp
  801bc0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801bc2:	6a 00                	push   $0x0
  801bc4:	6a 00                	push   $0x0
  801bc6:	6a 00                	push   $0x0
  801bc8:	6a 00                	push   $0x0
  801bca:	6a 00                	push   $0x0
  801bcc:	6a 04                	push   $0x4
  801bce:	e8 63 ff ff ff       	call   801b36 <syscall>
  801bd3:	83 c4 18             	add    $0x18,%esp
}
  801bd6:	90                   	nop
  801bd7:	c9                   	leave  
  801bd8:	c3                   	ret    

00801bd9 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801bd9:	55                   	push   %ebp
  801bda:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801bdc:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bdf:	8b 45 08             	mov    0x8(%ebp),%eax
  801be2:	6a 00                	push   $0x0
  801be4:	6a 00                	push   $0x0
  801be6:	6a 00                	push   $0x0
  801be8:	52                   	push   %edx
  801be9:	50                   	push   %eax
  801bea:	6a 08                	push   $0x8
  801bec:	e8 45 ff ff ff       	call   801b36 <syscall>
  801bf1:	83 c4 18             	add    $0x18,%esp
}
  801bf4:	c9                   	leave  
  801bf5:	c3                   	ret    

00801bf6 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801bf6:	55                   	push   %ebp
  801bf7:	89 e5                	mov    %esp,%ebp
  801bf9:	56                   	push   %esi
  801bfa:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801bfb:	8b 75 18             	mov    0x18(%ebp),%esi
  801bfe:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c01:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c04:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c07:	8b 45 08             	mov    0x8(%ebp),%eax
  801c0a:	56                   	push   %esi
  801c0b:	53                   	push   %ebx
  801c0c:	51                   	push   %ecx
  801c0d:	52                   	push   %edx
  801c0e:	50                   	push   %eax
  801c0f:	6a 09                	push   $0x9
  801c11:	e8 20 ff ff ff       	call   801b36 <syscall>
  801c16:	83 c4 18             	add    $0x18,%esp
}
  801c19:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801c1c:	5b                   	pop    %ebx
  801c1d:	5e                   	pop    %esi
  801c1e:	5d                   	pop    %ebp
  801c1f:	c3                   	ret    

00801c20 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801c20:	55                   	push   %ebp
  801c21:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801c23:	6a 00                	push   $0x0
  801c25:	6a 00                	push   $0x0
  801c27:	6a 00                	push   $0x0
  801c29:	6a 00                	push   $0x0
  801c2b:	ff 75 08             	pushl  0x8(%ebp)
  801c2e:	6a 0a                	push   $0xa
  801c30:	e8 01 ff ff ff       	call   801b36 <syscall>
  801c35:	83 c4 18             	add    $0x18,%esp
}
  801c38:	c9                   	leave  
  801c39:	c3                   	ret    

00801c3a <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801c3a:	55                   	push   %ebp
  801c3b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801c3d:	6a 00                	push   $0x0
  801c3f:	6a 00                	push   $0x0
  801c41:	6a 00                	push   $0x0
  801c43:	ff 75 0c             	pushl  0xc(%ebp)
  801c46:	ff 75 08             	pushl  0x8(%ebp)
  801c49:	6a 0b                	push   $0xb
  801c4b:	e8 e6 fe ff ff       	call   801b36 <syscall>
  801c50:	83 c4 18             	add    $0x18,%esp
}
  801c53:	c9                   	leave  
  801c54:	c3                   	ret    

00801c55 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801c55:	55                   	push   %ebp
  801c56:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801c58:	6a 00                	push   $0x0
  801c5a:	6a 00                	push   $0x0
  801c5c:	6a 00                	push   $0x0
  801c5e:	6a 00                	push   $0x0
  801c60:	6a 00                	push   $0x0
  801c62:	6a 0c                	push   $0xc
  801c64:	e8 cd fe ff ff       	call   801b36 <syscall>
  801c69:	83 c4 18             	add    $0x18,%esp
}
  801c6c:	c9                   	leave  
  801c6d:	c3                   	ret    

00801c6e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801c6e:	55                   	push   %ebp
  801c6f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801c71:	6a 00                	push   $0x0
  801c73:	6a 00                	push   $0x0
  801c75:	6a 00                	push   $0x0
  801c77:	6a 00                	push   $0x0
  801c79:	6a 00                	push   $0x0
  801c7b:	6a 0d                	push   $0xd
  801c7d:	e8 b4 fe ff ff       	call   801b36 <syscall>
  801c82:	83 c4 18             	add    $0x18,%esp
}
  801c85:	c9                   	leave  
  801c86:	c3                   	ret    

00801c87 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801c87:	55                   	push   %ebp
  801c88:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801c8a:	6a 00                	push   $0x0
  801c8c:	6a 00                	push   $0x0
  801c8e:	6a 00                	push   $0x0
  801c90:	6a 00                	push   $0x0
  801c92:	6a 00                	push   $0x0
  801c94:	6a 0e                	push   $0xe
  801c96:	e8 9b fe ff ff       	call   801b36 <syscall>
  801c9b:	83 c4 18             	add    $0x18,%esp
}
  801c9e:	c9                   	leave  
  801c9f:	c3                   	ret    

00801ca0 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801ca0:	55                   	push   %ebp
  801ca1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801ca3:	6a 00                	push   $0x0
  801ca5:	6a 00                	push   $0x0
  801ca7:	6a 00                	push   $0x0
  801ca9:	6a 00                	push   $0x0
  801cab:	6a 00                	push   $0x0
  801cad:	6a 0f                	push   $0xf
  801caf:	e8 82 fe ff ff       	call   801b36 <syscall>
  801cb4:	83 c4 18             	add    $0x18,%esp
}
  801cb7:	c9                   	leave  
  801cb8:	c3                   	ret    

00801cb9 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801cb9:	55                   	push   %ebp
  801cba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801cbc:	6a 00                	push   $0x0
  801cbe:	6a 00                	push   $0x0
  801cc0:	6a 00                	push   $0x0
  801cc2:	6a 00                	push   $0x0
  801cc4:	ff 75 08             	pushl  0x8(%ebp)
  801cc7:	6a 10                	push   $0x10
  801cc9:	e8 68 fe ff ff       	call   801b36 <syscall>
  801cce:	83 c4 18             	add    $0x18,%esp
}
  801cd1:	c9                   	leave  
  801cd2:	c3                   	ret    

00801cd3 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801cd3:	55                   	push   %ebp
  801cd4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801cd6:	6a 00                	push   $0x0
  801cd8:	6a 00                	push   $0x0
  801cda:	6a 00                	push   $0x0
  801cdc:	6a 00                	push   $0x0
  801cde:	6a 00                	push   $0x0
  801ce0:	6a 11                	push   $0x11
  801ce2:	e8 4f fe ff ff       	call   801b36 <syscall>
  801ce7:	83 c4 18             	add    $0x18,%esp
}
  801cea:	90                   	nop
  801ceb:	c9                   	leave  
  801cec:	c3                   	ret    

00801ced <sys_cputc>:

void
sys_cputc(const char c)
{
  801ced:	55                   	push   %ebp
  801cee:	89 e5                	mov    %esp,%ebp
  801cf0:	83 ec 04             	sub    $0x4,%esp
  801cf3:	8b 45 08             	mov    0x8(%ebp),%eax
  801cf6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801cf9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801cfd:	6a 00                	push   $0x0
  801cff:	6a 00                	push   $0x0
  801d01:	6a 00                	push   $0x0
  801d03:	6a 00                	push   $0x0
  801d05:	50                   	push   %eax
  801d06:	6a 01                	push   $0x1
  801d08:	e8 29 fe ff ff       	call   801b36 <syscall>
  801d0d:	83 c4 18             	add    $0x18,%esp
}
  801d10:	90                   	nop
  801d11:	c9                   	leave  
  801d12:	c3                   	ret    

00801d13 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801d13:	55                   	push   %ebp
  801d14:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801d16:	6a 00                	push   $0x0
  801d18:	6a 00                	push   $0x0
  801d1a:	6a 00                	push   $0x0
  801d1c:	6a 00                	push   $0x0
  801d1e:	6a 00                	push   $0x0
  801d20:	6a 14                	push   $0x14
  801d22:	e8 0f fe ff ff       	call   801b36 <syscall>
  801d27:	83 c4 18             	add    $0x18,%esp
}
  801d2a:	90                   	nop
  801d2b:	c9                   	leave  
  801d2c:	c3                   	ret    

00801d2d <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801d2d:	55                   	push   %ebp
  801d2e:	89 e5                	mov    %esp,%ebp
  801d30:	83 ec 04             	sub    $0x4,%esp
  801d33:	8b 45 10             	mov    0x10(%ebp),%eax
  801d36:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801d39:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d3c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d40:	8b 45 08             	mov    0x8(%ebp),%eax
  801d43:	6a 00                	push   $0x0
  801d45:	51                   	push   %ecx
  801d46:	52                   	push   %edx
  801d47:	ff 75 0c             	pushl  0xc(%ebp)
  801d4a:	50                   	push   %eax
  801d4b:	6a 15                	push   $0x15
  801d4d:	e8 e4 fd ff ff       	call   801b36 <syscall>
  801d52:	83 c4 18             	add    $0x18,%esp
}
  801d55:	c9                   	leave  
  801d56:	c3                   	ret    

00801d57 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801d57:	55                   	push   %ebp
  801d58:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801d5a:	8b 55 10             	mov    0x10(%ebp),%edx
  801d5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d60:	6a 00                	push   $0x0
  801d62:	6a 00                	push   $0x0
  801d64:	52                   	push   %edx
  801d65:	50                   	push   %eax
  801d66:	ff 75 08             	pushl  0x8(%ebp)
  801d69:	6a 16                	push   $0x16
  801d6b:	e8 c6 fd ff ff       	call   801b36 <syscall>
  801d70:	83 c4 18             	add    $0x18,%esp
}
  801d73:	c9                   	leave  
  801d74:	c3                   	ret    

00801d75 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801d75:	55                   	push   %ebp
  801d76:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801d78:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d7b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d7e:	6a 00                	push   $0x0
  801d80:	6a 00                	push   $0x0
  801d82:	6a 00                	push   $0x0
  801d84:	52                   	push   %edx
  801d85:	50                   	push   %eax
  801d86:	6a 17                	push   $0x17
  801d88:	e8 a9 fd ff ff       	call   801b36 <syscall>
  801d8d:	83 c4 18             	add    $0x18,%esp
}
  801d90:	c9                   	leave  
  801d91:	c3                   	ret    

00801d92 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801d92:	55                   	push   %ebp
  801d93:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801d95:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d98:	8b 45 08             	mov    0x8(%ebp),%eax
  801d9b:	6a 00                	push   $0x0
  801d9d:	6a 00                	push   $0x0
  801d9f:	6a 00                	push   $0x0
  801da1:	52                   	push   %edx
  801da2:	50                   	push   %eax
  801da3:	6a 18                	push   $0x18
  801da5:	e8 8c fd ff ff       	call   801b36 <syscall>
  801daa:	83 c4 18             	add    $0x18,%esp
}
  801dad:	c9                   	leave  
  801dae:	c3                   	ret    

00801daf <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801daf:	55                   	push   %ebp
  801db0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801db2:	8b 45 08             	mov    0x8(%ebp),%eax
  801db5:	6a 00                	push   $0x0
  801db7:	ff 75 14             	pushl  0x14(%ebp)
  801dba:	ff 75 10             	pushl  0x10(%ebp)
  801dbd:	ff 75 0c             	pushl  0xc(%ebp)
  801dc0:	50                   	push   %eax
  801dc1:	6a 19                	push   $0x19
  801dc3:	e8 6e fd ff ff       	call   801b36 <syscall>
  801dc8:	83 c4 18             	add    $0x18,%esp
}
  801dcb:	c9                   	leave  
  801dcc:	c3                   	ret    

00801dcd <sys_run_env>:

void sys_run_env(int32 envId)
{
  801dcd:	55                   	push   %ebp
  801dce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801dd0:	8b 45 08             	mov    0x8(%ebp),%eax
  801dd3:	6a 00                	push   $0x0
  801dd5:	6a 00                	push   $0x0
  801dd7:	6a 00                	push   $0x0
  801dd9:	6a 00                	push   $0x0
  801ddb:	50                   	push   %eax
  801ddc:	6a 1a                	push   $0x1a
  801dde:	e8 53 fd ff ff       	call   801b36 <syscall>
  801de3:	83 c4 18             	add    $0x18,%esp
}
  801de6:	90                   	nop
  801de7:	c9                   	leave  
  801de8:	c3                   	ret    

00801de9 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801de9:	55                   	push   %ebp
  801dea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801dec:	8b 45 08             	mov    0x8(%ebp),%eax
  801def:	6a 00                	push   $0x0
  801df1:	6a 00                	push   $0x0
  801df3:	6a 00                	push   $0x0
  801df5:	6a 00                	push   $0x0
  801df7:	50                   	push   %eax
  801df8:	6a 1b                	push   $0x1b
  801dfa:	e8 37 fd ff ff       	call   801b36 <syscall>
  801dff:	83 c4 18             	add    $0x18,%esp
}
  801e02:	c9                   	leave  
  801e03:	c3                   	ret    

00801e04 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801e04:	55                   	push   %ebp
  801e05:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801e07:	6a 00                	push   $0x0
  801e09:	6a 00                	push   $0x0
  801e0b:	6a 00                	push   $0x0
  801e0d:	6a 00                	push   $0x0
  801e0f:	6a 00                	push   $0x0
  801e11:	6a 05                	push   $0x5
  801e13:	e8 1e fd ff ff       	call   801b36 <syscall>
  801e18:	83 c4 18             	add    $0x18,%esp
}
  801e1b:	c9                   	leave  
  801e1c:	c3                   	ret    

00801e1d <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801e1d:	55                   	push   %ebp
  801e1e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801e20:	6a 00                	push   $0x0
  801e22:	6a 00                	push   $0x0
  801e24:	6a 00                	push   $0x0
  801e26:	6a 00                	push   $0x0
  801e28:	6a 00                	push   $0x0
  801e2a:	6a 06                	push   $0x6
  801e2c:	e8 05 fd ff ff       	call   801b36 <syscall>
  801e31:	83 c4 18             	add    $0x18,%esp
}
  801e34:	c9                   	leave  
  801e35:	c3                   	ret    

00801e36 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801e36:	55                   	push   %ebp
  801e37:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801e39:	6a 00                	push   $0x0
  801e3b:	6a 00                	push   $0x0
  801e3d:	6a 00                	push   $0x0
  801e3f:	6a 00                	push   $0x0
  801e41:	6a 00                	push   $0x0
  801e43:	6a 07                	push   $0x7
  801e45:	e8 ec fc ff ff       	call   801b36 <syscall>
  801e4a:	83 c4 18             	add    $0x18,%esp
}
  801e4d:	c9                   	leave  
  801e4e:	c3                   	ret    

00801e4f <sys_exit_env>:


void sys_exit_env(void)
{
  801e4f:	55                   	push   %ebp
  801e50:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801e52:	6a 00                	push   $0x0
  801e54:	6a 00                	push   $0x0
  801e56:	6a 00                	push   $0x0
  801e58:	6a 00                	push   $0x0
  801e5a:	6a 00                	push   $0x0
  801e5c:	6a 1c                	push   $0x1c
  801e5e:	e8 d3 fc ff ff       	call   801b36 <syscall>
  801e63:	83 c4 18             	add    $0x18,%esp
}
  801e66:	90                   	nop
  801e67:	c9                   	leave  
  801e68:	c3                   	ret    

00801e69 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801e69:	55                   	push   %ebp
  801e6a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801e6c:	6a 00                	push   $0x0
  801e6e:	6a 00                	push   $0x0
  801e70:	ff 75 10             	pushl  0x10(%ebp)
  801e73:	ff 75 0c             	pushl  0xc(%ebp)
  801e76:	ff 75 08             	pushl  0x8(%ebp)
  801e79:	6a 13                	push   $0x13
  801e7b:	e8 b6 fc ff ff       	call   801b36 <syscall>
  801e80:	83 c4 18             	add    $0x18,%esp
	return ;
  801e83:	90                   	nop
}
  801e84:	c9                   	leave  
  801e85:	c3                   	ret    

00801e86 <sys_rcr2>:
uint32 sys_rcr2()
{
  801e86:	55                   	push   %ebp
  801e87:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801e89:	6a 00                	push   $0x0
  801e8b:	6a 00                	push   $0x0
  801e8d:	6a 00                	push   $0x0
  801e8f:	6a 00                	push   $0x0
  801e91:	6a 00                	push   $0x0
  801e93:	6a 1e                	push   $0x1e
  801e95:	e8 9c fc ff ff       	call   801b36 <syscall>
  801e9a:	83 c4 18             	add    $0x18,%esp
}
  801e9d:	c9                   	leave  
  801e9e:	c3                   	ret    

00801e9f <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801e9f:	55                   	push   %ebp
  801ea0:	89 e5                	mov    %esp,%ebp
  801ea2:	83 ec 04             	sub    $0x4,%esp
  801ea5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ea8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801eab:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801eaf:	6a 00                	push   $0x0
  801eb1:	6a 00                	push   $0x0
  801eb3:	6a 00                	push   $0x0
  801eb5:	6a 00                	push   $0x0
  801eb7:	50                   	push   %eax
  801eb8:	6a 1f                	push   $0x1f
  801eba:	e8 77 fc ff ff       	call   801b36 <syscall>
  801ebf:	83 c4 18             	add    $0x18,%esp
	return ;
  801ec2:	90                   	nop
}
  801ec3:	c9                   	leave  
  801ec4:	c3                   	ret    

00801ec5 <rsttst>:
void rsttst()
{
  801ec5:	55                   	push   %ebp
  801ec6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801ec8:	6a 00                	push   $0x0
  801eca:	6a 00                	push   $0x0
  801ecc:	6a 00                	push   $0x0
  801ece:	6a 00                	push   $0x0
  801ed0:	6a 00                	push   $0x0
  801ed2:	6a 21                	push   $0x21
  801ed4:	e8 5d fc ff ff       	call   801b36 <syscall>
  801ed9:	83 c4 18             	add    $0x18,%esp
	return ;
  801edc:	90                   	nop
}
  801edd:	c9                   	leave  
  801ede:	c3                   	ret    

00801edf <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801edf:	55                   	push   %ebp
  801ee0:	89 e5                	mov    %esp,%ebp
  801ee2:	83 ec 04             	sub    $0x4,%esp
  801ee5:	8b 45 14             	mov    0x14(%ebp),%eax
  801ee8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801eeb:	8b 55 18             	mov    0x18(%ebp),%edx
  801eee:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ef2:	52                   	push   %edx
  801ef3:	50                   	push   %eax
  801ef4:	ff 75 10             	pushl  0x10(%ebp)
  801ef7:	ff 75 0c             	pushl  0xc(%ebp)
  801efa:	ff 75 08             	pushl  0x8(%ebp)
  801efd:	6a 20                	push   $0x20
  801eff:	e8 32 fc ff ff       	call   801b36 <syscall>
  801f04:	83 c4 18             	add    $0x18,%esp
	return ;
  801f07:	90                   	nop
}
  801f08:	c9                   	leave  
  801f09:	c3                   	ret    

00801f0a <chktst>:
void chktst(uint32 n)
{
  801f0a:	55                   	push   %ebp
  801f0b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801f0d:	6a 00                	push   $0x0
  801f0f:	6a 00                	push   $0x0
  801f11:	6a 00                	push   $0x0
  801f13:	6a 00                	push   $0x0
  801f15:	ff 75 08             	pushl  0x8(%ebp)
  801f18:	6a 22                	push   $0x22
  801f1a:	e8 17 fc ff ff       	call   801b36 <syscall>
  801f1f:	83 c4 18             	add    $0x18,%esp
	return ;
  801f22:	90                   	nop
}
  801f23:	c9                   	leave  
  801f24:	c3                   	ret    

00801f25 <inctst>:

void inctst()
{
  801f25:	55                   	push   %ebp
  801f26:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801f28:	6a 00                	push   $0x0
  801f2a:	6a 00                	push   $0x0
  801f2c:	6a 00                	push   $0x0
  801f2e:	6a 00                	push   $0x0
  801f30:	6a 00                	push   $0x0
  801f32:	6a 23                	push   $0x23
  801f34:	e8 fd fb ff ff       	call   801b36 <syscall>
  801f39:	83 c4 18             	add    $0x18,%esp
	return ;
  801f3c:	90                   	nop
}
  801f3d:	c9                   	leave  
  801f3e:	c3                   	ret    

00801f3f <gettst>:
uint32 gettst()
{
  801f3f:	55                   	push   %ebp
  801f40:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801f42:	6a 00                	push   $0x0
  801f44:	6a 00                	push   $0x0
  801f46:	6a 00                	push   $0x0
  801f48:	6a 00                	push   $0x0
  801f4a:	6a 00                	push   $0x0
  801f4c:	6a 24                	push   $0x24
  801f4e:	e8 e3 fb ff ff       	call   801b36 <syscall>
  801f53:	83 c4 18             	add    $0x18,%esp
}
  801f56:	c9                   	leave  
  801f57:	c3                   	ret    

00801f58 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801f58:	55                   	push   %ebp
  801f59:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801f5b:	6a 00                	push   $0x0
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 00                	push   $0x0
  801f61:	6a 00                	push   $0x0
  801f63:	6a 00                	push   $0x0
  801f65:	6a 25                	push   $0x25
  801f67:	e8 ca fb ff ff       	call   801b36 <syscall>
  801f6c:	83 c4 18             	add    $0x18,%esp
  801f6f:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  801f74:	a1 48 40 80 00       	mov    0x804048,%eax
}
  801f79:	c9                   	leave  
  801f7a:	c3                   	ret    

00801f7b <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801f7b:	55                   	push   %ebp
  801f7c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801f7e:	8b 45 08             	mov    0x8(%ebp),%eax
  801f81:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801f86:	6a 00                	push   $0x0
  801f88:	6a 00                	push   $0x0
  801f8a:	6a 00                	push   $0x0
  801f8c:	6a 00                	push   $0x0
  801f8e:	ff 75 08             	pushl  0x8(%ebp)
  801f91:	6a 26                	push   $0x26
  801f93:	e8 9e fb ff ff       	call   801b36 <syscall>
  801f98:	83 c4 18             	add    $0x18,%esp
	return ;
  801f9b:	90                   	nop
}
  801f9c:	c9                   	leave  
  801f9d:	c3                   	ret    

00801f9e <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801f9e:	55                   	push   %ebp
  801f9f:	89 e5                	mov    %esp,%ebp
  801fa1:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801fa2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801fa5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801fa8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fab:	8b 45 08             	mov    0x8(%ebp),%eax
  801fae:	6a 00                	push   $0x0
  801fb0:	53                   	push   %ebx
  801fb1:	51                   	push   %ecx
  801fb2:	52                   	push   %edx
  801fb3:	50                   	push   %eax
  801fb4:	6a 27                	push   $0x27
  801fb6:	e8 7b fb ff ff       	call   801b36 <syscall>
  801fbb:	83 c4 18             	add    $0x18,%esp
}
  801fbe:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801fc1:	c9                   	leave  
  801fc2:	c3                   	ret    

00801fc3 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801fc3:	55                   	push   %ebp
  801fc4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801fc6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fc9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fcc:	6a 00                	push   $0x0
  801fce:	6a 00                	push   $0x0
  801fd0:	6a 00                	push   $0x0
  801fd2:	52                   	push   %edx
  801fd3:	50                   	push   %eax
  801fd4:	6a 28                	push   $0x28
  801fd6:	e8 5b fb ff ff       	call   801b36 <syscall>
  801fdb:	83 c4 18             	add    $0x18,%esp
}
  801fde:	c9                   	leave  
  801fdf:	c3                   	ret    

00801fe0 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801fe0:	55                   	push   %ebp
  801fe1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801fe3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801fe6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fe9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fec:	6a 00                	push   $0x0
  801fee:	51                   	push   %ecx
  801fef:	ff 75 10             	pushl  0x10(%ebp)
  801ff2:	52                   	push   %edx
  801ff3:	50                   	push   %eax
  801ff4:	6a 29                	push   $0x29
  801ff6:	e8 3b fb ff ff       	call   801b36 <syscall>
  801ffb:	83 c4 18             	add    $0x18,%esp
}
  801ffe:	c9                   	leave  
  801fff:	c3                   	ret    

00802000 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802000:	55                   	push   %ebp
  802001:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802003:	6a 00                	push   $0x0
  802005:	6a 00                	push   $0x0
  802007:	ff 75 10             	pushl  0x10(%ebp)
  80200a:	ff 75 0c             	pushl  0xc(%ebp)
  80200d:	ff 75 08             	pushl  0x8(%ebp)
  802010:	6a 12                	push   $0x12
  802012:	e8 1f fb ff ff       	call   801b36 <syscall>
  802017:	83 c4 18             	add    $0x18,%esp
	return ;
  80201a:	90                   	nop
}
  80201b:	c9                   	leave  
  80201c:	c3                   	ret    

0080201d <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80201d:	55                   	push   %ebp
  80201e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802020:	8b 55 0c             	mov    0xc(%ebp),%edx
  802023:	8b 45 08             	mov    0x8(%ebp),%eax
  802026:	6a 00                	push   $0x0
  802028:	6a 00                	push   $0x0
  80202a:	6a 00                	push   $0x0
  80202c:	52                   	push   %edx
  80202d:	50                   	push   %eax
  80202e:	6a 2a                	push   $0x2a
  802030:	e8 01 fb ff ff       	call   801b36 <syscall>
  802035:	83 c4 18             	add    $0x18,%esp
	return;
  802038:	90                   	nop
}
  802039:	c9                   	leave  
  80203a:	c3                   	ret    

0080203b <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80203b:	55                   	push   %ebp
  80203c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80203e:	6a 00                	push   $0x0
  802040:	6a 00                	push   $0x0
  802042:	6a 00                	push   $0x0
  802044:	6a 00                	push   $0x0
  802046:	6a 00                	push   $0x0
  802048:	6a 2b                	push   $0x2b
  80204a:	e8 e7 fa ff ff       	call   801b36 <syscall>
  80204f:	83 c4 18             	add    $0x18,%esp
}
  802052:	c9                   	leave  
  802053:	c3                   	ret    

00802054 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802054:	55                   	push   %ebp
  802055:	89 e5                	mov    %esp,%ebp
  802057:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80205a:	83 ec 04             	sub    $0x4,%esp
  80205d:	68 d8 32 80 00       	push   $0x8032d8
  802062:	68 0a 01 00 00       	push   $0x10a
  802067:	68 e8 32 80 00       	push   $0x8032e8
  80206c:	e8 e4 07 00 00       	call   802855 <_panic>

00802071 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802071:	55                   	push   %ebp
  802072:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802074:	6a 00                	push   $0x0
  802076:	6a 00                	push   $0x0
  802078:	6a 00                	push   $0x0
  80207a:	ff 75 0c             	pushl  0xc(%ebp)
  80207d:	ff 75 08             	pushl  0x8(%ebp)
  802080:	6a 33                	push   $0x33
  802082:	e8 af fa ff ff       	call   801b36 <syscall>
  802087:	83 c4 18             	add    $0x18,%esp
	return;
  80208a:	90                   	nop
}
  80208b:	c9                   	leave  
  80208c:	c3                   	ret    

0080208d <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80208d:	55                   	push   %ebp
  80208e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802090:	6a 00                	push   $0x0
  802092:	6a 00                	push   $0x0
  802094:	6a 00                	push   $0x0
  802096:	ff 75 0c             	pushl  0xc(%ebp)
  802099:	ff 75 08             	pushl  0x8(%ebp)
  80209c:	6a 34                	push   $0x34
  80209e:	e8 93 fa ff ff       	call   801b36 <syscall>
  8020a3:	83 c4 18             	add    $0x18,%esp
	return ;
  8020a6:	90                   	nop
}
  8020a7:	c9                   	leave  
  8020a8:	c3                   	ret    

008020a9 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8020a9:	55                   	push   %ebp
  8020aa:	89 e5                	mov    %esp,%ebp
  8020ac:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8020af:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8020b6:	eb 36                	jmp    8020ee <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8020b8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8020bb:	c1 e0 04             	shl    $0x4,%eax
  8020be:	05 60 40 80 00       	add    $0x804060,%eax
  8020c3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8020c9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8020cc:	c1 e0 04             	shl    $0x4,%eax
  8020cf:	05 64 40 80 00       	add    $0x804064,%eax
  8020d4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8020da:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8020dd:	c1 e0 04             	shl    $0x4,%eax
  8020e0:	05 6c 40 80 00       	add    $0x80406c,%eax
  8020e5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8020eb:	ff 45 fc             	incl   -0x4(%ebp)
  8020ee:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8020f2:	7e c4                	jle    8020b8 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8020f4:	90                   	nop
  8020f5:	c9                   	leave  
  8020f6:	c3                   	ret    

008020f7 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8020f7:	55                   	push   %ebp
  8020f8:	89 e5                	mov    %esp,%ebp
  8020fa:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8020fd:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802104:	eb 24                	jmp    80212a <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802106:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802109:	c1 e0 04             	shl    $0x4,%eax
  80210c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802111:	8b 00                	mov    (%eax),%eax
  802113:	83 ec 04             	sub    $0x4,%esp
  802116:	50                   	push   %eax
  802117:	ff 75 f4             	pushl  -0xc(%ebp)
  80211a:	68 f8 32 80 00       	push   $0x8032f8
  80211f:	e8 54 e3 ff ff       	call   800478 <cprintf>
  802124:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802127:	ff 45 f4             	incl   -0xc(%ebp)
  80212a:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80212e:	7e d6                	jle    802106 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802130:	90                   	nop
  802131:	c9                   	leave  
  802132:	c3                   	ret    

00802133 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802133:	55                   	push   %ebp
  802134:	89 e5                	mov    %esp,%ebp
  802136:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802139:	8b 45 08             	mov    0x8(%ebp),%eax
  80213c:	83 e8 0a             	sub    $0xa,%eax
  80213f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802142:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802145:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802148:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80214b:	8a 00                	mov    (%eax),%al
  80214d:	0f b6 c0             	movzbl %al,%eax
  802150:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802153:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802156:	ba 01 00 00 00       	mov    $0x1,%edx
  80215b:	88 c1                	mov    %al,%cl
  80215d:	d3 e2                	shl    %cl,%edx
  80215f:	89 d0                	mov    %edx,%eax

}
  802161:	c9                   	leave  
  802162:	c3                   	ret    

00802163 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802163:	55                   	push   %ebp
  802164:	89 e5                	mov    %esp,%ebp
  802166:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802169:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80216d:	75 0a                	jne    802179 <alloc_block+0x16>
  80216f:	b8 00 00 00 00       	mov    $0x0,%eax
  802174:	e9 9e 04 00 00       	jmp    802617 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802179:	8b 45 08             	mov    0x8(%ebp),%eax
  80217c:	83 c0 0a             	add    $0xa,%eax
  80217f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802182:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802189:	eb 1e                	jmp    8021a9 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  80218b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80218e:	ba 01 00 00 00       	mov    $0x1,%edx
  802193:	88 c1                	mov    %al,%cl
  802195:	d3 e2                	shl    %cl,%edx
  802197:	89 d0                	mov    %edx,%eax
  802199:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80219c:	72 08                	jb     8021a6 <alloc_block+0x43>
			level=i;
  80219e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021a1:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8021a4:	eb 09                	jmp    8021af <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8021a6:	ff 45 f0             	incl   -0x10(%ebp)
  8021a9:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8021ad:	7e dc                	jle    80218b <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8021af:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8021b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021b9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8021bc:	eb 23                	jmp    8021e1 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8021be:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021c1:	c1 e0 04             	shl    $0x4,%eax
  8021c4:	05 6c 40 80 00       	add    $0x80406c,%eax
  8021c9:	8b 00                	mov    (%eax),%eax
  8021cb:	85 c0                	test   %eax,%eax
  8021cd:	74 0f                	je     8021de <alloc_block+0x7b>
			found = 1;
  8021cf:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8021d6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021d9:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8021dc:	eb 09                	jmp    8021e7 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8021de:	ff 45 e4             	incl   -0x1c(%ebp)
  8021e1:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8021e5:	7e d7                	jle    8021be <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8021e7:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8021eb:	0f 85 4e 03 00 00    	jne    80253f <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8021f1:	e8 f7 f2 ff ff       	call   8014ed <create_buddy_space>
  8021f6:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8021f9:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8021fd:	75 0a                	jne    802209 <alloc_block+0xa6>
  8021ff:	b8 00 00 00 00       	mov    $0x0,%eax
  802204:	e9 0e 04 00 00       	jmp    802617 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802209:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80220c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80220f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802212:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802215:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802218:	05 00 08 00 00       	add    $0x800,%eax
  80221d:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802220:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802223:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802226:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802229:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80222d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802230:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802233:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802236:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80223a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80223d:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802240:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802244:	75 14                	jne    80225a <alloc_block+0xf7>
  802246:	83 ec 04             	sub    $0x4,%esp
  802249:	68 08 33 80 00       	push   $0x803308
  80224e:	6a 5a                	push   $0x5a
  802250:	68 2b 33 80 00       	push   $0x80332b
  802255:	e8 fb 05 00 00       	call   802855 <_panic>
  80225a:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802260:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802263:	89 50 02             	mov    %edx,0x2(%eax)
  802266:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802269:	8b 40 02             	mov    0x2(%eax),%eax
  80226c:	85 c0                	test   %eax,%eax
  80226e:	74 0d                	je     80227d <alloc_block+0x11a>
  802270:	a1 10 41 80 00       	mov    0x804110,%eax
  802275:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802278:	89 50 06             	mov    %edx,0x6(%eax)
  80227b:	eb 08                	jmp    802285 <alloc_block+0x122>
  80227d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802280:	a3 14 41 80 00       	mov    %eax,0x804114
  802285:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802288:	a3 10 41 80 00       	mov    %eax,0x804110
  80228d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802290:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802297:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80229c:	40                   	inc    %eax
  80229d:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8022a2:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8022a6:	75 14                	jne    8022bc <alloc_block+0x159>
  8022a8:	83 ec 04             	sub    $0x4,%esp
  8022ab:	68 08 33 80 00       	push   $0x803308
  8022b0:	6a 5b                	push   $0x5b
  8022b2:	68 2b 33 80 00       	push   $0x80332b
  8022b7:	e8 99 05 00 00       	call   802855 <_panic>
  8022bc:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8022c2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022c5:	89 50 02             	mov    %edx,0x2(%eax)
  8022c8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022cb:	8b 40 02             	mov    0x2(%eax),%eax
  8022ce:	85 c0                	test   %eax,%eax
  8022d0:	74 0d                	je     8022df <alloc_block+0x17c>
  8022d2:	a1 10 41 80 00       	mov    0x804110,%eax
  8022d7:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8022da:	89 50 06             	mov    %edx,0x6(%eax)
  8022dd:	eb 08                	jmp    8022e7 <alloc_block+0x184>
  8022df:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022e2:	a3 14 41 80 00       	mov    %eax,0x804114
  8022e7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022ea:	a3 10 41 80 00       	mov    %eax,0x804110
  8022ef:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022f2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8022f9:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8022fe:	40                   	inc    %eax
  8022ff:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  802304:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80230b:	e9 2f 02 00 00       	jmp    80253f <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802310:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802313:	c1 e0 04             	shl    $0x4,%eax
  802316:	05 60 40 80 00       	add    $0x804060,%eax
  80231b:	8b 00                	mov    (%eax),%eax
  80231d:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802320:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802324:	75 14                	jne    80233a <alloc_block+0x1d7>
  802326:	83 ec 04             	sub    $0x4,%esp
  802329:	68 43 33 80 00       	push   $0x803343
  80232e:	6a 62                	push   $0x62
  802330:	68 2b 33 80 00       	push   $0x80332b
  802335:	e8 1b 05 00 00       	call   802855 <_panic>
  80233a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80233d:	8b 40 02             	mov    0x2(%eax),%eax
  802340:	85 c0                	test   %eax,%eax
  802342:	74 11                	je     802355 <alloc_block+0x1f2>
  802344:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802347:	8b 40 02             	mov    0x2(%eax),%eax
  80234a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80234d:	8b 52 06             	mov    0x6(%edx),%edx
  802350:	89 50 06             	mov    %edx,0x6(%eax)
  802353:	eb 14                	jmp    802369 <alloc_block+0x206>
  802355:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802358:	8b 40 06             	mov    0x6(%eax),%eax
  80235b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80235e:	c1 e2 04             	shl    $0x4,%edx
  802361:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802367:	89 02                	mov    %eax,(%edx)
  802369:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80236c:	8b 40 06             	mov    0x6(%eax),%eax
  80236f:	85 c0                	test   %eax,%eax
  802371:	74 11                	je     802384 <alloc_block+0x221>
  802373:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802376:	8b 40 06             	mov    0x6(%eax),%eax
  802379:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80237c:	8b 52 02             	mov    0x2(%edx),%edx
  80237f:	89 50 02             	mov    %edx,0x2(%eax)
  802382:	eb 14                	jmp    802398 <alloc_block+0x235>
  802384:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802387:	8b 40 02             	mov    0x2(%eax),%eax
  80238a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80238d:	c1 e2 04             	shl    $0x4,%edx
  802390:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802396:	89 02                	mov    %eax,(%edx)
  802398:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80239b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8023a2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023a5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8023ac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023af:	c1 e0 04             	shl    $0x4,%eax
  8023b2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023b7:	8b 00                	mov    (%eax),%eax
  8023b9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8023bc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023bf:	c1 e0 04             	shl    $0x4,%eax
  8023c2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023c7:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8023c9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023cc:	48                   	dec    %eax
  8023cd:	ba 01 00 00 00       	mov    $0x1,%edx
  8023d2:	88 c1                	mov    %al,%cl
  8023d4:	d3 e2                	shl    %cl,%edx
  8023d6:	89 d0                	mov    %edx,%eax
  8023d8:	89 c2                	mov    %eax,%edx
  8023da:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023dd:	31 d0                	xor    %edx,%eax
  8023df:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8023e2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8023e5:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8023e8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023eb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8023ee:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8023f1:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8023f3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8023f6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8023fa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023fd:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802401:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802404:	8d 50 ff             	lea    -0x1(%eax),%edx
  802407:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80240a:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80240c:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802410:	75 14                	jne    802426 <alloc_block+0x2c3>
  802412:	83 ec 04             	sub    $0x4,%esp
  802415:	68 08 33 80 00       	push   $0x803308
  80241a:	6a 69                	push   $0x69
  80241c:	68 2b 33 80 00       	push   $0x80332b
  802421:	e8 2f 04 00 00       	call   802855 <_panic>
  802426:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802429:	48                   	dec    %eax
  80242a:	c1 e0 04             	shl    $0x4,%eax
  80242d:	05 60 40 80 00       	add    $0x804060,%eax
  802432:	8b 10                	mov    (%eax),%edx
  802434:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802437:	89 50 02             	mov    %edx,0x2(%eax)
  80243a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80243d:	8b 40 02             	mov    0x2(%eax),%eax
  802440:	85 c0                	test   %eax,%eax
  802442:	74 16                	je     80245a <alloc_block+0x2f7>
  802444:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802447:	48                   	dec    %eax
  802448:	c1 e0 04             	shl    $0x4,%eax
  80244b:	05 60 40 80 00       	add    $0x804060,%eax
  802450:	8b 00                	mov    (%eax),%eax
  802452:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802455:	89 50 06             	mov    %edx,0x6(%eax)
  802458:	eb 12                	jmp    80246c <alloc_block+0x309>
  80245a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80245d:	48                   	dec    %eax
  80245e:	c1 e0 04             	shl    $0x4,%eax
  802461:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802467:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80246a:	89 02                	mov    %eax,(%edx)
  80246c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80246f:	48                   	dec    %eax
  802470:	c1 e0 04             	shl    $0x4,%eax
  802473:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802479:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80247c:	89 02                	mov    %eax,(%edx)
  80247e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802481:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802488:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80248b:	48                   	dec    %eax
  80248c:	89 c2                	mov    %eax,%edx
  80248e:	c1 e2 04             	shl    $0x4,%edx
  802491:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802497:	8b 12                	mov    (%edx),%edx
  802499:	42                   	inc    %edx
  80249a:	c1 e0 04             	shl    $0x4,%eax
  80249d:	05 6c 40 80 00       	add    $0x80406c,%eax
  8024a2:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8024a4:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8024a8:	75 14                	jne    8024be <alloc_block+0x35b>
  8024aa:	83 ec 04             	sub    $0x4,%esp
  8024ad:	68 08 33 80 00       	push   $0x803308
  8024b2:	6a 6a                	push   $0x6a
  8024b4:	68 2b 33 80 00       	push   $0x80332b
  8024b9:	e8 97 03 00 00       	call   802855 <_panic>
  8024be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024c1:	48                   	dec    %eax
  8024c2:	c1 e0 04             	shl    $0x4,%eax
  8024c5:	05 60 40 80 00       	add    $0x804060,%eax
  8024ca:	8b 10                	mov    (%eax),%edx
  8024cc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024cf:	89 50 02             	mov    %edx,0x2(%eax)
  8024d2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024d5:	8b 40 02             	mov    0x2(%eax),%eax
  8024d8:	85 c0                	test   %eax,%eax
  8024da:	74 16                	je     8024f2 <alloc_block+0x38f>
  8024dc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024df:	48                   	dec    %eax
  8024e0:	c1 e0 04             	shl    $0x4,%eax
  8024e3:	05 60 40 80 00       	add    $0x804060,%eax
  8024e8:	8b 00                	mov    (%eax),%eax
  8024ea:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8024ed:	89 50 06             	mov    %edx,0x6(%eax)
  8024f0:	eb 12                	jmp    802504 <alloc_block+0x3a1>
  8024f2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024f5:	48                   	dec    %eax
  8024f6:	c1 e0 04             	shl    $0x4,%eax
  8024f9:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8024ff:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802502:	89 02                	mov    %eax,(%edx)
  802504:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802507:	48                   	dec    %eax
  802508:	c1 e0 04             	shl    $0x4,%eax
  80250b:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802511:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802514:	89 02                	mov    %eax,(%edx)
  802516:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802519:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802520:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802523:	48                   	dec    %eax
  802524:	89 c2                	mov    %eax,%edx
  802526:	c1 e2 04             	shl    $0x4,%edx
  802529:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80252f:	8b 12                	mov    (%edx),%edx
  802531:	42                   	inc    %edx
  802532:	c1 e0 04             	shl    $0x4,%eax
  802535:	05 6c 40 80 00       	add    $0x80406c,%eax
  80253a:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80253c:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80253f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802542:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802545:	0f 87 c5 fd ff ff    	ja     802310 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80254b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80254e:	c1 e0 04             	shl    $0x4,%eax
  802551:	05 60 40 80 00       	add    $0x804060,%eax
  802556:	8b 00                	mov    (%eax),%eax
  802558:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80255b:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80255f:	75 14                	jne    802575 <alloc_block+0x412>
  802561:	83 ec 04             	sub    $0x4,%esp
  802564:	68 43 33 80 00       	push   $0x803343
  802569:	6a 6e                	push   $0x6e
  80256b:	68 2b 33 80 00       	push   $0x80332b
  802570:	e8 e0 02 00 00       	call   802855 <_panic>
  802575:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802578:	8b 40 02             	mov    0x2(%eax),%eax
  80257b:	85 c0                	test   %eax,%eax
  80257d:	74 11                	je     802590 <alloc_block+0x42d>
  80257f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802582:	8b 40 02             	mov    0x2(%eax),%eax
  802585:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802588:	8b 52 06             	mov    0x6(%edx),%edx
  80258b:	89 50 06             	mov    %edx,0x6(%eax)
  80258e:	eb 14                	jmp    8025a4 <alloc_block+0x441>
  802590:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802593:	8b 40 06             	mov    0x6(%eax),%eax
  802596:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802599:	c1 e2 04             	shl    $0x4,%edx
  80259c:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8025a2:	89 02                	mov    %eax,(%edx)
  8025a4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025a7:	8b 40 06             	mov    0x6(%eax),%eax
  8025aa:	85 c0                	test   %eax,%eax
  8025ac:	74 11                	je     8025bf <alloc_block+0x45c>
  8025ae:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025b1:	8b 40 06             	mov    0x6(%eax),%eax
  8025b4:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8025b7:	8b 52 02             	mov    0x2(%edx),%edx
  8025ba:	89 50 02             	mov    %edx,0x2(%eax)
  8025bd:	eb 14                	jmp    8025d3 <alloc_block+0x470>
  8025bf:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025c2:	8b 40 02             	mov    0x2(%eax),%eax
  8025c5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8025c8:	c1 e2 04             	shl    $0x4,%edx
  8025cb:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8025d1:	89 02                	mov    %eax,(%edx)
  8025d3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025d6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8025dd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025e0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025ea:	c1 e0 04             	shl    $0x4,%eax
  8025ed:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025f2:	8b 00                	mov    (%eax),%eax
  8025f4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8025f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025fa:	c1 e0 04             	shl    $0x4,%eax
  8025fd:	05 6c 40 80 00       	add    $0x80406c,%eax
  802602:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802604:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802607:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80260b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80260e:	83 c0 0a             	add    $0xa,%eax
  802611:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802614:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802617:	c9                   	leave  
  802618:	c3                   	ret    

00802619 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802619:	55                   	push   %ebp
  80261a:	89 e5                	mov    %esp,%ebp
  80261c:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80261f:	8b 45 08             	mov    0x8(%ebp),%eax
  802622:	83 e8 0a             	sub    $0xa,%eax
  802625:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802628:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80262b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80262e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802631:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802635:	e9 1a 01 00 00       	jmp    802754 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80263a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80263d:	83 c0 0a             	add    $0xa,%eax
  802640:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802643:	ff 75 ec             	pushl  -0x14(%ebp)
  802646:	e8 e8 fa ff ff       	call   802133 <get_block_size>
  80264b:	83 c4 04             	add    $0x4,%esp
  80264e:	33 45 f4             	xor    -0xc(%ebp),%eax
  802651:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802654:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802657:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80265a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80265d:	8a 40 01             	mov    0x1(%eax),%al
  802660:	3c 01                	cmp    $0x1,%al
  802662:	0f 85 f9 00 00 00    	jne    802761 <free_block+0x148>
  802668:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80266b:	8a 10                	mov    (%eax),%dl
  80266d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802670:	8a 00                	mov    (%eax),%al
  802672:	38 c2                	cmp    %al,%dl
  802674:	0f 85 e7 00 00 00    	jne    802761 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80267a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80267d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802680:	73 06                	jae    802688 <free_block+0x6f>
  802682:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802685:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802688:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80268c:	75 17                	jne    8026a5 <free_block+0x8c>
  80268e:	83 ec 04             	sub    $0x4,%esp
  802691:	68 43 33 80 00       	push   $0x803343
  802696:	68 83 00 00 00       	push   $0x83
  80269b:	68 2b 33 80 00       	push   $0x80332b
  8026a0:	e8 b0 01 00 00       	call   802855 <_panic>
  8026a5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026a8:	8b 40 02             	mov    0x2(%eax),%eax
  8026ab:	85 c0                	test   %eax,%eax
  8026ad:	74 11                	je     8026c0 <free_block+0xa7>
  8026af:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026b2:	8b 40 02             	mov    0x2(%eax),%eax
  8026b5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8026b8:	8b 52 06             	mov    0x6(%edx),%edx
  8026bb:	89 50 06             	mov    %edx,0x6(%eax)
  8026be:	eb 19                	jmp    8026d9 <free_block+0xc0>
  8026c0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026c3:	8a 00                	mov    (%eax),%al
  8026c5:	0f b6 d0             	movzbl %al,%edx
  8026c8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026cb:	8b 40 06             	mov    0x6(%eax),%eax
  8026ce:	c1 e2 04             	shl    $0x4,%edx
  8026d1:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8026d7:	89 02                	mov    %eax,(%edx)
  8026d9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026dc:	8b 40 06             	mov    0x6(%eax),%eax
  8026df:	85 c0                	test   %eax,%eax
  8026e1:	74 11                	je     8026f4 <free_block+0xdb>
  8026e3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026e6:	8b 40 06             	mov    0x6(%eax),%eax
  8026e9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8026ec:	8b 52 02             	mov    0x2(%edx),%edx
  8026ef:	89 50 02             	mov    %edx,0x2(%eax)
  8026f2:	eb 19                	jmp    80270d <free_block+0xf4>
  8026f4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026f7:	8a 00                	mov    (%eax),%al
  8026f9:	0f b6 d0             	movzbl %al,%edx
  8026fc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026ff:	8b 40 02             	mov    0x2(%eax),%eax
  802702:	c1 e2 04             	shl    $0x4,%edx
  802705:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80270b:	89 02                	mov    %eax,(%edx)
  80270d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802710:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802717:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80271a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802721:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802724:	8a 00                	mov    (%eax),%al
  802726:	0f b6 c0             	movzbl %al,%eax
  802729:	89 c2                	mov    %eax,%edx
  80272b:	c1 e2 04             	shl    $0x4,%edx
  80272e:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802734:	8b 12                	mov    (%edx),%edx
  802736:	4a                   	dec    %edx
  802737:	c1 e0 04             	shl    $0x4,%eax
  80273a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80273f:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802741:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802744:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802747:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80274a:	8a 00                	mov    (%eax),%al
  80274c:	8d 50 01             	lea    0x1(%eax),%edx
  80274f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802752:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802754:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802757:	8a 00                	mov    (%eax),%al
  802759:	3c 0b                	cmp    $0xb,%al
  80275b:	0f 86 d9 fe ff ff    	jbe    80263a <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802761:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802764:	8a 00                	mov    (%eax),%al
  802766:	3c 0b                	cmp    $0xb,%al
  802768:	76 1c                	jbe    802786 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80276a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80276d:	83 c0 0a             	add    $0xa,%eax
  802770:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802773:	83 ec 0c             	sub    $0xc,%esp
  802776:	ff 75 e0             	pushl  -0x20(%ebp)
  802779:	e8 b9 ed ff ff       	call   801537 <delete_buddy_space>
  80277e:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802781:	e9 af 00 00 00       	jmp    802835 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802786:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80278a:	75 17                	jne    8027a3 <free_block+0x18a>
  80278c:	83 ec 04             	sub    $0x4,%esp
  80278f:	68 08 33 80 00       	push   $0x803308
  802794:	68 8d 00 00 00       	push   $0x8d
  802799:	68 2b 33 80 00       	push   $0x80332b
  80279e:	e8 b2 00 00 00       	call   802855 <_panic>
  8027a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027a6:	8a 00                	mov    (%eax),%al
  8027a8:	0f b6 c0             	movzbl %al,%eax
  8027ab:	c1 e0 04             	shl    $0x4,%eax
  8027ae:	05 60 40 80 00       	add    $0x804060,%eax
  8027b3:	8b 10                	mov    (%eax),%edx
  8027b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027b8:	89 50 02             	mov    %edx,0x2(%eax)
  8027bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027be:	8b 40 02             	mov    0x2(%eax),%eax
  8027c1:	85 c0                	test   %eax,%eax
  8027c3:	74 1a                	je     8027df <free_block+0x1c6>
  8027c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027c8:	8a 00                	mov    (%eax),%al
  8027ca:	0f b6 c0             	movzbl %al,%eax
  8027cd:	c1 e0 04             	shl    $0x4,%eax
  8027d0:	05 60 40 80 00       	add    $0x804060,%eax
  8027d5:	8b 00                	mov    (%eax),%eax
  8027d7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8027da:	89 50 06             	mov    %edx,0x6(%eax)
  8027dd:	eb 16                	jmp    8027f5 <free_block+0x1dc>
  8027df:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027e2:	8a 00                	mov    (%eax),%al
  8027e4:	0f b6 c0             	movzbl %al,%eax
  8027e7:	c1 e0 04             	shl    $0x4,%eax
  8027ea:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8027f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027f3:	89 02                	mov    %eax,(%edx)
  8027f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027f8:	8a 00                	mov    (%eax),%al
  8027fa:	0f b6 c0             	movzbl %al,%eax
  8027fd:	c1 e0 04             	shl    $0x4,%eax
  802800:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802806:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802809:	89 02                	mov    %eax,(%edx)
  80280b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80280e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802815:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802818:	8a 00                	mov    (%eax),%al
  80281a:	0f b6 c0             	movzbl %al,%eax
  80281d:	89 c2                	mov    %eax,%edx
  80281f:	c1 e2 04             	shl    $0x4,%edx
  802822:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802828:	8b 12                	mov    (%edx),%edx
  80282a:	42                   	inc    %edx
  80282b:	c1 e0 04             	shl    $0x4,%eax
  80282e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802833:	89 10                	mov    %edx,(%eax)
}
  802835:	90                   	nop
  802836:	c9                   	leave  
  802837:	c3                   	ret    

00802838 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802838:	55                   	push   %ebp
  802839:	89 e5                	mov    %esp,%ebp
  80283b:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80283e:	83 ec 04             	sub    $0x4,%esp
  802841:	68 64 33 80 00       	push   $0x803364
  802846:	68 9c 00 00 00       	push   $0x9c
  80284b:	68 2b 33 80 00       	push   $0x80332b
  802850:	e8 00 00 00 00       	call   802855 <_panic>

00802855 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802855:	55                   	push   %ebp
  802856:	89 e5                	mov    %esp,%ebp
  802858:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80285b:	8d 45 10             	lea    0x10(%ebp),%eax
  80285e:	83 c0 04             	add    $0x4,%eax
  802861:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802864:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802869:	85 c0                	test   %eax,%eax
  80286b:	74 16                	je     802883 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80286d:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802872:	83 ec 08             	sub    $0x8,%esp
  802875:	50                   	push   %eax
  802876:	68 88 33 80 00       	push   $0x803388
  80287b:	e8 f8 db ff ff       	call   800478 <cprintf>
  802880:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802883:	a1 04 40 80 00       	mov    0x804004,%eax
  802888:	83 ec 0c             	sub    $0xc,%esp
  80288b:	ff 75 0c             	pushl  0xc(%ebp)
  80288e:	ff 75 08             	pushl  0x8(%ebp)
  802891:	50                   	push   %eax
  802892:	68 90 33 80 00       	push   $0x803390
  802897:	6a 74                	push   $0x74
  802899:	e8 07 dc ff ff       	call   8004a5 <cprintf_colored>
  80289e:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8028a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8028a4:	83 ec 08             	sub    $0x8,%esp
  8028a7:	ff 75 f4             	pushl  -0xc(%ebp)
  8028aa:	50                   	push   %eax
  8028ab:	e8 59 db ff ff       	call   800409 <vcprintf>
  8028b0:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8028b3:	83 ec 08             	sub    $0x8,%esp
  8028b6:	6a 00                	push   $0x0
  8028b8:	68 b8 33 80 00       	push   $0x8033b8
  8028bd:	e8 47 db ff ff       	call   800409 <vcprintf>
  8028c2:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8028c5:	e8 c0 da ff ff       	call   80038a <exit>

	// should not return here
	while (1) ;
  8028ca:	eb fe                	jmp    8028ca <_panic+0x75>

008028cc <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8028cc:	55                   	push   %ebp
  8028cd:	89 e5                	mov    %esp,%ebp
  8028cf:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8028d2:	a1 20 40 80 00       	mov    0x804020,%eax
  8028d7:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8028dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028e0:	39 c2                	cmp    %eax,%edx
  8028e2:	74 14                	je     8028f8 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8028e4:	83 ec 04             	sub    $0x4,%esp
  8028e7:	68 bc 33 80 00       	push   $0x8033bc
  8028ec:	6a 26                	push   $0x26
  8028ee:	68 08 34 80 00       	push   $0x803408
  8028f3:	e8 5d ff ff ff       	call   802855 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8028f8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8028ff:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802906:	e9 c5 00 00 00       	jmp    8029d0 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80290b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80290e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802915:	8b 45 08             	mov    0x8(%ebp),%eax
  802918:	01 d0                	add    %edx,%eax
  80291a:	8b 00                	mov    (%eax),%eax
  80291c:	85 c0                	test   %eax,%eax
  80291e:	75 08                	jne    802928 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802920:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802923:	e9 a5 00 00 00       	jmp    8029cd <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802928:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80292f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802936:	eb 69                	jmp    8029a1 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802938:	a1 20 40 80 00       	mov    0x804020,%eax
  80293d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802943:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802946:	89 d0                	mov    %edx,%eax
  802948:	01 c0                	add    %eax,%eax
  80294a:	01 d0                	add    %edx,%eax
  80294c:	c1 e0 03             	shl    $0x3,%eax
  80294f:	01 c8                	add    %ecx,%eax
  802951:	8a 40 04             	mov    0x4(%eax),%al
  802954:	84 c0                	test   %al,%al
  802956:	75 46                	jne    80299e <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802958:	a1 20 40 80 00       	mov    0x804020,%eax
  80295d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802963:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802966:	89 d0                	mov    %edx,%eax
  802968:	01 c0                	add    %eax,%eax
  80296a:	01 d0                	add    %edx,%eax
  80296c:	c1 e0 03             	shl    $0x3,%eax
  80296f:	01 c8                	add    %ecx,%eax
  802971:	8b 00                	mov    (%eax),%eax
  802973:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802976:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802979:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80297e:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802980:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802983:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80298a:	8b 45 08             	mov    0x8(%ebp),%eax
  80298d:	01 c8                	add    %ecx,%eax
  80298f:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802991:	39 c2                	cmp    %eax,%edx
  802993:	75 09                	jne    80299e <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802995:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80299c:	eb 15                	jmp    8029b3 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80299e:	ff 45 e8             	incl   -0x18(%ebp)
  8029a1:	a1 20 40 80 00       	mov    0x804020,%eax
  8029a6:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8029ac:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029af:	39 c2                	cmp    %eax,%edx
  8029b1:	77 85                	ja     802938 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8029b3:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8029b7:	75 14                	jne    8029cd <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8029b9:	83 ec 04             	sub    $0x4,%esp
  8029bc:	68 14 34 80 00       	push   $0x803414
  8029c1:	6a 3a                	push   $0x3a
  8029c3:	68 08 34 80 00       	push   $0x803408
  8029c8:	e8 88 fe ff ff       	call   802855 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8029cd:	ff 45 f0             	incl   -0x10(%ebp)
  8029d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d3:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8029d6:	0f 8c 2f ff ff ff    	jl     80290b <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8029dc:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8029e3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8029ea:	eb 26                	jmp    802a12 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8029ec:	a1 20 40 80 00       	mov    0x804020,%eax
  8029f1:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8029f7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8029fa:	89 d0                	mov    %edx,%eax
  8029fc:	01 c0                	add    %eax,%eax
  8029fe:	01 d0                	add    %edx,%eax
  802a00:	c1 e0 03             	shl    $0x3,%eax
  802a03:	01 c8                	add    %ecx,%eax
  802a05:	8a 40 04             	mov    0x4(%eax),%al
  802a08:	3c 01                	cmp    $0x1,%al
  802a0a:	75 03                	jne    802a0f <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802a0c:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802a0f:	ff 45 e0             	incl   -0x20(%ebp)
  802a12:	a1 20 40 80 00       	mov    0x804020,%eax
  802a17:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802a1d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a20:	39 c2                	cmp    %eax,%edx
  802a22:	77 c8                	ja     8029ec <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802a24:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a27:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802a2a:	74 14                	je     802a40 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802a2c:	83 ec 04             	sub    $0x4,%esp
  802a2f:	68 68 34 80 00       	push   $0x803468
  802a34:	6a 44                	push   $0x44
  802a36:	68 08 34 80 00       	push   $0x803408
  802a3b:	e8 15 fe ff ff       	call   802855 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802a40:	90                   	nop
  802a41:	c9                   	leave  
  802a42:	c3                   	ret    
  802a43:	90                   	nop

00802a44 <__udivdi3>:
  802a44:	55                   	push   %ebp
  802a45:	57                   	push   %edi
  802a46:	56                   	push   %esi
  802a47:	53                   	push   %ebx
  802a48:	83 ec 1c             	sub    $0x1c,%esp
  802a4b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802a4f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802a53:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802a57:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802a5b:	89 ca                	mov    %ecx,%edx
  802a5d:	89 f8                	mov    %edi,%eax
  802a5f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802a63:	85 f6                	test   %esi,%esi
  802a65:	75 2d                	jne    802a94 <__udivdi3+0x50>
  802a67:	39 cf                	cmp    %ecx,%edi
  802a69:	77 65                	ja     802ad0 <__udivdi3+0x8c>
  802a6b:	89 fd                	mov    %edi,%ebp
  802a6d:	85 ff                	test   %edi,%edi
  802a6f:	75 0b                	jne    802a7c <__udivdi3+0x38>
  802a71:	b8 01 00 00 00       	mov    $0x1,%eax
  802a76:	31 d2                	xor    %edx,%edx
  802a78:	f7 f7                	div    %edi
  802a7a:	89 c5                	mov    %eax,%ebp
  802a7c:	31 d2                	xor    %edx,%edx
  802a7e:	89 c8                	mov    %ecx,%eax
  802a80:	f7 f5                	div    %ebp
  802a82:	89 c1                	mov    %eax,%ecx
  802a84:	89 d8                	mov    %ebx,%eax
  802a86:	f7 f5                	div    %ebp
  802a88:	89 cf                	mov    %ecx,%edi
  802a8a:	89 fa                	mov    %edi,%edx
  802a8c:	83 c4 1c             	add    $0x1c,%esp
  802a8f:	5b                   	pop    %ebx
  802a90:	5e                   	pop    %esi
  802a91:	5f                   	pop    %edi
  802a92:	5d                   	pop    %ebp
  802a93:	c3                   	ret    
  802a94:	39 ce                	cmp    %ecx,%esi
  802a96:	77 28                	ja     802ac0 <__udivdi3+0x7c>
  802a98:	0f bd fe             	bsr    %esi,%edi
  802a9b:	83 f7 1f             	xor    $0x1f,%edi
  802a9e:	75 40                	jne    802ae0 <__udivdi3+0x9c>
  802aa0:	39 ce                	cmp    %ecx,%esi
  802aa2:	72 0a                	jb     802aae <__udivdi3+0x6a>
  802aa4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802aa8:	0f 87 9e 00 00 00    	ja     802b4c <__udivdi3+0x108>
  802aae:	b8 01 00 00 00       	mov    $0x1,%eax
  802ab3:	89 fa                	mov    %edi,%edx
  802ab5:	83 c4 1c             	add    $0x1c,%esp
  802ab8:	5b                   	pop    %ebx
  802ab9:	5e                   	pop    %esi
  802aba:	5f                   	pop    %edi
  802abb:	5d                   	pop    %ebp
  802abc:	c3                   	ret    
  802abd:	8d 76 00             	lea    0x0(%esi),%esi
  802ac0:	31 ff                	xor    %edi,%edi
  802ac2:	31 c0                	xor    %eax,%eax
  802ac4:	89 fa                	mov    %edi,%edx
  802ac6:	83 c4 1c             	add    $0x1c,%esp
  802ac9:	5b                   	pop    %ebx
  802aca:	5e                   	pop    %esi
  802acb:	5f                   	pop    %edi
  802acc:	5d                   	pop    %ebp
  802acd:	c3                   	ret    
  802ace:	66 90                	xchg   %ax,%ax
  802ad0:	89 d8                	mov    %ebx,%eax
  802ad2:	f7 f7                	div    %edi
  802ad4:	31 ff                	xor    %edi,%edi
  802ad6:	89 fa                	mov    %edi,%edx
  802ad8:	83 c4 1c             	add    $0x1c,%esp
  802adb:	5b                   	pop    %ebx
  802adc:	5e                   	pop    %esi
  802add:	5f                   	pop    %edi
  802ade:	5d                   	pop    %ebp
  802adf:	c3                   	ret    
  802ae0:	bd 20 00 00 00       	mov    $0x20,%ebp
  802ae5:	89 eb                	mov    %ebp,%ebx
  802ae7:	29 fb                	sub    %edi,%ebx
  802ae9:	89 f9                	mov    %edi,%ecx
  802aeb:	d3 e6                	shl    %cl,%esi
  802aed:	89 c5                	mov    %eax,%ebp
  802aef:	88 d9                	mov    %bl,%cl
  802af1:	d3 ed                	shr    %cl,%ebp
  802af3:	89 e9                	mov    %ebp,%ecx
  802af5:	09 f1                	or     %esi,%ecx
  802af7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802afb:	89 f9                	mov    %edi,%ecx
  802afd:	d3 e0                	shl    %cl,%eax
  802aff:	89 c5                	mov    %eax,%ebp
  802b01:	89 d6                	mov    %edx,%esi
  802b03:	88 d9                	mov    %bl,%cl
  802b05:	d3 ee                	shr    %cl,%esi
  802b07:	89 f9                	mov    %edi,%ecx
  802b09:	d3 e2                	shl    %cl,%edx
  802b0b:	8b 44 24 08          	mov    0x8(%esp),%eax
  802b0f:	88 d9                	mov    %bl,%cl
  802b11:	d3 e8                	shr    %cl,%eax
  802b13:	09 c2                	or     %eax,%edx
  802b15:	89 d0                	mov    %edx,%eax
  802b17:	89 f2                	mov    %esi,%edx
  802b19:	f7 74 24 0c          	divl   0xc(%esp)
  802b1d:	89 d6                	mov    %edx,%esi
  802b1f:	89 c3                	mov    %eax,%ebx
  802b21:	f7 e5                	mul    %ebp
  802b23:	39 d6                	cmp    %edx,%esi
  802b25:	72 19                	jb     802b40 <__udivdi3+0xfc>
  802b27:	74 0b                	je     802b34 <__udivdi3+0xf0>
  802b29:	89 d8                	mov    %ebx,%eax
  802b2b:	31 ff                	xor    %edi,%edi
  802b2d:	e9 58 ff ff ff       	jmp    802a8a <__udivdi3+0x46>
  802b32:	66 90                	xchg   %ax,%ax
  802b34:	8b 54 24 08          	mov    0x8(%esp),%edx
  802b38:	89 f9                	mov    %edi,%ecx
  802b3a:	d3 e2                	shl    %cl,%edx
  802b3c:	39 c2                	cmp    %eax,%edx
  802b3e:	73 e9                	jae    802b29 <__udivdi3+0xe5>
  802b40:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802b43:	31 ff                	xor    %edi,%edi
  802b45:	e9 40 ff ff ff       	jmp    802a8a <__udivdi3+0x46>
  802b4a:	66 90                	xchg   %ax,%ax
  802b4c:	31 c0                	xor    %eax,%eax
  802b4e:	e9 37 ff ff ff       	jmp    802a8a <__udivdi3+0x46>
  802b53:	90                   	nop

00802b54 <__umoddi3>:
  802b54:	55                   	push   %ebp
  802b55:	57                   	push   %edi
  802b56:	56                   	push   %esi
  802b57:	53                   	push   %ebx
  802b58:	83 ec 1c             	sub    $0x1c,%esp
  802b5b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802b5f:	8b 74 24 34          	mov    0x34(%esp),%esi
  802b63:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802b67:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802b6b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802b6f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802b73:	89 f3                	mov    %esi,%ebx
  802b75:	89 fa                	mov    %edi,%edx
  802b77:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802b7b:	89 34 24             	mov    %esi,(%esp)
  802b7e:	85 c0                	test   %eax,%eax
  802b80:	75 1a                	jne    802b9c <__umoddi3+0x48>
  802b82:	39 f7                	cmp    %esi,%edi
  802b84:	0f 86 a2 00 00 00    	jbe    802c2c <__umoddi3+0xd8>
  802b8a:	89 c8                	mov    %ecx,%eax
  802b8c:	89 f2                	mov    %esi,%edx
  802b8e:	f7 f7                	div    %edi
  802b90:	89 d0                	mov    %edx,%eax
  802b92:	31 d2                	xor    %edx,%edx
  802b94:	83 c4 1c             	add    $0x1c,%esp
  802b97:	5b                   	pop    %ebx
  802b98:	5e                   	pop    %esi
  802b99:	5f                   	pop    %edi
  802b9a:	5d                   	pop    %ebp
  802b9b:	c3                   	ret    
  802b9c:	39 f0                	cmp    %esi,%eax
  802b9e:	0f 87 ac 00 00 00    	ja     802c50 <__umoddi3+0xfc>
  802ba4:	0f bd e8             	bsr    %eax,%ebp
  802ba7:	83 f5 1f             	xor    $0x1f,%ebp
  802baa:	0f 84 ac 00 00 00    	je     802c5c <__umoddi3+0x108>
  802bb0:	bf 20 00 00 00       	mov    $0x20,%edi
  802bb5:	29 ef                	sub    %ebp,%edi
  802bb7:	89 fe                	mov    %edi,%esi
  802bb9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802bbd:	89 e9                	mov    %ebp,%ecx
  802bbf:	d3 e0                	shl    %cl,%eax
  802bc1:	89 d7                	mov    %edx,%edi
  802bc3:	89 f1                	mov    %esi,%ecx
  802bc5:	d3 ef                	shr    %cl,%edi
  802bc7:	09 c7                	or     %eax,%edi
  802bc9:	89 e9                	mov    %ebp,%ecx
  802bcb:	d3 e2                	shl    %cl,%edx
  802bcd:	89 14 24             	mov    %edx,(%esp)
  802bd0:	89 d8                	mov    %ebx,%eax
  802bd2:	d3 e0                	shl    %cl,%eax
  802bd4:	89 c2                	mov    %eax,%edx
  802bd6:	8b 44 24 08          	mov    0x8(%esp),%eax
  802bda:	d3 e0                	shl    %cl,%eax
  802bdc:	89 44 24 04          	mov    %eax,0x4(%esp)
  802be0:	8b 44 24 08          	mov    0x8(%esp),%eax
  802be4:	89 f1                	mov    %esi,%ecx
  802be6:	d3 e8                	shr    %cl,%eax
  802be8:	09 d0                	or     %edx,%eax
  802bea:	d3 eb                	shr    %cl,%ebx
  802bec:	89 da                	mov    %ebx,%edx
  802bee:	f7 f7                	div    %edi
  802bf0:	89 d3                	mov    %edx,%ebx
  802bf2:	f7 24 24             	mull   (%esp)
  802bf5:	89 c6                	mov    %eax,%esi
  802bf7:	89 d1                	mov    %edx,%ecx
  802bf9:	39 d3                	cmp    %edx,%ebx
  802bfb:	0f 82 87 00 00 00    	jb     802c88 <__umoddi3+0x134>
  802c01:	0f 84 91 00 00 00    	je     802c98 <__umoddi3+0x144>
  802c07:	8b 54 24 04          	mov    0x4(%esp),%edx
  802c0b:	29 f2                	sub    %esi,%edx
  802c0d:	19 cb                	sbb    %ecx,%ebx
  802c0f:	89 d8                	mov    %ebx,%eax
  802c11:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802c15:	d3 e0                	shl    %cl,%eax
  802c17:	89 e9                	mov    %ebp,%ecx
  802c19:	d3 ea                	shr    %cl,%edx
  802c1b:	09 d0                	or     %edx,%eax
  802c1d:	89 e9                	mov    %ebp,%ecx
  802c1f:	d3 eb                	shr    %cl,%ebx
  802c21:	89 da                	mov    %ebx,%edx
  802c23:	83 c4 1c             	add    $0x1c,%esp
  802c26:	5b                   	pop    %ebx
  802c27:	5e                   	pop    %esi
  802c28:	5f                   	pop    %edi
  802c29:	5d                   	pop    %ebp
  802c2a:	c3                   	ret    
  802c2b:	90                   	nop
  802c2c:	89 fd                	mov    %edi,%ebp
  802c2e:	85 ff                	test   %edi,%edi
  802c30:	75 0b                	jne    802c3d <__umoddi3+0xe9>
  802c32:	b8 01 00 00 00       	mov    $0x1,%eax
  802c37:	31 d2                	xor    %edx,%edx
  802c39:	f7 f7                	div    %edi
  802c3b:	89 c5                	mov    %eax,%ebp
  802c3d:	89 f0                	mov    %esi,%eax
  802c3f:	31 d2                	xor    %edx,%edx
  802c41:	f7 f5                	div    %ebp
  802c43:	89 c8                	mov    %ecx,%eax
  802c45:	f7 f5                	div    %ebp
  802c47:	89 d0                	mov    %edx,%eax
  802c49:	e9 44 ff ff ff       	jmp    802b92 <__umoddi3+0x3e>
  802c4e:	66 90                	xchg   %ax,%ax
  802c50:	89 c8                	mov    %ecx,%eax
  802c52:	89 f2                	mov    %esi,%edx
  802c54:	83 c4 1c             	add    $0x1c,%esp
  802c57:	5b                   	pop    %ebx
  802c58:	5e                   	pop    %esi
  802c59:	5f                   	pop    %edi
  802c5a:	5d                   	pop    %ebp
  802c5b:	c3                   	ret    
  802c5c:	3b 04 24             	cmp    (%esp),%eax
  802c5f:	72 06                	jb     802c67 <__umoddi3+0x113>
  802c61:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802c65:	77 0f                	ja     802c76 <__umoddi3+0x122>
  802c67:	89 f2                	mov    %esi,%edx
  802c69:	29 f9                	sub    %edi,%ecx
  802c6b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802c6f:	89 14 24             	mov    %edx,(%esp)
  802c72:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802c76:	8b 44 24 04          	mov    0x4(%esp),%eax
  802c7a:	8b 14 24             	mov    (%esp),%edx
  802c7d:	83 c4 1c             	add    $0x1c,%esp
  802c80:	5b                   	pop    %ebx
  802c81:	5e                   	pop    %esi
  802c82:	5f                   	pop    %edi
  802c83:	5d                   	pop    %ebp
  802c84:	c3                   	ret    
  802c85:	8d 76 00             	lea    0x0(%esi),%esi
  802c88:	2b 04 24             	sub    (%esp),%eax
  802c8b:	19 fa                	sbb    %edi,%edx
  802c8d:	89 d1                	mov    %edx,%ecx
  802c8f:	89 c6                	mov    %eax,%esi
  802c91:	e9 71 ff ff ff       	jmp    802c07 <__umoddi3+0xb3>
  802c96:	66 90                	xchg   %ax,%ax
  802c98:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802c9c:	72 ea                	jb     802c88 <__umoddi3+0x134>
  802c9e:	89 d9                	mov    %ebx,%ecx
  802ca0:	e9 62 ff ff ff       	jmp    802c07 <__umoddi3+0xb3>
