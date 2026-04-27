
zephyr.elf:     file format elf32-littlearm


Disassembly of section rom_start:

00000000 <_vector_table>:
   0:	38 11 00 20 91 0a 00 00 77 43 00 00 7d 0a 00 00     8.. ....wC..}...
  10:	7d 0a 00 00 7d 0a 00 00 7d 0a 00 00 7d 0a 00 00     }...}...}...}...
	...
  2c:	9d 0b 00 00 7d 0a 00 00 00 00 00 00 5d 0b 00 00     ....}.......]...
  3c:	7d 0a 00 00                                         }...

00000040 <_irq_vector_table>:
  40:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
  50:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
  60:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
  70:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
  80:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
  90:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
  a0:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
  b0:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
  c0:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
  d0:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
  e0:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
  f0:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
 100:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
 110:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
 120:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
 130:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
 140:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
 150:	0d 0d 00 00                                         ....

Disassembly of section text:

00000154 <gpio_pin_set_dt.constprop.0.isra.0>:
     154:	4b08      	ldr	r3, [pc, #32]	; (178 <CONFIG_SYS_CLOCK_MAX_TIMEOUT_DAYS+0xb>)
     156:	691a      	ldr	r2, [r3, #16]
     158:	6812      	ldr	r2, [r2, #0]
     15a:	00d2      	lsls	r2, r2, #3
     15c:	bf48      	it	mi
     15e:	f080 0001 	eormi.w	r0, r0, #1
     162:	b128      	cbz	r0, 170 <CONFIG_SYS_CLOCK_MAX_TIMEOUT_DAYS+0x3>
     164:	689b      	ldr	r3, [r3, #8]
     166:	68db      	ldr	r3, [r3, #12]
     168:	f04f 5180 	mov.w	r1, #268435456	; 0x10000000
     16c:	4802      	ldr	r0, [pc, #8]	; (178 <CONFIG_SYS_CLOCK_MAX_TIMEOUT_DAYS+0xb>)
     16e:	4718      	bx	r3
     170:	689b      	ldr	r3, [r3, #8]
     172:	691b      	ldr	r3, [r3, #16]
     174:	e7f8      	b.n	168 <gpio_pin_set_dt.constprop.0.isra.0+0x14>
     176:	bf00      	nop
     178:	00004d10 	.word	0x00004d10

0000017c <init_fun>:
     17c:	b570      	push	{r4, r5, r6, lr}
     17e:	4c7f      	ldr	r4, [pc, #508]	; (37c <CONFIG_SRAM_SIZE+0x1bc>)
     180:	487f      	ldr	r0, [pc, #508]	; (380 <CONFIG_SRAM_SIZE+0x1c0>)
     182:	f003 fc97 	bl	3ab4 <puts>
     186:	f8d4 2100 	ldr.w	r2, [r4, #256]	; 0x100
     18a:	497e      	ldr	r1, [pc, #504]	; (384 <CONFIG_SRAM_SIZE+0x1c4>)
     18c:	487e      	ldr	r0, [pc, #504]	; (388 <CONFIG_SRAM_SIZE+0x1c8>)
     18e:	f003 fc7f 	bl	3a90 <printf>
     192:	f8d4 2104 	ldr.w	r2, [r4, #260]	; 0x104
     196:	497d      	ldr	r1, [pc, #500]	; (38c <CONFIG_SRAM_SIZE+0x1cc>)
     198:	487d      	ldr	r0, [pc, #500]	; (390 <CONFIG_SRAM_SIZE+0x1d0>)
     19a:	f003 fc79 	bl	3a90 <printf>
     19e:	f8d4 2108 	ldr.w	r2, [r4, #264]	; 0x108
     1a2:	497c      	ldr	r1, [pc, #496]	; (394 <CONFIG_SRAM_SIZE+0x1d4>)
     1a4:	487c      	ldr	r0, [pc, #496]	; (398 <CONFIG_SRAM_SIZE+0x1d8>)
     1a6:	f003 fc73 	bl	3a90 <printf>
     1aa:	f8d4 2180 	ldr.w	r2, [r4, #384]	; 0x180
     1ae:	497b      	ldr	r1, [pc, #492]	; (39c <CONFIG_SRAM_SIZE+0x1dc>)
     1b0:	487b      	ldr	r0, [pc, #492]	; (3a0 <CONFIG_SRAM_SIZE+0x1e0>)
     1b2:	f003 fc6d 	bl	3a90 <printf>
     1b6:	f8d4 2184 	ldr.w	r2, [r4, #388]	; 0x184
     1ba:	497a      	ldr	r1, [pc, #488]	; (3a4 <CONFIG_SRAM_SIZE+0x1e4>)
     1bc:	487a      	ldr	r0, [pc, #488]	; (3a8 <CONFIG_SRAM_SIZE+0x1e8>)
     1be:	f003 fc67 	bl	3a90 <printf>
     1c2:	f8d4 2188 	ldr.w	r2, [r4, #392]	; 0x188
     1c6:	4979      	ldr	r1, [pc, #484]	; (3ac <CONFIG_SRAM_SIZE+0x1ec>)
     1c8:	4879      	ldr	r0, [pc, #484]	; (3b0 <CONFIG_SRAM_SIZE+0x1f0>)
     1ca:	f003 fc61 	bl	3a90 <printf>
     1ce:	f8d4 2300 	ldr.w	r2, [r4, #768]	; 0x300
     1d2:	4978      	ldr	r1, [pc, #480]	; (3b4 <CONFIG_SRAM_SIZE+0x1f4>)
     1d4:	4878      	ldr	r0, [pc, #480]	; (3b8 <CONFIG_SRAM_SIZE+0x1f8>)
     1d6:	f003 fc5b 	bl	3a90 <printf>
     1da:	f8d4 2304 	ldr.w	r2, [r4, #772]	; 0x304
     1de:	4977      	ldr	r1, [pc, #476]	; (3bc <CONFIG_SRAM_SIZE+0x1fc>)
     1e0:	4877      	ldr	r0, [pc, #476]	; (3c0 <CONFIG_SRAM_SIZE+0x200>)
     1e2:	f003 fc55 	bl	3a90 <printf>
     1e6:	f8d4 2308 	ldr.w	r2, [r4, #776]	; 0x308
     1ea:	4976      	ldr	r1, [pc, #472]	; (3c4 <CONFIG_SRAM_SIZE+0x204>)
     1ec:	4876      	ldr	r0, [pc, #472]	; (3c8 <CONFIG_SRAM_SIZE+0x208>)
     1ee:	f003 fc4f 	bl	3a90 <printf>
     1f2:	f8d4 2400 	ldr.w	r2, [r4, #1024]	; 0x400
     1f6:	4975      	ldr	r1, [pc, #468]	; (3cc <CONFIG_SRAM_SIZE+0x20c>)
     1f8:	4875      	ldr	r0, [pc, #468]	; (3d0 <CONFIG_SRAM_SIZE+0x210>)
     1fa:	f003 fc49 	bl	3a90 <printf>
     1fe:	f8d4 2404 	ldr.w	r2, [r4, #1028]	; 0x404
     202:	4974      	ldr	r1, [pc, #464]	; (3d4 <CONFIG_SRAM_SIZE+0x214>)
     204:	4874      	ldr	r0, [pc, #464]	; (3d8 <CONFIG_SRAM_SIZE+0x218>)
     206:	f003 fc43 	bl	3a90 <printf>
     20a:	f8d4 3440 	ldr.w	r3, [r4, #1088]	; 0x440
     20e:	2100      	movs	r1, #0
     210:	4a72      	ldr	r2, [pc, #456]	; (3dc <CONFIG_SRAM_SIZE+0x21c>)
     212:	4873      	ldr	r0, [pc, #460]	; (3e0 <CONFIG_SRAM_SIZE+0x220>)
     214:	f003 fc3c 	bl	3a90 <printf>
     218:	2311      	movs	r3, #17
     21a:	f8c4 3440 	str.w	r3, [r4, #1088]	; 0x440
     21e:	f8d4 3440 	ldr.w	r3, [r4, #1088]	; 0x440
     222:	2100      	movs	r1, #0
     224:	4a6d      	ldr	r2, [pc, #436]	; (3dc <CONFIG_SRAM_SIZE+0x21c>)
     226:	486e      	ldr	r0, [pc, #440]	; (3e0 <CONFIG_SRAM_SIZE+0x220>)
     228:	f003 fc32 	bl	3a90 <printf>
     22c:	f8d4 3480 	ldr.w	r3, [r4, #1152]	; 0x480
     230:	2100      	movs	r1, #0
     232:	4a6c      	ldr	r2, [pc, #432]	; (3e4 <CONFIG_SRAM_SIZE+0x224>)
     234:	486c      	ldr	r0, [pc, #432]	; (3e8 <CONFIG_SRAM_SIZE+0x228>)
     236:	f003 fc2b 	bl	3a90 <printf>
     23a:	f8d4 3484 	ldr.w	r3, [r4, #1156]	; 0x484
     23e:	2100      	movs	r1, #0
     240:	4a6a      	ldr	r2, [pc, #424]	; (3ec <CONFIG_SRAM_SIZE+0x22c>)
     242:	486b      	ldr	r0, [pc, #428]	; (3f0 <CONFIG_SRAM_SIZE+0x230>)
     244:	f003 fc24 	bl	3a90 <printf>
     248:	f8d4 34c0 	ldr.w	r3, [r4, #1216]	; 0x4c0
     24c:	2100      	movs	r1, #0
     24e:	4a69      	ldr	r2, [pc, #420]	; (3f4 <CONFIG_SRAM_SIZE+0x234>)
     250:	4869      	ldr	r0, [pc, #420]	; (3f8 <CONFIG_SRAM_SIZE+0x238>)
     252:	f003 fc1d 	bl	3a90 <printf>
     256:	f8d4 34c4 	ldr.w	r3, [r4, #1220]	; 0x4c4
     25a:	2100      	movs	r1, #0
     25c:	4a67      	ldr	r2, [pc, #412]	; (3fc <CONFIG_SRAM_SIZE+0x23c>)
     25e:	4868      	ldr	r0, [pc, #416]	; (400 <CONFIG_FLASH_SIZE>)
     260:	f003 fc16 	bl	3a90 <printf>
     264:	f8d4 3500 	ldr.w	r3, [r4, #1280]	; 0x500
     268:	2100      	movs	r1, #0
     26a:	4a66      	ldr	r2, [pc, #408]	; (404 <CONFIG_FLASH_SIZE+0x4>)
     26c:	4866      	ldr	r0, [pc, #408]	; (408 <CONFIG_FLASH_SIZE+0x8>)
     26e:	f003 fc0f 	bl	3a90 <printf>
     272:	f8d4 3508 	ldr.w	r3, [r4, #1288]	; 0x508
     276:	2101      	movs	r1, #1
     278:	4a64      	ldr	r2, [pc, #400]	; (40c <CONFIG_FLASH_SIZE+0xc>)
     27a:	4863      	ldr	r0, [pc, #396]	; (408 <CONFIG_FLASH_SIZE+0x8>)
     27c:	f003 fc08 	bl	3a90 <printf>
     280:	f8d4 3504 	ldr.w	r3, [r4, #1284]	; 0x504
     284:	2100      	movs	r1, #0
     286:	4a62      	ldr	r2, [pc, #392]	; (410 <CONFIG_FLASH_SIZE+0x10>)
     288:	4862      	ldr	r0, [pc, #392]	; (414 <CONFIG_FLASH_SIZE+0x14>)
     28a:	f003 fc01 	bl	3a90 <printf>
     28e:	f8d4 350c 	ldr.w	r3, [r4, #1292]	; 0x50c
     292:	2101      	movs	r1, #1
     294:	4a60      	ldr	r2, [pc, #384]	; (418 <CONFIG_FLASH_SIZE+0x18>)
     296:	485f      	ldr	r0, [pc, #380]	; (414 <CONFIG_FLASH_SIZE+0x14>)
     298:	f003 fbfa 	bl	3a90 <printf>
     29c:	f8d4 3540 	ldr.w	r3, [r4, #1344]	; 0x540
     2a0:	2100      	movs	r1, #0
     2a2:	4a5e      	ldr	r2, [pc, #376]	; (41c <CONFIG_FLASH_SIZE+0x1c>)
     2a4:	485e      	ldr	r0, [pc, #376]	; (420 <CONFIG_FLASH_SIZE+0x20>)
     2a6:	f003 fbf3 	bl	3a90 <printf>
     2aa:	f8d4 3548 	ldr.w	r3, [r4, #1352]	; 0x548
     2ae:	2101      	movs	r1, #1
     2b0:	4a5c      	ldr	r2, [pc, #368]	; (424 <CONFIG_FLASH_SIZE+0x24>)
     2b2:	485b      	ldr	r0, [pc, #364]	; (420 <CONFIG_FLASH_SIZE+0x20>)
     2b4:	f003 fbec 	bl	3a90 <printf>
     2b8:	f8d4 3544 	ldr.w	r3, [r4, #1348]	; 0x544
     2bc:	2100      	movs	r1, #0
     2be:	4a5a      	ldr	r2, [pc, #360]	; (428 <CONFIG_FLASH_SIZE+0x28>)
     2c0:	485a      	ldr	r0, [pc, #360]	; (42c <CONFIG_FLASH_SIZE+0x2c>)
     2c2:	f003 fbe5 	bl	3a90 <printf>
     2c6:	f8d4 354c 	ldr.w	r3, [r4, #1356]	; 0x54c
     2ca:	2101      	movs	r1, #1
     2cc:	4a58      	ldr	r2, [pc, #352]	; (430 <CONFIG_FLASH_SIZE+0x30>)
     2ce:	4857      	ldr	r0, [pc, #348]	; (42c <CONFIG_FLASH_SIZE+0x2c>)
     2d0:	f003 fbde 	bl	3a90 <printf>
     2d4:	2400      	movs	r4, #0
     2d6:	4d57      	ldr	r5, [pc, #348]	; (434 <CONFIG_FLASH_SIZE+0x34>)
     2d8:	00a2      	lsls	r2, r4, #2
     2da:	f102 42a0 	add.w	r2, r2, #1342177280	; 0x50000000
     2de:	f502 5258 	add.w	r2, r2, #13824	; 0x3600
     2e2:	4621      	mov	r1, r4
     2e4:	4628      	mov	r0, r5
     2e6:	6813      	ldr	r3, [r2, #0]
     2e8:	3401      	adds	r4, #1
     2ea:	f003 fbd1 	bl	3a90 <printf>
     2ee:	2c40      	cmp	r4, #64	; 0x40
     2f0:	d1f2      	bne.n	2d8 <CONFIG_SRAM_SIZE+0x118>
     2f2:	2400      	movs	r4, #0
     2f4:	4d50      	ldr	r5, [pc, #320]	; (438 <CONFIG_FLASH_SIZE+0x38>)
     2f6:	00a2      	lsls	r2, r4, #2
     2f8:	f102 42a0 	add.w	r2, r2, #1342177280	; 0x50000000
     2fc:	f502 525c 	add.w	r2, r2, #14080	; 0x3700
     300:	4621      	mov	r1, r4
     302:	4628      	mov	r0, r5
     304:	6813      	ldr	r3, [r2, #0]
     306:	3401      	adds	r4, #1
     308:	f003 fbc2 	bl	3a90 <printf>
     30c:	2c40      	cmp	r4, #64	; 0x40
     30e:	d1f2      	bne.n	2f6 <CONFIG_SRAM_SIZE+0x136>
     310:	2500      	movs	r5, #0
     312:	4e4a      	ldr	r6, [pc, #296]	; (43c <CONFIG_FLASH_SIZE+0x3c>)
     314:	00ac      	lsls	r4, r5, #2
     316:	f104 44a0 	add.w	r4, r4, #1342177280	; 0x50000000
     31a:	f504 5460 	add.w	r4, r4, #14336	; 0x3800
     31e:	4622      	mov	r2, r4
     320:	4629      	mov	r1, r5
     322:	6823      	ldr	r3, [r4, #0]
     324:	4845      	ldr	r0, [pc, #276]	; (43c <CONFIG_FLASH_SIZE+0x3c>)
     326:	f003 fbb3 	bl	3a90 <printf>
     32a:	2d0b      	cmp	r5, #11
     32c:	d10b      	bne.n	346 <CONFIG_SRAM_SIZE+0x186>
     32e:	6823      	ldr	r3, [r4, #0]
     330:	4629      	mov	r1, r5
     332:	f043 0330 	orr.w	r3, r3, #48	; 0x30
     336:	6023      	str	r3, [r4, #0]
     338:	4622      	mov	r2, r4
     33a:	4630      	mov	r0, r6
     33c:	6823      	ldr	r3, [r4, #0]
     33e:	f003 fba7 	bl	3a90 <printf>
     342:	250c      	movs	r5, #12
     344:	e7e6      	b.n	314 <CONFIG_SRAM_SIZE+0x154>
     346:	3501      	adds	r5, #1
     348:	2dff      	cmp	r5, #255	; 0xff
     34a:	d1e3      	bne.n	314 <CONFIG_SRAM_SIZE+0x154>
     34c:	4c0b      	ldr	r4, [pc, #44]	; (37c <CONFIG_SRAM_SIZE+0x1bc>)
     34e:	483c      	ldr	r0, [pc, #240]	; (440 <CONFIG_FLASH_SIZE+0x40>)
     350:	f003 fbb0 	bl	3ab4 <puts>
     354:	f8d4 1440 	ldr.w	r1, [r4, #1088]	; 0x440
     358:	483a      	ldr	r0, [pc, #232]	; (444 <CONFIG_FLASH_SIZE+0x44>)
     35a:	f003 fb99 	bl	3a90 <printf>
     35e:	f8d4 1440 	ldr.w	r1, [r4, #1088]	; 0x440
     362:	4839      	ldr	r0, [pc, #228]	; (448 <CONFIG_FLASH_SIZE+0x48>)
     364:	f003 fb94 	bl	3a90 <printf>
     368:	4838      	ldr	r0, [pc, #224]	; (44c <CONFIG_FLASH_SIZE+0x4c>)
     36a:	f003 fba3 	bl	3ab4 <puts>
     36e:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
     372:	f44f 20a0 	mov.w	r0, #327680	; 0x50000
     376:	2100      	movs	r1, #0
     378:	f003 b980 	b.w	367c <z_impl_k_sleep>
     37c:	50003000 	.word	0x50003000
     380:	000050c4 	.word	0x000050c4
     384:	50003100 	.word	0x50003100
     388:	000050d8 	.word	0x000050d8
     38c:	50003104 	.word	0x50003104
     390:	000050f7 	.word	0x000050f7
     394:	50003108 	.word	0x50003108
     398:	00005118 	.word	0x00005118
     39c:	50003180 	.word	0x50003180
     3a0:	0000513a 	.word	0x0000513a
     3a4:	50003184 	.word	0x50003184
     3a8:	0000515a 	.word	0x0000515a
     3ac:	50003188 	.word	0x50003188
     3b0:	0000517c 	.word	0x0000517c
     3b4:	50003300 	.word	0x50003300
     3b8:	0000519f 	.word	0x0000519f
     3bc:	50003304 	.word	0x50003304
     3c0:	000051b3 	.word	0x000051b3
     3c4:	50003308 	.word	0x50003308
     3c8:	000051ca 	.word	0x000051ca
     3cc:	50003400 	.word	0x50003400
     3d0:	000051e1 	.word	0x000051e1
     3d4:	50003404 	.word	0x50003404
     3d8:	000051f3 	.word	0x000051f3
     3dc:	50003440 	.word	0x50003440
     3e0:	00005209 	.word	0x00005209
     3e4:	50003480 	.word	0x50003480
     3e8:	0000522a 	.word	0x0000522a
     3ec:	50003484 	.word	0x50003484
     3f0:	00005246 	.word	0x00005246
     3f4:	500034c0 	.word	0x500034c0
     3f8:	00005262 	.word	0x00005262
     3fc:	500034c4 	.word	0x500034c4
     400:	00005282 	.word	0x00005282
     404:	50003500 	.word	0x50003500
     408:	000052a2 	.word	0x000052a2
     40c:	50003508 	.word	0x50003508
     410:	50003504 	.word	0x50003504
     414:	000052c2 	.word	0x000052c2
     418:	5000350c 	.word	0x5000350c
     41c:	50003540 	.word	0x50003540
     420:	000052e2 	.word	0x000052e2
     424:	50003548 	.word	0x50003548
     428:	50003544 	.word	0x50003544
     42c:	00005300 	.word	0x00005300
     430:	5000354c 	.word	0x5000354c
     434:	0000531e 	.word	0x0000531e
     438:	00005341 	.word	0x00005341
     43c:	00005362 	.word	0x00005362
     440:	00005382 	.word	0x00005382
     444:	0000539c 	.word	0x0000539c
     448:	000052db 	.word	0x000052db
     44c:	000053a2 	.word	0x000053a2

00000450 <auxiliary_function>:
     450:	4a04      	ldr	r2, [pc, #16]	; (464 <auxiliary_function+0x14>)
     452:	e9d2 3100 	ldrd	r3, r1, [r2]
     456:	3301      	adds	r3, #1
     458:	f141 0100 	adc.w	r1, r1, #0
     45c:	e9c2 3100 	strd	r3, r1, [r2]
     460:	4770      	bx	lr
     462:	bf00      	nop
     464:	200000b0 	.word	0x200000b0

00000468 <main>:
     468:	b537      	push	{r0, r1, r2, r4, r5, lr}
     46a:	4c1b      	ldr	r4, [pc, #108]	; (4d8 <main+0x70>)
     46c:	4620      	mov	r0, r4
     46e:	f004 fa8d 	bl	498c <z_impl_device_is_ready>
     472:	b368      	cbz	r0, 4d0 <main+0x68>
     474:	4620      	mov	r0, r4
     476:	f004 fa89 	bl	498c <z_impl_device_is_ready>
     47a:	b348      	cbz	r0, 4d0 <main+0x68>
     47c:	f7ff fe7e 	bl	17c <init_fun>
     480:	f7ff ffe6 	bl	450 <auxiliary_function>
     484:	4815      	ldr	r0, [pc, #84]	; (4dc <main+0x74>)
     486:	f44f 3180 	mov.w	r1, #65536	; 0x10000
     48a:	f003 fd8e 	bl	3faa <gpio_pin_configure_dt>
     48e:	2800      	cmp	r0, #0
     490:	db1e      	blt.n	4d0 <main+0x68>
     492:	f7ff ffdd 	bl	450 <auxiliary_function>
     496:	4812      	ldr	r0, [pc, #72]	; (4e0 <main+0x78>)
     498:	f44f 3100 	mov.w	r1, #131072	; 0x20000
     49c:	f003 fd85 	bl	3faa <gpio_pin_configure_dt>
     4a0:	2800      	cmp	r0, #0
     4a2:	db15      	blt.n	4d0 <main+0x68>
     4a4:	f7ff ffd4 	bl	450 <auxiliary_function>
     4a8:	6925      	ldr	r5, [r4, #16]
     4aa:	68a3      	ldr	r3, [r4, #8]
     4ac:	4620      	mov	r0, r4
     4ae:	685b      	ldr	r3, [r3, #4]
     4b0:	a901      	add	r1, sp, #4
     4b2:	4798      	blx	r3
     4b4:	b920      	cbnz	r0, 4c0 <main+0x58>
     4b6:	682b      	ldr	r3, [r5, #0]
     4b8:	9801      	ldr	r0, [sp, #4]
     4ba:	4058      	eors	r0, r3
     4bc:	f3c0 50c0 	ubfx	r0, r0, #23, #1
     4c0:	2800      	cmp	r0, #0
     4c2:	bfcc      	ite	gt
     4c4:	2001      	movgt	r0, #1
     4c6:	2000      	movle	r0, #0
     4c8:	f7ff fe44 	bl	154 <gpio_pin_set_dt.constprop.0.isra.0>
     4cc:	f7ff ffc0 	bl	450 <auxiliary_function>
     4d0:	2000      	movs	r0, #0
     4d2:	b003      	add	sp, #12
     4d4:	bd30      	pop	{r4, r5, pc}
     4d6:	bf00      	nop
     4d8:	00004d10 	.word	0x00004d10
     4dc:	00004f68 	.word	0x00004f68
     4e0:	00004f70 	.word	0x00004f70

000004e4 <char_out>:
     4e4:	4b01      	ldr	r3, [pc, #4]	; (4ec <char_out+0x8>)
     4e6:	681b      	ldr	r3, [r3, #0]
     4e8:	4718      	bx	r3
     4ea:	bf00      	nop
     4ec:	20000000 	.word	0x20000000

000004f0 <__printk_hook_install>:
     4f0:	4b01      	ldr	r3, [pc, #4]	; (4f8 <__printk_hook_install+0x8>)
     4f2:	6018      	str	r0, [r3, #0]
     4f4:	4770      	bx	lr
     4f6:	bf00      	nop
     4f8:	20000000 	.word	0x20000000

000004fc <vprintk>:
     4fc:	b530      	push	{r4, r5, lr}
     4fe:	b085      	sub	sp, #20
     500:	4604      	mov	r4, r0
     502:	460d      	mov	r5, r1
     504:	2210      	movs	r2, #16
     506:	2100      	movs	r1, #0
     508:	4668      	mov	r0, sp
     50a:	f004 fb55 	bl	4bb8 <memset>
     50e:	2302      	movs	r3, #2
     510:	f88d 3002 	strb.w	r3, [sp, #2]
     514:	4b04      	ldr	r3, [pc, #16]	; (528 <vprintk+0x2c>)
     516:	462a      	mov	r2, r5
     518:	4621      	mov	r1, r4
     51a:	4668      	mov	r0, sp
     51c:	9301      	str	r3, [sp, #4]
     51e:	f003 fae9 	bl	3af4 <__l_vfprintf>
     522:	b005      	add	sp, #20
     524:	bd30      	pop	{r4, r5, pc}
     526:	bf00      	nop
     528:	000004e5 	.word	0x000004e5

0000052c <z_thread_entry>:
     52c:	b580      	push	{r7, lr}
     52e:	4605      	mov	r5, r0
     530:	460e      	mov	r6, r1
     532:	4617      	mov	r7, r2
     534:	4698      	mov	r8, r3
     536:	f003 f8bf 	bl	36b8 <z_impl_k_sched_current_thread_query>
     53a:	4603      	mov	r3, r0
     53c:	f004 fba6 	bl	4c8c <__aeabi_read_tp>
     540:	4604      	mov	r4, r0
     542:	f8df 9018 	ldr.w	r9, [pc, #24]	; 55c <z_thread_entry+0x30>
     546:	4642      	mov	r2, r8
     548:	f849 3000 	str.w	r3, [r9, r0]
     54c:	4639      	mov	r1, r7
     54e:	4630      	mov	r0, r6
     550:	47a8      	blx	r5
     552:	f854 0009 	ldr.w	r0, [r4, r9]
     556:	f000 fab3 	bl	ac0 <z_impl_k_thread_abort>
     55a:	bf00      	nop
     55c:	00000008 	.word	0x00000008

00000560 <process_event>:
     560:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
     564:	8b05      	ldrh	r5, [r0, #24]
     566:	4604      	mov	r4, r0
     568:	0728      	lsls	r0, r5, #28
     56a:	4690      	mov	r8, r2
     56c:	d411      	bmi.n	592 <process_event+0x32>
     56e:	2902      	cmp	r1, #2
     570:	f005 0507 	and.w	r5, r5, #7
     574:	f040 80cc 	bne.w	710 <process_event+0x1b0>
     578:	4620      	mov	r0, r4
     57a:	f003 fe1a 	bl	41b2 <process_recheck>
     57e:	b178      	cbz	r0, 5a0 <process_event+0x40>
     580:	3801      	subs	r0, #1
     582:	8b21      	ldrh	r1, [r4, #24]
     584:	2804      	cmp	r0, #4
     586:	d811      	bhi.n	5ac <process_event+0x4c>
     588:	e8df f000 	tbb	[pc, r0]
     58c:	856d10c2 	.word	0x856d10c2
     590:	95          	.byte	0x95
     591:	00          	.byte	0x00
     592:	2901      	cmp	r1, #1
     594:	bf0c      	ite	eq
     596:	f045 0510 	orreq.w	r5, r5, #16
     59a:	f045 0520 	orrne.w	r5, r5, #32
     59e:	8325      	strh	r5, [r4, #24]
     5a0:	f388 8811 	msr	BASEPRI, r8
     5a4:	f3bf 8f6f 	isb	sy
     5a8:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
     5ac:	f001 0a07 	and.w	sl, r1, #7
     5b0:	45aa      	cmp	sl, r5
     5b2:	f000 80a5 	beq.w	700 <process_event+0x1a0>
     5b6:	2700      	movs	r7, #0
     5b8:	46b9      	mov	r9, r7
     5ba:	463e      	mov	r6, r7
     5bc:	68a3      	ldr	r3, [r4, #8]
     5be:	2b00      	cmp	r3, #0
     5c0:	f000 80bc 	beq.w	73c <process_event+0x1dc>
     5c4:	f041 0108 	orr.w	r1, r1, #8
     5c8:	8321      	strh	r1, [r4, #24]
     5ca:	f388 8811 	msr	BASEPRI, r8
     5ce:	f3bf 8f6f 	isb	sy
     5d2:	68a1      	ldr	r1, [r4, #8]
     5d4:	2900      	cmp	r1, #0
     5d6:	f000 80ba 	beq.w	74e <process_event+0x1ee>
     5da:	680d      	ldr	r5, [r1, #0]
     5dc:	2900      	cmp	r1, #0
     5de:	f000 80b6 	beq.w	74e <process_event+0x1ee>
     5e2:	4633      	mov	r3, r6
     5e4:	4652      	mov	r2, sl
     5e6:	4620      	mov	r0, r4
     5e8:	f8d1 8004 	ldr.w	r8, [r1, #4]
     5ec:	47c0      	blx	r8
     5ee:	2d00      	cmp	r5, #0
     5f0:	d076      	beq.n	6e0 <process_event+0x180>
     5f2:	682b      	ldr	r3, [r5, #0]
     5f4:	4629      	mov	r1, r5
     5f6:	461d      	mov	r5, r3
     5f8:	e7f0      	b.n	5dc <process_event+0x7c>
     5fa:	f001 0307 	and.w	r3, r1, #7
     5fe:	1f5a      	subs	r2, r3, #5
     600:	2a01      	cmp	r2, #1
     602:	d81b      	bhi.n	63c <process_event+0xdc>
     604:	2200      	movs	r2, #0
     606:	f021 0107 	bic.w	r1, r1, #7
     60a:	2b06      	cmp	r3, #6
     60c:	6827      	ldr	r7, [r4, #0]
     60e:	b289      	uxth	r1, r1
     610:	e9c4 2200 	strd	r2, r2, [r4]
     614:	d109      	bne.n	62a <process_event+0xca>
     616:	463b      	mov	r3, r7
     618:	e003      	b.n	622 <process_event+0xc2>
     61a:	8b62      	ldrh	r2, [r4, #26]
     61c:	3201      	adds	r2, #1
     61e:	8362      	strh	r2, [r4, #26]
     620:	681b      	ldr	r3, [r3, #0]
     622:	2b00      	cmp	r3, #0
     624:	d1f9      	bne.n	61a <process_event+0xba>
     626:	f041 0102 	orr.w	r1, r1, #2
     62a:	4620      	mov	r0, r4
     62c:	8321      	strh	r1, [r4, #24]
     62e:	f003 fdc0 	bl	41b2 <process_recheck>
     632:	2800      	cmp	r0, #0
     634:	d07a      	beq.n	72c <process_event+0x1cc>
     636:	f041 0120 	orr.w	r1, r1, #32
     63a:	e076      	b.n	72a <process_event+0x1ca>
     63c:	2b04      	cmp	r3, #4
     63e:	d10a      	bne.n	656 <process_event+0xf6>
     640:	f021 0107 	bic.w	r1, r1, #7
     644:	b289      	uxth	r1, r1
     646:	4620      	mov	r0, r4
     648:	8321      	strh	r1, [r4, #24]
     64a:	f003 fdb2 	bl	41b2 <process_recheck>
     64e:	b110      	cbz	r0, 656 <process_event+0xf6>
     650:	f041 0120 	orr.w	r1, r1, #32
     654:	8321      	strh	r1, [r4, #24]
     656:	8b21      	ldrh	r1, [r4, #24]
     658:	f001 0a07 	and.w	sl, r1, #7
     65c:	45aa      	cmp	sl, r5
     65e:	d04f      	beq.n	700 <process_event+0x1a0>
     660:	2700      	movs	r7, #0
     662:	46b9      	mov	r9, r7
     664:	e7aa      	b.n	5bc <process_event+0x5c>
     666:	6923      	ldr	r3, [r4, #16]
     668:	f021 0107 	bic.w	r1, r1, #7
     66c:	f041 0106 	orr.w	r1, r1, #6
     670:	2d06      	cmp	r5, #6
     672:	f8d3 9000 	ldr.w	r9, [r3]
     676:	8321      	strh	r1, [r4, #24]
     678:	d12d      	bne.n	6d6 <process_event+0x176>
     67a:	f1b9 0f00 	cmp.w	r9, #0
     67e:	d03f      	beq.n	700 <process_event+0x1a0>
     680:	f041 0108 	orr.w	r1, r1, #8
     684:	8321      	strh	r1, [r4, #24]
     686:	f388 8811 	msr	BASEPRI, r8
     68a:	f3bf 8f6f 	isb	sy
     68e:	4620      	mov	r0, r4
     690:	4939      	ldr	r1, [pc, #228]	; (778 <process_event+0x218>)
     692:	47c8      	blx	r9
     694:	e029      	b.n	6ea <process_event+0x18a>
     696:	f021 0107 	bic.w	r1, r1, #7
     69a:	6923      	ldr	r3, [r4, #16]
     69c:	f041 0104 	orr.w	r1, r1, #4
     6a0:	b289      	uxth	r1, r1
     6a2:	2d04      	cmp	r5, #4
     6a4:	f8d3 9004 	ldr.w	r9, [r3, #4]
     6a8:	8321      	strh	r1, [r4, #24]
     6aa:	d0e6      	beq.n	67a <process_event+0x11a>
     6ac:	2700      	movs	r7, #0
     6ae:	f04f 0a04 	mov.w	sl, #4
     6b2:	463e      	mov	r6, r7
     6b4:	e782      	b.n	5bc <process_event+0x5c>
     6b6:	f021 0107 	bic.w	r1, r1, #7
     6ba:	6923      	ldr	r3, [r4, #16]
     6bc:	f041 0105 	orr.w	r1, r1, #5
     6c0:	b289      	uxth	r1, r1
     6c2:	2d05      	cmp	r5, #5
     6c4:	f8d3 9008 	ldr.w	r9, [r3, #8]
     6c8:	8321      	strh	r1, [r4, #24]
     6ca:	d0d6      	beq.n	67a <process_event+0x11a>
     6cc:	2700      	movs	r7, #0
     6ce:	f04f 0a05 	mov.w	sl, #5
     6d2:	463e      	mov	r6, r7
     6d4:	e772      	b.n	5bc <process_event+0x5c>
     6d6:	2700      	movs	r7, #0
     6d8:	f04f 0a06 	mov.w	sl, #6
     6dc:	463e      	mov	r6, r7
     6de:	e76d      	b.n	5bc <process_event+0x5c>
     6e0:	462b      	mov	r3, r5
     6e2:	e787      	b.n	5f4 <process_event+0x94>
     6e4:	f1b9 0f00 	cmp.w	r9, #0
     6e8:	d1d1      	bne.n	68e <process_event+0x12e>
     6ea:	f3ef 8811 	mrs	r8, BASEPRI
     6ee:	2320      	movs	r3, #32
     6f0:	f383 8812 	msr	BASEPRI_MAX, r3
     6f4:	f3bf 8f6f 	isb	sy
     6f8:	8b23      	ldrh	r3, [r4, #24]
     6fa:	f023 0308 	bic.w	r3, r3, #8
     6fe:	8323      	strh	r3, [r4, #24]
     700:	8b25      	ldrh	r5, [r4, #24]
     702:	06ea      	lsls	r2, r5, #27
     704:	d52e      	bpl.n	764 <process_event+0x204>
     706:	f025 0310 	bic.w	r3, r5, #16
     70a:	8323      	strh	r3, [r4, #24]
     70c:	f005 0507 	and.w	r5, r5, #7
     710:	6966      	ldr	r6, [r4, #20]
     712:	8b21      	ldrh	r1, [r4, #24]
     714:	2e00      	cmp	r6, #0
     716:	f6bf af70 	bge.w	5fa <process_event+0x9a>
     71a:	2300      	movs	r3, #0
     71c:	6827      	ldr	r7, [r4, #0]
     71e:	e9c4 3300 	strd	r3, r3, [r4]
     722:	f021 0107 	bic.w	r1, r1, #7
     726:	f041 0101 	orr.w	r1, r1, #1
     72a:	8321      	strh	r1, [r4, #24]
     72c:	8b21      	ldrh	r1, [r4, #24]
     72e:	f04f 0900 	mov.w	r9, #0
     732:	f001 0a07 	and.w	sl, r1, #7
     736:	45aa      	cmp	sl, r5
     738:	f47f af40 	bne.w	5bc <process_event+0x5c>
     73c:	2f00      	cmp	r7, #0
     73e:	d09c      	beq.n	67a <process_event+0x11a>
     740:	f041 0108 	orr.w	r1, r1, #8
     744:	8321      	strh	r1, [r4, #24]
     746:	f388 8811 	msr	BASEPRI, r8
     74a:	f3bf 8f6f 	isb	sy
     74e:	2f00      	cmp	r7, #0
     750:	d0c8      	beq.n	6e4 <process_event+0x184>
     752:	683d      	ldr	r5, [r7, #0]
     754:	4639      	mov	r1, r7
     756:	4633      	mov	r3, r6
     758:	4652      	mov	r2, sl
     75a:	4620      	mov	r0, r4
     75c:	f003 fd55 	bl	420a <notify_one>
     760:	462f      	mov	r7, r5
     762:	e7f4      	b.n	74e <process_event+0x1ee>
     764:	06ab      	lsls	r3, r5, #26
     766:	f57f af1b 	bpl.w	5a0 <process_event+0x40>
     76a:	f025 0320 	bic.w	r3, r5, #32
     76e:	8323      	strh	r3, [r4, #24]
     770:	f005 0507 	and.w	r5, r5, #7
     774:	e700      	b.n	578 <process_event+0x18>
     776:	bf00      	nop
     778:	00004237 	.word	0x00004237

0000077c <mem_attr_get_regions>:
     77c:	4b01      	ldr	r3, [pc, #4]	; (784 <mem_attr_get_regions+0x8>)
     77e:	6003      	str	r3, [r0, #0]
     780:	2000      	movs	r0, #0
     782:	4770      	bx	lr
     784:	00004f78 	.word	0x00004f78

00000788 <z_SysNmiOnReset>:
     788:	bf30      	wfi
     78a:	f7ff bffd 	b.w	788 <z_SysNmiOnReset>
     78e:	bf00      	nop

00000790 <arch_tls_stack_setup>:
     790:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
     794:	4605      	mov	r5, r0
     796:	4e0b      	ldr	r6, [pc, #44]	; (7c4 <arch_tls_stack_setup+0x34>)
     798:	f8df 802c 	ldr.w	r8, [pc, #44]	; 7c8 <arch_tls_stack_setup+0x38>
     79c:	4632      	mov	r2, r6
     79e:	eb06 0708 	add.w	r7, r6, r8
     7a2:	1bcc      	subs	r4, r1, r7
     7a4:	4620      	mov	r0, r4
     7a6:	4909      	ldr	r1, [pc, #36]	; (7cc <arch_tls_stack_setup+0x3c>)
     7a8:	f004 f9f9 	bl	4b9e <memcpy>
     7ac:	19a0      	adds	r0, r4, r6
     7ae:	4642      	mov	r2, r8
     7b0:	2100      	movs	r1, #0
     7b2:	3c08      	subs	r4, #8
     7b4:	f004 fa00 	bl	4bb8 <memset>
     7b8:	672c      	str	r4, [r5, #112]	; 0x70
     7ba:	f107 0008 	add.w	r0, r7, #8
     7be:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
     7c2:	bf00      	nop
     7c4:	00000000 	.word	0x00000000
     7c8:	00000004 	.word	0x00000004
     7cc:	00004f60 	.word	0x00004f60

000007d0 <z_arm_exc_exit>:
     7d0:	4a07      	ldr	r2, [pc, #28]	; (7f0 <z_arm_exc_exit+0x20>)
     7d2:	6893      	ldr	r3, [r2, #8]
     7d4:	f993 100e 	ldrsb.w	r1, [r3, #14]
     7d8:	2900      	cmp	r1, #0
     7da:	db07      	blt.n	7ec <z_arm_exc_exit+0x1c>
     7dc:	6952      	ldr	r2, [r2, #20]
     7de:	4293      	cmp	r3, r2
     7e0:	bf1f      	itttt	ne
     7e2:	4a04      	ldrne	r2, [pc, #16]	; (7f4 <z_arm_exc_exit+0x24>)
     7e4:	6853      	ldrne	r3, [r2, #4]
     7e6:	f043 5380 	orrne.w	r3, r3, #268435456	; 0x10000000
     7ea:	6053      	strne	r3, [r2, #4]
     7ec:	4770      	bx	lr
     7ee:	bf00      	nop
     7f0:	200003c0 	.word	0x200003c0
     7f4:	e000ed00 	.word	0xe000ed00

000007f8 <usage_fault.constprop.0>:
     7f8:	4b15      	ldr	r3, [pc, #84]	; (850 <CONFIG_ISR_STACK_SIZE+0x50>)
     7fa:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     7fc:	f012 7f00 	tst.w	r2, #33554432	; 0x2000000
     800:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     802:	bf14      	ite	ne
     804:	201e      	movne	r0, #30
     806:	201d      	moveq	r0, #29
     808:	f012 7f80 	tst.w	r2, #16777216	; 0x1000000
     80c:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     80e:	bf18      	it	ne
     810:	201f      	movne	r0, #31
     812:	f412 1f80 	tst.w	r2, #1048576	; 0x100000
     816:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     818:	bf18      	it	ne
     81a:	2002      	movne	r0, #2
     81c:	f412 2f00 	tst.w	r2, #524288	; 0x80000
     820:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     822:	bf18      	it	ne
     824:	2021      	movne	r0, #33	; 0x21
     826:	f412 2f80 	tst.w	r2, #262144	; 0x40000
     82a:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     82c:	bf18      	it	ne
     82e:	2022      	movne	r0, #34	; 0x22
     830:	f412 3f00 	tst.w	r2, #131072	; 0x20000
     834:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     836:	bf18      	it	ne
     838:	2023      	movne	r0, #35	; 0x23
     83a:	f412 3f80 	tst.w	r2, #65536	; 0x10000
     83e:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     840:	bf18      	it	ne
     842:	2024      	movne	r0, #36	; 0x24
     844:	ea6f 4202 	mvn.w	r2, r2, lsl #16
     848:	ea6f 4212 	mvn.w	r2, r2, lsr #16
     84c:	629a      	str	r2, [r3, #40]	; 0x28
     84e:	4770      	bx	lr
     850:	e000ed00 	.word	0xe000ed00

00000854 <bus_fault.constprop.0>:
     854:	b510      	push	{r4, lr}
     856:	4b19      	ldr	r3, [pc, #100]	; (8bc <bus_fault.constprop.0+0x68>)
     858:	4602      	mov	r2, r0
     85a:	6a98      	ldr	r0, [r3, #40]	; 0x28
     85c:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     85e:	f410 5f80 	tst.w	r0, #4096	; 0x1000
     862:	bf14      	ite	ne
     864:	2017      	movne	r0, #23
     866:	2016      	moveq	r0, #22
     868:	f414 6f00 	tst.w	r4, #2048	; 0x800
     86c:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     86e:	bf18      	it	ne
     870:	2018      	movne	r0, #24
     872:	05a4      	lsls	r4, r4, #22
     874:	d509      	bpl.n	88a <bus_fault.constprop.0+0x36>
     876:	6b98      	ldr	r0, [r3, #56]	; 0x38
     878:	6a98      	ldr	r0, [r3, #40]	; 0x28
     87a:	0400      	lsls	r0, r0, #16
     87c:	d504      	bpl.n	888 <bus_fault.constprop.0+0x34>
     87e:	b11a      	cbz	r2, 888 <bus_fault.constprop.0+0x34>
     880:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     882:	f422 4200 	bic.w	r2, r2, #32768	; 0x8000
     886:	629a      	str	r2, [r3, #40]	; 0x28
     888:	2019      	movs	r0, #25
     88a:	4b0c      	ldr	r3, [pc, #48]	; (8bc <bus_fault.constprop.0+0x68>)
     88c:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     88e:	f412 6f80 	tst.w	r2, #1024	; 0x400
     892:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     894:	bf18      	it	ne
     896:	201a      	movne	r0, #26
     898:	05d2      	lsls	r2, r2, #23
     89a:	d40c      	bmi.n	8b6 <bus_fault.constprop.0+0x62>
     89c:	6a9b      	ldr	r3, [r3, #40]	; 0x28
     89e:	f413 5f00 	tst.w	r3, #8192	; 0x2000
     8a2:	bf18      	it	ne
     8a4:	201c      	movne	r0, #28
     8a6:	4a05      	ldr	r2, [pc, #20]	; (8bc <bus_fault.constprop.0+0x68>)
     8a8:	6a93      	ldr	r3, [r2, #40]	; 0x28
     8aa:	f443 437f 	orr.w	r3, r3, #65280	; 0xff00
     8ae:	6293      	str	r3, [r2, #40]	; 0x28
     8b0:	2300      	movs	r3, #0
     8b2:	700b      	strb	r3, [r1, #0]
     8b4:	bd10      	pop	{r4, pc}
     8b6:	201b      	movs	r0, #27
     8b8:	e7f5      	b.n	8a6 <bus_fault.constprop.0+0x52>
     8ba:	bf00      	nop
     8bc:	e000ed00 	.word	0xe000ed00

000008c0 <mem_manage_fault.constprop.0>:
     8c0:	b510      	push	{r4, lr}
     8c2:	4b1c      	ldr	r3, [pc, #112]	; (934 <mem_manage_fault.constprop.0+0x74>)
     8c4:	4602      	mov	r2, r0
     8c6:	6a98      	ldr	r0, [r3, #40]	; 0x28
     8c8:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     8ca:	f010 0f10 	tst.w	r0, #16
     8ce:	bf14      	ite	ne
     8d0:	2011      	movne	r0, #17
     8d2:	2010      	moveq	r0, #16
     8d4:	f014 0f08 	tst.w	r4, #8
     8d8:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     8da:	bf18      	it	ne
     8dc:	2012      	movne	r0, #18
     8de:	07a4      	lsls	r4, r4, #30
     8e0:	d509      	bpl.n	8f6 <mem_manage_fault.constprop.0+0x36>
     8e2:	6b58      	ldr	r0, [r3, #52]	; 0x34
     8e4:	6a98      	ldr	r0, [r3, #40]	; 0x28
     8e6:	0600      	lsls	r0, r0, #24
     8e8:	d504      	bpl.n	8f4 <mem_manage_fault.constprop.0+0x34>
     8ea:	b11a      	cbz	r2, 8f4 <mem_manage_fault.constprop.0+0x34>
     8ec:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     8ee:	f022 0280 	bic.w	r2, r2, #128	; 0x80
     8f2:	629a      	str	r2, [r3, #40]	; 0x28
     8f4:	2013      	movs	r0, #19
     8f6:	4b0f      	ldr	r3, [pc, #60]	; (934 <mem_manage_fault.constprop.0+0x74>)
     8f8:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     8fa:	f012 0f01 	tst.w	r2, #1
     8fe:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     900:	bf18      	it	ne
     902:	2014      	movne	r0, #20
     904:	f012 0f20 	tst.w	r2, #32
     908:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     90a:	bf18      	it	ne
     90c:	2015      	movne	r0, #21
     90e:	06d4      	lsls	r4, r2, #27
     910:	bf58      	it	pl
     912:	6a9b      	ldrpl	r3, [r3, #40]	; 0x28
     914:	4b07      	ldr	r3, [pc, #28]	; (934 <mem_manage_fault.constprop.0+0x74>)
     916:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     918:	0692      	lsls	r2, r2, #26
     91a:	bf42      	ittt	mi
     91c:	6a5a      	ldrmi	r2, [r3, #36]	; 0x24
     91e:	f422 5200 	bicmi.w	r2, r2, #8192	; 0x2000
     922:	625a      	strmi	r2, [r3, #36]	; 0x24
     924:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     926:	f042 02ff 	orr.w	r2, r2, #255	; 0xff
     92a:	629a      	str	r2, [r3, #40]	; 0x28
     92c:	2300      	movs	r3, #0
     92e:	700b      	strb	r3, [r1, #0]
     930:	bd10      	pop	{r4, pc}
     932:	bf00      	nop
     934:	e000ed00 	.word	0xe000ed00

00000938 <z_arm_fault>:
     938:	b5f0      	push	{r4, r5, r6, r7, lr}
     93a:	4b47      	ldr	r3, [pc, #284]	; (a58 <z_arm_fault+0x120>)
     93c:	4604      	mov	r4, r0
     93e:	685b      	ldr	r3, [r3, #4]
     940:	2500      	movs	r5, #0
     942:	b08b      	sub	sp, #44	; 0x2c
     944:	f3c3 0308 	ubfx	r3, r3, #0, #9
     948:	f385 8811 	msr	BASEPRI, r5
     94c:	f3bf 8f6f 	isb	sy
     950:	f002 407f 	and.w	r0, r2, #4278190080	; 0xff000000
     954:	f1b0 4f7f 	cmp.w	r0, #4278190080	; 0xff000000
     958:	d111      	bne.n	97e <z_arm_fault+0x46>
     95a:	f002 000c 	and.w	r0, r2, #12
     95e:	2808      	cmp	r0, #8
     960:	d00d      	beq.n	97e <z_arm_fault+0x46>
     962:	0710      	lsls	r0, r2, #28
     964:	bf4c      	ite	mi
     966:	460c      	movmi	r4, r1
     968:	2501      	movpl	r5, #1
     96a:	2200      	movs	r2, #0
     96c:	3b03      	subs	r3, #3
     96e:	f88d 2007 	strb.w	r2, [sp, #7]
     972:	2b03      	cmp	r3, #3
     974:	d805      	bhi.n	982 <z_arm_fault+0x4a>
     976:	e8df f003 	tbb	[pc, r3]
     97a:	6224      	.short	0x6224
     97c:	5f66      	.short	0x5f66
     97e:	462c      	mov	r4, r5
     980:	e7f3      	b.n	96a <z_arm_fault+0x32>
     982:	2300      	movs	r3, #0
     984:	f89d 2007 	ldrb.w	r2, [sp, #7]
     988:	b9ca      	cbnz	r2, 9be <z_arm_fault+0x86>
     98a:	ae02      	add	r6, sp, #8
     98c:	f104 0720 	add.w	r7, r4, #32
     990:	4632      	mov	r2, r6
     992:	6820      	ldr	r0, [r4, #0]
     994:	6861      	ldr	r1, [r4, #4]
     996:	3408      	adds	r4, #8
     998:	c203      	stmia	r2!, {r0, r1}
     99a:	42bc      	cmp	r4, r7
     99c:	4616      	mov	r6, r2
     99e:	d1f7      	bne.n	990 <z_arm_fault+0x58>
     9a0:	9a09      	ldr	r2, [sp, #36]	; 0x24
     9a2:	2d00      	cmp	r5, #0
     9a4:	d053      	beq.n	a4e <z_arm_fault+0x116>
     9a6:	f3c2 0108 	ubfx	r1, r2, #0, #9
     9aa:	b921      	cbnz	r1, 9b6 <z_arm_fault+0x7e>
     9ac:	ea6f 2252 	mvn.w	r2, r2, lsr #9
     9b0:	ea6f 2242 	mvn.w	r2, r2, lsl #9
     9b4:	9209      	str	r2, [sp, #36]	; 0x24
     9b6:	4618      	mov	r0, r3
     9b8:	a902      	add	r1, sp, #8
     9ba:	f003 fcd2 	bl	4362 <z_arm_fatal_error>
     9be:	b00b      	add	sp, #44	; 0x2c
     9c0:	bdf0      	pop	{r4, r5, r6, r7, pc}
     9c2:	4b25      	ldr	r3, [pc, #148]	; (a58 <z_arm_fault+0x120>)
     9c4:	6ada      	ldr	r2, [r3, #44]	; 0x2c
     9c6:	0791      	lsls	r1, r2, #30
     9c8:	d4db      	bmi.n	982 <z_arm_fault+0x4a>
     9ca:	6ada      	ldr	r2, [r3, #44]	; 0x2c
     9cc:	2a00      	cmp	r2, #0
     9ce:	dbd8      	blt.n	982 <z_arm_fault+0x4a>
     9d0:	6ada      	ldr	r2, [r3, #44]	; 0x2c
     9d2:	0052      	lsls	r2, r2, #1
     9d4:	d5d5      	bpl.n	982 <z_arm_fault+0x4a>
     9d6:	695a      	ldr	r2, [r3, #20]
     9d8:	69a1      	ldr	r1, [r4, #24]
     9da:	f442 7280 	orr.w	r2, r2, #256	; 0x100
     9de:	615a      	str	r2, [r3, #20]
     9e0:	f3bf 8f4f 	dsb	sy
     9e4:	f3bf 8f6f 	isb	sy
     9e8:	695a      	ldr	r2, [r3, #20]
     9ea:	f831 1c02 	ldrh.w	r1, [r1, #-2]
     9ee:	f422 7280 	bic.w	r2, r2, #256	; 0x100
     9f2:	615a      	str	r2, [r3, #20]
     9f4:	f3bf 8f4f 	dsb	sy
     9f8:	f3bf 8f6f 	isb	sy
     9fc:	f64d 7202 	movw	r2, #57090	; 0xdf02
     a00:	4291      	cmp	r1, r2
     a02:	d009      	beq.n	a18 <z_arm_fault+0xe0>
     a04:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     a06:	b2d2      	uxtb	r2, r2
     a08:	b142      	cbz	r2, a1c <z_arm_fault+0xe4>
     a0a:	2001      	movs	r0, #1
     a0c:	f10d 0107 	add.w	r1, sp, #7
     a10:	f7ff ff56 	bl	8c0 <mem_manage_fault.constprop.0>
     a14:	4603      	mov	r3, r0
     a16:	e7b5      	b.n	984 <z_arm_fault+0x4c>
     a18:	6823      	ldr	r3, [r4, #0]
     a1a:	e7b3      	b.n	984 <z_arm_fault+0x4c>
     a1c:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     a1e:	f412 4f7f 	tst.w	r2, #65280	; 0xff00
     a22:	d005      	beq.n	a30 <z_arm_fault+0xf8>
     a24:	2001      	movs	r0, #1
     a26:	f10d 0107 	add.w	r1, sp, #7
     a2a:	f7ff ff13 	bl	854 <bus_fault.constprop.0>
     a2e:	e7f1      	b.n	a14 <z_arm_fault+0xdc>
     a30:	6a9b      	ldr	r3, [r3, #40]	; 0x28
     a32:	f5b3 3f80 	cmp.w	r3, #65536	; 0x10000
     a36:	d3a4      	bcc.n	982 <z_arm_fault+0x4a>
     a38:	f7ff fede 	bl	7f8 <usage_fault.constprop.0>
     a3c:	e7ea      	b.n	a14 <z_arm_fault+0xdc>
     a3e:	2000      	movs	r0, #0
     a40:	f10d 0107 	add.w	r1, sp, #7
     a44:	e7e4      	b.n	a10 <z_arm_fault+0xd8>
     a46:	2000      	movs	r0, #0
     a48:	f10d 0107 	add.w	r1, sp, #7
     a4c:	e7ed      	b.n	a2a <z_arm_fault+0xf2>
     a4e:	f422 72ff 	bic.w	r2, r2, #510	; 0x1fe
     a52:	f022 0201 	bic.w	r2, r2, #1
     a56:	e7ad      	b.n	9b4 <z_arm_fault+0x7c>
     a58:	e000ed00 	.word	0xe000ed00

00000a5c <z_arm_fault_init>:
     a5c:	4b06      	ldr	r3, [pc, #24]	; (a78 <z_arm_fault_init+0x1c>)
     a5e:	695a      	ldr	r2, [r3, #20]
     a60:	f042 0210 	orr.w	r2, r2, #16
     a64:	615a      	str	r2, [r3, #20]
     a66:	695a      	ldr	r2, [r3, #20]
     a68:	f442 6280 	orr.w	r2, r2, #1024	; 0x400
     a6c:	615a      	str	r2, [r3, #20]
     a6e:	695a      	ldr	r2, [r3, #20]
     a70:	f022 0208 	bic.w	r2, r2, #8
     a74:	615a      	str	r2, [r3, #20]
     a76:	4770      	bx	lr
     a78:	e000ed00 	.word	0xe000ed00

00000a7c <z_arm_bus_fault>:
     a7c:	f3ef 8008 	mrs	r0, MSP
     a80:	f3ef 8109 	mrs	r1, PSP
     a84:	b501      	push	{r0, lr}
     a86:	4672      	mov	r2, lr
     a88:	f7ff ff56 	bl	938 <z_arm_fault>
     a8c:	bd01      	pop	{r0, pc}
     a8e:	bf00      	nop

00000a90 <__start>:
     a90:	f001 fb90 	bl	21b4 <SystemInit>
     a94:	2020      	movs	r0, #32
     a96:	f380 8811 	msr	BASEPRI, r0
     a9a:	4808      	ldr	r0, [pc, #32]	; (abc <__start+0x2c>)
     a9c:	f44f 6100 	mov.w	r1, #2048	; 0x800
     aa0:	1840      	adds	r0, r0, r1
     aa2:	f380 8809 	msr	PSP, r0
     aa6:	f3ef 8014 	mrs	r0, CONTROL
     aaa:	2102      	movs	r1, #2
     aac:	4308      	orrs	r0, r1
     aae:	f380 8814 	msr	CONTROL, r0
     ab2:	f3bf 8f6f 	isb	sy
     ab6:	f000 f8b3 	bl	c20 <z_prep_c>
     aba:	0000      	.short	0x0000
     abc:	200003f8 	.word	0x200003f8

00000ac0 <z_impl_k_thread_abort>:
     ac0:	4b08      	ldr	r3, [pc, #32]	; (ae4 <z_impl_k_thread_abort+0x24>)
     ac2:	689b      	ldr	r3, [r3, #8]
     ac4:	4283      	cmp	r3, r0
     ac6:	d10b      	bne.n	ae0 <z_impl_k_thread_abort+0x20>
     ac8:	f3ef 8305 	mrs	r3, IPSR
     acc:	b143      	cbz	r3, ae0 <z_impl_k_thread_abort+0x20>
     ace:	4b06      	ldr	r3, [pc, #24]	; (ae8 <z_impl_k_thread_abort+0x28>)
     ad0:	685a      	ldr	r2, [r3, #4]
     ad2:	f042 5280 	orr.w	r2, r2, #268435456	; 0x10000000
     ad6:	605a      	str	r2, [r3, #4]
     ad8:	6a5a      	ldr	r2, [r3, #36]	; 0x24
     ada:	f422 4200 	bic.w	r2, r2, #32768	; 0x8000
     ade:	625a      	str	r2, [r3, #36]	; 0x24
     ae0:	f004 b822 	b.w	4b28 <z_thread_abort>
     ae4:	200003c0 	.word	0x200003c0
     ae8:	e000ed00 	.word	0xe000ed00

00000aec <arch_swap>:
     aec:	f06f 010a 	mvn.w	r1, #10
     af0:	4a08      	ldr	r2, [pc, #32]	; (b14 <arch_swap+0x28>)
     af2:	6893      	ldr	r3, [r2, #8]
     af4:	6799      	str	r1, [r3, #120]	; 0x78
     af6:	4908      	ldr	r1, [pc, #32]	; (b18 <arch_swap+0x2c>)
     af8:	6758      	str	r0, [r3, #116]	; 0x74
     afa:	684b      	ldr	r3, [r1, #4]
     afc:	f043 5380 	orr.w	r3, r3, #268435456	; 0x10000000
     b00:	604b      	str	r3, [r1, #4]
     b02:	2300      	movs	r3, #0
     b04:	f383 8811 	msr	BASEPRI, r3
     b08:	f3bf 8f6f 	isb	sy
     b0c:	6893      	ldr	r3, [r2, #8]
     b0e:	6f98      	ldr	r0, [r3, #120]	; 0x78
     b10:	4770      	bx	lr
     b12:	bf00      	nop
     b14:	200003c0 	.word	0x200003c0
     b18:	e000ed00 	.word	0xe000ed00

00000b1c <z_arm_pendsv_c>:
     b1c:	f3ef 8311 	mrs	r3, BASEPRI
     b20:	2320      	movs	r3, #32
     b22:	f383 8812 	msr	BASEPRI_MAX, r3
     b26:	f3bf 8f6f 	isb	sy
     b2a:	f04f 6100 	mov.w	r1, #134217728	; 0x8000000
     b2e:	4a08      	ldr	r2, [pc, #32]	; (b50 <z_arm_pendsv_c+0x34>)
     b30:	6953      	ldr	r3, [r2, #20]
     b32:	6093      	str	r3, [r2, #8]
     b34:	4a07      	ldr	r2, [pc, #28]	; (b54 <z_arm_pendsv_c+0x38>)
     b36:	6051      	str	r1, [r2, #4]
     b38:	6f19      	ldr	r1, [r3, #112]	; 0x70
     b3a:	4a07      	ldr	r2, [pc, #28]	; (b58 <z_arm_pendsv_c+0x3c>)
     b3c:	6011      	str	r1, [r2, #0]
     b3e:	2100      	movs	r1, #0
     b40:	6f5a      	ldr	r2, [r3, #116]	; 0x74
     b42:	6759      	str	r1, [r3, #116]	; 0x74
     b44:	f382 8811 	msr	BASEPRI, r2
     b48:	f3bf 8f6f 	isb	sy
     b4c:	4770      	bx	lr
     b4e:	bf00      	nop
     b50:	200003c0 	.word	0x200003c0
     b54:	e000ed00 	.word	0xe000ed00
     b58:	20000278 	.word	0x20000278

00000b5c <z_arm_pendsv>:
     b5c:	490e      	ldr	r1, [pc, #56]	; (b98 <z_arm_pendsv+0x3c>)
     b5e:	688a      	ldr	r2, [r1, #8]
     b60:	f04f 0030 	mov.w	r0, #48	; 0x30
     b64:	4410      	add	r0, r2
     b66:	f3ef 8c09 	mrs	ip, PSP
     b6a:	e880 1ff0 	stmia.w	r0, {r4, r5, r6, r7, r8, r9, sl, fp, ip}
     b6e:	4674      	mov	r4, lr
     b70:	4670      	mov	r0, lr
     b72:	f7ff ffd3 	bl	b1c <z_arm_pendsv_c>
     b76:	46a6      	mov	lr, r4
     b78:	4907      	ldr	r1, [pc, #28]	; (b98 <z_arm_pendsv+0x3c>)
     b7a:	688a      	ldr	r2, [r1, #8]
     b7c:	f102 0030 	add.w	r0, r2, #48	; 0x30
     b80:	e890 1ff0 	ldmia.w	r0, {r4, r5, r6, r7, r8, r9, sl, fp, ip}
     b84:	f38c 8809 	msr	PSP, ip
     b88:	f102 0000 	add.w	r0, r2, #0
     b8c:	b504      	push	{r2, lr}
     b8e:	f003 fbfd 	bl	438c <configure_builtin_stack_guard>
     b92:	e8bd 4004 	ldmia.w	sp!, {r2, lr}
     b96:	4770      	bx	lr
     b98:	200003c0 	.word	0x200003c0

00000b9c <z_arm_svc>:
     b9c:	f01e 0f04 	tst.w	lr, #4
     ba0:	bf0c      	ite	eq
     ba2:	f3ef 8008 	mrseq	r0, MSP
     ba6:	f3ef 8009 	mrsne	r0, PSP
     baa:	6981      	ldr	r1, [r0, #24]
     bac:	f811 1c02 	ldrb.w	r1, [r1, #-2]
     bb0:	2902      	cmp	r1, #2
     bb2:	d0ff      	beq.n	bb4 <_oops>

00000bb4 <_oops>:
     bb4:	b501      	push	{r0, lr}
     bb6:	f003 fbda 	bl	436e <z_do_kernel_oops>
     bba:	bd01      	pop	{r0, pc}

00000bbc <arch_irq_enable>:
     bbc:	b240      	sxtb	r0, r0
     bbe:	2800      	cmp	r0, #0
     bc0:	db07      	blt.n	bd2 <arch_irq_enable+0x16>
     bc2:	2301      	movs	r3, #1
     bc4:	0941      	lsrs	r1, r0, #5
     bc6:	4a03      	ldr	r2, [pc, #12]	; (bd4 <arch_irq_enable+0x18>)
     bc8:	f000 001f 	and.w	r0, r0, #31
     bcc:	4083      	lsls	r3, r0
     bce:	f842 3021 	str.w	r3, [r2, r1, lsl #2]
     bd2:	4770      	bx	lr
     bd4:	e000e100 	.word	0xe000e100

00000bd8 <arch_irq_is_enabled>:
     bd8:	4b05      	ldr	r3, [pc, #20]	; (bf0 <arch_irq_is_enabled+0x18>)
     bda:	0942      	lsrs	r2, r0, #5
     bdc:	f853 2022 	ldr.w	r2, [r3, r2, lsl #2]
     be0:	2301      	movs	r3, #1
     be2:	f000 001f 	and.w	r0, r0, #31
     be6:	fa03 f000 	lsl.w	r0, r3, r0
     bea:	4010      	ands	r0, r2
     bec:	4770      	bx	lr
     bee:	bf00      	nop
     bf0:	e000e100 	.word	0xe000e100

00000bf4 <z_arm_irq_priority_set>:
     bf4:	b240      	sxtb	r0, r0
     bf6:	2800      	cmp	r0, #0
     bf8:	f101 0101 	add.w	r1, r1, #1
     bfc:	bfac      	ite	ge
     bfe:	f100 4060 	addge.w	r0, r0, #3758096384	; 0xe0000000
     c02:	4b06      	ldrlt	r3, [pc, #24]	; (c1c <z_arm_irq_priority_set+0x28>)
     c04:	ea4f 1141 	mov.w	r1, r1, lsl #5
     c08:	b2c9      	uxtb	r1, r1
     c0a:	bfab      	itete	ge
     c0c:	f500 4061 	addge.w	r0, r0, #57600	; 0xe100
     c10:	f000 000f 	andlt.w	r0, r0, #15
     c14:	f880 1300 	strbge.w	r1, [r0, #768]	; 0x300
     c18:	5419      	strblt	r1, [r3, r0]
     c1a:	4770      	bx	lr
     c1c:	e000ed14 	.word	0xe000ed14

00000c20 <z_prep_c>:
     c20:	4a0f      	ldr	r2, [pc, #60]	; (c60 <z_prep_c+0x40>)
     c22:	b508      	push	{r3, lr}
     c24:	4b0f      	ldr	r3, [pc, #60]	; (c64 <z_prep_c+0x44>)
     c26:	f022 027f 	bic.w	r2, r2, #127	; 0x7f
     c2a:	609a      	str	r2, [r3, #8]
     c2c:	f3bf 8f4f 	dsb	sy
     c30:	f3bf 8f6f 	isb	sy
     c34:	f8d3 2088 	ldr.w	r2, [r3, #136]	; 0x88
     c38:	f422 0270 	bic.w	r2, r2, #15728640	; 0xf00000
     c3c:	f8c3 2088 	str.w	r2, [r3, #136]	; 0x88
     c40:	f3ef 8314 	mrs	r3, CONTROL
     c44:	f023 0304 	bic.w	r3, r3, #4
     c48:	f383 8814 	msr	CONTROL, r3
     c4c:	f3bf 8f6f 	isb	sy
     c50:	f002 f944 	bl	2edc <z_bss_zero>
     c54:	f002 fdbc 	bl	37d0 <z_data_copy>
     c58:	f000 f84c 	bl	cf4 <z_arm_interrupt_init>
     c5c:	f002 f97e 	bl	2f5c <z_cstart>
     c60:	00000000 	.word	0x00000000
     c64:	e000ed00 	.word	0xe000ed00

00000c68 <arch_new_thread>:
     c68:	f842 3c20 	str.w	r3, [r2, #-32]
     c6c:	9b00      	ldr	r3, [sp, #0]
     c6e:	490b      	ldr	r1, [pc, #44]	; (c9c <arch_new_thread+0x34>)
     c70:	f842 3c1c 	str.w	r3, [r2, #-28]
     c74:	9b01      	ldr	r3, [sp, #4]
     c76:	f021 0101 	bic.w	r1, r1, #1
     c7a:	f842 3c18 	str.w	r3, [r2, #-24]
     c7e:	9b02      	ldr	r3, [sp, #8]
     c80:	f842 1c08 	str.w	r1, [r2, #-8]
     c84:	f842 3c14 	str.w	r3, [r2, #-20]
     c88:	f04f 7380 	mov.w	r3, #16777216	; 0x1000000
     c8c:	f842 3c04 	str.w	r3, [r2, #-4]
     c90:	2300      	movs	r3, #0
     c92:	3a20      	subs	r2, #32
     c94:	6502      	str	r2, [r0, #80]	; 0x50
     c96:	6743      	str	r3, [r0, #116]	; 0x74
     c98:	4770      	bx	lr
     c9a:	bf00      	nop
     c9c:	0000052d 	.word	0x0000052d

00000ca0 <arch_switch_to_main_thread>:
     ca0:	b500      	push	{lr}
     ca2:	4b0d      	ldr	r3, [pc, #52]	; (cd8 <arch_switch_to_main_thread+0x38>)
     ca4:	4615      	mov	r5, r2
     ca6:	6098      	str	r0, [r3, #8]
     ca8:	6f02      	ldr	r2, [r0, #112]	; 0x70
     caa:	4b0c      	ldr	r3, [pc, #48]	; (cdc <arch_switch_to_main_thread+0x3c>)
     cac:	460e      	mov	r6, r1
     cae:	601a      	str	r2, [r3, #0]
     cb0:	6e03      	ldr	r3, [r0, #96]	; 0x60
     cb2:	f383 880b 	msr	PSPLIM, r3
     cb6:	462c      	mov	r4, r5
     cb8:	f386 8809 	msr	PSP, r6
     cbc:	f04f 0000 	mov.w	r0, #0
     cc0:	4b07      	ldr	r3, [pc, #28]	; (ce0 <arch_switch_to_main_thread+0x40>)
     cc2:	4798      	blx	r3
     cc4:	4620      	mov	r0, r4
     cc6:	f04f 0100 	mov.w	r1, #0
     cca:	f04f 0200 	mov.w	r2, #0
     cce:	f04f 0300 	mov.w	r3, #0
     cd2:	4c04      	ldr	r4, [pc, #16]	; (ce4 <arch_switch_to_main_thread+0x44>)
     cd4:	4720      	bx	r4
     cd6:	bf00      	nop
     cd8:	200003c0 	.word	0x200003c0
     cdc:	20000278 	.word	0x20000278
     ce0:	00004395 	.word	0x00004395
     ce4:	0000052d 	.word	0x0000052d

00000ce8 <z_arm_cpu_idle_init>:
     ce8:	2210      	movs	r2, #16
     cea:	4b01      	ldr	r3, [pc, #4]	; (cf0 <z_arm_cpu_idle_init+0x8>)
     cec:	611a      	str	r2, [r3, #16]
     cee:	4770      	bx	lr
     cf0:	e000ed00 	.word	0xe000ed00

00000cf4 <z_arm_interrupt_init>:
     cf4:	2300      	movs	r3, #0
     cf6:	2120      	movs	r1, #32
     cf8:	4803      	ldr	r0, [pc, #12]	; (d08 <z_arm_interrupt_init+0x14>)
     cfa:	18c2      	adds	r2, r0, r3
     cfc:	3301      	adds	r3, #1
     cfe:	2b45      	cmp	r3, #69	; 0x45
     d00:	f882 1300 	strb.w	r1, [r2, #768]	; 0x300
     d04:	d1f9      	bne.n	cfa <z_arm_interrupt_init+0x6>
     d06:	4770      	bx	lr
     d08:	e000e100 	.word	0xe000e100

00000d0c <_isr_wrapper>:
     d0c:	b508      	push	{r3, lr}
     d0e:	f3ef 8305 	mrs	r3, IPSR
     d12:	4a06      	ldr	r2, [pc, #24]	; (d2c <_isr_wrapper+0x20>)
     d14:	3b10      	subs	r3, #16
     d16:	eb02 01c3 	add.w	r1, r2, r3, lsl #3
     d1a:	f852 0033 	ldr.w	r0, [r2, r3, lsl #3]
     d1e:	6849      	ldr	r1, [r1, #4]
     d20:	4788      	blx	r1
     d22:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
     d26:	f7ff bd53 	b.w	7d0 <z_arm_exc_exit>
     d2a:	bf00      	nop
     d2c:	00004d38 	.word	0x00004d38

00000d30 <z_arm_configure_static_mpu_regions>:
     d30:	b51f      	push	{r0, r1, r2, r3, r4, lr}
     d32:	4c09      	ldr	r4, [pc, #36]	; (d58 <z_arm_configure_static_mpu_regions+0x28>)
     d34:	4a09      	ldr	r2, [pc, #36]	; (d5c <z_arm_configure_static_mpu_regions+0x2c>)
     d36:	4623      	mov	r3, r4
     d38:	2101      	movs	r1, #1
     d3a:	4809      	ldr	r0, [pc, #36]	; (d60 <z_arm_configure_static_mpu_regions+0x30>)
     d3c:	f000 f8fa 	bl	f34 <arm_core_mpu_configure_static_mpu_regions>
     d40:	2300      	movs	r3, #0
     d42:	9303      	str	r3, [sp, #12]
     d44:	4b07      	ldr	r3, [pc, #28]	; (d64 <z_arm_configure_static_mpu_regions+0x34>)
     d46:	2101      	movs	r1, #1
     d48:	1ae4      	subs	r4, r4, r3
     d4a:	a801      	add	r0, sp, #4
     d4c:	9301      	str	r3, [sp, #4]
     d4e:	9402      	str	r4, [sp, #8]
     d50:	f000 f8fa 	bl	f48 <arm_core_mpu_mark_areas_for_dynamic_regions>
     d54:	b004      	add	sp, #16
     d56:	bd10      	pop	{r4, pc}
     d58:	20070000 	.word	0x20070000
     d5c:	20000000 	.word	0x20000000
     d60:	00004f78 	.word	0x00004f78
     d64:	200000b0 	.word	0x200000b0

00000d68 <region_init>:
     d68:	b510      	push	{r4, lr}
     d6a:	7a0c      	ldrb	r4, [r1, #8]
     d6c:	680b      	ldr	r3, [r1, #0]
     d6e:	f004 021f 	and.w	r2, r4, #31
     d72:	f023 031f 	bic.w	r3, r3, #31
     d76:	431a      	orrs	r2, r3
     d78:	68cb      	ldr	r3, [r1, #12]
     d7a:	0964      	lsrs	r4, r4, #5
     d7c:	f023 031f 	bic.w	r3, r3, #31
     d80:	4905      	ldr	r1, [pc, #20]	; (d98 <region_init+0x30>)
     d82:	ea43 0344 	orr.w	r3, r3, r4, lsl #1
     d86:	f043 0301 	orr.w	r3, r3, #1
     d8a:	f8c1 0098 	str.w	r0, [r1, #152]	; 0x98
     d8e:	f8c1 209c 	str.w	r2, [r1, #156]	; 0x9c
     d92:	f8c1 30a0 	str.w	r3, [r1, #160]	; 0xa0
     d96:	bd10      	pop	{r4, pc}
     d98:	e000ed00 	.word	0xe000ed00

00000d9c <region_allocate_and_init>:
     d9c:	b510      	push	{r4, lr}
     d9e:	4b07      	ldr	r3, [pc, #28]	; (dbc <region_allocate_and_init+0x20>)
     da0:	f8d3 3090 	ldr.w	r3, [r3, #144]	; 0x90
     da4:	f3c3 2307 	ubfx	r3, r3, #8, #8
     da8:	3b01      	subs	r3, #1
     daa:	4298      	cmp	r0, r3
     dac:	d802      	bhi.n	db4 <region_allocate_and_init+0x18>
     dae:	f7ff ffdb 	bl	d68 <region_init>
     db2:	bd10      	pop	{r4, pc}
     db4:	f06f 0015 	mvn.w	r0, #21
     db8:	e7fb      	b.n	db2 <region_allocate_and_init+0x16>
     dba:	bf00      	nop
     dbc:	e000ed00 	.word	0xe000ed00

00000dc0 <mpu_configure_regions_and_partition.constprop.0>:
     dc0:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
     dc4:	460f      	mov	r7, r1
     dc6:	4614      	mov	r4, r2
     dc8:	4606      	mov	r6, r0
     dca:	f04f 0800 	mov.w	r8, #0
     dce:	4d4d      	ldr	r5, [pc, #308]	; (f04 <mpu_configure_regions_and_partition.constprop.0+0x144>)
     dd0:	b085      	sub	sp, #20
     dd2:	45b8      	cmp	r8, r7
     dd4:	f280 8092 	bge.w	efc <mpu_configure_regions_and_partition.constprop.0+0x13c>
     dd8:	f8d6 9004 	ldr.w	r9, [r6, #4]
     ddc:	f1b9 0f00 	cmp.w	r9, #0
     de0:	d036      	beq.n	e50 <mpu_configure_regions_and_partition.constprop.0+0x90>
     de2:	f1b9 0f1f 	cmp.w	r9, #31
     de6:	f240 8087 	bls.w	ef8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     dea:	f019 0f1f 	tst.w	r9, #31
     dee:	f040 8083 	bne.w	ef8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     df2:	f8d6 a000 	ldr.w	sl, [r6]
     df6:	f01a 0f1f 	tst.w	sl, #31
     dfa:	d17d      	bne.n	ef8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     dfc:	4650      	mov	r0, sl
     dfe:	f003 fb05 	bl	440c <arm_cmse_mpu_region_get>
     e02:	4683      	mov	fp, r0
     e04:	eb09 000a 	add.w	r0, r9, sl
     e08:	3801      	subs	r0, #1
     e0a:	f003 faff 	bl	440c <arm_cmse_mpu_region_get>
     e0e:	4583      	cmp	fp, r0
     e10:	d172      	bne.n	ef8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     e12:	f11b 0f16 	cmn.w	fp, #22
     e16:	d06f      	beq.n	ef8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     e18:	455c      	cmp	r4, fp
     e1a:	dd6d      	ble.n	ef8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     e1c:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     e20:	f8d5 109c 	ldr.w	r1, [r5, #156]	; 0x9c
     e24:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     e28:	f8d5 30a0 	ldr.w	r3, [r5, #160]	; 0xa0
     e2c:	f021 011f 	bic.w	r1, r1, #31
     e30:	f043 0a1f 	orr.w	sl, r3, #31
     e34:	e9d6 3200 	ldrd	r3, r2, [r6]
     e38:	441a      	add	r2, r3
     e3a:	4299      	cmp	r1, r3
     e3c:	f102 39ff 	add.w	r9, r2, #4294967295	; 0xffffffff
     e40:	d11e      	bne.n	e80 <mpu_configure_regions_and_partition.constprop.0+0xc0>
     e42:	45ca      	cmp	sl, r9
     e44:	d108      	bne.n	e58 <mpu_configure_regions_and_partition.constprop.0+0x98>
     e46:	4631      	mov	r1, r6
     e48:	fa5f f08b 	uxtb.w	r0, fp
     e4c:	f003 fae7 	bl	441e <mpu_configure_region>
     e50:	f108 0801 	add.w	r8, r8, #1
     e54:	360c      	adds	r6, #12
     e56:	e7bc      	b.n	dd2 <mpu_configure_regions_and_partition.constprop.0+0x12>
     e58:	4631      	mov	r1, r6
     e5a:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     e5e:	f8d5 309c 	ldr.w	r3, [r5, #156]	; 0x9c
     e62:	f022 021f 	bic.w	r2, r2, #31
     e66:	f003 031f 	and.w	r3, r3, #31
     e6a:	4313      	orrs	r3, r2
     e6c:	f8c5 309c 	str.w	r3, [r5, #156]	; 0x9c
     e70:	b2e0      	uxtb	r0, r4
     e72:	f003 fad4 	bl	441e <mpu_configure_region>
     e76:	f110 0f16 	cmn.w	r0, #22
     e7a:	d03d      	beq.n	ef8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     e7c:	1c44      	adds	r4, r0, #1
     e7e:	e7e7      	b.n	e50 <mpu_configure_regions_and_partition.constprop.0+0x90>
     e80:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     e84:	f8d5 20a0 	ldr.w	r2, [r5, #160]	; 0xa0
     e88:	3b01      	subs	r3, #1
     e8a:	f023 031f 	bic.w	r3, r3, #31
     e8e:	f002 021f 	and.w	r2, r2, #31
     e92:	4313      	orrs	r3, r2
     e94:	45ca      	cmp	sl, r9
     e96:	4631      	mov	r1, r6
     e98:	b2e0      	uxtb	r0, r4
     e9a:	f8c5 30a0 	str.w	r3, [r5, #160]	; 0xa0
     e9e:	d0e8      	beq.n	e72 <mpu_configure_regions_and_partition.constprop.0+0xb2>
     ea0:	f003 fabd 	bl	441e <mpu_configure_region>
     ea4:	f110 0f16 	cmn.w	r0, #22
     ea8:	d026      	beq.n	ef8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     eaa:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     eae:	f8d5 209c 	ldr.w	r2, [r5, #156]	; 0x9c
     eb2:	f89d 3008 	ldrb.w	r3, [sp, #8]
     eb6:	f10a 3aff 	add.w	sl, sl, #4294967295	; 0xffffffff
     eba:	f362 0304 	bfi	r3, r2, #0, #5
     ebe:	f88d 3008 	strb.w	r3, [sp, #8]
     ec2:	f8d5 30a0 	ldr.w	r3, [r5, #160]	; 0xa0
     ec6:	f89d 2008 	ldrb.w	r2, [sp, #8]
     eca:	085b      	lsrs	r3, r3, #1
     ecc:	f363 1247 	bfi	r2, r3, #5, #3
     ed0:	f88d 2008 	strb.w	r2, [sp, #8]
     ed4:	e9d6 3200 	ldrd	r3, r2, [r6]
     ed8:	4413      	add	r3, r2
     eda:	9300      	str	r3, [sp, #0]
     edc:	f023 031f 	bic.w	r3, r3, #31
     ee0:	4453      	add	r3, sl
     ee2:	eba3 0309 	sub.w	r3, r3, r9
     ee6:	3001      	adds	r0, #1
     ee8:	f023 031f 	bic.w	r3, r3, #31
     eec:	4669      	mov	r1, sp
     eee:	b2c0      	uxtb	r0, r0
     ef0:	9303      	str	r3, [sp, #12]
     ef2:	f7ff ff53 	bl	d9c <region_allocate_and_init>
     ef6:	e7be      	b.n	e76 <mpu_configure_regions_and_partition.constprop.0+0xb6>
     ef8:	f06f 0415 	mvn.w	r4, #21
     efc:	4620      	mov	r0, r4
     efe:	b005      	add	sp, #20
     f00:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
     f04:	e000ed00 	.word	0xe000ed00

00000f08 <arm_core_mpu_enable>:
     f08:	2205      	movs	r2, #5
     f0a:	4b04      	ldr	r3, [pc, #16]	; (f1c <arm_core_mpu_enable+0x14>)
     f0c:	f8c3 2094 	str.w	r2, [r3, #148]	; 0x94
     f10:	f3bf 8f4f 	dsb	sy
     f14:	f3bf 8f6f 	isb	sy
     f18:	4770      	bx	lr
     f1a:	bf00      	nop
     f1c:	e000ed00 	.word	0xe000ed00

00000f20 <arm_core_mpu_disable>:
     f20:	f3bf 8f5f 	dmb	sy
     f24:	2200      	movs	r2, #0
     f26:	4b02      	ldr	r3, [pc, #8]	; (f30 <arm_core_mpu_disable+0x10>)
     f28:	f8c3 2094 	str.w	r2, [r3, #148]	; 0x94
     f2c:	4770      	bx	lr
     f2e:	bf00      	nop
     f30:	e000ed00 	.word	0xe000ed00

00000f34 <arm_core_mpu_configure_static_mpu_regions>:
     f34:	b510      	push	{r4, lr}
     f36:	4c03      	ldr	r4, [pc, #12]	; (f44 <arm_core_mpu_configure_static_mpu_regions+0x10>)
     f38:	7822      	ldrb	r2, [r4, #0]
     f3a:	f7ff ff41 	bl	dc0 <mpu_configure_regions_and_partition.constprop.0>
     f3e:	7020      	strb	r0, [r4, #0]
     f40:	bd10      	pop	{r4, pc}
     f42:	bf00      	nop
     f44:	200003f0 	.word	0x200003f0

00000f48 <arm_core_mpu_mark_areas_for_dynamic_regions>:
     f48:	e92d 4ff7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
     f4c:	4d29      	ldr	r5, [pc, #164]	; (ff4 <arm_core_mpu_mark_areas_for_dynamic_regions+0xac>)
     f4e:	468a      	mov	sl, r1
     f50:	4606      	mov	r6, r0
     f52:	f04f 0800 	mov.w	r8, #0
     f56:	46ab      	mov	fp, r5
     f58:	4f27      	ldr	r7, [pc, #156]	; (ff8 <arm_core_mpu_mark_areas_for_dynamic_regions+0xb0>)
     f5a:	45d0      	cmp	r8, sl
     f5c:	da1b      	bge.n	f96 <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
     f5e:	f8d6 9004 	ldr.w	r9, [r6, #4]
     f62:	f1b9 0f00 	cmp.w	r9, #0
     f66:	d03f      	beq.n	fe8 <arm_core_mpu_mark_areas_for_dynamic_regions+0xa0>
     f68:	6831      	ldr	r1, [r6, #0]
     f6a:	4608      	mov	r0, r1
     f6c:	9101      	str	r1, [sp, #4]
     f6e:	f003 fa4d 	bl	440c <arm_cmse_mpu_region_get>
     f72:	9901      	ldr	r1, [sp, #4]
     f74:	4604      	mov	r4, r0
     f76:	eb09 0001 	add.w	r0, r9, r1
     f7a:	3801      	subs	r0, #1
     f7c:	f003 fa46 	bl	440c <arm_cmse_mpu_region_get>
     f80:	4284      	cmp	r4, r0
     f82:	f04f 0214 	mov.w	r2, #20
     f86:	4b1d      	ldr	r3, [pc, #116]	; (ffc <arm_core_mpu_mark_areas_for_dynamic_regions+0xb4>)
     f88:	d008      	beq.n	f9c <arm_core_mpu_mark_areas_for_dynamic_regions+0x54>
     f8a:	fb02 f308 	mul.w	r3, r2, r8
     f8e:	f06f 0215 	mvn.w	r2, #21
     f92:	f84b 2003 	str.w	r2, [fp, r3]
     f96:	b003      	add	sp, #12
     f98:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
     f9c:	f114 0f16 	cmn.w	r4, #22
     fa0:	602c      	str	r4, [r5, #0]
     fa2:	d0f8      	beq.n	f96 <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
     fa4:	7819      	ldrb	r1, [r3, #0]
     fa6:	42a1      	cmp	r1, r4
     fa8:	ddf5      	ble.n	f96 <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
     faa:	fb02 b008 	mla	r0, r2, r8, fp
     fae:	f8c7 4098 	str.w	r4, [r7, #152]	; 0x98
     fb2:	f8c7 4098 	str.w	r4, [r7, #152]	; 0x98
     fb6:	f8d7 409c 	ldr.w	r4, [r7, #156]	; 0x9c
     fba:	f100 0108 	add.w	r1, r0, #8
     fbe:	7b00      	ldrb	r0, [r0, #12]
     fc0:	f364 0004 	bfi	r0, r4, #0, #5
     fc4:	7108      	strb	r0, [r1, #4]
     fc6:	f8d7 00a0 	ldr.w	r0, [r7, #160]	; 0xa0
     fca:	790c      	ldrb	r4, [r1, #4]
     fcc:	0840      	lsrs	r0, r0, #1
     fce:	f360 1447 	bfi	r4, r0, #5, #3
     fd2:	710c      	strb	r4, [r1, #4]
     fd4:	f8d7 109c 	ldr.w	r1, [r7, #156]	; 0x9c
     fd8:	f021 011f 	bic.w	r1, r1, #31
     fdc:	6069      	str	r1, [r5, #4]
     fde:	f8d7 10a0 	ldr.w	r1, [r7, #160]	; 0xa0
     fe2:	f021 011f 	bic.w	r1, r1, #31
     fe6:	6129      	str	r1, [r5, #16]
     fe8:	f108 0801 	add.w	r8, r8, #1
     fec:	3514      	adds	r5, #20
     fee:	360c      	adds	r6, #12
     ff0:	e7b3      	b.n	f5a <arm_core_mpu_mark_areas_for_dynamic_regions+0x12>
     ff2:	bf00      	nop
     ff4:	2000027c 	.word	0x2000027c
     ff8:	e000ed00 	.word	0xe000ed00
     ffc:	200003f0 	.word	0x200003f0

00001000 <z_arm_mpu_init>:
    1000:	b5f0      	push	{r4, r5, r6, r7, lr}
    1002:	4941      	ldr	r1, [pc, #260]	; (1108 <z_arm_mpu_init+0x108>)
    1004:	4c41      	ldr	r4, [pc, #260]	; (110c <z_arm_mpu_init+0x10c>)
    1006:	f8d1 3090 	ldr.w	r3, [r1, #144]	; 0x90
    100a:	6825      	ldr	r5, [r4, #0]
    100c:	f3c3 2307 	ubfx	r3, r3, #8, #8
    1010:	429d      	cmp	r5, r3
    1012:	b087      	sub	sp, #28
    1014:	d875      	bhi.n	1102 <z_arm_mpu_init+0x102>
    1016:	2000      	movs	r0, #0
    1018:	f7ff ff82 	bl	f20 <arm_core_mpu_disable>
    101c:	4b3c      	ldr	r3, [pc, #240]	; (1110 <z_arm_mpu_init+0x110>)
    101e:	f8c1 30c0 	str.w	r3, [r1, #192]	; 0xc0
    1022:	4285      	cmp	r5, r0
    1024:	d116      	bne.n	1054 <z_arm_mpu_init+0x54>
    1026:	4c3b      	ldr	r4, [pc, #236]	; (1114 <z_arm_mpu_init+0x114>)
    1028:	a801      	add	r0, sp, #4
    102a:	7025      	strb	r5, [r4, #0]
    102c:	f7ff fba6 	bl	77c <mem_attr_get_regions>
    1030:	2500      	movs	r5, #0
    1032:	4606      	mov	r6, r0
    1034:	4f38      	ldr	r7, [pc, #224]	; (1118 <z_arm_mpu_init+0x118>)
    1036:	42ae      	cmp	r6, r5
    1038:	d113      	bne.n	1062 <z_arm_mpu_init+0x62>
    103a:	2000      	movs	r0, #0
    103c:	7823      	ldrb	r3, [r4, #0]
    103e:	4932      	ldr	r1, [pc, #200]	; (1108 <z_arm_mpu_init+0x108>)
    1040:	f8d1 2090 	ldr.w	r2, [r1, #144]	; 0x90
    1044:	f3c2 2207 	ubfx	r2, r2, #8, #8
    1048:	4293      	cmp	r3, r2
    104a:	db54      	blt.n	10f6 <z_arm_mpu_init+0xf6>
    104c:	f7ff ff5c 	bl	f08 <arm_core_mpu_enable>
    1050:	2000      	movs	r0, #0
    1052:	e02f      	b.n	10b4 <z_arm_mpu_init+0xb4>
    1054:	6861      	ldr	r1, [r4, #4]
    1056:	eb01 1100 	add.w	r1, r1, r0, lsl #4
    105a:	f7ff fe85 	bl	d68 <region_init>
    105e:	3001      	adds	r0, #1
    1060:	e7df      	b.n	1022 <z_arm_mpu_init+0x22>
    1062:	9901      	ldr	r1, [sp, #4]
    1064:	0128      	lsls	r0, r5, #4
    1066:	eb01 1305 	add.w	r3, r1, r5, lsl #4
    106a:	68da      	ldr	r2, [r3, #12]
    106c:	403a      	ands	r2, r7
    106e:	f5b2 1f00 	cmp.w	r2, #2097152	; 0x200000
    1072:	d021      	beq.n	10b8 <z_arm_mpu_init+0xb8>
    1074:	f5b2 0f80 	cmp.w	r2, #4194304	; 0x400000
    1078:	d02b      	beq.n	10d2 <z_arm_mpu_init+0xd2>
    107a:	f5b2 1f80 	cmp.w	r2, #1048576	; 0x100000
    107e:	d138      	bne.n	10f2 <z_arm_mpu_init+0xf2>
    1080:	685a      	ldr	r2, [r3, #4]
    1082:	689b      	ldr	r3, [r3, #8]
    1084:	5809      	ldr	r1, [r1, r0]
    1086:	3b01      	subs	r3, #1
    1088:	f022 001f 	bic.w	r0, r2, #31
    108c:	4403      	add	r3, r0
    108e:	2001      	movs	r0, #1
    1090:	4684      	mov	ip, r0
    1092:	f023 031f 	bic.w	r3, r3, #31
    1096:	ea40 104c 	orr.w	r0, r0, ip, lsl #5
    109a:	e9cd 2102 	strd	r2, r1, [sp, #8]
    109e:	f88d 0010 	strb.w	r0, [sp, #16]
    10a2:	a902      	add	r1, sp, #8
    10a4:	7820      	ldrb	r0, [r4, #0]
    10a6:	9305      	str	r3, [sp, #20]
    10a8:	f7ff fe78 	bl	d9c <region_allocate_and_init>
    10ac:	2800      	cmp	r0, #0
    10ae:	da1d      	bge.n	10ec <z_arm_mpu_init+0xec>
    10b0:	f06f 0015 	mvn.w	r0, #21
    10b4:	b007      	add	sp, #28
    10b6:	bdf0      	pop	{r4, r5, r6, r7, pc}
    10b8:	685a      	ldr	r2, [r3, #4]
    10ba:	689b      	ldr	r3, [r3, #8]
    10bc:	5809      	ldr	r1, [r1, r0]
    10be:	3b01      	subs	r3, #1
    10c0:	f022 001f 	bic.w	r0, r2, #31
    10c4:	4403      	add	r3, r0
    10c6:	f04f 0c02 	mov.w	ip, #2
    10ca:	2001      	movs	r0, #1
    10cc:	f023 031f 	bic.w	r3, r3, #31
    10d0:	e7e1      	b.n	1096 <z_arm_mpu_init+0x96>
    10d2:	685a      	ldr	r2, [r3, #4]
    10d4:	689b      	ldr	r3, [r3, #8]
    10d6:	5809      	ldr	r1, [r1, r0]
    10d8:	3b01      	subs	r3, #1
    10da:	f022 001f 	bic.w	r0, r2, #31
    10de:	4403      	add	r3, r0
    10e0:	f04f 0c00 	mov.w	ip, #0
    10e4:	2006      	movs	r0, #6
    10e6:	f023 031f 	bic.w	r3, r3, #31
    10ea:	e7d4      	b.n	1096 <z_arm_mpu_init+0x96>
    10ec:	7823      	ldrb	r3, [r4, #0]
    10ee:	3301      	adds	r3, #1
    10f0:	7023      	strb	r3, [r4, #0]
    10f2:	3501      	adds	r5, #1
    10f4:	e79f      	b.n	1036 <z_arm_mpu_init+0x36>
    10f6:	f8c1 3098 	str.w	r3, [r1, #152]	; 0x98
    10fa:	f8c1 00a0 	str.w	r0, [r1, #160]	; 0xa0
    10fe:	3301      	adds	r3, #1
    1100:	e79e      	b.n	1040 <z_arm_mpu_init+0x40>
    1102:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    1106:	e7d5      	b.n	10b4 <z_arm_mpu_init+0xb4>
    1108:	e000ed00 	.word	0xe000ed00
    110c:	00004f84 	.word	0x00004f84
    1110:	0044ffaa 	.word	0x0044ffaa
    1114:	200003f0 	.word	0x200003f0
    1118:	fff00000 	.word	0xfff00000

0000111c <z_impl_zephyr_fputc>:
    111c:	b508      	push	{r3, lr}
    111e:	4b02      	ldr	r3, [pc, #8]	; (1128 <z_impl_zephyr_fputc+0xc>)
    1120:	681b      	ldr	r3, [r3, #0]
    1122:	4798      	blx	r3
    1124:	2000      	movs	r0, #0
    1126:	bd08      	pop	{r3, pc}
    1128:	20000290 	.word	0x20000290

0000112c <__stdout_hook_install>:
    112c:	4b03      	ldr	r3, [pc, #12]	; (113c <_image_ram_size+0x4>)
    112e:	4a04      	ldr	r2, [pc, #16]	; (1140 <_image_ram_size+0x8>)
    1130:	6018      	str	r0, [r3, #0]
    1132:	7893      	ldrb	r3, [r2, #2]
    1134:	f043 0302 	orr.w	r3, r3, #2
    1138:	7093      	strb	r3, [r2, #2]
    113a:	4770      	bx	lr
    113c:	20000290 	.word	0x20000290
    1140:	20000004 	.word	0x20000004

00001144 <malloc_prepare>:
    1144:	b508      	push	{r3, lr}
    1146:	4906      	ldr	r1, [pc, #24]	; (1160 <malloc_prepare+0x1c>)
    1148:	4806      	ldr	r0, [pc, #24]	; (1164 <malloc_prepare+0x20>)
    114a:	f021 0107 	bic.w	r1, r1, #7
    114e:	f1c1 5200 	rsb	r2, r1, #536870912	; 0x20000000
    1152:	f502 22e0 	add.w	r2, r2, #458752	; 0x70000
    1156:	f002 ffc5 	bl	40e4 <sys_heap_init>
    115a:	2000      	movs	r0, #0
    115c:	bd08      	pop	{r3, pc}
    115e:	bf00      	nop
    1160:	2000113f 	.word	0x2000113f
    1164:	20000294 	.word	0x20000294

00001168 <nrf_gpio_pin_control_select>:
    1168:	f000 021f 	and.w	r2, r0, #31
    116c:	0940      	lsrs	r0, r0, #5
    116e:	d00d      	beq.n	118c <nrf_gpio_pin_control_select+0x24>
    1170:	2801      	cmp	r0, #1
    1172:	d10d      	bne.n	1190 <nrf_gpio_pin_control_select+0x28>
    1174:	4b09      	ldr	r3, [pc, #36]	; (119c <nrf_gpio_pin_control_select+0x34>)
    1176:	eb03 0382 	add.w	r3, r3, r2, lsl #2
    117a:	f8d3 2200 	ldr.w	r2, [r3, #512]	; 0x200
    117e:	f022 42e0 	bic.w	r2, r2, #1879048192	; 0x70000000
    1182:	ea42 7101 	orr.w	r1, r2, r1, lsl #28
    1186:	f8c3 1200 	str.w	r1, [r3, #512]	; 0x200
    118a:	4770      	bx	lr
    118c:	4b04      	ldr	r3, [pc, #16]	; (11a0 <nrf_gpio_pin_control_select+0x38>)
    118e:	e7f2      	b.n	1176 <nrf_gpio_pin_control_select+0xe>
    1190:	2300      	movs	r3, #0
    1192:	3280      	adds	r2, #128	; 0x80
    1194:	f853 3022 	ldr.w	r3, [r3, r2, lsl #2]
    1198:	deff      	udf	#255	; 0xff
    119a:	bf00      	nop
    119c:	50842800 	.word	0x50842800
    11a0:	50842500 	.word	0x50842500

000011a4 <nordicsemi_nrf53_init>:
    11a4:	b538      	push	{r3, r4, r5, lr}
    11a6:	2401      	movs	r4, #1
    11a8:	4b13      	ldr	r3, [pc, #76]	; (11f8 <nordicsemi_nrf53_init+0x54>)
    11aa:	4d14      	ldr	r5, [pc, #80]	; (11fc <nordicsemi_nrf53_init+0x58>)
    11ac:	f8c3 4500 	str.w	r4, [r3, #1280]	; 0x500
    11b0:	2302      	movs	r3, #2
    11b2:	2103      	movs	r1, #3
    11b4:	f8c5 36d0 	str.w	r3, [r5, #1744]	; 0x6d0
    11b8:	2000      	movs	r0, #0
    11ba:	f7ff ffd5 	bl	1168 <nrf_gpio_pin_control_select>
    11be:	4620      	mov	r0, r4
    11c0:	2103      	movs	r1, #3
    11c2:	f7ff ffd1 	bl	1168 <nrf_gpio_pin_control_select>
    11c6:	f8c5 4704 	str.w	r4, [r5, #1796]	; 0x704
    11ca:	4621      	mov	r1, r4
    11cc:	f8c5 4904 	str.w	r4, [r5, #2308]	; 0x904
    11d0:	2021      	movs	r0, #33	; 0x21
    11d2:	f8c5 4b00 	str.w	r4, [r5, #2816]	; 0xb00
    11d6:	f7ff ffc7 	bl	1168 <nrf_gpio_pin_control_select>
    11da:	4621      	mov	r1, r4
    11dc:	2020      	movs	r0, #32
    11de:	f7ff ffc3 	bl	1168 <nrf_gpio_pin_control_select>
    11e2:	4621      	mov	r1, r4
    11e4:	200b      	movs	r0, #11
    11e6:	f7ff ffbf 	bl	1168 <nrf_gpio_pin_control_select>
    11ea:	4621      	mov	r1, r4
    11ec:	200a      	movs	r0, #10
    11ee:	f7ff ffbb 	bl	1168 <nrf_gpio_pin_control_select>
    11f2:	2000      	movs	r0, #0
    11f4:	bd38      	pop	{r3, r4, r5, pc}
    11f6:	bf00      	nop
    11f8:	50001000 	.word	0x50001000
    11fc:	50004000 	.word	0x50004000

00001200 <rtc_pretick_init>:
    1200:	b507      	push	{r0, r1, r2, lr}
    1202:	f10d 0007 	add.w	r0, sp, #7
    1206:	f003 fa87 	bl	4718 <nrfx_gppi_channel_alloc>
    120a:	4b11      	ldr	r3, [pc, #68]	; (1250 <rtc_pretick_init+0x50>)
    120c:	4298      	cmp	r0, r3
    120e:	d11c      	bne.n	124a <rtc_pretick_init+0x4a>
    1210:	f44f 6280 	mov.w	r2, #1024	; 0x400
    1214:	4b0f      	ldr	r3, [pc, #60]	; (1254 <rtc_pretick_init+0x54>)
    1216:	4910      	ldr	r1, [pc, #64]	; (1258 <rtc_pretick_init+0x58>)
    1218:	f8c3 25b8 	str.w	r2, [r3, #1464]	; 0x5b8
    121c:	f44f 6200 	mov.w	r2, #2048	; 0x800
    1220:	f8c3 253c 	str.w	r2, [r3, #1340]	; 0x53c
    1224:	f89d 0007 	ldrb.w	r0, [sp, #7]
    1228:	f003 fa6a 	bl	4700 <nrfx_gppi_task_endpoint_setup>
    122c:	490b      	ldr	r1, [pc, #44]	; (125c <rtc_pretick_init+0x5c>)
    122e:	f89d 0007 	ldrb.w	r0, [sp, #7]
    1232:	f003 fa60 	bl	46f6 <nrfx_gppi_event_endpoint_setup>
    1236:	2001      	movs	r0, #1
    1238:	f89d 3007 	ldrb.w	r3, [sp, #7]
    123c:	4098      	lsls	r0, r3
    123e:	f001 f8d7 	bl	23f0 <nrfx_gppi_channels_enable>
    1242:	2000      	movs	r0, #0
    1244:	b003      	add	sp, #12
    1246:	f85d fb04 	ldr.w	pc, [sp], #4
    124a:	f06f 000b 	mvn.w	r0, #11
    124e:	e7f9      	b.n	1244 <rtc_pretick_init+0x44>
    1250:	0bad0000 	.word	0x0bad0000
    1254:	5002a000 	.word	0x5002a000
    1258:	5002a02c 	.word	0x5002a02c
    125c:	5002a128 	.word	0x5002a128

00001260 <z_arm_on_enter_cpu_idle>:
    1260:	2305      	movs	r3, #5
    1262:	b570      	push	{r4, r5, r6, lr}
    1264:	4d14      	ldr	r5, [pc, #80]	; (12b8 <z_arm_on_enter_cpu_idle+0x58>)
    1266:	4e15      	ldr	r6, [pc, #84]	; (12bc <z_arm_on_enter_cpu_idle+0x5c>)
    1268:	782c      	ldrb	r4, [r5, #0]
    126a:	3401      	adds	r4, #1
    126c:	fbb4 f3f3 	udiv	r3, r4, r3
    1270:	eb03 0383 	add.w	r3, r3, r3, lsl #2
    1274:	1ae4      	subs	r4, r4, r3
    1276:	f003 fa37 	bl	46e8 <sys_clock_cycle_get_32>
    127a:	4a11      	ldr	r2, [pc, #68]	; (12c0 <z_arm_on_enter_cpu_idle+0x60>)
    127c:	7813      	ldrb	r3, [r2, #0]
    127e:	b123      	cbz	r3, 128a <z_arm_on_enter_cpu_idle+0x2a>
    1280:	f856 3024 	ldr.w	r3, [r6, r4, lsl #2]
    1284:	1ac0      	subs	r0, r0, r3
    1286:	2807      	cmp	r0, #7
    1288:	d914      	bls.n	12b4 <z_arm_on_enter_cpu_idle+0x54>
    128a:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    128e:	f8d3 1114 	ldr.w	r1, [r3, #276]	; 0x114
    1292:	b141      	cbz	r1, 12a6 <z_arm_on_enter_cpu_idle+0x46>
    1294:	2100      	movs	r1, #0
    1296:	f8c3 1114 	str.w	r1, [r3, #276]	; 0x114
    129a:	f8d3 3114 	ldr.w	r3, [r3, #276]	; 0x114
    129e:	702c      	strb	r4, [r5, #0]
    12a0:	b90c      	cbnz	r4, 12a6 <z_arm_on_enter_cpu_idle+0x46>
    12a2:	2301      	movs	r3, #1
    12a4:	7013      	strb	r3, [r2, #0]
    12a6:	782c      	ldrb	r4, [r5, #0]
    12a8:	f003 fa1e 	bl	46e8 <sys_clock_cycle_get_32>
    12ac:	f846 0024 	str.w	r0, [r6, r4, lsl #2]
    12b0:	2001      	movs	r0, #1
    12b2:	bd70      	pop	{r4, r5, r6, pc}
    12b4:	2000      	movs	r0, #0
    12b6:	e7fc      	b.n	12b2 <z_arm_on_enter_cpu_idle+0x52>
    12b8:	200003f2 	.word	0x200003f2
    12bc:	200002a0 	.word	0x200002a0
    12c0:	200003f1 	.word	0x200003f1

000012c4 <arch_busy_wait>:
    12c4:	b148      	cbz	r0, 12da <arch_busy_wait+0x16>
    12c6:	4b05      	ldr	r3, [pc, #20]	; (12dc <arch_busy_wait+0x18>)
    12c8:	4a05      	ldr	r2, [pc, #20]	; (12e0 <arch_busy_wait+0x1c>)
    12ca:	681b      	ldr	r3, [r3, #0]
    12cc:	fbb3 f3f2 	udiv	r3, r3, r2
    12d0:	4358      	muls	r0, r3
    12d2:	4b04      	ldr	r3, [pc, #16]	; (12e4 <arch_busy_wait+0x20>)
    12d4:	f043 0301 	orr.w	r3, r3, #1
    12d8:	4718      	bx	r3
    12da:	4770      	bx	lr
    12dc:	20000014 	.word	0x20000014
    12e0:	000f4240 	.word	0x000f4240
    12e4:	00004f60 	.word	0x00004f60

000012e8 <nrf53_cpunet_mgmt_init>:
    12e8:	4901      	ldr	r1, [pc, #4]	; (12f0 <nrf53_cpunet_mgmt_init+0x8>)
    12ea:	4802      	ldr	r0, [pc, #8]	; (12f4 <nrf53_cpunet_mgmt_init+0xc>)
    12ec:	f002 bfb0 	b.w	4250 <onoff_manager_init>
    12f0:	00004fb0 	.word	0x00004fb0
    12f4:	200002b4 	.word	0x200002b4

000012f8 <onoff_start>:
    12f8:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    12fc:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    1300:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    1304:	4606      	mov	r6, r0
    1306:	2a07      	cmp	r2, #7
    1308:	460d      	mov	r5, r1
    130a:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    130e:	d120      	bne.n	1352 <onoff_start+0x5a>
    1310:	3b02      	subs	r3, #2
    1312:	2b03      	cmp	r3, #3
    1314:	d802      	bhi.n	131c <onoff_start+0x24>
    1316:	4a12      	ldr	r2, [pc, #72]	; (1360 <onoff_start+0x68>)
    1318:	5cd3      	ldrb	r3, [r2, r3]
    131a:	b1d3      	cbz	r3, 1352 <onoff_start+0x5a>
    131c:	f04f 2450 	mov.w	r4, #1342197760	; 0x50005000
    1320:	f04f 0801 	mov.w	r8, #1
    1324:	2700      	movs	r7, #0
    1326:	2005      	movs	r0, #5
    1328:	f8c4 8618 	str.w	r8, [r4, #1560]	; 0x618
    132c:	f8c4 7614 	str.w	r7, [r4, #1556]	; 0x614
    1330:	f003 f9df 	bl	46f2 <nrfx_busy_wait>
    1334:	4640      	mov	r0, r8
    1336:	f8c4 8614 	str.w	r8, [r4, #1556]	; 0x614
    133a:	f003 f9da 	bl	46f2 <nrfx_busy_wait>
    133e:	f8c4 7614 	str.w	r7, [r4, #1556]	; 0x614
    1342:	f8c4 7618 	str.w	r7, [r4, #1560]	; 0x618
    1346:	4630      	mov	r0, r6
    1348:	462b      	mov	r3, r5
    134a:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    134e:	2100      	movs	r1, #0
    1350:	4718      	bx	r3
    1352:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    1356:	2200      	movs	r2, #0
    1358:	f8c3 2614 	str.w	r2, [r3, #1556]	; 0x614
    135c:	e7f3      	b.n	1346 <onoff_start+0x4e>
    135e:	bf00      	nop
    1360:	000053ca 	.word	0x000053ca

00001364 <onoff_stop>:
    1364:	4b08      	ldr	r3, [pc, #32]	; (1388 <onoff_stop+0x24>)
    1366:	b570      	push	{r4, r5, r6, lr}
    1368:	1ac3      	subs	r3, r0, r3
    136a:	460d      	mov	r5, r1
    136c:	4907      	ldr	r1, [pc, #28]	; (138c <onoff_stop+0x28>)
    136e:	109b      	asrs	r3, r3, #2
    1370:	4604      	mov	r4, r0
    1372:	4359      	muls	r1, r3
    1374:	2240      	movs	r2, #64	; 0x40
    1376:	4806      	ldr	r0, [pc, #24]	; (1390 <onoff_stop+0x2c>)
    1378:	f003 f880 	bl	447c <stop>
    137c:	462b      	mov	r3, r5
    137e:	4601      	mov	r1, r0
    1380:	4620      	mov	r0, r4
    1382:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    1386:	4718      	bx	r3
    1388:	200002e4 	.word	0x200002e4
    138c:	b6db6db7 	.word	0xb6db6db7
    1390:	00004ce8 	.word	0x00004ce8

00001394 <onoff_start>:
    1394:	2340      	movs	r3, #64	; 0x40
    1396:	b573      	push	{r0, r1, r4, r5, r6, lr}
    1398:	4c0b      	ldr	r4, [pc, #44]	; (13c8 <onoff_start+0x34>)
    139a:	9300      	str	r3, [sp, #0]
    139c:	1b04      	subs	r4, r0, r4
    139e:	460b      	mov	r3, r1
    13a0:	460d      	mov	r5, r1
    13a2:	490a      	ldr	r1, [pc, #40]	; (13cc <onoff_start+0x38>)
    13a4:	10a4      	asrs	r4, r4, #2
    13a6:	4361      	muls	r1, r4
    13a8:	4606      	mov	r6, r0
    13aa:	4a09      	ldr	r2, [pc, #36]	; (13d0 <onoff_start+0x3c>)
    13ac:	4809      	ldr	r0, [pc, #36]	; (13d4 <onoff_start+0x40>)
    13ae:	f003 f891 	bl	44d4 <async_start>
    13b2:	1e01      	subs	r1, r0, #0
    13b4:	da05      	bge.n	13c2 <onoff_start+0x2e>
    13b6:	4630      	mov	r0, r6
    13b8:	462b      	mov	r3, r5
    13ba:	b002      	add	sp, #8
    13bc:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    13c0:	4718      	bx	r3
    13c2:	b002      	add	sp, #8
    13c4:	bd70      	pop	{r4, r5, r6, pc}
    13c6:	bf00      	nop
    13c8:	200002e4 	.word	0x200002e4
    13cc:	b6db6db7 	.word	0xb6db6db7
    13d0:	0000453f 	.word	0x0000453f
    13d4:	00004ce8 	.word	0x00004ce8

000013d8 <generic_hfclk_stop>:
    13d8:	b510      	push	{r4, lr}
    13da:	f3ef 8411 	mrs	r4, BASEPRI
    13de:	2320      	movs	r3, #32
    13e0:	f383 8812 	msr	BASEPRI_MAX, r3
    13e4:	f3bf 8f6f 	isb	sy
    13e8:	4a07      	ldr	r2, [pc, #28]	; (1408 <generic_hfclk_stop+0x30>)
    13ea:	6813      	ldr	r3, [r2, #0]
    13ec:	f023 0102 	bic.w	r1, r3, #2
    13f0:	07db      	lsls	r3, r3, #31
    13f2:	6011      	str	r1, [r2, #0]
    13f4:	d402      	bmi.n	13fc <generic_hfclk_stop+0x24>
    13f6:	2001      	movs	r0, #1
    13f8:	f003 fa41 	bl	487e <nrfx_clock_stop>
    13fc:	f384 8811 	msr	BASEPRI, r4
    1400:	f3bf 8f6f 	isb	sy
    1404:	bd10      	pop	{r4, pc}
    1406:	bf00      	nop
    1408:	20000384 	.word	0x20000384

0000140c <clk_init>:
    140c:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    1410:	2200      	movs	r2, #0
    1412:	2101      	movs	r1, #1
    1414:	4606      	mov	r6, r0
    1416:	2005      	movs	r0, #5
    1418:	f7ff fbec 	bl	bf4 <z_arm_irq_priority_set>
    141c:	4811      	ldr	r0, [pc, #68]	; (1464 <clk_init+0x58>)
    141e:	f000 ffed 	bl	23fc <nrfx_clock_init>
    1422:	4b11      	ldr	r3, [pc, #68]	; (1468 <clk_init+0x5c>)
    1424:	4298      	cmp	r0, r3
    1426:	d119      	bne.n	145c <clk_init+0x50>
    1428:	f000 fff8 	bl	241c <nrfx_clock_enable>
    142c:	2400      	movs	r4, #0
    142e:	f04f 091c 	mov.w	r9, #28
    1432:	270c      	movs	r7, #12
    1434:	f8df 8034 	ldr.w	r8, [pc, #52]	; 146c <clk_init+0x60>
    1438:	6935      	ldr	r5, [r6, #16]
    143a:	4641      	mov	r1, r8
    143c:	fb09 5004 	mla	r0, r9, r4, r5
    1440:	f002 ff06 	bl	4250 <onoff_manager_init>
    1444:	2800      	cmp	r0, #0
    1446:	db07      	blt.n	1458 <clk_init+0x4c>
    1448:	2301      	movs	r3, #1
    144a:	fb07 5504 	mla	r5, r7, r4, r5
    144e:	441c      	add	r4, r3
    1450:	2c04      	cmp	r4, #4
    1452:	67ab      	str	r3, [r5, #120]	; 0x78
    1454:	d1f0      	bne.n	1438 <clk_init+0x2c>
    1456:	2000      	movs	r0, #0
    1458:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
    145c:	f06f 0004 	mvn.w	r0, #4
    1460:	e7fa      	b.n	1458 <clk_init+0x4c>
    1462:	bf00      	nop
    1464:	00001569 	.word	0x00001569
    1468:	0bad0000 	.word	0x0bad0000
    146c:	00004fbc 	.word	0x00004fbc

00001470 <api_blocking_start>:
    1470:	b51f      	push	{r0, r1, r2, r3, r4, lr}
    1472:	2200      	movs	r2, #0
    1474:	2301      	movs	r3, #1
    1476:	e9cd 2302 	strd	r2, r3, [sp, #8]
    147a:	466b      	mov	r3, sp
    147c:	4a08      	ldr	r2, [pc, #32]	; (14a0 <api_blocking_start+0x30>)
    147e:	f8cd d000 	str.w	sp, [sp]
    1482:	f8cd d004 	str.w	sp, [sp, #4]
    1486:	f003 f853 	bl	4530 <api_start>
    148a:	2800      	cmp	r0, #0
    148c:	db05      	blt.n	149a <api_blocking_start+0x2a>
    148e:	f44f 4280 	mov.w	r2, #16384	; 0x4000
    1492:	2300      	movs	r3, #0
    1494:	4668      	mov	r0, sp
    1496:	f001 fe03 	bl	30a0 <z_impl_k_sem_take>
    149a:	b005      	add	sp, #20
    149c:	f85d fb04 	ldr.w	pc, [sp], #4
    14a0:	00004575 	.word	0x00004575

000014a4 <clkstarted_handle.constprop.0>:
    14a4:	220c      	movs	r2, #12
    14a6:	4b10      	ldr	r3, [pc, #64]	; (14e8 <clkstarted_handle.constprop.0+0x44>)
    14a8:	4601      	mov	r1, r0
    14aa:	fb02 3300 	mla	r3, r2, r0, r3
    14ae:	2000      	movs	r0, #0
    14b0:	b430      	push	{r4, r5}
    14b2:	e9d3 521c 	ldrd	r5, r2, [r3, #112]	; 0x70
    14b6:	6718      	str	r0, [r3, #112]	; 0x70
    14b8:	f3ef 8011 	mrs	r0, BASEPRI
    14bc:	2420      	movs	r4, #32
    14be:	f384 8812 	msr	BASEPRI_MAX, r4
    14c2:	f3bf 8f6f 	isb	sy
    14c6:	6f9c      	ldr	r4, [r3, #120]	; 0x78
    14c8:	f004 04c0 	and.w	r4, r4, #192	; 0xc0
    14cc:	f044 0402 	orr.w	r4, r4, #2
    14d0:	679c      	str	r4, [r3, #120]	; 0x78
    14d2:	f380 8811 	msr	BASEPRI, r0
    14d6:	f3bf 8f6f 	isb	sy
    14da:	b11d      	cbz	r5, 14e4 <clkstarted_handle.constprop.0+0x40>
    14dc:	462b      	mov	r3, r5
    14de:	bc30      	pop	{r4, r5}
    14e0:	4802      	ldr	r0, [pc, #8]	; (14ec <clkstarted_handle.constprop.0+0x48>)
    14e2:	4718      	bx	r3
    14e4:	bc30      	pop	{r4, r5}
    14e6:	4770      	bx	lr
    14e8:	200002e4 	.word	0x200002e4
    14ec:	00004ce8 	.word	0x00004ce8

000014f0 <generic_hfclk_start>:
    14f0:	b410      	push	{r4}
    14f2:	f3ef 8211 	mrs	r2, BASEPRI
    14f6:	2320      	movs	r3, #32
    14f8:	f383 8812 	msr	BASEPRI_MAX, r3
    14fc:	f3bf 8f6f 	isb	sy
    1500:	4817      	ldr	r0, [pc, #92]	; (1560 <generic_hfclk_start+0x70>)
    1502:	6801      	ldr	r1, [r0, #0]
    1504:	f041 0402 	orr.w	r4, r1, #2
    1508:	6004      	str	r4, [r0, #0]
    150a:	07c8      	lsls	r0, r1, #31
    150c:	d407      	bmi.n	151e <generic_hfclk_start+0x2e>
    150e:	f382 8811 	msr	BASEPRI, r2
    1512:	f3bf 8f6f 	isb	sy
    1516:	2001      	movs	r0, #1
    1518:	bc10      	pop	{r4}
    151a:	f000 bf97 	b.w	244c <nrfx_clock_start>
    151e:	f04f 2150 	mov.w	r1, #1342197760	; 0x50005000
    1522:	f8d1 040c 	ldr.w	r0, [r1, #1036]	; 0x40c
    1526:	f8d1 140c 	ldr.w	r1, [r1, #1036]	; 0x40c
    152a:	07c9      	lsls	r1, r1, #31
    152c:	d5ef      	bpl.n	150e <generic_hfclk_start+0x1e>
    152e:	f3ef 8011 	mrs	r0, BASEPRI
    1532:	f383 8812 	msr	BASEPRI_MAX, r3
    1536:	f3bf 8f6f 	isb	sy
    153a:	490a      	ldr	r1, [pc, #40]	; (1564 <generic_hfclk_start+0x74>)
    153c:	6f8b      	ldr	r3, [r1, #120]	; 0x78
    153e:	f003 03c0 	and.w	r3, r3, #192	; 0xc0
    1542:	f043 0302 	orr.w	r3, r3, #2
    1546:	678b      	str	r3, [r1, #120]	; 0x78
    1548:	f380 8811 	msr	BASEPRI, r0
    154c:	f3bf 8f6f 	isb	sy
    1550:	f382 8811 	msr	BASEPRI, r2
    1554:	f3bf 8f6f 	isb	sy
    1558:	2000      	movs	r0, #0
    155a:	bc10      	pop	{r4}
    155c:	f7ff bfa2 	b.w	14a4 <clkstarted_handle.constprop.0>
    1560:	20000384 	.word	0x20000384
    1564:	200002e4 	.word	0x200002e4

00001568 <clock_event_handler>:
    1568:	2806      	cmp	r0, #6
    156a:	d812      	bhi.n	1592 <clock_event_handler+0x2a>
    156c:	e8df f000 	tbb	[pc, r0]
    1570:	11110f04 	.word	0x11110f04
    1574:	0d11      	.short	0x0d11
    1576:	0b          	.byte	0x0b
    1577:	00          	.byte	0x00
    1578:	4b06      	ldr	r3, [pc, #24]	; (1594 <clock_event_handler+0x2c>)
    157a:	6f98      	ldr	r0, [r3, #120]	; 0x78
    157c:	f010 0007 	ands.w	r0, r0, #7
    1580:	d107      	bne.n	1592 <clock_event_handler+0x2a>
    1582:	f7ff bf8f 	b.w	14a4 <clkstarted_handle.constprop.0>
    1586:	2002      	movs	r0, #2
    1588:	e7fb      	b.n	1582 <clock_event_handler+0x1a>
    158a:	2003      	movs	r0, #3
    158c:	e7f9      	b.n	1582 <clock_event_handler+0x1a>
    158e:	2001      	movs	r0, #1
    1590:	e7f7      	b.n	1582 <clock_event_handler+0x1a>
    1592:	4770      	bx	lr
    1594:	200002e4 	.word	0x200002e4

00001598 <z_nrf_clock_control_lf_on>:
    1598:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    159c:	2201      	movs	r2, #1
    159e:	4607      	mov	r7, r0
    15a0:	4936      	ldr	r1, [pc, #216]	; (167c <z_nrf_clock_control_lf_on+0xe4>)
    15a2:	e8d1 3fef 	ldaex	r3, [r1]
    15a6:	e8c1 2fe0 	stlex	r0, r2, [r1]
    15aa:	2800      	cmp	r0, #0
    15ac:	d1f9      	bne.n	15a2 <z_nrf_clock_control_lf_on+0xa>
    15ae:	b933      	cbnz	r3, 15be <z_nrf_clock_control_lf_on+0x26>
    15b0:	4933      	ldr	r1, [pc, #204]	; (1680 <z_nrf_clock_control_lf_on+0xe8>)
    15b2:	4834      	ldr	r0, [pc, #208]	; (1684 <z_nrf_clock_control_lf_on+0xec>)
    15b4:	604b      	str	r3, [r1, #4]
    15b6:	60cb      	str	r3, [r1, #12]
    15b8:	608a      	str	r2, [r1, #8]
    15ba:	f002 fe5c 	bl	4276 <onoff_request>
    15be:	1e7b      	subs	r3, r7, #1
    15c0:	2b01      	cmp	r3, #1
    15c2:	d82b      	bhi.n	161c <z_nrf_clock_control_lf_on+0x84>
    15c4:	2f01      	cmp	r7, #1
    15c6:	d107      	bne.n	15d8 <z_nrf_clock_control_lf_on+0x40>
    15c8:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    15cc:	f8d3 341c 	ldr.w	r3, [r3, #1052]	; 0x41c
    15d0:	f003 0303 	and.w	r3, r3, #3
    15d4:	2b02      	cmp	r3, #2
    15d6:	d021      	beq.n	161c <z_nrf_clock_control_lf_on+0x84>
    15d8:	f003 fa16 	bl	4a08 <k_is_in_isr>
    15dc:	4605      	mov	r5, r0
    15de:	b9f8      	cbnz	r0, 1620 <z_nrf_clock_control_lf_on+0x88>
    15e0:	4b29      	ldr	r3, [pc, #164]	; (1688 <z_nrf_clock_control_lf_on+0xf0>)
    15e2:	781b      	ldrb	r3, [r3, #0]
    15e4:	b1e3      	cbz	r3, 1620 <z_nrf_clock_control_lf_on+0x88>
    15e6:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    15ea:	2202      	movs	r2, #2
    15ec:	4606      	mov	r6, r0
    15ee:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    15f2:	f04f 2450 	mov.w	r4, #1342197760	; 0x50005000
    15f6:	f8df 8094 	ldr.w	r8, [pc, #148]	; 168c <z_nrf_clock_control_lf_on+0xf4>
    15fa:	f8d4 2418 	ldr.w	r2, [r4, #1048]	; 0x418
    15fe:	f8d4 3418 	ldr.w	r3, [r4, #1048]	; 0x418
    1602:	03d2      	lsls	r2, r2, #15
    1604:	d515      	bpl.n	1632 <z_nrf_clock_control_lf_on+0x9a>
    1606:	f003 0303 	and.w	r3, r3, #3
    160a:	2b02      	cmp	r3, #2
    160c:	d001      	beq.n	1612 <z_nrf_clock_control_lf_on+0x7a>
    160e:	2f01      	cmp	r7, #1
    1610:	d10f      	bne.n	1632 <z_nrf_clock_control_lf_on+0x9a>
    1612:	b36d      	cbz	r5, 1670 <z_nrf_clock_control_lf_on+0xd8>
    1614:	f386 8811 	msr	BASEPRI, r6
    1618:	f3bf 8f6f 	isb	sy
    161c:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    1620:	f3ef 8611 	mrs	r6, BASEPRI
    1624:	2320      	movs	r3, #32
    1626:	f383 8812 	msr	BASEPRI_MAX, r3
    162a:	f3bf 8f6f 	isb	sy
    162e:	2501      	movs	r5, #1
    1630:	e7df      	b.n	15f2 <z_nrf_clock_control_lf_on+0x5a>
    1632:	b1c5      	cbz	r5, 1666 <z_nrf_clock_control_lf_on+0xce>
    1634:	4630      	mov	r0, r6
    1636:	f002 fecd 	bl	43d4 <arch_cpu_atomic_idle>
    163a:	f8d4 3518 	ldr.w	r3, [r4, #1304]	; 0x518
    163e:	b2db      	uxtb	r3, r3
    1640:	2b01      	cmp	r3, #1
    1642:	d1da      	bne.n	15fa <z_nrf_clock_control_lf_on+0x62>
    1644:	f8d4 2104 	ldr.w	r2, [r4, #260]	; 0x104
    1648:	2a00      	cmp	r2, #0
    164a:	d0d6      	beq.n	15fa <z_nrf_clock_control_lf_on+0x62>
    164c:	2200      	movs	r2, #0
    164e:	f8c4 2104 	str.w	r2, [r4, #260]	; 0x104
    1652:	f8d4 2104 	ldr.w	r2, [r4, #260]	; 0x104
    1656:	2202      	movs	r2, #2
    1658:	f8c4 2518 	str.w	r2, [r4, #1304]	; 0x518
    165c:	2220      	movs	r2, #32
    165e:	f8c8 2180 	str.w	r2, [r8, #384]	; 0x180
    1662:	60a3      	str	r3, [r4, #8]
    1664:	e7c9      	b.n	15fa <z_nrf_clock_control_lf_on+0x62>
    1666:	2100      	movs	r1, #0
    1668:	2021      	movs	r0, #33	; 0x21
    166a:	f002 f807 	bl	367c <z_impl_k_sleep>
    166e:	e7e4      	b.n	163a <z_nrf_clock_control_lf_on+0xa2>
    1670:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    1674:	2202      	movs	r2, #2
    1676:	f8c3 2304 	str.w	r2, [r3, #772]	; 0x304
    167a:	e7cf      	b.n	161c <z_nrf_clock_control_lf_on+0x84>
    167c:	200002e0 	.word	0x200002e0
    1680:	200002d0 	.word	0x200002d0
    1684:	20000300 	.word	0x20000300
    1688:	200003f5 	.word	0x200003f5
    168c:	e000e100 	.word	0xe000e100

00001690 <uart_console_init>:
    1690:	b508      	push	{r3, lr}
    1692:	4807      	ldr	r0, [pc, #28]	; (16b0 <uart_console_init+0x20>)
    1694:	f003 f97a 	bl	498c <z_impl_device_is_ready>
    1698:	b138      	cbz	r0, 16aa <uart_console_init+0x1a>
    169a:	4806      	ldr	r0, [pc, #24]	; (16b4 <uart_console_init+0x24>)
    169c:	f7ff fd46 	bl	112c <__stdout_hook_install>
    16a0:	4804      	ldr	r0, [pc, #16]	; (16b4 <uart_console_init+0x24>)
    16a2:	f7fe ff25 	bl	4f0 <__printk_hook_install>
    16a6:	2000      	movs	r0, #0
    16a8:	bd08      	pop	{r3, pc}
    16aa:	f06f 0012 	mvn.w	r0, #18
    16ae:	e7fb      	b.n	16a8 <uart_console_init+0x18>
    16b0:	00004d24 	.word	0x00004d24
    16b4:	000016b9 	.word	0x000016b9

000016b8 <console_out>:
    16b8:	280a      	cmp	r0, #10
    16ba:	b538      	push	{r3, r4, r5, lr}
    16bc:	4604      	mov	r4, r0
    16be:	4d07      	ldr	r5, [pc, #28]	; (16dc <console_out+0x24>)
    16c0:	d104      	bne.n	16cc <console_out+0x14>
    16c2:	68ab      	ldr	r3, [r5, #8]
    16c4:	210d      	movs	r1, #13
    16c6:	4628      	mov	r0, r5
    16c8:	685b      	ldr	r3, [r3, #4]
    16ca:	4798      	blx	r3
    16cc:	68ab      	ldr	r3, [r5, #8]
    16ce:	4803      	ldr	r0, [pc, #12]	; (16dc <console_out+0x24>)
    16d0:	685b      	ldr	r3, [r3, #4]
    16d2:	b2e1      	uxtb	r1, r4
    16d4:	4798      	blx	r3
    16d6:	4620      	mov	r0, r4
    16d8:	bd38      	pop	{r3, r4, r5, pc}
    16da:	bf00      	nop
    16dc:	00004d24 	.word	0x00004d24

000016e0 <gpio_nrfx_pin_interrupt_configure>:
    16e0:	b5f0      	push	{r4, r5, r6, r7, lr}
    16e2:	6840      	ldr	r0, [r0, #4]
    16e4:	f001 041f 	and.w	r4, r1, #31
    16e8:	7b05      	ldrb	r5, [r0, #12]
    16ea:	b087      	sub	sp, #28
    16ec:	ea44 1445 	orr.w	r4, r4, r5, lsl #5
    16f0:	6905      	ldr	r5, [r0, #16]
    16f2:	2d00      	cmp	r5, #0
    16f4:	d063      	beq.n	17be <gpio_nrfx_pin_interrupt_configure+0xde>
    16f6:	f5b2 1f00 	cmp.w	r2, #2097152	; 0x200000
    16fa:	f100 0510 	add.w	r5, r0, #16
    16fe:	d106      	bne.n	170e <gpio_nrfx_pin_interrupt_configure+0x2e>
    1700:	4621      	mov	r1, r4
    1702:	4628      	mov	r0, r5
    1704:	f003 f93b 	bl	497e <nrfx_gpiote_trigger_disable>
    1708:	2000      	movs	r0, #0
    170a:	b007      	add	sp, #28
    170c:	bdf0      	pop	{r4, r5, r6, r7, pc}
    170e:	2700      	movs	r7, #0
    1710:	f5b2 0f80 	cmp.w	r2, #4194304	; 0x400000
    1714:	ae01      	add	r6, sp, #4
    1716:	9701      	str	r7, [sp, #4]
    1718:	6077      	str	r7, [r6, #4]
    171a:	d139      	bne.n	1790 <gpio_nrfx_pin_interrupt_configure+0xb0>
    171c:	f1b3 7f00 	cmp.w	r3, #33554432	; 0x2000000
    1720:	bf14      	ite	ne
    1722:	2305      	movne	r3, #5
    1724:	2304      	moveq	r3, #4
    1726:	f88d 3004 	strb.w	r3, [sp, #4]
    172a:	2300      	movs	r3, #0
    172c:	e9cd 6304 	strd	r6, r3, [sp, #16]
    1730:	9303      	str	r3, [sp, #12]
    1732:	6883      	ldr	r3, [r0, #8]
    1734:	fa23 f101 	lsr.w	r1, r3, r1
    1738:	f011 0101 	ands.w	r1, r1, #1
    173c:	d11a      	bne.n	1774 <gpio_nrfx_pin_interrupt_configure+0x94>
    173e:	f1b2 7fa0 	cmp.w	r2, #20971520	; 0x1400000
    1742:	d117      	bne.n	1774 <gpio_nrfx_pin_interrupt_configure+0x94>
    1744:	f004 031f 	and.w	r3, r4, #31
    1748:	0962      	lsrs	r2, r4, #5
    174a:	f103 0380 	add.w	r3, r3, #128	; 0x80
    174e:	d02a      	beq.n	17a6 <gpio_nrfx_pin_interrupt_configure+0xc6>
    1750:	2a01      	cmp	r2, #1
    1752:	d13a      	bne.n	17ca <gpio_nrfx_pin_interrupt_configure+0xea>
    1754:	4a1e      	ldr	r2, [pc, #120]	; (17d0 <gpio_nrfx_pin_interrupt_configure+0xf0>)
    1756:	f852 3023 	ldr.w	r3, [r2, r3, lsl #2]
    175a:	07db      	lsls	r3, r3, #31
    175c:	d40a      	bmi.n	1774 <gpio_nrfx_pin_interrupt_configure+0x94>
    175e:	f10d 0603 	add.w	r6, sp, #3
    1762:	4632      	mov	r2, r6
    1764:	4621      	mov	r1, r4
    1766:	4628      	mov	r0, r5
    1768:	f001 f994 	bl	2a94 <nrfx_gpiote_channel_get>
    176c:	4b19      	ldr	r3, [pc, #100]	; (17d4 <gpio_nrfx_pin_interrupt_configure+0xf4>)
    176e:	4298      	cmp	r0, r3
    1770:	d01b      	beq.n	17aa <gpio_nrfx_pin_interrupt_configure+0xca>
    1772:	9602      	str	r6, [sp, #8]
    1774:	4621      	mov	r1, r4
    1776:	4628      	mov	r0, r5
    1778:	aa03      	add	r2, sp, #12
    177a:	f001 f847 	bl	280c <nrfx_gpiote_input_configure>
    177e:	4b16      	ldr	r3, [pc, #88]	; (17d8 <gpio_nrfx_pin_interrupt_configure+0xf8>)
    1780:	4298      	cmp	r0, r3
    1782:	d11f      	bne.n	17c4 <gpio_nrfx_pin_interrupt_configure+0xe4>
    1784:	2201      	movs	r2, #1
    1786:	4621      	mov	r1, r4
    1788:	4628      	mov	r0, r5
    178a:	f001 f9e5 	bl	2b58 <nrfx_gpiote_trigger_enable>
    178e:	e7bb      	b.n	1708 <gpio_nrfx_pin_interrupt_configure+0x28>
    1790:	f1b3 6fc0 	cmp.w	r3, #100663296	; 0x6000000
    1794:	d005      	beq.n	17a2 <gpio_nrfx_pin_interrupt_configure+0xc2>
    1796:	f1b3 7f00 	cmp.w	r3, #33554432	; 0x2000000
    179a:	bf14      	ite	ne
    179c:	2301      	movne	r3, #1
    179e:	2302      	moveq	r3, #2
    17a0:	e7c1      	b.n	1726 <gpio_nrfx_pin_interrupt_configure+0x46>
    17a2:	2303      	movs	r3, #3
    17a4:	e7bf      	b.n	1726 <gpio_nrfx_pin_interrupt_configure+0x46>
    17a6:	4a0d      	ldr	r2, [pc, #52]	; (17dc <gpio_nrfx_pin_interrupt_configure+0xfc>)
    17a8:	e7d5      	b.n	1756 <gpio_nrfx_pin_interrupt_configure+0x76>
    17aa:	4631      	mov	r1, r6
    17ac:	4628      	mov	r0, r5
    17ae:	f001 f9cd 	bl	2b4c <nrfx_gpiote_channel_alloc>
    17b2:	4b09      	ldr	r3, [pc, #36]	; (17d8 <gpio_nrfx_pin_interrupt_configure+0xf8>)
    17b4:	4298      	cmp	r0, r3
    17b6:	d0dc      	beq.n	1772 <gpio_nrfx_pin_interrupt_configure+0x92>
    17b8:	f06f 000b 	mvn.w	r0, #11
    17bc:	e7a5      	b.n	170a <gpio_nrfx_pin_interrupt_configure+0x2a>
    17be:	f06f 0085 	mvn.w	r0, #133	; 0x85
    17c2:	e7a2      	b.n	170a <gpio_nrfx_pin_interrupt_configure+0x2a>
    17c4:	f06f 0015 	mvn.w	r0, #21
    17c8:	e79f      	b.n	170a <gpio_nrfx_pin_interrupt_configure+0x2a>
    17ca:	f851 3023 	ldr.w	r3, [r1, r3, lsl #2]
    17ce:	deff      	udf	#255	; 0xff
    17d0:	50842800 	.word	0x50842800
    17d4:	0bad0004 	.word	0x0bad0004
    17d8:	0bad0000 	.word	0x0bad0000
    17dc:	50842500 	.word	0x50842500

000017e0 <gpio_nrfx_init>:
    17e0:	b538      	push	{r3, r4, r5, lr}
    17e2:	6845      	ldr	r5, [r0, #4]
    17e4:	692b      	ldr	r3, [r5, #16]
    17e6:	b1b3      	cbz	r3, 1816 <gpio_nrfx_init+0x36>
    17e8:	3510      	adds	r5, #16
    17ea:	4628      	mov	r0, r5
    17ec:	f001 f99e 	bl	2b2c <nrfx_gpiote_init_check>
    17f0:	4604      	mov	r4, r0
    17f2:	b980      	cbnz	r0, 1816 <gpio_nrfx_init+0x36>
    17f4:	4601      	mov	r1, r0
    17f6:	4628      	mov	r0, r5
    17f8:	f001 f966 	bl	2ac8 <nrfx_gpiote_init>
    17fc:	4b08      	ldr	r3, [pc, #32]	; (1820 <gpio_nrfx_init+0x40>)
    17fe:	4298      	cmp	r0, r3
    1800:	d10b      	bne.n	181a <gpio_nrfx_init+0x3a>
    1802:	4622      	mov	r2, r4
    1804:	4628      	mov	r0, r5
    1806:	4907      	ldr	r1, [pc, #28]	; (1824 <gpio_nrfx_init+0x44>)
    1808:	f001 f93e 	bl	2a88 <nrfx_gpiote_global_callback_set>
    180c:	4622      	mov	r2, r4
    180e:	2105      	movs	r1, #5
    1810:	200d      	movs	r0, #13
    1812:	f7ff f9ef 	bl	bf4 <z_arm_irq_priority_set>
    1816:	2000      	movs	r0, #0
    1818:	bd38      	pop	{r3, r4, r5, pc}
    181a:	f06f 0004 	mvn.w	r0, #4
    181e:	e7fb      	b.n	1818 <gpio_nrfx_init+0x38>
    1820:	0bad0000 	.word	0x0bad0000
    1824:	00001829 	.word	0x00001829

00001828 <nrfx_gpio_handler>:
    1828:	0942      	lsrs	r2, r0, #5
    182a:	4603      	mov	r3, r0
    182c:	b570      	push	{r4, r5, r6, lr}
    182e:	d002      	beq.n	1836 <nrfx_gpio_handler+0xe>
    1830:	2a01      	cmp	r2, #1
    1832:	d017      	beq.n	1864 <nrfx_gpio_handler+0x3c>
    1834:	bd70      	pop	{r4, r5, r6, pc}
    1836:	4e0d      	ldr	r6, [pc, #52]	; (186c <nrfx_gpio_handler+0x44>)
    1838:	6932      	ldr	r2, [r6, #16]
    183a:	6851      	ldr	r1, [r2, #4]
    183c:	2900      	cmp	r1, #0
    183e:	d0f9      	beq.n	1834 <nrfx_gpio_handler+0xc>
    1840:	2501      	movs	r5, #1
    1842:	f003 031f 	and.w	r3, r3, #31
    1846:	680c      	ldr	r4, [r1, #0]
    1848:	409d      	lsls	r5, r3
    184a:	2900      	cmp	r1, #0
    184c:	d0f2      	beq.n	1834 <nrfx_gpio_handler+0xc>
    184e:	688a      	ldr	r2, [r1, #8]
    1850:	402a      	ands	r2, r5
    1852:	d002      	beq.n	185a <nrfx_gpio_handler+0x32>
    1854:	4630      	mov	r0, r6
    1856:	684b      	ldr	r3, [r1, #4]
    1858:	4798      	blx	r3
    185a:	b12c      	cbz	r4, 1868 <nrfx_gpio_handler+0x40>
    185c:	6823      	ldr	r3, [r4, #0]
    185e:	4621      	mov	r1, r4
    1860:	461c      	mov	r4, r3
    1862:	e7f2      	b.n	184a <nrfx_gpio_handler+0x22>
    1864:	4e02      	ldr	r6, [pc, #8]	; (1870 <nrfx_gpio_handler+0x48>)
    1866:	e7e7      	b.n	1838 <nrfx_gpio_handler+0x10>
    1868:	4623      	mov	r3, r4
    186a:	e7f8      	b.n	185e <nrfx_gpio_handler+0x36>
    186c:	00004d10 	.word	0x00004d10
    1870:	00004cfc 	.word	0x00004cfc

00001874 <gpio_nrfx_pin_configure>:
    1874:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    1878:	f240 3506 	movw	r5, #774	; 0x306
    187c:	6846      	ldr	r6, [r0, #4]
    187e:	06d0      	lsls	r0, r2, #27
    1880:	bf48      	it	mi
    1882:	2003      	movmi	r0, #3
    1884:	7b33      	ldrb	r3, [r6, #12]
    1886:	ea02 0505 	and.w	r5, r2, r5
    188a:	bf58      	it	pl
    188c:	f3c2 1040 	ubfxpl	r0, r2, #5, #1
    1890:	b087      	sub	sp, #28
    1892:	f001 071f 	and.w	r7, r1, #31
    1896:	f5b5 7f83 	cmp.w	r5, #262	; 0x106
    189a:	4614      	mov	r4, r2
    189c:	ea47 1743 	orr.w	r7, r7, r3, lsl #5
    18a0:	f88d 0003 	strb.w	r0, [sp, #3]
    18a4:	d043      	beq.n	192e <gpio_nrfx_pin_configure+0xba>
    18a6:	d80f      	bhi.n	18c8 <gpio_nrfx_pin_configure+0x54>
    18a8:	2d06      	cmp	r5, #6
    18aa:	d018      	beq.n	18de <gpio_nrfx_pin_configure+0x6a>
    18ac:	d807      	bhi.n	18be <gpio_nrfx_pin_configure+0x4a>
    18ae:	b1b5      	cbz	r5, 18de <gpio_nrfx_pin_configure+0x6a>
    18b0:	2d02      	cmp	r5, #2
    18b2:	d03e      	beq.n	1932 <gpio_nrfx_pin_configure+0xbe>
    18b4:	f06f 0015 	mvn.w	r0, #21
    18b8:	b007      	add	sp, #28
    18ba:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    18be:	f5b5 7f80 	cmp.w	r5, #256	; 0x100
    18c2:	d1f7      	bne.n	18b4 <gpio_nrfx_pin_configure+0x40>
    18c4:	2501      	movs	r5, #1
    18c6:	e00a      	b.n	18de <gpio_nrfx_pin_configure+0x6a>
    18c8:	f240 2202 	movw	r2, #514	; 0x202
    18cc:	4295      	cmp	r5, r2
    18ce:	d032      	beq.n	1936 <gpio_nrfx_pin_configure+0xc2>
    18d0:	f5b5 7f40 	cmp.w	r5, #768	; 0x300
    18d4:	d031      	beq.n	193a <gpio_nrfx_pin_configure+0xc6>
    18d6:	f5b5 7f00 	cmp.w	r5, #512	; 0x200
    18da:	d1eb      	bne.n	18b4 <gpio_nrfx_pin_configure+0x40>
    18dc:	2502      	movs	r5, #2
    18de:	0322      	lsls	r2, r4, #12
    18e0:	d52d      	bpl.n	193e <gpio_nrfx_pin_configure+0xca>
    18e2:	2301      	movs	r3, #1
    18e4:	6872      	ldr	r2, [r6, #4]
    18e6:	408b      	lsls	r3, r1
    18e8:	6093      	str	r3, [r2, #8]
    18ea:	6932      	ldr	r2, [r6, #16]
    18ec:	bb82      	cbnz	r2, 1950 <gpio_nrfx_pin_configure+0xdc>
    18ee:	f007 031f 	and.w	r3, r7, #31
    18f2:	097f      	lsrs	r7, r7, #5
    18f4:	d02a      	beq.n	194c <gpio_nrfx_pin_configure+0xd8>
    18f6:	2f01      	cmp	r7, #1
    18f8:	d177      	bne.n	19ea <gpio_nrfx_pin_configure+0x176>
    18fa:	4a3e      	ldr	r2, [pc, #248]	; (19f4 <gpio_nrfx_pin_configure+0x180>)
    18fc:	eb02 0283 	add.w	r2, r2, r3, lsl #2
    1900:	f484 3380 	eor.w	r3, r4, #65536	; 0x10000
    1904:	f8d2 1200 	ldr.w	r1, [r2, #512]	; 0x200
    1908:	f3c3 4300 	ubfx	r3, r3, #16, #1
    190c:	f3c4 4440 	ubfx	r4, r4, #17, #1
    1910:	ea44 0443 	orr.w	r4, r4, r3, lsl #1
    1914:	f421 6170 	bic.w	r1, r1, #3840	; 0xf00
    1918:	ea44 0480 	orr.w	r4, r4, r0, lsl #2
    191c:	f021 010f 	bic.w	r1, r1, #15
    1920:	ea44 2305 	orr.w	r3, r4, r5, lsl #8
    1924:	430b      	orrs	r3, r1
    1926:	f8c2 3200 	str.w	r3, [r2, #512]	; 0x200
    192a:	2000      	movs	r0, #0
    192c:	e7c4      	b.n	18b8 <gpio_nrfx_pin_configure+0x44>
    192e:	2507      	movs	r5, #7
    1930:	e7d5      	b.n	18de <gpio_nrfx_pin_configure+0x6a>
    1932:	2504      	movs	r5, #4
    1934:	e7d3      	b.n	18de <gpio_nrfx_pin_configure+0x6a>
    1936:	2505      	movs	r5, #5
    1938:	e7d1      	b.n	18de <gpio_nrfx_pin_configure+0x6a>
    193a:	2503      	movs	r5, #3
    193c:	e7cf      	b.n	18de <gpio_nrfx_pin_configure+0x6a>
    193e:	0363      	lsls	r3, r4, #13
    1940:	bf41      	itttt	mi
    1942:	2301      	movmi	r3, #1
    1944:	6872      	ldrmi	r2, [r6, #4]
    1946:	408b      	lslmi	r3, r1
    1948:	60d3      	strmi	r3, [r2, #12]
    194a:	e7ce      	b.n	18ea <gpio_nrfx_pin_configure+0x76>
    194c:	4a2a      	ldr	r2, [pc, #168]	; (19f8 <gpio_nrfx_pin_configure+0x184>)
    194e:	e7d5      	b.n	18fc <gpio_nrfx_pin_configure+0x88>
    1950:	3610      	adds	r6, #16
    1952:	4639      	mov	r1, r7
    1954:	4630      	mov	r0, r6
    1956:	f10d 0202 	add.w	r2, sp, #2
    195a:	f001 f89b 	bl	2a94 <nrfx_gpiote_channel_get>
    195e:	f414 3f40 	tst.w	r4, #196608	; 0x30000
    1962:	4680      	mov	r8, r0
    1964:	d10c      	bne.n	1980 <gpio_nrfx_pin_configure+0x10c>
    1966:	4639      	mov	r1, r7
    1968:	4630      	mov	r0, r6
    196a:	f003 f806 	bl	497a <nrfx_gpiote_pin_uninit>
    196e:	4b23      	ldr	r3, [pc, #140]	; (19fc <gpio_nrfx_pin_configure+0x188>)
    1970:	4598      	cmp	r8, r3
    1972:	d1da      	bne.n	192a <gpio_nrfx_pin_configure+0xb6>
    1974:	4630      	mov	r0, r6
    1976:	f89d 1002 	ldrb.w	r1, [sp, #2]
    197a:	f001 f8e1 	bl	2b40 <nrfx_gpiote_channel_free>
    197e:	e7d4      	b.n	192a <gpio_nrfx_pin_configure+0xb6>
    1980:	f04f 0900 	mov.w	r9, #0
    1984:	ab01      	add	r3, sp, #4
    1986:	4639      	mov	r1, r7
    1988:	4630      	mov	r0, r6
    198a:	aa03      	add	r2, sp, #12
    198c:	e9cd 3904 	strd	r3, r9, [sp, #16]
    1990:	e9cd 9901 	strd	r9, r9, [sp, #4]
    1994:	f8cd 900c 	str.w	r9, [sp, #12]
    1998:	f000 ff38 	bl	280c <nrfx_gpiote_input_configure>
    199c:	4b17      	ldr	r3, [pc, #92]	; (19fc <gpio_nrfx_pin_configure+0x188>)
    199e:	4298      	cmp	r0, r3
    19a0:	d188      	bne.n	18b4 <gpio_nrfx_pin_configure+0x40>
    19a2:	f414 3300 	ands.w	r3, r4, #131072	; 0x20000
    19a6:	d015      	beq.n	19d4 <gpio_nrfx_pin_configure+0x160>
    19a8:	f89d 3003 	ldrb.w	r3, [sp, #3]
    19ac:	f484 3480 	eor.w	r4, r4, #65536	; 0x10000
    19b0:	f3c4 4400 	ubfx	r4, r4, #16, #1
    19b4:	f88d 300e 	strb.w	r3, [sp, #14]
    19b8:	4639      	mov	r1, r7
    19ba:	464b      	mov	r3, r9
    19bc:	4630      	mov	r0, r6
    19be:	aa03      	add	r2, sp, #12
    19c0:	f88d 500c 	strb.w	r5, [sp, #12]
    19c4:	f88d 400d 	strb.w	r4, [sp, #13]
    19c8:	f000 ffdc 	bl	2984 <nrfx_gpiote_output_configure>
    19cc:	4b0b      	ldr	r3, [pc, #44]	; (19fc <gpio_nrfx_pin_configure+0x188>)
    19ce:	4298      	cmp	r0, r3
    19d0:	d0cd      	beq.n	196e <gpio_nrfx_pin_configure+0xfa>
    19d2:	e76f      	b.n	18b4 <gpio_nrfx_pin_configure+0x40>
    19d4:	e9cd 3304 	strd	r3, r3, [sp, #16]
    19d8:	4639      	mov	r1, r7
    19da:	f10d 0303 	add.w	r3, sp, #3
    19de:	4630      	mov	r0, r6
    19e0:	aa03      	add	r2, sp, #12
    19e2:	9303      	str	r3, [sp, #12]
    19e4:	f000 ff12 	bl	280c <nrfx_gpiote_input_configure>
    19e8:	e7f0      	b.n	19cc <gpio_nrfx_pin_configure+0x158>
    19ea:	3380      	adds	r3, #128	; 0x80
    19ec:	f852 3023 	ldr.w	r3, [r2, r3, lsl #2]
    19f0:	deff      	udf	#255	; 0xff
    19f2:	bf00      	nop
    19f4:	50842800 	.word	0x50842800
    19f8:	50842500 	.word	0x50842500
    19fc:	0bad0000 	.word	0x0bad0000

00001a00 <nrf_gpio_pin_port_decode>:
    1a00:	6803      	ldr	r3, [r0, #0]
    1a02:	f003 021f 	and.w	r2, r3, #31
    1a06:	095b      	lsrs	r3, r3, #5
    1a08:	6002      	str	r2, [r0, #0]
    1a0a:	d004      	beq.n	1a16 <nrf_gpio_pin_port_decode+0x16>
    1a0c:	2b01      	cmp	r3, #1
    1a0e:	4803      	ldr	r0, [pc, #12]	; (1a1c <nrf_gpio_pin_port_decode+0x1c>)
    1a10:	bf18      	it	ne
    1a12:	2000      	movne	r0, #0
    1a14:	4770      	bx	lr
    1a16:	4802      	ldr	r0, [pc, #8]	; (1a20 <nrf_gpio_pin_port_decode+0x20>)
    1a18:	4770      	bx	lr
    1a1a:	bf00      	nop
    1a1c:	50842800 	.word	0x50842800
    1a20:	50842500 	.word	0x50842500

00001a24 <pinctrl_configure_pins>:
    1a24:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    1a28:	4615      	mov	r5, r2
    1a2a:	4683      	mov	fp, r0
    1a2c:	f240 18ff 	movw	r8, #511	; 0x1ff
    1a30:	f8df 9188 	ldr.w	r9, [pc, #392]	; 1bbc <pinctrl_configure_pins+0x198>
    1a34:	f8df a188 	ldr.w	sl, [pc, #392]	; 1bc0 <pinctrl_configure_pins+0x19c>
    1a38:	b085      	sub	sp, #20
    1a3a:	eb00 0181 	add.w	r1, r0, r1, lsl #2
    1a3e:	4559      	cmp	r1, fp
    1a40:	d103      	bne.n	1a4a <pinctrl_configure_pins+0x26>
    1a42:	2000      	movs	r0, #0
    1a44:	b005      	add	sp, #20
    1a46:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    1a4a:	f8db 3000 	ldr.w	r3, [fp]
    1a4e:	f3c3 22c3 	ubfx	r2, r3, #11, #4
    1a52:	2a08      	cmp	r2, #8
    1a54:	f3c3 0408 	ubfx	r4, r3, #0, #9
    1a58:	f200 80aa 	bhi.w	1bb0 <pinctrl_configure_pins+0x18c>
    1a5c:	0c9b      	lsrs	r3, r3, #18
    1a5e:	4544      	cmp	r4, r8
    1a60:	bf08      	it	eq
    1a62:	f04f 34ff 	moveq.w	r4, #4294967295	; 0xffffffff
    1a66:	f819 7002 	ldrb.w	r7, [r9, r2]
    1a6a:	2b22      	cmp	r3, #34	; 0x22
    1a6c:	f200 80a3 	bhi.w	1bb6 <pinctrl_configure_pins+0x192>
    1a70:	e8df f003 	tbb	[pc, r3]
    1a74:	221f1912 	.word	0x221f1912
    1a78:	a1222b25 	.word	0xa1222b25
    1a7c:	3aa1a1a1 	.word	0x3aa1a1a1
    1a80:	a1a1a167 	.word	0xa1a1a167
    1a84:	a1a1a1a1 	.word	0xa1a1a1a1
    1a88:	7f6aa1a1 	.word	0x7f6aa1a1
    1a8c:	a1a18582 	.word	0xa1a18582
    1a90:	928f88a1 	.word	0x928f88a1
    1a94:	9895      	.short	0x9895
    1a96:	9b          	.byte	0x9b
    1a97:	00          	.byte	0x00
    1a98:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    1a9c:	1c60      	adds	r0, r4, #1
    1a9e:	d15d      	bne.n	1b5c <pinctrl_configure_pins+0x138>
    1aa0:	f10b 0b04 	add.w	fp, fp, #4
    1aa4:	e7cb      	b.n	1a3e <pinctrl_configure_pins+0x1a>
    1aa6:	f8c5 4514 	str.w	r4, [r5, #1300]	; 0x514
    1aaa:	1c62      	adds	r2, r4, #1
    1aac:	d0f8      	beq.n	1aa0 <pinctrl_configure_pins+0x7c>
    1aae:	2600      	movs	r6, #0
    1ab0:	e05d      	b.n	1b6e <pinctrl_configure_pins+0x14a>
    1ab2:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    1ab6:	e7f1      	b.n	1a9c <pinctrl_configure_pins+0x78>
    1ab8:	f8c5 4510 	str.w	r4, [r5, #1296]	; 0x510
    1abc:	e7f5      	b.n	1aaa <pinctrl_configure_pins+0x86>
    1abe:	1c63      	adds	r3, r4, #1
    1ac0:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    1ac4:	d0ec      	beq.n	1aa0 <pinctrl_configure_pins+0x7c>
    1ac6:	2600      	movs	r6, #0
    1ac8:	e004      	b.n	1ad4 <pinctrl_configure_pins+0xb0>
    1aca:	1c66      	adds	r6, r4, #1
    1acc:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    1ad0:	d0e6      	beq.n	1aa0 <pinctrl_configure_pins+0x7c>
    1ad2:	2601      	movs	r6, #1
    1ad4:	a803      	add	r0, sp, #12
    1ad6:	9403      	str	r4, [sp, #12]
    1ad8:	f7ff ff92 	bl	1a00 <nrf_gpio_pin_port_decode>
    1adc:	2201      	movs	r2, #1
    1ade:	9b03      	ldr	r3, [sp, #12]
    1ae0:	fa02 f303 	lsl.w	r3, r2, r3
    1ae4:	60c3      	str	r3, [r0, #12]
    1ae6:	e008      	b.n	1afa <pinctrl_configure_pins+0xd6>
    1ae8:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    1aec:	2f00      	cmp	r7, #0
    1aee:	d1dc      	bne.n	1aaa <pinctrl_configure_pins+0x86>
    1af0:	1c63      	adds	r3, r4, #1
    1af2:	d0d5      	beq.n	1aa0 <pinctrl_configure_pins+0x7c>
    1af4:	2600      	movs	r6, #0
    1af6:	2706      	movs	r7, #6
    1af8:	4632      	mov	r2, r6
    1afa:	f8db 3000 	ldr.w	r3, [fp]
    1afe:	9403      	str	r4, [sp, #12]
    1b00:	f403 4000 	and.w	r0, r3, #32768	; 0x8000
    1b04:	2800      	cmp	r0, #0
    1b06:	bf18      	it	ne
    1b08:	2200      	movne	r2, #0
    1b0a:	a803      	add	r0, sp, #12
    1b0c:	bf18      	it	ne
    1b0e:	2601      	movne	r6, #1
    1b10:	9301      	str	r3, [sp, #4]
    1b12:	9200      	str	r2, [sp, #0]
    1b14:	f7ff ff74 	bl	1a00 <nrf_gpio_pin_port_decode>
    1b18:	9c03      	ldr	r4, [sp, #12]
    1b1a:	9b01      	ldr	r3, [sp, #4]
    1b1c:	eb00 0084 	add.w	r0, r0, r4, lsl #2
    1b20:	f8d0 4200 	ldr.w	r4, [r0, #512]	; 0x200
    1b24:	f3c3 2c41 	ubfx	ip, r3, #9, #2
    1b28:	9a00      	ldr	r2, [sp, #0]
    1b2a:	023b      	lsls	r3, r7, #8
    1b2c:	ea43 038c 	orr.w	r3, r3, ip, lsl #2
    1b30:	4313      	orrs	r3, r2
    1b32:	ea04 040a 	and.w	r4, r4, sl
    1b36:	4323      	orrs	r3, r4
    1b38:	ea43 0346 	orr.w	r3, r3, r6, lsl #1
    1b3c:	f8c0 3200 	str.w	r3, [r0, #512]	; 0x200
    1b40:	e7ae      	b.n	1aa0 <pinctrl_configure_pins+0x7c>
    1b42:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    1b46:	e7d1      	b.n	1aec <pinctrl_configure_pins+0xc8>
    1b48:	f8c5 4560 	str.w	r4, [r5, #1376]	; 0x560
    1b4c:	1c60      	adds	r0, r4, #1
    1b4e:	f8db 3000 	ldr.w	r3, [fp]
    1b52:	d0a5      	beq.n	1aa0 <pinctrl_configure_pins+0x7c>
    1b54:	f3c3 4300 	ubfx	r3, r3, #16, #1
    1b58:	2b00      	cmp	r3, #0
    1b5a:	d0ba      	beq.n	1ad2 <pinctrl_configure_pins+0xae>
    1b5c:	2601      	movs	r6, #1
    1b5e:	a803      	add	r0, sp, #12
    1b60:	9403      	str	r4, [sp, #12]
    1b62:	f7ff ff4d 	bl	1a00 <nrf_gpio_pin_port_decode>
    1b66:	9b03      	ldr	r3, [sp, #12]
    1b68:	fa06 f303 	lsl.w	r3, r6, r3
    1b6c:	6083      	str	r3, [r0, #8]
    1b6e:	4632      	mov	r2, r6
    1b70:	e7c3      	b.n	1afa <pinctrl_configure_pins+0xd6>
    1b72:	f8c5 4564 	str.w	r4, [r5, #1380]	; 0x564
    1b76:	e7e9      	b.n	1b4c <pinctrl_configure_pins+0x128>
    1b78:	f8c5 4568 	str.w	r4, [r5, #1384]	; 0x568
    1b7c:	e7e6      	b.n	1b4c <pinctrl_configure_pins+0x128>
    1b7e:	f8c5 456c 	str.w	r4, [r5, #1388]	; 0x56c
    1b82:	e7e3      	b.n	1b4c <pinctrl_configure_pins+0x128>
    1b84:	f8c5 4524 	str.w	r4, [r5, #1316]	; 0x524
    1b88:	1c62      	adds	r2, r4, #1
    1b8a:	d089      	beq.n	1aa0 <pinctrl_configure_pins+0x7c>
    1b8c:	2601      	movs	r6, #1
    1b8e:	2200      	movs	r2, #0
    1b90:	e7b3      	b.n	1afa <pinctrl_configure_pins+0xd6>
    1b92:	f8c5 4528 	str.w	r4, [r5, #1320]	; 0x528
    1b96:	e781      	b.n	1a9c <pinctrl_configure_pins+0x78>
    1b98:	f8c5 4530 	str.w	r4, [r5, #1328]	; 0x530
    1b9c:	e7f4      	b.n	1b88 <pinctrl_configure_pins+0x164>
    1b9e:	f8c5 4534 	str.w	r4, [r5, #1332]	; 0x534
    1ba2:	e7f1      	b.n	1b88 <pinctrl_configure_pins+0x164>
    1ba4:	f8c5 4538 	str.w	r4, [r5, #1336]	; 0x538
    1ba8:	e7ee      	b.n	1b88 <pinctrl_configure_pins+0x164>
    1baa:	f8c5 453c 	str.w	r4, [r5, #1340]	; 0x53c
    1bae:	e775      	b.n	1a9c <pinctrl_configure_pins+0x78>
    1bb0:	f06f 0015 	mvn.w	r0, #21
    1bb4:	e746      	b.n	1a44 <pinctrl_configure_pins+0x20>
    1bb6:	f06f 0085 	mvn.w	r0, #133	; 0x85
    1bba:	e743      	b.n	1a44 <pinctrl_configure_pins+0x20>
    1bbc:	000053f1 	.word	0x000053f1
    1bc0:	fffcf0f0 	.word	0xfffcf0f0

00001bc4 <uarte_nrfx_poll_out>:
    1bc4:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    1bc8:	4604      	mov	r4, r0
    1bca:	460d      	mov	r5, r1
    1bcc:	6847      	ldr	r7, [r0, #4]
    1bce:	f002 ff1b 	bl	4a08 <k_is_in_isr>
    1bd2:	f04f 0820 	mov.w	r8, #32
    1bd6:	b988      	cbnz	r0, 1bfc <uarte_nrfx_poll_out+0x38>
    1bd8:	4b26      	ldr	r3, [pc, #152]	; (1c74 <uarte_nrfx_poll_out+0xb0>)
    1bda:	781b      	ldrb	r3, [r3, #0]
    1bdc:	b173      	cbz	r3, 1bfc <uarte_nrfx_poll_out+0x38>
    1bde:	2664      	movs	r6, #100	; 0x64
    1be0:	6860      	ldr	r0, [r4, #4]
    1be2:	f002 fd44 	bl	466e <is_tx_ready.isra.0>
    1be6:	b9f0      	cbnz	r0, 1c26 <uarte_nrfx_poll_out+0x62>
    1be8:	2001      	movs	r0, #1
    1bea:	f002 fd82 	bl	46f2 <nrfx_busy_wait>
    1bee:	3e01      	subs	r6, #1
    1bf0:	d1f6      	bne.n	1be0 <uarte_nrfx_poll_out+0x1c>
    1bf2:	2100      	movs	r1, #0
    1bf4:	2021      	movs	r0, #33	; 0x21
    1bf6:	f001 fd41 	bl	367c <z_impl_k_sleep>
    1bfa:	e7f0      	b.n	1bde <uarte_nrfx_poll_out+0x1a>
    1bfc:	f3ef 8611 	mrs	r6, BASEPRI
    1c00:	4631      	mov	r1, r6
    1c02:	f388 8812 	msr	BASEPRI_MAX, r8
    1c06:	f3bf 8f6f 	isb	sy
    1c0a:	6860      	ldr	r0, [r4, #4]
    1c0c:	f002 fd2f 	bl	466e <is_tx_ready.isra.0>
    1c10:	b9a8      	cbnz	r0, 1c3e <uarte_nrfx_poll_out+0x7a>
    1c12:	f386 8811 	msr	BASEPRI, r6
    1c16:	f3bf 8f6f 	isb	sy
    1c1a:	e7ef      	b.n	1bfc <uarte_nrfx_poll_out+0x38>
    1c1c:	f386 8811 	msr	BASEPRI, r6
    1c20:	f3bf 8f6f 	isb	sy
    1c24:	e7e5      	b.n	1bf2 <uarte_nrfx_poll_out+0x2e>
    1c26:	f3ef 8611 	mrs	r6, BASEPRI
    1c2a:	4631      	mov	r1, r6
    1c2c:	f388 8812 	msr	BASEPRI_MAX, r8
    1c30:	f3bf 8f6f 	isb	sy
    1c34:	6860      	ldr	r0, [r4, #4]
    1c36:	f002 fd1a 	bl	466e <is_tx_ready.isra.0>
    1c3a:	2800      	cmp	r0, #0
    1c3c:	d0ee      	beq.n	1c1c <uarte_nrfx_poll_out+0x58>
    1c3e:	69fb      	ldr	r3, [r7, #28]
    1c40:	2000      	movs	r0, #0
    1c42:	701d      	strb	r5, [r3, #0]
    1c44:	6863      	ldr	r3, [r4, #4]
    1c46:	69fa      	ldr	r2, [r7, #28]
    1c48:	681b      	ldr	r3, [r3, #0]
    1c4a:	f8c3 2544 	str.w	r2, [r3, #1348]	; 0x544
    1c4e:	2201      	movs	r2, #1
    1c50:	f8c3 2548 	str.w	r2, [r3, #1352]	; 0x548
    1c54:	f8c3 0120 	str.w	r0, [r3, #288]	; 0x120
    1c58:	f8d3 4120 	ldr.w	r4, [r3, #288]	; 0x120
    1c5c:	f8c3 0158 	str.w	r0, [r3, #344]	; 0x158
    1c60:	f8d3 0158 	ldr.w	r0, [r3, #344]	; 0x158
    1c64:	609a      	str	r2, [r3, #8]
    1c66:	f381 8811 	msr	BASEPRI, r1
    1c6a:	f3bf 8f6f 	isb	sy
    1c6e:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    1c72:	bf00      	nop
    1c74:	200003f5 	.word	0x200003f5

00001c78 <uarte_0_init>:
    1c78:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    1c7a:	4605      	mov	r5, r0
    1c7c:	2200      	movs	r2, #0
    1c7e:	2101      	movs	r1, #1
    1c80:	2008      	movs	r0, #8
    1c82:	f7fe ffb7 	bl	bf4 <z_arm_irq_priority_set>
    1c86:	2008      	movs	r0, #8
    1c88:	f7fe ff98 	bl	bbc <arch_irq_enable>
    1c8c:	686b      	ldr	r3, [r5, #4]
    1c8e:	691a      	ldr	r2, [r3, #16]
    1c90:	6818      	ldr	r0, [r3, #0]
    1c92:	f8c0 2524 	str.w	r2, [r0, #1316]	; 0x524
    1c96:	7d99      	ldrb	r1, [r3, #22]
    1c98:	7d5a      	ldrb	r2, [r3, #21]
    1c9a:	430a      	orrs	r2, r1
    1c9c:	8b19      	ldrh	r1, [r3, #24]
    1c9e:	7d1b      	ldrb	r3, [r3, #20]
    1ca0:	430b      	orrs	r3, r1
    1ca2:	4313      	orrs	r3, r2
    1ca4:	f8c0 356c 	str.w	r3, [r0, #1388]	; 0x56c
    1ca8:	686e      	ldr	r6, [r5, #4]
    1caa:	e9d6 4300 	ldrd	r4, r3, [r6]
    1cae:	f013 0301 	ands.w	r3, r3, #1
    1cb2:	d048      	beq.n	1d46 <uarte_0_init+0xce>
    1cb4:	692f      	ldr	r7, [r5, #16]
    1cb6:	f107 0008 	add.w	r0, r7, #8
    1cba:	f002 fd2d 	bl	4718 <nrfx_gppi_channel_alloc>
    1cbe:	4b30      	ldr	r3, [pc, #192]	; (1d80 <uarte_0_init+0x108>)
    1cc0:	4298      	cmp	r0, r3
    1cc2:	d15a      	bne.n	1d7a <uarte_0_init+0x102>
    1cc4:	7a38      	ldrb	r0, [r7, #8]
    1cc6:	f104 020c 	add.w	r2, r4, #12
    1cca:	f504 7190 	add.w	r1, r4, #288	; 0x120
    1cce:	f002 fd1c 	bl	470a <nrfx_gppi_channel_endpoints_setup>
    1cd2:	7a38      	ldrb	r0, [r7, #8]
    1cd4:	2701      	movs	r7, #1
    1cd6:	fa07 f000 	lsl.w	r0, r7, r0
    1cda:	f000 fb89 	bl	23f0 <nrfx_gppi_channels_enable>
    1cde:	2308      	movs	r3, #8
    1ce0:	f8c4 3500 	str.w	r3, [r4, #1280]	; 0x500
    1ce4:	69f3      	ldr	r3, [r6, #28]
    1ce6:	f8c4 3544 	str.w	r3, [r4, #1348]	; 0x544
    1cea:	2300      	movs	r3, #0
    1cec:	f8c4 3548 	str.w	r3, [r4, #1352]	; 0x548
    1cf0:	60a7      	str	r7, [r4, #8]
    1cf2:	f8d4 3158 	ldr.w	r3, [r4, #344]	; 0x158
    1cf6:	2b00      	cmp	r3, #0
    1cf8:	d0fb      	beq.n	1cf2 <uarte_0_init+0x7a>
    1cfa:	2100      	movs	r1, #0
    1cfc:	f8c4 1500 	str.w	r1, [r4, #1280]	; 0x500
    1d00:	686b      	ldr	r3, [r5, #4]
    1d02:	aa01      	add	r2, sp, #4
    1d04:	68dc      	ldr	r4, [r3, #12]
    1d06:	4620      	mov	r0, r4
    1d08:	f002 fc84 	bl	4614 <pinctrl_lookup_state>
    1d0c:	2800      	cmp	r0, #0
    1d0e:	db05      	blt.n	1d1c <uarte_0_init+0xa4>
    1d10:	9b01      	ldr	r3, [sp, #4]
    1d12:	6822      	ldr	r2, [r4, #0]
    1d14:	7919      	ldrb	r1, [r3, #4]
    1d16:	6818      	ldr	r0, [r3, #0]
    1d18:	f7ff fe84 	bl	1a24 <pinctrl_configure_pins>
    1d1c:	2108      	movs	r1, #8
    1d1e:	686a      	ldr	r2, [r5, #4]
    1d20:	6813      	ldr	r3, [r2, #0]
    1d22:	f8c3 1500 	str.w	r1, [r3, #1280]	; 0x500
    1d26:	7a11      	ldrb	r1, [r2, #8]
    1d28:	b951      	cbnz	r1, 1d40 <uarte_0_init+0xc8>
    1d2a:	6a12      	ldr	r2, [r2, #32]
    1d2c:	f8c3 2534 	str.w	r2, [r3, #1332]	; 0x534
    1d30:	2201      	movs	r2, #1
    1d32:	f8c3 2538 	str.w	r2, [r3, #1336]	; 0x538
    1d36:	f8c3 1110 	str.w	r1, [r3, #272]	; 0x110
    1d3a:	f8d3 1110 	ldr.w	r1, [r3, #272]	; 0x110
    1d3e:	601a      	str	r2, [r3, #0]
    1d40:	2000      	movs	r0, #0
    1d42:	b003      	add	sp, #12
    1d44:	bdf0      	pop	{r4, r5, r6, r7, pc}
    1d46:	2208      	movs	r2, #8
    1d48:	f8c4 2500 	str.w	r2, [r4, #1280]	; 0x500
    1d4c:	69f2      	ldr	r2, [r6, #28]
    1d4e:	f8c4 2544 	str.w	r2, [r4, #1348]	; 0x544
    1d52:	f8c4 3548 	str.w	r3, [r4, #1352]	; 0x548
    1d56:	2301      	movs	r3, #1
    1d58:	60a3      	str	r3, [r4, #8]
    1d5a:	f8d4 3120 	ldr.w	r3, [r4, #288]	; 0x120
    1d5e:	2b00      	cmp	r3, #0
    1d60:	d0fb      	beq.n	1d5a <uarte_0_init+0xe2>
    1d62:	2300      	movs	r3, #0
    1d64:	f8c4 3120 	str.w	r3, [r4, #288]	; 0x120
    1d68:	f8d4 3120 	ldr.w	r3, [r4, #288]	; 0x120
    1d6c:	2301      	movs	r3, #1
    1d6e:	60e3      	str	r3, [r4, #12]
    1d70:	f44f 7380 	mov.w	r3, #256	; 0x100
    1d74:	f8c4 3304 	str.w	r3, [r4, #772]	; 0x304
    1d78:	e7bb      	b.n	1cf2 <uarte_0_init+0x7a>
    1d7a:	f06f 0004 	mvn.w	r0, #4
    1d7e:	e7e0      	b.n	1d42 <uarte_0_init+0xca>
    1d80:	0bad0000 	.word	0x0bad0000

00001d84 <compare_int_lock>:
    1d84:	2301      	movs	r3, #1
    1d86:	4083      	lsls	r3, r0
    1d88:	b570      	push	{r4, r5, r6, lr}
    1d8a:	43dc      	mvns	r4, r3
    1d8c:	4a0b      	ldr	r2, [pc, #44]	; (1dbc <compare_int_lock+0x38>)
    1d8e:	e8d2 1fef 	ldaex	r1, [r2]
    1d92:	ea01 0504 	and.w	r5, r1, r4
    1d96:	e8c2 5fe6 	stlex	r6, r5, [r2]
    1d9a:	2e00      	cmp	r6, #0
    1d9c:	d1f7      	bne.n	1d8e <compare_int_lock+0xa>
    1d9e:	f44f 3280 	mov.w	r2, #65536	; 0x10000
    1da2:	4082      	lsls	r2, r0
    1da4:	4806      	ldr	r0, [pc, #24]	; (1dc0 <compare_int_lock+0x3c>)
    1da6:	f8c0 2308 	str.w	r2, [r0, #776]	; 0x308
    1daa:	f3bf 8f5f 	dmb	sy
    1dae:	f3bf 8f6f 	isb	sy
    1db2:	420b      	tst	r3, r1
    1db4:	bf14      	ite	ne
    1db6:	2001      	movne	r0, #1
    1db8:	2000      	moveq	r0, #0
    1dba:	bd70      	pop	{r4, r5, r6, pc}
    1dbc:	200003b0 	.word	0x200003b0
    1dc0:	50015000 	.word	0x50015000

00001dc4 <sys_clock_timeout_handler>:
    1dc4:	b470      	push	{r4, r5, r6}
    1dc6:	490e      	ldr	r1, [pc, #56]	; (1e00 <sys_clock_timeout_handler+0x3c>)
    1dc8:	f022 467f 	bic.w	r6, r2, #4278190080	; 0xff000000
    1dcc:	e9d1 3400 	ldrd	r3, r4, [r1]
    1dd0:	1ad0      	subs	r0, r2, r3
    1dd2:	18c3      	adds	r3, r0, r3
    1dd4:	f144 0400 	adc.w	r4, r4, #0
    1dd8:	e9c1 3400 	strd	r3, r4, [r1]
    1ddc:	f5a6 1300 	sub.w	r3, r6, #2097152	; 0x200000
    1de0:	f5b3 0f40 	cmp.w	r3, #12582912	; 0xc00000
    1de4:	d209      	bcs.n	1dfa <sys_clock_timeout_handler+0x36>
    1de6:	4b07      	ldr	r3, [pc, #28]	; (1e04 <sys_clock_timeout_handler+0x40>)
    1de8:	681b      	ldr	r3, [r3, #0]
    1dea:	0a1a      	lsrs	r2, r3, #8
    1dec:	061b      	lsls	r3, r3, #24
    1dee:	199c      	adds	r4, r3, r6
    1df0:	4b05      	ldr	r3, [pc, #20]	; (1e08 <sys_clock_timeout_handler+0x44>)
    1df2:	f142 0500 	adc.w	r5, r2, #0
    1df6:	e9c3 4500 	strd	r4, r5, [r3]
    1dfa:	bc70      	pop	{r4, r5, r6}
    1dfc:	f001 bdc2 	b.w	3984 <sys_clock_announce>
    1e00:	200000c8 	.word	0x200000c8
    1e04:	200003b4 	.word	0x200003b4
    1e08:	200000d0 	.word	0x200000d0

00001e0c <compare_int_unlock>:
    1e0c:	b1d9      	cbz	r1, 1e46 <compare_int_unlock+0x3a>
    1e0e:	2301      	movs	r3, #1
    1e10:	4a0d      	ldr	r2, [pc, #52]	; (1e48 <compare_int_unlock+0x3c>)
    1e12:	4083      	lsls	r3, r0
    1e14:	e8d2 cfef 	ldaex	ip, [r2]
    1e18:	ea4c 0c03 	orr.w	ip, ip, r3
    1e1c:	e8c2 cfe1 	stlex	r1, ip, [r2]
    1e20:	2900      	cmp	r1, #0
    1e22:	d1f7      	bne.n	1e14 <compare_int_unlock+0x8>
    1e24:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    1e28:	4a08      	ldr	r2, [pc, #32]	; (1e4c <compare_int_unlock+0x40>)
    1e2a:	4083      	lsls	r3, r0
    1e2c:	f8c2 3304 	str.w	r3, [r2, #772]	; 0x304
    1e30:	4b07      	ldr	r3, [pc, #28]	; (1e50 <compare_int_unlock+0x44>)
    1e32:	e8d3 3faf 	lda	r3, [r3]
    1e36:	40c3      	lsrs	r3, r0
    1e38:	07db      	lsls	r3, r3, #31
    1e3a:	bf42      	ittt	mi
    1e3c:	f44f 1200 	movmi.w	r2, #2097152	; 0x200000
    1e40:	4b04      	ldrmi	r3, [pc, #16]	; (1e54 <compare_int_unlock+0x48>)
    1e42:	f8c3 2100 	strmi.w	r2, [r3, #256]	; 0x100
    1e46:	4770      	bx	lr
    1e48:	200003b0 	.word	0x200003b0
    1e4c:	50015000 	.word	0x50015000
    1e50:	200003ac 	.word	0x200003ac
    1e54:	e000e100 	.word	0xe000e100

00001e58 <z_nrf_rtc_timer_read>:
    1e58:	4b0d      	ldr	r3, [pc, #52]	; (1e90 <z_nrf_rtc_timer_read+0x38>)
    1e5a:	6818      	ldr	r0, [r3, #0]
    1e5c:	0a01      	lsrs	r1, r0, #8
    1e5e:	0600      	lsls	r0, r0, #24
    1e60:	f3bf 8f5f 	dmb	sy
    1e64:	4b0b      	ldr	r3, [pc, #44]	; (1e94 <z_nrf_rtc_timer_read+0x3c>)
    1e66:	f8d3 3504 	ldr.w	r3, [r3, #1284]	; 0x504
    1e6a:	1818      	adds	r0, r3, r0
    1e6c:	f141 0100 	adc.w	r1, r1, #0
    1e70:	f5b3 1f80 	cmp.w	r3, #1048576	; 0x100000
    1e74:	d20a      	bcs.n	1e8c <z_nrf_rtc_timer_read+0x34>
    1e76:	4b08      	ldr	r3, [pc, #32]	; (1e98 <z_nrf_rtc_timer_read+0x40>)
    1e78:	e9d3 2300 	ldrd	r2, r3, [r3]
    1e7c:	4290      	cmp	r0, r2
    1e7e:	eb71 0303 	sbcs.w	r3, r1, r3
    1e82:	d203      	bcs.n	1e8c <z_nrf_rtc_timer_read+0x34>
    1e84:	f110 7080 	adds.w	r0, r0, #16777216	; 0x1000000
    1e88:	f141 0100 	adc.w	r1, r1, #0
    1e8c:	4770      	bx	lr
    1e8e:	bf00      	nop
    1e90:	200003b4 	.word	0x200003b4
    1e94:	50015000 	.word	0x50015000
    1e98:	200000d0 	.word	0x200000d0

00001e9c <compare_set>:
    1e9c:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    1ea0:	b085      	sub	sp, #20
    1ea2:	4616      	mov	r6, r2
    1ea4:	461f      	mov	r7, r3
    1ea6:	4604      	mov	r4, r0
    1ea8:	f89d a040 	ldrb.w	sl, [sp, #64]	; 0x40
    1eac:	f7ff ff6a 	bl	1d84 <compare_int_lock>
    1eb0:	9001      	str	r0, [sp, #4]
    1eb2:	f7ff ffd1 	bl	1e58 <z_nrf_rtc_timer_read>
    1eb6:	42b0      	cmp	r0, r6
    1eb8:	eb71 0307 	sbcs.w	r3, r1, r7
    1ebc:	d252      	bcs.n	1f64 <compare_set+0xc8>
    1ebe:	4b3b      	ldr	r3, [pc, #236]	; (1fac <compare_set+0x110>)
    1ec0:	1a30      	subs	r0, r6, r0
    1ec2:	eb67 0101 	sbc.w	r1, r7, r1
    1ec6:	4298      	cmp	r0, r3
    1ec8:	f171 0100 	sbcs.w	r1, r1, #0
    1ecc:	d24d      	bcs.n	1f6a <compare_set+0xce>
    1ece:	4b38      	ldr	r3, [pc, #224]	; (1fb0 <compare_set+0x114>)
    1ed0:	eb03 1304 	add.w	r3, r3, r4, lsl #4
    1ed4:	e9d3 2302 	ldrd	r2, r3, [r3, #8]
    1ed8:	429f      	cmp	r7, r3
    1eda:	bf08      	it	eq
    1edc:	4296      	cmpeq	r6, r2
    1ede:	d058      	beq.n	1f92 <compare_set+0xf6>
    1ee0:	f44f 3880 	mov.w	r8, #65536	; 0x10000
    1ee4:	4933      	ldr	r1, [pc, #204]	; (1fb4 <compare_set+0x118>)
    1ee6:	fa08 f804 	lsl.w	r8, r8, r4
    1eea:	4620      	mov	r0, r4
    1eec:	f026 4b7f 	bic.w	fp, r6, #4278190080	; 0xff000000
    1ef0:	f8c1 8348 	str.w	r8, [r1, #840]	; 0x348
    1ef4:	f002 fbec 	bl	46d0 <event_clear>
    1ef8:	f04f 0903 	mov.w	r9, #3
    1efc:	4658      	mov	r0, fp
    1efe:	f104 0550 	add.w	r5, r4, #80	; 0x50
    1f02:	00ad      	lsls	r5, r5, #2
    1f04:	b2ad      	uxth	r5, r5
    1f06:	f105 2550 	add.w	r5, r5, #1342197760	; 0x50005000
    1f0a:	f504 73a8 	add.w	r3, r4, #336	; 0x150
    1f0e:	f505 3580 	add.w	r5, r5, #65536	; 0x10000
    1f12:	9302      	str	r3, [sp, #8]
    1f14:	9a02      	ldr	r2, [sp, #8]
    1f16:	f020 437f 	bic.w	r3, r0, #4278190080	; 0xff000000
    1f1a:	f841 3022 	str.w	r3, [r1, r2, lsl #2]
    1f1e:	f8c1 8344 	str.w	r8, [r1, #836]	; 0x344
    1f22:	f8d1 3504 	ldr.w	r3, [r1, #1284]	; 0x504
    1f26:	4a24      	ldr	r2, [pc, #144]	; (1fb8 <compare_set+0x11c>)
    1f28:	1ac0      	subs	r0, r0, r3
    1f2a:	3803      	subs	r0, #3
    1f2c:	f020 407f 	bic.w	r0, r0, #4278190080	; 0xff000000
    1f30:	4290      	cmp	r0, r2
    1f32:	d92e      	bls.n	1f92 <compare_set+0xf6>
    1f34:	6828      	ldr	r0, [r5, #0]
    1f36:	b168      	cbz	r0, 1f54 <compare_set+0xb8>
    1f38:	f8d1 3504 	ldr.w	r3, [r1, #1284]	; 0x504
    1f3c:	eba3 000b 	sub.w	r0, r3, fp
    1f40:	f020 407f 	bic.w	r0, r0, #4278190080	; 0xff000000
    1f44:	f5b0 0f00 	cmp.w	r0, #8388608	; 0x800000
    1f48:	9303      	str	r3, [sp, #12]
    1f4a:	d922      	bls.n	1f92 <compare_set+0xf6>
    1f4c:	4620      	mov	r0, r4
    1f4e:	f002 fbbf 	bl	46d0 <event_clear>
    1f52:	9b03      	ldr	r3, [sp, #12]
    1f54:	f1ba 0f00 	cmp.w	sl, #0
    1f58:	d107      	bne.n	1f6a <compare_set+0xce>
    1f5a:	eb09 0003 	add.w	r0, r9, r3
    1f5e:	f109 0901 	add.w	r9, r9, #1
    1f62:	e7d7      	b.n	1f14 <compare_set+0x78>
    1f64:	f1ba 0f00 	cmp.w	sl, #0
    1f68:	d009      	beq.n	1f7e <compare_set+0xe2>
    1f6a:	f06f 0515 	mvn.w	r5, #21
    1f6e:	4620      	mov	r0, r4
    1f70:	9901      	ldr	r1, [sp, #4]
    1f72:	f7ff ff4b 	bl	1e0c <compare_int_unlock>
    1f76:	4628      	mov	r0, r5
    1f78:	b005      	add	sp, #20
    1f7a:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    1f7e:	2301      	movs	r3, #1
    1f80:	4a0e      	ldr	r2, [pc, #56]	; (1fbc <compare_set+0x120>)
    1f82:	40a3      	lsls	r3, r4
    1f84:	e8d2 0fef 	ldaex	r0, [r2]
    1f88:	4318      	orrs	r0, r3
    1f8a:	e8c2 0fe1 	stlex	r1, r0, [r2]
    1f8e:	2900      	cmp	r1, #0
    1f90:	d1f8      	bne.n	1f84 <compare_set+0xe8>
    1f92:	4907      	ldr	r1, [pc, #28]	; (1fb0 <compare_set+0x114>)
    1f94:	980e      	ldr	r0, [sp, #56]	; 0x38
    1f96:	0123      	lsls	r3, r4, #4
    1f98:	50c8      	str	r0, [r1, r3]
    1f9a:	9b0f      	ldr	r3, [sp, #60]	; 0x3c
    1f9c:	eb01 1204 	add.w	r2, r1, r4, lsl #4
    1fa0:	2500      	movs	r5, #0
    1fa2:	e9c2 6702 	strd	r6, r7, [r2, #8]
    1fa6:	6053      	str	r3, [r2, #4]
    1fa8:	e7e1      	b.n	1f6e <compare_set+0xd2>
    1faa:	bf00      	nop
    1fac:	00800001 	.word	0x00800001
    1fb0:	200000b8 	.word	0x200000b8
    1fb4:	50015000 	.word	0x50015000
    1fb8:	007ffffd 	.word	0x007ffffd
    1fbc:	200003ac 	.word	0x200003ac

00001fc0 <sys_clock_driver_init>:
    1fc0:	b57f      	push	{r0, r1, r2, r3, r4, r5, r6, lr}
    1fc2:	2500      	movs	r5, #0
    1fc4:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    1fc8:	f04f 31ff 	mov.w	r1, #4294967295	; 0xffffffff
    1fcc:	4c19      	ldr	r4, [pc, #100]	; (2034 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x34>)
    1fce:	4b1a      	ldr	r3, [pc, #104]	; (2038 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x38>)
    1fd0:	2602      	movs	r6, #2
    1fd2:	f8c4 3308 	str.w	r3, [r4, #776]	; 0x308
    1fd6:	f8c4 3348 	str.w	r3, [r4, #840]	; 0x348
    1fda:	4b18      	ldr	r3, [pc, #96]	; (203c <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x3c>)
    1fdc:	f8c4 5508 	str.w	r5, [r4, #1288]	; 0x508
    1fe0:	e9c3 0102 	strd	r0, r1, [r3, #8]
    1fe4:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    1fe8:	f44f 1200 	mov.w	r2, #2097152	; 0x200000
    1fec:	f8c4 3304 	str.w	r3, [r4, #772]	; 0x304
    1ff0:	4b13      	ldr	r3, [pc, #76]	; (2040 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x40>)
    1ff2:	2101      	movs	r1, #1
    1ff4:	f8c4 6304 	str.w	r6, [r4, #772]	; 0x304
    1ff8:	2015      	movs	r0, #21
    1ffa:	f8c3 2180 	str.w	r2, [r3, #384]	; 0x180
    1ffe:	462a      	mov	r2, r5
    2000:	f7fe fdf8 	bl	bf4 <z_arm_irq_priority_set>
    2004:	2015      	movs	r0, #21
    2006:	f7fe fdd9 	bl	bbc <arch_irq_enable>
    200a:	2301      	movs	r3, #1
    200c:	4a0d      	ldr	r2, [pc, #52]	; (2044 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x44>)
    200e:	60a3      	str	r3, [r4, #8]
    2010:	6023      	str	r3, [r4, #0]
    2012:	6013      	str	r3, [r2, #0]
    2014:	4b0c      	ldr	r3, [pc, #48]	; (2048 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x48>)
    2016:	4a0d      	ldr	r2, [pc, #52]	; (204c <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x4c>)
    2018:	9300      	str	r3, [sp, #0]
    201a:	4628      	mov	r0, r5
    201c:	2300      	movs	r3, #0
    201e:	e9cd 5501 	strd	r5, r5, [sp, #4]
    2022:	f7ff ff3b 	bl	1e9c <compare_set>
    2026:	4630      	mov	r0, r6
    2028:	f7ff fab6 	bl	1598 <z_nrf_clock_control_lf_on>
    202c:	4628      	mov	r0, r5
    202e:	b004      	add	sp, #16
    2030:	bd70      	pop	{r4, r5, r6, pc}
    2032:	bf00      	nop
    2034:	50015000 	.word	0x50015000
    2038:	000f0003 	.word	0x000f0003
    203c:	200000b8 	.word	0x200000b8
    2040:	e000e100 	.word	0xe000e100
    2044:	200003b0 	.word	0x200003b0
    2048:	00001dc5 	.word	0x00001dc5
    204c:	007fffff 	.word	0x007fffff

00002050 <rtc_nrf_isr>:
    2050:	e92d 43f7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
    2054:	4b2e      	ldr	r3, [pc, #184]	; (2110 <rtc_nrf_isr+0xc0>)
    2056:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    205a:	0790      	lsls	r0, r2, #30
    205c:	d50b      	bpl.n	2076 <rtc_nrf_isr+0x26>
    205e:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    2062:	b142      	cbz	r2, 2076 <rtc_nrf_isr+0x26>
    2064:	2200      	movs	r2, #0
    2066:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    206a:	4a2a      	ldr	r2, [pc, #168]	; (2114 <rtc_nrf_isr+0xc4>)
    206c:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    2070:	6813      	ldr	r3, [r2, #0]
    2072:	3301      	adds	r3, #1
    2074:	6013      	str	r3, [r2, #0]
    2076:	4a26      	ldr	r2, [pc, #152]	; (2110 <rtc_nrf_isr+0xc0>)
    2078:	f8d2 3304 	ldr.w	r3, [r2, #772]	; 0x304
    207c:	03d9      	lsls	r1, r3, #15
    207e:	d526      	bpl.n	20ce <rtc_nrf_isr+0x7e>
    2080:	4b25      	ldr	r3, [pc, #148]	; (2118 <rtc_nrf_isr+0xc8>)
    2082:	e8d3 1fef 	ldaex	r1, [r3]
    2086:	f021 0001 	bic.w	r0, r1, #1
    208a:	e8c3 0fe4 	stlex	r4, r0, [r3]
    208e:	2c00      	cmp	r4, #0
    2090:	d1f7      	bne.n	2082 <rtc_nrf_isr+0x32>
    2092:	07cb      	lsls	r3, r1, #31
    2094:	d402      	bmi.n	209c <rtc_nrf_isr+0x4c>
    2096:	f8d2 3140 	ldr.w	r3, [r2, #320]	; 0x140
    209a:	b1c3      	cbz	r3, 20ce <rtc_nrf_isr+0x7e>
    209c:	2500      	movs	r5, #0
    209e:	4c1c      	ldr	r4, [pc, #112]	; (2110 <rtc_nrf_isr+0xc0>)
    20a0:	f8c4 5140 	str.w	r5, [r4, #320]	; 0x140
    20a4:	f8d4 3140 	ldr.w	r3, [r4, #320]	; 0x140
    20a8:	f7ff fed6 	bl	1e58 <z_nrf_rtc_timer_read>
    20ac:	f3ef 8211 	mrs	r2, BASEPRI
    20b0:	2320      	movs	r3, #32
    20b2:	f383 8812 	msr	BASEPRI_MAX, r3
    20b6:	f3bf 8f6f 	isb	sy
    20ba:	4b18      	ldr	r3, [pc, #96]	; (211c <rtc_nrf_isr+0xcc>)
    20bc:	e9d3 6702 	ldrd	r6, r7, [r3, #8]
    20c0:	42b0      	cmp	r0, r6
    20c2:	41b9      	sbcs	r1, r7
    20c4:	d206      	bcs.n	20d4 <rtc_nrf_isr+0x84>
    20c6:	f382 8811 	msr	BASEPRI, r2
    20ca:	f3bf 8f6f 	isb	sy
    20ce:	b003      	add	sp, #12
    20d0:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    20d4:	f04f 38ff 	mov.w	r8, #4294967295	; 0xffffffff
    20d8:	e9d3 1000 	ldrd	r1, r0, [r3]
    20dc:	f04f 39ff 	mov.w	r9, #4294967295	; 0xffffffff
    20e0:	601d      	str	r5, [r3, #0]
    20e2:	e9c3 8902 	strd	r8, r9, [r3, #8]
    20e6:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    20ea:	f8c4 3348 	str.w	r3, [r4, #840]	; 0x348
    20ee:	f8c4 5140 	str.w	r5, [r4, #320]	; 0x140
    20f2:	f8d4 3140 	ldr.w	r3, [r4, #320]	; 0x140
    20f6:	f382 8811 	msr	BASEPRI, r2
    20fa:	f3bf 8f6f 	isb	sy
    20fe:	2900      	cmp	r1, #0
    2100:	d0e5      	beq.n	20ce <rtc_nrf_isr+0x7e>
    2102:	9000      	str	r0, [sp, #0]
    2104:	4632      	mov	r2, r6
    2106:	463b      	mov	r3, r7
    2108:	4628      	mov	r0, r5
    210a:	4788      	blx	r1
    210c:	e7df      	b.n	20ce <rtc_nrf_isr+0x7e>
    210e:	bf00      	nop
    2110:	50015000 	.word	0x50015000
    2114:	200003b4 	.word	0x200003b4
    2118:	200003ac 	.word	0x200003ac
    211c:	200000b8 	.word	0x200000b8

00002120 <sys_clock_set_timeout>:
    2120:	b530      	push	{r4, r5, lr}
    2122:	1c43      	adds	r3, r0, #1
    2124:	4c12      	ldr	r4, [pc, #72]	; (2170 <sys_clock_set_timeout+0x50>)
    2126:	b085      	sub	sp, #20
    2128:	d005      	beq.n	2136 <sys_clock_set_timeout+0x16>
    212a:	4284      	cmp	r4, r0
    212c:	bfa8      	it	ge
    212e:	4604      	movge	r4, r0
    2130:	2c01      	cmp	r4, #1
    2132:	bfb8      	it	lt
    2134:	2401      	movlt	r4, #1
    2136:	f7ff fe8f 	bl	1e58 <z_nrf_rtc_timer_read>
    213a:	4b0e      	ldr	r3, [pc, #56]	; (2174 <sys_clock_set_timeout+0x54>)
    213c:	4d0c      	ldr	r5, [pc, #48]	; (2170 <sys_clock_set_timeout+0x50>)
    213e:	e9d3 1300 	ldrd	r1, r3, [r3]
    2142:	1a40      	subs	r0, r0, r1
    2144:	f5b0 0f00 	cmp.w	r0, #8388608	; 0x800000
    2148:	d20f      	bcs.n	216a <sys_clock_set_timeout+0x4a>
    214a:	1822      	adds	r2, r4, r0
    214c:	42aa      	cmp	r2, r5
    214e:	bf28      	it	cs
    2150:	462a      	movcs	r2, r5
    2152:	2000      	movs	r0, #0
    2154:	1852      	adds	r2, r2, r1
    2156:	4908      	ldr	r1, [pc, #32]	; (2178 <sys_clock_set_timeout+0x58>)
    2158:	e9cd 0001 	strd	r0, r0, [sp, #4]
    215c:	9100      	str	r1, [sp, #0]
    215e:	f143 0300 	adc.w	r3, r3, #0
    2162:	f7ff fe9b 	bl	1e9c <compare_set>
    2166:	b005      	add	sp, #20
    2168:	bd30      	pop	{r4, r5, pc}
    216a:	462a      	mov	r2, r5
    216c:	e7f1      	b.n	2152 <sys_clock_set_timeout+0x32>
    216e:	bf00      	nop
    2170:	007fffff 	.word	0x007fffff
    2174:	200000c8 	.word	0x200000c8
    2178:	00001dc5 	.word	0x00001dc5

0000217c <sys_clock_elapsed>:
    217c:	b508      	push	{r3, lr}
    217e:	f7ff fe6b 	bl	1e58 <z_nrf_rtc_timer_read>
    2182:	4b02      	ldr	r3, [pc, #8]	; (218c <sys_clock_elapsed+0x10>)
    2184:	681b      	ldr	r3, [r3, #0]
    2186:	1ac0      	subs	r0, r0, r3
    2188:	bd08      	pop	{r3, pc}
    218a:	bf00      	nop
    218c:	200000c8 	.word	0x200000c8

00002190 <nrf53_errata_42>:
    2190:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    2194:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    2198:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    219c:	2a07      	cmp	r2, #7
    219e:	d105      	bne.n	21ac <nrf53_errata_42+0x1c>
    21a0:	3b02      	subs	r3, #2
    21a2:	2b03      	cmp	r3, #3
    21a4:	d802      	bhi.n	21ac <nrf53_errata_42+0x1c>
    21a6:	4a02      	ldr	r2, [pc, #8]	; (21b0 <nrf53_errata_42+0x20>)
    21a8:	5cd0      	ldrb	r0, [r2, r3]
    21aa:	4770      	bx	lr
    21ac:	2000      	movs	r0, #0
    21ae:	4770      	bx	lr
    21b0:	0000540c 	.word	0x0000540c

000021b4 <SystemInit>:
    21b4:	b508      	push	{r3, lr}
    21b6:	f7ff ffeb 	bl	2190 <nrf53_errata_42>
    21ba:	b158      	cbz	r0, 21d4 <SystemInit+0x20>
    21bc:	4b64      	ldr	r3, [pc, #400]	; (2350 <SystemInit+0x19c>)
    21be:	f8d3 2a20 	ldr.w	r2, [r3, #2592]	; 0xa20
    21c2:	b93a      	cbnz	r2, 21d4 <SystemInit+0x20>
    21c4:	210d      	movs	r1, #13
    21c6:	f8c3 1a20 	str.w	r1, [r3, #2592]	; 0xa20
    21ca:	2101      	movs	r1, #1
    21cc:	f8c3 191c 	str.w	r1, [r3, #2332]	; 0x91c
    21d0:	f8c3 291c 	str.w	r2, [r3, #2332]	; 0x91c
    21d4:	2200      	movs	r2, #0
    21d6:	00d3      	lsls	r3, r2, #3
    21d8:	f503 037f 	add.w	r3, r3, #16711680	; 0xff0000
    21dc:	f8d3 1300 	ldr.w	r1, [r3, #768]	; 0x300
    21e0:	3101      	adds	r1, #1
    21e2:	d007      	beq.n	21f4 <SystemInit+0x40>
    21e4:	f8d3 1300 	ldr.w	r1, [r3, #768]	; 0x300
    21e8:	3201      	adds	r2, #1
    21ea:	f8d3 3304 	ldr.w	r3, [r3, #772]	; 0x304
    21ee:	2a20      	cmp	r2, #32
    21f0:	600b      	str	r3, [r1, #0]
    21f2:	d1f0      	bne.n	21d6 <SystemInit+0x22>
    21f4:	f7ff ffcc 	bl	2190 <nrf53_errata_42>
    21f8:	2800      	cmp	r0, #0
    21fa:	f040 80a0 	bne.w	233e <SystemInit+0x18a>
    21fe:	f7ff ffc7 	bl	2190 <nrf53_errata_42>
    2202:	b140      	cbz	r0, 2216 <SystemInit+0x62>
    2204:	4b53      	ldr	r3, [pc, #332]	; (2354 <SystemInit+0x1a0>)
    2206:	4a54      	ldr	r2, [pc, #336]	; (2358 <SystemInit+0x1a4>)
    2208:	f8c3 2530 	str.w	r2, [r3, #1328]	; 0x530
    220c:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2210:	2201      	movs	r2, #1
    2212:	f8c3 2558 	str.w	r2, [r3, #1368]	; 0x558
    2216:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    221a:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    221e:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    2222:	2a07      	cmp	r2, #7
    2224:	d109      	bne.n	223a <SystemInit+0x86>
    2226:	3b02      	subs	r3, #2
    2228:	2b03      	cmp	r3, #3
    222a:	d806      	bhi.n	223a <SystemInit+0x86>
    222c:	4a4b      	ldr	r2, [pc, #300]	; (235c <SystemInit+0x1a8>)
    222e:	5cd3      	ldrb	r3, [r2, r3]
    2230:	b11b      	cbz	r3, 223a <SystemInit+0x86>
    2232:	2200      	movs	r2, #0
    2234:	4b4a      	ldr	r3, [pc, #296]	; (2360 <SystemInit+0x1ac>)
    2236:	f8c3 254c 	str.w	r2, [r3, #1356]	; 0x54c
    223a:	f7ff ffa9 	bl	2190 <nrf53_errata_42>
    223e:	b150      	cbz	r0, 2256 <SystemInit+0xa2>
    2240:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2244:	f8d3 2400 	ldr.w	r2, [r3, #1024]	; 0x400
    2248:	07d1      	lsls	r1, r2, #31
    224a:	bf42      	ittt	mi
    224c:	2200      	movmi	r2, #0
    224e:	f8c3 2114 	strmi.w	r2, [r3, #276]	; 0x114
    2252:	f8c3 2118 	strmi.w	r2, [r3, #280]	; 0x118
    2256:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    225a:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    225e:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    2262:	2a07      	cmp	r2, #7
    2264:	d109      	bne.n	227a <SystemInit+0xc6>
    2266:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    226a:	f8d3 2400 	ldr.w	r2, [r3, #1024]	; 0x400
    226e:	07d2      	lsls	r2, r2, #31
    2270:	bf44      	itt	mi
    2272:	f06f 0201 	mvnmi.w	r2, #1
    2276:	f8c3 2400 	strmi.w	r2, [r3, #1024]	; 0x400
    227a:	f7ff ff89 	bl	2190 <nrf53_errata_42>
    227e:	b118      	cbz	r0, 2288 <SystemInit+0xd4>
    2280:	2265      	movs	r2, #101	; 0x65
    2282:	4b33      	ldr	r3, [pc, #204]	; (2350 <SystemInit+0x19c>)
    2284:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    2288:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    228c:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    2290:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    2294:	2a07      	cmp	r2, #7
    2296:	d116      	bne.n	22c6 <SystemInit+0x112>
    2298:	4b31      	ldr	r3, [pc, #196]	; (2360 <SystemInit+0x1ac>)
    229a:	f8d3 3420 	ldr.w	r3, [r3, #1056]	; 0x420
    229e:	2b00      	cmp	r3, #0
    22a0:	da11      	bge.n	22c6 <SystemInit+0x112>
    22a2:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    22a6:	2203      	movs	r2, #3
    22a8:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    22ac:	2201      	movs	r2, #1
    22ae:	609a      	str	r2, [r3, #8]
    22b0:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    22b4:	2a00      	cmp	r2, #0
    22b6:	d0fb      	beq.n	22b0 <SystemInit+0xfc>
    22b8:	2200      	movs	r2, #0
    22ba:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    22be:	2201      	movs	r2, #1
    22c0:	60da      	str	r2, [r3, #12]
    22c2:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    22c6:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    22ca:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    22ce:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    22d2:	2a07      	cmp	r2, #7
    22d4:	d123      	bne.n	231e <SystemInit+0x16a>
    22d6:	3b02      	subs	r3, #2
    22d8:	2b03      	cmp	r3, #3
    22da:	d802      	bhi.n	22e2 <SystemInit+0x12e>
    22dc:	4a21      	ldr	r2, [pc, #132]	; (2364 <SystemInit+0x1b0>)
    22de:	5cd3      	ldrb	r3, [r2, r3]
    22e0:	b1eb      	cbz	r3, 231e <SystemInit+0x16a>
    22e2:	227e      	movs	r2, #126	; 0x7e
    22e4:	4b1a      	ldr	r3, [pc, #104]	; (2350 <SystemInit+0x19c>)
    22e6:	491b      	ldr	r1, [pc, #108]	; (2354 <SystemInit+0x1a0>)
    22e8:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    22ec:	f8c3 293c 	str.w	r2, [r3, #2364]	; 0x93c
    22f0:	237f      	movs	r3, #127	; 0x7f
    22f2:	4a1d      	ldr	r2, [pc, #116]	; (2368 <SystemInit+0x1b4>)
    22f4:	f8c2 3118 	str.w	r3, [r2, #280]	; 0x118
    22f8:	2300      	movs	r3, #0
    22fa:	f8c1 3e04 	str.w	r3, [r1, #3588]	; 0xe04
    22fe:	f8c1 3e08 	str.w	r3, [r1, #3592]	; 0xe08
    2302:	f501 2148 	add.w	r1, r1, #819200	; 0xc8000
    2306:	f8c1 3110 	str.w	r3, [r1, #272]	; 0x110
    230a:	f8c2 3124 	str.w	r3, [r2, #292]	; 0x124
    230e:	f8c2 312c 	str.w	r3, [r2, #300]	; 0x12c
    2312:	f502 12ff 	add.w	r2, r2, #2088960	; 0x1fe000
    2316:	f502 5280 	add.w	r2, r2, #4096	; 0x1000
    231a:	f8c2 32a0 	str.w	r3, [r2, #672]	; 0x2a0
    231e:	4a13      	ldr	r2, [pc, #76]	; (236c <SystemInit+0x1b8>)
    2320:	f8d2 308c 	ldr.w	r3, [r2, #140]	; 0x8c
    2324:	f443 6340 	orr.w	r3, r3, #3072	; 0xc00
    2328:	f8c2 308c 	str.w	r3, [r2, #140]	; 0x8c
    232c:	4a10      	ldr	r2, [pc, #64]	; (2370 <SystemInit+0x1bc>)
    232e:	4b11      	ldr	r3, [pc, #68]	; (2374 <SystemInit+0x1c0>)
    2330:	6811      	ldr	r1, [r2, #0]
    2332:	f8c3 1544 	str.w	r1, [r3, #1348]	; 0x544
    2336:	69d2      	ldr	r2, [r2, #28]
    2338:	f8c3 254c 	str.w	r2, [r3, #1356]	; 0x54c
    233c:	bd08      	pop	{r3, pc}
    233e:	2229      	movs	r2, #41	; 0x29
    2340:	4b03      	ldr	r3, [pc, #12]	; (2350 <SystemInit+0x19c>)
    2342:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    2346:	2203      	movs	r2, #3
    2348:	f8c3 273c 	str.w	r2, [r3, #1852]	; 0x73c
    234c:	e757      	b.n	21fe <SystemInit+0x4a>
    234e:	bf00      	nop
    2350:	50004000 	.word	0x50004000
    2354:	50039000 	.word	0x50039000
    2358:	beef0044 	.word	0xbeef0044
    235c:	00005408 	.word	0x00005408
    2360:	50032000 	.word	0x50032000
    2364:	00005404 	.word	0x00005404
    2368:	50002000 	.word	0x50002000
    236c:	e000ed00 	.word	0xe000ed00
    2370:	00ff8000 	.word	0x00ff8000
    2374:	50006000 	.word	0x50006000

00002378 <nrfx_flag32_alloc>:
    2378:	b530      	push	{r4, r5, lr}
    237a:	6804      	ldr	r4, [r0, #0]
    237c:	b1ac      	cbz	r4, 23aa <nrfx_flag32_alloc+0x32>
    237e:	fab4 f384 	clz	r3, r4
    2382:	2201      	movs	r2, #1
    2384:	f1c3 031f 	rsb	r3, r3, #31
    2388:	b2db      	uxtb	r3, r3
    238a:	409a      	lsls	r2, r3
    238c:	ea24 0202 	bic.w	r2, r4, r2
    2390:	e8d0 5fef 	ldaex	r5, [r0]
    2394:	42a5      	cmp	r5, r4
    2396:	d104      	bne.n	23a2 <nrfx_flag32_alloc+0x2a>
    2398:	e8c0 2fec 	stlex	ip, r2, [r0]
    239c:	f1bc 0f00 	cmp.w	ip, #0
    23a0:	d1f6      	bne.n	2390 <nrfx_flag32_alloc+0x18>
    23a2:	d1ea      	bne.n	237a <nrfx_flag32_alloc+0x2>
    23a4:	4802      	ldr	r0, [pc, #8]	; (23b0 <nrfx_flag32_alloc+0x38>)
    23a6:	700b      	strb	r3, [r1, #0]
    23a8:	bd30      	pop	{r4, r5, pc}
    23aa:	4802      	ldr	r0, [pc, #8]	; (23b4 <nrfx_flag32_alloc+0x3c>)
    23ac:	e7fc      	b.n	23a8 <nrfx_flag32_alloc+0x30>
    23ae:	bf00      	nop
    23b0:	0bad0000 	.word	0x0bad0000
    23b4:	0bad0002 	.word	0x0bad0002

000023b8 <nrfx_flag32_free>:
    23b8:	b510      	push	{r4, lr}
    23ba:	6803      	ldr	r3, [r0, #0]
    23bc:	40cb      	lsrs	r3, r1
    23be:	07db      	lsls	r3, r3, #31
    23c0:	d410      	bmi.n	23e4 <nrfx_flag32_free+0x2c>
    23c2:	2301      	movs	r3, #1
    23c4:	408b      	lsls	r3, r1
    23c6:	6802      	ldr	r2, [r0, #0]
    23c8:	ea43 0102 	orr.w	r1, r3, r2
    23cc:	e8d0 4fef 	ldaex	r4, [r0]
    23d0:	4294      	cmp	r4, r2
    23d2:	d104      	bne.n	23de <nrfx_flag32_free+0x26>
    23d4:	e8c0 1fec 	stlex	ip, r1, [r0]
    23d8:	f1bc 0f00 	cmp.w	ip, #0
    23dc:	d1f6      	bne.n	23cc <nrfx_flag32_free+0x14>
    23de:	d1f2      	bne.n	23c6 <nrfx_flag32_free+0xe>
    23e0:	4801      	ldr	r0, [pc, #4]	; (23e8 <nrfx_flag32_free+0x30>)
    23e2:	bd10      	pop	{r4, pc}
    23e4:	4801      	ldr	r0, [pc, #4]	; (23ec <nrfx_flag32_free+0x34>)
    23e6:	e7fc      	b.n	23e2 <nrfx_flag32_free+0x2a>
    23e8:	0bad0000 	.word	0x0bad0000
    23ec:	0bad0004 	.word	0x0bad0004

000023f0 <nrfx_gppi_channels_enable>:
    23f0:	4b01      	ldr	r3, [pc, #4]	; (23f8 <nrfx_gppi_channels_enable+0x8>)
    23f2:	f8c3 0504 	str.w	r0, [r3, #1284]	; 0x504
    23f6:	4770      	bx	lr
    23f8:	50017000 	.word	0x50017000

000023fc <nrfx_clock_init>:
    23fc:	4b04      	ldr	r3, [pc, #16]	; (2410 <nrfx_clock_init+0x14>)
    23fe:	791a      	ldrb	r2, [r3, #4]
    2400:	b922      	cbnz	r2, 240c <nrfx_clock_init+0x10>
    2402:	2201      	movs	r2, #1
    2404:	6018      	str	r0, [r3, #0]
    2406:	711a      	strb	r2, [r3, #4]
    2408:	4802      	ldr	r0, [pc, #8]	; (2414 <nrfx_clock_init+0x18>)
    240a:	4770      	bx	lr
    240c:	4802      	ldr	r0, [pc, #8]	; (2418 <nrfx_clock_init+0x1c>)
    240e:	4770      	bx	lr
    2410:	200003b8 	.word	0x200003b8
    2414:	0bad0000 	.word	0x0bad0000
    2418:	0bad000c 	.word	0x0bad000c

0000241c <nrfx_clock_enable>:
    241c:	b508      	push	{r3, lr}
    241e:	4b0a      	ldr	r3, [pc, #40]	; (2448 <nrfx_clock_enable+0x2c>)
    2420:	681b      	ldr	r3, [r3, #0]
    2422:	b133      	cbz	r3, 2432 <nrfx_clock_enable+0x16>
    2424:	2005      	movs	r0, #5
    2426:	f7fe fbd7 	bl	bd8 <arch_irq_is_enabled>
    242a:	b910      	cbnz	r0, 2432 <nrfx_clock_enable+0x16>
    242c:	2005      	movs	r0, #5
    242e:	f7fe fbc5 	bl	bbc <arch_irq_enable>
    2432:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2436:	2201      	movs	r2, #1
    2438:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    243c:	f8c3 2514 	str.w	r2, [r3, #1300]	; 0x514
    2440:	f8c3 2580 	str.w	r2, [r3, #1408]	; 0x580
    2444:	bd08      	pop	{r3, pc}
    2446:	bf00      	nop
    2448:	200003b8 	.word	0x200003b8

0000244c <nrfx_clock_start>:
    244c:	b510      	push	{r4, lr}
    244e:	2803      	cmp	r0, #3
    2450:	d845      	bhi.n	24de <nrfx_clock_start+0x92>
    2452:	e8df f000 	tbb	[pc, r0]
    2456:	0218      	.short	0x0218
    2458:	4f55      	.short	0x4f55
    245a:	2200      	movs	r2, #0
    245c:	f44f 7380 	mov.w	r3, #256	; 0x100
    2460:	2101      	movs	r1, #1
    2462:	2000      	movs	r0, #0
    2464:	f103 2350 	add.w	r3, r3, #1342197760	; 0x50005000
    2468:	6018      	str	r0, [r3, #0]
    246a:	681c      	ldr	r4, [r3, #0]
    246c:	2401      	movs	r4, #1
    246e:	f102 2250 	add.w	r2, r2, #1342197760	; 0x50005000
    2472:	6014      	str	r4, [r2, #0]
    2474:	4a28      	ldr	r2, [pc, #160]	; (2518 <nrfx_clock_start+0xcc>)
    2476:	6812      	ldr	r2, [r2, #0]
    2478:	2a00      	cmp	r2, #0
    247a:	d047      	beq.n	250c <nrfx_clock_start+0xc0>
    247c:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2480:	f8c3 1304 	str.w	r1, [r3, #772]	; 0x304
    2484:	e02b      	b.n	24de <nrfx_clock_start+0x92>
    2486:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    248a:	f8d3 1418 	ldr.w	r1, [r3, #1048]	; 0x418
    248e:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    2492:	03c9      	lsls	r1, r1, #15
    2494:	d512      	bpl.n	24bc <nrfx_clock_start+0x70>
    2496:	f002 0303 	and.w	r3, r2, #3
    249a:	2b02      	cmp	r3, #2
    249c:	d005      	beq.n	24aa <nrfx_clock_start+0x5e>
    249e:	2b01      	cmp	r3, #1
    24a0:	d002      	beq.n	24a8 <nrfx_clock_start+0x5c>
    24a2:	2000      	movs	r0, #0
    24a4:	f002 f93a 	bl	471c <clock_stop>
    24a8:	2301      	movs	r3, #1
    24aa:	f04f 2250 	mov.w	r2, #1342197760	; 0x50005000
    24ae:	2102      	movs	r1, #2
    24b0:	f8c2 3518 	str.w	r3, [r2, #1304]	; 0x518
    24b4:	2208      	movs	r2, #8
    24b6:	f44f 7382 	mov.w	r3, #260	; 0x104
    24ba:	e7d2      	b.n	2462 <nrfx_clock_start+0x16>
    24bc:	f8d3 2414 	ldr.w	r2, [r3, #1044]	; 0x414
    24c0:	07d2      	lsls	r2, r2, #31
    24c2:	d5f1      	bpl.n	24a8 <nrfx_clock_start+0x5c>
    24c4:	f8d3 241c 	ldr.w	r2, [r3, #1052]	; 0x41c
    24c8:	f002 0203 	and.w	r2, r2, #3
    24cc:	3a01      	subs	r2, #1
    24ce:	2a01      	cmp	r2, #1
    24d0:	d8e7      	bhi.n	24a2 <nrfx_clock_start+0x56>
    24d2:	4a11      	ldr	r2, [pc, #68]	; (2518 <nrfx_clock_start+0xcc>)
    24d4:	6812      	ldr	r2, [r2, #0]
    24d6:	b11a      	cbz	r2, 24e0 <nrfx_clock_start+0x94>
    24d8:	2202      	movs	r2, #2
    24da:	f8c3 2304 	str.w	r2, [r3, #772]	; 0x304
    24de:	bd10      	pop	{r4, pc}
    24e0:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    24e4:	2a00      	cmp	r2, #0
    24e6:	d0fb      	beq.n	24e0 <nrfx_clock_start+0x94>
    24e8:	2200      	movs	r2, #0
    24ea:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    24ee:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    24f2:	e7f4      	b.n	24de <nrfx_clock_start+0x92>
    24f4:	2218      	movs	r2, #24
    24f6:	f44f 7390 	mov.w	r3, #288	; 0x120
    24fa:	f44f 7180 	mov.w	r1, #256	; 0x100
    24fe:	e7b0      	b.n	2462 <nrfx_clock_start+0x16>
    2500:	2220      	movs	r2, #32
    2502:	f44f 7392 	mov.w	r3, #292	; 0x124
    2506:	f44f 7100 	mov.w	r1, #512	; 0x200
    250a:	e7aa      	b.n	2462 <nrfx_clock_start+0x16>
    250c:	681a      	ldr	r2, [r3, #0]
    250e:	2a00      	cmp	r2, #0
    2510:	d0fc      	beq.n	250c <nrfx_clock_start+0xc0>
    2512:	6018      	str	r0, [r3, #0]
    2514:	681b      	ldr	r3, [r3, #0]
    2516:	e7e2      	b.n	24de <nrfx_clock_start+0x92>
    2518:	200003b8 	.word	0x200003b8

0000251c <nrfx_power_clock_irq_handler>:
    251c:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2520:	b510      	push	{r4, lr}
    2522:	f8d3 2100 	ldr.w	r2, [r3, #256]	; 0x100
    2526:	b152      	cbz	r2, 253e <nrfx_power_clock_irq_handler+0x22>
    2528:	2000      	movs	r0, #0
    252a:	f8c3 0100 	str.w	r0, [r3, #256]	; 0x100
    252e:	f8d3 2100 	ldr.w	r2, [r3, #256]	; 0x100
    2532:	2201      	movs	r2, #1
    2534:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    2538:	4b23      	ldr	r3, [pc, #140]	; (25c8 <nrfx_power_clock_irq_handler+0xac>)
    253a:	681b      	ldr	r3, [r3, #0]
    253c:	4798      	blx	r3
    253e:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2542:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    2546:	b182      	cbz	r2, 256a <nrfx_power_clock_irq_handler+0x4e>
    2548:	2200      	movs	r2, #0
    254a:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    254e:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    2552:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    2556:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    255a:	2102      	movs	r1, #2
    255c:	f002 0203 	and.w	r2, r2, #3
    2560:	2a01      	cmp	r2, #1
    2562:	d128      	bne.n	25b6 <nrfx_power_clock_irq_handler+0x9a>
    2564:	f8c3 1518 	str.w	r1, [r3, #1304]	; 0x518
    2568:	609a      	str	r2, [r3, #8]
    256a:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    256e:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    2572:	b162      	cbz	r2, 258e <nrfx_power_clock_irq_handler+0x72>
    2574:	2200      	movs	r2, #0
    2576:	f8c3 2120 	str.w	r2, [r3, #288]	; 0x120
    257a:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    257e:	f44f 7280 	mov.w	r2, #256	; 0x100
    2582:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    2586:	4b10      	ldr	r3, [pc, #64]	; (25c8 <nrfx_power_clock_irq_handler+0xac>)
    2588:	2005      	movs	r0, #5
    258a:	681b      	ldr	r3, [r3, #0]
    258c:	4798      	blx	r3
    258e:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2592:	f8d3 2124 	ldr.w	r2, [r3, #292]	; 0x124
    2596:	b1aa      	cbz	r2, 25c4 <nrfx_power_clock_irq_handler+0xa8>
    2598:	2200      	movs	r2, #0
    259a:	f8c3 2124 	str.w	r2, [r3, #292]	; 0x124
    259e:	f8d3 2124 	ldr.w	r2, [r3, #292]	; 0x124
    25a2:	f44f 7200 	mov.w	r2, #512	; 0x200
    25a6:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    25aa:	4b07      	ldr	r3, [pc, #28]	; (25c8 <nrfx_power_clock_irq_handler+0xac>)
    25ac:	2006      	movs	r0, #6
    25ae:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    25b2:	681b      	ldr	r3, [r3, #0]
    25b4:	4718      	bx	r3
    25b6:	f8c3 1308 	str.w	r1, [r3, #776]	; 0x308
    25ba:	4b03      	ldr	r3, [pc, #12]	; (25c8 <nrfx_power_clock_irq_handler+0xac>)
    25bc:	2001      	movs	r0, #1
    25be:	681b      	ldr	r3, [r3, #0]
    25c0:	4798      	blx	r3
    25c2:	e7d2      	b.n	256a <nrfx_power_clock_irq_handler+0x4e>
    25c4:	bd10      	pop	{r4, pc}
    25c6:	bf00      	nop
    25c8:	200003b8 	.word	0x200003b8

000025cc <nrfx_dppi_channel_alloc>:
    25cc:	4601      	mov	r1, r0
    25ce:	4801      	ldr	r0, [pc, #4]	; (25d4 <nrfx_dppi_channel_alloc+0x8>)
    25d0:	f7ff bed2 	b.w	2378 <nrfx_flag32_alloc>
    25d4:	20000018 	.word	0x20000018

000025d8 <nrf_gpio_pin_port_decode>:
    25d8:	6803      	ldr	r3, [r0, #0]
    25da:	f003 021f 	and.w	r2, r3, #31
    25de:	095b      	lsrs	r3, r3, #5
    25e0:	6002      	str	r2, [r0, #0]
    25e2:	d004      	beq.n	25ee <nrf_gpio_pin_port_decode+0x16>
    25e4:	2b01      	cmp	r3, #1
    25e6:	4803      	ldr	r0, [pc, #12]	; (25f4 <nrf_gpio_pin_port_decode+0x1c>)
    25e8:	bf18      	it	ne
    25ea:	2000      	movne	r0, #0
    25ec:	4770      	bx	lr
    25ee:	4802      	ldr	r0, [pc, #8]	; (25f8 <nrf_gpio_pin_port_decode+0x20>)
    25f0:	4770      	bx	lr
    25f2:	bf00      	nop
    25f4:	50842800 	.word	0x50842800
    25f8:	50842500 	.word	0x50842500

000025fc <get_pin_idx>:
    25fc:	4a03      	ldr	r2, [pc, #12]	; (260c <get_pin_idx+0x10>)
    25fe:	0943      	lsrs	r3, r0, #5
    2600:	5cd3      	ldrb	r3, [r2, r3]
    2602:	f000 001f 	and.w	r0, r0, #31
    2606:	4418      	add	r0, r3
    2608:	b2c0      	uxtb	r0, r0
    260a:	4770      	bx	lr
    260c:	00005410 	.word	0x00005410

00002610 <call_handler.constprop.0>:
    2610:	b570      	push	{r4, r5, r6, lr}
    2612:	4605      	mov	r5, r0
    2614:	f7ff fff2 	bl	25fc <get_pin_idx>
    2618:	4c0c      	ldr	r4, [pc, #48]	; (264c <call_handler.constprop.0+0x3c>)
    261a:	3008      	adds	r0, #8
    261c:	f834 3010 	ldrh.w	r3, [r4, r0, lsl #1]
    2620:	460e      	mov	r6, r1
    2622:	05da      	lsls	r2, r3, #23
    2624:	d508      	bpl.n	2638 <call_handler.constprop.0+0x28>
    2626:	f3c3 2343 	ubfx	r3, r3, #9, #4
    262a:	eb04 02c3 	add.w	r2, r4, r3, lsl #3
    262e:	4628      	mov	r0, r5
    2630:	f854 3033 	ldr.w	r3, [r4, r3, lsl #3]
    2634:	6852      	ldr	r2, [r2, #4]
    2636:	4798      	blx	r3
    2638:	68a3      	ldr	r3, [r4, #8]
    263a:	b12b      	cbz	r3, 2648 <call_handler.constprop.0+0x38>
    263c:	4631      	mov	r1, r6
    263e:	4628      	mov	r0, r5
    2640:	68e2      	ldr	r2, [r4, #12]
    2642:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    2646:	4718      	bx	r3
    2648:	bd70      	pop	{r4, r5, r6, pc}
    264a:	bf00      	nop
    264c:	2000001c 	.word	0x2000001c

00002650 <pin_te_get.constprop.0>:
    2650:	b508      	push	{r3, lr}
    2652:	f7ff ffd3 	bl	25fc <get_pin_idx>
    2656:	4b03      	ldr	r3, [pc, #12]	; (2664 <pin_te_get.constprop.0+0x14>)
    2658:	3008      	adds	r0, #8
    265a:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    265e:	0b40      	lsrs	r0, r0, #13
    2660:	bd08      	pop	{r3, pc}
    2662:	bf00      	nop
    2664:	2000001c 	.word	0x2000001c

00002668 <pin_is_output.constprop.0>:
    2668:	b508      	push	{r3, lr}
    266a:	f7ff ffc7 	bl	25fc <get_pin_idx>
    266e:	4b03      	ldr	r3, [pc, #12]	; (267c <pin_is_output.constprop.0+0x14>)
    2670:	3008      	adds	r0, #8
    2672:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    2676:	f3c0 0040 	ubfx	r0, r0, #1, #1
    267a:	bd08      	pop	{r3, pc}
    267c:	2000001c 	.word	0x2000001c

00002680 <pin_in_use_by_te.constprop.0>:
    2680:	b508      	push	{r3, lr}
    2682:	f7ff ffbb 	bl	25fc <get_pin_idx>
    2686:	4b03      	ldr	r3, [pc, #12]	; (2694 <pin_in_use_by_te.constprop.0+0x14>)
    2688:	3008      	adds	r0, #8
    268a:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    268e:	f3c0 1040 	ubfx	r0, r0, #5, #1
    2692:	bd08      	pop	{r3, pc}
    2694:	2000001c 	.word	0x2000001c

00002698 <latch_pending_read_and_check>:
    2698:	4603      	mov	r3, r0
    269a:	f011 0001 	ands.w	r0, r1, #1
    269e:	b510      	push	{r4, lr}
    26a0:	b2cc      	uxtb	r4, r1
    26a2:	d10b      	bne.n	26bc <latch_pending_read_and_check+0x24>
    26a4:	07a2      	lsls	r2, r4, #30
    26a6:	f3c4 0040 	ubfx	r0, r4, #1, #1
    26aa:	d50d      	bpl.n	26c8 <latch_pending_read_and_check+0x30>
    26ac:	4a07      	ldr	r2, [pc, #28]	; (26cc <latch_pending_read_and_check+0x34>)
    26ae:	6a10      	ldr	r0, [r2, #32]
    26b0:	6058      	str	r0, [r3, #4]
    26b2:	6210      	str	r0, [r2, #32]
    26b4:	3800      	subs	r0, #0
    26b6:	bf18      	it	ne
    26b8:	2001      	movne	r0, #1
    26ba:	e005      	b.n	26c8 <latch_pending_read_and_check+0x30>
    26bc:	4904      	ldr	r1, [pc, #16]	; (26d0 <latch_pending_read_and_check+0x38>)
    26be:	6a0a      	ldr	r2, [r1, #32]
    26c0:	601a      	str	r2, [r3, #0]
    26c2:	620a      	str	r2, [r1, #32]
    26c4:	2a00      	cmp	r2, #0
    26c6:	d0ed      	beq.n	26a4 <latch_pending_read_and_check+0xc>
    26c8:	bd10      	pop	{r4, pc}
    26ca:	bf00      	nop
    26cc:	50842800 	.word	0x50842800
    26d0:	50842500 	.word	0x50842500

000026d4 <release_handler.isra.0>:
    26d4:	b510      	push	{r4, lr}
    26d6:	f7ff ff91 	bl	25fc <get_pin_idx>
    26da:	4a12      	ldr	r2, [pc, #72]	; (2724 <release_handler.isra.0+0x50>)
    26dc:	3008      	adds	r0, #8
    26de:	f832 3010 	ldrh.w	r3, [r2, r0, lsl #1]
    26e2:	05d9      	lsls	r1, r3, #23
    26e4:	d51c      	bpl.n	2720 <release_handler.isra.0+0x4c>
    26e6:	f3c3 2143 	ubfx	r1, r3, #9, #4
    26ea:	f423 53f8 	bic.w	r3, r3, #7936	; 0x1f00
    26ee:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    26f2:	2000      	movs	r0, #0
    26f4:	f102 040e 	add.w	r4, r2, #14
    26f8:	f834 3f02 	ldrh.w	r3, [r4, #2]!
    26fc:	f413 7f80 	tst.w	r3, #256	; 0x100
    2700:	d003      	beq.n	270a <release_handler.isra.0+0x36>
    2702:	f3c3 2343 	ubfx	r3, r3, #9, #4
    2706:	4299      	cmp	r1, r3
    2708:	d00a      	beq.n	2720 <release_handler.isra.0+0x4c>
    270a:	3001      	adds	r0, #1
    270c:	2830      	cmp	r0, #48	; 0x30
    270e:	d1f3      	bne.n	26f8 <release_handler.isra.0+0x24>
    2710:	2300      	movs	r3, #0
    2712:	f842 3031 	str.w	r3, [r2, r1, lsl #3]
    2716:	4804      	ldr	r0, [pc, #16]	; (2728 <release_handler.isra.0+0x54>)
    2718:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    271c:	f7ff be4c 	b.w	23b8 <nrfx_flag32_free>
    2720:	bd10      	pop	{r4, pc}
    2722:	bf00      	nop
    2724:	2000001c 	.word	0x2000001c
    2728:	20000094 	.word	0x20000094

0000272c <__nrfy_internal_gpiote_events_process.constprop.0>:
    272c:	b5f0      	push	{r4, r5, r6, r7, lr}
    272e:	4605      	mov	r5, r0
    2730:	2000      	movs	r0, #0
    2732:	2601      	movs	r6, #1
    2734:	4604      	mov	r4, r0
    2736:	4607      	mov	r7, r0
    2738:	428c      	cmp	r4, r1
    273a:	d10b      	bne.n	2754 <__nrfy_internal_gpiote_events_process.constprop.0+0x28>
    273c:	4b11      	ldr	r3, [pc, #68]	; (2784 <__nrfy_internal_gpiote_events_process.constprop.0+0x58>)
    273e:	f8d3 217c 	ldr.w	r2, [r3, #380]	; 0x17c
    2742:	b132      	cbz	r2, 2752 <__nrfy_internal_gpiote_events_process.constprop.0+0x26>
    2744:	2200      	movs	r2, #0
    2746:	f8c3 217c 	str.w	r2, [r3, #380]	; 0x17c
    274a:	f8d3 317c 	ldr.w	r3, [r3, #380]	; 0x17c
    274e:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    2752:	bdf0      	pop	{r4, r5, r6, r7, pc}
    2754:	b2e3      	uxtb	r3, r4
    2756:	009b      	lsls	r3, r3, #2
    2758:	f503 7280 	add.w	r2, r3, #256	; 0x100
    275c:	089b      	lsrs	r3, r3, #2
    275e:	fa06 f303 	lsl.w	r3, r6, r3
    2762:	421d      	tst	r5, r3
    2764:	d00b      	beq.n	277e <__nrfy_internal_gpiote_events_process.constprop.0+0x52>
    2766:	f102 42a0 	add.w	r2, r2, #1342177280	; 0x50000000
    276a:	f502 4250 	add.w	r2, r2, #53248	; 0xd000
    276e:	f8d2 c000 	ldr.w	ip, [r2]
    2772:	f1bc 0f00 	cmp.w	ip, #0
    2776:	d002      	beq.n	277e <__nrfy_internal_gpiote_events_process.constprop.0+0x52>
    2778:	6017      	str	r7, [r2, #0]
    277a:	6812      	ldr	r2, [r2, #0]
    277c:	4318      	orrs	r0, r3
    277e:	3401      	adds	r4, #1
    2780:	e7da      	b.n	2738 <__nrfy_internal_gpiote_events_process.constprop.0+0xc>
    2782:	bf00      	nop
    2784:	5000d000 	.word	0x5000d000

00002788 <pin_uninit>:
    2788:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    278a:	4606      	mov	r6, r0
    278c:	4608      	mov	r0, r1
    278e:	f7ff ff35 	bl	25fc <get_pin_idx>
    2792:	4f1a      	ldr	r7, [pc, #104]	; (27fc <pin_uninit+0x74>)
    2794:	f100 0508 	add.w	r5, r0, #8
    2798:	f837 3015 	ldrh.w	r3, [r7, r5, lsl #1]
    279c:	460c      	mov	r4, r1
    279e:	07db      	lsls	r3, r3, #31
    27a0:	d52a      	bpl.n	27f8 <pin_uninit+0x70>
    27a2:	4630      	mov	r0, r6
    27a4:	f002 f8c5 	bl	4932 <pin_trigger_disable>
    27a8:	4620      	mov	r0, r4
    27aa:	f7ff ff69 	bl	2680 <pin_in_use_by_te.constprop.0>
    27ae:	b158      	cbz	r0, 27c8 <pin_uninit+0x40>
    27b0:	4620      	mov	r0, r4
    27b2:	f7ff ff4d 	bl	2650 <pin_te_get.constprop.0>
    27b6:	2200      	movs	r2, #0
    27b8:	6831      	ldr	r1, [r6, #0]
    27ba:	b200      	sxth	r0, r0
    27bc:	eb01 0380 	add.w	r3, r1, r0, lsl #2
    27c0:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    27c4:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    27c8:	4620      	mov	r0, r4
    27ca:	f7ff ff83 	bl	26d4 <release_handler.isra.0>
    27ce:	2300      	movs	r3, #0
    27d0:	a801      	add	r0, sp, #4
    27d2:	f827 3015 	strh.w	r3, [r7, r5, lsl #1]
    27d6:	9401      	str	r4, [sp, #4]
    27d8:	f7ff fefe 	bl	25d8 <nrf_gpio_pin_port_decode>
    27dc:	9b01      	ldr	r3, [sp, #4]
    27de:	eb00 0083 	add.w	r0, r0, r3, lsl #2
    27e2:	f8d0 2200 	ldr.w	r2, [r0, #512]	; 0x200
    27e6:	4b06      	ldr	r3, [pc, #24]	; (2800 <pin_uninit+0x78>)
    27e8:	4013      	ands	r3, r2
    27ea:	f043 0302 	orr.w	r3, r3, #2
    27ee:	f8c0 3200 	str.w	r3, [r0, #512]	; 0x200
    27f2:	4804      	ldr	r0, [pc, #16]	; (2804 <pin_uninit+0x7c>)
    27f4:	b003      	add	sp, #12
    27f6:	bdf0      	pop	{r4, r5, r6, r7, pc}
    27f8:	4803      	ldr	r0, [pc, #12]	; (2808 <pin_uninit+0x80>)
    27fa:	e7fb      	b.n	27f4 <pin_uninit+0x6c>
    27fc:	2000001c 	.word	0x2000001c
    2800:	fffcf0f0 	.word	0xfffcf0f0
    2804:	0bad0000 	.word	0x0bad0000
    2808:	0bad0004 	.word	0x0bad0004

0000280c <nrfx_gpiote_input_configure>:
    280c:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    2810:	4616      	mov	r6, r2
    2812:	4680      	mov	r8, r0
    2814:	b085      	sub	sp, #20
    2816:	4608      	mov	r0, r1
    2818:	f7ff fef0 	bl	25fc <get_pin_idx>
    281c:	460d      	mov	r5, r1
    281e:	6831      	ldr	r1, [r6, #0]
    2820:	4604      	mov	r4, r0
    2822:	b309      	cbz	r1, 2868 <nrfx_gpiote_input_configure+0x5c>
    2824:	4628      	mov	r0, r5
    2826:	f7ff ff1f 	bl	2668 <pin_is_output.constprop.0>
    282a:	b118      	cbz	r0, 2834 <nrfx_gpiote_input_configure+0x28>
    282c:	4628      	mov	r0, r5
    282e:	f7ff ff27 	bl	2680 <pin_in_use_by_te.constprop.0>
    2832:	bb10      	cbnz	r0, 287a <nrfx_gpiote_input_configure+0x6e>
    2834:	2300      	movs	r3, #0
    2836:	f10d 020f 	add.w	r2, sp, #15
    283a:	e9cd 3300 	strd	r3, r3, [sp]
    283e:	f88d 300e 	strb.w	r3, [sp, #14]
    2842:	f88d 300f 	strb.w	r3, [sp, #15]
    2846:	4628      	mov	r0, r5
    2848:	460b      	mov	r3, r1
    284a:	f10d 010e 	add.w	r1, sp, #14
    284e:	f002 f818 	bl	4882 <nrf_gpio_reconfigure>
    2852:	4a48      	ldr	r2, [pc, #288]	; (2974 <nrfx_gpiote_input_configure+0x168>)
    2854:	f104 0108 	add.w	r1, r4, #8
    2858:	f832 3011 	ldrh.w	r3, [r2, r1, lsl #1]
    285c:	f023 0302 	bic.w	r3, r3, #2
    2860:	f043 0301 	orr.w	r3, r3, #1
    2864:	f822 3011 	strh.w	r3, [r2, r1, lsl #1]
    2868:	6873      	ldr	r3, [r6, #4]
    286a:	b37b      	cbz	r3, 28cc <nrfx_gpiote_input_configure+0xc0>
    286c:	4628      	mov	r0, r5
    286e:	781f      	ldrb	r7, [r3, #0]
    2870:	6859      	ldr	r1, [r3, #4]
    2872:	f7ff fef9 	bl	2668 <pin_is_output.constprop.0>
    2876:	b110      	cbz	r0, 287e <nrfx_gpiote_input_configure+0x72>
    2878:	b1e9      	cbz	r1, 28b6 <nrfx_gpiote_input_configure+0xaa>
    287a:	483f      	ldr	r0, [pc, #252]	; (2978 <nrfx_gpiote_input_configure+0x16c>)
    287c:	e029      	b.n	28d2 <nrfx_gpiote_input_configure+0xc6>
    287e:	4a3d      	ldr	r2, [pc, #244]	; (2974 <nrfx_gpiote_input_configure+0x168>)
    2880:	f104 0008 	add.w	r0, r4, #8
    2884:	f832 3010 	ldrh.w	r3, [r2, r0, lsl #1]
    2888:	f023 0320 	bic.w	r3, r3, #32
    288c:	04db      	lsls	r3, r3, #19
    288e:	0cdb      	lsrs	r3, r3, #19
    2890:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    2894:	b179      	cbz	r1, 28b6 <nrfx_gpiote_input_configure+0xaa>
    2896:	2f03      	cmp	r7, #3
    2898:	d8ef      	bhi.n	287a <nrfx_gpiote_input_configure+0x6e>
    289a:	6871      	ldr	r1, [r6, #4]
    289c:	f8d1 e004 	ldr.w	lr, [r1, #4]
    28a0:	f8d8 1000 	ldr.w	r1, [r8]
    28a4:	f89e c000 	ldrb.w	ip, [lr]
    28a8:	eb01 018c 	add.w	r1, r1, ip, lsl #2
    28ac:	b9a7      	cbnz	r7, 28d8 <nrfx_gpiote_input_configure+0xcc>
    28ae:	f8c1 7510 	str.w	r7, [r1, #1296]	; 0x510
    28b2:	f8c1 7510 	str.w	r7, [r1, #1296]	; 0x510
    28b6:	4a2f      	ldr	r2, [pc, #188]	; (2974 <nrfx_gpiote_input_configure+0x168>)
    28b8:	f104 0108 	add.w	r1, r4, #8
    28bc:	f832 3011 	ldrh.w	r3, [r2, r1, lsl #1]
    28c0:	f023 031c 	bic.w	r3, r3, #28
    28c4:	ea43 0387 	orr.w	r3, r3, r7, lsl #2
    28c8:	f822 3011 	strh.w	r3, [r2, r1, lsl #1]
    28cc:	68b3      	ldr	r3, [r6, #8]
    28ce:	bb3b      	cbnz	r3, 2920 <nrfx_gpiote_input_configure+0x114>
    28d0:	482a      	ldr	r0, [pc, #168]	; (297c <nrfx_gpiote_input_configure+0x170>)
    28d2:	b005      	add	sp, #20
    28d4:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    28d8:	f8d1 e510 	ldr.w	lr, [r1, #1296]	; 0x510
    28dc:	ea43 334c 	orr.w	r3, r3, ip, lsl #13
    28e0:	f02e 0e03 	bic.w	lr, lr, #3
    28e4:	f8c1 e510 	str.w	lr, [r1, #1296]	; 0x510
    28e8:	f8d8 1000 	ldr.w	r1, [r8]
    28ec:	f043 0320 	orr.w	r3, r3, #32
    28f0:	eb01 0e8c 	add.w	lr, r1, ip, lsl #2
    28f4:	f8de 1510 	ldr.w	r1, [lr, #1296]	; 0x510
    28f8:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    28fc:	f421 314f 	bic.w	r1, r1, #211968	; 0x33c00
    2900:	f421 7140 	bic.w	r1, r1, #768	; 0x300
    2904:	f8ce 1510 	str.w	r1, [lr, #1296]	; 0x510
    2908:	0229      	lsls	r1, r5, #8
    290a:	f8de 8510 	ldr.w	r8, [lr, #1296]	; 0x510
    290e:	f401 517c 	and.w	r1, r1, #16128	; 0x3f00
    2912:	ea41 4107 	orr.w	r1, r1, r7, lsl #16
    2916:	ea41 0108 	orr.w	r1, r1, r8
    291a:	f8ce 1510 	str.w	r1, [lr, #1296]	; 0x510
    291e:	e7ca      	b.n	28b6 <nrfx_gpiote_input_configure+0xaa>
    2920:	4628      	mov	r0, r5
    2922:	e9d3 6700 	ldrd	r6, r7, [r3]
    2926:	f7ff fed5 	bl	26d4 <release_handler.isra.0>
    292a:	2e00      	cmp	r6, #0
    292c:	d0d0      	beq.n	28d0 <nrfx_gpiote_input_configure+0xc4>
    292e:	4d11      	ldr	r5, [pc, #68]	; (2974 <nrfx_gpiote_input_configure+0x168>)
    2930:	e9d5 2300 	ldrd	r2, r3, [r5]
    2934:	4296      	cmp	r6, r2
    2936:	d103      	bne.n	2940 <nrfx_gpiote_input_configure+0x134>
    2938:	429f      	cmp	r7, r3
    293a:	d101      	bne.n	2940 <nrfx_gpiote_input_configure+0x134>
    293c:	2200      	movs	r2, #0
    293e:	e009      	b.n	2954 <nrfx_gpiote_input_configure+0x148>
    2940:	480f      	ldr	r0, [pc, #60]	; (2980 <nrfx_gpiote_input_configure+0x174>)
    2942:	f10d 010f 	add.w	r1, sp, #15
    2946:	f7ff fd17 	bl	2378 <nrfx_flag32_alloc>
    294a:	4b0c      	ldr	r3, [pc, #48]	; (297c <nrfx_gpiote_input_configure+0x170>)
    294c:	4298      	cmp	r0, r3
    294e:	d1c0      	bne.n	28d2 <nrfx_gpiote_input_configure+0xc6>
    2950:	f89d 200f 	ldrb.w	r2, [sp, #15]
    2954:	eb05 03c2 	add.w	r3, r5, r2, lsl #3
    2958:	3408      	adds	r4, #8
    295a:	605f      	str	r7, [r3, #4]
    295c:	f835 3014 	ldrh.w	r3, [r5, r4, lsl #1]
    2960:	f845 6032 	str.w	r6, [r5, r2, lsl #3]
    2964:	ea43 2342 	orr.w	r3, r3, r2, lsl #9
    2968:	f443 7380 	orr.w	r3, r3, #256	; 0x100
    296c:	f825 3014 	strh.w	r3, [r5, r4, lsl #1]
    2970:	e7ae      	b.n	28d0 <nrfx_gpiote_input_configure+0xc4>
    2972:	bf00      	nop
    2974:	2000001c 	.word	0x2000001c
    2978:	0bad0004 	.word	0x0bad0004
    297c:	0bad0000 	.word	0x0bad0000
    2980:	20000094 	.word	0x20000094

00002984 <nrfx_gpiote_output_configure>:
    2984:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    2988:	460c      	mov	r4, r1
    298a:	4680      	mov	r8, r0
    298c:	b085      	sub	sp, #20
    298e:	4620      	mov	r0, r4
    2990:	4611      	mov	r1, r2
    2992:	461d      	mov	r5, r3
    2994:	f7ff fe32 	bl	25fc <get_pin_idx>
    2998:	4606      	mov	r6, r0
    299a:	b329      	cbz	r1, 29e8 <nrfx_gpiote_output_configure+0x64>
    299c:	4620      	mov	r0, r4
    299e:	f7ff fe63 	bl	2668 <pin_is_output.constprop.0>
    29a2:	b918      	cbnz	r0, 29ac <nrfx_gpiote_output_configure+0x28>
    29a4:	4620      	mov	r0, r4
    29a6:	f7ff fe6b 	bl	2680 <pin_in_use_by_te.constprop.0>
    29aa:	bb18      	cbnz	r0, 29f4 <nrfx_gpiote_output_configure+0x70>
    29ac:	4f33      	ldr	r7, [pc, #204]	; (2a7c <nrfx_gpiote_output_configure+0xf8>)
    29ae:	f106 0908 	add.w	r9, r6, #8
    29b2:	f837 3019 	ldrh.w	r3, [r7, r9, lsl #1]
    29b6:	f013 0f1c 	tst.w	r3, #28
    29ba:	d002      	beq.n	29c2 <nrfx_gpiote_output_configure+0x3e>
    29bc:	784b      	ldrb	r3, [r1, #1]
    29be:	2b01      	cmp	r3, #1
    29c0:	d018      	beq.n	29f4 <nrfx_gpiote_output_configure+0x70>
    29c2:	2301      	movs	r3, #1
    29c4:	f88d 300f 	strb.w	r3, [sp, #15]
    29c8:	2300      	movs	r3, #0
    29ca:	1c4a      	adds	r2, r1, #1
    29cc:	e9cd 1300 	strd	r1, r3, [sp]
    29d0:	4620      	mov	r0, r4
    29d2:	1c8b      	adds	r3, r1, #2
    29d4:	f10d 010f 	add.w	r1, sp, #15
    29d8:	f001 ff53 	bl	4882 <nrf_gpio_reconfigure>
    29dc:	f837 3019 	ldrh.w	r3, [r7, r9, lsl #1]
    29e0:	f043 0303 	orr.w	r3, r3, #3
    29e4:	f827 3019 	strh.w	r3, [r7, r9, lsl #1]
    29e8:	2d00      	cmp	r5, #0
    29ea:	d044      	beq.n	2a76 <nrfx_gpiote_output_configure+0xf2>
    29ec:	4620      	mov	r0, r4
    29ee:	f7ff fe3b 	bl	2668 <pin_is_output.constprop.0>
    29f2:	b918      	cbnz	r0, 29fc <nrfx_gpiote_output_configure+0x78>
    29f4:	4822      	ldr	r0, [pc, #136]	; (2a80 <nrfx_gpiote_output_configure+0xfc>)
    29f6:	b005      	add	sp, #20
    29f8:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    29fc:	2200      	movs	r2, #0
    29fe:	f895 c000 	ldrb.w	ip, [r5]
    2a02:	f8d8 3000 	ldr.w	r3, [r8]
    2a06:	4f1d      	ldr	r7, [pc, #116]	; (2a7c <nrfx_gpiote_output_configure+0xf8>)
    2a08:	eb03 038c 	add.w	r3, r3, ip, lsl #2
    2a0c:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    2a10:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    2a14:	f106 0208 	add.w	r2, r6, #8
    2a18:	f837 1012 	ldrh.w	r1, [r7, r2, lsl #1]
    2a1c:	ea4f 0e8c 	mov.w	lr, ip, lsl #2
    2a20:	f021 0120 	bic.w	r1, r1, #32
    2a24:	04c9      	lsls	r1, r1, #19
    2a26:	0cc9      	lsrs	r1, r1, #19
    2a28:	f827 1012 	strh.w	r1, [r7, r2, lsl #1]
    2a2c:	786e      	ldrb	r6, [r5, #1]
    2a2e:	b316      	cbz	r6, 2a76 <nrfx_gpiote_output_configure+0xf2>
    2a30:	f8d8 0000 	ldr.w	r0, [r8]
    2a34:	78ad      	ldrb	r5, [r5, #2]
    2a36:	4470      	add	r0, lr
    2a38:	f8d0 3510 	ldr.w	r3, [r0, #1296]	; 0x510
    2a3c:	0436      	lsls	r6, r6, #16
    2a3e:	f423 1399 	bic.w	r3, r3, #1253376	; 0x132000
    2a42:	f423 53f8 	bic.w	r3, r3, #7936	; 0x1f00
    2a46:	f8c0 3510 	str.w	r3, [r0, #1296]	; 0x510
    2a4a:	0223      	lsls	r3, r4, #8
    2a4c:	f403 537c 	and.w	r3, r3, #16128	; 0x3f00
    2a50:	f406 3640 	and.w	r6, r6, #196608	; 0x30000
    2a54:	052d      	lsls	r5, r5, #20
    2a56:	f8d0 e510 	ldr.w	lr, [r0, #1296]	; 0x510
    2a5a:	4333      	orrs	r3, r6
    2a5c:	f405 1580 	and.w	r5, r5, #1048576	; 0x100000
    2a60:	432b      	orrs	r3, r5
    2a62:	ea41 314c 	orr.w	r1, r1, ip, lsl #13
    2a66:	ea43 030e 	orr.w	r3, r3, lr
    2a6a:	f041 0120 	orr.w	r1, r1, #32
    2a6e:	f8c0 3510 	str.w	r3, [r0, #1296]	; 0x510
    2a72:	f827 1012 	strh.w	r1, [r7, r2, lsl #1]
    2a76:	4803      	ldr	r0, [pc, #12]	; (2a84 <nrfx_gpiote_output_configure+0x100>)
    2a78:	e7bd      	b.n	29f6 <nrfx_gpiote_output_configure+0x72>
    2a7a:	bf00      	nop
    2a7c:	2000001c 	.word	0x2000001c
    2a80:	0bad0004 	.word	0x0bad0004
    2a84:	0bad0000 	.word	0x0bad0000

00002a88 <nrfx_gpiote_global_callback_set>:
    2a88:	4b01      	ldr	r3, [pc, #4]	; (2a90 <nrfx_gpiote_global_callback_set+0x8>)
    2a8a:	e9c3 1202 	strd	r1, r2, [r3, #8]
    2a8e:	4770      	bx	lr
    2a90:	2000001c 	.word	0x2000001c

00002a94 <nrfx_gpiote_channel_get>:
    2a94:	b510      	push	{r4, lr}
    2a96:	4608      	mov	r0, r1
    2a98:	4614      	mov	r4, r2
    2a9a:	f7ff fdf1 	bl	2680 <pin_in_use_by_te.constprop.0>
    2a9e:	b150      	cbz	r0, 2ab6 <nrfx_gpiote_channel_get+0x22>
    2aa0:	4608      	mov	r0, r1
    2aa2:	f7ff fdab 	bl	25fc <get_pin_idx>
    2aa6:	4b05      	ldr	r3, [pc, #20]	; (2abc <nrfx_gpiote_channel_get+0x28>)
    2aa8:	3008      	adds	r0, #8
    2aaa:	f833 3010 	ldrh.w	r3, [r3, r0, lsl #1]
    2aae:	4804      	ldr	r0, [pc, #16]	; (2ac0 <nrfx_gpiote_channel_get+0x2c>)
    2ab0:	0b5b      	lsrs	r3, r3, #13
    2ab2:	7023      	strb	r3, [r4, #0]
    2ab4:	bd10      	pop	{r4, pc}
    2ab6:	4803      	ldr	r0, [pc, #12]	; (2ac4 <nrfx_gpiote_channel_get+0x30>)
    2ab8:	e7fc      	b.n	2ab4 <nrfx_gpiote_channel_get+0x20>
    2aba:	bf00      	nop
    2abc:	2000001c 	.word	0x2000001c
    2ac0:	0bad0000 	.word	0x0bad0000
    2ac4:	0bad0004 	.word	0x0bad0004

00002ac8 <nrfx_gpiote_init>:
    2ac8:	b570      	push	{r4, r5, r6, lr}
    2aca:	4d15      	ldr	r5, [pc, #84]	; (2b20 <nrfx_gpiote_init+0x58>)
    2acc:	4606      	mov	r6, r0
    2ace:	f895 4080 	ldrb.w	r4, [r5, #128]	; 0x80
    2ad2:	bb1c      	cbnz	r4, 2b1c <nrfx_gpiote_init+0x54>
    2ad4:	4621      	mov	r1, r4
    2ad6:	2260      	movs	r2, #96	; 0x60
    2ad8:	f105 0010 	add.w	r0, r5, #16
    2adc:	f002 f86c 	bl	4bb8 <memset>
    2ae0:	4621      	mov	r1, r4
    2ae2:	6830      	ldr	r0, [r6, #0]
    2ae4:	6f2e      	ldr	r6, [r5, #112]	; 0x70
    2ae6:	428e      	cmp	r6, r1
    2ae8:	d10e      	bne.n	2b08 <nrfx_gpiote_init+0x40>
    2aea:	2300      	movs	r3, #0
    2aec:	f8c0 317c 	str.w	r3, [r0, #380]	; 0x17c
    2af0:	f8d0 317c 	ldr.w	r3, [r0, #380]	; 0x17c
    2af4:	f340 3007 	sbfx	r0, r0, #12, #8
    2af8:	f7fe f860 	bl	bbc <arch_irq_enable>
    2afc:	2301      	movs	r3, #1
    2afe:	4809      	ldr	r0, [pc, #36]	; (2b24 <nrfx_gpiote_init+0x5c>)
    2b00:	f885 3080 	strb.w	r3, [r5, #128]	; 0x80
    2b04:	67ab      	str	r3, [r5, #120]	; 0x78
    2b06:	bd70      	pop	{r4, r5, r6, pc}
    2b08:	b2cb      	uxtb	r3, r1
    2b0a:	009b      	lsls	r3, r3, #2
    2b0c:	f503 7280 	add.w	r2, r3, #256	; 0x100
    2b10:	2b7c      	cmp	r3, #124	; 0x7c
    2b12:	bf04      	itt	eq
    2b14:	5084      	streq	r4, [r0, r2]
    2b16:	5883      	ldreq	r3, [r0, r2]
    2b18:	3101      	adds	r1, #1
    2b1a:	e7e4      	b.n	2ae6 <nrfx_gpiote_init+0x1e>
    2b1c:	4802      	ldr	r0, [pc, #8]	; (2b28 <nrfx_gpiote_init+0x60>)
    2b1e:	e7f2      	b.n	2b06 <nrfx_gpiote_init+0x3e>
    2b20:	2000001c 	.word	0x2000001c
    2b24:	0bad0000 	.word	0x0bad0000
    2b28:	0bad000c 	.word	0x0bad000c

00002b2c <nrfx_gpiote_init_check>:
    2b2c:	4b03      	ldr	r3, [pc, #12]	; (2b3c <nrfx_gpiote_init_check+0x10>)
    2b2e:	f893 0080 	ldrb.w	r0, [r3, #128]	; 0x80
    2b32:	3800      	subs	r0, #0
    2b34:	bf18      	it	ne
    2b36:	2001      	movne	r0, #1
    2b38:	4770      	bx	lr
    2b3a:	bf00      	nop
    2b3c:	2000001c 	.word	0x2000001c

00002b40 <nrfx_gpiote_channel_free>:
    2b40:	4801      	ldr	r0, [pc, #4]	; (2b48 <nrfx_gpiote_channel_free+0x8>)
    2b42:	f7ff bc39 	b.w	23b8 <nrfx_flag32_free>
    2b46:	bf00      	nop
    2b48:	20000090 	.word	0x20000090

00002b4c <nrfx_gpiote_channel_alloc>:
    2b4c:	4801      	ldr	r0, [pc, #4]	; (2b54 <nrfx_gpiote_channel_alloc+0x8>)
    2b4e:	f7ff bc13 	b.w	2378 <nrfx_flag32_alloc>
    2b52:	bf00      	nop
    2b54:	20000090 	.word	0x20000090

00002b58 <nrfx_gpiote_trigger_enable>:
    2b58:	b573      	push	{r0, r1, r4, r5, r6, lr}
    2b5a:	6803      	ldr	r3, [r0, #0]
    2b5c:	4616      	mov	r6, r2
    2b5e:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    2b62:	4605      	mov	r5, r0
    2b64:	2a00      	cmp	r2, #0
    2b66:	bfa8      	it	ge
    2b68:	f04f 4200 	movge.w	r2, #2147483648	; 0x80000000
    2b6c:	4608      	mov	r0, r1
    2b6e:	bfa8      	it	ge
    2b70:	f8c3 2304 	strge.w	r2, [r3, #772]	; 0x304
    2b74:	460c      	mov	r4, r1
    2b76:	f7ff fd83 	bl	2680 <pin_in_use_by_te.constprop.0>
    2b7a:	b300      	cbz	r0, 2bbe <nrfx_gpiote_trigger_enable+0x66>
    2b7c:	4608      	mov	r0, r1
    2b7e:	f7ff fd73 	bl	2668 <pin_is_output.constprop.0>
    2b82:	4601      	mov	r1, r0
    2b84:	b9d8      	cbnz	r0, 2bbe <nrfx_gpiote_trigger_enable+0x66>
    2b86:	4620      	mov	r0, r4
    2b88:	f7ff fd62 	bl	2650 <pin_te_get.constprop.0>
    2b8c:	b204      	sxth	r4, r0
    2b8e:	00a4      	lsls	r4, r4, #2
    2b90:	4603      	mov	r3, r0
    2b92:	6828      	ldr	r0, [r5, #0]
    2b94:	f504 7280 	add.w	r2, r4, #256	; 0x100
    2b98:	5081      	str	r1, [r0, r2]
    2b9a:	6829      	ldr	r1, [r5, #0]
    2b9c:	5882      	ldr	r2, [r0, r2]
    2b9e:	4421      	add	r1, r4
    2ba0:	f8d1 2510 	ldr.w	r2, [r1, #1296]	; 0x510
    2ba4:	f042 0201 	orr.w	r2, r2, #1
    2ba8:	f8c1 2510 	str.w	r2, [r1, #1296]	; 0x510
    2bac:	b12e      	cbz	r6, 2bba <nrfx_gpiote_trigger_enable+0x62>
    2bae:	2201      	movs	r2, #1
    2bb0:	6829      	ldr	r1, [r5, #0]
    2bb2:	fa02 f303 	lsl.w	r3, r2, r3
    2bb6:	f8c1 3304 	str.w	r3, [r1, #772]	; 0x304
    2bba:	b002      	add	sp, #8
    2bbc:	bd70      	pop	{r4, r5, r6, pc}
    2bbe:	4620      	mov	r0, r4
    2bc0:	f7ff fd1c 	bl	25fc <get_pin_idx>
    2bc4:	4b0e      	ldr	r3, [pc, #56]	; (2c00 <nrfx_gpiote_trigger_enable+0xa8>)
    2bc6:	3008      	adds	r0, #8
    2bc8:	f833 3010 	ldrh.w	r3, [r3, r0, lsl #1]
    2bcc:	f3c3 0382 	ubfx	r3, r3, #2, #3
    2bd0:	2b04      	cmp	r3, #4
    2bd2:	d011      	beq.n	2bf8 <nrfx_gpiote_trigger_enable+0xa0>
    2bd4:	2b05      	cmp	r3, #5
    2bd6:	d011      	beq.n	2bfc <nrfx_gpiote_trigger_enable+0xa4>
    2bd8:	a801      	add	r0, sp, #4
    2bda:	9401      	str	r4, [sp, #4]
    2bdc:	f7ff fcfc 	bl	25d8 <nrf_gpio_pin_port_decode>
    2be0:	9a01      	ldr	r2, [sp, #4]
    2be2:	6903      	ldr	r3, [r0, #16]
    2be4:	40d3      	lsrs	r3, r2
    2be6:	f003 0301 	and.w	r3, r3, #1
    2bea:	1c99      	adds	r1, r3, #2
    2bec:	4620      	mov	r0, r4
    2bee:	b002      	add	sp, #8
    2bf0:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    2bf4:	f001 be8e 	b.w	4914 <nrf_gpio_cfg_sense_set>
    2bf8:	2103      	movs	r1, #3
    2bfa:	e7f7      	b.n	2bec <nrfx_gpiote_trigger_enable+0x94>
    2bfc:	2102      	movs	r1, #2
    2bfe:	e7f5      	b.n	2bec <nrfx_gpiote_trigger_enable+0x94>
    2c00:	2000001c 	.word	0x2000001c

00002c04 <nrfx_gpiote_0_irq_handler>:
    2c04:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    2c08:	4b68      	ldr	r3, [pc, #416]	; (2dac <nrfx_gpiote_0_irq_handler+0x1a8>)
    2c0a:	f8df 81a4 	ldr.w	r8, [pc, #420]	; 2db0 <nrfx_gpiote_0_irq_handler+0x1ac>
    2c0e:	f8d3 0304 	ldr.w	r0, [r3, #772]	; 0x304
    2c12:	f8d8 1070 	ldr.w	r1, [r8, #112]	; 0x70
    2c16:	b2c0      	uxtb	r0, r0
    2c18:	b089      	sub	sp, #36	; 0x24
    2c1a:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    2c1e:	f7ff fd85 	bl	272c <__nrfy_internal_gpiote_events_process.constprop.0>
    2c22:	1e05      	subs	r5, r0, #0
    2c24:	da2f      	bge.n	2c86 <nrfx_gpiote_0_irq_handler+0x82>
    2c26:	46c2      	mov	sl, r8
    2c28:	2300      	movs	r3, #0
    2c2a:	f85a 1f7c 	ldr.w	r1, [sl, #124]!
    2c2e:	a806      	add	r0, sp, #24
    2c30:	e9cd 3306 	strd	r3, r3, [sp, #24]
    2c34:	f7ff fd30 	bl	2698 <latch_pending_read_and_check>
    2c38:	f04f 0b00 	mov.w	fp, #0
    2c3c:	4b5d      	ldr	r3, [pc, #372]	; (2db4 <nrfx_gpiote_0_irq_handler+0x1b0>)
    2c3e:	f10d 0918 	add.w	r9, sp, #24
    2c42:	9301      	str	r3, [sp, #4]
    2c44:	9a01      	ldr	r2, [sp, #4]
    2c46:	f812 3b01 	ldrb.w	r3, [r2], #1
    2c4a:	9201      	str	r2, [sp, #4]
    2c4c:	08da      	lsrs	r2, r3, #3
    2c4e:	f81a 2002 	ldrb.w	r2, [sl, r2]
    2c52:	f003 0307 	and.w	r3, r3, #7
    2c56:	fa22 f303 	lsr.w	r3, r2, r3
    2c5a:	07da      	lsls	r2, r3, #31
    2c5c:	d41c      	bmi.n	2c98 <nrfx_gpiote_0_irq_handler+0x94>
    2c5e:	f109 0904 	add.w	r9, r9, #4
    2c62:	f1bb 0f00 	cmp.w	fp, #0
    2c66:	d014      	beq.n	2c92 <nrfx_gpiote_0_irq_handler+0x8e>
    2c68:	f8d8 1070 	ldr.w	r1, [r8, #112]	; 0x70
    2c6c:	f04f 4000 	mov.w	r0, #2147483648	; 0x80000000
    2c70:	f7ff fd5c 	bl	272c <__nrfy_internal_gpiote_events_process.constprop.0>
    2c74:	f8d8 107c 	ldr.w	r1, [r8, #124]	; 0x7c
    2c78:	a806      	add	r0, sp, #24
    2c7a:	f7ff fd0d 	bl	2698 <latch_pending_read_and_check>
    2c7e:	2800      	cmp	r0, #0
    2c80:	d1da      	bne.n	2c38 <nrfx_gpiote_0_irq_handler+0x34>
    2c82:	f025 4500 	bic.w	r5, r5, #2147483648	; 0x80000000
    2c86:	2401      	movs	r4, #1
    2c88:	2d00      	cmp	r5, #0
    2c8a:	d176      	bne.n	2d7a <nrfx_gpiote_0_irq_handler+0x176>
    2c8c:	b009      	add	sp, #36	; 0x24
    2c8e:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    2c92:	f04f 0b01 	mov.w	fp, #1
    2c96:	e7d5      	b.n	2c44 <nrfx_gpiote_0_irq_handler+0x40>
    2c98:	4b47      	ldr	r3, [pc, #284]	; (2db8 <nrfx_gpiote_0_irq_handler+0x1b4>)
    2c9a:	445b      	add	r3, fp
    2c9c:	9302      	str	r3, [sp, #8]
    2c9e:	f8d9 1000 	ldr.w	r1, [r9]
    2ca2:	2900      	cmp	r1, #0
    2ca4:	d0db      	beq.n	2c5e <nrfx_gpiote_0_irq_handler+0x5a>
    2ca6:	fa91 f1a1 	rbit	r1, r1
    2caa:	fab1 f181 	clz	r1, r1
    2cae:	9b02      	ldr	r3, [sp, #8]
    2cb0:	781c      	ldrb	r4, [r3, #0]
    2cb2:	ea41 1444 	orr.w	r4, r1, r4, lsl #5
    2cb6:	4620      	mov	r0, r4
    2cb8:	f7ff fca0 	bl	25fc <get_pin_idx>
    2cbc:	3008      	adds	r0, #8
    2cbe:	f838 7010 	ldrh.w	r7, [r8, r0, lsl #1]
    2cc2:	08c8      	lsrs	r0, r1, #3
    2cc4:	08bb      	lsrs	r3, r7, #2
    2cc6:	9303      	str	r3, [sp, #12]
    2cc8:	2301      	movs	r3, #1
    2cca:	f819 2000 	ldrb.w	r2, [r9, r0]
    2cce:	f001 0107 	and.w	r1, r1, #7
    2cd2:	fa03 f101 	lsl.w	r1, r3, r1
    2cd6:	ea22 0201 	bic.w	r2, r2, r1
    2cda:	f809 2000 	strb.w	r2, [r9, r0]
    2cde:	a805      	add	r0, sp, #20
    2ce0:	9405      	str	r4, [sp, #20]
    2ce2:	f7ff fc79 	bl	25d8 <nrf_gpio_pin_port_decode>
    2ce6:	9a05      	ldr	r2, [sp, #20]
    2ce8:	9b03      	ldr	r3, [sp, #12]
    2cea:	3280      	adds	r2, #128	; 0x80
    2cec:	f850 2022 	ldr.w	r2, [r0, r2, lsl #2]
    2cf0:	f3c7 0682 	ubfx	r6, r7, #2, #3
    2cf4:	075b      	lsls	r3, r3, #29
    2cf6:	4637      	mov	r7, r6
    2cf8:	f3c2 4201 	ubfx	r2, r2, #16, #2
    2cfc:	d522      	bpl.n	2d44 <nrfx_gpiote_0_irq_handler+0x140>
    2cfe:	4620      	mov	r0, r4
    2d00:	4639      	mov	r1, r7
    2d02:	b2d6      	uxtb	r6, r2
    2d04:	f7ff fc84 	bl	2610 <call_handler.constprop.0>
    2d08:	a805      	add	r0, sp, #20
    2d0a:	9405      	str	r4, [sp, #20]
    2d0c:	f7ff fc64 	bl	25d8 <nrf_gpio_pin_port_decode>
    2d10:	9b05      	ldr	r3, [sp, #20]
    2d12:	3380      	adds	r3, #128	; 0x80
    2d14:	f850 3023 	ldr.w	r3, [r0, r3, lsl #2]
    2d18:	f3c3 4301 	ubfx	r3, r3, #16, #2
    2d1c:	429e      	cmp	r6, r3
    2d1e:	d107      	bne.n	2d30 <nrfx_gpiote_0_irq_handler+0x12c>
    2d20:	2100      	movs	r1, #0
    2d22:	4620      	mov	r0, r4
    2d24:	f001 fdf6 	bl	4914 <nrf_gpio_cfg_sense_set>
    2d28:	4631      	mov	r1, r6
    2d2a:	4620      	mov	r0, r4
    2d2c:	f001 fdf2 	bl	4914 <nrf_gpio_cfg_sense_set>
    2d30:	a805      	add	r0, sp, #20
    2d32:	9405      	str	r4, [sp, #20]
    2d34:	f7ff fc50 	bl	25d8 <nrf_gpio_pin_port_decode>
    2d38:	2201      	movs	r2, #1
    2d3a:	9b05      	ldr	r3, [sp, #20]
    2d3c:	fa02 f303 	lsl.w	r3, r2, r3
    2d40:	6203      	str	r3, [r0, #32]
    2d42:	e7ac      	b.n	2c9e <nrfx_gpiote_0_irq_handler+0x9a>
    2d44:	2a02      	cmp	r2, #2
    2d46:	d10c      	bne.n	2d62 <nrfx_gpiote_0_irq_handler+0x15e>
    2d48:	2103      	movs	r1, #3
    2d4a:	4620      	mov	r0, r4
    2d4c:	f001 fde2 	bl	4914 <nrf_gpio_cfg_sense_set>
    2d50:	f006 0305 	and.w	r3, r6, #5
    2d54:	2b01      	cmp	r3, #1
    2d56:	d1eb      	bne.n	2d30 <nrfx_gpiote_0_irq_handler+0x12c>
    2d58:	4639      	mov	r1, r7
    2d5a:	4620      	mov	r0, r4
    2d5c:	f7ff fc58 	bl	2610 <call_handler.constprop.0>
    2d60:	e7e6      	b.n	2d30 <nrfx_gpiote_0_irq_handler+0x12c>
    2d62:	2102      	movs	r1, #2
    2d64:	4620      	mov	r0, r4
    2d66:	9203      	str	r2, [sp, #12]
    2d68:	f001 fdd4 	bl	4914 <nrf_gpio_cfg_sense_set>
    2d6c:	2e03      	cmp	r6, #3
    2d6e:	d0f3      	beq.n	2d58 <nrfx_gpiote_0_irq_handler+0x154>
    2d70:	9a03      	ldr	r2, [sp, #12]
    2d72:	2a03      	cmp	r2, #3
    2d74:	d1dc      	bne.n	2d30 <nrfx_gpiote_0_irq_handler+0x12c>
    2d76:	2e02      	cmp	r6, #2
    2d78:	e7ed      	b.n	2d56 <nrfx_gpiote_0_irq_handler+0x152>
    2d7a:	fa95 f3a5 	rbit	r3, r5
    2d7e:	fab3 f383 	clz	r3, r3
    2d82:	fa04 f203 	lsl.w	r2, r4, r3
    2d86:	009b      	lsls	r3, r3, #2
    2d88:	f103 43a0 	add.w	r3, r3, #1342177280	; 0x50000000
    2d8c:	f503 4350 	add.w	r3, r3, #53248	; 0xd000
    2d90:	f8d3 0510 	ldr.w	r0, [r3, #1296]	; 0x510
    2d94:	f8d3 1510 	ldr.w	r1, [r3, #1296]	; 0x510
    2d98:	f3c0 2005 	ubfx	r0, r0, #8, #6
    2d9c:	f3c1 4101 	ubfx	r1, r1, #16, #2
    2da0:	ea25 0502 	bic.w	r5, r5, r2
    2da4:	f7ff fc34 	bl	2610 <call_handler.constprop.0>
    2da8:	e76e      	b.n	2c88 <nrfx_gpiote_0_irq_handler+0x84>
    2daa:	bf00      	nop
    2dac:	5000d000 	.word	0x5000d000
    2db0:	2000001c 	.word	0x2000001c
    2db4:	00005420 	.word	0x00005420
    2db8:	00005420 	.word	0x00005420

00002dbc <z_fatal_error>:
    2dbc:	b538      	push	{r3, r4, r5, lr}
    2dbe:	f3ef 8511 	mrs	r5, BASEPRI
    2dc2:	2320      	movs	r3, #32
    2dc4:	f383 8812 	msr	BASEPRI_MAX, r3
    2dc8:	f3bf 8f6f 	isb	sy
    2dcc:	4b06      	ldr	r3, [pc, #24]	; (2de8 <z_fatal_error+0x2c>)
    2dce:	689c      	ldr	r4, [r3, #8]
    2dd0:	f001 fdef 	bl	49b2 <k_sys_fatal_error_handler>
    2dd4:	f385 8811 	msr	BASEPRI, r5
    2dd8:	f3bf 8f6f 	isb	sy
    2ddc:	4620      	mov	r0, r4
    2dde:	e8bd 4038 	ldmia.w	sp!, {r3, r4, r5, lr}
    2de2:	f7fd be6d 	b.w	ac0 <z_impl_k_thread_abort>
    2de6:	bf00      	nop
    2de8:	200003c0 	.word	0x200003c0

00002dec <z_sys_init_run_level>:
    2dec:	b538      	push	{r3, r4, r5, lr}
    2dee:	4b09      	ldr	r3, [pc, #36]	; (2e14 <z_sys_init_run_level+0x28>)
    2df0:	f853 4020 	ldr.w	r4, [r3, r0, lsl #2]
    2df4:	3001      	adds	r0, #1
    2df6:	f853 5020 	ldr.w	r5, [r3, r0, lsl #2]
    2dfa:	42a5      	cmp	r5, r4
    2dfc:	d800      	bhi.n	2e00 <z_sys_init_run_level+0x14>
    2dfe:	bd38      	pop	{r3, r4, r5, pc}
    2e00:	6863      	ldr	r3, [r4, #4]
    2e02:	b123      	cbz	r3, 2e0e <z_sys_init_run_level+0x22>
    2e04:	4620      	mov	r0, r4
    2e06:	f001 fdd7 	bl	49b8 <do_device_init>
    2e0a:	3408      	adds	r4, #8
    2e0c:	e7f5      	b.n	2dfa <z_sys_init_run_level+0xe>
    2e0e:	6823      	ldr	r3, [r4, #0]
    2e10:	4798      	blx	r3
    2e12:	e7fa      	b.n	2e0a <z_sys_init_run_level+0x1e>
    2e14:	000050ac 	.word	0x000050ac

00002e18 <bg_thread_main>:
    2e18:	2201      	movs	r2, #1
    2e1a:	b570      	push	{r4, r5, r6, lr}
    2e1c:	4b2a      	ldr	r3, [pc, #168]	; (2ec8 <bg_thread_main+0xb0>)
    2e1e:	2003      	movs	r0, #3
    2e20:	b086      	sub	sp, #24
    2e22:	701a      	strb	r2, [r3, #0]
    2e24:	f7ff ffe2 	bl	2dec <z_sys_init_run_level>
    2e28:	f000 fe2c 	bl	3a84 <boot_banner>
    2e2c:	f001 fde0 	bl	49f0 <z_init_static>
    2e30:	2004      	movs	r0, #4
    2e32:	f7ff ffdb 	bl	2dec <z_sys_init_run_level>
    2e36:	4c25      	ldr	r4, [pc, #148]	; (2ecc <bg_thread_main+0xb4>)
    2e38:	4d25      	ldr	r5, [pc, #148]	; (2ed0 <bg_thread_main+0xb8>)
    2e3a:	4626      	mov	r6, r4
    2e3c:	42ae      	cmp	r6, r5
    2e3e:	f104 0430 	add.w	r4, r4, #48	; 0x30
    2e42:	d310      	bcc.n	2e66 <bg_thread_main+0x4e>
    2e44:	f000 fb40 	bl	34c8 <k_sched_lock>
    2e48:	4c20      	ldr	r4, [pc, #128]	; (2ecc <bg_thread_main+0xb4>)
    2e4a:	4e22      	ldr	r6, [pc, #136]	; (2ed4 <bg_thread_main+0xbc>)
    2e4c:	42ac      	cmp	r4, r5
    2e4e:	d326      	bcc.n	2e9e <bg_thread_main+0x86>
    2e50:	f000 fb4e 	bl	34f0 <k_sched_unlock>
    2e54:	f7fd fb08 	bl	468 <main>
    2e58:	4a1f      	ldr	r2, [pc, #124]	; (2ed8 <bg_thread_main+0xc0>)
    2e5a:	7b13      	ldrb	r3, [r2, #12]
    2e5c:	f023 0301 	bic.w	r3, r3, #1
    2e60:	7313      	strb	r3, [r2, #12]
    2e62:	b006      	add	sp, #24
    2e64:	bd70      	pop	{r4, r5, r6, pc}
    2e66:	f854 3c0c 	ldr.w	r3, [r4, #-12]
    2e6a:	9305      	str	r3, [sp, #20]
    2e6c:	f854 3c10 	ldr.w	r3, [r4, #-16]
    2e70:	9304      	str	r3, [sp, #16]
    2e72:	f854 3c14 	ldr.w	r3, [r4, #-20]
    2e76:	9303      	str	r3, [sp, #12]
    2e78:	f854 3c18 	ldr.w	r3, [r4, #-24]
    2e7c:	9302      	str	r3, [sp, #8]
    2e7e:	f854 3c1c 	ldr.w	r3, [r4, #-28]
    2e82:	9301      	str	r3, [sp, #4]
    2e84:	f854 3c20 	ldr.w	r3, [r4, #-32]
    2e88:	9300      	str	r3, [sp, #0]
    2e8a:	e954 230a 	ldrd	r2, r3, [r4, #-40]	; 0x28
    2e8e:	e954 010c 	ldrd	r0, r1, [r4, #-48]	; 0x30
    2e92:	f000 f92b 	bl	30ec <z_setup_new_thread>
    2e96:	f854 3c30 	ldr.w	r3, [r4, #-48]
    2e9a:	655e      	str	r6, [r3, #84]	; 0x54
    2e9c:	e7cd      	b.n	2e3a <bg_thread_main+0x22>
    2e9e:	e9d4 230a 	ldrd	r2, r3, [r4, #40]	; 0x28
    2ea2:	f1b3 3fff 	cmp.w	r3, #4294967295	; 0xffffffff
    2ea6:	bf08      	it	eq
    2ea8:	f1b2 3fff 	cmpeq.w	r2, #4294967295	; 0xffffffff
    2eac:	d005      	beq.n	2eba <bg_thread_main+0xa2>
    2eae:	ea52 0103 	orrs.w	r1, r2, r3
    2eb2:	6820      	ldr	r0, [r4, #0]
    2eb4:	d103      	bne.n	2ebe <bg_thread_main+0xa6>
    2eb6:	f001 fdad 	bl	4a14 <z_impl_k_thread_start>
    2eba:	3430      	adds	r4, #48	; 0x30
    2ebc:	e7c6      	b.n	2e4c <bg_thread_main+0x34>
    2ebe:	4631      	mov	r1, r6
    2ec0:	3018      	adds	r0, #24
    2ec2:	f000 fce5 	bl	3890 <z_add_timeout>
    2ec6:	e7f8      	b.n	2eba <bg_thread_main+0xa2>
    2ec8:	200003f5 	.word	0x200003f5
    2ecc:	00004f60 	.word	0x00004f60
    2ed0:	00004f60 	.word	0x00004f60
    2ed4:	00004b21 	.word	0x00004b21
    2ed8:	20000158 	.word	0x20000158

00002edc <z_bss_zero>:
    2edc:	b508      	push	{r3, lr}
    2ede:	4803      	ldr	r0, [pc, #12]	; (2eec <z_bss_zero+0x10>)
    2ee0:	4a03      	ldr	r2, [pc, #12]	; (2ef0 <z_bss_zero+0x14>)
    2ee2:	2100      	movs	r1, #0
    2ee4:	1a12      	subs	r2, r2, r0
    2ee6:	f001 fd7f 	bl	49e8 <z_early_memset>
    2eea:	bd08      	pop	{r3, pc}
    2eec:	200000b0 	.word	0x200000b0
    2ef0:	200003f8 	.word	0x200003f8

00002ef4 <z_init_cpu>:
    2ef4:	2300      	movs	r3, #0
    2ef6:	2201      	movs	r2, #1
    2ef8:	b570      	push	{r4, r5, r6, lr}
    2efa:	b086      	sub	sp, #24
    2efc:	e9cd 2304 	strd	r2, r3, [sp, #16]
    2f00:	220f      	movs	r2, #15
    2f02:	9301      	str	r3, [sp, #4]
    2f04:	e9cd 3202 	strd	r3, r2, [sp, #8]
    2f08:	2314      	movs	r3, #20
    2f0a:	f44f 72a0 	mov.w	r2, #320	; 0x140
    2f0e:	4d0e      	ldr	r5, [pc, #56]	; (2f48 <z_init_cpu+0x54>)
    2f10:	4e0e      	ldr	r6, [pc, #56]	; (2f4c <z_init_cpu+0x58>)
    2f12:	fb03 5500 	mla	r5, r3, r0, r5
    2f16:	490e      	ldr	r1, [pc, #56]	; (2f50 <z_init_cpu+0x5c>)
    2f18:	eb06 16c0 	add.w	r6, r6, r0, lsl #7
    2f1c:	4604      	mov	r4, r0
    2f1e:	fb02 1100 	mla	r1, r2, r0, r1
    2f22:	4b0c      	ldr	r3, [pc, #48]	; (2f54 <z_init_cpu+0x60>)
    2f24:	4630      	mov	r0, r6
    2f26:	9500      	str	r5, [sp, #0]
    2f28:	f000 f8e0 	bl	30ec <z_setup_new_thread>
    2f2c:	7b73      	ldrb	r3, [r6, #13]
    2f2e:	742c      	strb	r4, [r5, #16]
    2f30:	f023 0304 	bic.w	r3, r3, #4
    2f34:	7373      	strb	r3, [r6, #13]
    2f36:	4b08      	ldr	r3, [pc, #32]	; (2f58 <z_init_cpu+0x64>)
    2f38:	3401      	adds	r4, #1
    2f3a:	eb03 23c4 	add.w	r3, r3, r4, lsl #11
    2f3e:	60ee      	str	r6, [r5, #12]
    2f40:	606b      	str	r3, [r5, #4]
    2f42:	b006      	add	sp, #24
    2f44:	bd70      	pop	{r4, r5, r6, pc}
    2f46:	bf00      	nop
    2f48:	200003c0 	.word	0x200003c0
    2f4c:	200000d8 	.word	0x200000d8
    2f50:	20000bf8 	.word	0x20000bf8
    2f54:	000049f3 	.word	0x000049f3
    2f58:	200003f8 	.word	0x200003f8

00002f5c <z_cstart>:
    2f5c:	b5bf      	push	{r0, r1, r2, r3, r4, r5, r7, lr}
    2f5e:	2000      	movs	r0, #0
    2f60:	f7ff ff44 	bl	2dec <z_sys_init_run_level>
    2f64:	4b2c      	ldr	r3, [pc, #176]	; (3018 <z_cstart+0xbc>)
    2f66:	f503 6200 	add.w	r2, r3, #2048	; 0x800
    2f6a:	f382 8808 	msr	MSP, r2
    2f6e:	f383 880a 	msr	MSPLIM, r3
    2f72:	2400      	movs	r4, #0
    2f74:	23e0      	movs	r3, #224	; 0xe0
    2f76:	4d29      	ldr	r5, [pc, #164]	; (301c <z_cstart+0xc0>)
    2f78:	4e29      	ldr	r6, [pc, #164]	; (3020 <z_cstart+0xc4>)
    2f7a:	f885 3022 	strb.w	r3, [r5, #34]	; 0x22
    2f7e:	77ec      	strb	r4, [r5, #31]
    2f80:	762c      	strb	r4, [r5, #24]
    2f82:	766c      	strb	r4, [r5, #25]
    2f84:	76ac      	strb	r4, [r5, #26]
    2f86:	f885 4020 	strb.w	r4, [r5, #32]
    2f8a:	6a6b      	ldr	r3, [r5, #36]	; 0x24
    2f8c:	4f25      	ldr	r7, [pc, #148]	; (3024 <z_cstart+0xc8>)
    2f8e:	f443 23e0 	orr.w	r3, r3, #458752	; 0x70000
    2f92:	626b      	str	r3, [r5, #36]	; 0x24
    2f94:	f885 4023 	strb.w	r4, [r5, #35]	; 0x23
    2f98:	f7fd fd60 	bl	a5c <z_arm_fault_init>
    2f9c:	f7fd fea4 	bl	ce8 <z_arm_cpu_idle_init>
    2fa0:	f04f 33ff 	mov.w	r3, #4294967295	; 0xffffffff
    2fa4:	62ab      	str	r3, [r5, #40]	; 0x28
    2fa6:	62eb      	str	r3, [r5, #44]	; 0x2c
    2fa8:	f7fe f82a 	bl	1000 <z_arm_mpu_init>
    2fac:	f7fd fec0 	bl	d30 <z_arm_configure_static_mpu_regions>
    2fb0:	f240 1201 	movw	r2, #257	; 0x101
    2fb4:	4b1c      	ldr	r3, [pc, #112]	; (3028 <z_cstart+0xcc>)
    2fb6:	4d1d      	ldr	r5, [pc, #116]	; (302c <z_cstart+0xd0>)
    2fb8:	819a      	strh	r2, [r3, #12]
    2fba:	60b3      	str	r3, [r6, #8]
    2fbc:	e9c3 4418 	strd	r4, r4, [r3, #96]	; 0x60
    2fc0:	66dc      	str	r4, [r3, #108]	; 0x6c
    2fc2:	f001 fce2 	bl	498a <z_device_state_init>
    2fc6:	2001      	movs	r0, #1
    2fc8:	f7ff ff10 	bl	2dec <z_sys_init_run_level>
    2fcc:	2002      	movs	r0, #2
    2fce:	f7ff ff0d 	bl	2dec <z_sys_init_run_level>
    2fd2:	f000 fac1 	bl	3558 <z_sched_init>
    2fd6:	4b16      	ldr	r3, [pc, #88]	; (3030 <z_cstart+0xd4>)
    2fd8:	6175      	str	r5, [r6, #20]
    2fda:	9305      	str	r3, [sp, #20]
    2fdc:	2301      	movs	r3, #1
    2fde:	4915      	ldr	r1, [pc, #84]	; (3034 <z_cstart+0xd8>)
    2fe0:	f44f 6280 	mov.w	r2, #1024	; 0x400
    2fe4:	e9cd 4303 	strd	r4, r3, [sp, #12]
    2fe8:	4628      	mov	r0, r5
    2fea:	463b      	mov	r3, r7
    2fec:	e9cd 4401 	strd	r4, r4, [sp, #4]
    2ff0:	9400      	str	r4, [sp, #0]
    2ff2:	f000 f87b 	bl	30ec <z_setup_new_thread>
    2ff6:	4606      	mov	r6, r0
    2ff8:	7b6a      	ldrb	r2, [r5, #13]
    2ffa:	4628      	mov	r0, r5
    2ffc:	f022 0204 	bic.w	r2, r2, #4
    3000:	736a      	strb	r2, [r5, #13]
    3002:	f001 fd43 	bl	4a8c <z_ready_thread>
    3006:	4620      	mov	r0, r4
    3008:	f7ff ff74 	bl	2ef4 <z_init_cpu>
    300c:	463a      	mov	r2, r7
    300e:	4631      	mov	r1, r6
    3010:	4628      	mov	r0, r5
    3012:	f7fd fe45 	bl	ca0 <arch_switch_to_main_thread>
    3016:	bf00      	nop
    3018:	200003f8 	.word	0x200003f8
    301c:	e000ed00 	.word	0xe000ed00
    3020:	200003c0 	.word	0x200003c0
    3024:	00002e19 	.word	0x00002e19
    3028:	200001d8 	.word	0x200001d8
    302c:	20000158 	.word	0x20000158
    3030:	00005422 	.word	0x00005422
    3034:	20000d38 	.word	0x20000d38

00003038 <z_impl_k_sem_give>:
    3038:	b570      	push	{r4, r5, r6, lr}
    303a:	f3ef 8611 	mrs	r6, BASEPRI
    303e:	2320      	movs	r3, #32
    3040:	f383 8812 	msr	BASEPRI_MAX, r3
    3044:	f3bf 8f6f 	isb	sy
    3048:	6804      	ldr	r4, [r0, #0]
    304a:	42a0      	cmp	r0, r4
    304c:	d01a      	beq.n	3084 <z_impl_k_sem_give+0x4c>
    304e:	b1cc      	cbz	r4, 3084 <z_impl_k_sem_give+0x4c>
    3050:	e9d4 3200 	ldrd	r3, r2, [r4]
    3054:	2500      	movs	r5, #0
    3056:	6013      	str	r3, [r2, #0]
    3058:	605a      	str	r2, [r3, #4]
    305a:	7b63      	ldrb	r3, [r4, #13]
    305c:	e9c4 5500 	strd	r5, r5, [r4]
    3060:	f023 0302 	bic.w	r3, r3, #2
    3064:	7363      	strb	r3, [r4, #13]
    3066:	60a5      	str	r5, [r4, #8]
    3068:	f104 0018 	add.w	r0, r4, #24
    306c:	f001 fd7e 	bl	4b6c <z_abort_timeout>
    3070:	4620      	mov	r0, r4
    3072:	67a5      	str	r5, [r4, #120]	; 0x78
    3074:	f001 fd0a 	bl	4a8c <z_ready_thread>
    3078:	4631      	mov	r1, r6
    307a:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    307e:	4807      	ldr	r0, [pc, #28]	; (309c <z_impl_k_sem_give+0x64>)
    3080:	f000 b9de 	b.w	3440 <z_reschedule>
    3084:	e9d0 3202 	ldrd	r3, r2, [r0, #8]
    3088:	429a      	cmp	r2, r3
    308a:	bf18      	it	ne
    308c:	3301      	addne	r3, #1
    308e:	6083      	str	r3, [r0, #8]
    3090:	f386 8811 	msr	BASEPRI, r6
    3094:	f3bf 8f6f 	isb	sy
    3098:	bd70      	pop	{r4, r5, r6, pc}
    309a:	bf00      	nop
    309c:	200003f6 	.word	0x200003f6

000030a0 <z_impl_k_sem_take>:
    30a0:	b513      	push	{r0, r1, r4, lr}
    30a2:	f3ef 8111 	mrs	r1, BASEPRI
    30a6:	2420      	movs	r4, #32
    30a8:	f384 8812 	msr	BASEPRI_MAX, r4
    30ac:	f3bf 8f6f 	isb	sy
    30b0:	6884      	ldr	r4, [r0, #8]
    30b2:	b144      	cbz	r4, 30c6 <z_impl_k_sem_take+0x26>
    30b4:	3c01      	subs	r4, #1
    30b6:	6084      	str	r4, [r0, #8]
    30b8:	f381 8811 	msr	BASEPRI, r1
    30bc:	f3bf 8f6f 	isb	sy
    30c0:	2000      	movs	r0, #0
    30c2:	b002      	add	sp, #8
    30c4:	bd10      	pop	{r4, pc}
    30c6:	ea52 0403 	orrs.w	r4, r2, r3
    30ca:	d106      	bne.n	30da <z_impl_k_sem_take+0x3a>
    30cc:	f381 8811 	msr	BASEPRI, r1
    30d0:	f3bf 8f6f 	isb	sy
    30d4:	f06f 000f 	mvn.w	r0, #15
    30d8:	e7f3      	b.n	30c2 <z_impl_k_sem_take+0x22>
    30da:	e9cd 2300 	strd	r2, r3, [sp]
    30de:	4602      	mov	r2, r0
    30e0:	4801      	ldr	r0, [pc, #4]	; (30e8 <z_impl_k_sem_take+0x48>)
    30e2:	f000 f981 	bl	33e8 <z_pend_curr>
    30e6:	e7ec      	b.n	30c2 <z_impl_k_sem_take+0x22>
    30e8:	200003f6 	.word	0x200003f6

000030ec <z_setup_new_thread>:
    30ec:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    30f0:	4698      	mov	r8, r3
    30f2:	b085      	sub	sp, #20
    30f4:	f100 0358 	add.w	r3, r0, #88	; 0x58
    30f8:	e9c0 3316 	strd	r3, r3, [r0, #88]	; 0x58
    30fc:	9b10      	ldr	r3, [sp, #64]	; 0x40
    30fe:	2600      	movs	r6, #0
    3100:	7303      	strb	r3, [r0, #12]
    3102:	2304      	movs	r3, #4
    3104:	3207      	adds	r2, #7
    3106:	f022 0507 	bic.w	r5, r2, #7
    310a:	7343      	strb	r3, [r0, #13]
    310c:	9b0f      	ldr	r3, [sp, #60]	; 0x3c
    310e:	eb01 0905 	add.w	r9, r1, r5
    3112:	460f      	mov	r7, r1
    3114:	7383      	strb	r3, [r0, #14]
    3116:	4649      	mov	r1, r9
    3118:	e9c0 6606 	strd	r6, r6, [r0, #24]
    311c:	6086      	str	r6, [r0, #8]
    311e:	73c6      	strb	r6, [r0, #15]
    3120:	4604      	mov	r4, r0
    3122:	f7fd fb35 	bl	790 <arch_tls_stack_setup>
    3126:	9b0e      	ldr	r3, [sp, #56]	; 0x38
    3128:	3007      	adds	r0, #7
    312a:	f020 0007 	bic.w	r0, r0, #7
    312e:	66a0      	str	r0, [r4, #104]	; 0x68
    3130:	e9c4 7518 	strd	r7, r5, [r4, #96]	; 0x60
    3134:	9302      	str	r3, [sp, #8]
    3136:	9b0d      	ldr	r3, [sp, #52]	; 0x34
    3138:	eba9 0900 	sub.w	r9, r9, r0
    313c:	9301      	str	r3, [sp, #4]
    313e:	9b0c      	ldr	r3, [sp, #48]	; 0x30
    3140:	464a      	mov	r2, r9
    3142:	9300      	str	r3, [sp, #0]
    3144:	4639      	mov	r1, r7
    3146:	4643      	mov	r3, r8
    3148:	4620      	mov	r0, r4
    314a:	f7fd fd8d 	bl	c68 <arch_new_thread>
    314e:	4b05      	ldr	r3, [pc, #20]	; (3164 <z_setup_new_thread+0x78>)
    3150:	6566      	str	r6, [r4, #84]	; 0x54
    3152:	689b      	ldr	r3, [r3, #8]
    3154:	b103      	cbz	r3, 3158 <z_setup_new_thread+0x6c>
    3156:	6edb      	ldr	r3, [r3, #108]	; 0x6c
    3158:	4648      	mov	r0, r9
    315a:	66e3      	str	r3, [r4, #108]	; 0x6c
    315c:	b005      	add	sp, #20
    315e:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    3162:	bf00      	nop
    3164:	200003c0 	.word	0x200003c0

00003168 <unready_thread>:
    3168:	b538      	push	{r3, r4, r5, lr}
    316a:	f990 200d 	ldrsb.w	r2, [r0, #13]
    316e:	4601      	mov	r1, r0
    3170:	2a00      	cmp	r2, #0
    3172:	7b43      	ldrb	r3, [r0, #13]
    3174:	da04      	bge.n	3180 <unready_thread+0x18>
    3176:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    317a:	7343      	strb	r3, [r0, #13]
    317c:	f001 fc4c 	bl	4a18 <sys_dlist_remove>
    3180:	4d0d      	ldr	r5, [pc, #52]	; (31b8 <unready_thread+0x50>)
    3182:	462a      	mov	r2, r5
    3184:	f852 4f18 	ldr.w	r4, [r2, #24]!
    3188:	68ab      	ldr	r3, [r5, #8]
    318a:	4294      	cmp	r4, r2
    318c:	d000      	beq.n	3190 <unready_thread+0x28>
    318e:	b904      	cbnz	r4, 3192 <unready_thread+0x2a>
    3190:	68ec      	ldr	r4, [r5, #12]
    3192:	428b      	cmp	r3, r1
    3194:	d007      	beq.n	31a6 <unready_thread+0x3e>
    3196:	7b5a      	ldrb	r2, [r3, #13]
    3198:	06d2      	lsls	r2, r2, #27
    319a:	d104      	bne.n	31a6 <unready_thread+0x3e>
    319c:	89da      	ldrh	r2, [r3, #14]
    319e:	2a7f      	cmp	r2, #127	; 0x7f
    31a0:	d901      	bls.n	31a6 <unready_thread+0x3e>
    31a2:	69a2      	ldr	r2, [r4, #24]
    31a4:	b12a      	cbz	r2, 31b2 <unready_thread+0x4a>
    31a6:	42a3      	cmp	r3, r4
    31a8:	d002      	beq.n	31b0 <unready_thread+0x48>
    31aa:	4620      	mov	r0, r4
    31ac:	f000 fab8 	bl	3720 <z_reset_time_slice>
    31b0:	4623      	mov	r3, r4
    31b2:	616b      	str	r3, [r5, #20]
    31b4:	bd38      	pop	{r3, r4, r5, pc}
    31b6:	bf00      	nop
    31b8:	200003c0 	.word	0x200003c0

000031bc <ready_thread>:
    31bc:	b570      	push	{r4, r5, r6, lr}
    31be:	f990 300d 	ldrsb.w	r3, [r0, #13]
    31c2:	7b42      	ldrb	r2, [r0, #13]
    31c4:	2b00      	cmp	r3, #0
    31c6:	db36      	blt.n	3236 <ready_thread+0x7a>
    31c8:	06d1      	lsls	r1, r2, #27
    31ca:	d134      	bne.n	3236 <ready_thread+0x7a>
    31cc:	6983      	ldr	r3, [r0, #24]
    31ce:	2b00      	cmp	r3, #0
    31d0:	d131      	bne.n	3236 <ready_thread+0x7a>
    31d2:	4c1c      	ldr	r4, [pc, #112]	; (3244 <ready_thread+0x88>)
    31d4:	f062 027f 	orn	r2, r2, #127	; 0x7f
    31d8:	7342      	strb	r2, [r0, #13]
    31da:	4622      	mov	r2, r4
    31dc:	f852 1f18 	ldr.w	r1, [r2, #24]!
    31e0:	4291      	cmp	r1, r2
    31e2:	bf18      	it	ne
    31e4:	460b      	movne	r3, r1
    31e6:	69e1      	ldr	r1, [r4, #28]
    31e8:	b923      	cbnz	r3, 31f4 <ready_thread+0x38>
    31ea:	e9c0 2100 	strd	r2, r1, [r0]
    31ee:	6008      	str	r0, [r1, #0]
    31f0:	61e0      	str	r0, [r4, #28]
    31f2:	e00c      	b.n	320e <ready_thread+0x52>
    31f4:	f990 500e 	ldrsb.w	r5, [r0, #14]
    31f8:	f993 600e 	ldrsb.w	r6, [r3, #14]
    31fc:	42b5      	cmp	r5, r6
    31fe:	d01b      	beq.n	3238 <ready_thread+0x7c>
    3200:	42ae      	cmp	r6, r5
    3202:	dd19      	ble.n	3238 <ready_thread+0x7c>
    3204:	6859      	ldr	r1, [r3, #4]
    3206:	e9c0 3100 	strd	r3, r1, [r0]
    320a:	6008      	str	r0, [r1, #0]
    320c:	6058      	str	r0, [r3, #4]
    320e:	69a5      	ldr	r5, [r4, #24]
    3210:	4295      	cmp	r5, r2
    3212:	d000      	beq.n	3216 <ready_thread+0x5a>
    3214:	b905      	cbnz	r5, 3218 <ready_thread+0x5c>
    3216:	68e5      	ldr	r5, [r4, #12]
    3218:	68a3      	ldr	r3, [r4, #8]
    321a:	7b5a      	ldrb	r2, [r3, #13]
    321c:	06d2      	lsls	r2, r2, #27
    321e:	d104      	bne.n	322a <ready_thread+0x6e>
    3220:	89da      	ldrh	r2, [r3, #14]
    3222:	2a7f      	cmp	r2, #127	; 0x7f
    3224:	d901      	bls.n	322a <ready_thread+0x6e>
    3226:	69aa      	ldr	r2, [r5, #24]
    3228:	b152      	cbz	r2, 3240 <ready_thread+0x84>
    322a:	42ab      	cmp	r3, r5
    322c:	d002      	beq.n	3234 <ready_thread+0x78>
    322e:	4628      	mov	r0, r5
    3230:	f000 fa76 	bl	3720 <z_reset_time_slice>
    3234:	6165      	str	r5, [r4, #20]
    3236:	bd70      	pop	{r4, r5, r6, pc}
    3238:	4299      	cmp	r1, r3
    323a:	d0d6      	beq.n	31ea <ready_thread+0x2e>
    323c:	681b      	ldr	r3, [r3, #0]
    323e:	e7d3      	b.n	31e8 <ready_thread+0x2c>
    3240:	6163      	str	r3, [r4, #20]
    3242:	e7f8      	b.n	3236 <ready_thread+0x7a>
    3244:	200003c0 	.word	0x200003c0

00003248 <z_thread_halt>:
    3248:	2a00      	cmp	r2, #0
    324a:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    324e:	bf0c      	ite	eq
    3250:	f04f 0910 	moveq.w	r9, #16
    3254:	f04f 0908 	movne.w	r9, #8
    3258:	7b42      	ldrb	r2, [r0, #13]
    325a:	4604      	mov	r4, r0
    325c:	ea19 0f02 	tst.w	r9, r2
    3260:	460f      	mov	r7, r1
    3262:	d121      	bne.n	32a8 <z_thread_halt+0x60>
    3264:	ea49 0302 	orr.w	r3, r9, r2
    3268:	09d2      	lsrs	r2, r2, #7
    326a:	d12a      	bne.n	32c2 <z_thread_halt+0x7a>
    326c:	7343      	strb	r3, [r0, #13]
    326e:	f1b9 0f08 	cmp.w	r9, #8
    3272:	d02c      	beq.n	32ce <z_thread_halt+0x86>
    3274:	f04f 0800 	mov.w	r8, #0
    3278:	4e34      	ldr	r6, [pc, #208]	; (334c <z_thread_halt+0x104>)
    327a:	4633      	mov	r3, r6
    327c:	f853 5f18 	ldr.w	r5, [r3, #24]!
    3280:	429d      	cmp	r5, r3
    3282:	d000      	beq.n	3286 <z_thread_halt+0x3e>
    3284:	b905      	cbnz	r5, 3288 <z_thread_halt+0x40>
    3286:	68f5      	ldr	r5, [r6, #12]
    3288:	68b3      	ldr	r3, [r6, #8]
    328a:	42ab      	cmp	r3, r5
    328c:	d002      	beq.n	3294 <z_thread_halt+0x4c>
    328e:	4628      	mov	r0, r5
    3290:	f000 fa46 	bl	3720 <z_reset_time_slice>
    3294:	f1b9 0f10 	cmp.w	r9, #16
    3298:	6175      	str	r5, [r6, #20]
    329a:	d144      	bne.n	3326 <z_thread_halt+0xde>
    329c:	f3bf 8f5f 	dmb	sy
    32a0:	7b63      	ldrb	r3, [r4, #13]
    32a2:	f023 0360 	bic.w	r3, r3, #96	; 0x60
    32a6:	7363      	strb	r3, [r4, #13]
    32a8:	4b28      	ldr	r3, [pc, #160]	; (334c <z_thread_halt+0x104>)
    32aa:	689b      	ldr	r3, [r3, #8]
    32ac:	42a3      	cmp	r3, r4
    32ae:	d147      	bne.n	3340 <z_thread_halt+0xf8>
    32b0:	f3ef 8305 	mrs	r3, IPSR
    32b4:	2b00      	cmp	r3, #0
    32b6:	d143      	bne.n	3340 <z_thread_halt+0xf8>
    32b8:	4638      	mov	r0, r7
    32ba:	e8bd 43f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    32be:	f7fd bc15 	b.w	aec <arch_swap>
    32c2:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    32c6:	7343      	strb	r3, [r0, #13]
    32c8:	f001 fba6 	bl	4a18 <sys_dlist_remove>
    32cc:	e7cf      	b.n	326e <z_thread_halt+0x26>
    32ce:	68a3      	ldr	r3, [r4, #8]
    32d0:	b113      	cbz	r3, 32d8 <z_thread_halt+0x90>
    32d2:	4620      	mov	r0, r4
    32d4:	f001 fba8 	bl	4a28 <unpend_thread_no_timeout>
    32d8:	f104 0018 	add.w	r0, r4, #24
    32dc:	f001 fc46 	bl	4b6c <z_abort_timeout>
    32e0:	6da5      	ldr	r5, [r4, #88]	; 0x58
    32e2:	f104 0658 	add.w	r6, r4, #88	; 0x58
    32e6:	42ae      	cmp	r6, r5
    32e8:	d011      	beq.n	330e <z_thread_halt+0xc6>
    32ea:	f04f 0800 	mov.w	r8, #0
    32ee:	b175      	cbz	r5, 330e <z_thread_halt+0xc6>
    32f0:	4628      	mov	r0, r5
    32f2:	f001 fb99 	bl	4a28 <unpend_thread_no_timeout>
    32f6:	f105 0018 	add.w	r0, r5, #24
    32fa:	f001 fc37 	bl	4b6c <z_abort_timeout>
    32fe:	4628      	mov	r0, r5
    3300:	f8c5 8078 	str.w	r8, [r5, #120]	; 0x78
    3304:	f7ff ff5a 	bl	31bc <ready_thread>
    3308:	6da5      	ldr	r5, [r4, #88]	; 0x58
    330a:	42ae      	cmp	r6, r5
    330c:	d1ef      	bne.n	32ee <z_thread_halt+0xa6>
    330e:	4b0f      	ldr	r3, [pc, #60]	; (334c <z_thread_halt+0x104>)
    3310:	689b      	ldr	r3, [r3, #8]
    3312:	429c      	cmp	r4, r3
    3314:	d1ae      	bne.n	3274 <z_thread_halt+0x2c>
    3316:	f3ef 8805 	mrs	r8, IPSR
    331a:	f1b8 0800 	subs.w	r8, r8, #0
    331e:	bf18      	it	ne
    3320:	f04f 0801 	movne.w	r8, #1
    3324:	e7a8      	b.n	3278 <z_thread_halt+0x30>
    3326:	f1b8 0f00 	cmp.w	r8, #0
    332a:	d0b7      	beq.n	329c <z_thread_halt+0x54>
    332c:	f240 1201 	movw	r2, #257	; 0x101
    3330:	4b07      	ldr	r3, [pc, #28]	; (3350 <z_thread_halt+0x108>)
    3332:	819a      	strh	r2, [r3, #12]
    3334:	2200      	movs	r2, #0
    3336:	60b3      	str	r3, [r6, #8]
    3338:	e9c3 2218 	strd	r2, r2, [r3, #96]	; 0x60
    333c:	66da      	str	r2, [r3, #108]	; 0x6c
    333e:	e7ad      	b.n	329c <z_thread_halt+0x54>
    3340:	f387 8811 	msr	BASEPRI, r7
    3344:	f3bf 8f6f 	isb	sy
    3348:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
    334c:	200003c0 	.word	0x200003c0
    3350:	200001d8 	.word	0x200001d8

00003354 <move_thread_to_end_of_prio_q>:
    3354:	b570      	push	{r4, r5, r6, lr}
    3356:	f990 200d 	ldrsb.w	r2, [r0, #13]
    335a:	4601      	mov	r1, r0
    335c:	2a00      	cmp	r2, #0
    335e:	7b43      	ldrb	r3, [r0, #13]
    3360:	da04      	bge.n	336c <move_thread_to_end_of_prio_q+0x18>
    3362:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    3366:	7343      	strb	r3, [r0, #13]
    3368:	f001 fb56 	bl	4a18 <sys_dlist_remove>
    336c:	4c1d      	ldr	r4, [pc, #116]	; (33e4 <move_thread_to_end_of_prio_q+0x90>)
    336e:	7b4b      	ldrb	r3, [r1, #13]
    3370:	4622      	mov	r2, r4
    3372:	f063 037f 	orn	r3, r3, #127	; 0x7f
    3376:	734b      	strb	r3, [r1, #13]
    3378:	f852 3f18 	ldr.w	r3, [r2, #24]!
    337c:	69e0      	ldr	r0, [r4, #28]
    337e:	4293      	cmp	r3, r2
    3380:	bf08      	it	eq
    3382:	2300      	moveq	r3, #0
    3384:	b923      	cbnz	r3, 3390 <move_thread_to_end_of_prio_q+0x3c>
    3386:	e9c1 2000 	strd	r2, r0, [r1]
    338a:	6001      	str	r1, [r0, #0]
    338c:	61e1      	str	r1, [r4, #28]
    338e:	e00c      	b.n	33aa <move_thread_to_end_of_prio_q+0x56>
    3390:	f991 500e 	ldrsb.w	r5, [r1, #14]
    3394:	f993 600e 	ldrsb.w	r6, [r3, #14]
    3398:	42b5      	cmp	r5, r6
    339a:	d01e      	beq.n	33da <move_thread_to_end_of_prio_q+0x86>
    339c:	42ae      	cmp	r6, r5
    339e:	dd1c      	ble.n	33da <move_thread_to_end_of_prio_q+0x86>
    33a0:	6858      	ldr	r0, [r3, #4]
    33a2:	e9c1 3000 	strd	r3, r0, [r1]
    33a6:	6001      	str	r1, [r0, #0]
    33a8:	6059      	str	r1, [r3, #4]
    33aa:	69a5      	ldr	r5, [r4, #24]
    33ac:	68a3      	ldr	r3, [r4, #8]
    33ae:	4295      	cmp	r5, r2
    33b0:	d000      	beq.n	33b4 <move_thread_to_end_of_prio_q+0x60>
    33b2:	b905      	cbnz	r5, 33b6 <move_thread_to_end_of_prio_q+0x62>
    33b4:	68e5      	ldr	r5, [r4, #12]
    33b6:	428b      	cmp	r3, r1
    33b8:	d007      	beq.n	33ca <move_thread_to_end_of_prio_q+0x76>
    33ba:	7b5a      	ldrb	r2, [r3, #13]
    33bc:	06d2      	lsls	r2, r2, #27
    33be:	d104      	bne.n	33ca <move_thread_to_end_of_prio_q+0x76>
    33c0:	89da      	ldrh	r2, [r3, #14]
    33c2:	2a7f      	cmp	r2, #127	; 0x7f
    33c4:	d901      	bls.n	33ca <move_thread_to_end_of_prio_q+0x76>
    33c6:	69aa      	ldr	r2, [r5, #24]
    33c8:	b12a      	cbz	r2, 33d6 <move_thread_to_end_of_prio_q+0x82>
    33ca:	42ab      	cmp	r3, r5
    33cc:	d002      	beq.n	33d4 <move_thread_to_end_of_prio_q+0x80>
    33ce:	4628      	mov	r0, r5
    33d0:	f000 f9a6 	bl	3720 <z_reset_time_slice>
    33d4:	462b      	mov	r3, r5
    33d6:	6163      	str	r3, [r4, #20]
    33d8:	bd70      	pop	{r4, r5, r6, pc}
    33da:	4298      	cmp	r0, r3
    33dc:	d0d3      	beq.n	3386 <move_thread_to_end_of_prio_q+0x32>
    33de:	681b      	ldr	r3, [r3, #0]
    33e0:	e7d0      	b.n	3384 <move_thread_to_end_of_prio_q+0x30>
    33e2:	bf00      	nop
    33e4:	200003c0 	.word	0x200003c0

000033e8 <z_pend_curr>:
    33e8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    33ea:	4b12      	ldr	r3, [pc, #72]	; (3434 <z_pend_curr+0x4c>)
    33ec:	460c      	mov	r4, r1
    33ee:	e9dd 7606 	ldrd	r7, r6, [sp, #24]
    33f2:	4611      	mov	r1, r2
    33f4:	6898      	ldr	r0, [r3, #8]
    33f6:	4a10      	ldr	r2, [pc, #64]	; (3438 <z_pend_curr+0x50>)
    33f8:	6010      	str	r0, [r2, #0]
    33fa:	f3ef 8211 	mrs	r2, BASEPRI
    33fe:	2220      	movs	r2, #32
    3400:	f382 8812 	msr	BASEPRI_MAX, r2
    3404:	f3bf 8f6f 	isb	sy
    3408:	689d      	ldr	r5, [r3, #8]
    340a:	4628      	mov	r0, r5
    340c:	f001 fb16 	bl	4a3c <add_to_waitq_locked>
    3410:	f1b6 3fff 	cmp.w	r6, #4294967295	; 0xffffffff
    3414:	bf08      	it	eq
    3416:	f1b7 3fff 	cmpeq.w	r7, #4294967295	; 0xffffffff
    341a:	d006      	beq.n	342a <z_pend_curr+0x42>
    341c:	463a      	mov	r2, r7
    341e:	4633      	mov	r3, r6
    3420:	4906      	ldr	r1, [pc, #24]	; (343c <z_pend_curr+0x54>)
    3422:	f105 0018 	add.w	r0, r5, #24
    3426:	f000 fa33 	bl	3890 <z_add_timeout>
    342a:	4620      	mov	r0, r4
    342c:	e8bd 40f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, lr}
    3430:	f7fd bb5c 	b.w	aec <arch_swap>
    3434:	200003c0 	.word	0x200003c0
    3438:	200003e0 	.word	0x200003e0
    343c:	00004b21 	.word	0x00004b21

00003440 <z_reschedule>:
    3440:	b949      	cbnz	r1, 3456 <z_reschedule+0x16>
    3442:	f3ef 8005 	mrs	r0, IPSR
    3446:	b930      	cbnz	r0, 3456 <z_reschedule+0x16>
    3448:	4b05      	ldr	r3, [pc, #20]	; (3460 <z_reschedule+0x20>)
    344a:	695a      	ldr	r2, [r3, #20]
    344c:	689b      	ldr	r3, [r3, #8]
    344e:	429a      	cmp	r2, r3
    3450:	d001      	beq.n	3456 <z_reschedule+0x16>
    3452:	f7fd bb4b 	b.w	aec <arch_swap>
    3456:	f381 8811 	msr	BASEPRI, r1
    345a:	f3bf 8f6f 	isb	sy
    345e:	4770      	bx	lr
    3460:	200003c0 	.word	0x200003c0

00003464 <z_sched_start>:
    3464:	b510      	push	{r4, lr}
    3466:	f3ef 8411 	mrs	r4, BASEPRI
    346a:	2220      	movs	r2, #32
    346c:	f382 8812 	msr	BASEPRI_MAX, r2
    3470:	f3bf 8f6f 	isb	sy
    3474:	7b42      	ldrb	r2, [r0, #13]
    3476:	0751      	lsls	r1, r2, #29
    3478:	d404      	bmi.n	3484 <z_sched_start+0x20>
    347a:	f384 8811 	msr	BASEPRI, r4
    347e:	f3bf 8f6f 	isb	sy
    3482:	bd10      	pop	{r4, pc}
    3484:	f022 0204 	bic.w	r2, r2, #4
    3488:	7342      	strb	r2, [r0, #13]
    348a:	f7ff fe97 	bl	31bc <ready_thread>
    348e:	4621      	mov	r1, r4
    3490:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    3494:	4801      	ldr	r0, [pc, #4]	; (349c <z_sched_start+0x38>)
    3496:	f7ff bfd3 	b.w	3440 <z_reschedule>
    349a:	bf00      	nop
    349c:	200003f6 	.word	0x200003f6

000034a0 <z_reschedule_irqlock>:
    34a0:	4603      	mov	r3, r0
    34a2:	b948      	cbnz	r0, 34b8 <z_reschedule_irqlock+0x18>
    34a4:	f3ef 8205 	mrs	r2, IPSR
    34a8:	b932      	cbnz	r2, 34b8 <z_reschedule_irqlock+0x18>
    34aa:	4a06      	ldr	r2, [pc, #24]	; (34c4 <z_reschedule_irqlock+0x24>)
    34ac:	6951      	ldr	r1, [r2, #20]
    34ae:	6892      	ldr	r2, [r2, #8]
    34b0:	4291      	cmp	r1, r2
    34b2:	d001      	beq.n	34b8 <z_reschedule_irqlock+0x18>
    34b4:	f7fd bb1a 	b.w	aec <arch_swap>
    34b8:	f383 8811 	msr	BASEPRI, r3
    34bc:	f3bf 8f6f 	isb	sy
    34c0:	4770      	bx	lr
    34c2:	bf00      	nop
    34c4:	200003c0 	.word	0x200003c0

000034c8 <k_sched_lock>:
    34c8:	f3ef 8111 	mrs	r1, BASEPRI
    34cc:	2320      	movs	r3, #32
    34ce:	f383 8812 	msr	BASEPRI_MAX, r3
    34d2:	f3bf 8f6f 	isb	sy
    34d6:	4b05      	ldr	r3, [pc, #20]	; (34ec <k_sched_lock+0x24>)
    34d8:	689a      	ldr	r2, [r3, #8]
    34da:	7bd3      	ldrb	r3, [r2, #15]
    34dc:	3b01      	subs	r3, #1
    34de:	73d3      	strb	r3, [r2, #15]
    34e0:	f381 8811 	msr	BASEPRI, r1
    34e4:	f3bf 8f6f 	isb	sy
    34e8:	4770      	bx	lr
    34ea:	bf00      	nop
    34ec:	200003c0 	.word	0x200003c0

000034f0 <k_sched_unlock>:
    34f0:	b570      	push	{r4, r5, r6, lr}
    34f2:	f3ef 8611 	mrs	r6, BASEPRI
    34f6:	2320      	movs	r3, #32
    34f8:	f383 8812 	msr	BASEPRI_MAX, r3
    34fc:	f3bf 8f6f 	isb	sy
    3500:	4d14      	ldr	r5, [pc, #80]	; (3554 <k_sched_unlock+0x64>)
    3502:	68ab      	ldr	r3, [r5, #8]
    3504:	7bda      	ldrb	r2, [r3, #15]
    3506:	3201      	adds	r2, #1
    3508:	73da      	strb	r2, [r3, #15]
    350a:	462a      	mov	r2, r5
    350c:	f852 4f18 	ldr.w	r4, [r2, #24]!
    3510:	4294      	cmp	r4, r2
    3512:	d000      	beq.n	3516 <k_sched_unlock+0x26>
    3514:	b904      	cbnz	r4, 3518 <k_sched_unlock+0x28>
    3516:	68ec      	ldr	r4, [r5, #12]
    3518:	7b5a      	ldrb	r2, [r3, #13]
    351a:	06d2      	lsls	r2, r2, #27
    351c:	d104      	bne.n	3528 <k_sched_unlock+0x38>
    351e:	89da      	ldrh	r2, [r3, #14]
    3520:	2a7f      	cmp	r2, #127	; 0x7f
    3522:	d901      	bls.n	3528 <k_sched_unlock+0x38>
    3524:	69a2      	ldr	r2, [r4, #24]
    3526:	b12a      	cbz	r2, 3534 <k_sched_unlock+0x44>
    3528:	42a3      	cmp	r3, r4
    352a:	d002      	beq.n	3532 <k_sched_unlock+0x42>
    352c:	4620      	mov	r0, r4
    352e:	f000 f8f7 	bl	3720 <z_reset_time_slice>
    3532:	4623      	mov	r3, r4
    3534:	616b      	str	r3, [r5, #20]
    3536:	f386 8811 	msr	BASEPRI, r6
    353a:	f3bf 8f6f 	isb	sy
    353e:	f3ef 8011 	mrs	r0, BASEPRI
    3542:	2320      	movs	r3, #32
    3544:	f383 8812 	msr	BASEPRI_MAX, r3
    3548:	f3bf 8f6f 	isb	sy
    354c:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    3550:	f7ff bfa6 	b.w	34a0 <z_reschedule_irqlock>
    3554:	200003c0 	.word	0x200003c0

00003558 <z_sched_init>:
    3558:	4b02      	ldr	r3, [pc, #8]	; (3564 <z_sched_init+0xc>)
    355a:	f103 0218 	add.w	r2, r3, #24
    355e:	e9c3 2206 	strd	r2, r2, [r3, #24]
    3562:	4770      	bx	lr
    3564:	200003c0 	.word	0x200003c0

00003568 <z_impl_k_yield>:
    3568:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    356a:	f3ef 8611 	mrs	r6, BASEPRI
    356e:	2320      	movs	r3, #32
    3570:	f383 8812 	msr	BASEPRI_MAX, r3
    3574:	f3bf 8f6f 	isb	sy
    3578:	4c1d      	ldr	r4, [pc, #116]	; (35f0 <z_impl_k_yield+0x88>)
    357a:	4621      	mov	r1, r4
    357c:	68a0      	ldr	r0, [r4, #8]
    357e:	7b43      	ldrb	r3, [r0, #13]
    3580:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    3584:	7343      	strb	r3, [r0, #13]
    3586:	f001 fa47 	bl	4a18 <sys_dlist_remove>
    358a:	68a3      	ldr	r3, [r4, #8]
    358c:	7b5a      	ldrb	r2, [r3, #13]
    358e:	f062 027f 	orn	r2, r2, #127	; 0x7f
    3592:	735a      	strb	r2, [r3, #13]
    3594:	f851 2f18 	ldr.w	r2, [r1, #24]!
    3598:	69e0      	ldr	r0, [r4, #28]
    359a:	428a      	cmp	r2, r1
    359c:	bf08      	it	eq
    359e:	2200      	moveq	r2, #0
    35a0:	b922      	cbnz	r2, 35ac <z_impl_k_yield+0x44>
    35a2:	e9c3 1000 	strd	r1, r0, [r3]
    35a6:	6003      	str	r3, [r0, #0]
    35a8:	61e3      	str	r3, [r4, #28]
    35aa:	e00c      	b.n	35c6 <z_impl_k_yield+0x5e>
    35ac:	f993 500e 	ldrsb.w	r5, [r3, #14]
    35b0:	f992 700e 	ldrsb.w	r7, [r2, #14]
    35b4:	42bd      	cmp	r5, r7
    35b6:	d017      	beq.n	35e8 <z_impl_k_yield+0x80>
    35b8:	42af      	cmp	r7, r5
    35ba:	dd15      	ble.n	35e8 <z_impl_k_yield+0x80>
    35bc:	6850      	ldr	r0, [r2, #4]
    35be:	e9c3 2000 	strd	r2, r0, [r3]
    35c2:	6003      	str	r3, [r0, #0]
    35c4:	6053      	str	r3, [r2, #4]
    35c6:	69a5      	ldr	r5, [r4, #24]
    35c8:	428d      	cmp	r5, r1
    35ca:	d000      	beq.n	35ce <z_impl_k_yield+0x66>
    35cc:	b905      	cbnz	r5, 35d0 <z_impl_k_yield+0x68>
    35ce:	68e5      	ldr	r5, [r4, #12]
    35d0:	68a3      	ldr	r3, [r4, #8]
    35d2:	429d      	cmp	r5, r3
    35d4:	d002      	beq.n	35dc <z_impl_k_yield+0x74>
    35d6:	4628      	mov	r0, r5
    35d8:	f000 f8a2 	bl	3720 <z_reset_time_slice>
    35dc:	6165      	str	r5, [r4, #20]
    35de:	4630      	mov	r0, r6
    35e0:	e8bd 40f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, lr}
    35e4:	f7fd ba82 	b.w	aec <arch_swap>
    35e8:	4282      	cmp	r2, r0
    35ea:	d0da      	beq.n	35a2 <z_impl_k_yield+0x3a>
    35ec:	6812      	ldr	r2, [r2, #0]
    35ee:	e7d7      	b.n	35a0 <z_impl_k_yield+0x38>
    35f0:	200003c0 	.word	0x200003c0

000035f4 <z_tick_sleep>:
    35f4:	ea50 0301 	orrs.w	r3, r0, r1
    35f8:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    35fc:	4605      	mov	r5, r0
    35fe:	460e      	mov	r6, r1
    3600:	d103      	bne.n	360a <z_tick_sleep+0x16>
    3602:	f7ff ffb1 	bl	3568 <z_impl_k_yield>
    3606:	2000      	movs	r0, #0
    3608:	e02b      	b.n	3662 <z_tick_sleep+0x6e>
    360a:	1c83      	adds	r3, r0, #2
    360c:	f171 33ff 	sbcs.w	r3, r1, #4294967295	; 0xffffffff
    3610:	db29      	blt.n	3666 <z_tick_sleep+0x72>
    3612:	f001 fac0 	bl	4b96 <sys_clock_tick_get_32>
    3616:	182c      	adds	r4, r5, r0
    3618:	f3ef 8811 	mrs	r8, BASEPRI
    361c:	2320      	movs	r3, #32
    361e:	f383 8812 	msr	BASEPRI_MAX, r3
    3622:	f3bf 8f6f 	isb	sy
    3626:	4f12      	ldr	r7, [pc, #72]	; (3670 <z_tick_sleep+0x7c>)
    3628:	4b12      	ldr	r3, [pc, #72]	; (3674 <z_tick_sleep+0x80>)
    362a:	68b8      	ldr	r0, [r7, #8]
    362c:	6018      	str	r0, [r3, #0]
    362e:	f7ff fd9b 	bl	3168 <unready_thread>
    3632:	68b8      	ldr	r0, [r7, #8]
    3634:	4910      	ldr	r1, [pc, #64]	; (3678 <z_tick_sleep+0x84>)
    3636:	462a      	mov	r2, r5
    3638:	4633      	mov	r3, r6
    363a:	3018      	adds	r0, #24
    363c:	f000 f928 	bl	3890 <z_add_timeout>
    3640:	68ba      	ldr	r2, [r7, #8]
    3642:	4640      	mov	r0, r8
    3644:	7b53      	ldrb	r3, [r2, #13]
    3646:	f043 0310 	orr.w	r3, r3, #16
    364a:	7353      	strb	r3, [r2, #13]
    364c:	f7fd fa4e 	bl	aec <arch_swap>
    3650:	f001 faa1 	bl	4b96 <sys_clock_tick_get_32>
    3654:	1a20      	subs	r0, r4, r0
    3656:	eb63 0303 	sbc.w	r3, r3, r3
    365a:	2801      	cmp	r0, #1
    365c:	f173 0300 	sbcs.w	r3, r3, #0
    3660:	dbd1      	blt.n	3606 <z_tick_sleep+0x12>
    3662:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    3666:	f06f 0401 	mvn.w	r4, #1
    366a:	1a24      	subs	r4, r4, r0
    366c:	e7d4      	b.n	3618 <z_tick_sleep+0x24>
    366e:	bf00      	nop
    3670:	200003c0 	.word	0x200003c0
    3674:	200003e0 	.word	0x200003e0
    3678:	00004b21 	.word	0x00004b21

0000367c <z_impl_k_sleep>:
    367c:	f1b1 3fff 	cmp.w	r1, #4294967295	; 0xffffffff
    3680:	bf08      	it	eq
    3682:	f1b0 3fff 	cmpeq.w	r0, #4294967295	; 0xffffffff
    3686:	b508      	push	{r3, lr}
    3688:	d106      	bne.n	3698 <z_impl_k_sleep+0x1c>
    368a:	4b0a      	ldr	r3, [pc, #40]	; (36b4 <z_impl_k_sleep+0x38>)
    368c:	6898      	ldr	r0, [r3, #8]
    368e:	f001 fa0c 	bl	4aaa <z_impl_k_thread_suspend>
    3692:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    3696:	bd08      	pop	{r3, pc}
    3698:	f7ff ffac 	bl	35f4 <z_tick_sleep>
    369c:	f44f 717a 	mov.w	r1, #1000	; 0x3e8
    36a0:	f647 73ff 	movw	r3, #32767	; 0x7fff
    36a4:	2200      	movs	r2, #0
    36a6:	fbc0 3201 	smlal	r3, r2, r0, r1
    36aa:	0bd8      	lsrs	r0, r3, #15
    36ac:	ea40 4042 	orr.w	r0, r0, r2, lsl #17
    36b0:	e7f1      	b.n	3696 <z_impl_k_sleep+0x1a>
    36b2:	bf00      	nop
    36b4:	200003c0 	.word	0x200003c0

000036b8 <z_impl_k_sched_current_thread_query>:
    36b8:	4b01      	ldr	r3, [pc, #4]	; (36c0 <z_impl_k_sched_current_thread_query+0x8>)
    36ba:	6898      	ldr	r0, [r3, #8]
    36bc:	4770      	bx	lr
    36be:	bf00      	nop
    36c0:	200003c0 	.word	0x200003c0

000036c4 <slice_timeout>:
    36c4:	2201      	movs	r2, #1
    36c6:	4b04      	ldr	r3, [pc, #16]	; (36d8 <slice_timeout+0x14>)
    36c8:	1ac0      	subs	r0, r0, r3
    36ca:	4b04      	ldr	r3, [pc, #16]	; (36dc <slice_timeout+0x18>)
    36cc:	10c0      	asrs	r0, r0, #3
    36ce:	4358      	muls	r0, r3
    36d0:	4b03      	ldr	r3, [pc, #12]	; (36e0 <slice_timeout+0x1c>)
    36d2:	541a      	strb	r2, [r3, r0]
    36d4:	4770      	bx	lr
    36d6:	bf00      	nop
    36d8:	20000258 	.word	0x20000258
    36dc:	aaaaaaab 	.word	0xaaaaaaab
    36e0:	200003f6 	.word	0x200003f6

000036e4 <thread_is_sliceable>:
    36e4:	89c3      	ldrh	r3, [r0, #14]
    36e6:	2b7f      	cmp	r3, #127	; 0x7f
    36e8:	d812      	bhi.n	3710 <thread_is_sliceable+0x2c>
    36ea:	4b0a      	ldr	r3, [pc, #40]	; (3714 <thread_is_sliceable+0x30>)
    36ec:	681b      	ldr	r3, [r3, #0]
    36ee:	b163      	cbz	r3, 370a <thread_is_sliceable+0x26>
    36f0:	4b09      	ldr	r3, [pc, #36]	; (3718 <thread_is_sliceable+0x34>)
    36f2:	f990 200e 	ldrsb.w	r2, [r0, #14]
    36f6:	681b      	ldr	r3, [r3, #0]
    36f8:	429a      	cmp	r2, r3
    36fa:	db09      	blt.n	3710 <thread_is_sliceable+0x2c>
    36fc:	7b43      	ldrb	r3, [r0, #13]
    36fe:	06db      	lsls	r3, r3, #27
    3700:	d106      	bne.n	3710 <thread_is_sliceable+0x2c>
    3702:	4b06      	ldr	r3, [pc, #24]	; (371c <thread_is_sliceable+0x38>)
    3704:	1ac3      	subs	r3, r0, r3
    3706:	bf18      	it	ne
    3708:	2301      	movne	r3, #1
    370a:	f003 0001 	and.w	r0, r3, #1
    370e:	4770      	bx	lr
    3710:	2300      	movs	r3, #0
    3712:	e7fa      	b.n	370a <thread_is_sliceable+0x26>
    3714:	200003e8 	.word	0x200003e8
    3718:	200003e4 	.word	0x200003e4
    371c:	200000d8 	.word	0x200000d8

00003720 <z_reset_time_slice>:
    3720:	b570      	push	{r4, r5, r6, lr}
    3722:	4b0e      	ldr	r3, [pc, #56]	; (375c <z_reset_time_slice+0x3c>)
    3724:	4c0e      	ldr	r4, [pc, #56]	; (3760 <z_reset_time_slice+0x40>)
    3726:	7c1e      	ldrb	r6, [r3, #16]
    3728:	4605      	mov	r5, r0
    372a:	eb06 0346 	add.w	r3, r6, r6, lsl #1
    372e:	eb04 04c3 	add.w	r4, r4, r3, lsl #3
    3732:	4620      	mov	r0, r4
    3734:	f001 fa1a 	bl	4b6c <z_abort_timeout>
    3738:	2200      	movs	r2, #0
    373a:	4b0a      	ldr	r3, [pc, #40]	; (3764 <z_reset_time_slice+0x44>)
    373c:	4628      	mov	r0, r5
    373e:	559a      	strb	r2, [r3, r6]
    3740:	f7ff ffd0 	bl	36e4 <thread_is_sliceable>
    3744:	b148      	cbz	r0, 375a <z_reset_time_slice+0x3a>
    3746:	4b08      	ldr	r3, [pc, #32]	; (3768 <z_reset_time_slice+0x48>)
    3748:	4620      	mov	r0, r4
    374a:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    374e:	681a      	ldr	r2, [r3, #0]
    3750:	4906      	ldr	r1, [pc, #24]	; (376c <z_reset_time_slice+0x4c>)
    3752:	3a01      	subs	r2, #1
    3754:	17d3      	asrs	r3, r2, #31
    3756:	f000 b89b 	b.w	3890 <z_add_timeout>
    375a:	bd70      	pop	{r4, r5, r6, pc}
    375c:	200003c0 	.word	0x200003c0
    3760:	20000258 	.word	0x20000258
    3764:	200003f6 	.word	0x200003f6
    3768:	200003e8 	.word	0x200003e8
    376c:	000036c5 	.word	0x000036c5

00003770 <z_time_slice>:
    3770:	b538      	push	{r3, r4, r5, lr}
    3772:	f3ef 8511 	mrs	r5, BASEPRI
    3776:	2320      	movs	r3, #32
    3778:	f383 8812 	msr	BASEPRI_MAX, r3
    377c:	f3bf 8f6f 	isb	sy
    3780:	4b10      	ldr	r3, [pc, #64]	; (37c4 <z_time_slice+0x54>)
    3782:	4a11      	ldr	r2, [pc, #68]	; (37c8 <z_time_slice+0x58>)
    3784:	689c      	ldr	r4, [r3, #8]
    3786:	6810      	ldr	r0, [r2, #0]
    3788:	42a0      	cmp	r0, r4
    378a:	d106      	bne.n	379a <z_time_slice+0x2a>
    378c:	f7ff ffc8 	bl	3720 <z_reset_time_slice>
    3790:	f385 8811 	msr	BASEPRI, r5
    3794:	f3bf 8f6f 	isb	sy
    3798:	bd38      	pop	{r3, r4, r5, pc}
    379a:	2100      	movs	r1, #0
    379c:	7c1b      	ldrb	r3, [r3, #16]
    379e:	6011      	str	r1, [r2, #0]
    37a0:	4a0a      	ldr	r2, [pc, #40]	; (37cc <z_time_slice+0x5c>)
    37a2:	5cd3      	ldrb	r3, [r2, r3]
    37a4:	2b00      	cmp	r3, #0
    37a6:	d0f3      	beq.n	3790 <z_time_slice+0x20>
    37a8:	4620      	mov	r0, r4
    37aa:	f7ff ff9b 	bl	36e4 <thread_is_sliceable>
    37ae:	2800      	cmp	r0, #0
    37b0:	d0ee      	beq.n	3790 <z_time_slice+0x20>
    37b2:	7b63      	ldrb	r3, [r4, #13]
    37b4:	06db      	lsls	r3, r3, #27
    37b6:	d102      	bne.n	37be <z_time_slice+0x4e>
    37b8:	4620      	mov	r0, r4
    37ba:	f7ff fdcb 	bl	3354 <move_thread_to_end_of_prio_q>
    37be:	4620      	mov	r0, r4
    37c0:	e7e4      	b.n	378c <z_time_slice+0x1c>
    37c2:	bf00      	nop
    37c4:	200003c0 	.word	0x200003c0
    37c8:	200003e0 	.word	0x200003e0
    37cc:	200003f6 	.word	0x200003f6

000037d0 <z_data_copy>:
    37d0:	b508      	push	{r3, lr}
    37d2:	4806      	ldr	r0, [pc, #24]	; (37ec <z_data_copy+0x1c>)
    37d4:	4a06      	ldr	r2, [pc, #24]	; (37f0 <z_data_copy+0x20>)
    37d6:	4907      	ldr	r1, [pc, #28]	; (37f4 <z_data_copy+0x24>)
    37d8:	1a12      	subs	r2, r2, r0
    37da:	f001 f907 	bl	49ec <z_early_memcpy>
    37de:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
    37e2:	4a05      	ldr	r2, [pc, #20]	; (37f8 <z_data_copy+0x28>)
    37e4:	4905      	ldr	r1, [pc, #20]	; (37fc <z_data_copy+0x2c>)
    37e6:	4806      	ldr	r0, [pc, #24]	; (3800 <z_data_copy+0x30>)
    37e8:	f001 b900 	b.w	49ec <z_early_memcpy>
    37ec:	20000000 	.word	0x20000000
    37f0:	200000b0 	.word	0x200000b0
    37f4:	00005464 	.word	0x00005464
    37f8:	00000000 	.word	0x00000000
    37fc:	00005464 	.word	0x00005464
    3800:	20000000 	.word	0x20000000

00003804 <elapsed>:
    3804:	4b03      	ldr	r3, [pc, #12]	; (3814 <elapsed+0x10>)
    3806:	681b      	ldr	r3, [r3, #0]
    3808:	b90b      	cbnz	r3, 380e <elapsed+0xa>
    380a:	f7fe bcb7 	b.w	217c <sys_clock_elapsed>
    380e:	2000      	movs	r0, #0
    3810:	4770      	bx	lr
    3812:	bf00      	nop
    3814:	200003ec 	.word	0x200003ec

00003818 <remove_timeout>:
    3818:	b530      	push	{r4, r5, lr}
    381a:	b170      	cbz	r0, 383a <remove_timeout+0x22>
    381c:	4b0b      	ldr	r3, [pc, #44]	; (384c <remove_timeout+0x34>)
    381e:	685b      	ldr	r3, [r3, #4]
    3820:	4298      	cmp	r0, r3
    3822:	d00a      	beq.n	383a <remove_timeout+0x22>
    3824:	6803      	ldr	r3, [r0, #0]
    3826:	b143      	cbz	r3, 383a <remove_timeout+0x22>
    3828:	e9d3 2104 	ldrd	r2, r1, [r3, #16]
    382c:	e9d0 4504 	ldrd	r4, r5, [r0, #16]
    3830:	1912      	adds	r2, r2, r4
    3832:	eb41 0105 	adc.w	r1, r1, r5
    3836:	e9c3 2104 	strd	r2, r1, [r3, #16]
    383a:	e9d0 3200 	ldrd	r3, r2, [r0]
    383e:	6013      	str	r3, [r2, #0]
    3840:	605a      	str	r2, [r3, #4]
    3842:	2300      	movs	r3, #0
    3844:	e9c0 3300 	strd	r3, r3, [r0]
    3848:	bd30      	pop	{r4, r5, pc}
    384a:	bf00      	nop
    384c:	200000a0 	.word	0x200000a0

00003850 <next_timeout>:
    3850:	b510      	push	{r4, lr}
    3852:	4b0e      	ldr	r3, [pc, #56]	; (388c <next_timeout+0x3c>)
    3854:	681c      	ldr	r4, [r3, #0]
    3856:	429c      	cmp	r4, r3
    3858:	d104      	bne.n	3864 <next_timeout+0x14>
    385a:	f7ff ffd3 	bl	3804 <elapsed>
    385e:	f06f 4000 	mvn.w	r0, #2147483648	; 0x80000000
    3862:	bd10      	pop	{r4, pc}
    3864:	f7ff ffce 	bl	3804 <elapsed>
    3868:	2c00      	cmp	r4, #0
    386a:	d0f8      	beq.n	385e <next_timeout+0xe>
    386c:	e9d4 3204 	ldrd	r3, r2, [r4, #16]
    3870:	1a1b      	subs	r3, r3, r0
    3872:	eb62 72e0 	sbc.w	r2, r2, r0, asr #31
    3876:	f1b3 4f00 	cmp.w	r3, #2147483648	; 0x80000000
    387a:	f172 0100 	sbcs.w	r1, r2, #0
    387e:	daee      	bge.n	385e <next_timeout+0xe>
    3880:	2a00      	cmp	r2, #0
    3882:	bfac      	ite	ge
    3884:	4618      	movge	r0, r3
    3886:	2000      	movlt	r0, #0
    3888:	e7eb      	b.n	3862 <next_timeout+0x12>
    388a:	bf00      	nop
    388c:	200000a0 	.word	0x200000a0

00003890 <z_add_timeout>:
    3890:	f1b3 3fff 	cmp.w	r3, #4294967295	; 0xffffffff
    3894:	bf08      	it	eq
    3896:	f1b2 3fff 	cmpeq.w	r2, #4294967295	; 0xffffffff
    389a:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    389c:	4604      	mov	r4, r0
    389e:	461d      	mov	r5, r3
    38a0:	4616      	mov	r6, r2
    38a2:	d05e      	beq.n	3962 <z_add_timeout+0xd2>
    38a4:	6081      	str	r1, [r0, #8]
    38a6:	f3ef 8711 	mrs	r7, BASEPRI
    38aa:	2320      	movs	r3, #32
    38ac:	f383 8812 	msr	BASEPRI_MAX, r3
    38b0:	f3bf 8f6f 	isb	sy
    38b4:	3201      	adds	r2, #1
    38b6:	f175 33ff 	sbcs.w	r3, r5, #4294967295	; 0xffffffff
    38ba:	da24      	bge.n	3906 <z_add_timeout+0x76>
    38bc:	f06f 0301 	mvn.w	r3, #1
    38c0:	492d      	ldr	r1, [pc, #180]	; (3978 <z_add_timeout+0xe8>)
    38c2:	e9d1 2000 	ldrd	r2, r0, [r1]
    38c6:	1a9b      	subs	r3, r3, r2
    38c8:	f04f 32ff 	mov.w	r2, #4294967295	; 0xffffffff
    38cc:	eb62 0000 	sbc.w	r0, r2, r0
    38d0:	1b9e      	subs	r6, r3, r6
    38d2:	eb60 0005 	sbc.w	r0, r0, r5
    38d6:	2e01      	cmp	r6, #1
    38d8:	f170 0300 	sbcs.w	r3, r0, #0
    38dc:	da01      	bge.n	38e2 <z_add_timeout+0x52>
    38de:	2601      	movs	r6, #1
    38e0:	2000      	movs	r0, #0
    38e2:	e9c4 6004 	strd	r6, r0, [r4, #16]
    38e6:	4e25      	ldr	r6, [pc, #148]	; (397c <z_add_timeout+0xec>)
    38e8:	f8d6 c000 	ldr.w	ip, [r6]
    38ec:	6875      	ldr	r5, [r6, #4]
    38ee:	45b4      	cmp	ip, r6
    38f0:	bf08      	it	eq
    38f2:	f04f 0c00 	moveq.w	ip, #0
    38f6:	f1bc 0f00 	cmp.w	ip, #0
    38fa:	d10d      	bne.n	3918 <z_add_timeout+0x88>
    38fc:	e9c4 6500 	strd	r6, r5, [r4]
    3900:	602c      	str	r4, [r5, #0]
    3902:	6074      	str	r4, [r6, #4]
    3904:	e01c      	b.n	3940 <z_add_timeout+0xb0>
    3906:	f7ff ff7d 	bl	3804 <elapsed>
    390a:	3601      	adds	r6, #1
    390c:	f145 0500 	adc.w	r5, r5, #0
    3910:	1836      	adds	r6, r6, r0
    3912:	eb45 70e0 	adc.w	r0, r5, r0, asr #31
    3916:	e7e4      	b.n	38e2 <z_add_timeout+0x52>
    3918:	e9dc 2004 	ldrd	r2, r0, [ip, #16]
    391c:	e9d4 3104 	ldrd	r3, r1, [r4, #16]
    3920:	4293      	cmp	r3, r2
    3922:	eb71 0e00 	sbcs.w	lr, r1, r0
    3926:	da1d      	bge.n	3964 <z_add_timeout+0xd4>
    3928:	1ad2      	subs	r2, r2, r3
    392a:	f8dc 3004 	ldr.w	r3, [ip, #4]
    392e:	eb60 0001 	sbc.w	r0, r0, r1
    3932:	e9cc 2004 	strd	r2, r0, [ip, #16]
    3936:	e9c4 c300 	strd	ip, r3, [r4]
    393a:	601c      	str	r4, [r3, #0]
    393c:	f8cc 4004 	str.w	r4, [ip, #4]
    3940:	6833      	ldr	r3, [r6, #0]
    3942:	42b3      	cmp	r3, r6
    3944:	d009      	beq.n	395a <z_add_timeout+0xca>
    3946:	429c      	cmp	r4, r3
    3948:	d107      	bne.n	395a <z_add_timeout+0xca>
    394a:	4b0d      	ldr	r3, [pc, #52]	; (3980 <z_add_timeout+0xf0>)
    394c:	681c      	ldr	r4, [r3, #0]
    394e:	b924      	cbnz	r4, 395a <z_add_timeout+0xca>
    3950:	f7ff ff7e 	bl	3850 <next_timeout>
    3954:	4621      	mov	r1, r4
    3956:	f7fe fbe3 	bl	2120 <sys_clock_set_timeout>
    395a:	f387 8811 	msr	BASEPRI, r7
    395e:	f3bf 8f6f 	isb	sy
    3962:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    3964:	1a9b      	subs	r3, r3, r2
    3966:	eb61 0100 	sbc.w	r1, r1, r0
    396a:	45ac      	cmp	ip, r5
    396c:	e9c4 3104 	strd	r3, r1, [r4, #16]
    3970:	d0c4      	beq.n	38fc <z_add_timeout+0x6c>
    3972:	f8dc c000 	ldr.w	ip, [ip]
    3976:	e7be      	b.n	38f6 <z_add_timeout+0x66>
    3978:	20000270 	.word	0x20000270
    397c:	200000a0 	.word	0x200000a0
    3980:	200003ec 	.word	0x200003ec

00003984 <sys_clock_announce>:
    3984:	e92d 4ff8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
    3988:	f3ef 8c11 	mrs	ip, BASEPRI
    398c:	2320      	movs	r3, #32
    398e:	f383 8812 	msr	BASEPRI_MAX, r3
    3992:	f3bf 8f6f 	isb	sy
    3996:	f8df a0b0 	ldr.w	sl, [pc, #176]	; 3a48 <sys_clock_announce+0xc4>
    399a:	f8df 90b0 	ldr.w	r9, [pc, #176]	; 3a4c <sys_clock_announce+0xc8>
    399e:	2400      	movs	r4, #0
    39a0:	f8c9 0000 	str.w	r0, [r9]
    39a4:	f8da 0000 	ldr.w	r0, [sl]
    39a8:	2500      	movs	r5, #0
    39aa:	4550      	cmp	r0, sl
    39ac:	bf08      	it	eq
    39ae:	2000      	moveq	r0, #0
    39b0:	4f27      	ldr	r7, [pc, #156]	; (3a50 <sys_clock_announce+0xcc>)
    39b2:	46e0      	mov	r8, ip
    39b4:	e9d7 2100 	ldrd	r2, r1, [r7]
    39b8:	f8d9 3000 	ldr.w	r3, [r9]
    39bc:	b378      	cbz	r0, 3a1e <sys_clock_announce+0x9a>
    39be:	e9d0 6c04 	ldrd	r6, ip, [r0, #16]
    39c2:	ea4f 7ee3 	mov.w	lr, r3, asr #31
    39c6:	42b3      	cmp	r3, r6
    39c8:	eb7e 0b0c 	sbcs.w	fp, lr, ip
    39cc:	da05      	bge.n	39da <sys_clock_announce+0x56>
    39ce:	1af6      	subs	r6, r6, r3
    39d0:	eb6c 040e 	sbc.w	r4, ip, lr
    39d4:	e9c0 6404 	strd	r6, r4, [r0, #16]
    39d8:	e021      	b.n	3a1e <sys_clock_announce+0x9a>
    39da:	18b2      	adds	r2, r6, r2
    39dc:	eb41 71e6 	adc.w	r1, r1, r6, asr #31
    39e0:	e9c0 4504 	strd	r4, r5, [r0, #16]
    39e4:	e9c7 2100 	strd	r2, r1, [r7]
    39e8:	f7ff ff16 	bl	3818 <remove_timeout>
    39ec:	f388 8811 	msr	BASEPRI, r8
    39f0:	f3bf 8f6f 	isb	sy
    39f4:	6883      	ldr	r3, [r0, #8]
    39f6:	4798      	blx	r3
    39f8:	f3ef 8811 	mrs	r8, BASEPRI
    39fc:	2320      	movs	r3, #32
    39fe:	f383 8812 	msr	BASEPRI_MAX, r3
    3a02:	f3bf 8f6f 	isb	sy
    3a06:	f8d9 3000 	ldr.w	r3, [r9]
    3a0a:	f8da 0000 	ldr.w	r0, [sl]
    3a0e:	1b9b      	subs	r3, r3, r6
    3a10:	4550      	cmp	r0, sl
    3a12:	46c4      	mov	ip, r8
    3a14:	f8c9 3000 	str.w	r3, [r9]
    3a18:	d1cb      	bne.n	39b2 <sys_clock_announce+0x2e>
    3a1a:	e9d7 2100 	ldrd	r2, r1, [r7]
    3a1e:	2400      	movs	r4, #0
    3a20:	189a      	adds	r2, r3, r2
    3a22:	eb41 73e3 	adc.w	r3, r1, r3, asr #31
    3a26:	e9c7 2300 	strd	r2, r3, [r7]
    3a2a:	f8c9 4000 	str.w	r4, [r9]
    3a2e:	f7ff ff0f 	bl	3850 <next_timeout>
    3a32:	4621      	mov	r1, r4
    3a34:	f7fe fb74 	bl	2120 <sys_clock_set_timeout>
    3a38:	f388 8811 	msr	BASEPRI, r8
    3a3c:	f3bf 8f6f 	isb	sy
    3a40:	e8bd 4ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
    3a44:	f7ff be94 	b.w	3770 <z_time_slice>
    3a48:	200000a0 	.word	0x200000a0
    3a4c:	200003ec 	.word	0x200003ec
    3a50:	20000270 	.word	0x20000270

00003a54 <sys_clock_tick_get>:
    3a54:	b510      	push	{r4, lr}
    3a56:	f3ef 8411 	mrs	r4, BASEPRI
    3a5a:	2320      	movs	r3, #32
    3a5c:	f383 8812 	msr	BASEPRI_MAX, r3
    3a60:	f3bf 8f6f 	isb	sy
    3a64:	f7ff fece 	bl	3804 <elapsed>
    3a68:	4603      	mov	r3, r0
    3a6a:	4a05      	ldr	r2, [pc, #20]	; (3a80 <sys_clock_tick_get+0x2c>)
    3a6c:	e9d2 0100 	ldrd	r0, r1, [r2]
    3a70:	1818      	adds	r0, r3, r0
    3a72:	eb41 71e3 	adc.w	r1, r1, r3, asr #31
    3a76:	f384 8811 	msr	BASEPRI, r4
    3a7a:	f3bf 8f6f 	isb	sy
    3a7e:	bd10      	pop	{r4, pc}
    3a80:	20000270 	.word	0x20000270

00003a84 <boot_banner>:
    3a84:	4801      	ldr	r0, [pc, #4]	; (3a8c <boot_banner+0x8>)
    3a86:	f000 bb87 	b.w	4198 <printk>
    3a8a:	bf00      	nop
    3a8c:	00005427 	.word	0x00005427

00003a90 <printf>:
    3a90:	b40f      	push	{r0, r1, r2, r3}
    3a92:	b507      	push	{r0, r1, r2, lr}
    3a94:	aa04      	add	r2, sp, #16
    3a96:	4b06      	ldr	r3, [pc, #24]	; (3ab0 <printf+0x20>)
    3a98:	f852 1b04 	ldr.w	r1, [r2], #4
    3a9c:	6818      	ldr	r0, [r3, #0]
    3a9e:	9201      	str	r2, [sp, #4]
    3aa0:	f000 f828 	bl	3af4 <__l_vfprintf>
    3aa4:	b003      	add	sp, #12
    3aa6:	f85d eb04 	ldr.w	lr, [sp], #4
    3aaa:	b004      	add	sp, #16
    3aac:	4770      	bx	lr
    3aae:	bf00      	nop
    3ab0:	00004fac 	.word	0x00004fac

00003ab4 <puts>:
    3ab4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    3ab6:	4b0e      	ldr	r3, [pc, #56]	; (3af0 <puts+0x3c>)
    3ab8:	4606      	mov	r6, r0
    3aba:	681d      	ldr	r5, [r3, #0]
    3abc:	78ab      	ldrb	r3, [r5, #2]
    3abe:	079b      	lsls	r3, r3, #30
    3ac0:	d512      	bpl.n	3ae8 <puts+0x34>
    3ac2:	686f      	ldr	r7, [r5, #4]
    3ac4:	f816 4b01 	ldrb.w	r4, [r6], #1
    3ac8:	4629      	mov	r1, r5
    3aca:	b92c      	cbnz	r4, 3ad8 <puts+0x24>
    3acc:	200a      	movs	r0, #10
    3ace:	47b8      	blx	r7
    3ad0:	2800      	cmp	r0, #0
    3ad2:	db05      	blt.n	3ae0 <puts+0x2c>
    3ad4:	4620      	mov	r0, r4
    3ad6:	e009      	b.n	3aec <puts+0x38>
    3ad8:	4620      	mov	r0, r4
    3ada:	47b8      	blx	r7
    3adc:	2800      	cmp	r0, #0
    3ade:	daf1      	bge.n	3ac4 <puts+0x10>
    3ae0:	78ab      	ldrb	r3, [r5, #2]
    3ae2:	f043 0304 	orr.w	r3, r3, #4
    3ae6:	70ab      	strb	r3, [r5, #2]
    3ae8:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    3aec:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    3aee:	bf00      	nop
    3af0:	00004fac 	.word	0x00004fac

00003af4 <__l_vfprintf>:
    3af4:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    3af8:	6843      	ldr	r3, [r0, #4]
    3afa:	b08d      	sub	sp, #52	; 0x34
    3afc:	4615      	mov	r5, r2
    3afe:	4680      	mov	r8, r0
    3b00:	9302      	str	r3, [sp, #8]
    3b02:	7883      	ldrb	r3, [r0, #2]
    3b04:	079a      	lsls	r2, r3, #30
    3b06:	f140 810d 	bpl.w	3d24 <__l_vfprintf+0x230>
    3b0a:	2400      	movs	r4, #0
    3b0c:	780e      	ldrb	r6, [r1, #0]
    3b0e:	2e00      	cmp	r6, #0
    3b10:	f000 810a 	beq.w	3d28 <__l_vfprintf+0x234>
    3b14:	2e25      	cmp	r6, #37	; 0x25
    3b16:	d00b      	beq.n	3b30 <__l_vfprintf+0x3c>
    3b18:	1c4b      	adds	r3, r1, #1
    3b1a:	9303      	str	r3, [sp, #12]
    3b1c:	3401      	adds	r4, #1
    3b1e:	4641      	mov	r1, r8
    3b20:	4630      	mov	r0, r6
    3b22:	9b02      	ldr	r3, [sp, #8]
    3b24:	4798      	blx	r3
    3b26:	2800      	cmp	r0, #0
    3b28:	f2c0 80f6 	blt.w	3d18 <__l_vfprintf+0x224>
    3b2c:	9903      	ldr	r1, [sp, #12]
    3b2e:	e7ed      	b.n	3b0c <__l_vfprintf+0x18>
    3b30:	784e      	ldrb	r6, [r1, #1]
    3b32:	1c8b      	adds	r3, r1, #2
    3b34:	2e25      	cmp	r6, #37	; 0x25
    3b36:	9303      	str	r3, [sp, #12]
    3b38:	d0f0      	beq.n	3b1c <__l_vfprintf+0x28>
    3b3a:	2700      	movs	r7, #0
    3b3c:	46b9      	mov	r9, r7
    3b3e:	46bb      	mov	fp, r7
    3b40:	f1bb 0f1f 	cmp.w	fp, #31
    3b44:	d838      	bhi.n	3bb8 <__l_vfprintf+0xc4>
    3b46:	f1a6 0320 	sub.w	r3, r6, #32
    3b4a:	2b10      	cmp	r3, #16
    3b4c:	d80a      	bhi.n	3b64 <__l_vfprintf+0x70>
    3b4e:	e8df f003 	tbb	[pc, r3]
    3b52:	092a      	.short	0x092a
    3b54:	09093009 	.word	0x09093009
    3b58:	09092109 	.word	0x09092109
    3b5c:	2d092809 	.word	0x2d092809
    3b60:	0909      	.short	0x0909
    3b62:	1f          	.byte	0x1f
    3b63:	00          	.byte	0x00
    3b64:	f1a6 0330 	sub.w	r3, r6, #48	; 0x30
    3b68:	2b09      	cmp	r3, #9
    3b6a:	d933      	bls.n	3bd4 <__l_vfprintf+0xe0>
    3b6c:	2e2a      	cmp	r6, #42	; 0x2a
    3b6e:	d137      	bne.n	3be0 <__l_vfprintf+0xec>
    3b70:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3b74:	f855 3b04 	ldr.w	r3, [r5], #4
    3b78:	f040 8082 	bne.w	3c80 <__l_vfprintf+0x18c>
    3b7c:	2b00      	cmp	r3, #0
    3b7e:	bfa7      	ittee	ge
    3b80:	f04b 0b20 	orrge.w	fp, fp, #32
    3b84:	4699      	movge	r9, r3
    3b86:	f1c3 0900 	rsblt	r9, r3, #0
    3b8a:	f04b 0b28 	orrlt.w	fp, fp, #40	; 0x28
    3b8e:	e001      	b.n	3b94 <__l_vfprintf+0xa0>
    3b90:	f04b 0b01 	orr.w	fp, fp, #1
    3b94:	9b03      	ldr	r3, [sp, #12]
    3b96:	f813 6b01 	ldrb.w	r6, [r3], #1
    3b9a:	9303      	str	r3, [sp, #12]
    3b9c:	2e00      	cmp	r6, #0
    3b9e:	d1cf      	bne.n	3b40 <__l_vfprintf+0x4c>
    3ba0:	e030      	b.n	3c04 <__l_vfprintf+0x110>
    3ba2:	f04b 0b02 	orr.w	fp, fp, #2
    3ba6:	f04b 0b04 	orr.w	fp, fp, #4
    3baa:	e7f3      	b.n	3b94 <__l_vfprintf+0xa0>
    3bac:	f04b 0b08 	orr.w	fp, fp, #8
    3bb0:	e7f0      	b.n	3b94 <__l_vfprintf+0xa0>
    3bb2:	f04b 0b10 	orr.w	fp, fp, #16
    3bb6:	e7ed      	b.n	3b94 <__l_vfprintf+0xa0>
    3bb8:	f1bb 0f7f 	cmp.w	fp, #127	; 0x7f
    3bbc:	d819      	bhi.n	3bf2 <__l_vfprintf+0xfe>
    3bbe:	f1a6 0330 	sub.w	r3, r6, #48	; 0x30
    3bc2:	2b09      	cmp	r3, #9
    3bc4:	d8d2      	bhi.n	3b6c <__l_vfprintf+0x78>
    3bc6:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3bca:	d003      	beq.n	3bd4 <__l_vfprintf+0xe0>
    3bcc:	210a      	movs	r1, #10
    3bce:	fb01 3707 	mla	r7, r1, r7, r3
    3bd2:	e7df      	b.n	3b94 <__l_vfprintf+0xa0>
    3bd4:	210a      	movs	r1, #10
    3bd6:	f04b 0b20 	orr.w	fp, fp, #32
    3bda:	fb01 3909 	mla	r9, r1, r9, r3
    3bde:	e7d9      	b.n	3b94 <__l_vfprintf+0xa0>
    3be0:	2e2e      	cmp	r6, #46	; 0x2e
    3be2:	d106      	bne.n	3bf2 <__l_vfprintf+0xfe>
    3be4:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3be8:	f040 809e 	bne.w	3d28 <__l_vfprintf+0x234>
    3bec:	f04b 0b40 	orr.w	fp, fp, #64	; 0x40
    3bf0:	e7d0      	b.n	3b94 <__l_vfprintf+0xa0>
    3bf2:	2e6c      	cmp	r6, #108	; 0x6c
    3bf4:	d031      	beq.n	3c5a <__l_vfprintf+0x166>
    3bf6:	d82b      	bhi.n	3c50 <__l_vfprintf+0x15c>
    3bf8:	2e68      	cmp	r6, #104	; 0x68
    3bfa:	d036      	beq.n	3c6a <__l_vfprintf+0x176>
    3bfc:	2e6a      	cmp	r6, #106	; 0x6a
    3bfe:	d03c      	beq.n	3c7a <__l_vfprintf+0x186>
    3c00:	2e4c      	cmp	r6, #76	; 0x4c
    3c02:	d03a      	beq.n	3c7a <__l_vfprintf+0x186>
    3c04:	2f00      	cmp	r7, #0
    3c06:	f046 0320 	orr.w	r3, r6, #32
    3c0a:	bfb8      	it	lt
    3c0c:	f02b 0240 	biclt.w	r2, fp, #64	; 0x40
    3c10:	f1a3 0165 	sub.w	r1, r3, #101	; 0x65
    3c14:	bfbc      	itt	lt
    3c16:	2700      	movlt	r7, #0
    3c18:	fa1f fb82 	uxthlt.w	fp, r2
    3c1c:	2902      	cmp	r1, #2
    3c1e:	d901      	bls.n	3c24 <__l_vfprintf+0x130>
    3c20:	2b61      	cmp	r3, #97	; 0x61
    3c22:	d12f      	bne.n	3c84 <__l_vfprintf+0x190>
    3c24:	3507      	adds	r5, #7
    3c26:	2707      	movs	r7, #7
    3c28:	f8df a2ac 	ldr.w	sl, [pc, #684]	; 3ed8 <__l_vfprintf+0x3e4>
    3c2c:	f025 0507 	bic.w	r5, r5, #7
    3c30:	3508      	adds	r5, #8
    3c32:	f01b 0f08 	tst.w	fp, #8
    3c36:	d066      	beq.n	3d06 <__l_vfprintf+0x212>
    3c38:	eb0a 0b07 	add.w	fp, sl, r7
    3c3c:	4656      	mov	r6, sl
    3c3e:	455e      	cmp	r6, fp
    3c40:	d163      	bne.n	3d0a <__l_vfprintf+0x216>
    3c42:	eba4 0a0a 	sub.w	sl, r4, sl
    3c46:	eba9 0907 	sub.w	r9, r9, r7
    3c4a:	eb06 020a 	add.w	r2, r6, sl
    3c4e:	e16f      	b.n	3f30 <__l_vfprintf+0x43c>
    3c50:	2e74      	cmp	r6, #116	; 0x74
    3c52:	d09f      	beq.n	3b94 <__l_vfprintf+0xa0>
    3c54:	2e7a      	cmp	r6, #122	; 0x7a
    3c56:	d09d      	beq.n	3b94 <__l_vfprintf+0xa0>
    3c58:	e7d4      	b.n	3c04 <__l_vfprintf+0x110>
    3c5a:	f01b 0f80 	tst.w	fp, #128	; 0x80
    3c5e:	bf18      	it	ne
    3c60:	f44b 7b00 	orrne.w	fp, fp, #512	; 0x200
    3c64:	f04b 0b80 	orr.w	fp, fp, #128	; 0x80
    3c68:	e794      	b.n	3b94 <__l_vfprintf+0xa0>
    3c6a:	f41b 7f80 	tst.w	fp, #256	; 0x100
    3c6e:	bf18      	it	ne
    3c70:	f44b 7b00 	orrne.w	fp, fp, #512	; 0x200
    3c74:	f44b 7b80 	orr.w	fp, fp, #256	; 0x100
    3c78:	e78c      	b.n	3b94 <__l_vfprintf+0xa0>
    3c7a:	f44b 7b20 	orr.w	fp, fp, #640	; 0x280
    3c7e:	e789      	b.n	3b94 <__l_vfprintf+0xa0>
    3c80:	461f      	mov	r7, r3
    3c82:	e787      	b.n	3b94 <__l_vfprintf+0xa0>
    3c84:	f1a6 0163 	sub.w	r1, r6, #99	; 0x63
    3c88:	2912      	cmp	r1, #18
    3c8a:	f200 80f0 	bhi.w	3e6e <__l_vfprintf+0x37a>
    3c8e:	e8df f011 	tbh	[pc, r1, lsl #1]
    3c92:	0013      	.short	0x0013
    3c94:	00ee004f 	.word	0x00ee004f
    3c98:	00ee00ee 	.word	0x00ee00ee
    3c9c:	004f00ee 	.word	0x004f00ee
    3ca0:	00ee00ee 	.word	0x00ee00ee
    3ca4:	00ee00ee 	.word	0x00ee00ee
    3ca8:	00fe00ee 	.word	0x00fe00ee
    3cac:	00ee00e9 	.word	0x00ee00e9
    3cb0:	001b00ee 	.word	0x001b00ee
    3cb4:	00af00ee 	.word	0x00af00ee
    3cb8:	f855 3b04 	ldr.w	r3, [r5], #4
    3cbc:	2701      	movs	r7, #1
    3cbe:	f10d 0a18 	add.w	sl, sp, #24
    3cc2:	f88d 3018 	strb.w	r3, [sp, #24]
    3cc6:	e7b4      	b.n	3c32 <__l_vfprintf+0x13e>
    3cc8:	f855 ab04 	ldr.w	sl, [r5], #4
    3ccc:	4b83      	ldr	r3, [pc, #524]	; (3edc <__l_vfprintf+0x3e8>)
    3cce:	f1ba 0f00 	cmp.w	sl, #0
    3cd2:	bf08      	it	eq
    3cd4:	469a      	moveq	sl, r3
    3cd6:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3cda:	4650      	mov	r0, sl
    3cdc:	bf14      	ite	ne
    3cde:	4639      	movne	r1, r7
    3ce0:	f04f 31ff 	moveq.w	r1, #4294967295	; 0xffffffff
    3ce4:	f000 ff70 	bl	4bc8 <strnlen>
    3ce8:	4607      	mov	r7, r0
    3cea:	e7a2      	b.n	3c32 <__l_vfprintf+0x13e>
    3cec:	4641      	mov	r1, r8
    3cee:	2020      	movs	r0, #32
    3cf0:	9b02      	ldr	r3, [sp, #8]
    3cf2:	4798      	blx	r3
    3cf4:	2800      	cmp	r0, #0
    3cf6:	db0f      	blt.n	3d18 <__l_vfprintf+0x224>
    3cf8:	3e01      	subs	r6, #1
    3cfa:	42b7      	cmp	r7, r6
    3cfc:	d3f6      	bcc.n	3cec <__l_vfprintf+0x1f8>
    3cfe:	444c      	add	r4, r9
    3d00:	46b1      	mov	r9, r6
    3d02:	1ba4      	subs	r4, r4, r6
    3d04:	e798      	b.n	3c38 <__l_vfprintf+0x144>
    3d06:	464e      	mov	r6, r9
    3d08:	e7f7      	b.n	3cfa <__l_vfprintf+0x206>
    3d0a:	4641      	mov	r1, r8
    3d0c:	f816 0b01 	ldrb.w	r0, [r6], #1
    3d10:	9b02      	ldr	r3, [sp, #8]
    3d12:	4798      	blx	r3
    3d14:	2800      	cmp	r0, #0
    3d16:	da92      	bge.n	3c3e <__l_vfprintf+0x14a>
    3d18:	f898 3002 	ldrb.w	r3, [r8, #2]
    3d1c:	f043 0304 	orr.w	r3, r3, #4
    3d20:	f888 3002 	strb.w	r3, [r8, #2]
    3d24:	f04f 34ff 	mov.w	r4, #4294967295	; 0xffffffff
    3d28:	4620      	mov	r0, r4
    3d2a:	b00d      	add	sp, #52	; 0x34
    3d2c:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    3d30:	f01b 0f80 	tst.w	fp, #128	; 0x80
    3d34:	d034      	beq.n	3da0 <__l_vfprintf+0x2ac>
    3d36:	f41b 7f00 	tst.w	fp, #512	; 0x200
    3d3a:	d02c      	beq.n	3d96 <__l_vfprintf+0x2a2>
    3d3c:	3507      	adds	r5, #7
    3d3e:	f025 0507 	bic.w	r5, r5, #7
    3d42:	46aa      	mov	sl, r5
    3d44:	6869      	ldr	r1, [r5, #4]
    3d46:	f85a 0b08 	ldr.w	r0, [sl], #8
    3d4a:	f02b 0510 	bic.w	r5, fp, #16
    3d4e:	2900      	cmp	r1, #0
    3d50:	b2ad      	uxth	r5, r5
    3d52:	da37      	bge.n	3dc4 <__l_vfprintf+0x2d0>
    3d54:	4240      	negs	r0, r0
    3d56:	f445 6580 	orr.w	r5, r5, #1024	; 0x400
    3d5a:	eb61 0141 	sbc.w	r1, r1, r1, lsl #1
    3d5e:	f10d 0b18 	add.w	fp, sp, #24
    3d62:	230a      	movs	r3, #10
    3d64:	465a      	mov	r2, fp
    3d66:	f000 ff3b 	bl	4be0 <__ultoa_invert>
    3d6a:	eba0 030b 	sub.w	r3, r0, fp
    3d6e:	9301      	str	r3, [sp, #4]
    3d70:	066b      	lsls	r3, r5, #25
    3d72:	d562      	bpl.n	3e3a <__l_vfprintf+0x346>
    3d74:	9b01      	ldr	r3, [sp, #4]
    3d76:	f025 0101 	bic.w	r1, r5, #1
    3d7a:	429f      	cmp	r7, r3
    3d7c:	b289      	uxth	r1, r1
    3d7e:	f340 80a1 	ble.w	3ec4 <__l_vfprintf+0x3d0>
    3d82:	2e00      	cmp	r6, #0
    3d84:	f000 8099 	beq.w	3eba <__l_vfprintf+0x3c6>
    3d88:	f015 0210 	ands.w	r2, r5, #16
    3d8c:	f040 809c 	bne.w	3ec8 <__l_vfprintf+0x3d4>
    3d90:	46bb      	mov	fp, r7
    3d92:	460d      	mov	r5, r1
    3d94:	e023      	b.n	3dde <__l_vfprintf+0x2ea>
    3d96:	46aa      	mov	sl, r5
    3d98:	f85a 0b04 	ldr.w	r0, [sl], #4
    3d9c:	17c1      	asrs	r1, r0, #31
    3d9e:	e7d4      	b.n	3d4a <__l_vfprintf+0x256>
    3da0:	46aa      	mov	sl, r5
    3da2:	f41b 7f80 	tst.w	fp, #256	; 0x100
    3da6:	f85a 1b04 	ldr.w	r1, [sl], #4
    3daa:	d101      	bne.n	3db0 <__l_vfprintf+0x2bc>
    3dac:	4608      	mov	r0, r1
    3dae:	e7f5      	b.n	3d9c <__l_vfprintf+0x2a8>
    3db0:	f41b 7f00 	tst.w	fp, #512	; 0x200
    3db4:	bf19      	ittee	ne
    3db6:	b248      	sxtbne	r0, r1
    3db8:	f341 11c0 	sbfxne	r1, r1, #7, #1
    3dbc:	b208      	sxtheq	r0, r1
    3dbe:	f341 31c0 	sbfxeq	r1, r1, #15, #1
    3dc2:	e7c2      	b.n	3d4a <__l_vfprintf+0x256>
    3dc4:	ea50 0301 	orrs.w	r3, r0, r1
    3dc8:	d1c9      	bne.n	3d5e <__l_vfprintf+0x26a>
    3dca:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3dce:	d0c6      	beq.n	3d5e <__l_vfprintf+0x26a>
    3dd0:	2f00      	cmp	r7, #0
    3dd2:	d1c4      	bne.n	3d5e <__l_vfprintf+0x26a>
    3dd4:	f02b 0211 	bic.w	r2, fp, #17
    3dd8:	46bb      	mov	fp, r7
    3dda:	9701      	str	r7, [sp, #4]
    3ddc:	b295      	uxth	r5, r2
    3dde:	f240 4106 	movw	r1, #1030	; 0x406
    3de2:	ea15 0201 	ands.w	r2, r5, r1
    3de6:	bf1c      	itt	ne
    3de8:	f10b 0b01 	addne.w	fp, fp, #1
    3dec:	2200      	movne	r2, #0
    3dee:	e02c      	b.n	3e4a <__l_vfprintf+0x356>
    3df0:	f02b 0210 	bic.w	r2, fp, #16
    3df4:	230a      	movs	r3, #10
    3df6:	fa1f fb82 	uxth.w	fp, r2
    3dfa:	f01b 0c80 	ands.w	ip, fp, #128	; 0x80
    3dfe:	d049      	beq.n	3e94 <__l_vfprintf+0x3a0>
    3e00:	f41b 7100 	ands.w	r1, fp, #512	; 0x200
    3e04:	bf15      	itete	ne
    3e06:	3507      	addne	r5, #7
    3e08:	46aa      	moveq	sl, r5
    3e0a:	f025 0507 	bicne.w	r5, r5, #7
    3e0e:	f85a 0b04 	ldreq.w	r0, [sl], #4
    3e12:	bf1e      	ittt	ne
    3e14:	46aa      	movne	sl, r5
    3e16:	6869      	ldrne	r1, [r5, #4]
    3e18:	f85a 0b08 	ldrne.w	r0, [sl], #8
    3e1c:	ea50 0501 	orrs.w	r5, r0, r1
    3e20:	d145      	bne.n	3eae <__l_vfprintf+0x3ba>
    3e22:	f02b 0516 	bic.w	r5, fp, #22
    3e26:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3e2a:	b2ad      	uxth	r5, r5
    3e2c:	d042      	beq.n	3eb4 <__l_vfprintf+0x3c0>
    3e2e:	2f00      	cmp	r7, #0
    3e30:	d140      	bne.n	3eb4 <__l_vfprintf+0x3c0>
    3e32:	f02b 0217 	bic.w	r2, fp, #23
    3e36:	9701      	str	r7, [sp, #4]
    3e38:	b295      	uxth	r5, r2
    3e3a:	f015 0210 	ands.w	r2, r5, #16
    3e3e:	d048      	beq.n	3ed2 <__l_vfprintf+0x3de>
    3e40:	9b01      	ldr	r3, [sp, #4]
    3e42:	2e00      	cmp	r6, #0
    3e44:	d142      	bne.n	3ecc <__l_vfprintf+0x3d8>
    3e46:	f103 0b01 	add.w	fp, r3, #1
    3e4a:	0729      	lsls	r1, r5, #28
    3e4c:	d45a      	bmi.n	3f04 <__l_vfprintf+0x410>
    3e4e:	07eb      	lsls	r3, r5, #31
    3e50:	d506      	bpl.n	3e60 <__l_vfprintf+0x36c>
    3e52:	45d9      	cmp	r9, fp
    3e54:	dd6f      	ble.n	3f36 <__l_vfprintf+0x442>
    3e56:	eba9 030b 	sub.w	r3, r9, fp
    3e5a:	9901      	ldr	r1, [sp, #4]
    3e5c:	46cb      	mov	fp, r9
    3e5e:	185f      	adds	r7, r3, r1
    3e60:	465b      	mov	r3, fp
    3e62:	e049      	b.n	3ef8 <__l_vfprintf+0x404>
    3e64:	f04b 0b10 	orr.w	fp, fp, #16
    3e68:	2310      	movs	r3, #16
    3e6a:	2678      	movs	r6, #120	; 0x78
    3e6c:	e7c5      	b.n	3dfa <__l_vfprintf+0x306>
    3e6e:	2b78      	cmp	r3, #120	; 0x78
    3e70:	d104      	bne.n	3e7c <__l_vfprintf+0x388>
    3e72:	f1c6 0378 	rsb	r3, r6, #120	; 0x78
    3e76:	f043 0310 	orr.w	r3, r3, #16
    3e7a:	e7be      	b.n	3dfa <__l_vfprintf+0x306>
    3e7c:	4641      	mov	r1, r8
    3e7e:	2025      	movs	r0, #37	; 0x25
    3e80:	9b02      	ldr	r3, [sp, #8]
    3e82:	4798      	blx	r3
    3e84:	2800      	cmp	r0, #0
    3e86:	f6ff af47 	blt.w	3d18 <__l_vfprintf+0x224>
    3e8a:	3402      	adds	r4, #2
    3e8c:	e647      	b.n	3b1e <__l_vfprintf+0x2a>
    3e8e:	2308      	movs	r3, #8
    3e90:	2600      	movs	r6, #0
    3e92:	e7b2      	b.n	3dfa <__l_vfprintf+0x306>
    3e94:	46aa      	mov	sl, r5
    3e96:	f41b 7180 	ands.w	r1, fp, #256	; 0x100
    3e9a:	f85a 0b04 	ldr.w	r0, [sl], #4
    3e9e:	d0bd      	beq.n	3e1c <__l_vfprintf+0x328>
    3ea0:	f41b 7100 	ands.w	r1, fp, #512	; 0x200
    3ea4:	bf1a      	itte	ne
    3ea6:	b2c0      	uxtbne	r0, r0
    3ea8:	4661      	movne	r1, ip
    3eaa:	b280      	uxtheq	r0, r0
    3eac:	e7b6      	b.n	3e1c <__l_vfprintf+0x328>
    3eae:	f02b 0206 	bic.w	r2, fp, #6
    3eb2:	b295      	uxth	r5, r2
    3eb4:	f10d 0b18 	add.w	fp, sp, #24
    3eb8:	e754      	b.n	3d64 <__l_vfprintf+0x270>
    3eba:	f025 0511 	bic.w	r5, r5, #17
    3ebe:	46bb      	mov	fp, r7
    3ec0:	b2ad      	uxth	r5, r5
    3ec2:	e78c      	b.n	3dde <__l_vfprintf+0x2ea>
    3ec4:	460d      	mov	r5, r1
    3ec6:	e7b8      	b.n	3e3a <__l_vfprintf+0x346>
    3ec8:	463b      	mov	r3, r7
    3eca:	460d      	mov	r5, r1
    3ecc:	f103 0b02 	add.w	fp, r3, #2
    3ed0:	e7bb      	b.n	3e4a <__l_vfprintf+0x356>
    3ed2:	f8dd b004 	ldr.w	fp, [sp, #4]
    3ed6:	e782      	b.n	3dde <__l_vfprintf+0x2ea>
    3ed8:	0000545a 	.word	0x0000545a
    3edc:	00005453 	.word	0x00005453
    3ee0:	e9cd 3204 	strd	r3, r2, [sp, #16]
    3ee4:	4641      	mov	r1, r8
    3ee6:	2020      	movs	r0, #32
    3ee8:	9b02      	ldr	r3, [sp, #8]
    3eea:	4798      	blx	r3
    3eec:	2800      	cmp	r0, #0
    3eee:	f6ff af13 	blt.w	3d18 <__l_vfprintf+0x224>
    3ef2:	9b04      	ldr	r3, [sp, #16]
    3ef4:	9a05      	ldr	r2, [sp, #20]
    3ef6:	3301      	adds	r3, #1
    3ef8:	4599      	cmp	r9, r3
    3efa:	dcf1      	bgt.n	3ee0 <__l_vfprintf+0x3ec>
    3efc:	eba4 010b 	sub.w	r1, r4, fp
    3f00:	469b      	mov	fp, r3
    3f02:	18cc      	adds	r4, r1, r3
    3f04:	b30a      	cbz	r2, 3f4a <__l_vfprintf+0x456>
    3f06:	4641      	mov	r1, r8
    3f08:	2030      	movs	r0, #48	; 0x30
    3f0a:	9b02      	ldr	r3, [sp, #8]
    3f0c:	4798      	blx	r3
    3f0e:	2800      	cmp	r0, #0
    3f10:	f6ff af02 	blt.w	3d18 <__l_vfprintf+0x224>
    3f14:	b98e      	cbnz	r6, 3f3a <__l_vfprintf+0x446>
    3f16:	3401      	adds	r4, #1
    3f18:	4427      	add	r7, r4
    3f1a:	1b39      	subs	r1, r7, r4
    3f1c:	9b01      	ldr	r3, [sp, #4]
    3f1e:	4299      	cmp	r1, r3
    3f20:	dc24      	bgt.n	3f6c <__l_vfprintf+0x478>
    3f22:	461d      	mov	r5, r3
    3f24:	bb55      	cbnz	r5, 3f7c <__l_vfprintf+0x488>
    3f26:	9a01      	ldr	r2, [sp, #4]
    3f28:	eba9 090b 	sub.w	r9, r9, fp
    3f2c:	4655      	mov	r5, sl
    3f2e:	4422      	add	r2, r4
    3f30:	4614      	mov	r4, r2
    3f32:	4491      	add	r9, r2
    3f34:	e033      	b.n	3f9e <__l_vfprintf+0x4aa>
    3f36:	9f01      	ldr	r7, [sp, #4]
    3f38:	e792      	b.n	3e60 <__l_vfprintf+0x36c>
    3f3a:	3402      	adds	r4, #2
    3f3c:	4641      	mov	r1, r8
    3f3e:	4630      	mov	r0, r6
    3f40:	9b02      	ldr	r3, [sp, #8]
    3f42:	4798      	blx	r3
    3f44:	2800      	cmp	r0, #0
    3f46:	dae7      	bge.n	3f18 <__l_vfprintf+0x424>
    3f48:	e6e6      	b.n	3d18 <__l_vfprintf+0x224>
    3f4a:	f240 4106 	movw	r1, #1030	; 0x406
    3f4e:	420d      	tst	r5, r1
    3f50:	d0e2      	beq.n	3f18 <__l_vfprintf+0x424>
    3f52:	f015 0f02 	tst.w	r5, #2
    3f56:	f104 0401 	add.w	r4, r4, #1
    3f5a:	4641      	mov	r1, r8
    3f5c:	bf14      	ite	ne
    3f5e:	202b      	movne	r0, #43	; 0x2b
    3f60:	2020      	moveq	r0, #32
    3f62:	f415 6f80 	tst.w	r5, #1024	; 0x400
    3f66:	bf18      	it	ne
    3f68:	202d      	movne	r0, #45	; 0x2d
    3f6a:	e7e9      	b.n	3f40 <__l_vfprintf+0x44c>
    3f6c:	4641      	mov	r1, r8
    3f6e:	2030      	movs	r0, #48	; 0x30
    3f70:	9b02      	ldr	r3, [sp, #8]
    3f72:	3401      	adds	r4, #1
    3f74:	4798      	blx	r3
    3f76:	2800      	cmp	r0, #0
    3f78:	dacf      	bge.n	3f1a <__l_vfprintf+0x426>
    3f7a:	e6cd      	b.n	3d18 <__l_vfprintf+0x224>
    3f7c:	ab06      	add	r3, sp, #24
    3f7e:	3d01      	subs	r5, #1
    3f80:	4641      	mov	r1, r8
    3f82:	5d58      	ldrb	r0, [r3, r5]
    3f84:	9b02      	ldr	r3, [sp, #8]
    3f86:	4798      	blx	r3
    3f88:	2800      	cmp	r0, #0
    3f8a:	dacb      	bge.n	3f24 <__l_vfprintf+0x430>
    3f8c:	e6c4      	b.n	3d18 <__l_vfprintf+0x224>
    3f8e:	4641      	mov	r1, r8
    3f90:	2020      	movs	r0, #32
    3f92:	9b02      	ldr	r3, [sp, #8]
    3f94:	3401      	adds	r4, #1
    3f96:	4798      	blx	r3
    3f98:	2800      	cmp	r0, #0
    3f9a:	f6ff aebd 	blt.w	3d18 <__l_vfprintf+0x224>
    3f9e:	eba9 0304 	sub.w	r3, r9, r4
    3fa2:	2b00      	cmp	r3, #0
    3fa4:	dcf3      	bgt.n	3f8e <__l_vfprintf+0x49a>
    3fa6:	e5c1      	b.n	3b2c <__l_vfprintf+0x38>

00003fa8 <_OffsetAbsSyms>:
    3fa8:	4770      	bx	lr

00003faa <gpio_pin_configure_dt>:
    3faa:	4603      	mov	r3, r0
    3fac:	b470      	push	{r4, r5, r6}
    3fae:	460c      	mov	r4, r1
    3fb0:	88da      	ldrh	r2, [r3, #6]
    3fb2:	6800      	ldr	r0, [r0, #0]
    3fb4:	7919      	ldrb	r1, [r3, #4]
    3fb6:	4322      	orrs	r2, r4
    3fb8:	2401      	movs	r4, #1
    3fba:	6905      	ldr	r5, [r0, #16]
    3fbc:	408c      	lsls	r4, r1
    3fbe:	682b      	ldr	r3, [r5, #0]
    3fc0:	f012 0f01 	tst.w	r2, #1
    3fc4:	6886      	ldr	r6, [r0, #8]
    3fc6:	bf14      	ite	ne
    3fc8:	4323      	orrne	r3, r4
    3fca:	43a3      	biceq	r3, r4
    3fcc:	602b      	str	r3, [r5, #0]
    3fce:	6833      	ldr	r3, [r6, #0]
    3fd0:	bc70      	pop	{r4, r5, r6}
    3fd2:	4718      	bx	r3

00003fd4 <chunk_field>:
    3fd4:	6883      	ldr	r3, [r0, #8]
    3fd6:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    3fda:	f5b3 4f00 	cmp.w	r3, #32768	; 0x8000
    3fde:	bf2c      	ite	cs
    3fe0:	f851 0022 	ldrcs.w	r0, [r1, r2, lsl #2]
    3fe4:	f831 0012 	ldrhcc.w	r0, [r1, r2, lsl #1]
    3fe8:	4770      	bx	lr

00003fea <chunk_set>:
    3fea:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    3fee:	6880      	ldr	r0, [r0, #8]
    3ff0:	f5b0 4f00 	cmp.w	r0, #32768	; 0x8000
    3ff4:	bf2c      	ite	cs
    3ff6:	f841 3022 	strcs.w	r3, [r1, r2, lsl #2]
    3ffa:	f821 3012 	strhcc.w	r3, [r1, r2, lsl #1]
    3ffe:	4770      	bx	lr

00004000 <chunk_size>:
    4000:	2201      	movs	r2, #1
    4002:	b508      	push	{r3, lr}
    4004:	f7ff ffe6 	bl	3fd4 <chunk_field>
    4008:	40d0      	lsrs	r0, r2
    400a:	bd08      	pop	{r3, pc}

0000400c <set_chunk_used>:
    400c:	6883      	ldr	r3, [r0, #8]
    400e:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    4012:	f5b3 4f00 	cmp.w	r3, #32768	; 0x8000
    4016:	d308      	bcc.n	402a <set_chunk_used+0x1e>
    4018:	684b      	ldr	r3, [r1, #4]
    401a:	b11a      	cbz	r2, 4024 <set_chunk_used+0x18>
    401c:	f043 0301 	orr.w	r3, r3, #1
    4020:	604b      	str	r3, [r1, #4]
    4022:	4770      	bx	lr
    4024:	f023 0301 	bic.w	r3, r3, #1
    4028:	e7fa      	b.n	4020 <set_chunk_used+0x14>
    402a:	884b      	ldrh	r3, [r1, #2]
    402c:	b11a      	cbz	r2, 4036 <set_chunk_used+0x2a>
    402e:	f043 0301 	orr.w	r3, r3, #1
    4032:	804b      	strh	r3, [r1, #2]
    4034:	4770      	bx	lr
    4036:	f023 0301 	bic.w	r3, r3, #1
    403a:	e7fa      	b.n	4032 <set_chunk_used+0x26>

0000403c <set_chunk_size>:
    403c:	0053      	lsls	r3, r2, #1
    403e:	2201      	movs	r2, #1
    4040:	f7ff bfd3 	b.w	3fea <chunk_set>

00004044 <bucket_idx.isra.0>:
    4044:	f5b0 4f00 	cmp.w	r0, #32768	; 0x8000
    4048:	bf34      	ite	cc
    404a:	2304      	movcc	r3, #4
    404c:	2308      	movcs	r3, #8
    404e:	1c48      	adds	r0, r1, #1
    4050:	3308      	adds	r3, #8
    4052:	eba0 00d3 	sub.w	r0, r0, r3, lsr #3
    4056:	fab0 f080 	clz	r0, r0
    405a:	f1c0 001f 	rsb	r0, r0, #31
    405e:	4770      	bx	lr

00004060 <free_list_add>:
    4060:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    4064:	460d      	mov	r5, r1
    4066:	6886      	ldr	r6, [r0, #8]
    4068:	4604      	mov	r4, r0
    406a:	f7ff ffc9 	bl	4000 <chunk_size>
    406e:	f5b6 4f00 	cmp.w	r6, #32768	; 0x8000
    4072:	4601      	mov	r1, r0
    4074:	d301      	bcc.n	407a <free_list_add+0x1a>
    4076:	2801      	cmp	r0, #1
    4078:	d032      	beq.n	40e0 <free_list_add+0x80>
    407a:	4630      	mov	r0, r6
    407c:	f7ff ffe2 	bl	4044 <bucket_idx.isra.0>
    4080:	eb04 0180 	add.w	r1, r4, r0, lsl #2
    4084:	690e      	ldr	r6, [r1, #16]
    4086:	b996      	cbnz	r6, 40ae <free_list_add+0x4e>
    4088:	2201      	movs	r2, #1
    408a:	68e3      	ldr	r3, [r4, #12]
    408c:	4082      	lsls	r2, r0
    408e:	4313      	orrs	r3, r2
    4090:	60e3      	str	r3, [r4, #12]
    4092:	2202      	movs	r2, #2
    4094:	610d      	str	r5, [r1, #16]
    4096:	462b      	mov	r3, r5
    4098:	4629      	mov	r1, r5
    409a:	4620      	mov	r0, r4
    409c:	f7ff ffa5 	bl	3fea <chunk_set>
    40a0:	2203      	movs	r2, #3
    40a2:	4629      	mov	r1, r5
    40a4:	4620      	mov	r0, r4
    40a6:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    40aa:	f7ff bf9e 	b.w	3fea <chunk_set>
    40ae:	2202      	movs	r2, #2
    40b0:	4631      	mov	r1, r6
    40b2:	4620      	mov	r0, r4
    40b4:	f7ff ff8e 	bl	3fd4 <chunk_field>
    40b8:	4607      	mov	r7, r0
    40ba:	4603      	mov	r3, r0
    40bc:	4629      	mov	r1, r5
    40be:	4620      	mov	r0, r4
    40c0:	f7ff ff93 	bl	3fea <chunk_set>
    40c4:	2203      	movs	r2, #3
    40c6:	4633      	mov	r3, r6
    40c8:	4629      	mov	r1, r5
    40ca:	4620      	mov	r0, r4
    40cc:	f7ff ff8d 	bl	3fea <chunk_set>
    40d0:	4639      	mov	r1, r7
    40d2:	462b      	mov	r3, r5
    40d4:	4620      	mov	r0, r4
    40d6:	f7ff ff88 	bl	3fea <chunk_set>
    40da:	2202      	movs	r2, #2
    40dc:	4631      	mov	r1, r6
    40de:	e7e1      	b.n	40a4 <free_list_add+0x44>
    40e0:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

000040e4 <sys_heap_init>:
    40e4:	f5b2 2f80 	cmp.w	r2, #262144	; 0x40000
    40e8:	bf2c      	ite	cs
    40ea:	2308      	movcs	r3, #8
    40ec:	2304      	movcc	r3, #4
    40ee:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    40f2:	2600      	movs	r6, #0
    40f4:	1ad2      	subs	r2, r2, r3
    40f6:	188c      	adds	r4, r1, r2
    40f8:	1dcd      	adds	r5, r1, #7
    40fa:	f025 0507 	bic.w	r5, r5, #7
    40fe:	f024 0407 	bic.w	r4, r4, #7
    4102:	1b64      	subs	r4, r4, r5
    4104:	08e4      	lsrs	r4, r4, #3
    4106:	6005      	str	r5, [r0, #0]
    4108:	4621      	mov	r1, r4
    410a:	4620      	mov	r0, r4
    410c:	60ac      	str	r4, [r5, #8]
    410e:	60ee      	str	r6, [r5, #12]
    4110:	f7ff ff98 	bl	4044 <bucket_idx.isra.0>
    4114:	1d42      	adds	r2, r0, #5
    4116:	0092      	lsls	r2, r2, #2
    4118:	3001      	adds	r0, #1
    411a:	f102 0707 	add.w	r7, r2, #7
    411e:	ea4f 07d7 	mov.w	r7, r7, lsr #3
    4122:	4631      	mov	r1, r6
    4124:	f1a2 0210 	sub.w	r2, r2, #16
    4128:	f105 0010 	add.w	r0, r5, #16
    412c:	bfb8      	it	lt
    412e:	4632      	movlt	r2, r6
    4130:	f000 fd42 	bl	4bb8 <memset>
    4134:	463a      	mov	r2, r7
    4136:	4631      	mov	r1, r6
    4138:	4628      	mov	r0, r5
    413a:	f7ff ff7f 	bl	403c <set_chunk_size>
    413e:	4633      	mov	r3, r6
    4140:	4632      	mov	r2, r6
    4142:	4631      	mov	r1, r6
    4144:	4628      	mov	r0, r5
    4146:	f7ff ff50 	bl	3fea <chunk_set>
    414a:	eba4 0807 	sub.w	r8, r4, r7
    414e:	4628      	mov	r0, r5
    4150:	4631      	mov	r1, r6
    4152:	2201      	movs	r2, #1
    4154:	f7ff ff5a 	bl	400c <set_chunk_used>
    4158:	4642      	mov	r2, r8
    415a:	4639      	mov	r1, r7
    415c:	f7ff ff6e 	bl	403c <set_chunk_size>
    4160:	463b      	mov	r3, r7
    4162:	4632      	mov	r2, r6
    4164:	4639      	mov	r1, r7
    4166:	4628      	mov	r0, r5
    4168:	f7ff ff3f 	bl	3fea <chunk_set>
    416c:	4621      	mov	r1, r4
    416e:	4628      	mov	r0, r5
    4170:	f7ff ff64 	bl	403c <set_chunk_size>
    4174:	4643      	mov	r3, r8
    4176:	4632      	mov	r2, r6
    4178:	4621      	mov	r1, r4
    417a:	4628      	mov	r0, r5
    417c:	f7ff ff35 	bl	3fea <chunk_set>
    4180:	4621      	mov	r1, r4
    4182:	4628      	mov	r0, r5
    4184:	2201      	movs	r2, #1
    4186:	f7ff ff41 	bl	400c <set_chunk_used>
    418a:	4639      	mov	r1, r7
    418c:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    4190:	f7ff bf66 	b.w	4060 <free_list_add>

00004194 <arch_printk_char_out>:
    4194:	2000      	movs	r0, #0
    4196:	4770      	bx	lr

00004198 <printk>:
    4198:	b40f      	push	{r0, r1, r2, r3}
    419a:	b507      	push	{r0, r1, r2, lr}
    419c:	a904      	add	r1, sp, #16
    419e:	f851 0b04 	ldr.w	r0, [r1], #4
    41a2:	9101      	str	r1, [sp, #4]
    41a4:	f7fc f9aa 	bl	4fc <vprintk>
    41a8:	b003      	add	sp, #12
    41aa:	f85d eb04 	ldr.w	lr, [sp], #4
    41ae:	b004      	add	sp, #16
    41b0:	4770      	bx	lr

000041b2 <process_recheck>:
    41b2:	8b03      	ldrh	r3, [r0, #24]
    41b4:	f013 0307 	ands.w	r3, r3, #7
    41b8:	d105      	bne.n	41c6 <process_recheck+0x14>
    41ba:	6803      	ldr	r3, [r0, #0]
    41bc:	2b00      	cmp	r3, #0
    41be:	bf0c      	ite	eq
    41c0:	2000      	moveq	r0, #0
    41c2:	2003      	movne	r0, #3
    41c4:	4770      	bx	lr
    41c6:	2b02      	cmp	r3, #2
    41c8:	d105      	bne.n	41d6 <process_recheck+0x24>
    41ca:	8b40      	ldrh	r0, [r0, #26]
    41cc:	fab0 f080 	clz	r0, r0
    41d0:	0940      	lsrs	r0, r0, #5
    41d2:	0080      	lsls	r0, r0, #2
    41d4:	4770      	bx	lr
    41d6:	2b01      	cmp	r3, #1
    41d8:	d105      	bne.n	41e6 <process_recheck+0x34>
    41da:	6803      	ldr	r3, [r0, #0]
    41dc:	2b00      	cmp	r3, #0
    41de:	bf0c      	ite	eq
    41e0:	2000      	moveq	r0, #0
    41e2:	2005      	movne	r0, #5
    41e4:	4770      	bx	lr
    41e6:	2000      	movs	r0, #0
    41e8:	4770      	bx	lr

000041ea <validate_args>:
    41ea:	b510      	push	{r4, lr}
    41ec:	460c      	mov	r4, r1
    41ee:	b100      	cbz	r0, 41f2 <validate_args+0x8>
    41f0:	b911      	cbnz	r1, 41f8 <validate_args+0xe>
    41f2:	f06f 0015 	mvn.w	r0, #21
    41f6:	bd10      	pop	{r4, pc}
    41f8:	1d08      	adds	r0, r1, #4
    41fa:	f000 f893 	bl	4324 <sys_notify_validate>
    41fe:	2800      	cmp	r0, #0
    4200:	d1f9      	bne.n	41f6 <validate_args+0xc>
    4202:	68a3      	ldr	r3, [r4, #8]
    4204:	2b03      	cmp	r3, #3
    4206:	d9f6      	bls.n	41f6 <validate_args+0xc>
    4208:	e7f3      	b.n	41f2 <validate_args+0x8>

0000420a <notify_one>:
    420a:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    420e:	460d      	mov	r5, r1
    4210:	4607      	mov	r7, r0
    4212:	4619      	mov	r1, r3
    4214:	1d28      	adds	r0, r5, #4
    4216:	4690      	mov	r8, r2
    4218:	461e      	mov	r6, r3
    421a:	f000 f894 	bl	4346 <sys_notify_finalize>
    421e:	4604      	mov	r4, r0
    4220:	b138      	cbz	r0, 4232 <notify_one+0x28>
    4222:	4633      	mov	r3, r6
    4224:	4642      	mov	r2, r8
    4226:	4629      	mov	r1, r5
    4228:	4638      	mov	r0, r7
    422a:	46a4      	mov	ip, r4
    422c:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    4230:	4760      	bx	ip
    4232:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

00004236 <transition_complete>:
    4236:	b410      	push	{r4}
    4238:	f3ef 8211 	mrs	r2, BASEPRI
    423c:	2420      	movs	r4, #32
    423e:	f384 8812 	msr	BASEPRI_MAX, r4
    4242:	f3bf 8f6f 	isb	sy
    4246:	6141      	str	r1, [r0, #20]
    4248:	bc10      	pop	{r4}
    424a:	2101      	movs	r1, #1
    424c:	f7fc b988 	b.w	560 <process_event>

00004250 <onoff_manager_init>:
    4250:	b538      	push	{r3, r4, r5, lr}
    4252:	460c      	mov	r4, r1
    4254:	4605      	mov	r5, r0
    4256:	b158      	cbz	r0, 4270 <onoff_manager_init+0x20>
    4258:	b151      	cbz	r1, 4270 <onoff_manager_init+0x20>
    425a:	680b      	ldr	r3, [r1, #0]
    425c:	b143      	cbz	r3, 4270 <onoff_manager_init+0x20>
    425e:	684b      	ldr	r3, [r1, #4]
    4260:	b133      	cbz	r3, 4270 <onoff_manager_init+0x20>
    4262:	221c      	movs	r2, #28
    4264:	2100      	movs	r1, #0
    4266:	f000 fca7 	bl	4bb8 <memset>
    426a:	2000      	movs	r0, #0
    426c:	612c      	str	r4, [r5, #16]
    426e:	bd38      	pop	{r3, r4, r5, pc}
    4270:	f06f 0015 	mvn.w	r0, #21
    4274:	e7fb      	b.n	426e <onoff_manager_init+0x1e>

00004276 <onoff_request>:
    4276:	b570      	push	{r4, r5, r6, lr}
    4278:	4605      	mov	r5, r0
    427a:	460e      	mov	r6, r1
    427c:	f7ff ffb5 	bl	41ea <validate_args>
    4280:	1e04      	subs	r4, r0, #0
    4282:	db14      	blt.n	42ae <onoff_request+0x38>
    4284:	f3ef 8211 	mrs	r2, BASEPRI
    4288:	2320      	movs	r3, #32
    428a:	f383 8812 	msr	BASEPRI_MAX, r3
    428e:	f3bf 8f6f 	isb	sy
    4292:	f64f 71ff 	movw	r1, #65535	; 0xffff
    4296:	8b6b      	ldrh	r3, [r5, #26]
    4298:	8b2c      	ldrh	r4, [r5, #24]
    429a:	428b      	cmp	r3, r1
    429c:	f004 0407 	and.w	r4, r4, #7
    42a0:	d107      	bne.n	42b2 <onoff_request+0x3c>
    42a2:	f382 8811 	msr	BASEPRI, r2
    42a6:	f3bf 8f6f 	isb	sy
    42aa:	f06f 040a 	mvn.w	r4, #10
    42ae:	4620      	mov	r0, r4
    42b0:	bd70      	pop	{r4, r5, r6, pc}
    42b2:	2c02      	cmp	r4, #2
    42b4:	d10c      	bne.n	42d0 <onoff_request+0x5a>
    42b6:	3301      	adds	r3, #1
    42b8:	836b      	strh	r3, [r5, #26]
    42ba:	f382 8811 	msr	BASEPRI, r2
    42be:	f3bf 8f6f 	isb	sy
    42c2:	2300      	movs	r3, #0
    42c4:	4622      	mov	r2, r4
    42c6:	4631      	mov	r1, r6
    42c8:	4628      	mov	r0, r5
    42ca:	f7ff ff9e 	bl	420a <notify_one>
    42ce:	e7ee      	b.n	42ae <onoff_request+0x38>
    42d0:	2c06      	cmp	r4, #6
    42d2:	d814      	bhi.n	42fe <onoff_request+0x88>
    42d4:	e8df f004 	tbb	[pc, r4]
    42d8:	13131304 	.word	0x13131304
    42dc:	1a04      	.short	0x1a04
    42de:	04          	.byte	0x04
    42df:	00          	.byte	0x00
    42e0:	2300      	movs	r3, #0
    42e2:	6033      	str	r3, [r6, #0]
    42e4:	686b      	ldr	r3, [r5, #4]
    42e6:	b93b      	cbnz	r3, 42f8 <onoff_request+0x82>
    42e8:	e9c5 6600 	strd	r6, r6, [r5]
    42ec:	b9ac      	cbnz	r4, 431a <onoff_request+0xa4>
    42ee:	2102      	movs	r1, #2
    42f0:	4628      	mov	r0, r5
    42f2:	f7fc f935 	bl	560 <process_event>
    42f6:	e7da      	b.n	42ae <onoff_request+0x38>
    42f8:	601e      	str	r6, [r3, #0]
    42fa:	606e      	str	r6, [r5, #4]
    42fc:	e7f6      	b.n	42ec <onoff_request+0x76>
    42fe:	f382 8811 	msr	BASEPRI, r2
    4302:	f3bf 8f6f 	isb	sy
    4306:	f06f 0404 	mvn.w	r4, #4
    430a:	e7d0      	b.n	42ae <onoff_request+0x38>
    430c:	f382 8811 	msr	BASEPRI, r2
    4310:	f3bf 8f6f 	isb	sy
    4314:	f06f 0485 	mvn.w	r4, #133	; 0x85
    4318:	e7c9      	b.n	42ae <onoff_request+0x38>
    431a:	f382 8811 	msr	BASEPRI, r2
    431e:	f3bf 8f6f 	isb	sy
    4322:	e7c4      	b.n	42ae <onoff_request+0x38>

00004324 <sys_notify_validate>:
    4324:	4603      	mov	r3, r0
    4326:	b158      	cbz	r0, 4340 <sys_notify_validate+0x1c>
    4328:	6842      	ldr	r2, [r0, #4]
    432a:	f002 0203 	and.w	r2, r2, #3
    432e:	2a01      	cmp	r2, #1
    4330:	d003      	beq.n	433a <sys_notify_validate+0x16>
    4332:	2a03      	cmp	r2, #3
    4334:	d104      	bne.n	4340 <sys_notify_validate+0x1c>
    4336:	6802      	ldr	r2, [r0, #0]
    4338:	b112      	cbz	r2, 4340 <sys_notify_validate+0x1c>
    433a:	2000      	movs	r0, #0
    433c:	6098      	str	r0, [r3, #8]
    433e:	4770      	bx	lr
    4340:	f06f 0015 	mvn.w	r0, #21
    4344:	4770      	bx	lr

00004346 <sys_notify_finalize>:
    4346:	6842      	ldr	r2, [r0, #4]
    4348:	4603      	mov	r3, r0
    434a:	f002 0203 	and.w	r2, r2, #3
    434e:	2a03      	cmp	r2, #3
    4350:	f04f 0200 	mov.w	r2, #0
    4354:	6081      	str	r1, [r0, #8]
    4356:	bf14      	ite	ne
    4358:	4610      	movne	r0, r2
    435a:	6800      	ldreq	r0, [r0, #0]
    435c:	605a      	str	r2, [r3, #4]
    435e:	4770      	bx	lr

00004360 <_ConfigAbsSyms>:
    4360:	4770      	bx	lr

00004362 <z_arm_fatal_error>:
    4362:	2801      	cmp	r0, #1
    4364:	d101      	bne.n	436a <z_arm_fatal_error+0x8>
    4366:	f3ef 8305 	mrs	r3, IPSR
    436a:	f7fe bd27 	b.w	2dbc <z_fatal_error>

0000436e <z_do_kernel_oops>:
    436e:	4601      	mov	r1, r0
    4370:	6800      	ldr	r0, [r0, #0]
    4372:	f7ff bff6 	b.w	4362 <z_arm_fatal_error>

00004376 <z_arm_nmi>:
    4376:	b508      	push	{r3, lr}
    4378:	f7fc fa06 	bl	788 <z_SysNmiOnReset>
    437c:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
    4380:	f7fc ba26 	b.w	7d0 <z_arm_exc_exit>

00004384 <z_irq_spurious>:
    4384:	2100      	movs	r1, #0
    4386:	2001      	movs	r0, #1
    4388:	f7ff bfeb 	b.w	4362 <z_arm_fatal_error>

0000438c <configure_builtin_stack_guard>:
    438c:	6e03      	ldr	r3, [r0, #96]	; 0x60
    438e:	f383 880b 	msr	PSPLIM, r3
    4392:	4770      	bx	lr

00004394 <arch_irq_unlock_outlined>:
    4394:	b661      	cpsie	f
    4396:	b662      	cpsie	i
    4398:	f380 8811 	msr	BASEPRI, r0
    439c:	f3bf 8f6f 	isb	sy
    43a0:	4770      	bx	lr

000043a2 <arch_cpu_idle>:
    43a2:	b508      	push	{r3, lr}
    43a4:	b672      	cpsid	i
    43a6:	2300      	movs	r3, #0
    43a8:	f383 8811 	msr	BASEPRI, r3
    43ac:	f3bf 8f6f 	isb	sy
    43b0:	f7fc ff56 	bl	1260 <z_arm_on_enter_cpu_idle>
    43b4:	b150      	cbz	r0, 43cc <arch_cpu_idle+0x2a>
    43b6:	f3bf 8f4f 	dsb	sy
    43ba:	bf30      	wfi
    43bc:	bf00      	nop
    43be:	bf00      	nop
    43c0:	bf00      	nop
    43c2:	bf00      	nop
    43c4:	bf00      	nop
    43c6:	bf00      	nop
    43c8:	bf00      	nop
    43ca:	bf00      	nop
    43cc:	b662      	cpsie	i
    43ce:	f3bf 8f6f 	isb	sy
    43d2:	bd08      	pop	{r3, pc}

000043d4 <arch_cpu_atomic_idle>:
    43d4:	b510      	push	{r4, lr}
    43d6:	4604      	mov	r4, r0
    43d8:	b672      	cpsid	i
    43da:	2300      	movs	r3, #0
    43dc:	f383 8811 	msr	BASEPRI, r3
    43e0:	f3bf 8f6f 	isb	sy
    43e4:	f7fc ff3c 	bl	1260 <z_arm_on_enter_cpu_idle>
    43e8:	b150      	cbz	r0, 4400 <arch_cpu_atomic_idle+0x2c>
    43ea:	f3bf 8f4f 	dsb	sy
    43ee:	bf20      	wfe
    43f0:	bf00      	nop
    43f2:	bf00      	nop
    43f4:	bf00      	nop
    43f6:	bf00      	nop
    43f8:	bf00      	nop
    43fa:	bf00      	nop
    43fc:	bf00      	nop
    43fe:	bf00      	nop
    4400:	f384 8811 	msr	BASEPRI, r4
    4404:	f3bf 8f6f 	isb	sy
    4408:	b662      	cpsie	i
    440a:	bd10      	pop	{r4, pc}

0000440c <arm_cmse_mpu_region_get>:
    440c:	e840 f300 	tt	r3, r0
    4410:	f413 3f80 	tst.w	r3, #65536	; 0x10000
    4414:	b2d8      	uxtb	r0, r3
    4416:	bf08      	it	eq
    4418:	f06f 0015 	mvneq.w	r0, #21
    441c:	4770      	bx	lr

0000441e <mpu_configure_region>:
    441e:	b530      	push	{r4, r5, lr}
    4420:	680c      	ldr	r4, [r1, #0]
    4422:	684b      	ldr	r3, [r1, #4]
    4424:	b085      	sub	sp, #20
    4426:	890a      	ldrh	r2, [r1, #8]
    4428:	894d      	ldrh	r5, [r1, #10]
    442a:	9400      	str	r4, [sp, #0]
    442c:	3b01      	subs	r3, #1
    442e:	f024 041f 	bic.w	r4, r4, #31
    4432:	4423      	add	r3, r4
    4434:	f002 021f 	and.w	r2, r2, #31
    4438:	ea42 1245 	orr.w	r2, r2, r5, lsl #5
    443c:	f023 031f 	bic.w	r3, r3, #31
    4440:	4669      	mov	r1, sp
    4442:	f88d 2008 	strb.w	r2, [sp, #8]
    4446:	9303      	str	r3, [sp, #12]
    4448:	f7fc fca8 	bl	d9c <region_allocate_and_init>
    444c:	b005      	add	sp, #20
    444e:	bd30      	pop	{r4, r5, pc}

00004450 <picolibc_put>:
    4450:	b508      	push	{r3, lr}
    4452:	f7fc fe63 	bl	111c <z_impl_zephyr_fputc>
    4456:	2000      	movs	r0, #0
    4458:	bd08      	pop	{r3, pc}

0000445a <onoff_stop>:
    445a:	460b      	mov	r3, r1
    445c:	f04f 2250 	mov.w	r2, #1342197760	; 0x50005000
    4460:	2101      	movs	r1, #1
    4462:	f8c2 1614 	str.w	r1, [r2, #1556]	; 0x614
    4466:	2100      	movs	r1, #0
    4468:	4718      	bx	r3

0000446a <get_status>:
    446a:	220c      	movs	r2, #12
    446c:	6903      	ldr	r3, [r0, #16]
    446e:	b2c9      	uxtb	r1, r1
    4470:	fb01 3302 	mla	r3, r1, r2, r3
    4474:	6f98      	ldr	r0, [r3, #120]	; 0x78
    4476:	f000 0007 	and.w	r0, r0, #7
    447a:	4770      	bx	lr

0000447c <stop>:
    447c:	b570      	push	{r4, r5, r6, lr}
    447e:	b2c9      	uxtb	r1, r1
    4480:	6903      	ldr	r3, [r0, #16]
    4482:	f3ef 8511 	mrs	r5, BASEPRI
    4486:	2420      	movs	r4, #32
    4488:	f384 8812 	msr	BASEPRI_MAX, r4
    448c:	f3bf 8f6f 	isb	sy
    4490:	260c      	movs	r6, #12
    4492:	fb06 3401 	mla	r4, r6, r1, r3
    4496:	6fa4      	ldr	r4, [r4, #120]	; 0x78
    4498:	f014 04c0 	ands.w	r4, r4, #192	; 0xc0
    449c:	d008      	beq.n	44b0 <stop+0x34>
    449e:	42a2      	cmp	r2, r4
    44a0:	d006      	beq.n	44b0 <stop+0x34>
    44a2:	f385 8811 	msr	BASEPRI, r5
    44a6:	f3bf 8f6f 	isb	sy
    44aa:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    44ae:	bd70      	pop	{r4, r5, r6, pc}
    44b0:	2201      	movs	r2, #1
    44b2:	fb06 3301 	mla	r3, r6, r1, r3
    44b6:	679a      	str	r2, [r3, #120]	; 0x78
    44b8:	f385 8811 	msr	BASEPRI, r5
    44bc:	f3bf 8f6f 	isb	sy
    44c0:	6843      	ldr	r3, [r0, #4]
    44c2:	eb03 03c1 	add.w	r3, r3, r1, lsl #3
    44c6:	685b      	ldr	r3, [r3, #4]
    44c8:	4798      	blx	r3
    44ca:	2000      	movs	r0, #0
    44cc:	e7ef      	b.n	44ae <stop+0x32>

000044ce <api_stop>:
    44ce:	2280      	movs	r2, #128	; 0x80
    44d0:	f7ff bfd4 	b.w	447c <stop>

000044d4 <async_start>:
    44d4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    44d6:	9f06      	ldr	r7, [sp, #24]
    44d8:	6904      	ldr	r4, [r0, #16]
    44da:	b2c9      	uxtb	r1, r1
    44dc:	f3ef 8611 	mrs	r6, BASEPRI
    44e0:	2520      	movs	r5, #32
    44e2:	f385 8812 	msr	BASEPRI_MAX, r5
    44e6:	f3bf 8f6f 	isb	sy
    44ea:	250c      	movs	r5, #12
    44ec:	fb05 4401 	mla	r4, r5, r1, r4
    44f0:	6fa5      	ldr	r5, [r4, #120]	; 0x78
    44f2:	f005 0c07 	and.w	ip, r5, #7
    44f6:	f1bc 0f01 	cmp.w	ip, #1
    44fa:	d10c      	bne.n	4516 <async_start+0x42>
    44fc:	67a7      	str	r7, [r4, #120]	; 0x78
    44fe:	f386 8811 	msr	BASEPRI, r6
    4502:	f3bf 8f6f 	isb	sy
    4506:	e9c4 231c 	strd	r2, r3, [r4, #112]	; 0x70
    450a:	6843      	ldr	r3, [r0, #4]
    450c:	f853 3031 	ldr.w	r3, [r3, r1, lsl #3]
    4510:	4798      	blx	r3
    4512:	2000      	movs	r0, #0
    4514:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    4516:	f005 05c0 	and.w	r5, r5, #192	; 0xc0
    451a:	42af      	cmp	r7, r5
    451c:	f386 8811 	msr	BASEPRI, r6
    4520:	f3bf 8f6f 	isb	sy
    4524:	bf0c      	ite	eq
    4526:	f06f 0077 	mvneq.w	r0, #119	; 0x77
    452a:	f04f 30ff 	movne.w	r0, #4294967295	; 0xffffffff
    452e:	e7f1      	b.n	4514 <async_start+0x40>

00004530 <api_start>:
    4530:	b513      	push	{r0, r1, r4, lr}
    4532:	2480      	movs	r4, #128	; 0x80
    4534:	9400      	str	r4, [sp, #0]
    4536:	f7ff ffcd 	bl	44d4 <async_start>
    453a:	b002      	add	sp, #8
    453c:	bd10      	pop	{r4, pc}

0000453e <onoff_started_callback>:
    453e:	b410      	push	{r4}
    4540:	241c      	movs	r4, #28
    4542:	6900      	ldr	r0, [r0, #16]
    4544:	b2cb      	uxtb	r3, r1
    4546:	fb03 0004 	mla	r0, r3, r4, r0
    454a:	2100      	movs	r1, #0
    454c:	bc10      	pop	{r4}
    454e:	4710      	bx	r2

00004550 <hfclkaudio_start>:
    4550:	2003      	movs	r0, #3
    4552:	f7fd bf7b 	b.w	244c <nrfx_clock_start>

00004556 <hfclk192m_start>:
    4556:	2002      	movs	r0, #2
    4558:	f7fd bf78 	b.w	244c <nrfx_clock_start>

0000455c <lfclk_start>:
    455c:	2000      	movs	r0, #0
    455e:	f7fd bf75 	b.w	244c <nrfx_clock_start>

00004562 <hfclkaudio_stop>:
    4562:	2003      	movs	r0, #3
    4564:	f000 b98b 	b.w	487e <nrfx_clock_stop>

00004568 <hfclk192m_stop>:
    4568:	2002      	movs	r0, #2
    456a:	f000 b988 	b.w	487e <nrfx_clock_stop>

0000456e <lfclk_stop>:
    456e:	2000      	movs	r0, #0
    4570:	f000 b985 	b.w	487e <nrfx_clock_stop>

00004574 <blocking_start_callback>:
    4574:	4610      	mov	r0, r2
    4576:	f7fe bd5f 	b.w	3038 <z_impl_k_sem_give>

0000457a <gpio_nrfx_port_get_raw>:
    457a:	6843      	ldr	r3, [r0, #4]
    457c:	2000      	movs	r0, #0
    457e:	685b      	ldr	r3, [r3, #4]
    4580:	691b      	ldr	r3, [r3, #16]
    4582:	600b      	str	r3, [r1, #0]
    4584:	4770      	bx	lr

00004586 <gpio_nrfx_port_set_masked_raw>:
    4586:	6843      	ldr	r3, [r0, #4]
    4588:	ea02 0001 	and.w	r0, r2, r1
    458c:	685b      	ldr	r3, [r3, #4]
    458e:	ea21 0102 	bic.w	r1, r1, r2
    4592:	6098      	str	r0, [r3, #8]
    4594:	2000      	movs	r0, #0
    4596:	60d9      	str	r1, [r3, #12]
    4598:	4770      	bx	lr

0000459a <gpio_nrfx_port_set_bits_raw>:
    459a:	6843      	ldr	r3, [r0, #4]
    459c:	2000      	movs	r0, #0
    459e:	685b      	ldr	r3, [r3, #4]
    45a0:	6099      	str	r1, [r3, #8]
    45a2:	4770      	bx	lr

000045a4 <gpio_nrfx_port_clear_bits_raw>:
    45a4:	6843      	ldr	r3, [r0, #4]
    45a6:	2000      	movs	r0, #0
    45a8:	685b      	ldr	r3, [r3, #4]
    45aa:	60d9      	str	r1, [r3, #12]
    45ac:	4770      	bx	lr

000045ae <gpio_nrfx_port_toggle_bits>:
    45ae:	6843      	ldr	r3, [r0, #4]
    45b0:	685a      	ldr	r2, [r3, #4]
    45b2:	6853      	ldr	r3, [r2, #4]
    45b4:	ea21 0003 	bic.w	r0, r1, r3
    45b8:	400b      	ands	r3, r1
    45ba:	6090      	str	r0, [r2, #8]
    45bc:	2000      	movs	r0, #0
    45be:	60d3      	str	r3, [r2, #12]
    45c0:	4770      	bx	lr

000045c2 <gpio_nrfx_manage_callback>:
    45c2:	b510      	push	{r4, lr}
    45c4:	6903      	ldr	r3, [r0, #16]
    45c6:	6858      	ldr	r0, [r3, #4]
    45c8:	b1f8      	cbz	r0, 460a <gpio_nrfx_manage_callback+0x48>
    45ca:	4288      	cmp	r0, r1
    45cc:	d119      	bne.n	4602 <gpio_nrfx_manage_callback+0x40>
    45ce:	689c      	ldr	r4, [r3, #8]
    45d0:	6808      	ldr	r0, [r1, #0]
    45d2:	42a1      	cmp	r1, r4
    45d4:	6058      	str	r0, [r3, #4]
    45d6:	d100      	bne.n	45da <gpio_nrfx_manage_callback+0x18>
    45d8:	6098      	str	r0, [r3, #8]
    45da:	2000      	movs	r0, #0
    45dc:	6008      	str	r0, [r1, #0]
    45de:	b12a      	cbz	r2, 45ec <gpio_nrfx_manage_callback+0x2a>
    45e0:	685a      	ldr	r2, [r3, #4]
    45e2:	600a      	str	r2, [r1, #0]
    45e4:	689a      	ldr	r2, [r3, #8]
    45e6:	6059      	str	r1, [r3, #4]
    45e8:	b902      	cbnz	r2, 45ec <gpio_nrfx_manage_callback+0x2a>
    45ea:	6099      	str	r1, [r3, #8]
    45ec:	2000      	movs	r0, #0
    45ee:	e010      	b.n	4612 <gpio_nrfx_manage_callback+0x50>
    45f0:	4281      	cmp	r1, r0
    45f2:	d106      	bne.n	4602 <gpio_nrfx_manage_callback+0x40>
    45f4:	6808      	ldr	r0, [r1, #0]
    45f6:	6020      	str	r0, [r4, #0]
    45f8:	6898      	ldr	r0, [r3, #8]
    45fa:	4281      	cmp	r1, r0
    45fc:	d1ed      	bne.n	45da <gpio_nrfx_manage_callback+0x18>
    45fe:	609c      	str	r4, [r3, #8]
    4600:	e7eb      	b.n	45da <gpio_nrfx_manage_callback+0x18>
    4602:	4604      	mov	r4, r0
    4604:	6800      	ldr	r0, [r0, #0]
    4606:	2800      	cmp	r0, #0
    4608:	d1f2      	bne.n	45f0 <gpio_nrfx_manage_callback+0x2e>
    460a:	2a00      	cmp	r2, #0
    460c:	d1e8      	bne.n	45e0 <gpio_nrfx_manage_callback+0x1e>
    460e:	f06f 0015 	mvn.w	r0, #21
    4612:	bd10      	pop	{r4, pc}

00004614 <pinctrl_lookup_state>:
    4614:	b530      	push	{r4, r5, lr}
    4616:	6843      	ldr	r3, [r0, #4]
    4618:	6013      	str	r3, [r2, #0]
    461a:	7a05      	ldrb	r5, [r0, #8]
    461c:	6844      	ldr	r4, [r0, #4]
    461e:	eb04 04c5 	add.w	r4, r4, r5, lsl #3
    4622:	42a3      	cmp	r3, r4
    4624:	d302      	bcc.n	462c <pinctrl_lookup_state+0x18>
    4626:	f06f 0001 	mvn.w	r0, #1
    462a:	bd30      	pop	{r4, r5, pc}
    462c:	795c      	ldrb	r4, [r3, #5]
    462e:	428c      	cmp	r4, r1
    4630:	d001      	beq.n	4636 <pinctrl_lookup_state+0x22>
    4632:	3308      	adds	r3, #8
    4634:	e7f0      	b.n	4618 <pinctrl_lookup_state+0x4>
    4636:	2000      	movs	r0, #0
    4638:	e7f7      	b.n	462a <pinctrl_lookup_state+0x16>

0000463a <uarte_nrfx_err_check>:
    463a:	6843      	ldr	r3, [r0, #4]
    463c:	681b      	ldr	r3, [r3, #0]
    463e:	f8d3 0480 	ldr.w	r0, [r3, #1152]	; 0x480
    4642:	f8c3 0480 	str.w	r0, [r3, #1152]	; 0x480
    4646:	4770      	bx	lr

00004648 <uarte_nrfx_poll_in>:
    4648:	6842      	ldr	r2, [r0, #4]
    464a:	6813      	ldr	r3, [r2, #0]
    464c:	f8d3 0110 	ldr.w	r0, [r3, #272]	; 0x110
    4650:	b150      	cbz	r0, 4668 <uarte_nrfx_poll_in+0x20>
    4652:	2000      	movs	r0, #0
    4654:	6a12      	ldr	r2, [r2, #32]
    4656:	7812      	ldrb	r2, [r2, #0]
    4658:	700a      	strb	r2, [r1, #0]
    465a:	f8c3 0110 	str.w	r0, [r3, #272]	; 0x110
    465e:	f8d3 2110 	ldr.w	r2, [r3, #272]	; 0x110
    4662:	2201      	movs	r2, #1
    4664:	601a      	str	r2, [r3, #0]
    4666:	4770      	bx	lr
    4668:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    466c:	4770      	bx	lr

0000466e <is_tx_ready.isra.0>:
    466e:	6802      	ldr	r2, [r0, #0]
    4670:	4603      	mov	r3, r0
    4672:	f8d2 0158 	ldr.w	r0, [r2, #344]	; 0x158
    4676:	b940      	cbnz	r0, 468a <is_tx_ready.isra.0+0x1c>
    4678:	685b      	ldr	r3, [r3, #4]
    467a:	07db      	lsls	r3, r3, #31
    467c:	d406      	bmi.n	468c <is_tx_ready.isra.0+0x1e>
    467e:	f8d2 0120 	ldr.w	r0, [r2, #288]	; 0x120
    4682:	3800      	subs	r0, #0
    4684:	bf18      	it	ne
    4686:	2001      	movne	r0, #1
    4688:	4770      	bx	lr
    468a:	2001      	movs	r0, #1
    468c:	4770      	bx	lr

0000468e <uarte_nrfx_isr_int>:
    468e:	6843      	ldr	r3, [r0, #4]
    4690:	681b      	ldr	r3, [r3, #0]
    4692:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    4696:	05d2      	lsls	r2, r2, #23
    4698:	d517      	bpl.n	46ca <uarte_nrfx_isr_int+0x3c>
    469a:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    469e:	b1a2      	cbz	r2, 46ca <uarte_nrfx_isr_int+0x3c>
    46a0:	f3ef 8211 	mrs	r2, BASEPRI
    46a4:	2120      	movs	r1, #32
    46a6:	f381 8812 	msr	BASEPRI_MAX, r1
    46aa:	f3bf 8f6f 	isb	sy
    46ae:	f8d3 1120 	ldr.w	r1, [r3, #288]	; 0x120
    46b2:	b131      	cbz	r1, 46c2 <uarte_nrfx_isr_int+0x34>
    46b4:	2100      	movs	r1, #0
    46b6:	f8c3 1120 	str.w	r1, [r3, #288]	; 0x120
    46ba:	f8d3 1120 	ldr.w	r1, [r3, #288]	; 0x120
    46be:	2101      	movs	r1, #1
    46c0:	60d9      	str	r1, [r3, #12]
    46c2:	f382 8811 	msr	BASEPRI, r2
    46c6:	f3bf 8f6f 	isb	sy
    46ca:	f8d3 3158 	ldr.w	r3, [r3, #344]	; 0x158
    46ce:	4770      	bx	lr

000046d0 <event_clear>:
    46d0:	2200      	movs	r2, #0
    46d2:	f100 0350 	add.w	r3, r0, #80	; 0x50
    46d6:	009b      	lsls	r3, r3, #2
    46d8:	b29b      	uxth	r3, r3
    46da:	f103 2350 	add.w	r3, r3, #1342197760	; 0x50005000
    46de:	f503 3380 	add.w	r3, r3, #65536	; 0x10000
    46e2:	601a      	str	r2, [r3, #0]
    46e4:	681b      	ldr	r3, [r3, #0]
    46e6:	4770      	bx	lr

000046e8 <sys_clock_cycle_get_32>:
    46e8:	b508      	push	{r3, lr}
    46ea:	f7fd fbb5 	bl	1e58 <z_nrf_rtc_timer_read>
    46ee:	bd08      	pop	{r3, pc}

000046f0 <nrfx_isr>:
    46f0:	4700      	bx	r0

000046f2 <nrfx_busy_wait>:
    46f2:	f000 b946 	b.w	4982 <z_impl_k_busy_wait>

000046f6 <nrfx_gppi_event_endpoint_setup>:
    46f6:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    46fa:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    46fe:	4770      	bx	lr

00004700 <nrfx_gppi_task_endpoint_setup>:
    4700:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    4704:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    4708:	4770      	bx	lr

0000470a <nrfx_gppi_channel_endpoints_setup>:
    470a:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    470e:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    4712:	f8c2 0080 	str.w	r0, [r2, #128]	; 0x80
    4716:	4770      	bx	lr

00004718 <nrfx_gppi_channel_alloc>:
    4718:	f7fd bf58 	b.w	25cc <nrfx_dppi_channel_alloc>

0000471c <clock_stop>:
    471c:	b573      	push	{r0, r1, r4, r5, r6, lr}
    471e:	2803      	cmp	r0, #3
    4720:	d85d      	bhi.n	47de <clock_stop+0xc2>
    4722:	e8df f000 	tbb	[pc, r0]
    4726:	1802      	.short	0x1802
    4728:	3426      	.short	0x3426
    472a:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    472e:	2202      	movs	r2, #2
    4730:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    4734:	2201      	movs	r2, #1
    4736:	60da      	str	r2, [r3, #12]
    4738:	2200      	movs	r2, #0
    473a:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    473e:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    4742:	2400      	movs	r4, #0
    4744:	2301      	movs	r3, #1
    4746:	f88d 3007 	strb.w	r3, [sp, #7]
    474a:	2803      	cmp	r0, #3
    474c:	d847      	bhi.n	47de <clock_stop+0xc2>
    474e:	e8df f000 	tbb	[pc, r0]
    4752:	482c      	.short	0x482c
    4754:	8265      	.short	0x8265
    4756:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    475a:	2201      	movs	r2, #1
    475c:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    4760:	605a      	str	r2, [r3, #4]
    4762:	2200      	movs	r2, #0
    4764:	f8c3 2100 	str.w	r2, [r3, #256]	; 0x100
    4768:	f8d3 3100 	ldr.w	r3, [r3, #256]	; 0x100
    476c:	f10d 0407 	add.w	r4, sp, #7
    4770:	e7e8      	b.n	4744 <clock_stop+0x28>
    4772:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    4776:	f44f 7200 	mov.w	r2, #512	; 0x200
    477a:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    477e:	2201      	movs	r2, #1
    4780:	625a      	str	r2, [r3, #36]	; 0x24
    4782:	2200      	movs	r2, #0
    4784:	f8c3 2124 	str.w	r2, [r3, #292]	; 0x124
    4788:	f8d3 3124 	ldr.w	r3, [r3, #292]	; 0x124
    478c:	e7d9      	b.n	4742 <clock_stop+0x26>
    478e:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    4792:	f44f 7280 	mov.w	r2, #256	; 0x100
    4796:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    479a:	2201      	movs	r2, #1
    479c:	61da      	str	r2, [r3, #28]
    479e:	2200      	movs	r2, #0
    47a0:	f8c3 2120 	str.w	r2, [r3, #288]	; 0x120
    47a4:	f8d3 3120 	ldr.w	r3, [r3, #288]	; 0x120
    47a8:	e7cb      	b.n	4742 <clock_stop+0x26>
    47aa:	f242 7510 	movw	r5, #10000	; 0x2710
    47ae:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    47b2:	f8d6 3418 	ldr.w	r3, [r6, #1048]	; 0x418
    47b6:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    47ba:	b934      	cbnz	r4, 47ca <clock_stop+0xae>
    47bc:	b17b      	cbz	r3, 47de <clock_stop+0xc2>
    47be:	2001      	movs	r0, #1
    47c0:	f7ff ff97 	bl	46f2 <nrfx_busy_wait>
    47c4:	3d01      	subs	r5, #1
    47c6:	d1f4      	bne.n	47b2 <clock_stop+0x96>
    47c8:	e009      	b.n	47de <clock_stop+0xc2>
    47ca:	f8d6 2418 	ldr.w	r2, [r6, #1048]	; 0x418
    47ce:	f002 0203 	and.w	r2, r2, #3
    47d2:	7022      	strb	r2, [r4, #0]
    47d4:	b11b      	cbz	r3, 47de <clock_stop+0xc2>
    47d6:	f89d 0007 	ldrb.w	r0, [sp, #7]
    47da:	2801      	cmp	r0, #1
    47dc:	d0f0      	beq.n	47c0 <clock_stop+0xa4>
    47de:	b002      	add	sp, #8
    47e0:	bd70      	pop	{r4, r5, r6, pc}
    47e2:	f242 7510 	movw	r5, #10000	; 0x2710
    47e6:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    47ea:	f8d6 340c 	ldr.w	r3, [r6, #1036]	; 0x40c
    47ee:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    47f2:	b93c      	cbnz	r4, 4804 <clock_stop+0xe8>
    47f4:	2b00      	cmp	r3, #0
    47f6:	d0f2      	beq.n	47de <clock_stop+0xc2>
    47f8:	2001      	movs	r0, #1
    47fa:	f7ff ff7a 	bl	46f2 <nrfx_busy_wait>
    47fe:	3d01      	subs	r5, #1
    4800:	d1f3      	bne.n	47ea <clock_stop+0xce>
    4802:	e7ec      	b.n	47de <clock_stop+0xc2>
    4804:	f8d6 240c 	ldr.w	r2, [r6, #1036]	; 0x40c
    4808:	f002 0201 	and.w	r2, r2, #1
    480c:	7022      	strb	r2, [r4, #0]
    480e:	2b00      	cmp	r3, #0
    4810:	d0e5      	beq.n	47de <clock_stop+0xc2>
    4812:	f89d 0007 	ldrb.w	r0, [sp, #7]
    4816:	2801      	cmp	r0, #1
    4818:	d0ef      	beq.n	47fa <clock_stop+0xde>
    481a:	e7e0      	b.n	47de <clock_stop+0xc2>
    481c:	f242 7510 	movw	r5, #10000	; 0x2710
    4820:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    4824:	f8d6 345c 	ldr.w	r3, [r6, #1116]	; 0x45c
    4828:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    482c:	b93c      	cbnz	r4, 483e <clock_stop+0x122>
    482e:	2b00      	cmp	r3, #0
    4830:	d0d5      	beq.n	47de <clock_stop+0xc2>
    4832:	2001      	movs	r0, #1
    4834:	f7ff ff5d 	bl	46f2 <nrfx_busy_wait>
    4838:	3d01      	subs	r5, #1
    483a:	d1f3      	bne.n	4824 <clock_stop+0x108>
    483c:	e7cf      	b.n	47de <clock_stop+0xc2>
    483e:	f8d6 245c 	ldr.w	r2, [r6, #1116]	; 0x45c
    4842:	f002 0201 	and.w	r2, r2, #1
    4846:	7022      	strb	r2, [r4, #0]
    4848:	2b00      	cmp	r3, #0
    484a:	d0c8      	beq.n	47de <clock_stop+0xc2>
    484c:	f89d 0007 	ldrb.w	r0, [sp, #7]
    4850:	2801      	cmp	r0, #1
    4852:	d0ef      	beq.n	4834 <clock_stop+0x118>
    4854:	e7c3      	b.n	47de <clock_stop+0xc2>
    4856:	f242 7510 	movw	r5, #10000	; 0x2710
    485a:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    485e:	f8d6 3454 	ldr.w	r3, [r6, #1108]	; 0x454
    4862:	03db      	lsls	r3, r3, #15
    4864:	d5bb      	bpl.n	47de <clock_stop+0xc2>
    4866:	b92c      	cbnz	r4, 4874 <clock_stop+0x158>
    4868:	2001      	movs	r0, #1
    486a:	f7ff ff42 	bl	46f2 <nrfx_busy_wait>
    486e:	3d01      	subs	r5, #1
    4870:	d1f5      	bne.n	485e <clock_stop+0x142>
    4872:	e7b4      	b.n	47de <clock_stop+0xc2>
    4874:	f89d 0007 	ldrb.w	r0, [sp, #7]
    4878:	2801      	cmp	r0, #1
    487a:	d0f6      	beq.n	486a <clock_stop+0x14e>
    487c:	e7af      	b.n	47de <clock_stop+0xc2>

0000487e <nrfx_clock_stop>:
    487e:	f7ff bf4d 	b.w	471c <clock_stop>

00004882 <nrf_gpio_reconfigure>:
    4882:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    4884:	4616      	mov	r6, r2
    4886:	e9dd 4708 	ldrd	r4, r7, [sp, #32]
    488a:	9001      	str	r0, [sp, #4]
    488c:	a801      	add	r0, sp, #4
    488e:	461d      	mov	r5, r3
    4890:	f7fd fea2 	bl	25d8 <nrf_gpio_pin_port_decode>
    4894:	9b01      	ldr	r3, [sp, #4]
    4896:	f1b6 0c00 	subs.w	ip, r6, #0
    489a:	bf18      	it	ne
    489c:	f04f 0c01 	movne.w	ip, #1
    48a0:	eb00 0083 	add.w	r0, r0, r3, lsl #2
    48a4:	1e0b      	subs	r3, r1, #0
    48a6:	bf18      	it	ne
    48a8:	2301      	movne	r3, #1
    48aa:	2d00      	cmp	r5, #0
    48ac:	ea43 034c 	orr.w	r3, r3, ip, lsl #1
    48b0:	bf14      	ite	ne
    48b2:	f04f 0c0c 	movne.w	ip, #12
    48b6:	f04f 0c00 	moveq.w	ip, #0
    48ba:	2c00      	cmp	r4, #0
    48bc:	ea43 030c 	orr.w	r3, r3, ip
    48c0:	bf14      	ite	ne
    48c2:	f44f 6c70 	movne.w	ip, #3840	; 0xf00
    48c6:	f04f 0c00 	moveq.w	ip, #0
    48ca:	2f00      	cmp	r7, #0
    48cc:	ea43 030c 	orr.w	r3, r3, ip
    48d0:	bf14      	ite	ne
    48d2:	f44f 3c40 	movne.w	ip, #196608	; 0x30000
    48d6:	f04f 0c00 	moveq.w	ip, #0
    48da:	f8d0 2200 	ldr.w	r2, [r0, #512]	; 0x200
    48de:	ea43 030c 	orr.w	r3, r3, ip
    48e2:	ea22 0303 	bic.w	r3, r2, r3
    48e6:	b101      	cbz	r1, 48ea <nrf_gpio_reconfigure+0x68>
    48e8:	7809      	ldrb	r1, [r1, #0]
    48ea:	b10e      	cbz	r6, 48f0 <nrf_gpio_reconfigure+0x6e>
    48ec:	7836      	ldrb	r6, [r6, #0]
    48ee:	0076      	lsls	r6, r6, #1
    48f0:	4319      	orrs	r1, r3
    48f2:	b10d      	cbz	r5, 48f8 <nrf_gpio_reconfigure+0x76>
    48f4:	782d      	ldrb	r5, [r5, #0]
    48f6:	00ad      	lsls	r5, r5, #2
    48f8:	4331      	orrs	r1, r6
    48fa:	b10c      	cbz	r4, 4900 <nrf_gpio_reconfigure+0x7e>
    48fc:	7824      	ldrb	r4, [r4, #0]
    48fe:	0224      	lsls	r4, r4, #8
    4900:	4329      	orrs	r1, r5
    4902:	b10f      	cbz	r7, 4908 <nrf_gpio_reconfigure+0x86>
    4904:	783f      	ldrb	r7, [r7, #0]
    4906:	043f      	lsls	r7, r7, #16
    4908:	430c      	orrs	r4, r1
    490a:	433c      	orrs	r4, r7
    490c:	f8c0 4200 	str.w	r4, [r0, #512]	; 0x200
    4910:	b003      	add	sp, #12
    4912:	bdf0      	pop	{r4, r5, r6, r7, pc}

00004914 <nrf_gpio_cfg_sense_set>:
    4914:	b51f      	push	{r0, r1, r2, r3, r4, lr}
    4916:	f10d 030f 	add.w	r3, sp, #15
    491a:	9301      	str	r3, [sp, #4]
    491c:	2300      	movs	r3, #0
    491e:	f88d 100f 	strb.w	r1, [sp, #15]
    4922:	461a      	mov	r2, r3
    4924:	4619      	mov	r1, r3
    4926:	9300      	str	r3, [sp, #0]
    4928:	f7ff ffab 	bl	4882 <nrf_gpio_reconfigure>
    492c:	b005      	add	sp, #20
    492e:	f85d fb04 	ldr.w	pc, [sp], #4

00004932 <pin_trigger_disable>:
    4932:	b538      	push	{r3, r4, r5, lr}
    4934:	4605      	mov	r5, r0
    4936:	4608      	mov	r0, r1
    4938:	460c      	mov	r4, r1
    493a:	f7fd fea1 	bl	2680 <pin_in_use_by_te.constprop.0>
    493e:	b1b0      	cbz	r0, 496e <pin_trigger_disable+0x3c>
    4940:	4608      	mov	r0, r1
    4942:	f7fd fe91 	bl	2668 <pin_is_output.constprop.0>
    4946:	b990      	cbnz	r0, 496e <pin_trigger_disable+0x3c>
    4948:	4608      	mov	r0, r1
    494a:	f7fd fe81 	bl	2650 <pin_te_get.constprop.0>
    494e:	2301      	movs	r3, #1
    4950:	682a      	ldr	r2, [r5, #0]
    4952:	4083      	lsls	r3, r0
    4954:	f8c2 3308 	str.w	r3, [r2, #776]	; 0x308
    4958:	682a      	ldr	r2, [r5, #0]
    495a:	b203      	sxth	r3, r0
    495c:	eb02 0383 	add.w	r3, r2, r3, lsl #2
    4960:	f8d3 2510 	ldr.w	r2, [r3, #1296]	; 0x510
    4964:	f022 0203 	bic.w	r2, r2, #3
    4968:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    496c:	bd38      	pop	{r3, r4, r5, pc}
    496e:	4620      	mov	r0, r4
    4970:	e8bd 4038 	ldmia.w	sp!, {r3, r4, r5, lr}
    4974:	2100      	movs	r1, #0
    4976:	f7ff bfcd 	b.w	4914 <nrf_gpio_cfg_sense_set>

0000497a <nrfx_gpiote_pin_uninit>:
    497a:	f7fd bf05 	b.w	2788 <pin_uninit>

0000497e <nrfx_gpiote_trigger_disable>:
    497e:	f7ff bfd8 	b.w	4932 <pin_trigger_disable>

00004982 <z_impl_k_busy_wait>:
    4982:	b108      	cbz	r0, 4988 <z_impl_k_busy_wait+0x6>
    4984:	f7fc bc9e 	b.w	12c4 <arch_busy_wait>
    4988:	4770      	bx	lr

0000498a <z_device_state_init>:
    498a:	4770      	bx	lr

0000498c <z_impl_device_is_ready>:
    498c:	b140      	cbz	r0, 49a0 <z_impl_device_is_ready+0x14>
    498e:	68c3      	ldr	r3, [r0, #12]
    4990:	7858      	ldrb	r0, [r3, #1]
    4992:	f010 0001 	ands.w	r0, r0, #1
    4996:	bf1e      	ittt	ne
    4998:	7818      	ldrbne	r0, [r3, #0]
    499a:	fab0 f080 	clzne	r0, r0
    499e:	0940      	lsrne	r0, r0, #5
    49a0:	4770      	bx	lr

000049a2 <arch_system_halt>:
    49a2:	f3ef 8311 	mrs	r3, BASEPRI
    49a6:	2320      	movs	r3, #32
    49a8:	f383 8812 	msr	BASEPRI_MAX, r3
    49ac:	f3bf 8f6f 	isb	sy
    49b0:	e7fe      	b.n	49b0 <arch_system_halt+0xe>

000049b2 <k_sys_fatal_error_handler>:
    49b2:	b508      	push	{r3, lr}
    49b4:	f7ff fff5 	bl	49a2 <arch_system_halt>

000049b8 <do_device_init>:
    49b8:	b510      	push	{r4, lr}
    49ba:	e9d0 3400 	ldrd	r3, r4, [r0]
    49be:	b933      	cbnz	r3, 49ce <do_device_init+0x16>
    49c0:	2000      	movs	r0, #0
    49c2:	68e2      	ldr	r2, [r4, #12]
    49c4:	7853      	ldrb	r3, [r2, #1]
    49c6:	f043 0301 	orr.w	r3, r3, #1
    49ca:	7053      	strb	r3, [r2, #1]
    49cc:	bd10      	pop	{r4, pc}
    49ce:	4620      	mov	r0, r4
    49d0:	4798      	blx	r3
    49d2:	2800      	cmp	r0, #0
    49d4:	d0f4      	beq.n	49c0 <do_device_init+0x8>
    49d6:	2800      	cmp	r0, #0
    49d8:	bfb8      	it	lt
    49da:	4240      	neglt	r0, r0
    49dc:	28ff      	cmp	r0, #255	; 0xff
    49de:	bfa8      	it	ge
    49e0:	20ff      	movge	r0, #255	; 0xff
    49e2:	68e3      	ldr	r3, [r4, #12]
    49e4:	7018      	strb	r0, [r3, #0]
    49e6:	e7ec      	b.n	49c2 <do_device_init+0xa>

000049e8 <z_early_memset>:
    49e8:	f000 b8e6 	b.w	4bb8 <memset>

000049ec <z_early_memcpy>:
    49ec:	f000 b8d7 	b.w	4b9e <memcpy>

000049f0 <z_init_static>:
    49f0:	4770      	bx	lr

000049f2 <idle>:
    49f2:	2420      	movs	r4, #32
    49f4:	b508      	push	{r3, lr}
    49f6:	f3ef 8311 	mrs	r3, BASEPRI
    49fa:	f384 8812 	msr	BASEPRI_MAX, r4
    49fe:	f3bf 8f6f 	isb	sy
    4a02:	f7ff fcce 	bl	43a2 <arch_cpu_idle>
    4a06:	e7f6      	b.n	49f6 <idle+0x4>

00004a08 <k_is_in_isr>:
    4a08:	f3ef 8005 	mrs	r0, IPSR
    4a0c:	3800      	subs	r0, #0
    4a0e:	bf18      	it	ne
    4a10:	2001      	movne	r0, #1
    4a12:	4770      	bx	lr

00004a14 <z_impl_k_thread_start>:
    4a14:	f7fe bd26 	b.w	3464 <z_sched_start>

00004a18 <sys_dlist_remove>:
    4a18:	e9d0 3200 	ldrd	r3, r2, [r0]
    4a1c:	6013      	str	r3, [r2, #0]
    4a1e:	605a      	str	r2, [r3, #4]
    4a20:	2300      	movs	r3, #0
    4a22:	e9c0 3300 	strd	r3, r3, [r0]
    4a26:	4770      	bx	lr

00004a28 <unpend_thread_no_timeout>:
    4a28:	b508      	push	{r3, lr}
    4a2a:	f7ff fff5 	bl	4a18 <sys_dlist_remove>
    4a2e:	7b43      	ldrb	r3, [r0, #13]
    4a30:	f023 0302 	bic.w	r3, r3, #2
    4a34:	7343      	strb	r3, [r0, #13]
    4a36:	2300      	movs	r3, #0
    4a38:	6083      	str	r3, [r0, #8]
    4a3a:	bd08      	pop	{r3, pc}

00004a3c <add_to_waitq_locked>:
    4a3c:	b538      	push	{r3, r4, r5, lr}
    4a3e:	4604      	mov	r4, r0
    4a40:	460d      	mov	r5, r1
    4a42:	f7fe fb91 	bl	3168 <unready_thread>
    4a46:	7b63      	ldrb	r3, [r4, #13]
    4a48:	f043 0302 	orr.w	r3, r3, #2
    4a4c:	7363      	strb	r3, [r4, #13]
    4a4e:	b1e5      	cbz	r5, 4a8a <add_to_waitq_locked+0x4e>
    4a50:	60a5      	str	r5, [r4, #8]
    4a52:	682b      	ldr	r3, [r5, #0]
    4a54:	429d      	cmp	r5, r3
    4a56:	d109      	bne.n	4a6c <add_to_waitq_locked+0x30>
    4a58:	686b      	ldr	r3, [r5, #4]
    4a5a:	e9c4 5300 	strd	r5, r3, [r4]
    4a5e:	601c      	str	r4, [r3, #0]
    4a60:	606c      	str	r4, [r5, #4]
    4a62:	e012      	b.n	4a8a <add_to_waitq_locked+0x4e>
    4a64:	686a      	ldr	r2, [r5, #4]
    4a66:	429a      	cmp	r2, r3
    4a68:	d0f6      	beq.n	4a58 <add_to_waitq_locked+0x1c>
    4a6a:	681b      	ldr	r3, [r3, #0]
    4a6c:	2b00      	cmp	r3, #0
    4a6e:	d0f3      	beq.n	4a58 <add_to_waitq_locked+0x1c>
    4a70:	f994 200e 	ldrsb.w	r2, [r4, #14]
    4a74:	f993 100e 	ldrsb.w	r1, [r3, #14]
    4a78:	428a      	cmp	r2, r1
    4a7a:	d0f3      	beq.n	4a64 <add_to_waitq_locked+0x28>
    4a7c:	4291      	cmp	r1, r2
    4a7e:	ddf1      	ble.n	4a64 <add_to_waitq_locked+0x28>
    4a80:	685a      	ldr	r2, [r3, #4]
    4a82:	e9c4 3200 	strd	r3, r2, [r4]
    4a86:	6014      	str	r4, [r2, #0]
    4a88:	605c      	str	r4, [r3, #4]
    4a8a:	bd38      	pop	{r3, r4, r5, pc}

00004a8c <z_ready_thread>:
    4a8c:	b510      	push	{r4, lr}
    4a8e:	f3ef 8411 	mrs	r4, BASEPRI
    4a92:	2320      	movs	r3, #32
    4a94:	f383 8812 	msr	BASEPRI_MAX, r3
    4a98:	f3bf 8f6f 	isb	sy
    4a9c:	f7fe fb8e 	bl	31bc <ready_thread>
    4aa0:	f384 8811 	msr	BASEPRI, r4
    4aa4:	f3bf 8f6f 	isb	sy
    4aa8:	bd10      	pop	{r4, pc}

00004aaa <z_impl_k_thread_suspend>:
    4aaa:	b510      	push	{r4, lr}
    4aac:	4604      	mov	r4, r0
    4aae:	3018      	adds	r0, #24
    4ab0:	f000 f85c 	bl	4b6c <z_abort_timeout>
    4ab4:	f3ef 8111 	mrs	r1, BASEPRI
    4ab8:	2320      	movs	r3, #32
    4aba:	f383 8812 	msr	BASEPRI_MAX, r3
    4abe:	f3bf 8f6f 	isb	sy
    4ac2:	7b62      	ldrb	r2, [r4, #13]
    4ac4:	f012 0210 	ands.w	r2, r2, #16
    4ac8:	d004      	beq.n	4ad4 <z_impl_k_thread_suspend+0x2a>
    4aca:	f381 8811 	msr	BASEPRI, r1
    4ace:	f3bf 8f6f 	isb	sy
    4ad2:	bd10      	pop	{r4, pc}
    4ad4:	4620      	mov	r0, r4
    4ad6:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    4ada:	f7fe bbb5 	b.w	3248 <z_thread_halt>

00004ade <z_sched_wake_thread>:
    4ade:	b538      	push	{r3, r4, r5, lr}
    4ae0:	4604      	mov	r4, r0
    4ae2:	f3ef 8511 	mrs	r5, BASEPRI
    4ae6:	2320      	movs	r3, #32
    4ae8:	f383 8812 	msr	BASEPRI_MAX, r3
    4aec:	f3bf 8f6f 	isb	sy
    4af0:	7b43      	ldrb	r3, [r0, #13]
    4af2:	f013 0f28 	tst.w	r3, #40	; 0x28
    4af6:	d10b      	bne.n	4b10 <z_sched_wake_thread+0x32>
    4af8:	6883      	ldr	r3, [r0, #8]
    4afa:	b10b      	cbz	r3, 4b00 <z_sched_wake_thread+0x22>
    4afc:	f7ff ff94 	bl	4a28 <unpend_thread_no_timeout>
    4b00:	7b63      	ldrb	r3, [r4, #13]
    4b02:	b951      	cbnz	r1, 4b1a <z_sched_wake_thread+0x3c>
    4b04:	f003 03fb 	and.w	r3, r3, #251	; 0xfb
    4b08:	4620      	mov	r0, r4
    4b0a:	7363      	strb	r3, [r4, #13]
    4b0c:	f7fe fb56 	bl	31bc <ready_thread>
    4b10:	f385 8811 	msr	BASEPRI, r5
    4b14:	f3bf 8f6f 	isb	sy
    4b18:	bd38      	pop	{r3, r4, r5, pc}
    4b1a:	f003 03eb 	and.w	r3, r3, #235	; 0xeb
    4b1e:	e7f3      	b.n	4b08 <z_sched_wake_thread+0x2a>

00004b20 <z_thread_timeout>:
    4b20:	2101      	movs	r1, #1
    4b22:	3818      	subs	r0, #24
    4b24:	f7ff bfdb 	b.w	4ade <z_sched_wake_thread>

00004b28 <z_thread_abort>:
    4b28:	f3ef 8111 	mrs	r1, BASEPRI
    4b2c:	2220      	movs	r2, #32
    4b2e:	f382 8812 	msr	BASEPRI_MAX, r2
    4b32:	f3bf 8f6f 	isb	sy
    4b36:	7b02      	ldrb	r2, [r0, #12]
    4b38:	07d2      	lsls	r2, r2, #31
    4b3a:	d50c      	bpl.n	4b56 <z_thread_abort+0x2e>
    4b3c:	f381 8811 	msr	BASEPRI, r1
    4b40:	f3bf 8f6f 	isb	sy
    4b44:	2300      	movs	r3, #0
    4b46:	f383 8811 	msr	BASEPRI, r3
    4b4a:	f3bf 8f6f 	isb	sy
    4b4e:	2304      	movs	r3, #4
    4b50:	4618      	mov	r0, r3
    4b52:	df02      	svc	2
    4b54:	4770      	bx	lr
    4b56:	7b43      	ldrb	r3, [r0, #13]
    4b58:	071b      	lsls	r3, r3, #28
    4b5a:	d504      	bpl.n	4b66 <z_thread_abort+0x3e>
    4b5c:	f381 8811 	msr	BASEPRI, r1
    4b60:	f3bf 8f6f 	isb	sy
    4b64:	4770      	bx	lr
    4b66:	2201      	movs	r2, #1
    4b68:	f7fe bb6e 	b.w	3248 <z_thread_halt>

00004b6c <z_abort_timeout>:
    4b6c:	b510      	push	{r4, lr}
    4b6e:	f3ef 8411 	mrs	r4, BASEPRI
    4b72:	2220      	movs	r2, #32
    4b74:	f382 8812 	msr	BASEPRI_MAX, r2
    4b78:	f3bf 8f6f 	isb	sy
    4b7c:	6803      	ldr	r3, [r0, #0]
    4b7e:	b13b      	cbz	r3, 4b90 <z_abort_timeout+0x24>
    4b80:	f7fe fe4a 	bl	3818 <remove_timeout>
    4b84:	2000      	movs	r0, #0
    4b86:	f384 8811 	msr	BASEPRI, r4
    4b8a:	f3bf 8f6f 	isb	sy
    4b8e:	bd10      	pop	{r4, pc}
    4b90:	f06f 0015 	mvn.w	r0, #21
    4b94:	e7f7      	b.n	4b86 <z_abort_timeout+0x1a>

00004b96 <sys_clock_tick_get_32>:
    4b96:	b508      	push	{r3, lr}
    4b98:	f7fe ff5c 	bl	3a54 <sys_clock_tick_get>
    4b9c:	bd08      	pop	{r3, pc}

00004b9e <memcpy>:
    4b9e:	440a      	add	r2, r1
    4ba0:	1e43      	subs	r3, r0, #1
    4ba2:	4291      	cmp	r1, r2
    4ba4:	d100      	bne.n	4ba8 <memcpy+0xa>
    4ba6:	4770      	bx	lr
    4ba8:	b510      	push	{r4, lr}
    4baa:	f811 4b01 	ldrb.w	r4, [r1], #1
    4bae:	4291      	cmp	r1, r2
    4bb0:	f803 4f01 	strb.w	r4, [r3, #1]!
    4bb4:	d1f9      	bne.n	4baa <memcpy+0xc>
    4bb6:	bd10      	pop	{r4, pc}

00004bb8 <memset>:
    4bb8:	4402      	add	r2, r0
    4bba:	4603      	mov	r3, r0
    4bbc:	4293      	cmp	r3, r2
    4bbe:	d100      	bne.n	4bc2 <memset+0xa>
    4bc0:	4770      	bx	lr
    4bc2:	f803 1b01 	strb.w	r1, [r3], #1
    4bc6:	e7f9      	b.n	4bbc <memset+0x4>

00004bc8 <strnlen>:
    4bc8:	4602      	mov	r2, r0
    4bca:	4401      	add	r1, r0
    4bcc:	b510      	push	{r4, lr}
    4bce:	428a      	cmp	r2, r1
    4bd0:	4613      	mov	r3, r2
    4bd2:	d003      	beq.n	4bdc <strnlen+0x14>
    4bd4:	781c      	ldrb	r4, [r3, #0]
    4bd6:	3201      	adds	r2, #1
    4bd8:	2c00      	cmp	r4, #0
    4bda:	d1f8      	bne.n	4bce <strnlen+0x6>
    4bdc:	1a18      	subs	r0, r3, r0
    4bde:	bd10      	pop	{r4, pc}

00004be0 <__ultoa_invert>:
    4be0:	b5f0      	push	{r4, r5, r6, r7, lr}
    4be2:	f1c3 0737 	rsb	r7, r3, #55	; 0x37
    4be6:	4604      	mov	r4, r0
    4be8:	f003 031f 	and.w	r3, r3, #31
    4bec:	4610      	mov	r0, r2
    4bee:	b2ff      	uxtb	r7, r7
    4bf0:	2b08      	cmp	r3, #8
    4bf2:	b2e6      	uxtb	r6, r4
    4bf4:	d032      	beq.n	4c5c <__ultoa_invert+0x7c>
    4bf6:	2b10      	cmp	r3, #16
    4bf8:	d03d      	beq.n	4c76 <__ultoa_invert+0x96>
    4bfa:	0865      	lsrs	r5, r4, #1
    4bfc:	08a4      	lsrs	r4, r4, #2
    4bfe:	ea45 75c1 	orr.w	r5, r5, r1, lsl #31
    4c02:	ea44 7481 	orr.w	r4, r4, r1, lsl #30
    4c06:	088a      	lsrs	r2, r1, #2
    4c08:	192d      	adds	r5, r5, r4
    4c0a:	eb42 0251 	adc.w	r2, r2, r1, lsr #1
    4c0e:	0929      	lsrs	r1, r5, #4
    4c10:	ea41 7102 	orr.w	r1, r1, r2, lsl #28
    4c14:	186d      	adds	r5, r5, r1
    4c16:	eb42 1212 	adc.w	r2, r2, r2, lsr #4
    4c1a:	0a29      	lsrs	r1, r5, #8
    4c1c:	ea41 6102 	orr.w	r1, r1, r2, lsl #24
    4c20:	186d      	adds	r5, r5, r1
    4c22:	eb42 2212 	adc.w	r2, r2, r2, lsr #8
    4c26:	0c29      	lsrs	r1, r5, #16
    4c28:	ea41 4102 	orr.w	r1, r1, r2, lsl #16
    4c2c:	186d      	adds	r5, r5, r1
    4c2e:	eb42 4212 	adc.w	r2, r2, r2, lsr #16
    4c32:	18ad      	adds	r5, r5, r2
    4c34:	f142 0200 	adc.w	r2, r2, #0
    4c38:	08ec      	lsrs	r4, r5, #3
    4c3a:	ea44 7442 	orr.w	r4, r4, r2, lsl #29
    4c3e:	08d1      	lsrs	r1, r2, #3
    4c40:	eb04 0284 	add.w	r2, r4, r4, lsl #2
    4c44:	eba6 0542 	sub.w	r5, r6, r2, lsl #1
    4c48:	b2ed      	uxtb	r5, r5
    4c4a:	2d09      	cmp	r5, #9
    4c4c:	d90c      	bls.n	4c68 <__ultoa_invert+0x88>
    4c4e:	3401      	adds	r4, #1
    4c50:	f1a5 050a 	sub.w	r5, r5, #10
    4c54:	f141 0100 	adc.w	r1, r1, #0
    4c58:	b2ed      	uxtb	r5, r5
    4c5a:	e012      	b.n	4c82 <__ultoa_invert+0xa2>
    4c5c:	08e4      	lsrs	r4, r4, #3
    4c5e:	f006 0507 	and.w	r5, r6, #7
    4c62:	ea44 7441 	orr.w	r4, r4, r1, lsl #29
    4c66:	08c9      	lsrs	r1, r1, #3
    4c68:	3530      	adds	r5, #48	; 0x30
    4c6a:	ea54 0201 	orrs.w	r2, r4, r1
    4c6e:	f800 5b01 	strb.w	r5, [r0], #1
    4c72:	d1bd      	bne.n	4bf0 <__ultoa_invert+0x10>
    4c74:	bdf0      	pop	{r4, r5, r6, r7, pc}
    4c76:	0924      	lsrs	r4, r4, #4
    4c78:	f006 050f 	and.w	r5, r6, #15
    4c7c:	ea44 7401 	orr.w	r4, r4, r1, lsl #28
    4c80:	0909      	lsrs	r1, r1, #4
    4c82:	2d09      	cmp	r5, #9
    4c84:	bf84      	itt	hi
    4c86:	19ed      	addhi	r5, r5, r7
    4c88:	b2ed      	uxtbhi	r5, r5
    4c8a:	e7ed      	b.n	4c68 <__ultoa_invert+0x88>

00004c8c <__aeabi_read_tp>:
    4c8c:	4801      	ldr	r0, [pc, #4]	; (4c94 <__aeabi_read_tp+0x8>)
    4c8e:	6800      	ldr	r0, [r0, #0]
    4c90:	4770      	bx	lr
    4c92:	0000      	.short	0x0000
    4c94:	20000278 	.word	0x20000278
