
zephyr.elf:     file format elf32-littlearm


Disassembly of section rom_start:

00000000 <_vector_table>:
   0:	38 11 00 20 51 0a 00 00 0d 43 00 00 3d 0a 00 00     8.. Q....C..=...
  10:	3d 0a 00 00 3d 0a 00 00 3d 0a 00 00 3d 0a 00 00     =...=...=...=...
	...
  2c:	5d 0b 00 00 3d 0a 00 00 00 00 00 00 1d 0b 00 00     ]...=...........
  3c:	3d 0a 00 00                                         =...

00000040 <_irq_vector_table>:
  40:	cd 0c 00 00 cd 0c 00 00 cd 0c 00 00 cd 0c 00 00     ................
  50:	cd 0c 00 00 cd 0c 00 00 cd 0c 00 00 cd 0c 00 00     ................
  60:	cd 0c 00 00 cd 0c 00 00 cd 0c 00 00 cd 0c 00 00     ................
  70:	cd 0c 00 00 cd 0c 00 00 cd 0c 00 00 cd 0c 00 00     ................
  80:	cd 0c 00 00 cd 0c 00 00 cd 0c 00 00 cd 0c 00 00     ................
  90:	cd 0c 00 00 cd 0c 00 00 cd 0c 00 00 cd 0c 00 00     ................
  a0:	cd 0c 00 00 cd 0c 00 00 cd 0c 00 00 cd 0c 00 00     ................
  b0:	cd 0c 00 00 cd 0c 00 00 cd 0c 00 00 cd 0c 00 00     ................
  c0:	cd 0c 00 00 cd 0c 00 00 cd 0c 00 00 cd 0c 00 00     ................
  d0:	cd 0c 00 00 cd 0c 00 00 cd 0c 00 00 cd 0c 00 00     ................
  e0:	cd 0c 00 00 cd 0c 00 00 cd 0c 00 00 cd 0c 00 00     ................
  f0:	cd 0c 00 00 cd 0c 00 00 cd 0c 00 00 cd 0c 00 00     ................
 100:	cd 0c 00 00 cd 0c 00 00 cd 0c 00 00 cd 0c 00 00     ................
 110:	cd 0c 00 00 cd 0c 00 00 cd 0c 00 00 cd 0c 00 00     ................
 120:	cd 0c 00 00 cd 0c 00 00 cd 0c 00 00 cd 0c 00 00     ................
 130:	cd 0c 00 00 cd 0c 00 00 cd 0c 00 00 cd 0c 00 00     ................
 140:	cd 0c 00 00 cd 0c 00 00 cd 0c 00 00 cd 0c 00 00     ................
 150:	cd 0c 00 00                                         ....

Disassembly of section text:

00000154 <gpio_pin_toggle_dt.constprop.0.isra.0>:
     154:	4802      	ldr	r0, [pc, #8]	; (160 <gpio_pin_toggle_dt.constprop.0.isra.0+0xc>)
     156:	f04f 5180 	mov.w	r1, #268435456	; 0x10000000
     15a:	6883      	ldr	r3, [r0, #8]
     15c:	695b      	ldr	r3, [r3, #20]
     15e:	4718      	bx	r3
     160:	00004ca8 	.word	0x00004ca8

00000164 <init_fun>:
     164:	b570      	push	{r4, r5, r6, lr}
     166:	4c7f      	ldr	r4, [pc, #508]	; (364 <CONFIG_SRAM_SIZE+0x1a4>)
     168:	487f      	ldr	r0, [pc, #508]	; (368 <CONFIG_SRAM_SIZE+0x1a8>)
     16a:	f003 fc83 	bl	3a74 <puts>
     16e:	f8d4 2100 	ldr.w	r2, [r4, #256]	; 0x100
     172:	497e      	ldr	r1, [pc, #504]	; (36c <CONFIG_SRAM_SIZE+0x1ac>)
     174:	487e      	ldr	r0, [pc, #504]	; (370 <CONFIG_SRAM_SIZE+0x1b0>)
     176:	f003 fc6b 	bl	3a50 <printf>
     17a:	f8d4 2104 	ldr.w	r2, [r4, #260]	; 0x104
     17e:	497d      	ldr	r1, [pc, #500]	; (374 <CONFIG_SRAM_SIZE+0x1b4>)
     180:	487d      	ldr	r0, [pc, #500]	; (378 <CONFIG_SRAM_SIZE+0x1b8>)
     182:	f003 fc65 	bl	3a50 <printf>
     186:	f8d4 2108 	ldr.w	r2, [r4, #264]	; 0x108
     18a:	497c      	ldr	r1, [pc, #496]	; (37c <CONFIG_SRAM_SIZE+0x1bc>)
     18c:	487c      	ldr	r0, [pc, #496]	; (380 <CONFIG_SRAM_SIZE+0x1c0>)
     18e:	f003 fc5f 	bl	3a50 <printf>
     192:	f8d4 2180 	ldr.w	r2, [r4, #384]	; 0x180
     196:	497b      	ldr	r1, [pc, #492]	; (384 <CONFIG_SRAM_SIZE+0x1c4>)
     198:	487b      	ldr	r0, [pc, #492]	; (388 <CONFIG_SRAM_SIZE+0x1c8>)
     19a:	f003 fc59 	bl	3a50 <printf>
     19e:	f8d4 2184 	ldr.w	r2, [r4, #388]	; 0x184
     1a2:	497a      	ldr	r1, [pc, #488]	; (38c <CONFIG_SRAM_SIZE+0x1cc>)
     1a4:	487a      	ldr	r0, [pc, #488]	; (390 <CONFIG_SRAM_SIZE+0x1d0>)
     1a6:	f003 fc53 	bl	3a50 <printf>
     1aa:	f8d4 2188 	ldr.w	r2, [r4, #392]	; 0x188
     1ae:	4979      	ldr	r1, [pc, #484]	; (394 <CONFIG_SRAM_SIZE+0x1d4>)
     1b0:	4879      	ldr	r0, [pc, #484]	; (398 <CONFIG_SRAM_SIZE+0x1d8>)
     1b2:	f003 fc4d 	bl	3a50 <printf>
     1b6:	f8d4 2300 	ldr.w	r2, [r4, #768]	; 0x300
     1ba:	4978      	ldr	r1, [pc, #480]	; (39c <CONFIG_SRAM_SIZE+0x1dc>)
     1bc:	4878      	ldr	r0, [pc, #480]	; (3a0 <CONFIG_SRAM_SIZE+0x1e0>)
     1be:	f003 fc47 	bl	3a50 <printf>
     1c2:	f8d4 2304 	ldr.w	r2, [r4, #772]	; 0x304
     1c6:	4977      	ldr	r1, [pc, #476]	; (3a4 <CONFIG_SRAM_SIZE+0x1e4>)
     1c8:	4877      	ldr	r0, [pc, #476]	; (3a8 <CONFIG_SRAM_SIZE+0x1e8>)
     1ca:	f003 fc41 	bl	3a50 <printf>
     1ce:	f8d4 2308 	ldr.w	r2, [r4, #776]	; 0x308
     1d2:	4976      	ldr	r1, [pc, #472]	; (3ac <CONFIG_SRAM_SIZE+0x1ec>)
     1d4:	4876      	ldr	r0, [pc, #472]	; (3b0 <CONFIG_SRAM_SIZE+0x1f0>)
     1d6:	f003 fc3b 	bl	3a50 <printf>
     1da:	f8d4 2400 	ldr.w	r2, [r4, #1024]	; 0x400
     1de:	4975      	ldr	r1, [pc, #468]	; (3b4 <CONFIG_SRAM_SIZE+0x1f4>)
     1e0:	4875      	ldr	r0, [pc, #468]	; (3b8 <CONFIG_SRAM_SIZE+0x1f8>)
     1e2:	f003 fc35 	bl	3a50 <printf>
     1e6:	f8d4 2404 	ldr.w	r2, [r4, #1028]	; 0x404
     1ea:	4974      	ldr	r1, [pc, #464]	; (3bc <CONFIG_SRAM_SIZE+0x1fc>)
     1ec:	4874      	ldr	r0, [pc, #464]	; (3c0 <CONFIG_SRAM_SIZE+0x200>)
     1ee:	f003 fc2f 	bl	3a50 <printf>
     1f2:	f8d4 3440 	ldr.w	r3, [r4, #1088]	; 0x440
     1f6:	2100      	movs	r1, #0
     1f8:	4a72      	ldr	r2, [pc, #456]	; (3c4 <CONFIG_SRAM_SIZE+0x204>)
     1fa:	4873      	ldr	r0, [pc, #460]	; (3c8 <CONFIG_SRAM_SIZE+0x208>)
     1fc:	f003 fc28 	bl	3a50 <printf>
     200:	2311      	movs	r3, #17
     202:	f8c4 3440 	str.w	r3, [r4, #1088]	; 0x440
     206:	f8d4 3440 	ldr.w	r3, [r4, #1088]	; 0x440
     20a:	2100      	movs	r1, #0
     20c:	4a6d      	ldr	r2, [pc, #436]	; (3c4 <CONFIG_SRAM_SIZE+0x204>)
     20e:	486e      	ldr	r0, [pc, #440]	; (3c8 <CONFIG_SRAM_SIZE+0x208>)
     210:	f003 fc1e 	bl	3a50 <printf>
     214:	f8d4 3480 	ldr.w	r3, [r4, #1152]	; 0x480
     218:	2100      	movs	r1, #0
     21a:	4a6c      	ldr	r2, [pc, #432]	; (3cc <CONFIG_SRAM_SIZE+0x20c>)
     21c:	486c      	ldr	r0, [pc, #432]	; (3d0 <CONFIG_SRAM_SIZE+0x210>)
     21e:	f003 fc17 	bl	3a50 <printf>
     222:	f8d4 3484 	ldr.w	r3, [r4, #1156]	; 0x484
     226:	2100      	movs	r1, #0
     228:	4a6a      	ldr	r2, [pc, #424]	; (3d4 <CONFIG_SRAM_SIZE+0x214>)
     22a:	486b      	ldr	r0, [pc, #428]	; (3d8 <CONFIG_SRAM_SIZE+0x218>)
     22c:	f003 fc10 	bl	3a50 <printf>
     230:	f8d4 34c0 	ldr.w	r3, [r4, #1216]	; 0x4c0
     234:	2100      	movs	r1, #0
     236:	4a69      	ldr	r2, [pc, #420]	; (3dc <CONFIG_SRAM_SIZE+0x21c>)
     238:	4869      	ldr	r0, [pc, #420]	; (3e0 <CONFIG_SRAM_SIZE+0x220>)
     23a:	f003 fc09 	bl	3a50 <printf>
     23e:	f8d4 34c4 	ldr.w	r3, [r4, #1220]	; 0x4c4
     242:	2100      	movs	r1, #0
     244:	4a67      	ldr	r2, [pc, #412]	; (3e4 <CONFIG_SRAM_SIZE+0x224>)
     246:	4868      	ldr	r0, [pc, #416]	; (3e8 <CONFIG_SRAM_SIZE+0x228>)
     248:	f003 fc02 	bl	3a50 <printf>
     24c:	f8d4 3500 	ldr.w	r3, [r4, #1280]	; 0x500
     250:	2100      	movs	r1, #0
     252:	4a66      	ldr	r2, [pc, #408]	; (3ec <CONFIG_SRAM_SIZE+0x22c>)
     254:	4866      	ldr	r0, [pc, #408]	; (3f0 <CONFIG_SRAM_SIZE+0x230>)
     256:	f003 fbfb 	bl	3a50 <printf>
     25a:	f8d4 3508 	ldr.w	r3, [r4, #1288]	; 0x508
     25e:	2101      	movs	r1, #1
     260:	4a64      	ldr	r2, [pc, #400]	; (3f4 <CONFIG_SRAM_SIZE+0x234>)
     262:	4863      	ldr	r0, [pc, #396]	; (3f0 <CONFIG_SRAM_SIZE+0x230>)
     264:	f003 fbf4 	bl	3a50 <printf>
     268:	f8d4 3504 	ldr.w	r3, [r4, #1284]	; 0x504
     26c:	2100      	movs	r1, #0
     26e:	4a62      	ldr	r2, [pc, #392]	; (3f8 <CONFIG_SRAM_SIZE+0x238>)
     270:	4862      	ldr	r0, [pc, #392]	; (3fc <CONFIG_SRAM_SIZE+0x23c>)
     272:	f003 fbed 	bl	3a50 <printf>
     276:	f8d4 350c 	ldr.w	r3, [r4, #1292]	; 0x50c
     27a:	2101      	movs	r1, #1
     27c:	4a60      	ldr	r2, [pc, #384]	; (400 <CONFIG_FLASH_SIZE>)
     27e:	485f      	ldr	r0, [pc, #380]	; (3fc <CONFIG_SRAM_SIZE+0x23c>)
     280:	f003 fbe6 	bl	3a50 <printf>
     284:	f8d4 3540 	ldr.w	r3, [r4, #1344]	; 0x540
     288:	2100      	movs	r1, #0
     28a:	4a5e      	ldr	r2, [pc, #376]	; (404 <CONFIG_FLASH_SIZE+0x4>)
     28c:	485e      	ldr	r0, [pc, #376]	; (408 <CONFIG_FLASH_SIZE+0x8>)
     28e:	f003 fbdf 	bl	3a50 <printf>
     292:	f8d4 3548 	ldr.w	r3, [r4, #1352]	; 0x548
     296:	2101      	movs	r1, #1
     298:	4a5c      	ldr	r2, [pc, #368]	; (40c <CONFIG_FLASH_SIZE+0xc>)
     29a:	485b      	ldr	r0, [pc, #364]	; (408 <CONFIG_FLASH_SIZE+0x8>)
     29c:	f003 fbd8 	bl	3a50 <printf>
     2a0:	f8d4 3544 	ldr.w	r3, [r4, #1348]	; 0x544
     2a4:	2100      	movs	r1, #0
     2a6:	4a5a      	ldr	r2, [pc, #360]	; (410 <CONFIG_FLASH_SIZE+0x10>)
     2a8:	485a      	ldr	r0, [pc, #360]	; (414 <CONFIG_FLASH_SIZE+0x14>)
     2aa:	f003 fbd1 	bl	3a50 <printf>
     2ae:	f8d4 354c 	ldr.w	r3, [r4, #1356]	; 0x54c
     2b2:	2101      	movs	r1, #1
     2b4:	4a58      	ldr	r2, [pc, #352]	; (418 <CONFIG_FLASH_SIZE+0x18>)
     2b6:	4857      	ldr	r0, [pc, #348]	; (414 <CONFIG_FLASH_SIZE+0x14>)
     2b8:	f003 fbca 	bl	3a50 <printf>
     2bc:	2400      	movs	r4, #0
     2be:	4d57      	ldr	r5, [pc, #348]	; (41c <CONFIG_FLASH_SIZE+0x1c>)
     2c0:	00a2      	lsls	r2, r4, #2
     2c2:	f102 42a0 	add.w	r2, r2, #1342177280	; 0x50000000
     2c6:	f502 5258 	add.w	r2, r2, #13824	; 0x3600
     2ca:	4621      	mov	r1, r4
     2cc:	4628      	mov	r0, r5
     2ce:	6813      	ldr	r3, [r2, #0]
     2d0:	3401      	adds	r4, #1
     2d2:	f003 fbbd 	bl	3a50 <printf>
     2d6:	2c40      	cmp	r4, #64	; 0x40
     2d8:	d1f2      	bne.n	2c0 <CONFIG_SRAM_SIZE+0x100>
     2da:	2400      	movs	r4, #0
     2dc:	4d50      	ldr	r5, [pc, #320]	; (420 <CONFIG_FLASH_SIZE+0x20>)
     2de:	00a2      	lsls	r2, r4, #2
     2e0:	f102 42a0 	add.w	r2, r2, #1342177280	; 0x50000000
     2e4:	f502 525c 	add.w	r2, r2, #14080	; 0x3700
     2e8:	4621      	mov	r1, r4
     2ea:	4628      	mov	r0, r5
     2ec:	6813      	ldr	r3, [r2, #0]
     2ee:	3401      	adds	r4, #1
     2f0:	f003 fbae 	bl	3a50 <printf>
     2f4:	2c40      	cmp	r4, #64	; 0x40
     2f6:	d1f2      	bne.n	2de <CONFIG_SRAM_SIZE+0x11e>
     2f8:	2500      	movs	r5, #0
     2fa:	4e4a      	ldr	r6, [pc, #296]	; (424 <CONFIG_FLASH_SIZE+0x24>)
     2fc:	00ac      	lsls	r4, r5, #2
     2fe:	f104 44a0 	add.w	r4, r4, #1342177280	; 0x50000000
     302:	f504 5460 	add.w	r4, r4, #14336	; 0x3800
     306:	4622      	mov	r2, r4
     308:	4629      	mov	r1, r5
     30a:	6823      	ldr	r3, [r4, #0]
     30c:	4845      	ldr	r0, [pc, #276]	; (424 <CONFIG_FLASH_SIZE+0x24>)
     30e:	f003 fb9f 	bl	3a50 <printf>
     312:	2d0b      	cmp	r5, #11
     314:	d10b      	bne.n	32e <CONFIG_SRAM_SIZE+0x16e>
     316:	6823      	ldr	r3, [r4, #0]
     318:	4629      	mov	r1, r5
     31a:	f043 0330 	orr.w	r3, r3, #48	; 0x30
     31e:	6023      	str	r3, [r4, #0]
     320:	4622      	mov	r2, r4
     322:	4630      	mov	r0, r6
     324:	6823      	ldr	r3, [r4, #0]
     326:	f003 fb93 	bl	3a50 <printf>
     32a:	250c      	movs	r5, #12
     32c:	e7e6      	b.n	2fc <CONFIG_SRAM_SIZE+0x13c>
     32e:	3501      	adds	r5, #1
     330:	2dff      	cmp	r5, #255	; 0xff
     332:	d1e3      	bne.n	2fc <CONFIG_SRAM_SIZE+0x13c>
     334:	4c0b      	ldr	r4, [pc, #44]	; (364 <CONFIG_SRAM_SIZE+0x1a4>)
     336:	483c      	ldr	r0, [pc, #240]	; (428 <CONFIG_FLASH_SIZE+0x28>)
     338:	f003 fb9c 	bl	3a74 <puts>
     33c:	f8d4 1440 	ldr.w	r1, [r4, #1088]	; 0x440
     340:	483a      	ldr	r0, [pc, #232]	; (42c <CONFIG_FLASH_SIZE+0x2c>)
     342:	f003 fb85 	bl	3a50 <printf>
     346:	f8d4 1440 	ldr.w	r1, [r4, #1088]	; 0x440
     34a:	4839      	ldr	r0, [pc, #228]	; (430 <CONFIG_FLASH_SIZE+0x30>)
     34c:	f003 fb80 	bl	3a50 <printf>
     350:	4838      	ldr	r0, [pc, #224]	; (434 <CONFIG_FLASH_SIZE+0x34>)
     352:	f003 fb8f 	bl	3a74 <puts>
     356:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
     35a:	f44f 20a0 	mov.w	r0, #327680	; 0x50000
     35e:	2100      	movs	r1, #0
     360:	f003 b96c 	b.w	363c <z_impl_k_sleep>
     364:	50003000 	.word	0x50003000
     368:	00005054 	.word	0x00005054
     36c:	50003100 	.word	0x50003100
     370:	00005068 	.word	0x00005068
     374:	50003104 	.word	0x50003104
     378:	00005087 	.word	0x00005087
     37c:	50003108 	.word	0x50003108
     380:	000050a8 	.word	0x000050a8
     384:	50003180 	.word	0x50003180
     388:	000050ca 	.word	0x000050ca
     38c:	50003184 	.word	0x50003184
     390:	000050ea 	.word	0x000050ea
     394:	50003188 	.word	0x50003188
     398:	0000510c 	.word	0x0000510c
     39c:	50003300 	.word	0x50003300
     3a0:	0000512f 	.word	0x0000512f
     3a4:	50003304 	.word	0x50003304
     3a8:	00005143 	.word	0x00005143
     3ac:	50003308 	.word	0x50003308
     3b0:	0000515a 	.word	0x0000515a
     3b4:	50003400 	.word	0x50003400
     3b8:	00005171 	.word	0x00005171
     3bc:	50003404 	.word	0x50003404
     3c0:	00005183 	.word	0x00005183
     3c4:	50003440 	.word	0x50003440
     3c8:	00005199 	.word	0x00005199
     3cc:	50003480 	.word	0x50003480
     3d0:	000051ba 	.word	0x000051ba
     3d4:	50003484 	.word	0x50003484
     3d8:	000051d6 	.word	0x000051d6
     3dc:	500034c0 	.word	0x500034c0
     3e0:	000051f2 	.word	0x000051f2
     3e4:	500034c4 	.word	0x500034c4
     3e8:	00005212 	.word	0x00005212
     3ec:	50003500 	.word	0x50003500
     3f0:	00005232 	.word	0x00005232
     3f4:	50003508 	.word	0x50003508
     3f8:	50003504 	.word	0x50003504
     3fc:	00005252 	.word	0x00005252
     400:	5000350c 	.word	0x5000350c
     404:	50003540 	.word	0x50003540
     408:	00005272 	.word	0x00005272
     40c:	50003548 	.word	0x50003548
     410:	50003544 	.word	0x50003544
     414:	00005290 	.word	0x00005290
     418:	5000354c 	.word	0x5000354c
     41c:	000052ae 	.word	0x000052ae
     420:	000052d1 	.word	0x000052d1
     424:	000052f2 	.word	0x000052f2
     428:	00005312 	.word	0x00005312
     42c:	0000532c 	.word	0x0000532c
     430:	0000526b 	.word	0x0000526b
     434:	00005332 	.word	0x00005332

00000438 <auxiliary_function>:
     438:	4a04      	ldr	r2, [pc, #16]	; (44c <auxiliary_function+0x14>)
     43a:	e9d2 3100 	ldrd	r3, r1, [r2]
     43e:	3301      	adds	r3, #1
     440:	f141 0100 	adc.w	r1, r1, #0
     444:	e9c2 3100 	strd	r3, r1, [r2]
     448:	4770      	bx	lr
     44a:	bf00      	nop
     44c:	200000b0 	.word	0x200000b0

00000450 <main>:
     450:	b510      	push	{r4, lr}
     452:	4c12      	ldr	r4, [pc, #72]	; (49c <main+0x4c>)
     454:	4620      	mov	r0, r4
     456:	f004 fa64 	bl	4922 <z_impl_device_is_ready>
     45a:	b1e8      	cbz	r0, 498 <main+0x48>
     45c:	f7ff fe82 	bl	164 <init_fun>
     460:	f7ff ffea 	bl	438 <auxiliary_function>
     464:	6922      	ldr	r2, [r4, #16]
     466:	68a1      	ldr	r1, [r4, #8]
     468:	6813      	ldr	r3, [r2, #0]
     46a:	4620      	mov	r0, r4
     46c:	f043 5380 	orr.w	r3, r3, #268435456	; 0x10000000
     470:	6013      	str	r3, [r2, #0]
     472:	680b      	ldr	r3, [r1, #0]
     474:	4a0a      	ldr	r2, [pc, #40]	; (4a0 <main+0x50>)
     476:	211c      	movs	r1, #28
     478:	4798      	blx	r3
     47a:	2800      	cmp	r0, #0
     47c:	db0c      	blt.n	498 <main+0x48>
     47e:	f7ff ffdb 	bl	438 <auxiliary_function>
     482:	f7ff fe67 	bl	154 <gpio_pin_toggle_dt.constprop.0.isra.0>
     486:	2100      	movs	r1, #0
     488:	f44f 4000 	mov.w	r0, #32768	; 0x8000
     48c:	f003 f8d6 	bl	363c <z_impl_k_sleep>
     490:	f7ff fe60 	bl	154 <gpio_pin_toggle_dt.constprop.0.isra.0>
     494:	f7ff ffd0 	bl	438 <auxiliary_function>
     498:	2000      	movs	r0, #0
     49a:	bd10      	pop	{r4, pc}
     49c:	00004ca8 	.word	0x00004ca8
     4a0:	00060001 	.word	0x00060001

000004a4 <char_out>:
     4a4:	4b01      	ldr	r3, [pc, #4]	; (4ac <char_out+0x8>)
     4a6:	681b      	ldr	r3, [r3, #0]
     4a8:	4718      	bx	r3
     4aa:	bf00      	nop
     4ac:	20000000 	.word	0x20000000

000004b0 <__printk_hook_install>:
     4b0:	4b01      	ldr	r3, [pc, #4]	; (4b8 <__printk_hook_install+0x8>)
     4b2:	6018      	str	r0, [r3, #0]
     4b4:	4770      	bx	lr
     4b6:	bf00      	nop
     4b8:	20000000 	.word	0x20000000

000004bc <vprintk>:
     4bc:	b530      	push	{r4, r5, lr}
     4be:	b085      	sub	sp, #20
     4c0:	4604      	mov	r4, r0
     4c2:	460d      	mov	r5, r1
     4c4:	2210      	movs	r2, #16
     4c6:	2100      	movs	r1, #0
     4c8:	4668      	mov	r0, sp
     4ca:	f004 fb40 	bl	4b4e <memset>
     4ce:	2302      	movs	r3, #2
     4d0:	f88d 3002 	strb.w	r3, [sp, #2]
     4d4:	4b04      	ldr	r3, [pc, #16]	; (4e8 <vprintk+0x2c>)
     4d6:	462a      	mov	r2, r5
     4d8:	4621      	mov	r1, r4
     4da:	4668      	mov	r0, sp
     4dc:	9301      	str	r3, [sp, #4]
     4de:	f003 fae9 	bl	3ab4 <__l_vfprintf>
     4e2:	b005      	add	sp, #20
     4e4:	bd30      	pop	{r4, r5, pc}
     4e6:	bf00      	nop
     4e8:	000004a5 	.word	0x000004a5

000004ec <z_thread_entry>:
     4ec:	b580      	push	{r7, lr}
     4ee:	4605      	mov	r5, r0
     4f0:	460e      	mov	r6, r1
     4f2:	4617      	mov	r7, r2
     4f4:	4698      	mov	r8, r3
     4f6:	f003 f8bf 	bl	3678 <z_impl_k_sched_current_thread_query>
     4fa:	4603      	mov	r3, r0
     4fc:	f004 fb92 	bl	4c24 <__aeabi_read_tp>
     500:	4604      	mov	r4, r0
     502:	f8df 9018 	ldr.w	r9, [pc, #24]	; 51c <z_thread_entry+0x30>
     506:	4642      	mov	r2, r8
     508:	f849 3000 	str.w	r3, [r9, r0]
     50c:	4639      	mov	r1, r7
     50e:	4630      	mov	r0, r6
     510:	47a8      	blx	r5
     512:	f854 0009 	ldr.w	r0, [r4, r9]
     516:	f000 fab3 	bl	a80 <z_impl_k_thread_abort>
     51a:	bf00      	nop
     51c:	00000008 	.word	0x00000008

00000520 <process_event>:
     520:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
     524:	8b05      	ldrh	r5, [r0, #24]
     526:	4604      	mov	r4, r0
     528:	0728      	lsls	r0, r5, #28
     52a:	4690      	mov	r8, r2
     52c:	d411      	bmi.n	552 <process_event+0x32>
     52e:	2902      	cmp	r1, #2
     530:	f005 0507 	and.w	r5, r5, #7
     534:	f040 80cc 	bne.w	6d0 <process_event+0x1b0>
     538:	4620      	mov	r0, r4
     53a:	f003 fe05 	bl	4148 <process_recheck>
     53e:	b178      	cbz	r0, 560 <process_event+0x40>
     540:	3801      	subs	r0, #1
     542:	8b21      	ldrh	r1, [r4, #24]
     544:	2804      	cmp	r0, #4
     546:	d811      	bhi.n	56c <process_event+0x4c>
     548:	e8df f000 	tbb	[pc, r0]
     54c:	856d10c2 	.word	0x856d10c2
     550:	95          	.byte	0x95
     551:	00          	.byte	0x00
     552:	2901      	cmp	r1, #1
     554:	bf0c      	ite	eq
     556:	f045 0510 	orreq.w	r5, r5, #16
     55a:	f045 0520 	orrne.w	r5, r5, #32
     55e:	8325      	strh	r5, [r4, #24]
     560:	f388 8811 	msr	BASEPRI, r8
     564:	f3bf 8f6f 	isb	sy
     568:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
     56c:	f001 0a07 	and.w	sl, r1, #7
     570:	45aa      	cmp	sl, r5
     572:	f000 80a5 	beq.w	6c0 <process_event+0x1a0>
     576:	2700      	movs	r7, #0
     578:	46b9      	mov	r9, r7
     57a:	463e      	mov	r6, r7
     57c:	68a3      	ldr	r3, [r4, #8]
     57e:	2b00      	cmp	r3, #0
     580:	f000 80bc 	beq.w	6fc <process_event+0x1dc>
     584:	f041 0108 	orr.w	r1, r1, #8
     588:	8321      	strh	r1, [r4, #24]
     58a:	f388 8811 	msr	BASEPRI, r8
     58e:	f3bf 8f6f 	isb	sy
     592:	68a1      	ldr	r1, [r4, #8]
     594:	2900      	cmp	r1, #0
     596:	f000 80ba 	beq.w	70e <process_event+0x1ee>
     59a:	680d      	ldr	r5, [r1, #0]
     59c:	2900      	cmp	r1, #0
     59e:	f000 80b6 	beq.w	70e <process_event+0x1ee>
     5a2:	4633      	mov	r3, r6
     5a4:	4652      	mov	r2, sl
     5a6:	4620      	mov	r0, r4
     5a8:	f8d1 8004 	ldr.w	r8, [r1, #4]
     5ac:	47c0      	blx	r8
     5ae:	2d00      	cmp	r5, #0
     5b0:	d076      	beq.n	6a0 <process_event+0x180>
     5b2:	682b      	ldr	r3, [r5, #0]
     5b4:	4629      	mov	r1, r5
     5b6:	461d      	mov	r5, r3
     5b8:	e7f0      	b.n	59c <process_event+0x7c>
     5ba:	f001 0307 	and.w	r3, r1, #7
     5be:	1f5a      	subs	r2, r3, #5
     5c0:	2a01      	cmp	r2, #1
     5c2:	d81b      	bhi.n	5fc <process_event+0xdc>
     5c4:	2200      	movs	r2, #0
     5c6:	f021 0107 	bic.w	r1, r1, #7
     5ca:	2b06      	cmp	r3, #6
     5cc:	6827      	ldr	r7, [r4, #0]
     5ce:	b289      	uxth	r1, r1
     5d0:	e9c4 2200 	strd	r2, r2, [r4]
     5d4:	d109      	bne.n	5ea <process_event+0xca>
     5d6:	463b      	mov	r3, r7
     5d8:	e003      	b.n	5e2 <process_event+0xc2>
     5da:	8b62      	ldrh	r2, [r4, #26]
     5dc:	3201      	adds	r2, #1
     5de:	8362      	strh	r2, [r4, #26]
     5e0:	681b      	ldr	r3, [r3, #0]
     5e2:	2b00      	cmp	r3, #0
     5e4:	d1f9      	bne.n	5da <process_event+0xba>
     5e6:	f041 0102 	orr.w	r1, r1, #2
     5ea:	4620      	mov	r0, r4
     5ec:	8321      	strh	r1, [r4, #24]
     5ee:	f003 fdab 	bl	4148 <process_recheck>
     5f2:	2800      	cmp	r0, #0
     5f4:	d07a      	beq.n	6ec <process_event+0x1cc>
     5f6:	f041 0120 	orr.w	r1, r1, #32
     5fa:	e076      	b.n	6ea <process_event+0x1ca>
     5fc:	2b04      	cmp	r3, #4
     5fe:	d10a      	bne.n	616 <process_event+0xf6>
     600:	f021 0107 	bic.w	r1, r1, #7
     604:	b289      	uxth	r1, r1
     606:	4620      	mov	r0, r4
     608:	8321      	strh	r1, [r4, #24]
     60a:	f003 fd9d 	bl	4148 <process_recheck>
     60e:	b110      	cbz	r0, 616 <process_event+0xf6>
     610:	f041 0120 	orr.w	r1, r1, #32
     614:	8321      	strh	r1, [r4, #24]
     616:	8b21      	ldrh	r1, [r4, #24]
     618:	f001 0a07 	and.w	sl, r1, #7
     61c:	45aa      	cmp	sl, r5
     61e:	d04f      	beq.n	6c0 <process_event+0x1a0>
     620:	2700      	movs	r7, #0
     622:	46b9      	mov	r9, r7
     624:	e7aa      	b.n	57c <process_event+0x5c>
     626:	6923      	ldr	r3, [r4, #16]
     628:	f021 0107 	bic.w	r1, r1, #7
     62c:	f041 0106 	orr.w	r1, r1, #6
     630:	2d06      	cmp	r5, #6
     632:	f8d3 9000 	ldr.w	r9, [r3]
     636:	8321      	strh	r1, [r4, #24]
     638:	d12d      	bne.n	696 <process_event+0x176>
     63a:	f1b9 0f00 	cmp.w	r9, #0
     63e:	d03f      	beq.n	6c0 <process_event+0x1a0>
     640:	f041 0108 	orr.w	r1, r1, #8
     644:	8321      	strh	r1, [r4, #24]
     646:	f388 8811 	msr	BASEPRI, r8
     64a:	f3bf 8f6f 	isb	sy
     64e:	4620      	mov	r0, r4
     650:	4939      	ldr	r1, [pc, #228]	; (738 <process_event+0x218>)
     652:	47c8      	blx	r9
     654:	e029      	b.n	6aa <process_event+0x18a>
     656:	f021 0107 	bic.w	r1, r1, #7
     65a:	6923      	ldr	r3, [r4, #16]
     65c:	f041 0104 	orr.w	r1, r1, #4
     660:	b289      	uxth	r1, r1
     662:	2d04      	cmp	r5, #4
     664:	f8d3 9004 	ldr.w	r9, [r3, #4]
     668:	8321      	strh	r1, [r4, #24]
     66a:	d0e6      	beq.n	63a <process_event+0x11a>
     66c:	2700      	movs	r7, #0
     66e:	f04f 0a04 	mov.w	sl, #4
     672:	463e      	mov	r6, r7
     674:	e782      	b.n	57c <process_event+0x5c>
     676:	f021 0107 	bic.w	r1, r1, #7
     67a:	6923      	ldr	r3, [r4, #16]
     67c:	f041 0105 	orr.w	r1, r1, #5
     680:	b289      	uxth	r1, r1
     682:	2d05      	cmp	r5, #5
     684:	f8d3 9008 	ldr.w	r9, [r3, #8]
     688:	8321      	strh	r1, [r4, #24]
     68a:	d0d6      	beq.n	63a <process_event+0x11a>
     68c:	2700      	movs	r7, #0
     68e:	f04f 0a05 	mov.w	sl, #5
     692:	463e      	mov	r6, r7
     694:	e772      	b.n	57c <process_event+0x5c>
     696:	2700      	movs	r7, #0
     698:	f04f 0a06 	mov.w	sl, #6
     69c:	463e      	mov	r6, r7
     69e:	e76d      	b.n	57c <process_event+0x5c>
     6a0:	462b      	mov	r3, r5
     6a2:	e787      	b.n	5b4 <process_event+0x94>
     6a4:	f1b9 0f00 	cmp.w	r9, #0
     6a8:	d1d1      	bne.n	64e <process_event+0x12e>
     6aa:	f3ef 8811 	mrs	r8, BASEPRI
     6ae:	2320      	movs	r3, #32
     6b0:	f383 8812 	msr	BASEPRI_MAX, r3
     6b4:	f3bf 8f6f 	isb	sy
     6b8:	8b23      	ldrh	r3, [r4, #24]
     6ba:	f023 0308 	bic.w	r3, r3, #8
     6be:	8323      	strh	r3, [r4, #24]
     6c0:	8b25      	ldrh	r5, [r4, #24]
     6c2:	06ea      	lsls	r2, r5, #27
     6c4:	d52e      	bpl.n	724 <process_event+0x204>
     6c6:	f025 0310 	bic.w	r3, r5, #16
     6ca:	8323      	strh	r3, [r4, #24]
     6cc:	f005 0507 	and.w	r5, r5, #7
     6d0:	6966      	ldr	r6, [r4, #20]
     6d2:	8b21      	ldrh	r1, [r4, #24]
     6d4:	2e00      	cmp	r6, #0
     6d6:	f6bf af70 	bge.w	5ba <process_event+0x9a>
     6da:	2300      	movs	r3, #0
     6dc:	6827      	ldr	r7, [r4, #0]
     6de:	e9c4 3300 	strd	r3, r3, [r4]
     6e2:	f021 0107 	bic.w	r1, r1, #7
     6e6:	f041 0101 	orr.w	r1, r1, #1
     6ea:	8321      	strh	r1, [r4, #24]
     6ec:	8b21      	ldrh	r1, [r4, #24]
     6ee:	f04f 0900 	mov.w	r9, #0
     6f2:	f001 0a07 	and.w	sl, r1, #7
     6f6:	45aa      	cmp	sl, r5
     6f8:	f47f af40 	bne.w	57c <process_event+0x5c>
     6fc:	2f00      	cmp	r7, #0
     6fe:	d09c      	beq.n	63a <process_event+0x11a>
     700:	f041 0108 	orr.w	r1, r1, #8
     704:	8321      	strh	r1, [r4, #24]
     706:	f388 8811 	msr	BASEPRI, r8
     70a:	f3bf 8f6f 	isb	sy
     70e:	2f00      	cmp	r7, #0
     710:	d0c8      	beq.n	6a4 <process_event+0x184>
     712:	683d      	ldr	r5, [r7, #0]
     714:	4639      	mov	r1, r7
     716:	4633      	mov	r3, r6
     718:	4652      	mov	r2, sl
     71a:	4620      	mov	r0, r4
     71c:	f003 fd40 	bl	41a0 <notify_one>
     720:	462f      	mov	r7, r5
     722:	e7f4      	b.n	70e <process_event+0x1ee>
     724:	06ab      	lsls	r3, r5, #26
     726:	f57f af1b 	bpl.w	560 <process_event+0x40>
     72a:	f025 0320 	bic.w	r3, r5, #32
     72e:	8323      	strh	r3, [r4, #24]
     730:	f005 0507 	and.w	r5, r5, #7
     734:	e700      	b.n	538 <process_event+0x18>
     736:	bf00      	nop
     738:	000041cd 	.word	0x000041cd

0000073c <mem_attr_get_regions>:
     73c:	4b01      	ldr	r3, [pc, #4]	; (744 <mem_attr_get_regions+0x8>)
     73e:	6003      	str	r3, [r0, #0]
     740:	2000      	movs	r0, #0
     742:	4770      	bx	lr
     744:	00004f08 	.word	0x00004f08

00000748 <z_SysNmiOnReset>:
     748:	bf30      	wfi
     74a:	f7ff bffd 	b.w	748 <z_SysNmiOnReset>
     74e:	bf00      	nop

00000750 <arch_tls_stack_setup>:
     750:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
     754:	4605      	mov	r5, r0
     756:	4e0b      	ldr	r6, [pc, #44]	; (784 <arch_tls_stack_setup+0x34>)
     758:	f8df 802c 	ldr.w	r8, [pc, #44]	; 788 <arch_tls_stack_setup+0x38>
     75c:	4632      	mov	r2, r6
     75e:	eb06 0708 	add.w	r7, r6, r8
     762:	1bcc      	subs	r4, r1, r7
     764:	4620      	mov	r0, r4
     766:	4909      	ldr	r1, [pc, #36]	; (78c <arch_tls_stack_setup+0x3c>)
     768:	f004 f9e4 	bl	4b34 <memcpy>
     76c:	19a0      	adds	r0, r4, r6
     76e:	4642      	mov	r2, r8
     770:	2100      	movs	r1, #0
     772:	3c08      	subs	r4, #8
     774:	f004 f9eb 	bl	4b4e <memset>
     778:	672c      	str	r4, [r5, #112]	; 0x70
     77a:	f107 0008 	add.w	r0, r7, #8
     77e:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
     782:	bf00      	nop
     784:	00000000 	.word	0x00000000
     788:	00000004 	.word	0x00000004
     78c:	00004ef8 	.word	0x00004ef8

00000790 <z_arm_exc_exit>:
     790:	4a07      	ldr	r2, [pc, #28]	; (7b0 <z_arm_exc_exit+0x20>)
     792:	6893      	ldr	r3, [r2, #8]
     794:	f993 100e 	ldrsb.w	r1, [r3, #14]
     798:	2900      	cmp	r1, #0
     79a:	db07      	blt.n	7ac <z_arm_exc_exit+0x1c>
     79c:	6952      	ldr	r2, [r2, #20]
     79e:	4293      	cmp	r3, r2
     7a0:	bf1f      	itttt	ne
     7a2:	4a04      	ldrne	r2, [pc, #16]	; (7b4 <z_arm_exc_exit+0x24>)
     7a4:	6853      	ldrne	r3, [r2, #4]
     7a6:	f043 5380 	orrne.w	r3, r3, #268435456	; 0x10000000
     7aa:	6053      	strne	r3, [r2, #4]
     7ac:	4770      	bx	lr
     7ae:	bf00      	nop
     7b0:	200003c0 	.word	0x200003c0
     7b4:	e000ed00 	.word	0xe000ed00

000007b8 <usage_fault.constprop.0>:
     7b8:	4b15      	ldr	r3, [pc, #84]	; (810 <CONFIG_ISR_STACK_SIZE+0x10>)
     7ba:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     7bc:	f012 7f00 	tst.w	r2, #33554432	; 0x2000000
     7c0:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     7c2:	bf14      	ite	ne
     7c4:	201e      	movne	r0, #30
     7c6:	201d      	moveq	r0, #29
     7c8:	f012 7f80 	tst.w	r2, #16777216	; 0x1000000
     7cc:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     7ce:	bf18      	it	ne
     7d0:	201f      	movne	r0, #31
     7d2:	f412 1f80 	tst.w	r2, #1048576	; 0x100000
     7d6:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     7d8:	bf18      	it	ne
     7da:	2002      	movne	r0, #2
     7dc:	f412 2f00 	tst.w	r2, #524288	; 0x80000
     7e0:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     7e2:	bf18      	it	ne
     7e4:	2021      	movne	r0, #33	; 0x21
     7e6:	f412 2f80 	tst.w	r2, #262144	; 0x40000
     7ea:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     7ec:	bf18      	it	ne
     7ee:	2022      	movne	r0, #34	; 0x22
     7f0:	f412 3f00 	tst.w	r2, #131072	; 0x20000
     7f4:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     7f6:	bf18      	it	ne
     7f8:	2023      	movne	r0, #35	; 0x23
     7fa:	f412 3f80 	tst.w	r2, #65536	; 0x10000
     7fe:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     800:	bf18      	it	ne
     802:	2024      	movne	r0, #36	; 0x24
     804:	ea6f 4202 	mvn.w	r2, r2, lsl #16
     808:	ea6f 4212 	mvn.w	r2, r2, lsr #16
     80c:	629a      	str	r2, [r3, #40]	; 0x28
     80e:	4770      	bx	lr
     810:	e000ed00 	.word	0xe000ed00

00000814 <bus_fault.constprop.0>:
     814:	b510      	push	{r4, lr}
     816:	4b19      	ldr	r3, [pc, #100]	; (87c <bus_fault.constprop.0+0x68>)
     818:	4602      	mov	r2, r0
     81a:	6a98      	ldr	r0, [r3, #40]	; 0x28
     81c:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     81e:	f410 5f80 	tst.w	r0, #4096	; 0x1000
     822:	bf14      	ite	ne
     824:	2017      	movne	r0, #23
     826:	2016      	moveq	r0, #22
     828:	f414 6f00 	tst.w	r4, #2048	; 0x800
     82c:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     82e:	bf18      	it	ne
     830:	2018      	movne	r0, #24
     832:	05a4      	lsls	r4, r4, #22
     834:	d509      	bpl.n	84a <bus_fault.constprop.0+0x36>
     836:	6b98      	ldr	r0, [r3, #56]	; 0x38
     838:	6a98      	ldr	r0, [r3, #40]	; 0x28
     83a:	0400      	lsls	r0, r0, #16
     83c:	d504      	bpl.n	848 <bus_fault.constprop.0+0x34>
     83e:	b11a      	cbz	r2, 848 <bus_fault.constprop.0+0x34>
     840:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     842:	f422 4200 	bic.w	r2, r2, #32768	; 0x8000
     846:	629a      	str	r2, [r3, #40]	; 0x28
     848:	2019      	movs	r0, #25
     84a:	4b0c      	ldr	r3, [pc, #48]	; (87c <bus_fault.constprop.0+0x68>)
     84c:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     84e:	f412 6f80 	tst.w	r2, #1024	; 0x400
     852:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     854:	bf18      	it	ne
     856:	201a      	movne	r0, #26
     858:	05d2      	lsls	r2, r2, #23
     85a:	d40c      	bmi.n	876 <bus_fault.constprop.0+0x62>
     85c:	6a9b      	ldr	r3, [r3, #40]	; 0x28
     85e:	f413 5f00 	tst.w	r3, #8192	; 0x2000
     862:	bf18      	it	ne
     864:	201c      	movne	r0, #28
     866:	4a05      	ldr	r2, [pc, #20]	; (87c <bus_fault.constprop.0+0x68>)
     868:	6a93      	ldr	r3, [r2, #40]	; 0x28
     86a:	f443 437f 	orr.w	r3, r3, #65280	; 0xff00
     86e:	6293      	str	r3, [r2, #40]	; 0x28
     870:	2300      	movs	r3, #0
     872:	700b      	strb	r3, [r1, #0]
     874:	bd10      	pop	{r4, pc}
     876:	201b      	movs	r0, #27
     878:	e7f5      	b.n	866 <bus_fault.constprop.0+0x52>
     87a:	bf00      	nop
     87c:	e000ed00 	.word	0xe000ed00

00000880 <mem_manage_fault.constprop.0>:
     880:	b510      	push	{r4, lr}
     882:	4b1c      	ldr	r3, [pc, #112]	; (8f4 <mem_manage_fault.constprop.0+0x74>)
     884:	4602      	mov	r2, r0
     886:	6a98      	ldr	r0, [r3, #40]	; 0x28
     888:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     88a:	f010 0f10 	tst.w	r0, #16
     88e:	bf14      	ite	ne
     890:	2011      	movne	r0, #17
     892:	2010      	moveq	r0, #16
     894:	f014 0f08 	tst.w	r4, #8
     898:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     89a:	bf18      	it	ne
     89c:	2012      	movne	r0, #18
     89e:	07a4      	lsls	r4, r4, #30
     8a0:	d509      	bpl.n	8b6 <mem_manage_fault.constprop.0+0x36>
     8a2:	6b58      	ldr	r0, [r3, #52]	; 0x34
     8a4:	6a98      	ldr	r0, [r3, #40]	; 0x28
     8a6:	0600      	lsls	r0, r0, #24
     8a8:	d504      	bpl.n	8b4 <mem_manage_fault.constprop.0+0x34>
     8aa:	b11a      	cbz	r2, 8b4 <mem_manage_fault.constprop.0+0x34>
     8ac:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     8ae:	f022 0280 	bic.w	r2, r2, #128	; 0x80
     8b2:	629a      	str	r2, [r3, #40]	; 0x28
     8b4:	2013      	movs	r0, #19
     8b6:	4b0f      	ldr	r3, [pc, #60]	; (8f4 <mem_manage_fault.constprop.0+0x74>)
     8b8:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     8ba:	f012 0f01 	tst.w	r2, #1
     8be:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     8c0:	bf18      	it	ne
     8c2:	2014      	movne	r0, #20
     8c4:	f012 0f20 	tst.w	r2, #32
     8c8:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     8ca:	bf18      	it	ne
     8cc:	2015      	movne	r0, #21
     8ce:	06d4      	lsls	r4, r2, #27
     8d0:	bf58      	it	pl
     8d2:	6a9b      	ldrpl	r3, [r3, #40]	; 0x28
     8d4:	4b07      	ldr	r3, [pc, #28]	; (8f4 <mem_manage_fault.constprop.0+0x74>)
     8d6:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     8d8:	0692      	lsls	r2, r2, #26
     8da:	bf42      	ittt	mi
     8dc:	6a5a      	ldrmi	r2, [r3, #36]	; 0x24
     8de:	f422 5200 	bicmi.w	r2, r2, #8192	; 0x2000
     8e2:	625a      	strmi	r2, [r3, #36]	; 0x24
     8e4:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     8e6:	f042 02ff 	orr.w	r2, r2, #255	; 0xff
     8ea:	629a      	str	r2, [r3, #40]	; 0x28
     8ec:	2300      	movs	r3, #0
     8ee:	700b      	strb	r3, [r1, #0]
     8f0:	bd10      	pop	{r4, pc}
     8f2:	bf00      	nop
     8f4:	e000ed00 	.word	0xe000ed00

000008f8 <z_arm_fault>:
     8f8:	b5f0      	push	{r4, r5, r6, r7, lr}
     8fa:	4b47      	ldr	r3, [pc, #284]	; (a18 <z_arm_fault+0x120>)
     8fc:	4604      	mov	r4, r0
     8fe:	685b      	ldr	r3, [r3, #4]
     900:	2500      	movs	r5, #0
     902:	b08b      	sub	sp, #44	; 0x2c
     904:	f3c3 0308 	ubfx	r3, r3, #0, #9
     908:	f385 8811 	msr	BASEPRI, r5
     90c:	f3bf 8f6f 	isb	sy
     910:	f002 407f 	and.w	r0, r2, #4278190080	; 0xff000000
     914:	f1b0 4f7f 	cmp.w	r0, #4278190080	; 0xff000000
     918:	d111      	bne.n	93e <z_arm_fault+0x46>
     91a:	f002 000c 	and.w	r0, r2, #12
     91e:	2808      	cmp	r0, #8
     920:	d00d      	beq.n	93e <z_arm_fault+0x46>
     922:	0710      	lsls	r0, r2, #28
     924:	bf4c      	ite	mi
     926:	460c      	movmi	r4, r1
     928:	2501      	movpl	r5, #1
     92a:	2200      	movs	r2, #0
     92c:	3b03      	subs	r3, #3
     92e:	f88d 2007 	strb.w	r2, [sp, #7]
     932:	2b03      	cmp	r3, #3
     934:	d805      	bhi.n	942 <z_arm_fault+0x4a>
     936:	e8df f003 	tbb	[pc, r3]
     93a:	6224      	.short	0x6224
     93c:	5f66      	.short	0x5f66
     93e:	462c      	mov	r4, r5
     940:	e7f3      	b.n	92a <z_arm_fault+0x32>
     942:	2300      	movs	r3, #0
     944:	f89d 2007 	ldrb.w	r2, [sp, #7]
     948:	b9ca      	cbnz	r2, 97e <z_arm_fault+0x86>
     94a:	ae02      	add	r6, sp, #8
     94c:	f104 0720 	add.w	r7, r4, #32
     950:	4632      	mov	r2, r6
     952:	6820      	ldr	r0, [r4, #0]
     954:	6861      	ldr	r1, [r4, #4]
     956:	3408      	adds	r4, #8
     958:	c203      	stmia	r2!, {r0, r1}
     95a:	42bc      	cmp	r4, r7
     95c:	4616      	mov	r6, r2
     95e:	d1f7      	bne.n	950 <z_arm_fault+0x58>
     960:	9a09      	ldr	r2, [sp, #36]	; 0x24
     962:	2d00      	cmp	r5, #0
     964:	d053      	beq.n	a0e <z_arm_fault+0x116>
     966:	f3c2 0108 	ubfx	r1, r2, #0, #9
     96a:	b921      	cbnz	r1, 976 <z_arm_fault+0x7e>
     96c:	ea6f 2252 	mvn.w	r2, r2, lsr #9
     970:	ea6f 2242 	mvn.w	r2, r2, lsl #9
     974:	9209      	str	r2, [sp, #36]	; 0x24
     976:	4618      	mov	r0, r3
     978:	a902      	add	r1, sp, #8
     97a:	f003 fcbd 	bl	42f8 <z_arm_fatal_error>
     97e:	b00b      	add	sp, #44	; 0x2c
     980:	bdf0      	pop	{r4, r5, r6, r7, pc}
     982:	4b25      	ldr	r3, [pc, #148]	; (a18 <z_arm_fault+0x120>)
     984:	6ada      	ldr	r2, [r3, #44]	; 0x2c
     986:	0791      	lsls	r1, r2, #30
     988:	d4db      	bmi.n	942 <z_arm_fault+0x4a>
     98a:	6ada      	ldr	r2, [r3, #44]	; 0x2c
     98c:	2a00      	cmp	r2, #0
     98e:	dbd8      	blt.n	942 <z_arm_fault+0x4a>
     990:	6ada      	ldr	r2, [r3, #44]	; 0x2c
     992:	0052      	lsls	r2, r2, #1
     994:	d5d5      	bpl.n	942 <z_arm_fault+0x4a>
     996:	695a      	ldr	r2, [r3, #20]
     998:	69a1      	ldr	r1, [r4, #24]
     99a:	f442 7280 	orr.w	r2, r2, #256	; 0x100
     99e:	615a      	str	r2, [r3, #20]
     9a0:	f3bf 8f4f 	dsb	sy
     9a4:	f3bf 8f6f 	isb	sy
     9a8:	695a      	ldr	r2, [r3, #20]
     9aa:	f831 1c02 	ldrh.w	r1, [r1, #-2]
     9ae:	f422 7280 	bic.w	r2, r2, #256	; 0x100
     9b2:	615a      	str	r2, [r3, #20]
     9b4:	f3bf 8f4f 	dsb	sy
     9b8:	f3bf 8f6f 	isb	sy
     9bc:	f64d 7202 	movw	r2, #57090	; 0xdf02
     9c0:	4291      	cmp	r1, r2
     9c2:	d009      	beq.n	9d8 <z_arm_fault+0xe0>
     9c4:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     9c6:	b2d2      	uxtb	r2, r2
     9c8:	b142      	cbz	r2, 9dc <z_arm_fault+0xe4>
     9ca:	2001      	movs	r0, #1
     9cc:	f10d 0107 	add.w	r1, sp, #7
     9d0:	f7ff ff56 	bl	880 <mem_manage_fault.constprop.0>
     9d4:	4603      	mov	r3, r0
     9d6:	e7b5      	b.n	944 <z_arm_fault+0x4c>
     9d8:	6823      	ldr	r3, [r4, #0]
     9da:	e7b3      	b.n	944 <z_arm_fault+0x4c>
     9dc:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     9de:	f412 4f7f 	tst.w	r2, #65280	; 0xff00
     9e2:	d005      	beq.n	9f0 <z_arm_fault+0xf8>
     9e4:	2001      	movs	r0, #1
     9e6:	f10d 0107 	add.w	r1, sp, #7
     9ea:	f7ff ff13 	bl	814 <bus_fault.constprop.0>
     9ee:	e7f1      	b.n	9d4 <z_arm_fault+0xdc>
     9f0:	6a9b      	ldr	r3, [r3, #40]	; 0x28
     9f2:	f5b3 3f80 	cmp.w	r3, #65536	; 0x10000
     9f6:	d3a4      	bcc.n	942 <z_arm_fault+0x4a>
     9f8:	f7ff fede 	bl	7b8 <usage_fault.constprop.0>
     9fc:	e7ea      	b.n	9d4 <z_arm_fault+0xdc>
     9fe:	2000      	movs	r0, #0
     a00:	f10d 0107 	add.w	r1, sp, #7
     a04:	e7e4      	b.n	9d0 <z_arm_fault+0xd8>
     a06:	2000      	movs	r0, #0
     a08:	f10d 0107 	add.w	r1, sp, #7
     a0c:	e7ed      	b.n	9ea <z_arm_fault+0xf2>
     a0e:	f422 72ff 	bic.w	r2, r2, #510	; 0x1fe
     a12:	f022 0201 	bic.w	r2, r2, #1
     a16:	e7ad      	b.n	974 <z_arm_fault+0x7c>
     a18:	e000ed00 	.word	0xe000ed00

00000a1c <z_arm_fault_init>:
     a1c:	4b06      	ldr	r3, [pc, #24]	; (a38 <z_arm_fault_init+0x1c>)
     a1e:	695a      	ldr	r2, [r3, #20]
     a20:	f042 0210 	orr.w	r2, r2, #16
     a24:	615a      	str	r2, [r3, #20]
     a26:	695a      	ldr	r2, [r3, #20]
     a28:	f442 6280 	orr.w	r2, r2, #1024	; 0x400
     a2c:	615a      	str	r2, [r3, #20]
     a2e:	695a      	ldr	r2, [r3, #20]
     a30:	f022 0208 	bic.w	r2, r2, #8
     a34:	615a      	str	r2, [r3, #20]
     a36:	4770      	bx	lr
     a38:	e000ed00 	.word	0xe000ed00

00000a3c <z_arm_bus_fault>:
     a3c:	f3ef 8008 	mrs	r0, MSP
     a40:	f3ef 8109 	mrs	r1, PSP
     a44:	b501      	push	{r0, lr}
     a46:	4672      	mov	r2, lr
     a48:	f7ff ff56 	bl	8f8 <z_arm_fault>
     a4c:	bd01      	pop	{r0, pc}
     a4e:	bf00      	nop

00000a50 <__start>:
     a50:	f001 fb90 	bl	2174 <SystemInit>
     a54:	2020      	movs	r0, #32
     a56:	f380 8811 	msr	BASEPRI, r0
     a5a:	4808      	ldr	r0, [pc, #32]	; (a7c <__start+0x2c>)
     a5c:	f44f 6100 	mov.w	r1, #2048	; 0x800
     a60:	1840      	adds	r0, r0, r1
     a62:	f380 8809 	msr	PSP, r0
     a66:	f3ef 8014 	mrs	r0, CONTROL
     a6a:	2102      	movs	r1, #2
     a6c:	4308      	orrs	r0, r1
     a6e:	f380 8814 	msr	CONTROL, r0
     a72:	f3bf 8f6f 	isb	sy
     a76:	f000 f8b3 	bl	be0 <z_prep_c>
     a7a:	0000      	.short	0x0000
     a7c:	200003f8 	.word	0x200003f8

00000a80 <z_impl_k_thread_abort>:
     a80:	4b08      	ldr	r3, [pc, #32]	; (aa4 <z_impl_k_thread_abort+0x24>)
     a82:	689b      	ldr	r3, [r3, #8]
     a84:	4283      	cmp	r3, r0
     a86:	d10b      	bne.n	aa0 <z_impl_k_thread_abort+0x20>
     a88:	f3ef 8305 	mrs	r3, IPSR
     a8c:	b143      	cbz	r3, aa0 <z_impl_k_thread_abort+0x20>
     a8e:	4b06      	ldr	r3, [pc, #24]	; (aa8 <z_impl_k_thread_abort+0x28>)
     a90:	685a      	ldr	r2, [r3, #4]
     a92:	f042 5280 	orr.w	r2, r2, #268435456	; 0x10000000
     a96:	605a      	str	r2, [r3, #4]
     a98:	6a5a      	ldr	r2, [r3, #36]	; 0x24
     a9a:	f422 4200 	bic.w	r2, r2, #32768	; 0x8000
     a9e:	625a      	str	r2, [r3, #36]	; 0x24
     aa0:	f004 b80d 	b.w	4abe <z_thread_abort>
     aa4:	200003c0 	.word	0x200003c0
     aa8:	e000ed00 	.word	0xe000ed00

00000aac <arch_swap>:
     aac:	f06f 010a 	mvn.w	r1, #10
     ab0:	4a08      	ldr	r2, [pc, #32]	; (ad4 <arch_swap+0x28>)
     ab2:	6893      	ldr	r3, [r2, #8]
     ab4:	6799      	str	r1, [r3, #120]	; 0x78
     ab6:	4908      	ldr	r1, [pc, #32]	; (ad8 <arch_swap+0x2c>)
     ab8:	6758      	str	r0, [r3, #116]	; 0x74
     aba:	684b      	ldr	r3, [r1, #4]
     abc:	f043 5380 	orr.w	r3, r3, #268435456	; 0x10000000
     ac0:	604b      	str	r3, [r1, #4]
     ac2:	2300      	movs	r3, #0
     ac4:	f383 8811 	msr	BASEPRI, r3
     ac8:	f3bf 8f6f 	isb	sy
     acc:	6893      	ldr	r3, [r2, #8]
     ace:	6f98      	ldr	r0, [r3, #120]	; 0x78
     ad0:	4770      	bx	lr
     ad2:	bf00      	nop
     ad4:	200003c0 	.word	0x200003c0
     ad8:	e000ed00 	.word	0xe000ed00

00000adc <z_arm_pendsv_c>:
     adc:	f3ef 8311 	mrs	r3, BASEPRI
     ae0:	2320      	movs	r3, #32
     ae2:	f383 8812 	msr	BASEPRI_MAX, r3
     ae6:	f3bf 8f6f 	isb	sy
     aea:	f04f 6100 	mov.w	r1, #134217728	; 0x8000000
     aee:	4a08      	ldr	r2, [pc, #32]	; (b10 <z_arm_pendsv_c+0x34>)
     af0:	6953      	ldr	r3, [r2, #20]
     af2:	6093      	str	r3, [r2, #8]
     af4:	4a07      	ldr	r2, [pc, #28]	; (b14 <z_arm_pendsv_c+0x38>)
     af6:	6051      	str	r1, [r2, #4]
     af8:	6f19      	ldr	r1, [r3, #112]	; 0x70
     afa:	4a07      	ldr	r2, [pc, #28]	; (b18 <z_arm_pendsv_c+0x3c>)
     afc:	6011      	str	r1, [r2, #0]
     afe:	2100      	movs	r1, #0
     b00:	6f5a      	ldr	r2, [r3, #116]	; 0x74
     b02:	6759      	str	r1, [r3, #116]	; 0x74
     b04:	f382 8811 	msr	BASEPRI, r2
     b08:	f3bf 8f6f 	isb	sy
     b0c:	4770      	bx	lr
     b0e:	bf00      	nop
     b10:	200003c0 	.word	0x200003c0
     b14:	e000ed00 	.word	0xe000ed00
     b18:	20000278 	.word	0x20000278

00000b1c <z_arm_pendsv>:
     b1c:	490e      	ldr	r1, [pc, #56]	; (b58 <z_arm_pendsv+0x3c>)
     b1e:	688a      	ldr	r2, [r1, #8]
     b20:	f04f 0030 	mov.w	r0, #48	; 0x30
     b24:	4410      	add	r0, r2
     b26:	f3ef 8c09 	mrs	ip, PSP
     b2a:	e880 1ff0 	stmia.w	r0, {r4, r5, r6, r7, r8, r9, sl, fp, ip}
     b2e:	4674      	mov	r4, lr
     b30:	4670      	mov	r0, lr
     b32:	f7ff ffd3 	bl	adc <z_arm_pendsv_c>
     b36:	46a6      	mov	lr, r4
     b38:	4907      	ldr	r1, [pc, #28]	; (b58 <z_arm_pendsv+0x3c>)
     b3a:	688a      	ldr	r2, [r1, #8]
     b3c:	f102 0030 	add.w	r0, r2, #48	; 0x30
     b40:	e890 1ff0 	ldmia.w	r0, {r4, r5, r6, r7, r8, r9, sl, fp, ip}
     b44:	f38c 8809 	msr	PSP, ip
     b48:	f102 0000 	add.w	r0, r2, #0
     b4c:	b504      	push	{r2, lr}
     b4e:	f003 fbe8 	bl	4322 <configure_builtin_stack_guard>
     b52:	e8bd 4004 	ldmia.w	sp!, {r2, lr}
     b56:	4770      	bx	lr
     b58:	200003c0 	.word	0x200003c0

00000b5c <z_arm_svc>:
     b5c:	f01e 0f04 	tst.w	lr, #4
     b60:	bf0c      	ite	eq
     b62:	f3ef 8008 	mrseq	r0, MSP
     b66:	f3ef 8009 	mrsne	r0, PSP
     b6a:	6981      	ldr	r1, [r0, #24]
     b6c:	f811 1c02 	ldrb.w	r1, [r1, #-2]
     b70:	2902      	cmp	r1, #2
     b72:	d0ff      	beq.n	b74 <_oops>

00000b74 <_oops>:
     b74:	b501      	push	{r0, lr}
     b76:	f003 fbc5 	bl	4304 <z_do_kernel_oops>
     b7a:	bd01      	pop	{r0, pc}

00000b7c <arch_irq_enable>:
     b7c:	b240      	sxtb	r0, r0
     b7e:	2800      	cmp	r0, #0
     b80:	db07      	blt.n	b92 <arch_irq_enable+0x16>
     b82:	2301      	movs	r3, #1
     b84:	0941      	lsrs	r1, r0, #5
     b86:	4a03      	ldr	r2, [pc, #12]	; (b94 <arch_irq_enable+0x18>)
     b88:	f000 001f 	and.w	r0, r0, #31
     b8c:	4083      	lsls	r3, r0
     b8e:	f842 3021 	str.w	r3, [r2, r1, lsl #2]
     b92:	4770      	bx	lr
     b94:	e000e100 	.word	0xe000e100

00000b98 <arch_irq_is_enabled>:
     b98:	4b05      	ldr	r3, [pc, #20]	; (bb0 <arch_irq_is_enabled+0x18>)
     b9a:	0942      	lsrs	r2, r0, #5
     b9c:	f853 2022 	ldr.w	r2, [r3, r2, lsl #2]
     ba0:	2301      	movs	r3, #1
     ba2:	f000 001f 	and.w	r0, r0, #31
     ba6:	fa03 f000 	lsl.w	r0, r3, r0
     baa:	4010      	ands	r0, r2
     bac:	4770      	bx	lr
     bae:	bf00      	nop
     bb0:	e000e100 	.word	0xe000e100

00000bb4 <z_arm_irq_priority_set>:
     bb4:	b240      	sxtb	r0, r0
     bb6:	2800      	cmp	r0, #0
     bb8:	f101 0101 	add.w	r1, r1, #1
     bbc:	bfac      	ite	ge
     bbe:	f100 4060 	addge.w	r0, r0, #3758096384	; 0xe0000000
     bc2:	4b06      	ldrlt	r3, [pc, #24]	; (bdc <z_arm_irq_priority_set+0x28>)
     bc4:	ea4f 1141 	mov.w	r1, r1, lsl #5
     bc8:	b2c9      	uxtb	r1, r1
     bca:	bfab      	itete	ge
     bcc:	f500 4061 	addge.w	r0, r0, #57600	; 0xe100
     bd0:	f000 000f 	andlt.w	r0, r0, #15
     bd4:	f880 1300 	strbge.w	r1, [r0, #768]	; 0x300
     bd8:	5419      	strblt	r1, [r3, r0]
     bda:	4770      	bx	lr
     bdc:	e000ed14 	.word	0xe000ed14

00000be0 <z_prep_c>:
     be0:	4a0f      	ldr	r2, [pc, #60]	; (c20 <z_prep_c+0x40>)
     be2:	b508      	push	{r3, lr}
     be4:	4b0f      	ldr	r3, [pc, #60]	; (c24 <z_prep_c+0x44>)
     be6:	f022 027f 	bic.w	r2, r2, #127	; 0x7f
     bea:	609a      	str	r2, [r3, #8]
     bec:	f3bf 8f4f 	dsb	sy
     bf0:	f3bf 8f6f 	isb	sy
     bf4:	f8d3 2088 	ldr.w	r2, [r3, #136]	; 0x88
     bf8:	f422 0270 	bic.w	r2, r2, #15728640	; 0xf00000
     bfc:	f8c3 2088 	str.w	r2, [r3, #136]	; 0x88
     c00:	f3ef 8314 	mrs	r3, CONTROL
     c04:	f023 0304 	bic.w	r3, r3, #4
     c08:	f383 8814 	msr	CONTROL, r3
     c0c:	f3bf 8f6f 	isb	sy
     c10:	f002 f944 	bl	2e9c <z_bss_zero>
     c14:	f002 fdbc 	bl	3790 <z_data_copy>
     c18:	f000 f84c 	bl	cb4 <z_arm_interrupt_init>
     c1c:	f002 f97e 	bl	2f1c <z_cstart>
     c20:	00000000 	.word	0x00000000
     c24:	e000ed00 	.word	0xe000ed00

00000c28 <arch_new_thread>:
     c28:	f842 3c20 	str.w	r3, [r2, #-32]
     c2c:	9b00      	ldr	r3, [sp, #0]
     c2e:	490b      	ldr	r1, [pc, #44]	; (c5c <arch_new_thread+0x34>)
     c30:	f842 3c1c 	str.w	r3, [r2, #-28]
     c34:	9b01      	ldr	r3, [sp, #4]
     c36:	f021 0101 	bic.w	r1, r1, #1
     c3a:	f842 3c18 	str.w	r3, [r2, #-24]
     c3e:	9b02      	ldr	r3, [sp, #8]
     c40:	f842 1c08 	str.w	r1, [r2, #-8]
     c44:	f842 3c14 	str.w	r3, [r2, #-20]
     c48:	f04f 7380 	mov.w	r3, #16777216	; 0x1000000
     c4c:	f842 3c04 	str.w	r3, [r2, #-4]
     c50:	2300      	movs	r3, #0
     c52:	3a20      	subs	r2, #32
     c54:	6502      	str	r2, [r0, #80]	; 0x50
     c56:	6743      	str	r3, [r0, #116]	; 0x74
     c58:	4770      	bx	lr
     c5a:	bf00      	nop
     c5c:	000004ed 	.word	0x000004ed

00000c60 <arch_switch_to_main_thread>:
     c60:	b500      	push	{lr}
     c62:	4b0d      	ldr	r3, [pc, #52]	; (c98 <arch_switch_to_main_thread+0x38>)
     c64:	4615      	mov	r5, r2
     c66:	6098      	str	r0, [r3, #8]
     c68:	6f02      	ldr	r2, [r0, #112]	; 0x70
     c6a:	4b0c      	ldr	r3, [pc, #48]	; (c9c <arch_switch_to_main_thread+0x3c>)
     c6c:	460e      	mov	r6, r1
     c6e:	601a      	str	r2, [r3, #0]
     c70:	6e03      	ldr	r3, [r0, #96]	; 0x60
     c72:	f383 880b 	msr	PSPLIM, r3
     c76:	462c      	mov	r4, r5
     c78:	f386 8809 	msr	PSP, r6
     c7c:	f04f 0000 	mov.w	r0, #0
     c80:	4b07      	ldr	r3, [pc, #28]	; (ca0 <arch_switch_to_main_thread+0x40>)
     c82:	4798      	blx	r3
     c84:	4620      	mov	r0, r4
     c86:	f04f 0100 	mov.w	r1, #0
     c8a:	f04f 0200 	mov.w	r2, #0
     c8e:	f04f 0300 	mov.w	r3, #0
     c92:	4c04      	ldr	r4, [pc, #16]	; (ca4 <arch_switch_to_main_thread+0x44>)
     c94:	4720      	bx	r4
     c96:	bf00      	nop
     c98:	200003c0 	.word	0x200003c0
     c9c:	20000278 	.word	0x20000278
     ca0:	0000432b 	.word	0x0000432b
     ca4:	000004ed 	.word	0x000004ed

00000ca8 <z_arm_cpu_idle_init>:
     ca8:	2210      	movs	r2, #16
     caa:	4b01      	ldr	r3, [pc, #4]	; (cb0 <z_arm_cpu_idle_init+0x8>)
     cac:	611a      	str	r2, [r3, #16]
     cae:	4770      	bx	lr
     cb0:	e000ed00 	.word	0xe000ed00

00000cb4 <z_arm_interrupt_init>:
     cb4:	2300      	movs	r3, #0
     cb6:	2120      	movs	r1, #32
     cb8:	4803      	ldr	r0, [pc, #12]	; (cc8 <z_arm_interrupt_init+0x14>)
     cba:	18c2      	adds	r2, r0, r3
     cbc:	3301      	adds	r3, #1
     cbe:	2b45      	cmp	r3, #69	; 0x45
     cc0:	f882 1300 	strb.w	r1, [r2, #768]	; 0x300
     cc4:	d1f9      	bne.n	cba <z_arm_interrupt_init+0x6>
     cc6:	4770      	bx	lr
     cc8:	e000e100 	.word	0xe000e100

00000ccc <_isr_wrapper>:
     ccc:	b508      	push	{r3, lr}
     cce:	f3ef 8305 	mrs	r3, IPSR
     cd2:	4a06      	ldr	r2, [pc, #24]	; (cec <_isr_wrapper+0x20>)
     cd4:	3b10      	subs	r3, #16
     cd6:	eb02 01c3 	add.w	r1, r2, r3, lsl #3
     cda:	f852 0033 	ldr.w	r0, [r2, r3, lsl #3]
     cde:	6849      	ldr	r1, [r1, #4]
     ce0:	4788      	blx	r1
     ce2:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
     ce6:	f7ff bd53 	b.w	790 <z_arm_exc_exit>
     cea:	bf00      	nop
     cec:	00004cd0 	.word	0x00004cd0

00000cf0 <z_arm_configure_static_mpu_regions>:
     cf0:	b51f      	push	{r0, r1, r2, r3, r4, lr}
     cf2:	4c09      	ldr	r4, [pc, #36]	; (d18 <z_arm_configure_static_mpu_regions+0x28>)
     cf4:	4a09      	ldr	r2, [pc, #36]	; (d1c <z_arm_configure_static_mpu_regions+0x2c>)
     cf6:	4623      	mov	r3, r4
     cf8:	2101      	movs	r1, #1
     cfa:	4809      	ldr	r0, [pc, #36]	; (d20 <z_arm_configure_static_mpu_regions+0x30>)
     cfc:	f000 f8fa 	bl	ef4 <arm_core_mpu_configure_static_mpu_regions>
     d00:	2300      	movs	r3, #0
     d02:	9303      	str	r3, [sp, #12]
     d04:	4b07      	ldr	r3, [pc, #28]	; (d24 <z_arm_configure_static_mpu_regions+0x34>)
     d06:	2101      	movs	r1, #1
     d08:	1ae4      	subs	r4, r4, r3
     d0a:	a801      	add	r0, sp, #4
     d0c:	9301      	str	r3, [sp, #4]
     d0e:	9402      	str	r4, [sp, #8]
     d10:	f000 f8fa 	bl	f08 <arm_core_mpu_mark_areas_for_dynamic_regions>
     d14:	b004      	add	sp, #16
     d16:	bd10      	pop	{r4, pc}
     d18:	20070000 	.word	0x20070000
     d1c:	20000000 	.word	0x20000000
     d20:	00004f08 	.word	0x00004f08
     d24:	200000b0 	.word	0x200000b0

00000d28 <region_init>:
     d28:	b510      	push	{r4, lr}
     d2a:	7a0c      	ldrb	r4, [r1, #8]
     d2c:	680b      	ldr	r3, [r1, #0]
     d2e:	f004 021f 	and.w	r2, r4, #31
     d32:	f023 031f 	bic.w	r3, r3, #31
     d36:	431a      	orrs	r2, r3
     d38:	68cb      	ldr	r3, [r1, #12]
     d3a:	0964      	lsrs	r4, r4, #5
     d3c:	f023 031f 	bic.w	r3, r3, #31
     d40:	4905      	ldr	r1, [pc, #20]	; (d58 <region_init+0x30>)
     d42:	ea43 0344 	orr.w	r3, r3, r4, lsl #1
     d46:	f043 0301 	orr.w	r3, r3, #1
     d4a:	f8c1 0098 	str.w	r0, [r1, #152]	; 0x98
     d4e:	f8c1 209c 	str.w	r2, [r1, #156]	; 0x9c
     d52:	f8c1 30a0 	str.w	r3, [r1, #160]	; 0xa0
     d56:	bd10      	pop	{r4, pc}
     d58:	e000ed00 	.word	0xe000ed00

00000d5c <region_allocate_and_init>:
     d5c:	b510      	push	{r4, lr}
     d5e:	4b07      	ldr	r3, [pc, #28]	; (d7c <region_allocate_and_init+0x20>)
     d60:	f8d3 3090 	ldr.w	r3, [r3, #144]	; 0x90
     d64:	f3c3 2307 	ubfx	r3, r3, #8, #8
     d68:	3b01      	subs	r3, #1
     d6a:	4298      	cmp	r0, r3
     d6c:	d802      	bhi.n	d74 <region_allocate_and_init+0x18>
     d6e:	f7ff ffdb 	bl	d28 <region_init>
     d72:	bd10      	pop	{r4, pc}
     d74:	f06f 0015 	mvn.w	r0, #21
     d78:	e7fb      	b.n	d72 <region_allocate_and_init+0x16>
     d7a:	bf00      	nop
     d7c:	e000ed00 	.word	0xe000ed00

00000d80 <mpu_configure_regions_and_partition.constprop.0>:
     d80:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
     d84:	460f      	mov	r7, r1
     d86:	4614      	mov	r4, r2
     d88:	4606      	mov	r6, r0
     d8a:	f04f 0800 	mov.w	r8, #0
     d8e:	4d4d      	ldr	r5, [pc, #308]	; (ec4 <mpu_configure_regions_and_partition.constprop.0+0x144>)
     d90:	b085      	sub	sp, #20
     d92:	45b8      	cmp	r8, r7
     d94:	f280 8092 	bge.w	ebc <mpu_configure_regions_and_partition.constprop.0+0x13c>
     d98:	f8d6 9004 	ldr.w	r9, [r6, #4]
     d9c:	f1b9 0f00 	cmp.w	r9, #0
     da0:	d036      	beq.n	e10 <mpu_configure_regions_and_partition.constprop.0+0x90>
     da2:	f1b9 0f1f 	cmp.w	r9, #31
     da6:	f240 8087 	bls.w	eb8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     daa:	f019 0f1f 	tst.w	r9, #31
     dae:	f040 8083 	bne.w	eb8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     db2:	f8d6 a000 	ldr.w	sl, [r6]
     db6:	f01a 0f1f 	tst.w	sl, #31
     dba:	d17d      	bne.n	eb8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     dbc:	4650      	mov	r0, sl
     dbe:	f003 faf0 	bl	43a2 <arm_cmse_mpu_region_get>
     dc2:	4683      	mov	fp, r0
     dc4:	eb09 000a 	add.w	r0, r9, sl
     dc8:	3801      	subs	r0, #1
     dca:	f003 faea 	bl	43a2 <arm_cmse_mpu_region_get>
     dce:	4583      	cmp	fp, r0
     dd0:	d172      	bne.n	eb8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     dd2:	f11b 0f16 	cmn.w	fp, #22
     dd6:	d06f      	beq.n	eb8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     dd8:	455c      	cmp	r4, fp
     dda:	dd6d      	ble.n	eb8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     ddc:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     de0:	f8d5 109c 	ldr.w	r1, [r5, #156]	; 0x9c
     de4:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     de8:	f8d5 30a0 	ldr.w	r3, [r5, #160]	; 0xa0
     dec:	f021 011f 	bic.w	r1, r1, #31
     df0:	f043 0a1f 	orr.w	sl, r3, #31
     df4:	e9d6 3200 	ldrd	r3, r2, [r6]
     df8:	441a      	add	r2, r3
     dfa:	4299      	cmp	r1, r3
     dfc:	f102 39ff 	add.w	r9, r2, #4294967295	; 0xffffffff
     e00:	d11e      	bne.n	e40 <mpu_configure_regions_and_partition.constprop.0+0xc0>
     e02:	45ca      	cmp	sl, r9
     e04:	d108      	bne.n	e18 <mpu_configure_regions_and_partition.constprop.0+0x98>
     e06:	4631      	mov	r1, r6
     e08:	fa5f f08b 	uxtb.w	r0, fp
     e0c:	f003 fad2 	bl	43b4 <mpu_configure_region>
     e10:	f108 0801 	add.w	r8, r8, #1
     e14:	360c      	adds	r6, #12
     e16:	e7bc      	b.n	d92 <mpu_configure_regions_and_partition.constprop.0+0x12>
     e18:	4631      	mov	r1, r6
     e1a:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     e1e:	f8d5 309c 	ldr.w	r3, [r5, #156]	; 0x9c
     e22:	f022 021f 	bic.w	r2, r2, #31
     e26:	f003 031f 	and.w	r3, r3, #31
     e2a:	4313      	orrs	r3, r2
     e2c:	f8c5 309c 	str.w	r3, [r5, #156]	; 0x9c
     e30:	b2e0      	uxtb	r0, r4
     e32:	f003 fabf 	bl	43b4 <mpu_configure_region>
     e36:	f110 0f16 	cmn.w	r0, #22
     e3a:	d03d      	beq.n	eb8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     e3c:	1c44      	adds	r4, r0, #1
     e3e:	e7e7      	b.n	e10 <mpu_configure_regions_and_partition.constprop.0+0x90>
     e40:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     e44:	f8d5 20a0 	ldr.w	r2, [r5, #160]	; 0xa0
     e48:	3b01      	subs	r3, #1
     e4a:	f023 031f 	bic.w	r3, r3, #31
     e4e:	f002 021f 	and.w	r2, r2, #31
     e52:	4313      	orrs	r3, r2
     e54:	45ca      	cmp	sl, r9
     e56:	4631      	mov	r1, r6
     e58:	b2e0      	uxtb	r0, r4
     e5a:	f8c5 30a0 	str.w	r3, [r5, #160]	; 0xa0
     e5e:	d0e8      	beq.n	e32 <mpu_configure_regions_and_partition.constprop.0+0xb2>
     e60:	f003 faa8 	bl	43b4 <mpu_configure_region>
     e64:	f110 0f16 	cmn.w	r0, #22
     e68:	d026      	beq.n	eb8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     e6a:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     e6e:	f8d5 209c 	ldr.w	r2, [r5, #156]	; 0x9c
     e72:	f89d 3008 	ldrb.w	r3, [sp, #8]
     e76:	f10a 3aff 	add.w	sl, sl, #4294967295	; 0xffffffff
     e7a:	f362 0304 	bfi	r3, r2, #0, #5
     e7e:	f88d 3008 	strb.w	r3, [sp, #8]
     e82:	f8d5 30a0 	ldr.w	r3, [r5, #160]	; 0xa0
     e86:	f89d 2008 	ldrb.w	r2, [sp, #8]
     e8a:	085b      	lsrs	r3, r3, #1
     e8c:	f363 1247 	bfi	r2, r3, #5, #3
     e90:	f88d 2008 	strb.w	r2, [sp, #8]
     e94:	e9d6 3200 	ldrd	r3, r2, [r6]
     e98:	4413      	add	r3, r2
     e9a:	9300      	str	r3, [sp, #0]
     e9c:	f023 031f 	bic.w	r3, r3, #31
     ea0:	4453      	add	r3, sl
     ea2:	eba3 0309 	sub.w	r3, r3, r9
     ea6:	3001      	adds	r0, #1
     ea8:	f023 031f 	bic.w	r3, r3, #31
     eac:	4669      	mov	r1, sp
     eae:	b2c0      	uxtb	r0, r0
     eb0:	9303      	str	r3, [sp, #12]
     eb2:	f7ff ff53 	bl	d5c <region_allocate_and_init>
     eb6:	e7be      	b.n	e36 <mpu_configure_regions_and_partition.constprop.0+0xb6>
     eb8:	f06f 0415 	mvn.w	r4, #21
     ebc:	4620      	mov	r0, r4
     ebe:	b005      	add	sp, #20
     ec0:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
     ec4:	e000ed00 	.word	0xe000ed00

00000ec8 <arm_core_mpu_enable>:
     ec8:	2205      	movs	r2, #5
     eca:	4b04      	ldr	r3, [pc, #16]	; (edc <arm_core_mpu_enable+0x14>)
     ecc:	f8c3 2094 	str.w	r2, [r3, #148]	; 0x94
     ed0:	f3bf 8f4f 	dsb	sy
     ed4:	f3bf 8f6f 	isb	sy
     ed8:	4770      	bx	lr
     eda:	bf00      	nop
     edc:	e000ed00 	.word	0xe000ed00

00000ee0 <arm_core_mpu_disable>:
     ee0:	f3bf 8f5f 	dmb	sy
     ee4:	2200      	movs	r2, #0
     ee6:	4b02      	ldr	r3, [pc, #8]	; (ef0 <arm_core_mpu_disable+0x10>)
     ee8:	f8c3 2094 	str.w	r2, [r3, #148]	; 0x94
     eec:	4770      	bx	lr
     eee:	bf00      	nop
     ef0:	e000ed00 	.word	0xe000ed00

00000ef4 <arm_core_mpu_configure_static_mpu_regions>:
     ef4:	b510      	push	{r4, lr}
     ef6:	4c03      	ldr	r4, [pc, #12]	; (f04 <arm_core_mpu_configure_static_mpu_regions+0x10>)
     ef8:	7822      	ldrb	r2, [r4, #0]
     efa:	f7ff ff41 	bl	d80 <mpu_configure_regions_and_partition.constprop.0>
     efe:	7020      	strb	r0, [r4, #0]
     f00:	bd10      	pop	{r4, pc}
     f02:	bf00      	nop
     f04:	200003f0 	.word	0x200003f0

00000f08 <arm_core_mpu_mark_areas_for_dynamic_regions>:
     f08:	e92d 4ff7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
     f0c:	4d29      	ldr	r5, [pc, #164]	; (fb4 <arm_core_mpu_mark_areas_for_dynamic_regions+0xac>)
     f0e:	468a      	mov	sl, r1
     f10:	4606      	mov	r6, r0
     f12:	f04f 0800 	mov.w	r8, #0
     f16:	46ab      	mov	fp, r5
     f18:	4f27      	ldr	r7, [pc, #156]	; (fb8 <arm_core_mpu_mark_areas_for_dynamic_regions+0xb0>)
     f1a:	45d0      	cmp	r8, sl
     f1c:	da1b      	bge.n	f56 <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
     f1e:	f8d6 9004 	ldr.w	r9, [r6, #4]
     f22:	f1b9 0f00 	cmp.w	r9, #0
     f26:	d03f      	beq.n	fa8 <arm_core_mpu_mark_areas_for_dynamic_regions+0xa0>
     f28:	6831      	ldr	r1, [r6, #0]
     f2a:	4608      	mov	r0, r1
     f2c:	9101      	str	r1, [sp, #4]
     f2e:	f003 fa38 	bl	43a2 <arm_cmse_mpu_region_get>
     f32:	9901      	ldr	r1, [sp, #4]
     f34:	4604      	mov	r4, r0
     f36:	eb09 0001 	add.w	r0, r9, r1
     f3a:	3801      	subs	r0, #1
     f3c:	f003 fa31 	bl	43a2 <arm_cmse_mpu_region_get>
     f40:	4284      	cmp	r4, r0
     f42:	f04f 0214 	mov.w	r2, #20
     f46:	4b1d      	ldr	r3, [pc, #116]	; (fbc <arm_core_mpu_mark_areas_for_dynamic_regions+0xb4>)
     f48:	d008      	beq.n	f5c <arm_core_mpu_mark_areas_for_dynamic_regions+0x54>
     f4a:	fb02 f308 	mul.w	r3, r2, r8
     f4e:	f06f 0215 	mvn.w	r2, #21
     f52:	f84b 2003 	str.w	r2, [fp, r3]
     f56:	b003      	add	sp, #12
     f58:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
     f5c:	f114 0f16 	cmn.w	r4, #22
     f60:	602c      	str	r4, [r5, #0]
     f62:	d0f8      	beq.n	f56 <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
     f64:	7819      	ldrb	r1, [r3, #0]
     f66:	42a1      	cmp	r1, r4
     f68:	ddf5      	ble.n	f56 <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
     f6a:	fb02 b008 	mla	r0, r2, r8, fp
     f6e:	f8c7 4098 	str.w	r4, [r7, #152]	; 0x98
     f72:	f8c7 4098 	str.w	r4, [r7, #152]	; 0x98
     f76:	f8d7 409c 	ldr.w	r4, [r7, #156]	; 0x9c
     f7a:	f100 0108 	add.w	r1, r0, #8
     f7e:	7b00      	ldrb	r0, [r0, #12]
     f80:	f364 0004 	bfi	r0, r4, #0, #5
     f84:	7108      	strb	r0, [r1, #4]
     f86:	f8d7 00a0 	ldr.w	r0, [r7, #160]	; 0xa0
     f8a:	790c      	ldrb	r4, [r1, #4]
     f8c:	0840      	lsrs	r0, r0, #1
     f8e:	f360 1447 	bfi	r4, r0, #5, #3
     f92:	710c      	strb	r4, [r1, #4]
     f94:	f8d7 109c 	ldr.w	r1, [r7, #156]	; 0x9c
     f98:	f021 011f 	bic.w	r1, r1, #31
     f9c:	6069      	str	r1, [r5, #4]
     f9e:	f8d7 10a0 	ldr.w	r1, [r7, #160]	; 0xa0
     fa2:	f021 011f 	bic.w	r1, r1, #31
     fa6:	6129      	str	r1, [r5, #16]
     fa8:	f108 0801 	add.w	r8, r8, #1
     fac:	3514      	adds	r5, #20
     fae:	360c      	adds	r6, #12
     fb0:	e7b3      	b.n	f1a <arm_core_mpu_mark_areas_for_dynamic_regions+0x12>
     fb2:	bf00      	nop
     fb4:	2000027c 	.word	0x2000027c
     fb8:	e000ed00 	.word	0xe000ed00
     fbc:	200003f0 	.word	0x200003f0

00000fc0 <z_arm_mpu_init>:
     fc0:	b5f0      	push	{r4, r5, r6, r7, lr}
     fc2:	4941      	ldr	r1, [pc, #260]	; (10c8 <z_arm_mpu_init+0x108>)
     fc4:	4c41      	ldr	r4, [pc, #260]	; (10cc <z_arm_mpu_init+0x10c>)
     fc6:	f8d1 3090 	ldr.w	r3, [r1, #144]	; 0x90
     fca:	6825      	ldr	r5, [r4, #0]
     fcc:	f3c3 2307 	ubfx	r3, r3, #8, #8
     fd0:	429d      	cmp	r5, r3
     fd2:	b087      	sub	sp, #28
     fd4:	d875      	bhi.n	10c2 <z_arm_mpu_init+0x102>
     fd6:	2000      	movs	r0, #0
     fd8:	f7ff ff82 	bl	ee0 <arm_core_mpu_disable>
     fdc:	4b3c      	ldr	r3, [pc, #240]	; (10d0 <z_arm_mpu_init+0x110>)
     fde:	f8c1 30c0 	str.w	r3, [r1, #192]	; 0xc0
     fe2:	4285      	cmp	r5, r0
     fe4:	d116      	bne.n	1014 <z_arm_mpu_init+0x54>
     fe6:	4c3b      	ldr	r4, [pc, #236]	; (10d4 <z_arm_mpu_init+0x114>)
     fe8:	a801      	add	r0, sp, #4
     fea:	7025      	strb	r5, [r4, #0]
     fec:	f7ff fba6 	bl	73c <mem_attr_get_regions>
     ff0:	2500      	movs	r5, #0
     ff2:	4606      	mov	r6, r0
     ff4:	4f38      	ldr	r7, [pc, #224]	; (10d8 <z_arm_mpu_init+0x118>)
     ff6:	42ae      	cmp	r6, r5
     ff8:	d113      	bne.n	1022 <z_arm_mpu_init+0x62>
     ffa:	2000      	movs	r0, #0
     ffc:	7823      	ldrb	r3, [r4, #0]
     ffe:	4932      	ldr	r1, [pc, #200]	; (10c8 <z_arm_mpu_init+0x108>)
    1000:	f8d1 2090 	ldr.w	r2, [r1, #144]	; 0x90
    1004:	f3c2 2207 	ubfx	r2, r2, #8, #8
    1008:	4293      	cmp	r3, r2
    100a:	db54      	blt.n	10b6 <z_arm_mpu_init+0xf6>
    100c:	f7ff ff5c 	bl	ec8 <arm_core_mpu_enable>
    1010:	2000      	movs	r0, #0
    1012:	e02f      	b.n	1074 <z_arm_mpu_init+0xb4>
    1014:	6861      	ldr	r1, [r4, #4]
    1016:	eb01 1100 	add.w	r1, r1, r0, lsl #4
    101a:	f7ff fe85 	bl	d28 <region_init>
    101e:	3001      	adds	r0, #1
    1020:	e7df      	b.n	fe2 <z_arm_mpu_init+0x22>
    1022:	9901      	ldr	r1, [sp, #4]
    1024:	0128      	lsls	r0, r5, #4
    1026:	eb01 1305 	add.w	r3, r1, r5, lsl #4
    102a:	68da      	ldr	r2, [r3, #12]
    102c:	403a      	ands	r2, r7
    102e:	f5b2 1f00 	cmp.w	r2, #2097152	; 0x200000
    1032:	d021      	beq.n	1078 <z_arm_mpu_init+0xb8>
    1034:	f5b2 0f80 	cmp.w	r2, #4194304	; 0x400000
    1038:	d02b      	beq.n	1092 <z_arm_mpu_init+0xd2>
    103a:	f5b2 1f80 	cmp.w	r2, #1048576	; 0x100000
    103e:	d138      	bne.n	10b2 <z_arm_mpu_init+0xf2>
    1040:	685a      	ldr	r2, [r3, #4]
    1042:	689b      	ldr	r3, [r3, #8]
    1044:	5809      	ldr	r1, [r1, r0]
    1046:	3b01      	subs	r3, #1
    1048:	f022 001f 	bic.w	r0, r2, #31
    104c:	4403      	add	r3, r0
    104e:	2001      	movs	r0, #1
    1050:	4684      	mov	ip, r0
    1052:	f023 031f 	bic.w	r3, r3, #31
    1056:	ea40 104c 	orr.w	r0, r0, ip, lsl #5
    105a:	e9cd 2102 	strd	r2, r1, [sp, #8]
    105e:	f88d 0010 	strb.w	r0, [sp, #16]
    1062:	a902      	add	r1, sp, #8
    1064:	7820      	ldrb	r0, [r4, #0]
    1066:	9305      	str	r3, [sp, #20]
    1068:	f7ff fe78 	bl	d5c <region_allocate_and_init>
    106c:	2800      	cmp	r0, #0
    106e:	da1d      	bge.n	10ac <z_arm_mpu_init+0xec>
    1070:	f06f 0015 	mvn.w	r0, #21
    1074:	b007      	add	sp, #28
    1076:	bdf0      	pop	{r4, r5, r6, r7, pc}
    1078:	685a      	ldr	r2, [r3, #4]
    107a:	689b      	ldr	r3, [r3, #8]
    107c:	5809      	ldr	r1, [r1, r0]
    107e:	3b01      	subs	r3, #1
    1080:	f022 001f 	bic.w	r0, r2, #31
    1084:	4403      	add	r3, r0
    1086:	f04f 0c02 	mov.w	ip, #2
    108a:	2001      	movs	r0, #1
    108c:	f023 031f 	bic.w	r3, r3, #31
    1090:	e7e1      	b.n	1056 <z_arm_mpu_init+0x96>
    1092:	685a      	ldr	r2, [r3, #4]
    1094:	689b      	ldr	r3, [r3, #8]
    1096:	5809      	ldr	r1, [r1, r0]
    1098:	3b01      	subs	r3, #1
    109a:	f022 001f 	bic.w	r0, r2, #31
    109e:	4403      	add	r3, r0
    10a0:	f04f 0c00 	mov.w	ip, #0
    10a4:	2006      	movs	r0, #6
    10a6:	f023 031f 	bic.w	r3, r3, #31
    10aa:	e7d4      	b.n	1056 <z_arm_mpu_init+0x96>
    10ac:	7823      	ldrb	r3, [r4, #0]
    10ae:	3301      	adds	r3, #1
    10b0:	7023      	strb	r3, [r4, #0]
    10b2:	3501      	adds	r5, #1
    10b4:	e79f      	b.n	ff6 <z_arm_mpu_init+0x36>
    10b6:	f8c1 3098 	str.w	r3, [r1, #152]	; 0x98
    10ba:	f8c1 00a0 	str.w	r0, [r1, #160]	; 0xa0
    10be:	3301      	adds	r3, #1
    10c0:	e79e      	b.n	1000 <z_arm_mpu_init+0x40>
    10c2:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    10c6:	e7d5      	b.n	1074 <z_arm_mpu_init+0xb4>
    10c8:	e000ed00 	.word	0xe000ed00
    10cc:	00004f14 	.word	0x00004f14
    10d0:	0044ffaa 	.word	0x0044ffaa
    10d4:	200003f0 	.word	0x200003f0
    10d8:	fff00000 	.word	0xfff00000

000010dc <z_impl_zephyr_fputc>:
    10dc:	b508      	push	{r3, lr}
    10de:	4b02      	ldr	r3, [pc, #8]	; (10e8 <z_impl_zephyr_fputc+0xc>)
    10e0:	681b      	ldr	r3, [r3, #0]
    10e2:	4798      	blx	r3
    10e4:	2000      	movs	r0, #0
    10e6:	bd08      	pop	{r3, pc}
    10e8:	20000290 	.word	0x20000290

000010ec <__stdout_hook_install>:
    10ec:	4b03      	ldr	r3, [pc, #12]	; (10fc <__stdout_hook_install+0x10>)
    10ee:	4a04      	ldr	r2, [pc, #16]	; (1100 <__stdout_hook_install+0x14>)
    10f0:	6018      	str	r0, [r3, #0]
    10f2:	7893      	ldrb	r3, [r2, #2]
    10f4:	f043 0302 	orr.w	r3, r3, #2
    10f8:	7093      	strb	r3, [r2, #2]
    10fa:	4770      	bx	lr
    10fc:	20000290 	.word	0x20000290
    1100:	20000004 	.word	0x20000004

00001104 <malloc_prepare>:
    1104:	b508      	push	{r3, lr}
    1106:	4906      	ldr	r1, [pc, #24]	; (1120 <malloc_prepare+0x1c>)
    1108:	4806      	ldr	r0, [pc, #24]	; (1124 <malloc_prepare+0x20>)
    110a:	f021 0107 	bic.w	r1, r1, #7
    110e:	f1c1 5200 	rsb	r2, r1, #536870912	; 0x20000000
    1112:	f502 22e0 	add.w	r2, r2, #458752	; 0x70000
    1116:	f002 ffb0 	bl	407a <sys_heap_init>
    111a:	2000      	movs	r0, #0
    111c:	bd08      	pop	{r3, pc}
    111e:	bf00      	nop
    1120:	2000113f 	.word	0x2000113f
    1124:	20000294 	.word	0x20000294

00001128 <nrf_gpio_pin_control_select>:
    1128:	f000 021f 	and.w	r2, r0, #31
    112c:	0940      	lsrs	r0, r0, #5
    112e:	d00d      	beq.n	114c <_image_ram_size+0x14>
    1130:	2801      	cmp	r0, #1
    1132:	d10d      	bne.n	1150 <_image_ram_size+0x18>
    1134:	4b09      	ldr	r3, [pc, #36]	; (115c <_image_ram_size+0x24>)
    1136:	eb03 0382 	add.w	r3, r3, r2, lsl #2
    113a:	f8d3 2200 	ldr.w	r2, [r3, #512]	; 0x200
    113e:	f022 42e0 	bic.w	r2, r2, #1879048192	; 0x70000000
    1142:	ea42 7101 	orr.w	r1, r2, r1, lsl #28
    1146:	f8c3 1200 	str.w	r1, [r3, #512]	; 0x200
    114a:	4770      	bx	lr
    114c:	4b04      	ldr	r3, [pc, #16]	; (1160 <_image_ram_size+0x28>)
    114e:	e7f2      	b.n	1136 <nrf_gpio_pin_control_select+0xe>
    1150:	2300      	movs	r3, #0
    1152:	3280      	adds	r2, #128	; 0x80
    1154:	f853 3022 	ldr.w	r3, [r3, r2, lsl #2]
    1158:	deff      	udf	#255	; 0xff
    115a:	bf00      	nop
    115c:	50842800 	.word	0x50842800
    1160:	50842500 	.word	0x50842500

00001164 <nordicsemi_nrf53_init>:
    1164:	b538      	push	{r3, r4, r5, lr}
    1166:	2401      	movs	r4, #1
    1168:	4b13      	ldr	r3, [pc, #76]	; (11b8 <nordicsemi_nrf53_init+0x54>)
    116a:	4d14      	ldr	r5, [pc, #80]	; (11bc <nordicsemi_nrf53_init+0x58>)
    116c:	f8c3 4500 	str.w	r4, [r3, #1280]	; 0x500
    1170:	2302      	movs	r3, #2
    1172:	2103      	movs	r1, #3
    1174:	f8c5 36d0 	str.w	r3, [r5, #1744]	; 0x6d0
    1178:	2000      	movs	r0, #0
    117a:	f7ff ffd5 	bl	1128 <nrf_gpio_pin_control_select>
    117e:	4620      	mov	r0, r4
    1180:	2103      	movs	r1, #3
    1182:	f7ff ffd1 	bl	1128 <nrf_gpio_pin_control_select>
    1186:	f8c5 4704 	str.w	r4, [r5, #1796]	; 0x704
    118a:	4621      	mov	r1, r4
    118c:	f8c5 4904 	str.w	r4, [r5, #2308]	; 0x904
    1190:	2021      	movs	r0, #33	; 0x21
    1192:	f8c5 4b00 	str.w	r4, [r5, #2816]	; 0xb00
    1196:	f7ff ffc7 	bl	1128 <nrf_gpio_pin_control_select>
    119a:	4621      	mov	r1, r4
    119c:	2020      	movs	r0, #32
    119e:	f7ff ffc3 	bl	1128 <nrf_gpio_pin_control_select>
    11a2:	4621      	mov	r1, r4
    11a4:	200b      	movs	r0, #11
    11a6:	f7ff ffbf 	bl	1128 <nrf_gpio_pin_control_select>
    11aa:	4621      	mov	r1, r4
    11ac:	200a      	movs	r0, #10
    11ae:	f7ff ffbb 	bl	1128 <nrf_gpio_pin_control_select>
    11b2:	2000      	movs	r0, #0
    11b4:	bd38      	pop	{r3, r4, r5, pc}
    11b6:	bf00      	nop
    11b8:	50001000 	.word	0x50001000
    11bc:	50004000 	.word	0x50004000

000011c0 <rtc_pretick_init>:
    11c0:	b507      	push	{r0, r1, r2, lr}
    11c2:	f10d 0007 	add.w	r0, sp, #7
    11c6:	f003 fa72 	bl	46ae <nrfx_gppi_channel_alloc>
    11ca:	4b11      	ldr	r3, [pc, #68]	; (1210 <rtc_pretick_init+0x50>)
    11cc:	4298      	cmp	r0, r3
    11ce:	d11c      	bne.n	120a <rtc_pretick_init+0x4a>
    11d0:	f44f 6280 	mov.w	r2, #1024	; 0x400
    11d4:	4b0f      	ldr	r3, [pc, #60]	; (1214 <rtc_pretick_init+0x54>)
    11d6:	4910      	ldr	r1, [pc, #64]	; (1218 <rtc_pretick_init+0x58>)
    11d8:	f8c3 25b8 	str.w	r2, [r3, #1464]	; 0x5b8
    11dc:	f44f 6200 	mov.w	r2, #2048	; 0x800
    11e0:	f8c3 253c 	str.w	r2, [r3, #1340]	; 0x53c
    11e4:	f89d 0007 	ldrb.w	r0, [sp, #7]
    11e8:	f003 fa55 	bl	4696 <nrfx_gppi_task_endpoint_setup>
    11ec:	490b      	ldr	r1, [pc, #44]	; (121c <rtc_pretick_init+0x5c>)
    11ee:	f89d 0007 	ldrb.w	r0, [sp, #7]
    11f2:	f003 fa4b 	bl	468c <nrfx_gppi_event_endpoint_setup>
    11f6:	2001      	movs	r0, #1
    11f8:	f89d 3007 	ldrb.w	r3, [sp, #7]
    11fc:	4098      	lsls	r0, r3
    11fe:	f001 f8d7 	bl	23b0 <nrfx_gppi_channels_enable>
    1202:	2000      	movs	r0, #0
    1204:	b003      	add	sp, #12
    1206:	f85d fb04 	ldr.w	pc, [sp], #4
    120a:	f06f 000b 	mvn.w	r0, #11
    120e:	e7f9      	b.n	1204 <rtc_pretick_init+0x44>
    1210:	0bad0000 	.word	0x0bad0000
    1214:	5002a000 	.word	0x5002a000
    1218:	5002a02c 	.word	0x5002a02c
    121c:	5002a128 	.word	0x5002a128

00001220 <z_arm_on_enter_cpu_idle>:
    1220:	2305      	movs	r3, #5
    1222:	b570      	push	{r4, r5, r6, lr}
    1224:	4d14      	ldr	r5, [pc, #80]	; (1278 <z_arm_on_enter_cpu_idle+0x58>)
    1226:	4e15      	ldr	r6, [pc, #84]	; (127c <z_arm_on_enter_cpu_idle+0x5c>)
    1228:	782c      	ldrb	r4, [r5, #0]
    122a:	3401      	adds	r4, #1
    122c:	fbb4 f3f3 	udiv	r3, r4, r3
    1230:	eb03 0383 	add.w	r3, r3, r3, lsl #2
    1234:	1ae4      	subs	r4, r4, r3
    1236:	f003 fa22 	bl	467e <sys_clock_cycle_get_32>
    123a:	4a11      	ldr	r2, [pc, #68]	; (1280 <z_arm_on_enter_cpu_idle+0x60>)
    123c:	7813      	ldrb	r3, [r2, #0]
    123e:	b123      	cbz	r3, 124a <z_arm_on_enter_cpu_idle+0x2a>
    1240:	f856 3024 	ldr.w	r3, [r6, r4, lsl #2]
    1244:	1ac0      	subs	r0, r0, r3
    1246:	2807      	cmp	r0, #7
    1248:	d914      	bls.n	1274 <z_arm_on_enter_cpu_idle+0x54>
    124a:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    124e:	f8d3 1114 	ldr.w	r1, [r3, #276]	; 0x114
    1252:	b141      	cbz	r1, 1266 <z_arm_on_enter_cpu_idle+0x46>
    1254:	2100      	movs	r1, #0
    1256:	f8c3 1114 	str.w	r1, [r3, #276]	; 0x114
    125a:	f8d3 3114 	ldr.w	r3, [r3, #276]	; 0x114
    125e:	702c      	strb	r4, [r5, #0]
    1260:	b90c      	cbnz	r4, 1266 <z_arm_on_enter_cpu_idle+0x46>
    1262:	2301      	movs	r3, #1
    1264:	7013      	strb	r3, [r2, #0]
    1266:	782c      	ldrb	r4, [r5, #0]
    1268:	f003 fa09 	bl	467e <sys_clock_cycle_get_32>
    126c:	f846 0024 	str.w	r0, [r6, r4, lsl #2]
    1270:	2001      	movs	r0, #1
    1272:	bd70      	pop	{r4, r5, r6, pc}
    1274:	2000      	movs	r0, #0
    1276:	e7fc      	b.n	1272 <z_arm_on_enter_cpu_idle+0x52>
    1278:	200003f2 	.word	0x200003f2
    127c:	200002a0 	.word	0x200002a0
    1280:	200003f1 	.word	0x200003f1

00001284 <arch_busy_wait>:
    1284:	b148      	cbz	r0, 129a <arch_busy_wait+0x16>
    1286:	4b05      	ldr	r3, [pc, #20]	; (129c <arch_busy_wait+0x18>)
    1288:	4a05      	ldr	r2, [pc, #20]	; (12a0 <arch_busy_wait+0x1c>)
    128a:	681b      	ldr	r3, [r3, #0]
    128c:	fbb3 f3f2 	udiv	r3, r3, r2
    1290:	4358      	muls	r0, r3
    1292:	4b04      	ldr	r3, [pc, #16]	; (12a4 <arch_busy_wait+0x20>)
    1294:	f043 0301 	orr.w	r3, r3, #1
    1298:	4718      	bx	r3
    129a:	4770      	bx	lr
    129c:	20000014 	.word	0x20000014
    12a0:	000f4240 	.word	0x000f4240
    12a4:	00004f00 	.word	0x00004f00

000012a8 <nrf53_cpunet_mgmt_init>:
    12a8:	4901      	ldr	r1, [pc, #4]	; (12b0 <nrf53_cpunet_mgmt_init+0x8>)
    12aa:	4802      	ldr	r0, [pc, #8]	; (12b4 <nrf53_cpunet_mgmt_init+0xc>)
    12ac:	f002 bf9b 	b.w	41e6 <onoff_manager_init>
    12b0:	00004f40 	.word	0x00004f40
    12b4:	200002b4 	.word	0x200002b4

000012b8 <onoff_start>:
    12b8:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    12bc:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    12c0:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    12c4:	4606      	mov	r6, r0
    12c6:	2a07      	cmp	r2, #7
    12c8:	460d      	mov	r5, r1
    12ca:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    12ce:	d120      	bne.n	1312 <onoff_start+0x5a>
    12d0:	3b02      	subs	r3, #2
    12d2:	2b03      	cmp	r3, #3
    12d4:	d802      	bhi.n	12dc <onoff_start+0x24>
    12d6:	4a12      	ldr	r2, [pc, #72]	; (1320 <onoff_start+0x68>)
    12d8:	5cd3      	ldrb	r3, [r2, r3]
    12da:	b1d3      	cbz	r3, 1312 <onoff_start+0x5a>
    12dc:	f04f 2450 	mov.w	r4, #1342197760	; 0x50005000
    12e0:	f04f 0801 	mov.w	r8, #1
    12e4:	2700      	movs	r7, #0
    12e6:	2005      	movs	r0, #5
    12e8:	f8c4 8618 	str.w	r8, [r4, #1560]	; 0x618
    12ec:	f8c4 7614 	str.w	r7, [r4, #1556]	; 0x614
    12f0:	f003 f9ca 	bl	4688 <nrfx_busy_wait>
    12f4:	4640      	mov	r0, r8
    12f6:	f8c4 8614 	str.w	r8, [r4, #1556]	; 0x614
    12fa:	f003 f9c5 	bl	4688 <nrfx_busy_wait>
    12fe:	f8c4 7614 	str.w	r7, [r4, #1556]	; 0x614
    1302:	f8c4 7618 	str.w	r7, [r4, #1560]	; 0x618
    1306:	4630      	mov	r0, r6
    1308:	462b      	mov	r3, r5
    130a:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    130e:	2100      	movs	r1, #0
    1310:	4718      	bx	r3
    1312:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    1316:	2200      	movs	r2, #0
    1318:	f8c3 2614 	str.w	r2, [r3, #1556]	; 0x614
    131c:	e7f3      	b.n	1306 <onoff_start+0x4e>
    131e:	bf00      	nop
    1320:	0000535a 	.word	0x0000535a

00001324 <onoff_stop>:
    1324:	4b08      	ldr	r3, [pc, #32]	; (1348 <onoff_stop+0x24>)
    1326:	b570      	push	{r4, r5, r6, lr}
    1328:	1ac3      	subs	r3, r0, r3
    132a:	460d      	mov	r5, r1
    132c:	4907      	ldr	r1, [pc, #28]	; (134c <onoff_stop+0x28>)
    132e:	109b      	asrs	r3, r3, #2
    1330:	4604      	mov	r4, r0
    1332:	4359      	muls	r1, r3
    1334:	2240      	movs	r2, #64	; 0x40
    1336:	4806      	ldr	r0, [pc, #24]	; (1350 <onoff_stop+0x2c>)
    1338:	f003 f86b 	bl	4412 <stop>
    133c:	462b      	mov	r3, r5
    133e:	4601      	mov	r1, r0
    1340:	4620      	mov	r0, r4
    1342:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    1346:	4718      	bx	r3
    1348:	200002e4 	.word	0x200002e4
    134c:	b6db6db7 	.word	0xb6db6db7
    1350:	00004c80 	.word	0x00004c80

00001354 <onoff_start>:
    1354:	2340      	movs	r3, #64	; 0x40
    1356:	b573      	push	{r0, r1, r4, r5, r6, lr}
    1358:	4c0b      	ldr	r4, [pc, #44]	; (1388 <onoff_start+0x34>)
    135a:	9300      	str	r3, [sp, #0]
    135c:	1b04      	subs	r4, r0, r4
    135e:	460b      	mov	r3, r1
    1360:	460d      	mov	r5, r1
    1362:	490a      	ldr	r1, [pc, #40]	; (138c <onoff_start+0x38>)
    1364:	10a4      	asrs	r4, r4, #2
    1366:	4361      	muls	r1, r4
    1368:	4606      	mov	r6, r0
    136a:	4a09      	ldr	r2, [pc, #36]	; (1390 <onoff_start+0x3c>)
    136c:	4809      	ldr	r0, [pc, #36]	; (1394 <onoff_start+0x40>)
    136e:	f003 f87c 	bl	446a <async_start>
    1372:	1e01      	subs	r1, r0, #0
    1374:	da05      	bge.n	1382 <onoff_start+0x2e>
    1376:	4630      	mov	r0, r6
    1378:	462b      	mov	r3, r5
    137a:	b002      	add	sp, #8
    137c:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    1380:	4718      	bx	r3
    1382:	b002      	add	sp, #8
    1384:	bd70      	pop	{r4, r5, r6, pc}
    1386:	bf00      	nop
    1388:	200002e4 	.word	0x200002e4
    138c:	b6db6db7 	.word	0xb6db6db7
    1390:	000044d5 	.word	0x000044d5
    1394:	00004c80 	.word	0x00004c80

00001398 <generic_hfclk_stop>:
    1398:	b510      	push	{r4, lr}
    139a:	f3ef 8411 	mrs	r4, BASEPRI
    139e:	2320      	movs	r3, #32
    13a0:	f383 8812 	msr	BASEPRI_MAX, r3
    13a4:	f3bf 8f6f 	isb	sy
    13a8:	4a07      	ldr	r2, [pc, #28]	; (13c8 <generic_hfclk_stop+0x30>)
    13aa:	6813      	ldr	r3, [r2, #0]
    13ac:	f023 0102 	bic.w	r1, r3, #2
    13b0:	07db      	lsls	r3, r3, #31
    13b2:	6011      	str	r1, [r2, #0]
    13b4:	d402      	bmi.n	13bc <generic_hfclk_stop+0x24>
    13b6:	2001      	movs	r0, #1
    13b8:	f003 fa2c 	bl	4814 <nrfx_clock_stop>
    13bc:	f384 8811 	msr	BASEPRI, r4
    13c0:	f3bf 8f6f 	isb	sy
    13c4:	bd10      	pop	{r4, pc}
    13c6:	bf00      	nop
    13c8:	20000384 	.word	0x20000384

000013cc <clk_init>:
    13cc:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    13d0:	2200      	movs	r2, #0
    13d2:	2101      	movs	r1, #1
    13d4:	4606      	mov	r6, r0
    13d6:	2005      	movs	r0, #5
    13d8:	f7ff fbec 	bl	bb4 <z_arm_irq_priority_set>
    13dc:	4811      	ldr	r0, [pc, #68]	; (1424 <clk_init+0x58>)
    13de:	f000 ffed 	bl	23bc <nrfx_clock_init>
    13e2:	4b11      	ldr	r3, [pc, #68]	; (1428 <clk_init+0x5c>)
    13e4:	4298      	cmp	r0, r3
    13e6:	d119      	bne.n	141c <clk_init+0x50>
    13e8:	f000 fff8 	bl	23dc <nrfx_clock_enable>
    13ec:	2400      	movs	r4, #0
    13ee:	f04f 091c 	mov.w	r9, #28
    13f2:	270c      	movs	r7, #12
    13f4:	f8df 8034 	ldr.w	r8, [pc, #52]	; 142c <clk_init+0x60>
    13f8:	6935      	ldr	r5, [r6, #16]
    13fa:	4641      	mov	r1, r8
    13fc:	fb09 5004 	mla	r0, r9, r4, r5
    1400:	f002 fef1 	bl	41e6 <onoff_manager_init>
    1404:	2800      	cmp	r0, #0
    1406:	db07      	blt.n	1418 <clk_init+0x4c>
    1408:	2301      	movs	r3, #1
    140a:	fb07 5504 	mla	r5, r7, r4, r5
    140e:	441c      	add	r4, r3
    1410:	2c04      	cmp	r4, #4
    1412:	67ab      	str	r3, [r5, #120]	; 0x78
    1414:	d1f0      	bne.n	13f8 <clk_init+0x2c>
    1416:	2000      	movs	r0, #0
    1418:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
    141c:	f06f 0004 	mvn.w	r0, #4
    1420:	e7fa      	b.n	1418 <clk_init+0x4c>
    1422:	bf00      	nop
    1424:	00001529 	.word	0x00001529
    1428:	0bad0000 	.word	0x0bad0000
    142c:	00004f4c 	.word	0x00004f4c

00001430 <api_blocking_start>:
    1430:	b51f      	push	{r0, r1, r2, r3, r4, lr}
    1432:	2200      	movs	r2, #0
    1434:	2301      	movs	r3, #1
    1436:	e9cd 2302 	strd	r2, r3, [sp, #8]
    143a:	466b      	mov	r3, sp
    143c:	4a08      	ldr	r2, [pc, #32]	; (1460 <api_blocking_start+0x30>)
    143e:	f8cd d000 	str.w	sp, [sp]
    1442:	f8cd d004 	str.w	sp, [sp, #4]
    1446:	f003 f83e 	bl	44c6 <api_start>
    144a:	2800      	cmp	r0, #0
    144c:	db05      	blt.n	145a <api_blocking_start+0x2a>
    144e:	f44f 4280 	mov.w	r2, #16384	; 0x4000
    1452:	2300      	movs	r3, #0
    1454:	4668      	mov	r0, sp
    1456:	f001 fe03 	bl	3060 <z_impl_k_sem_take>
    145a:	b005      	add	sp, #20
    145c:	f85d fb04 	ldr.w	pc, [sp], #4
    1460:	0000450b 	.word	0x0000450b

00001464 <clkstarted_handle.constprop.0>:
    1464:	220c      	movs	r2, #12
    1466:	4b10      	ldr	r3, [pc, #64]	; (14a8 <clkstarted_handle.constprop.0+0x44>)
    1468:	4601      	mov	r1, r0
    146a:	fb02 3300 	mla	r3, r2, r0, r3
    146e:	2000      	movs	r0, #0
    1470:	b430      	push	{r4, r5}
    1472:	e9d3 521c 	ldrd	r5, r2, [r3, #112]	; 0x70
    1476:	6718      	str	r0, [r3, #112]	; 0x70
    1478:	f3ef 8011 	mrs	r0, BASEPRI
    147c:	2420      	movs	r4, #32
    147e:	f384 8812 	msr	BASEPRI_MAX, r4
    1482:	f3bf 8f6f 	isb	sy
    1486:	6f9c      	ldr	r4, [r3, #120]	; 0x78
    1488:	f004 04c0 	and.w	r4, r4, #192	; 0xc0
    148c:	f044 0402 	orr.w	r4, r4, #2
    1490:	679c      	str	r4, [r3, #120]	; 0x78
    1492:	f380 8811 	msr	BASEPRI, r0
    1496:	f3bf 8f6f 	isb	sy
    149a:	b11d      	cbz	r5, 14a4 <clkstarted_handle.constprop.0+0x40>
    149c:	462b      	mov	r3, r5
    149e:	bc30      	pop	{r4, r5}
    14a0:	4802      	ldr	r0, [pc, #8]	; (14ac <clkstarted_handle.constprop.0+0x48>)
    14a2:	4718      	bx	r3
    14a4:	bc30      	pop	{r4, r5}
    14a6:	4770      	bx	lr
    14a8:	200002e4 	.word	0x200002e4
    14ac:	00004c80 	.word	0x00004c80

000014b0 <generic_hfclk_start>:
    14b0:	b410      	push	{r4}
    14b2:	f3ef 8211 	mrs	r2, BASEPRI
    14b6:	2320      	movs	r3, #32
    14b8:	f383 8812 	msr	BASEPRI_MAX, r3
    14bc:	f3bf 8f6f 	isb	sy
    14c0:	4817      	ldr	r0, [pc, #92]	; (1520 <generic_hfclk_start+0x70>)
    14c2:	6801      	ldr	r1, [r0, #0]
    14c4:	f041 0402 	orr.w	r4, r1, #2
    14c8:	6004      	str	r4, [r0, #0]
    14ca:	07c8      	lsls	r0, r1, #31
    14cc:	d407      	bmi.n	14de <generic_hfclk_start+0x2e>
    14ce:	f382 8811 	msr	BASEPRI, r2
    14d2:	f3bf 8f6f 	isb	sy
    14d6:	2001      	movs	r0, #1
    14d8:	bc10      	pop	{r4}
    14da:	f000 bf97 	b.w	240c <nrfx_clock_start>
    14de:	f04f 2150 	mov.w	r1, #1342197760	; 0x50005000
    14e2:	f8d1 040c 	ldr.w	r0, [r1, #1036]	; 0x40c
    14e6:	f8d1 140c 	ldr.w	r1, [r1, #1036]	; 0x40c
    14ea:	07c9      	lsls	r1, r1, #31
    14ec:	d5ef      	bpl.n	14ce <generic_hfclk_start+0x1e>
    14ee:	f3ef 8011 	mrs	r0, BASEPRI
    14f2:	f383 8812 	msr	BASEPRI_MAX, r3
    14f6:	f3bf 8f6f 	isb	sy
    14fa:	490a      	ldr	r1, [pc, #40]	; (1524 <generic_hfclk_start+0x74>)
    14fc:	6f8b      	ldr	r3, [r1, #120]	; 0x78
    14fe:	f003 03c0 	and.w	r3, r3, #192	; 0xc0
    1502:	f043 0302 	orr.w	r3, r3, #2
    1506:	678b      	str	r3, [r1, #120]	; 0x78
    1508:	f380 8811 	msr	BASEPRI, r0
    150c:	f3bf 8f6f 	isb	sy
    1510:	f382 8811 	msr	BASEPRI, r2
    1514:	f3bf 8f6f 	isb	sy
    1518:	2000      	movs	r0, #0
    151a:	bc10      	pop	{r4}
    151c:	f7ff bfa2 	b.w	1464 <clkstarted_handle.constprop.0>
    1520:	20000384 	.word	0x20000384
    1524:	200002e4 	.word	0x200002e4

00001528 <clock_event_handler>:
    1528:	2806      	cmp	r0, #6
    152a:	d812      	bhi.n	1552 <clock_event_handler+0x2a>
    152c:	e8df f000 	tbb	[pc, r0]
    1530:	11110f04 	.word	0x11110f04
    1534:	0d11      	.short	0x0d11
    1536:	0b          	.byte	0x0b
    1537:	00          	.byte	0x00
    1538:	4b06      	ldr	r3, [pc, #24]	; (1554 <clock_event_handler+0x2c>)
    153a:	6f98      	ldr	r0, [r3, #120]	; 0x78
    153c:	f010 0007 	ands.w	r0, r0, #7
    1540:	d107      	bne.n	1552 <clock_event_handler+0x2a>
    1542:	f7ff bf8f 	b.w	1464 <clkstarted_handle.constprop.0>
    1546:	2002      	movs	r0, #2
    1548:	e7fb      	b.n	1542 <clock_event_handler+0x1a>
    154a:	2003      	movs	r0, #3
    154c:	e7f9      	b.n	1542 <clock_event_handler+0x1a>
    154e:	2001      	movs	r0, #1
    1550:	e7f7      	b.n	1542 <clock_event_handler+0x1a>
    1552:	4770      	bx	lr
    1554:	200002e4 	.word	0x200002e4

00001558 <z_nrf_clock_control_lf_on>:
    1558:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    155c:	2201      	movs	r2, #1
    155e:	4607      	mov	r7, r0
    1560:	4936      	ldr	r1, [pc, #216]	; (163c <z_nrf_clock_control_lf_on+0xe4>)
    1562:	e8d1 3fef 	ldaex	r3, [r1]
    1566:	e8c1 2fe0 	stlex	r0, r2, [r1]
    156a:	2800      	cmp	r0, #0
    156c:	d1f9      	bne.n	1562 <z_nrf_clock_control_lf_on+0xa>
    156e:	b933      	cbnz	r3, 157e <z_nrf_clock_control_lf_on+0x26>
    1570:	4933      	ldr	r1, [pc, #204]	; (1640 <z_nrf_clock_control_lf_on+0xe8>)
    1572:	4834      	ldr	r0, [pc, #208]	; (1644 <z_nrf_clock_control_lf_on+0xec>)
    1574:	604b      	str	r3, [r1, #4]
    1576:	60cb      	str	r3, [r1, #12]
    1578:	608a      	str	r2, [r1, #8]
    157a:	f002 fe47 	bl	420c <onoff_request>
    157e:	1e7b      	subs	r3, r7, #1
    1580:	2b01      	cmp	r3, #1
    1582:	d82b      	bhi.n	15dc <z_nrf_clock_control_lf_on+0x84>
    1584:	2f01      	cmp	r7, #1
    1586:	d107      	bne.n	1598 <z_nrf_clock_control_lf_on+0x40>
    1588:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    158c:	f8d3 341c 	ldr.w	r3, [r3, #1052]	; 0x41c
    1590:	f003 0303 	and.w	r3, r3, #3
    1594:	2b02      	cmp	r3, #2
    1596:	d021      	beq.n	15dc <z_nrf_clock_control_lf_on+0x84>
    1598:	f003 fa01 	bl	499e <k_is_in_isr>
    159c:	4605      	mov	r5, r0
    159e:	b9f8      	cbnz	r0, 15e0 <z_nrf_clock_control_lf_on+0x88>
    15a0:	4b29      	ldr	r3, [pc, #164]	; (1648 <z_nrf_clock_control_lf_on+0xf0>)
    15a2:	781b      	ldrb	r3, [r3, #0]
    15a4:	b1e3      	cbz	r3, 15e0 <z_nrf_clock_control_lf_on+0x88>
    15a6:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    15aa:	2202      	movs	r2, #2
    15ac:	4606      	mov	r6, r0
    15ae:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    15b2:	f04f 2450 	mov.w	r4, #1342197760	; 0x50005000
    15b6:	f8df 8094 	ldr.w	r8, [pc, #148]	; 164c <z_nrf_clock_control_lf_on+0xf4>
    15ba:	f8d4 2418 	ldr.w	r2, [r4, #1048]	; 0x418
    15be:	f8d4 3418 	ldr.w	r3, [r4, #1048]	; 0x418
    15c2:	03d2      	lsls	r2, r2, #15
    15c4:	d515      	bpl.n	15f2 <z_nrf_clock_control_lf_on+0x9a>
    15c6:	f003 0303 	and.w	r3, r3, #3
    15ca:	2b02      	cmp	r3, #2
    15cc:	d001      	beq.n	15d2 <z_nrf_clock_control_lf_on+0x7a>
    15ce:	2f01      	cmp	r7, #1
    15d0:	d10f      	bne.n	15f2 <z_nrf_clock_control_lf_on+0x9a>
    15d2:	b36d      	cbz	r5, 1630 <z_nrf_clock_control_lf_on+0xd8>
    15d4:	f386 8811 	msr	BASEPRI, r6
    15d8:	f3bf 8f6f 	isb	sy
    15dc:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    15e0:	f3ef 8611 	mrs	r6, BASEPRI
    15e4:	2320      	movs	r3, #32
    15e6:	f383 8812 	msr	BASEPRI_MAX, r3
    15ea:	f3bf 8f6f 	isb	sy
    15ee:	2501      	movs	r5, #1
    15f0:	e7df      	b.n	15b2 <z_nrf_clock_control_lf_on+0x5a>
    15f2:	b1c5      	cbz	r5, 1626 <z_nrf_clock_control_lf_on+0xce>
    15f4:	4630      	mov	r0, r6
    15f6:	f002 feb8 	bl	436a <arch_cpu_atomic_idle>
    15fa:	f8d4 3518 	ldr.w	r3, [r4, #1304]	; 0x518
    15fe:	b2db      	uxtb	r3, r3
    1600:	2b01      	cmp	r3, #1
    1602:	d1da      	bne.n	15ba <z_nrf_clock_control_lf_on+0x62>
    1604:	f8d4 2104 	ldr.w	r2, [r4, #260]	; 0x104
    1608:	2a00      	cmp	r2, #0
    160a:	d0d6      	beq.n	15ba <z_nrf_clock_control_lf_on+0x62>
    160c:	2200      	movs	r2, #0
    160e:	f8c4 2104 	str.w	r2, [r4, #260]	; 0x104
    1612:	f8d4 2104 	ldr.w	r2, [r4, #260]	; 0x104
    1616:	2202      	movs	r2, #2
    1618:	f8c4 2518 	str.w	r2, [r4, #1304]	; 0x518
    161c:	2220      	movs	r2, #32
    161e:	f8c8 2180 	str.w	r2, [r8, #384]	; 0x180
    1622:	60a3      	str	r3, [r4, #8]
    1624:	e7c9      	b.n	15ba <z_nrf_clock_control_lf_on+0x62>
    1626:	2100      	movs	r1, #0
    1628:	2021      	movs	r0, #33	; 0x21
    162a:	f002 f807 	bl	363c <z_impl_k_sleep>
    162e:	e7e4      	b.n	15fa <z_nrf_clock_control_lf_on+0xa2>
    1630:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    1634:	2202      	movs	r2, #2
    1636:	f8c3 2304 	str.w	r2, [r3, #772]	; 0x304
    163a:	e7cf      	b.n	15dc <z_nrf_clock_control_lf_on+0x84>
    163c:	200002e0 	.word	0x200002e0
    1640:	200002d0 	.word	0x200002d0
    1644:	20000300 	.word	0x20000300
    1648:	200003f5 	.word	0x200003f5
    164c:	e000e100 	.word	0xe000e100

00001650 <uart_console_init>:
    1650:	b508      	push	{r3, lr}
    1652:	4807      	ldr	r0, [pc, #28]	; (1670 <uart_console_init+0x20>)
    1654:	f003 f965 	bl	4922 <z_impl_device_is_ready>
    1658:	b138      	cbz	r0, 166a <uart_console_init+0x1a>
    165a:	4806      	ldr	r0, [pc, #24]	; (1674 <uart_console_init+0x24>)
    165c:	f7ff fd46 	bl	10ec <__stdout_hook_install>
    1660:	4804      	ldr	r0, [pc, #16]	; (1674 <uart_console_init+0x24>)
    1662:	f7fe ff25 	bl	4b0 <__printk_hook_install>
    1666:	2000      	movs	r0, #0
    1668:	bd08      	pop	{r3, pc}
    166a:	f06f 0012 	mvn.w	r0, #18
    166e:	e7fb      	b.n	1668 <uart_console_init+0x18>
    1670:	00004cbc 	.word	0x00004cbc
    1674:	00001679 	.word	0x00001679

00001678 <console_out>:
    1678:	280a      	cmp	r0, #10
    167a:	b538      	push	{r3, r4, r5, lr}
    167c:	4604      	mov	r4, r0
    167e:	4d07      	ldr	r5, [pc, #28]	; (169c <console_out+0x24>)
    1680:	d104      	bne.n	168c <console_out+0x14>
    1682:	68ab      	ldr	r3, [r5, #8]
    1684:	210d      	movs	r1, #13
    1686:	4628      	mov	r0, r5
    1688:	685b      	ldr	r3, [r3, #4]
    168a:	4798      	blx	r3
    168c:	68ab      	ldr	r3, [r5, #8]
    168e:	4803      	ldr	r0, [pc, #12]	; (169c <console_out+0x24>)
    1690:	685b      	ldr	r3, [r3, #4]
    1692:	b2e1      	uxtb	r1, r4
    1694:	4798      	blx	r3
    1696:	4620      	mov	r0, r4
    1698:	bd38      	pop	{r3, r4, r5, pc}
    169a:	bf00      	nop
    169c:	00004cbc 	.word	0x00004cbc

000016a0 <gpio_nrfx_pin_interrupt_configure>:
    16a0:	b5f0      	push	{r4, r5, r6, r7, lr}
    16a2:	6840      	ldr	r0, [r0, #4]
    16a4:	f001 041f 	and.w	r4, r1, #31
    16a8:	7b05      	ldrb	r5, [r0, #12]
    16aa:	b087      	sub	sp, #28
    16ac:	ea44 1445 	orr.w	r4, r4, r5, lsl #5
    16b0:	6905      	ldr	r5, [r0, #16]
    16b2:	2d00      	cmp	r5, #0
    16b4:	d063      	beq.n	177e <gpio_nrfx_pin_interrupt_configure+0xde>
    16b6:	f5b2 1f00 	cmp.w	r2, #2097152	; 0x200000
    16ba:	f100 0510 	add.w	r5, r0, #16
    16be:	d106      	bne.n	16ce <gpio_nrfx_pin_interrupt_configure+0x2e>
    16c0:	4621      	mov	r1, r4
    16c2:	4628      	mov	r0, r5
    16c4:	f003 f926 	bl	4914 <nrfx_gpiote_trigger_disable>
    16c8:	2000      	movs	r0, #0
    16ca:	b007      	add	sp, #28
    16cc:	bdf0      	pop	{r4, r5, r6, r7, pc}
    16ce:	2700      	movs	r7, #0
    16d0:	f5b2 0f80 	cmp.w	r2, #4194304	; 0x400000
    16d4:	ae01      	add	r6, sp, #4
    16d6:	9701      	str	r7, [sp, #4]
    16d8:	6077      	str	r7, [r6, #4]
    16da:	d139      	bne.n	1750 <gpio_nrfx_pin_interrupt_configure+0xb0>
    16dc:	f1b3 7f00 	cmp.w	r3, #33554432	; 0x2000000
    16e0:	bf14      	ite	ne
    16e2:	2305      	movne	r3, #5
    16e4:	2304      	moveq	r3, #4
    16e6:	f88d 3004 	strb.w	r3, [sp, #4]
    16ea:	2300      	movs	r3, #0
    16ec:	e9cd 6304 	strd	r6, r3, [sp, #16]
    16f0:	9303      	str	r3, [sp, #12]
    16f2:	6883      	ldr	r3, [r0, #8]
    16f4:	fa23 f101 	lsr.w	r1, r3, r1
    16f8:	f011 0101 	ands.w	r1, r1, #1
    16fc:	d11a      	bne.n	1734 <gpio_nrfx_pin_interrupt_configure+0x94>
    16fe:	f1b2 7fa0 	cmp.w	r2, #20971520	; 0x1400000
    1702:	d117      	bne.n	1734 <gpio_nrfx_pin_interrupt_configure+0x94>
    1704:	f004 031f 	and.w	r3, r4, #31
    1708:	0962      	lsrs	r2, r4, #5
    170a:	f103 0380 	add.w	r3, r3, #128	; 0x80
    170e:	d02a      	beq.n	1766 <gpio_nrfx_pin_interrupt_configure+0xc6>
    1710:	2a01      	cmp	r2, #1
    1712:	d13a      	bne.n	178a <gpio_nrfx_pin_interrupt_configure+0xea>
    1714:	4a1e      	ldr	r2, [pc, #120]	; (1790 <gpio_nrfx_pin_interrupt_configure+0xf0>)
    1716:	f852 3023 	ldr.w	r3, [r2, r3, lsl #2]
    171a:	07db      	lsls	r3, r3, #31
    171c:	d40a      	bmi.n	1734 <gpio_nrfx_pin_interrupt_configure+0x94>
    171e:	f10d 0603 	add.w	r6, sp, #3
    1722:	4632      	mov	r2, r6
    1724:	4621      	mov	r1, r4
    1726:	4628      	mov	r0, r5
    1728:	f001 f994 	bl	2a54 <nrfx_gpiote_channel_get>
    172c:	4b19      	ldr	r3, [pc, #100]	; (1794 <gpio_nrfx_pin_interrupt_configure+0xf4>)
    172e:	4298      	cmp	r0, r3
    1730:	d01b      	beq.n	176a <gpio_nrfx_pin_interrupt_configure+0xca>
    1732:	9602      	str	r6, [sp, #8]
    1734:	4621      	mov	r1, r4
    1736:	4628      	mov	r0, r5
    1738:	aa03      	add	r2, sp, #12
    173a:	f001 f847 	bl	27cc <nrfx_gpiote_input_configure>
    173e:	4b16      	ldr	r3, [pc, #88]	; (1798 <gpio_nrfx_pin_interrupt_configure+0xf8>)
    1740:	4298      	cmp	r0, r3
    1742:	d11f      	bne.n	1784 <gpio_nrfx_pin_interrupt_configure+0xe4>
    1744:	2201      	movs	r2, #1
    1746:	4621      	mov	r1, r4
    1748:	4628      	mov	r0, r5
    174a:	f001 f9e5 	bl	2b18 <nrfx_gpiote_trigger_enable>
    174e:	e7bb      	b.n	16c8 <gpio_nrfx_pin_interrupt_configure+0x28>
    1750:	f1b3 6fc0 	cmp.w	r3, #100663296	; 0x6000000
    1754:	d005      	beq.n	1762 <gpio_nrfx_pin_interrupt_configure+0xc2>
    1756:	f1b3 7f00 	cmp.w	r3, #33554432	; 0x2000000
    175a:	bf14      	ite	ne
    175c:	2301      	movne	r3, #1
    175e:	2302      	moveq	r3, #2
    1760:	e7c1      	b.n	16e6 <gpio_nrfx_pin_interrupt_configure+0x46>
    1762:	2303      	movs	r3, #3
    1764:	e7bf      	b.n	16e6 <gpio_nrfx_pin_interrupt_configure+0x46>
    1766:	4a0d      	ldr	r2, [pc, #52]	; (179c <gpio_nrfx_pin_interrupt_configure+0xfc>)
    1768:	e7d5      	b.n	1716 <gpio_nrfx_pin_interrupt_configure+0x76>
    176a:	4631      	mov	r1, r6
    176c:	4628      	mov	r0, r5
    176e:	f001 f9cd 	bl	2b0c <nrfx_gpiote_channel_alloc>
    1772:	4b09      	ldr	r3, [pc, #36]	; (1798 <gpio_nrfx_pin_interrupt_configure+0xf8>)
    1774:	4298      	cmp	r0, r3
    1776:	d0dc      	beq.n	1732 <gpio_nrfx_pin_interrupt_configure+0x92>
    1778:	f06f 000b 	mvn.w	r0, #11
    177c:	e7a5      	b.n	16ca <gpio_nrfx_pin_interrupt_configure+0x2a>
    177e:	f06f 0085 	mvn.w	r0, #133	; 0x85
    1782:	e7a2      	b.n	16ca <gpio_nrfx_pin_interrupt_configure+0x2a>
    1784:	f06f 0015 	mvn.w	r0, #21
    1788:	e79f      	b.n	16ca <gpio_nrfx_pin_interrupt_configure+0x2a>
    178a:	f851 3023 	ldr.w	r3, [r1, r3, lsl #2]
    178e:	deff      	udf	#255	; 0xff
    1790:	50842800 	.word	0x50842800
    1794:	0bad0004 	.word	0x0bad0004
    1798:	0bad0000 	.word	0x0bad0000
    179c:	50842500 	.word	0x50842500

000017a0 <gpio_nrfx_init>:
    17a0:	b538      	push	{r3, r4, r5, lr}
    17a2:	6845      	ldr	r5, [r0, #4]
    17a4:	692b      	ldr	r3, [r5, #16]
    17a6:	b1b3      	cbz	r3, 17d6 <gpio_nrfx_init+0x36>
    17a8:	3510      	adds	r5, #16
    17aa:	4628      	mov	r0, r5
    17ac:	f001 f99e 	bl	2aec <nrfx_gpiote_init_check>
    17b0:	4604      	mov	r4, r0
    17b2:	b980      	cbnz	r0, 17d6 <gpio_nrfx_init+0x36>
    17b4:	4601      	mov	r1, r0
    17b6:	4628      	mov	r0, r5
    17b8:	f001 f966 	bl	2a88 <nrfx_gpiote_init>
    17bc:	4b08      	ldr	r3, [pc, #32]	; (17e0 <gpio_nrfx_init+0x40>)
    17be:	4298      	cmp	r0, r3
    17c0:	d10b      	bne.n	17da <gpio_nrfx_init+0x3a>
    17c2:	4622      	mov	r2, r4
    17c4:	4628      	mov	r0, r5
    17c6:	4907      	ldr	r1, [pc, #28]	; (17e4 <gpio_nrfx_init+0x44>)
    17c8:	f001 f93e 	bl	2a48 <nrfx_gpiote_global_callback_set>
    17cc:	4622      	mov	r2, r4
    17ce:	2105      	movs	r1, #5
    17d0:	200d      	movs	r0, #13
    17d2:	f7ff f9ef 	bl	bb4 <z_arm_irq_priority_set>
    17d6:	2000      	movs	r0, #0
    17d8:	bd38      	pop	{r3, r4, r5, pc}
    17da:	f06f 0004 	mvn.w	r0, #4
    17de:	e7fb      	b.n	17d8 <gpio_nrfx_init+0x38>
    17e0:	0bad0000 	.word	0x0bad0000
    17e4:	000017e9 	.word	0x000017e9

000017e8 <nrfx_gpio_handler>:
    17e8:	0942      	lsrs	r2, r0, #5
    17ea:	4603      	mov	r3, r0
    17ec:	b570      	push	{r4, r5, r6, lr}
    17ee:	d002      	beq.n	17f6 <nrfx_gpio_handler+0xe>
    17f0:	2a01      	cmp	r2, #1
    17f2:	d017      	beq.n	1824 <nrfx_gpio_handler+0x3c>
    17f4:	bd70      	pop	{r4, r5, r6, pc}
    17f6:	4e0d      	ldr	r6, [pc, #52]	; (182c <nrfx_gpio_handler+0x44>)
    17f8:	6932      	ldr	r2, [r6, #16]
    17fa:	6851      	ldr	r1, [r2, #4]
    17fc:	2900      	cmp	r1, #0
    17fe:	d0f9      	beq.n	17f4 <nrfx_gpio_handler+0xc>
    1800:	2501      	movs	r5, #1
    1802:	f003 031f 	and.w	r3, r3, #31
    1806:	680c      	ldr	r4, [r1, #0]
    1808:	409d      	lsls	r5, r3
    180a:	2900      	cmp	r1, #0
    180c:	d0f2      	beq.n	17f4 <nrfx_gpio_handler+0xc>
    180e:	688a      	ldr	r2, [r1, #8]
    1810:	402a      	ands	r2, r5
    1812:	d002      	beq.n	181a <nrfx_gpio_handler+0x32>
    1814:	4630      	mov	r0, r6
    1816:	684b      	ldr	r3, [r1, #4]
    1818:	4798      	blx	r3
    181a:	b12c      	cbz	r4, 1828 <nrfx_gpio_handler+0x40>
    181c:	6823      	ldr	r3, [r4, #0]
    181e:	4621      	mov	r1, r4
    1820:	461c      	mov	r4, r3
    1822:	e7f2      	b.n	180a <nrfx_gpio_handler+0x22>
    1824:	4e02      	ldr	r6, [pc, #8]	; (1830 <nrfx_gpio_handler+0x48>)
    1826:	e7e7      	b.n	17f8 <nrfx_gpio_handler+0x10>
    1828:	4623      	mov	r3, r4
    182a:	e7f8      	b.n	181e <nrfx_gpio_handler+0x36>
    182c:	00004ca8 	.word	0x00004ca8
    1830:	00004c94 	.word	0x00004c94

00001834 <gpio_nrfx_pin_configure>:
    1834:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    1838:	f240 3506 	movw	r5, #774	; 0x306
    183c:	6846      	ldr	r6, [r0, #4]
    183e:	06d0      	lsls	r0, r2, #27
    1840:	bf48      	it	mi
    1842:	2003      	movmi	r0, #3
    1844:	7b33      	ldrb	r3, [r6, #12]
    1846:	ea02 0505 	and.w	r5, r2, r5
    184a:	bf58      	it	pl
    184c:	f3c2 1040 	ubfxpl	r0, r2, #5, #1
    1850:	b087      	sub	sp, #28
    1852:	f001 071f 	and.w	r7, r1, #31
    1856:	f5b5 7f83 	cmp.w	r5, #262	; 0x106
    185a:	4614      	mov	r4, r2
    185c:	ea47 1743 	orr.w	r7, r7, r3, lsl #5
    1860:	f88d 0003 	strb.w	r0, [sp, #3]
    1864:	d043      	beq.n	18ee <gpio_nrfx_pin_configure+0xba>
    1866:	d80f      	bhi.n	1888 <gpio_nrfx_pin_configure+0x54>
    1868:	2d06      	cmp	r5, #6
    186a:	d018      	beq.n	189e <gpio_nrfx_pin_configure+0x6a>
    186c:	d807      	bhi.n	187e <gpio_nrfx_pin_configure+0x4a>
    186e:	b1b5      	cbz	r5, 189e <gpio_nrfx_pin_configure+0x6a>
    1870:	2d02      	cmp	r5, #2
    1872:	d03e      	beq.n	18f2 <gpio_nrfx_pin_configure+0xbe>
    1874:	f06f 0015 	mvn.w	r0, #21
    1878:	b007      	add	sp, #28
    187a:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    187e:	f5b5 7f80 	cmp.w	r5, #256	; 0x100
    1882:	d1f7      	bne.n	1874 <gpio_nrfx_pin_configure+0x40>
    1884:	2501      	movs	r5, #1
    1886:	e00a      	b.n	189e <gpio_nrfx_pin_configure+0x6a>
    1888:	f240 2202 	movw	r2, #514	; 0x202
    188c:	4295      	cmp	r5, r2
    188e:	d032      	beq.n	18f6 <gpio_nrfx_pin_configure+0xc2>
    1890:	f5b5 7f40 	cmp.w	r5, #768	; 0x300
    1894:	d031      	beq.n	18fa <gpio_nrfx_pin_configure+0xc6>
    1896:	f5b5 7f00 	cmp.w	r5, #512	; 0x200
    189a:	d1eb      	bne.n	1874 <gpio_nrfx_pin_configure+0x40>
    189c:	2502      	movs	r5, #2
    189e:	0322      	lsls	r2, r4, #12
    18a0:	d52d      	bpl.n	18fe <gpio_nrfx_pin_configure+0xca>
    18a2:	2301      	movs	r3, #1
    18a4:	6872      	ldr	r2, [r6, #4]
    18a6:	408b      	lsls	r3, r1
    18a8:	6093      	str	r3, [r2, #8]
    18aa:	6932      	ldr	r2, [r6, #16]
    18ac:	bb82      	cbnz	r2, 1910 <gpio_nrfx_pin_configure+0xdc>
    18ae:	f007 031f 	and.w	r3, r7, #31
    18b2:	097f      	lsrs	r7, r7, #5
    18b4:	d02a      	beq.n	190c <gpio_nrfx_pin_configure+0xd8>
    18b6:	2f01      	cmp	r7, #1
    18b8:	d177      	bne.n	19aa <gpio_nrfx_pin_configure+0x176>
    18ba:	4a3e      	ldr	r2, [pc, #248]	; (19b4 <gpio_nrfx_pin_configure+0x180>)
    18bc:	eb02 0283 	add.w	r2, r2, r3, lsl #2
    18c0:	f484 3380 	eor.w	r3, r4, #65536	; 0x10000
    18c4:	f8d2 1200 	ldr.w	r1, [r2, #512]	; 0x200
    18c8:	f3c3 4300 	ubfx	r3, r3, #16, #1
    18cc:	f3c4 4440 	ubfx	r4, r4, #17, #1
    18d0:	ea44 0443 	orr.w	r4, r4, r3, lsl #1
    18d4:	f421 6170 	bic.w	r1, r1, #3840	; 0xf00
    18d8:	ea44 0480 	orr.w	r4, r4, r0, lsl #2
    18dc:	f021 010f 	bic.w	r1, r1, #15
    18e0:	ea44 2305 	orr.w	r3, r4, r5, lsl #8
    18e4:	430b      	orrs	r3, r1
    18e6:	f8c2 3200 	str.w	r3, [r2, #512]	; 0x200
    18ea:	2000      	movs	r0, #0
    18ec:	e7c4      	b.n	1878 <gpio_nrfx_pin_configure+0x44>
    18ee:	2507      	movs	r5, #7
    18f0:	e7d5      	b.n	189e <gpio_nrfx_pin_configure+0x6a>
    18f2:	2504      	movs	r5, #4
    18f4:	e7d3      	b.n	189e <gpio_nrfx_pin_configure+0x6a>
    18f6:	2505      	movs	r5, #5
    18f8:	e7d1      	b.n	189e <gpio_nrfx_pin_configure+0x6a>
    18fa:	2503      	movs	r5, #3
    18fc:	e7cf      	b.n	189e <gpio_nrfx_pin_configure+0x6a>
    18fe:	0363      	lsls	r3, r4, #13
    1900:	bf41      	itttt	mi
    1902:	2301      	movmi	r3, #1
    1904:	6872      	ldrmi	r2, [r6, #4]
    1906:	408b      	lslmi	r3, r1
    1908:	60d3      	strmi	r3, [r2, #12]
    190a:	e7ce      	b.n	18aa <gpio_nrfx_pin_configure+0x76>
    190c:	4a2a      	ldr	r2, [pc, #168]	; (19b8 <gpio_nrfx_pin_configure+0x184>)
    190e:	e7d5      	b.n	18bc <gpio_nrfx_pin_configure+0x88>
    1910:	3610      	adds	r6, #16
    1912:	4639      	mov	r1, r7
    1914:	4630      	mov	r0, r6
    1916:	f10d 0202 	add.w	r2, sp, #2
    191a:	f001 f89b 	bl	2a54 <nrfx_gpiote_channel_get>
    191e:	f414 3f40 	tst.w	r4, #196608	; 0x30000
    1922:	4680      	mov	r8, r0
    1924:	d10c      	bne.n	1940 <gpio_nrfx_pin_configure+0x10c>
    1926:	4639      	mov	r1, r7
    1928:	4630      	mov	r0, r6
    192a:	f002 fff1 	bl	4910 <nrfx_gpiote_pin_uninit>
    192e:	4b23      	ldr	r3, [pc, #140]	; (19bc <gpio_nrfx_pin_configure+0x188>)
    1930:	4598      	cmp	r8, r3
    1932:	d1da      	bne.n	18ea <gpio_nrfx_pin_configure+0xb6>
    1934:	4630      	mov	r0, r6
    1936:	f89d 1002 	ldrb.w	r1, [sp, #2]
    193a:	f001 f8e1 	bl	2b00 <nrfx_gpiote_channel_free>
    193e:	e7d4      	b.n	18ea <gpio_nrfx_pin_configure+0xb6>
    1940:	f04f 0900 	mov.w	r9, #0
    1944:	ab01      	add	r3, sp, #4
    1946:	4639      	mov	r1, r7
    1948:	4630      	mov	r0, r6
    194a:	aa03      	add	r2, sp, #12
    194c:	e9cd 3904 	strd	r3, r9, [sp, #16]
    1950:	e9cd 9901 	strd	r9, r9, [sp, #4]
    1954:	f8cd 900c 	str.w	r9, [sp, #12]
    1958:	f000 ff38 	bl	27cc <nrfx_gpiote_input_configure>
    195c:	4b17      	ldr	r3, [pc, #92]	; (19bc <gpio_nrfx_pin_configure+0x188>)
    195e:	4298      	cmp	r0, r3
    1960:	d188      	bne.n	1874 <gpio_nrfx_pin_configure+0x40>
    1962:	f414 3300 	ands.w	r3, r4, #131072	; 0x20000
    1966:	d015      	beq.n	1994 <gpio_nrfx_pin_configure+0x160>
    1968:	f89d 3003 	ldrb.w	r3, [sp, #3]
    196c:	f484 3480 	eor.w	r4, r4, #65536	; 0x10000
    1970:	f3c4 4400 	ubfx	r4, r4, #16, #1
    1974:	f88d 300e 	strb.w	r3, [sp, #14]
    1978:	4639      	mov	r1, r7
    197a:	464b      	mov	r3, r9
    197c:	4630      	mov	r0, r6
    197e:	aa03      	add	r2, sp, #12
    1980:	f88d 500c 	strb.w	r5, [sp, #12]
    1984:	f88d 400d 	strb.w	r4, [sp, #13]
    1988:	f000 ffdc 	bl	2944 <nrfx_gpiote_output_configure>
    198c:	4b0b      	ldr	r3, [pc, #44]	; (19bc <gpio_nrfx_pin_configure+0x188>)
    198e:	4298      	cmp	r0, r3
    1990:	d0cd      	beq.n	192e <gpio_nrfx_pin_configure+0xfa>
    1992:	e76f      	b.n	1874 <gpio_nrfx_pin_configure+0x40>
    1994:	e9cd 3304 	strd	r3, r3, [sp, #16]
    1998:	4639      	mov	r1, r7
    199a:	f10d 0303 	add.w	r3, sp, #3
    199e:	4630      	mov	r0, r6
    19a0:	aa03      	add	r2, sp, #12
    19a2:	9303      	str	r3, [sp, #12]
    19a4:	f000 ff12 	bl	27cc <nrfx_gpiote_input_configure>
    19a8:	e7f0      	b.n	198c <gpio_nrfx_pin_configure+0x158>
    19aa:	3380      	adds	r3, #128	; 0x80
    19ac:	f852 3023 	ldr.w	r3, [r2, r3, lsl #2]
    19b0:	deff      	udf	#255	; 0xff
    19b2:	bf00      	nop
    19b4:	50842800 	.word	0x50842800
    19b8:	50842500 	.word	0x50842500
    19bc:	0bad0000 	.word	0x0bad0000

000019c0 <nrf_gpio_pin_port_decode>:
    19c0:	6803      	ldr	r3, [r0, #0]
    19c2:	f003 021f 	and.w	r2, r3, #31
    19c6:	095b      	lsrs	r3, r3, #5
    19c8:	6002      	str	r2, [r0, #0]
    19ca:	d004      	beq.n	19d6 <nrf_gpio_pin_port_decode+0x16>
    19cc:	2b01      	cmp	r3, #1
    19ce:	4803      	ldr	r0, [pc, #12]	; (19dc <nrf_gpio_pin_port_decode+0x1c>)
    19d0:	bf18      	it	ne
    19d2:	2000      	movne	r0, #0
    19d4:	4770      	bx	lr
    19d6:	4802      	ldr	r0, [pc, #8]	; (19e0 <nrf_gpio_pin_port_decode+0x20>)
    19d8:	4770      	bx	lr
    19da:	bf00      	nop
    19dc:	50842800 	.word	0x50842800
    19e0:	50842500 	.word	0x50842500

000019e4 <pinctrl_configure_pins>:
    19e4:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    19e8:	4615      	mov	r5, r2
    19ea:	4683      	mov	fp, r0
    19ec:	f240 18ff 	movw	r8, #511	; 0x1ff
    19f0:	f8df 9188 	ldr.w	r9, [pc, #392]	; 1b7c <pinctrl_configure_pins+0x198>
    19f4:	f8df a188 	ldr.w	sl, [pc, #392]	; 1b80 <pinctrl_configure_pins+0x19c>
    19f8:	b085      	sub	sp, #20
    19fa:	eb00 0181 	add.w	r1, r0, r1, lsl #2
    19fe:	4559      	cmp	r1, fp
    1a00:	d103      	bne.n	1a0a <pinctrl_configure_pins+0x26>
    1a02:	2000      	movs	r0, #0
    1a04:	b005      	add	sp, #20
    1a06:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    1a0a:	f8db 3000 	ldr.w	r3, [fp]
    1a0e:	f3c3 22c3 	ubfx	r2, r3, #11, #4
    1a12:	2a08      	cmp	r2, #8
    1a14:	f3c3 0408 	ubfx	r4, r3, #0, #9
    1a18:	f200 80aa 	bhi.w	1b70 <pinctrl_configure_pins+0x18c>
    1a1c:	0c9b      	lsrs	r3, r3, #18
    1a1e:	4544      	cmp	r4, r8
    1a20:	bf08      	it	eq
    1a22:	f04f 34ff 	moveq.w	r4, #4294967295	; 0xffffffff
    1a26:	f819 7002 	ldrb.w	r7, [r9, r2]
    1a2a:	2b22      	cmp	r3, #34	; 0x22
    1a2c:	f200 80a3 	bhi.w	1b76 <pinctrl_configure_pins+0x192>
    1a30:	e8df f003 	tbb	[pc, r3]
    1a34:	221f1912 	.word	0x221f1912
    1a38:	a1222b25 	.word	0xa1222b25
    1a3c:	3aa1a1a1 	.word	0x3aa1a1a1
    1a40:	a1a1a167 	.word	0xa1a1a167
    1a44:	a1a1a1a1 	.word	0xa1a1a1a1
    1a48:	7f6aa1a1 	.word	0x7f6aa1a1
    1a4c:	a1a18582 	.word	0xa1a18582
    1a50:	928f88a1 	.word	0x928f88a1
    1a54:	9895      	.short	0x9895
    1a56:	9b          	.byte	0x9b
    1a57:	00          	.byte	0x00
    1a58:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    1a5c:	1c60      	adds	r0, r4, #1
    1a5e:	d15d      	bne.n	1b1c <pinctrl_configure_pins+0x138>
    1a60:	f10b 0b04 	add.w	fp, fp, #4
    1a64:	e7cb      	b.n	19fe <pinctrl_configure_pins+0x1a>
    1a66:	f8c5 4514 	str.w	r4, [r5, #1300]	; 0x514
    1a6a:	1c62      	adds	r2, r4, #1
    1a6c:	d0f8      	beq.n	1a60 <pinctrl_configure_pins+0x7c>
    1a6e:	2600      	movs	r6, #0
    1a70:	e05d      	b.n	1b2e <pinctrl_configure_pins+0x14a>
    1a72:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    1a76:	e7f1      	b.n	1a5c <pinctrl_configure_pins+0x78>
    1a78:	f8c5 4510 	str.w	r4, [r5, #1296]	; 0x510
    1a7c:	e7f5      	b.n	1a6a <pinctrl_configure_pins+0x86>
    1a7e:	1c63      	adds	r3, r4, #1
    1a80:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    1a84:	d0ec      	beq.n	1a60 <pinctrl_configure_pins+0x7c>
    1a86:	2600      	movs	r6, #0
    1a88:	e004      	b.n	1a94 <pinctrl_configure_pins+0xb0>
    1a8a:	1c66      	adds	r6, r4, #1
    1a8c:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    1a90:	d0e6      	beq.n	1a60 <pinctrl_configure_pins+0x7c>
    1a92:	2601      	movs	r6, #1
    1a94:	a803      	add	r0, sp, #12
    1a96:	9403      	str	r4, [sp, #12]
    1a98:	f7ff ff92 	bl	19c0 <nrf_gpio_pin_port_decode>
    1a9c:	2201      	movs	r2, #1
    1a9e:	9b03      	ldr	r3, [sp, #12]
    1aa0:	fa02 f303 	lsl.w	r3, r2, r3
    1aa4:	60c3      	str	r3, [r0, #12]
    1aa6:	e008      	b.n	1aba <pinctrl_configure_pins+0xd6>
    1aa8:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    1aac:	2f00      	cmp	r7, #0
    1aae:	d1dc      	bne.n	1a6a <pinctrl_configure_pins+0x86>
    1ab0:	1c63      	adds	r3, r4, #1
    1ab2:	d0d5      	beq.n	1a60 <pinctrl_configure_pins+0x7c>
    1ab4:	2600      	movs	r6, #0
    1ab6:	2706      	movs	r7, #6
    1ab8:	4632      	mov	r2, r6
    1aba:	f8db 3000 	ldr.w	r3, [fp]
    1abe:	9403      	str	r4, [sp, #12]
    1ac0:	f403 4000 	and.w	r0, r3, #32768	; 0x8000
    1ac4:	2800      	cmp	r0, #0
    1ac6:	bf18      	it	ne
    1ac8:	2200      	movne	r2, #0
    1aca:	a803      	add	r0, sp, #12
    1acc:	bf18      	it	ne
    1ace:	2601      	movne	r6, #1
    1ad0:	9301      	str	r3, [sp, #4]
    1ad2:	9200      	str	r2, [sp, #0]
    1ad4:	f7ff ff74 	bl	19c0 <nrf_gpio_pin_port_decode>
    1ad8:	9c03      	ldr	r4, [sp, #12]
    1ada:	9b01      	ldr	r3, [sp, #4]
    1adc:	eb00 0084 	add.w	r0, r0, r4, lsl #2
    1ae0:	f8d0 4200 	ldr.w	r4, [r0, #512]	; 0x200
    1ae4:	f3c3 2c41 	ubfx	ip, r3, #9, #2
    1ae8:	9a00      	ldr	r2, [sp, #0]
    1aea:	023b      	lsls	r3, r7, #8
    1aec:	ea43 038c 	orr.w	r3, r3, ip, lsl #2
    1af0:	4313      	orrs	r3, r2
    1af2:	ea04 040a 	and.w	r4, r4, sl
    1af6:	4323      	orrs	r3, r4
    1af8:	ea43 0346 	orr.w	r3, r3, r6, lsl #1
    1afc:	f8c0 3200 	str.w	r3, [r0, #512]	; 0x200
    1b00:	e7ae      	b.n	1a60 <pinctrl_configure_pins+0x7c>
    1b02:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    1b06:	e7d1      	b.n	1aac <pinctrl_configure_pins+0xc8>
    1b08:	f8c5 4560 	str.w	r4, [r5, #1376]	; 0x560
    1b0c:	1c60      	adds	r0, r4, #1
    1b0e:	f8db 3000 	ldr.w	r3, [fp]
    1b12:	d0a5      	beq.n	1a60 <pinctrl_configure_pins+0x7c>
    1b14:	f3c3 4300 	ubfx	r3, r3, #16, #1
    1b18:	2b00      	cmp	r3, #0
    1b1a:	d0ba      	beq.n	1a92 <pinctrl_configure_pins+0xae>
    1b1c:	2601      	movs	r6, #1
    1b1e:	a803      	add	r0, sp, #12
    1b20:	9403      	str	r4, [sp, #12]
    1b22:	f7ff ff4d 	bl	19c0 <nrf_gpio_pin_port_decode>
    1b26:	9b03      	ldr	r3, [sp, #12]
    1b28:	fa06 f303 	lsl.w	r3, r6, r3
    1b2c:	6083      	str	r3, [r0, #8]
    1b2e:	4632      	mov	r2, r6
    1b30:	e7c3      	b.n	1aba <pinctrl_configure_pins+0xd6>
    1b32:	f8c5 4564 	str.w	r4, [r5, #1380]	; 0x564
    1b36:	e7e9      	b.n	1b0c <pinctrl_configure_pins+0x128>
    1b38:	f8c5 4568 	str.w	r4, [r5, #1384]	; 0x568
    1b3c:	e7e6      	b.n	1b0c <pinctrl_configure_pins+0x128>
    1b3e:	f8c5 456c 	str.w	r4, [r5, #1388]	; 0x56c
    1b42:	e7e3      	b.n	1b0c <pinctrl_configure_pins+0x128>
    1b44:	f8c5 4524 	str.w	r4, [r5, #1316]	; 0x524
    1b48:	1c62      	adds	r2, r4, #1
    1b4a:	d089      	beq.n	1a60 <pinctrl_configure_pins+0x7c>
    1b4c:	2601      	movs	r6, #1
    1b4e:	2200      	movs	r2, #0
    1b50:	e7b3      	b.n	1aba <pinctrl_configure_pins+0xd6>
    1b52:	f8c5 4528 	str.w	r4, [r5, #1320]	; 0x528
    1b56:	e781      	b.n	1a5c <pinctrl_configure_pins+0x78>
    1b58:	f8c5 4530 	str.w	r4, [r5, #1328]	; 0x530
    1b5c:	e7f4      	b.n	1b48 <pinctrl_configure_pins+0x164>
    1b5e:	f8c5 4534 	str.w	r4, [r5, #1332]	; 0x534
    1b62:	e7f1      	b.n	1b48 <pinctrl_configure_pins+0x164>
    1b64:	f8c5 4538 	str.w	r4, [r5, #1336]	; 0x538
    1b68:	e7ee      	b.n	1b48 <pinctrl_configure_pins+0x164>
    1b6a:	f8c5 453c 	str.w	r4, [r5, #1340]	; 0x53c
    1b6e:	e775      	b.n	1a5c <pinctrl_configure_pins+0x78>
    1b70:	f06f 0015 	mvn.w	r0, #21
    1b74:	e746      	b.n	1a04 <pinctrl_configure_pins+0x20>
    1b76:	f06f 0085 	mvn.w	r0, #133	; 0x85
    1b7a:	e743      	b.n	1a04 <pinctrl_configure_pins+0x20>
    1b7c:	00005381 	.word	0x00005381
    1b80:	fffcf0f0 	.word	0xfffcf0f0

00001b84 <uarte_nrfx_poll_out>:
    1b84:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    1b88:	4604      	mov	r4, r0
    1b8a:	460d      	mov	r5, r1
    1b8c:	6847      	ldr	r7, [r0, #4]
    1b8e:	f002 ff06 	bl	499e <k_is_in_isr>
    1b92:	f04f 0820 	mov.w	r8, #32
    1b96:	b988      	cbnz	r0, 1bbc <uarte_nrfx_poll_out+0x38>
    1b98:	4b26      	ldr	r3, [pc, #152]	; (1c34 <uarte_nrfx_poll_out+0xb0>)
    1b9a:	781b      	ldrb	r3, [r3, #0]
    1b9c:	b173      	cbz	r3, 1bbc <uarte_nrfx_poll_out+0x38>
    1b9e:	2664      	movs	r6, #100	; 0x64
    1ba0:	6860      	ldr	r0, [r4, #4]
    1ba2:	f002 fd2f 	bl	4604 <is_tx_ready.isra.0>
    1ba6:	b9f0      	cbnz	r0, 1be6 <uarte_nrfx_poll_out+0x62>
    1ba8:	2001      	movs	r0, #1
    1baa:	f002 fd6d 	bl	4688 <nrfx_busy_wait>
    1bae:	3e01      	subs	r6, #1
    1bb0:	d1f6      	bne.n	1ba0 <uarte_nrfx_poll_out+0x1c>
    1bb2:	2100      	movs	r1, #0
    1bb4:	2021      	movs	r0, #33	; 0x21
    1bb6:	f001 fd41 	bl	363c <z_impl_k_sleep>
    1bba:	e7f0      	b.n	1b9e <uarte_nrfx_poll_out+0x1a>
    1bbc:	f3ef 8611 	mrs	r6, BASEPRI
    1bc0:	4631      	mov	r1, r6
    1bc2:	f388 8812 	msr	BASEPRI_MAX, r8
    1bc6:	f3bf 8f6f 	isb	sy
    1bca:	6860      	ldr	r0, [r4, #4]
    1bcc:	f002 fd1a 	bl	4604 <is_tx_ready.isra.0>
    1bd0:	b9a8      	cbnz	r0, 1bfe <uarte_nrfx_poll_out+0x7a>
    1bd2:	f386 8811 	msr	BASEPRI, r6
    1bd6:	f3bf 8f6f 	isb	sy
    1bda:	e7ef      	b.n	1bbc <uarte_nrfx_poll_out+0x38>
    1bdc:	f386 8811 	msr	BASEPRI, r6
    1be0:	f3bf 8f6f 	isb	sy
    1be4:	e7e5      	b.n	1bb2 <uarte_nrfx_poll_out+0x2e>
    1be6:	f3ef 8611 	mrs	r6, BASEPRI
    1bea:	4631      	mov	r1, r6
    1bec:	f388 8812 	msr	BASEPRI_MAX, r8
    1bf0:	f3bf 8f6f 	isb	sy
    1bf4:	6860      	ldr	r0, [r4, #4]
    1bf6:	f002 fd05 	bl	4604 <is_tx_ready.isra.0>
    1bfa:	2800      	cmp	r0, #0
    1bfc:	d0ee      	beq.n	1bdc <uarte_nrfx_poll_out+0x58>
    1bfe:	69fb      	ldr	r3, [r7, #28]
    1c00:	2000      	movs	r0, #0
    1c02:	701d      	strb	r5, [r3, #0]
    1c04:	6863      	ldr	r3, [r4, #4]
    1c06:	69fa      	ldr	r2, [r7, #28]
    1c08:	681b      	ldr	r3, [r3, #0]
    1c0a:	f8c3 2544 	str.w	r2, [r3, #1348]	; 0x544
    1c0e:	2201      	movs	r2, #1
    1c10:	f8c3 2548 	str.w	r2, [r3, #1352]	; 0x548
    1c14:	f8c3 0120 	str.w	r0, [r3, #288]	; 0x120
    1c18:	f8d3 4120 	ldr.w	r4, [r3, #288]	; 0x120
    1c1c:	f8c3 0158 	str.w	r0, [r3, #344]	; 0x158
    1c20:	f8d3 0158 	ldr.w	r0, [r3, #344]	; 0x158
    1c24:	609a      	str	r2, [r3, #8]
    1c26:	f381 8811 	msr	BASEPRI, r1
    1c2a:	f3bf 8f6f 	isb	sy
    1c2e:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    1c32:	bf00      	nop
    1c34:	200003f5 	.word	0x200003f5

00001c38 <uarte_0_init>:
    1c38:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    1c3a:	4605      	mov	r5, r0
    1c3c:	2200      	movs	r2, #0
    1c3e:	2101      	movs	r1, #1
    1c40:	2008      	movs	r0, #8
    1c42:	f7fe ffb7 	bl	bb4 <z_arm_irq_priority_set>
    1c46:	2008      	movs	r0, #8
    1c48:	f7fe ff98 	bl	b7c <arch_irq_enable>
    1c4c:	686b      	ldr	r3, [r5, #4]
    1c4e:	691a      	ldr	r2, [r3, #16]
    1c50:	6818      	ldr	r0, [r3, #0]
    1c52:	f8c0 2524 	str.w	r2, [r0, #1316]	; 0x524
    1c56:	7d99      	ldrb	r1, [r3, #22]
    1c58:	7d5a      	ldrb	r2, [r3, #21]
    1c5a:	430a      	orrs	r2, r1
    1c5c:	8b19      	ldrh	r1, [r3, #24]
    1c5e:	7d1b      	ldrb	r3, [r3, #20]
    1c60:	430b      	orrs	r3, r1
    1c62:	4313      	orrs	r3, r2
    1c64:	f8c0 356c 	str.w	r3, [r0, #1388]	; 0x56c
    1c68:	686e      	ldr	r6, [r5, #4]
    1c6a:	e9d6 4300 	ldrd	r4, r3, [r6]
    1c6e:	f013 0301 	ands.w	r3, r3, #1
    1c72:	d048      	beq.n	1d06 <uarte_0_init+0xce>
    1c74:	692f      	ldr	r7, [r5, #16]
    1c76:	f107 0008 	add.w	r0, r7, #8
    1c7a:	f002 fd18 	bl	46ae <nrfx_gppi_channel_alloc>
    1c7e:	4b30      	ldr	r3, [pc, #192]	; (1d40 <uarte_0_init+0x108>)
    1c80:	4298      	cmp	r0, r3
    1c82:	d15a      	bne.n	1d3a <uarte_0_init+0x102>
    1c84:	7a38      	ldrb	r0, [r7, #8]
    1c86:	f104 020c 	add.w	r2, r4, #12
    1c8a:	f504 7190 	add.w	r1, r4, #288	; 0x120
    1c8e:	f002 fd07 	bl	46a0 <nrfx_gppi_channel_endpoints_setup>
    1c92:	7a38      	ldrb	r0, [r7, #8]
    1c94:	2701      	movs	r7, #1
    1c96:	fa07 f000 	lsl.w	r0, r7, r0
    1c9a:	f000 fb89 	bl	23b0 <nrfx_gppi_channels_enable>
    1c9e:	2308      	movs	r3, #8
    1ca0:	f8c4 3500 	str.w	r3, [r4, #1280]	; 0x500
    1ca4:	69f3      	ldr	r3, [r6, #28]
    1ca6:	f8c4 3544 	str.w	r3, [r4, #1348]	; 0x544
    1caa:	2300      	movs	r3, #0
    1cac:	f8c4 3548 	str.w	r3, [r4, #1352]	; 0x548
    1cb0:	60a7      	str	r7, [r4, #8]
    1cb2:	f8d4 3158 	ldr.w	r3, [r4, #344]	; 0x158
    1cb6:	2b00      	cmp	r3, #0
    1cb8:	d0fb      	beq.n	1cb2 <uarte_0_init+0x7a>
    1cba:	2100      	movs	r1, #0
    1cbc:	f8c4 1500 	str.w	r1, [r4, #1280]	; 0x500
    1cc0:	686b      	ldr	r3, [r5, #4]
    1cc2:	aa01      	add	r2, sp, #4
    1cc4:	68dc      	ldr	r4, [r3, #12]
    1cc6:	4620      	mov	r0, r4
    1cc8:	f002 fc6f 	bl	45aa <pinctrl_lookup_state>
    1ccc:	2800      	cmp	r0, #0
    1cce:	db05      	blt.n	1cdc <uarte_0_init+0xa4>
    1cd0:	9b01      	ldr	r3, [sp, #4]
    1cd2:	6822      	ldr	r2, [r4, #0]
    1cd4:	7919      	ldrb	r1, [r3, #4]
    1cd6:	6818      	ldr	r0, [r3, #0]
    1cd8:	f7ff fe84 	bl	19e4 <pinctrl_configure_pins>
    1cdc:	2108      	movs	r1, #8
    1cde:	686a      	ldr	r2, [r5, #4]
    1ce0:	6813      	ldr	r3, [r2, #0]
    1ce2:	f8c3 1500 	str.w	r1, [r3, #1280]	; 0x500
    1ce6:	7a11      	ldrb	r1, [r2, #8]
    1ce8:	b951      	cbnz	r1, 1d00 <uarte_0_init+0xc8>
    1cea:	6a12      	ldr	r2, [r2, #32]
    1cec:	f8c3 2534 	str.w	r2, [r3, #1332]	; 0x534
    1cf0:	2201      	movs	r2, #1
    1cf2:	f8c3 2538 	str.w	r2, [r3, #1336]	; 0x538
    1cf6:	f8c3 1110 	str.w	r1, [r3, #272]	; 0x110
    1cfa:	f8d3 1110 	ldr.w	r1, [r3, #272]	; 0x110
    1cfe:	601a      	str	r2, [r3, #0]
    1d00:	2000      	movs	r0, #0
    1d02:	b003      	add	sp, #12
    1d04:	bdf0      	pop	{r4, r5, r6, r7, pc}
    1d06:	2208      	movs	r2, #8
    1d08:	f8c4 2500 	str.w	r2, [r4, #1280]	; 0x500
    1d0c:	69f2      	ldr	r2, [r6, #28]
    1d0e:	f8c4 2544 	str.w	r2, [r4, #1348]	; 0x544
    1d12:	f8c4 3548 	str.w	r3, [r4, #1352]	; 0x548
    1d16:	2301      	movs	r3, #1
    1d18:	60a3      	str	r3, [r4, #8]
    1d1a:	f8d4 3120 	ldr.w	r3, [r4, #288]	; 0x120
    1d1e:	2b00      	cmp	r3, #0
    1d20:	d0fb      	beq.n	1d1a <uarte_0_init+0xe2>
    1d22:	2300      	movs	r3, #0
    1d24:	f8c4 3120 	str.w	r3, [r4, #288]	; 0x120
    1d28:	f8d4 3120 	ldr.w	r3, [r4, #288]	; 0x120
    1d2c:	2301      	movs	r3, #1
    1d2e:	60e3      	str	r3, [r4, #12]
    1d30:	f44f 7380 	mov.w	r3, #256	; 0x100
    1d34:	f8c4 3304 	str.w	r3, [r4, #772]	; 0x304
    1d38:	e7bb      	b.n	1cb2 <uarte_0_init+0x7a>
    1d3a:	f06f 0004 	mvn.w	r0, #4
    1d3e:	e7e0      	b.n	1d02 <uarte_0_init+0xca>
    1d40:	0bad0000 	.word	0x0bad0000

00001d44 <compare_int_lock>:
    1d44:	2301      	movs	r3, #1
    1d46:	4083      	lsls	r3, r0
    1d48:	b570      	push	{r4, r5, r6, lr}
    1d4a:	43dc      	mvns	r4, r3
    1d4c:	4a0b      	ldr	r2, [pc, #44]	; (1d7c <compare_int_lock+0x38>)
    1d4e:	e8d2 1fef 	ldaex	r1, [r2]
    1d52:	ea01 0504 	and.w	r5, r1, r4
    1d56:	e8c2 5fe6 	stlex	r6, r5, [r2]
    1d5a:	2e00      	cmp	r6, #0
    1d5c:	d1f7      	bne.n	1d4e <compare_int_lock+0xa>
    1d5e:	f44f 3280 	mov.w	r2, #65536	; 0x10000
    1d62:	4082      	lsls	r2, r0
    1d64:	4806      	ldr	r0, [pc, #24]	; (1d80 <compare_int_lock+0x3c>)
    1d66:	f8c0 2308 	str.w	r2, [r0, #776]	; 0x308
    1d6a:	f3bf 8f5f 	dmb	sy
    1d6e:	f3bf 8f6f 	isb	sy
    1d72:	420b      	tst	r3, r1
    1d74:	bf14      	ite	ne
    1d76:	2001      	movne	r0, #1
    1d78:	2000      	moveq	r0, #0
    1d7a:	bd70      	pop	{r4, r5, r6, pc}
    1d7c:	200003b0 	.word	0x200003b0
    1d80:	50015000 	.word	0x50015000

00001d84 <sys_clock_timeout_handler>:
    1d84:	b470      	push	{r4, r5, r6}
    1d86:	490e      	ldr	r1, [pc, #56]	; (1dc0 <sys_clock_timeout_handler+0x3c>)
    1d88:	f022 467f 	bic.w	r6, r2, #4278190080	; 0xff000000
    1d8c:	e9d1 3400 	ldrd	r3, r4, [r1]
    1d90:	1ad0      	subs	r0, r2, r3
    1d92:	18c3      	adds	r3, r0, r3
    1d94:	f144 0400 	adc.w	r4, r4, #0
    1d98:	e9c1 3400 	strd	r3, r4, [r1]
    1d9c:	f5a6 1300 	sub.w	r3, r6, #2097152	; 0x200000
    1da0:	f5b3 0f40 	cmp.w	r3, #12582912	; 0xc00000
    1da4:	d209      	bcs.n	1dba <sys_clock_timeout_handler+0x36>
    1da6:	4b07      	ldr	r3, [pc, #28]	; (1dc4 <sys_clock_timeout_handler+0x40>)
    1da8:	681b      	ldr	r3, [r3, #0]
    1daa:	0a1a      	lsrs	r2, r3, #8
    1dac:	061b      	lsls	r3, r3, #24
    1dae:	199c      	adds	r4, r3, r6
    1db0:	4b05      	ldr	r3, [pc, #20]	; (1dc8 <sys_clock_timeout_handler+0x44>)
    1db2:	f142 0500 	adc.w	r5, r2, #0
    1db6:	e9c3 4500 	strd	r4, r5, [r3]
    1dba:	bc70      	pop	{r4, r5, r6}
    1dbc:	f001 bdc2 	b.w	3944 <sys_clock_announce>
    1dc0:	200000c8 	.word	0x200000c8
    1dc4:	200003b4 	.word	0x200003b4
    1dc8:	200000d0 	.word	0x200000d0

00001dcc <compare_int_unlock>:
    1dcc:	b1d9      	cbz	r1, 1e06 <compare_int_unlock+0x3a>
    1dce:	2301      	movs	r3, #1
    1dd0:	4a0d      	ldr	r2, [pc, #52]	; (1e08 <compare_int_unlock+0x3c>)
    1dd2:	4083      	lsls	r3, r0
    1dd4:	e8d2 cfef 	ldaex	ip, [r2]
    1dd8:	ea4c 0c03 	orr.w	ip, ip, r3
    1ddc:	e8c2 cfe1 	stlex	r1, ip, [r2]
    1de0:	2900      	cmp	r1, #0
    1de2:	d1f7      	bne.n	1dd4 <compare_int_unlock+0x8>
    1de4:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    1de8:	4a08      	ldr	r2, [pc, #32]	; (1e0c <compare_int_unlock+0x40>)
    1dea:	4083      	lsls	r3, r0
    1dec:	f8c2 3304 	str.w	r3, [r2, #772]	; 0x304
    1df0:	4b07      	ldr	r3, [pc, #28]	; (1e10 <compare_int_unlock+0x44>)
    1df2:	e8d3 3faf 	lda	r3, [r3]
    1df6:	40c3      	lsrs	r3, r0
    1df8:	07db      	lsls	r3, r3, #31
    1dfa:	bf42      	ittt	mi
    1dfc:	f44f 1200 	movmi.w	r2, #2097152	; 0x200000
    1e00:	4b04      	ldrmi	r3, [pc, #16]	; (1e14 <compare_int_unlock+0x48>)
    1e02:	f8c3 2100 	strmi.w	r2, [r3, #256]	; 0x100
    1e06:	4770      	bx	lr
    1e08:	200003b0 	.word	0x200003b0
    1e0c:	50015000 	.word	0x50015000
    1e10:	200003ac 	.word	0x200003ac
    1e14:	e000e100 	.word	0xe000e100

00001e18 <z_nrf_rtc_timer_read>:
    1e18:	4b0d      	ldr	r3, [pc, #52]	; (1e50 <z_nrf_rtc_timer_read+0x38>)
    1e1a:	6818      	ldr	r0, [r3, #0]
    1e1c:	0a01      	lsrs	r1, r0, #8
    1e1e:	0600      	lsls	r0, r0, #24
    1e20:	f3bf 8f5f 	dmb	sy
    1e24:	4b0b      	ldr	r3, [pc, #44]	; (1e54 <z_nrf_rtc_timer_read+0x3c>)
    1e26:	f8d3 3504 	ldr.w	r3, [r3, #1284]	; 0x504
    1e2a:	1818      	adds	r0, r3, r0
    1e2c:	f141 0100 	adc.w	r1, r1, #0
    1e30:	f5b3 1f80 	cmp.w	r3, #1048576	; 0x100000
    1e34:	d20a      	bcs.n	1e4c <z_nrf_rtc_timer_read+0x34>
    1e36:	4b08      	ldr	r3, [pc, #32]	; (1e58 <z_nrf_rtc_timer_read+0x40>)
    1e38:	e9d3 2300 	ldrd	r2, r3, [r3]
    1e3c:	4290      	cmp	r0, r2
    1e3e:	eb71 0303 	sbcs.w	r3, r1, r3
    1e42:	d203      	bcs.n	1e4c <z_nrf_rtc_timer_read+0x34>
    1e44:	f110 7080 	adds.w	r0, r0, #16777216	; 0x1000000
    1e48:	f141 0100 	adc.w	r1, r1, #0
    1e4c:	4770      	bx	lr
    1e4e:	bf00      	nop
    1e50:	200003b4 	.word	0x200003b4
    1e54:	50015000 	.word	0x50015000
    1e58:	200000d0 	.word	0x200000d0

00001e5c <compare_set>:
    1e5c:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    1e60:	b085      	sub	sp, #20
    1e62:	4616      	mov	r6, r2
    1e64:	461f      	mov	r7, r3
    1e66:	4604      	mov	r4, r0
    1e68:	f89d a040 	ldrb.w	sl, [sp, #64]	; 0x40
    1e6c:	f7ff ff6a 	bl	1d44 <compare_int_lock>
    1e70:	9001      	str	r0, [sp, #4]
    1e72:	f7ff ffd1 	bl	1e18 <z_nrf_rtc_timer_read>
    1e76:	42b0      	cmp	r0, r6
    1e78:	eb71 0307 	sbcs.w	r3, r1, r7
    1e7c:	d252      	bcs.n	1f24 <compare_set+0xc8>
    1e7e:	4b3b      	ldr	r3, [pc, #236]	; (1f6c <compare_set+0x110>)
    1e80:	1a30      	subs	r0, r6, r0
    1e82:	eb67 0101 	sbc.w	r1, r7, r1
    1e86:	4298      	cmp	r0, r3
    1e88:	f171 0100 	sbcs.w	r1, r1, #0
    1e8c:	d24d      	bcs.n	1f2a <compare_set+0xce>
    1e8e:	4b38      	ldr	r3, [pc, #224]	; (1f70 <compare_set+0x114>)
    1e90:	eb03 1304 	add.w	r3, r3, r4, lsl #4
    1e94:	e9d3 2302 	ldrd	r2, r3, [r3, #8]
    1e98:	429f      	cmp	r7, r3
    1e9a:	bf08      	it	eq
    1e9c:	4296      	cmpeq	r6, r2
    1e9e:	d058      	beq.n	1f52 <compare_set+0xf6>
    1ea0:	f44f 3880 	mov.w	r8, #65536	; 0x10000
    1ea4:	4933      	ldr	r1, [pc, #204]	; (1f74 <compare_set+0x118>)
    1ea6:	fa08 f804 	lsl.w	r8, r8, r4
    1eaa:	4620      	mov	r0, r4
    1eac:	f026 4b7f 	bic.w	fp, r6, #4278190080	; 0xff000000
    1eb0:	f8c1 8348 	str.w	r8, [r1, #840]	; 0x348
    1eb4:	f002 fbd7 	bl	4666 <event_clear>
    1eb8:	f04f 0903 	mov.w	r9, #3
    1ebc:	4658      	mov	r0, fp
    1ebe:	f104 0550 	add.w	r5, r4, #80	; 0x50
    1ec2:	00ad      	lsls	r5, r5, #2
    1ec4:	b2ad      	uxth	r5, r5
    1ec6:	f105 2550 	add.w	r5, r5, #1342197760	; 0x50005000
    1eca:	f504 73a8 	add.w	r3, r4, #336	; 0x150
    1ece:	f505 3580 	add.w	r5, r5, #65536	; 0x10000
    1ed2:	9302      	str	r3, [sp, #8]
    1ed4:	9a02      	ldr	r2, [sp, #8]
    1ed6:	f020 437f 	bic.w	r3, r0, #4278190080	; 0xff000000
    1eda:	f841 3022 	str.w	r3, [r1, r2, lsl #2]
    1ede:	f8c1 8344 	str.w	r8, [r1, #836]	; 0x344
    1ee2:	f8d1 3504 	ldr.w	r3, [r1, #1284]	; 0x504
    1ee6:	4a24      	ldr	r2, [pc, #144]	; (1f78 <compare_set+0x11c>)
    1ee8:	1ac0      	subs	r0, r0, r3
    1eea:	3803      	subs	r0, #3
    1eec:	f020 407f 	bic.w	r0, r0, #4278190080	; 0xff000000
    1ef0:	4290      	cmp	r0, r2
    1ef2:	d92e      	bls.n	1f52 <compare_set+0xf6>
    1ef4:	6828      	ldr	r0, [r5, #0]
    1ef6:	b168      	cbz	r0, 1f14 <compare_set+0xb8>
    1ef8:	f8d1 3504 	ldr.w	r3, [r1, #1284]	; 0x504
    1efc:	eba3 000b 	sub.w	r0, r3, fp
    1f00:	f020 407f 	bic.w	r0, r0, #4278190080	; 0xff000000
    1f04:	f5b0 0f00 	cmp.w	r0, #8388608	; 0x800000
    1f08:	9303      	str	r3, [sp, #12]
    1f0a:	d922      	bls.n	1f52 <compare_set+0xf6>
    1f0c:	4620      	mov	r0, r4
    1f0e:	f002 fbaa 	bl	4666 <event_clear>
    1f12:	9b03      	ldr	r3, [sp, #12]
    1f14:	f1ba 0f00 	cmp.w	sl, #0
    1f18:	d107      	bne.n	1f2a <compare_set+0xce>
    1f1a:	eb09 0003 	add.w	r0, r9, r3
    1f1e:	f109 0901 	add.w	r9, r9, #1
    1f22:	e7d7      	b.n	1ed4 <compare_set+0x78>
    1f24:	f1ba 0f00 	cmp.w	sl, #0
    1f28:	d009      	beq.n	1f3e <compare_set+0xe2>
    1f2a:	f06f 0515 	mvn.w	r5, #21
    1f2e:	4620      	mov	r0, r4
    1f30:	9901      	ldr	r1, [sp, #4]
    1f32:	f7ff ff4b 	bl	1dcc <compare_int_unlock>
    1f36:	4628      	mov	r0, r5
    1f38:	b005      	add	sp, #20
    1f3a:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    1f3e:	2301      	movs	r3, #1
    1f40:	4a0e      	ldr	r2, [pc, #56]	; (1f7c <compare_set+0x120>)
    1f42:	40a3      	lsls	r3, r4
    1f44:	e8d2 0fef 	ldaex	r0, [r2]
    1f48:	4318      	orrs	r0, r3
    1f4a:	e8c2 0fe1 	stlex	r1, r0, [r2]
    1f4e:	2900      	cmp	r1, #0
    1f50:	d1f8      	bne.n	1f44 <compare_set+0xe8>
    1f52:	4907      	ldr	r1, [pc, #28]	; (1f70 <compare_set+0x114>)
    1f54:	980e      	ldr	r0, [sp, #56]	; 0x38
    1f56:	0123      	lsls	r3, r4, #4
    1f58:	50c8      	str	r0, [r1, r3]
    1f5a:	9b0f      	ldr	r3, [sp, #60]	; 0x3c
    1f5c:	eb01 1204 	add.w	r2, r1, r4, lsl #4
    1f60:	2500      	movs	r5, #0
    1f62:	e9c2 6702 	strd	r6, r7, [r2, #8]
    1f66:	6053      	str	r3, [r2, #4]
    1f68:	e7e1      	b.n	1f2e <compare_set+0xd2>
    1f6a:	bf00      	nop
    1f6c:	00800001 	.word	0x00800001
    1f70:	200000b8 	.word	0x200000b8
    1f74:	50015000 	.word	0x50015000
    1f78:	007ffffd 	.word	0x007ffffd
    1f7c:	200003ac 	.word	0x200003ac

00001f80 <sys_clock_driver_init>:
    1f80:	b57f      	push	{r0, r1, r2, r3, r4, r5, r6, lr}
    1f82:	2500      	movs	r5, #0
    1f84:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    1f88:	f04f 31ff 	mov.w	r1, #4294967295	; 0xffffffff
    1f8c:	4c19      	ldr	r4, [pc, #100]	; (1ff4 <sys_clock_driver_init+0x74>)
    1f8e:	4b1a      	ldr	r3, [pc, #104]	; (1ff8 <sys_clock_driver_init+0x78>)
    1f90:	2602      	movs	r6, #2
    1f92:	f8c4 3308 	str.w	r3, [r4, #776]	; 0x308
    1f96:	f8c4 3348 	str.w	r3, [r4, #840]	; 0x348
    1f9a:	4b18      	ldr	r3, [pc, #96]	; (1ffc <sys_clock_driver_init+0x7c>)
    1f9c:	f8c4 5508 	str.w	r5, [r4, #1288]	; 0x508
    1fa0:	e9c3 0102 	strd	r0, r1, [r3, #8]
    1fa4:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    1fa8:	f44f 1200 	mov.w	r2, #2097152	; 0x200000
    1fac:	f8c4 3304 	str.w	r3, [r4, #772]	; 0x304
    1fb0:	4b13      	ldr	r3, [pc, #76]	; (2000 <CONFIG_NRF_SPU_RAM_REGION_SIZE>)
    1fb2:	2101      	movs	r1, #1
    1fb4:	f8c4 6304 	str.w	r6, [r4, #772]	; 0x304
    1fb8:	2015      	movs	r0, #21
    1fba:	f8c3 2180 	str.w	r2, [r3, #384]	; 0x180
    1fbe:	462a      	mov	r2, r5
    1fc0:	f7fe fdf8 	bl	bb4 <z_arm_irq_priority_set>
    1fc4:	2015      	movs	r0, #21
    1fc6:	f7fe fdd9 	bl	b7c <arch_irq_enable>
    1fca:	2301      	movs	r3, #1
    1fcc:	4a0d      	ldr	r2, [pc, #52]	; (2004 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x4>)
    1fce:	60a3      	str	r3, [r4, #8]
    1fd0:	6023      	str	r3, [r4, #0]
    1fd2:	6013      	str	r3, [r2, #0]
    1fd4:	4b0c      	ldr	r3, [pc, #48]	; (2008 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x8>)
    1fd6:	4a0d      	ldr	r2, [pc, #52]	; (200c <CONFIG_NRF_SPU_RAM_REGION_SIZE+0xc>)
    1fd8:	9300      	str	r3, [sp, #0]
    1fda:	4628      	mov	r0, r5
    1fdc:	2300      	movs	r3, #0
    1fde:	e9cd 5501 	strd	r5, r5, [sp, #4]
    1fe2:	f7ff ff3b 	bl	1e5c <compare_set>
    1fe6:	4630      	mov	r0, r6
    1fe8:	f7ff fab6 	bl	1558 <z_nrf_clock_control_lf_on>
    1fec:	4628      	mov	r0, r5
    1fee:	b004      	add	sp, #16
    1ff0:	bd70      	pop	{r4, r5, r6, pc}
    1ff2:	bf00      	nop
    1ff4:	50015000 	.word	0x50015000
    1ff8:	000f0003 	.word	0x000f0003
    1ffc:	200000b8 	.word	0x200000b8
    2000:	e000e100 	.word	0xe000e100
    2004:	200003b0 	.word	0x200003b0
    2008:	00001d85 	.word	0x00001d85
    200c:	007fffff 	.word	0x007fffff

00002010 <rtc_nrf_isr>:
    2010:	e92d 43f7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
    2014:	4b2e      	ldr	r3, [pc, #184]	; (20d0 <rtc_nrf_isr+0xc0>)
    2016:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    201a:	0790      	lsls	r0, r2, #30
    201c:	d50b      	bpl.n	2036 <rtc_nrf_isr+0x26>
    201e:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    2022:	b142      	cbz	r2, 2036 <rtc_nrf_isr+0x26>
    2024:	2200      	movs	r2, #0
    2026:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    202a:	4a2a      	ldr	r2, [pc, #168]	; (20d4 <rtc_nrf_isr+0xc4>)
    202c:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    2030:	6813      	ldr	r3, [r2, #0]
    2032:	3301      	adds	r3, #1
    2034:	6013      	str	r3, [r2, #0]
    2036:	4a26      	ldr	r2, [pc, #152]	; (20d0 <rtc_nrf_isr+0xc0>)
    2038:	f8d2 3304 	ldr.w	r3, [r2, #772]	; 0x304
    203c:	03d9      	lsls	r1, r3, #15
    203e:	d526      	bpl.n	208e <rtc_nrf_isr+0x7e>
    2040:	4b25      	ldr	r3, [pc, #148]	; (20d8 <rtc_nrf_isr+0xc8>)
    2042:	e8d3 1fef 	ldaex	r1, [r3]
    2046:	f021 0001 	bic.w	r0, r1, #1
    204a:	e8c3 0fe4 	stlex	r4, r0, [r3]
    204e:	2c00      	cmp	r4, #0
    2050:	d1f7      	bne.n	2042 <rtc_nrf_isr+0x32>
    2052:	07cb      	lsls	r3, r1, #31
    2054:	d402      	bmi.n	205c <rtc_nrf_isr+0x4c>
    2056:	f8d2 3140 	ldr.w	r3, [r2, #320]	; 0x140
    205a:	b1c3      	cbz	r3, 208e <rtc_nrf_isr+0x7e>
    205c:	2500      	movs	r5, #0
    205e:	4c1c      	ldr	r4, [pc, #112]	; (20d0 <rtc_nrf_isr+0xc0>)
    2060:	f8c4 5140 	str.w	r5, [r4, #320]	; 0x140
    2064:	f8d4 3140 	ldr.w	r3, [r4, #320]	; 0x140
    2068:	f7ff fed6 	bl	1e18 <z_nrf_rtc_timer_read>
    206c:	f3ef 8211 	mrs	r2, BASEPRI
    2070:	2320      	movs	r3, #32
    2072:	f383 8812 	msr	BASEPRI_MAX, r3
    2076:	f3bf 8f6f 	isb	sy
    207a:	4b18      	ldr	r3, [pc, #96]	; (20dc <rtc_nrf_isr+0xcc>)
    207c:	e9d3 6702 	ldrd	r6, r7, [r3, #8]
    2080:	42b0      	cmp	r0, r6
    2082:	41b9      	sbcs	r1, r7
    2084:	d206      	bcs.n	2094 <rtc_nrf_isr+0x84>
    2086:	f382 8811 	msr	BASEPRI, r2
    208a:	f3bf 8f6f 	isb	sy
    208e:	b003      	add	sp, #12
    2090:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    2094:	f04f 38ff 	mov.w	r8, #4294967295	; 0xffffffff
    2098:	e9d3 1000 	ldrd	r1, r0, [r3]
    209c:	f04f 39ff 	mov.w	r9, #4294967295	; 0xffffffff
    20a0:	601d      	str	r5, [r3, #0]
    20a2:	e9c3 8902 	strd	r8, r9, [r3, #8]
    20a6:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    20aa:	f8c4 3348 	str.w	r3, [r4, #840]	; 0x348
    20ae:	f8c4 5140 	str.w	r5, [r4, #320]	; 0x140
    20b2:	f8d4 3140 	ldr.w	r3, [r4, #320]	; 0x140
    20b6:	f382 8811 	msr	BASEPRI, r2
    20ba:	f3bf 8f6f 	isb	sy
    20be:	2900      	cmp	r1, #0
    20c0:	d0e5      	beq.n	208e <rtc_nrf_isr+0x7e>
    20c2:	9000      	str	r0, [sp, #0]
    20c4:	4632      	mov	r2, r6
    20c6:	463b      	mov	r3, r7
    20c8:	4628      	mov	r0, r5
    20ca:	4788      	blx	r1
    20cc:	e7df      	b.n	208e <rtc_nrf_isr+0x7e>
    20ce:	bf00      	nop
    20d0:	50015000 	.word	0x50015000
    20d4:	200003b4 	.word	0x200003b4
    20d8:	200003ac 	.word	0x200003ac
    20dc:	200000b8 	.word	0x200000b8

000020e0 <sys_clock_set_timeout>:
    20e0:	b530      	push	{r4, r5, lr}
    20e2:	1c43      	adds	r3, r0, #1
    20e4:	4c12      	ldr	r4, [pc, #72]	; (2130 <sys_clock_set_timeout+0x50>)
    20e6:	b085      	sub	sp, #20
    20e8:	d005      	beq.n	20f6 <sys_clock_set_timeout+0x16>
    20ea:	4284      	cmp	r4, r0
    20ec:	bfa8      	it	ge
    20ee:	4604      	movge	r4, r0
    20f0:	2c01      	cmp	r4, #1
    20f2:	bfb8      	it	lt
    20f4:	2401      	movlt	r4, #1
    20f6:	f7ff fe8f 	bl	1e18 <z_nrf_rtc_timer_read>
    20fa:	4b0e      	ldr	r3, [pc, #56]	; (2134 <sys_clock_set_timeout+0x54>)
    20fc:	4d0c      	ldr	r5, [pc, #48]	; (2130 <sys_clock_set_timeout+0x50>)
    20fe:	e9d3 1300 	ldrd	r1, r3, [r3]
    2102:	1a40      	subs	r0, r0, r1
    2104:	f5b0 0f00 	cmp.w	r0, #8388608	; 0x800000
    2108:	d20f      	bcs.n	212a <sys_clock_set_timeout+0x4a>
    210a:	1822      	adds	r2, r4, r0
    210c:	42aa      	cmp	r2, r5
    210e:	bf28      	it	cs
    2110:	462a      	movcs	r2, r5
    2112:	2000      	movs	r0, #0
    2114:	1852      	adds	r2, r2, r1
    2116:	4908      	ldr	r1, [pc, #32]	; (2138 <sys_clock_set_timeout+0x58>)
    2118:	e9cd 0001 	strd	r0, r0, [sp, #4]
    211c:	9100      	str	r1, [sp, #0]
    211e:	f143 0300 	adc.w	r3, r3, #0
    2122:	f7ff fe9b 	bl	1e5c <compare_set>
    2126:	b005      	add	sp, #20
    2128:	bd30      	pop	{r4, r5, pc}
    212a:	462a      	mov	r2, r5
    212c:	e7f1      	b.n	2112 <sys_clock_set_timeout+0x32>
    212e:	bf00      	nop
    2130:	007fffff 	.word	0x007fffff
    2134:	200000c8 	.word	0x200000c8
    2138:	00001d85 	.word	0x00001d85

0000213c <sys_clock_elapsed>:
    213c:	b508      	push	{r3, lr}
    213e:	f7ff fe6b 	bl	1e18 <z_nrf_rtc_timer_read>
    2142:	4b02      	ldr	r3, [pc, #8]	; (214c <sys_clock_elapsed+0x10>)
    2144:	681b      	ldr	r3, [r3, #0]
    2146:	1ac0      	subs	r0, r0, r3
    2148:	bd08      	pop	{r3, pc}
    214a:	bf00      	nop
    214c:	200000c8 	.word	0x200000c8

00002150 <nrf53_errata_42>:
    2150:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    2154:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    2158:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    215c:	2a07      	cmp	r2, #7
    215e:	d105      	bne.n	216c <nrf53_errata_42+0x1c>
    2160:	3b02      	subs	r3, #2
    2162:	2b03      	cmp	r3, #3
    2164:	d802      	bhi.n	216c <nrf53_errata_42+0x1c>
    2166:	4a02      	ldr	r2, [pc, #8]	; (2170 <nrf53_errata_42+0x20>)
    2168:	5cd0      	ldrb	r0, [r2, r3]
    216a:	4770      	bx	lr
    216c:	2000      	movs	r0, #0
    216e:	4770      	bx	lr
    2170:	0000539c 	.word	0x0000539c

00002174 <SystemInit>:
    2174:	b508      	push	{r3, lr}
    2176:	f7ff ffeb 	bl	2150 <nrf53_errata_42>
    217a:	b158      	cbz	r0, 2194 <SystemInit+0x20>
    217c:	4b64      	ldr	r3, [pc, #400]	; (2310 <SystemInit+0x19c>)
    217e:	f8d3 2a20 	ldr.w	r2, [r3, #2592]	; 0xa20
    2182:	b93a      	cbnz	r2, 2194 <SystemInit+0x20>
    2184:	210d      	movs	r1, #13
    2186:	f8c3 1a20 	str.w	r1, [r3, #2592]	; 0xa20
    218a:	2101      	movs	r1, #1
    218c:	f8c3 191c 	str.w	r1, [r3, #2332]	; 0x91c
    2190:	f8c3 291c 	str.w	r2, [r3, #2332]	; 0x91c
    2194:	2200      	movs	r2, #0
    2196:	00d3      	lsls	r3, r2, #3
    2198:	f503 037f 	add.w	r3, r3, #16711680	; 0xff0000
    219c:	f8d3 1300 	ldr.w	r1, [r3, #768]	; 0x300
    21a0:	3101      	adds	r1, #1
    21a2:	d007      	beq.n	21b4 <SystemInit+0x40>
    21a4:	f8d3 1300 	ldr.w	r1, [r3, #768]	; 0x300
    21a8:	3201      	adds	r2, #1
    21aa:	f8d3 3304 	ldr.w	r3, [r3, #772]	; 0x304
    21ae:	2a20      	cmp	r2, #32
    21b0:	600b      	str	r3, [r1, #0]
    21b2:	d1f0      	bne.n	2196 <SystemInit+0x22>
    21b4:	f7ff ffcc 	bl	2150 <nrf53_errata_42>
    21b8:	2800      	cmp	r0, #0
    21ba:	f040 80a0 	bne.w	22fe <SystemInit+0x18a>
    21be:	f7ff ffc7 	bl	2150 <nrf53_errata_42>
    21c2:	b140      	cbz	r0, 21d6 <SystemInit+0x62>
    21c4:	4b53      	ldr	r3, [pc, #332]	; (2314 <SystemInit+0x1a0>)
    21c6:	4a54      	ldr	r2, [pc, #336]	; (2318 <SystemInit+0x1a4>)
    21c8:	f8c3 2530 	str.w	r2, [r3, #1328]	; 0x530
    21cc:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    21d0:	2201      	movs	r2, #1
    21d2:	f8c3 2558 	str.w	r2, [r3, #1368]	; 0x558
    21d6:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    21da:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    21de:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    21e2:	2a07      	cmp	r2, #7
    21e4:	d109      	bne.n	21fa <SystemInit+0x86>
    21e6:	3b02      	subs	r3, #2
    21e8:	2b03      	cmp	r3, #3
    21ea:	d806      	bhi.n	21fa <SystemInit+0x86>
    21ec:	4a4b      	ldr	r2, [pc, #300]	; (231c <SystemInit+0x1a8>)
    21ee:	5cd3      	ldrb	r3, [r2, r3]
    21f0:	b11b      	cbz	r3, 21fa <SystemInit+0x86>
    21f2:	2200      	movs	r2, #0
    21f4:	4b4a      	ldr	r3, [pc, #296]	; (2320 <SystemInit+0x1ac>)
    21f6:	f8c3 254c 	str.w	r2, [r3, #1356]	; 0x54c
    21fa:	f7ff ffa9 	bl	2150 <nrf53_errata_42>
    21fe:	b150      	cbz	r0, 2216 <SystemInit+0xa2>
    2200:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2204:	f8d3 2400 	ldr.w	r2, [r3, #1024]	; 0x400
    2208:	07d1      	lsls	r1, r2, #31
    220a:	bf42      	ittt	mi
    220c:	2200      	movmi	r2, #0
    220e:	f8c3 2114 	strmi.w	r2, [r3, #276]	; 0x114
    2212:	f8c3 2118 	strmi.w	r2, [r3, #280]	; 0x118
    2216:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    221a:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    221e:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    2222:	2a07      	cmp	r2, #7
    2224:	d109      	bne.n	223a <SystemInit+0xc6>
    2226:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    222a:	f8d3 2400 	ldr.w	r2, [r3, #1024]	; 0x400
    222e:	07d2      	lsls	r2, r2, #31
    2230:	bf44      	itt	mi
    2232:	f06f 0201 	mvnmi.w	r2, #1
    2236:	f8c3 2400 	strmi.w	r2, [r3, #1024]	; 0x400
    223a:	f7ff ff89 	bl	2150 <nrf53_errata_42>
    223e:	b118      	cbz	r0, 2248 <SystemInit+0xd4>
    2240:	2265      	movs	r2, #101	; 0x65
    2242:	4b33      	ldr	r3, [pc, #204]	; (2310 <SystemInit+0x19c>)
    2244:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    2248:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    224c:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    2250:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    2254:	2a07      	cmp	r2, #7
    2256:	d116      	bne.n	2286 <SystemInit+0x112>
    2258:	4b31      	ldr	r3, [pc, #196]	; (2320 <SystemInit+0x1ac>)
    225a:	f8d3 3420 	ldr.w	r3, [r3, #1056]	; 0x420
    225e:	2b00      	cmp	r3, #0
    2260:	da11      	bge.n	2286 <SystemInit+0x112>
    2262:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2266:	2203      	movs	r2, #3
    2268:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    226c:	2201      	movs	r2, #1
    226e:	609a      	str	r2, [r3, #8]
    2270:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    2274:	2a00      	cmp	r2, #0
    2276:	d0fb      	beq.n	2270 <SystemInit+0xfc>
    2278:	2200      	movs	r2, #0
    227a:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    227e:	2201      	movs	r2, #1
    2280:	60da      	str	r2, [r3, #12]
    2282:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    2286:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    228a:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    228e:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    2292:	2a07      	cmp	r2, #7
    2294:	d123      	bne.n	22de <SystemInit+0x16a>
    2296:	3b02      	subs	r3, #2
    2298:	2b03      	cmp	r3, #3
    229a:	d802      	bhi.n	22a2 <SystemInit+0x12e>
    229c:	4a21      	ldr	r2, [pc, #132]	; (2324 <SystemInit+0x1b0>)
    229e:	5cd3      	ldrb	r3, [r2, r3]
    22a0:	b1eb      	cbz	r3, 22de <SystemInit+0x16a>
    22a2:	227e      	movs	r2, #126	; 0x7e
    22a4:	4b1a      	ldr	r3, [pc, #104]	; (2310 <SystemInit+0x19c>)
    22a6:	491b      	ldr	r1, [pc, #108]	; (2314 <SystemInit+0x1a0>)
    22a8:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    22ac:	f8c3 293c 	str.w	r2, [r3, #2364]	; 0x93c
    22b0:	237f      	movs	r3, #127	; 0x7f
    22b2:	4a1d      	ldr	r2, [pc, #116]	; (2328 <SystemInit+0x1b4>)
    22b4:	f8c2 3118 	str.w	r3, [r2, #280]	; 0x118
    22b8:	2300      	movs	r3, #0
    22ba:	f8c1 3e04 	str.w	r3, [r1, #3588]	; 0xe04
    22be:	f8c1 3e08 	str.w	r3, [r1, #3592]	; 0xe08
    22c2:	f501 2148 	add.w	r1, r1, #819200	; 0xc8000
    22c6:	f8c1 3110 	str.w	r3, [r1, #272]	; 0x110
    22ca:	f8c2 3124 	str.w	r3, [r2, #292]	; 0x124
    22ce:	f8c2 312c 	str.w	r3, [r2, #300]	; 0x12c
    22d2:	f502 12ff 	add.w	r2, r2, #2088960	; 0x1fe000
    22d6:	f502 5280 	add.w	r2, r2, #4096	; 0x1000
    22da:	f8c2 32a0 	str.w	r3, [r2, #672]	; 0x2a0
    22de:	4a13      	ldr	r2, [pc, #76]	; (232c <SystemInit+0x1b8>)
    22e0:	f8d2 308c 	ldr.w	r3, [r2, #140]	; 0x8c
    22e4:	f443 6340 	orr.w	r3, r3, #3072	; 0xc00
    22e8:	f8c2 308c 	str.w	r3, [r2, #140]	; 0x8c
    22ec:	4a10      	ldr	r2, [pc, #64]	; (2330 <SystemInit+0x1bc>)
    22ee:	4b11      	ldr	r3, [pc, #68]	; (2334 <SystemInit+0x1c0>)
    22f0:	6811      	ldr	r1, [r2, #0]
    22f2:	f8c3 1544 	str.w	r1, [r3, #1348]	; 0x544
    22f6:	69d2      	ldr	r2, [r2, #28]
    22f8:	f8c3 254c 	str.w	r2, [r3, #1356]	; 0x54c
    22fc:	bd08      	pop	{r3, pc}
    22fe:	2229      	movs	r2, #41	; 0x29
    2300:	4b03      	ldr	r3, [pc, #12]	; (2310 <SystemInit+0x19c>)
    2302:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    2306:	2203      	movs	r2, #3
    2308:	f8c3 273c 	str.w	r2, [r3, #1852]	; 0x73c
    230c:	e757      	b.n	21be <SystemInit+0x4a>
    230e:	bf00      	nop
    2310:	50004000 	.word	0x50004000
    2314:	50039000 	.word	0x50039000
    2318:	beef0044 	.word	0xbeef0044
    231c:	00005398 	.word	0x00005398
    2320:	50032000 	.word	0x50032000
    2324:	00005394 	.word	0x00005394
    2328:	50002000 	.word	0x50002000
    232c:	e000ed00 	.word	0xe000ed00
    2330:	00ff8000 	.word	0x00ff8000
    2334:	50006000 	.word	0x50006000

00002338 <nrfx_flag32_alloc>:
    2338:	b530      	push	{r4, r5, lr}
    233a:	6804      	ldr	r4, [r0, #0]
    233c:	b1ac      	cbz	r4, 236a <nrfx_flag32_alloc+0x32>
    233e:	fab4 f384 	clz	r3, r4
    2342:	2201      	movs	r2, #1
    2344:	f1c3 031f 	rsb	r3, r3, #31
    2348:	b2db      	uxtb	r3, r3
    234a:	409a      	lsls	r2, r3
    234c:	ea24 0202 	bic.w	r2, r4, r2
    2350:	e8d0 5fef 	ldaex	r5, [r0]
    2354:	42a5      	cmp	r5, r4
    2356:	d104      	bne.n	2362 <nrfx_flag32_alloc+0x2a>
    2358:	e8c0 2fec 	stlex	ip, r2, [r0]
    235c:	f1bc 0f00 	cmp.w	ip, #0
    2360:	d1f6      	bne.n	2350 <nrfx_flag32_alloc+0x18>
    2362:	d1ea      	bne.n	233a <nrfx_flag32_alloc+0x2>
    2364:	4802      	ldr	r0, [pc, #8]	; (2370 <nrfx_flag32_alloc+0x38>)
    2366:	700b      	strb	r3, [r1, #0]
    2368:	bd30      	pop	{r4, r5, pc}
    236a:	4802      	ldr	r0, [pc, #8]	; (2374 <nrfx_flag32_alloc+0x3c>)
    236c:	e7fc      	b.n	2368 <nrfx_flag32_alloc+0x30>
    236e:	bf00      	nop
    2370:	0bad0000 	.word	0x0bad0000
    2374:	0bad0002 	.word	0x0bad0002

00002378 <nrfx_flag32_free>:
    2378:	b510      	push	{r4, lr}
    237a:	6803      	ldr	r3, [r0, #0]
    237c:	40cb      	lsrs	r3, r1
    237e:	07db      	lsls	r3, r3, #31
    2380:	d410      	bmi.n	23a4 <nrfx_flag32_free+0x2c>
    2382:	2301      	movs	r3, #1
    2384:	408b      	lsls	r3, r1
    2386:	6802      	ldr	r2, [r0, #0]
    2388:	ea43 0102 	orr.w	r1, r3, r2
    238c:	e8d0 4fef 	ldaex	r4, [r0]
    2390:	4294      	cmp	r4, r2
    2392:	d104      	bne.n	239e <nrfx_flag32_free+0x26>
    2394:	e8c0 1fec 	stlex	ip, r1, [r0]
    2398:	f1bc 0f00 	cmp.w	ip, #0
    239c:	d1f6      	bne.n	238c <nrfx_flag32_free+0x14>
    239e:	d1f2      	bne.n	2386 <nrfx_flag32_free+0xe>
    23a0:	4801      	ldr	r0, [pc, #4]	; (23a8 <nrfx_flag32_free+0x30>)
    23a2:	bd10      	pop	{r4, pc}
    23a4:	4801      	ldr	r0, [pc, #4]	; (23ac <nrfx_flag32_free+0x34>)
    23a6:	e7fc      	b.n	23a2 <nrfx_flag32_free+0x2a>
    23a8:	0bad0000 	.word	0x0bad0000
    23ac:	0bad0004 	.word	0x0bad0004

000023b0 <nrfx_gppi_channels_enable>:
    23b0:	4b01      	ldr	r3, [pc, #4]	; (23b8 <nrfx_gppi_channels_enable+0x8>)
    23b2:	f8c3 0504 	str.w	r0, [r3, #1284]	; 0x504
    23b6:	4770      	bx	lr
    23b8:	50017000 	.word	0x50017000

000023bc <nrfx_clock_init>:
    23bc:	4b04      	ldr	r3, [pc, #16]	; (23d0 <nrfx_clock_init+0x14>)
    23be:	791a      	ldrb	r2, [r3, #4]
    23c0:	b922      	cbnz	r2, 23cc <nrfx_clock_init+0x10>
    23c2:	2201      	movs	r2, #1
    23c4:	6018      	str	r0, [r3, #0]
    23c6:	711a      	strb	r2, [r3, #4]
    23c8:	4802      	ldr	r0, [pc, #8]	; (23d4 <nrfx_clock_init+0x18>)
    23ca:	4770      	bx	lr
    23cc:	4802      	ldr	r0, [pc, #8]	; (23d8 <nrfx_clock_init+0x1c>)
    23ce:	4770      	bx	lr
    23d0:	200003b8 	.word	0x200003b8
    23d4:	0bad0000 	.word	0x0bad0000
    23d8:	0bad000c 	.word	0x0bad000c

000023dc <nrfx_clock_enable>:
    23dc:	b508      	push	{r3, lr}
    23de:	4b0a      	ldr	r3, [pc, #40]	; (2408 <nrfx_clock_enable+0x2c>)
    23e0:	681b      	ldr	r3, [r3, #0]
    23e2:	b133      	cbz	r3, 23f2 <nrfx_clock_enable+0x16>
    23e4:	2005      	movs	r0, #5
    23e6:	f7fe fbd7 	bl	b98 <arch_irq_is_enabled>
    23ea:	b910      	cbnz	r0, 23f2 <nrfx_clock_enable+0x16>
    23ec:	2005      	movs	r0, #5
    23ee:	f7fe fbc5 	bl	b7c <arch_irq_enable>
    23f2:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    23f6:	2201      	movs	r2, #1
    23f8:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    23fc:	f8c3 2514 	str.w	r2, [r3, #1300]	; 0x514
    2400:	f8c3 2580 	str.w	r2, [r3, #1408]	; 0x580
    2404:	bd08      	pop	{r3, pc}
    2406:	bf00      	nop
    2408:	200003b8 	.word	0x200003b8

0000240c <nrfx_clock_start>:
    240c:	b510      	push	{r4, lr}
    240e:	2803      	cmp	r0, #3
    2410:	d845      	bhi.n	249e <nrfx_clock_start+0x92>
    2412:	e8df f000 	tbb	[pc, r0]
    2416:	0218      	.short	0x0218
    2418:	4f55      	.short	0x4f55
    241a:	2200      	movs	r2, #0
    241c:	f44f 7380 	mov.w	r3, #256	; 0x100
    2420:	2101      	movs	r1, #1
    2422:	2000      	movs	r0, #0
    2424:	f103 2350 	add.w	r3, r3, #1342197760	; 0x50005000
    2428:	6018      	str	r0, [r3, #0]
    242a:	681c      	ldr	r4, [r3, #0]
    242c:	2401      	movs	r4, #1
    242e:	f102 2250 	add.w	r2, r2, #1342197760	; 0x50005000
    2432:	6014      	str	r4, [r2, #0]
    2434:	4a28      	ldr	r2, [pc, #160]	; (24d8 <nrfx_clock_start+0xcc>)
    2436:	6812      	ldr	r2, [r2, #0]
    2438:	2a00      	cmp	r2, #0
    243a:	d047      	beq.n	24cc <nrfx_clock_start+0xc0>
    243c:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2440:	f8c3 1304 	str.w	r1, [r3, #772]	; 0x304
    2444:	e02b      	b.n	249e <nrfx_clock_start+0x92>
    2446:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    244a:	f8d3 1418 	ldr.w	r1, [r3, #1048]	; 0x418
    244e:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    2452:	03c9      	lsls	r1, r1, #15
    2454:	d512      	bpl.n	247c <nrfx_clock_start+0x70>
    2456:	f002 0303 	and.w	r3, r2, #3
    245a:	2b02      	cmp	r3, #2
    245c:	d005      	beq.n	246a <nrfx_clock_start+0x5e>
    245e:	2b01      	cmp	r3, #1
    2460:	d002      	beq.n	2468 <nrfx_clock_start+0x5c>
    2462:	2000      	movs	r0, #0
    2464:	f002 f925 	bl	46b2 <clock_stop>
    2468:	2301      	movs	r3, #1
    246a:	f04f 2250 	mov.w	r2, #1342197760	; 0x50005000
    246e:	2102      	movs	r1, #2
    2470:	f8c2 3518 	str.w	r3, [r2, #1304]	; 0x518
    2474:	2208      	movs	r2, #8
    2476:	f44f 7382 	mov.w	r3, #260	; 0x104
    247a:	e7d2      	b.n	2422 <nrfx_clock_start+0x16>
    247c:	f8d3 2414 	ldr.w	r2, [r3, #1044]	; 0x414
    2480:	07d2      	lsls	r2, r2, #31
    2482:	d5f1      	bpl.n	2468 <nrfx_clock_start+0x5c>
    2484:	f8d3 241c 	ldr.w	r2, [r3, #1052]	; 0x41c
    2488:	f002 0203 	and.w	r2, r2, #3
    248c:	3a01      	subs	r2, #1
    248e:	2a01      	cmp	r2, #1
    2490:	d8e7      	bhi.n	2462 <nrfx_clock_start+0x56>
    2492:	4a11      	ldr	r2, [pc, #68]	; (24d8 <nrfx_clock_start+0xcc>)
    2494:	6812      	ldr	r2, [r2, #0]
    2496:	b11a      	cbz	r2, 24a0 <nrfx_clock_start+0x94>
    2498:	2202      	movs	r2, #2
    249a:	f8c3 2304 	str.w	r2, [r3, #772]	; 0x304
    249e:	bd10      	pop	{r4, pc}
    24a0:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    24a4:	2a00      	cmp	r2, #0
    24a6:	d0fb      	beq.n	24a0 <nrfx_clock_start+0x94>
    24a8:	2200      	movs	r2, #0
    24aa:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    24ae:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    24b2:	e7f4      	b.n	249e <nrfx_clock_start+0x92>
    24b4:	2218      	movs	r2, #24
    24b6:	f44f 7390 	mov.w	r3, #288	; 0x120
    24ba:	f44f 7180 	mov.w	r1, #256	; 0x100
    24be:	e7b0      	b.n	2422 <nrfx_clock_start+0x16>
    24c0:	2220      	movs	r2, #32
    24c2:	f44f 7392 	mov.w	r3, #292	; 0x124
    24c6:	f44f 7100 	mov.w	r1, #512	; 0x200
    24ca:	e7aa      	b.n	2422 <nrfx_clock_start+0x16>
    24cc:	681a      	ldr	r2, [r3, #0]
    24ce:	2a00      	cmp	r2, #0
    24d0:	d0fc      	beq.n	24cc <nrfx_clock_start+0xc0>
    24d2:	6018      	str	r0, [r3, #0]
    24d4:	681b      	ldr	r3, [r3, #0]
    24d6:	e7e2      	b.n	249e <nrfx_clock_start+0x92>
    24d8:	200003b8 	.word	0x200003b8

000024dc <nrfx_power_clock_irq_handler>:
    24dc:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    24e0:	b510      	push	{r4, lr}
    24e2:	f8d3 2100 	ldr.w	r2, [r3, #256]	; 0x100
    24e6:	b152      	cbz	r2, 24fe <nrfx_power_clock_irq_handler+0x22>
    24e8:	2000      	movs	r0, #0
    24ea:	f8c3 0100 	str.w	r0, [r3, #256]	; 0x100
    24ee:	f8d3 2100 	ldr.w	r2, [r3, #256]	; 0x100
    24f2:	2201      	movs	r2, #1
    24f4:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    24f8:	4b23      	ldr	r3, [pc, #140]	; (2588 <nrfx_power_clock_irq_handler+0xac>)
    24fa:	681b      	ldr	r3, [r3, #0]
    24fc:	4798      	blx	r3
    24fe:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2502:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    2506:	b182      	cbz	r2, 252a <nrfx_power_clock_irq_handler+0x4e>
    2508:	2200      	movs	r2, #0
    250a:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    250e:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    2512:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    2516:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    251a:	2102      	movs	r1, #2
    251c:	f002 0203 	and.w	r2, r2, #3
    2520:	2a01      	cmp	r2, #1
    2522:	d128      	bne.n	2576 <nrfx_power_clock_irq_handler+0x9a>
    2524:	f8c3 1518 	str.w	r1, [r3, #1304]	; 0x518
    2528:	609a      	str	r2, [r3, #8]
    252a:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    252e:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    2532:	b162      	cbz	r2, 254e <nrfx_power_clock_irq_handler+0x72>
    2534:	2200      	movs	r2, #0
    2536:	f8c3 2120 	str.w	r2, [r3, #288]	; 0x120
    253a:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    253e:	f44f 7280 	mov.w	r2, #256	; 0x100
    2542:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    2546:	4b10      	ldr	r3, [pc, #64]	; (2588 <nrfx_power_clock_irq_handler+0xac>)
    2548:	2005      	movs	r0, #5
    254a:	681b      	ldr	r3, [r3, #0]
    254c:	4798      	blx	r3
    254e:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2552:	f8d3 2124 	ldr.w	r2, [r3, #292]	; 0x124
    2556:	b1aa      	cbz	r2, 2584 <nrfx_power_clock_irq_handler+0xa8>
    2558:	2200      	movs	r2, #0
    255a:	f8c3 2124 	str.w	r2, [r3, #292]	; 0x124
    255e:	f8d3 2124 	ldr.w	r2, [r3, #292]	; 0x124
    2562:	f44f 7200 	mov.w	r2, #512	; 0x200
    2566:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    256a:	4b07      	ldr	r3, [pc, #28]	; (2588 <nrfx_power_clock_irq_handler+0xac>)
    256c:	2006      	movs	r0, #6
    256e:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    2572:	681b      	ldr	r3, [r3, #0]
    2574:	4718      	bx	r3
    2576:	f8c3 1308 	str.w	r1, [r3, #776]	; 0x308
    257a:	4b03      	ldr	r3, [pc, #12]	; (2588 <nrfx_power_clock_irq_handler+0xac>)
    257c:	2001      	movs	r0, #1
    257e:	681b      	ldr	r3, [r3, #0]
    2580:	4798      	blx	r3
    2582:	e7d2      	b.n	252a <nrfx_power_clock_irq_handler+0x4e>
    2584:	bd10      	pop	{r4, pc}
    2586:	bf00      	nop
    2588:	200003b8 	.word	0x200003b8

0000258c <nrfx_dppi_channel_alloc>:
    258c:	4601      	mov	r1, r0
    258e:	4801      	ldr	r0, [pc, #4]	; (2594 <nrfx_dppi_channel_alloc+0x8>)
    2590:	f7ff bed2 	b.w	2338 <nrfx_flag32_alloc>
    2594:	20000018 	.word	0x20000018

00002598 <nrf_gpio_pin_port_decode>:
    2598:	6803      	ldr	r3, [r0, #0]
    259a:	f003 021f 	and.w	r2, r3, #31
    259e:	095b      	lsrs	r3, r3, #5
    25a0:	6002      	str	r2, [r0, #0]
    25a2:	d004      	beq.n	25ae <nrf_gpio_pin_port_decode+0x16>
    25a4:	2b01      	cmp	r3, #1
    25a6:	4803      	ldr	r0, [pc, #12]	; (25b4 <nrf_gpio_pin_port_decode+0x1c>)
    25a8:	bf18      	it	ne
    25aa:	2000      	movne	r0, #0
    25ac:	4770      	bx	lr
    25ae:	4802      	ldr	r0, [pc, #8]	; (25b8 <nrf_gpio_pin_port_decode+0x20>)
    25b0:	4770      	bx	lr
    25b2:	bf00      	nop
    25b4:	50842800 	.word	0x50842800
    25b8:	50842500 	.word	0x50842500

000025bc <get_pin_idx>:
    25bc:	4a03      	ldr	r2, [pc, #12]	; (25cc <get_pin_idx+0x10>)
    25be:	0943      	lsrs	r3, r0, #5
    25c0:	5cd3      	ldrb	r3, [r2, r3]
    25c2:	f000 001f 	and.w	r0, r0, #31
    25c6:	4418      	add	r0, r3
    25c8:	b2c0      	uxtb	r0, r0
    25ca:	4770      	bx	lr
    25cc:	000053a0 	.word	0x000053a0

000025d0 <call_handler.constprop.0>:
    25d0:	b570      	push	{r4, r5, r6, lr}
    25d2:	4605      	mov	r5, r0
    25d4:	f7ff fff2 	bl	25bc <get_pin_idx>
    25d8:	4c0c      	ldr	r4, [pc, #48]	; (260c <call_handler.constprop.0+0x3c>)
    25da:	3008      	adds	r0, #8
    25dc:	f834 3010 	ldrh.w	r3, [r4, r0, lsl #1]
    25e0:	460e      	mov	r6, r1
    25e2:	05da      	lsls	r2, r3, #23
    25e4:	d508      	bpl.n	25f8 <call_handler.constprop.0+0x28>
    25e6:	f3c3 2343 	ubfx	r3, r3, #9, #4
    25ea:	eb04 02c3 	add.w	r2, r4, r3, lsl #3
    25ee:	4628      	mov	r0, r5
    25f0:	f854 3033 	ldr.w	r3, [r4, r3, lsl #3]
    25f4:	6852      	ldr	r2, [r2, #4]
    25f6:	4798      	blx	r3
    25f8:	68a3      	ldr	r3, [r4, #8]
    25fa:	b12b      	cbz	r3, 2608 <call_handler.constprop.0+0x38>
    25fc:	4631      	mov	r1, r6
    25fe:	4628      	mov	r0, r5
    2600:	68e2      	ldr	r2, [r4, #12]
    2602:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    2606:	4718      	bx	r3
    2608:	bd70      	pop	{r4, r5, r6, pc}
    260a:	bf00      	nop
    260c:	2000001c 	.word	0x2000001c

00002610 <pin_te_get.constprop.0>:
    2610:	b508      	push	{r3, lr}
    2612:	f7ff ffd3 	bl	25bc <get_pin_idx>
    2616:	4b03      	ldr	r3, [pc, #12]	; (2624 <pin_te_get.constprop.0+0x14>)
    2618:	3008      	adds	r0, #8
    261a:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    261e:	0b40      	lsrs	r0, r0, #13
    2620:	bd08      	pop	{r3, pc}
    2622:	bf00      	nop
    2624:	2000001c 	.word	0x2000001c

00002628 <pin_is_output.constprop.0>:
    2628:	b508      	push	{r3, lr}
    262a:	f7ff ffc7 	bl	25bc <get_pin_idx>
    262e:	4b03      	ldr	r3, [pc, #12]	; (263c <pin_is_output.constprop.0+0x14>)
    2630:	3008      	adds	r0, #8
    2632:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    2636:	f3c0 0040 	ubfx	r0, r0, #1, #1
    263a:	bd08      	pop	{r3, pc}
    263c:	2000001c 	.word	0x2000001c

00002640 <pin_in_use_by_te.constprop.0>:
    2640:	b508      	push	{r3, lr}
    2642:	f7ff ffbb 	bl	25bc <get_pin_idx>
    2646:	4b03      	ldr	r3, [pc, #12]	; (2654 <pin_in_use_by_te.constprop.0+0x14>)
    2648:	3008      	adds	r0, #8
    264a:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    264e:	f3c0 1040 	ubfx	r0, r0, #5, #1
    2652:	bd08      	pop	{r3, pc}
    2654:	2000001c 	.word	0x2000001c

00002658 <latch_pending_read_and_check>:
    2658:	4603      	mov	r3, r0
    265a:	f011 0001 	ands.w	r0, r1, #1
    265e:	b510      	push	{r4, lr}
    2660:	b2cc      	uxtb	r4, r1
    2662:	d10b      	bne.n	267c <latch_pending_read_and_check+0x24>
    2664:	07a2      	lsls	r2, r4, #30
    2666:	f3c4 0040 	ubfx	r0, r4, #1, #1
    266a:	d50d      	bpl.n	2688 <latch_pending_read_and_check+0x30>
    266c:	4a07      	ldr	r2, [pc, #28]	; (268c <latch_pending_read_and_check+0x34>)
    266e:	6a10      	ldr	r0, [r2, #32]
    2670:	6058      	str	r0, [r3, #4]
    2672:	6210      	str	r0, [r2, #32]
    2674:	3800      	subs	r0, #0
    2676:	bf18      	it	ne
    2678:	2001      	movne	r0, #1
    267a:	e005      	b.n	2688 <latch_pending_read_and_check+0x30>
    267c:	4904      	ldr	r1, [pc, #16]	; (2690 <latch_pending_read_and_check+0x38>)
    267e:	6a0a      	ldr	r2, [r1, #32]
    2680:	601a      	str	r2, [r3, #0]
    2682:	620a      	str	r2, [r1, #32]
    2684:	2a00      	cmp	r2, #0
    2686:	d0ed      	beq.n	2664 <latch_pending_read_and_check+0xc>
    2688:	bd10      	pop	{r4, pc}
    268a:	bf00      	nop
    268c:	50842800 	.word	0x50842800
    2690:	50842500 	.word	0x50842500

00002694 <release_handler.isra.0>:
    2694:	b510      	push	{r4, lr}
    2696:	f7ff ff91 	bl	25bc <get_pin_idx>
    269a:	4a12      	ldr	r2, [pc, #72]	; (26e4 <release_handler.isra.0+0x50>)
    269c:	3008      	adds	r0, #8
    269e:	f832 3010 	ldrh.w	r3, [r2, r0, lsl #1]
    26a2:	05d9      	lsls	r1, r3, #23
    26a4:	d51c      	bpl.n	26e0 <release_handler.isra.0+0x4c>
    26a6:	f3c3 2143 	ubfx	r1, r3, #9, #4
    26aa:	f423 53f8 	bic.w	r3, r3, #7936	; 0x1f00
    26ae:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    26b2:	2000      	movs	r0, #0
    26b4:	f102 040e 	add.w	r4, r2, #14
    26b8:	f834 3f02 	ldrh.w	r3, [r4, #2]!
    26bc:	f413 7f80 	tst.w	r3, #256	; 0x100
    26c0:	d003      	beq.n	26ca <release_handler.isra.0+0x36>
    26c2:	f3c3 2343 	ubfx	r3, r3, #9, #4
    26c6:	4299      	cmp	r1, r3
    26c8:	d00a      	beq.n	26e0 <release_handler.isra.0+0x4c>
    26ca:	3001      	adds	r0, #1
    26cc:	2830      	cmp	r0, #48	; 0x30
    26ce:	d1f3      	bne.n	26b8 <release_handler.isra.0+0x24>
    26d0:	2300      	movs	r3, #0
    26d2:	f842 3031 	str.w	r3, [r2, r1, lsl #3]
    26d6:	4804      	ldr	r0, [pc, #16]	; (26e8 <release_handler.isra.0+0x54>)
    26d8:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    26dc:	f7ff be4c 	b.w	2378 <nrfx_flag32_free>
    26e0:	bd10      	pop	{r4, pc}
    26e2:	bf00      	nop
    26e4:	2000001c 	.word	0x2000001c
    26e8:	20000094 	.word	0x20000094

000026ec <__nrfy_internal_gpiote_events_process.constprop.0>:
    26ec:	b5f0      	push	{r4, r5, r6, r7, lr}
    26ee:	4605      	mov	r5, r0
    26f0:	2000      	movs	r0, #0
    26f2:	2601      	movs	r6, #1
    26f4:	4604      	mov	r4, r0
    26f6:	4607      	mov	r7, r0
    26f8:	428c      	cmp	r4, r1
    26fa:	d10b      	bne.n	2714 <__nrfy_internal_gpiote_events_process.constprop.0+0x28>
    26fc:	4b11      	ldr	r3, [pc, #68]	; (2744 <__nrfy_internal_gpiote_events_process.constprop.0+0x58>)
    26fe:	f8d3 217c 	ldr.w	r2, [r3, #380]	; 0x17c
    2702:	b132      	cbz	r2, 2712 <__nrfy_internal_gpiote_events_process.constprop.0+0x26>
    2704:	2200      	movs	r2, #0
    2706:	f8c3 217c 	str.w	r2, [r3, #380]	; 0x17c
    270a:	f8d3 317c 	ldr.w	r3, [r3, #380]	; 0x17c
    270e:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    2712:	bdf0      	pop	{r4, r5, r6, r7, pc}
    2714:	b2e3      	uxtb	r3, r4
    2716:	009b      	lsls	r3, r3, #2
    2718:	f503 7280 	add.w	r2, r3, #256	; 0x100
    271c:	089b      	lsrs	r3, r3, #2
    271e:	fa06 f303 	lsl.w	r3, r6, r3
    2722:	421d      	tst	r5, r3
    2724:	d00b      	beq.n	273e <__nrfy_internal_gpiote_events_process.constprop.0+0x52>
    2726:	f102 42a0 	add.w	r2, r2, #1342177280	; 0x50000000
    272a:	f502 4250 	add.w	r2, r2, #53248	; 0xd000
    272e:	f8d2 c000 	ldr.w	ip, [r2]
    2732:	f1bc 0f00 	cmp.w	ip, #0
    2736:	d002      	beq.n	273e <__nrfy_internal_gpiote_events_process.constprop.0+0x52>
    2738:	6017      	str	r7, [r2, #0]
    273a:	6812      	ldr	r2, [r2, #0]
    273c:	4318      	orrs	r0, r3
    273e:	3401      	adds	r4, #1
    2740:	e7da      	b.n	26f8 <__nrfy_internal_gpiote_events_process.constprop.0+0xc>
    2742:	bf00      	nop
    2744:	5000d000 	.word	0x5000d000

00002748 <pin_uninit>:
    2748:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    274a:	4606      	mov	r6, r0
    274c:	4608      	mov	r0, r1
    274e:	f7ff ff35 	bl	25bc <get_pin_idx>
    2752:	4f1a      	ldr	r7, [pc, #104]	; (27bc <pin_uninit+0x74>)
    2754:	f100 0508 	add.w	r5, r0, #8
    2758:	f837 3015 	ldrh.w	r3, [r7, r5, lsl #1]
    275c:	460c      	mov	r4, r1
    275e:	07db      	lsls	r3, r3, #31
    2760:	d52a      	bpl.n	27b8 <pin_uninit+0x70>
    2762:	4630      	mov	r0, r6
    2764:	f002 f8b0 	bl	48c8 <pin_trigger_disable>
    2768:	4620      	mov	r0, r4
    276a:	f7ff ff69 	bl	2640 <pin_in_use_by_te.constprop.0>
    276e:	b158      	cbz	r0, 2788 <pin_uninit+0x40>
    2770:	4620      	mov	r0, r4
    2772:	f7ff ff4d 	bl	2610 <pin_te_get.constprop.0>
    2776:	2200      	movs	r2, #0
    2778:	6831      	ldr	r1, [r6, #0]
    277a:	b200      	sxth	r0, r0
    277c:	eb01 0380 	add.w	r3, r1, r0, lsl #2
    2780:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    2784:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    2788:	4620      	mov	r0, r4
    278a:	f7ff ff83 	bl	2694 <release_handler.isra.0>
    278e:	2300      	movs	r3, #0
    2790:	a801      	add	r0, sp, #4
    2792:	f827 3015 	strh.w	r3, [r7, r5, lsl #1]
    2796:	9401      	str	r4, [sp, #4]
    2798:	f7ff fefe 	bl	2598 <nrf_gpio_pin_port_decode>
    279c:	9b01      	ldr	r3, [sp, #4]
    279e:	eb00 0083 	add.w	r0, r0, r3, lsl #2
    27a2:	f8d0 2200 	ldr.w	r2, [r0, #512]	; 0x200
    27a6:	4b06      	ldr	r3, [pc, #24]	; (27c0 <pin_uninit+0x78>)
    27a8:	4013      	ands	r3, r2
    27aa:	f043 0302 	orr.w	r3, r3, #2
    27ae:	f8c0 3200 	str.w	r3, [r0, #512]	; 0x200
    27b2:	4804      	ldr	r0, [pc, #16]	; (27c4 <pin_uninit+0x7c>)
    27b4:	b003      	add	sp, #12
    27b6:	bdf0      	pop	{r4, r5, r6, r7, pc}
    27b8:	4803      	ldr	r0, [pc, #12]	; (27c8 <pin_uninit+0x80>)
    27ba:	e7fb      	b.n	27b4 <pin_uninit+0x6c>
    27bc:	2000001c 	.word	0x2000001c
    27c0:	fffcf0f0 	.word	0xfffcf0f0
    27c4:	0bad0000 	.word	0x0bad0000
    27c8:	0bad0004 	.word	0x0bad0004

000027cc <nrfx_gpiote_input_configure>:
    27cc:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    27d0:	4616      	mov	r6, r2
    27d2:	4680      	mov	r8, r0
    27d4:	b085      	sub	sp, #20
    27d6:	4608      	mov	r0, r1
    27d8:	f7ff fef0 	bl	25bc <get_pin_idx>
    27dc:	460d      	mov	r5, r1
    27de:	6831      	ldr	r1, [r6, #0]
    27e0:	4604      	mov	r4, r0
    27e2:	b309      	cbz	r1, 2828 <nrfx_gpiote_input_configure+0x5c>
    27e4:	4628      	mov	r0, r5
    27e6:	f7ff ff1f 	bl	2628 <pin_is_output.constprop.0>
    27ea:	b118      	cbz	r0, 27f4 <nrfx_gpiote_input_configure+0x28>
    27ec:	4628      	mov	r0, r5
    27ee:	f7ff ff27 	bl	2640 <pin_in_use_by_te.constprop.0>
    27f2:	bb10      	cbnz	r0, 283a <nrfx_gpiote_input_configure+0x6e>
    27f4:	2300      	movs	r3, #0
    27f6:	f10d 020f 	add.w	r2, sp, #15
    27fa:	e9cd 3300 	strd	r3, r3, [sp]
    27fe:	f88d 300e 	strb.w	r3, [sp, #14]
    2802:	f88d 300f 	strb.w	r3, [sp, #15]
    2806:	4628      	mov	r0, r5
    2808:	460b      	mov	r3, r1
    280a:	f10d 010e 	add.w	r1, sp, #14
    280e:	f002 f803 	bl	4818 <nrf_gpio_reconfigure>
    2812:	4a48      	ldr	r2, [pc, #288]	; (2934 <nrfx_gpiote_input_configure+0x168>)
    2814:	f104 0108 	add.w	r1, r4, #8
    2818:	f832 3011 	ldrh.w	r3, [r2, r1, lsl #1]
    281c:	f023 0302 	bic.w	r3, r3, #2
    2820:	f043 0301 	orr.w	r3, r3, #1
    2824:	f822 3011 	strh.w	r3, [r2, r1, lsl #1]
    2828:	6873      	ldr	r3, [r6, #4]
    282a:	b37b      	cbz	r3, 288c <nrfx_gpiote_input_configure+0xc0>
    282c:	4628      	mov	r0, r5
    282e:	781f      	ldrb	r7, [r3, #0]
    2830:	6859      	ldr	r1, [r3, #4]
    2832:	f7ff fef9 	bl	2628 <pin_is_output.constprop.0>
    2836:	b110      	cbz	r0, 283e <nrfx_gpiote_input_configure+0x72>
    2838:	b1e9      	cbz	r1, 2876 <nrfx_gpiote_input_configure+0xaa>
    283a:	483f      	ldr	r0, [pc, #252]	; (2938 <nrfx_gpiote_input_configure+0x16c>)
    283c:	e029      	b.n	2892 <nrfx_gpiote_input_configure+0xc6>
    283e:	4a3d      	ldr	r2, [pc, #244]	; (2934 <nrfx_gpiote_input_configure+0x168>)
    2840:	f104 0008 	add.w	r0, r4, #8
    2844:	f832 3010 	ldrh.w	r3, [r2, r0, lsl #1]
    2848:	f023 0320 	bic.w	r3, r3, #32
    284c:	04db      	lsls	r3, r3, #19
    284e:	0cdb      	lsrs	r3, r3, #19
    2850:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    2854:	b179      	cbz	r1, 2876 <nrfx_gpiote_input_configure+0xaa>
    2856:	2f03      	cmp	r7, #3
    2858:	d8ef      	bhi.n	283a <nrfx_gpiote_input_configure+0x6e>
    285a:	6871      	ldr	r1, [r6, #4]
    285c:	f8d1 e004 	ldr.w	lr, [r1, #4]
    2860:	f8d8 1000 	ldr.w	r1, [r8]
    2864:	f89e c000 	ldrb.w	ip, [lr]
    2868:	eb01 018c 	add.w	r1, r1, ip, lsl #2
    286c:	b9a7      	cbnz	r7, 2898 <nrfx_gpiote_input_configure+0xcc>
    286e:	f8c1 7510 	str.w	r7, [r1, #1296]	; 0x510
    2872:	f8c1 7510 	str.w	r7, [r1, #1296]	; 0x510
    2876:	4a2f      	ldr	r2, [pc, #188]	; (2934 <nrfx_gpiote_input_configure+0x168>)
    2878:	f104 0108 	add.w	r1, r4, #8
    287c:	f832 3011 	ldrh.w	r3, [r2, r1, lsl #1]
    2880:	f023 031c 	bic.w	r3, r3, #28
    2884:	ea43 0387 	orr.w	r3, r3, r7, lsl #2
    2888:	f822 3011 	strh.w	r3, [r2, r1, lsl #1]
    288c:	68b3      	ldr	r3, [r6, #8]
    288e:	bb3b      	cbnz	r3, 28e0 <nrfx_gpiote_input_configure+0x114>
    2890:	482a      	ldr	r0, [pc, #168]	; (293c <nrfx_gpiote_input_configure+0x170>)
    2892:	b005      	add	sp, #20
    2894:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    2898:	f8d1 e510 	ldr.w	lr, [r1, #1296]	; 0x510
    289c:	ea43 334c 	orr.w	r3, r3, ip, lsl #13
    28a0:	f02e 0e03 	bic.w	lr, lr, #3
    28a4:	f8c1 e510 	str.w	lr, [r1, #1296]	; 0x510
    28a8:	f8d8 1000 	ldr.w	r1, [r8]
    28ac:	f043 0320 	orr.w	r3, r3, #32
    28b0:	eb01 0e8c 	add.w	lr, r1, ip, lsl #2
    28b4:	f8de 1510 	ldr.w	r1, [lr, #1296]	; 0x510
    28b8:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    28bc:	f421 314f 	bic.w	r1, r1, #211968	; 0x33c00
    28c0:	f421 7140 	bic.w	r1, r1, #768	; 0x300
    28c4:	f8ce 1510 	str.w	r1, [lr, #1296]	; 0x510
    28c8:	0229      	lsls	r1, r5, #8
    28ca:	f8de 8510 	ldr.w	r8, [lr, #1296]	; 0x510
    28ce:	f401 517c 	and.w	r1, r1, #16128	; 0x3f00
    28d2:	ea41 4107 	orr.w	r1, r1, r7, lsl #16
    28d6:	ea41 0108 	orr.w	r1, r1, r8
    28da:	f8ce 1510 	str.w	r1, [lr, #1296]	; 0x510
    28de:	e7ca      	b.n	2876 <nrfx_gpiote_input_configure+0xaa>
    28e0:	4628      	mov	r0, r5
    28e2:	e9d3 6700 	ldrd	r6, r7, [r3]
    28e6:	f7ff fed5 	bl	2694 <release_handler.isra.0>
    28ea:	2e00      	cmp	r6, #0
    28ec:	d0d0      	beq.n	2890 <nrfx_gpiote_input_configure+0xc4>
    28ee:	4d11      	ldr	r5, [pc, #68]	; (2934 <nrfx_gpiote_input_configure+0x168>)
    28f0:	e9d5 2300 	ldrd	r2, r3, [r5]
    28f4:	4296      	cmp	r6, r2
    28f6:	d103      	bne.n	2900 <nrfx_gpiote_input_configure+0x134>
    28f8:	429f      	cmp	r7, r3
    28fa:	d101      	bne.n	2900 <nrfx_gpiote_input_configure+0x134>
    28fc:	2200      	movs	r2, #0
    28fe:	e009      	b.n	2914 <nrfx_gpiote_input_configure+0x148>
    2900:	480f      	ldr	r0, [pc, #60]	; (2940 <nrfx_gpiote_input_configure+0x174>)
    2902:	f10d 010f 	add.w	r1, sp, #15
    2906:	f7ff fd17 	bl	2338 <nrfx_flag32_alloc>
    290a:	4b0c      	ldr	r3, [pc, #48]	; (293c <nrfx_gpiote_input_configure+0x170>)
    290c:	4298      	cmp	r0, r3
    290e:	d1c0      	bne.n	2892 <nrfx_gpiote_input_configure+0xc6>
    2910:	f89d 200f 	ldrb.w	r2, [sp, #15]
    2914:	eb05 03c2 	add.w	r3, r5, r2, lsl #3
    2918:	3408      	adds	r4, #8
    291a:	605f      	str	r7, [r3, #4]
    291c:	f835 3014 	ldrh.w	r3, [r5, r4, lsl #1]
    2920:	f845 6032 	str.w	r6, [r5, r2, lsl #3]
    2924:	ea43 2342 	orr.w	r3, r3, r2, lsl #9
    2928:	f443 7380 	orr.w	r3, r3, #256	; 0x100
    292c:	f825 3014 	strh.w	r3, [r5, r4, lsl #1]
    2930:	e7ae      	b.n	2890 <nrfx_gpiote_input_configure+0xc4>
    2932:	bf00      	nop
    2934:	2000001c 	.word	0x2000001c
    2938:	0bad0004 	.word	0x0bad0004
    293c:	0bad0000 	.word	0x0bad0000
    2940:	20000094 	.word	0x20000094

00002944 <nrfx_gpiote_output_configure>:
    2944:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    2948:	460c      	mov	r4, r1
    294a:	4680      	mov	r8, r0
    294c:	b085      	sub	sp, #20
    294e:	4620      	mov	r0, r4
    2950:	4611      	mov	r1, r2
    2952:	461d      	mov	r5, r3
    2954:	f7ff fe32 	bl	25bc <get_pin_idx>
    2958:	4606      	mov	r6, r0
    295a:	b329      	cbz	r1, 29a8 <nrfx_gpiote_output_configure+0x64>
    295c:	4620      	mov	r0, r4
    295e:	f7ff fe63 	bl	2628 <pin_is_output.constprop.0>
    2962:	b918      	cbnz	r0, 296c <nrfx_gpiote_output_configure+0x28>
    2964:	4620      	mov	r0, r4
    2966:	f7ff fe6b 	bl	2640 <pin_in_use_by_te.constprop.0>
    296a:	bb18      	cbnz	r0, 29b4 <nrfx_gpiote_output_configure+0x70>
    296c:	4f33      	ldr	r7, [pc, #204]	; (2a3c <nrfx_gpiote_output_configure+0xf8>)
    296e:	f106 0908 	add.w	r9, r6, #8
    2972:	f837 3019 	ldrh.w	r3, [r7, r9, lsl #1]
    2976:	f013 0f1c 	tst.w	r3, #28
    297a:	d002      	beq.n	2982 <nrfx_gpiote_output_configure+0x3e>
    297c:	784b      	ldrb	r3, [r1, #1]
    297e:	2b01      	cmp	r3, #1
    2980:	d018      	beq.n	29b4 <nrfx_gpiote_output_configure+0x70>
    2982:	2301      	movs	r3, #1
    2984:	f88d 300f 	strb.w	r3, [sp, #15]
    2988:	2300      	movs	r3, #0
    298a:	1c4a      	adds	r2, r1, #1
    298c:	e9cd 1300 	strd	r1, r3, [sp]
    2990:	4620      	mov	r0, r4
    2992:	1c8b      	adds	r3, r1, #2
    2994:	f10d 010f 	add.w	r1, sp, #15
    2998:	f001 ff3e 	bl	4818 <nrf_gpio_reconfigure>
    299c:	f837 3019 	ldrh.w	r3, [r7, r9, lsl #1]
    29a0:	f043 0303 	orr.w	r3, r3, #3
    29a4:	f827 3019 	strh.w	r3, [r7, r9, lsl #1]
    29a8:	2d00      	cmp	r5, #0
    29aa:	d044      	beq.n	2a36 <nrfx_gpiote_output_configure+0xf2>
    29ac:	4620      	mov	r0, r4
    29ae:	f7ff fe3b 	bl	2628 <pin_is_output.constprop.0>
    29b2:	b918      	cbnz	r0, 29bc <nrfx_gpiote_output_configure+0x78>
    29b4:	4822      	ldr	r0, [pc, #136]	; (2a40 <nrfx_gpiote_output_configure+0xfc>)
    29b6:	b005      	add	sp, #20
    29b8:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    29bc:	2200      	movs	r2, #0
    29be:	f895 c000 	ldrb.w	ip, [r5]
    29c2:	f8d8 3000 	ldr.w	r3, [r8]
    29c6:	4f1d      	ldr	r7, [pc, #116]	; (2a3c <nrfx_gpiote_output_configure+0xf8>)
    29c8:	eb03 038c 	add.w	r3, r3, ip, lsl #2
    29cc:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    29d0:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    29d4:	f106 0208 	add.w	r2, r6, #8
    29d8:	f837 1012 	ldrh.w	r1, [r7, r2, lsl #1]
    29dc:	ea4f 0e8c 	mov.w	lr, ip, lsl #2
    29e0:	f021 0120 	bic.w	r1, r1, #32
    29e4:	04c9      	lsls	r1, r1, #19
    29e6:	0cc9      	lsrs	r1, r1, #19
    29e8:	f827 1012 	strh.w	r1, [r7, r2, lsl #1]
    29ec:	786e      	ldrb	r6, [r5, #1]
    29ee:	b316      	cbz	r6, 2a36 <nrfx_gpiote_output_configure+0xf2>
    29f0:	f8d8 0000 	ldr.w	r0, [r8]
    29f4:	78ad      	ldrb	r5, [r5, #2]
    29f6:	4470      	add	r0, lr
    29f8:	f8d0 3510 	ldr.w	r3, [r0, #1296]	; 0x510
    29fc:	0436      	lsls	r6, r6, #16
    29fe:	f423 1399 	bic.w	r3, r3, #1253376	; 0x132000
    2a02:	f423 53f8 	bic.w	r3, r3, #7936	; 0x1f00
    2a06:	f8c0 3510 	str.w	r3, [r0, #1296]	; 0x510
    2a0a:	0223      	lsls	r3, r4, #8
    2a0c:	f403 537c 	and.w	r3, r3, #16128	; 0x3f00
    2a10:	f406 3640 	and.w	r6, r6, #196608	; 0x30000
    2a14:	052d      	lsls	r5, r5, #20
    2a16:	f8d0 e510 	ldr.w	lr, [r0, #1296]	; 0x510
    2a1a:	4333      	orrs	r3, r6
    2a1c:	f405 1580 	and.w	r5, r5, #1048576	; 0x100000
    2a20:	432b      	orrs	r3, r5
    2a22:	ea41 314c 	orr.w	r1, r1, ip, lsl #13
    2a26:	ea43 030e 	orr.w	r3, r3, lr
    2a2a:	f041 0120 	orr.w	r1, r1, #32
    2a2e:	f8c0 3510 	str.w	r3, [r0, #1296]	; 0x510
    2a32:	f827 1012 	strh.w	r1, [r7, r2, lsl #1]
    2a36:	4803      	ldr	r0, [pc, #12]	; (2a44 <nrfx_gpiote_output_configure+0x100>)
    2a38:	e7bd      	b.n	29b6 <nrfx_gpiote_output_configure+0x72>
    2a3a:	bf00      	nop
    2a3c:	2000001c 	.word	0x2000001c
    2a40:	0bad0004 	.word	0x0bad0004
    2a44:	0bad0000 	.word	0x0bad0000

00002a48 <nrfx_gpiote_global_callback_set>:
    2a48:	4b01      	ldr	r3, [pc, #4]	; (2a50 <nrfx_gpiote_global_callback_set+0x8>)
    2a4a:	e9c3 1202 	strd	r1, r2, [r3, #8]
    2a4e:	4770      	bx	lr
    2a50:	2000001c 	.word	0x2000001c

00002a54 <nrfx_gpiote_channel_get>:
    2a54:	b510      	push	{r4, lr}
    2a56:	4608      	mov	r0, r1
    2a58:	4614      	mov	r4, r2
    2a5a:	f7ff fdf1 	bl	2640 <pin_in_use_by_te.constprop.0>
    2a5e:	b150      	cbz	r0, 2a76 <nrfx_gpiote_channel_get+0x22>
    2a60:	4608      	mov	r0, r1
    2a62:	f7ff fdab 	bl	25bc <get_pin_idx>
    2a66:	4b05      	ldr	r3, [pc, #20]	; (2a7c <nrfx_gpiote_channel_get+0x28>)
    2a68:	3008      	adds	r0, #8
    2a6a:	f833 3010 	ldrh.w	r3, [r3, r0, lsl #1]
    2a6e:	4804      	ldr	r0, [pc, #16]	; (2a80 <nrfx_gpiote_channel_get+0x2c>)
    2a70:	0b5b      	lsrs	r3, r3, #13
    2a72:	7023      	strb	r3, [r4, #0]
    2a74:	bd10      	pop	{r4, pc}
    2a76:	4803      	ldr	r0, [pc, #12]	; (2a84 <nrfx_gpiote_channel_get+0x30>)
    2a78:	e7fc      	b.n	2a74 <nrfx_gpiote_channel_get+0x20>
    2a7a:	bf00      	nop
    2a7c:	2000001c 	.word	0x2000001c
    2a80:	0bad0000 	.word	0x0bad0000
    2a84:	0bad0004 	.word	0x0bad0004

00002a88 <nrfx_gpiote_init>:
    2a88:	b570      	push	{r4, r5, r6, lr}
    2a8a:	4d15      	ldr	r5, [pc, #84]	; (2ae0 <nrfx_gpiote_init+0x58>)
    2a8c:	4606      	mov	r6, r0
    2a8e:	f895 4080 	ldrb.w	r4, [r5, #128]	; 0x80
    2a92:	bb1c      	cbnz	r4, 2adc <nrfx_gpiote_init+0x54>
    2a94:	4621      	mov	r1, r4
    2a96:	2260      	movs	r2, #96	; 0x60
    2a98:	f105 0010 	add.w	r0, r5, #16
    2a9c:	f002 f857 	bl	4b4e <memset>
    2aa0:	4621      	mov	r1, r4
    2aa2:	6830      	ldr	r0, [r6, #0]
    2aa4:	6f2e      	ldr	r6, [r5, #112]	; 0x70
    2aa6:	428e      	cmp	r6, r1
    2aa8:	d10e      	bne.n	2ac8 <nrfx_gpiote_init+0x40>
    2aaa:	2300      	movs	r3, #0
    2aac:	f8c0 317c 	str.w	r3, [r0, #380]	; 0x17c
    2ab0:	f8d0 317c 	ldr.w	r3, [r0, #380]	; 0x17c
    2ab4:	f340 3007 	sbfx	r0, r0, #12, #8
    2ab8:	f7fe f860 	bl	b7c <arch_irq_enable>
    2abc:	2301      	movs	r3, #1
    2abe:	4809      	ldr	r0, [pc, #36]	; (2ae4 <nrfx_gpiote_init+0x5c>)
    2ac0:	f885 3080 	strb.w	r3, [r5, #128]	; 0x80
    2ac4:	67ab      	str	r3, [r5, #120]	; 0x78
    2ac6:	bd70      	pop	{r4, r5, r6, pc}
    2ac8:	b2cb      	uxtb	r3, r1
    2aca:	009b      	lsls	r3, r3, #2
    2acc:	f503 7280 	add.w	r2, r3, #256	; 0x100
    2ad0:	2b7c      	cmp	r3, #124	; 0x7c
    2ad2:	bf04      	itt	eq
    2ad4:	5084      	streq	r4, [r0, r2]
    2ad6:	5883      	ldreq	r3, [r0, r2]
    2ad8:	3101      	adds	r1, #1
    2ada:	e7e4      	b.n	2aa6 <nrfx_gpiote_init+0x1e>
    2adc:	4802      	ldr	r0, [pc, #8]	; (2ae8 <nrfx_gpiote_init+0x60>)
    2ade:	e7f2      	b.n	2ac6 <nrfx_gpiote_init+0x3e>
    2ae0:	2000001c 	.word	0x2000001c
    2ae4:	0bad0000 	.word	0x0bad0000
    2ae8:	0bad000c 	.word	0x0bad000c

00002aec <nrfx_gpiote_init_check>:
    2aec:	4b03      	ldr	r3, [pc, #12]	; (2afc <nrfx_gpiote_init_check+0x10>)
    2aee:	f893 0080 	ldrb.w	r0, [r3, #128]	; 0x80
    2af2:	3800      	subs	r0, #0
    2af4:	bf18      	it	ne
    2af6:	2001      	movne	r0, #1
    2af8:	4770      	bx	lr
    2afa:	bf00      	nop
    2afc:	2000001c 	.word	0x2000001c

00002b00 <nrfx_gpiote_channel_free>:
    2b00:	4801      	ldr	r0, [pc, #4]	; (2b08 <nrfx_gpiote_channel_free+0x8>)
    2b02:	f7ff bc39 	b.w	2378 <nrfx_flag32_free>
    2b06:	bf00      	nop
    2b08:	20000090 	.word	0x20000090

00002b0c <nrfx_gpiote_channel_alloc>:
    2b0c:	4801      	ldr	r0, [pc, #4]	; (2b14 <nrfx_gpiote_channel_alloc+0x8>)
    2b0e:	f7ff bc13 	b.w	2338 <nrfx_flag32_alloc>
    2b12:	bf00      	nop
    2b14:	20000090 	.word	0x20000090

00002b18 <nrfx_gpiote_trigger_enable>:
    2b18:	b573      	push	{r0, r1, r4, r5, r6, lr}
    2b1a:	6803      	ldr	r3, [r0, #0]
    2b1c:	4616      	mov	r6, r2
    2b1e:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    2b22:	4605      	mov	r5, r0
    2b24:	2a00      	cmp	r2, #0
    2b26:	bfa8      	it	ge
    2b28:	f04f 4200 	movge.w	r2, #2147483648	; 0x80000000
    2b2c:	4608      	mov	r0, r1
    2b2e:	bfa8      	it	ge
    2b30:	f8c3 2304 	strge.w	r2, [r3, #772]	; 0x304
    2b34:	460c      	mov	r4, r1
    2b36:	f7ff fd83 	bl	2640 <pin_in_use_by_te.constprop.0>
    2b3a:	b300      	cbz	r0, 2b7e <nrfx_gpiote_trigger_enable+0x66>
    2b3c:	4608      	mov	r0, r1
    2b3e:	f7ff fd73 	bl	2628 <pin_is_output.constprop.0>
    2b42:	4601      	mov	r1, r0
    2b44:	b9d8      	cbnz	r0, 2b7e <nrfx_gpiote_trigger_enable+0x66>
    2b46:	4620      	mov	r0, r4
    2b48:	f7ff fd62 	bl	2610 <pin_te_get.constprop.0>
    2b4c:	b204      	sxth	r4, r0
    2b4e:	00a4      	lsls	r4, r4, #2
    2b50:	4603      	mov	r3, r0
    2b52:	6828      	ldr	r0, [r5, #0]
    2b54:	f504 7280 	add.w	r2, r4, #256	; 0x100
    2b58:	5081      	str	r1, [r0, r2]
    2b5a:	6829      	ldr	r1, [r5, #0]
    2b5c:	5882      	ldr	r2, [r0, r2]
    2b5e:	4421      	add	r1, r4
    2b60:	f8d1 2510 	ldr.w	r2, [r1, #1296]	; 0x510
    2b64:	f042 0201 	orr.w	r2, r2, #1
    2b68:	f8c1 2510 	str.w	r2, [r1, #1296]	; 0x510
    2b6c:	b12e      	cbz	r6, 2b7a <nrfx_gpiote_trigger_enable+0x62>
    2b6e:	2201      	movs	r2, #1
    2b70:	6829      	ldr	r1, [r5, #0]
    2b72:	fa02 f303 	lsl.w	r3, r2, r3
    2b76:	f8c1 3304 	str.w	r3, [r1, #772]	; 0x304
    2b7a:	b002      	add	sp, #8
    2b7c:	bd70      	pop	{r4, r5, r6, pc}
    2b7e:	4620      	mov	r0, r4
    2b80:	f7ff fd1c 	bl	25bc <get_pin_idx>
    2b84:	4b0e      	ldr	r3, [pc, #56]	; (2bc0 <nrfx_gpiote_trigger_enable+0xa8>)
    2b86:	3008      	adds	r0, #8
    2b88:	f833 3010 	ldrh.w	r3, [r3, r0, lsl #1]
    2b8c:	f3c3 0382 	ubfx	r3, r3, #2, #3
    2b90:	2b04      	cmp	r3, #4
    2b92:	d011      	beq.n	2bb8 <nrfx_gpiote_trigger_enable+0xa0>
    2b94:	2b05      	cmp	r3, #5
    2b96:	d011      	beq.n	2bbc <nrfx_gpiote_trigger_enable+0xa4>
    2b98:	a801      	add	r0, sp, #4
    2b9a:	9401      	str	r4, [sp, #4]
    2b9c:	f7ff fcfc 	bl	2598 <nrf_gpio_pin_port_decode>
    2ba0:	9a01      	ldr	r2, [sp, #4]
    2ba2:	6903      	ldr	r3, [r0, #16]
    2ba4:	40d3      	lsrs	r3, r2
    2ba6:	f003 0301 	and.w	r3, r3, #1
    2baa:	1c99      	adds	r1, r3, #2
    2bac:	4620      	mov	r0, r4
    2bae:	b002      	add	sp, #8
    2bb0:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    2bb4:	f001 be79 	b.w	48aa <nrf_gpio_cfg_sense_set>
    2bb8:	2103      	movs	r1, #3
    2bba:	e7f7      	b.n	2bac <nrfx_gpiote_trigger_enable+0x94>
    2bbc:	2102      	movs	r1, #2
    2bbe:	e7f5      	b.n	2bac <nrfx_gpiote_trigger_enable+0x94>
    2bc0:	2000001c 	.word	0x2000001c

00002bc4 <nrfx_gpiote_0_irq_handler>:
    2bc4:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    2bc8:	4b68      	ldr	r3, [pc, #416]	; (2d6c <nrfx_gpiote_0_irq_handler+0x1a8>)
    2bca:	f8df 81a4 	ldr.w	r8, [pc, #420]	; 2d70 <nrfx_gpiote_0_irq_handler+0x1ac>
    2bce:	f8d3 0304 	ldr.w	r0, [r3, #772]	; 0x304
    2bd2:	f8d8 1070 	ldr.w	r1, [r8, #112]	; 0x70
    2bd6:	b2c0      	uxtb	r0, r0
    2bd8:	b089      	sub	sp, #36	; 0x24
    2bda:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    2bde:	f7ff fd85 	bl	26ec <__nrfy_internal_gpiote_events_process.constprop.0>
    2be2:	1e05      	subs	r5, r0, #0
    2be4:	da2f      	bge.n	2c46 <nrfx_gpiote_0_irq_handler+0x82>
    2be6:	46c2      	mov	sl, r8
    2be8:	2300      	movs	r3, #0
    2bea:	f85a 1f7c 	ldr.w	r1, [sl, #124]!
    2bee:	a806      	add	r0, sp, #24
    2bf0:	e9cd 3306 	strd	r3, r3, [sp, #24]
    2bf4:	f7ff fd30 	bl	2658 <latch_pending_read_and_check>
    2bf8:	f04f 0b00 	mov.w	fp, #0
    2bfc:	4b5d      	ldr	r3, [pc, #372]	; (2d74 <nrfx_gpiote_0_irq_handler+0x1b0>)
    2bfe:	f10d 0918 	add.w	r9, sp, #24
    2c02:	9301      	str	r3, [sp, #4]
    2c04:	9a01      	ldr	r2, [sp, #4]
    2c06:	f812 3b01 	ldrb.w	r3, [r2], #1
    2c0a:	9201      	str	r2, [sp, #4]
    2c0c:	08da      	lsrs	r2, r3, #3
    2c0e:	f81a 2002 	ldrb.w	r2, [sl, r2]
    2c12:	f003 0307 	and.w	r3, r3, #7
    2c16:	fa22 f303 	lsr.w	r3, r2, r3
    2c1a:	07da      	lsls	r2, r3, #31
    2c1c:	d41c      	bmi.n	2c58 <nrfx_gpiote_0_irq_handler+0x94>
    2c1e:	f109 0904 	add.w	r9, r9, #4
    2c22:	f1bb 0f00 	cmp.w	fp, #0
    2c26:	d014      	beq.n	2c52 <nrfx_gpiote_0_irq_handler+0x8e>
    2c28:	f8d8 1070 	ldr.w	r1, [r8, #112]	; 0x70
    2c2c:	f04f 4000 	mov.w	r0, #2147483648	; 0x80000000
    2c30:	f7ff fd5c 	bl	26ec <__nrfy_internal_gpiote_events_process.constprop.0>
    2c34:	f8d8 107c 	ldr.w	r1, [r8, #124]	; 0x7c
    2c38:	a806      	add	r0, sp, #24
    2c3a:	f7ff fd0d 	bl	2658 <latch_pending_read_and_check>
    2c3e:	2800      	cmp	r0, #0
    2c40:	d1da      	bne.n	2bf8 <nrfx_gpiote_0_irq_handler+0x34>
    2c42:	f025 4500 	bic.w	r5, r5, #2147483648	; 0x80000000
    2c46:	2401      	movs	r4, #1
    2c48:	2d00      	cmp	r5, #0
    2c4a:	d176      	bne.n	2d3a <nrfx_gpiote_0_irq_handler+0x176>
    2c4c:	b009      	add	sp, #36	; 0x24
    2c4e:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    2c52:	f04f 0b01 	mov.w	fp, #1
    2c56:	e7d5      	b.n	2c04 <nrfx_gpiote_0_irq_handler+0x40>
    2c58:	4b47      	ldr	r3, [pc, #284]	; (2d78 <nrfx_gpiote_0_irq_handler+0x1b4>)
    2c5a:	445b      	add	r3, fp
    2c5c:	9302      	str	r3, [sp, #8]
    2c5e:	f8d9 1000 	ldr.w	r1, [r9]
    2c62:	2900      	cmp	r1, #0
    2c64:	d0db      	beq.n	2c1e <nrfx_gpiote_0_irq_handler+0x5a>
    2c66:	fa91 f1a1 	rbit	r1, r1
    2c6a:	fab1 f181 	clz	r1, r1
    2c6e:	9b02      	ldr	r3, [sp, #8]
    2c70:	781c      	ldrb	r4, [r3, #0]
    2c72:	ea41 1444 	orr.w	r4, r1, r4, lsl #5
    2c76:	4620      	mov	r0, r4
    2c78:	f7ff fca0 	bl	25bc <get_pin_idx>
    2c7c:	3008      	adds	r0, #8
    2c7e:	f838 7010 	ldrh.w	r7, [r8, r0, lsl #1]
    2c82:	08c8      	lsrs	r0, r1, #3
    2c84:	08bb      	lsrs	r3, r7, #2
    2c86:	9303      	str	r3, [sp, #12]
    2c88:	2301      	movs	r3, #1
    2c8a:	f819 2000 	ldrb.w	r2, [r9, r0]
    2c8e:	f001 0107 	and.w	r1, r1, #7
    2c92:	fa03 f101 	lsl.w	r1, r3, r1
    2c96:	ea22 0201 	bic.w	r2, r2, r1
    2c9a:	f809 2000 	strb.w	r2, [r9, r0]
    2c9e:	a805      	add	r0, sp, #20
    2ca0:	9405      	str	r4, [sp, #20]
    2ca2:	f7ff fc79 	bl	2598 <nrf_gpio_pin_port_decode>
    2ca6:	9a05      	ldr	r2, [sp, #20]
    2ca8:	9b03      	ldr	r3, [sp, #12]
    2caa:	3280      	adds	r2, #128	; 0x80
    2cac:	f850 2022 	ldr.w	r2, [r0, r2, lsl #2]
    2cb0:	f3c7 0682 	ubfx	r6, r7, #2, #3
    2cb4:	075b      	lsls	r3, r3, #29
    2cb6:	4637      	mov	r7, r6
    2cb8:	f3c2 4201 	ubfx	r2, r2, #16, #2
    2cbc:	d522      	bpl.n	2d04 <nrfx_gpiote_0_irq_handler+0x140>
    2cbe:	4620      	mov	r0, r4
    2cc0:	4639      	mov	r1, r7
    2cc2:	b2d6      	uxtb	r6, r2
    2cc4:	f7ff fc84 	bl	25d0 <call_handler.constprop.0>
    2cc8:	a805      	add	r0, sp, #20
    2cca:	9405      	str	r4, [sp, #20]
    2ccc:	f7ff fc64 	bl	2598 <nrf_gpio_pin_port_decode>
    2cd0:	9b05      	ldr	r3, [sp, #20]
    2cd2:	3380      	adds	r3, #128	; 0x80
    2cd4:	f850 3023 	ldr.w	r3, [r0, r3, lsl #2]
    2cd8:	f3c3 4301 	ubfx	r3, r3, #16, #2
    2cdc:	429e      	cmp	r6, r3
    2cde:	d107      	bne.n	2cf0 <nrfx_gpiote_0_irq_handler+0x12c>
    2ce0:	2100      	movs	r1, #0
    2ce2:	4620      	mov	r0, r4
    2ce4:	f001 fde1 	bl	48aa <nrf_gpio_cfg_sense_set>
    2ce8:	4631      	mov	r1, r6
    2cea:	4620      	mov	r0, r4
    2cec:	f001 fddd 	bl	48aa <nrf_gpio_cfg_sense_set>
    2cf0:	a805      	add	r0, sp, #20
    2cf2:	9405      	str	r4, [sp, #20]
    2cf4:	f7ff fc50 	bl	2598 <nrf_gpio_pin_port_decode>
    2cf8:	2201      	movs	r2, #1
    2cfa:	9b05      	ldr	r3, [sp, #20]
    2cfc:	fa02 f303 	lsl.w	r3, r2, r3
    2d00:	6203      	str	r3, [r0, #32]
    2d02:	e7ac      	b.n	2c5e <nrfx_gpiote_0_irq_handler+0x9a>
    2d04:	2a02      	cmp	r2, #2
    2d06:	d10c      	bne.n	2d22 <nrfx_gpiote_0_irq_handler+0x15e>
    2d08:	2103      	movs	r1, #3
    2d0a:	4620      	mov	r0, r4
    2d0c:	f001 fdcd 	bl	48aa <nrf_gpio_cfg_sense_set>
    2d10:	f006 0305 	and.w	r3, r6, #5
    2d14:	2b01      	cmp	r3, #1
    2d16:	d1eb      	bne.n	2cf0 <nrfx_gpiote_0_irq_handler+0x12c>
    2d18:	4639      	mov	r1, r7
    2d1a:	4620      	mov	r0, r4
    2d1c:	f7ff fc58 	bl	25d0 <call_handler.constprop.0>
    2d20:	e7e6      	b.n	2cf0 <nrfx_gpiote_0_irq_handler+0x12c>
    2d22:	2102      	movs	r1, #2
    2d24:	4620      	mov	r0, r4
    2d26:	9203      	str	r2, [sp, #12]
    2d28:	f001 fdbf 	bl	48aa <nrf_gpio_cfg_sense_set>
    2d2c:	2e03      	cmp	r6, #3
    2d2e:	d0f3      	beq.n	2d18 <nrfx_gpiote_0_irq_handler+0x154>
    2d30:	9a03      	ldr	r2, [sp, #12]
    2d32:	2a03      	cmp	r2, #3
    2d34:	d1dc      	bne.n	2cf0 <nrfx_gpiote_0_irq_handler+0x12c>
    2d36:	2e02      	cmp	r6, #2
    2d38:	e7ed      	b.n	2d16 <nrfx_gpiote_0_irq_handler+0x152>
    2d3a:	fa95 f3a5 	rbit	r3, r5
    2d3e:	fab3 f383 	clz	r3, r3
    2d42:	fa04 f203 	lsl.w	r2, r4, r3
    2d46:	009b      	lsls	r3, r3, #2
    2d48:	f103 43a0 	add.w	r3, r3, #1342177280	; 0x50000000
    2d4c:	f503 4350 	add.w	r3, r3, #53248	; 0xd000
    2d50:	f8d3 0510 	ldr.w	r0, [r3, #1296]	; 0x510
    2d54:	f8d3 1510 	ldr.w	r1, [r3, #1296]	; 0x510
    2d58:	f3c0 2005 	ubfx	r0, r0, #8, #6
    2d5c:	f3c1 4101 	ubfx	r1, r1, #16, #2
    2d60:	ea25 0502 	bic.w	r5, r5, r2
    2d64:	f7ff fc34 	bl	25d0 <call_handler.constprop.0>
    2d68:	e76e      	b.n	2c48 <nrfx_gpiote_0_irq_handler+0x84>
    2d6a:	bf00      	nop
    2d6c:	5000d000 	.word	0x5000d000
    2d70:	2000001c 	.word	0x2000001c
    2d74:	000053b0 	.word	0x000053b0
    2d78:	000053b0 	.word	0x000053b0

00002d7c <z_fatal_error>:
    2d7c:	b538      	push	{r3, r4, r5, lr}
    2d7e:	f3ef 8511 	mrs	r5, BASEPRI
    2d82:	2320      	movs	r3, #32
    2d84:	f383 8812 	msr	BASEPRI_MAX, r3
    2d88:	f3bf 8f6f 	isb	sy
    2d8c:	4b06      	ldr	r3, [pc, #24]	; (2da8 <z_fatal_error+0x2c>)
    2d8e:	689c      	ldr	r4, [r3, #8]
    2d90:	f001 fdda 	bl	4948 <k_sys_fatal_error_handler>
    2d94:	f385 8811 	msr	BASEPRI, r5
    2d98:	f3bf 8f6f 	isb	sy
    2d9c:	4620      	mov	r0, r4
    2d9e:	e8bd 4038 	ldmia.w	sp!, {r3, r4, r5, lr}
    2da2:	f7fd be6d 	b.w	a80 <z_impl_k_thread_abort>
    2da6:	bf00      	nop
    2da8:	200003c0 	.word	0x200003c0

00002dac <z_sys_init_run_level>:
    2dac:	b538      	push	{r3, r4, r5, lr}
    2dae:	4b09      	ldr	r3, [pc, #36]	; (2dd4 <z_sys_init_run_level+0x28>)
    2db0:	f853 4020 	ldr.w	r4, [r3, r0, lsl #2]
    2db4:	3001      	adds	r0, #1
    2db6:	f853 5020 	ldr.w	r5, [r3, r0, lsl #2]
    2dba:	42a5      	cmp	r5, r4
    2dbc:	d800      	bhi.n	2dc0 <z_sys_init_run_level+0x14>
    2dbe:	bd38      	pop	{r3, r4, r5, pc}
    2dc0:	6863      	ldr	r3, [r4, #4]
    2dc2:	b123      	cbz	r3, 2dce <z_sys_init_run_level+0x22>
    2dc4:	4620      	mov	r0, r4
    2dc6:	f001 fdc2 	bl	494e <do_device_init>
    2dca:	3408      	adds	r4, #8
    2dcc:	e7f5      	b.n	2dba <z_sys_init_run_level+0xe>
    2dce:	6823      	ldr	r3, [r4, #0]
    2dd0:	4798      	blx	r3
    2dd2:	e7fa      	b.n	2dca <z_sys_init_run_level+0x1e>
    2dd4:	0000503c 	.word	0x0000503c

00002dd8 <bg_thread_main>:
    2dd8:	2201      	movs	r2, #1
    2dda:	b570      	push	{r4, r5, r6, lr}
    2ddc:	4b2a      	ldr	r3, [pc, #168]	; (2e88 <bg_thread_main+0xb0>)
    2dde:	2003      	movs	r0, #3
    2de0:	b086      	sub	sp, #24
    2de2:	701a      	strb	r2, [r3, #0]
    2de4:	f7ff ffe2 	bl	2dac <z_sys_init_run_level>
    2de8:	f000 fe2c 	bl	3a44 <boot_banner>
    2dec:	f001 fdcb 	bl	4986 <z_init_static>
    2df0:	2004      	movs	r0, #4
    2df2:	f7ff ffdb 	bl	2dac <z_sys_init_run_level>
    2df6:	4c25      	ldr	r4, [pc, #148]	; (2e8c <bg_thread_main+0xb4>)
    2df8:	4d25      	ldr	r5, [pc, #148]	; (2e90 <bg_thread_main+0xb8>)
    2dfa:	4626      	mov	r6, r4
    2dfc:	42ae      	cmp	r6, r5
    2dfe:	f104 0430 	add.w	r4, r4, #48	; 0x30
    2e02:	d310      	bcc.n	2e26 <bg_thread_main+0x4e>
    2e04:	f000 fb40 	bl	3488 <k_sched_lock>
    2e08:	4c20      	ldr	r4, [pc, #128]	; (2e8c <bg_thread_main+0xb4>)
    2e0a:	4e22      	ldr	r6, [pc, #136]	; (2e94 <bg_thread_main+0xbc>)
    2e0c:	42ac      	cmp	r4, r5
    2e0e:	d326      	bcc.n	2e5e <bg_thread_main+0x86>
    2e10:	f000 fb4e 	bl	34b0 <k_sched_unlock>
    2e14:	f7fd fb1c 	bl	450 <main>
    2e18:	4a1f      	ldr	r2, [pc, #124]	; (2e98 <bg_thread_main+0xc0>)
    2e1a:	7b13      	ldrb	r3, [r2, #12]
    2e1c:	f023 0301 	bic.w	r3, r3, #1
    2e20:	7313      	strb	r3, [r2, #12]
    2e22:	b006      	add	sp, #24
    2e24:	bd70      	pop	{r4, r5, r6, pc}
    2e26:	f854 3c0c 	ldr.w	r3, [r4, #-12]
    2e2a:	9305      	str	r3, [sp, #20]
    2e2c:	f854 3c10 	ldr.w	r3, [r4, #-16]
    2e30:	9304      	str	r3, [sp, #16]
    2e32:	f854 3c14 	ldr.w	r3, [r4, #-20]
    2e36:	9303      	str	r3, [sp, #12]
    2e38:	f854 3c18 	ldr.w	r3, [r4, #-24]
    2e3c:	9302      	str	r3, [sp, #8]
    2e3e:	f854 3c1c 	ldr.w	r3, [r4, #-28]
    2e42:	9301      	str	r3, [sp, #4]
    2e44:	f854 3c20 	ldr.w	r3, [r4, #-32]
    2e48:	9300      	str	r3, [sp, #0]
    2e4a:	e954 230a 	ldrd	r2, r3, [r4, #-40]	; 0x28
    2e4e:	e954 010c 	ldrd	r0, r1, [r4, #-48]	; 0x30
    2e52:	f000 f92b 	bl	30ac <z_setup_new_thread>
    2e56:	f854 3c30 	ldr.w	r3, [r4, #-48]
    2e5a:	655e      	str	r6, [r3, #84]	; 0x54
    2e5c:	e7cd      	b.n	2dfa <bg_thread_main+0x22>
    2e5e:	e9d4 230a 	ldrd	r2, r3, [r4, #40]	; 0x28
    2e62:	f1b3 3fff 	cmp.w	r3, #4294967295	; 0xffffffff
    2e66:	bf08      	it	eq
    2e68:	f1b2 3fff 	cmpeq.w	r2, #4294967295	; 0xffffffff
    2e6c:	d005      	beq.n	2e7a <bg_thread_main+0xa2>
    2e6e:	ea52 0103 	orrs.w	r1, r2, r3
    2e72:	6820      	ldr	r0, [r4, #0]
    2e74:	d103      	bne.n	2e7e <bg_thread_main+0xa6>
    2e76:	f001 fd98 	bl	49aa <z_impl_k_thread_start>
    2e7a:	3430      	adds	r4, #48	; 0x30
    2e7c:	e7c6      	b.n	2e0c <bg_thread_main+0x34>
    2e7e:	4631      	mov	r1, r6
    2e80:	3018      	adds	r0, #24
    2e82:	f000 fce5 	bl	3850 <z_add_timeout>
    2e86:	e7f8      	b.n	2e7a <bg_thread_main+0xa2>
    2e88:	200003f5 	.word	0x200003f5
    2e8c:	00004ef8 	.word	0x00004ef8
    2e90:	00004ef8 	.word	0x00004ef8
    2e94:	00004ab7 	.word	0x00004ab7
    2e98:	20000158 	.word	0x20000158

00002e9c <z_bss_zero>:
    2e9c:	b508      	push	{r3, lr}
    2e9e:	4803      	ldr	r0, [pc, #12]	; (2eac <z_bss_zero+0x10>)
    2ea0:	4a03      	ldr	r2, [pc, #12]	; (2eb0 <z_bss_zero+0x14>)
    2ea2:	2100      	movs	r1, #0
    2ea4:	1a12      	subs	r2, r2, r0
    2ea6:	f001 fd6a 	bl	497e <z_early_memset>
    2eaa:	bd08      	pop	{r3, pc}
    2eac:	200000b0 	.word	0x200000b0
    2eb0:	200003f8 	.word	0x200003f8

00002eb4 <z_init_cpu>:
    2eb4:	2300      	movs	r3, #0
    2eb6:	2201      	movs	r2, #1
    2eb8:	b570      	push	{r4, r5, r6, lr}
    2eba:	b086      	sub	sp, #24
    2ebc:	e9cd 2304 	strd	r2, r3, [sp, #16]
    2ec0:	220f      	movs	r2, #15
    2ec2:	9301      	str	r3, [sp, #4]
    2ec4:	e9cd 3202 	strd	r3, r2, [sp, #8]
    2ec8:	2314      	movs	r3, #20
    2eca:	f44f 72a0 	mov.w	r2, #320	; 0x140
    2ece:	4d0e      	ldr	r5, [pc, #56]	; (2f08 <z_init_cpu+0x54>)
    2ed0:	4e0e      	ldr	r6, [pc, #56]	; (2f0c <z_init_cpu+0x58>)
    2ed2:	fb03 5500 	mla	r5, r3, r0, r5
    2ed6:	490e      	ldr	r1, [pc, #56]	; (2f10 <z_init_cpu+0x5c>)
    2ed8:	eb06 16c0 	add.w	r6, r6, r0, lsl #7
    2edc:	4604      	mov	r4, r0
    2ede:	fb02 1100 	mla	r1, r2, r0, r1
    2ee2:	4b0c      	ldr	r3, [pc, #48]	; (2f14 <z_init_cpu+0x60>)
    2ee4:	4630      	mov	r0, r6
    2ee6:	9500      	str	r5, [sp, #0]
    2ee8:	f000 f8e0 	bl	30ac <z_setup_new_thread>
    2eec:	7b73      	ldrb	r3, [r6, #13]
    2eee:	742c      	strb	r4, [r5, #16]
    2ef0:	f023 0304 	bic.w	r3, r3, #4
    2ef4:	7373      	strb	r3, [r6, #13]
    2ef6:	4b08      	ldr	r3, [pc, #32]	; (2f18 <z_init_cpu+0x64>)
    2ef8:	3401      	adds	r4, #1
    2efa:	eb03 23c4 	add.w	r3, r3, r4, lsl #11
    2efe:	60ee      	str	r6, [r5, #12]
    2f00:	606b      	str	r3, [r5, #4]
    2f02:	b006      	add	sp, #24
    2f04:	bd70      	pop	{r4, r5, r6, pc}
    2f06:	bf00      	nop
    2f08:	200003c0 	.word	0x200003c0
    2f0c:	200000d8 	.word	0x200000d8
    2f10:	20000bf8 	.word	0x20000bf8
    2f14:	00004989 	.word	0x00004989
    2f18:	200003f8 	.word	0x200003f8

00002f1c <z_cstart>:
    2f1c:	b5bf      	push	{r0, r1, r2, r3, r4, r5, r7, lr}
    2f1e:	2000      	movs	r0, #0
    2f20:	f7ff ff44 	bl	2dac <z_sys_init_run_level>
    2f24:	4b2c      	ldr	r3, [pc, #176]	; (2fd8 <z_cstart+0xbc>)
    2f26:	f503 6200 	add.w	r2, r3, #2048	; 0x800
    2f2a:	f382 8808 	msr	MSP, r2
    2f2e:	f383 880a 	msr	MSPLIM, r3
    2f32:	2400      	movs	r4, #0
    2f34:	23e0      	movs	r3, #224	; 0xe0
    2f36:	4d29      	ldr	r5, [pc, #164]	; (2fdc <z_cstart+0xc0>)
    2f38:	4e29      	ldr	r6, [pc, #164]	; (2fe0 <z_cstart+0xc4>)
    2f3a:	f885 3022 	strb.w	r3, [r5, #34]	; 0x22
    2f3e:	77ec      	strb	r4, [r5, #31]
    2f40:	762c      	strb	r4, [r5, #24]
    2f42:	766c      	strb	r4, [r5, #25]
    2f44:	76ac      	strb	r4, [r5, #26]
    2f46:	f885 4020 	strb.w	r4, [r5, #32]
    2f4a:	6a6b      	ldr	r3, [r5, #36]	; 0x24
    2f4c:	4f25      	ldr	r7, [pc, #148]	; (2fe4 <z_cstart+0xc8>)
    2f4e:	f443 23e0 	orr.w	r3, r3, #458752	; 0x70000
    2f52:	626b      	str	r3, [r5, #36]	; 0x24
    2f54:	f885 4023 	strb.w	r4, [r5, #35]	; 0x23
    2f58:	f7fd fd60 	bl	a1c <z_arm_fault_init>
    2f5c:	f7fd fea4 	bl	ca8 <z_arm_cpu_idle_init>
    2f60:	f04f 33ff 	mov.w	r3, #4294967295	; 0xffffffff
    2f64:	62ab      	str	r3, [r5, #40]	; 0x28
    2f66:	62eb      	str	r3, [r5, #44]	; 0x2c
    2f68:	f7fe f82a 	bl	fc0 <z_arm_mpu_init>
    2f6c:	f7fd fec0 	bl	cf0 <z_arm_configure_static_mpu_regions>
    2f70:	f240 1201 	movw	r2, #257	; 0x101
    2f74:	4b1c      	ldr	r3, [pc, #112]	; (2fe8 <z_cstart+0xcc>)
    2f76:	4d1d      	ldr	r5, [pc, #116]	; (2fec <z_cstart+0xd0>)
    2f78:	819a      	strh	r2, [r3, #12]
    2f7a:	60b3      	str	r3, [r6, #8]
    2f7c:	e9c3 4418 	strd	r4, r4, [r3, #96]	; 0x60
    2f80:	66dc      	str	r4, [r3, #108]	; 0x6c
    2f82:	f001 fccd 	bl	4920 <z_device_state_init>
    2f86:	2001      	movs	r0, #1
    2f88:	f7ff ff10 	bl	2dac <z_sys_init_run_level>
    2f8c:	2002      	movs	r0, #2
    2f8e:	f7ff ff0d 	bl	2dac <z_sys_init_run_level>
    2f92:	f000 fac1 	bl	3518 <z_sched_init>
    2f96:	4b16      	ldr	r3, [pc, #88]	; (2ff0 <z_cstart+0xd4>)
    2f98:	6175      	str	r5, [r6, #20]
    2f9a:	9305      	str	r3, [sp, #20]
    2f9c:	2301      	movs	r3, #1
    2f9e:	4915      	ldr	r1, [pc, #84]	; (2ff4 <z_cstart+0xd8>)
    2fa0:	f44f 6280 	mov.w	r2, #1024	; 0x400
    2fa4:	e9cd 4303 	strd	r4, r3, [sp, #12]
    2fa8:	4628      	mov	r0, r5
    2faa:	463b      	mov	r3, r7
    2fac:	e9cd 4401 	strd	r4, r4, [sp, #4]
    2fb0:	9400      	str	r4, [sp, #0]
    2fb2:	f000 f87b 	bl	30ac <z_setup_new_thread>
    2fb6:	4606      	mov	r6, r0
    2fb8:	7b6a      	ldrb	r2, [r5, #13]
    2fba:	4628      	mov	r0, r5
    2fbc:	f022 0204 	bic.w	r2, r2, #4
    2fc0:	736a      	strb	r2, [r5, #13]
    2fc2:	f001 fd2e 	bl	4a22 <z_ready_thread>
    2fc6:	4620      	mov	r0, r4
    2fc8:	f7ff ff74 	bl	2eb4 <z_init_cpu>
    2fcc:	463a      	mov	r2, r7
    2fce:	4631      	mov	r1, r6
    2fd0:	4628      	mov	r0, r5
    2fd2:	f7fd fe45 	bl	c60 <arch_switch_to_main_thread>
    2fd6:	bf00      	nop
    2fd8:	200003f8 	.word	0x200003f8
    2fdc:	e000ed00 	.word	0xe000ed00
    2fe0:	200003c0 	.word	0x200003c0
    2fe4:	00002dd9 	.word	0x00002dd9
    2fe8:	200001d8 	.word	0x200001d8
    2fec:	20000158 	.word	0x20000158
    2ff0:	000053b2 	.word	0x000053b2
    2ff4:	20000d38 	.word	0x20000d38

00002ff8 <z_impl_k_sem_give>:
    2ff8:	b570      	push	{r4, r5, r6, lr}
    2ffa:	f3ef 8611 	mrs	r6, BASEPRI
    2ffe:	2320      	movs	r3, #32
    3000:	f383 8812 	msr	BASEPRI_MAX, r3
    3004:	f3bf 8f6f 	isb	sy
    3008:	6804      	ldr	r4, [r0, #0]
    300a:	42a0      	cmp	r0, r4
    300c:	d01a      	beq.n	3044 <z_impl_k_sem_give+0x4c>
    300e:	b1cc      	cbz	r4, 3044 <z_impl_k_sem_give+0x4c>
    3010:	e9d4 3200 	ldrd	r3, r2, [r4]
    3014:	2500      	movs	r5, #0
    3016:	6013      	str	r3, [r2, #0]
    3018:	605a      	str	r2, [r3, #4]
    301a:	7b63      	ldrb	r3, [r4, #13]
    301c:	e9c4 5500 	strd	r5, r5, [r4]
    3020:	f023 0302 	bic.w	r3, r3, #2
    3024:	7363      	strb	r3, [r4, #13]
    3026:	60a5      	str	r5, [r4, #8]
    3028:	f104 0018 	add.w	r0, r4, #24
    302c:	f001 fd69 	bl	4b02 <z_abort_timeout>
    3030:	4620      	mov	r0, r4
    3032:	67a5      	str	r5, [r4, #120]	; 0x78
    3034:	f001 fcf5 	bl	4a22 <z_ready_thread>
    3038:	4631      	mov	r1, r6
    303a:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    303e:	4807      	ldr	r0, [pc, #28]	; (305c <z_impl_k_sem_give+0x64>)
    3040:	f000 b9de 	b.w	3400 <z_reschedule>
    3044:	e9d0 3202 	ldrd	r3, r2, [r0, #8]
    3048:	429a      	cmp	r2, r3
    304a:	bf18      	it	ne
    304c:	3301      	addne	r3, #1
    304e:	6083      	str	r3, [r0, #8]
    3050:	f386 8811 	msr	BASEPRI, r6
    3054:	f3bf 8f6f 	isb	sy
    3058:	bd70      	pop	{r4, r5, r6, pc}
    305a:	bf00      	nop
    305c:	200003f6 	.word	0x200003f6

00003060 <z_impl_k_sem_take>:
    3060:	b513      	push	{r0, r1, r4, lr}
    3062:	f3ef 8111 	mrs	r1, BASEPRI
    3066:	2420      	movs	r4, #32
    3068:	f384 8812 	msr	BASEPRI_MAX, r4
    306c:	f3bf 8f6f 	isb	sy
    3070:	6884      	ldr	r4, [r0, #8]
    3072:	b144      	cbz	r4, 3086 <z_impl_k_sem_take+0x26>
    3074:	3c01      	subs	r4, #1
    3076:	6084      	str	r4, [r0, #8]
    3078:	f381 8811 	msr	BASEPRI, r1
    307c:	f3bf 8f6f 	isb	sy
    3080:	2000      	movs	r0, #0
    3082:	b002      	add	sp, #8
    3084:	bd10      	pop	{r4, pc}
    3086:	ea52 0403 	orrs.w	r4, r2, r3
    308a:	d106      	bne.n	309a <z_impl_k_sem_take+0x3a>
    308c:	f381 8811 	msr	BASEPRI, r1
    3090:	f3bf 8f6f 	isb	sy
    3094:	f06f 000f 	mvn.w	r0, #15
    3098:	e7f3      	b.n	3082 <z_impl_k_sem_take+0x22>
    309a:	e9cd 2300 	strd	r2, r3, [sp]
    309e:	4602      	mov	r2, r0
    30a0:	4801      	ldr	r0, [pc, #4]	; (30a8 <z_impl_k_sem_take+0x48>)
    30a2:	f000 f981 	bl	33a8 <z_pend_curr>
    30a6:	e7ec      	b.n	3082 <z_impl_k_sem_take+0x22>
    30a8:	200003f6 	.word	0x200003f6

000030ac <z_setup_new_thread>:
    30ac:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    30b0:	4698      	mov	r8, r3
    30b2:	b085      	sub	sp, #20
    30b4:	f100 0358 	add.w	r3, r0, #88	; 0x58
    30b8:	e9c0 3316 	strd	r3, r3, [r0, #88]	; 0x58
    30bc:	9b10      	ldr	r3, [sp, #64]	; 0x40
    30be:	2600      	movs	r6, #0
    30c0:	7303      	strb	r3, [r0, #12]
    30c2:	2304      	movs	r3, #4
    30c4:	3207      	adds	r2, #7
    30c6:	f022 0507 	bic.w	r5, r2, #7
    30ca:	7343      	strb	r3, [r0, #13]
    30cc:	9b0f      	ldr	r3, [sp, #60]	; 0x3c
    30ce:	eb01 0905 	add.w	r9, r1, r5
    30d2:	460f      	mov	r7, r1
    30d4:	7383      	strb	r3, [r0, #14]
    30d6:	4649      	mov	r1, r9
    30d8:	e9c0 6606 	strd	r6, r6, [r0, #24]
    30dc:	6086      	str	r6, [r0, #8]
    30de:	73c6      	strb	r6, [r0, #15]
    30e0:	4604      	mov	r4, r0
    30e2:	f7fd fb35 	bl	750 <arch_tls_stack_setup>
    30e6:	9b0e      	ldr	r3, [sp, #56]	; 0x38
    30e8:	3007      	adds	r0, #7
    30ea:	f020 0007 	bic.w	r0, r0, #7
    30ee:	66a0      	str	r0, [r4, #104]	; 0x68
    30f0:	e9c4 7518 	strd	r7, r5, [r4, #96]	; 0x60
    30f4:	9302      	str	r3, [sp, #8]
    30f6:	9b0d      	ldr	r3, [sp, #52]	; 0x34
    30f8:	eba9 0900 	sub.w	r9, r9, r0
    30fc:	9301      	str	r3, [sp, #4]
    30fe:	9b0c      	ldr	r3, [sp, #48]	; 0x30
    3100:	464a      	mov	r2, r9
    3102:	9300      	str	r3, [sp, #0]
    3104:	4639      	mov	r1, r7
    3106:	4643      	mov	r3, r8
    3108:	4620      	mov	r0, r4
    310a:	f7fd fd8d 	bl	c28 <arch_new_thread>
    310e:	4b05      	ldr	r3, [pc, #20]	; (3124 <z_setup_new_thread+0x78>)
    3110:	6566      	str	r6, [r4, #84]	; 0x54
    3112:	689b      	ldr	r3, [r3, #8]
    3114:	b103      	cbz	r3, 3118 <z_setup_new_thread+0x6c>
    3116:	6edb      	ldr	r3, [r3, #108]	; 0x6c
    3118:	4648      	mov	r0, r9
    311a:	66e3      	str	r3, [r4, #108]	; 0x6c
    311c:	b005      	add	sp, #20
    311e:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    3122:	bf00      	nop
    3124:	200003c0 	.word	0x200003c0

00003128 <unready_thread>:
    3128:	b538      	push	{r3, r4, r5, lr}
    312a:	f990 200d 	ldrsb.w	r2, [r0, #13]
    312e:	4601      	mov	r1, r0
    3130:	2a00      	cmp	r2, #0
    3132:	7b43      	ldrb	r3, [r0, #13]
    3134:	da04      	bge.n	3140 <unready_thread+0x18>
    3136:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    313a:	7343      	strb	r3, [r0, #13]
    313c:	f001 fc37 	bl	49ae <sys_dlist_remove>
    3140:	4d0d      	ldr	r5, [pc, #52]	; (3178 <unready_thread+0x50>)
    3142:	462a      	mov	r2, r5
    3144:	f852 4f18 	ldr.w	r4, [r2, #24]!
    3148:	68ab      	ldr	r3, [r5, #8]
    314a:	4294      	cmp	r4, r2
    314c:	d000      	beq.n	3150 <unready_thread+0x28>
    314e:	b904      	cbnz	r4, 3152 <unready_thread+0x2a>
    3150:	68ec      	ldr	r4, [r5, #12]
    3152:	428b      	cmp	r3, r1
    3154:	d007      	beq.n	3166 <unready_thread+0x3e>
    3156:	7b5a      	ldrb	r2, [r3, #13]
    3158:	06d2      	lsls	r2, r2, #27
    315a:	d104      	bne.n	3166 <unready_thread+0x3e>
    315c:	89da      	ldrh	r2, [r3, #14]
    315e:	2a7f      	cmp	r2, #127	; 0x7f
    3160:	d901      	bls.n	3166 <unready_thread+0x3e>
    3162:	69a2      	ldr	r2, [r4, #24]
    3164:	b12a      	cbz	r2, 3172 <unready_thread+0x4a>
    3166:	42a3      	cmp	r3, r4
    3168:	d002      	beq.n	3170 <unready_thread+0x48>
    316a:	4620      	mov	r0, r4
    316c:	f000 fab8 	bl	36e0 <z_reset_time_slice>
    3170:	4623      	mov	r3, r4
    3172:	616b      	str	r3, [r5, #20]
    3174:	bd38      	pop	{r3, r4, r5, pc}
    3176:	bf00      	nop
    3178:	200003c0 	.word	0x200003c0

0000317c <ready_thread>:
    317c:	b570      	push	{r4, r5, r6, lr}
    317e:	f990 300d 	ldrsb.w	r3, [r0, #13]
    3182:	7b42      	ldrb	r2, [r0, #13]
    3184:	2b00      	cmp	r3, #0
    3186:	db36      	blt.n	31f6 <ready_thread+0x7a>
    3188:	06d1      	lsls	r1, r2, #27
    318a:	d134      	bne.n	31f6 <ready_thread+0x7a>
    318c:	6983      	ldr	r3, [r0, #24]
    318e:	2b00      	cmp	r3, #0
    3190:	d131      	bne.n	31f6 <ready_thread+0x7a>
    3192:	4c1c      	ldr	r4, [pc, #112]	; (3204 <ready_thread+0x88>)
    3194:	f062 027f 	orn	r2, r2, #127	; 0x7f
    3198:	7342      	strb	r2, [r0, #13]
    319a:	4622      	mov	r2, r4
    319c:	f852 1f18 	ldr.w	r1, [r2, #24]!
    31a0:	4291      	cmp	r1, r2
    31a2:	bf18      	it	ne
    31a4:	460b      	movne	r3, r1
    31a6:	69e1      	ldr	r1, [r4, #28]
    31a8:	b923      	cbnz	r3, 31b4 <ready_thread+0x38>
    31aa:	e9c0 2100 	strd	r2, r1, [r0]
    31ae:	6008      	str	r0, [r1, #0]
    31b0:	61e0      	str	r0, [r4, #28]
    31b2:	e00c      	b.n	31ce <ready_thread+0x52>
    31b4:	f990 500e 	ldrsb.w	r5, [r0, #14]
    31b8:	f993 600e 	ldrsb.w	r6, [r3, #14]
    31bc:	42b5      	cmp	r5, r6
    31be:	d01b      	beq.n	31f8 <ready_thread+0x7c>
    31c0:	42ae      	cmp	r6, r5
    31c2:	dd19      	ble.n	31f8 <ready_thread+0x7c>
    31c4:	6859      	ldr	r1, [r3, #4]
    31c6:	e9c0 3100 	strd	r3, r1, [r0]
    31ca:	6008      	str	r0, [r1, #0]
    31cc:	6058      	str	r0, [r3, #4]
    31ce:	69a5      	ldr	r5, [r4, #24]
    31d0:	4295      	cmp	r5, r2
    31d2:	d000      	beq.n	31d6 <ready_thread+0x5a>
    31d4:	b905      	cbnz	r5, 31d8 <ready_thread+0x5c>
    31d6:	68e5      	ldr	r5, [r4, #12]
    31d8:	68a3      	ldr	r3, [r4, #8]
    31da:	7b5a      	ldrb	r2, [r3, #13]
    31dc:	06d2      	lsls	r2, r2, #27
    31de:	d104      	bne.n	31ea <ready_thread+0x6e>
    31e0:	89da      	ldrh	r2, [r3, #14]
    31e2:	2a7f      	cmp	r2, #127	; 0x7f
    31e4:	d901      	bls.n	31ea <ready_thread+0x6e>
    31e6:	69aa      	ldr	r2, [r5, #24]
    31e8:	b152      	cbz	r2, 3200 <ready_thread+0x84>
    31ea:	42ab      	cmp	r3, r5
    31ec:	d002      	beq.n	31f4 <ready_thread+0x78>
    31ee:	4628      	mov	r0, r5
    31f0:	f000 fa76 	bl	36e0 <z_reset_time_slice>
    31f4:	6165      	str	r5, [r4, #20]
    31f6:	bd70      	pop	{r4, r5, r6, pc}
    31f8:	4299      	cmp	r1, r3
    31fa:	d0d6      	beq.n	31aa <ready_thread+0x2e>
    31fc:	681b      	ldr	r3, [r3, #0]
    31fe:	e7d3      	b.n	31a8 <ready_thread+0x2c>
    3200:	6163      	str	r3, [r4, #20]
    3202:	e7f8      	b.n	31f6 <ready_thread+0x7a>
    3204:	200003c0 	.word	0x200003c0

00003208 <z_thread_halt>:
    3208:	2a00      	cmp	r2, #0
    320a:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    320e:	bf0c      	ite	eq
    3210:	f04f 0910 	moveq.w	r9, #16
    3214:	f04f 0908 	movne.w	r9, #8
    3218:	7b42      	ldrb	r2, [r0, #13]
    321a:	4604      	mov	r4, r0
    321c:	ea19 0f02 	tst.w	r9, r2
    3220:	460f      	mov	r7, r1
    3222:	d121      	bne.n	3268 <z_thread_halt+0x60>
    3224:	ea49 0302 	orr.w	r3, r9, r2
    3228:	09d2      	lsrs	r2, r2, #7
    322a:	d12a      	bne.n	3282 <z_thread_halt+0x7a>
    322c:	7343      	strb	r3, [r0, #13]
    322e:	f1b9 0f08 	cmp.w	r9, #8
    3232:	d02c      	beq.n	328e <z_thread_halt+0x86>
    3234:	f04f 0800 	mov.w	r8, #0
    3238:	4e34      	ldr	r6, [pc, #208]	; (330c <z_thread_halt+0x104>)
    323a:	4633      	mov	r3, r6
    323c:	f853 5f18 	ldr.w	r5, [r3, #24]!
    3240:	429d      	cmp	r5, r3
    3242:	d000      	beq.n	3246 <z_thread_halt+0x3e>
    3244:	b905      	cbnz	r5, 3248 <z_thread_halt+0x40>
    3246:	68f5      	ldr	r5, [r6, #12]
    3248:	68b3      	ldr	r3, [r6, #8]
    324a:	42ab      	cmp	r3, r5
    324c:	d002      	beq.n	3254 <z_thread_halt+0x4c>
    324e:	4628      	mov	r0, r5
    3250:	f000 fa46 	bl	36e0 <z_reset_time_slice>
    3254:	f1b9 0f10 	cmp.w	r9, #16
    3258:	6175      	str	r5, [r6, #20]
    325a:	d144      	bne.n	32e6 <z_thread_halt+0xde>
    325c:	f3bf 8f5f 	dmb	sy
    3260:	7b63      	ldrb	r3, [r4, #13]
    3262:	f023 0360 	bic.w	r3, r3, #96	; 0x60
    3266:	7363      	strb	r3, [r4, #13]
    3268:	4b28      	ldr	r3, [pc, #160]	; (330c <z_thread_halt+0x104>)
    326a:	689b      	ldr	r3, [r3, #8]
    326c:	42a3      	cmp	r3, r4
    326e:	d147      	bne.n	3300 <z_thread_halt+0xf8>
    3270:	f3ef 8305 	mrs	r3, IPSR
    3274:	2b00      	cmp	r3, #0
    3276:	d143      	bne.n	3300 <z_thread_halt+0xf8>
    3278:	4638      	mov	r0, r7
    327a:	e8bd 43f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    327e:	f7fd bc15 	b.w	aac <arch_swap>
    3282:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    3286:	7343      	strb	r3, [r0, #13]
    3288:	f001 fb91 	bl	49ae <sys_dlist_remove>
    328c:	e7cf      	b.n	322e <z_thread_halt+0x26>
    328e:	68a3      	ldr	r3, [r4, #8]
    3290:	b113      	cbz	r3, 3298 <z_thread_halt+0x90>
    3292:	4620      	mov	r0, r4
    3294:	f001 fb93 	bl	49be <unpend_thread_no_timeout>
    3298:	f104 0018 	add.w	r0, r4, #24
    329c:	f001 fc31 	bl	4b02 <z_abort_timeout>
    32a0:	6da5      	ldr	r5, [r4, #88]	; 0x58
    32a2:	f104 0658 	add.w	r6, r4, #88	; 0x58
    32a6:	42ae      	cmp	r6, r5
    32a8:	d011      	beq.n	32ce <z_thread_halt+0xc6>
    32aa:	f04f 0800 	mov.w	r8, #0
    32ae:	b175      	cbz	r5, 32ce <z_thread_halt+0xc6>
    32b0:	4628      	mov	r0, r5
    32b2:	f001 fb84 	bl	49be <unpend_thread_no_timeout>
    32b6:	f105 0018 	add.w	r0, r5, #24
    32ba:	f001 fc22 	bl	4b02 <z_abort_timeout>
    32be:	4628      	mov	r0, r5
    32c0:	f8c5 8078 	str.w	r8, [r5, #120]	; 0x78
    32c4:	f7ff ff5a 	bl	317c <ready_thread>
    32c8:	6da5      	ldr	r5, [r4, #88]	; 0x58
    32ca:	42ae      	cmp	r6, r5
    32cc:	d1ef      	bne.n	32ae <z_thread_halt+0xa6>
    32ce:	4b0f      	ldr	r3, [pc, #60]	; (330c <z_thread_halt+0x104>)
    32d0:	689b      	ldr	r3, [r3, #8]
    32d2:	429c      	cmp	r4, r3
    32d4:	d1ae      	bne.n	3234 <z_thread_halt+0x2c>
    32d6:	f3ef 8805 	mrs	r8, IPSR
    32da:	f1b8 0800 	subs.w	r8, r8, #0
    32de:	bf18      	it	ne
    32e0:	f04f 0801 	movne.w	r8, #1
    32e4:	e7a8      	b.n	3238 <z_thread_halt+0x30>
    32e6:	f1b8 0f00 	cmp.w	r8, #0
    32ea:	d0b7      	beq.n	325c <z_thread_halt+0x54>
    32ec:	f240 1201 	movw	r2, #257	; 0x101
    32f0:	4b07      	ldr	r3, [pc, #28]	; (3310 <z_thread_halt+0x108>)
    32f2:	819a      	strh	r2, [r3, #12]
    32f4:	2200      	movs	r2, #0
    32f6:	60b3      	str	r3, [r6, #8]
    32f8:	e9c3 2218 	strd	r2, r2, [r3, #96]	; 0x60
    32fc:	66da      	str	r2, [r3, #108]	; 0x6c
    32fe:	e7ad      	b.n	325c <z_thread_halt+0x54>
    3300:	f387 8811 	msr	BASEPRI, r7
    3304:	f3bf 8f6f 	isb	sy
    3308:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
    330c:	200003c0 	.word	0x200003c0
    3310:	200001d8 	.word	0x200001d8

00003314 <move_thread_to_end_of_prio_q>:
    3314:	b570      	push	{r4, r5, r6, lr}
    3316:	f990 200d 	ldrsb.w	r2, [r0, #13]
    331a:	4601      	mov	r1, r0
    331c:	2a00      	cmp	r2, #0
    331e:	7b43      	ldrb	r3, [r0, #13]
    3320:	da04      	bge.n	332c <move_thread_to_end_of_prio_q+0x18>
    3322:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    3326:	7343      	strb	r3, [r0, #13]
    3328:	f001 fb41 	bl	49ae <sys_dlist_remove>
    332c:	4c1d      	ldr	r4, [pc, #116]	; (33a4 <move_thread_to_end_of_prio_q+0x90>)
    332e:	7b4b      	ldrb	r3, [r1, #13]
    3330:	4622      	mov	r2, r4
    3332:	f063 037f 	orn	r3, r3, #127	; 0x7f
    3336:	734b      	strb	r3, [r1, #13]
    3338:	f852 3f18 	ldr.w	r3, [r2, #24]!
    333c:	69e0      	ldr	r0, [r4, #28]
    333e:	4293      	cmp	r3, r2
    3340:	bf08      	it	eq
    3342:	2300      	moveq	r3, #0
    3344:	b923      	cbnz	r3, 3350 <move_thread_to_end_of_prio_q+0x3c>
    3346:	e9c1 2000 	strd	r2, r0, [r1]
    334a:	6001      	str	r1, [r0, #0]
    334c:	61e1      	str	r1, [r4, #28]
    334e:	e00c      	b.n	336a <move_thread_to_end_of_prio_q+0x56>
    3350:	f991 500e 	ldrsb.w	r5, [r1, #14]
    3354:	f993 600e 	ldrsb.w	r6, [r3, #14]
    3358:	42b5      	cmp	r5, r6
    335a:	d01e      	beq.n	339a <move_thread_to_end_of_prio_q+0x86>
    335c:	42ae      	cmp	r6, r5
    335e:	dd1c      	ble.n	339a <move_thread_to_end_of_prio_q+0x86>
    3360:	6858      	ldr	r0, [r3, #4]
    3362:	e9c1 3000 	strd	r3, r0, [r1]
    3366:	6001      	str	r1, [r0, #0]
    3368:	6059      	str	r1, [r3, #4]
    336a:	69a5      	ldr	r5, [r4, #24]
    336c:	68a3      	ldr	r3, [r4, #8]
    336e:	4295      	cmp	r5, r2
    3370:	d000      	beq.n	3374 <move_thread_to_end_of_prio_q+0x60>
    3372:	b905      	cbnz	r5, 3376 <move_thread_to_end_of_prio_q+0x62>
    3374:	68e5      	ldr	r5, [r4, #12]
    3376:	428b      	cmp	r3, r1
    3378:	d007      	beq.n	338a <move_thread_to_end_of_prio_q+0x76>
    337a:	7b5a      	ldrb	r2, [r3, #13]
    337c:	06d2      	lsls	r2, r2, #27
    337e:	d104      	bne.n	338a <move_thread_to_end_of_prio_q+0x76>
    3380:	89da      	ldrh	r2, [r3, #14]
    3382:	2a7f      	cmp	r2, #127	; 0x7f
    3384:	d901      	bls.n	338a <move_thread_to_end_of_prio_q+0x76>
    3386:	69aa      	ldr	r2, [r5, #24]
    3388:	b12a      	cbz	r2, 3396 <move_thread_to_end_of_prio_q+0x82>
    338a:	42ab      	cmp	r3, r5
    338c:	d002      	beq.n	3394 <move_thread_to_end_of_prio_q+0x80>
    338e:	4628      	mov	r0, r5
    3390:	f000 f9a6 	bl	36e0 <z_reset_time_slice>
    3394:	462b      	mov	r3, r5
    3396:	6163      	str	r3, [r4, #20]
    3398:	bd70      	pop	{r4, r5, r6, pc}
    339a:	4298      	cmp	r0, r3
    339c:	d0d3      	beq.n	3346 <move_thread_to_end_of_prio_q+0x32>
    339e:	681b      	ldr	r3, [r3, #0]
    33a0:	e7d0      	b.n	3344 <move_thread_to_end_of_prio_q+0x30>
    33a2:	bf00      	nop
    33a4:	200003c0 	.word	0x200003c0

000033a8 <z_pend_curr>:
    33a8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    33aa:	4b12      	ldr	r3, [pc, #72]	; (33f4 <z_pend_curr+0x4c>)
    33ac:	460c      	mov	r4, r1
    33ae:	e9dd 7606 	ldrd	r7, r6, [sp, #24]
    33b2:	4611      	mov	r1, r2
    33b4:	6898      	ldr	r0, [r3, #8]
    33b6:	4a10      	ldr	r2, [pc, #64]	; (33f8 <z_pend_curr+0x50>)
    33b8:	6010      	str	r0, [r2, #0]
    33ba:	f3ef 8211 	mrs	r2, BASEPRI
    33be:	2220      	movs	r2, #32
    33c0:	f382 8812 	msr	BASEPRI_MAX, r2
    33c4:	f3bf 8f6f 	isb	sy
    33c8:	689d      	ldr	r5, [r3, #8]
    33ca:	4628      	mov	r0, r5
    33cc:	f001 fb01 	bl	49d2 <add_to_waitq_locked>
    33d0:	f1b6 3fff 	cmp.w	r6, #4294967295	; 0xffffffff
    33d4:	bf08      	it	eq
    33d6:	f1b7 3fff 	cmpeq.w	r7, #4294967295	; 0xffffffff
    33da:	d006      	beq.n	33ea <z_pend_curr+0x42>
    33dc:	463a      	mov	r2, r7
    33de:	4633      	mov	r3, r6
    33e0:	4906      	ldr	r1, [pc, #24]	; (33fc <z_pend_curr+0x54>)
    33e2:	f105 0018 	add.w	r0, r5, #24
    33e6:	f000 fa33 	bl	3850 <z_add_timeout>
    33ea:	4620      	mov	r0, r4
    33ec:	e8bd 40f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, lr}
    33f0:	f7fd bb5c 	b.w	aac <arch_swap>
    33f4:	200003c0 	.word	0x200003c0
    33f8:	200003e0 	.word	0x200003e0
    33fc:	00004ab7 	.word	0x00004ab7

00003400 <z_reschedule>:
    3400:	b949      	cbnz	r1, 3416 <z_reschedule+0x16>
    3402:	f3ef 8005 	mrs	r0, IPSR
    3406:	b930      	cbnz	r0, 3416 <z_reschedule+0x16>
    3408:	4b05      	ldr	r3, [pc, #20]	; (3420 <z_reschedule+0x20>)
    340a:	695a      	ldr	r2, [r3, #20]
    340c:	689b      	ldr	r3, [r3, #8]
    340e:	429a      	cmp	r2, r3
    3410:	d001      	beq.n	3416 <z_reschedule+0x16>
    3412:	f7fd bb4b 	b.w	aac <arch_swap>
    3416:	f381 8811 	msr	BASEPRI, r1
    341a:	f3bf 8f6f 	isb	sy
    341e:	4770      	bx	lr
    3420:	200003c0 	.word	0x200003c0

00003424 <z_sched_start>:
    3424:	b510      	push	{r4, lr}
    3426:	f3ef 8411 	mrs	r4, BASEPRI
    342a:	2220      	movs	r2, #32
    342c:	f382 8812 	msr	BASEPRI_MAX, r2
    3430:	f3bf 8f6f 	isb	sy
    3434:	7b42      	ldrb	r2, [r0, #13]
    3436:	0751      	lsls	r1, r2, #29
    3438:	d404      	bmi.n	3444 <z_sched_start+0x20>
    343a:	f384 8811 	msr	BASEPRI, r4
    343e:	f3bf 8f6f 	isb	sy
    3442:	bd10      	pop	{r4, pc}
    3444:	f022 0204 	bic.w	r2, r2, #4
    3448:	7342      	strb	r2, [r0, #13]
    344a:	f7ff fe97 	bl	317c <ready_thread>
    344e:	4621      	mov	r1, r4
    3450:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    3454:	4801      	ldr	r0, [pc, #4]	; (345c <z_sched_start+0x38>)
    3456:	f7ff bfd3 	b.w	3400 <z_reschedule>
    345a:	bf00      	nop
    345c:	200003f6 	.word	0x200003f6

00003460 <z_reschedule_irqlock>:
    3460:	4603      	mov	r3, r0
    3462:	b948      	cbnz	r0, 3478 <z_reschedule_irqlock+0x18>
    3464:	f3ef 8205 	mrs	r2, IPSR
    3468:	b932      	cbnz	r2, 3478 <z_reschedule_irqlock+0x18>
    346a:	4a06      	ldr	r2, [pc, #24]	; (3484 <z_reschedule_irqlock+0x24>)
    346c:	6951      	ldr	r1, [r2, #20]
    346e:	6892      	ldr	r2, [r2, #8]
    3470:	4291      	cmp	r1, r2
    3472:	d001      	beq.n	3478 <z_reschedule_irqlock+0x18>
    3474:	f7fd bb1a 	b.w	aac <arch_swap>
    3478:	f383 8811 	msr	BASEPRI, r3
    347c:	f3bf 8f6f 	isb	sy
    3480:	4770      	bx	lr
    3482:	bf00      	nop
    3484:	200003c0 	.word	0x200003c0

00003488 <k_sched_lock>:
    3488:	f3ef 8111 	mrs	r1, BASEPRI
    348c:	2320      	movs	r3, #32
    348e:	f383 8812 	msr	BASEPRI_MAX, r3
    3492:	f3bf 8f6f 	isb	sy
    3496:	4b05      	ldr	r3, [pc, #20]	; (34ac <k_sched_lock+0x24>)
    3498:	689a      	ldr	r2, [r3, #8]
    349a:	7bd3      	ldrb	r3, [r2, #15]
    349c:	3b01      	subs	r3, #1
    349e:	73d3      	strb	r3, [r2, #15]
    34a0:	f381 8811 	msr	BASEPRI, r1
    34a4:	f3bf 8f6f 	isb	sy
    34a8:	4770      	bx	lr
    34aa:	bf00      	nop
    34ac:	200003c0 	.word	0x200003c0

000034b0 <k_sched_unlock>:
    34b0:	b570      	push	{r4, r5, r6, lr}
    34b2:	f3ef 8611 	mrs	r6, BASEPRI
    34b6:	2320      	movs	r3, #32
    34b8:	f383 8812 	msr	BASEPRI_MAX, r3
    34bc:	f3bf 8f6f 	isb	sy
    34c0:	4d14      	ldr	r5, [pc, #80]	; (3514 <k_sched_unlock+0x64>)
    34c2:	68ab      	ldr	r3, [r5, #8]
    34c4:	7bda      	ldrb	r2, [r3, #15]
    34c6:	3201      	adds	r2, #1
    34c8:	73da      	strb	r2, [r3, #15]
    34ca:	462a      	mov	r2, r5
    34cc:	f852 4f18 	ldr.w	r4, [r2, #24]!
    34d0:	4294      	cmp	r4, r2
    34d2:	d000      	beq.n	34d6 <k_sched_unlock+0x26>
    34d4:	b904      	cbnz	r4, 34d8 <k_sched_unlock+0x28>
    34d6:	68ec      	ldr	r4, [r5, #12]
    34d8:	7b5a      	ldrb	r2, [r3, #13]
    34da:	06d2      	lsls	r2, r2, #27
    34dc:	d104      	bne.n	34e8 <k_sched_unlock+0x38>
    34de:	89da      	ldrh	r2, [r3, #14]
    34e0:	2a7f      	cmp	r2, #127	; 0x7f
    34e2:	d901      	bls.n	34e8 <k_sched_unlock+0x38>
    34e4:	69a2      	ldr	r2, [r4, #24]
    34e6:	b12a      	cbz	r2, 34f4 <k_sched_unlock+0x44>
    34e8:	42a3      	cmp	r3, r4
    34ea:	d002      	beq.n	34f2 <k_sched_unlock+0x42>
    34ec:	4620      	mov	r0, r4
    34ee:	f000 f8f7 	bl	36e0 <z_reset_time_slice>
    34f2:	4623      	mov	r3, r4
    34f4:	616b      	str	r3, [r5, #20]
    34f6:	f386 8811 	msr	BASEPRI, r6
    34fa:	f3bf 8f6f 	isb	sy
    34fe:	f3ef 8011 	mrs	r0, BASEPRI
    3502:	2320      	movs	r3, #32
    3504:	f383 8812 	msr	BASEPRI_MAX, r3
    3508:	f3bf 8f6f 	isb	sy
    350c:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    3510:	f7ff bfa6 	b.w	3460 <z_reschedule_irqlock>
    3514:	200003c0 	.word	0x200003c0

00003518 <z_sched_init>:
    3518:	4b02      	ldr	r3, [pc, #8]	; (3524 <z_sched_init+0xc>)
    351a:	f103 0218 	add.w	r2, r3, #24
    351e:	e9c3 2206 	strd	r2, r2, [r3, #24]
    3522:	4770      	bx	lr
    3524:	200003c0 	.word	0x200003c0

00003528 <z_impl_k_yield>:
    3528:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    352a:	f3ef 8611 	mrs	r6, BASEPRI
    352e:	2320      	movs	r3, #32
    3530:	f383 8812 	msr	BASEPRI_MAX, r3
    3534:	f3bf 8f6f 	isb	sy
    3538:	4c1d      	ldr	r4, [pc, #116]	; (35b0 <z_impl_k_yield+0x88>)
    353a:	4621      	mov	r1, r4
    353c:	68a0      	ldr	r0, [r4, #8]
    353e:	7b43      	ldrb	r3, [r0, #13]
    3540:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    3544:	7343      	strb	r3, [r0, #13]
    3546:	f001 fa32 	bl	49ae <sys_dlist_remove>
    354a:	68a3      	ldr	r3, [r4, #8]
    354c:	7b5a      	ldrb	r2, [r3, #13]
    354e:	f062 027f 	orn	r2, r2, #127	; 0x7f
    3552:	735a      	strb	r2, [r3, #13]
    3554:	f851 2f18 	ldr.w	r2, [r1, #24]!
    3558:	69e0      	ldr	r0, [r4, #28]
    355a:	428a      	cmp	r2, r1
    355c:	bf08      	it	eq
    355e:	2200      	moveq	r2, #0
    3560:	b922      	cbnz	r2, 356c <z_impl_k_yield+0x44>
    3562:	e9c3 1000 	strd	r1, r0, [r3]
    3566:	6003      	str	r3, [r0, #0]
    3568:	61e3      	str	r3, [r4, #28]
    356a:	e00c      	b.n	3586 <z_impl_k_yield+0x5e>
    356c:	f993 500e 	ldrsb.w	r5, [r3, #14]
    3570:	f992 700e 	ldrsb.w	r7, [r2, #14]
    3574:	42bd      	cmp	r5, r7
    3576:	d017      	beq.n	35a8 <z_impl_k_yield+0x80>
    3578:	42af      	cmp	r7, r5
    357a:	dd15      	ble.n	35a8 <z_impl_k_yield+0x80>
    357c:	6850      	ldr	r0, [r2, #4]
    357e:	e9c3 2000 	strd	r2, r0, [r3]
    3582:	6003      	str	r3, [r0, #0]
    3584:	6053      	str	r3, [r2, #4]
    3586:	69a5      	ldr	r5, [r4, #24]
    3588:	428d      	cmp	r5, r1
    358a:	d000      	beq.n	358e <z_impl_k_yield+0x66>
    358c:	b905      	cbnz	r5, 3590 <z_impl_k_yield+0x68>
    358e:	68e5      	ldr	r5, [r4, #12]
    3590:	68a3      	ldr	r3, [r4, #8]
    3592:	429d      	cmp	r5, r3
    3594:	d002      	beq.n	359c <z_impl_k_yield+0x74>
    3596:	4628      	mov	r0, r5
    3598:	f000 f8a2 	bl	36e0 <z_reset_time_slice>
    359c:	6165      	str	r5, [r4, #20]
    359e:	4630      	mov	r0, r6
    35a0:	e8bd 40f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, lr}
    35a4:	f7fd ba82 	b.w	aac <arch_swap>
    35a8:	4282      	cmp	r2, r0
    35aa:	d0da      	beq.n	3562 <z_impl_k_yield+0x3a>
    35ac:	6812      	ldr	r2, [r2, #0]
    35ae:	e7d7      	b.n	3560 <z_impl_k_yield+0x38>
    35b0:	200003c0 	.word	0x200003c0

000035b4 <z_tick_sleep>:
    35b4:	ea50 0301 	orrs.w	r3, r0, r1
    35b8:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    35bc:	4605      	mov	r5, r0
    35be:	460e      	mov	r6, r1
    35c0:	d103      	bne.n	35ca <z_tick_sleep+0x16>
    35c2:	f7ff ffb1 	bl	3528 <z_impl_k_yield>
    35c6:	2000      	movs	r0, #0
    35c8:	e02b      	b.n	3622 <z_tick_sleep+0x6e>
    35ca:	1c83      	adds	r3, r0, #2
    35cc:	f171 33ff 	sbcs.w	r3, r1, #4294967295	; 0xffffffff
    35d0:	db29      	blt.n	3626 <z_tick_sleep+0x72>
    35d2:	f001 faab 	bl	4b2c <sys_clock_tick_get_32>
    35d6:	182c      	adds	r4, r5, r0
    35d8:	f3ef 8811 	mrs	r8, BASEPRI
    35dc:	2320      	movs	r3, #32
    35de:	f383 8812 	msr	BASEPRI_MAX, r3
    35e2:	f3bf 8f6f 	isb	sy
    35e6:	4f12      	ldr	r7, [pc, #72]	; (3630 <z_tick_sleep+0x7c>)
    35e8:	4b12      	ldr	r3, [pc, #72]	; (3634 <z_tick_sleep+0x80>)
    35ea:	68b8      	ldr	r0, [r7, #8]
    35ec:	6018      	str	r0, [r3, #0]
    35ee:	f7ff fd9b 	bl	3128 <unready_thread>
    35f2:	68b8      	ldr	r0, [r7, #8]
    35f4:	4910      	ldr	r1, [pc, #64]	; (3638 <z_tick_sleep+0x84>)
    35f6:	462a      	mov	r2, r5
    35f8:	4633      	mov	r3, r6
    35fa:	3018      	adds	r0, #24
    35fc:	f000 f928 	bl	3850 <z_add_timeout>
    3600:	68ba      	ldr	r2, [r7, #8]
    3602:	4640      	mov	r0, r8
    3604:	7b53      	ldrb	r3, [r2, #13]
    3606:	f043 0310 	orr.w	r3, r3, #16
    360a:	7353      	strb	r3, [r2, #13]
    360c:	f7fd fa4e 	bl	aac <arch_swap>
    3610:	f001 fa8c 	bl	4b2c <sys_clock_tick_get_32>
    3614:	1a20      	subs	r0, r4, r0
    3616:	eb63 0303 	sbc.w	r3, r3, r3
    361a:	2801      	cmp	r0, #1
    361c:	f173 0300 	sbcs.w	r3, r3, #0
    3620:	dbd1      	blt.n	35c6 <z_tick_sleep+0x12>
    3622:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    3626:	f06f 0401 	mvn.w	r4, #1
    362a:	1a24      	subs	r4, r4, r0
    362c:	e7d4      	b.n	35d8 <z_tick_sleep+0x24>
    362e:	bf00      	nop
    3630:	200003c0 	.word	0x200003c0
    3634:	200003e0 	.word	0x200003e0
    3638:	00004ab7 	.word	0x00004ab7

0000363c <z_impl_k_sleep>:
    363c:	f1b1 3fff 	cmp.w	r1, #4294967295	; 0xffffffff
    3640:	bf08      	it	eq
    3642:	f1b0 3fff 	cmpeq.w	r0, #4294967295	; 0xffffffff
    3646:	b508      	push	{r3, lr}
    3648:	d106      	bne.n	3658 <z_impl_k_sleep+0x1c>
    364a:	4b0a      	ldr	r3, [pc, #40]	; (3674 <z_impl_k_sleep+0x38>)
    364c:	6898      	ldr	r0, [r3, #8]
    364e:	f001 f9f7 	bl	4a40 <z_impl_k_thread_suspend>
    3652:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    3656:	bd08      	pop	{r3, pc}
    3658:	f7ff ffac 	bl	35b4 <z_tick_sleep>
    365c:	f44f 717a 	mov.w	r1, #1000	; 0x3e8
    3660:	f647 73ff 	movw	r3, #32767	; 0x7fff
    3664:	2200      	movs	r2, #0
    3666:	fbc0 3201 	smlal	r3, r2, r0, r1
    366a:	0bd8      	lsrs	r0, r3, #15
    366c:	ea40 4042 	orr.w	r0, r0, r2, lsl #17
    3670:	e7f1      	b.n	3656 <z_impl_k_sleep+0x1a>
    3672:	bf00      	nop
    3674:	200003c0 	.word	0x200003c0

00003678 <z_impl_k_sched_current_thread_query>:
    3678:	4b01      	ldr	r3, [pc, #4]	; (3680 <z_impl_k_sched_current_thread_query+0x8>)
    367a:	6898      	ldr	r0, [r3, #8]
    367c:	4770      	bx	lr
    367e:	bf00      	nop
    3680:	200003c0 	.word	0x200003c0

00003684 <slice_timeout>:
    3684:	2201      	movs	r2, #1
    3686:	4b04      	ldr	r3, [pc, #16]	; (3698 <slice_timeout+0x14>)
    3688:	1ac0      	subs	r0, r0, r3
    368a:	4b04      	ldr	r3, [pc, #16]	; (369c <slice_timeout+0x18>)
    368c:	10c0      	asrs	r0, r0, #3
    368e:	4358      	muls	r0, r3
    3690:	4b03      	ldr	r3, [pc, #12]	; (36a0 <slice_timeout+0x1c>)
    3692:	541a      	strb	r2, [r3, r0]
    3694:	4770      	bx	lr
    3696:	bf00      	nop
    3698:	20000258 	.word	0x20000258
    369c:	aaaaaaab 	.word	0xaaaaaaab
    36a0:	200003f6 	.word	0x200003f6

000036a4 <thread_is_sliceable>:
    36a4:	89c3      	ldrh	r3, [r0, #14]
    36a6:	2b7f      	cmp	r3, #127	; 0x7f
    36a8:	d812      	bhi.n	36d0 <thread_is_sliceable+0x2c>
    36aa:	4b0a      	ldr	r3, [pc, #40]	; (36d4 <thread_is_sliceable+0x30>)
    36ac:	681b      	ldr	r3, [r3, #0]
    36ae:	b163      	cbz	r3, 36ca <thread_is_sliceable+0x26>
    36b0:	4b09      	ldr	r3, [pc, #36]	; (36d8 <thread_is_sliceable+0x34>)
    36b2:	f990 200e 	ldrsb.w	r2, [r0, #14]
    36b6:	681b      	ldr	r3, [r3, #0]
    36b8:	429a      	cmp	r2, r3
    36ba:	db09      	blt.n	36d0 <thread_is_sliceable+0x2c>
    36bc:	7b43      	ldrb	r3, [r0, #13]
    36be:	06db      	lsls	r3, r3, #27
    36c0:	d106      	bne.n	36d0 <thread_is_sliceable+0x2c>
    36c2:	4b06      	ldr	r3, [pc, #24]	; (36dc <thread_is_sliceable+0x38>)
    36c4:	1ac3      	subs	r3, r0, r3
    36c6:	bf18      	it	ne
    36c8:	2301      	movne	r3, #1
    36ca:	f003 0001 	and.w	r0, r3, #1
    36ce:	4770      	bx	lr
    36d0:	2300      	movs	r3, #0
    36d2:	e7fa      	b.n	36ca <thread_is_sliceable+0x26>
    36d4:	200003e8 	.word	0x200003e8
    36d8:	200003e4 	.word	0x200003e4
    36dc:	200000d8 	.word	0x200000d8

000036e0 <z_reset_time_slice>:
    36e0:	b570      	push	{r4, r5, r6, lr}
    36e2:	4b0e      	ldr	r3, [pc, #56]	; (371c <z_reset_time_slice+0x3c>)
    36e4:	4c0e      	ldr	r4, [pc, #56]	; (3720 <z_reset_time_slice+0x40>)
    36e6:	7c1e      	ldrb	r6, [r3, #16]
    36e8:	4605      	mov	r5, r0
    36ea:	eb06 0346 	add.w	r3, r6, r6, lsl #1
    36ee:	eb04 04c3 	add.w	r4, r4, r3, lsl #3
    36f2:	4620      	mov	r0, r4
    36f4:	f001 fa05 	bl	4b02 <z_abort_timeout>
    36f8:	2200      	movs	r2, #0
    36fa:	4b0a      	ldr	r3, [pc, #40]	; (3724 <z_reset_time_slice+0x44>)
    36fc:	4628      	mov	r0, r5
    36fe:	559a      	strb	r2, [r3, r6]
    3700:	f7ff ffd0 	bl	36a4 <thread_is_sliceable>
    3704:	b148      	cbz	r0, 371a <z_reset_time_slice+0x3a>
    3706:	4b08      	ldr	r3, [pc, #32]	; (3728 <z_reset_time_slice+0x48>)
    3708:	4620      	mov	r0, r4
    370a:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    370e:	681a      	ldr	r2, [r3, #0]
    3710:	4906      	ldr	r1, [pc, #24]	; (372c <z_reset_time_slice+0x4c>)
    3712:	3a01      	subs	r2, #1
    3714:	17d3      	asrs	r3, r2, #31
    3716:	f000 b89b 	b.w	3850 <z_add_timeout>
    371a:	bd70      	pop	{r4, r5, r6, pc}
    371c:	200003c0 	.word	0x200003c0
    3720:	20000258 	.word	0x20000258
    3724:	200003f6 	.word	0x200003f6
    3728:	200003e8 	.word	0x200003e8
    372c:	00003685 	.word	0x00003685

00003730 <z_time_slice>:
    3730:	b538      	push	{r3, r4, r5, lr}
    3732:	f3ef 8511 	mrs	r5, BASEPRI
    3736:	2320      	movs	r3, #32
    3738:	f383 8812 	msr	BASEPRI_MAX, r3
    373c:	f3bf 8f6f 	isb	sy
    3740:	4b10      	ldr	r3, [pc, #64]	; (3784 <z_time_slice+0x54>)
    3742:	4a11      	ldr	r2, [pc, #68]	; (3788 <z_time_slice+0x58>)
    3744:	689c      	ldr	r4, [r3, #8]
    3746:	6810      	ldr	r0, [r2, #0]
    3748:	42a0      	cmp	r0, r4
    374a:	d106      	bne.n	375a <z_time_slice+0x2a>
    374c:	f7ff ffc8 	bl	36e0 <z_reset_time_slice>
    3750:	f385 8811 	msr	BASEPRI, r5
    3754:	f3bf 8f6f 	isb	sy
    3758:	bd38      	pop	{r3, r4, r5, pc}
    375a:	2100      	movs	r1, #0
    375c:	7c1b      	ldrb	r3, [r3, #16]
    375e:	6011      	str	r1, [r2, #0]
    3760:	4a0a      	ldr	r2, [pc, #40]	; (378c <z_time_slice+0x5c>)
    3762:	5cd3      	ldrb	r3, [r2, r3]
    3764:	2b00      	cmp	r3, #0
    3766:	d0f3      	beq.n	3750 <z_time_slice+0x20>
    3768:	4620      	mov	r0, r4
    376a:	f7ff ff9b 	bl	36a4 <thread_is_sliceable>
    376e:	2800      	cmp	r0, #0
    3770:	d0ee      	beq.n	3750 <z_time_slice+0x20>
    3772:	7b63      	ldrb	r3, [r4, #13]
    3774:	06db      	lsls	r3, r3, #27
    3776:	d102      	bne.n	377e <z_time_slice+0x4e>
    3778:	4620      	mov	r0, r4
    377a:	f7ff fdcb 	bl	3314 <move_thread_to_end_of_prio_q>
    377e:	4620      	mov	r0, r4
    3780:	e7e4      	b.n	374c <z_time_slice+0x1c>
    3782:	bf00      	nop
    3784:	200003c0 	.word	0x200003c0
    3788:	200003e0 	.word	0x200003e0
    378c:	200003f6 	.word	0x200003f6

00003790 <z_data_copy>:
    3790:	b508      	push	{r3, lr}
    3792:	4806      	ldr	r0, [pc, #24]	; (37ac <z_data_copy+0x1c>)
    3794:	4a06      	ldr	r2, [pc, #24]	; (37b0 <z_data_copy+0x20>)
    3796:	4907      	ldr	r1, [pc, #28]	; (37b4 <z_data_copy+0x24>)
    3798:	1a12      	subs	r2, r2, r0
    379a:	f001 f8f2 	bl	4982 <z_early_memcpy>
    379e:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
    37a2:	4a05      	ldr	r2, [pc, #20]	; (37b8 <z_data_copy+0x28>)
    37a4:	4905      	ldr	r1, [pc, #20]	; (37bc <z_data_copy+0x2c>)
    37a6:	4806      	ldr	r0, [pc, #24]	; (37c0 <z_data_copy+0x30>)
    37a8:	f001 b8eb 	b.w	4982 <z_early_memcpy>
    37ac:	20000000 	.word	0x20000000
    37b0:	200000b0 	.word	0x200000b0
    37b4:	000053f4 	.word	0x000053f4
    37b8:	00000000 	.word	0x00000000
    37bc:	000053f4 	.word	0x000053f4
    37c0:	20000000 	.word	0x20000000

000037c4 <elapsed>:
    37c4:	4b03      	ldr	r3, [pc, #12]	; (37d4 <elapsed+0x10>)
    37c6:	681b      	ldr	r3, [r3, #0]
    37c8:	b90b      	cbnz	r3, 37ce <elapsed+0xa>
    37ca:	f7fe bcb7 	b.w	213c <sys_clock_elapsed>
    37ce:	2000      	movs	r0, #0
    37d0:	4770      	bx	lr
    37d2:	bf00      	nop
    37d4:	200003ec 	.word	0x200003ec

000037d8 <remove_timeout>:
    37d8:	b530      	push	{r4, r5, lr}
    37da:	b170      	cbz	r0, 37fa <remove_timeout+0x22>
    37dc:	4b0b      	ldr	r3, [pc, #44]	; (380c <remove_timeout+0x34>)
    37de:	685b      	ldr	r3, [r3, #4]
    37e0:	4298      	cmp	r0, r3
    37e2:	d00a      	beq.n	37fa <remove_timeout+0x22>
    37e4:	6803      	ldr	r3, [r0, #0]
    37e6:	b143      	cbz	r3, 37fa <remove_timeout+0x22>
    37e8:	e9d3 2104 	ldrd	r2, r1, [r3, #16]
    37ec:	e9d0 4504 	ldrd	r4, r5, [r0, #16]
    37f0:	1912      	adds	r2, r2, r4
    37f2:	eb41 0105 	adc.w	r1, r1, r5
    37f6:	e9c3 2104 	strd	r2, r1, [r3, #16]
    37fa:	e9d0 3200 	ldrd	r3, r2, [r0]
    37fe:	6013      	str	r3, [r2, #0]
    3800:	605a      	str	r2, [r3, #4]
    3802:	2300      	movs	r3, #0
    3804:	e9c0 3300 	strd	r3, r3, [r0]
    3808:	bd30      	pop	{r4, r5, pc}
    380a:	bf00      	nop
    380c:	200000a0 	.word	0x200000a0

00003810 <next_timeout>:
    3810:	b510      	push	{r4, lr}
    3812:	4b0e      	ldr	r3, [pc, #56]	; (384c <next_timeout+0x3c>)
    3814:	681c      	ldr	r4, [r3, #0]
    3816:	429c      	cmp	r4, r3
    3818:	d104      	bne.n	3824 <next_timeout+0x14>
    381a:	f7ff ffd3 	bl	37c4 <elapsed>
    381e:	f06f 4000 	mvn.w	r0, #2147483648	; 0x80000000
    3822:	bd10      	pop	{r4, pc}
    3824:	f7ff ffce 	bl	37c4 <elapsed>
    3828:	2c00      	cmp	r4, #0
    382a:	d0f8      	beq.n	381e <next_timeout+0xe>
    382c:	e9d4 3204 	ldrd	r3, r2, [r4, #16]
    3830:	1a1b      	subs	r3, r3, r0
    3832:	eb62 72e0 	sbc.w	r2, r2, r0, asr #31
    3836:	f1b3 4f00 	cmp.w	r3, #2147483648	; 0x80000000
    383a:	f172 0100 	sbcs.w	r1, r2, #0
    383e:	daee      	bge.n	381e <next_timeout+0xe>
    3840:	2a00      	cmp	r2, #0
    3842:	bfac      	ite	ge
    3844:	4618      	movge	r0, r3
    3846:	2000      	movlt	r0, #0
    3848:	e7eb      	b.n	3822 <next_timeout+0x12>
    384a:	bf00      	nop
    384c:	200000a0 	.word	0x200000a0

00003850 <z_add_timeout>:
    3850:	f1b3 3fff 	cmp.w	r3, #4294967295	; 0xffffffff
    3854:	bf08      	it	eq
    3856:	f1b2 3fff 	cmpeq.w	r2, #4294967295	; 0xffffffff
    385a:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    385c:	4604      	mov	r4, r0
    385e:	461d      	mov	r5, r3
    3860:	4616      	mov	r6, r2
    3862:	d05e      	beq.n	3922 <z_add_timeout+0xd2>
    3864:	6081      	str	r1, [r0, #8]
    3866:	f3ef 8711 	mrs	r7, BASEPRI
    386a:	2320      	movs	r3, #32
    386c:	f383 8812 	msr	BASEPRI_MAX, r3
    3870:	f3bf 8f6f 	isb	sy
    3874:	3201      	adds	r2, #1
    3876:	f175 33ff 	sbcs.w	r3, r5, #4294967295	; 0xffffffff
    387a:	da24      	bge.n	38c6 <z_add_timeout+0x76>
    387c:	f06f 0301 	mvn.w	r3, #1
    3880:	492d      	ldr	r1, [pc, #180]	; (3938 <z_add_timeout+0xe8>)
    3882:	e9d1 2000 	ldrd	r2, r0, [r1]
    3886:	1a9b      	subs	r3, r3, r2
    3888:	f04f 32ff 	mov.w	r2, #4294967295	; 0xffffffff
    388c:	eb62 0000 	sbc.w	r0, r2, r0
    3890:	1b9e      	subs	r6, r3, r6
    3892:	eb60 0005 	sbc.w	r0, r0, r5
    3896:	2e01      	cmp	r6, #1
    3898:	f170 0300 	sbcs.w	r3, r0, #0
    389c:	da01      	bge.n	38a2 <z_add_timeout+0x52>
    389e:	2601      	movs	r6, #1
    38a0:	2000      	movs	r0, #0
    38a2:	e9c4 6004 	strd	r6, r0, [r4, #16]
    38a6:	4e25      	ldr	r6, [pc, #148]	; (393c <z_add_timeout+0xec>)
    38a8:	f8d6 c000 	ldr.w	ip, [r6]
    38ac:	6875      	ldr	r5, [r6, #4]
    38ae:	45b4      	cmp	ip, r6
    38b0:	bf08      	it	eq
    38b2:	f04f 0c00 	moveq.w	ip, #0
    38b6:	f1bc 0f00 	cmp.w	ip, #0
    38ba:	d10d      	bne.n	38d8 <z_add_timeout+0x88>
    38bc:	e9c4 6500 	strd	r6, r5, [r4]
    38c0:	602c      	str	r4, [r5, #0]
    38c2:	6074      	str	r4, [r6, #4]
    38c4:	e01c      	b.n	3900 <z_add_timeout+0xb0>
    38c6:	f7ff ff7d 	bl	37c4 <elapsed>
    38ca:	3601      	adds	r6, #1
    38cc:	f145 0500 	adc.w	r5, r5, #0
    38d0:	1836      	adds	r6, r6, r0
    38d2:	eb45 70e0 	adc.w	r0, r5, r0, asr #31
    38d6:	e7e4      	b.n	38a2 <z_add_timeout+0x52>
    38d8:	e9dc 2004 	ldrd	r2, r0, [ip, #16]
    38dc:	e9d4 3104 	ldrd	r3, r1, [r4, #16]
    38e0:	4293      	cmp	r3, r2
    38e2:	eb71 0e00 	sbcs.w	lr, r1, r0
    38e6:	da1d      	bge.n	3924 <z_add_timeout+0xd4>
    38e8:	1ad2      	subs	r2, r2, r3
    38ea:	f8dc 3004 	ldr.w	r3, [ip, #4]
    38ee:	eb60 0001 	sbc.w	r0, r0, r1
    38f2:	e9cc 2004 	strd	r2, r0, [ip, #16]
    38f6:	e9c4 c300 	strd	ip, r3, [r4]
    38fa:	601c      	str	r4, [r3, #0]
    38fc:	f8cc 4004 	str.w	r4, [ip, #4]
    3900:	6833      	ldr	r3, [r6, #0]
    3902:	42b3      	cmp	r3, r6
    3904:	d009      	beq.n	391a <z_add_timeout+0xca>
    3906:	429c      	cmp	r4, r3
    3908:	d107      	bne.n	391a <z_add_timeout+0xca>
    390a:	4b0d      	ldr	r3, [pc, #52]	; (3940 <z_add_timeout+0xf0>)
    390c:	681c      	ldr	r4, [r3, #0]
    390e:	b924      	cbnz	r4, 391a <z_add_timeout+0xca>
    3910:	f7ff ff7e 	bl	3810 <next_timeout>
    3914:	4621      	mov	r1, r4
    3916:	f7fe fbe3 	bl	20e0 <sys_clock_set_timeout>
    391a:	f387 8811 	msr	BASEPRI, r7
    391e:	f3bf 8f6f 	isb	sy
    3922:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    3924:	1a9b      	subs	r3, r3, r2
    3926:	eb61 0100 	sbc.w	r1, r1, r0
    392a:	45ac      	cmp	ip, r5
    392c:	e9c4 3104 	strd	r3, r1, [r4, #16]
    3930:	d0c4      	beq.n	38bc <z_add_timeout+0x6c>
    3932:	f8dc c000 	ldr.w	ip, [ip]
    3936:	e7be      	b.n	38b6 <z_add_timeout+0x66>
    3938:	20000270 	.word	0x20000270
    393c:	200000a0 	.word	0x200000a0
    3940:	200003ec 	.word	0x200003ec

00003944 <sys_clock_announce>:
    3944:	e92d 4ff8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
    3948:	f3ef 8c11 	mrs	ip, BASEPRI
    394c:	2320      	movs	r3, #32
    394e:	f383 8812 	msr	BASEPRI_MAX, r3
    3952:	f3bf 8f6f 	isb	sy
    3956:	f8df a0b0 	ldr.w	sl, [pc, #176]	; 3a08 <sys_clock_announce+0xc4>
    395a:	f8df 90b0 	ldr.w	r9, [pc, #176]	; 3a0c <sys_clock_announce+0xc8>
    395e:	2400      	movs	r4, #0
    3960:	f8c9 0000 	str.w	r0, [r9]
    3964:	f8da 0000 	ldr.w	r0, [sl]
    3968:	2500      	movs	r5, #0
    396a:	4550      	cmp	r0, sl
    396c:	bf08      	it	eq
    396e:	2000      	moveq	r0, #0
    3970:	4f27      	ldr	r7, [pc, #156]	; (3a10 <sys_clock_announce+0xcc>)
    3972:	46e0      	mov	r8, ip
    3974:	e9d7 2100 	ldrd	r2, r1, [r7]
    3978:	f8d9 3000 	ldr.w	r3, [r9]
    397c:	b378      	cbz	r0, 39de <sys_clock_announce+0x9a>
    397e:	e9d0 6c04 	ldrd	r6, ip, [r0, #16]
    3982:	ea4f 7ee3 	mov.w	lr, r3, asr #31
    3986:	42b3      	cmp	r3, r6
    3988:	eb7e 0b0c 	sbcs.w	fp, lr, ip
    398c:	da05      	bge.n	399a <sys_clock_announce+0x56>
    398e:	1af6      	subs	r6, r6, r3
    3990:	eb6c 040e 	sbc.w	r4, ip, lr
    3994:	e9c0 6404 	strd	r6, r4, [r0, #16]
    3998:	e021      	b.n	39de <sys_clock_announce+0x9a>
    399a:	18b2      	adds	r2, r6, r2
    399c:	eb41 71e6 	adc.w	r1, r1, r6, asr #31
    39a0:	e9c0 4504 	strd	r4, r5, [r0, #16]
    39a4:	e9c7 2100 	strd	r2, r1, [r7]
    39a8:	f7ff ff16 	bl	37d8 <remove_timeout>
    39ac:	f388 8811 	msr	BASEPRI, r8
    39b0:	f3bf 8f6f 	isb	sy
    39b4:	6883      	ldr	r3, [r0, #8]
    39b6:	4798      	blx	r3
    39b8:	f3ef 8811 	mrs	r8, BASEPRI
    39bc:	2320      	movs	r3, #32
    39be:	f383 8812 	msr	BASEPRI_MAX, r3
    39c2:	f3bf 8f6f 	isb	sy
    39c6:	f8d9 3000 	ldr.w	r3, [r9]
    39ca:	f8da 0000 	ldr.w	r0, [sl]
    39ce:	1b9b      	subs	r3, r3, r6
    39d0:	4550      	cmp	r0, sl
    39d2:	46c4      	mov	ip, r8
    39d4:	f8c9 3000 	str.w	r3, [r9]
    39d8:	d1cb      	bne.n	3972 <sys_clock_announce+0x2e>
    39da:	e9d7 2100 	ldrd	r2, r1, [r7]
    39de:	2400      	movs	r4, #0
    39e0:	189a      	adds	r2, r3, r2
    39e2:	eb41 73e3 	adc.w	r3, r1, r3, asr #31
    39e6:	e9c7 2300 	strd	r2, r3, [r7]
    39ea:	f8c9 4000 	str.w	r4, [r9]
    39ee:	f7ff ff0f 	bl	3810 <next_timeout>
    39f2:	4621      	mov	r1, r4
    39f4:	f7fe fb74 	bl	20e0 <sys_clock_set_timeout>
    39f8:	f388 8811 	msr	BASEPRI, r8
    39fc:	f3bf 8f6f 	isb	sy
    3a00:	e8bd 4ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
    3a04:	f7ff be94 	b.w	3730 <z_time_slice>
    3a08:	200000a0 	.word	0x200000a0
    3a0c:	200003ec 	.word	0x200003ec
    3a10:	20000270 	.word	0x20000270

00003a14 <sys_clock_tick_get>:
    3a14:	b510      	push	{r4, lr}
    3a16:	f3ef 8411 	mrs	r4, BASEPRI
    3a1a:	2320      	movs	r3, #32
    3a1c:	f383 8812 	msr	BASEPRI_MAX, r3
    3a20:	f3bf 8f6f 	isb	sy
    3a24:	f7ff fece 	bl	37c4 <elapsed>
    3a28:	4603      	mov	r3, r0
    3a2a:	4a05      	ldr	r2, [pc, #20]	; (3a40 <sys_clock_tick_get+0x2c>)
    3a2c:	e9d2 0100 	ldrd	r0, r1, [r2]
    3a30:	1818      	adds	r0, r3, r0
    3a32:	eb41 71e3 	adc.w	r1, r1, r3, asr #31
    3a36:	f384 8811 	msr	BASEPRI, r4
    3a3a:	f3bf 8f6f 	isb	sy
    3a3e:	bd10      	pop	{r4, pc}
    3a40:	20000270 	.word	0x20000270

00003a44 <boot_banner>:
    3a44:	4801      	ldr	r0, [pc, #4]	; (3a4c <boot_banner+0x8>)
    3a46:	f000 bb72 	b.w	412e <printk>
    3a4a:	bf00      	nop
    3a4c:	000053b7 	.word	0x000053b7

00003a50 <printf>:
    3a50:	b40f      	push	{r0, r1, r2, r3}
    3a52:	b507      	push	{r0, r1, r2, lr}
    3a54:	aa04      	add	r2, sp, #16
    3a56:	4b06      	ldr	r3, [pc, #24]	; (3a70 <printf+0x20>)
    3a58:	f852 1b04 	ldr.w	r1, [r2], #4
    3a5c:	6818      	ldr	r0, [r3, #0]
    3a5e:	9201      	str	r2, [sp, #4]
    3a60:	f000 f828 	bl	3ab4 <__l_vfprintf>
    3a64:	b003      	add	sp, #12
    3a66:	f85d eb04 	ldr.w	lr, [sp], #4
    3a6a:	b004      	add	sp, #16
    3a6c:	4770      	bx	lr
    3a6e:	bf00      	nop
    3a70:	00004f3c 	.word	0x00004f3c

00003a74 <puts>:
    3a74:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    3a76:	4b0e      	ldr	r3, [pc, #56]	; (3ab0 <puts+0x3c>)
    3a78:	4606      	mov	r6, r0
    3a7a:	681d      	ldr	r5, [r3, #0]
    3a7c:	78ab      	ldrb	r3, [r5, #2]
    3a7e:	079b      	lsls	r3, r3, #30
    3a80:	d512      	bpl.n	3aa8 <puts+0x34>
    3a82:	686f      	ldr	r7, [r5, #4]
    3a84:	f816 4b01 	ldrb.w	r4, [r6], #1
    3a88:	4629      	mov	r1, r5
    3a8a:	b92c      	cbnz	r4, 3a98 <puts+0x24>
    3a8c:	200a      	movs	r0, #10
    3a8e:	47b8      	blx	r7
    3a90:	2800      	cmp	r0, #0
    3a92:	db05      	blt.n	3aa0 <puts+0x2c>
    3a94:	4620      	mov	r0, r4
    3a96:	e009      	b.n	3aac <puts+0x38>
    3a98:	4620      	mov	r0, r4
    3a9a:	47b8      	blx	r7
    3a9c:	2800      	cmp	r0, #0
    3a9e:	daf1      	bge.n	3a84 <puts+0x10>
    3aa0:	78ab      	ldrb	r3, [r5, #2]
    3aa2:	f043 0304 	orr.w	r3, r3, #4
    3aa6:	70ab      	strb	r3, [r5, #2]
    3aa8:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    3aac:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    3aae:	bf00      	nop
    3ab0:	00004f3c 	.word	0x00004f3c

00003ab4 <__l_vfprintf>:
    3ab4:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    3ab8:	6843      	ldr	r3, [r0, #4]
    3aba:	b08d      	sub	sp, #52	; 0x34
    3abc:	4615      	mov	r5, r2
    3abe:	4680      	mov	r8, r0
    3ac0:	9302      	str	r3, [sp, #8]
    3ac2:	7883      	ldrb	r3, [r0, #2]
    3ac4:	079a      	lsls	r2, r3, #30
    3ac6:	f140 810d 	bpl.w	3ce4 <__l_vfprintf+0x230>
    3aca:	2400      	movs	r4, #0
    3acc:	780e      	ldrb	r6, [r1, #0]
    3ace:	2e00      	cmp	r6, #0
    3ad0:	f000 810a 	beq.w	3ce8 <__l_vfprintf+0x234>
    3ad4:	2e25      	cmp	r6, #37	; 0x25
    3ad6:	d00b      	beq.n	3af0 <__l_vfprintf+0x3c>
    3ad8:	1c4b      	adds	r3, r1, #1
    3ada:	9303      	str	r3, [sp, #12]
    3adc:	3401      	adds	r4, #1
    3ade:	4641      	mov	r1, r8
    3ae0:	4630      	mov	r0, r6
    3ae2:	9b02      	ldr	r3, [sp, #8]
    3ae4:	4798      	blx	r3
    3ae6:	2800      	cmp	r0, #0
    3ae8:	f2c0 80f6 	blt.w	3cd8 <__l_vfprintf+0x224>
    3aec:	9903      	ldr	r1, [sp, #12]
    3aee:	e7ed      	b.n	3acc <__l_vfprintf+0x18>
    3af0:	784e      	ldrb	r6, [r1, #1]
    3af2:	1c8b      	adds	r3, r1, #2
    3af4:	2e25      	cmp	r6, #37	; 0x25
    3af6:	9303      	str	r3, [sp, #12]
    3af8:	d0f0      	beq.n	3adc <__l_vfprintf+0x28>
    3afa:	2700      	movs	r7, #0
    3afc:	46b9      	mov	r9, r7
    3afe:	46bb      	mov	fp, r7
    3b00:	f1bb 0f1f 	cmp.w	fp, #31
    3b04:	d838      	bhi.n	3b78 <__l_vfprintf+0xc4>
    3b06:	f1a6 0320 	sub.w	r3, r6, #32
    3b0a:	2b10      	cmp	r3, #16
    3b0c:	d80a      	bhi.n	3b24 <__l_vfprintf+0x70>
    3b0e:	e8df f003 	tbb	[pc, r3]
    3b12:	092a      	.short	0x092a
    3b14:	09093009 	.word	0x09093009
    3b18:	09092109 	.word	0x09092109
    3b1c:	2d092809 	.word	0x2d092809
    3b20:	0909      	.short	0x0909
    3b22:	1f          	.byte	0x1f
    3b23:	00          	.byte	0x00
    3b24:	f1a6 0330 	sub.w	r3, r6, #48	; 0x30
    3b28:	2b09      	cmp	r3, #9
    3b2a:	d933      	bls.n	3b94 <__l_vfprintf+0xe0>
    3b2c:	2e2a      	cmp	r6, #42	; 0x2a
    3b2e:	d137      	bne.n	3ba0 <__l_vfprintf+0xec>
    3b30:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3b34:	f855 3b04 	ldr.w	r3, [r5], #4
    3b38:	f040 8082 	bne.w	3c40 <__l_vfprintf+0x18c>
    3b3c:	2b00      	cmp	r3, #0
    3b3e:	bfa7      	ittee	ge
    3b40:	f04b 0b20 	orrge.w	fp, fp, #32
    3b44:	4699      	movge	r9, r3
    3b46:	f1c3 0900 	rsblt	r9, r3, #0
    3b4a:	f04b 0b28 	orrlt.w	fp, fp, #40	; 0x28
    3b4e:	e001      	b.n	3b54 <__l_vfprintf+0xa0>
    3b50:	f04b 0b01 	orr.w	fp, fp, #1
    3b54:	9b03      	ldr	r3, [sp, #12]
    3b56:	f813 6b01 	ldrb.w	r6, [r3], #1
    3b5a:	9303      	str	r3, [sp, #12]
    3b5c:	2e00      	cmp	r6, #0
    3b5e:	d1cf      	bne.n	3b00 <__l_vfprintf+0x4c>
    3b60:	e030      	b.n	3bc4 <__l_vfprintf+0x110>
    3b62:	f04b 0b02 	orr.w	fp, fp, #2
    3b66:	f04b 0b04 	orr.w	fp, fp, #4
    3b6a:	e7f3      	b.n	3b54 <__l_vfprintf+0xa0>
    3b6c:	f04b 0b08 	orr.w	fp, fp, #8
    3b70:	e7f0      	b.n	3b54 <__l_vfprintf+0xa0>
    3b72:	f04b 0b10 	orr.w	fp, fp, #16
    3b76:	e7ed      	b.n	3b54 <__l_vfprintf+0xa0>
    3b78:	f1bb 0f7f 	cmp.w	fp, #127	; 0x7f
    3b7c:	d819      	bhi.n	3bb2 <__l_vfprintf+0xfe>
    3b7e:	f1a6 0330 	sub.w	r3, r6, #48	; 0x30
    3b82:	2b09      	cmp	r3, #9
    3b84:	d8d2      	bhi.n	3b2c <__l_vfprintf+0x78>
    3b86:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3b8a:	d003      	beq.n	3b94 <__l_vfprintf+0xe0>
    3b8c:	210a      	movs	r1, #10
    3b8e:	fb01 3707 	mla	r7, r1, r7, r3
    3b92:	e7df      	b.n	3b54 <__l_vfprintf+0xa0>
    3b94:	210a      	movs	r1, #10
    3b96:	f04b 0b20 	orr.w	fp, fp, #32
    3b9a:	fb01 3909 	mla	r9, r1, r9, r3
    3b9e:	e7d9      	b.n	3b54 <__l_vfprintf+0xa0>
    3ba0:	2e2e      	cmp	r6, #46	; 0x2e
    3ba2:	d106      	bne.n	3bb2 <__l_vfprintf+0xfe>
    3ba4:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3ba8:	f040 809e 	bne.w	3ce8 <__l_vfprintf+0x234>
    3bac:	f04b 0b40 	orr.w	fp, fp, #64	; 0x40
    3bb0:	e7d0      	b.n	3b54 <__l_vfprintf+0xa0>
    3bb2:	2e6c      	cmp	r6, #108	; 0x6c
    3bb4:	d031      	beq.n	3c1a <__l_vfprintf+0x166>
    3bb6:	d82b      	bhi.n	3c10 <__l_vfprintf+0x15c>
    3bb8:	2e68      	cmp	r6, #104	; 0x68
    3bba:	d036      	beq.n	3c2a <__l_vfprintf+0x176>
    3bbc:	2e6a      	cmp	r6, #106	; 0x6a
    3bbe:	d03c      	beq.n	3c3a <__l_vfprintf+0x186>
    3bc0:	2e4c      	cmp	r6, #76	; 0x4c
    3bc2:	d03a      	beq.n	3c3a <__l_vfprintf+0x186>
    3bc4:	2f00      	cmp	r7, #0
    3bc6:	f046 0320 	orr.w	r3, r6, #32
    3bca:	bfb8      	it	lt
    3bcc:	f02b 0240 	biclt.w	r2, fp, #64	; 0x40
    3bd0:	f1a3 0165 	sub.w	r1, r3, #101	; 0x65
    3bd4:	bfbc      	itt	lt
    3bd6:	2700      	movlt	r7, #0
    3bd8:	fa1f fb82 	uxthlt.w	fp, r2
    3bdc:	2902      	cmp	r1, #2
    3bde:	d901      	bls.n	3be4 <__l_vfprintf+0x130>
    3be0:	2b61      	cmp	r3, #97	; 0x61
    3be2:	d12f      	bne.n	3c44 <__l_vfprintf+0x190>
    3be4:	3507      	adds	r5, #7
    3be6:	2707      	movs	r7, #7
    3be8:	f8df a2ac 	ldr.w	sl, [pc, #684]	; 3e98 <__l_vfprintf+0x3e4>
    3bec:	f025 0507 	bic.w	r5, r5, #7
    3bf0:	3508      	adds	r5, #8
    3bf2:	f01b 0f08 	tst.w	fp, #8
    3bf6:	d066      	beq.n	3cc6 <__l_vfprintf+0x212>
    3bf8:	eb0a 0b07 	add.w	fp, sl, r7
    3bfc:	4656      	mov	r6, sl
    3bfe:	455e      	cmp	r6, fp
    3c00:	d163      	bne.n	3cca <__l_vfprintf+0x216>
    3c02:	eba4 0a0a 	sub.w	sl, r4, sl
    3c06:	eba9 0907 	sub.w	r9, r9, r7
    3c0a:	eb06 020a 	add.w	r2, r6, sl
    3c0e:	e16f      	b.n	3ef0 <__l_vfprintf+0x43c>
    3c10:	2e74      	cmp	r6, #116	; 0x74
    3c12:	d09f      	beq.n	3b54 <__l_vfprintf+0xa0>
    3c14:	2e7a      	cmp	r6, #122	; 0x7a
    3c16:	d09d      	beq.n	3b54 <__l_vfprintf+0xa0>
    3c18:	e7d4      	b.n	3bc4 <__l_vfprintf+0x110>
    3c1a:	f01b 0f80 	tst.w	fp, #128	; 0x80
    3c1e:	bf18      	it	ne
    3c20:	f44b 7b00 	orrne.w	fp, fp, #512	; 0x200
    3c24:	f04b 0b80 	orr.w	fp, fp, #128	; 0x80
    3c28:	e794      	b.n	3b54 <__l_vfprintf+0xa0>
    3c2a:	f41b 7f80 	tst.w	fp, #256	; 0x100
    3c2e:	bf18      	it	ne
    3c30:	f44b 7b00 	orrne.w	fp, fp, #512	; 0x200
    3c34:	f44b 7b80 	orr.w	fp, fp, #256	; 0x100
    3c38:	e78c      	b.n	3b54 <__l_vfprintf+0xa0>
    3c3a:	f44b 7b20 	orr.w	fp, fp, #640	; 0x280
    3c3e:	e789      	b.n	3b54 <__l_vfprintf+0xa0>
    3c40:	461f      	mov	r7, r3
    3c42:	e787      	b.n	3b54 <__l_vfprintf+0xa0>
    3c44:	f1a6 0163 	sub.w	r1, r6, #99	; 0x63
    3c48:	2912      	cmp	r1, #18
    3c4a:	f200 80f0 	bhi.w	3e2e <__l_vfprintf+0x37a>
    3c4e:	e8df f011 	tbh	[pc, r1, lsl #1]
    3c52:	0013      	.short	0x0013
    3c54:	00ee004f 	.word	0x00ee004f
    3c58:	00ee00ee 	.word	0x00ee00ee
    3c5c:	004f00ee 	.word	0x004f00ee
    3c60:	00ee00ee 	.word	0x00ee00ee
    3c64:	00ee00ee 	.word	0x00ee00ee
    3c68:	00fe00ee 	.word	0x00fe00ee
    3c6c:	00ee00e9 	.word	0x00ee00e9
    3c70:	001b00ee 	.word	0x001b00ee
    3c74:	00af00ee 	.word	0x00af00ee
    3c78:	f855 3b04 	ldr.w	r3, [r5], #4
    3c7c:	2701      	movs	r7, #1
    3c7e:	f10d 0a18 	add.w	sl, sp, #24
    3c82:	f88d 3018 	strb.w	r3, [sp, #24]
    3c86:	e7b4      	b.n	3bf2 <__l_vfprintf+0x13e>
    3c88:	f855 ab04 	ldr.w	sl, [r5], #4
    3c8c:	4b83      	ldr	r3, [pc, #524]	; (3e9c <__l_vfprintf+0x3e8>)
    3c8e:	f1ba 0f00 	cmp.w	sl, #0
    3c92:	bf08      	it	eq
    3c94:	469a      	moveq	sl, r3
    3c96:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3c9a:	4650      	mov	r0, sl
    3c9c:	bf14      	ite	ne
    3c9e:	4639      	movne	r1, r7
    3ca0:	f04f 31ff 	moveq.w	r1, #4294967295	; 0xffffffff
    3ca4:	f000 ff5b 	bl	4b5e <strnlen>
    3ca8:	4607      	mov	r7, r0
    3caa:	e7a2      	b.n	3bf2 <__l_vfprintf+0x13e>
    3cac:	4641      	mov	r1, r8
    3cae:	2020      	movs	r0, #32
    3cb0:	9b02      	ldr	r3, [sp, #8]
    3cb2:	4798      	blx	r3
    3cb4:	2800      	cmp	r0, #0
    3cb6:	db0f      	blt.n	3cd8 <__l_vfprintf+0x224>
    3cb8:	3e01      	subs	r6, #1
    3cba:	42b7      	cmp	r7, r6
    3cbc:	d3f6      	bcc.n	3cac <__l_vfprintf+0x1f8>
    3cbe:	444c      	add	r4, r9
    3cc0:	46b1      	mov	r9, r6
    3cc2:	1ba4      	subs	r4, r4, r6
    3cc4:	e798      	b.n	3bf8 <__l_vfprintf+0x144>
    3cc6:	464e      	mov	r6, r9
    3cc8:	e7f7      	b.n	3cba <__l_vfprintf+0x206>
    3cca:	4641      	mov	r1, r8
    3ccc:	f816 0b01 	ldrb.w	r0, [r6], #1
    3cd0:	9b02      	ldr	r3, [sp, #8]
    3cd2:	4798      	blx	r3
    3cd4:	2800      	cmp	r0, #0
    3cd6:	da92      	bge.n	3bfe <__l_vfprintf+0x14a>
    3cd8:	f898 3002 	ldrb.w	r3, [r8, #2]
    3cdc:	f043 0304 	orr.w	r3, r3, #4
    3ce0:	f888 3002 	strb.w	r3, [r8, #2]
    3ce4:	f04f 34ff 	mov.w	r4, #4294967295	; 0xffffffff
    3ce8:	4620      	mov	r0, r4
    3cea:	b00d      	add	sp, #52	; 0x34
    3cec:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    3cf0:	f01b 0f80 	tst.w	fp, #128	; 0x80
    3cf4:	d034      	beq.n	3d60 <__l_vfprintf+0x2ac>
    3cf6:	f41b 7f00 	tst.w	fp, #512	; 0x200
    3cfa:	d02c      	beq.n	3d56 <__l_vfprintf+0x2a2>
    3cfc:	3507      	adds	r5, #7
    3cfe:	f025 0507 	bic.w	r5, r5, #7
    3d02:	46aa      	mov	sl, r5
    3d04:	6869      	ldr	r1, [r5, #4]
    3d06:	f85a 0b08 	ldr.w	r0, [sl], #8
    3d0a:	f02b 0510 	bic.w	r5, fp, #16
    3d0e:	2900      	cmp	r1, #0
    3d10:	b2ad      	uxth	r5, r5
    3d12:	da37      	bge.n	3d84 <__l_vfprintf+0x2d0>
    3d14:	4240      	negs	r0, r0
    3d16:	f445 6580 	orr.w	r5, r5, #1024	; 0x400
    3d1a:	eb61 0141 	sbc.w	r1, r1, r1, lsl #1
    3d1e:	f10d 0b18 	add.w	fp, sp, #24
    3d22:	230a      	movs	r3, #10
    3d24:	465a      	mov	r2, fp
    3d26:	f000 ff26 	bl	4b76 <__ultoa_invert>
    3d2a:	eba0 030b 	sub.w	r3, r0, fp
    3d2e:	9301      	str	r3, [sp, #4]
    3d30:	066b      	lsls	r3, r5, #25
    3d32:	d562      	bpl.n	3dfa <__l_vfprintf+0x346>
    3d34:	9b01      	ldr	r3, [sp, #4]
    3d36:	f025 0101 	bic.w	r1, r5, #1
    3d3a:	429f      	cmp	r7, r3
    3d3c:	b289      	uxth	r1, r1
    3d3e:	f340 80a1 	ble.w	3e84 <__l_vfprintf+0x3d0>
    3d42:	2e00      	cmp	r6, #0
    3d44:	f000 8099 	beq.w	3e7a <__l_vfprintf+0x3c6>
    3d48:	f015 0210 	ands.w	r2, r5, #16
    3d4c:	f040 809c 	bne.w	3e88 <__l_vfprintf+0x3d4>
    3d50:	46bb      	mov	fp, r7
    3d52:	460d      	mov	r5, r1
    3d54:	e023      	b.n	3d9e <__l_vfprintf+0x2ea>
    3d56:	46aa      	mov	sl, r5
    3d58:	f85a 0b04 	ldr.w	r0, [sl], #4
    3d5c:	17c1      	asrs	r1, r0, #31
    3d5e:	e7d4      	b.n	3d0a <__l_vfprintf+0x256>
    3d60:	46aa      	mov	sl, r5
    3d62:	f41b 7f80 	tst.w	fp, #256	; 0x100
    3d66:	f85a 1b04 	ldr.w	r1, [sl], #4
    3d6a:	d101      	bne.n	3d70 <__l_vfprintf+0x2bc>
    3d6c:	4608      	mov	r0, r1
    3d6e:	e7f5      	b.n	3d5c <__l_vfprintf+0x2a8>
    3d70:	f41b 7f00 	tst.w	fp, #512	; 0x200
    3d74:	bf19      	ittee	ne
    3d76:	b248      	sxtbne	r0, r1
    3d78:	f341 11c0 	sbfxne	r1, r1, #7, #1
    3d7c:	b208      	sxtheq	r0, r1
    3d7e:	f341 31c0 	sbfxeq	r1, r1, #15, #1
    3d82:	e7c2      	b.n	3d0a <__l_vfprintf+0x256>
    3d84:	ea50 0301 	orrs.w	r3, r0, r1
    3d88:	d1c9      	bne.n	3d1e <__l_vfprintf+0x26a>
    3d8a:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3d8e:	d0c6      	beq.n	3d1e <__l_vfprintf+0x26a>
    3d90:	2f00      	cmp	r7, #0
    3d92:	d1c4      	bne.n	3d1e <__l_vfprintf+0x26a>
    3d94:	f02b 0211 	bic.w	r2, fp, #17
    3d98:	46bb      	mov	fp, r7
    3d9a:	9701      	str	r7, [sp, #4]
    3d9c:	b295      	uxth	r5, r2
    3d9e:	f240 4106 	movw	r1, #1030	; 0x406
    3da2:	ea15 0201 	ands.w	r2, r5, r1
    3da6:	bf1c      	itt	ne
    3da8:	f10b 0b01 	addne.w	fp, fp, #1
    3dac:	2200      	movne	r2, #0
    3dae:	e02c      	b.n	3e0a <__l_vfprintf+0x356>
    3db0:	f02b 0210 	bic.w	r2, fp, #16
    3db4:	230a      	movs	r3, #10
    3db6:	fa1f fb82 	uxth.w	fp, r2
    3dba:	f01b 0c80 	ands.w	ip, fp, #128	; 0x80
    3dbe:	d049      	beq.n	3e54 <__l_vfprintf+0x3a0>
    3dc0:	f41b 7100 	ands.w	r1, fp, #512	; 0x200
    3dc4:	bf15      	itete	ne
    3dc6:	3507      	addne	r5, #7
    3dc8:	46aa      	moveq	sl, r5
    3dca:	f025 0507 	bicne.w	r5, r5, #7
    3dce:	f85a 0b04 	ldreq.w	r0, [sl], #4
    3dd2:	bf1e      	ittt	ne
    3dd4:	46aa      	movne	sl, r5
    3dd6:	6869      	ldrne	r1, [r5, #4]
    3dd8:	f85a 0b08 	ldrne.w	r0, [sl], #8
    3ddc:	ea50 0501 	orrs.w	r5, r0, r1
    3de0:	d145      	bne.n	3e6e <__l_vfprintf+0x3ba>
    3de2:	f02b 0516 	bic.w	r5, fp, #22
    3de6:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3dea:	b2ad      	uxth	r5, r5
    3dec:	d042      	beq.n	3e74 <__l_vfprintf+0x3c0>
    3dee:	2f00      	cmp	r7, #0
    3df0:	d140      	bne.n	3e74 <__l_vfprintf+0x3c0>
    3df2:	f02b 0217 	bic.w	r2, fp, #23
    3df6:	9701      	str	r7, [sp, #4]
    3df8:	b295      	uxth	r5, r2
    3dfa:	f015 0210 	ands.w	r2, r5, #16
    3dfe:	d048      	beq.n	3e92 <__l_vfprintf+0x3de>
    3e00:	9b01      	ldr	r3, [sp, #4]
    3e02:	2e00      	cmp	r6, #0
    3e04:	d142      	bne.n	3e8c <__l_vfprintf+0x3d8>
    3e06:	f103 0b01 	add.w	fp, r3, #1
    3e0a:	0729      	lsls	r1, r5, #28
    3e0c:	d45a      	bmi.n	3ec4 <__l_vfprintf+0x410>
    3e0e:	07eb      	lsls	r3, r5, #31
    3e10:	d506      	bpl.n	3e20 <__l_vfprintf+0x36c>
    3e12:	45d9      	cmp	r9, fp
    3e14:	dd6f      	ble.n	3ef6 <__l_vfprintf+0x442>
    3e16:	eba9 030b 	sub.w	r3, r9, fp
    3e1a:	9901      	ldr	r1, [sp, #4]
    3e1c:	46cb      	mov	fp, r9
    3e1e:	185f      	adds	r7, r3, r1
    3e20:	465b      	mov	r3, fp
    3e22:	e049      	b.n	3eb8 <__l_vfprintf+0x404>
    3e24:	f04b 0b10 	orr.w	fp, fp, #16
    3e28:	2310      	movs	r3, #16
    3e2a:	2678      	movs	r6, #120	; 0x78
    3e2c:	e7c5      	b.n	3dba <__l_vfprintf+0x306>
    3e2e:	2b78      	cmp	r3, #120	; 0x78
    3e30:	d104      	bne.n	3e3c <__l_vfprintf+0x388>
    3e32:	f1c6 0378 	rsb	r3, r6, #120	; 0x78
    3e36:	f043 0310 	orr.w	r3, r3, #16
    3e3a:	e7be      	b.n	3dba <__l_vfprintf+0x306>
    3e3c:	4641      	mov	r1, r8
    3e3e:	2025      	movs	r0, #37	; 0x25
    3e40:	9b02      	ldr	r3, [sp, #8]
    3e42:	4798      	blx	r3
    3e44:	2800      	cmp	r0, #0
    3e46:	f6ff af47 	blt.w	3cd8 <__l_vfprintf+0x224>
    3e4a:	3402      	adds	r4, #2
    3e4c:	e647      	b.n	3ade <__l_vfprintf+0x2a>
    3e4e:	2308      	movs	r3, #8
    3e50:	2600      	movs	r6, #0
    3e52:	e7b2      	b.n	3dba <__l_vfprintf+0x306>
    3e54:	46aa      	mov	sl, r5
    3e56:	f41b 7180 	ands.w	r1, fp, #256	; 0x100
    3e5a:	f85a 0b04 	ldr.w	r0, [sl], #4
    3e5e:	d0bd      	beq.n	3ddc <__l_vfprintf+0x328>
    3e60:	f41b 7100 	ands.w	r1, fp, #512	; 0x200
    3e64:	bf1a      	itte	ne
    3e66:	b2c0      	uxtbne	r0, r0
    3e68:	4661      	movne	r1, ip
    3e6a:	b280      	uxtheq	r0, r0
    3e6c:	e7b6      	b.n	3ddc <__l_vfprintf+0x328>
    3e6e:	f02b 0206 	bic.w	r2, fp, #6
    3e72:	b295      	uxth	r5, r2
    3e74:	f10d 0b18 	add.w	fp, sp, #24
    3e78:	e754      	b.n	3d24 <__l_vfprintf+0x270>
    3e7a:	f025 0511 	bic.w	r5, r5, #17
    3e7e:	46bb      	mov	fp, r7
    3e80:	b2ad      	uxth	r5, r5
    3e82:	e78c      	b.n	3d9e <__l_vfprintf+0x2ea>
    3e84:	460d      	mov	r5, r1
    3e86:	e7b8      	b.n	3dfa <__l_vfprintf+0x346>
    3e88:	463b      	mov	r3, r7
    3e8a:	460d      	mov	r5, r1
    3e8c:	f103 0b02 	add.w	fp, r3, #2
    3e90:	e7bb      	b.n	3e0a <__l_vfprintf+0x356>
    3e92:	f8dd b004 	ldr.w	fp, [sp, #4]
    3e96:	e782      	b.n	3d9e <__l_vfprintf+0x2ea>
    3e98:	000053ea 	.word	0x000053ea
    3e9c:	000053e3 	.word	0x000053e3
    3ea0:	e9cd 3204 	strd	r3, r2, [sp, #16]
    3ea4:	4641      	mov	r1, r8
    3ea6:	2020      	movs	r0, #32
    3ea8:	9b02      	ldr	r3, [sp, #8]
    3eaa:	4798      	blx	r3
    3eac:	2800      	cmp	r0, #0
    3eae:	f6ff af13 	blt.w	3cd8 <__l_vfprintf+0x224>
    3eb2:	9b04      	ldr	r3, [sp, #16]
    3eb4:	9a05      	ldr	r2, [sp, #20]
    3eb6:	3301      	adds	r3, #1
    3eb8:	4599      	cmp	r9, r3
    3eba:	dcf1      	bgt.n	3ea0 <__l_vfprintf+0x3ec>
    3ebc:	eba4 010b 	sub.w	r1, r4, fp
    3ec0:	469b      	mov	fp, r3
    3ec2:	18cc      	adds	r4, r1, r3
    3ec4:	b30a      	cbz	r2, 3f0a <__l_vfprintf+0x456>
    3ec6:	4641      	mov	r1, r8
    3ec8:	2030      	movs	r0, #48	; 0x30
    3eca:	9b02      	ldr	r3, [sp, #8]
    3ecc:	4798      	blx	r3
    3ece:	2800      	cmp	r0, #0
    3ed0:	f6ff af02 	blt.w	3cd8 <__l_vfprintf+0x224>
    3ed4:	b98e      	cbnz	r6, 3efa <__l_vfprintf+0x446>
    3ed6:	3401      	adds	r4, #1
    3ed8:	4427      	add	r7, r4
    3eda:	1b39      	subs	r1, r7, r4
    3edc:	9b01      	ldr	r3, [sp, #4]
    3ede:	4299      	cmp	r1, r3
    3ee0:	dc24      	bgt.n	3f2c <__l_vfprintf+0x478>
    3ee2:	461d      	mov	r5, r3
    3ee4:	bb55      	cbnz	r5, 3f3c <__l_vfprintf+0x488>
    3ee6:	9a01      	ldr	r2, [sp, #4]
    3ee8:	eba9 090b 	sub.w	r9, r9, fp
    3eec:	4655      	mov	r5, sl
    3eee:	4422      	add	r2, r4
    3ef0:	4614      	mov	r4, r2
    3ef2:	4491      	add	r9, r2
    3ef4:	e033      	b.n	3f5e <__l_vfprintf+0x4aa>
    3ef6:	9f01      	ldr	r7, [sp, #4]
    3ef8:	e792      	b.n	3e20 <__l_vfprintf+0x36c>
    3efa:	3402      	adds	r4, #2
    3efc:	4641      	mov	r1, r8
    3efe:	4630      	mov	r0, r6
    3f00:	9b02      	ldr	r3, [sp, #8]
    3f02:	4798      	blx	r3
    3f04:	2800      	cmp	r0, #0
    3f06:	dae7      	bge.n	3ed8 <__l_vfprintf+0x424>
    3f08:	e6e6      	b.n	3cd8 <__l_vfprintf+0x224>
    3f0a:	f240 4106 	movw	r1, #1030	; 0x406
    3f0e:	420d      	tst	r5, r1
    3f10:	d0e2      	beq.n	3ed8 <__l_vfprintf+0x424>
    3f12:	f015 0f02 	tst.w	r5, #2
    3f16:	f104 0401 	add.w	r4, r4, #1
    3f1a:	4641      	mov	r1, r8
    3f1c:	bf14      	ite	ne
    3f1e:	202b      	movne	r0, #43	; 0x2b
    3f20:	2020      	moveq	r0, #32
    3f22:	f415 6f80 	tst.w	r5, #1024	; 0x400
    3f26:	bf18      	it	ne
    3f28:	202d      	movne	r0, #45	; 0x2d
    3f2a:	e7e9      	b.n	3f00 <__l_vfprintf+0x44c>
    3f2c:	4641      	mov	r1, r8
    3f2e:	2030      	movs	r0, #48	; 0x30
    3f30:	9b02      	ldr	r3, [sp, #8]
    3f32:	3401      	adds	r4, #1
    3f34:	4798      	blx	r3
    3f36:	2800      	cmp	r0, #0
    3f38:	dacf      	bge.n	3eda <__l_vfprintf+0x426>
    3f3a:	e6cd      	b.n	3cd8 <__l_vfprintf+0x224>
    3f3c:	ab06      	add	r3, sp, #24
    3f3e:	3d01      	subs	r5, #1
    3f40:	4641      	mov	r1, r8
    3f42:	5d58      	ldrb	r0, [r3, r5]
    3f44:	9b02      	ldr	r3, [sp, #8]
    3f46:	4798      	blx	r3
    3f48:	2800      	cmp	r0, #0
    3f4a:	dacb      	bge.n	3ee4 <__l_vfprintf+0x430>
    3f4c:	e6c4      	b.n	3cd8 <__l_vfprintf+0x224>
    3f4e:	4641      	mov	r1, r8
    3f50:	2020      	movs	r0, #32
    3f52:	9b02      	ldr	r3, [sp, #8]
    3f54:	3401      	adds	r4, #1
    3f56:	4798      	blx	r3
    3f58:	2800      	cmp	r0, #0
    3f5a:	f6ff aebd 	blt.w	3cd8 <__l_vfprintf+0x224>
    3f5e:	eba9 0304 	sub.w	r3, r9, r4
    3f62:	2b00      	cmp	r3, #0
    3f64:	dcf3      	bgt.n	3f4e <__l_vfprintf+0x49a>
    3f66:	e5c1      	b.n	3aec <__l_vfprintf+0x38>

00003f68 <_OffsetAbsSyms>:
    3f68:	4770      	bx	lr

00003f6a <chunk_field>:
    3f6a:	6883      	ldr	r3, [r0, #8]
    3f6c:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    3f70:	f5b3 4f00 	cmp.w	r3, #32768	; 0x8000
    3f74:	bf2c      	ite	cs
    3f76:	f851 0022 	ldrcs.w	r0, [r1, r2, lsl #2]
    3f7a:	f831 0012 	ldrhcc.w	r0, [r1, r2, lsl #1]
    3f7e:	4770      	bx	lr

00003f80 <chunk_set>:
    3f80:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    3f84:	6880      	ldr	r0, [r0, #8]
    3f86:	f5b0 4f00 	cmp.w	r0, #32768	; 0x8000
    3f8a:	bf2c      	ite	cs
    3f8c:	f841 3022 	strcs.w	r3, [r1, r2, lsl #2]
    3f90:	f821 3012 	strhcc.w	r3, [r1, r2, lsl #1]
    3f94:	4770      	bx	lr

00003f96 <chunk_size>:
    3f96:	2201      	movs	r2, #1
    3f98:	b508      	push	{r3, lr}
    3f9a:	f7ff ffe6 	bl	3f6a <chunk_field>
    3f9e:	40d0      	lsrs	r0, r2
    3fa0:	bd08      	pop	{r3, pc}

00003fa2 <set_chunk_used>:
    3fa2:	6883      	ldr	r3, [r0, #8]
    3fa4:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    3fa8:	f5b3 4f00 	cmp.w	r3, #32768	; 0x8000
    3fac:	d308      	bcc.n	3fc0 <set_chunk_used+0x1e>
    3fae:	684b      	ldr	r3, [r1, #4]
    3fb0:	b11a      	cbz	r2, 3fba <set_chunk_used+0x18>
    3fb2:	f043 0301 	orr.w	r3, r3, #1
    3fb6:	604b      	str	r3, [r1, #4]
    3fb8:	4770      	bx	lr
    3fba:	f023 0301 	bic.w	r3, r3, #1
    3fbe:	e7fa      	b.n	3fb6 <set_chunk_used+0x14>
    3fc0:	884b      	ldrh	r3, [r1, #2]
    3fc2:	b11a      	cbz	r2, 3fcc <set_chunk_used+0x2a>
    3fc4:	f043 0301 	orr.w	r3, r3, #1
    3fc8:	804b      	strh	r3, [r1, #2]
    3fca:	4770      	bx	lr
    3fcc:	f023 0301 	bic.w	r3, r3, #1
    3fd0:	e7fa      	b.n	3fc8 <set_chunk_used+0x26>

00003fd2 <set_chunk_size>:
    3fd2:	0053      	lsls	r3, r2, #1
    3fd4:	2201      	movs	r2, #1
    3fd6:	f7ff bfd3 	b.w	3f80 <chunk_set>

00003fda <bucket_idx.isra.0>:
    3fda:	f5b0 4f00 	cmp.w	r0, #32768	; 0x8000
    3fde:	bf34      	ite	cc
    3fe0:	2304      	movcc	r3, #4
    3fe2:	2308      	movcs	r3, #8
    3fe4:	1c48      	adds	r0, r1, #1
    3fe6:	3308      	adds	r3, #8
    3fe8:	eba0 00d3 	sub.w	r0, r0, r3, lsr #3
    3fec:	fab0 f080 	clz	r0, r0
    3ff0:	f1c0 001f 	rsb	r0, r0, #31
    3ff4:	4770      	bx	lr

00003ff6 <free_list_add>:
    3ff6:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    3ffa:	460d      	mov	r5, r1
    3ffc:	6886      	ldr	r6, [r0, #8]
    3ffe:	4604      	mov	r4, r0
    4000:	f7ff ffc9 	bl	3f96 <chunk_size>
    4004:	f5b6 4f00 	cmp.w	r6, #32768	; 0x8000
    4008:	4601      	mov	r1, r0
    400a:	d301      	bcc.n	4010 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x10>
    400c:	2801      	cmp	r0, #1
    400e:	d032      	beq.n	4076 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x76>
    4010:	4630      	mov	r0, r6
    4012:	f7ff ffe2 	bl	3fda <bucket_idx.isra.0>
    4016:	eb04 0180 	add.w	r1, r4, r0, lsl #2
    401a:	690e      	ldr	r6, [r1, #16]
    401c:	b996      	cbnz	r6, 4044 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x44>
    401e:	2201      	movs	r2, #1
    4020:	68e3      	ldr	r3, [r4, #12]
    4022:	4082      	lsls	r2, r0
    4024:	4313      	orrs	r3, r2
    4026:	60e3      	str	r3, [r4, #12]
    4028:	2202      	movs	r2, #2
    402a:	610d      	str	r5, [r1, #16]
    402c:	462b      	mov	r3, r5
    402e:	4629      	mov	r1, r5
    4030:	4620      	mov	r0, r4
    4032:	f7ff ffa5 	bl	3f80 <chunk_set>
    4036:	2203      	movs	r2, #3
    4038:	4629      	mov	r1, r5
    403a:	4620      	mov	r0, r4
    403c:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    4040:	f7ff bf9e 	b.w	3f80 <chunk_set>
    4044:	2202      	movs	r2, #2
    4046:	4631      	mov	r1, r6
    4048:	4620      	mov	r0, r4
    404a:	f7ff ff8e 	bl	3f6a <chunk_field>
    404e:	4607      	mov	r7, r0
    4050:	4603      	mov	r3, r0
    4052:	4629      	mov	r1, r5
    4054:	4620      	mov	r0, r4
    4056:	f7ff ff93 	bl	3f80 <chunk_set>
    405a:	2203      	movs	r2, #3
    405c:	4633      	mov	r3, r6
    405e:	4629      	mov	r1, r5
    4060:	4620      	mov	r0, r4
    4062:	f7ff ff8d 	bl	3f80 <chunk_set>
    4066:	4639      	mov	r1, r7
    4068:	462b      	mov	r3, r5
    406a:	4620      	mov	r0, r4
    406c:	f7ff ff88 	bl	3f80 <chunk_set>
    4070:	2202      	movs	r2, #2
    4072:	4631      	mov	r1, r6
    4074:	e7e1      	b.n	403a <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x3a>
    4076:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

0000407a <sys_heap_init>:
    407a:	f5b2 2f80 	cmp.w	r2, #262144	; 0x40000
    407e:	bf2c      	ite	cs
    4080:	2308      	movcs	r3, #8
    4082:	2304      	movcc	r3, #4
    4084:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    4088:	2600      	movs	r6, #0
    408a:	1ad2      	subs	r2, r2, r3
    408c:	188c      	adds	r4, r1, r2
    408e:	1dcd      	adds	r5, r1, #7
    4090:	f025 0507 	bic.w	r5, r5, #7
    4094:	f024 0407 	bic.w	r4, r4, #7
    4098:	1b64      	subs	r4, r4, r5
    409a:	08e4      	lsrs	r4, r4, #3
    409c:	6005      	str	r5, [r0, #0]
    409e:	4621      	mov	r1, r4
    40a0:	4620      	mov	r0, r4
    40a2:	60ac      	str	r4, [r5, #8]
    40a4:	60ee      	str	r6, [r5, #12]
    40a6:	f7ff ff98 	bl	3fda <bucket_idx.isra.0>
    40aa:	1d42      	adds	r2, r0, #5
    40ac:	0092      	lsls	r2, r2, #2
    40ae:	3001      	adds	r0, #1
    40b0:	f102 0707 	add.w	r7, r2, #7
    40b4:	ea4f 07d7 	mov.w	r7, r7, lsr #3
    40b8:	4631      	mov	r1, r6
    40ba:	f1a2 0210 	sub.w	r2, r2, #16
    40be:	f105 0010 	add.w	r0, r5, #16
    40c2:	bfb8      	it	lt
    40c4:	4632      	movlt	r2, r6
    40c6:	f000 fd42 	bl	4b4e <memset>
    40ca:	463a      	mov	r2, r7
    40cc:	4631      	mov	r1, r6
    40ce:	4628      	mov	r0, r5
    40d0:	f7ff ff7f 	bl	3fd2 <set_chunk_size>
    40d4:	4633      	mov	r3, r6
    40d6:	4632      	mov	r2, r6
    40d8:	4631      	mov	r1, r6
    40da:	4628      	mov	r0, r5
    40dc:	f7ff ff50 	bl	3f80 <chunk_set>
    40e0:	eba4 0807 	sub.w	r8, r4, r7
    40e4:	4628      	mov	r0, r5
    40e6:	4631      	mov	r1, r6
    40e8:	2201      	movs	r2, #1
    40ea:	f7ff ff5a 	bl	3fa2 <set_chunk_used>
    40ee:	4642      	mov	r2, r8
    40f0:	4639      	mov	r1, r7
    40f2:	f7ff ff6e 	bl	3fd2 <set_chunk_size>
    40f6:	463b      	mov	r3, r7
    40f8:	4632      	mov	r2, r6
    40fa:	4639      	mov	r1, r7
    40fc:	4628      	mov	r0, r5
    40fe:	f7ff ff3f 	bl	3f80 <chunk_set>
    4102:	4621      	mov	r1, r4
    4104:	4628      	mov	r0, r5
    4106:	f7ff ff64 	bl	3fd2 <set_chunk_size>
    410a:	4643      	mov	r3, r8
    410c:	4632      	mov	r2, r6
    410e:	4621      	mov	r1, r4
    4110:	4628      	mov	r0, r5
    4112:	f7ff ff35 	bl	3f80 <chunk_set>
    4116:	4621      	mov	r1, r4
    4118:	4628      	mov	r0, r5
    411a:	2201      	movs	r2, #1
    411c:	f7ff ff41 	bl	3fa2 <set_chunk_used>
    4120:	4639      	mov	r1, r7
    4122:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    4126:	f7ff bf66 	b.w	3ff6 <free_list_add>

0000412a <arch_printk_char_out>:
    412a:	2000      	movs	r0, #0
    412c:	4770      	bx	lr

0000412e <printk>:
    412e:	b40f      	push	{r0, r1, r2, r3}
    4130:	b507      	push	{r0, r1, r2, lr}
    4132:	a904      	add	r1, sp, #16
    4134:	f851 0b04 	ldr.w	r0, [r1], #4
    4138:	9101      	str	r1, [sp, #4]
    413a:	f7fc f9bf 	bl	4bc <vprintk>
    413e:	b003      	add	sp, #12
    4140:	f85d eb04 	ldr.w	lr, [sp], #4
    4144:	b004      	add	sp, #16
    4146:	4770      	bx	lr

00004148 <process_recheck>:
    4148:	8b03      	ldrh	r3, [r0, #24]
    414a:	f013 0307 	ands.w	r3, r3, #7
    414e:	d105      	bne.n	415c <process_recheck+0x14>
    4150:	6803      	ldr	r3, [r0, #0]
    4152:	2b00      	cmp	r3, #0
    4154:	bf0c      	ite	eq
    4156:	2000      	moveq	r0, #0
    4158:	2003      	movne	r0, #3
    415a:	4770      	bx	lr
    415c:	2b02      	cmp	r3, #2
    415e:	d105      	bne.n	416c <process_recheck+0x24>
    4160:	8b40      	ldrh	r0, [r0, #26]
    4162:	fab0 f080 	clz	r0, r0
    4166:	0940      	lsrs	r0, r0, #5
    4168:	0080      	lsls	r0, r0, #2
    416a:	4770      	bx	lr
    416c:	2b01      	cmp	r3, #1
    416e:	d105      	bne.n	417c <process_recheck+0x34>
    4170:	6803      	ldr	r3, [r0, #0]
    4172:	2b00      	cmp	r3, #0
    4174:	bf0c      	ite	eq
    4176:	2000      	moveq	r0, #0
    4178:	2005      	movne	r0, #5
    417a:	4770      	bx	lr
    417c:	2000      	movs	r0, #0
    417e:	4770      	bx	lr

00004180 <validate_args>:
    4180:	b510      	push	{r4, lr}
    4182:	460c      	mov	r4, r1
    4184:	b100      	cbz	r0, 4188 <validate_args+0x8>
    4186:	b911      	cbnz	r1, 418e <validate_args+0xe>
    4188:	f06f 0015 	mvn.w	r0, #21
    418c:	bd10      	pop	{r4, pc}
    418e:	1d08      	adds	r0, r1, #4
    4190:	f000 f893 	bl	42ba <sys_notify_validate>
    4194:	2800      	cmp	r0, #0
    4196:	d1f9      	bne.n	418c <validate_args+0xc>
    4198:	68a3      	ldr	r3, [r4, #8]
    419a:	2b03      	cmp	r3, #3
    419c:	d9f6      	bls.n	418c <validate_args+0xc>
    419e:	e7f3      	b.n	4188 <validate_args+0x8>

000041a0 <notify_one>:
    41a0:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    41a4:	460d      	mov	r5, r1
    41a6:	4607      	mov	r7, r0
    41a8:	4619      	mov	r1, r3
    41aa:	1d28      	adds	r0, r5, #4
    41ac:	4690      	mov	r8, r2
    41ae:	461e      	mov	r6, r3
    41b0:	f000 f894 	bl	42dc <sys_notify_finalize>
    41b4:	4604      	mov	r4, r0
    41b6:	b138      	cbz	r0, 41c8 <notify_one+0x28>
    41b8:	4633      	mov	r3, r6
    41ba:	4642      	mov	r2, r8
    41bc:	4629      	mov	r1, r5
    41be:	4638      	mov	r0, r7
    41c0:	46a4      	mov	ip, r4
    41c2:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    41c6:	4760      	bx	ip
    41c8:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

000041cc <transition_complete>:
    41cc:	b410      	push	{r4}
    41ce:	f3ef 8211 	mrs	r2, BASEPRI
    41d2:	2420      	movs	r4, #32
    41d4:	f384 8812 	msr	BASEPRI_MAX, r4
    41d8:	f3bf 8f6f 	isb	sy
    41dc:	6141      	str	r1, [r0, #20]
    41de:	bc10      	pop	{r4}
    41e0:	2101      	movs	r1, #1
    41e2:	f7fc b99d 	b.w	520 <process_event>

000041e6 <onoff_manager_init>:
    41e6:	b538      	push	{r3, r4, r5, lr}
    41e8:	460c      	mov	r4, r1
    41ea:	4605      	mov	r5, r0
    41ec:	b158      	cbz	r0, 4206 <onoff_manager_init+0x20>
    41ee:	b151      	cbz	r1, 4206 <onoff_manager_init+0x20>
    41f0:	680b      	ldr	r3, [r1, #0]
    41f2:	b143      	cbz	r3, 4206 <onoff_manager_init+0x20>
    41f4:	684b      	ldr	r3, [r1, #4]
    41f6:	b133      	cbz	r3, 4206 <onoff_manager_init+0x20>
    41f8:	221c      	movs	r2, #28
    41fa:	2100      	movs	r1, #0
    41fc:	f000 fca7 	bl	4b4e <memset>
    4200:	2000      	movs	r0, #0
    4202:	612c      	str	r4, [r5, #16]
    4204:	bd38      	pop	{r3, r4, r5, pc}
    4206:	f06f 0015 	mvn.w	r0, #21
    420a:	e7fb      	b.n	4204 <onoff_manager_init+0x1e>

0000420c <onoff_request>:
    420c:	b570      	push	{r4, r5, r6, lr}
    420e:	4605      	mov	r5, r0
    4210:	460e      	mov	r6, r1
    4212:	f7ff ffb5 	bl	4180 <validate_args>
    4216:	1e04      	subs	r4, r0, #0
    4218:	db14      	blt.n	4244 <onoff_request+0x38>
    421a:	f3ef 8211 	mrs	r2, BASEPRI
    421e:	2320      	movs	r3, #32
    4220:	f383 8812 	msr	BASEPRI_MAX, r3
    4224:	f3bf 8f6f 	isb	sy
    4228:	f64f 71ff 	movw	r1, #65535	; 0xffff
    422c:	8b6b      	ldrh	r3, [r5, #26]
    422e:	8b2c      	ldrh	r4, [r5, #24]
    4230:	428b      	cmp	r3, r1
    4232:	f004 0407 	and.w	r4, r4, #7
    4236:	d107      	bne.n	4248 <onoff_request+0x3c>
    4238:	f382 8811 	msr	BASEPRI, r2
    423c:	f3bf 8f6f 	isb	sy
    4240:	f06f 040a 	mvn.w	r4, #10
    4244:	4620      	mov	r0, r4
    4246:	bd70      	pop	{r4, r5, r6, pc}
    4248:	2c02      	cmp	r4, #2
    424a:	d10c      	bne.n	4266 <onoff_request+0x5a>
    424c:	3301      	adds	r3, #1
    424e:	836b      	strh	r3, [r5, #26]
    4250:	f382 8811 	msr	BASEPRI, r2
    4254:	f3bf 8f6f 	isb	sy
    4258:	2300      	movs	r3, #0
    425a:	4622      	mov	r2, r4
    425c:	4631      	mov	r1, r6
    425e:	4628      	mov	r0, r5
    4260:	f7ff ff9e 	bl	41a0 <notify_one>
    4264:	e7ee      	b.n	4244 <onoff_request+0x38>
    4266:	2c06      	cmp	r4, #6
    4268:	d814      	bhi.n	4294 <onoff_request+0x88>
    426a:	e8df f004 	tbb	[pc, r4]
    426e:	1304      	.short	0x1304
    4270:	1a041313 	.word	0x1a041313
    4274:	04          	.byte	0x04
    4275:	00          	.byte	0x00
    4276:	2300      	movs	r3, #0
    4278:	6033      	str	r3, [r6, #0]
    427a:	686b      	ldr	r3, [r5, #4]
    427c:	b93b      	cbnz	r3, 428e <onoff_request+0x82>
    427e:	e9c5 6600 	strd	r6, r6, [r5]
    4282:	b9ac      	cbnz	r4, 42b0 <onoff_request+0xa4>
    4284:	2102      	movs	r1, #2
    4286:	4628      	mov	r0, r5
    4288:	f7fc f94a 	bl	520 <process_event>
    428c:	e7da      	b.n	4244 <onoff_request+0x38>
    428e:	601e      	str	r6, [r3, #0]
    4290:	606e      	str	r6, [r5, #4]
    4292:	e7f6      	b.n	4282 <onoff_request+0x76>
    4294:	f382 8811 	msr	BASEPRI, r2
    4298:	f3bf 8f6f 	isb	sy
    429c:	f06f 0404 	mvn.w	r4, #4
    42a0:	e7d0      	b.n	4244 <onoff_request+0x38>
    42a2:	f382 8811 	msr	BASEPRI, r2
    42a6:	f3bf 8f6f 	isb	sy
    42aa:	f06f 0485 	mvn.w	r4, #133	; 0x85
    42ae:	e7c9      	b.n	4244 <onoff_request+0x38>
    42b0:	f382 8811 	msr	BASEPRI, r2
    42b4:	f3bf 8f6f 	isb	sy
    42b8:	e7c4      	b.n	4244 <onoff_request+0x38>

000042ba <sys_notify_validate>:
    42ba:	4603      	mov	r3, r0
    42bc:	b158      	cbz	r0, 42d6 <sys_notify_validate+0x1c>
    42be:	6842      	ldr	r2, [r0, #4]
    42c0:	f002 0203 	and.w	r2, r2, #3
    42c4:	2a01      	cmp	r2, #1
    42c6:	d003      	beq.n	42d0 <sys_notify_validate+0x16>
    42c8:	2a03      	cmp	r2, #3
    42ca:	d104      	bne.n	42d6 <sys_notify_validate+0x1c>
    42cc:	6802      	ldr	r2, [r0, #0]
    42ce:	b112      	cbz	r2, 42d6 <sys_notify_validate+0x1c>
    42d0:	2000      	movs	r0, #0
    42d2:	6098      	str	r0, [r3, #8]
    42d4:	4770      	bx	lr
    42d6:	f06f 0015 	mvn.w	r0, #21
    42da:	4770      	bx	lr

000042dc <sys_notify_finalize>:
    42dc:	6842      	ldr	r2, [r0, #4]
    42de:	4603      	mov	r3, r0
    42e0:	f002 0203 	and.w	r2, r2, #3
    42e4:	2a03      	cmp	r2, #3
    42e6:	f04f 0200 	mov.w	r2, #0
    42ea:	6081      	str	r1, [r0, #8]
    42ec:	bf14      	ite	ne
    42ee:	4610      	movne	r0, r2
    42f0:	6800      	ldreq	r0, [r0, #0]
    42f2:	605a      	str	r2, [r3, #4]
    42f4:	4770      	bx	lr

000042f6 <_ConfigAbsSyms>:
    42f6:	4770      	bx	lr

000042f8 <z_arm_fatal_error>:
    42f8:	2801      	cmp	r0, #1
    42fa:	d101      	bne.n	4300 <z_arm_fatal_error+0x8>
    42fc:	f3ef 8305 	mrs	r3, IPSR
    4300:	f7fe bd3c 	b.w	2d7c <z_fatal_error>

00004304 <z_do_kernel_oops>:
    4304:	4601      	mov	r1, r0
    4306:	6800      	ldr	r0, [r0, #0]
    4308:	f7ff bff6 	b.w	42f8 <z_arm_fatal_error>

0000430c <z_arm_nmi>:
    430c:	b508      	push	{r3, lr}
    430e:	f7fc fa1b 	bl	748 <z_SysNmiOnReset>
    4312:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
    4316:	f7fc ba3b 	b.w	790 <z_arm_exc_exit>

0000431a <z_irq_spurious>:
    431a:	2100      	movs	r1, #0
    431c:	2001      	movs	r0, #1
    431e:	f7ff bfeb 	b.w	42f8 <z_arm_fatal_error>

00004322 <configure_builtin_stack_guard>:
    4322:	6e03      	ldr	r3, [r0, #96]	; 0x60
    4324:	f383 880b 	msr	PSPLIM, r3
    4328:	4770      	bx	lr

0000432a <arch_irq_unlock_outlined>:
    432a:	b661      	cpsie	f
    432c:	b662      	cpsie	i
    432e:	f380 8811 	msr	BASEPRI, r0
    4332:	f3bf 8f6f 	isb	sy
    4336:	4770      	bx	lr

00004338 <arch_cpu_idle>:
    4338:	b508      	push	{r3, lr}
    433a:	b672      	cpsid	i
    433c:	2300      	movs	r3, #0
    433e:	f383 8811 	msr	BASEPRI, r3
    4342:	f3bf 8f6f 	isb	sy
    4346:	f7fc ff6b 	bl	1220 <z_arm_on_enter_cpu_idle>
    434a:	b150      	cbz	r0, 4362 <arch_cpu_idle+0x2a>
    434c:	f3bf 8f4f 	dsb	sy
    4350:	bf30      	wfi
    4352:	bf00      	nop
    4354:	bf00      	nop
    4356:	bf00      	nop
    4358:	bf00      	nop
    435a:	bf00      	nop
    435c:	bf00      	nop
    435e:	bf00      	nop
    4360:	bf00      	nop
    4362:	b662      	cpsie	i
    4364:	f3bf 8f6f 	isb	sy
    4368:	bd08      	pop	{r3, pc}

0000436a <arch_cpu_atomic_idle>:
    436a:	b510      	push	{r4, lr}
    436c:	4604      	mov	r4, r0
    436e:	b672      	cpsid	i
    4370:	2300      	movs	r3, #0
    4372:	f383 8811 	msr	BASEPRI, r3
    4376:	f3bf 8f6f 	isb	sy
    437a:	f7fc ff51 	bl	1220 <z_arm_on_enter_cpu_idle>
    437e:	b150      	cbz	r0, 4396 <arch_cpu_atomic_idle+0x2c>
    4380:	f3bf 8f4f 	dsb	sy
    4384:	bf20      	wfe
    4386:	bf00      	nop
    4388:	bf00      	nop
    438a:	bf00      	nop
    438c:	bf00      	nop
    438e:	bf00      	nop
    4390:	bf00      	nop
    4392:	bf00      	nop
    4394:	bf00      	nop
    4396:	f384 8811 	msr	BASEPRI, r4
    439a:	f3bf 8f6f 	isb	sy
    439e:	b662      	cpsie	i
    43a0:	bd10      	pop	{r4, pc}

000043a2 <arm_cmse_mpu_region_get>:
    43a2:	e840 f300 	tt	r3, r0
    43a6:	f413 3f80 	tst.w	r3, #65536	; 0x10000
    43aa:	b2d8      	uxtb	r0, r3
    43ac:	bf08      	it	eq
    43ae:	f06f 0015 	mvneq.w	r0, #21
    43b2:	4770      	bx	lr

000043b4 <mpu_configure_region>:
    43b4:	b530      	push	{r4, r5, lr}
    43b6:	680c      	ldr	r4, [r1, #0]
    43b8:	684b      	ldr	r3, [r1, #4]
    43ba:	b085      	sub	sp, #20
    43bc:	890a      	ldrh	r2, [r1, #8]
    43be:	894d      	ldrh	r5, [r1, #10]
    43c0:	9400      	str	r4, [sp, #0]
    43c2:	3b01      	subs	r3, #1
    43c4:	f024 041f 	bic.w	r4, r4, #31
    43c8:	4423      	add	r3, r4
    43ca:	f002 021f 	and.w	r2, r2, #31
    43ce:	ea42 1245 	orr.w	r2, r2, r5, lsl #5
    43d2:	f023 031f 	bic.w	r3, r3, #31
    43d6:	4669      	mov	r1, sp
    43d8:	f88d 2008 	strb.w	r2, [sp, #8]
    43dc:	9303      	str	r3, [sp, #12]
    43de:	f7fc fcbd 	bl	d5c <region_allocate_and_init>
    43e2:	b005      	add	sp, #20
    43e4:	bd30      	pop	{r4, r5, pc}

000043e6 <picolibc_put>:
    43e6:	b508      	push	{r3, lr}
    43e8:	f7fc fe78 	bl	10dc <z_impl_zephyr_fputc>
    43ec:	2000      	movs	r0, #0
    43ee:	bd08      	pop	{r3, pc}

000043f0 <onoff_stop>:
    43f0:	460b      	mov	r3, r1
    43f2:	f04f 2250 	mov.w	r2, #1342197760	; 0x50005000
    43f6:	2101      	movs	r1, #1
    43f8:	f8c2 1614 	str.w	r1, [r2, #1556]	; 0x614
    43fc:	2100      	movs	r1, #0
    43fe:	4718      	bx	r3

00004400 <get_status>:
    4400:	220c      	movs	r2, #12
    4402:	6903      	ldr	r3, [r0, #16]
    4404:	b2c9      	uxtb	r1, r1
    4406:	fb01 3302 	mla	r3, r1, r2, r3
    440a:	6f98      	ldr	r0, [r3, #120]	; 0x78
    440c:	f000 0007 	and.w	r0, r0, #7
    4410:	4770      	bx	lr

00004412 <stop>:
    4412:	b570      	push	{r4, r5, r6, lr}
    4414:	b2c9      	uxtb	r1, r1
    4416:	6903      	ldr	r3, [r0, #16]
    4418:	f3ef 8511 	mrs	r5, BASEPRI
    441c:	2420      	movs	r4, #32
    441e:	f384 8812 	msr	BASEPRI_MAX, r4
    4422:	f3bf 8f6f 	isb	sy
    4426:	260c      	movs	r6, #12
    4428:	fb06 3401 	mla	r4, r6, r1, r3
    442c:	6fa4      	ldr	r4, [r4, #120]	; 0x78
    442e:	f014 04c0 	ands.w	r4, r4, #192	; 0xc0
    4432:	d008      	beq.n	4446 <stop+0x34>
    4434:	42a2      	cmp	r2, r4
    4436:	d006      	beq.n	4446 <stop+0x34>
    4438:	f385 8811 	msr	BASEPRI, r5
    443c:	f3bf 8f6f 	isb	sy
    4440:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    4444:	bd70      	pop	{r4, r5, r6, pc}
    4446:	2201      	movs	r2, #1
    4448:	fb06 3301 	mla	r3, r6, r1, r3
    444c:	679a      	str	r2, [r3, #120]	; 0x78
    444e:	f385 8811 	msr	BASEPRI, r5
    4452:	f3bf 8f6f 	isb	sy
    4456:	6843      	ldr	r3, [r0, #4]
    4458:	eb03 03c1 	add.w	r3, r3, r1, lsl #3
    445c:	685b      	ldr	r3, [r3, #4]
    445e:	4798      	blx	r3
    4460:	2000      	movs	r0, #0
    4462:	e7ef      	b.n	4444 <stop+0x32>

00004464 <api_stop>:
    4464:	2280      	movs	r2, #128	; 0x80
    4466:	f7ff bfd4 	b.w	4412 <stop>

0000446a <async_start>:
    446a:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    446c:	9f06      	ldr	r7, [sp, #24]
    446e:	6904      	ldr	r4, [r0, #16]
    4470:	b2c9      	uxtb	r1, r1
    4472:	f3ef 8611 	mrs	r6, BASEPRI
    4476:	2520      	movs	r5, #32
    4478:	f385 8812 	msr	BASEPRI_MAX, r5
    447c:	f3bf 8f6f 	isb	sy
    4480:	250c      	movs	r5, #12
    4482:	fb05 4401 	mla	r4, r5, r1, r4
    4486:	6fa5      	ldr	r5, [r4, #120]	; 0x78
    4488:	f005 0c07 	and.w	ip, r5, #7
    448c:	f1bc 0f01 	cmp.w	ip, #1
    4490:	d10c      	bne.n	44ac <async_start+0x42>
    4492:	67a7      	str	r7, [r4, #120]	; 0x78
    4494:	f386 8811 	msr	BASEPRI, r6
    4498:	f3bf 8f6f 	isb	sy
    449c:	e9c4 231c 	strd	r2, r3, [r4, #112]	; 0x70
    44a0:	6843      	ldr	r3, [r0, #4]
    44a2:	f853 3031 	ldr.w	r3, [r3, r1, lsl #3]
    44a6:	4798      	blx	r3
    44a8:	2000      	movs	r0, #0
    44aa:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    44ac:	f005 05c0 	and.w	r5, r5, #192	; 0xc0
    44b0:	42af      	cmp	r7, r5
    44b2:	f386 8811 	msr	BASEPRI, r6
    44b6:	f3bf 8f6f 	isb	sy
    44ba:	bf0c      	ite	eq
    44bc:	f06f 0077 	mvneq.w	r0, #119	; 0x77
    44c0:	f04f 30ff 	movne.w	r0, #4294967295	; 0xffffffff
    44c4:	e7f1      	b.n	44aa <async_start+0x40>

000044c6 <api_start>:
    44c6:	b513      	push	{r0, r1, r4, lr}
    44c8:	2480      	movs	r4, #128	; 0x80
    44ca:	9400      	str	r4, [sp, #0]
    44cc:	f7ff ffcd 	bl	446a <async_start>
    44d0:	b002      	add	sp, #8
    44d2:	bd10      	pop	{r4, pc}

000044d4 <onoff_started_callback>:
    44d4:	b410      	push	{r4}
    44d6:	241c      	movs	r4, #28
    44d8:	6900      	ldr	r0, [r0, #16]
    44da:	b2cb      	uxtb	r3, r1
    44dc:	fb03 0004 	mla	r0, r3, r4, r0
    44e0:	2100      	movs	r1, #0
    44e2:	bc10      	pop	{r4}
    44e4:	4710      	bx	r2

000044e6 <hfclkaudio_start>:
    44e6:	2003      	movs	r0, #3
    44e8:	f7fd bf90 	b.w	240c <nrfx_clock_start>

000044ec <hfclk192m_start>:
    44ec:	2002      	movs	r0, #2
    44ee:	f7fd bf8d 	b.w	240c <nrfx_clock_start>

000044f2 <lfclk_start>:
    44f2:	2000      	movs	r0, #0
    44f4:	f7fd bf8a 	b.w	240c <nrfx_clock_start>

000044f8 <hfclkaudio_stop>:
    44f8:	2003      	movs	r0, #3
    44fa:	f000 b98b 	b.w	4814 <nrfx_clock_stop>

000044fe <hfclk192m_stop>:
    44fe:	2002      	movs	r0, #2
    4500:	f000 b988 	b.w	4814 <nrfx_clock_stop>

00004504 <lfclk_stop>:
    4504:	2000      	movs	r0, #0
    4506:	f000 b985 	b.w	4814 <nrfx_clock_stop>

0000450a <blocking_start_callback>:
    450a:	4610      	mov	r0, r2
    450c:	f7fe bd74 	b.w	2ff8 <z_impl_k_sem_give>

00004510 <gpio_nrfx_port_get_raw>:
    4510:	6843      	ldr	r3, [r0, #4]
    4512:	2000      	movs	r0, #0
    4514:	685b      	ldr	r3, [r3, #4]
    4516:	691b      	ldr	r3, [r3, #16]
    4518:	600b      	str	r3, [r1, #0]
    451a:	4770      	bx	lr

0000451c <gpio_nrfx_port_set_masked_raw>:
    451c:	6843      	ldr	r3, [r0, #4]
    451e:	ea02 0001 	and.w	r0, r2, r1
    4522:	685b      	ldr	r3, [r3, #4]
    4524:	ea21 0102 	bic.w	r1, r1, r2
    4528:	6098      	str	r0, [r3, #8]
    452a:	2000      	movs	r0, #0
    452c:	60d9      	str	r1, [r3, #12]
    452e:	4770      	bx	lr

00004530 <gpio_nrfx_port_set_bits_raw>:
    4530:	6843      	ldr	r3, [r0, #4]
    4532:	2000      	movs	r0, #0
    4534:	685b      	ldr	r3, [r3, #4]
    4536:	6099      	str	r1, [r3, #8]
    4538:	4770      	bx	lr

0000453a <gpio_nrfx_port_clear_bits_raw>:
    453a:	6843      	ldr	r3, [r0, #4]
    453c:	2000      	movs	r0, #0
    453e:	685b      	ldr	r3, [r3, #4]
    4540:	60d9      	str	r1, [r3, #12]
    4542:	4770      	bx	lr

00004544 <gpio_nrfx_port_toggle_bits>:
    4544:	6843      	ldr	r3, [r0, #4]
    4546:	685a      	ldr	r2, [r3, #4]
    4548:	6853      	ldr	r3, [r2, #4]
    454a:	ea21 0003 	bic.w	r0, r1, r3
    454e:	400b      	ands	r3, r1
    4550:	6090      	str	r0, [r2, #8]
    4552:	2000      	movs	r0, #0
    4554:	60d3      	str	r3, [r2, #12]
    4556:	4770      	bx	lr

00004558 <gpio_nrfx_manage_callback>:
    4558:	b510      	push	{r4, lr}
    455a:	6903      	ldr	r3, [r0, #16]
    455c:	6858      	ldr	r0, [r3, #4]
    455e:	b1f8      	cbz	r0, 45a0 <gpio_nrfx_manage_callback+0x48>
    4560:	4288      	cmp	r0, r1
    4562:	d119      	bne.n	4598 <gpio_nrfx_manage_callback+0x40>
    4564:	689c      	ldr	r4, [r3, #8]
    4566:	6808      	ldr	r0, [r1, #0]
    4568:	42a1      	cmp	r1, r4
    456a:	6058      	str	r0, [r3, #4]
    456c:	d100      	bne.n	4570 <gpio_nrfx_manage_callback+0x18>
    456e:	6098      	str	r0, [r3, #8]
    4570:	2000      	movs	r0, #0
    4572:	6008      	str	r0, [r1, #0]
    4574:	b12a      	cbz	r2, 4582 <gpio_nrfx_manage_callback+0x2a>
    4576:	685a      	ldr	r2, [r3, #4]
    4578:	600a      	str	r2, [r1, #0]
    457a:	689a      	ldr	r2, [r3, #8]
    457c:	6059      	str	r1, [r3, #4]
    457e:	b902      	cbnz	r2, 4582 <gpio_nrfx_manage_callback+0x2a>
    4580:	6099      	str	r1, [r3, #8]
    4582:	2000      	movs	r0, #0
    4584:	e010      	b.n	45a8 <gpio_nrfx_manage_callback+0x50>
    4586:	4281      	cmp	r1, r0
    4588:	d106      	bne.n	4598 <gpio_nrfx_manage_callback+0x40>
    458a:	6808      	ldr	r0, [r1, #0]
    458c:	6020      	str	r0, [r4, #0]
    458e:	6898      	ldr	r0, [r3, #8]
    4590:	4281      	cmp	r1, r0
    4592:	d1ed      	bne.n	4570 <gpio_nrfx_manage_callback+0x18>
    4594:	609c      	str	r4, [r3, #8]
    4596:	e7eb      	b.n	4570 <gpio_nrfx_manage_callback+0x18>
    4598:	4604      	mov	r4, r0
    459a:	6800      	ldr	r0, [r0, #0]
    459c:	2800      	cmp	r0, #0
    459e:	d1f2      	bne.n	4586 <gpio_nrfx_manage_callback+0x2e>
    45a0:	2a00      	cmp	r2, #0
    45a2:	d1e8      	bne.n	4576 <gpio_nrfx_manage_callback+0x1e>
    45a4:	f06f 0015 	mvn.w	r0, #21
    45a8:	bd10      	pop	{r4, pc}

000045aa <pinctrl_lookup_state>:
    45aa:	b530      	push	{r4, r5, lr}
    45ac:	6843      	ldr	r3, [r0, #4]
    45ae:	6013      	str	r3, [r2, #0]
    45b0:	7a05      	ldrb	r5, [r0, #8]
    45b2:	6844      	ldr	r4, [r0, #4]
    45b4:	eb04 04c5 	add.w	r4, r4, r5, lsl #3
    45b8:	42a3      	cmp	r3, r4
    45ba:	d302      	bcc.n	45c2 <pinctrl_lookup_state+0x18>
    45bc:	f06f 0001 	mvn.w	r0, #1
    45c0:	bd30      	pop	{r4, r5, pc}
    45c2:	795c      	ldrb	r4, [r3, #5]
    45c4:	428c      	cmp	r4, r1
    45c6:	d001      	beq.n	45cc <pinctrl_lookup_state+0x22>
    45c8:	3308      	adds	r3, #8
    45ca:	e7f0      	b.n	45ae <pinctrl_lookup_state+0x4>
    45cc:	2000      	movs	r0, #0
    45ce:	e7f7      	b.n	45c0 <pinctrl_lookup_state+0x16>

000045d0 <uarte_nrfx_err_check>:
    45d0:	6843      	ldr	r3, [r0, #4]
    45d2:	681b      	ldr	r3, [r3, #0]
    45d4:	f8d3 0480 	ldr.w	r0, [r3, #1152]	; 0x480
    45d8:	f8c3 0480 	str.w	r0, [r3, #1152]	; 0x480
    45dc:	4770      	bx	lr

000045de <uarte_nrfx_poll_in>:
    45de:	6842      	ldr	r2, [r0, #4]
    45e0:	6813      	ldr	r3, [r2, #0]
    45e2:	f8d3 0110 	ldr.w	r0, [r3, #272]	; 0x110
    45e6:	b150      	cbz	r0, 45fe <uarte_nrfx_poll_in+0x20>
    45e8:	2000      	movs	r0, #0
    45ea:	6a12      	ldr	r2, [r2, #32]
    45ec:	7812      	ldrb	r2, [r2, #0]
    45ee:	700a      	strb	r2, [r1, #0]
    45f0:	f8c3 0110 	str.w	r0, [r3, #272]	; 0x110
    45f4:	f8d3 2110 	ldr.w	r2, [r3, #272]	; 0x110
    45f8:	2201      	movs	r2, #1
    45fa:	601a      	str	r2, [r3, #0]
    45fc:	4770      	bx	lr
    45fe:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    4602:	4770      	bx	lr

00004604 <is_tx_ready.isra.0>:
    4604:	6802      	ldr	r2, [r0, #0]
    4606:	4603      	mov	r3, r0
    4608:	f8d2 0158 	ldr.w	r0, [r2, #344]	; 0x158
    460c:	b940      	cbnz	r0, 4620 <is_tx_ready.isra.0+0x1c>
    460e:	685b      	ldr	r3, [r3, #4]
    4610:	07db      	lsls	r3, r3, #31
    4612:	d406      	bmi.n	4622 <is_tx_ready.isra.0+0x1e>
    4614:	f8d2 0120 	ldr.w	r0, [r2, #288]	; 0x120
    4618:	3800      	subs	r0, #0
    461a:	bf18      	it	ne
    461c:	2001      	movne	r0, #1
    461e:	4770      	bx	lr
    4620:	2001      	movs	r0, #1
    4622:	4770      	bx	lr

00004624 <uarte_nrfx_isr_int>:
    4624:	6843      	ldr	r3, [r0, #4]
    4626:	681b      	ldr	r3, [r3, #0]
    4628:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    462c:	05d2      	lsls	r2, r2, #23
    462e:	d517      	bpl.n	4660 <uarte_nrfx_isr_int+0x3c>
    4630:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    4634:	b1a2      	cbz	r2, 4660 <uarte_nrfx_isr_int+0x3c>
    4636:	f3ef 8211 	mrs	r2, BASEPRI
    463a:	2120      	movs	r1, #32
    463c:	f381 8812 	msr	BASEPRI_MAX, r1
    4640:	f3bf 8f6f 	isb	sy
    4644:	f8d3 1120 	ldr.w	r1, [r3, #288]	; 0x120
    4648:	b131      	cbz	r1, 4658 <uarte_nrfx_isr_int+0x34>
    464a:	2100      	movs	r1, #0
    464c:	f8c3 1120 	str.w	r1, [r3, #288]	; 0x120
    4650:	f8d3 1120 	ldr.w	r1, [r3, #288]	; 0x120
    4654:	2101      	movs	r1, #1
    4656:	60d9      	str	r1, [r3, #12]
    4658:	f382 8811 	msr	BASEPRI, r2
    465c:	f3bf 8f6f 	isb	sy
    4660:	f8d3 3158 	ldr.w	r3, [r3, #344]	; 0x158
    4664:	4770      	bx	lr

00004666 <event_clear>:
    4666:	2200      	movs	r2, #0
    4668:	f100 0350 	add.w	r3, r0, #80	; 0x50
    466c:	009b      	lsls	r3, r3, #2
    466e:	b29b      	uxth	r3, r3
    4670:	f103 2350 	add.w	r3, r3, #1342197760	; 0x50005000
    4674:	f503 3380 	add.w	r3, r3, #65536	; 0x10000
    4678:	601a      	str	r2, [r3, #0]
    467a:	681b      	ldr	r3, [r3, #0]
    467c:	4770      	bx	lr

0000467e <sys_clock_cycle_get_32>:
    467e:	b508      	push	{r3, lr}
    4680:	f7fd fbca 	bl	1e18 <z_nrf_rtc_timer_read>
    4684:	bd08      	pop	{r3, pc}

00004686 <nrfx_isr>:
    4686:	4700      	bx	r0

00004688 <nrfx_busy_wait>:
    4688:	f000 b946 	b.w	4918 <z_impl_k_busy_wait>

0000468c <nrfx_gppi_event_endpoint_setup>:
    468c:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    4690:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    4694:	4770      	bx	lr

00004696 <nrfx_gppi_task_endpoint_setup>:
    4696:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    469a:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    469e:	4770      	bx	lr

000046a0 <nrfx_gppi_channel_endpoints_setup>:
    46a0:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    46a4:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    46a8:	f8c2 0080 	str.w	r0, [r2, #128]	; 0x80
    46ac:	4770      	bx	lr

000046ae <nrfx_gppi_channel_alloc>:
    46ae:	f7fd bf6d 	b.w	258c <nrfx_dppi_channel_alloc>

000046b2 <clock_stop>:
    46b2:	b573      	push	{r0, r1, r4, r5, r6, lr}
    46b4:	2803      	cmp	r0, #3
    46b6:	d85d      	bhi.n	4774 <clock_stop+0xc2>
    46b8:	e8df f000 	tbb	[pc, r0]
    46bc:	34261802 	.word	0x34261802
    46c0:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    46c4:	2202      	movs	r2, #2
    46c6:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    46ca:	2201      	movs	r2, #1
    46cc:	60da      	str	r2, [r3, #12]
    46ce:	2200      	movs	r2, #0
    46d0:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    46d4:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    46d8:	2400      	movs	r4, #0
    46da:	2301      	movs	r3, #1
    46dc:	f88d 3007 	strb.w	r3, [sp, #7]
    46e0:	2803      	cmp	r0, #3
    46e2:	d847      	bhi.n	4774 <clock_stop+0xc2>
    46e4:	e8df f000 	tbb	[pc, r0]
    46e8:	8265482c 	.word	0x8265482c
    46ec:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    46f0:	2201      	movs	r2, #1
    46f2:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    46f6:	605a      	str	r2, [r3, #4]
    46f8:	2200      	movs	r2, #0
    46fa:	f8c3 2100 	str.w	r2, [r3, #256]	; 0x100
    46fe:	f8d3 3100 	ldr.w	r3, [r3, #256]	; 0x100
    4702:	f10d 0407 	add.w	r4, sp, #7
    4706:	e7e8      	b.n	46da <clock_stop+0x28>
    4708:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    470c:	f44f 7200 	mov.w	r2, #512	; 0x200
    4710:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    4714:	2201      	movs	r2, #1
    4716:	625a      	str	r2, [r3, #36]	; 0x24
    4718:	2200      	movs	r2, #0
    471a:	f8c3 2124 	str.w	r2, [r3, #292]	; 0x124
    471e:	f8d3 3124 	ldr.w	r3, [r3, #292]	; 0x124
    4722:	e7d9      	b.n	46d8 <clock_stop+0x26>
    4724:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    4728:	f44f 7280 	mov.w	r2, #256	; 0x100
    472c:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    4730:	2201      	movs	r2, #1
    4732:	61da      	str	r2, [r3, #28]
    4734:	2200      	movs	r2, #0
    4736:	f8c3 2120 	str.w	r2, [r3, #288]	; 0x120
    473a:	f8d3 3120 	ldr.w	r3, [r3, #288]	; 0x120
    473e:	e7cb      	b.n	46d8 <clock_stop+0x26>
    4740:	f242 7510 	movw	r5, #10000	; 0x2710
    4744:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    4748:	f8d6 3418 	ldr.w	r3, [r6, #1048]	; 0x418
    474c:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    4750:	b934      	cbnz	r4, 4760 <clock_stop+0xae>
    4752:	b17b      	cbz	r3, 4774 <clock_stop+0xc2>
    4754:	2001      	movs	r0, #1
    4756:	f7ff ff97 	bl	4688 <nrfx_busy_wait>
    475a:	3d01      	subs	r5, #1
    475c:	d1f4      	bne.n	4748 <clock_stop+0x96>
    475e:	e009      	b.n	4774 <clock_stop+0xc2>
    4760:	f8d6 2418 	ldr.w	r2, [r6, #1048]	; 0x418
    4764:	f002 0203 	and.w	r2, r2, #3
    4768:	7022      	strb	r2, [r4, #0]
    476a:	b11b      	cbz	r3, 4774 <clock_stop+0xc2>
    476c:	f89d 0007 	ldrb.w	r0, [sp, #7]
    4770:	2801      	cmp	r0, #1
    4772:	d0f0      	beq.n	4756 <clock_stop+0xa4>
    4774:	b002      	add	sp, #8
    4776:	bd70      	pop	{r4, r5, r6, pc}
    4778:	f242 7510 	movw	r5, #10000	; 0x2710
    477c:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    4780:	f8d6 340c 	ldr.w	r3, [r6, #1036]	; 0x40c
    4784:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    4788:	b93c      	cbnz	r4, 479a <clock_stop+0xe8>
    478a:	2b00      	cmp	r3, #0
    478c:	d0f2      	beq.n	4774 <clock_stop+0xc2>
    478e:	2001      	movs	r0, #1
    4790:	f7ff ff7a 	bl	4688 <nrfx_busy_wait>
    4794:	3d01      	subs	r5, #1
    4796:	d1f3      	bne.n	4780 <clock_stop+0xce>
    4798:	e7ec      	b.n	4774 <clock_stop+0xc2>
    479a:	f8d6 240c 	ldr.w	r2, [r6, #1036]	; 0x40c
    479e:	f002 0201 	and.w	r2, r2, #1
    47a2:	7022      	strb	r2, [r4, #0]
    47a4:	2b00      	cmp	r3, #0
    47a6:	d0e5      	beq.n	4774 <clock_stop+0xc2>
    47a8:	f89d 0007 	ldrb.w	r0, [sp, #7]
    47ac:	2801      	cmp	r0, #1
    47ae:	d0ef      	beq.n	4790 <clock_stop+0xde>
    47b0:	e7e0      	b.n	4774 <clock_stop+0xc2>
    47b2:	f242 7510 	movw	r5, #10000	; 0x2710
    47b6:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    47ba:	f8d6 345c 	ldr.w	r3, [r6, #1116]	; 0x45c
    47be:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    47c2:	b93c      	cbnz	r4, 47d4 <clock_stop+0x122>
    47c4:	2b00      	cmp	r3, #0
    47c6:	d0d5      	beq.n	4774 <clock_stop+0xc2>
    47c8:	2001      	movs	r0, #1
    47ca:	f7ff ff5d 	bl	4688 <nrfx_busy_wait>
    47ce:	3d01      	subs	r5, #1
    47d0:	d1f3      	bne.n	47ba <clock_stop+0x108>
    47d2:	e7cf      	b.n	4774 <clock_stop+0xc2>
    47d4:	f8d6 245c 	ldr.w	r2, [r6, #1116]	; 0x45c
    47d8:	f002 0201 	and.w	r2, r2, #1
    47dc:	7022      	strb	r2, [r4, #0]
    47de:	2b00      	cmp	r3, #0
    47e0:	d0c8      	beq.n	4774 <clock_stop+0xc2>
    47e2:	f89d 0007 	ldrb.w	r0, [sp, #7]
    47e6:	2801      	cmp	r0, #1
    47e8:	d0ef      	beq.n	47ca <clock_stop+0x118>
    47ea:	e7c3      	b.n	4774 <clock_stop+0xc2>
    47ec:	f242 7510 	movw	r5, #10000	; 0x2710
    47f0:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    47f4:	f8d6 3454 	ldr.w	r3, [r6, #1108]	; 0x454
    47f8:	03db      	lsls	r3, r3, #15
    47fa:	d5bb      	bpl.n	4774 <clock_stop+0xc2>
    47fc:	b92c      	cbnz	r4, 480a <clock_stop+0x158>
    47fe:	2001      	movs	r0, #1
    4800:	f7ff ff42 	bl	4688 <nrfx_busy_wait>
    4804:	3d01      	subs	r5, #1
    4806:	d1f5      	bne.n	47f4 <clock_stop+0x142>
    4808:	e7b4      	b.n	4774 <clock_stop+0xc2>
    480a:	f89d 0007 	ldrb.w	r0, [sp, #7]
    480e:	2801      	cmp	r0, #1
    4810:	d0f6      	beq.n	4800 <clock_stop+0x14e>
    4812:	e7af      	b.n	4774 <clock_stop+0xc2>

00004814 <nrfx_clock_stop>:
    4814:	f7ff bf4d 	b.w	46b2 <clock_stop>

00004818 <nrf_gpio_reconfigure>:
    4818:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    481a:	4616      	mov	r6, r2
    481c:	e9dd 4708 	ldrd	r4, r7, [sp, #32]
    4820:	9001      	str	r0, [sp, #4]
    4822:	a801      	add	r0, sp, #4
    4824:	461d      	mov	r5, r3
    4826:	f7fd feb7 	bl	2598 <nrf_gpio_pin_port_decode>
    482a:	9b01      	ldr	r3, [sp, #4]
    482c:	f1b6 0c00 	subs.w	ip, r6, #0
    4830:	bf18      	it	ne
    4832:	f04f 0c01 	movne.w	ip, #1
    4836:	eb00 0083 	add.w	r0, r0, r3, lsl #2
    483a:	1e0b      	subs	r3, r1, #0
    483c:	bf18      	it	ne
    483e:	2301      	movne	r3, #1
    4840:	2d00      	cmp	r5, #0
    4842:	ea43 034c 	orr.w	r3, r3, ip, lsl #1
    4846:	bf14      	ite	ne
    4848:	f04f 0c0c 	movne.w	ip, #12
    484c:	f04f 0c00 	moveq.w	ip, #0
    4850:	2c00      	cmp	r4, #0
    4852:	ea43 030c 	orr.w	r3, r3, ip
    4856:	bf14      	ite	ne
    4858:	f44f 6c70 	movne.w	ip, #3840	; 0xf00
    485c:	f04f 0c00 	moveq.w	ip, #0
    4860:	2f00      	cmp	r7, #0
    4862:	ea43 030c 	orr.w	r3, r3, ip
    4866:	bf14      	ite	ne
    4868:	f44f 3c40 	movne.w	ip, #196608	; 0x30000
    486c:	f04f 0c00 	moveq.w	ip, #0
    4870:	f8d0 2200 	ldr.w	r2, [r0, #512]	; 0x200
    4874:	ea43 030c 	orr.w	r3, r3, ip
    4878:	ea22 0303 	bic.w	r3, r2, r3
    487c:	b101      	cbz	r1, 4880 <nrf_gpio_reconfigure+0x68>
    487e:	7809      	ldrb	r1, [r1, #0]
    4880:	b10e      	cbz	r6, 4886 <nrf_gpio_reconfigure+0x6e>
    4882:	7836      	ldrb	r6, [r6, #0]
    4884:	0076      	lsls	r6, r6, #1
    4886:	4319      	orrs	r1, r3
    4888:	b10d      	cbz	r5, 488e <nrf_gpio_reconfigure+0x76>
    488a:	782d      	ldrb	r5, [r5, #0]
    488c:	00ad      	lsls	r5, r5, #2
    488e:	4331      	orrs	r1, r6
    4890:	b10c      	cbz	r4, 4896 <nrf_gpio_reconfigure+0x7e>
    4892:	7824      	ldrb	r4, [r4, #0]
    4894:	0224      	lsls	r4, r4, #8
    4896:	4329      	orrs	r1, r5
    4898:	b10f      	cbz	r7, 489e <nrf_gpio_reconfigure+0x86>
    489a:	783f      	ldrb	r7, [r7, #0]
    489c:	043f      	lsls	r7, r7, #16
    489e:	430c      	orrs	r4, r1
    48a0:	433c      	orrs	r4, r7
    48a2:	f8c0 4200 	str.w	r4, [r0, #512]	; 0x200
    48a6:	b003      	add	sp, #12
    48a8:	bdf0      	pop	{r4, r5, r6, r7, pc}

000048aa <nrf_gpio_cfg_sense_set>:
    48aa:	b51f      	push	{r0, r1, r2, r3, r4, lr}
    48ac:	f10d 030f 	add.w	r3, sp, #15
    48b0:	9301      	str	r3, [sp, #4]
    48b2:	2300      	movs	r3, #0
    48b4:	f88d 100f 	strb.w	r1, [sp, #15]
    48b8:	461a      	mov	r2, r3
    48ba:	4619      	mov	r1, r3
    48bc:	9300      	str	r3, [sp, #0]
    48be:	f7ff ffab 	bl	4818 <nrf_gpio_reconfigure>
    48c2:	b005      	add	sp, #20
    48c4:	f85d fb04 	ldr.w	pc, [sp], #4

000048c8 <pin_trigger_disable>:
    48c8:	b538      	push	{r3, r4, r5, lr}
    48ca:	4605      	mov	r5, r0
    48cc:	4608      	mov	r0, r1
    48ce:	460c      	mov	r4, r1
    48d0:	f7fd feb6 	bl	2640 <pin_in_use_by_te.constprop.0>
    48d4:	b1b0      	cbz	r0, 4904 <pin_trigger_disable+0x3c>
    48d6:	4608      	mov	r0, r1
    48d8:	f7fd fea6 	bl	2628 <pin_is_output.constprop.0>
    48dc:	b990      	cbnz	r0, 4904 <pin_trigger_disable+0x3c>
    48de:	4608      	mov	r0, r1
    48e0:	f7fd fe96 	bl	2610 <pin_te_get.constprop.0>
    48e4:	2301      	movs	r3, #1
    48e6:	682a      	ldr	r2, [r5, #0]
    48e8:	4083      	lsls	r3, r0
    48ea:	f8c2 3308 	str.w	r3, [r2, #776]	; 0x308
    48ee:	682a      	ldr	r2, [r5, #0]
    48f0:	b203      	sxth	r3, r0
    48f2:	eb02 0383 	add.w	r3, r2, r3, lsl #2
    48f6:	f8d3 2510 	ldr.w	r2, [r3, #1296]	; 0x510
    48fa:	f022 0203 	bic.w	r2, r2, #3
    48fe:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    4902:	bd38      	pop	{r3, r4, r5, pc}
    4904:	4620      	mov	r0, r4
    4906:	e8bd 4038 	ldmia.w	sp!, {r3, r4, r5, lr}
    490a:	2100      	movs	r1, #0
    490c:	f7ff bfcd 	b.w	48aa <nrf_gpio_cfg_sense_set>

00004910 <nrfx_gpiote_pin_uninit>:
    4910:	f7fd bf1a 	b.w	2748 <pin_uninit>

00004914 <nrfx_gpiote_trigger_disable>:
    4914:	f7ff bfd8 	b.w	48c8 <pin_trigger_disable>

00004918 <z_impl_k_busy_wait>:
    4918:	b108      	cbz	r0, 491e <z_impl_k_busy_wait+0x6>
    491a:	f7fc bcb3 	b.w	1284 <arch_busy_wait>
    491e:	4770      	bx	lr

00004920 <z_device_state_init>:
    4920:	4770      	bx	lr

00004922 <z_impl_device_is_ready>:
    4922:	b140      	cbz	r0, 4936 <z_impl_device_is_ready+0x14>
    4924:	68c3      	ldr	r3, [r0, #12]
    4926:	7858      	ldrb	r0, [r3, #1]
    4928:	f010 0001 	ands.w	r0, r0, #1
    492c:	bf1e      	ittt	ne
    492e:	7818      	ldrbne	r0, [r3, #0]
    4930:	fab0 f080 	clzne	r0, r0
    4934:	0940      	lsrne	r0, r0, #5
    4936:	4770      	bx	lr

00004938 <arch_system_halt>:
    4938:	f3ef 8311 	mrs	r3, BASEPRI
    493c:	2320      	movs	r3, #32
    493e:	f383 8812 	msr	BASEPRI_MAX, r3
    4942:	f3bf 8f6f 	isb	sy
    4946:	e7fe      	b.n	4946 <arch_system_halt+0xe>

00004948 <k_sys_fatal_error_handler>:
    4948:	b508      	push	{r3, lr}
    494a:	f7ff fff5 	bl	4938 <arch_system_halt>

0000494e <do_device_init>:
    494e:	b510      	push	{r4, lr}
    4950:	e9d0 3400 	ldrd	r3, r4, [r0]
    4954:	b933      	cbnz	r3, 4964 <do_device_init+0x16>
    4956:	2000      	movs	r0, #0
    4958:	68e2      	ldr	r2, [r4, #12]
    495a:	7853      	ldrb	r3, [r2, #1]
    495c:	f043 0301 	orr.w	r3, r3, #1
    4960:	7053      	strb	r3, [r2, #1]
    4962:	bd10      	pop	{r4, pc}
    4964:	4620      	mov	r0, r4
    4966:	4798      	blx	r3
    4968:	2800      	cmp	r0, #0
    496a:	d0f4      	beq.n	4956 <do_device_init+0x8>
    496c:	2800      	cmp	r0, #0
    496e:	bfb8      	it	lt
    4970:	4240      	neglt	r0, r0
    4972:	28ff      	cmp	r0, #255	; 0xff
    4974:	bfa8      	it	ge
    4976:	20ff      	movge	r0, #255	; 0xff
    4978:	68e3      	ldr	r3, [r4, #12]
    497a:	7018      	strb	r0, [r3, #0]
    497c:	e7ec      	b.n	4958 <do_device_init+0xa>

0000497e <z_early_memset>:
    497e:	f000 b8e6 	b.w	4b4e <memset>

00004982 <z_early_memcpy>:
    4982:	f000 b8d7 	b.w	4b34 <memcpy>

00004986 <z_init_static>:
    4986:	4770      	bx	lr

00004988 <idle>:
    4988:	2420      	movs	r4, #32
    498a:	b508      	push	{r3, lr}
    498c:	f3ef 8311 	mrs	r3, BASEPRI
    4990:	f384 8812 	msr	BASEPRI_MAX, r4
    4994:	f3bf 8f6f 	isb	sy
    4998:	f7ff fcce 	bl	4338 <arch_cpu_idle>
    499c:	e7f6      	b.n	498c <idle+0x4>

0000499e <k_is_in_isr>:
    499e:	f3ef 8005 	mrs	r0, IPSR
    49a2:	3800      	subs	r0, #0
    49a4:	bf18      	it	ne
    49a6:	2001      	movne	r0, #1
    49a8:	4770      	bx	lr

000049aa <z_impl_k_thread_start>:
    49aa:	f7fe bd3b 	b.w	3424 <z_sched_start>

000049ae <sys_dlist_remove>:
    49ae:	e9d0 3200 	ldrd	r3, r2, [r0]
    49b2:	6013      	str	r3, [r2, #0]
    49b4:	605a      	str	r2, [r3, #4]
    49b6:	2300      	movs	r3, #0
    49b8:	e9c0 3300 	strd	r3, r3, [r0]
    49bc:	4770      	bx	lr

000049be <unpend_thread_no_timeout>:
    49be:	b508      	push	{r3, lr}
    49c0:	f7ff fff5 	bl	49ae <sys_dlist_remove>
    49c4:	7b43      	ldrb	r3, [r0, #13]
    49c6:	f023 0302 	bic.w	r3, r3, #2
    49ca:	7343      	strb	r3, [r0, #13]
    49cc:	2300      	movs	r3, #0
    49ce:	6083      	str	r3, [r0, #8]
    49d0:	bd08      	pop	{r3, pc}

000049d2 <add_to_waitq_locked>:
    49d2:	b538      	push	{r3, r4, r5, lr}
    49d4:	4604      	mov	r4, r0
    49d6:	460d      	mov	r5, r1
    49d8:	f7fe fba6 	bl	3128 <unready_thread>
    49dc:	7b63      	ldrb	r3, [r4, #13]
    49de:	f043 0302 	orr.w	r3, r3, #2
    49e2:	7363      	strb	r3, [r4, #13]
    49e4:	b1e5      	cbz	r5, 4a20 <add_to_waitq_locked+0x4e>
    49e6:	60a5      	str	r5, [r4, #8]
    49e8:	682b      	ldr	r3, [r5, #0]
    49ea:	429d      	cmp	r5, r3
    49ec:	d109      	bne.n	4a02 <add_to_waitq_locked+0x30>
    49ee:	686b      	ldr	r3, [r5, #4]
    49f0:	e9c4 5300 	strd	r5, r3, [r4]
    49f4:	601c      	str	r4, [r3, #0]
    49f6:	606c      	str	r4, [r5, #4]
    49f8:	e012      	b.n	4a20 <add_to_waitq_locked+0x4e>
    49fa:	686a      	ldr	r2, [r5, #4]
    49fc:	429a      	cmp	r2, r3
    49fe:	d0f6      	beq.n	49ee <add_to_waitq_locked+0x1c>
    4a00:	681b      	ldr	r3, [r3, #0]
    4a02:	2b00      	cmp	r3, #0
    4a04:	d0f3      	beq.n	49ee <add_to_waitq_locked+0x1c>
    4a06:	f994 200e 	ldrsb.w	r2, [r4, #14]
    4a0a:	f993 100e 	ldrsb.w	r1, [r3, #14]
    4a0e:	428a      	cmp	r2, r1
    4a10:	d0f3      	beq.n	49fa <add_to_waitq_locked+0x28>
    4a12:	4291      	cmp	r1, r2
    4a14:	ddf1      	ble.n	49fa <add_to_waitq_locked+0x28>
    4a16:	685a      	ldr	r2, [r3, #4]
    4a18:	e9c4 3200 	strd	r3, r2, [r4]
    4a1c:	6014      	str	r4, [r2, #0]
    4a1e:	605c      	str	r4, [r3, #4]
    4a20:	bd38      	pop	{r3, r4, r5, pc}

00004a22 <z_ready_thread>:
    4a22:	b510      	push	{r4, lr}
    4a24:	f3ef 8411 	mrs	r4, BASEPRI
    4a28:	2320      	movs	r3, #32
    4a2a:	f383 8812 	msr	BASEPRI_MAX, r3
    4a2e:	f3bf 8f6f 	isb	sy
    4a32:	f7fe fba3 	bl	317c <ready_thread>
    4a36:	f384 8811 	msr	BASEPRI, r4
    4a3a:	f3bf 8f6f 	isb	sy
    4a3e:	bd10      	pop	{r4, pc}

00004a40 <z_impl_k_thread_suspend>:
    4a40:	b510      	push	{r4, lr}
    4a42:	4604      	mov	r4, r0
    4a44:	3018      	adds	r0, #24
    4a46:	f000 f85c 	bl	4b02 <z_abort_timeout>
    4a4a:	f3ef 8111 	mrs	r1, BASEPRI
    4a4e:	2320      	movs	r3, #32
    4a50:	f383 8812 	msr	BASEPRI_MAX, r3
    4a54:	f3bf 8f6f 	isb	sy
    4a58:	7b62      	ldrb	r2, [r4, #13]
    4a5a:	f012 0210 	ands.w	r2, r2, #16
    4a5e:	d004      	beq.n	4a6a <z_impl_k_thread_suspend+0x2a>
    4a60:	f381 8811 	msr	BASEPRI, r1
    4a64:	f3bf 8f6f 	isb	sy
    4a68:	bd10      	pop	{r4, pc}
    4a6a:	4620      	mov	r0, r4
    4a6c:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    4a70:	f7fe bbca 	b.w	3208 <z_thread_halt>

00004a74 <z_sched_wake_thread>:
    4a74:	b538      	push	{r3, r4, r5, lr}
    4a76:	4604      	mov	r4, r0
    4a78:	f3ef 8511 	mrs	r5, BASEPRI
    4a7c:	2320      	movs	r3, #32
    4a7e:	f383 8812 	msr	BASEPRI_MAX, r3
    4a82:	f3bf 8f6f 	isb	sy
    4a86:	7b43      	ldrb	r3, [r0, #13]
    4a88:	f013 0f28 	tst.w	r3, #40	; 0x28
    4a8c:	d10b      	bne.n	4aa6 <z_sched_wake_thread+0x32>
    4a8e:	6883      	ldr	r3, [r0, #8]
    4a90:	b10b      	cbz	r3, 4a96 <z_sched_wake_thread+0x22>
    4a92:	f7ff ff94 	bl	49be <unpend_thread_no_timeout>
    4a96:	7b63      	ldrb	r3, [r4, #13]
    4a98:	b951      	cbnz	r1, 4ab0 <z_sched_wake_thread+0x3c>
    4a9a:	f003 03fb 	and.w	r3, r3, #251	; 0xfb
    4a9e:	4620      	mov	r0, r4
    4aa0:	7363      	strb	r3, [r4, #13]
    4aa2:	f7fe fb6b 	bl	317c <ready_thread>
    4aa6:	f385 8811 	msr	BASEPRI, r5
    4aaa:	f3bf 8f6f 	isb	sy
    4aae:	bd38      	pop	{r3, r4, r5, pc}
    4ab0:	f003 03eb 	and.w	r3, r3, #235	; 0xeb
    4ab4:	e7f3      	b.n	4a9e <z_sched_wake_thread+0x2a>

00004ab6 <z_thread_timeout>:
    4ab6:	2101      	movs	r1, #1
    4ab8:	3818      	subs	r0, #24
    4aba:	f7ff bfdb 	b.w	4a74 <z_sched_wake_thread>

00004abe <z_thread_abort>:
    4abe:	f3ef 8111 	mrs	r1, BASEPRI
    4ac2:	2220      	movs	r2, #32
    4ac4:	f382 8812 	msr	BASEPRI_MAX, r2
    4ac8:	f3bf 8f6f 	isb	sy
    4acc:	7b02      	ldrb	r2, [r0, #12]
    4ace:	07d2      	lsls	r2, r2, #31
    4ad0:	d50c      	bpl.n	4aec <z_thread_abort+0x2e>
    4ad2:	f381 8811 	msr	BASEPRI, r1
    4ad6:	f3bf 8f6f 	isb	sy
    4ada:	2300      	movs	r3, #0
    4adc:	f383 8811 	msr	BASEPRI, r3
    4ae0:	f3bf 8f6f 	isb	sy
    4ae4:	2304      	movs	r3, #4
    4ae6:	4618      	mov	r0, r3
    4ae8:	df02      	svc	2
    4aea:	4770      	bx	lr
    4aec:	7b43      	ldrb	r3, [r0, #13]
    4aee:	071b      	lsls	r3, r3, #28
    4af0:	d504      	bpl.n	4afc <z_thread_abort+0x3e>
    4af2:	f381 8811 	msr	BASEPRI, r1
    4af6:	f3bf 8f6f 	isb	sy
    4afa:	4770      	bx	lr
    4afc:	2201      	movs	r2, #1
    4afe:	f7fe bb83 	b.w	3208 <z_thread_halt>

00004b02 <z_abort_timeout>:
    4b02:	b510      	push	{r4, lr}
    4b04:	f3ef 8411 	mrs	r4, BASEPRI
    4b08:	2220      	movs	r2, #32
    4b0a:	f382 8812 	msr	BASEPRI_MAX, r2
    4b0e:	f3bf 8f6f 	isb	sy
    4b12:	6803      	ldr	r3, [r0, #0]
    4b14:	b13b      	cbz	r3, 4b26 <z_abort_timeout+0x24>
    4b16:	f7fe fe5f 	bl	37d8 <remove_timeout>
    4b1a:	2000      	movs	r0, #0
    4b1c:	f384 8811 	msr	BASEPRI, r4
    4b20:	f3bf 8f6f 	isb	sy
    4b24:	bd10      	pop	{r4, pc}
    4b26:	f06f 0015 	mvn.w	r0, #21
    4b2a:	e7f7      	b.n	4b1c <z_abort_timeout+0x1a>

00004b2c <sys_clock_tick_get_32>:
    4b2c:	b508      	push	{r3, lr}
    4b2e:	f7fe ff71 	bl	3a14 <sys_clock_tick_get>
    4b32:	bd08      	pop	{r3, pc}

00004b34 <memcpy>:
    4b34:	440a      	add	r2, r1
    4b36:	1e43      	subs	r3, r0, #1
    4b38:	4291      	cmp	r1, r2
    4b3a:	d100      	bne.n	4b3e <memcpy+0xa>
    4b3c:	4770      	bx	lr
    4b3e:	b510      	push	{r4, lr}
    4b40:	f811 4b01 	ldrb.w	r4, [r1], #1
    4b44:	4291      	cmp	r1, r2
    4b46:	f803 4f01 	strb.w	r4, [r3, #1]!
    4b4a:	d1f9      	bne.n	4b40 <memcpy+0xc>
    4b4c:	bd10      	pop	{r4, pc}

00004b4e <memset>:
    4b4e:	4402      	add	r2, r0
    4b50:	4603      	mov	r3, r0
    4b52:	4293      	cmp	r3, r2
    4b54:	d100      	bne.n	4b58 <memset+0xa>
    4b56:	4770      	bx	lr
    4b58:	f803 1b01 	strb.w	r1, [r3], #1
    4b5c:	e7f9      	b.n	4b52 <memset+0x4>

00004b5e <strnlen>:
    4b5e:	4602      	mov	r2, r0
    4b60:	4401      	add	r1, r0
    4b62:	b510      	push	{r4, lr}
    4b64:	428a      	cmp	r2, r1
    4b66:	4613      	mov	r3, r2
    4b68:	d003      	beq.n	4b72 <strnlen+0x14>
    4b6a:	781c      	ldrb	r4, [r3, #0]
    4b6c:	3201      	adds	r2, #1
    4b6e:	2c00      	cmp	r4, #0
    4b70:	d1f8      	bne.n	4b64 <strnlen+0x6>
    4b72:	1a18      	subs	r0, r3, r0
    4b74:	bd10      	pop	{r4, pc}

00004b76 <__ultoa_invert>:
    4b76:	b5f0      	push	{r4, r5, r6, r7, lr}
    4b78:	f1c3 0737 	rsb	r7, r3, #55	; 0x37
    4b7c:	4604      	mov	r4, r0
    4b7e:	f003 031f 	and.w	r3, r3, #31
    4b82:	4610      	mov	r0, r2
    4b84:	b2ff      	uxtb	r7, r7
    4b86:	2b08      	cmp	r3, #8
    4b88:	b2e6      	uxtb	r6, r4
    4b8a:	d032      	beq.n	4bf2 <__ultoa_invert+0x7c>
    4b8c:	2b10      	cmp	r3, #16
    4b8e:	d03d      	beq.n	4c0c <__ultoa_invert+0x96>
    4b90:	0865      	lsrs	r5, r4, #1
    4b92:	08a4      	lsrs	r4, r4, #2
    4b94:	ea45 75c1 	orr.w	r5, r5, r1, lsl #31
    4b98:	ea44 7481 	orr.w	r4, r4, r1, lsl #30
    4b9c:	088a      	lsrs	r2, r1, #2
    4b9e:	192d      	adds	r5, r5, r4
    4ba0:	eb42 0251 	adc.w	r2, r2, r1, lsr #1
    4ba4:	0929      	lsrs	r1, r5, #4
    4ba6:	ea41 7102 	orr.w	r1, r1, r2, lsl #28
    4baa:	186d      	adds	r5, r5, r1
    4bac:	eb42 1212 	adc.w	r2, r2, r2, lsr #4
    4bb0:	0a29      	lsrs	r1, r5, #8
    4bb2:	ea41 6102 	orr.w	r1, r1, r2, lsl #24
    4bb6:	186d      	adds	r5, r5, r1
    4bb8:	eb42 2212 	adc.w	r2, r2, r2, lsr #8
    4bbc:	0c29      	lsrs	r1, r5, #16
    4bbe:	ea41 4102 	orr.w	r1, r1, r2, lsl #16
    4bc2:	186d      	adds	r5, r5, r1
    4bc4:	eb42 4212 	adc.w	r2, r2, r2, lsr #16
    4bc8:	18ad      	adds	r5, r5, r2
    4bca:	f142 0200 	adc.w	r2, r2, #0
    4bce:	08ec      	lsrs	r4, r5, #3
    4bd0:	ea44 7442 	orr.w	r4, r4, r2, lsl #29
    4bd4:	08d1      	lsrs	r1, r2, #3
    4bd6:	eb04 0284 	add.w	r2, r4, r4, lsl #2
    4bda:	eba6 0542 	sub.w	r5, r6, r2, lsl #1
    4bde:	b2ed      	uxtb	r5, r5
    4be0:	2d09      	cmp	r5, #9
    4be2:	d90c      	bls.n	4bfe <__ultoa_invert+0x88>
    4be4:	3401      	adds	r4, #1
    4be6:	f1a5 050a 	sub.w	r5, r5, #10
    4bea:	f141 0100 	adc.w	r1, r1, #0
    4bee:	b2ed      	uxtb	r5, r5
    4bf0:	e012      	b.n	4c18 <__ultoa_invert+0xa2>
    4bf2:	08e4      	lsrs	r4, r4, #3
    4bf4:	f006 0507 	and.w	r5, r6, #7
    4bf8:	ea44 7441 	orr.w	r4, r4, r1, lsl #29
    4bfc:	08c9      	lsrs	r1, r1, #3
    4bfe:	3530      	adds	r5, #48	; 0x30
    4c00:	ea54 0201 	orrs.w	r2, r4, r1
    4c04:	f800 5b01 	strb.w	r5, [r0], #1
    4c08:	d1bd      	bne.n	4b86 <__ultoa_invert+0x10>
    4c0a:	bdf0      	pop	{r4, r5, r6, r7, pc}
    4c0c:	0924      	lsrs	r4, r4, #4
    4c0e:	f006 050f 	and.w	r5, r6, #15
    4c12:	ea44 7401 	orr.w	r4, r4, r1, lsl #28
    4c16:	0909      	lsrs	r1, r1, #4
    4c18:	2d09      	cmp	r5, #9
    4c1a:	bf84      	itt	hi
    4c1c:	19ed      	addhi	r5, r5, r7
    4c1e:	b2ed      	uxtbhi	r5, r5
    4c20:	e7ed      	b.n	4bfe <__ultoa_invert+0x88>
	...

00004c24 <__aeabi_read_tp>:
    4c24:	4801      	ldr	r0, [pc, #4]	; (4c2c <__aeabi_read_tp+0x8>)
    4c26:	6800      	ldr	r0, [r0, #0]
    4c28:	4770      	bx	lr
    4c2a:	0000      	.short	0x0000
    4c2c:	20000278 	.word	0x20000278
