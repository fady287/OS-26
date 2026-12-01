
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
  80004b:	e8 1b 15 00 00       	call   80156b <malloc>
  800050:	83 c4 10             	add    $0x10,%esp
  800053:	89 45 ec             	mov    %eax,-0x14(%ebp)
	atomic_cprintf("x allocated at %x\n",x);
  800056:	83 ec 08             	sub    $0x8,%esp
  800059:	ff 75 ec             	pushl  -0x14(%ebp)
  80005c:	68 c0 2c 80 00       	push   $0x802cc0
  800061:	e8 85 04 00 00       	call   8004eb <atomic_cprintf>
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
  8000be:	e8 28 04 00 00       	call   8004eb <atomic_cprintf>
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
  8000d7:	e8 d5 16 00 00       	call   8017b1 <free>
  8000dc:	83 c4 10             	add    $0x10,%esp

	x = malloc(sizeof(unsigned char)*size) ;
  8000df:	83 ec 0c             	sub    $0xc,%esp
  8000e2:	ff 75 f0             	pushl  -0x10(%ebp)
  8000e5:	e8 81 14 00 00       	call   80156b <malloc>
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
  800114:	e8 d2 03 00 00       	call   8004eb <atomic_cprintf>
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
  80012d:	e8 7f 16 00 00       	call   8017b1 <free>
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
  800144:	e8 d5 1c 00 00       	call   801e1e <sys_getenvindex>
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
  8001a9:	0f 84 b8 01 00 00    	je     800367 <libmain+0x22f>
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
  8001ed:	e8 2c 1e 00 00       	call   80201e <sys_utilities>
  8001f2:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001f5:	e8 ac 19 00 00       	call   801ba6 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001fa:	83 ec 0c             	sub    $0xc,%esp
  8001fd:	68 f8 2c 80 00       	push   $0x802cf8
  800202:	e8 72 02 00 00       	call   800479 <cprintf>
  800207:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80020a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80020d:	85 c0                	test   %eax,%eax
  80020f:	74 58                	je     800269 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800211:	e8 26 1e 00 00       	call   80203c <sys_get_optimal_num_faults>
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
  80024c:	e8 cd 1d 00 00       	call   80201e <sys_utilities>
  800251:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800254:	83 ec 08             	sub    $0x8,%esp
  800257:	ff 75 dc             	pushl  -0x24(%ebp)
  80025a:	68 20 2d 80 00       	push   $0x802d20
  80025f:	e8 15 02 00 00       	call   800479 <cprintf>
  800264:	83 c4 10             	add    $0x10,%esp
  800267:	eb 59                	jmp    8002c2 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800269:	a1 20 40 80 00       	mov    0x804020,%eax
  80026e:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800274:	a1 20 40 80 00       	mov    0x804020,%eax
  800279:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80027f:	83 ec 04             	sub    $0x4,%esp
  800282:	52                   	push   %edx
  800283:	50                   	push   %eax
  800284:	68 44 2d 80 00       	push   $0x802d44
  800289:	e8 eb 01 00 00       	call   800479 <cprintf>
  80028e:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800291:	a1 20 40 80 00       	mov    0x804020,%eax
  800296:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80029c:	a1 20 40 80 00       	mov    0x804020,%eax
  8002a1:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8002a7:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ac:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002b2:	51                   	push   %ecx
  8002b3:	52                   	push   %edx
  8002b4:	50                   	push   %eax
  8002b5:	68 6c 2d 80 00       	push   $0x802d6c
  8002ba:	e8 ba 01 00 00       	call   800479 <cprintf>
  8002bf:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8002c2:	a1 20 40 80 00       	mov    0x804020,%eax
  8002c7:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8002cd:	83 ec 08             	sub    $0x8,%esp
  8002d0:	50                   	push   %eax
  8002d1:	68 c4 2d 80 00       	push   $0x802dc4
  8002d6:	e8 9e 01 00 00       	call   800479 <cprintf>
  8002db:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8002de:	83 ec 0c             	sub    $0xc,%esp
  8002e1:	68 d8 2d 80 00       	push   $0x802dd8
  8002e6:	e8 8e 01 00 00       	call   800479 <cprintf>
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
  800310:	68 ef 2d 80 00       	push   $0x802def
  800315:	e8 5f 01 00 00       	call   800479 <cprintf>
  80031a:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80031d:	ff 45 e4             	incl   -0x1c(%ebp)
  800320:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800324:	7e d1                	jle    8002f7 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800326:	83 ec 0c             	sub    $0xc,%esp
  800329:	68 fe 2d 80 00       	push   $0x802dfe
  80032e:	e8 46 01 00 00       	call   800479 <cprintf>
  800333:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800336:	a1 20 40 80 00       	mov    0x804020,%eax
  80033b:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800341:	83 ec 08             	sub    $0x8,%esp
  800344:	50                   	push   %eax
  800345:	68 02 2e 80 00       	push   $0x802e02
  80034a:	e8 2a 01 00 00       	call   800479 <cprintf>
  80034f:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800352:	83 ec 0c             	sub    $0xc,%esp
  800355:	68 f8 2c 80 00       	push   $0x802cf8
  80035a:	e8 1a 01 00 00       	call   800479 <cprintf>
  80035f:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800362:	e8 59 18 00 00       	call   801bc0 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800367:	e8 1f 00 00 00       	call   80038b <exit>
}
  80036c:	90                   	nop
  80036d:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800370:	5b                   	pop    %ebx
  800371:	5e                   	pop    %esi
  800372:	5f                   	pop    %edi
  800373:	5d                   	pop    %ebp
  800374:	c3                   	ret    

00800375 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800375:	55                   	push   %ebp
  800376:	89 e5                	mov    %esp,%ebp
  800378:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80037b:	83 ec 0c             	sub    $0xc,%esp
  80037e:	6a 00                	push   $0x0
  800380:	e8 65 1a 00 00       	call   801dea <sys_destroy_env>
  800385:	83 c4 10             	add    $0x10,%esp
}
  800388:	90                   	nop
  800389:	c9                   	leave  
  80038a:	c3                   	ret    

0080038b <exit>:

void
exit(void)
{
  80038b:	55                   	push   %ebp
  80038c:	89 e5                	mov    %esp,%ebp
  80038e:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800391:	e8 ba 1a 00 00       	call   801e50 <sys_exit_env>
}
  800396:	90                   	nop
  800397:	c9                   	leave  
  800398:	c3                   	ret    

00800399 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800399:	55                   	push   %ebp
  80039a:	89 e5                	mov    %esp,%ebp
  80039c:	53                   	push   %ebx
  80039d:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8003a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a3:	8b 00                	mov    (%eax),%eax
  8003a5:	8d 48 01             	lea    0x1(%eax),%ecx
  8003a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003ab:	89 0a                	mov    %ecx,(%edx)
  8003ad:	8b 55 08             	mov    0x8(%ebp),%edx
  8003b0:	88 d1                	mov    %dl,%cl
  8003b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003b5:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8003b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003bc:	8b 00                	mov    (%eax),%eax
  8003be:	3d ff 00 00 00       	cmp    $0xff,%eax
  8003c3:	75 30                	jne    8003f5 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8003c5:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  8003cb:	a0 40 40 80 00       	mov    0x804040,%al
  8003d0:	0f b6 c0             	movzbl %al,%eax
  8003d3:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003d6:	8b 09                	mov    (%ecx),%ecx
  8003d8:	89 cb                	mov    %ecx,%ebx
  8003da:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003dd:	83 c1 08             	add    $0x8,%ecx
  8003e0:	52                   	push   %edx
  8003e1:	50                   	push   %eax
  8003e2:	53                   	push   %ebx
  8003e3:	51                   	push   %ecx
  8003e4:	e8 79 17 00 00       	call   801b62 <sys_cputs>
  8003e9:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8003ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003ef:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003f8:	8b 40 04             	mov    0x4(%eax),%eax
  8003fb:	8d 50 01             	lea    0x1(%eax),%edx
  8003fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800401:	89 50 04             	mov    %edx,0x4(%eax)
}
  800404:	90                   	nop
  800405:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800408:	c9                   	leave  
  800409:	c3                   	ret    

0080040a <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80040a:	55                   	push   %ebp
  80040b:	89 e5                	mov    %esp,%ebp
  80040d:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800413:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80041a:	00 00 00 
	b.cnt = 0;
  80041d:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800424:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800427:	ff 75 0c             	pushl  0xc(%ebp)
  80042a:	ff 75 08             	pushl  0x8(%ebp)
  80042d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800433:	50                   	push   %eax
  800434:	68 99 03 80 00       	push   $0x800399
  800439:	e8 5a 02 00 00       	call   800698 <vprintfmt>
  80043e:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800441:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  800447:	a0 40 40 80 00       	mov    0x804040,%al
  80044c:	0f b6 c0             	movzbl %al,%eax
  80044f:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800455:	52                   	push   %edx
  800456:	50                   	push   %eax
  800457:	51                   	push   %ecx
  800458:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80045e:	83 c0 08             	add    $0x8,%eax
  800461:	50                   	push   %eax
  800462:	e8 fb 16 00 00       	call   801b62 <sys_cputs>
  800467:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80046a:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800471:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800477:	c9                   	leave  
  800478:	c3                   	ret    

00800479 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800479:	55                   	push   %ebp
  80047a:	89 e5                	mov    %esp,%ebp
  80047c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80047f:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800486:	8d 45 0c             	lea    0xc(%ebp),%eax
  800489:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80048c:	8b 45 08             	mov    0x8(%ebp),%eax
  80048f:	83 ec 08             	sub    $0x8,%esp
  800492:	ff 75 f4             	pushl  -0xc(%ebp)
  800495:	50                   	push   %eax
  800496:	e8 6f ff ff ff       	call   80040a <vcprintf>
  80049b:	83 c4 10             	add    $0x10,%esp
  80049e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8004a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004a4:	c9                   	leave  
  8004a5:	c3                   	ret    

008004a6 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8004a6:	55                   	push   %ebp
  8004a7:	89 e5                	mov    %esp,%ebp
  8004a9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8004ac:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8004b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8004b6:	c1 e0 08             	shl    $0x8,%eax
  8004b9:	a3 a8 41 a0 00       	mov    %eax,0xa041a8
	va_start(ap, fmt);
  8004be:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004c1:	83 c0 04             	add    $0x4,%eax
  8004c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8004c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004ca:	83 ec 08             	sub    $0x8,%esp
  8004cd:	ff 75 f4             	pushl  -0xc(%ebp)
  8004d0:	50                   	push   %eax
  8004d1:	e8 34 ff ff ff       	call   80040a <vcprintf>
  8004d6:	83 c4 10             	add    $0x10,%esp
  8004d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8004dc:	c7 05 a8 41 a0 00 00 	movl   $0x700,0xa041a8
  8004e3:	07 00 00 

	return cnt;
  8004e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004e9:	c9                   	leave  
  8004ea:	c3                   	ret    

008004eb <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8004eb:	55                   	push   %ebp
  8004ec:	89 e5                	mov    %esp,%ebp
  8004ee:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8004f1:	e8 b0 16 00 00       	call   801ba6 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004f6:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ff:	83 ec 08             	sub    $0x8,%esp
  800502:	ff 75 f4             	pushl  -0xc(%ebp)
  800505:	50                   	push   %eax
  800506:	e8 ff fe ff ff       	call   80040a <vcprintf>
  80050b:	83 c4 10             	add    $0x10,%esp
  80050e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800511:	e8 aa 16 00 00       	call   801bc0 <sys_unlock_cons>
	return cnt;
  800516:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800519:	c9                   	leave  
  80051a:	c3                   	ret    

0080051b <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80051b:	55                   	push   %ebp
  80051c:	89 e5                	mov    %esp,%ebp
  80051e:	53                   	push   %ebx
  80051f:	83 ec 14             	sub    $0x14,%esp
  800522:	8b 45 10             	mov    0x10(%ebp),%eax
  800525:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800528:	8b 45 14             	mov    0x14(%ebp),%eax
  80052b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80052e:	8b 45 18             	mov    0x18(%ebp),%eax
  800531:	ba 00 00 00 00       	mov    $0x0,%edx
  800536:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800539:	77 55                	ja     800590 <printnum+0x75>
  80053b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80053e:	72 05                	jb     800545 <printnum+0x2a>
  800540:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800543:	77 4b                	ja     800590 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800545:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800548:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80054b:	8b 45 18             	mov    0x18(%ebp),%eax
  80054e:	ba 00 00 00 00       	mov    $0x0,%edx
  800553:	52                   	push   %edx
  800554:	50                   	push   %eax
  800555:	ff 75 f4             	pushl  -0xc(%ebp)
  800558:	ff 75 f0             	pushl  -0x10(%ebp)
  80055b:	e8 e4 24 00 00       	call   802a44 <__udivdi3>
  800560:	83 c4 10             	add    $0x10,%esp
  800563:	83 ec 04             	sub    $0x4,%esp
  800566:	ff 75 20             	pushl  0x20(%ebp)
  800569:	53                   	push   %ebx
  80056a:	ff 75 18             	pushl  0x18(%ebp)
  80056d:	52                   	push   %edx
  80056e:	50                   	push   %eax
  80056f:	ff 75 0c             	pushl  0xc(%ebp)
  800572:	ff 75 08             	pushl  0x8(%ebp)
  800575:	e8 a1 ff ff ff       	call   80051b <printnum>
  80057a:	83 c4 20             	add    $0x20,%esp
  80057d:	eb 1a                	jmp    800599 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80057f:	83 ec 08             	sub    $0x8,%esp
  800582:	ff 75 0c             	pushl  0xc(%ebp)
  800585:	ff 75 20             	pushl  0x20(%ebp)
  800588:	8b 45 08             	mov    0x8(%ebp),%eax
  80058b:	ff d0                	call   *%eax
  80058d:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800590:	ff 4d 1c             	decl   0x1c(%ebp)
  800593:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800597:	7f e6                	jg     80057f <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800599:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80059c:	bb 00 00 00 00       	mov    $0x0,%ebx
  8005a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005a4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8005a7:	53                   	push   %ebx
  8005a8:	51                   	push   %ecx
  8005a9:	52                   	push   %edx
  8005aa:	50                   	push   %eax
  8005ab:	e8 a4 25 00 00       	call   802b54 <__umoddi3>
  8005b0:	83 c4 10             	add    $0x10,%esp
  8005b3:	05 14 31 80 00       	add    $0x803114,%eax
  8005b8:	8a 00                	mov    (%eax),%al
  8005ba:	0f be c0             	movsbl %al,%eax
  8005bd:	83 ec 08             	sub    $0x8,%esp
  8005c0:	ff 75 0c             	pushl  0xc(%ebp)
  8005c3:	50                   	push   %eax
  8005c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c7:	ff d0                	call   *%eax
  8005c9:	83 c4 10             	add    $0x10,%esp
}
  8005cc:	90                   	nop
  8005cd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005d0:	c9                   	leave  
  8005d1:	c3                   	ret    

008005d2 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8005d2:	55                   	push   %ebp
  8005d3:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005d5:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005d9:	7e 1c                	jle    8005f7 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8005db:	8b 45 08             	mov    0x8(%ebp),%eax
  8005de:	8b 00                	mov    (%eax),%eax
  8005e0:	8d 50 08             	lea    0x8(%eax),%edx
  8005e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e6:	89 10                	mov    %edx,(%eax)
  8005e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005eb:	8b 00                	mov    (%eax),%eax
  8005ed:	83 e8 08             	sub    $0x8,%eax
  8005f0:	8b 50 04             	mov    0x4(%eax),%edx
  8005f3:	8b 00                	mov    (%eax),%eax
  8005f5:	eb 40                	jmp    800637 <getuint+0x65>
	else if (lflag)
  8005f7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005fb:	74 1e                	je     80061b <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800600:	8b 00                	mov    (%eax),%eax
  800602:	8d 50 04             	lea    0x4(%eax),%edx
  800605:	8b 45 08             	mov    0x8(%ebp),%eax
  800608:	89 10                	mov    %edx,(%eax)
  80060a:	8b 45 08             	mov    0x8(%ebp),%eax
  80060d:	8b 00                	mov    (%eax),%eax
  80060f:	83 e8 04             	sub    $0x4,%eax
  800612:	8b 00                	mov    (%eax),%eax
  800614:	ba 00 00 00 00       	mov    $0x0,%edx
  800619:	eb 1c                	jmp    800637 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80061b:	8b 45 08             	mov    0x8(%ebp),%eax
  80061e:	8b 00                	mov    (%eax),%eax
  800620:	8d 50 04             	lea    0x4(%eax),%edx
  800623:	8b 45 08             	mov    0x8(%ebp),%eax
  800626:	89 10                	mov    %edx,(%eax)
  800628:	8b 45 08             	mov    0x8(%ebp),%eax
  80062b:	8b 00                	mov    (%eax),%eax
  80062d:	83 e8 04             	sub    $0x4,%eax
  800630:	8b 00                	mov    (%eax),%eax
  800632:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800637:	5d                   	pop    %ebp
  800638:	c3                   	ret    

00800639 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800639:	55                   	push   %ebp
  80063a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80063c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800640:	7e 1c                	jle    80065e <getint+0x25>
		return va_arg(*ap, long long);
  800642:	8b 45 08             	mov    0x8(%ebp),%eax
  800645:	8b 00                	mov    (%eax),%eax
  800647:	8d 50 08             	lea    0x8(%eax),%edx
  80064a:	8b 45 08             	mov    0x8(%ebp),%eax
  80064d:	89 10                	mov    %edx,(%eax)
  80064f:	8b 45 08             	mov    0x8(%ebp),%eax
  800652:	8b 00                	mov    (%eax),%eax
  800654:	83 e8 08             	sub    $0x8,%eax
  800657:	8b 50 04             	mov    0x4(%eax),%edx
  80065a:	8b 00                	mov    (%eax),%eax
  80065c:	eb 38                	jmp    800696 <getint+0x5d>
	else if (lflag)
  80065e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800662:	74 1a                	je     80067e <getint+0x45>
		return va_arg(*ap, long);
  800664:	8b 45 08             	mov    0x8(%ebp),%eax
  800667:	8b 00                	mov    (%eax),%eax
  800669:	8d 50 04             	lea    0x4(%eax),%edx
  80066c:	8b 45 08             	mov    0x8(%ebp),%eax
  80066f:	89 10                	mov    %edx,(%eax)
  800671:	8b 45 08             	mov    0x8(%ebp),%eax
  800674:	8b 00                	mov    (%eax),%eax
  800676:	83 e8 04             	sub    $0x4,%eax
  800679:	8b 00                	mov    (%eax),%eax
  80067b:	99                   	cltd   
  80067c:	eb 18                	jmp    800696 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80067e:	8b 45 08             	mov    0x8(%ebp),%eax
  800681:	8b 00                	mov    (%eax),%eax
  800683:	8d 50 04             	lea    0x4(%eax),%edx
  800686:	8b 45 08             	mov    0x8(%ebp),%eax
  800689:	89 10                	mov    %edx,(%eax)
  80068b:	8b 45 08             	mov    0x8(%ebp),%eax
  80068e:	8b 00                	mov    (%eax),%eax
  800690:	83 e8 04             	sub    $0x4,%eax
  800693:	8b 00                	mov    (%eax),%eax
  800695:	99                   	cltd   
}
  800696:	5d                   	pop    %ebp
  800697:	c3                   	ret    

00800698 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800698:	55                   	push   %ebp
  800699:	89 e5                	mov    %esp,%ebp
  80069b:	56                   	push   %esi
  80069c:	53                   	push   %ebx
  80069d:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006a0:	eb 17                	jmp    8006b9 <vprintfmt+0x21>
			if (ch == '\0')
  8006a2:	85 db                	test   %ebx,%ebx
  8006a4:	0f 84 c1 03 00 00    	je     800a6b <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8006aa:	83 ec 08             	sub    $0x8,%esp
  8006ad:	ff 75 0c             	pushl  0xc(%ebp)
  8006b0:	53                   	push   %ebx
  8006b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8006b4:	ff d0                	call   *%eax
  8006b6:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8006bc:	8d 50 01             	lea    0x1(%eax),%edx
  8006bf:	89 55 10             	mov    %edx,0x10(%ebp)
  8006c2:	8a 00                	mov    (%eax),%al
  8006c4:	0f b6 d8             	movzbl %al,%ebx
  8006c7:	83 fb 25             	cmp    $0x25,%ebx
  8006ca:	75 d6                	jne    8006a2 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8006cc:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8006d0:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8006d7:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8006de:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8006e5:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8006ec:	8b 45 10             	mov    0x10(%ebp),%eax
  8006ef:	8d 50 01             	lea    0x1(%eax),%edx
  8006f2:	89 55 10             	mov    %edx,0x10(%ebp)
  8006f5:	8a 00                	mov    (%eax),%al
  8006f7:	0f b6 d8             	movzbl %al,%ebx
  8006fa:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006fd:	83 f8 5b             	cmp    $0x5b,%eax
  800700:	0f 87 3d 03 00 00    	ja     800a43 <vprintfmt+0x3ab>
  800706:	8b 04 85 38 31 80 00 	mov    0x803138(,%eax,4),%eax
  80070d:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80070f:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800713:	eb d7                	jmp    8006ec <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800715:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800719:	eb d1                	jmp    8006ec <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80071b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800722:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800725:	89 d0                	mov    %edx,%eax
  800727:	c1 e0 02             	shl    $0x2,%eax
  80072a:	01 d0                	add    %edx,%eax
  80072c:	01 c0                	add    %eax,%eax
  80072e:	01 d8                	add    %ebx,%eax
  800730:	83 e8 30             	sub    $0x30,%eax
  800733:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800736:	8b 45 10             	mov    0x10(%ebp),%eax
  800739:	8a 00                	mov    (%eax),%al
  80073b:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80073e:	83 fb 2f             	cmp    $0x2f,%ebx
  800741:	7e 3e                	jle    800781 <vprintfmt+0xe9>
  800743:	83 fb 39             	cmp    $0x39,%ebx
  800746:	7f 39                	jg     800781 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800748:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80074b:	eb d5                	jmp    800722 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80074d:	8b 45 14             	mov    0x14(%ebp),%eax
  800750:	83 c0 04             	add    $0x4,%eax
  800753:	89 45 14             	mov    %eax,0x14(%ebp)
  800756:	8b 45 14             	mov    0x14(%ebp),%eax
  800759:	83 e8 04             	sub    $0x4,%eax
  80075c:	8b 00                	mov    (%eax),%eax
  80075e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800761:	eb 1f                	jmp    800782 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800763:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800767:	79 83                	jns    8006ec <vprintfmt+0x54>
				width = 0;
  800769:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800770:	e9 77 ff ff ff       	jmp    8006ec <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800775:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80077c:	e9 6b ff ff ff       	jmp    8006ec <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800781:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800782:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800786:	0f 89 60 ff ff ff    	jns    8006ec <vprintfmt+0x54>
				width = precision, precision = -1;
  80078c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80078f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800792:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800799:	e9 4e ff ff ff       	jmp    8006ec <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80079e:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8007a1:	e9 46 ff ff ff       	jmp    8006ec <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8007a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8007a9:	83 c0 04             	add    $0x4,%eax
  8007ac:	89 45 14             	mov    %eax,0x14(%ebp)
  8007af:	8b 45 14             	mov    0x14(%ebp),%eax
  8007b2:	83 e8 04             	sub    $0x4,%eax
  8007b5:	8b 00                	mov    (%eax),%eax
  8007b7:	83 ec 08             	sub    $0x8,%esp
  8007ba:	ff 75 0c             	pushl  0xc(%ebp)
  8007bd:	50                   	push   %eax
  8007be:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c1:	ff d0                	call   *%eax
  8007c3:	83 c4 10             	add    $0x10,%esp
			break;
  8007c6:	e9 9b 02 00 00       	jmp    800a66 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8007cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8007ce:	83 c0 04             	add    $0x4,%eax
  8007d1:	89 45 14             	mov    %eax,0x14(%ebp)
  8007d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8007d7:	83 e8 04             	sub    $0x4,%eax
  8007da:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8007dc:	85 db                	test   %ebx,%ebx
  8007de:	79 02                	jns    8007e2 <vprintfmt+0x14a>
				err = -err;
  8007e0:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8007e2:	83 fb 64             	cmp    $0x64,%ebx
  8007e5:	7f 0b                	jg     8007f2 <vprintfmt+0x15a>
  8007e7:	8b 34 9d 80 2f 80 00 	mov    0x802f80(,%ebx,4),%esi
  8007ee:	85 f6                	test   %esi,%esi
  8007f0:	75 19                	jne    80080b <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8007f2:	53                   	push   %ebx
  8007f3:	68 25 31 80 00       	push   $0x803125
  8007f8:	ff 75 0c             	pushl  0xc(%ebp)
  8007fb:	ff 75 08             	pushl  0x8(%ebp)
  8007fe:	e8 70 02 00 00       	call   800a73 <printfmt>
  800803:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800806:	e9 5b 02 00 00       	jmp    800a66 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80080b:	56                   	push   %esi
  80080c:	68 2e 31 80 00       	push   $0x80312e
  800811:	ff 75 0c             	pushl  0xc(%ebp)
  800814:	ff 75 08             	pushl  0x8(%ebp)
  800817:	e8 57 02 00 00       	call   800a73 <printfmt>
  80081c:	83 c4 10             	add    $0x10,%esp
			break;
  80081f:	e9 42 02 00 00       	jmp    800a66 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800824:	8b 45 14             	mov    0x14(%ebp),%eax
  800827:	83 c0 04             	add    $0x4,%eax
  80082a:	89 45 14             	mov    %eax,0x14(%ebp)
  80082d:	8b 45 14             	mov    0x14(%ebp),%eax
  800830:	83 e8 04             	sub    $0x4,%eax
  800833:	8b 30                	mov    (%eax),%esi
  800835:	85 f6                	test   %esi,%esi
  800837:	75 05                	jne    80083e <vprintfmt+0x1a6>
				p = "(null)";
  800839:	be 31 31 80 00       	mov    $0x803131,%esi
			if (width > 0 && padc != '-')
  80083e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800842:	7e 6d                	jle    8008b1 <vprintfmt+0x219>
  800844:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800848:	74 67                	je     8008b1 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80084a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80084d:	83 ec 08             	sub    $0x8,%esp
  800850:	50                   	push   %eax
  800851:	56                   	push   %esi
  800852:	e8 1e 03 00 00       	call   800b75 <strnlen>
  800857:	83 c4 10             	add    $0x10,%esp
  80085a:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80085d:	eb 16                	jmp    800875 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80085f:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800863:	83 ec 08             	sub    $0x8,%esp
  800866:	ff 75 0c             	pushl  0xc(%ebp)
  800869:	50                   	push   %eax
  80086a:	8b 45 08             	mov    0x8(%ebp),%eax
  80086d:	ff d0                	call   *%eax
  80086f:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800872:	ff 4d e4             	decl   -0x1c(%ebp)
  800875:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800879:	7f e4                	jg     80085f <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80087b:	eb 34                	jmp    8008b1 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80087d:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800881:	74 1c                	je     80089f <vprintfmt+0x207>
  800883:	83 fb 1f             	cmp    $0x1f,%ebx
  800886:	7e 05                	jle    80088d <vprintfmt+0x1f5>
  800888:	83 fb 7e             	cmp    $0x7e,%ebx
  80088b:	7e 12                	jle    80089f <vprintfmt+0x207>
					putch('?', putdat);
  80088d:	83 ec 08             	sub    $0x8,%esp
  800890:	ff 75 0c             	pushl  0xc(%ebp)
  800893:	6a 3f                	push   $0x3f
  800895:	8b 45 08             	mov    0x8(%ebp),%eax
  800898:	ff d0                	call   *%eax
  80089a:	83 c4 10             	add    $0x10,%esp
  80089d:	eb 0f                	jmp    8008ae <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80089f:	83 ec 08             	sub    $0x8,%esp
  8008a2:	ff 75 0c             	pushl  0xc(%ebp)
  8008a5:	53                   	push   %ebx
  8008a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a9:	ff d0                	call   *%eax
  8008ab:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8008ae:	ff 4d e4             	decl   -0x1c(%ebp)
  8008b1:	89 f0                	mov    %esi,%eax
  8008b3:	8d 70 01             	lea    0x1(%eax),%esi
  8008b6:	8a 00                	mov    (%eax),%al
  8008b8:	0f be d8             	movsbl %al,%ebx
  8008bb:	85 db                	test   %ebx,%ebx
  8008bd:	74 24                	je     8008e3 <vprintfmt+0x24b>
  8008bf:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8008c3:	78 b8                	js     80087d <vprintfmt+0x1e5>
  8008c5:	ff 4d e0             	decl   -0x20(%ebp)
  8008c8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8008cc:	79 af                	jns    80087d <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008ce:	eb 13                	jmp    8008e3 <vprintfmt+0x24b>
				putch(' ', putdat);
  8008d0:	83 ec 08             	sub    $0x8,%esp
  8008d3:	ff 75 0c             	pushl  0xc(%ebp)
  8008d6:	6a 20                	push   $0x20
  8008d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008db:	ff d0                	call   *%eax
  8008dd:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008e0:	ff 4d e4             	decl   -0x1c(%ebp)
  8008e3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008e7:	7f e7                	jg     8008d0 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8008e9:	e9 78 01 00 00       	jmp    800a66 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8008ee:	83 ec 08             	sub    $0x8,%esp
  8008f1:	ff 75 e8             	pushl  -0x18(%ebp)
  8008f4:	8d 45 14             	lea    0x14(%ebp),%eax
  8008f7:	50                   	push   %eax
  8008f8:	e8 3c fd ff ff       	call   800639 <getint>
  8008fd:	83 c4 10             	add    $0x10,%esp
  800900:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800903:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800906:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800909:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80090c:	85 d2                	test   %edx,%edx
  80090e:	79 23                	jns    800933 <vprintfmt+0x29b>
				putch('-', putdat);
  800910:	83 ec 08             	sub    $0x8,%esp
  800913:	ff 75 0c             	pushl  0xc(%ebp)
  800916:	6a 2d                	push   $0x2d
  800918:	8b 45 08             	mov    0x8(%ebp),%eax
  80091b:	ff d0                	call   *%eax
  80091d:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800920:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800923:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800926:	f7 d8                	neg    %eax
  800928:	83 d2 00             	adc    $0x0,%edx
  80092b:	f7 da                	neg    %edx
  80092d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800930:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800933:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80093a:	e9 bc 00 00 00       	jmp    8009fb <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80093f:	83 ec 08             	sub    $0x8,%esp
  800942:	ff 75 e8             	pushl  -0x18(%ebp)
  800945:	8d 45 14             	lea    0x14(%ebp),%eax
  800948:	50                   	push   %eax
  800949:	e8 84 fc ff ff       	call   8005d2 <getuint>
  80094e:	83 c4 10             	add    $0x10,%esp
  800951:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800954:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800957:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80095e:	e9 98 00 00 00       	jmp    8009fb <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800963:	83 ec 08             	sub    $0x8,%esp
  800966:	ff 75 0c             	pushl  0xc(%ebp)
  800969:	6a 58                	push   $0x58
  80096b:	8b 45 08             	mov    0x8(%ebp),%eax
  80096e:	ff d0                	call   *%eax
  800970:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800973:	83 ec 08             	sub    $0x8,%esp
  800976:	ff 75 0c             	pushl  0xc(%ebp)
  800979:	6a 58                	push   $0x58
  80097b:	8b 45 08             	mov    0x8(%ebp),%eax
  80097e:	ff d0                	call   *%eax
  800980:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800983:	83 ec 08             	sub    $0x8,%esp
  800986:	ff 75 0c             	pushl  0xc(%ebp)
  800989:	6a 58                	push   $0x58
  80098b:	8b 45 08             	mov    0x8(%ebp),%eax
  80098e:	ff d0                	call   *%eax
  800990:	83 c4 10             	add    $0x10,%esp
			break;
  800993:	e9 ce 00 00 00       	jmp    800a66 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800998:	83 ec 08             	sub    $0x8,%esp
  80099b:	ff 75 0c             	pushl  0xc(%ebp)
  80099e:	6a 30                	push   $0x30
  8009a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a3:	ff d0                	call   *%eax
  8009a5:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8009a8:	83 ec 08             	sub    $0x8,%esp
  8009ab:	ff 75 0c             	pushl  0xc(%ebp)
  8009ae:	6a 78                	push   $0x78
  8009b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b3:	ff d0                	call   *%eax
  8009b5:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8009b8:	8b 45 14             	mov    0x14(%ebp),%eax
  8009bb:	83 c0 04             	add    $0x4,%eax
  8009be:	89 45 14             	mov    %eax,0x14(%ebp)
  8009c1:	8b 45 14             	mov    0x14(%ebp),%eax
  8009c4:	83 e8 04             	sub    $0x4,%eax
  8009c7:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8009c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009cc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8009d3:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8009da:	eb 1f                	jmp    8009fb <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8009dc:	83 ec 08             	sub    $0x8,%esp
  8009df:	ff 75 e8             	pushl  -0x18(%ebp)
  8009e2:	8d 45 14             	lea    0x14(%ebp),%eax
  8009e5:	50                   	push   %eax
  8009e6:	e8 e7 fb ff ff       	call   8005d2 <getuint>
  8009eb:	83 c4 10             	add    $0x10,%esp
  8009ee:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009f1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8009f4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009fb:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009ff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a02:	83 ec 04             	sub    $0x4,%esp
  800a05:	52                   	push   %edx
  800a06:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a09:	50                   	push   %eax
  800a0a:	ff 75 f4             	pushl  -0xc(%ebp)
  800a0d:	ff 75 f0             	pushl  -0x10(%ebp)
  800a10:	ff 75 0c             	pushl  0xc(%ebp)
  800a13:	ff 75 08             	pushl  0x8(%ebp)
  800a16:	e8 00 fb ff ff       	call   80051b <printnum>
  800a1b:	83 c4 20             	add    $0x20,%esp
			break;
  800a1e:	eb 46                	jmp    800a66 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800a20:	83 ec 08             	sub    $0x8,%esp
  800a23:	ff 75 0c             	pushl  0xc(%ebp)
  800a26:	53                   	push   %ebx
  800a27:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2a:	ff d0                	call   *%eax
  800a2c:	83 c4 10             	add    $0x10,%esp
			break;
  800a2f:	eb 35                	jmp    800a66 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800a31:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800a38:	eb 2c                	jmp    800a66 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a3a:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800a41:	eb 23                	jmp    800a66 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a43:	83 ec 08             	sub    $0x8,%esp
  800a46:	ff 75 0c             	pushl  0xc(%ebp)
  800a49:	6a 25                	push   $0x25
  800a4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a4e:	ff d0                	call   *%eax
  800a50:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a53:	ff 4d 10             	decl   0x10(%ebp)
  800a56:	eb 03                	jmp    800a5b <vprintfmt+0x3c3>
  800a58:	ff 4d 10             	decl   0x10(%ebp)
  800a5b:	8b 45 10             	mov    0x10(%ebp),%eax
  800a5e:	48                   	dec    %eax
  800a5f:	8a 00                	mov    (%eax),%al
  800a61:	3c 25                	cmp    $0x25,%al
  800a63:	75 f3                	jne    800a58 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a65:	90                   	nop
		}
	}
  800a66:	e9 35 fc ff ff       	jmp    8006a0 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a6b:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a6c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a6f:	5b                   	pop    %ebx
  800a70:	5e                   	pop    %esi
  800a71:	5d                   	pop    %ebp
  800a72:	c3                   	ret    

00800a73 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a73:	55                   	push   %ebp
  800a74:	89 e5                	mov    %esp,%ebp
  800a76:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a79:	8d 45 10             	lea    0x10(%ebp),%eax
  800a7c:	83 c0 04             	add    $0x4,%eax
  800a7f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a82:	8b 45 10             	mov    0x10(%ebp),%eax
  800a85:	ff 75 f4             	pushl  -0xc(%ebp)
  800a88:	50                   	push   %eax
  800a89:	ff 75 0c             	pushl  0xc(%ebp)
  800a8c:	ff 75 08             	pushl  0x8(%ebp)
  800a8f:	e8 04 fc ff ff       	call   800698 <vprintfmt>
  800a94:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a97:	90                   	nop
  800a98:	c9                   	leave  
  800a99:	c3                   	ret    

00800a9a <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a9a:	55                   	push   %ebp
  800a9b:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa0:	8b 40 08             	mov    0x8(%eax),%eax
  800aa3:	8d 50 01             	lea    0x1(%eax),%edx
  800aa6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa9:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800aac:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aaf:	8b 10                	mov    (%eax),%edx
  800ab1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ab4:	8b 40 04             	mov    0x4(%eax),%eax
  800ab7:	39 c2                	cmp    %eax,%edx
  800ab9:	73 12                	jae    800acd <sprintputch+0x33>
		*b->buf++ = ch;
  800abb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800abe:	8b 00                	mov    (%eax),%eax
  800ac0:	8d 48 01             	lea    0x1(%eax),%ecx
  800ac3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ac6:	89 0a                	mov    %ecx,(%edx)
  800ac8:	8b 55 08             	mov    0x8(%ebp),%edx
  800acb:	88 10                	mov    %dl,(%eax)
}
  800acd:	90                   	nop
  800ace:	5d                   	pop    %ebp
  800acf:	c3                   	ret    

00800ad0 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800ad0:	55                   	push   %ebp
  800ad1:	89 e5                	mov    %esp,%ebp
  800ad3:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800ad6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad9:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800adc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800adf:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ae2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae5:	01 d0                	add    %edx,%eax
  800ae7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800aea:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800af1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800af5:	74 06                	je     800afd <vsnprintf+0x2d>
  800af7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800afb:	7f 07                	jg     800b04 <vsnprintf+0x34>
		return -E_INVAL;
  800afd:	b8 03 00 00 00       	mov    $0x3,%eax
  800b02:	eb 20                	jmp    800b24 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800b04:	ff 75 14             	pushl  0x14(%ebp)
  800b07:	ff 75 10             	pushl  0x10(%ebp)
  800b0a:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800b0d:	50                   	push   %eax
  800b0e:	68 9a 0a 80 00       	push   $0x800a9a
  800b13:	e8 80 fb ff ff       	call   800698 <vprintfmt>
  800b18:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800b1b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b1e:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800b21:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800b24:	c9                   	leave  
  800b25:	c3                   	ret    

00800b26 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800b26:	55                   	push   %ebp
  800b27:	89 e5                	mov    %esp,%ebp
  800b29:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800b2c:	8d 45 10             	lea    0x10(%ebp),%eax
  800b2f:	83 c0 04             	add    $0x4,%eax
  800b32:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800b35:	8b 45 10             	mov    0x10(%ebp),%eax
  800b38:	ff 75 f4             	pushl  -0xc(%ebp)
  800b3b:	50                   	push   %eax
  800b3c:	ff 75 0c             	pushl  0xc(%ebp)
  800b3f:	ff 75 08             	pushl  0x8(%ebp)
  800b42:	e8 89 ff ff ff       	call   800ad0 <vsnprintf>
  800b47:	83 c4 10             	add    $0x10,%esp
  800b4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800b4d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b50:	c9                   	leave  
  800b51:	c3                   	ret    

00800b52 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800b52:	55                   	push   %ebp
  800b53:	89 e5                	mov    %esp,%ebp
  800b55:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800b58:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b5f:	eb 06                	jmp    800b67 <strlen+0x15>
		n++;
  800b61:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800b64:	ff 45 08             	incl   0x8(%ebp)
  800b67:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6a:	8a 00                	mov    (%eax),%al
  800b6c:	84 c0                	test   %al,%al
  800b6e:	75 f1                	jne    800b61 <strlen+0xf>
		n++;
	return n;
  800b70:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b73:	c9                   	leave  
  800b74:	c3                   	ret    

00800b75 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b75:	55                   	push   %ebp
  800b76:	89 e5                	mov    %esp,%ebp
  800b78:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b7b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b82:	eb 09                	jmp    800b8d <strnlen+0x18>
		n++;
  800b84:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b87:	ff 45 08             	incl   0x8(%ebp)
  800b8a:	ff 4d 0c             	decl   0xc(%ebp)
  800b8d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b91:	74 09                	je     800b9c <strnlen+0x27>
  800b93:	8b 45 08             	mov    0x8(%ebp),%eax
  800b96:	8a 00                	mov    (%eax),%al
  800b98:	84 c0                	test   %al,%al
  800b9a:	75 e8                	jne    800b84 <strnlen+0xf>
		n++;
	return n;
  800b9c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b9f:	c9                   	leave  
  800ba0:	c3                   	ret    

00800ba1 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ba1:	55                   	push   %ebp
  800ba2:	89 e5                	mov    %esp,%ebp
  800ba4:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ba7:	8b 45 08             	mov    0x8(%ebp),%eax
  800baa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800bad:	90                   	nop
  800bae:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb1:	8d 50 01             	lea    0x1(%eax),%edx
  800bb4:	89 55 08             	mov    %edx,0x8(%ebp)
  800bb7:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bba:	8d 4a 01             	lea    0x1(%edx),%ecx
  800bbd:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800bc0:	8a 12                	mov    (%edx),%dl
  800bc2:	88 10                	mov    %dl,(%eax)
  800bc4:	8a 00                	mov    (%eax),%al
  800bc6:	84 c0                	test   %al,%al
  800bc8:	75 e4                	jne    800bae <strcpy+0xd>
		/* do nothing */;
	return ret;
  800bca:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800bcd:	c9                   	leave  
  800bce:	c3                   	ret    

00800bcf <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800bcf:	55                   	push   %ebp
  800bd0:	89 e5                	mov    %esp,%ebp
  800bd2:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800bd5:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800bdb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800be2:	eb 1f                	jmp    800c03 <strncpy+0x34>
		*dst++ = *src;
  800be4:	8b 45 08             	mov    0x8(%ebp),%eax
  800be7:	8d 50 01             	lea    0x1(%eax),%edx
  800bea:	89 55 08             	mov    %edx,0x8(%ebp)
  800bed:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bf0:	8a 12                	mov    (%edx),%dl
  800bf2:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800bf4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf7:	8a 00                	mov    (%eax),%al
  800bf9:	84 c0                	test   %al,%al
  800bfb:	74 03                	je     800c00 <strncpy+0x31>
			src++;
  800bfd:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800c00:	ff 45 fc             	incl   -0x4(%ebp)
  800c03:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c06:	3b 45 10             	cmp    0x10(%ebp),%eax
  800c09:	72 d9                	jb     800be4 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800c0b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800c0e:	c9                   	leave  
  800c0f:	c3                   	ret    

00800c10 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800c10:	55                   	push   %ebp
  800c11:	89 e5                	mov    %esp,%ebp
  800c13:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800c16:	8b 45 08             	mov    0x8(%ebp),%eax
  800c19:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800c1c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c20:	74 30                	je     800c52 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800c22:	eb 16                	jmp    800c3a <strlcpy+0x2a>
			*dst++ = *src++;
  800c24:	8b 45 08             	mov    0x8(%ebp),%eax
  800c27:	8d 50 01             	lea    0x1(%eax),%edx
  800c2a:	89 55 08             	mov    %edx,0x8(%ebp)
  800c2d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c30:	8d 4a 01             	lea    0x1(%edx),%ecx
  800c33:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800c36:	8a 12                	mov    (%edx),%dl
  800c38:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800c3a:	ff 4d 10             	decl   0x10(%ebp)
  800c3d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c41:	74 09                	je     800c4c <strlcpy+0x3c>
  800c43:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c46:	8a 00                	mov    (%eax),%al
  800c48:	84 c0                	test   %al,%al
  800c4a:	75 d8                	jne    800c24 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800c4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4f:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800c52:	8b 55 08             	mov    0x8(%ebp),%edx
  800c55:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c58:	29 c2                	sub    %eax,%edx
  800c5a:	89 d0                	mov    %edx,%eax
}
  800c5c:	c9                   	leave  
  800c5d:	c3                   	ret    

00800c5e <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800c5e:	55                   	push   %ebp
  800c5f:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800c61:	eb 06                	jmp    800c69 <strcmp+0xb>
		p++, q++;
  800c63:	ff 45 08             	incl   0x8(%ebp)
  800c66:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800c69:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6c:	8a 00                	mov    (%eax),%al
  800c6e:	84 c0                	test   %al,%al
  800c70:	74 0e                	je     800c80 <strcmp+0x22>
  800c72:	8b 45 08             	mov    0x8(%ebp),%eax
  800c75:	8a 10                	mov    (%eax),%dl
  800c77:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c7a:	8a 00                	mov    (%eax),%al
  800c7c:	38 c2                	cmp    %al,%dl
  800c7e:	74 e3                	je     800c63 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c80:	8b 45 08             	mov    0x8(%ebp),%eax
  800c83:	8a 00                	mov    (%eax),%al
  800c85:	0f b6 d0             	movzbl %al,%edx
  800c88:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8b:	8a 00                	mov    (%eax),%al
  800c8d:	0f b6 c0             	movzbl %al,%eax
  800c90:	29 c2                	sub    %eax,%edx
  800c92:	89 d0                	mov    %edx,%eax
}
  800c94:	5d                   	pop    %ebp
  800c95:	c3                   	ret    

00800c96 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c96:	55                   	push   %ebp
  800c97:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c99:	eb 09                	jmp    800ca4 <strncmp+0xe>
		n--, p++, q++;
  800c9b:	ff 4d 10             	decl   0x10(%ebp)
  800c9e:	ff 45 08             	incl   0x8(%ebp)
  800ca1:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ca4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ca8:	74 17                	je     800cc1 <strncmp+0x2b>
  800caa:	8b 45 08             	mov    0x8(%ebp),%eax
  800cad:	8a 00                	mov    (%eax),%al
  800caf:	84 c0                	test   %al,%al
  800cb1:	74 0e                	je     800cc1 <strncmp+0x2b>
  800cb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb6:	8a 10                	mov    (%eax),%dl
  800cb8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cbb:	8a 00                	mov    (%eax),%al
  800cbd:	38 c2                	cmp    %al,%dl
  800cbf:	74 da                	je     800c9b <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800cc1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cc5:	75 07                	jne    800cce <strncmp+0x38>
		return 0;
  800cc7:	b8 00 00 00 00       	mov    $0x0,%eax
  800ccc:	eb 14                	jmp    800ce2 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800cce:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd1:	8a 00                	mov    (%eax),%al
  800cd3:	0f b6 d0             	movzbl %al,%edx
  800cd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd9:	8a 00                	mov    (%eax),%al
  800cdb:	0f b6 c0             	movzbl %al,%eax
  800cde:	29 c2                	sub    %eax,%edx
  800ce0:	89 d0                	mov    %edx,%eax
}
  800ce2:	5d                   	pop    %ebp
  800ce3:	c3                   	ret    

00800ce4 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ce4:	55                   	push   %ebp
  800ce5:	89 e5                	mov    %esp,%ebp
  800ce7:	83 ec 04             	sub    $0x4,%esp
  800cea:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ced:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800cf0:	eb 12                	jmp    800d04 <strchr+0x20>
		if (*s == c)
  800cf2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf5:	8a 00                	mov    (%eax),%al
  800cf7:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cfa:	75 05                	jne    800d01 <strchr+0x1d>
			return (char *) s;
  800cfc:	8b 45 08             	mov    0x8(%ebp),%eax
  800cff:	eb 11                	jmp    800d12 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800d01:	ff 45 08             	incl   0x8(%ebp)
  800d04:	8b 45 08             	mov    0x8(%ebp),%eax
  800d07:	8a 00                	mov    (%eax),%al
  800d09:	84 c0                	test   %al,%al
  800d0b:	75 e5                	jne    800cf2 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800d0d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800d12:	c9                   	leave  
  800d13:	c3                   	ret    

00800d14 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800d14:	55                   	push   %ebp
  800d15:	89 e5                	mov    %esp,%ebp
  800d17:	83 ec 04             	sub    $0x4,%esp
  800d1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800d20:	eb 0d                	jmp    800d2f <strfind+0x1b>
		if (*s == c)
  800d22:	8b 45 08             	mov    0x8(%ebp),%eax
  800d25:	8a 00                	mov    (%eax),%al
  800d27:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800d2a:	74 0e                	je     800d3a <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800d2c:	ff 45 08             	incl   0x8(%ebp)
  800d2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d32:	8a 00                	mov    (%eax),%al
  800d34:	84 c0                	test   %al,%al
  800d36:	75 ea                	jne    800d22 <strfind+0xe>
  800d38:	eb 01                	jmp    800d3b <strfind+0x27>
		if (*s == c)
			break;
  800d3a:	90                   	nop
	return (char *) s;
  800d3b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d3e:	c9                   	leave  
  800d3f:	c3                   	ret    

00800d40 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800d40:	55                   	push   %ebp
  800d41:	89 e5                	mov    %esp,%ebp
  800d43:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800d46:	8b 45 08             	mov    0x8(%ebp),%eax
  800d49:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800d4c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d50:	76 63                	jbe    800db5 <memset+0x75>
		uint64 data_block = c;
  800d52:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d55:	99                   	cltd   
  800d56:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d59:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800d5c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d5f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d62:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800d66:	c1 e0 08             	shl    $0x8,%eax
  800d69:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d6c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d72:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d75:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d79:	c1 e0 10             	shl    $0x10,%eax
  800d7c:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d7f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d85:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d88:	89 c2                	mov    %eax,%edx
  800d8a:	b8 00 00 00 00       	mov    $0x0,%eax
  800d8f:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d92:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d95:	eb 18                	jmp    800daf <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d97:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d9a:	8d 41 08             	lea    0x8(%ecx),%eax
  800d9d:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800da0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800da3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800da6:	89 01                	mov    %eax,(%ecx)
  800da8:	89 51 04             	mov    %edx,0x4(%ecx)
  800dab:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800daf:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800db3:	77 e2                	ja     800d97 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800db5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800db9:	74 23                	je     800dde <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800dbb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dbe:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800dc1:	eb 0e                	jmp    800dd1 <memset+0x91>
			*p8++ = (uint8)c;
  800dc3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dc6:	8d 50 01             	lea    0x1(%eax),%edx
  800dc9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800dcc:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dcf:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800dd1:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd4:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dd7:	89 55 10             	mov    %edx,0x10(%ebp)
  800dda:	85 c0                	test   %eax,%eax
  800ddc:	75 e5                	jne    800dc3 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800dde:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800de1:	c9                   	leave  
  800de2:	c3                   	ret    

00800de3 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800de3:	55                   	push   %ebp
  800de4:	89 e5                	mov    %esp,%ebp
  800de6:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800de9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dec:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800def:	8b 45 08             	mov    0x8(%ebp),%eax
  800df2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800df5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800df9:	76 24                	jbe    800e1f <memcpy+0x3c>
		while(n >= 8){
  800dfb:	eb 1c                	jmp    800e19 <memcpy+0x36>
			*d64 = *s64;
  800dfd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e00:	8b 50 04             	mov    0x4(%eax),%edx
  800e03:	8b 00                	mov    (%eax),%eax
  800e05:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800e08:	89 01                	mov    %eax,(%ecx)
  800e0a:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800e0d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800e11:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800e15:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800e19:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800e1d:	77 de                	ja     800dfd <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800e1f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e23:	74 31                	je     800e56 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800e25:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e28:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800e2b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e2e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800e31:	eb 16                	jmp    800e49 <memcpy+0x66>
			*d8++ = *s8++;
  800e33:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e36:	8d 50 01             	lea    0x1(%eax),%edx
  800e39:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800e3c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e3f:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e42:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800e45:	8a 12                	mov    (%edx),%dl
  800e47:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800e49:	8b 45 10             	mov    0x10(%ebp),%eax
  800e4c:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e4f:	89 55 10             	mov    %edx,0x10(%ebp)
  800e52:	85 c0                	test   %eax,%eax
  800e54:	75 dd                	jne    800e33 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800e56:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e59:	c9                   	leave  
  800e5a:	c3                   	ret    

00800e5b <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800e5b:	55                   	push   %ebp
  800e5c:	89 e5                	mov    %esp,%ebp
  800e5e:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800e61:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e64:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800e67:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800e6d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e70:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e73:	73 50                	jae    800ec5 <memmove+0x6a>
  800e75:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e78:	8b 45 10             	mov    0x10(%ebp),%eax
  800e7b:	01 d0                	add    %edx,%eax
  800e7d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e80:	76 43                	jbe    800ec5 <memmove+0x6a>
		s += n;
  800e82:	8b 45 10             	mov    0x10(%ebp),%eax
  800e85:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e88:	8b 45 10             	mov    0x10(%ebp),%eax
  800e8b:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e8e:	eb 10                	jmp    800ea0 <memmove+0x45>
			*--d = *--s;
  800e90:	ff 4d f8             	decl   -0x8(%ebp)
  800e93:	ff 4d fc             	decl   -0x4(%ebp)
  800e96:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e99:	8a 10                	mov    (%eax),%dl
  800e9b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e9e:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800ea0:	8b 45 10             	mov    0x10(%ebp),%eax
  800ea3:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ea6:	89 55 10             	mov    %edx,0x10(%ebp)
  800ea9:	85 c0                	test   %eax,%eax
  800eab:	75 e3                	jne    800e90 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800ead:	eb 23                	jmp    800ed2 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800eaf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800eb2:	8d 50 01             	lea    0x1(%eax),%edx
  800eb5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800eb8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800ebb:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ebe:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800ec1:	8a 12                	mov    (%edx),%dl
  800ec3:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800ec5:	8b 45 10             	mov    0x10(%ebp),%eax
  800ec8:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ecb:	89 55 10             	mov    %edx,0x10(%ebp)
  800ece:	85 c0                	test   %eax,%eax
  800ed0:	75 dd                	jne    800eaf <memmove+0x54>
			*d++ = *s++;

	return dst;
  800ed2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ed5:	c9                   	leave  
  800ed6:	c3                   	ret    

00800ed7 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800ed7:	55                   	push   %ebp
  800ed8:	89 e5                	mov    %esp,%ebp
  800eda:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800edd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800ee3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee6:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800ee9:	eb 2a                	jmp    800f15 <memcmp+0x3e>
		if (*s1 != *s2)
  800eeb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800eee:	8a 10                	mov    (%eax),%dl
  800ef0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ef3:	8a 00                	mov    (%eax),%al
  800ef5:	38 c2                	cmp    %al,%dl
  800ef7:	74 16                	je     800f0f <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800ef9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800efc:	8a 00                	mov    (%eax),%al
  800efe:	0f b6 d0             	movzbl %al,%edx
  800f01:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f04:	8a 00                	mov    (%eax),%al
  800f06:	0f b6 c0             	movzbl %al,%eax
  800f09:	29 c2                	sub    %eax,%edx
  800f0b:	89 d0                	mov    %edx,%eax
  800f0d:	eb 18                	jmp    800f27 <memcmp+0x50>
		s1++, s2++;
  800f0f:	ff 45 fc             	incl   -0x4(%ebp)
  800f12:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800f15:	8b 45 10             	mov    0x10(%ebp),%eax
  800f18:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f1b:	89 55 10             	mov    %edx,0x10(%ebp)
  800f1e:	85 c0                	test   %eax,%eax
  800f20:	75 c9                	jne    800eeb <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800f22:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f27:	c9                   	leave  
  800f28:	c3                   	ret    

00800f29 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800f29:	55                   	push   %ebp
  800f2a:	89 e5                	mov    %esp,%ebp
  800f2c:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800f2f:	8b 55 08             	mov    0x8(%ebp),%edx
  800f32:	8b 45 10             	mov    0x10(%ebp),%eax
  800f35:	01 d0                	add    %edx,%eax
  800f37:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800f3a:	eb 15                	jmp    800f51 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800f3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3f:	8a 00                	mov    (%eax),%al
  800f41:	0f b6 d0             	movzbl %al,%edx
  800f44:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f47:	0f b6 c0             	movzbl %al,%eax
  800f4a:	39 c2                	cmp    %eax,%edx
  800f4c:	74 0d                	je     800f5b <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800f4e:	ff 45 08             	incl   0x8(%ebp)
  800f51:	8b 45 08             	mov    0x8(%ebp),%eax
  800f54:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800f57:	72 e3                	jb     800f3c <memfind+0x13>
  800f59:	eb 01                	jmp    800f5c <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800f5b:	90                   	nop
	return (void *) s;
  800f5c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f5f:	c9                   	leave  
  800f60:	c3                   	ret    

00800f61 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800f61:	55                   	push   %ebp
  800f62:	89 e5                	mov    %esp,%ebp
  800f64:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800f67:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800f6e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f75:	eb 03                	jmp    800f7a <strtol+0x19>
		s++;
  800f77:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7d:	8a 00                	mov    (%eax),%al
  800f7f:	3c 20                	cmp    $0x20,%al
  800f81:	74 f4                	je     800f77 <strtol+0x16>
  800f83:	8b 45 08             	mov    0x8(%ebp),%eax
  800f86:	8a 00                	mov    (%eax),%al
  800f88:	3c 09                	cmp    $0x9,%al
  800f8a:	74 eb                	je     800f77 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8f:	8a 00                	mov    (%eax),%al
  800f91:	3c 2b                	cmp    $0x2b,%al
  800f93:	75 05                	jne    800f9a <strtol+0x39>
		s++;
  800f95:	ff 45 08             	incl   0x8(%ebp)
  800f98:	eb 13                	jmp    800fad <strtol+0x4c>
	else if (*s == '-')
  800f9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9d:	8a 00                	mov    (%eax),%al
  800f9f:	3c 2d                	cmp    $0x2d,%al
  800fa1:	75 0a                	jne    800fad <strtol+0x4c>
		s++, neg = 1;
  800fa3:	ff 45 08             	incl   0x8(%ebp)
  800fa6:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800fad:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fb1:	74 06                	je     800fb9 <strtol+0x58>
  800fb3:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800fb7:	75 20                	jne    800fd9 <strtol+0x78>
  800fb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbc:	8a 00                	mov    (%eax),%al
  800fbe:	3c 30                	cmp    $0x30,%al
  800fc0:	75 17                	jne    800fd9 <strtol+0x78>
  800fc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc5:	40                   	inc    %eax
  800fc6:	8a 00                	mov    (%eax),%al
  800fc8:	3c 78                	cmp    $0x78,%al
  800fca:	75 0d                	jne    800fd9 <strtol+0x78>
		s += 2, base = 16;
  800fcc:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800fd0:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800fd7:	eb 28                	jmp    801001 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800fd9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fdd:	75 15                	jne    800ff4 <strtol+0x93>
  800fdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe2:	8a 00                	mov    (%eax),%al
  800fe4:	3c 30                	cmp    $0x30,%al
  800fe6:	75 0c                	jne    800ff4 <strtol+0x93>
		s++, base = 8;
  800fe8:	ff 45 08             	incl   0x8(%ebp)
  800feb:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800ff2:	eb 0d                	jmp    801001 <strtol+0xa0>
	else if (base == 0)
  800ff4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ff8:	75 07                	jne    801001 <strtol+0xa0>
		base = 10;
  800ffa:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801001:	8b 45 08             	mov    0x8(%ebp),%eax
  801004:	8a 00                	mov    (%eax),%al
  801006:	3c 2f                	cmp    $0x2f,%al
  801008:	7e 19                	jle    801023 <strtol+0xc2>
  80100a:	8b 45 08             	mov    0x8(%ebp),%eax
  80100d:	8a 00                	mov    (%eax),%al
  80100f:	3c 39                	cmp    $0x39,%al
  801011:	7f 10                	jg     801023 <strtol+0xc2>
			dig = *s - '0';
  801013:	8b 45 08             	mov    0x8(%ebp),%eax
  801016:	8a 00                	mov    (%eax),%al
  801018:	0f be c0             	movsbl %al,%eax
  80101b:	83 e8 30             	sub    $0x30,%eax
  80101e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801021:	eb 42                	jmp    801065 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801023:	8b 45 08             	mov    0x8(%ebp),%eax
  801026:	8a 00                	mov    (%eax),%al
  801028:	3c 60                	cmp    $0x60,%al
  80102a:	7e 19                	jle    801045 <strtol+0xe4>
  80102c:	8b 45 08             	mov    0x8(%ebp),%eax
  80102f:	8a 00                	mov    (%eax),%al
  801031:	3c 7a                	cmp    $0x7a,%al
  801033:	7f 10                	jg     801045 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801035:	8b 45 08             	mov    0x8(%ebp),%eax
  801038:	8a 00                	mov    (%eax),%al
  80103a:	0f be c0             	movsbl %al,%eax
  80103d:	83 e8 57             	sub    $0x57,%eax
  801040:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801043:	eb 20                	jmp    801065 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801045:	8b 45 08             	mov    0x8(%ebp),%eax
  801048:	8a 00                	mov    (%eax),%al
  80104a:	3c 40                	cmp    $0x40,%al
  80104c:	7e 39                	jle    801087 <strtol+0x126>
  80104e:	8b 45 08             	mov    0x8(%ebp),%eax
  801051:	8a 00                	mov    (%eax),%al
  801053:	3c 5a                	cmp    $0x5a,%al
  801055:	7f 30                	jg     801087 <strtol+0x126>
			dig = *s - 'A' + 10;
  801057:	8b 45 08             	mov    0x8(%ebp),%eax
  80105a:	8a 00                	mov    (%eax),%al
  80105c:	0f be c0             	movsbl %al,%eax
  80105f:	83 e8 37             	sub    $0x37,%eax
  801062:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801065:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801068:	3b 45 10             	cmp    0x10(%ebp),%eax
  80106b:	7d 19                	jge    801086 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80106d:	ff 45 08             	incl   0x8(%ebp)
  801070:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801073:	0f af 45 10          	imul   0x10(%ebp),%eax
  801077:	89 c2                	mov    %eax,%edx
  801079:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80107c:	01 d0                	add    %edx,%eax
  80107e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801081:	e9 7b ff ff ff       	jmp    801001 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801086:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801087:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80108b:	74 08                	je     801095 <strtol+0x134>
		*endptr = (char *) s;
  80108d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801090:	8b 55 08             	mov    0x8(%ebp),%edx
  801093:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801095:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801099:	74 07                	je     8010a2 <strtol+0x141>
  80109b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80109e:	f7 d8                	neg    %eax
  8010a0:	eb 03                	jmp    8010a5 <strtol+0x144>
  8010a2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8010a5:	c9                   	leave  
  8010a6:	c3                   	ret    

008010a7 <ltostr>:

void
ltostr(long value, char *str)
{
  8010a7:	55                   	push   %ebp
  8010a8:	89 e5                	mov    %esp,%ebp
  8010aa:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8010ad:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8010b4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8010bb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010bf:	79 13                	jns    8010d4 <ltostr+0x2d>
	{
		neg = 1;
  8010c1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8010c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010cb:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8010ce:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8010d1:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8010d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d7:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8010dc:	99                   	cltd   
  8010dd:	f7 f9                	idiv   %ecx
  8010df:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8010e2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010e5:	8d 50 01             	lea    0x1(%eax),%edx
  8010e8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010eb:	89 c2                	mov    %eax,%edx
  8010ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010f0:	01 d0                	add    %edx,%eax
  8010f2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8010f5:	83 c2 30             	add    $0x30,%edx
  8010f8:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8010fa:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8010fd:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801102:	f7 e9                	imul   %ecx
  801104:	c1 fa 02             	sar    $0x2,%edx
  801107:	89 c8                	mov    %ecx,%eax
  801109:	c1 f8 1f             	sar    $0x1f,%eax
  80110c:	29 c2                	sub    %eax,%edx
  80110e:	89 d0                	mov    %edx,%eax
  801110:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801113:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801117:	75 bb                	jne    8010d4 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801119:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801120:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801123:	48                   	dec    %eax
  801124:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801127:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80112b:	74 3d                	je     80116a <ltostr+0xc3>
		start = 1 ;
  80112d:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801134:	eb 34                	jmp    80116a <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801136:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801139:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113c:	01 d0                	add    %edx,%eax
  80113e:	8a 00                	mov    (%eax),%al
  801140:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801143:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801146:	8b 45 0c             	mov    0xc(%ebp),%eax
  801149:	01 c2                	add    %eax,%edx
  80114b:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80114e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801151:	01 c8                	add    %ecx,%eax
  801153:	8a 00                	mov    (%eax),%al
  801155:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801157:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80115a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80115d:	01 c2                	add    %eax,%edx
  80115f:	8a 45 eb             	mov    -0x15(%ebp),%al
  801162:	88 02                	mov    %al,(%edx)
		start++ ;
  801164:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801167:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80116a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80116d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801170:	7c c4                	jl     801136 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801172:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801175:	8b 45 0c             	mov    0xc(%ebp),%eax
  801178:	01 d0                	add    %edx,%eax
  80117a:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80117d:	90                   	nop
  80117e:	c9                   	leave  
  80117f:	c3                   	ret    

00801180 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801180:	55                   	push   %ebp
  801181:	89 e5                	mov    %esp,%ebp
  801183:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801186:	ff 75 08             	pushl  0x8(%ebp)
  801189:	e8 c4 f9 ff ff       	call   800b52 <strlen>
  80118e:	83 c4 04             	add    $0x4,%esp
  801191:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801194:	ff 75 0c             	pushl  0xc(%ebp)
  801197:	e8 b6 f9 ff ff       	call   800b52 <strlen>
  80119c:	83 c4 04             	add    $0x4,%esp
  80119f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8011a2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8011a9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8011b0:	eb 17                	jmp    8011c9 <strcconcat+0x49>
		final[s] = str1[s] ;
  8011b2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b8:	01 c2                	add    %eax,%edx
  8011ba:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8011bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c0:	01 c8                	add    %ecx,%eax
  8011c2:	8a 00                	mov    (%eax),%al
  8011c4:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8011c6:	ff 45 fc             	incl   -0x4(%ebp)
  8011c9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011cc:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8011cf:	7c e1                	jl     8011b2 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8011d1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8011d8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8011df:	eb 1f                	jmp    801200 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8011e1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011e4:	8d 50 01             	lea    0x1(%eax),%edx
  8011e7:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8011ea:	89 c2                	mov    %eax,%edx
  8011ec:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ef:	01 c2                	add    %eax,%edx
  8011f1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011f7:	01 c8                	add    %ecx,%eax
  8011f9:	8a 00                	mov    (%eax),%al
  8011fb:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8011fd:	ff 45 f8             	incl   -0x8(%ebp)
  801200:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801203:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801206:	7c d9                	jl     8011e1 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801208:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80120b:	8b 45 10             	mov    0x10(%ebp),%eax
  80120e:	01 d0                	add    %edx,%eax
  801210:	c6 00 00             	movb   $0x0,(%eax)
}
  801213:	90                   	nop
  801214:	c9                   	leave  
  801215:	c3                   	ret    

00801216 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801216:	55                   	push   %ebp
  801217:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801219:	8b 45 14             	mov    0x14(%ebp),%eax
  80121c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801222:	8b 45 14             	mov    0x14(%ebp),%eax
  801225:	8b 00                	mov    (%eax),%eax
  801227:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80122e:	8b 45 10             	mov    0x10(%ebp),%eax
  801231:	01 d0                	add    %edx,%eax
  801233:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801239:	eb 0c                	jmp    801247 <strsplit+0x31>
			*string++ = 0;
  80123b:	8b 45 08             	mov    0x8(%ebp),%eax
  80123e:	8d 50 01             	lea    0x1(%eax),%edx
  801241:	89 55 08             	mov    %edx,0x8(%ebp)
  801244:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801247:	8b 45 08             	mov    0x8(%ebp),%eax
  80124a:	8a 00                	mov    (%eax),%al
  80124c:	84 c0                	test   %al,%al
  80124e:	74 18                	je     801268 <strsplit+0x52>
  801250:	8b 45 08             	mov    0x8(%ebp),%eax
  801253:	8a 00                	mov    (%eax),%al
  801255:	0f be c0             	movsbl %al,%eax
  801258:	50                   	push   %eax
  801259:	ff 75 0c             	pushl  0xc(%ebp)
  80125c:	e8 83 fa ff ff       	call   800ce4 <strchr>
  801261:	83 c4 08             	add    $0x8,%esp
  801264:	85 c0                	test   %eax,%eax
  801266:	75 d3                	jne    80123b <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801268:	8b 45 08             	mov    0x8(%ebp),%eax
  80126b:	8a 00                	mov    (%eax),%al
  80126d:	84 c0                	test   %al,%al
  80126f:	74 5a                	je     8012cb <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801271:	8b 45 14             	mov    0x14(%ebp),%eax
  801274:	8b 00                	mov    (%eax),%eax
  801276:	83 f8 0f             	cmp    $0xf,%eax
  801279:	75 07                	jne    801282 <strsplit+0x6c>
		{
			return 0;
  80127b:	b8 00 00 00 00       	mov    $0x0,%eax
  801280:	eb 66                	jmp    8012e8 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801282:	8b 45 14             	mov    0x14(%ebp),%eax
  801285:	8b 00                	mov    (%eax),%eax
  801287:	8d 48 01             	lea    0x1(%eax),%ecx
  80128a:	8b 55 14             	mov    0x14(%ebp),%edx
  80128d:	89 0a                	mov    %ecx,(%edx)
  80128f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801296:	8b 45 10             	mov    0x10(%ebp),%eax
  801299:	01 c2                	add    %eax,%edx
  80129b:	8b 45 08             	mov    0x8(%ebp),%eax
  80129e:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8012a0:	eb 03                	jmp    8012a5 <strsplit+0x8f>
			string++;
  8012a2:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8012a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a8:	8a 00                	mov    (%eax),%al
  8012aa:	84 c0                	test   %al,%al
  8012ac:	74 8b                	je     801239 <strsplit+0x23>
  8012ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b1:	8a 00                	mov    (%eax),%al
  8012b3:	0f be c0             	movsbl %al,%eax
  8012b6:	50                   	push   %eax
  8012b7:	ff 75 0c             	pushl  0xc(%ebp)
  8012ba:	e8 25 fa ff ff       	call   800ce4 <strchr>
  8012bf:	83 c4 08             	add    $0x8,%esp
  8012c2:	85 c0                	test   %eax,%eax
  8012c4:	74 dc                	je     8012a2 <strsplit+0x8c>
			string++;
	}
  8012c6:	e9 6e ff ff ff       	jmp    801239 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8012cb:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8012cc:	8b 45 14             	mov    0x14(%ebp),%eax
  8012cf:	8b 00                	mov    (%eax),%eax
  8012d1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8012d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8012db:	01 d0                	add    %edx,%eax
  8012dd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8012e3:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8012e8:	c9                   	leave  
  8012e9:	c3                   	ret    

008012ea <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8012ea:	55                   	push   %ebp
  8012eb:	89 e5                	mov    %esp,%ebp
  8012ed:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8012f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8012f6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012fd:	eb 4a                	jmp    801349 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8012ff:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801302:	8b 45 08             	mov    0x8(%ebp),%eax
  801305:	01 c2                	add    %eax,%edx
  801307:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80130a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130d:	01 c8                	add    %ecx,%eax
  80130f:	8a 00                	mov    (%eax),%al
  801311:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801313:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801316:	8b 45 0c             	mov    0xc(%ebp),%eax
  801319:	01 d0                	add    %edx,%eax
  80131b:	8a 00                	mov    (%eax),%al
  80131d:	3c 40                	cmp    $0x40,%al
  80131f:	7e 25                	jle    801346 <str2lower+0x5c>
  801321:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801324:	8b 45 0c             	mov    0xc(%ebp),%eax
  801327:	01 d0                	add    %edx,%eax
  801329:	8a 00                	mov    (%eax),%al
  80132b:	3c 5a                	cmp    $0x5a,%al
  80132d:	7f 17                	jg     801346 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80132f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801332:	8b 45 08             	mov    0x8(%ebp),%eax
  801335:	01 d0                	add    %edx,%eax
  801337:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80133a:	8b 55 08             	mov    0x8(%ebp),%edx
  80133d:	01 ca                	add    %ecx,%edx
  80133f:	8a 12                	mov    (%edx),%dl
  801341:	83 c2 20             	add    $0x20,%edx
  801344:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801346:	ff 45 fc             	incl   -0x4(%ebp)
  801349:	ff 75 0c             	pushl  0xc(%ebp)
  80134c:	e8 01 f8 ff ff       	call   800b52 <strlen>
  801351:	83 c4 04             	add    $0x4,%esp
  801354:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801357:	7f a6                	jg     8012ff <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801359:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80135c:	c9                   	leave  
  80135d:	c3                   	ret    

0080135e <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  80135e:	55                   	push   %ebp
  80135f:	89 e5                	mov    %esp,%ebp
  801361:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801364:	a1 10 40 80 00       	mov    0x804010,%eax
  801369:	85 c0                	test   %eax,%eax
  80136b:	74 2d                	je     80139a <uheap_init+0x3c>
	{
		buddy_init();
  80136d:	e8 38 0d 00 00       	call   8020aa <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801372:	e8 e2 0b 00 00       	call   801f59 <sys_get_uheap_strategy>
  801377:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  80137c:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801383:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801386:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  80138d:	00 00 80 
		__firstTimeFlag = 0;
  801390:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801397:	00 00 00 
	}
}
  80139a:	90                   	nop
  80139b:	c9                   	leave  
  80139c:	c3                   	ret    

0080139d <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  80139d:	55                   	push   %ebp
  80139e:	89 e5                	mov    %esp,%ebp
  8013a0:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8013a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8013a9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013ac:	05 00 00 00 80       	add    $0x80000000,%eax
  8013b1:	c1 e8 0c             	shr    $0xc,%eax
  8013b4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8013b7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013ba:	c9                   	leave  
  8013bb:	c3                   	ret    

008013bc <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8013bc:	55                   	push   %ebp
  8013bd:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8013bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c2:	05 00 00 08 00       	add    $0x80000,%eax
  8013c7:	c1 e0 0c             	shl    $0xc,%eax
}
  8013ca:	5d                   	pop    %ebp
  8013cb:	c3                   	ret    

008013cc <uremgap>:

void uremgap(uint32 curgap)
{
  8013cc:	55                   	push   %ebp
  8013cd:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8013cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d2:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8013d9:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8013de:	74 1d                	je     8013fd <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8013e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e3:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8013ea:	8b 55 08             	mov    0x8(%ebp),%edx
  8013ed:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  8013f4:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  8013fb:	eb 0f                	jmp    80140c <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  8013fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801400:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801407:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  80140c:	8b 45 08             	mov    0x8(%ebp),%eax
  80140f:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801416:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80141b:	74 1d                	je     80143a <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80141d:	8b 45 08             	mov    0x8(%ebp),%eax
  801420:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801427:	8b 55 08             	mov    0x8(%ebp),%edx
  80142a:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801431:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801438:	eb 0f                	jmp    801449 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  80143a:	8b 45 08             	mov    0x8(%ebp),%eax
  80143d:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801444:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801449:	8b 45 08             	mov    0x8(%ebp),%eax
  80144c:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801453:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801457:	8b 45 08             	mov    0x8(%ebp),%eax
  80145a:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801461:	00 00 00 a0 
}
  801465:	90                   	nop
  801466:	5d                   	pop    %ebp
  801467:	c3                   	ret    

00801468 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801468:	55                   	push   %ebp
  801469:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  80146b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80146e:	8b 55 08             	mov    0x8(%ebp),%edx
  801471:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801478:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  80147f:	75 1a                	jne    80149b <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801481:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801487:	8b 45 0c             	mov    0xc(%ebp),%eax
  80148a:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801491:	8b 45 0c             	mov    0xc(%ebp),%eax
  801494:	a3 08 40 80 00       	mov    %eax,0x804008
  801499:	eb 21                	jmp    8014bc <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  80149b:	8b 45 08             	mov    0x8(%ebp),%eax
  80149e:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  8014a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a8:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  8014af:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014b5:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8014bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bf:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8014c6:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8014cb:	74 16                	je     8014e3 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8014cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d0:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8014d7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014da:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  8014e1:	eb 08                	jmp    8014eb <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  8014e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e6:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  8014eb:	90                   	nop
  8014ec:	5d                   	pop    %ebp
  8014ed:	c3                   	ret    

008014ee <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8014ee:	55                   	push   %ebp
  8014ef:	89 e5                	mov    %esp,%ebp
  8014f1:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  8014f4:	83 ec 0c             	sub    $0xc,%esp
  8014f7:	68 00 10 00 00       	push   $0x1000
  8014fc:	e8 6a 00 00 00       	call   80156b <malloc>
  801501:	83 c4 10             	add    $0x10,%esp
  801504:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801507:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80150b:	75 07                	jne    801514 <create_buddy_space+0x26>
  80150d:	b8 00 00 00 00       	mov    $0x0,%eax
  801512:	eb 22                	jmp    801536 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801514:	83 ec 0c             	sub    $0xc,%esp
  801517:	ff 75 f4             	pushl  -0xc(%ebp)
  80151a:	e8 7e fe ff ff       	call   80139d <ugetindex>
  80151f:	83 c4 10             	add    $0x10,%esp
  801522:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801525:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801528:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  80152f:	01 00 00 00 
	return va;
  801533:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801536:	c9                   	leave  
  801537:	c3                   	ret    

00801538 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801538:	55                   	push   %ebp
  801539:	89 e5                	mov    %esp,%ebp
  80153b:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  80153e:	ff 75 08             	pushl  0x8(%ebp)
  801541:	e8 57 fe ff ff       	call   80139d <ugetindex>
  801546:	83 c4 04             	add    $0x4,%esp
  801549:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  80154c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80154f:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801556:	00 00 00 00 
	free(va);
  80155a:	83 ec 0c             	sub    $0xc,%esp
  80155d:	ff 75 08             	pushl  0x8(%ebp)
  801560:	e8 4c 02 00 00       	call   8017b1 <free>
  801565:	83 c4 10             	add    $0x10,%esp
}
  801568:	90                   	nop
  801569:	c9                   	leave  
  80156a:	c3                   	ret    

0080156b <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80156b:	55                   	push   %ebp
  80156c:	89 e5                	mov    %esp,%ebp
  80156e:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801571:	e8 e8 fd ff ff       	call   80135e <uheap_init>
	if (size == 0) return NULL ;
  801576:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80157a:	75 0a                	jne    801586 <malloc+0x1b>
  80157c:	b8 00 00 00 00       	mov    $0x0,%eax
  801581:	e9 29 02 00 00       	jmp    8017af <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801586:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  80158d:	77 13                	ja     8015a2 <malloc+0x37>
  80158f:	83 ec 0c             	sub    $0xc,%esp
  801592:	ff 75 08             	pushl  0x8(%ebp)
  801595:	e8 ca 0b 00 00       	call   802164 <alloc_block>
  80159a:	83 c4 10             	add    $0x10,%esp
  80159d:	e9 0d 02 00 00       	jmp    8017af <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8015a2:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8015a9:	76 0a                	jbe    8015b5 <malloc+0x4a>
  8015ab:	b8 00 00 00 00       	mov    $0x0,%eax
  8015b0:	e9 fa 01 00 00       	jmp    8017af <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8015b5:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8015bc:	8b 55 08             	mov    0x8(%ebp),%edx
  8015bf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015c2:	01 d0                	add    %edx,%eax
  8015c4:	48                   	dec    %eax
  8015c5:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8015c8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8015cb:	ba 00 00 00 00       	mov    $0x0,%edx
  8015d0:	f7 75 ec             	divl   -0x14(%ebp)
  8015d3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8015d6:	29 d0                	sub    %edx,%eax
  8015d8:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8015db:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8015e2:	a1 08 40 80 00       	mov    0x804008,%eax
  8015e7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8015ea:	eb 4b                	jmp    801637 <malloc+0xcc>
	{
		if(usz[cur] == size){
  8015ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015ef:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8015f6:	3b 45 08             	cmp    0x8(%ebp),%eax
  8015f9:	75 08                	jne    801603 <malloc+0x98>
			mx = cur;
  8015fb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015fe:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801601:	eb 3d                	jmp    801640 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801603:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80160a:	74 18                	je     801624 <malloc+0xb9>
  80160c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80160f:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801616:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801619:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801620:	39 c2                	cmp    %eax,%edx
  801622:	73 06                	jae    80162a <malloc+0xbf>
  801624:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801627:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80162a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80162d:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801634:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801637:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80163e:	75 ac                	jne    8015ec <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801640:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801647:	0f 84 a3 00 00 00    	je     8016f0 <malloc+0x185>
  80164d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801650:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801657:	3b 45 08             	cmp    0x8(%ebp),%eax
  80165a:	0f 86 90 00 00 00    	jbe    8016f0 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801660:	83 ec 0c             	sub    $0xc,%esp
  801663:	ff 75 f0             	pushl  -0x10(%ebp)
  801666:	e8 51 fd ff ff       	call   8013bc <ugetaddr>
  80166b:	83 c4 10             	add    $0x10,%esp
  80166e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801671:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801674:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80167b:	2b 45 08             	sub    0x8(%ebp),%eax
  80167e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801681:	8b 45 08             	mov    0x8(%ebp),%eax
  801684:	c1 e8 0c             	shr    $0xc,%eax
  801687:	89 c2                	mov    %eax,%edx
  801689:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80168c:	01 d0                	add    %edx,%eax
  80168e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801691:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801694:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80169b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80169e:	83 ec 0c             	sub    $0xc,%esp
  8016a1:	ff 75 f0             	pushl  -0x10(%ebp)
  8016a4:	e8 23 fd ff ff       	call   8013cc <uremgap>
  8016a9:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8016ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016af:	8b 55 08             	mov    0x8(%ebp),%edx
  8016b2:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  8016b9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8016bc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8016bf:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  8016c6:	83 ec 08             	sub    $0x8,%esp
  8016c9:	ff 75 dc             	pushl  -0x24(%ebp)
  8016cc:	ff 75 d8             	pushl  -0x28(%ebp)
  8016cf:	e8 94 fd ff ff       	call   801468 <uaddgap>
  8016d4:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8016d7:	83 ec 08             	sub    $0x8,%esp
  8016da:	ff 75 08             	pushl  0x8(%ebp)
  8016dd:	ff 75 e4             	pushl  -0x1c(%ebp)
  8016e0:	e8 a9 09 00 00       	call   80208e <sys_allocate_user_mem>
  8016e5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8016e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8016eb:	e9 bf 00 00 00       	jmp    8017af <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8016f0:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8016f7:	74 51                	je     80174a <malloc+0x1df>
  8016f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016fc:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801703:	3b 45 08             	cmp    0x8(%ebp),%eax
  801706:	75 42                	jne    80174a <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801708:	83 ec 0c             	sub    $0xc,%esp
  80170b:	ff 75 f0             	pushl  -0x10(%ebp)
  80170e:	e8 a9 fc ff ff       	call   8013bc <ugetaddr>
  801713:	83 c4 10             	add    $0x10,%esp
  801716:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801719:	83 ec 0c             	sub    $0xc,%esp
  80171c:	ff 75 f0             	pushl  -0x10(%ebp)
  80171f:	e8 a8 fc ff ff       	call   8013cc <uremgap>
  801724:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801727:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80172a:	8b 55 08             	mov    0x8(%ebp),%edx
  80172d:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801734:	83 ec 08             	sub    $0x8,%esp
  801737:	ff 75 08             	pushl  0x8(%ebp)
  80173a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80173d:	e8 4c 09 00 00       	call   80208e <sys_allocate_user_mem>
  801742:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801745:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801748:	eb 65                	jmp    8017af <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80174a:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80174f:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801754:	29 c2                	sub    %eax,%edx
  801756:	89 d0                	mov    %edx,%eax
  801758:	3b 45 08             	cmp    0x8(%ebp),%eax
  80175b:	73 07                	jae    801764 <malloc+0x1f9>
  80175d:	b8 00 00 00 00       	mov    $0x0,%eax
  801762:	eb 4b                	jmp    8017af <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801764:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801769:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80176c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80176f:	83 ec 0c             	sub    $0xc,%esp
  801772:	50                   	push   %eax
  801773:	e8 25 fc ff ff       	call   80139d <ugetindex>
  801778:	83 c4 10             	add    $0x10,%esp
  80177b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80177e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801781:	8b 55 08             	mov    0x8(%ebp),%edx
  801784:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  80178b:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  801791:	8b 45 08             	mov    0x8(%ebp),%eax
  801794:	01 d0                	add    %edx,%eax
  801796:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  80179b:	83 ec 08             	sub    $0x8,%esp
  80179e:	ff 75 08             	pushl  0x8(%ebp)
  8017a1:	ff 75 d0             	pushl  -0x30(%ebp)
  8017a4:	e8 e5 08 00 00       	call   80208e <sys_allocate_user_mem>
  8017a9:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8017ac:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8017af:	c9                   	leave  
  8017b0:	c3                   	ret    

008017b1 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8017b1:	55                   	push   %ebp
  8017b2:	89 e5                	mov    %esp,%ebp
  8017b4:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8017b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ba:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8017bd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017c0:	85 c0                	test   %eax,%eax
  8017c2:	0f 89 fd 01 00 00    	jns    8019c5 <free+0x214>
  8017c8:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8017cd:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8017d0:	0f 83 ef 01 00 00    	jae    8019c5 <free+0x214>
  8017d6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8017da:	0f 84 e5 01 00 00    	je     8019c5 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8017e0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017e3:	50                   	push   %eax
  8017e4:	e8 b4 fb ff ff       	call   80139d <ugetindex>
  8017e9:	83 c4 04             	add    $0x4,%esp
  8017ec:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8017ef:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017f2:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  8017f9:	85 c0                	test   %eax,%eax
  8017fb:	74 13                	je     801810 <free+0x5f>
		free_block(virtual_address);
  8017fd:	83 ec 0c             	sub    $0xc,%esp
  801800:	ff 75 08             	pushl  0x8(%ebp)
  801803:	e8 12 0e 00 00       	call   80261a <free_block>
  801808:	83 c4 10             	add    $0x10,%esp
		return;
  80180b:	e9 b9 01 00 00       	jmp    8019c9 <free+0x218>
	}
	uint32 size = usz[index];
  801810:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801813:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80181a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80181d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801820:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801823:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80182a:	a1 08 40 80 00       	mov    0x804008,%eax
  80182f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801832:	eb 1b                	jmp    80184f <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801834:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801837:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80183a:	73 1e                	jae    80185a <free+0xa9>
  80183c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80183f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801842:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801845:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80184c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80184f:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801856:	75 dc                	jne    801834 <free+0x83>
  801858:	eb 01                	jmp    80185b <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80185a:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80185b:	83 ec 08             	sub    $0x8,%esp
  80185e:	ff 75 e0             	pushl  -0x20(%ebp)
  801861:	ff 75 f0             	pushl  -0x10(%ebp)
  801864:	e8 ff fb ff ff       	call   801468 <uaddgap>
  801869:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80186c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80186f:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801876:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801879:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80187c:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801883:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801886:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80188d:	74 55                	je     8018e4 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80188f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801892:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801899:	c1 e8 0c             	shr    $0xc,%eax
  80189c:	89 c2                	mov    %eax,%edx
  80189e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018a1:	01 d0                	add    %edx,%eax
  8018a3:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8018a6:	75 3c                	jne    8018e4 <free+0x133>
			usz[cur] += usz[nxt];
  8018a8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018ab:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8018b2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018b5:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8018bc:	01 c2                	add    %eax,%edx
  8018be:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018c1:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  8018c8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018cb:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8018d2:	00 00 00 00 
			uremgap(nxt);
  8018d6:	83 ec 0c             	sub    $0xc,%esp
  8018d9:	ff 75 dc             	pushl  -0x24(%ebp)
  8018dc:	e8 eb fa ff ff       	call   8013cc <uremgap>
  8018e1:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8018e4:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8018eb:	74 5b                	je     801948 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8018ed:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018f0:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8018f7:	c1 e8 0c             	shr    $0xc,%eax
  8018fa:	89 c2                	mov    %eax,%edx
  8018fc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018ff:	01 d0                	add    %edx,%eax
  801901:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801904:	75 42                	jne    801948 <free+0x197>
			usz[prv] += usz[cur];
  801906:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801909:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801910:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801913:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80191a:	01 c2                	add    %eax,%edx
  80191c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80191f:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  801926:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801929:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801930:	00 00 00 00 
			uremgap(cur);
  801934:	83 ec 0c             	sub    $0xc,%esp
  801937:	ff 75 e0             	pushl  -0x20(%ebp)
  80193a:	e8 8d fa ff ff       	call   8013cc <uremgap>
  80193f:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801942:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801945:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801948:	83 ec 08             	sub    $0x8,%esp
  80194b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80194e:	ff 75 ec             	pushl  -0x14(%ebp)
  801951:	e8 1c 07 00 00       	call   802072 <sys_free_user_mem>
  801956:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801959:	eb 5c                	jmp    8019b7 <free+0x206>
		uint32 tmp = ULastGap;
  80195b:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801960:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801963:	83 ec 0c             	sub    $0xc,%esp
  801966:	ff 75 d4             	pushl  -0x2c(%ebp)
  801969:	e8 4e fa ff ff       	call   8013bc <ugetaddr>
  80196e:	83 c4 10             	add    $0x10,%esp
  801971:	89 c2                	mov    %eax,%edx
  801973:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801976:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80197d:	01 c2                	add    %eax,%edx
  80197f:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801984:	39 c2                	cmp    %eax,%edx
  801986:	75 40                	jne    8019c8 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801988:	83 ec 0c             	sub    $0xc,%esp
  80198b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80198e:	e8 29 fa ff ff       	call   8013bc <ugetaddr>
  801993:	83 c4 10             	add    $0x10,%esp
  801996:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  80199b:	83 ec 0c             	sub    $0xc,%esp
  80199e:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019a1:	e8 26 fa ff ff       	call   8013cc <uremgap>
  8019a6:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8019a9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019ac:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8019b3:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8019b7:	a1 0c 40 80 00       	mov    0x80400c,%eax
  8019bc:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8019c1:	75 98                	jne    80195b <free+0x1aa>
  8019c3:	eb 04                	jmp    8019c9 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8019c5:	90                   	nop
  8019c6:	eb 01                	jmp    8019c9 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8019c8:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8019c9:	c9                   	leave  
  8019ca:	c3                   	ret    

008019cb <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8019cb:	55                   	push   %ebp
  8019cc:	89 e5                	mov    %esp,%ebp
  8019ce:	83 ec 38             	sub    $0x38,%esp
  8019d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8019d4:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8019d7:	e8 82 f9 ff ff       	call   80135e <uheap_init>
	if (size == 0) return NULL ;
  8019dc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8019e0:	75 0a                	jne    8019ec <smalloc+0x21>
  8019e2:	b8 00 00 00 00       	mov    $0x0,%eax
  8019e7:	e9 87 00 00 00       	jmp    801a73 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8019ec:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8019f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019f9:	01 d0                	add    %edx,%eax
  8019fb:	48                   	dec    %eax
  8019fc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8019ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a02:	ba 00 00 00 00       	mov    $0x0,%edx
  801a07:	f7 75 f4             	divl   -0xc(%ebp)
  801a0a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a0d:	29 d0                	sub    %edx,%eax
  801a0f:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801a12:	83 ec 0c             	sub    $0xc,%esp
  801a15:	ff 75 ec             	pushl  -0x14(%ebp)
  801a18:	e8 4e fb ff ff       	call   80156b <malloc>
  801a1d:	83 c4 10             	add    $0x10,%esp
  801a20:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801a23:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801a27:	75 07                	jne    801a30 <smalloc+0x65>
  801a29:	b8 00 00 00 00       	mov    $0x0,%eax
  801a2e:	eb 43                	jmp    801a73 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801a30:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801a34:	ff 75 e8             	pushl  -0x18(%ebp)
  801a37:	50                   	push   %eax
  801a38:	ff 75 0c             	pushl  0xc(%ebp)
  801a3b:	ff 75 08             	pushl  0x8(%ebp)
  801a3e:	e8 eb 02 00 00       	call   801d2e <sys_create_shared_object>
  801a43:	83 c4 10             	add    $0x10,%esp
  801a46:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801a49:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801a4d:	74 0c                	je     801a5b <smalloc+0x90>
  801a4f:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801a53:	74 06                	je     801a5b <smalloc+0x90>
  801a55:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801a59:	75 15                	jne    801a70 <smalloc+0xa5>
		free(va);
  801a5b:	83 ec 0c             	sub    $0xc,%esp
  801a5e:	ff 75 e8             	pushl  -0x18(%ebp)
  801a61:	e8 4b fd ff ff       	call   8017b1 <free>
  801a66:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801a69:	b8 00 00 00 00       	mov    $0x0,%eax
  801a6e:	eb 03                	jmp    801a73 <smalloc+0xa8>
	}
	return va;
  801a70:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801a73:	c9                   	leave  
  801a74:	c3                   	ret    

00801a75 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801a75:	55                   	push   %ebp
  801a76:	89 e5                	mov    %esp,%ebp
  801a78:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801a7b:	e8 de f8 ff ff       	call   80135e <uheap_init>
	//==============================================================
	int size = 0;
  801a80:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801a87:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8a:	83 ec 04             	sub    $0x4,%esp
  801a8d:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801a90:	52                   	push   %edx
  801a91:	ff 75 0c             	pushl  0xc(%ebp)
  801a94:	50                   	push   %eax
  801a95:	e8 be 02 00 00       	call   801d58 <sys_get_share_info>
  801a9a:	83 c4 10             	add    $0x10,%esp
  801a9d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801aa0:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801aa4:	75 07                	jne    801aad <sget+0x38>
  801aa6:	b8 00 00 00 00       	mov    $0x0,%eax
  801aab:	eb 6b                	jmp    801b18 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801aad:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801ab4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ab7:	89 c2                	mov    %eax,%edx
  801ab9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801abc:	01 d0                	add    %edx,%eax
  801abe:	48                   	dec    %eax
  801abf:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801ac2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ac5:	ba 00 00 00 00       	mov    $0x0,%edx
  801aca:	f7 75 f0             	divl   -0x10(%ebp)
  801acd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ad0:	29 d0                	sub    %edx,%eax
  801ad2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801ad5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ad8:	83 ec 0c             	sub    $0xc,%esp
  801adb:	50                   	push   %eax
  801adc:	e8 8a fa ff ff       	call   80156b <malloc>
  801ae1:	83 c4 10             	add    $0x10,%esp
  801ae4:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801ae7:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801aeb:	75 07                	jne    801af4 <sget+0x7f>
  801aed:	b8 00 00 00 00       	mov    $0x0,%eax
  801af2:	eb 24                	jmp    801b18 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801af4:	83 ec 08             	sub    $0x8,%esp
  801af7:	ff 75 e8             	pushl  -0x18(%ebp)
  801afa:	ff 75 f4             	pushl  -0xc(%ebp)
  801afd:	e8 74 02 00 00       	call   801d76 <sys_get_shared_object>
  801b02:	83 c4 10             	add    $0x10,%esp
  801b05:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801b08:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801b0c:	75 05                	jne    801b13 <sget+0x9e>
  801b0e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b11:	eb 05                	jmp    801b18 <sget+0xa3>
	else return NULL;
  801b13:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801b18:	c9                   	leave  
  801b19:	c3                   	ret    

00801b1a <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801b1a:	55                   	push   %ebp
  801b1b:	89 e5                	mov    %esp,%ebp
  801b1d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801b20:	83 ec 04             	sub    $0x4,%esp
  801b23:	68 a8 32 80 00       	push   $0x8032a8
  801b28:	68 0b 01 00 00       	push   $0x10b
  801b2d:	68 cc 32 80 00       	push   $0x8032cc
  801b32:	e8 1f 0d 00 00       	call   802856 <_panic>

00801b37 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801b37:	55                   	push   %ebp
  801b38:	89 e5                	mov    %esp,%ebp
  801b3a:	57                   	push   %edi
  801b3b:	56                   	push   %esi
  801b3c:	53                   	push   %ebx
  801b3d:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801b40:	8b 45 08             	mov    0x8(%ebp),%eax
  801b43:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b46:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b49:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b4c:	8b 7d 18             	mov    0x18(%ebp),%edi
  801b4f:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801b52:	cd 30                	int    $0x30
  801b54:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801b57:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801b5a:	83 c4 10             	add    $0x10,%esp
  801b5d:	5b                   	pop    %ebx
  801b5e:	5e                   	pop    %esi
  801b5f:	5f                   	pop    %edi
  801b60:	5d                   	pop    %ebp
  801b61:	c3                   	ret    

00801b62 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801b62:	55                   	push   %ebp
  801b63:	89 e5                	mov    %esp,%ebp
  801b65:	83 ec 04             	sub    $0x4,%esp
  801b68:	8b 45 10             	mov    0x10(%ebp),%eax
  801b6b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801b6e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b71:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801b75:	8b 45 08             	mov    0x8(%ebp),%eax
  801b78:	6a 00                	push   $0x0
  801b7a:	51                   	push   %ecx
  801b7b:	52                   	push   %edx
  801b7c:	ff 75 0c             	pushl  0xc(%ebp)
  801b7f:	50                   	push   %eax
  801b80:	6a 00                	push   $0x0
  801b82:	e8 b0 ff ff ff       	call   801b37 <syscall>
  801b87:	83 c4 18             	add    $0x18,%esp
}
  801b8a:	90                   	nop
  801b8b:	c9                   	leave  
  801b8c:	c3                   	ret    

00801b8d <sys_cgetc>:

int
sys_cgetc(void)
{
  801b8d:	55                   	push   %ebp
  801b8e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801b90:	6a 00                	push   $0x0
  801b92:	6a 00                	push   $0x0
  801b94:	6a 00                	push   $0x0
  801b96:	6a 00                	push   $0x0
  801b98:	6a 00                	push   $0x0
  801b9a:	6a 02                	push   $0x2
  801b9c:	e8 96 ff ff ff       	call   801b37 <syscall>
  801ba1:	83 c4 18             	add    $0x18,%esp
}
  801ba4:	c9                   	leave  
  801ba5:	c3                   	ret    

00801ba6 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801ba6:	55                   	push   %ebp
  801ba7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801ba9:	6a 00                	push   $0x0
  801bab:	6a 00                	push   $0x0
  801bad:	6a 00                	push   $0x0
  801baf:	6a 00                	push   $0x0
  801bb1:	6a 00                	push   $0x0
  801bb3:	6a 03                	push   $0x3
  801bb5:	e8 7d ff ff ff       	call   801b37 <syscall>
  801bba:	83 c4 18             	add    $0x18,%esp
}
  801bbd:	90                   	nop
  801bbe:	c9                   	leave  
  801bbf:	c3                   	ret    

00801bc0 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801bc0:	55                   	push   %ebp
  801bc1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801bc3:	6a 00                	push   $0x0
  801bc5:	6a 00                	push   $0x0
  801bc7:	6a 00                	push   $0x0
  801bc9:	6a 00                	push   $0x0
  801bcb:	6a 00                	push   $0x0
  801bcd:	6a 04                	push   $0x4
  801bcf:	e8 63 ff ff ff       	call   801b37 <syscall>
  801bd4:	83 c4 18             	add    $0x18,%esp
}
  801bd7:	90                   	nop
  801bd8:	c9                   	leave  
  801bd9:	c3                   	ret    

00801bda <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801bda:	55                   	push   %ebp
  801bdb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801bdd:	8b 55 0c             	mov    0xc(%ebp),%edx
  801be0:	8b 45 08             	mov    0x8(%ebp),%eax
  801be3:	6a 00                	push   $0x0
  801be5:	6a 00                	push   $0x0
  801be7:	6a 00                	push   $0x0
  801be9:	52                   	push   %edx
  801bea:	50                   	push   %eax
  801beb:	6a 08                	push   $0x8
  801bed:	e8 45 ff ff ff       	call   801b37 <syscall>
  801bf2:	83 c4 18             	add    $0x18,%esp
}
  801bf5:	c9                   	leave  
  801bf6:	c3                   	ret    

00801bf7 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801bf7:	55                   	push   %ebp
  801bf8:	89 e5                	mov    %esp,%ebp
  801bfa:	56                   	push   %esi
  801bfb:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801bfc:	8b 75 18             	mov    0x18(%ebp),%esi
  801bff:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c02:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c05:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c08:	8b 45 08             	mov    0x8(%ebp),%eax
  801c0b:	56                   	push   %esi
  801c0c:	53                   	push   %ebx
  801c0d:	51                   	push   %ecx
  801c0e:	52                   	push   %edx
  801c0f:	50                   	push   %eax
  801c10:	6a 09                	push   $0x9
  801c12:	e8 20 ff ff ff       	call   801b37 <syscall>
  801c17:	83 c4 18             	add    $0x18,%esp
}
  801c1a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801c1d:	5b                   	pop    %ebx
  801c1e:	5e                   	pop    %esi
  801c1f:	5d                   	pop    %ebp
  801c20:	c3                   	ret    

00801c21 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801c21:	55                   	push   %ebp
  801c22:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801c24:	6a 00                	push   $0x0
  801c26:	6a 00                	push   $0x0
  801c28:	6a 00                	push   $0x0
  801c2a:	6a 00                	push   $0x0
  801c2c:	ff 75 08             	pushl  0x8(%ebp)
  801c2f:	6a 0a                	push   $0xa
  801c31:	e8 01 ff ff ff       	call   801b37 <syscall>
  801c36:	83 c4 18             	add    $0x18,%esp
}
  801c39:	c9                   	leave  
  801c3a:	c3                   	ret    

00801c3b <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801c3b:	55                   	push   %ebp
  801c3c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801c3e:	6a 00                	push   $0x0
  801c40:	6a 00                	push   $0x0
  801c42:	6a 00                	push   $0x0
  801c44:	ff 75 0c             	pushl  0xc(%ebp)
  801c47:	ff 75 08             	pushl  0x8(%ebp)
  801c4a:	6a 0b                	push   $0xb
  801c4c:	e8 e6 fe ff ff       	call   801b37 <syscall>
  801c51:	83 c4 18             	add    $0x18,%esp
}
  801c54:	c9                   	leave  
  801c55:	c3                   	ret    

00801c56 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801c56:	55                   	push   %ebp
  801c57:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801c59:	6a 00                	push   $0x0
  801c5b:	6a 00                	push   $0x0
  801c5d:	6a 00                	push   $0x0
  801c5f:	6a 00                	push   $0x0
  801c61:	6a 00                	push   $0x0
  801c63:	6a 0c                	push   $0xc
  801c65:	e8 cd fe ff ff       	call   801b37 <syscall>
  801c6a:	83 c4 18             	add    $0x18,%esp
}
  801c6d:	c9                   	leave  
  801c6e:	c3                   	ret    

00801c6f <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801c6f:	55                   	push   %ebp
  801c70:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801c72:	6a 00                	push   $0x0
  801c74:	6a 00                	push   $0x0
  801c76:	6a 00                	push   $0x0
  801c78:	6a 00                	push   $0x0
  801c7a:	6a 00                	push   $0x0
  801c7c:	6a 0d                	push   $0xd
  801c7e:	e8 b4 fe ff ff       	call   801b37 <syscall>
  801c83:	83 c4 18             	add    $0x18,%esp
}
  801c86:	c9                   	leave  
  801c87:	c3                   	ret    

00801c88 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801c88:	55                   	push   %ebp
  801c89:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801c8b:	6a 00                	push   $0x0
  801c8d:	6a 00                	push   $0x0
  801c8f:	6a 00                	push   $0x0
  801c91:	6a 00                	push   $0x0
  801c93:	6a 00                	push   $0x0
  801c95:	6a 0e                	push   $0xe
  801c97:	e8 9b fe ff ff       	call   801b37 <syscall>
  801c9c:	83 c4 18             	add    $0x18,%esp
}
  801c9f:	c9                   	leave  
  801ca0:	c3                   	ret    

00801ca1 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801ca1:	55                   	push   %ebp
  801ca2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801ca4:	6a 00                	push   $0x0
  801ca6:	6a 00                	push   $0x0
  801ca8:	6a 00                	push   $0x0
  801caa:	6a 00                	push   $0x0
  801cac:	6a 00                	push   $0x0
  801cae:	6a 0f                	push   $0xf
  801cb0:	e8 82 fe ff ff       	call   801b37 <syscall>
  801cb5:	83 c4 18             	add    $0x18,%esp
}
  801cb8:	c9                   	leave  
  801cb9:	c3                   	ret    

00801cba <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801cba:	55                   	push   %ebp
  801cbb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801cbd:	6a 00                	push   $0x0
  801cbf:	6a 00                	push   $0x0
  801cc1:	6a 00                	push   $0x0
  801cc3:	6a 00                	push   $0x0
  801cc5:	ff 75 08             	pushl  0x8(%ebp)
  801cc8:	6a 10                	push   $0x10
  801cca:	e8 68 fe ff ff       	call   801b37 <syscall>
  801ccf:	83 c4 18             	add    $0x18,%esp
}
  801cd2:	c9                   	leave  
  801cd3:	c3                   	ret    

00801cd4 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801cd4:	55                   	push   %ebp
  801cd5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801cd7:	6a 00                	push   $0x0
  801cd9:	6a 00                	push   $0x0
  801cdb:	6a 00                	push   $0x0
  801cdd:	6a 00                	push   $0x0
  801cdf:	6a 00                	push   $0x0
  801ce1:	6a 11                	push   $0x11
  801ce3:	e8 4f fe ff ff       	call   801b37 <syscall>
  801ce8:	83 c4 18             	add    $0x18,%esp
}
  801ceb:	90                   	nop
  801cec:	c9                   	leave  
  801ced:	c3                   	ret    

00801cee <sys_cputc>:

void
sys_cputc(const char c)
{
  801cee:	55                   	push   %ebp
  801cef:	89 e5                	mov    %esp,%ebp
  801cf1:	83 ec 04             	sub    $0x4,%esp
  801cf4:	8b 45 08             	mov    0x8(%ebp),%eax
  801cf7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801cfa:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801cfe:	6a 00                	push   $0x0
  801d00:	6a 00                	push   $0x0
  801d02:	6a 00                	push   $0x0
  801d04:	6a 00                	push   $0x0
  801d06:	50                   	push   %eax
  801d07:	6a 01                	push   $0x1
  801d09:	e8 29 fe ff ff       	call   801b37 <syscall>
  801d0e:	83 c4 18             	add    $0x18,%esp
}
  801d11:	90                   	nop
  801d12:	c9                   	leave  
  801d13:	c3                   	ret    

00801d14 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801d14:	55                   	push   %ebp
  801d15:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801d17:	6a 00                	push   $0x0
  801d19:	6a 00                	push   $0x0
  801d1b:	6a 00                	push   $0x0
  801d1d:	6a 00                	push   $0x0
  801d1f:	6a 00                	push   $0x0
  801d21:	6a 14                	push   $0x14
  801d23:	e8 0f fe ff ff       	call   801b37 <syscall>
  801d28:	83 c4 18             	add    $0x18,%esp
}
  801d2b:	90                   	nop
  801d2c:	c9                   	leave  
  801d2d:	c3                   	ret    

00801d2e <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801d2e:	55                   	push   %ebp
  801d2f:	89 e5                	mov    %esp,%ebp
  801d31:	83 ec 04             	sub    $0x4,%esp
  801d34:	8b 45 10             	mov    0x10(%ebp),%eax
  801d37:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801d3a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d3d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d41:	8b 45 08             	mov    0x8(%ebp),%eax
  801d44:	6a 00                	push   $0x0
  801d46:	51                   	push   %ecx
  801d47:	52                   	push   %edx
  801d48:	ff 75 0c             	pushl  0xc(%ebp)
  801d4b:	50                   	push   %eax
  801d4c:	6a 15                	push   $0x15
  801d4e:	e8 e4 fd ff ff       	call   801b37 <syscall>
  801d53:	83 c4 18             	add    $0x18,%esp
}
  801d56:	c9                   	leave  
  801d57:	c3                   	ret    

00801d58 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801d58:	55                   	push   %ebp
  801d59:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801d5b:	8b 55 10             	mov    0x10(%ebp),%edx
  801d5e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d61:	6a 00                	push   $0x0
  801d63:	6a 00                	push   $0x0
  801d65:	52                   	push   %edx
  801d66:	50                   	push   %eax
  801d67:	ff 75 08             	pushl  0x8(%ebp)
  801d6a:	6a 16                	push   $0x16
  801d6c:	e8 c6 fd ff ff       	call   801b37 <syscall>
  801d71:	83 c4 18             	add    $0x18,%esp
}
  801d74:	c9                   	leave  
  801d75:	c3                   	ret    

00801d76 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801d76:	55                   	push   %ebp
  801d77:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801d79:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d7c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d7f:	6a 00                	push   $0x0
  801d81:	6a 00                	push   $0x0
  801d83:	6a 00                	push   $0x0
  801d85:	52                   	push   %edx
  801d86:	50                   	push   %eax
  801d87:	6a 17                	push   $0x17
  801d89:	e8 a9 fd ff ff       	call   801b37 <syscall>
  801d8e:	83 c4 18             	add    $0x18,%esp
}
  801d91:	c9                   	leave  
  801d92:	c3                   	ret    

00801d93 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801d93:	55                   	push   %ebp
  801d94:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801d96:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d99:	8b 45 08             	mov    0x8(%ebp),%eax
  801d9c:	6a 00                	push   $0x0
  801d9e:	6a 00                	push   $0x0
  801da0:	6a 00                	push   $0x0
  801da2:	52                   	push   %edx
  801da3:	50                   	push   %eax
  801da4:	6a 18                	push   $0x18
  801da6:	e8 8c fd ff ff       	call   801b37 <syscall>
  801dab:	83 c4 18             	add    $0x18,%esp
}
  801dae:	c9                   	leave  
  801daf:	c3                   	ret    

00801db0 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801db0:	55                   	push   %ebp
  801db1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801db3:	8b 45 08             	mov    0x8(%ebp),%eax
  801db6:	6a 00                	push   $0x0
  801db8:	ff 75 14             	pushl  0x14(%ebp)
  801dbb:	ff 75 10             	pushl  0x10(%ebp)
  801dbe:	ff 75 0c             	pushl  0xc(%ebp)
  801dc1:	50                   	push   %eax
  801dc2:	6a 19                	push   $0x19
  801dc4:	e8 6e fd ff ff       	call   801b37 <syscall>
  801dc9:	83 c4 18             	add    $0x18,%esp
}
  801dcc:	c9                   	leave  
  801dcd:	c3                   	ret    

00801dce <sys_run_env>:

void sys_run_env(int32 envId)
{
  801dce:	55                   	push   %ebp
  801dcf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801dd1:	8b 45 08             	mov    0x8(%ebp),%eax
  801dd4:	6a 00                	push   $0x0
  801dd6:	6a 00                	push   $0x0
  801dd8:	6a 00                	push   $0x0
  801dda:	6a 00                	push   $0x0
  801ddc:	50                   	push   %eax
  801ddd:	6a 1a                	push   $0x1a
  801ddf:	e8 53 fd ff ff       	call   801b37 <syscall>
  801de4:	83 c4 18             	add    $0x18,%esp
}
  801de7:	90                   	nop
  801de8:	c9                   	leave  
  801de9:	c3                   	ret    

00801dea <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801dea:	55                   	push   %ebp
  801deb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801ded:	8b 45 08             	mov    0x8(%ebp),%eax
  801df0:	6a 00                	push   $0x0
  801df2:	6a 00                	push   $0x0
  801df4:	6a 00                	push   $0x0
  801df6:	6a 00                	push   $0x0
  801df8:	50                   	push   %eax
  801df9:	6a 1b                	push   $0x1b
  801dfb:	e8 37 fd ff ff       	call   801b37 <syscall>
  801e00:	83 c4 18             	add    $0x18,%esp
}
  801e03:	c9                   	leave  
  801e04:	c3                   	ret    

00801e05 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801e05:	55                   	push   %ebp
  801e06:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801e08:	6a 00                	push   $0x0
  801e0a:	6a 00                	push   $0x0
  801e0c:	6a 00                	push   $0x0
  801e0e:	6a 00                	push   $0x0
  801e10:	6a 00                	push   $0x0
  801e12:	6a 05                	push   $0x5
  801e14:	e8 1e fd ff ff       	call   801b37 <syscall>
  801e19:	83 c4 18             	add    $0x18,%esp
}
  801e1c:	c9                   	leave  
  801e1d:	c3                   	ret    

00801e1e <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801e1e:	55                   	push   %ebp
  801e1f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801e21:	6a 00                	push   $0x0
  801e23:	6a 00                	push   $0x0
  801e25:	6a 00                	push   $0x0
  801e27:	6a 00                	push   $0x0
  801e29:	6a 00                	push   $0x0
  801e2b:	6a 06                	push   $0x6
  801e2d:	e8 05 fd ff ff       	call   801b37 <syscall>
  801e32:	83 c4 18             	add    $0x18,%esp
}
  801e35:	c9                   	leave  
  801e36:	c3                   	ret    

00801e37 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801e37:	55                   	push   %ebp
  801e38:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801e3a:	6a 00                	push   $0x0
  801e3c:	6a 00                	push   $0x0
  801e3e:	6a 00                	push   $0x0
  801e40:	6a 00                	push   $0x0
  801e42:	6a 00                	push   $0x0
  801e44:	6a 07                	push   $0x7
  801e46:	e8 ec fc ff ff       	call   801b37 <syscall>
  801e4b:	83 c4 18             	add    $0x18,%esp
}
  801e4e:	c9                   	leave  
  801e4f:	c3                   	ret    

00801e50 <sys_exit_env>:


void sys_exit_env(void)
{
  801e50:	55                   	push   %ebp
  801e51:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801e53:	6a 00                	push   $0x0
  801e55:	6a 00                	push   $0x0
  801e57:	6a 00                	push   $0x0
  801e59:	6a 00                	push   $0x0
  801e5b:	6a 00                	push   $0x0
  801e5d:	6a 1c                	push   $0x1c
  801e5f:	e8 d3 fc ff ff       	call   801b37 <syscall>
  801e64:	83 c4 18             	add    $0x18,%esp
}
  801e67:	90                   	nop
  801e68:	c9                   	leave  
  801e69:	c3                   	ret    

00801e6a <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801e6a:	55                   	push   %ebp
  801e6b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801e6d:	6a 00                	push   $0x0
  801e6f:	6a 00                	push   $0x0
  801e71:	ff 75 10             	pushl  0x10(%ebp)
  801e74:	ff 75 0c             	pushl  0xc(%ebp)
  801e77:	ff 75 08             	pushl  0x8(%ebp)
  801e7a:	6a 13                	push   $0x13
  801e7c:	e8 b6 fc ff ff       	call   801b37 <syscall>
  801e81:	83 c4 18             	add    $0x18,%esp
	return ;
  801e84:	90                   	nop
}
  801e85:	c9                   	leave  
  801e86:	c3                   	ret    

00801e87 <sys_rcr2>:
uint32 sys_rcr2()
{
  801e87:	55                   	push   %ebp
  801e88:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801e8a:	6a 00                	push   $0x0
  801e8c:	6a 00                	push   $0x0
  801e8e:	6a 00                	push   $0x0
  801e90:	6a 00                	push   $0x0
  801e92:	6a 00                	push   $0x0
  801e94:	6a 1e                	push   $0x1e
  801e96:	e8 9c fc ff ff       	call   801b37 <syscall>
  801e9b:	83 c4 18             	add    $0x18,%esp
}
  801e9e:	c9                   	leave  
  801e9f:	c3                   	ret    

00801ea0 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801ea0:	55                   	push   %ebp
  801ea1:	89 e5                	mov    %esp,%ebp
  801ea3:	83 ec 04             	sub    $0x4,%esp
  801ea6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ea9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801eac:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801eb0:	6a 00                	push   $0x0
  801eb2:	6a 00                	push   $0x0
  801eb4:	6a 00                	push   $0x0
  801eb6:	6a 00                	push   $0x0
  801eb8:	50                   	push   %eax
  801eb9:	6a 1f                	push   $0x1f
  801ebb:	e8 77 fc ff ff       	call   801b37 <syscall>
  801ec0:	83 c4 18             	add    $0x18,%esp
	return ;
  801ec3:	90                   	nop
}
  801ec4:	c9                   	leave  
  801ec5:	c3                   	ret    

00801ec6 <rsttst>:
void rsttst()
{
  801ec6:	55                   	push   %ebp
  801ec7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801ec9:	6a 00                	push   $0x0
  801ecb:	6a 00                	push   $0x0
  801ecd:	6a 00                	push   $0x0
  801ecf:	6a 00                	push   $0x0
  801ed1:	6a 00                	push   $0x0
  801ed3:	6a 21                	push   $0x21
  801ed5:	e8 5d fc ff ff       	call   801b37 <syscall>
  801eda:	83 c4 18             	add    $0x18,%esp
	return ;
  801edd:	90                   	nop
}
  801ede:	c9                   	leave  
  801edf:	c3                   	ret    

00801ee0 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801ee0:	55                   	push   %ebp
  801ee1:	89 e5                	mov    %esp,%ebp
  801ee3:	83 ec 04             	sub    $0x4,%esp
  801ee6:	8b 45 14             	mov    0x14(%ebp),%eax
  801ee9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801eec:	8b 55 18             	mov    0x18(%ebp),%edx
  801eef:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ef3:	52                   	push   %edx
  801ef4:	50                   	push   %eax
  801ef5:	ff 75 10             	pushl  0x10(%ebp)
  801ef8:	ff 75 0c             	pushl  0xc(%ebp)
  801efb:	ff 75 08             	pushl  0x8(%ebp)
  801efe:	6a 20                	push   $0x20
  801f00:	e8 32 fc ff ff       	call   801b37 <syscall>
  801f05:	83 c4 18             	add    $0x18,%esp
	return ;
  801f08:	90                   	nop
}
  801f09:	c9                   	leave  
  801f0a:	c3                   	ret    

00801f0b <chktst>:
void chktst(uint32 n)
{
  801f0b:	55                   	push   %ebp
  801f0c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801f0e:	6a 00                	push   $0x0
  801f10:	6a 00                	push   $0x0
  801f12:	6a 00                	push   $0x0
  801f14:	6a 00                	push   $0x0
  801f16:	ff 75 08             	pushl  0x8(%ebp)
  801f19:	6a 22                	push   $0x22
  801f1b:	e8 17 fc ff ff       	call   801b37 <syscall>
  801f20:	83 c4 18             	add    $0x18,%esp
	return ;
  801f23:	90                   	nop
}
  801f24:	c9                   	leave  
  801f25:	c3                   	ret    

00801f26 <inctst>:

void inctst()
{
  801f26:	55                   	push   %ebp
  801f27:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801f29:	6a 00                	push   $0x0
  801f2b:	6a 00                	push   $0x0
  801f2d:	6a 00                	push   $0x0
  801f2f:	6a 00                	push   $0x0
  801f31:	6a 00                	push   $0x0
  801f33:	6a 23                	push   $0x23
  801f35:	e8 fd fb ff ff       	call   801b37 <syscall>
  801f3a:	83 c4 18             	add    $0x18,%esp
	return ;
  801f3d:	90                   	nop
}
  801f3e:	c9                   	leave  
  801f3f:	c3                   	ret    

00801f40 <gettst>:
uint32 gettst()
{
  801f40:	55                   	push   %ebp
  801f41:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801f43:	6a 00                	push   $0x0
  801f45:	6a 00                	push   $0x0
  801f47:	6a 00                	push   $0x0
  801f49:	6a 00                	push   $0x0
  801f4b:	6a 00                	push   $0x0
  801f4d:	6a 24                	push   $0x24
  801f4f:	e8 e3 fb ff ff       	call   801b37 <syscall>
  801f54:	83 c4 18             	add    $0x18,%esp
}
  801f57:	c9                   	leave  
  801f58:	c3                   	ret    

00801f59 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801f59:	55                   	push   %ebp
  801f5a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801f5c:	6a 00                	push   $0x0
  801f5e:	6a 00                	push   $0x0
  801f60:	6a 00                	push   $0x0
  801f62:	6a 00                	push   $0x0
  801f64:	6a 00                	push   $0x0
  801f66:	6a 25                	push   $0x25
  801f68:	e8 ca fb ff ff       	call   801b37 <syscall>
  801f6d:	83 c4 18             	add    $0x18,%esp
  801f70:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  801f75:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  801f7a:	c9                   	leave  
  801f7b:	c3                   	ret    

00801f7c <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801f7c:	55                   	push   %ebp
  801f7d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801f7f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f82:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801f87:	6a 00                	push   $0x0
  801f89:	6a 00                	push   $0x0
  801f8b:	6a 00                	push   $0x0
  801f8d:	6a 00                	push   $0x0
  801f8f:	ff 75 08             	pushl  0x8(%ebp)
  801f92:	6a 26                	push   $0x26
  801f94:	e8 9e fb ff ff       	call   801b37 <syscall>
  801f99:	83 c4 18             	add    $0x18,%esp
	return ;
  801f9c:	90                   	nop
}
  801f9d:	c9                   	leave  
  801f9e:	c3                   	ret    

00801f9f <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801f9f:	55                   	push   %ebp
  801fa0:	89 e5                	mov    %esp,%ebp
  801fa2:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801fa3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801fa6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801fa9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fac:	8b 45 08             	mov    0x8(%ebp),%eax
  801faf:	6a 00                	push   $0x0
  801fb1:	53                   	push   %ebx
  801fb2:	51                   	push   %ecx
  801fb3:	52                   	push   %edx
  801fb4:	50                   	push   %eax
  801fb5:	6a 27                	push   $0x27
  801fb7:	e8 7b fb ff ff       	call   801b37 <syscall>
  801fbc:	83 c4 18             	add    $0x18,%esp
}
  801fbf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801fc2:	c9                   	leave  
  801fc3:	c3                   	ret    

00801fc4 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801fc4:	55                   	push   %ebp
  801fc5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801fc7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fca:	8b 45 08             	mov    0x8(%ebp),%eax
  801fcd:	6a 00                	push   $0x0
  801fcf:	6a 00                	push   $0x0
  801fd1:	6a 00                	push   $0x0
  801fd3:	52                   	push   %edx
  801fd4:	50                   	push   %eax
  801fd5:	6a 28                	push   $0x28
  801fd7:	e8 5b fb ff ff       	call   801b37 <syscall>
  801fdc:	83 c4 18             	add    $0x18,%esp
}
  801fdf:	c9                   	leave  
  801fe0:	c3                   	ret    

00801fe1 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801fe1:	55                   	push   %ebp
  801fe2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801fe4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801fe7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fea:	8b 45 08             	mov    0x8(%ebp),%eax
  801fed:	6a 00                	push   $0x0
  801fef:	51                   	push   %ecx
  801ff0:	ff 75 10             	pushl  0x10(%ebp)
  801ff3:	52                   	push   %edx
  801ff4:	50                   	push   %eax
  801ff5:	6a 29                	push   $0x29
  801ff7:	e8 3b fb ff ff       	call   801b37 <syscall>
  801ffc:	83 c4 18             	add    $0x18,%esp
}
  801fff:	c9                   	leave  
  802000:	c3                   	ret    

00802001 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802001:	55                   	push   %ebp
  802002:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802004:	6a 00                	push   $0x0
  802006:	6a 00                	push   $0x0
  802008:	ff 75 10             	pushl  0x10(%ebp)
  80200b:	ff 75 0c             	pushl  0xc(%ebp)
  80200e:	ff 75 08             	pushl  0x8(%ebp)
  802011:	6a 12                	push   $0x12
  802013:	e8 1f fb ff ff       	call   801b37 <syscall>
  802018:	83 c4 18             	add    $0x18,%esp
	return ;
  80201b:	90                   	nop
}
  80201c:	c9                   	leave  
  80201d:	c3                   	ret    

0080201e <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80201e:	55                   	push   %ebp
  80201f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802021:	8b 55 0c             	mov    0xc(%ebp),%edx
  802024:	8b 45 08             	mov    0x8(%ebp),%eax
  802027:	6a 00                	push   $0x0
  802029:	6a 00                	push   $0x0
  80202b:	6a 00                	push   $0x0
  80202d:	52                   	push   %edx
  80202e:	50                   	push   %eax
  80202f:	6a 2a                	push   $0x2a
  802031:	e8 01 fb ff ff       	call   801b37 <syscall>
  802036:	83 c4 18             	add    $0x18,%esp
	return;
  802039:	90                   	nop
}
  80203a:	c9                   	leave  
  80203b:	c3                   	ret    

0080203c <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80203c:	55                   	push   %ebp
  80203d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80203f:	6a 00                	push   $0x0
  802041:	6a 00                	push   $0x0
  802043:	6a 00                	push   $0x0
  802045:	6a 00                	push   $0x0
  802047:	6a 00                	push   $0x0
  802049:	6a 2b                	push   $0x2b
  80204b:	e8 e7 fa ff ff       	call   801b37 <syscall>
  802050:	83 c4 18             	add    $0x18,%esp
}
  802053:	c9                   	leave  
  802054:	c3                   	ret    

00802055 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802055:	55                   	push   %ebp
  802056:	89 e5                	mov    %esp,%ebp
  802058:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80205b:	83 ec 04             	sub    $0x4,%esp
  80205e:	68 d8 32 80 00       	push   $0x8032d8
  802063:	68 0a 01 00 00       	push   $0x10a
  802068:	68 e8 32 80 00       	push   $0x8032e8
  80206d:	e8 e4 07 00 00       	call   802856 <_panic>

00802072 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802072:	55                   	push   %ebp
  802073:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802075:	6a 00                	push   $0x0
  802077:	6a 00                	push   $0x0
  802079:	6a 00                	push   $0x0
  80207b:	ff 75 0c             	pushl  0xc(%ebp)
  80207e:	ff 75 08             	pushl  0x8(%ebp)
  802081:	6a 33                	push   $0x33
  802083:	e8 af fa ff ff       	call   801b37 <syscall>
  802088:	83 c4 18             	add    $0x18,%esp
	return;
  80208b:	90                   	nop
}
  80208c:	c9                   	leave  
  80208d:	c3                   	ret    

0080208e <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80208e:	55                   	push   %ebp
  80208f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802091:	6a 00                	push   $0x0
  802093:	6a 00                	push   $0x0
  802095:	6a 00                	push   $0x0
  802097:	ff 75 0c             	pushl  0xc(%ebp)
  80209a:	ff 75 08             	pushl  0x8(%ebp)
  80209d:	6a 34                	push   $0x34
  80209f:	e8 93 fa ff ff       	call   801b37 <syscall>
  8020a4:	83 c4 18             	add    $0x18,%esp
	return ;
  8020a7:	90                   	nop
}
  8020a8:	c9                   	leave  
  8020a9:	c3                   	ret    

008020aa <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8020aa:	55                   	push   %ebp
  8020ab:	89 e5                	mov    %esp,%ebp
  8020ad:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8020b0:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8020b7:	eb 36                	jmp    8020ef <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8020b9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8020bc:	c1 e0 04             	shl    $0x4,%eax
  8020bf:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8020c4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8020ca:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8020cd:	c1 e0 04             	shl    $0x4,%eax
  8020d0:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  8020d5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8020db:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8020de:	c1 e0 04             	shl    $0x4,%eax
  8020e1:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8020e6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8020ec:	ff 45 fc             	incl   -0x4(%ebp)
  8020ef:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8020f3:	7e c4                	jle    8020b9 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8020f5:	90                   	nop
  8020f6:	c9                   	leave  
  8020f7:	c3                   	ret    

008020f8 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8020f8:	55                   	push   %ebp
  8020f9:	89 e5                	mov    %esp,%ebp
  8020fb:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8020fe:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802105:	eb 24                	jmp    80212b <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802107:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80210a:	c1 e0 04             	shl    $0x4,%eax
  80210d:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802112:	8b 00                	mov    (%eax),%eax
  802114:	83 ec 04             	sub    $0x4,%esp
  802117:	50                   	push   %eax
  802118:	ff 75 f4             	pushl  -0xc(%ebp)
  80211b:	68 f8 32 80 00       	push   $0x8032f8
  802120:	e8 54 e3 ff ff       	call   800479 <cprintf>
  802125:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802128:	ff 45 f4             	incl   -0xc(%ebp)
  80212b:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80212f:	7e d6                	jle    802107 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802131:	90                   	nop
  802132:	c9                   	leave  
  802133:	c3                   	ret    

00802134 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802134:	55                   	push   %ebp
  802135:	89 e5                	mov    %esp,%ebp
  802137:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80213a:	8b 45 08             	mov    0x8(%ebp),%eax
  80213d:	83 e8 0a             	sub    $0xa,%eax
  802140:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802143:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802146:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802149:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80214c:	8a 00                	mov    (%eax),%al
  80214e:	0f b6 c0             	movzbl %al,%eax
  802151:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802154:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802157:	ba 01 00 00 00       	mov    $0x1,%edx
  80215c:	88 c1                	mov    %al,%cl
  80215e:	d3 e2                	shl    %cl,%edx
  802160:	89 d0                	mov    %edx,%eax

}
  802162:	c9                   	leave  
  802163:	c3                   	ret    

00802164 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802164:	55                   	push   %ebp
  802165:	89 e5                	mov    %esp,%ebp
  802167:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  80216a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80216e:	75 0a                	jne    80217a <alloc_block+0x16>
  802170:	b8 00 00 00 00       	mov    $0x0,%eax
  802175:	e9 9e 04 00 00       	jmp    802618 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  80217a:	8b 45 08             	mov    0x8(%ebp),%eax
  80217d:	83 c0 0a             	add    $0xa,%eax
  802180:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802183:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80218a:	eb 1e                	jmp    8021aa <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  80218c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80218f:	ba 01 00 00 00       	mov    $0x1,%edx
  802194:	88 c1                	mov    %al,%cl
  802196:	d3 e2                	shl    %cl,%edx
  802198:	89 d0                	mov    %edx,%eax
  80219a:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80219d:	72 08                	jb     8021a7 <alloc_block+0x43>
			level=i;
  80219f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021a2:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8021a5:	eb 09                	jmp    8021b0 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8021a7:	ff 45 f0             	incl   -0x10(%ebp)
  8021aa:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8021ae:	7e dc                	jle    80218c <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8021b0:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8021b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021ba:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8021bd:	eb 23                	jmp    8021e2 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8021bf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021c2:	c1 e0 04             	shl    $0x4,%eax
  8021c5:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8021ca:	8b 00                	mov    (%eax),%eax
  8021cc:	85 c0                	test   %eax,%eax
  8021ce:	74 0f                	je     8021df <alloc_block+0x7b>
			found = 1;
  8021d0:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8021d7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021da:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8021dd:	eb 09                	jmp    8021e8 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8021df:	ff 45 e4             	incl   -0x1c(%ebp)
  8021e2:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8021e6:	7e d7                	jle    8021bf <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8021e8:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8021ec:	0f 85 4e 03 00 00    	jne    802540 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8021f2:	e8 f7 f2 ff ff       	call   8014ee <create_buddy_space>
  8021f7:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8021fa:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8021fe:	75 0a                	jne    80220a <alloc_block+0xa6>
  802200:	b8 00 00 00 00       	mov    $0x0,%eax
  802205:	e9 0e 04 00 00       	jmp    802618 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80220a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80220d:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802210:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802213:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802216:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802219:	05 00 08 00 00       	add    $0x800,%eax
  80221e:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802221:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802224:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802227:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80222a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80222e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802231:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802234:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802237:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80223b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80223e:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802241:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802245:	75 14                	jne    80225b <alloc_block+0xf7>
  802247:	83 ec 04             	sub    $0x4,%esp
  80224a:	68 08 33 80 00       	push   $0x803308
  80224f:	6a 5a                	push   $0x5a
  802251:	68 2b 33 80 00       	push   $0x80332b
  802256:	e8 fb 05 00 00       	call   802856 <_panic>
  80225b:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802261:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802264:	89 50 02             	mov    %edx,0x2(%eax)
  802267:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80226a:	8b 40 02             	mov    0x2(%eax),%eax
  80226d:	85 c0                	test   %eax,%eax
  80226f:	74 0d                	je     80227e <alloc_block+0x11a>
  802271:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802276:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802279:	89 50 06             	mov    %edx,0x6(%eax)
  80227c:	eb 08                	jmp    802286 <alloc_block+0x122>
  80227e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802281:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802286:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802289:	a3 90 41 a0 00       	mov    %eax,0xa04190
  80228e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802291:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802298:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  80229d:	40                   	inc    %eax
  80229e:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8022a3:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8022a7:	75 14                	jne    8022bd <alloc_block+0x159>
  8022a9:	83 ec 04             	sub    $0x4,%esp
  8022ac:	68 08 33 80 00       	push   $0x803308
  8022b1:	6a 5b                	push   $0x5b
  8022b3:	68 2b 33 80 00       	push   $0x80332b
  8022b8:	e8 99 05 00 00       	call   802856 <_panic>
  8022bd:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8022c3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022c6:	89 50 02             	mov    %edx,0x2(%eax)
  8022c9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022cc:	8b 40 02             	mov    0x2(%eax),%eax
  8022cf:	85 c0                	test   %eax,%eax
  8022d1:	74 0d                	je     8022e0 <alloc_block+0x17c>
  8022d3:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8022d8:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8022db:	89 50 06             	mov    %edx,0x6(%eax)
  8022de:	eb 08                	jmp    8022e8 <alloc_block+0x184>
  8022e0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022e3:	a3 94 41 a0 00       	mov    %eax,0xa04194
  8022e8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022eb:	a3 90 41 a0 00       	mov    %eax,0xa04190
  8022f0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022f3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8022fa:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  8022ff:	40                   	inc    %eax
  802300:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802305:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80230c:	e9 2f 02 00 00       	jmp    802540 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802311:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802314:	c1 e0 04             	shl    $0x4,%eax
  802317:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80231c:	8b 00                	mov    (%eax),%eax
  80231e:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802321:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802325:	75 14                	jne    80233b <alloc_block+0x1d7>
  802327:	83 ec 04             	sub    $0x4,%esp
  80232a:	68 43 33 80 00       	push   $0x803343
  80232f:	6a 62                	push   $0x62
  802331:	68 2b 33 80 00       	push   $0x80332b
  802336:	e8 1b 05 00 00       	call   802856 <_panic>
  80233b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80233e:	8b 40 02             	mov    0x2(%eax),%eax
  802341:	85 c0                	test   %eax,%eax
  802343:	74 11                	je     802356 <alloc_block+0x1f2>
  802345:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802348:	8b 40 02             	mov    0x2(%eax),%eax
  80234b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80234e:	8b 52 06             	mov    0x6(%edx),%edx
  802351:	89 50 06             	mov    %edx,0x6(%eax)
  802354:	eb 14                	jmp    80236a <alloc_block+0x206>
  802356:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802359:	8b 40 06             	mov    0x6(%eax),%eax
  80235c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80235f:	c1 e2 04             	shl    $0x4,%edx
  802362:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802368:	89 02                	mov    %eax,(%edx)
  80236a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80236d:	8b 40 06             	mov    0x6(%eax),%eax
  802370:	85 c0                	test   %eax,%eax
  802372:	74 11                	je     802385 <alloc_block+0x221>
  802374:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802377:	8b 40 06             	mov    0x6(%eax),%eax
  80237a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80237d:	8b 52 02             	mov    0x2(%edx),%edx
  802380:	89 50 02             	mov    %edx,0x2(%eax)
  802383:	eb 14                	jmp    802399 <alloc_block+0x235>
  802385:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802388:	8b 40 02             	mov    0x2(%eax),%eax
  80238b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80238e:	c1 e2 04             	shl    $0x4,%edx
  802391:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802397:	89 02                	mov    %eax,(%edx)
  802399:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80239c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8023a3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023a6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8023ad:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023b0:	c1 e0 04             	shl    $0x4,%eax
  8023b3:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8023b8:	8b 00                	mov    (%eax),%eax
  8023ba:	8d 50 ff             	lea    -0x1(%eax),%edx
  8023bd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023c0:	c1 e0 04             	shl    $0x4,%eax
  8023c3:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8023c8:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8023ca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023cd:	48                   	dec    %eax
  8023ce:	ba 01 00 00 00       	mov    $0x1,%edx
  8023d3:	88 c1                	mov    %al,%cl
  8023d5:	d3 e2                	shl    %cl,%edx
  8023d7:	89 d0                	mov    %edx,%eax
  8023d9:	89 c2                	mov    %eax,%edx
  8023db:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023de:	31 d0                	xor    %edx,%eax
  8023e0:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8023e3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8023e6:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8023e9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023ec:	8d 50 ff             	lea    -0x1(%eax),%edx
  8023ef:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8023f2:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8023f4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8023f7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8023fb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023fe:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802402:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802405:	8d 50 ff             	lea    -0x1(%eax),%edx
  802408:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80240b:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80240d:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802411:	75 14                	jne    802427 <alloc_block+0x2c3>
  802413:	83 ec 04             	sub    $0x4,%esp
  802416:	68 08 33 80 00       	push   $0x803308
  80241b:	6a 69                	push   $0x69
  80241d:	68 2b 33 80 00       	push   $0x80332b
  802422:	e8 2f 04 00 00       	call   802856 <_panic>
  802427:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80242a:	48                   	dec    %eax
  80242b:	c1 e0 04             	shl    $0x4,%eax
  80242e:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802433:	8b 10                	mov    (%eax),%edx
  802435:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802438:	89 50 02             	mov    %edx,0x2(%eax)
  80243b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80243e:	8b 40 02             	mov    0x2(%eax),%eax
  802441:	85 c0                	test   %eax,%eax
  802443:	74 16                	je     80245b <alloc_block+0x2f7>
  802445:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802448:	48                   	dec    %eax
  802449:	c1 e0 04             	shl    $0x4,%eax
  80244c:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802451:	8b 00                	mov    (%eax),%eax
  802453:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802456:	89 50 06             	mov    %edx,0x6(%eax)
  802459:	eb 12                	jmp    80246d <alloc_block+0x309>
  80245b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80245e:	48                   	dec    %eax
  80245f:	c1 e0 04             	shl    $0x4,%eax
  802462:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802468:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80246b:	89 02                	mov    %eax,(%edx)
  80246d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802470:	48                   	dec    %eax
  802471:	c1 e0 04             	shl    $0x4,%eax
  802474:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  80247a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80247d:	89 02                	mov    %eax,(%edx)
  80247f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802482:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802489:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80248c:	48                   	dec    %eax
  80248d:	89 c2                	mov    %eax,%edx
  80248f:	c1 e2 04             	shl    $0x4,%edx
  802492:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802498:	8b 12                	mov    (%edx),%edx
  80249a:	42                   	inc    %edx
  80249b:	c1 e0 04             	shl    $0x4,%eax
  80249e:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8024a3:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8024a5:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8024a9:	75 14                	jne    8024bf <alloc_block+0x35b>
  8024ab:	83 ec 04             	sub    $0x4,%esp
  8024ae:	68 08 33 80 00       	push   $0x803308
  8024b3:	6a 6a                	push   $0x6a
  8024b5:	68 2b 33 80 00       	push   $0x80332b
  8024ba:	e8 97 03 00 00       	call   802856 <_panic>
  8024bf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024c2:	48                   	dec    %eax
  8024c3:	c1 e0 04             	shl    $0x4,%eax
  8024c6:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8024cb:	8b 10                	mov    (%eax),%edx
  8024cd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024d0:	89 50 02             	mov    %edx,0x2(%eax)
  8024d3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024d6:	8b 40 02             	mov    0x2(%eax),%eax
  8024d9:	85 c0                	test   %eax,%eax
  8024db:	74 16                	je     8024f3 <alloc_block+0x38f>
  8024dd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024e0:	48                   	dec    %eax
  8024e1:	c1 e0 04             	shl    $0x4,%eax
  8024e4:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8024e9:	8b 00                	mov    (%eax),%eax
  8024eb:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8024ee:	89 50 06             	mov    %edx,0x6(%eax)
  8024f1:	eb 12                	jmp    802505 <alloc_block+0x3a1>
  8024f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024f6:	48                   	dec    %eax
  8024f7:	c1 e0 04             	shl    $0x4,%eax
  8024fa:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802500:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802503:	89 02                	mov    %eax,(%edx)
  802505:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802508:	48                   	dec    %eax
  802509:	c1 e0 04             	shl    $0x4,%eax
  80250c:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802512:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802515:	89 02                	mov    %eax,(%edx)
  802517:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80251a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802521:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802524:	48                   	dec    %eax
  802525:	89 c2                	mov    %eax,%edx
  802527:	c1 e2 04             	shl    $0x4,%edx
  80252a:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802530:	8b 12                	mov    (%edx),%edx
  802532:	42                   	inc    %edx
  802533:	c1 e0 04             	shl    $0x4,%eax
  802536:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80253b:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80253d:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802540:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802543:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802546:	0f 87 c5 fd ff ff    	ja     802311 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80254c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80254f:	c1 e0 04             	shl    $0x4,%eax
  802552:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802557:	8b 00                	mov    (%eax),%eax
  802559:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80255c:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802560:	75 14                	jne    802576 <alloc_block+0x412>
  802562:	83 ec 04             	sub    $0x4,%esp
  802565:	68 43 33 80 00       	push   $0x803343
  80256a:	6a 6e                	push   $0x6e
  80256c:	68 2b 33 80 00       	push   $0x80332b
  802571:	e8 e0 02 00 00       	call   802856 <_panic>
  802576:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802579:	8b 40 02             	mov    0x2(%eax),%eax
  80257c:	85 c0                	test   %eax,%eax
  80257e:	74 11                	je     802591 <alloc_block+0x42d>
  802580:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802583:	8b 40 02             	mov    0x2(%eax),%eax
  802586:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802589:	8b 52 06             	mov    0x6(%edx),%edx
  80258c:	89 50 06             	mov    %edx,0x6(%eax)
  80258f:	eb 14                	jmp    8025a5 <alloc_block+0x441>
  802591:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802594:	8b 40 06             	mov    0x6(%eax),%eax
  802597:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80259a:	c1 e2 04             	shl    $0x4,%edx
  80259d:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8025a3:	89 02                	mov    %eax,(%edx)
  8025a5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025a8:	8b 40 06             	mov    0x6(%eax),%eax
  8025ab:	85 c0                	test   %eax,%eax
  8025ad:	74 11                	je     8025c0 <alloc_block+0x45c>
  8025af:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025b2:	8b 40 06             	mov    0x6(%eax),%eax
  8025b5:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8025b8:	8b 52 02             	mov    0x2(%edx),%edx
  8025bb:	89 50 02             	mov    %edx,0x2(%eax)
  8025be:	eb 14                	jmp    8025d4 <alloc_block+0x470>
  8025c0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025c3:	8b 40 02             	mov    0x2(%eax),%eax
  8025c6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8025c9:	c1 e2 04             	shl    $0x4,%edx
  8025cc:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  8025d2:	89 02                	mov    %eax,(%edx)
  8025d4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025d7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8025de:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025e1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025eb:	c1 e0 04             	shl    $0x4,%eax
  8025ee:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8025f3:	8b 00                	mov    (%eax),%eax
  8025f5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8025f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025fb:	c1 e0 04             	shl    $0x4,%eax
  8025fe:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802603:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802605:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802608:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80260c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80260f:	83 c0 0a             	add    $0xa,%eax
  802612:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802615:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802618:	c9                   	leave  
  802619:	c3                   	ret    

0080261a <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80261a:	55                   	push   %ebp
  80261b:	89 e5                	mov    %esp,%ebp
  80261d:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802620:	8b 45 08             	mov    0x8(%ebp),%eax
  802623:	83 e8 0a             	sub    $0xa,%eax
  802626:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802629:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80262c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80262f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802632:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802636:	e9 1a 01 00 00       	jmp    802755 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80263b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80263e:	83 c0 0a             	add    $0xa,%eax
  802641:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802644:	ff 75 ec             	pushl  -0x14(%ebp)
  802647:	e8 e8 fa ff ff       	call   802134 <get_block_size>
  80264c:	83 c4 04             	add    $0x4,%esp
  80264f:	33 45 f4             	xor    -0xc(%ebp),%eax
  802652:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802655:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802658:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80265b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80265e:	8a 40 01             	mov    0x1(%eax),%al
  802661:	3c 01                	cmp    $0x1,%al
  802663:	0f 85 f9 00 00 00    	jne    802762 <free_block+0x148>
  802669:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80266c:	8a 10                	mov    (%eax),%dl
  80266e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802671:	8a 00                	mov    (%eax),%al
  802673:	38 c2                	cmp    %al,%dl
  802675:	0f 85 e7 00 00 00    	jne    802762 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80267b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80267e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802681:	73 06                	jae    802689 <free_block+0x6f>
  802683:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802686:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802689:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80268d:	75 17                	jne    8026a6 <free_block+0x8c>
  80268f:	83 ec 04             	sub    $0x4,%esp
  802692:	68 43 33 80 00       	push   $0x803343
  802697:	68 83 00 00 00       	push   $0x83
  80269c:	68 2b 33 80 00       	push   $0x80332b
  8026a1:	e8 b0 01 00 00       	call   802856 <_panic>
  8026a6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026a9:	8b 40 02             	mov    0x2(%eax),%eax
  8026ac:	85 c0                	test   %eax,%eax
  8026ae:	74 11                	je     8026c1 <free_block+0xa7>
  8026b0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026b3:	8b 40 02             	mov    0x2(%eax),%eax
  8026b6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8026b9:	8b 52 06             	mov    0x6(%edx),%edx
  8026bc:	89 50 06             	mov    %edx,0x6(%eax)
  8026bf:	eb 19                	jmp    8026da <free_block+0xc0>
  8026c1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026c4:	8a 00                	mov    (%eax),%al
  8026c6:	0f b6 d0             	movzbl %al,%edx
  8026c9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026cc:	8b 40 06             	mov    0x6(%eax),%eax
  8026cf:	c1 e2 04             	shl    $0x4,%edx
  8026d2:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8026d8:	89 02                	mov    %eax,(%edx)
  8026da:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026dd:	8b 40 06             	mov    0x6(%eax),%eax
  8026e0:	85 c0                	test   %eax,%eax
  8026e2:	74 11                	je     8026f5 <free_block+0xdb>
  8026e4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026e7:	8b 40 06             	mov    0x6(%eax),%eax
  8026ea:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8026ed:	8b 52 02             	mov    0x2(%edx),%edx
  8026f0:	89 50 02             	mov    %edx,0x2(%eax)
  8026f3:	eb 19                	jmp    80270e <free_block+0xf4>
  8026f5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026f8:	8a 00                	mov    (%eax),%al
  8026fa:	0f b6 d0             	movzbl %al,%edx
  8026fd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802700:	8b 40 02             	mov    0x2(%eax),%eax
  802703:	c1 e2 04             	shl    $0x4,%edx
  802706:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  80270c:	89 02                	mov    %eax,(%edx)
  80270e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802711:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802718:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80271b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802722:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802725:	8a 00                	mov    (%eax),%al
  802727:	0f b6 c0             	movzbl %al,%eax
  80272a:	89 c2                	mov    %eax,%edx
  80272c:	c1 e2 04             	shl    $0x4,%edx
  80272f:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802735:	8b 12                	mov    (%edx),%edx
  802737:	4a                   	dec    %edx
  802738:	c1 e0 04             	shl    $0x4,%eax
  80273b:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802740:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802742:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802745:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802748:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80274b:	8a 00                	mov    (%eax),%al
  80274d:	8d 50 01             	lea    0x1(%eax),%edx
  802750:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802753:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802755:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802758:	8a 00                	mov    (%eax),%al
  80275a:	3c 0b                	cmp    $0xb,%al
  80275c:	0f 86 d9 fe ff ff    	jbe    80263b <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802762:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802765:	8a 00                	mov    (%eax),%al
  802767:	3c 0b                	cmp    $0xb,%al
  802769:	76 1c                	jbe    802787 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80276b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80276e:	83 c0 0a             	add    $0xa,%eax
  802771:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802774:	83 ec 0c             	sub    $0xc,%esp
  802777:	ff 75 e0             	pushl  -0x20(%ebp)
  80277a:	e8 b9 ed ff ff       	call   801538 <delete_buddy_space>
  80277f:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802782:	e9 af 00 00 00       	jmp    802836 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802787:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80278b:	75 17                	jne    8027a4 <free_block+0x18a>
  80278d:	83 ec 04             	sub    $0x4,%esp
  802790:	68 08 33 80 00       	push   $0x803308
  802795:	68 8d 00 00 00       	push   $0x8d
  80279a:	68 2b 33 80 00       	push   $0x80332b
  80279f:	e8 b2 00 00 00       	call   802856 <_panic>
  8027a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027a7:	8a 00                	mov    (%eax),%al
  8027a9:	0f b6 c0             	movzbl %al,%eax
  8027ac:	c1 e0 04             	shl    $0x4,%eax
  8027af:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8027b4:	8b 10                	mov    (%eax),%edx
  8027b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027b9:	89 50 02             	mov    %edx,0x2(%eax)
  8027bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027bf:	8b 40 02             	mov    0x2(%eax),%eax
  8027c2:	85 c0                	test   %eax,%eax
  8027c4:	74 1a                	je     8027e0 <free_block+0x1c6>
  8027c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027c9:	8a 00                	mov    (%eax),%al
  8027cb:	0f b6 c0             	movzbl %al,%eax
  8027ce:	c1 e0 04             	shl    $0x4,%eax
  8027d1:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8027d6:	8b 00                	mov    (%eax),%eax
  8027d8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8027db:	89 50 06             	mov    %edx,0x6(%eax)
  8027de:	eb 16                	jmp    8027f6 <free_block+0x1dc>
  8027e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027e3:	8a 00                	mov    (%eax),%al
  8027e5:	0f b6 c0             	movzbl %al,%eax
  8027e8:	c1 e0 04             	shl    $0x4,%eax
  8027eb:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8027f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027f4:	89 02                	mov    %eax,(%edx)
  8027f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027f9:	8a 00                	mov    (%eax),%al
  8027fb:	0f b6 c0             	movzbl %al,%eax
  8027fe:	c1 e0 04             	shl    $0x4,%eax
  802801:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802807:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80280a:	89 02                	mov    %eax,(%edx)
  80280c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80280f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802816:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802819:	8a 00                	mov    (%eax),%al
  80281b:	0f b6 c0             	movzbl %al,%eax
  80281e:	89 c2                	mov    %eax,%edx
  802820:	c1 e2 04             	shl    $0x4,%edx
  802823:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802829:	8b 12                	mov    (%edx),%edx
  80282b:	42                   	inc    %edx
  80282c:	c1 e0 04             	shl    $0x4,%eax
  80282f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802834:	89 10                	mov    %edx,(%eax)
}
  802836:	90                   	nop
  802837:	c9                   	leave  
  802838:	c3                   	ret    

00802839 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802839:	55                   	push   %ebp
  80283a:	89 e5                	mov    %esp,%ebp
  80283c:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80283f:	83 ec 04             	sub    $0x4,%esp
  802842:	68 64 33 80 00       	push   $0x803364
  802847:	68 9c 00 00 00       	push   $0x9c
  80284c:	68 2b 33 80 00       	push   $0x80332b
  802851:	e8 00 00 00 00       	call   802856 <_panic>

00802856 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802856:	55                   	push   %ebp
  802857:	89 e5                	mov    %esp,%ebp
  802859:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80285c:	8d 45 10             	lea    0x10(%ebp),%eax
  80285f:	83 c0 04             	add    $0x4,%eax
  802862:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802865:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  80286a:	85 c0                	test   %eax,%eax
  80286c:	74 16                	je     802884 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80286e:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  802873:	83 ec 08             	sub    $0x8,%esp
  802876:	50                   	push   %eax
  802877:	68 88 33 80 00       	push   $0x803388
  80287c:	e8 f8 db ff ff       	call   800479 <cprintf>
  802881:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802884:	a1 04 40 80 00       	mov    0x804004,%eax
  802889:	83 ec 0c             	sub    $0xc,%esp
  80288c:	ff 75 0c             	pushl  0xc(%ebp)
  80288f:	ff 75 08             	pushl  0x8(%ebp)
  802892:	50                   	push   %eax
  802893:	68 90 33 80 00       	push   $0x803390
  802898:	6a 74                	push   $0x74
  80289a:	e8 07 dc ff ff       	call   8004a6 <cprintf_colored>
  80289f:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8028a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8028a5:	83 ec 08             	sub    $0x8,%esp
  8028a8:	ff 75 f4             	pushl  -0xc(%ebp)
  8028ab:	50                   	push   %eax
  8028ac:	e8 59 db ff ff       	call   80040a <vcprintf>
  8028b1:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8028b4:	83 ec 08             	sub    $0x8,%esp
  8028b7:	6a 00                	push   $0x0
  8028b9:	68 b8 33 80 00       	push   $0x8033b8
  8028be:	e8 47 db ff ff       	call   80040a <vcprintf>
  8028c3:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8028c6:	e8 c0 da ff ff       	call   80038b <exit>

	// should not return here
	while (1) ;
  8028cb:	eb fe                	jmp    8028cb <_panic+0x75>

008028cd <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8028cd:	55                   	push   %ebp
  8028ce:	89 e5                	mov    %esp,%ebp
  8028d0:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8028d3:	a1 20 40 80 00       	mov    0x804020,%eax
  8028d8:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8028de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028e1:	39 c2                	cmp    %eax,%edx
  8028e3:	74 14                	je     8028f9 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8028e5:	83 ec 04             	sub    $0x4,%esp
  8028e8:	68 bc 33 80 00       	push   $0x8033bc
  8028ed:	6a 26                	push   $0x26
  8028ef:	68 08 34 80 00       	push   $0x803408
  8028f4:	e8 5d ff ff ff       	call   802856 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8028f9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802900:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802907:	e9 c5 00 00 00       	jmp    8029d1 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80290c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80290f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802916:	8b 45 08             	mov    0x8(%ebp),%eax
  802919:	01 d0                	add    %edx,%eax
  80291b:	8b 00                	mov    (%eax),%eax
  80291d:	85 c0                	test   %eax,%eax
  80291f:	75 08                	jne    802929 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802921:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802924:	e9 a5 00 00 00       	jmp    8029ce <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802929:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802930:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802937:	eb 69                	jmp    8029a2 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802939:	a1 20 40 80 00       	mov    0x804020,%eax
  80293e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802944:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802947:	89 d0                	mov    %edx,%eax
  802949:	01 c0                	add    %eax,%eax
  80294b:	01 d0                	add    %edx,%eax
  80294d:	c1 e0 03             	shl    $0x3,%eax
  802950:	01 c8                	add    %ecx,%eax
  802952:	8a 40 04             	mov    0x4(%eax),%al
  802955:	84 c0                	test   %al,%al
  802957:	75 46                	jne    80299f <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802959:	a1 20 40 80 00       	mov    0x804020,%eax
  80295e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802964:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802967:	89 d0                	mov    %edx,%eax
  802969:	01 c0                	add    %eax,%eax
  80296b:	01 d0                	add    %edx,%eax
  80296d:	c1 e0 03             	shl    $0x3,%eax
  802970:	01 c8                	add    %ecx,%eax
  802972:	8b 00                	mov    (%eax),%eax
  802974:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802977:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80297a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80297f:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802981:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802984:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80298b:	8b 45 08             	mov    0x8(%ebp),%eax
  80298e:	01 c8                	add    %ecx,%eax
  802990:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802992:	39 c2                	cmp    %eax,%edx
  802994:	75 09                	jne    80299f <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802996:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80299d:	eb 15                	jmp    8029b4 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80299f:	ff 45 e8             	incl   -0x18(%ebp)
  8029a2:	a1 20 40 80 00       	mov    0x804020,%eax
  8029a7:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8029ad:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029b0:	39 c2                	cmp    %eax,%edx
  8029b2:	77 85                	ja     802939 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8029b4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8029b8:	75 14                	jne    8029ce <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8029ba:	83 ec 04             	sub    $0x4,%esp
  8029bd:	68 14 34 80 00       	push   $0x803414
  8029c2:	6a 3a                	push   $0x3a
  8029c4:	68 08 34 80 00       	push   $0x803408
  8029c9:	e8 88 fe ff ff       	call   802856 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8029ce:	ff 45 f0             	incl   -0x10(%ebp)
  8029d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d4:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8029d7:	0f 8c 2f ff ff ff    	jl     80290c <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8029dd:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8029e4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8029eb:	eb 26                	jmp    802a13 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8029ed:	a1 20 40 80 00       	mov    0x804020,%eax
  8029f2:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8029f8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8029fb:	89 d0                	mov    %edx,%eax
  8029fd:	01 c0                	add    %eax,%eax
  8029ff:	01 d0                	add    %edx,%eax
  802a01:	c1 e0 03             	shl    $0x3,%eax
  802a04:	01 c8                	add    %ecx,%eax
  802a06:	8a 40 04             	mov    0x4(%eax),%al
  802a09:	3c 01                	cmp    $0x1,%al
  802a0b:	75 03                	jne    802a10 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802a0d:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802a10:	ff 45 e0             	incl   -0x20(%ebp)
  802a13:	a1 20 40 80 00       	mov    0x804020,%eax
  802a18:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802a1e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a21:	39 c2                	cmp    %eax,%edx
  802a23:	77 c8                	ja     8029ed <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802a25:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a28:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802a2b:	74 14                	je     802a41 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802a2d:	83 ec 04             	sub    $0x4,%esp
  802a30:	68 68 34 80 00       	push   $0x803468
  802a35:	6a 44                	push   $0x44
  802a37:	68 08 34 80 00       	push   $0x803408
  802a3c:	e8 15 fe ff ff       	call   802856 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802a41:	90                   	nop
  802a42:	c9                   	leave  
  802a43:	c3                   	ret    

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
