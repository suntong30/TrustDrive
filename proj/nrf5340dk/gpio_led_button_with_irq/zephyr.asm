
zephyr.elf:     file format elf32-littlearm


Disassembly of section rom_start:

00000000 <_vector_table>:
   0:	50 11 00 20 c9 0a 00 00 af 43 00 00 b5 0a 00 00     P.. .....C......
  10:	b5 0a 00 00 b5 0a 00 00 b5 0a 00 00 b5 0a 00 00     ................
	...
  2c:	d5 0b 00 00 b5 0a 00 00 00 00 00 00 95 0b 00 00     ................
  3c:	b5 0a 00 00                                         ....

00000040 <_irq_vector_table>:
  40:	45 0d 00 00 45 0d 00 00 45 0d 00 00 45 0d 00 00     E...E...E...E...
  50:	45 0d 00 00 45 0d 00 00 45 0d 00 00 45 0d 00 00     E...E...E...E...
  60:	45 0d 00 00 45 0d 00 00 45 0d 00 00 45 0d 00 00     E...E...E...E...
  70:	45 0d 00 00 45 0d 00 00 45 0d 00 00 45 0d 00 00     E...E...E...E...
  80:	45 0d 00 00 45 0d 00 00 45 0d 00 00 45 0d 00 00     E...E...E...E...
  90:	45 0d 00 00 45 0d 00 00 45 0d 00 00 45 0d 00 00     E...E...E...E...
  a0:	45 0d 00 00 45 0d 00 00 45 0d 00 00 45 0d 00 00     E...E...E...E...
  b0:	45 0d 00 00 45 0d 00 00 45 0d 00 00 45 0d 00 00     E...E...E...E...
  c0:	45 0d 00 00 45 0d 00 00 45 0d 00 00 45 0d 00 00     E...E...E...E...
  d0:	45 0d 00 00 45 0d 00 00 45 0d 00 00 45 0d 00 00     E...E...E...E...
  e0:	45 0d 00 00 45 0d 00 00 45 0d 00 00 45 0d 00 00     E...E...E...E...
  f0:	45 0d 00 00 45 0d 00 00 45 0d 00 00 45 0d 00 00     E...E...E...E...
 100:	45 0d 00 00 45 0d 00 00 45 0d 00 00 45 0d 00 00     E...E...E...E...
 110:	45 0d 00 00 45 0d 00 00 45 0d 00 00 45 0d 00 00     E...E...E...E...
 120:	45 0d 00 00 45 0d 00 00 45 0d 00 00 45 0d 00 00     E...E...E...E...
 130:	45 0d 00 00 45 0d 00 00 45 0d 00 00 45 0d 00 00     E...E...E...E...
 140:	45 0d 00 00 45 0d 00 00 45 0d 00 00 45 0d 00 00     E...E...E...E...
 150:	45 0d 00 00                                         E...

Disassembly of section text:

00000154 <button_pressed>:
     154:	4a06      	ldr	r2, [pc, #24]	; (170 <CONFIG_SYS_CLOCK_MAX_TIMEOUT_DAYS+0x3>)
     156:	6813      	ldr	r3, [r2, #0]
     158:	3301      	adds	r3, #1
     15a:	6013      	str	r3, [r2, #0]
     15c:	4a05      	ldr	r2, [pc, #20]	; (174 <CONFIG_SYS_CLOCK_MAX_TIMEOUT_DAYS+0x7>)
     15e:	6813      	ldr	r3, [r2, #0]
     160:	3b01      	subs	r3, #1
     162:	6013      	str	r3, [r2, #0]
     164:	4804      	ldr	r0, [pc, #16]	; (178 <CONFIG_SYS_CLOCK_MAX_TIMEOUT_DAYS+0xb>)
     166:	f04f 5180 	mov.w	r1, #268435456	; 0x10000000
     16a:	6883      	ldr	r3, [r0, #8]
     16c:	695b      	ldr	r3, [r3, #20]
     16e:	4718      	bx	r3
     170:	20000280 	.word	0x20000280
     174:	20000000 	.word	0x20000000
     178:	00004d48 	.word	0x00004d48

0000017c <init_fun>:
     17c:	b570      	push	{r4, r5, r6, lr}
     17e:	4c7f      	ldr	r4, [pc, #508]	; (37c <CONFIG_SRAM_SIZE+0x1bc>)
     180:	487f      	ldr	r0, [pc, #508]	; (380 <CONFIG_SRAM_SIZE+0x1c0>)
     182:	f003 fcb3 	bl	3aec <puts>
     186:	f8d4 2100 	ldr.w	r2, [r4, #256]	; 0x100
     18a:	497e      	ldr	r1, [pc, #504]	; (384 <CONFIG_SRAM_SIZE+0x1c4>)
     18c:	487e      	ldr	r0, [pc, #504]	; (388 <CONFIG_SRAM_SIZE+0x1c8>)
     18e:	f003 fc9b 	bl	3ac8 <printf>
     192:	f8d4 2104 	ldr.w	r2, [r4, #260]	; 0x104
     196:	497d      	ldr	r1, [pc, #500]	; (38c <CONFIG_SRAM_SIZE+0x1cc>)
     198:	487d      	ldr	r0, [pc, #500]	; (390 <CONFIG_SRAM_SIZE+0x1d0>)
     19a:	f003 fc95 	bl	3ac8 <printf>
     19e:	f8d4 2108 	ldr.w	r2, [r4, #264]	; 0x108
     1a2:	497c      	ldr	r1, [pc, #496]	; (394 <CONFIG_SRAM_SIZE+0x1d4>)
     1a4:	487c      	ldr	r0, [pc, #496]	; (398 <CONFIG_SRAM_SIZE+0x1d8>)
     1a6:	f003 fc8f 	bl	3ac8 <printf>
     1aa:	f8d4 2180 	ldr.w	r2, [r4, #384]	; 0x180
     1ae:	497b      	ldr	r1, [pc, #492]	; (39c <CONFIG_SRAM_SIZE+0x1dc>)
     1b0:	487b      	ldr	r0, [pc, #492]	; (3a0 <CONFIG_SRAM_SIZE+0x1e0>)
     1b2:	f003 fc89 	bl	3ac8 <printf>
     1b6:	f8d4 2184 	ldr.w	r2, [r4, #388]	; 0x184
     1ba:	497a      	ldr	r1, [pc, #488]	; (3a4 <CONFIG_SRAM_SIZE+0x1e4>)
     1bc:	487a      	ldr	r0, [pc, #488]	; (3a8 <CONFIG_SRAM_SIZE+0x1e8>)
     1be:	f003 fc83 	bl	3ac8 <printf>
     1c2:	f8d4 2188 	ldr.w	r2, [r4, #392]	; 0x188
     1c6:	4979      	ldr	r1, [pc, #484]	; (3ac <CONFIG_SRAM_SIZE+0x1ec>)
     1c8:	4879      	ldr	r0, [pc, #484]	; (3b0 <CONFIG_SRAM_SIZE+0x1f0>)
     1ca:	f003 fc7d 	bl	3ac8 <printf>
     1ce:	f8d4 2300 	ldr.w	r2, [r4, #768]	; 0x300
     1d2:	4978      	ldr	r1, [pc, #480]	; (3b4 <CONFIG_SRAM_SIZE+0x1f4>)
     1d4:	4878      	ldr	r0, [pc, #480]	; (3b8 <CONFIG_SRAM_SIZE+0x1f8>)
     1d6:	f003 fc77 	bl	3ac8 <printf>
     1da:	f8d4 2304 	ldr.w	r2, [r4, #772]	; 0x304
     1de:	4977      	ldr	r1, [pc, #476]	; (3bc <CONFIG_SRAM_SIZE+0x1fc>)
     1e0:	4877      	ldr	r0, [pc, #476]	; (3c0 <CONFIG_SRAM_SIZE+0x200>)
     1e2:	f003 fc71 	bl	3ac8 <printf>
     1e6:	f8d4 2308 	ldr.w	r2, [r4, #776]	; 0x308
     1ea:	4976      	ldr	r1, [pc, #472]	; (3c4 <CONFIG_SRAM_SIZE+0x204>)
     1ec:	4876      	ldr	r0, [pc, #472]	; (3c8 <CONFIG_SRAM_SIZE+0x208>)
     1ee:	f003 fc6b 	bl	3ac8 <printf>
     1f2:	f8d4 2400 	ldr.w	r2, [r4, #1024]	; 0x400
     1f6:	4975      	ldr	r1, [pc, #468]	; (3cc <CONFIG_SRAM_SIZE+0x20c>)
     1f8:	4875      	ldr	r0, [pc, #468]	; (3d0 <CONFIG_SRAM_SIZE+0x210>)
     1fa:	f003 fc65 	bl	3ac8 <printf>
     1fe:	f8d4 2404 	ldr.w	r2, [r4, #1028]	; 0x404
     202:	4974      	ldr	r1, [pc, #464]	; (3d4 <CONFIG_SRAM_SIZE+0x214>)
     204:	4874      	ldr	r0, [pc, #464]	; (3d8 <CONFIG_SRAM_SIZE+0x218>)
     206:	f003 fc5f 	bl	3ac8 <printf>
     20a:	f8d4 3440 	ldr.w	r3, [r4, #1088]	; 0x440
     20e:	2100      	movs	r1, #0
     210:	4a72      	ldr	r2, [pc, #456]	; (3dc <CONFIG_SRAM_SIZE+0x21c>)
     212:	4873      	ldr	r0, [pc, #460]	; (3e0 <CONFIG_SRAM_SIZE+0x220>)
     214:	f003 fc58 	bl	3ac8 <printf>
     218:	2311      	movs	r3, #17
     21a:	f8c4 3440 	str.w	r3, [r4, #1088]	; 0x440
     21e:	f8d4 3440 	ldr.w	r3, [r4, #1088]	; 0x440
     222:	2100      	movs	r1, #0
     224:	4a6d      	ldr	r2, [pc, #436]	; (3dc <CONFIG_SRAM_SIZE+0x21c>)
     226:	486e      	ldr	r0, [pc, #440]	; (3e0 <CONFIG_SRAM_SIZE+0x220>)
     228:	f003 fc4e 	bl	3ac8 <printf>
     22c:	f8d4 3480 	ldr.w	r3, [r4, #1152]	; 0x480
     230:	2100      	movs	r1, #0
     232:	4a6c      	ldr	r2, [pc, #432]	; (3e4 <CONFIG_SRAM_SIZE+0x224>)
     234:	486c      	ldr	r0, [pc, #432]	; (3e8 <CONFIG_SRAM_SIZE+0x228>)
     236:	f003 fc47 	bl	3ac8 <printf>
     23a:	f8d4 3484 	ldr.w	r3, [r4, #1156]	; 0x484
     23e:	2100      	movs	r1, #0
     240:	4a6a      	ldr	r2, [pc, #424]	; (3ec <CONFIG_SRAM_SIZE+0x22c>)
     242:	486b      	ldr	r0, [pc, #428]	; (3f0 <CONFIG_SRAM_SIZE+0x230>)
     244:	f003 fc40 	bl	3ac8 <printf>
     248:	f8d4 34c0 	ldr.w	r3, [r4, #1216]	; 0x4c0
     24c:	2100      	movs	r1, #0
     24e:	4a69      	ldr	r2, [pc, #420]	; (3f4 <CONFIG_SRAM_SIZE+0x234>)
     250:	4869      	ldr	r0, [pc, #420]	; (3f8 <CONFIG_SRAM_SIZE+0x238>)
     252:	f003 fc39 	bl	3ac8 <printf>
     256:	f8d4 34c4 	ldr.w	r3, [r4, #1220]	; 0x4c4
     25a:	2100      	movs	r1, #0
     25c:	4a67      	ldr	r2, [pc, #412]	; (3fc <CONFIG_SRAM_SIZE+0x23c>)
     25e:	4868      	ldr	r0, [pc, #416]	; (400 <CONFIG_FLASH_SIZE>)
     260:	f003 fc32 	bl	3ac8 <printf>
     264:	f8d4 3500 	ldr.w	r3, [r4, #1280]	; 0x500
     268:	2100      	movs	r1, #0
     26a:	4a66      	ldr	r2, [pc, #408]	; (404 <CONFIG_FLASH_SIZE+0x4>)
     26c:	4866      	ldr	r0, [pc, #408]	; (408 <CONFIG_FLASH_SIZE+0x8>)
     26e:	f003 fc2b 	bl	3ac8 <printf>
     272:	f8d4 3508 	ldr.w	r3, [r4, #1288]	; 0x508
     276:	2101      	movs	r1, #1
     278:	4a64      	ldr	r2, [pc, #400]	; (40c <CONFIG_FLASH_SIZE+0xc>)
     27a:	4863      	ldr	r0, [pc, #396]	; (408 <CONFIG_FLASH_SIZE+0x8>)
     27c:	f003 fc24 	bl	3ac8 <printf>
     280:	f8d4 3504 	ldr.w	r3, [r4, #1284]	; 0x504
     284:	2100      	movs	r1, #0
     286:	4a62      	ldr	r2, [pc, #392]	; (410 <CONFIG_FLASH_SIZE+0x10>)
     288:	4862      	ldr	r0, [pc, #392]	; (414 <CONFIG_FLASH_SIZE+0x14>)
     28a:	f003 fc1d 	bl	3ac8 <printf>
     28e:	f8d4 350c 	ldr.w	r3, [r4, #1292]	; 0x50c
     292:	2101      	movs	r1, #1
     294:	4a60      	ldr	r2, [pc, #384]	; (418 <CONFIG_FLASH_SIZE+0x18>)
     296:	485f      	ldr	r0, [pc, #380]	; (414 <CONFIG_FLASH_SIZE+0x14>)
     298:	f003 fc16 	bl	3ac8 <printf>
     29c:	f8d4 3540 	ldr.w	r3, [r4, #1344]	; 0x540
     2a0:	2100      	movs	r1, #0
     2a2:	4a5e      	ldr	r2, [pc, #376]	; (41c <CONFIG_FLASH_SIZE+0x1c>)
     2a4:	485e      	ldr	r0, [pc, #376]	; (420 <CONFIG_FLASH_SIZE+0x20>)
     2a6:	f003 fc0f 	bl	3ac8 <printf>
     2aa:	f8d4 3548 	ldr.w	r3, [r4, #1352]	; 0x548
     2ae:	2101      	movs	r1, #1
     2b0:	4a5c      	ldr	r2, [pc, #368]	; (424 <CONFIG_FLASH_SIZE+0x24>)
     2b2:	485b      	ldr	r0, [pc, #364]	; (420 <CONFIG_FLASH_SIZE+0x20>)
     2b4:	f003 fc08 	bl	3ac8 <printf>
     2b8:	f8d4 3544 	ldr.w	r3, [r4, #1348]	; 0x544
     2bc:	2100      	movs	r1, #0
     2be:	4a5a      	ldr	r2, [pc, #360]	; (428 <CONFIG_FLASH_SIZE+0x28>)
     2c0:	485a      	ldr	r0, [pc, #360]	; (42c <CONFIG_FLASH_SIZE+0x2c>)
     2c2:	f003 fc01 	bl	3ac8 <printf>
     2c6:	f8d4 354c 	ldr.w	r3, [r4, #1356]	; 0x54c
     2ca:	2101      	movs	r1, #1
     2cc:	4a58      	ldr	r2, [pc, #352]	; (430 <CONFIG_FLASH_SIZE+0x30>)
     2ce:	4857      	ldr	r0, [pc, #348]	; (42c <CONFIG_FLASH_SIZE+0x2c>)
     2d0:	f003 fbfa 	bl	3ac8 <printf>
     2d4:	2400      	movs	r4, #0
     2d6:	4d57      	ldr	r5, [pc, #348]	; (434 <CONFIG_FLASH_SIZE+0x34>)
     2d8:	00a2      	lsls	r2, r4, #2
     2da:	f102 42a0 	add.w	r2, r2, #1342177280	; 0x50000000
     2de:	f502 5258 	add.w	r2, r2, #13824	; 0x3600
     2e2:	4621      	mov	r1, r4
     2e4:	4628      	mov	r0, r5
     2e6:	6813      	ldr	r3, [r2, #0]
     2e8:	3401      	adds	r4, #1
     2ea:	f003 fbed 	bl	3ac8 <printf>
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
     308:	f003 fbde 	bl	3ac8 <printf>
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
     326:	f003 fbcf 	bl	3ac8 <printf>
     32a:	2d0b      	cmp	r5, #11
     32c:	d10b      	bne.n	346 <CONFIG_SRAM_SIZE+0x186>
     32e:	6823      	ldr	r3, [r4, #0]
     330:	4629      	mov	r1, r5
     332:	f043 0330 	orr.w	r3, r3, #48	; 0x30
     336:	6023      	str	r3, [r4, #0]
     338:	4622      	mov	r2, r4
     33a:	4630      	mov	r0, r6
     33c:	6823      	ldr	r3, [r4, #0]
     33e:	f003 fbc3 	bl	3ac8 <printf>
     342:	250c      	movs	r5, #12
     344:	e7e6      	b.n	314 <CONFIG_SRAM_SIZE+0x154>
     346:	3501      	adds	r5, #1
     348:	2dff      	cmp	r5, #255	; 0xff
     34a:	d1e3      	bne.n	314 <CONFIG_SRAM_SIZE+0x154>
     34c:	4c0b      	ldr	r4, [pc, #44]	; (37c <CONFIG_SRAM_SIZE+0x1bc>)
     34e:	483c      	ldr	r0, [pc, #240]	; (440 <CONFIG_FLASH_SIZE+0x40>)
     350:	f003 fbcc 	bl	3aec <puts>
     354:	f8d4 1440 	ldr.w	r1, [r4, #1088]	; 0x440
     358:	483a      	ldr	r0, [pc, #232]	; (444 <CONFIG_FLASH_SIZE+0x44>)
     35a:	f003 fbb5 	bl	3ac8 <printf>
     35e:	f8d4 1440 	ldr.w	r1, [r4, #1088]	; 0x440
     362:	4839      	ldr	r0, [pc, #228]	; (448 <CONFIG_FLASH_SIZE+0x48>)
     364:	f003 fbb0 	bl	3ac8 <printf>
     368:	4838      	ldr	r0, [pc, #224]	; (44c <CONFIG_FLASH_SIZE+0x4c>)
     36a:	f003 fbbf 	bl	3aec <puts>
     36e:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
     372:	f44f 20a0 	mov.w	r0, #327680	; 0x50000
     376:	2100      	movs	r1, #0
     378:	f003 b99c 	b.w	36b4 <z_impl_k_sleep>
     37c:	50003000 	.word	0x50003000
     380:	00005104 	.word	0x00005104
     384:	50003100 	.word	0x50003100
     388:	00005118 	.word	0x00005118
     38c:	50003104 	.word	0x50003104
     390:	00005137 	.word	0x00005137
     394:	50003108 	.word	0x50003108
     398:	00005158 	.word	0x00005158
     39c:	50003180 	.word	0x50003180
     3a0:	0000517a 	.word	0x0000517a
     3a4:	50003184 	.word	0x50003184
     3a8:	0000519a 	.word	0x0000519a
     3ac:	50003188 	.word	0x50003188
     3b0:	000051bc 	.word	0x000051bc
     3b4:	50003300 	.word	0x50003300
     3b8:	000051df 	.word	0x000051df
     3bc:	50003304 	.word	0x50003304
     3c0:	000051f3 	.word	0x000051f3
     3c4:	50003308 	.word	0x50003308
     3c8:	0000520a 	.word	0x0000520a
     3cc:	50003400 	.word	0x50003400
     3d0:	00005221 	.word	0x00005221
     3d4:	50003404 	.word	0x50003404
     3d8:	00005233 	.word	0x00005233
     3dc:	50003440 	.word	0x50003440
     3e0:	00005249 	.word	0x00005249
     3e4:	50003480 	.word	0x50003480
     3e8:	0000526a 	.word	0x0000526a
     3ec:	50003484 	.word	0x50003484
     3f0:	00005286 	.word	0x00005286
     3f4:	500034c0 	.word	0x500034c0
     3f8:	000052a2 	.word	0x000052a2
     3fc:	500034c4 	.word	0x500034c4
     400:	000052c2 	.word	0x000052c2
     404:	50003500 	.word	0x50003500
     408:	000052e2 	.word	0x000052e2
     40c:	50003508 	.word	0x50003508
     410:	50003504 	.word	0x50003504
     414:	00005302 	.word	0x00005302
     418:	5000350c 	.word	0x5000350c
     41c:	50003540 	.word	0x50003540
     420:	00005322 	.word	0x00005322
     424:	50003548 	.word	0x50003548
     428:	50003544 	.word	0x50003544
     42c:	00005340 	.word	0x00005340
     430:	5000354c 	.word	0x5000354c
     434:	0000535e 	.word	0x0000535e
     438:	00005381 	.word	0x00005381
     43c:	000053a2 	.word	0x000053a2
     440:	000053c2 	.word	0x000053c2
     444:	000053dc 	.word	0x000053dc
     448:	0000531b 	.word	0x0000531b
     44c:	000053e2 	.word	0x000053e2

00000450 <auxiliary_function>:
     450:	4a04      	ldr	r2, [pc, #16]	; (464 <auxiliary_function+0x14>)
     452:	e9d2 3100 	ldrd	r3, r1, [r2]
     456:	3301      	adds	r3, #1
     458:	f141 0100 	adc.w	r1, r1, #0
     45c:	e9c2 3100 	strd	r3, r1, [r2]
     460:	4770      	bx	lr
     462:	bf00      	nop
     464:	200000b8 	.word	0x200000b8

00000468 <main>:
     468:	b570      	push	{r4, r5, r6, lr}
     46a:	4c26      	ldr	r4, [pc, #152]	; (504 <main+0x9c>)
     46c:	4620      	mov	r0, r4
     46e:	f004 faa9 	bl	49c4 <z_impl_device_is_ready>
     472:	2800      	cmp	r0, #0
     474:	d043      	beq.n	4fe <main+0x96>
     476:	4620      	mov	r0, r4
     478:	f004 faa4 	bl	49c4 <z_impl_device_is_ready>
     47c:	2800      	cmp	r0, #0
     47e:	d03e      	beq.n	4fe <main+0x96>
     480:	f7ff fe7c 	bl	17c <init_fun>
     484:	f7ff ffe4 	bl	450 <auxiliary_function>
     488:	481f      	ldr	r0, [pc, #124]	; (508 <main+0xa0>)
     48a:	f44f 3180 	mov.w	r1, #65536	; 0x10000
     48e:	f003 fda8 	bl	3fe2 <gpio_pin_configure_dt>
     492:	2800      	cmp	r0, #0
     494:	db33      	blt.n	4fe <main+0x96>
     496:	f7ff ffdb 	bl	450 <auxiliary_function>
     49a:	68a5      	ldr	r5, [r4, #8]
     49c:	69ae      	ldr	r6, [r5, #24]
     49e:	b16e      	cbz	r6, 4bc <main+0x54>
     4a0:	6923      	ldr	r3, [r4, #16]
     4a2:	f04f 72a0 	mov.w	r2, #20971520	; 0x1400000
     4a6:	681b      	ldr	r3, [r3, #0]
     4a8:	2117      	movs	r1, #23
     4aa:	f413 0f00 	tst.w	r3, #8388608	; 0x800000
     4ae:	bf14      	ite	ne
     4b0:	f04f 7300 	movne.w	r3, #33554432	; 0x2000000
     4b4:	f04f 6380 	moveq.w	r3, #67108864	; 0x4000000
     4b8:	4620      	mov	r0, r4
     4ba:	47b0      	blx	r6
     4bc:	f7ff ffc8 	bl	450 <auxiliary_function>
     4c0:	4812      	ldr	r0, [pc, #72]	; (50c <main+0xa4>)
     4c2:	4b13      	ldr	r3, [pc, #76]	; (510 <main+0xa8>)
     4c4:	6043      	str	r3, [r0, #4]
     4c6:	f44f 0300 	mov.w	r3, #8388608	; 0x800000
     4ca:	6083      	str	r3, [r0, #8]
     4cc:	f7ff ffc0 	bl	450 <auxiliary_function>
     4d0:	69eb      	ldr	r3, [r5, #28]
     4d2:	b11b      	cbz	r3, 4dc <main+0x74>
     4d4:	4601      	mov	r1, r0
     4d6:	2201      	movs	r2, #1
     4d8:	480a      	ldr	r0, [pc, #40]	; (504 <main+0x9c>)
     4da:	4798      	blx	r3
     4dc:	f7ff ffb8 	bl	450 <auxiliary_function>
     4e0:	480c      	ldr	r0, [pc, #48]	; (514 <main+0xac>)
     4e2:	f44f 3100 	mov.w	r1, #131072	; 0x20000
     4e6:	f003 fd7c 	bl	3fe2 <gpio_pin_configure_dt>
     4ea:	2800      	cmp	r0, #0
     4ec:	db07      	blt.n	4fe <main+0x96>
     4ee:	f7ff ffaf 	bl	450 <auxiliary_function>
     4f2:	4b09      	ldr	r3, [pc, #36]	; (518 <main+0xb0>)
     4f4:	681b      	ldr	r3, [r3, #0]
     4f6:	2b00      	cmp	r3, #0
     4f8:	dcfd      	bgt.n	4f6 <main+0x8e>
     4fa:	f7ff ffa9 	bl	450 <auxiliary_function>
     4fe:	2000      	movs	r0, #0
     500:	bd70      	pop	{r4, r5, r6, pc}
     502:	bf00      	nop
     504:	00004d48 	.word	0x00004d48
     508:	00004fa8 	.word	0x00004fa8
     50c:	20000284 	.word	0x20000284
     510:	00000155 	.word	0x00000155
     514:	00004fb0 	.word	0x00004fb0
     518:	20000000 	.word	0x20000000

0000051c <char_out>:
     51c:	4b01      	ldr	r3, [pc, #4]	; (524 <char_out+0x8>)
     51e:	681b      	ldr	r3, [r3, #0]
     520:	4718      	bx	r3
     522:	bf00      	nop
     524:	20000004 	.word	0x20000004

00000528 <__printk_hook_install>:
     528:	4b01      	ldr	r3, [pc, #4]	; (530 <__printk_hook_install+0x8>)
     52a:	6018      	str	r0, [r3, #0]
     52c:	4770      	bx	lr
     52e:	bf00      	nop
     530:	20000004 	.word	0x20000004

00000534 <vprintk>:
     534:	b530      	push	{r4, r5, lr}
     536:	b085      	sub	sp, #20
     538:	4604      	mov	r4, r0
     53a:	460d      	mov	r5, r1
     53c:	2210      	movs	r2, #16
     53e:	2100      	movs	r1, #0
     540:	4668      	mov	r0, sp
     542:	f004 fb55 	bl	4bf0 <memset>
     546:	2302      	movs	r3, #2
     548:	f88d 3002 	strb.w	r3, [sp, #2]
     54c:	4b04      	ldr	r3, [pc, #16]	; (560 <vprintk+0x2c>)
     54e:	462a      	mov	r2, r5
     550:	4621      	mov	r1, r4
     552:	4668      	mov	r0, sp
     554:	9301      	str	r3, [sp, #4]
     556:	f003 fae9 	bl	3b2c <__l_vfprintf>
     55a:	b005      	add	sp, #20
     55c:	bd30      	pop	{r4, r5, pc}
     55e:	bf00      	nop
     560:	0000051d 	.word	0x0000051d

00000564 <z_thread_entry>:
     564:	b580      	push	{r7, lr}
     566:	4605      	mov	r5, r0
     568:	460e      	mov	r6, r1
     56a:	4617      	mov	r7, r2
     56c:	4698      	mov	r8, r3
     56e:	f003 f8bf 	bl	36f0 <z_impl_k_sched_current_thread_query>
     572:	4603      	mov	r3, r0
     574:	f004 fba6 	bl	4cc4 <__aeabi_read_tp>
     578:	4604      	mov	r4, r0
     57a:	f8df 9018 	ldr.w	r9, [pc, #24]	; 594 <z_thread_entry+0x30>
     57e:	4642      	mov	r2, r8
     580:	f849 3000 	str.w	r3, [r9, r0]
     584:	4639      	mov	r1, r7
     586:	4630      	mov	r0, r6
     588:	47a8      	blx	r5
     58a:	f854 0009 	ldr.w	r0, [r4, r9]
     58e:	f000 fab3 	bl	af8 <z_impl_k_thread_abort>
     592:	bf00      	nop
     594:	00000008 	.word	0x00000008

00000598 <process_event>:
     598:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
     59c:	8b05      	ldrh	r5, [r0, #24]
     59e:	4604      	mov	r4, r0
     5a0:	0728      	lsls	r0, r5, #28
     5a2:	4690      	mov	r8, r2
     5a4:	d411      	bmi.n	5ca <process_event+0x32>
     5a6:	2902      	cmp	r1, #2
     5a8:	f005 0507 	and.w	r5, r5, #7
     5ac:	f040 80cc 	bne.w	748 <process_event+0x1b0>
     5b0:	4620      	mov	r0, r4
     5b2:	f003 fe1a 	bl	41ea <process_recheck>
     5b6:	b178      	cbz	r0, 5d8 <process_event+0x40>
     5b8:	3801      	subs	r0, #1
     5ba:	8b21      	ldrh	r1, [r4, #24]
     5bc:	2804      	cmp	r0, #4
     5be:	d811      	bhi.n	5e4 <process_event+0x4c>
     5c0:	e8df f000 	tbb	[pc, r0]
     5c4:	856d10c2 	.word	0x856d10c2
     5c8:	95          	.byte	0x95
     5c9:	00          	.byte	0x00
     5ca:	2901      	cmp	r1, #1
     5cc:	bf0c      	ite	eq
     5ce:	f045 0510 	orreq.w	r5, r5, #16
     5d2:	f045 0520 	orrne.w	r5, r5, #32
     5d6:	8325      	strh	r5, [r4, #24]
     5d8:	f388 8811 	msr	BASEPRI, r8
     5dc:	f3bf 8f6f 	isb	sy
     5e0:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
     5e4:	f001 0a07 	and.w	sl, r1, #7
     5e8:	45aa      	cmp	sl, r5
     5ea:	f000 80a5 	beq.w	738 <process_event+0x1a0>
     5ee:	2700      	movs	r7, #0
     5f0:	46b9      	mov	r9, r7
     5f2:	463e      	mov	r6, r7
     5f4:	68a3      	ldr	r3, [r4, #8]
     5f6:	2b00      	cmp	r3, #0
     5f8:	f000 80bc 	beq.w	774 <process_event+0x1dc>
     5fc:	f041 0108 	orr.w	r1, r1, #8
     600:	8321      	strh	r1, [r4, #24]
     602:	f388 8811 	msr	BASEPRI, r8
     606:	f3bf 8f6f 	isb	sy
     60a:	68a1      	ldr	r1, [r4, #8]
     60c:	2900      	cmp	r1, #0
     60e:	f000 80ba 	beq.w	786 <process_event+0x1ee>
     612:	680d      	ldr	r5, [r1, #0]
     614:	2900      	cmp	r1, #0
     616:	f000 80b6 	beq.w	786 <process_event+0x1ee>
     61a:	4633      	mov	r3, r6
     61c:	4652      	mov	r2, sl
     61e:	4620      	mov	r0, r4
     620:	f8d1 8004 	ldr.w	r8, [r1, #4]
     624:	47c0      	blx	r8
     626:	2d00      	cmp	r5, #0
     628:	d076      	beq.n	718 <process_event+0x180>
     62a:	682b      	ldr	r3, [r5, #0]
     62c:	4629      	mov	r1, r5
     62e:	461d      	mov	r5, r3
     630:	e7f0      	b.n	614 <process_event+0x7c>
     632:	f001 0307 	and.w	r3, r1, #7
     636:	1f5a      	subs	r2, r3, #5
     638:	2a01      	cmp	r2, #1
     63a:	d81b      	bhi.n	674 <process_event+0xdc>
     63c:	2200      	movs	r2, #0
     63e:	f021 0107 	bic.w	r1, r1, #7
     642:	2b06      	cmp	r3, #6
     644:	6827      	ldr	r7, [r4, #0]
     646:	b289      	uxth	r1, r1
     648:	e9c4 2200 	strd	r2, r2, [r4]
     64c:	d109      	bne.n	662 <process_event+0xca>
     64e:	463b      	mov	r3, r7
     650:	e003      	b.n	65a <process_event+0xc2>
     652:	8b62      	ldrh	r2, [r4, #26]
     654:	3201      	adds	r2, #1
     656:	8362      	strh	r2, [r4, #26]
     658:	681b      	ldr	r3, [r3, #0]
     65a:	2b00      	cmp	r3, #0
     65c:	d1f9      	bne.n	652 <process_event+0xba>
     65e:	f041 0102 	orr.w	r1, r1, #2
     662:	4620      	mov	r0, r4
     664:	8321      	strh	r1, [r4, #24]
     666:	f003 fdc0 	bl	41ea <process_recheck>
     66a:	2800      	cmp	r0, #0
     66c:	d07a      	beq.n	764 <process_event+0x1cc>
     66e:	f041 0120 	orr.w	r1, r1, #32
     672:	e076      	b.n	762 <process_event+0x1ca>
     674:	2b04      	cmp	r3, #4
     676:	d10a      	bne.n	68e <process_event+0xf6>
     678:	f021 0107 	bic.w	r1, r1, #7
     67c:	b289      	uxth	r1, r1
     67e:	4620      	mov	r0, r4
     680:	8321      	strh	r1, [r4, #24]
     682:	f003 fdb2 	bl	41ea <process_recheck>
     686:	b110      	cbz	r0, 68e <process_event+0xf6>
     688:	f041 0120 	orr.w	r1, r1, #32
     68c:	8321      	strh	r1, [r4, #24]
     68e:	8b21      	ldrh	r1, [r4, #24]
     690:	f001 0a07 	and.w	sl, r1, #7
     694:	45aa      	cmp	sl, r5
     696:	d04f      	beq.n	738 <process_event+0x1a0>
     698:	2700      	movs	r7, #0
     69a:	46b9      	mov	r9, r7
     69c:	e7aa      	b.n	5f4 <process_event+0x5c>
     69e:	6923      	ldr	r3, [r4, #16]
     6a0:	f021 0107 	bic.w	r1, r1, #7
     6a4:	f041 0106 	orr.w	r1, r1, #6
     6a8:	2d06      	cmp	r5, #6
     6aa:	f8d3 9000 	ldr.w	r9, [r3]
     6ae:	8321      	strh	r1, [r4, #24]
     6b0:	d12d      	bne.n	70e <process_event+0x176>
     6b2:	f1b9 0f00 	cmp.w	r9, #0
     6b6:	d03f      	beq.n	738 <process_event+0x1a0>
     6b8:	f041 0108 	orr.w	r1, r1, #8
     6bc:	8321      	strh	r1, [r4, #24]
     6be:	f388 8811 	msr	BASEPRI, r8
     6c2:	f3bf 8f6f 	isb	sy
     6c6:	4620      	mov	r0, r4
     6c8:	4939      	ldr	r1, [pc, #228]	; (7b0 <process_event+0x218>)
     6ca:	47c8      	blx	r9
     6cc:	e029      	b.n	722 <process_event+0x18a>
     6ce:	f021 0107 	bic.w	r1, r1, #7
     6d2:	6923      	ldr	r3, [r4, #16]
     6d4:	f041 0104 	orr.w	r1, r1, #4
     6d8:	b289      	uxth	r1, r1
     6da:	2d04      	cmp	r5, #4
     6dc:	f8d3 9004 	ldr.w	r9, [r3, #4]
     6e0:	8321      	strh	r1, [r4, #24]
     6e2:	d0e6      	beq.n	6b2 <process_event+0x11a>
     6e4:	2700      	movs	r7, #0
     6e6:	f04f 0a04 	mov.w	sl, #4
     6ea:	463e      	mov	r6, r7
     6ec:	e782      	b.n	5f4 <process_event+0x5c>
     6ee:	f021 0107 	bic.w	r1, r1, #7
     6f2:	6923      	ldr	r3, [r4, #16]
     6f4:	f041 0105 	orr.w	r1, r1, #5
     6f8:	b289      	uxth	r1, r1
     6fa:	2d05      	cmp	r5, #5
     6fc:	f8d3 9008 	ldr.w	r9, [r3, #8]
     700:	8321      	strh	r1, [r4, #24]
     702:	d0d6      	beq.n	6b2 <process_event+0x11a>
     704:	2700      	movs	r7, #0
     706:	f04f 0a05 	mov.w	sl, #5
     70a:	463e      	mov	r6, r7
     70c:	e772      	b.n	5f4 <process_event+0x5c>
     70e:	2700      	movs	r7, #0
     710:	f04f 0a06 	mov.w	sl, #6
     714:	463e      	mov	r6, r7
     716:	e76d      	b.n	5f4 <process_event+0x5c>
     718:	462b      	mov	r3, r5
     71a:	e787      	b.n	62c <process_event+0x94>
     71c:	f1b9 0f00 	cmp.w	r9, #0
     720:	d1d1      	bne.n	6c6 <process_event+0x12e>
     722:	f3ef 8811 	mrs	r8, BASEPRI
     726:	2320      	movs	r3, #32
     728:	f383 8812 	msr	BASEPRI_MAX, r3
     72c:	f3bf 8f6f 	isb	sy
     730:	8b23      	ldrh	r3, [r4, #24]
     732:	f023 0308 	bic.w	r3, r3, #8
     736:	8323      	strh	r3, [r4, #24]
     738:	8b25      	ldrh	r5, [r4, #24]
     73a:	06ea      	lsls	r2, r5, #27
     73c:	d52e      	bpl.n	79c <process_event+0x204>
     73e:	f025 0310 	bic.w	r3, r5, #16
     742:	8323      	strh	r3, [r4, #24]
     744:	f005 0507 	and.w	r5, r5, #7
     748:	6966      	ldr	r6, [r4, #20]
     74a:	8b21      	ldrh	r1, [r4, #24]
     74c:	2e00      	cmp	r6, #0
     74e:	f6bf af70 	bge.w	632 <process_event+0x9a>
     752:	2300      	movs	r3, #0
     754:	6827      	ldr	r7, [r4, #0]
     756:	e9c4 3300 	strd	r3, r3, [r4]
     75a:	f021 0107 	bic.w	r1, r1, #7
     75e:	f041 0101 	orr.w	r1, r1, #1
     762:	8321      	strh	r1, [r4, #24]
     764:	8b21      	ldrh	r1, [r4, #24]
     766:	f04f 0900 	mov.w	r9, #0
     76a:	f001 0a07 	and.w	sl, r1, #7
     76e:	45aa      	cmp	sl, r5
     770:	f47f af40 	bne.w	5f4 <process_event+0x5c>
     774:	2f00      	cmp	r7, #0
     776:	d09c      	beq.n	6b2 <process_event+0x11a>
     778:	f041 0108 	orr.w	r1, r1, #8
     77c:	8321      	strh	r1, [r4, #24]
     77e:	f388 8811 	msr	BASEPRI, r8
     782:	f3bf 8f6f 	isb	sy
     786:	2f00      	cmp	r7, #0
     788:	d0c8      	beq.n	71c <process_event+0x184>
     78a:	683d      	ldr	r5, [r7, #0]
     78c:	4639      	mov	r1, r7
     78e:	4633      	mov	r3, r6
     790:	4652      	mov	r2, sl
     792:	4620      	mov	r0, r4
     794:	f003 fd55 	bl	4242 <notify_one>
     798:	462f      	mov	r7, r5
     79a:	e7f4      	b.n	786 <process_event+0x1ee>
     79c:	06ab      	lsls	r3, r5, #26
     79e:	f57f af1b 	bpl.w	5d8 <process_event+0x40>
     7a2:	f025 0320 	bic.w	r3, r5, #32
     7a6:	8323      	strh	r3, [r4, #24]
     7a8:	f005 0507 	and.w	r5, r5, #7
     7ac:	e700      	b.n	5b0 <process_event+0x18>
     7ae:	bf00      	nop
     7b0:	0000426f 	.word	0x0000426f

000007b4 <mem_attr_get_regions>:
     7b4:	4b01      	ldr	r3, [pc, #4]	; (7bc <mem_attr_get_regions+0x8>)
     7b6:	6003      	str	r3, [r0, #0]
     7b8:	2000      	movs	r0, #0
     7ba:	4770      	bx	lr
     7bc:	00004fb8 	.word	0x00004fb8

000007c0 <z_SysNmiOnReset>:
     7c0:	bf30      	wfi
     7c2:	f7ff bffd 	b.w	7c0 <z_SysNmiOnReset>
     7c6:	bf00      	nop

000007c8 <arch_tls_stack_setup>:
     7c8:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
     7cc:	4605      	mov	r5, r0
     7ce:	4e0b      	ldr	r6, [pc, #44]	; (7fc <arch_tls_stack_setup+0x34>)
     7d0:	f8df 802c 	ldr.w	r8, [pc, #44]	; 800 <CONFIG_ISR_STACK_SIZE>
     7d4:	4632      	mov	r2, r6
     7d6:	eb06 0708 	add.w	r7, r6, r8
     7da:	1bcc      	subs	r4, r1, r7
     7dc:	4620      	mov	r0, r4
     7de:	4909      	ldr	r1, [pc, #36]	; (804 <CONFIG_ISR_STACK_SIZE+0x4>)
     7e0:	f004 f9f9 	bl	4bd6 <memcpy>
     7e4:	19a0      	adds	r0, r4, r6
     7e6:	4642      	mov	r2, r8
     7e8:	2100      	movs	r1, #0
     7ea:	3c08      	subs	r4, #8
     7ec:	f004 fa00 	bl	4bf0 <memset>
     7f0:	672c      	str	r4, [r5, #112]	; 0x70
     7f2:	f107 0008 	add.w	r0, r7, #8
     7f6:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
     7fa:	bf00      	nop
     7fc:	00000000 	.word	0x00000000
     800:	00000004 	.word	0x00000004
     804:	00004f98 	.word	0x00004f98

00000808 <z_arm_exc_exit>:
     808:	4a07      	ldr	r2, [pc, #28]	; (828 <z_arm_exc_exit+0x20>)
     80a:	6893      	ldr	r3, [r2, #8]
     80c:	f993 100e 	ldrsb.w	r1, [r3, #14]
     810:	2900      	cmp	r1, #0
     812:	db07      	blt.n	824 <z_arm_exc_exit+0x1c>
     814:	6952      	ldr	r2, [r2, #20]
     816:	4293      	cmp	r3, r2
     818:	bf1f      	itttt	ne
     81a:	4a04      	ldrne	r2, [pc, #16]	; (82c <z_arm_exc_exit+0x24>)
     81c:	6853      	ldrne	r3, [r2, #4]
     81e:	f043 5380 	orrne.w	r3, r3, #268435456	; 0x10000000
     822:	6053      	strne	r3, [r2, #4]
     824:	4770      	bx	lr
     826:	bf00      	nop
     828:	200003d8 	.word	0x200003d8
     82c:	e000ed00 	.word	0xe000ed00

00000830 <usage_fault.constprop.0>:
     830:	4b15      	ldr	r3, [pc, #84]	; (888 <usage_fault.constprop.0+0x58>)
     832:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     834:	f012 7f00 	tst.w	r2, #33554432	; 0x2000000
     838:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     83a:	bf14      	ite	ne
     83c:	201e      	movne	r0, #30
     83e:	201d      	moveq	r0, #29
     840:	f012 7f80 	tst.w	r2, #16777216	; 0x1000000
     844:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     846:	bf18      	it	ne
     848:	201f      	movne	r0, #31
     84a:	f412 1f80 	tst.w	r2, #1048576	; 0x100000
     84e:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     850:	bf18      	it	ne
     852:	2002      	movne	r0, #2
     854:	f412 2f00 	tst.w	r2, #524288	; 0x80000
     858:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     85a:	bf18      	it	ne
     85c:	2021      	movne	r0, #33	; 0x21
     85e:	f412 2f80 	tst.w	r2, #262144	; 0x40000
     862:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     864:	bf18      	it	ne
     866:	2022      	movne	r0, #34	; 0x22
     868:	f412 3f00 	tst.w	r2, #131072	; 0x20000
     86c:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     86e:	bf18      	it	ne
     870:	2023      	movne	r0, #35	; 0x23
     872:	f412 3f80 	tst.w	r2, #65536	; 0x10000
     876:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     878:	bf18      	it	ne
     87a:	2024      	movne	r0, #36	; 0x24
     87c:	ea6f 4202 	mvn.w	r2, r2, lsl #16
     880:	ea6f 4212 	mvn.w	r2, r2, lsr #16
     884:	629a      	str	r2, [r3, #40]	; 0x28
     886:	4770      	bx	lr
     888:	e000ed00 	.word	0xe000ed00

0000088c <bus_fault.constprop.0>:
     88c:	b510      	push	{r4, lr}
     88e:	4b19      	ldr	r3, [pc, #100]	; (8f4 <bus_fault.constprop.0+0x68>)
     890:	4602      	mov	r2, r0
     892:	6a98      	ldr	r0, [r3, #40]	; 0x28
     894:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     896:	f410 5f80 	tst.w	r0, #4096	; 0x1000
     89a:	bf14      	ite	ne
     89c:	2017      	movne	r0, #23
     89e:	2016      	moveq	r0, #22
     8a0:	f414 6f00 	tst.w	r4, #2048	; 0x800
     8a4:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     8a6:	bf18      	it	ne
     8a8:	2018      	movne	r0, #24
     8aa:	05a4      	lsls	r4, r4, #22
     8ac:	d509      	bpl.n	8c2 <bus_fault.constprop.0+0x36>
     8ae:	6b98      	ldr	r0, [r3, #56]	; 0x38
     8b0:	6a98      	ldr	r0, [r3, #40]	; 0x28
     8b2:	0400      	lsls	r0, r0, #16
     8b4:	d504      	bpl.n	8c0 <bus_fault.constprop.0+0x34>
     8b6:	b11a      	cbz	r2, 8c0 <bus_fault.constprop.0+0x34>
     8b8:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     8ba:	f422 4200 	bic.w	r2, r2, #32768	; 0x8000
     8be:	629a      	str	r2, [r3, #40]	; 0x28
     8c0:	2019      	movs	r0, #25
     8c2:	4b0c      	ldr	r3, [pc, #48]	; (8f4 <bus_fault.constprop.0+0x68>)
     8c4:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     8c6:	f412 6f80 	tst.w	r2, #1024	; 0x400
     8ca:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     8cc:	bf18      	it	ne
     8ce:	201a      	movne	r0, #26
     8d0:	05d2      	lsls	r2, r2, #23
     8d2:	d40c      	bmi.n	8ee <bus_fault.constprop.0+0x62>
     8d4:	6a9b      	ldr	r3, [r3, #40]	; 0x28
     8d6:	f413 5f00 	tst.w	r3, #8192	; 0x2000
     8da:	bf18      	it	ne
     8dc:	201c      	movne	r0, #28
     8de:	4a05      	ldr	r2, [pc, #20]	; (8f4 <bus_fault.constprop.0+0x68>)
     8e0:	6a93      	ldr	r3, [r2, #40]	; 0x28
     8e2:	f443 437f 	orr.w	r3, r3, #65280	; 0xff00
     8e6:	6293      	str	r3, [r2, #40]	; 0x28
     8e8:	2300      	movs	r3, #0
     8ea:	700b      	strb	r3, [r1, #0]
     8ec:	bd10      	pop	{r4, pc}
     8ee:	201b      	movs	r0, #27
     8f0:	e7f5      	b.n	8de <bus_fault.constprop.0+0x52>
     8f2:	bf00      	nop
     8f4:	e000ed00 	.word	0xe000ed00

000008f8 <mem_manage_fault.constprop.0>:
     8f8:	b510      	push	{r4, lr}
     8fa:	4b1c      	ldr	r3, [pc, #112]	; (96c <mem_manage_fault.constprop.0+0x74>)
     8fc:	4602      	mov	r2, r0
     8fe:	6a98      	ldr	r0, [r3, #40]	; 0x28
     900:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     902:	f010 0f10 	tst.w	r0, #16
     906:	bf14      	ite	ne
     908:	2011      	movne	r0, #17
     90a:	2010      	moveq	r0, #16
     90c:	f014 0f08 	tst.w	r4, #8
     910:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     912:	bf18      	it	ne
     914:	2012      	movne	r0, #18
     916:	07a4      	lsls	r4, r4, #30
     918:	d509      	bpl.n	92e <mem_manage_fault.constprop.0+0x36>
     91a:	6b58      	ldr	r0, [r3, #52]	; 0x34
     91c:	6a98      	ldr	r0, [r3, #40]	; 0x28
     91e:	0600      	lsls	r0, r0, #24
     920:	d504      	bpl.n	92c <mem_manage_fault.constprop.0+0x34>
     922:	b11a      	cbz	r2, 92c <mem_manage_fault.constprop.0+0x34>
     924:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     926:	f022 0280 	bic.w	r2, r2, #128	; 0x80
     92a:	629a      	str	r2, [r3, #40]	; 0x28
     92c:	2013      	movs	r0, #19
     92e:	4b0f      	ldr	r3, [pc, #60]	; (96c <mem_manage_fault.constprop.0+0x74>)
     930:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     932:	f012 0f01 	tst.w	r2, #1
     936:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     938:	bf18      	it	ne
     93a:	2014      	movne	r0, #20
     93c:	f012 0f20 	tst.w	r2, #32
     940:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     942:	bf18      	it	ne
     944:	2015      	movne	r0, #21
     946:	06d4      	lsls	r4, r2, #27
     948:	bf58      	it	pl
     94a:	6a9b      	ldrpl	r3, [r3, #40]	; 0x28
     94c:	4b07      	ldr	r3, [pc, #28]	; (96c <mem_manage_fault.constprop.0+0x74>)
     94e:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     950:	0692      	lsls	r2, r2, #26
     952:	bf42      	ittt	mi
     954:	6a5a      	ldrmi	r2, [r3, #36]	; 0x24
     956:	f422 5200 	bicmi.w	r2, r2, #8192	; 0x2000
     95a:	625a      	strmi	r2, [r3, #36]	; 0x24
     95c:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     95e:	f042 02ff 	orr.w	r2, r2, #255	; 0xff
     962:	629a      	str	r2, [r3, #40]	; 0x28
     964:	2300      	movs	r3, #0
     966:	700b      	strb	r3, [r1, #0]
     968:	bd10      	pop	{r4, pc}
     96a:	bf00      	nop
     96c:	e000ed00 	.word	0xe000ed00

00000970 <z_arm_fault>:
     970:	b5f0      	push	{r4, r5, r6, r7, lr}
     972:	4b47      	ldr	r3, [pc, #284]	; (a90 <z_arm_fault+0x120>)
     974:	4604      	mov	r4, r0
     976:	685b      	ldr	r3, [r3, #4]
     978:	2500      	movs	r5, #0
     97a:	b08b      	sub	sp, #44	; 0x2c
     97c:	f3c3 0308 	ubfx	r3, r3, #0, #9
     980:	f385 8811 	msr	BASEPRI, r5
     984:	f3bf 8f6f 	isb	sy
     988:	f002 407f 	and.w	r0, r2, #4278190080	; 0xff000000
     98c:	f1b0 4f7f 	cmp.w	r0, #4278190080	; 0xff000000
     990:	d111      	bne.n	9b6 <z_arm_fault+0x46>
     992:	f002 000c 	and.w	r0, r2, #12
     996:	2808      	cmp	r0, #8
     998:	d00d      	beq.n	9b6 <z_arm_fault+0x46>
     99a:	0710      	lsls	r0, r2, #28
     99c:	bf4c      	ite	mi
     99e:	460c      	movmi	r4, r1
     9a0:	2501      	movpl	r5, #1
     9a2:	2200      	movs	r2, #0
     9a4:	3b03      	subs	r3, #3
     9a6:	f88d 2007 	strb.w	r2, [sp, #7]
     9aa:	2b03      	cmp	r3, #3
     9ac:	d805      	bhi.n	9ba <z_arm_fault+0x4a>
     9ae:	e8df f003 	tbb	[pc, r3]
     9b2:	6224      	.short	0x6224
     9b4:	5f66      	.short	0x5f66
     9b6:	462c      	mov	r4, r5
     9b8:	e7f3      	b.n	9a2 <z_arm_fault+0x32>
     9ba:	2300      	movs	r3, #0
     9bc:	f89d 2007 	ldrb.w	r2, [sp, #7]
     9c0:	b9ca      	cbnz	r2, 9f6 <z_arm_fault+0x86>
     9c2:	ae02      	add	r6, sp, #8
     9c4:	f104 0720 	add.w	r7, r4, #32
     9c8:	4632      	mov	r2, r6
     9ca:	6820      	ldr	r0, [r4, #0]
     9cc:	6861      	ldr	r1, [r4, #4]
     9ce:	3408      	adds	r4, #8
     9d0:	c203      	stmia	r2!, {r0, r1}
     9d2:	42bc      	cmp	r4, r7
     9d4:	4616      	mov	r6, r2
     9d6:	d1f7      	bne.n	9c8 <z_arm_fault+0x58>
     9d8:	9a09      	ldr	r2, [sp, #36]	; 0x24
     9da:	2d00      	cmp	r5, #0
     9dc:	d053      	beq.n	a86 <z_arm_fault+0x116>
     9de:	f3c2 0108 	ubfx	r1, r2, #0, #9
     9e2:	b921      	cbnz	r1, 9ee <z_arm_fault+0x7e>
     9e4:	ea6f 2252 	mvn.w	r2, r2, lsr #9
     9e8:	ea6f 2242 	mvn.w	r2, r2, lsl #9
     9ec:	9209      	str	r2, [sp, #36]	; 0x24
     9ee:	4618      	mov	r0, r3
     9f0:	a902      	add	r1, sp, #8
     9f2:	f003 fcd2 	bl	439a <z_arm_fatal_error>
     9f6:	b00b      	add	sp, #44	; 0x2c
     9f8:	bdf0      	pop	{r4, r5, r6, r7, pc}
     9fa:	4b25      	ldr	r3, [pc, #148]	; (a90 <z_arm_fault+0x120>)
     9fc:	6ada      	ldr	r2, [r3, #44]	; 0x2c
     9fe:	0791      	lsls	r1, r2, #30
     a00:	d4db      	bmi.n	9ba <z_arm_fault+0x4a>
     a02:	6ada      	ldr	r2, [r3, #44]	; 0x2c
     a04:	2a00      	cmp	r2, #0
     a06:	dbd8      	blt.n	9ba <z_arm_fault+0x4a>
     a08:	6ada      	ldr	r2, [r3, #44]	; 0x2c
     a0a:	0052      	lsls	r2, r2, #1
     a0c:	d5d5      	bpl.n	9ba <z_arm_fault+0x4a>
     a0e:	695a      	ldr	r2, [r3, #20]
     a10:	69a1      	ldr	r1, [r4, #24]
     a12:	f442 7280 	orr.w	r2, r2, #256	; 0x100
     a16:	615a      	str	r2, [r3, #20]
     a18:	f3bf 8f4f 	dsb	sy
     a1c:	f3bf 8f6f 	isb	sy
     a20:	695a      	ldr	r2, [r3, #20]
     a22:	f831 1c02 	ldrh.w	r1, [r1, #-2]
     a26:	f422 7280 	bic.w	r2, r2, #256	; 0x100
     a2a:	615a      	str	r2, [r3, #20]
     a2c:	f3bf 8f4f 	dsb	sy
     a30:	f3bf 8f6f 	isb	sy
     a34:	f64d 7202 	movw	r2, #57090	; 0xdf02
     a38:	4291      	cmp	r1, r2
     a3a:	d009      	beq.n	a50 <z_arm_fault+0xe0>
     a3c:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     a3e:	b2d2      	uxtb	r2, r2
     a40:	b142      	cbz	r2, a54 <z_arm_fault+0xe4>
     a42:	2001      	movs	r0, #1
     a44:	f10d 0107 	add.w	r1, sp, #7
     a48:	f7ff ff56 	bl	8f8 <mem_manage_fault.constprop.0>
     a4c:	4603      	mov	r3, r0
     a4e:	e7b5      	b.n	9bc <z_arm_fault+0x4c>
     a50:	6823      	ldr	r3, [r4, #0]
     a52:	e7b3      	b.n	9bc <z_arm_fault+0x4c>
     a54:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     a56:	f412 4f7f 	tst.w	r2, #65280	; 0xff00
     a5a:	d005      	beq.n	a68 <z_arm_fault+0xf8>
     a5c:	2001      	movs	r0, #1
     a5e:	f10d 0107 	add.w	r1, sp, #7
     a62:	f7ff ff13 	bl	88c <bus_fault.constprop.0>
     a66:	e7f1      	b.n	a4c <z_arm_fault+0xdc>
     a68:	6a9b      	ldr	r3, [r3, #40]	; 0x28
     a6a:	f5b3 3f80 	cmp.w	r3, #65536	; 0x10000
     a6e:	d3a4      	bcc.n	9ba <z_arm_fault+0x4a>
     a70:	f7ff fede 	bl	830 <usage_fault.constprop.0>
     a74:	e7ea      	b.n	a4c <z_arm_fault+0xdc>
     a76:	2000      	movs	r0, #0
     a78:	f10d 0107 	add.w	r1, sp, #7
     a7c:	e7e4      	b.n	a48 <z_arm_fault+0xd8>
     a7e:	2000      	movs	r0, #0
     a80:	f10d 0107 	add.w	r1, sp, #7
     a84:	e7ed      	b.n	a62 <z_arm_fault+0xf2>
     a86:	f422 72ff 	bic.w	r2, r2, #510	; 0x1fe
     a8a:	f022 0201 	bic.w	r2, r2, #1
     a8e:	e7ad      	b.n	9ec <z_arm_fault+0x7c>
     a90:	e000ed00 	.word	0xe000ed00

00000a94 <z_arm_fault_init>:
     a94:	4b06      	ldr	r3, [pc, #24]	; (ab0 <z_arm_fault_init+0x1c>)
     a96:	695a      	ldr	r2, [r3, #20]
     a98:	f042 0210 	orr.w	r2, r2, #16
     a9c:	615a      	str	r2, [r3, #20]
     a9e:	695a      	ldr	r2, [r3, #20]
     aa0:	f442 6280 	orr.w	r2, r2, #1024	; 0x400
     aa4:	615a      	str	r2, [r3, #20]
     aa6:	695a      	ldr	r2, [r3, #20]
     aa8:	f022 0208 	bic.w	r2, r2, #8
     aac:	615a      	str	r2, [r3, #20]
     aae:	4770      	bx	lr
     ab0:	e000ed00 	.word	0xe000ed00

00000ab4 <z_arm_bus_fault>:
     ab4:	f3ef 8008 	mrs	r0, MSP
     ab8:	f3ef 8109 	mrs	r1, PSP
     abc:	b501      	push	{r0, lr}
     abe:	4672      	mov	r2, lr
     ac0:	f7ff ff56 	bl	970 <z_arm_fault>
     ac4:	bd01      	pop	{r0, pc}
     ac6:	bf00      	nop

00000ac8 <__start>:
     ac8:	f001 fb90 	bl	21ec <SystemInit>
     acc:	2020      	movs	r0, #32
     ace:	f380 8811 	msr	BASEPRI, r0
     ad2:	4808      	ldr	r0, [pc, #32]	; (af4 <__start+0x2c>)
     ad4:	f44f 6100 	mov.w	r1, #2048	; 0x800
     ad8:	1840      	adds	r0, r0, r1
     ada:	f380 8809 	msr	PSP, r0
     ade:	f3ef 8014 	mrs	r0, CONTROL
     ae2:	2102      	movs	r1, #2
     ae4:	4308      	orrs	r0, r1
     ae6:	f380 8814 	msr	CONTROL, r0
     aea:	f3bf 8f6f 	isb	sy
     aee:	f000 f8b3 	bl	c58 <z_prep_c>
     af2:	0000      	.short	0x0000
     af4:	20000410 	.word	0x20000410

00000af8 <z_impl_k_thread_abort>:
     af8:	4b08      	ldr	r3, [pc, #32]	; (b1c <z_impl_k_thread_abort+0x24>)
     afa:	689b      	ldr	r3, [r3, #8]
     afc:	4283      	cmp	r3, r0
     afe:	d10b      	bne.n	b18 <z_impl_k_thread_abort+0x20>
     b00:	f3ef 8305 	mrs	r3, IPSR
     b04:	b143      	cbz	r3, b18 <z_impl_k_thread_abort+0x20>
     b06:	4b06      	ldr	r3, [pc, #24]	; (b20 <z_impl_k_thread_abort+0x28>)
     b08:	685a      	ldr	r2, [r3, #4]
     b0a:	f042 5280 	orr.w	r2, r2, #268435456	; 0x10000000
     b0e:	605a      	str	r2, [r3, #4]
     b10:	6a5a      	ldr	r2, [r3, #36]	; 0x24
     b12:	f422 4200 	bic.w	r2, r2, #32768	; 0x8000
     b16:	625a      	str	r2, [r3, #36]	; 0x24
     b18:	f004 b822 	b.w	4b60 <z_thread_abort>
     b1c:	200003d8 	.word	0x200003d8
     b20:	e000ed00 	.word	0xe000ed00

00000b24 <arch_swap>:
     b24:	f06f 010a 	mvn.w	r1, #10
     b28:	4a08      	ldr	r2, [pc, #32]	; (b4c <arch_swap+0x28>)
     b2a:	6893      	ldr	r3, [r2, #8]
     b2c:	6799      	str	r1, [r3, #120]	; 0x78
     b2e:	4908      	ldr	r1, [pc, #32]	; (b50 <arch_swap+0x2c>)
     b30:	6758      	str	r0, [r3, #116]	; 0x74
     b32:	684b      	ldr	r3, [r1, #4]
     b34:	f043 5380 	orr.w	r3, r3, #268435456	; 0x10000000
     b38:	604b      	str	r3, [r1, #4]
     b3a:	2300      	movs	r3, #0
     b3c:	f383 8811 	msr	BASEPRI, r3
     b40:	f3bf 8f6f 	isb	sy
     b44:	6893      	ldr	r3, [r2, #8]
     b46:	6f98      	ldr	r0, [r3, #120]	; 0x78
     b48:	4770      	bx	lr
     b4a:	bf00      	nop
     b4c:	200003d8 	.word	0x200003d8
     b50:	e000ed00 	.word	0xe000ed00

00000b54 <z_arm_pendsv_c>:
     b54:	f3ef 8311 	mrs	r3, BASEPRI
     b58:	2320      	movs	r3, #32
     b5a:	f383 8812 	msr	BASEPRI_MAX, r3
     b5e:	f3bf 8f6f 	isb	sy
     b62:	f04f 6100 	mov.w	r1, #134217728	; 0x8000000
     b66:	4a08      	ldr	r2, [pc, #32]	; (b88 <z_arm_pendsv_c+0x34>)
     b68:	6953      	ldr	r3, [r2, #20]
     b6a:	6093      	str	r3, [r2, #8]
     b6c:	4a07      	ldr	r2, [pc, #28]	; (b8c <z_arm_pendsv_c+0x38>)
     b6e:	6051      	str	r1, [r2, #4]
     b70:	6f19      	ldr	r1, [r3, #112]	; 0x70
     b72:	4a07      	ldr	r2, [pc, #28]	; (b90 <z_arm_pendsv_c+0x3c>)
     b74:	6011      	str	r1, [r2, #0]
     b76:	2100      	movs	r1, #0
     b78:	6f5a      	ldr	r2, [r3, #116]	; 0x74
     b7a:	6759      	str	r1, [r3, #116]	; 0x74
     b7c:	f382 8811 	msr	BASEPRI, r2
     b80:	f3bf 8f6f 	isb	sy
     b84:	4770      	bx	lr
     b86:	bf00      	nop
     b88:	200003d8 	.word	0x200003d8
     b8c:	e000ed00 	.word	0xe000ed00
     b90:	20000290 	.word	0x20000290

00000b94 <z_arm_pendsv>:
     b94:	490e      	ldr	r1, [pc, #56]	; (bd0 <z_arm_pendsv+0x3c>)
     b96:	688a      	ldr	r2, [r1, #8]
     b98:	f04f 0030 	mov.w	r0, #48	; 0x30
     b9c:	4410      	add	r0, r2
     b9e:	f3ef 8c09 	mrs	ip, PSP
     ba2:	e880 1ff0 	stmia.w	r0, {r4, r5, r6, r7, r8, r9, sl, fp, ip}
     ba6:	4674      	mov	r4, lr
     ba8:	4670      	mov	r0, lr
     baa:	f7ff ffd3 	bl	b54 <z_arm_pendsv_c>
     bae:	46a6      	mov	lr, r4
     bb0:	4907      	ldr	r1, [pc, #28]	; (bd0 <z_arm_pendsv+0x3c>)
     bb2:	688a      	ldr	r2, [r1, #8]
     bb4:	f102 0030 	add.w	r0, r2, #48	; 0x30
     bb8:	e890 1ff0 	ldmia.w	r0, {r4, r5, r6, r7, r8, r9, sl, fp, ip}
     bbc:	f38c 8809 	msr	PSP, ip
     bc0:	f102 0000 	add.w	r0, r2, #0
     bc4:	b504      	push	{r2, lr}
     bc6:	f003 fbfd 	bl	43c4 <configure_builtin_stack_guard>
     bca:	e8bd 4004 	ldmia.w	sp!, {r2, lr}
     bce:	4770      	bx	lr
     bd0:	200003d8 	.word	0x200003d8

00000bd4 <z_arm_svc>:
     bd4:	f01e 0f04 	tst.w	lr, #4
     bd8:	bf0c      	ite	eq
     bda:	f3ef 8008 	mrseq	r0, MSP
     bde:	f3ef 8009 	mrsne	r0, PSP
     be2:	6981      	ldr	r1, [r0, #24]
     be4:	f811 1c02 	ldrb.w	r1, [r1, #-2]
     be8:	2902      	cmp	r1, #2
     bea:	d0ff      	beq.n	bec <_oops>

00000bec <_oops>:
     bec:	b501      	push	{r0, lr}
     bee:	f003 fbda 	bl	43a6 <z_do_kernel_oops>
     bf2:	bd01      	pop	{r0, pc}

00000bf4 <arch_irq_enable>:
     bf4:	b240      	sxtb	r0, r0
     bf6:	2800      	cmp	r0, #0
     bf8:	db07      	blt.n	c0a <arch_irq_enable+0x16>
     bfa:	2301      	movs	r3, #1
     bfc:	0941      	lsrs	r1, r0, #5
     bfe:	4a03      	ldr	r2, [pc, #12]	; (c0c <arch_irq_enable+0x18>)
     c00:	f000 001f 	and.w	r0, r0, #31
     c04:	4083      	lsls	r3, r0
     c06:	f842 3021 	str.w	r3, [r2, r1, lsl #2]
     c0a:	4770      	bx	lr
     c0c:	e000e100 	.word	0xe000e100

00000c10 <arch_irq_is_enabled>:
     c10:	4b05      	ldr	r3, [pc, #20]	; (c28 <arch_irq_is_enabled+0x18>)
     c12:	0942      	lsrs	r2, r0, #5
     c14:	f853 2022 	ldr.w	r2, [r3, r2, lsl #2]
     c18:	2301      	movs	r3, #1
     c1a:	f000 001f 	and.w	r0, r0, #31
     c1e:	fa03 f000 	lsl.w	r0, r3, r0
     c22:	4010      	ands	r0, r2
     c24:	4770      	bx	lr
     c26:	bf00      	nop
     c28:	e000e100 	.word	0xe000e100

00000c2c <z_arm_irq_priority_set>:
     c2c:	b240      	sxtb	r0, r0
     c2e:	2800      	cmp	r0, #0
     c30:	f101 0101 	add.w	r1, r1, #1
     c34:	bfac      	ite	ge
     c36:	f100 4060 	addge.w	r0, r0, #3758096384	; 0xe0000000
     c3a:	4b06      	ldrlt	r3, [pc, #24]	; (c54 <z_arm_irq_priority_set+0x28>)
     c3c:	ea4f 1141 	mov.w	r1, r1, lsl #5
     c40:	b2c9      	uxtb	r1, r1
     c42:	bfab      	itete	ge
     c44:	f500 4061 	addge.w	r0, r0, #57600	; 0xe100
     c48:	f000 000f 	andlt.w	r0, r0, #15
     c4c:	f880 1300 	strbge.w	r1, [r0, #768]	; 0x300
     c50:	5419      	strblt	r1, [r3, r0]
     c52:	4770      	bx	lr
     c54:	e000ed14 	.word	0xe000ed14

00000c58 <z_prep_c>:
     c58:	4a0f      	ldr	r2, [pc, #60]	; (c98 <z_prep_c+0x40>)
     c5a:	b508      	push	{r3, lr}
     c5c:	4b0f      	ldr	r3, [pc, #60]	; (c9c <z_prep_c+0x44>)
     c5e:	f022 027f 	bic.w	r2, r2, #127	; 0x7f
     c62:	609a      	str	r2, [r3, #8]
     c64:	f3bf 8f4f 	dsb	sy
     c68:	f3bf 8f6f 	isb	sy
     c6c:	f8d3 2088 	ldr.w	r2, [r3, #136]	; 0x88
     c70:	f422 0270 	bic.w	r2, r2, #15728640	; 0xf00000
     c74:	f8c3 2088 	str.w	r2, [r3, #136]	; 0x88
     c78:	f3ef 8314 	mrs	r3, CONTROL
     c7c:	f023 0304 	bic.w	r3, r3, #4
     c80:	f383 8814 	msr	CONTROL, r3
     c84:	f3bf 8f6f 	isb	sy
     c88:	f002 f944 	bl	2f14 <z_bss_zero>
     c8c:	f002 fdbc 	bl	3808 <z_data_copy>
     c90:	f000 f84c 	bl	d2c <z_arm_interrupt_init>
     c94:	f002 f97e 	bl	2f94 <z_cstart>
     c98:	00000000 	.word	0x00000000
     c9c:	e000ed00 	.word	0xe000ed00

00000ca0 <arch_new_thread>:
     ca0:	f842 3c20 	str.w	r3, [r2, #-32]
     ca4:	9b00      	ldr	r3, [sp, #0]
     ca6:	490b      	ldr	r1, [pc, #44]	; (cd4 <arch_new_thread+0x34>)
     ca8:	f842 3c1c 	str.w	r3, [r2, #-28]
     cac:	9b01      	ldr	r3, [sp, #4]
     cae:	f021 0101 	bic.w	r1, r1, #1
     cb2:	f842 3c18 	str.w	r3, [r2, #-24]
     cb6:	9b02      	ldr	r3, [sp, #8]
     cb8:	f842 1c08 	str.w	r1, [r2, #-8]
     cbc:	f842 3c14 	str.w	r3, [r2, #-20]
     cc0:	f04f 7380 	mov.w	r3, #16777216	; 0x1000000
     cc4:	f842 3c04 	str.w	r3, [r2, #-4]
     cc8:	2300      	movs	r3, #0
     cca:	3a20      	subs	r2, #32
     ccc:	6502      	str	r2, [r0, #80]	; 0x50
     cce:	6743      	str	r3, [r0, #116]	; 0x74
     cd0:	4770      	bx	lr
     cd2:	bf00      	nop
     cd4:	00000565 	.word	0x00000565

00000cd8 <arch_switch_to_main_thread>:
     cd8:	b500      	push	{lr}
     cda:	4b0d      	ldr	r3, [pc, #52]	; (d10 <arch_switch_to_main_thread+0x38>)
     cdc:	4615      	mov	r5, r2
     cde:	6098      	str	r0, [r3, #8]
     ce0:	6f02      	ldr	r2, [r0, #112]	; 0x70
     ce2:	4b0c      	ldr	r3, [pc, #48]	; (d14 <arch_switch_to_main_thread+0x3c>)
     ce4:	460e      	mov	r6, r1
     ce6:	601a      	str	r2, [r3, #0]
     ce8:	6e03      	ldr	r3, [r0, #96]	; 0x60
     cea:	f383 880b 	msr	PSPLIM, r3
     cee:	462c      	mov	r4, r5
     cf0:	f386 8809 	msr	PSP, r6
     cf4:	f04f 0000 	mov.w	r0, #0
     cf8:	4b07      	ldr	r3, [pc, #28]	; (d18 <arch_switch_to_main_thread+0x40>)
     cfa:	4798      	blx	r3
     cfc:	4620      	mov	r0, r4
     cfe:	f04f 0100 	mov.w	r1, #0
     d02:	f04f 0200 	mov.w	r2, #0
     d06:	f04f 0300 	mov.w	r3, #0
     d0a:	4c04      	ldr	r4, [pc, #16]	; (d1c <arch_switch_to_main_thread+0x44>)
     d0c:	4720      	bx	r4
     d0e:	bf00      	nop
     d10:	200003d8 	.word	0x200003d8
     d14:	20000290 	.word	0x20000290
     d18:	000043cd 	.word	0x000043cd
     d1c:	00000565 	.word	0x00000565

00000d20 <z_arm_cpu_idle_init>:
     d20:	2210      	movs	r2, #16
     d22:	4b01      	ldr	r3, [pc, #4]	; (d28 <z_arm_cpu_idle_init+0x8>)
     d24:	611a      	str	r2, [r3, #16]
     d26:	4770      	bx	lr
     d28:	e000ed00 	.word	0xe000ed00

00000d2c <z_arm_interrupt_init>:
     d2c:	2300      	movs	r3, #0
     d2e:	2120      	movs	r1, #32
     d30:	4803      	ldr	r0, [pc, #12]	; (d40 <z_arm_interrupt_init+0x14>)
     d32:	18c2      	adds	r2, r0, r3
     d34:	3301      	adds	r3, #1
     d36:	2b45      	cmp	r3, #69	; 0x45
     d38:	f882 1300 	strb.w	r1, [r2, #768]	; 0x300
     d3c:	d1f9      	bne.n	d32 <z_arm_interrupt_init+0x6>
     d3e:	4770      	bx	lr
     d40:	e000e100 	.word	0xe000e100

00000d44 <_isr_wrapper>:
     d44:	b508      	push	{r3, lr}
     d46:	f3ef 8305 	mrs	r3, IPSR
     d4a:	4a06      	ldr	r2, [pc, #24]	; (d64 <_isr_wrapper+0x20>)
     d4c:	3b10      	subs	r3, #16
     d4e:	eb02 01c3 	add.w	r1, r2, r3, lsl #3
     d52:	f852 0033 	ldr.w	r0, [r2, r3, lsl #3]
     d56:	6849      	ldr	r1, [r1, #4]
     d58:	4788      	blx	r1
     d5a:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
     d5e:	f7ff bd53 	b.w	808 <z_arm_exc_exit>
     d62:	bf00      	nop
     d64:	00004d70 	.word	0x00004d70

00000d68 <z_arm_configure_static_mpu_regions>:
     d68:	b51f      	push	{r0, r1, r2, r3, r4, lr}
     d6a:	4c09      	ldr	r4, [pc, #36]	; (d90 <z_arm_configure_static_mpu_regions+0x28>)
     d6c:	4a09      	ldr	r2, [pc, #36]	; (d94 <z_arm_configure_static_mpu_regions+0x2c>)
     d6e:	4623      	mov	r3, r4
     d70:	2101      	movs	r1, #1
     d72:	4809      	ldr	r0, [pc, #36]	; (d98 <z_arm_configure_static_mpu_regions+0x30>)
     d74:	f000 f8fa 	bl	f6c <arm_core_mpu_configure_static_mpu_regions>
     d78:	2300      	movs	r3, #0
     d7a:	9303      	str	r3, [sp, #12]
     d7c:	4b07      	ldr	r3, [pc, #28]	; (d9c <z_arm_configure_static_mpu_regions+0x34>)
     d7e:	2101      	movs	r1, #1
     d80:	1ae4      	subs	r4, r4, r3
     d82:	a801      	add	r0, sp, #4
     d84:	9301      	str	r3, [sp, #4]
     d86:	9402      	str	r4, [sp, #8]
     d88:	f000 f8fa 	bl	f80 <arm_core_mpu_mark_areas_for_dynamic_regions>
     d8c:	b004      	add	sp, #16
     d8e:	bd10      	pop	{r4, pc}
     d90:	20070000 	.word	0x20070000
     d94:	20000000 	.word	0x20000000
     d98:	00004fb8 	.word	0x00004fb8
     d9c:	200000b4 	.word	0x200000b4

00000da0 <region_init>:
     da0:	b510      	push	{r4, lr}
     da2:	7a0c      	ldrb	r4, [r1, #8]
     da4:	680b      	ldr	r3, [r1, #0]
     da6:	f004 021f 	and.w	r2, r4, #31
     daa:	f023 031f 	bic.w	r3, r3, #31
     dae:	431a      	orrs	r2, r3
     db0:	68cb      	ldr	r3, [r1, #12]
     db2:	0964      	lsrs	r4, r4, #5
     db4:	f023 031f 	bic.w	r3, r3, #31
     db8:	4905      	ldr	r1, [pc, #20]	; (dd0 <region_init+0x30>)
     dba:	ea43 0344 	orr.w	r3, r3, r4, lsl #1
     dbe:	f043 0301 	orr.w	r3, r3, #1
     dc2:	f8c1 0098 	str.w	r0, [r1, #152]	; 0x98
     dc6:	f8c1 209c 	str.w	r2, [r1, #156]	; 0x9c
     dca:	f8c1 30a0 	str.w	r3, [r1, #160]	; 0xa0
     dce:	bd10      	pop	{r4, pc}
     dd0:	e000ed00 	.word	0xe000ed00

00000dd4 <region_allocate_and_init>:
     dd4:	b510      	push	{r4, lr}
     dd6:	4b07      	ldr	r3, [pc, #28]	; (df4 <region_allocate_and_init+0x20>)
     dd8:	f8d3 3090 	ldr.w	r3, [r3, #144]	; 0x90
     ddc:	f3c3 2307 	ubfx	r3, r3, #8, #8
     de0:	3b01      	subs	r3, #1
     de2:	4298      	cmp	r0, r3
     de4:	d802      	bhi.n	dec <region_allocate_and_init+0x18>
     de6:	f7ff ffdb 	bl	da0 <region_init>
     dea:	bd10      	pop	{r4, pc}
     dec:	f06f 0015 	mvn.w	r0, #21
     df0:	e7fb      	b.n	dea <region_allocate_and_init+0x16>
     df2:	bf00      	nop
     df4:	e000ed00 	.word	0xe000ed00

00000df8 <mpu_configure_regions_and_partition.constprop.0>:
     df8:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
     dfc:	460f      	mov	r7, r1
     dfe:	4614      	mov	r4, r2
     e00:	4606      	mov	r6, r0
     e02:	f04f 0800 	mov.w	r8, #0
     e06:	4d4d      	ldr	r5, [pc, #308]	; (f3c <mpu_configure_regions_and_partition.constprop.0+0x144>)
     e08:	b085      	sub	sp, #20
     e0a:	45b8      	cmp	r8, r7
     e0c:	f280 8092 	bge.w	f34 <mpu_configure_regions_and_partition.constprop.0+0x13c>
     e10:	f8d6 9004 	ldr.w	r9, [r6, #4]
     e14:	f1b9 0f00 	cmp.w	r9, #0
     e18:	d036      	beq.n	e88 <mpu_configure_regions_and_partition.constprop.0+0x90>
     e1a:	f1b9 0f1f 	cmp.w	r9, #31
     e1e:	f240 8087 	bls.w	f30 <mpu_configure_regions_and_partition.constprop.0+0x138>
     e22:	f019 0f1f 	tst.w	r9, #31
     e26:	f040 8083 	bne.w	f30 <mpu_configure_regions_and_partition.constprop.0+0x138>
     e2a:	f8d6 a000 	ldr.w	sl, [r6]
     e2e:	f01a 0f1f 	tst.w	sl, #31
     e32:	d17d      	bne.n	f30 <mpu_configure_regions_and_partition.constprop.0+0x138>
     e34:	4650      	mov	r0, sl
     e36:	f003 fb05 	bl	4444 <arm_cmse_mpu_region_get>
     e3a:	4683      	mov	fp, r0
     e3c:	eb09 000a 	add.w	r0, r9, sl
     e40:	3801      	subs	r0, #1
     e42:	f003 faff 	bl	4444 <arm_cmse_mpu_region_get>
     e46:	4583      	cmp	fp, r0
     e48:	d172      	bne.n	f30 <mpu_configure_regions_and_partition.constprop.0+0x138>
     e4a:	f11b 0f16 	cmn.w	fp, #22
     e4e:	d06f      	beq.n	f30 <mpu_configure_regions_and_partition.constprop.0+0x138>
     e50:	455c      	cmp	r4, fp
     e52:	dd6d      	ble.n	f30 <mpu_configure_regions_and_partition.constprop.0+0x138>
     e54:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     e58:	f8d5 109c 	ldr.w	r1, [r5, #156]	; 0x9c
     e5c:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     e60:	f8d5 30a0 	ldr.w	r3, [r5, #160]	; 0xa0
     e64:	f021 011f 	bic.w	r1, r1, #31
     e68:	f043 0a1f 	orr.w	sl, r3, #31
     e6c:	e9d6 3200 	ldrd	r3, r2, [r6]
     e70:	441a      	add	r2, r3
     e72:	4299      	cmp	r1, r3
     e74:	f102 39ff 	add.w	r9, r2, #4294967295	; 0xffffffff
     e78:	d11e      	bne.n	eb8 <mpu_configure_regions_and_partition.constprop.0+0xc0>
     e7a:	45ca      	cmp	sl, r9
     e7c:	d108      	bne.n	e90 <mpu_configure_regions_and_partition.constprop.0+0x98>
     e7e:	4631      	mov	r1, r6
     e80:	fa5f f08b 	uxtb.w	r0, fp
     e84:	f003 fae7 	bl	4456 <mpu_configure_region>
     e88:	f108 0801 	add.w	r8, r8, #1
     e8c:	360c      	adds	r6, #12
     e8e:	e7bc      	b.n	e0a <mpu_configure_regions_and_partition.constprop.0+0x12>
     e90:	4631      	mov	r1, r6
     e92:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     e96:	f8d5 309c 	ldr.w	r3, [r5, #156]	; 0x9c
     e9a:	f022 021f 	bic.w	r2, r2, #31
     e9e:	f003 031f 	and.w	r3, r3, #31
     ea2:	4313      	orrs	r3, r2
     ea4:	f8c5 309c 	str.w	r3, [r5, #156]	; 0x9c
     ea8:	b2e0      	uxtb	r0, r4
     eaa:	f003 fad4 	bl	4456 <mpu_configure_region>
     eae:	f110 0f16 	cmn.w	r0, #22
     eb2:	d03d      	beq.n	f30 <mpu_configure_regions_and_partition.constprop.0+0x138>
     eb4:	1c44      	adds	r4, r0, #1
     eb6:	e7e7      	b.n	e88 <mpu_configure_regions_and_partition.constprop.0+0x90>
     eb8:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     ebc:	f8d5 20a0 	ldr.w	r2, [r5, #160]	; 0xa0
     ec0:	3b01      	subs	r3, #1
     ec2:	f023 031f 	bic.w	r3, r3, #31
     ec6:	f002 021f 	and.w	r2, r2, #31
     eca:	4313      	orrs	r3, r2
     ecc:	45ca      	cmp	sl, r9
     ece:	4631      	mov	r1, r6
     ed0:	b2e0      	uxtb	r0, r4
     ed2:	f8c5 30a0 	str.w	r3, [r5, #160]	; 0xa0
     ed6:	d0e8      	beq.n	eaa <mpu_configure_regions_and_partition.constprop.0+0xb2>
     ed8:	f003 fabd 	bl	4456 <mpu_configure_region>
     edc:	f110 0f16 	cmn.w	r0, #22
     ee0:	d026      	beq.n	f30 <mpu_configure_regions_and_partition.constprop.0+0x138>
     ee2:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     ee6:	f8d5 209c 	ldr.w	r2, [r5, #156]	; 0x9c
     eea:	f89d 3008 	ldrb.w	r3, [sp, #8]
     eee:	f10a 3aff 	add.w	sl, sl, #4294967295	; 0xffffffff
     ef2:	f362 0304 	bfi	r3, r2, #0, #5
     ef6:	f88d 3008 	strb.w	r3, [sp, #8]
     efa:	f8d5 30a0 	ldr.w	r3, [r5, #160]	; 0xa0
     efe:	f89d 2008 	ldrb.w	r2, [sp, #8]
     f02:	085b      	lsrs	r3, r3, #1
     f04:	f363 1247 	bfi	r2, r3, #5, #3
     f08:	f88d 2008 	strb.w	r2, [sp, #8]
     f0c:	e9d6 3200 	ldrd	r3, r2, [r6]
     f10:	4413      	add	r3, r2
     f12:	9300      	str	r3, [sp, #0]
     f14:	f023 031f 	bic.w	r3, r3, #31
     f18:	4453      	add	r3, sl
     f1a:	eba3 0309 	sub.w	r3, r3, r9
     f1e:	3001      	adds	r0, #1
     f20:	f023 031f 	bic.w	r3, r3, #31
     f24:	4669      	mov	r1, sp
     f26:	b2c0      	uxtb	r0, r0
     f28:	9303      	str	r3, [sp, #12]
     f2a:	f7ff ff53 	bl	dd4 <region_allocate_and_init>
     f2e:	e7be      	b.n	eae <mpu_configure_regions_and_partition.constprop.0+0xb6>
     f30:	f06f 0415 	mvn.w	r4, #21
     f34:	4620      	mov	r0, r4
     f36:	b005      	add	sp, #20
     f38:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
     f3c:	e000ed00 	.word	0xe000ed00

00000f40 <arm_core_mpu_enable>:
     f40:	2205      	movs	r2, #5
     f42:	4b04      	ldr	r3, [pc, #16]	; (f54 <arm_core_mpu_enable+0x14>)
     f44:	f8c3 2094 	str.w	r2, [r3, #148]	; 0x94
     f48:	f3bf 8f4f 	dsb	sy
     f4c:	f3bf 8f6f 	isb	sy
     f50:	4770      	bx	lr
     f52:	bf00      	nop
     f54:	e000ed00 	.word	0xe000ed00

00000f58 <arm_core_mpu_disable>:
     f58:	f3bf 8f5f 	dmb	sy
     f5c:	2200      	movs	r2, #0
     f5e:	4b02      	ldr	r3, [pc, #8]	; (f68 <arm_core_mpu_disable+0x10>)
     f60:	f8c3 2094 	str.w	r2, [r3, #148]	; 0x94
     f64:	4770      	bx	lr
     f66:	bf00      	nop
     f68:	e000ed00 	.word	0xe000ed00

00000f6c <arm_core_mpu_configure_static_mpu_regions>:
     f6c:	b510      	push	{r4, lr}
     f6e:	4c03      	ldr	r4, [pc, #12]	; (f7c <arm_core_mpu_configure_static_mpu_regions+0x10>)
     f70:	7822      	ldrb	r2, [r4, #0]
     f72:	f7ff ff41 	bl	df8 <mpu_configure_regions_and_partition.constprop.0>
     f76:	7020      	strb	r0, [r4, #0]
     f78:	bd10      	pop	{r4, pc}
     f7a:	bf00      	nop
     f7c:	20000408 	.word	0x20000408

00000f80 <arm_core_mpu_mark_areas_for_dynamic_regions>:
     f80:	e92d 4ff7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
     f84:	4d29      	ldr	r5, [pc, #164]	; (102c <arm_core_mpu_mark_areas_for_dynamic_regions+0xac>)
     f86:	468a      	mov	sl, r1
     f88:	4606      	mov	r6, r0
     f8a:	f04f 0800 	mov.w	r8, #0
     f8e:	46ab      	mov	fp, r5
     f90:	4f27      	ldr	r7, [pc, #156]	; (1030 <arm_core_mpu_mark_areas_for_dynamic_regions+0xb0>)
     f92:	45d0      	cmp	r8, sl
     f94:	da1b      	bge.n	fce <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
     f96:	f8d6 9004 	ldr.w	r9, [r6, #4]
     f9a:	f1b9 0f00 	cmp.w	r9, #0
     f9e:	d03f      	beq.n	1020 <arm_core_mpu_mark_areas_for_dynamic_regions+0xa0>
     fa0:	6831      	ldr	r1, [r6, #0]
     fa2:	4608      	mov	r0, r1
     fa4:	9101      	str	r1, [sp, #4]
     fa6:	f003 fa4d 	bl	4444 <arm_cmse_mpu_region_get>
     faa:	9901      	ldr	r1, [sp, #4]
     fac:	4604      	mov	r4, r0
     fae:	eb09 0001 	add.w	r0, r9, r1
     fb2:	3801      	subs	r0, #1
     fb4:	f003 fa46 	bl	4444 <arm_cmse_mpu_region_get>
     fb8:	4284      	cmp	r4, r0
     fba:	f04f 0214 	mov.w	r2, #20
     fbe:	4b1d      	ldr	r3, [pc, #116]	; (1034 <arm_core_mpu_mark_areas_for_dynamic_regions+0xb4>)
     fc0:	d008      	beq.n	fd4 <arm_core_mpu_mark_areas_for_dynamic_regions+0x54>
     fc2:	fb02 f308 	mul.w	r3, r2, r8
     fc6:	f06f 0215 	mvn.w	r2, #21
     fca:	f84b 2003 	str.w	r2, [fp, r3]
     fce:	b003      	add	sp, #12
     fd0:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
     fd4:	f114 0f16 	cmn.w	r4, #22
     fd8:	602c      	str	r4, [r5, #0]
     fda:	d0f8      	beq.n	fce <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
     fdc:	7819      	ldrb	r1, [r3, #0]
     fde:	42a1      	cmp	r1, r4
     fe0:	ddf5      	ble.n	fce <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
     fe2:	fb02 b008 	mla	r0, r2, r8, fp
     fe6:	f8c7 4098 	str.w	r4, [r7, #152]	; 0x98
     fea:	f8c7 4098 	str.w	r4, [r7, #152]	; 0x98
     fee:	f8d7 409c 	ldr.w	r4, [r7, #156]	; 0x9c
     ff2:	f100 0108 	add.w	r1, r0, #8
     ff6:	7b00      	ldrb	r0, [r0, #12]
     ff8:	f364 0004 	bfi	r0, r4, #0, #5
     ffc:	7108      	strb	r0, [r1, #4]
     ffe:	f8d7 00a0 	ldr.w	r0, [r7, #160]	; 0xa0
    1002:	790c      	ldrb	r4, [r1, #4]
    1004:	0840      	lsrs	r0, r0, #1
    1006:	f360 1447 	bfi	r4, r0, #5, #3
    100a:	710c      	strb	r4, [r1, #4]
    100c:	f8d7 109c 	ldr.w	r1, [r7, #156]	; 0x9c
    1010:	f021 011f 	bic.w	r1, r1, #31
    1014:	6069      	str	r1, [r5, #4]
    1016:	f8d7 10a0 	ldr.w	r1, [r7, #160]	; 0xa0
    101a:	f021 011f 	bic.w	r1, r1, #31
    101e:	6129      	str	r1, [r5, #16]
    1020:	f108 0801 	add.w	r8, r8, #1
    1024:	3514      	adds	r5, #20
    1026:	360c      	adds	r6, #12
    1028:	e7b3      	b.n	f92 <arm_core_mpu_mark_areas_for_dynamic_regions+0x12>
    102a:	bf00      	nop
    102c:	20000294 	.word	0x20000294
    1030:	e000ed00 	.word	0xe000ed00
    1034:	20000408 	.word	0x20000408

00001038 <z_arm_mpu_init>:
    1038:	b5f0      	push	{r4, r5, r6, r7, lr}
    103a:	4941      	ldr	r1, [pc, #260]	; (1140 <z_arm_mpu_init+0x108>)
    103c:	4c41      	ldr	r4, [pc, #260]	; (1144 <z_arm_mpu_init+0x10c>)
    103e:	f8d1 3090 	ldr.w	r3, [r1, #144]	; 0x90
    1042:	6825      	ldr	r5, [r4, #0]
    1044:	f3c3 2307 	ubfx	r3, r3, #8, #8
    1048:	429d      	cmp	r5, r3
    104a:	b087      	sub	sp, #28
    104c:	d875      	bhi.n	113a <z_arm_mpu_init+0x102>
    104e:	2000      	movs	r0, #0
    1050:	f7ff ff82 	bl	f58 <arm_core_mpu_disable>
    1054:	4b3c      	ldr	r3, [pc, #240]	; (1148 <z_arm_mpu_init+0x110>)
    1056:	f8c1 30c0 	str.w	r3, [r1, #192]	; 0xc0
    105a:	4285      	cmp	r5, r0
    105c:	d116      	bne.n	108c <z_arm_mpu_init+0x54>
    105e:	4c3b      	ldr	r4, [pc, #236]	; (114c <z_arm_mpu_init+0x114>)
    1060:	a801      	add	r0, sp, #4
    1062:	7025      	strb	r5, [r4, #0]
    1064:	f7ff fba6 	bl	7b4 <mem_attr_get_regions>
    1068:	2500      	movs	r5, #0
    106a:	4606      	mov	r6, r0
    106c:	4f38      	ldr	r7, [pc, #224]	; (1150 <_image_ram_size>)
    106e:	42ae      	cmp	r6, r5
    1070:	d113      	bne.n	109a <z_arm_mpu_init+0x62>
    1072:	2000      	movs	r0, #0
    1074:	7823      	ldrb	r3, [r4, #0]
    1076:	4932      	ldr	r1, [pc, #200]	; (1140 <z_arm_mpu_init+0x108>)
    1078:	f8d1 2090 	ldr.w	r2, [r1, #144]	; 0x90
    107c:	f3c2 2207 	ubfx	r2, r2, #8, #8
    1080:	4293      	cmp	r3, r2
    1082:	db54      	blt.n	112e <z_arm_mpu_init+0xf6>
    1084:	f7ff ff5c 	bl	f40 <arm_core_mpu_enable>
    1088:	2000      	movs	r0, #0
    108a:	e02f      	b.n	10ec <z_arm_mpu_init+0xb4>
    108c:	6861      	ldr	r1, [r4, #4]
    108e:	eb01 1100 	add.w	r1, r1, r0, lsl #4
    1092:	f7ff fe85 	bl	da0 <region_init>
    1096:	3001      	adds	r0, #1
    1098:	e7df      	b.n	105a <z_arm_mpu_init+0x22>
    109a:	9901      	ldr	r1, [sp, #4]
    109c:	0128      	lsls	r0, r5, #4
    109e:	eb01 1305 	add.w	r3, r1, r5, lsl #4
    10a2:	68da      	ldr	r2, [r3, #12]
    10a4:	403a      	ands	r2, r7
    10a6:	f5b2 1f00 	cmp.w	r2, #2097152	; 0x200000
    10aa:	d021      	beq.n	10f0 <z_arm_mpu_init+0xb8>
    10ac:	f5b2 0f80 	cmp.w	r2, #4194304	; 0x400000
    10b0:	d02b      	beq.n	110a <z_arm_mpu_init+0xd2>
    10b2:	f5b2 1f80 	cmp.w	r2, #1048576	; 0x100000
    10b6:	d138      	bne.n	112a <z_arm_mpu_init+0xf2>
    10b8:	685a      	ldr	r2, [r3, #4]
    10ba:	689b      	ldr	r3, [r3, #8]
    10bc:	5809      	ldr	r1, [r1, r0]
    10be:	3b01      	subs	r3, #1
    10c0:	f022 001f 	bic.w	r0, r2, #31
    10c4:	4403      	add	r3, r0
    10c6:	2001      	movs	r0, #1
    10c8:	4684      	mov	ip, r0
    10ca:	f023 031f 	bic.w	r3, r3, #31
    10ce:	ea40 104c 	orr.w	r0, r0, ip, lsl #5
    10d2:	e9cd 2102 	strd	r2, r1, [sp, #8]
    10d6:	f88d 0010 	strb.w	r0, [sp, #16]
    10da:	a902      	add	r1, sp, #8
    10dc:	7820      	ldrb	r0, [r4, #0]
    10de:	9305      	str	r3, [sp, #20]
    10e0:	f7ff fe78 	bl	dd4 <region_allocate_and_init>
    10e4:	2800      	cmp	r0, #0
    10e6:	da1d      	bge.n	1124 <z_arm_mpu_init+0xec>
    10e8:	f06f 0015 	mvn.w	r0, #21
    10ec:	b007      	add	sp, #28
    10ee:	bdf0      	pop	{r4, r5, r6, r7, pc}
    10f0:	685a      	ldr	r2, [r3, #4]
    10f2:	689b      	ldr	r3, [r3, #8]
    10f4:	5809      	ldr	r1, [r1, r0]
    10f6:	3b01      	subs	r3, #1
    10f8:	f022 001f 	bic.w	r0, r2, #31
    10fc:	4403      	add	r3, r0
    10fe:	f04f 0c02 	mov.w	ip, #2
    1102:	2001      	movs	r0, #1
    1104:	f023 031f 	bic.w	r3, r3, #31
    1108:	e7e1      	b.n	10ce <z_arm_mpu_init+0x96>
    110a:	685a      	ldr	r2, [r3, #4]
    110c:	689b      	ldr	r3, [r3, #8]
    110e:	5809      	ldr	r1, [r1, r0]
    1110:	3b01      	subs	r3, #1
    1112:	f022 001f 	bic.w	r0, r2, #31
    1116:	4403      	add	r3, r0
    1118:	f04f 0c00 	mov.w	ip, #0
    111c:	2006      	movs	r0, #6
    111e:	f023 031f 	bic.w	r3, r3, #31
    1122:	e7d4      	b.n	10ce <z_arm_mpu_init+0x96>
    1124:	7823      	ldrb	r3, [r4, #0]
    1126:	3301      	adds	r3, #1
    1128:	7023      	strb	r3, [r4, #0]
    112a:	3501      	adds	r5, #1
    112c:	e79f      	b.n	106e <z_arm_mpu_init+0x36>
    112e:	f8c1 3098 	str.w	r3, [r1, #152]	; 0x98
    1132:	f8c1 00a0 	str.w	r0, [r1, #160]	; 0xa0
    1136:	3301      	adds	r3, #1
    1138:	e79e      	b.n	1078 <z_arm_mpu_init+0x40>
    113a:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    113e:	e7d5      	b.n	10ec <z_arm_mpu_init+0xb4>
    1140:	e000ed00 	.word	0xe000ed00
    1144:	00004fc4 	.word	0x00004fc4
    1148:	0044ffaa 	.word	0x0044ffaa
    114c:	20000408 	.word	0x20000408
    1150:	fff00000 	.word	0xfff00000

00001154 <z_impl_zephyr_fputc>:
    1154:	b508      	push	{r3, lr}
    1156:	4b02      	ldr	r3, [pc, #8]	; (1160 <z_impl_zephyr_fputc+0xc>)
    1158:	681b      	ldr	r3, [r3, #0]
    115a:	4798      	blx	r3
    115c:	2000      	movs	r0, #0
    115e:	bd08      	pop	{r3, pc}
    1160:	200002a8 	.word	0x200002a8

00001164 <__stdout_hook_install>:
    1164:	4b03      	ldr	r3, [pc, #12]	; (1174 <__stdout_hook_install+0x10>)
    1166:	4a04      	ldr	r2, [pc, #16]	; (1178 <__stdout_hook_install+0x14>)
    1168:	6018      	str	r0, [r3, #0]
    116a:	7893      	ldrb	r3, [r2, #2]
    116c:	f043 0302 	orr.w	r3, r3, #2
    1170:	7093      	strb	r3, [r2, #2]
    1172:	4770      	bx	lr
    1174:	200002a8 	.word	0x200002a8
    1178:	20000008 	.word	0x20000008

0000117c <malloc_prepare>:
    117c:	b508      	push	{r3, lr}
    117e:	4906      	ldr	r1, [pc, #24]	; (1198 <malloc_prepare+0x1c>)
    1180:	4806      	ldr	r0, [pc, #24]	; (119c <malloc_prepare+0x20>)
    1182:	f021 0107 	bic.w	r1, r1, #7
    1186:	f1c1 5200 	rsb	r2, r1, #536870912	; 0x20000000
    118a:	f502 22e0 	add.w	r2, r2, #458752	; 0x70000
    118e:	f002 ffc5 	bl	411c <sys_heap_init>
    1192:	2000      	movs	r0, #0
    1194:	bd08      	pop	{r3, pc}
    1196:	bf00      	nop
    1198:	20001157 	.word	0x20001157
    119c:	200002ac 	.word	0x200002ac

000011a0 <nrf_gpio_pin_control_select>:
    11a0:	f000 021f 	and.w	r2, r0, #31
    11a4:	0940      	lsrs	r0, r0, #5
    11a6:	d00d      	beq.n	11c4 <nrf_gpio_pin_control_select+0x24>
    11a8:	2801      	cmp	r0, #1
    11aa:	d10d      	bne.n	11c8 <nrf_gpio_pin_control_select+0x28>
    11ac:	4b09      	ldr	r3, [pc, #36]	; (11d4 <nrf_gpio_pin_control_select+0x34>)
    11ae:	eb03 0382 	add.w	r3, r3, r2, lsl #2
    11b2:	f8d3 2200 	ldr.w	r2, [r3, #512]	; 0x200
    11b6:	f022 42e0 	bic.w	r2, r2, #1879048192	; 0x70000000
    11ba:	ea42 7101 	orr.w	r1, r2, r1, lsl #28
    11be:	f8c3 1200 	str.w	r1, [r3, #512]	; 0x200
    11c2:	4770      	bx	lr
    11c4:	4b04      	ldr	r3, [pc, #16]	; (11d8 <nrf_gpio_pin_control_select+0x38>)
    11c6:	e7f2      	b.n	11ae <nrf_gpio_pin_control_select+0xe>
    11c8:	2300      	movs	r3, #0
    11ca:	3280      	adds	r2, #128	; 0x80
    11cc:	f853 3022 	ldr.w	r3, [r3, r2, lsl #2]
    11d0:	deff      	udf	#255	; 0xff
    11d2:	bf00      	nop
    11d4:	50842800 	.word	0x50842800
    11d8:	50842500 	.word	0x50842500

000011dc <nordicsemi_nrf53_init>:
    11dc:	b538      	push	{r3, r4, r5, lr}
    11de:	2401      	movs	r4, #1
    11e0:	4b13      	ldr	r3, [pc, #76]	; (1230 <nordicsemi_nrf53_init+0x54>)
    11e2:	4d14      	ldr	r5, [pc, #80]	; (1234 <nordicsemi_nrf53_init+0x58>)
    11e4:	f8c3 4500 	str.w	r4, [r3, #1280]	; 0x500
    11e8:	2302      	movs	r3, #2
    11ea:	2103      	movs	r1, #3
    11ec:	f8c5 36d0 	str.w	r3, [r5, #1744]	; 0x6d0
    11f0:	2000      	movs	r0, #0
    11f2:	f7ff ffd5 	bl	11a0 <nrf_gpio_pin_control_select>
    11f6:	4620      	mov	r0, r4
    11f8:	2103      	movs	r1, #3
    11fa:	f7ff ffd1 	bl	11a0 <nrf_gpio_pin_control_select>
    11fe:	f8c5 4704 	str.w	r4, [r5, #1796]	; 0x704
    1202:	4621      	mov	r1, r4
    1204:	f8c5 4904 	str.w	r4, [r5, #2308]	; 0x904
    1208:	2021      	movs	r0, #33	; 0x21
    120a:	f8c5 4b00 	str.w	r4, [r5, #2816]	; 0xb00
    120e:	f7ff ffc7 	bl	11a0 <nrf_gpio_pin_control_select>
    1212:	4621      	mov	r1, r4
    1214:	2020      	movs	r0, #32
    1216:	f7ff ffc3 	bl	11a0 <nrf_gpio_pin_control_select>
    121a:	4621      	mov	r1, r4
    121c:	200b      	movs	r0, #11
    121e:	f7ff ffbf 	bl	11a0 <nrf_gpio_pin_control_select>
    1222:	4621      	mov	r1, r4
    1224:	200a      	movs	r0, #10
    1226:	f7ff ffbb 	bl	11a0 <nrf_gpio_pin_control_select>
    122a:	2000      	movs	r0, #0
    122c:	bd38      	pop	{r3, r4, r5, pc}
    122e:	bf00      	nop
    1230:	50001000 	.word	0x50001000
    1234:	50004000 	.word	0x50004000

00001238 <rtc_pretick_init>:
    1238:	b507      	push	{r0, r1, r2, lr}
    123a:	f10d 0007 	add.w	r0, sp, #7
    123e:	f003 fa87 	bl	4750 <nrfx_gppi_channel_alloc>
    1242:	4b11      	ldr	r3, [pc, #68]	; (1288 <rtc_pretick_init+0x50>)
    1244:	4298      	cmp	r0, r3
    1246:	d11c      	bne.n	1282 <rtc_pretick_init+0x4a>
    1248:	f44f 6280 	mov.w	r2, #1024	; 0x400
    124c:	4b0f      	ldr	r3, [pc, #60]	; (128c <rtc_pretick_init+0x54>)
    124e:	4910      	ldr	r1, [pc, #64]	; (1290 <rtc_pretick_init+0x58>)
    1250:	f8c3 25b8 	str.w	r2, [r3, #1464]	; 0x5b8
    1254:	f44f 6200 	mov.w	r2, #2048	; 0x800
    1258:	f8c3 253c 	str.w	r2, [r3, #1340]	; 0x53c
    125c:	f89d 0007 	ldrb.w	r0, [sp, #7]
    1260:	f003 fa6a 	bl	4738 <nrfx_gppi_task_endpoint_setup>
    1264:	490b      	ldr	r1, [pc, #44]	; (1294 <rtc_pretick_init+0x5c>)
    1266:	f89d 0007 	ldrb.w	r0, [sp, #7]
    126a:	f003 fa60 	bl	472e <nrfx_gppi_event_endpoint_setup>
    126e:	2001      	movs	r0, #1
    1270:	f89d 3007 	ldrb.w	r3, [sp, #7]
    1274:	4098      	lsls	r0, r3
    1276:	f001 f8d7 	bl	2428 <nrfx_gppi_channels_enable>
    127a:	2000      	movs	r0, #0
    127c:	b003      	add	sp, #12
    127e:	f85d fb04 	ldr.w	pc, [sp], #4
    1282:	f06f 000b 	mvn.w	r0, #11
    1286:	e7f9      	b.n	127c <rtc_pretick_init+0x44>
    1288:	0bad0000 	.word	0x0bad0000
    128c:	5002a000 	.word	0x5002a000
    1290:	5002a02c 	.word	0x5002a02c
    1294:	5002a128 	.word	0x5002a128

00001298 <z_arm_on_enter_cpu_idle>:
    1298:	2305      	movs	r3, #5
    129a:	b570      	push	{r4, r5, r6, lr}
    129c:	4d14      	ldr	r5, [pc, #80]	; (12f0 <z_arm_on_enter_cpu_idle+0x58>)
    129e:	4e15      	ldr	r6, [pc, #84]	; (12f4 <z_arm_on_enter_cpu_idle+0x5c>)
    12a0:	782c      	ldrb	r4, [r5, #0]
    12a2:	3401      	adds	r4, #1
    12a4:	fbb4 f3f3 	udiv	r3, r4, r3
    12a8:	eb03 0383 	add.w	r3, r3, r3, lsl #2
    12ac:	1ae4      	subs	r4, r4, r3
    12ae:	f003 fa37 	bl	4720 <sys_clock_cycle_get_32>
    12b2:	4a11      	ldr	r2, [pc, #68]	; (12f8 <z_arm_on_enter_cpu_idle+0x60>)
    12b4:	7813      	ldrb	r3, [r2, #0]
    12b6:	b123      	cbz	r3, 12c2 <z_arm_on_enter_cpu_idle+0x2a>
    12b8:	f856 3024 	ldr.w	r3, [r6, r4, lsl #2]
    12bc:	1ac0      	subs	r0, r0, r3
    12be:	2807      	cmp	r0, #7
    12c0:	d914      	bls.n	12ec <z_arm_on_enter_cpu_idle+0x54>
    12c2:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    12c6:	f8d3 1114 	ldr.w	r1, [r3, #276]	; 0x114
    12ca:	b141      	cbz	r1, 12de <z_arm_on_enter_cpu_idle+0x46>
    12cc:	2100      	movs	r1, #0
    12ce:	f8c3 1114 	str.w	r1, [r3, #276]	; 0x114
    12d2:	f8d3 3114 	ldr.w	r3, [r3, #276]	; 0x114
    12d6:	702c      	strb	r4, [r5, #0]
    12d8:	b90c      	cbnz	r4, 12de <z_arm_on_enter_cpu_idle+0x46>
    12da:	2301      	movs	r3, #1
    12dc:	7013      	strb	r3, [r2, #0]
    12de:	782c      	ldrb	r4, [r5, #0]
    12e0:	f003 fa1e 	bl	4720 <sys_clock_cycle_get_32>
    12e4:	f846 0024 	str.w	r0, [r6, r4, lsl #2]
    12e8:	2001      	movs	r0, #1
    12ea:	bd70      	pop	{r4, r5, r6, pc}
    12ec:	2000      	movs	r0, #0
    12ee:	e7fc      	b.n	12ea <z_arm_on_enter_cpu_idle+0x52>
    12f0:	2000040a 	.word	0x2000040a
    12f4:	200002b8 	.word	0x200002b8
    12f8:	20000409 	.word	0x20000409

000012fc <arch_busy_wait>:
    12fc:	b148      	cbz	r0, 1312 <arch_busy_wait+0x16>
    12fe:	4b05      	ldr	r3, [pc, #20]	; (1314 <arch_busy_wait+0x18>)
    1300:	4a05      	ldr	r2, [pc, #20]	; (1318 <arch_busy_wait+0x1c>)
    1302:	681b      	ldr	r3, [r3, #0]
    1304:	fbb3 f3f2 	udiv	r3, r3, r2
    1308:	4358      	muls	r0, r3
    130a:	4b04      	ldr	r3, [pc, #16]	; (131c <arch_busy_wait+0x20>)
    130c:	f043 0301 	orr.w	r3, r3, #1
    1310:	4718      	bx	r3
    1312:	4770      	bx	lr
    1314:	20000018 	.word	0x20000018
    1318:	000f4240 	.word	0x000f4240
    131c:	00004fa0 	.word	0x00004fa0

00001320 <nrf53_cpunet_mgmt_init>:
    1320:	4901      	ldr	r1, [pc, #4]	; (1328 <nrf53_cpunet_mgmt_init+0x8>)
    1322:	4802      	ldr	r0, [pc, #8]	; (132c <nrf53_cpunet_mgmt_init+0xc>)
    1324:	f002 bfb0 	b.w	4288 <onoff_manager_init>
    1328:	00004ff0 	.word	0x00004ff0
    132c:	200002cc 	.word	0x200002cc

00001330 <onoff_start>:
    1330:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    1334:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    1338:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    133c:	4606      	mov	r6, r0
    133e:	2a07      	cmp	r2, #7
    1340:	460d      	mov	r5, r1
    1342:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    1346:	d120      	bne.n	138a <onoff_start+0x5a>
    1348:	3b02      	subs	r3, #2
    134a:	2b03      	cmp	r3, #3
    134c:	d802      	bhi.n	1354 <onoff_start+0x24>
    134e:	4a12      	ldr	r2, [pc, #72]	; (1398 <onoff_start+0x68>)
    1350:	5cd3      	ldrb	r3, [r2, r3]
    1352:	b1d3      	cbz	r3, 138a <onoff_start+0x5a>
    1354:	f04f 2450 	mov.w	r4, #1342197760	; 0x50005000
    1358:	f04f 0801 	mov.w	r8, #1
    135c:	2700      	movs	r7, #0
    135e:	2005      	movs	r0, #5
    1360:	f8c4 8618 	str.w	r8, [r4, #1560]	; 0x618
    1364:	f8c4 7614 	str.w	r7, [r4, #1556]	; 0x614
    1368:	f003 f9df 	bl	472a <nrfx_busy_wait>
    136c:	4640      	mov	r0, r8
    136e:	f8c4 8614 	str.w	r8, [r4, #1556]	; 0x614
    1372:	f003 f9da 	bl	472a <nrfx_busy_wait>
    1376:	f8c4 7614 	str.w	r7, [r4, #1556]	; 0x614
    137a:	f8c4 7618 	str.w	r7, [r4, #1560]	; 0x618
    137e:	4630      	mov	r0, r6
    1380:	462b      	mov	r3, r5
    1382:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    1386:	2100      	movs	r1, #0
    1388:	4718      	bx	r3
    138a:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    138e:	2200      	movs	r2, #0
    1390:	f8c3 2614 	str.w	r2, [r3, #1556]	; 0x614
    1394:	e7f3      	b.n	137e <onoff_start+0x4e>
    1396:	bf00      	nop
    1398:	0000540a 	.word	0x0000540a

0000139c <onoff_stop>:
    139c:	4b08      	ldr	r3, [pc, #32]	; (13c0 <onoff_stop+0x24>)
    139e:	b570      	push	{r4, r5, r6, lr}
    13a0:	1ac3      	subs	r3, r0, r3
    13a2:	460d      	mov	r5, r1
    13a4:	4907      	ldr	r1, [pc, #28]	; (13c4 <onoff_stop+0x28>)
    13a6:	109b      	asrs	r3, r3, #2
    13a8:	4604      	mov	r4, r0
    13aa:	4359      	muls	r1, r3
    13ac:	2240      	movs	r2, #64	; 0x40
    13ae:	4806      	ldr	r0, [pc, #24]	; (13c8 <onoff_stop+0x2c>)
    13b0:	f003 f880 	bl	44b4 <stop>
    13b4:	462b      	mov	r3, r5
    13b6:	4601      	mov	r1, r0
    13b8:	4620      	mov	r0, r4
    13ba:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    13be:	4718      	bx	r3
    13c0:	200002fc 	.word	0x200002fc
    13c4:	b6db6db7 	.word	0xb6db6db7
    13c8:	00004d20 	.word	0x00004d20

000013cc <onoff_start>:
    13cc:	2340      	movs	r3, #64	; 0x40
    13ce:	b573      	push	{r0, r1, r4, r5, r6, lr}
    13d0:	4c0b      	ldr	r4, [pc, #44]	; (1400 <onoff_start+0x34>)
    13d2:	9300      	str	r3, [sp, #0]
    13d4:	1b04      	subs	r4, r0, r4
    13d6:	460b      	mov	r3, r1
    13d8:	460d      	mov	r5, r1
    13da:	490a      	ldr	r1, [pc, #40]	; (1404 <onoff_start+0x38>)
    13dc:	10a4      	asrs	r4, r4, #2
    13de:	4361      	muls	r1, r4
    13e0:	4606      	mov	r6, r0
    13e2:	4a09      	ldr	r2, [pc, #36]	; (1408 <onoff_start+0x3c>)
    13e4:	4809      	ldr	r0, [pc, #36]	; (140c <onoff_start+0x40>)
    13e6:	f003 f891 	bl	450c <async_start>
    13ea:	1e01      	subs	r1, r0, #0
    13ec:	da05      	bge.n	13fa <onoff_start+0x2e>
    13ee:	4630      	mov	r0, r6
    13f0:	462b      	mov	r3, r5
    13f2:	b002      	add	sp, #8
    13f4:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    13f8:	4718      	bx	r3
    13fa:	b002      	add	sp, #8
    13fc:	bd70      	pop	{r4, r5, r6, pc}
    13fe:	bf00      	nop
    1400:	200002fc 	.word	0x200002fc
    1404:	b6db6db7 	.word	0xb6db6db7
    1408:	00004577 	.word	0x00004577
    140c:	00004d20 	.word	0x00004d20

00001410 <generic_hfclk_stop>:
    1410:	b510      	push	{r4, lr}
    1412:	f3ef 8411 	mrs	r4, BASEPRI
    1416:	2320      	movs	r3, #32
    1418:	f383 8812 	msr	BASEPRI_MAX, r3
    141c:	f3bf 8f6f 	isb	sy
    1420:	4a07      	ldr	r2, [pc, #28]	; (1440 <generic_hfclk_stop+0x30>)
    1422:	6813      	ldr	r3, [r2, #0]
    1424:	f023 0102 	bic.w	r1, r3, #2
    1428:	07db      	lsls	r3, r3, #31
    142a:	6011      	str	r1, [r2, #0]
    142c:	d402      	bmi.n	1434 <generic_hfclk_stop+0x24>
    142e:	2001      	movs	r0, #1
    1430:	f003 fa41 	bl	48b6 <nrfx_clock_stop>
    1434:	f384 8811 	msr	BASEPRI, r4
    1438:	f3bf 8f6f 	isb	sy
    143c:	bd10      	pop	{r4, pc}
    143e:	bf00      	nop
    1440:	2000039c 	.word	0x2000039c

00001444 <clk_init>:
    1444:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    1448:	2200      	movs	r2, #0
    144a:	2101      	movs	r1, #1
    144c:	4606      	mov	r6, r0
    144e:	2005      	movs	r0, #5
    1450:	f7ff fbec 	bl	c2c <z_arm_irq_priority_set>
    1454:	4811      	ldr	r0, [pc, #68]	; (149c <clk_init+0x58>)
    1456:	f000 ffed 	bl	2434 <nrfx_clock_init>
    145a:	4b11      	ldr	r3, [pc, #68]	; (14a0 <clk_init+0x5c>)
    145c:	4298      	cmp	r0, r3
    145e:	d119      	bne.n	1494 <clk_init+0x50>
    1460:	f000 fff8 	bl	2454 <nrfx_clock_enable>
    1464:	2400      	movs	r4, #0
    1466:	f04f 091c 	mov.w	r9, #28
    146a:	270c      	movs	r7, #12
    146c:	f8df 8034 	ldr.w	r8, [pc, #52]	; 14a4 <clk_init+0x60>
    1470:	6935      	ldr	r5, [r6, #16]
    1472:	4641      	mov	r1, r8
    1474:	fb09 5004 	mla	r0, r9, r4, r5
    1478:	f002 ff06 	bl	4288 <onoff_manager_init>
    147c:	2800      	cmp	r0, #0
    147e:	db07      	blt.n	1490 <clk_init+0x4c>
    1480:	2301      	movs	r3, #1
    1482:	fb07 5504 	mla	r5, r7, r4, r5
    1486:	441c      	add	r4, r3
    1488:	2c04      	cmp	r4, #4
    148a:	67ab      	str	r3, [r5, #120]	; 0x78
    148c:	d1f0      	bne.n	1470 <clk_init+0x2c>
    148e:	2000      	movs	r0, #0
    1490:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
    1494:	f06f 0004 	mvn.w	r0, #4
    1498:	e7fa      	b.n	1490 <clk_init+0x4c>
    149a:	bf00      	nop
    149c:	000015a1 	.word	0x000015a1
    14a0:	0bad0000 	.word	0x0bad0000
    14a4:	00004ffc 	.word	0x00004ffc

000014a8 <api_blocking_start>:
    14a8:	b51f      	push	{r0, r1, r2, r3, r4, lr}
    14aa:	2200      	movs	r2, #0
    14ac:	2301      	movs	r3, #1
    14ae:	e9cd 2302 	strd	r2, r3, [sp, #8]
    14b2:	466b      	mov	r3, sp
    14b4:	4a08      	ldr	r2, [pc, #32]	; (14d8 <api_blocking_start+0x30>)
    14b6:	f8cd d000 	str.w	sp, [sp]
    14ba:	f8cd d004 	str.w	sp, [sp, #4]
    14be:	f003 f853 	bl	4568 <api_start>
    14c2:	2800      	cmp	r0, #0
    14c4:	db05      	blt.n	14d2 <api_blocking_start+0x2a>
    14c6:	f44f 4280 	mov.w	r2, #16384	; 0x4000
    14ca:	2300      	movs	r3, #0
    14cc:	4668      	mov	r0, sp
    14ce:	f001 fe03 	bl	30d8 <z_impl_k_sem_take>
    14d2:	b005      	add	sp, #20
    14d4:	f85d fb04 	ldr.w	pc, [sp], #4
    14d8:	000045ad 	.word	0x000045ad

000014dc <clkstarted_handle.constprop.0>:
    14dc:	220c      	movs	r2, #12
    14de:	4b10      	ldr	r3, [pc, #64]	; (1520 <clkstarted_handle.constprop.0+0x44>)
    14e0:	4601      	mov	r1, r0
    14e2:	fb02 3300 	mla	r3, r2, r0, r3
    14e6:	2000      	movs	r0, #0
    14e8:	b430      	push	{r4, r5}
    14ea:	e9d3 521c 	ldrd	r5, r2, [r3, #112]	; 0x70
    14ee:	6718      	str	r0, [r3, #112]	; 0x70
    14f0:	f3ef 8011 	mrs	r0, BASEPRI
    14f4:	2420      	movs	r4, #32
    14f6:	f384 8812 	msr	BASEPRI_MAX, r4
    14fa:	f3bf 8f6f 	isb	sy
    14fe:	6f9c      	ldr	r4, [r3, #120]	; 0x78
    1500:	f004 04c0 	and.w	r4, r4, #192	; 0xc0
    1504:	f044 0402 	orr.w	r4, r4, #2
    1508:	679c      	str	r4, [r3, #120]	; 0x78
    150a:	f380 8811 	msr	BASEPRI, r0
    150e:	f3bf 8f6f 	isb	sy
    1512:	b11d      	cbz	r5, 151c <clkstarted_handle.constprop.0+0x40>
    1514:	462b      	mov	r3, r5
    1516:	bc30      	pop	{r4, r5}
    1518:	4802      	ldr	r0, [pc, #8]	; (1524 <clkstarted_handle.constprop.0+0x48>)
    151a:	4718      	bx	r3
    151c:	bc30      	pop	{r4, r5}
    151e:	4770      	bx	lr
    1520:	200002fc 	.word	0x200002fc
    1524:	00004d20 	.word	0x00004d20

00001528 <generic_hfclk_start>:
    1528:	b410      	push	{r4}
    152a:	f3ef 8211 	mrs	r2, BASEPRI
    152e:	2320      	movs	r3, #32
    1530:	f383 8812 	msr	BASEPRI_MAX, r3
    1534:	f3bf 8f6f 	isb	sy
    1538:	4817      	ldr	r0, [pc, #92]	; (1598 <generic_hfclk_start+0x70>)
    153a:	6801      	ldr	r1, [r0, #0]
    153c:	f041 0402 	orr.w	r4, r1, #2
    1540:	6004      	str	r4, [r0, #0]
    1542:	07c8      	lsls	r0, r1, #31
    1544:	d407      	bmi.n	1556 <generic_hfclk_start+0x2e>
    1546:	f382 8811 	msr	BASEPRI, r2
    154a:	f3bf 8f6f 	isb	sy
    154e:	2001      	movs	r0, #1
    1550:	bc10      	pop	{r4}
    1552:	f000 bf97 	b.w	2484 <nrfx_clock_start>
    1556:	f04f 2150 	mov.w	r1, #1342197760	; 0x50005000
    155a:	f8d1 040c 	ldr.w	r0, [r1, #1036]	; 0x40c
    155e:	f8d1 140c 	ldr.w	r1, [r1, #1036]	; 0x40c
    1562:	07c9      	lsls	r1, r1, #31
    1564:	d5ef      	bpl.n	1546 <generic_hfclk_start+0x1e>
    1566:	f3ef 8011 	mrs	r0, BASEPRI
    156a:	f383 8812 	msr	BASEPRI_MAX, r3
    156e:	f3bf 8f6f 	isb	sy
    1572:	490a      	ldr	r1, [pc, #40]	; (159c <generic_hfclk_start+0x74>)
    1574:	6f8b      	ldr	r3, [r1, #120]	; 0x78
    1576:	f003 03c0 	and.w	r3, r3, #192	; 0xc0
    157a:	f043 0302 	orr.w	r3, r3, #2
    157e:	678b      	str	r3, [r1, #120]	; 0x78
    1580:	f380 8811 	msr	BASEPRI, r0
    1584:	f3bf 8f6f 	isb	sy
    1588:	f382 8811 	msr	BASEPRI, r2
    158c:	f3bf 8f6f 	isb	sy
    1590:	2000      	movs	r0, #0
    1592:	bc10      	pop	{r4}
    1594:	f7ff bfa2 	b.w	14dc <clkstarted_handle.constprop.0>
    1598:	2000039c 	.word	0x2000039c
    159c:	200002fc 	.word	0x200002fc

000015a0 <clock_event_handler>:
    15a0:	2806      	cmp	r0, #6
    15a2:	d812      	bhi.n	15ca <clock_event_handler+0x2a>
    15a4:	e8df f000 	tbb	[pc, r0]
    15a8:	11110f04 	.word	0x11110f04
    15ac:	0d11      	.short	0x0d11
    15ae:	0b          	.byte	0x0b
    15af:	00          	.byte	0x00
    15b0:	4b06      	ldr	r3, [pc, #24]	; (15cc <clock_event_handler+0x2c>)
    15b2:	6f98      	ldr	r0, [r3, #120]	; 0x78
    15b4:	f010 0007 	ands.w	r0, r0, #7
    15b8:	d107      	bne.n	15ca <clock_event_handler+0x2a>
    15ba:	f7ff bf8f 	b.w	14dc <clkstarted_handle.constprop.0>
    15be:	2002      	movs	r0, #2
    15c0:	e7fb      	b.n	15ba <clock_event_handler+0x1a>
    15c2:	2003      	movs	r0, #3
    15c4:	e7f9      	b.n	15ba <clock_event_handler+0x1a>
    15c6:	2001      	movs	r0, #1
    15c8:	e7f7      	b.n	15ba <clock_event_handler+0x1a>
    15ca:	4770      	bx	lr
    15cc:	200002fc 	.word	0x200002fc

000015d0 <z_nrf_clock_control_lf_on>:
    15d0:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    15d4:	2201      	movs	r2, #1
    15d6:	4607      	mov	r7, r0
    15d8:	4936      	ldr	r1, [pc, #216]	; (16b4 <z_nrf_clock_control_lf_on+0xe4>)
    15da:	e8d1 3fef 	ldaex	r3, [r1]
    15de:	e8c1 2fe0 	stlex	r0, r2, [r1]
    15e2:	2800      	cmp	r0, #0
    15e4:	d1f9      	bne.n	15da <z_nrf_clock_control_lf_on+0xa>
    15e6:	b933      	cbnz	r3, 15f6 <z_nrf_clock_control_lf_on+0x26>
    15e8:	4933      	ldr	r1, [pc, #204]	; (16b8 <z_nrf_clock_control_lf_on+0xe8>)
    15ea:	4834      	ldr	r0, [pc, #208]	; (16bc <z_nrf_clock_control_lf_on+0xec>)
    15ec:	604b      	str	r3, [r1, #4]
    15ee:	60cb      	str	r3, [r1, #12]
    15f0:	608a      	str	r2, [r1, #8]
    15f2:	f002 fe5c 	bl	42ae <onoff_request>
    15f6:	1e7b      	subs	r3, r7, #1
    15f8:	2b01      	cmp	r3, #1
    15fa:	d82b      	bhi.n	1654 <z_nrf_clock_control_lf_on+0x84>
    15fc:	2f01      	cmp	r7, #1
    15fe:	d107      	bne.n	1610 <z_nrf_clock_control_lf_on+0x40>
    1600:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    1604:	f8d3 341c 	ldr.w	r3, [r3, #1052]	; 0x41c
    1608:	f003 0303 	and.w	r3, r3, #3
    160c:	2b02      	cmp	r3, #2
    160e:	d021      	beq.n	1654 <z_nrf_clock_control_lf_on+0x84>
    1610:	f003 fa16 	bl	4a40 <k_is_in_isr>
    1614:	4605      	mov	r5, r0
    1616:	b9f8      	cbnz	r0, 1658 <z_nrf_clock_control_lf_on+0x88>
    1618:	4b29      	ldr	r3, [pc, #164]	; (16c0 <z_nrf_clock_control_lf_on+0xf0>)
    161a:	781b      	ldrb	r3, [r3, #0]
    161c:	b1e3      	cbz	r3, 1658 <z_nrf_clock_control_lf_on+0x88>
    161e:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    1622:	2202      	movs	r2, #2
    1624:	4606      	mov	r6, r0
    1626:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    162a:	f04f 2450 	mov.w	r4, #1342197760	; 0x50005000
    162e:	f8df 8094 	ldr.w	r8, [pc, #148]	; 16c4 <z_nrf_clock_control_lf_on+0xf4>
    1632:	f8d4 2418 	ldr.w	r2, [r4, #1048]	; 0x418
    1636:	f8d4 3418 	ldr.w	r3, [r4, #1048]	; 0x418
    163a:	03d2      	lsls	r2, r2, #15
    163c:	d515      	bpl.n	166a <z_nrf_clock_control_lf_on+0x9a>
    163e:	f003 0303 	and.w	r3, r3, #3
    1642:	2b02      	cmp	r3, #2
    1644:	d001      	beq.n	164a <z_nrf_clock_control_lf_on+0x7a>
    1646:	2f01      	cmp	r7, #1
    1648:	d10f      	bne.n	166a <z_nrf_clock_control_lf_on+0x9a>
    164a:	b36d      	cbz	r5, 16a8 <z_nrf_clock_control_lf_on+0xd8>
    164c:	f386 8811 	msr	BASEPRI, r6
    1650:	f3bf 8f6f 	isb	sy
    1654:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    1658:	f3ef 8611 	mrs	r6, BASEPRI
    165c:	2320      	movs	r3, #32
    165e:	f383 8812 	msr	BASEPRI_MAX, r3
    1662:	f3bf 8f6f 	isb	sy
    1666:	2501      	movs	r5, #1
    1668:	e7df      	b.n	162a <z_nrf_clock_control_lf_on+0x5a>
    166a:	b1c5      	cbz	r5, 169e <z_nrf_clock_control_lf_on+0xce>
    166c:	4630      	mov	r0, r6
    166e:	f002 fecd 	bl	440c <arch_cpu_atomic_idle>
    1672:	f8d4 3518 	ldr.w	r3, [r4, #1304]	; 0x518
    1676:	b2db      	uxtb	r3, r3
    1678:	2b01      	cmp	r3, #1
    167a:	d1da      	bne.n	1632 <z_nrf_clock_control_lf_on+0x62>
    167c:	f8d4 2104 	ldr.w	r2, [r4, #260]	; 0x104
    1680:	2a00      	cmp	r2, #0
    1682:	d0d6      	beq.n	1632 <z_nrf_clock_control_lf_on+0x62>
    1684:	2200      	movs	r2, #0
    1686:	f8c4 2104 	str.w	r2, [r4, #260]	; 0x104
    168a:	f8d4 2104 	ldr.w	r2, [r4, #260]	; 0x104
    168e:	2202      	movs	r2, #2
    1690:	f8c4 2518 	str.w	r2, [r4, #1304]	; 0x518
    1694:	2220      	movs	r2, #32
    1696:	f8c8 2180 	str.w	r2, [r8, #384]	; 0x180
    169a:	60a3      	str	r3, [r4, #8]
    169c:	e7c9      	b.n	1632 <z_nrf_clock_control_lf_on+0x62>
    169e:	2100      	movs	r1, #0
    16a0:	2021      	movs	r0, #33	; 0x21
    16a2:	f002 f807 	bl	36b4 <z_impl_k_sleep>
    16a6:	e7e4      	b.n	1672 <z_nrf_clock_control_lf_on+0xa2>
    16a8:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    16ac:	2202      	movs	r2, #2
    16ae:	f8c3 2304 	str.w	r2, [r3, #772]	; 0x304
    16b2:	e7cf      	b.n	1654 <z_nrf_clock_control_lf_on+0x84>
    16b4:	200002f8 	.word	0x200002f8
    16b8:	200002e8 	.word	0x200002e8
    16bc:	20000318 	.word	0x20000318
    16c0:	2000040d 	.word	0x2000040d
    16c4:	e000e100 	.word	0xe000e100

000016c8 <uart_console_init>:
    16c8:	b508      	push	{r3, lr}
    16ca:	4807      	ldr	r0, [pc, #28]	; (16e8 <uart_console_init+0x20>)
    16cc:	f003 f97a 	bl	49c4 <z_impl_device_is_ready>
    16d0:	b138      	cbz	r0, 16e2 <uart_console_init+0x1a>
    16d2:	4806      	ldr	r0, [pc, #24]	; (16ec <uart_console_init+0x24>)
    16d4:	f7ff fd46 	bl	1164 <__stdout_hook_install>
    16d8:	4804      	ldr	r0, [pc, #16]	; (16ec <uart_console_init+0x24>)
    16da:	f7fe ff25 	bl	528 <__printk_hook_install>
    16de:	2000      	movs	r0, #0
    16e0:	bd08      	pop	{r3, pc}
    16e2:	f06f 0012 	mvn.w	r0, #18
    16e6:	e7fb      	b.n	16e0 <uart_console_init+0x18>
    16e8:	00004d5c 	.word	0x00004d5c
    16ec:	000016f1 	.word	0x000016f1

000016f0 <console_out>:
    16f0:	280a      	cmp	r0, #10
    16f2:	b538      	push	{r3, r4, r5, lr}
    16f4:	4604      	mov	r4, r0
    16f6:	4d07      	ldr	r5, [pc, #28]	; (1714 <console_out+0x24>)
    16f8:	d104      	bne.n	1704 <console_out+0x14>
    16fa:	68ab      	ldr	r3, [r5, #8]
    16fc:	210d      	movs	r1, #13
    16fe:	4628      	mov	r0, r5
    1700:	685b      	ldr	r3, [r3, #4]
    1702:	4798      	blx	r3
    1704:	68ab      	ldr	r3, [r5, #8]
    1706:	4803      	ldr	r0, [pc, #12]	; (1714 <console_out+0x24>)
    1708:	685b      	ldr	r3, [r3, #4]
    170a:	b2e1      	uxtb	r1, r4
    170c:	4798      	blx	r3
    170e:	4620      	mov	r0, r4
    1710:	bd38      	pop	{r3, r4, r5, pc}
    1712:	bf00      	nop
    1714:	00004d5c 	.word	0x00004d5c

00001718 <gpio_nrfx_pin_interrupt_configure>:
    1718:	b5f0      	push	{r4, r5, r6, r7, lr}
    171a:	6840      	ldr	r0, [r0, #4]
    171c:	f001 041f 	and.w	r4, r1, #31
    1720:	7b05      	ldrb	r5, [r0, #12]
    1722:	b087      	sub	sp, #28
    1724:	ea44 1445 	orr.w	r4, r4, r5, lsl #5
    1728:	6905      	ldr	r5, [r0, #16]
    172a:	2d00      	cmp	r5, #0
    172c:	d063      	beq.n	17f6 <gpio_nrfx_pin_interrupt_configure+0xde>
    172e:	f5b2 1f00 	cmp.w	r2, #2097152	; 0x200000
    1732:	f100 0510 	add.w	r5, r0, #16
    1736:	d106      	bne.n	1746 <gpio_nrfx_pin_interrupt_configure+0x2e>
    1738:	4621      	mov	r1, r4
    173a:	4628      	mov	r0, r5
    173c:	f003 f93b 	bl	49b6 <nrfx_gpiote_trigger_disable>
    1740:	2000      	movs	r0, #0
    1742:	b007      	add	sp, #28
    1744:	bdf0      	pop	{r4, r5, r6, r7, pc}
    1746:	2700      	movs	r7, #0
    1748:	f5b2 0f80 	cmp.w	r2, #4194304	; 0x400000
    174c:	ae01      	add	r6, sp, #4
    174e:	9701      	str	r7, [sp, #4]
    1750:	6077      	str	r7, [r6, #4]
    1752:	d139      	bne.n	17c8 <gpio_nrfx_pin_interrupt_configure+0xb0>
    1754:	f1b3 7f00 	cmp.w	r3, #33554432	; 0x2000000
    1758:	bf14      	ite	ne
    175a:	2305      	movne	r3, #5
    175c:	2304      	moveq	r3, #4
    175e:	f88d 3004 	strb.w	r3, [sp, #4]
    1762:	2300      	movs	r3, #0
    1764:	e9cd 6304 	strd	r6, r3, [sp, #16]
    1768:	9303      	str	r3, [sp, #12]
    176a:	6883      	ldr	r3, [r0, #8]
    176c:	fa23 f101 	lsr.w	r1, r3, r1
    1770:	f011 0101 	ands.w	r1, r1, #1
    1774:	d11a      	bne.n	17ac <gpio_nrfx_pin_interrupt_configure+0x94>
    1776:	f1b2 7fa0 	cmp.w	r2, #20971520	; 0x1400000
    177a:	d117      	bne.n	17ac <gpio_nrfx_pin_interrupt_configure+0x94>
    177c:	f004 031f 	and.w	r3, r4, #31
    1780:	0962      	lsrs	r2, r4, #5
    1782:	f103 0380 	add.w	r3, r3, #128	; 0x80
    1786:	d02a      	beq.n	17de <gpio_nrfx_pin_interrupt_configure+0xc6>
    1788:	2a01      	cmp	r2, #1
    178a:	d13a      	bne.n	1802 <gpio_nrfx_pin_interrupt_configure+0xea>
    178c:	4a1e      	ldr	r2, [pc, #120]	; (1808 <gpio_nrfx_pin_interrupt_configure+0xf0>)
    178e:	f852 3023 	ldr.w	r3, [r2, r3, lsl #2]
    1792:	07db      	lsls	r3, r3, #31
    1794:	d40a      	bmi.n	17ac <gpio_nrfx_pin_interrupt_configure+0x94>
    1796:	f10d 0603 	add.w	r6, sp, #3
    179a:	4632      	mov	r2, r6
    179c:	4621      	mov	r1, r4
    179e:	4628      	mov	r0, r5
    17a0:	f001 f994 	bl	2acc <nrfx_gpiote_channel_get>
    17a4:	4b19      	ldr	r3, [pc, #100]	; (180c <gpio_nrfx_pin_interrupt_configure+0xf4>)
    17a6:	4298      	cmp	r0, r3
    17a8:	d01b      	beq.n	17e2 <gpio_nrfx_pin_interrupt_configure+0xca>
    17aa:	9602      	str	r6, [sp, #8]
    17ac:	4621      	mov	r1, r4
    17ae:	4628      	mov	r0, r5
    17b0:	aa03      	add	r2, sp, #12
    17b2:	f001 f847 	bl	2844 <nrfx_gpiote_input_configure>
    17b6:	4b16      	ldr	r3, [pc, #88]	; (1810 <gpio_nrfx_pin_interrupt_configure+0xf8>)
    17b8:	4298      	cmp	r0, r3
    17ba:	d11f      	bne.n	17fc <gpio_nrfx_pin_interrupt_configure+0xe4>
    17bc:	2201      	movs	r2, #1
    17be:	4621      	mov	r1, r4
    17c0:	4628      	mov	r0, r5
    17c2:	f001 f9e5 	bl	2b90 <nrfx_gpiote_trigger_enable>
    17c6:	e7bb      	b.n	1740 <gpio_nrfx_pin_interrupt_configure+0x28>
    17c8:	f1b3 6fc0 	cmp.w	r3, #100663296	; 0x6000000
    17cc:	d005      	beq.n	17da <gpio_nrfx_pin_interrupt_configure+0xc2>
    17ce:	f1b3 7f00 	cmp.w	r3, #33554432	; 0x2000000
    17d2:	bf14      	ite	ne
    17d4:	2301      	movne	r3, #1
    17d6:	2302      	moveq	r3, #2
    17d8:	e7c1      	b.n	175e <gpio_nrfx_pin_interrupt_configure+0x46>
    17da:	2303      	movs	r3, #3
    17dc:	e7bf      	b.n	175e <gpio_nrfx_pin_interrupt_configure+0x46>
    17de:	4a0d      	ldr	r2, [pc, #52]	; (1814 <gpio_nrfx_pin_interrupt_configure+0xfc>)
    17e0:	e7d5      	b.n	178e <gpio_nrfx_pin_interrupt_configure+0x76>
    17e2:	4631      	mov	r1, r6
    17e4:	4628      	mov	r0, r5
    17e6:	f001 f9cd 	bl	2b84 <nrfx_gpiote_channel_alloc>
    17ea:	4b09      	ldr	r3, [pc, #36]	; (1810 <gpio_nrfx_pin_interrupt_configure+0xf8>)
    17ec:	4298      	cmp	r0, r3
    17ee:	d0dc      	beq.n	17aa <gpio_nrfx_pin_interrupt_configure+0x92>
    17f0:	f06f 000b 	mvn.w	r0, #11
    17f4:	e7a5      	b.n	1742 <gpio_nrfx_pin_interrupt_configure+0x2a>
    17f6:	f06f 0085 	mvn.w	r0, #133	; 0x85
    17fa:	e7a2      	b.n	1742 <gpio_nrfx_pin_interrupt_configure+0x2a>
    17fc:	f06f 0015 	mvn.w	r0, #21
    1800:	e79f      	b.n	1742 <gpio_nrfx_pin_interrupt_configure+0x2a>
    1802:	f851 3023 	ldr.w	r3, [r1, r3, lsl #2]
    1806:	deff      	udf	#255	; 0xff
    1808:	50842800 	.word	0x50842800
    180c:	0bad0004 	.word	0x0bad0004
    1810:	0bad0000 	.word	0x0bad0000
    1814:	50842500 	.word	0x50842500

00001818 <gpio_nrfx_init>:
    1818:	b538      	push	{r3, r4, r5, lr}
    181a:	6845      	ldr	r5, [r0, #4]
    181c:	692b      	ldr	r3, [r5, #16]
    181e:	b1b3      	cbz	r3, 184e <gpio_nrfx_init+0x36>
    1820:	3510      	adds	r5, #16
    1822:	4628      	mov	r0, r5
    1824:	f001 f99e 	bl	2b64 <nrfx_gpiote_init_check>
    1828:	4604      	mov	r4, r0
    182a:	b980      	cbnz	r0, 184e <gpio_nrfx_init+0x36>
    182c:	4601      	mov	r1, r0
    182e:	4628      	mov	r0, r5
    1830:	f001 f966 	bl	2b00 <nrfx_gpiote_init>
    1834:	4b08      	ldr	r3, [pc, #32]	; (1858 <gpio_nrfx_init+0x40>)
    1836:	4298      	cmp	r0, r3
    1838:	d10b      	bne.n	1852 <gpio_nrfx_init+0x3a>
    183a:	4622      	mov	r2, r4
    183c:	4628      	mov	r0, r5
    183e:	4907      	ldr	r1, [pc, #28]	; (185c <gpio_nrfx_init+0x44>)
    1840:	f001 f93e 	bl	2ac0 <nrfx_gpiote_global_callback_set>
    1844:	4622      	mov	r2, r4
    1846:	2105      	movs	r1, #5
    1848:	200d      	movs	r0, #13
    184a:	f7ff f9ef 	bl	c2c <z_arm_irq_priority_set>
    184e:	2000      	movs	r0, #0
    1850:	bd38      	pop	{r3, r4, r5, pc}
    1852:	f06f 0004 	mvn.w	r0, #4
    1856:	e7fb      	b.n	1850 <gpio_nrfx_init+0x38>
    1858:	0bad0000 	.word	0x0bad0000
    185c:	00001861 	.word	0x00001861

00001860 <nrfx_gpio_handler>:
    1860:	0942      	lsrs	r2, r0, #5
    1862:	4603      	mov	r3, r0
    1864:	b570      	push	{r4, r5, r6, lr}
    1866:	d002      	beq.n	186e <nrfx_gpio_handler+0xe>
    1868:	2a01      	cmp	r2, #1
    186a:	d017      	beq.n	189c <nrfx_gpio_handler+0x3c>
    186c:	bd70      	pop	{r4, r5, r6, pc}
    186e:	4e0d      	ldr	r6, [pc, #52]	; (18a4 <nrfx_gpio_handler+0x44>)
    1870:	6932      	ldr	r2, [r6, #16]
    1872:	6851      	ldr	r1, [r2, #4]
    1874:	2900      	cmp	r1, #0
    1876:	d0f9      	beq.n	186c <nrfx_gpio_handler+0xc>
    1878:	2501      	movs	r5, #1
    187a:	f003 031f 	and.w	r3, r3, #31
    187e:	680c      	ldr	r4, [r1, #0]
    1880:	409d      	lsls	r5, r3
    1882:	2900      	cmp	r1, #0
    1884:	d0f2      	beq.n	186c <nrfx_gpio_handler+0xc>
    1886:	688a      	ldr	r2, [r1, #8]
    1888:	402a      	ands	r2, r5
    188a:	d002      	beq.n	1892 <nrfx_gpio_handler+0x32>
    188c:	4630      	mov	r0, r6
    188e:	684b      	ldr	r3, [r1, #4]
    1890:	4798      	blx	r3
    1892:	b12c      	cbz	r4, 18a0 <nrfx_gpio_handler+0x40>
    1894:	6823      	ldr	r3, [r4, #0]
    1896:	4621      	mov	r1, r4
    1898:	461c      	mov	r4, r3
    189a:	e7f2      	b.n	1882 <nrfx_gpio_handler+0x22>
    189c:	4e02      	ldr	r6, [pc, #8]	; (18a8 <nrfx_gpio_handler+0x48>)
    189e:	e7e7      	b.n	1870 <nrfx_gpio_handler+0x10>
    18a0:	4623      	mov	r3, r4
    18a2:	e7f8      	b.n	1896 <nrfx_gpio_handler+0x36>
    18a4:	00004d48 	.word	0x00004d48
    18a8:	00004d34 	.word	0x00004d34

000018ac <gpio_nrfx_pin_configure>:
    18ac:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    18b0:	f240 3506 	movw	r5, #774	; 0x306
    18b4:	6846      	ldr	r6, [r0, #4]
    18b6:	06d0      	lsls	r0, r2, #27
    18b8:	bf48      	it	mi
    18ba:	2003      	movmi	r0, #3
    18bc:	7b33      	ldrb	r3, [r6, #12]
    18be:	ea02 0505 	and.w	r5, r2, r5
    18c2:	bf58      	it	pl
    18c4:	f3c2 1040 	ubfxpl	r0, r2, #5, #1
    18c8:	b087      	sub	sp, #28
    18ca:	f001 071f 	and.w	r7, r1, #31
    18ce:	f5b5 7f83 	cmp.w	r5, #262	; 0x106
    18d2:	4614      	mov	r4, r2
    18d4:	ea47 1743 	orr.w	r7, r7, r3, lsl #5
    18d8:	f88d 0003 	strb.w	r0, [sp, #3]
    18dc:	d043      	beq.n	1966 <gpio_nrfx_pin_configure+0xba>
    18de:	d80f      	bhi.n	1900 <gpio_nrfx_pin_configure+0x54>
    18e0:	2d06      	cmp	r5, #6
    18e2:	d018      	beq.n	1916 <gpio_nrfx_pin_configure+0x6a>
    18e4:	d807      	bhi.n	18f6 <gpio_nrfx_pin_configure+0x4a>
    18e6:	b1b5      	cbz	r5, 1916 <gpio_nrfx_pin_configure+0x6a>
    18e8:	2d02      	cmp	r5, #2
    18ea:	d03e      	beq.n	196a <gpio_nrfx_pin_configure+0xbe>
    18ec:	f06f 0015 	mvn.w	r0, #21
    18f0:	b007      	add	sp, #28
    18f2:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    18f6:	f5b5 7f80 	cmp.w	r5, #256	; 0x100
    18fa:	d1f7      	bne.n	18ec <gpio_nrfx_pin_configure+0x40>
    18fc:	2501      	movs	r5, #1
    18fe:	e00a      	b.n	1916 <gpio_nrfx_pin_configure+0x6a>
    1900:	f240 2202 	movw	r2, #514	; 0x202
    1904:	4295      	cmp	r5, r2
    1906:	d032      	beq.n	196e <gpio_nrfx_pin_configure+0xc2>
    1908:	f5b5 7f40 	cmp.w	r5, #768	; 0x300
    190c:	d031      	beq.n	1972 <gpio_nrfx_pin_configure+0xc6>
    190e:	f5b5 7f00 	cmp.w	r5, #512	; 0x200
    1912:	d1eb      	bne.n	18ec <gpio_nrfx_pin_configure+0x40>
    1914:	2502      	movs	r5, #2
    1916:	0322      	lsls	r2, r4, #12
    1918:	d52d      	bpl.n	1976 <gpio_nrfx_pin_configure+0xca>
    191a:	2301      	movs	r3, #1
    191c:	6872      	ldr	r2, [r6, #4]
    191e:	408b      	lsls	r3, r1
    1920:	6093      	str	r3, [r2, #8]
    1922:	6932      	ldr	r2, [r6, #16]
    1924:	bb82      	cbnz	r2, 1988 <gpio_nrfx_pin_configure+0xdc>
    1926:	f007 031f 	and.w	r3, r7, #31
    192a:	097f      	lsrs	r7, r7, #5
    192c:	d02a      	beq.n	1984 <gpio_nrfx_pin_configure+0xd8>
    192e:	2f01      	cmp	r7, #1
    1930:	d177      	bne.n	1a22 <gpio_nrfx_pin_configure+0x176>
    1932:	4a3e      	ldr	r2, [pc, #248]	; (1a2c <gpio_nrfx_pin_configure+0x180>)
    1934:	eb02 0283 	add.w	r2, r2, r3, lsl #2
    1938:	f484 3380 	eor.w	r3, r4, #65536	; 0x10000
    193c:	f8d2 1200 	ldr.w	r1, [r2, #512]	; 0x200
    1940:	f3c3 4300 	ubfx	r3, r3, #16, #1
    1944:	f3c4 4440 	ubfx	r4, r4, #17, #1
    1948:	ea44 0443 	orr.w	r4, r4, r3, lsl #1
    194c:	f421 6170 	bic.w	r1, r1, #3840	; 0xf00
    1950:	ea44 0480 	orr.w	r4, r4, r0, lsl #2
    1954:	f021 010f 	bic.w	r1, r1, #15
    1958:	ea44 2305 	orr.w	r3, r4, r5, lsl #8
    195c:	430b      	orrs	r3, r1
    195e:	f8c2 3200 	str.w	r3, [r2, #512]	; 0x200
    1962:	2000      	movs	r0, #0
    1964:	e7c4      	b.n	18f0 <gpio_nrfx_pin_configure+0x44>
    1966:	2507      	movs	r5, #7
    1968:	e7d5      	b.n	1916 <gpio_nrfx_pin_configure+0x6a>
    196a:	2504      	movs	r5, #4
    196c:	e7d3      	b.n	1916 <gpio_nrfx_pin_configure+0x6a>
    196e:	2505      	movs	r5, #5
    1970:	e7d1      	b.n	1916 <gpio_nrfx_pin_configure+0x6a>
    1972:	2503      	movs	r5, #3
    1974:	e7cf      	b.n	1916 <gpio_nrfx_pin_configure+0x6a>
    1976:	0363      	lsls	r3, r4, #13
    1978:	bf41      	itttt	mi
    197a:	2301      	movmi	r3, #1
    197c:	6872      	ldrmi	r2, [r6, #4]
    197e:	408b      	lslmi	r3, r1
    1980:	60d3      	strmi	r3, [r2, #12]
    1982:	e7ce      	b.n	1922 <gpio_nrfx_pin_configure+0x76>
    1984:	4a2a      	ldr	r2, [pc, #168]	; (1a30 <gpio_nrfx_pin_configure+0x184>)
    1986:	e7d5      	b.n	1934 <gpio_nrfx_pin_configure+0x88>
    1988:	3610      	adds	r6, #16
    198a:	4639      	mov	r1, r7
    198c:	4630      	mov	r0, r6
    198e:	f10d 0202 	add.w	r2, sp, #2
    1992:	f001 f89b 	bl	2acc <nrfx_gpiote_channel_get>
    1996:	f414 3f40 	tst.w	r4, #196608	; 0x30000
    199a:	4680      	mov	r8, r0
    199c:	d10c      	bne.n	19b8 <gpio_nrfx_pin_configure+0x10c>
    199e:	4639      	mov	r1, r7
    19a0:	4630      	mov	r0, r6
    19a2:	f003 f806 	bl	49b2 <nrfx_gpiote_pin_uninit>
    19a6:	4b23      	ldr	r3, [pc, #140]	; (1a34 <gpio_nrfx_pin_configure+0x188>)
    19a8:	4598      	cmp	r8, r3
    19aa:	d1da      	bne.n	1962 <gpio_nrfx_pin_configure+0xb6>
    19ac:	4630      	mov	r0, r6
    19ae:	f89d 1002 	ldrb.w	r1, [sp, #2]
    19b2:	f001 f8e1 	bl	2b78 <nrfx_gpiote_channel_free>
    19b6:	e7d4      	b.n	1962 <gpio_nrfx_pin_configure+0xb6>
    19b8:	f04f 0900 	mov.w	r9, #0
    19bc:	ab01      	add	r3, sp, #4
    19be:	4639      	mov	r1, r7
    19c0:	4630      	mov	r0, r6
    19c2:	aa03      	add	r2, sp, #12
    19c4:	e9cd 3904 	strd	r3, r9, [sp, #16]
    19c8:	e9cd 9901 	strd	r9, r9, [sp, #4]
    19cc:	f8cd 900c 	str.w	r9, [sp, #12]
    19d0:	f000 ff38 	bl	2844 <nrfx_gpiote_input_configure>
    19d4:	4b17      	ldr	r3, [pc, #92]	; (1a34 <gpio_nrfx_pin_configure+0x188>)
    19d6:	4298      	cmp	r0, r3
    19d8:	d188      	bne.n	18ec <gpio_nrfx_pin_configure+0x40>
    19da:	f414 3300 	ands.w	r3, r4, #131072	; 0x20000
    19de:	d015      	beq.n	1a0c <gpio_nrfx_pin_configure+0x160>
    19e0:	f89d 3003 	ldrb.w	r3, [sp, #3]
    19e4:	f484 3480 	eor.w	r4, r4, #65536	; 0x10000
    19e8:	f3c4 4400 	ubfx	r4, r4, #16, #1
    19ec:	f88d 300e 	strb.w	r3, [sp, #14]
    19f0:	4639      	mov	r1, r7
    19f2:	464b      	mov	r3, r9
    19f4:	4630      	mov	r0, r6
    19f6:	aa03      	add	r2, sp, #12
    19f8:	f88d 500c 	strb.w	r5, [sp, #12]
    19fc:	f88d 400d 	strb.w	r4, [sp, #13]
    1a00:	f000 ffdc 	bl	29bc <nrfx_gpiote_output_configure>
    1a04:	4b0b      	ldr	r3, [pc, #44]	; (1a34 <gpio_nrfx_pin_configure+0x188>)
    1a06:	4298      	cmp	r0, r3
    1a08:	d0cd      	beq.n	19a6 <gpio_nrfx_pin_configure+0xfa>
    1a0a:	e76f      	b.n	18ec <gpio_nrfx_pin_configure+0x40>
    1a0c:	e9cd 3304 	strd	r3, r3, [sp, #16]
    1a10:	4639      	mov	r1, r7
    1a12:	f10d 0303 	add.w	r3, sp, #3
    1a16:	4630      	mov	r0, r6
    1a18:	aa03      	add	r2, sp, #12
    1a1a:	9303      	str	r3, [sp, #12]
    1a1c:	f000 ff12 	bl	2844 <nrfx_gpiote_input_configure>
    1a20:	e7f0      	b.n	1a04 <gpio_nrfx_pin_configure+0x158>
    1a22:	3380      	adds	r3, #128	; 0x80
    1a24:	f852 3023 	ldr.w	r3, [r2, r3, lsl #2]
    1a28:	deff      	udf	#255	; 0xff
    1a2a:	bf00      	nop
    1a2c:	50842800 	.word	0x50842800
    1a30:	50842500 	.word	0x50842500
    1a34:	0bad0000 	.word	0x0bad0000

00001a38 <nrf_gpio_pin_port_decode>:
    1a38:	6803      	ldr	r3, [r0, #0]
    1a3a:	f003 021f 	and.w	r2, r3, #31
    1a3e:	095b      	lsrs	r3, r3, #5
    1a40:	6002      	str	r2, [r0, #0]
    1a42:	d004      	beq.n	1a4e <nrf_gpio_pin_port_decode+0x16>
    1a44:	2b01      	cmp	r3, #1
    1a46:	4803      	ldr	r0, [pc, #12]	; (1a54 <nrf_gpio_pin_port_decode+0x1c>)
    1a48:	bf18      	it	ne
    1a4a:	2000      	movne	r0, #0
    1a4c:	4770      	bx	lr
    1a4e:	4802      	ldr	r0, [pc, #8]	; (1a58 <nrf_gpio_pin_port_decode+0x20>)
    1a50:	4770      	bx	lr
    1a52:	bf00      	nop
    1a54:	50842800 	.word	0x50842800
    1a58:	50842500 	.word	0x50842500

00001a5c <pinctrl_configure_pins>:
    1a5c:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    1a60:	4615      	mov	r5, r2
    1a62:	4683      	mov	fp, r0
    1a64:	f240 18ff 	movw	r8, #511	; 0x1ff
    1a68:	f8df 9188 	ldr.w	r9, [pc, #392]	; 1bf4 <pinctrl_configure_pins+0x198>
    1a6c:	f8df a188 	ldr.w	sl, [pc, #392]	; 1bf8 <pinctrl_configure_pins+0x19c>
    1a70:	b085      	sub	sp, #20
    1a72:	eb00 0181 	add.w	r1, r0, r1, lsl #2
    1a76:	4559      	cmp	r1, fp
    1a78:	d103      	bne.n	1a82 <pinctrl_configure_pins+0x26>
    1a7a:	2000      	movs	r0, #0
    1a7c:	b005      	add	sp, #20
    1a7e:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    1a82:	f8db 3000 	ldr.w	r3, [fp]
    1a86:	f3c3 22c3 	ubfx	r2, r3, #11, #4
    1a8a:	2a08      	cmp	r2, #8
    1a8c:	f3c3 0408 	ubfx	r4, r3, #0, #9
    1a90:	f200 80aa 	bhi.w	1be8 <pinctrl_configure_pins+0x18c>
    1a94:	0c9b      	lsrs	r3, r3, #18
    1a96:	4544      	cmp	r4, r8
    1a98:	bf08      	it	eq
    1a9a:	f04f 34ff 	moveq.w	r4, #4294967295	; 0xffffffff
    1a9e:	f819 7002 	ldrb.w	r7, [r9, r2]
    1aa2:	2b22      	cmp	r3, #34	; 0x22
    1aa4:	f200 80a3 	bhi.w	1bee <pinctrl_configure_pins+0x192>
    1aa8:	e8df f003 	tbb	[pc, r3]
    1aac:	221f1912 	.word	0x221f1912
    1ab0:	a1222b25 	.word	0xa1222b25
    1ab4:	3aa1a1a1 	.word	0x3aa1a1a1
    1ab8:	a1a1a167 	.word	0xa1a1a167
    1abc:	a1a1a1a1 	.word	0xa1a1a1a1
    1ac0:	7f6aa1a1 	.word	0x7f6aa1a1
    1ac4:	a1a18582 	.word	0xa1a18582
    1ac8:	928f88a1 	.word	0x928f88a1
    1acc:	9895      	.short	0x9895
    1ace:	9b          	.byte	0x9b
    1acf:	00          	.byte	0x00
    1ad0:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    1ad4:	1c60      	adds	r0, r4, #1
    1ad6:	d15d      	bne.n	1b94 <pinctrl_configure_pins+0x138>
    1ad8:	f10b 0b04 	add.w	fp, fp, #4
    1adc:	e7cb      	b.n	1a76 <pinctrl_configure_pins+0x1a>
    1ade:	f8c5 4514 	str.w	r4, [r5, #1300]	; 0x514
    1ae2:	1c62      	adds	r2, r4, #1
    1ae4:	d0f8      	beq.n	1ad8 <pinctrl_configure_pins+0x7c>
    1ae6:	2600      	movs	r6, #0
    1ae8:	e05d      	b.n	1ba6 <pinctrl_configure_pins+0x14a>
    1aea:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    1aee:	e7f1      	b.n	1ad4 <pinctrl_configure_pins+0x78>
    1af0:	f8c5 4510 	str.w	r4, [r5, #1296]	; 0x510
    1af4:	e7f5      	b.n	1ae2 <pinctrl_configure_pins+0x86>
    1af6:	1c63      	adds	r3, r4, #1
    1af8:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    1afc:	d0ec      	beq.n	1ad8 <pinctrl_configure_pins+0x7c>
    1afe:	2600      	movs	r6, #0
    1b00:	e004      	b.n	1b0c <pinctrl_configure_pins+0xb0>
    1b02:	1c66      	adds	r6, r4, #1
    1b04:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    1b08:	d0e6      	beq.n	1ad8 <pinctrl_configure_pins+0x7c>
    1b0a:	2601      	movs	r6, #1
    1b0c:	a803      	add	r0, sp, #12
    1b0e:	9403      	str	r4, [sp, #12]
    1b10:	f7ff ff92 	bl	1a38 <nrf_gpio_pin_port_decode>
    1b14:	2201      	movs	r2, #1
    1b16:	9b03      	ldr	r3, [sp, #12]
    1b18:	fa02 f303 	lsl.w	r3, r2, r3
    1b1c:	60c3      	str	r3, [r0, #12]
    1b1e:	e008      	b.n	1b32 <pinctrl_configure_pins+0xd6>
    1b20:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    1b24:	2f00      	cmp	r7, #0
    1b26:	d1dc      	bne.n	1ae2 <pinctrl_configure_pins+0x86>
    1b28:	1c63      	adds	r3, r4, #1
    1b2a:	d0d5      	beq.n	1ad8 <pinctrl_configure_pins+0x7c>
    1b2c:	2600      	movs	r6, #0
    1b2e:	2706      	movs	r7, #6
    1b30:	4632      	mov	r2, r6
    1b32:	f8db 3000 	ldr.w	r3, [fp]
    1b36:	9403      	str	r4, [sp, #12]
    1b38:	f403 4000 	and.w	r0, r3, #32768	; 0x8000
    1b3c:	2800      	cmp	r0, #0
    1b3e:	bf18      	it	ne
    1b40:	2200      	movne	r2, #0
    1b42:	a803      	add	r0, sp, #12
    1b44:	bf18      	it	ne
    1b46:	2601      	movne	r6, #1
    1b48:	9301      	str	r3, [sp, #4]
    1b4a:	9200      	str	r2, [sp, #0]
    1b4c:	f7ff ff74 	bl	1a38 <nrf_gpio_pin_port_decode>
    1b50:	9c03      	ldr	r4, [sp, #12]
    1b52:	9b01      	ldr	r3, [sp, #4]
    1b54:	eb00 0084 	add.w	r0, r0, r4, lsl #2
    1b58:	f8d0 4200 	ldr.w	r4, [r0, #512]	; 0x200
    1b5c:	f3c3 2c41 	ubfx	ip, r3, #9, #2
    1b60:	9a00      	ldr	r2, [sp, #0]
    1b62:	023b      	lsls	r3, r7, #8
    1b64:	ea43 038c 	orr.w	r3, r3, ip, lsl #2
    1b68:	4313      	orrs	r3, r2
    1b6a:	ea04 040a 	and.w	r4, r4, sl
    1b6e:	4323      	orrs	r3, r4
    1b70:	ea43 0346 	orr.w	r3, r3, r6, lsl #1
    1b74:	f8c0 3200 	str.w	r3, [r0, #512]	; 0x200
    1b78:	e7ae      	b.n	1ad8 <pinctrl_configure_pins+0x7c>
    1b7a:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    1b7e:	e7d1      	b.n	1b24 <pinctrl_configure_pins+0xc8>
    1b80:	f8c5 4560 	str.w	r4, [r5, #1376]	; 0x560
    1b84:	1c60      	adds	r0, r4, #1
    1b86:	f8db 3000 	ldr.w	r3, [fp]
    1b8a:	d0a5      	beq.n	1ad8 <pinctrl_configure_pins+0x7c>
    1b8c:	f3c3 4300 	ubfx	r3, r3, #16, #1
    1b90:	2b00      	cmp	r3, #0
    1b92:	d0ba      	beq.n	1b0a <pinctrl_configure_pins+0xae>
    1b94:	2601      	movs	r6, #1
    1b96:	a803      	add	r0, sp, #12
    1b98:	9403      	str	r4, [sp, #12]
    1b9a:	f7ff ff4d 	bl	1a38 <nrf_gpio_pin_port_decode>
    1b9e:	9b03      	ldr	r3, [sp, #12]
    1ba0:	fa06 f303 	lsl.w	r3, r6, r3
    1ba4:	6083      	str	r3, [r0, #8]
    1ba6:	4632      	mov	r2, r6
    1ba8:	e7c3      	b.n	1b32 <pinctrl_configure_pins+0xd6>
    1baa:	f8c5 4564 	str.w	r4, [r5, #1380]	; 0x564
    1bae:	e7e9      	b.n	1b84 <pinctrl_configure_pins+0x128>
    1bb0:	f8c5 4568 	str.w	r4, [r5, #1384]	; 0x568
    1bb4:	e7e6      	b.n	1b84 <pinctrl_configure_pins+0x128>
    1bb6:	f8c5 456c 	str.w	r4, [r5, #1388]	; 0x56c
    1bba:	e7e3      	b.n	1b84 <pinctrl_configure_pins+0x128>
    1bbc:	f8c5 4524 	str.w	r4, [r5, #1316]	; 0x524
    1bc0:	1c62      	adds	r2, r4, #1
    1bc2:	d089      	beq.n	1ad8 <pinctrl_configure_pins+0x7c>
    1bc4:	2601      	movs	r6, #1
    1bc6:	2200      	movs	r2, #0
    1bc8:	e7b3      	b.n	1b32 <pinctrl_configure_pins+0xd6>
    1bca:	f8c5 4528 	str.w	r4, [r5, #1320]	; 0x528
    1bce:	e781      	b.n	1ad4 <pinctrl_configure_pins+0x78>
    1bd0:	f8c5 4530 	str.w	r4, [r5, #1328]	; 0x530
    1bd4:	e7f4      	b.n	1bc0 <pinctrl_configure_pins+0x164>
    1bd6:	f8c5 4534 	str.w	r4, [r5, #1332]	; 0x534
    1bda:	e7f1      	b.n	1bc0 <pinctrl_configure_pins+0x164>
    1bdc:	f8c5 4538 	str.w	r4, [r5, #1336]	; 0x538
    1be0:	e7ee      	b.n	1bc0 <pinctrl_configure_pins+0x164>
    1be2:	f8c5 453c 	str.w	r4, [r5, #1340]	; 0x53c
    1be6:	e775      	b.n	1ad4 <pinctrl_configure_pins+0x78>
    1be8:	f06f 0015 	mvn.w	r0, #21
    1bec:	e746      	b.n	1a7c <pinctrl_configure_pins+0x20>
    1bee:	f06f 0085 	mvn.w	r0, #133	; 0x85
    1bf2:	e743      	b.n	1a7c <pinctrl_configure_pins+0x20>
    1bf4:	00005431 	.word	0x00005431
    1bf8:	fffcf0f0 	.word	0xfffcf0f0

00001bfc <uarte_nrfx_poll_out>:
    1bfc:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    1c00:	4604      	mov	r4, r0
    1c02:	460d      	mov	r5, r1
    1c04:	6847      	ldr	r7, [r0, #4]
    1c06:	f002 ff1b 	bl	4a40 <k_is_in_isr>
    1c0a:	f04f 0820 	mov.w	r8, #32
    1c0e:	b988      	cbnz	r0, 1c34 <uarte_nrfx_poll_out+0x38>
    1c10:	4b26      	ldr	r3, [pc, #152]	; (1cac <uarte_nrfx_poll_out+0xb0>)
    1c12:	781b      	ldrb	r3, [r3, #0]
    1c14:	b173      	cbz	r3, 1c34 <uarte_nrfx_poll_out+0x38>
    1c16:	2664      	movs	r6, #100	; 0x64
    1c18:	6860      	ldr	r0, [r4, #4]
    1c1a:	f002 fd44 	bl	46a6 <is_tx_ready.isra.0>
    1c1e:	b9f0      	cbnz	r0, 1c5e <uarte_nrfx_poll_out+0x62>
    1c20:	2001      	movs	r0, #1
    1c22:	f002 fd82 	bl	472a <nrfx_busy_wait>
    1c26:	3e01      	subs	r6, #1
    1c28:	d1f6      	bne.n	1c18 <uarte_nrfx_poll_out+0x1c>
    1c2a:	2100      	movs	r1, #0
    1c2c:	2021      	movs	r0, #33	; 0x21
    1c2e:	f001 fd41 	bl	36b4 <z_impl_k_sleep>
    1c32:	e7f0      	b.n	1c16 <uarte_nrfx_poll_out+0x1a>
    1c34:	f3ef 8611 	mrs	r6, BASEPRI
    1c38:	4631      	mov	r1, r6
    1c3a:	f388 8812 	msr	BASEPRI_MAX, r8
    1c3e:	f3bf 8f6f 	isb	sy
    1c42:	6860      	ldr	r0, [r4, #4]
    1c44:	f002 fd2f 	bl	46a6 <is_tx_ready.isra.0>
    1c48:	b9a8      	cbnz	r0, 1c76 <uarte_nrfx_poll_out+0x7a>
    1c4a:	f386 8811 	msr	BASEPRI, r6
    1c4e:	f3bf 8f6f 	isb	sy
    1c52:	e7ef      	b.n	1c34 <uarte_nrfx_poll_out+0x38>
    1c54:	f386 8811 	msr	BASEPRI, r6
    1c58:	f3bf 8f6f 	isb	sy
    1c5c:	e7e5      	b.n	1c2a <uarte_nrfx_poll_out+0x2e>
    1c5e:	f3ef 8611 	mrs	r6, BASEPRI
    1c62:	4631      	mov	r1, r6
    1c64:	f388 8812 	msr	BASEPRI_MAX, r8
    1c68:	f3bf 8f6f 	isb	sy
    1c6c:	6860      	ldr	r0, [r4, #4]
    1c6e:	f002 fd1a 	bl	46a6 <is_tx_ready.isra.0>
    1c72:	2800      	cmp	r0, #0
    1c74:	d0ee      	beq.n	1c54 <uarte_nrfx_poll_out+0x58>
    1c76:	69fb      	ldr	r3, [r7, #28]
    1c78:	2000      	movs	r0, #0
    1c7a:	701d      	strb	r5, [r3, #0]
    1c7c:	6863      	ldr	r3, [r4, #4]
    1c7e:	69fa      	ldr	r2, [r7, #28]
    1c80:	681b      	ldr	r3, [r3, #0]
    1c82:	f8c3 2544 	str.w	r2, [r3, #1348]	; 0x544
    1c86:	2201      	movs	r2, #1
    1c88:	f8c3 2548 	str.w	r2, [r3, #1352]	; 0x548
    1c8c:	f8c3 0120 	str.w	r0, [r3, #288]	; 0x120
    1c90:	f8d3 4120 	ldr.w	r4, [r3, #288]	; 0x120
    1c94:	f8c3 0158 	str.w	r0, [r3, #344]	; 0x158
    1c98:	f8d3 0158 	ldr.w	r0, [r3, #344]	; 0x158
    1c9c:	609a      	str	r2, [r3, #8]
    1c9e:	f381 8811 	msr	BASEPRI, r1
    1ca2:	f3bf 8f6f 	isb	sy
    1ca6:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    1caa:	bf00      	nop
    1cac:	2000040d 	.word	0x2000040d

00001cb0 <uarte_0_init>:
    1cb0:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    1cb2:	4605      	mov	r5, r0
    1cb4:	2200      	movs	r2, #0
    1cb6:	2101      	movs	r1, #1
    1cb8:	2008      	movs	r0, #8
    1cba:	f7fe ffb7 	bl	c2c <z_arm_irq_priority_set>
    1cbe:	2008      	movs	r0, #8
    1cc0:	f7fe ff98 	bl	bf4 <arch_irq_enable>
    1cc4:	686b      	ldr	r3, [r5, #4]
    1cc6:	691a      	ldr	r2, [r3, #16]
    1cc8:	6818      	ldr	r0, [r3, #0]
    1cca:	f8c0 2524 	str.w	r2, [r0, #1316]	; 0x524
    1cce:	7d99      	ldrb	r1, [r3, #22]
    1cd0:	7d5a      	ldrb	r2, [r3, #21]
    1cd2:	430a      	orrs	r2, r1
    1cd4:	8b19      	ldrh	r1, [r3, #24]
    1cd6:	7d1b      	ldrb	r3, [r3, #20]
    1cd8:	430b      	orrs	r3, r1
    1cda:	4313      	orrs	r3, r2
    1cdc:	f8c0 356c 	str.w	r3, [r0, #1388]	; 0x56c
    1ce0:	686e      	ldr	r6, [r5, #4]
    1ce2:	e9d6 4300 	ldrd	r4, r3, [r6]
    1ce6:	f013 0301 	ands.w	r3, r3, #1
    1cea:	d048      	beq.n	1d7e <uarte_0_init+0xce>
    1cec:	692f      	ldr	r7, [r5, #16]
    1cee:	f107 0008 	add.w	r0, r7, #8
    1cf2:	f002 fd2d 	bl	4750 <nrfx_gppi_channel_alloc>
    1cf6:	4b30      	ldr	r3, [pc, #192]	; (1db8 <uarte_0_init+0x108>)
    1cf8:	4298      	cmp	r0, r3
    1cfa:	d15a      	bne.n	1db2 <uarte_0_init+0x102>
    1cfc:	7a38      	ldrb	r0, [r7, #8]
    1cfe:	f104 020c 	add.w	r2, r4, #12
    1d02:	f504 7190 	add.w	r1, r4, #288	; 0x120
    1d06:	f002 fd1c 	bl	4742 <nrfx_gppi_channel_endpoints_setup>
    1d0a:	7a38      	ldrb	r0, [r7, #8]
    1d0c:	2701      	movs	r7, #1
    1d0e:	fa07 f000 	lsl.w	r0, r7, r0
    1d12:	f000 fb89 	bl	2428 <nrfx_gppi_channels_enable>
    1d16:	2308      	movs	r3, #8
    1d18:	f8c4 3500 	str.w	r3, [r4, #1280]	; 0x500
    1d1c:	69f3      	ldr	r3, [r6, #28]
    1d1e:	f8c4 3544 	str.w	r3, [r4, #1348]	; 0x544
    1d22:	2300      	movs	r3, #0
    1d24:	f8c4 3548 	str.w	r3, [r4, #1352]	; 0x548
    1d28:	60a7      	str	r7, [r4, #8]
    1d2a:	f8d4 3158 	ldr.w	r3, [r4, #344]	; 0x158
    1d2e:	2b00      	cmp	r3, #0
    1d30:	d0fb      	beq.n	1d2a <uarte_0_init+0x7a>
    1d32:	2100      	movs	r1, #0
    1d34:	f8c4 1500 	str.w	r1, [r4, #1280]	; 0x500
    1d38:	686b      	ldr	r3, [r5, #4]
    1d3a:	aa01      	add	r2, sp, #4
    1d3c:	68dc      	ldr	r4, [r3, #12]
    1d3e:	4620      	mov	r0, r4
    1d40:	f002 fc84 	bl	464c <pinctrl_lookup_state>
    1d44:	2800      	cmp	r0, #0
    1d46:	db05      	blt.n	1d54 <uarte_0_init+0xa4>
    1d48:	9b01      	ldr	r3, [sp, #4]
    1d4a:	6822      	ldr	r2, [r4, #0]
    1d4c:	7919      	ldrb	r1, [r3, #4]
    1d4e:	6818      	ldr	r0, [r3, #0]
    1d50:	f7ff fe84 	bl	1a5c <pinctrl_configure_pins>
    1d54:	2108      	movs	r1, #8
    1d56:	686a      	ldr	r2, [r5, #4]
    1d58:	6813      	ldr	r3, [r2, #0]
    1d5a:	f8c3 1500 	str.w	r1, [r3, #1280]	; 0x500
    1d5e:	7a11      	ldrb	r1, [r2, #8]
    1d60:	b951      	cbnz	r1, 1d78 <uarte_0_init+0xc8>
    1d62:	6a12      	ldr	r2, [r2, #32]
    1d64:	f8c3 2534 	str.w	r2, [r3, #1332]	; 0x534
    1d68:	2201      	movs	r2, #1
    1d6a:	f8c3 2538 	str.w	r2, [r3, #1336]	; 0x538
    1d6e:	f8c3 1110 	str.w	r1, [r3, #272]	; 0x110
    1d72:	f8d3 1110 	ldr.w	r1, [r3, #272]	; 0x110
    1d76:	601a      	str	r2, [r3, #0]
    1d78:	2000      	movs	r0, #0
    1d7a:	b003      	add	sp, #12
    1d7c:	bdf0      	pop	{r4, r5, r6, r7, pc}
    1d7e:	2208      	movs	r2, #8
    1d80:	f8c4 2500 	str.w	r2, [r4, #1280]	; 0x500
    1d84:	69f2      	ldr	r2, [r6, #28]
    1d86:	f8c4 2544 	str.w	r2, [r4, #1348]	; 0x544
    1d8a:	f8c4 3548 	str.w	r3, [r4, #1352]	; 0x548
    1d8e:	2301      	movs	r3, #1
    1d90:	60a3      	str	r3, [r4, #8]
    1d92:	f8d4 3120 	ldr.w	r3, [r4, #288]	; 0x120
    1d96:	2b00      	cmp	r3, #0
    1d98:	d0fb      	beq.n	1d92 <uarte_0_init+0xe2>
    1d9a:	2300      	movs	r3, #0
    1d9c:	f8c4 3120 	str.w	r3, [r4, #288]	; 0x120
    1da0:	f8d4 3120 	ldr.w	r3, [r4, #288]	; 0x120
    1da4:	2301      	movs	r3, #1
    1da6:	60e3      	str	r3, [r4, #12]
    1da8:	f44f 7380 	mov.w	r3, #256	; 0x100
    1dac:	f8c4 3304 	str.w	r3, [r4, #772]	; 0x304
    1db0:	e7bb      	b.n	1d2a <uarte_0_init+0x7a>
    1db2:	f06f 0004 	mvn.w	r0, #4
    1db6:	e7e0      	b.n	1d7a <uarte_0_init+0xca>
    1db8:	0bad0000 	.word	0x0bad0000

00001dbc <compare_int_lock>:
    1dbc:	2301      	movs	r3, #1
    1dbe:	4083      	lsls	r3, r0
    1dc0:	b570      	push	{r4, r5, r6, lr}
    1dc2:	43dc      	mvns	r4, r3
    1dc4:	4a0b      	ldr	r2, [pc, #44]	; (1df4 <compare_int_lock+0x38>)
    1dc6:	e8d2 1fef 	ldaex	r1, [r2]
    1dca:	ea01 0504 	and.w	r5, r1, r4
    1dce:	e8c2 5fe6 	stlex	r6, r5, [r2]
    1dd2:	2e00      	cmp	r6, #0
    1dd4:	d1f7      	bne.n	1dc6 <compare_int_lock+0xa>
    1dd6:	f44f 3280 	mov.w	r2, #65536	; 0x10000
    1dda:	4082      	lsls	r2, r0
    1ddc:	4806      	ldr	r0, [pc, #24]	; (1df8 <compare_int_lock+0x3c>)
    1dde:	f8c0 2308 	str.w	r2, [r0, #776]	; 0x308
    1de2:	f3bf 8f5f 	dmb	sy
    1de6:	f3bf 8f6f 	isb	sy
    1dea:	420b      	tst	r3, r1
    1dec:	bf14      	ite	ne
    1dee:	2001      	movne	r0, #1
    1df0:	2000      	moveq	r0, #0
    1df2:	bd70      	pop	{r4, r5, r6, pc}
    1df4:	200003c8 	.word	0x200003c8
    1df8:	50015000 	.word	0x50015000

00001dfc <sys_clock_timeout_handler>:
    1dfc:	b470      	push	{r4, r5, r6}
    1dfe:	490e      	ldr	r1, [pc, #56]	; (1e38 <sys_clock_timeout_handler+0x3c>)
    1e00:	f022 467f 	bic.w	r6, r2, #4278190080	; 0xff000000
    1e04:	e9d1 3400 	ldrd	r3, r4, [r1]
    1e08:	1ad0      	subs	r0, r2, r3
    1e0a:	18c3      	adds	r3, r0, r3
    1e0c:	f144 0400 	adc.w	r4, r4, #0
    1e10:	e9c1 3400 	strd	r3, r4, [r1]
    1e14:	f5a6 1300 	sub.w	r3, r6, #2097152	; 0x200000
    1e18:	f5b3 0f40 	cmp.w	r3, #12582912	; 0xc00000
    1e1c:	d209      	bcs.n	1e32 <sys_clock_timeout_handler+0x36>
    1e1e:	4b07      	ldr	r3, [pc, #28]	; (1e3c <sys_clock_timeout_handler+0x40>)
    1e20:	681b      	ldr	r3, [r3, #0]
    1e22:	0a1a      	lsrs	r2, r3, #8
    1e24:	061b      	lsls	r3, r3, #24
    1e26:	199c      	adds	r4, r3, r6
    1e28:	4b05      	ldr	r3, [pc, #20]	; (1e40 <sys_clock_timeout_handler+0x44>)
    1e2a:	f142 0500 	adc.w	r5, r2, #0
    1e2e:	e9c3 4500 	strd	r4, r5, [r3]
    1e32:	bc70      	pop	{r4, r5, r6}
    1e34:	f001 bdc2 	b.w	39bc <sys_clock_announce>
    1e38:	200000d0 	.word	0x200000d0
    1e3c:	200003cc 	.word	0x200003cc
    1e40:	200000d8 	.word	0x200000d8

00001e44 <compare_int_unlock>:
    1e44:	b1d9      	cbz	r1, 1e7e <compare_int_unlock+0x3a>
    1e46:	2301      	movs	r3, #1
    1e48:	4a0d      	ldr	r2, [pc, #52]	; (1e80 <compare_int_unlock+0x3c>)
    1e4a:	4083      	lsls	r3, r0
    1e4c:	e8d2 cfef 	ldaex	ip, [r2]
    1e50:	ea4c 0c03 	orr.w	ip, ip, r3
    1e54:	e8c2 cfe1 	stlex	r1, ip, [r2]
    1e58:	2900      	cmp	r1, #0
    1e5a:	d1f7      	bne.n	1e4c <compare_int_unlock+0x8>
    1e5c:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    1e60:	4a08      	ldr	r2, [pc, #32]	; (1e84 <compare_int_unlock+0x40>)
    1e62:	4083      	lsls	r3, r0
    1e64:	f8c2 3304 	str.w	r3, [r2, #772]	; 0x304
    1e68:	4b07      	ldr	r3, [pc, #28]	; (1e88 <compare_int_unlock+0x44>)
    1e6a:	e8d3 3faf 	lda	r3, [r3]
    1e6e:	40c3      	lsrs	r3, r0
    1e70:	07db      	lsls	r3, r3, #31
    1e72:	bf42      	ittt	mi
    1e74:	f44f 1200 	movmi.w	r2, #2097152	; 0x200000
    1e78:	4b04      	ldrmi	r3, [pc, #16]	; (1e8c <compare_int_unlock+0x48>)
    1e7a:	f8c3 2100 	strmi.w	r2, [r3, #256]	; 0x100
    1e7e:	4770      	bx	lr
    1e80:	200003c8 	.word	0x200003c8
    1e84:	50015000 	.word	0x50015000
    1e88:	200003c4 	.word	0x200003c4
    1e8c:	e000e100 	.word	0xe000e100

00001e90 <z_nrf_rtc_timer_read>:
    1e90:	4b0d      	ldr	r3, [pc, #52]	; (1ec8 <z_nrf_rtc_timer_read+0x38>)
    1e92:	6818      	ldr	r0, [r3, #0]
    1e94:	0a01      	lsrs	r1, r0, #8
    1e96:	0600      	lsls	r0, r0, #24
    1e98:	f3bf 8f5f 	dmb	sy
    1e9c:	4b0b      	ldr	r3, [pc, #44]	; (1ecc <z_nrf_rtc_timer_read+0x3c>)
    1e9e:	f8d3 3504 	ldr.w	r3, [r3, #1284]	; 0x504
    1ea2:	1818      	adds	r0, r3, r0
    1ea4:	f141 0100 	adc.w	r1, r1, #0
    1ea8:	f5b3 1f80 	cmp.w	r3, #1048576	; 0x100000
    1eac:	d20a      	bcs.n	1ec4 <z_nrf_rtc_timer_read+0x34>
    1eae:	4b08      	ldr	r3, [pc, #32]	; (1ed0 <z_nrf_rtc_timer_read+0x40>)
    1eb0:	e9d3 2300 	ldrd	r2, r3, [r3]
    1eb4:	4290      	cmp	r0, r2
    1eb6:	eb71 0303 	sbcs.w	r3, r1, r3
    1eba:	d203      	bcs.n	1ec4 <z_nrf_rtc_timer_read+0x34>
    1ebc:	f110 7080 	adds.w	r0, r0, #16777216	; 0x1000000
    1ec0:	f141 0100 	adc.w	r1, r1, #0
    1ec4:	4770      	bx	lr
    1ec6:	bf00      	nop
    1ec8:	200003cc 	.word	0x200003cc
    1ecc:	50015000 	.word	0x50015000
    1ed0:	200000d8 	.word	0x200000d8

00001ed4 <compare_set>:
    1ed4:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    1ed8:	b085      	sub	sp, #20
    1eda:	4616      	mov	r6, r2
    1edc:	461f      	mov	r7, r3
    1ede:	4604      	mov	r4, r0
    1ee0:	f89d a040 	ldrb.w	sl, [sp, #64]	; 0x40
    1ee4:	f7ff ff6a 	bl	1dbc <compare_int_lock>
    1ee8:	9001      	str	r0, [sp, #4]
    1eea:	f7ff ffd1 	bl	1e90 <z_nrf_rtc_timer_read>
    1eee:	42b0      	cmp	r0, r6
    1ef0:	eb71 0307 	sbcs.w	r3, r1, r7
    1ef4:	d252      	bcs.n	1f9c <compare_set+0xc8>
    1ef6:	4b3b      	ldr	r3, [pc, #236]	; (1fe4 <compare_set+0x110>)
    1ef8:	1a30      	subs	r0, r6, r0
    1efa:	eb67 0101 	sbc.w	r1, r7, r1
    1efe:	4298      	cmp	r0, r3
    1f00:	f171 0100 	sbcs.w	r1, r1, #0
    1f04:	d24d      	bcs.n	1fa2 <compare_set+0xce>
    1f06:	4b38      	ldr	r3, [pc, #224]	; (1fe8 <compare_set+0x114>)
    1f08:	eb03 1304 	add.w	r3, r3, r4, lsl #4
    1f0c:	e9d3 2302 	ldrd	r2, r3, [r3, #8]
    1f10:	429f      	cmp	r7, r3
    1f12:	bf08      	it	eq
    1f14:	4296      	cmpeq	r6, r2
    1f16:	d058      	beq.n	1fca <compare_set+0xf6>
    1f18:	f44f 3880 	mov.w	r8, #65536	; 0x10000
    1f1c:	4933      	ldr	r1, [pc, #204]	; (1fec <compare_set+0x118>)
    1f1e:	fa08 f804 	lsl.w	r8, r8, r4
    1f22:	4620      	mov	r0, r4
    1f24:	f026 4b7f 	bic.w	fp, r6, #4278190080	; 0xff000000
    1f28:	f8c1 8348 	str.w	r8, [r1, #840]	; 0x348
    1f2c:	f002 fbec 	bl	4708 <event_clear>
    1f30:	f04f 0903 	mov.w	r9, #3
    1f34:	4658      	mov	r0, fp
    1f36:	f104 0550 	add.w	r5, r4, #80	; 0x50
    1f3a:	00ad      	lsls	r5, r5, #2
    1f3c:	b2ad      	uxth	r5, r5
    1f3e:	f105 2550 	add.w	r5, r5, #1342197760	; 0x50005000
    1f42:	f504 73a8 	add.w	r3, r4, #336	; 0x150
    1f46:	f505 3580 	add.w	r5, r5, #65536	; 0x10000
    1f4a:	9302      	str	r3, [sp, #8]
    1f4c:	9a02      	ldr	r2, [sp, #8]
    1f4e:	f020 437f 	bic.w	r3, r0, #4278190080	; 0xff000000
    1f52:	f841 3022 	str.w	r3, [r1, r2, lsl #2]
    1f56:	f8c1 8344 	str.w	r8, [r1, #836]	; 0x344
    1f5a:	f8d1 3504 	ldr.w	r3, [r1, #1284]	; 0x504
    1f5e:	4a24      	ldr	r2, [pc, #144]	; (1ff0 <compare_set+0x11c>)
    1f60:	1ac0      	subs	r0, r0, r3
    1f62:	3803      	subs	r0, #3
    1f64:	f020 407f 	bic.w	r0, r0, #4278190080	; 0xff000000
    1f68:	4290      	cmp	r0, r2
    1f6a:	d92e      	bls.n	1fca <compare_set+0xf6>
    1f6c:	6828      	ldr	r0, [r5, #0]
    1f6e:	b168      	cbz	r0, 1f8c <compare_set+0xb8>
    1f70:	f8d1 3504 	ldr.w	r3, [r1, #1284]	; 0x504
    1f74:	eba3 000b 	sub.w	r0, r3, fp
    1f78:	f020 407f 	bic.w	r0, r0, #4278190080	; 0xff000000
    1f7c:	f5b0 0f00 	cmp.w	r0, #8388608	; 0x800000
    1f80:	9303      	str	r3, [sp, #12]
    1f82:	d922      	bls.n	1fca <compare_set+0xf6>
    1f84:	4620      	mov	r0, r4
    1f86:	f002 fbbf 	bl	4708 <event_clear>
    1f8a:	9b03      	ldr	r3, [sp, #12]
    1f8c:	f1ba 0f00 	cmp.w	sl, #0
    1f90:	d107      	bne.n	1fa2 <compare_set+0xce>
    1f92:	eb09 0003 	add.w	r0, r9, r3
    1f96:	f109 0901 	add.w	r9, r9, #1
    1f9a:	e7d7      	b.n	1f4c <compare_set+0x78>
    1f9c:	f1ba 0f00 	cmp.w	sl, #0
    1fa0:	d009      	beq.n	1fb6 <compare_set+0xe2>
    1fa2:	f06f 0515 	mvn.w	r5, #21
    1fa6:	4620      	mov	r0, r4
    1fa8:	9901      	ldr	r1, [sp, #4]
    1faa:	f7ff ff4b 	bl	1e44 <compare_int_unlock>
    1fae:	4628      	mov	r0, r5
    1fb0:	b005      	add	sp, #20
    1fb2:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    1fb6:	2301      	movs	r3, #1
    1fb8:	4a0e      	ldr	r2, [pc, #56]	; (1ff4 <compare_set+0x120>)
    1fba:	40a3      	lsls	r3, r4
    1fbc:	e8d2 0fef 	ldaex	r0, [r2]
    1fc0:	4318      	orrs	r0, r3
    1fc2:	e8c2 0fe1 	stlex	r1, r0, [r2]
    1fc6:	2900      	cmp	r1, #0
    1fc8:	d1f8      	bne.n	1fbc <compare_set+0xe8>
    1fca:	4907      	ldr	r1, [pc, #28]	; (1fe8 <compare_set+0x114>)
    1fcc:	980e      	ldr	r0, [sp, #56]	; 0x38
    1fce:	0123      	lsls	r3, r4, #4
    1fd0:	50c8      	str	r0, [r1, r3]
    1fd2:	9b0f      	ldr	r3, [sp, #60]	; 0x3c
    1fd4:	eb01 1204 	add.w	r2, r1, r4, lsl #4
    1fd8:	2500      	movs	r5, #0
    1fda:	e9c2 6702 	strd	r6, r7, [r2, #8]
    1fde:	6053      	str	r3, [r2, #4]
    1fe0:	e7e1      	b.n	1fa6 <compare_set+0xd2>
    1fe2:	bf00      	nop
    1fe4:	00800001 	.word	0x00800001
    1fe8:	200000c0 	.word	0x200000c0
    1fec:	50015000 	.word	0x50015000
    1ff0:	007ffffd 	.word	0x007ffffd
    1ff4:	200003c4 	.word	0x200003c4

00001ff8 <sys_clock_driver_init>:
    1ff8:	b57f      	push	{r0, r1, r2, r3, r4, r5, r6, lr}
    1ffa:	2500      	movs	r5, #0
    1ffc:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    2000:	f04f 31ff 	mov.w	r1, #4294967295	; 0xffffffff
    2004:	4c19      	ldr	r4, [pc, #100]	; (206c <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x6c>)
    2006:	4b1a      	ldr	r3, [pc, #104]	; (2070 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x70>)
    2008:	2602      	movs	r6, #2
    200a:	f8c4 3308 	str.w	r3, [r4, #776]	; 0x308
    200e:	f8c4 3348 	str.w	r3, [r4, #840]	; 0x348
    2012:	4b18      	ldr	r3, [pc, #96]	; (2074 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x74>)
    2014:	f8c4 5508 	str.w	r5, [r4, #1288]	; 0x508
    2018:	e9c3 0102 	strd	r0, r1, [r3, #8]
    201c:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    2020:	f44f 1200 	mov.w	r2, #2097152	; 0x200000
    2024:	f8c4 3304 	str.w	r3, [r4, #772]	; 0x304
    2028:	4b13      	ldr	r3, [pc, #76]	; (2078 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x78>)
    202a:	2101      	movs	r1, #1
    202c:	f8c4 6304 	str.w	r6, [r4, #772]	; 0x304
    2030:	2015      	movs	r0, #21
    2032:	f8c3 2180 	str.w	r2, [r3, #384]	; 0x180
    2036:	462a      	mov	r2, r5
    2038:	f7fe fdf8 	bl	c2c <z_arm_irq_priority_set>
    203c:	2015      	movs	r0, #21
    203e:	f7fe fdd9 	bl	bf4 <arch_irq_enable>
    2042:	2301      	movs	r3, #1
    2044:	4a0d      	ldr	r2, [pc, #52]	; (207c <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x7c>)
    2046:	60a3      	str	r3, [r4, #8]
    2048:	6023      	str	r3, [r4, #0]
    204a:	6013      	str	r3, [r2, #0]
    204c:	4b0c      	ldr	r3, [pc, #48]	; (2080 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x80>)
    204e:	4a0d      	ldr	r2, [pc, #52]	; (2084 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x84>)
    2050:	9300      	str	r3, [sp, #0]
    2052:	4628      	mov	r0, r5
    2054:	2300      	movs	r3, #0
    2056:	e9cd 5501 	strd	r5, r5, [sp, #4]
    205a:	f7ff ff3b 	bl	1ed4 <compare_set>
    205e:	4630      	mov	r0, r6
    2060:	f7ff fab6 	bl	15d0 <z_nrf_clock_control_lf_on>
    2064:	4628      	mov	r0, r5
    2066:	b004      	add	sp, #16
    2068:	bd70      	pop	{r4, r5, r6, pc}
    206a:	bf00      	nop
    206c:	50015000 	.word	0x50015000
    2070:	000f0003 	.word	0x000f0003
    2074:	200000c0 	.word	0x200000c0
    2078:	e000e100 	.word	0xe000e100
    207c:	200003c8 	.word	0x200003c8
    2080:	00001dfd 	.word	0x00001dfd
    2084:	007fffff 	.word	0x007fffff

00002088 <rtc_nrf_isr>:
    2088:	e92d 43f7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
    208c:	4b2e      	ldr	r3, [pc, #184]	; (2148 <rtc_nrf_isr+0xc0>)
    208e:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    2092:	0790      	lsls	r0, r2, #30
    2094:	d50b      	bpl.n	20ae <rtc_nrf_isr+0x26>
    2096:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    209a:	b142      	cbz	r2, 20ae <rtc_nrf_isr+0x26>
    209c:	2200      	movs	r2, #0
    209e:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    20a2:	4a2a      	ldr	r2, [pc, #168]	; (214c <rtc_nrf_isr+0xc4>)
    20a4:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    20a8:	6813      	ldr	r3, [r2, #0]
    20aa:	3301      	adds	r3, #1
    20ac:	6013      	str	r3, [r2, #0]
    20ae:	4a26      	ldr	r2, [pc, #152]	; (2148 <rtc_nrf_isr+0xc0>)
    20b0:	f8d2 3304 	ldr.w	r3, [r2, #772]	; 0x304
    20b4:	03d9      	lsls	r1, r3, #15
    20b6:	d526      	bpl.n	2106 <rtc_nrf_isr+0x7e>
    20b8:	4b25      	ldr	r3, [pc, #148]	; (2150 <rtc_nrf_isr+0xc8>)
    20ba:	e8d3 1fef 	ldaex	r1, [r3]
    20be:	f021 0001 	bic.w	r0, r1, #1
    20c2:	e8c3 0fe4 	stlex	r4, r0, [r3]
    20c6:	2c00      	cmp	r4, #0
    20c8:	d1f7      	bne.n	20ba <rtc_nrf_isr+0x32>
    20ca:	07cb      	lsls	r3, r1, #31
    20cc:	d402      	bmi.n	20d4 <rtc_nrf_isr+0x4c>
    20ce:	f8d2 3140 	ldr.w	r3, [r2, #320]	; 0x140
    20d2:	b1c3      	cbz	r3, 2106 <rtc_nrf_isr+0x7e>
    20d4:	2500      	movs	r5, #0
    20d6:	4c1c      	ldr	r4, [pc, #112]	; (2148 <rtc_nrf_isr+0xc0>)
    20d8:	f8c4 5140 	str.w	r5, [r4, #320]	; 0x140
    20dc:	f8d4 3140 	ldr.w	r3, [r4, #320]	; 0x140
    20e0:	f7ff fed6 	bl	1e90 <z_nrf_rtc_timer_read>
    20e4:	f3ef 8211 	mrs	r2, BASEPRI
    20e8:	2320      	movs	r3, #32
    20ea:	f383 8812 	msr	BASEPRI_MAX, r3
    20ee:	f3bf 8f6f 	isb	sy
    20f2:	4b18      	ldr	r3, [pc, #96]	; (2154 <rtc_nrf_isr+0xcc>)
    20f4:	e9d3 6702 	ldrd	r6, r7, [r3, #8]
    20f8:	42b0      	cmp	r0, r6
    20fa:	41b9      	sbcs	r1, r7
    20fc:	d206      	bcs.n	210c <rtc_nrf_isr+0x84>
    20fe:	f382 8811 	msr	BASEPRI, r2
    2102:	f3bf 8f6f 	isb	sy
    2106:	b003      	add	sp, #12
    2108:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    210c:	f04f 38ff 	mov.w	r8, #4294967295	; 0xffffffff
    2110:	e9d3 1000 	ldrd	r1, r0, [r3]
    2114:	f04f 39ff 	mov.w	r9, #4294967295	; 0xffffffff
    2118:	601d      	str	r5, [r3, #0]
    211a:	e9c3 8902 	strd	r8, r9, [r3, #8]
    211e:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    2122:	f8c4 3348 	str.w	r3, [r4, #840]	; 0x348
    2126:	f8c4 5140 	str.w	r5, [r4, #320]	; 0x140
    212a:	f8d4 3140 	ldr.w	r3, [r4, #320]	; 0x140
    212e:	f382 8811 	msr	BASEPRI, r2
    2132:	f3bf 8f6f 	isb	sy
    2136:	2900      	cmp	r1, #0
    2138:	d0e5      	beq.n	2106 <rtc_nrf_isr+0x7e>
    213a:	9000      	str	r0, [sp, #0]
    213c:	4632      	mov	r2, r6
    213e:	463b      	mov	r3, r7
    2140:	4628      	mov	r0, r5
    2142:	4788      	blx	r1
    2144:	e7df      	b.n	2106 <rtc_nrf_isr+0x7e>
    2146:	bf00      	nop
    2148:	50015000 	.word	0x50015000
    214c:	200003cc 	.word	0x200003cc
    2150:	200003c4 	.word	0x200003c4
    2154:	200000c0 	.word	0x200000c0

00002158 <sys_clock_set_timeout>:
    2158:	b530      	push	{r4, r5, lr}
    215a:	1c43      	adds	r3, r0, #1
    215c:	4c12      	ldr	r4, [pc, #72]	; (21a8 <sys_clock_set_timeout+0x50>)
    215e:	b085      	sub	sp, #20
    2160:	d005      	beq.n	216e <sys_clock_set_timeout+0x16>
    2162:	4284      	cmp	r4, r0
    2164:	bfa8      	it	ge
    2166:	4604      	movge	r4, r0
    2168:	2c01      	cmp	r4, #1
    216a:	bfb8      	it	lt
    216c:	2401      	movlt	r4, #1
    216e:	f7ff fe8f 	bl	1e90 <z_nrf_rtc_timer_read>
    2172:	4b0e      	ldr	r3, [pc, #56]	; (21ac <sys_clock_set_timeout+0x54>)
    2174:	4d0c      	ldr	r5, [pc, #48]	; (21a8 <sys_clock_set_timeout+0x50>)
    2176:	e9d3 1300 	ldrd	r1, r3, [r3]
    217a:	1a40      	subs	r0, r0, r1
    217c:	f5b0 0f00 	cmp.w	r0, #8388608	; 0x800000
    2180:	d20f      	bcs.n	21a2 <sys_clock_set_timeout+0x4a>
    2182:	1822      	adds	r2, r4, r0
    2184:	42aa      	cmp	r2, r5
    2186:	bf28      	it	cs
    2188:	462a      	movcs	r2, r5
    218a:	2000      	movs	r0, #0
    218c:	1852      	adds	r2, r2, r1
    218e:	4908      	ldr	r1, [pc, #32]	; (21b0 <sys_clock_set_timeout+0x58>)
    2190:	e9cd 0001 	strd	r0, r0, [sp, #4]
    2194:	9100      	str	r1, [sp, #0]
    2196:	f143 0300 	adc.w	r3, r3, #0
    219a:	f7ff fe9b 	bl	1ed4 <compare_set>
    219e:	b005      	add	sp, #20
    21a0:	bd30      	pop	{r4, r5, pc}
    21a2:	462a      	mov	r2, r5
    21a4:	e7f1      	b.n	218a <sys_clock_set_timeout+0x32>
    21a6:	bf00      	nop
    21a8:	007fffff 	.word	0x007fffff
    21ac:	200000d0 	.word	0x200000d0
    21b0:	00001dfd 	.word	0x00001dfd

000021b4 <sys_clock_elapsed>:
    21b4:	b508      	push	{r3, lr}
    21b6:	f7ff fe6b 	bl	1e90 <z_nrf_rtc_timer_read>
    21ba:	4b02      	ldr	r3, [pc, #8]	; (21c4 <sys_clock_elapsed+0x10>)
    21bc:	681b      	ldr	r3, [r3, #0]
    21be:	1ac0      	subs	r0, r0, r3
    21c0:	bd08      	pop	{r3, pc}
    21c2:	bf00      	nop
    21c4:	200000d0 	.word	0x200000d0

000021c8 <nrf53_errata_42>:
    21c8:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    21cc:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    21d0:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    21d4:	2a07      	cmp	r2, #7
    21d6:	d105      	bne.n	21e4 <nrf53_errata_42+0x1c>
    21d8:	3b02      	subs	r3, #2
    21da:	2b03      	cmp	r3, #3
    21dc:	d802      	bhi.n	21e4 <nrf53_errata_42+0x1c>
    21de:	4a02      	ldr	r2, [pc, #8]	; (21e8 <nrf53_errata_42+0x20>)
    21e0:	5cd0      	ldrb	r0, [r2, r3]
    21e2:	4770      	bx	lr
    21e4:	2000      	movs	r0, #0
    21e6:	4770      	bx	lr
    21e8:	0000544c 	.word	0x0000544c

000021ec <SystemInit>:
    21ec:	b508      	push	{r3, lr}
    21ee:	f7ff ffeb 	bl	21c8 <nrf53_errata_42>
    21f2:	b158      	cbz	r0, 220c <SystemInit+0x20>
    21f4:	4b64      	ldr	r3, [pc, #400]	; (2388 <SystemInit+0x19c>)
    21f6:	f8d3 2a20 	ldr.w	r2, [r3, #2592]	; 0xa20
    21fa:	b93a      	cbnz	r2, 220c <SystemInit+0x20>
    21fc:	210d      	movs	r1, #13
    21fe:	f8c3 1a20 	str.w	r1, [r3, #2592]	; 0xa20
    2202:	2101      	movs	r1, #1
    2204:	f8c3 191c 	str.w	r1, [r3, #2332]	; 0x91c
    2208:	f8c3 291c 	str.w	r2, [r3, #2332]	; 0x91c
    220c:	2200      	movs	r2, #0
    220e:	00d3      	lsls	r3, r2, #3
    2210:	f503 037f 	add.w	r3, r3, #16711680	; 0xff0000
    2214:	f8d3 1300 	ldr.w	r1, [r3, #768]	; 0x300
    2218:	3101      	adds	r1, #1
    221a:	d007      	beq.n	222c <SystemInit+0x40>
    221c:	f8d3 1300 	ldr.w	r1, [r3, #768]	; 0x300
    2220:	3201      	adds	r2, #1
    2222:	f8d3 3304 	ldr.w	r3, [r3, #772]	; 0x304
    2226:	2a20      	cmp	r2, #32
    2228:	600b      	str	r3, [r1, #0]
    222a:	d1f0      	bne.n	220e <SystemInit+0x22>
    222c:	f7ff ffcc 	bl	21c8 <nrf53_errata_42>
    2230:	2800      	cmp	r0, #0
    2232:	f040 80a0 	bne.w	2376 <SystemInit+0x18a>
    2236:	f7ff ffc7 	bl	21c8 <nrf53_errata_42>
    223a:	b140      	cbz	r0, 224e <SystemInit+0x62>
    223c:	4b53      	ldr	r3, [pc, #332]	; (238c <SystemInit+0x1a0>)
    223e:	4a54      	ldr	r2, [pc, #336]	; (2390 <SystemInit+0x1a4>)
    2240:	f8c3 2530 	str.w	r2, [r3, #1328]	; 0x530
    2244:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2248:	2201      	movs	r2, #1
    224a:	f8c3 2558 	str.w	r2, [r3, #1368]	; 0x558
    224e:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    2252:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    2256:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    225a:	2a07      	cmp	r2, #7
    225c:	d109      	bne.n	2272 <SystemInit+0x86>
    225e:	3b02      	subs	r3, #2
    2260:	2b03      	cmp	r3, #3
    2262:	d806      	bhi.n	2272 <SystemInit+0x86>
    2264:	4a4b      	ldr	r2, [pc, #300]	; (2394 <SystemInit+0x1a8>)
    2266:	5cd3      	ldrb	r3, [r2, r3]
    2268:	b11b      	cbz	r3, 2272 <SystemInit+0x86>
    226a:	2200      	movs	r2, #0
    226c:	4b4a      	ldr	r3, [pc, #296]	; (2398 <SystemInit+0x1ac>)
    226e:	f8c3 254c 	str.w	r2, [r3, #1356]	; 0x54c
    2272:	f7ff ffa9 	bl	21c8 <nrf53_errata_42>
    2276:	b150      	cbz	r0, 228e <SystemInit+0xa2>
    2278:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    227c:	f8d3 2400 	ldr.w	r2, [r3, #1024]	; 0x400
    2280:	07d1      	lsls	r1, r2, #31
    2282:	bf42      	ittt	mi
    2284:	2200      	movmi	r2, #0
    2286:	f8c3 2114 	strmi.w	r2, [r3, #276]	; 0x114
    228a:	f8c3 2118 	strmi.w	r2, [r3, #280]	; 0x118
    228e:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    2292:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    2296:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    229a:	2a07      	cmp	r2, #7
    229c:	d109      	bne.n	22b2 <SystemInit+0xc6>
    229e:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    22a2:	f8d3 2400 	ldr.w	r2, [r3, #1024]	; 0x400
    22a6:	07d2      	lsls	r2, r2, #31
    22a8:	bf44      	itt	mi
    22aa:	f06f 0201 	mvnmi.w	r2, #1
    22ae:	f8c3 2400 	strmi.w	r2, [r3, #1024]	; 0x400
    22b2:	f7ff ff89 	bl	21c8 <nrf53_errata_42>
    22b6:	b118      	cbz	r0, 22c0 <SystemInit+0xd4>
    22b8:	2265      	movs	r2, #101	; 0x65
    22ba:	4b33      	ldr	r3, [pc, #204]	; (2388 <SystemInit+0x19c>)
    22bc:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    22c0:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    22c4:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    22c8:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    22cc:	2a07      	cmp	r2, #7
    22ce:	d116      	bne.n	22fe <SystemInit+0x112>
    22d0:	4b31      	ldr	r3, [pc, #196]	; (2398 <SystemInit+0x1ac>)
    22d2:	f8d3 3420 	ldr.w	r3, [r3, #1056]	; 0x420
    22d6:	2b00      	cmp	r3, #0
    22d8:	da11      	bge.n	22fe <SystemInit+0x112>
    22da:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    22de:	2203      	movs	r2, #3
    22e0:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    22e4:	2201      	movs	r2, #1
    22e6:	609a      	str	r2, [r3, #8]
    22e8:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    22ec:	2a00      	cmp	r2, #0
    22ee:	d0fb      	beq.n	22e8 <SystemInit+0xfc>
    22f0:	2200      	movs	r2, #0
    22f2:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    22f6:	2201      	movs	r2, #1
    22f8:	60da      	str	r2, [r3, #12]
    22fa:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    22fe:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    2302:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    2306:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    230a:	2a07      	cmp	r2, #7
    230c:	d123      	bne.n	2356 <SystemInit+0x16a>
    230e:	3b02      	subs	r3, #2
    2310:	2b03      	cmp	r3, #3
    2312:	d802      	bhi.n	231a <SystemInit+0x12e>
    2314:	4a21      	ldr	r2, [pc, #132]	; (239c <SystemInit+0x1b0>)
    2316:	5cd3      	ldrb	r3, [r2, r3]
    2318:	b1eb      	cbz	r3, 2356 <SystemInit+0x16a>
    231a:	227e      	movs	r2, #126	; 0x7e
    231c:	4b1a      	ldr	r3, [pc, #104]	; (2388 <SystemInit+0x19c>)
    231e:	491b      	ldr	r1, [pc, #108]	; (238c <SystemInit+0x1a0>)
    2320:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    2324:	f8c3 293c 	str.w	r2, [r3, #2364]	; 0x93c
    2328:	237f      	movs	r3, #127	; 0x7f
    232a:	4a1d      	ldr	r2, [pc, #116]	; (23a0 <SystemInit+0x1b4>)
    232c:	f8c2 3118 	str.w	r3, [r2, #280]	; 0x118
    2330:	2300      	movs	r3, #0
    2332:	f8c1 3e04 	str.w	r3, [r1, #3588]	; 0xe04
    2336:	f8c1 3e08 	str.w	r3, [r1, #3592]	; 0xe08
    233a:	f501 2148 	add.w	r1, r1, #819200	; 0xc8000
    233e:	f8c1 3110 	str.w	r3, [r1, #272]	; 0x110
    2342:	f8c2 3124 	str.w	r3, [r2, #292]	; 0x124
    2346:	f8c2 312c 	str.w	r3, [r2, #300]	; 0x12c
    234a:	f502 12ff 	add.w	r2, r2, #2088960	; 0x1fe000
    234e:	f502 5280 	add.w	r2, r2, #4096	; 0x1000
    2352:	f8c2 32a0 	str.w	r3, [r2, #672]	; 0x2a0
    2356:	4a13      	ldr	r2, [pc, #76]	; (23a4 <SystemInit+0x1b8>)
    2358:	f8d2 308c 	ldr.w	r3, [r2, #140]	; 0x8c
    235c:	f443 6340 	orr.w	r3, r3, #3072	; 0xc00
    2360:	f8c2 308c 	str.w	r3, [r2, #140]	; 0x8c
    2364:	4a10      	ldr	r2, [pc, #64]	; (23a8 <SystemInit+0x1bc>)
    2366:	4b11      	ldr	r3, [pc, #68]	; (23ac <SystemInit+0x1c0>)
    2368:	6811      	ldr	r1, [r2, #0]
    236a:	f8c3 1544 	str.w	r1, [r3, #1348]	; 0x544
    236e:	69d2      	ldr	r2, [r2, #28]
    2370:	f8c3 254c 	str.w	r2, [r3, #1356]	; 0x54c
    2374:	bd08      	pop	{r3, pc}
    2376:	2229      	movs	r2, #41	; 0x29
    2378:	4b03      	ldr	r3, [pc, #12]	; (2388 <SystemInit+0x19c>)
    237a:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    237e:	2203      	movs	r2, #3
    2380:	f8c3 273c 	str.w	r2, [r3, #1852]	; 0x73c
    2384:	e757      	b.n	2236 <SystemInit+0x4a>
    2386:	bf00      	nop
    2388:	50004000 	.word	0x50004000
    238c:	50039000 	.word	0x50039000
    2390:	beef0044 	.word	0xbeef0044
    2394:	00005448 	.word	0x00005448
    2398:	50032000 	.word	0x50032000
    239c:	00005444 	.word	0x00005444
    23a0:	50002000 	.word	0x50002000
    23a4:	e000ed00 	.word	0xe000ed00
    23a8:	00ff8000 	.word	0x00ff8000
    23ac:	50006000 	.word	0x50006000

000023b0 <nrfx_flag32_alloc>:
    23b0:	b530      	push	{r4, r5, lr}
    23b2:	6804      	ldr	r4, [r0, #0]
    23b4:	b1ac      	cbz	r4, 23e2 <nrfx_flag32_alloc+0x32>
    23b6:	fab4 f384 	clz	r3, r4
    23ba:	2201      	movs	r2, #1
    23bc:	f1c3 031f 	rsb	r3, r3, #31
    23c0:	b2db      	uxtb	r3, r3
    23c2:	409a      	lsls	r2, r3
    23c4:	ea24 0202 	bic.w	r2, r4, r2
    23c8:	e8d0 5fef 	ldaex	r5, [r0]
    23cc:	42a5      	cmp	r5, r4
    23ce:	d104      	bne.n	23da <nrfx_flag32_alloc+0x2a>
    23d0:	e8c0 2fec 	stlex	ip, r2, [r0]
    23d4:	f1bc 0f00 	cmp.w	ip, #0
    23d8:	d1f6      	bne.n	23c8 <nrfx_flag32_alloc+0x18>
    23da:	d1ea      	bne.n	23b2 <nrfx_flag32_alloc+0x2>
    23dc:	4802      	ldr	r0, [pc, #8]	; (23e8 <nrfx_flag32_alloc+0x38>)
    23de:	700b      	strb	r3, [r1, #0]
    23e0:	bd30      	pop	{r4, r5, pc}
    23e2:	4802      	ldr	r0, [pc, #8]	; (23ec <nrfx_flag32_alloc+0x3c>)
    23e4:	e7fc      	b.n	23e0 <nrfx_flag32_alloc+0x30>
    23e6:	bf00      	nop
    23e8:	0bad0000 	.word	0x0bad0000
    23ec:	0bad0002 	.word	0x0bad0002

000023f0 <nrfx_flag32_free>:
    23f0:	b510      	push	{r4, lr}
    23f2:	6803      	ldr	r3, [r0, #0]
    23f4:	40cb      	lsrs	r3, r1
    23f6:	07db      	lsls	r3, r3, #31
    23f8:	d410      	bmi.n	241c <nrfx_flag32_free+0x2c>
    23fa:	2301      	movs	r3, #1
    23fc:	408b      	lsls	r3, r1
    23fe:	6802      	ldr	r2, [r0, #0]
    2400:	ea43 0102 	orr.w	r1, r3, r2
    2404:	e8d0 4fef 	ldaex	r4, [r0]
    2408:	4294      	cmp	r4, r2
    240a:	d104      	bne.n	2416 <nrfx_flag32_free+0x26>
    240c:	e8c0 1fec 	stlex	ip, r1, [r0]
    2410:	f1bc 0f00 	cmp.w	ip, #0
    2414:	d1f6      	bne.n	2404 <nrfx_flag32_free+0x14>
    2416:	d1f2      	bne.n	23fe <nrfx_flag32_free+0xe>
    2418:	4801      	ldr	r0, [pc, #4]	; (2420 <nrfx_flag32_free+0x30>)
    241a:	bd10      	pop	{r4, pc}
    241c:	4801      	ldr	r0, [pc, #4]	; (2424 <nrfx_flag32_free+0x34>)
    241e:	e7fc      	b.n	241a <nrfx_flag32_free+0x2a>
    2420:	0bad0000 	.word	0x0bad0000
    2424:	0bad0004 	.word	0x0bad0004

00002428 <nrfx_gppi_channels_enable>:
    2428:	4b01      	ldr	r3, [pc, #4]	; (2430 <nrfx_gppi_channels_enable+0x8>)
    242a:	f8c3 0504 	str.w	r0, [r3, #1284]	; 0x504
    242e:	4770      	bx	lr
    2430:	50017000 	.word	0x50017000

00002434 <nrfx_clock_init>:
    2434:	4b04      	ldr	r3, [pc, #16]	; (2448 <nrfx_clock_init+0x14>)
    2436:	791a      	ldrb	r2, [r3, #4]
    2438:	b922      	cbnz	r2, 2444 <nrfx_clock_init+0x10>
    243a:	2201      	movs	r2, #1
    243c:	6018      	str	r0, [r3, #0]
    243e:	711a      	strb	r2, [r3, #4]
    2440:	4802      	ldr	r0, [pc, #8]	; (244c <nrfx_clock_init+0x18>)
    2442:	4770      	bx	lr
    2444:	4802      	ldr	r0, [pc, #8]	; (2450 <nrfx_clock_init+0x1c>)
    2446:	4770      	bx	lr
    2448:	200003d0 	.word	0x200003d0
    244c:	0bad0000 	.word	0x0bad0000
    2450:	0bad000c 	.word	0x0bad000c

00002454 <nrfx_clock_enable>:
    2454:	b508      	push	{r3, lr}
    2456:	4b0a      	ldr	r3, [pc, #40]	; (2480 <nrfx_clock_enable+0x2c>)
    2458:	681b      	ldr	r3, [r3, #0]
    245a:	b133      	cbz	r3, 246a <nrfx_clock_enable+0x16>
    245c:	2005      	movs	r0, #5
    245e:	f7fe fbd7 	bl	c10 <arch_irq_is_enabled>
    2462:	b910      	cbnz	r0, 246a <nrfx_clock_enable+0x16>
    2464:	2005      	movs	r0, #5
    2466:	f7fe fbc5 	bl	bf4 <arch_irq_enable>
    246a:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    246e:	2201      	movs	r2, #1
    2470:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    2474:	f8c3 2514 	str.w	r2, [r3, #1300]	; 0x514
    2478:	f8c3 2580 	str.w	r2, [r3, #1408]	; 0x580
    247c:	bd08      	pop	{r3, pc}
    247e:	bf00      	nop
    2480:	200003d0 	.word	0x200003d0

00002484 <nrfx_clock_start>:
    2484:	b510      	push	{r4, lr}
    2486:	2803      	cmp	r0, #3
    2488:	d845      	bhi.n	2516 <nrfx_clock_start+0x92>
    248a:	e8df f000 	tbb	[pc, r0]
    248e:	0218      	.short	0x0218
    2490:	4f55      	.short	0x4f55
    2492:	2200      	movs	r2, #0
    2494:	f44f 7380 	mov.w	r3, #256	; 0x100
    2498:	2101      	movs	r1, #1
    249a:	2000      	movs	r0, #0
    249c:	f103 2350 	add.w	r3, r3, #1342197760	; 0x50005000
    24a0:	6018      	str	r0, [r3, #0]
    24a2:	681c      	ldr	r4, [r3, #0]
    24a4:	2401      	movs	r4, #1
    24a6:	f102 2250 	add.w	r2, r2, #1342197760	; 0x50005000
    24aa:	6014      	str	r4, [r2, #0]
    24ac:	4a28      	ldr	r2, [pc, #160]	; (2550 <nrfx_clock_start+0xcc>)
    24ae:	6812      	ldr	r2, [r2, #0]
    24b0:	2a00      	cmp	r2, #0
    24b2:	d047      	beq.n	2544 <nrfx_clock_start+0xc0>
    24b4:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    24b8:	f8c3 1304 	str.w	r1, [r3, #772]	; 0x304
    24bc:	e02b      	b.n	2516 <nrfx_clock_start+0x92>
    24be:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    24c2:	f8d3 1418 	ldr.w	r1, [r3, #1048]	; 0x418
    24c6:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    24ca:	03c9      	lsls	r1, r1, #15
    24cc:	d512      	bpl.n	24f4 <nrfx_clock_start+0x70>
    24ce:	f002 0303 	and.w	r3, r2, #3
    24d2:	2b02      	cmp	r3, #2
    24d4:	d005      	beq.n	24e2 <nrfx_clock_start+0x5e>
    24d6:	2b01      	cmp	r3, #1
    24d8:	d002      	beq.n	24e0 <nrfx_clock_start+0x5c>
    24da:	2000      	movs	r0, #0
    24dc:	f002 f93a 	bl	4754 <clock_stop>
    24e0:	2301      	movs	r3, #1
    24e2:	f04f 2250 	mov.w	r2, #1342197760	; 0x50005000
    24e6:	2102      	movs	r1, #2
    24e8:	f8c2 3518 	str.w	r3, [r2, #1304]	; 0x518
    24ec:	2208      	movs	r2, #8
    24ee:	f44f 7382 	mov.w	r3, #260	; 0x104
    24f2:	e7d2      	b.n	249a <nrfx_clock_start+0x16>
    24f4:	f8d3 2414 	ldr.w	r2, [r3, #1044]	; 0x414
    24f8:	07d2      	lsls	r2, r2, #31
    24fa:	d5f1      	bpl.n	24e0 <nrfx_clock_start+0x5c>
    24fc:	f8d3 241c 	ldr.w	r2, [r3, #1052]	; 0x41c
    2500:	f002 0203 	and.w	r2, r2, #3
    2504:	3a01      	subs	r2, #1
    2506:	2a01      	cmp	r2, #1
    2508:	d8e7      	bhi.n	24da <nrfx_clock_start+0x56>
    250a:	4a11      	ldr	r2, [pc, #68]	; (2550 <nrfx_clock_start+0xcc>)
    250c:	6812      	ldr	r2, [r2, #0]
    250e:	b11a      	cbz	r2, 2518 <nrfx_clock_start+0x94>
    2510:	2202      	movs	r2, #2
    2512:	f8c3 2304 	str.w	r2, [r3, #772]	; 0x304
    2516:	bd10      	pop	{r4, pc}
    2518:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    251c:	2a00      	cmp	r2, #0
    251e:	d0fb      	beq.n	2518 <nrfx_clock_start+0x94>
    2520:	2200      	movs	r2, #0
    2522:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    2526:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    252a:	e7f4      	b.n	2516 <nrfx_clock_start+0x92>
    252c:	2218      	movs	r2, #24
    252e:	f44f 7390 	mov.w	r3, #288	; 0x120
    2532:	f44f 7180 	mov.w	r1, #256	; 0x100
    2536:	e7b0      	b.n	249a <nrfx_clock_start+0x16>
    2538:	2220      	movs	r2, #32
    253a:	f44f 7392 	mov.w	r3, #292	; 0x124
    253e:	f44f 7100 	mov.w	r1, #512	; 0x200
    2542:	e7aa      	b.n	249a <nrfx_clock_start+0x16>
    2544:	681a      	ldr	r2, [r3, #0]
    2546:	2a00      	cmp	r2, #0
    2548:	d0fc      	beq.n	2544 <nrfx_clock_start+0xc0>
    254a:	6018      	str	r0, [r3, #0]
    254c:	681b      	ldr	r3, [r3, #0]
    254e:	e7e2      	b.n	2516 <nrfx_clock_start+0x92>
    2550:	200003d0 	.word	0x200003d0

00002554 <nrfx_power_clock_irq_handler>:
    2554:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2558:	b510      	push	{r4, lr}
    255a:	f8d3 2100 	ldr.w	r2, [r3, #256]	; 0x100
    255e:	b152      	cbz	r2, 2576 <nrfx_power_clock_irq_handler+0x22>
    2560:	2000      	movs	r0, #0
    2562:	f8c3 0100 	str.w	r0, [r3, #256]	; 0x100
    2566:	f8d3 2100 	ldr.w	r2, [r3, #256]	; 0x100
    256a:	2201      	movs	r2, #1
    256c:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    2570:	4b23      	ldr	r3, [pc, #140]	; (2600 <nrfx_power_clock_irq_handler+0xac>)
    2572:	681b      	ldr	r3, [r3, #0]
    2574:	4798      	blx	r3
    2576:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    257a:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    257e:	b182      	cbz	r2, 25a2 <nrfx_power_clock_irq_handler+0x4e>
    2580:	2200      	movs	r2, #0
    2582:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    2586:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    258a:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    258e:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    2592:	2102      	movs	r1, #2
    2594:	f002 0203 	and.w	r2, r2, #3
    2598:	2a01      	cmp	r2, #1
    259a:	d128      	bne.n	25ee <nrfx_power_clock_irq_handler+0x9a>
    259c:	f8c3 1518 	str.w	r1, [r3, #1304]	; 0x518
    25a0:	609a      	str	r2, [r3, #8]
    25a2:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    25a6:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    25aa:	b162      	cbz	r2, 25c6 <nrfx_power_clock_irq_handler+0x72>
    25ac:	2200      	movs	r2, #0
    25ae:	f8c3 2120 	str.w	r2, [r3, #288]	; 0x120
    25b2:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    25b6:	f44f 7280 	mov.w	r2, #256	; 0x100
    25ba:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    25be:	4b10      	ldr	r3, [pc, #64]	; (2600 <nrfx_power_clock_irq_handler+0xac>)
    25c0:	2005      	movs	r0, #5
    25c2:	681b      	ldr	r3, [r3, #0]
    25c4:	4798      	blx	r3
    25c6:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    25ca:	f8d3 2124 	ldr.w	r2, [r3, #292]	; 0x124
    25ce:	b1aa      	cbz	r2, 25fc <nrfx_power_clock_irq_handler+0xa8>
    25d0:	2200      	movs	r2, #0
    25d2:	f8c3 2124 	str.w	r2, [r3, #292]	; 0x124
    25d6:	f8d3 2124 	ldr.w	r2, [r3, #292]	; 0x124
    25da:	f44f 7200 	mov.w	r2, #512	; 0x200
    25de:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    25e2:	4b07      	ldr	r3, [pc, #28]	; (2600 <nrfx_power_clock_irq_handler+0xac>)
    25e4:	2006      	movs	r0, #6
    25e6:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    25ea:	681b      	ldr	r3, [r3, #0]
    25ec:	4718      	bx	r3
    25ee:	f8c3 1308 	str.w	r1, [r3, #776]	; 0x308
    25f2:	4b03      	ldr	r3, [pc, #12]	; (2600 <nrfx_power_clock_irq_handler+0xac>)
    25f4:	2001      	movs	r0, #1
    25f6:	681b      	ldr	r3, [r3, #0]
    25f8:	4798      	blx	r3
    25fa:	e7d2      	b.n	25a2 <nrfx_power_clock_irq_handler+0x4e>
    25fc:	bd10      	pop	{r4, pc}
    25fe:	bf00      	nop
    2600:	200003d0 	.word	0x200003d0

00002604 <nrfx_dppi_channel_alloc>:
    2604:	4601      	mov	r1, r0
    2606:	4801      	ldr	r0, [pc, #4]	; (260c <nrfx_dppi_channel_alloc+0x8>)
    2608:	f7ff bed2 	b.w	23b0 <nrfx_flag32_alloc>
    260c:	2000001c 	.word	0x2000001c

00002610 <nrf_gpio_pin_port_decode>:
    2610:	6803      	ldr	r3, [r0, #0]
    2612:	f003 021f 	and.w	r2, r3, #31
    2616:	095b      	lsrs	r3, r3, #5
    2618:	6002      	str	r2, [r0, #0]
    261a:	d004      	beq.n	2626 <nrf_gpio_pin_port_decode+0x16>
    261c:	2b01      	cmp	r3, #1
    261e:	4803      	ldr	r0, [pc, #12]	; (262c <nrf_gpio_pin_port_decode+0x1c>)
    2620:	bf18      	it	ne
    2622:	2000      	movne	r0, #0
    2624:	4770      	bx	lr
    2626:	4802      	ldr	r0, [pc, #8]	; (2630 <nrf_gpio_pin_port_decode+0x20>)
    2628:	4770      	bx	lr
    262a:	bf00      	nop
    262c:	50842800 	.word	0x50842800
    2630:	50842500 	.word	0x50842500

00002634 <get_pin_idx>:
    2634:	4a03      	ldr	r2, [pc, #12]	; (2644 <get_pin_idx+0x10>)
    2636:	0943      	lsrs	r3, r0, #5
    2638:	5cd3      	ldrb	r3, [r2, r3]
    263a:	f000 001f 	and.w	r0, r0, #31
    263e:	4418      	add	r0, r3
    2640:	b2c0      	uxtb	r0, r0
    2642:	4770      	bx	lr
    2644:	00005450 	.word	0x00005450

00002648 <call_handler.constprop.0>:
    2648:	b570      	push	{r4, r5, r6, lr}
    264a:	4605      	mov	r5, r0
    264c:	f7ff fff2 	bl	2634 <get_pin_idx>
    2650:	4c0c      	ldr	r4, [pc, #48]	; (2684 <call_handler.constprop.0+0x3c>)
    2652:	3008      	adds	r0, #8
    2654:	f834 3010 	ldrh.w	r3, [r4, r0, lsl #1]
    2658:	460e      	mov	r6, r1
    265a:	05da      	lsls	r2, r3, #23
    265c:	d508      	bpl.n	2670 <call_handler.constprop.0+0x28>
    265e:	f3c3 2343 	ubfx	r3, r3, #9, #4
    2662:	eb04 02c3 	add.w	r2, r4, r3, lsl #3
    2666:	4628      	mov	r0, r5
    2668:	f854 3033 	ldr.w	r3, [r4, r3, lsl #3]
    266c:	6852      	ldr	r2, [r2, #4]
    266e:	4798      	blx	r3
    2670:	68a3      	ldr	r3, [r4, #8]
    2672:	b12b      	cbz	r3, 2680 <call_handler.constprop.0+0x38>
    2674:	4631      	mov	r1, r6
    2676:	4628      	mov	r0, r5
    2678:	68e2      	ldr	r2, [r4, #12]
    267a:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    267e:	4718      	bx	r3
    2680:	bd70      	pop	{r4, r5, r6, pc}
    2682:	bf00      	nop
    2684:	20000020 	.word	0x20000020

00002688 <pin_te_get.constprop.0>:
    2688:	b508      	push	{r3, lr}
    268a:	f7ff ffd3 	bl	2634 <get_pin_idx>
    268e:	4b03      	ldr	r3, [pc, #12]	; (269c <pin_te_get.constprop.0+0x14>)
    2690:	3008      	adds	r0, #8
    2692:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    2696:	0b40      	lsrs	r0, r0, #13
    2698:	bd08      	pop	{r3, pc}
    269a:	bf00      	nop
    269c:	20000020 	.word	0x20000020

000026a0 <pin_is_output.constprop.0>:
    26a0:	b508      	push	{r3, lr}
    26a2:	f7ff ffc7 	bl	2634 <get_pin_idx>
    26a6:	4b03      	ldr	r3, [pc, #12]	; (26b4 <pin_is_output.constprop.0+0x14>)
    26a8:	3008      	adds	r0, #8
    26aa:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    26ae:	f3c0 0040 	ubfx	r0, r0, #1, #1
    26b2:	bd08      	pop	{r3, pc}
    26b4:	20000020 	.word	0x20000020

000026b8 <pin_in_use_by_te.constprop.0>:
    26b8:	b508      	push	{r3, lr}
    26ba:	f7ff ffbb 	bl	2634 <get_pin_idx>
    26be:	4b03      	ldr	r3, [pc, #12]	; (26cc <pin_in_use_by_te.constprop.0+0x14>)
    26c0:	3008      	adds	r0, #8
    26c2:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    26c6:	f3c0 1040 	ubfx	r0, r0, #5, #1
    26ca:	bd08      	pop	{r3, pc}
    26cc:	20000020 	.word	0x20000020

000026d0 <latch_pending_read_and_check>:
    26d0:	4603      	mov	r3, r0
    26d2:	f011 0001 	ands.w	r0, r1, #1
    26d6:	b510      	push	{r4, lr}
    26d8:	b2cc      	uxtb	r4, r1
    26da:	d10b      	bne.n	26f4 <latch_pending_read_and_check+0x24>
    26dc:	07a2      	lsls	r2, r4, #30
    26de:	f3c4 0040 	ubfx	r0, r4, #1, #1
    26e2:	d50d      	bpl.n	2700 <latch_pending_read_and_check+0x30>
    26e4:	4a07      	ldr	r2, [pc, #28]	; (2704 <latch_pending_read_and_check+0x34>)
    26e6:	6a10      	ldr	r0, [r2, #32]
    26e8:	6058      	str	r0, [r3, #4]
    26ea:	6210      	str	r0, [r2, #32]
    26ec:	3800      	subs	r0, #0
    26ee:	bf18      	it	ne
    26f0:	2001      	movne	r0, #1
    26f2:	e005      	b.n	2700 <latch_pending_read_and_check+0x30>
    26f4:	4904      	ldr	r1, [pc, #16]	; (2708 <latch_pending_read_and_check+0x38>)
    26f6:	6a0a      	ldr	r2, [r1, #32]
    26f8:	601a      	str	r2, [r3, #0]
    26fa:	620a      	str	r2, [r1, #32]
    26fc:	2a00      	cmp	r2, #0
    26fe:	d0ed      	beq.n	26dc <latch_pending_read_and_check+0xc>
    2700:	bd10      	pop	{r4, pc}
    2702:	bf00      	nop
    2704:	50842800 	.word	0x50842800
    2708:	50842500 	.word	0x50842500

0000270c <release_handler.isra.0>:
    270c:	b510      	push	{r4, lr}
    270e:	f7ff ff91 	bl	2634 <get_pin_idx>
    2712:	4a12      	ldr	r2, [pc, #72]	; (275c <release_handler.isra.0+0x50>)
    2714:	3008      	adds	r0, #8
    2716:	f832 3010 	ldrh.w	r3, [r2, r0, lsl #1]
    271a:	05d9      	lsls	r1, r3, #23
    271c:	d51c      	bpl.n	2758 <release_handler.isra.0+0x4c>
    271e:	f3c3 2143 	ubfx	r1, r3, #9, #4
    2722:	f423 53f8 	bic.w	r3, r3, #7936	; 0x1f00
    2726:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    272a:	2000      	movs	r0, #0
    272c:	f102 040e 	add.w	r4, r2, #14
    2730:	f834 3f02 	ldrh.w	r3, [r4, #2]!
    2734:	f413 7f80 	tst.w	r3, #256	; 0x100
    2738:	d003      	beq.n	2742 <release_handler.isra.0+0x36>
    273a:	f3c3 2343 	ubfx	r3, r3, #9, #4
    273e:	4299      	cmp	r1, r3
    2740:	d00a      	beq.n	2758 <release_handler.isra.0+0x4c>
    2742:	3001      	adds	r0, #1
    2744:	2830      	cmp	r0, #48	; 0x30
    2746:	d1f3      	bne.n	2730 <release_handler.isra.0+0x24>
    2748:	2300      	movs	r3, #0
    274a:	f842 3031 	str.w	r3, [r2, r1, lsl #3]
    274e:	4804      	ldr	r0, [pc, #16]	; (2760 <release_handler.isra.0+0x54>)
    2750:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    2754:	f7ff be4c 	b.w	23f0 <nrfx_flag32_free>
    2758:	bd10      	pop	{r4, pc}
    275a:	bf00      	nop
    275c:	20000020 	.word	0x20000020
    2760:	20000098 	.word	0x20000098

00002764 <__nrfy_internal_gpiote_events_process.constprop.0>:
    2764:	b5f0      	push	{r4, r5, r6, r7, lr}
    2766:	4605      	mov	r5, r0
    2768:	2000      	movs	r0, #0
    276a:	2601      	movs	r6, #1
    276c:	4604      	mov	r4, r0
    276e:	4607      	mov	r7, r0
    2770:	428c      	cmp	r4, r1
    2772:	d10b      	bne.n	278c <__nrfy_internal_gpiote_events_process.constprop.0+0x28>
    2774:	4b11      	ldr	r3, [pc, #68]	; (27bc <__nrfy_internal_gpiote_events_process.constprop.0+0x58>)
    2776:	f8d3 217c 	ldr.w	r2, [r3, #380]	; 0x17c
    277a:	b132      	cbz	r2, 278a <__nrfy_internal_gpiote_events_process.constprop.0+0x26>
    277c:	2200      	movs	r2, #0
    277e:	f8c3 217c 	str.w	r2, [r3, #380]	; 0x17c
    2782:	f8d3 317c 	ldr.w	r3, [r3, #380]	; 0x17c
    2786:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    278a:	bdf0      	pop	{r4, r5, r6, r7, pc}
    278c:	b2e3      	uxtb	r3, r4
    278e:	009b      	lsls	r3, r3, #2
    2790:	f503 7280 	add.w	r2, r3, #256	; 0x100
    2794:	089b      	lsrs	r3, r3, #2
    2796:	fa06 f303 	lsl.w	r3, r6, r3
    279a:	421d      	tst	r5, r3
    279c:	d00b      	beq.n	27b6 <__nrfy_internal_gpiote_events_process.constprop.0+0x52>
    279e:	f102 42a0 	add.w	r2, r2, #1342177280	; 0x50000000
    27a2:	f502 4250 	add.w	r2, r2, #53248	; 0xd000
    27a6:	f8d2 c000 	ldr.w	ip, [r2]
    27aa:	f1bc 0f00 	cmp.w	ip, #0
    27ae:	d002      	beq.n	27b6 <__nrfy_internal_gpiote_events_process.constprop.0+0x52>
    27b0:	6017      	str	r7, [r2, #0]
    27b2:	6812      	ldr	r2, [r2, #0]
    27b4:	4318      	orrs	r0, r3
    27b6:	3401      	adds	r4, #1
    27b8:	e7da      	b.n	2770 <__nrfy_internal_gpiote_events_process.constprop.0+0xc>
    27ba:	bf00      	nop
    27bc:	5000d000 	.word	0x5000d000

000027c0 <pin_uninit>:
    27c0:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    27c2:	4606      	mov	r6, r0
    27c4:	4608      	mov	r0, r1
    27c6:	f7ff ff35 	bl	2634 <get_pin_idx>
    27ca:	4f1a      	ldr	r7, [pc, #104]	; (2834 <pin_uninit+0x74>)
    27cc:	f100 0508 	add.w	r5, r0, #8
    27d0:	f837 3015 	ldrh.w	r3, [r7, r5, lsl #1]
    27d4:	460c      	mov	r4, r1
    27d6:	07db      	lsls	r3, r3, #31
    27d8:	d52a      	bpl.n	2830 <pin_uninit+0x70>
    27da:	4630      	mov	r0, r6
    27dc:	f002 f8c5 	bl	496a <pin_trigger_disable>
    27e0:	4620      	mov	r0, r4
    27e2:	f7ff ff69 	bl	26b8 <pin_in_use_by_te.constprop.0>
    27e6:	b158      	cbz	r0, 2800 <pin_uninit+0x40>
    27e8:	4620      	mov	r0, r4
    27ea:	f7ff ff4d 	bl	2688 <pin_te_get.constprop.0>
    27ee:	2200      	movs	r2, #0
    27f0:	6831      	ldr	r1, [r6, #0]
    27f2:	b200      	sxth	r0, r0
    27f4:	eb01 0380 	add.w	r3, r1, r0, lsl #2
    27f8:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    27fc:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    2800:	4620      	mov	r0, r4
    2802:	f7ff ff83 	bl	270c <release_handler.isra.0>
    2806:	2300      	movs	r3, #0
    2808:	a801      	add	r0, sp, #4
    280a:	f827 3015 	strh.w	r3, [r7, r5, lsl #1]
    280e:	9401      	str	r4, [sp, #4]
    2810:	f7ff fefe 	bl	2610 <nrf_gpio_pin_port_decode>
    2814:	9b01      	ldr	r3, [sp, #4]
    2816:	eb00 0083 	add.w	r0, r0, r3, lsl #2
    281a:	f8d0 2200 	ldr.w	r2, [r0, #512]	; 0x200
    281e:	4b06      	ldr	r3, [pc, #24]	; (2838 <pin_uninit+0x78>)
    2820:	4013      	ands	r3, r2
    2822:	f043 0302 	orr.w	r3, r3, #2
    2826:	f8c0 3200 	str.w	r3, [r0, #512]	; 0x200
    282a:	4804      	ldr	r0, [pc, #16]	; (283c <pin_uninit+0x7c>)
    282c:	b003      	add	sp, #12
    282e:	bdf0      	pop	{r4, r5, r6, r7, pc}
    2830:	4803      	ldr	r0, [pc, #12]	; (2840 <pin_uninit+0x80>)
    2832:	e7fb      	b.n	282c <pin_uninit+0x6c>
    2834:	20000020 	.word	0x20000020
    2838:	fffcf0f0 	.word	0xfffcf0f0
    283c:	0bad0000 	.word	0x0bad0000
    2840:	0bad0004 	.word	0x0bad0004

00002844 <nrfx_gpiote_input_configure>:
    2844:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    2848:	4616      	mov	r6, r2
    284a:	4680      	mov	r8, r0
    284c:	b085      	sub	sp, #20
    284e:	4608      	mov	r0, r1
    2850:	f7ff fef0 	bl	2634 <get_pin_idx>
    2854:	460d      	mov	r5, r1
    2856:	6831      	ldr	r1, [r6, #0]
    2858:	4604      	mov	r4, r0
    285a:	b309      	cbz	r1, 28a0 <nrfx_gpiote_input_configure+0x5c>
    285c:	4628      	mov	r0, r5
    285e:	f7ff ff1f 	bl	26a0 <pin_is_output.constprop.0>
    2862:	b118      	cbz	r0, 286c <nrfx_gpiote_input_configure+0x28>
    2864:	4628      	mov	r0, r5
    2866:	f7ff ff27 	bl	26b8 <pin_in_use_by_te.constprop.0>
    286a:	bb10      	cbnz	r0, 28b2 <nrfx_gpiote_input_configure+0x6e>
    286c:	2300      	movs	r3, #0
    286e:	f10d 020f 	add.w	r2, sp, #15
    2872:	e9cd 3300 	strd	r3, r3, [sp]
    2876:	f88d 300e 	strb.w	r3, [sp, #14]
    287a:	f88d 300f 	strb.w	r3, [sp, #15]
    287e:	4628      	mov	r0, r5
    2880:	460b      	mov	r3, r1
    2882:	f10d 010e 	add.w	r1, sp, #14
    2886:	f002 f818 	bl	48ba <nrf_gpio_reconfigure>
    288a:	4a48      	ldr	r2, [pc, #288]	; (29ac <nrfx_gpiote_input_configure+0x168>)
    288c:	f104 0108 	add.w	r1, r4, #8
    2890:	f832 3011 	ldrh.w	r3, [r2, r1, lsl #1]
    2894:	f023 0302 	bic.w	r3, r3, #2
    2898:	f043 0301 	orr.w	r3, r3, #1
    289c:	f822 3011 	strh.w	r3, [r2, r1, lsl #1]
    28a0:	6873      	ldr	r3, [r6, #4]
    28a2:	b37b      	cbz	r3, 2904 <nrfx_gpiote_input_configure+0xc0>
    28a4:	4628      	mov	r0, r5
    28a6:	781f      	ldrb	r7, [r3, #0]
    28a8:	6859      	ldr	r1, [r3, #4]
    28aa:	f7ff fef9 	bl	26a0 <pin_is_output.constprop.0>
    28ae:	b110      	cbz	r0, 28b6 <nrfx_gpiote_input_configure+0x72>
    28b0:	b1e9      	cbz	r1, 28ee <nrfx_gpiote_input_configure+0xaa>
    28b2:	483f      	ldr	r0, [pc, #252]	; (29b0 <nrfx_gpiote_input_configure+0x16c>)
    28b4:	e029      	b.n	290a <nrfx_gpiote_input_configure+0xc6>
    28b6:	4a3d      	ldr	r2, [pc, #244]	; (29ac <nrfx_gpiote_input_configure+0x168>)
    28b8:	f104 0008 	add.w	r0, r4, #8
    28bc:	f832 3010 	ldrh.w	r3, [r2, r0, lsl #1]
    28c0:	f023 0320 	bic.w	r3, r3, #32
    28c4:	04db      	lsls	r3, r3, #19
    28c6:	0cdb      	lsrs	r3, r3, #19
    28c8:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    28cc:	b179      	cbz	r1, 28ee <nrfx_gpiote_input_configure+0xaa>
    28ce:	2f03      	cmp	r7, #3
    28d0:	d8ef      	bhi.n	28b2 <nrfx_gpiote_input_configure+0x6e>
    28d2:	6871      	ldr	r1, [r6, #4]
    28d4:	f8d1 e004 	ldr.w	lr, [r1, #4]
    28d8:	f8d8 1000 	ldr.w	r1, [r8]
    28dc:	f89e c000 	ldrb.w	ip, [lr]
    28e0:	eb01 018c 	add.w	r1, r1, ip, lsl #2
    28e4:	b9a7      	cbnz	r7, 2910 <nrfx_gpiote_input_configure+0xcc>
    28e6:	f8c1 7510 	str.w	r7, [r1, #1296]	; 0x510
    28ea:	f8c1 7510 	str.w	r7, [r1, #1296]	; 0x510
    28ee:	4a2f      	ldr	r2, [pc, #188]	; (29ac <nrfx_gpiote_input_configure+0x168>)
    28f0:	f104 0108 	add.w	r1, r4, #8
    28f4:	f832 3011 	ldrh.w	r3, [r2, r1, lsl #1]
    28f8:	f023 031c 	bic.w	r3, r3, #28
    28fc:	ea43 0387 	orr.w	r3, r3, r7, lsl #2
    2900:	f822 3011 	strh.w	r3, [r2, r1, lsl #1]
    2904:	68b3      	ldr	r3, [r6, #8]
    2906:	bb3b      	cbnz	r3, 2958 <nrfx_gpiote_input_configure+0x114>
    2908:	482a      	ldr	r0, [pc, #168]	; (29b4 <nrfx_gpiote_input_configure+0x170>)
    290a:	b005      	add	sp, #20
    290c:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    2910:	f8d1 e510 	ldr.w	lr, [r1, #1296]	; 0x510
    2914:	ea43 334c 	orr.w	r3, r3, ip, lsl #13
    2918:	f02e 0e03 	bic.w	lr, lr, #3
    291c:	f8c1 e510 	str.w	lr, [r1, #1296]	; 0x510
    2920:	f8d8 1000 	ldr.w	r1, [r8]
    2924:	f043 0320 	orr.w	r3, r3, #32
    2928:	eb01 0e8c 	add.w	lr, r1, ip, lsl #2
    292c:	f8de 1510 	ldr.w	r1, [lr, #1296]	; 0x510
    2930:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    2934:	f421 314f 	bic.w	r1, r1, #211968	; 0x33c00
    2938:	f421 7140 	bic.w	r1, r1, #768	; 0x300
    293c:	f8ce 1510 	str.w	r1, [lr, #1296]	; 0x510
    2940:	0229      	lsls	r1, r5, #8
    2942:	f8de 8510 	ldr.w	r8, [lr, #1296]	; 0x510
    2946:	f401 517c 	and.w	r1, r1, #16128	; 0x3f00
    294a:	ea41 4107 	orr.w	r1, r1, r7, lsl #16
    294e:	ea41 0108 	orr.w	r1, r1, r8
    2952:	f8ce 1510 	str.w	r1, [lr, #1296]	; 0x510
    2956:	e7ca      	b.n	28ee <nrfx_gpiote_input_configure+0xaa>
    2958:	4628      	mov	r0, r5
    295a:	e9d3 6700 	ldrd	r6, r7, [r3]
    295e:	f7ff fed5 	bl	270c <release_handler.isra.0>
    2962:	2e00      	cmp	r6, #0
    2964:	d0d0      	beq.n	2908 <nrfx_gpiote_input_configure+0xc4>
    2966:	4d11      	ldr	r5, [pc, #68]	; (29ac <nrfx_gpiote_input_configure+0x168>)
    2968:	e9d5 2300 	ldrd	r2, r3, [r5]
    296c:	4296      	cmp	r6, r2
    296e:	d103      	bne.n	2978 <nrfx_gpiote_input_configure+0x134>
    2970:	429f      	cmp	r7, r3
    2972:	d101      	bne.n	2978 <nrfx_gpiote_input_configure+0x134>
    2974:	2200      	movs	r2, #0
    2976:	e009      	b.n	298c <nrfx_gpiote_input_configure+0x148>
    2978:	480f      	ldr	r0, [pc, #60]	; (29b8 <nrfx_gpiote_input_configure+0x174>)
    297a:	f10d 010f 	add.w	r1, sp, #15
    297e:	f7ff fd17 	bl	23b0 <nrfx_flag32_alloc>
    2982:	4b0c      	ldr	r3, [pc, #48]	; (29b4 <nrfx_gpiote_input_configure+0x170>)
    2984:	4298      	cmp	r0, r3
    2986:	d1c0      	bne.n	290a <nrfx_gpiote_input_configure+0xc6>
    2988:	f89d 200f 	ldrb.w	r2, [sp, #15]
    298c:	eb05 03c2 	add.w	r3, r5, r2, lsl #3
    2990:	3408      	adds	r4, #8
    2992:	605f      	str	r7, [r3, #4]
    2994:	f835 3014 	ldrh.w	r3, [r5, r4, lsl #1]
    2998:	f845 6032 	str.w	r6, [r5, r2, lsl #3]
    299c:	ea43 2342 	orr.w	r3, r3, r2, lsl #9
    29a0:	f443 7380 	orr.w	r3, r3, #256	; 0x100
    29a4:	f825 3014 	strh.w	r3, [r5, r4, lsl #1]
    29a8:	e7ae      	b.n	2908 <nrfx_gpiote_input_configure+0xc4>
    29aa:	bf00      	nop
    29ac:	20000020 	.word	0x20000020
    29b0:	0bad0004 	.word	0x0bad0004
    29b4:	0bad0000 	.word	0x0bad0000
    29b8:	20000098 	.word	0x20000098

000029bc <nrfx_gpiote_output_configure>:
    29bc:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    29c0:	460c      	mov	r4, r1
    29c2:	4680      	mov	r8, r0
    29c4:	b085      	sub	sp, #20
    29c6:	4620      	mov	r0, r4
    29c8:	4611      	mov	r1, r2
    29ca:	461d      	mov	r5, r3
    29cc:	f7ff fe32 	bl	2634 <get_pin_idx>
    29d0:	4606      	mov	r6, r0
    29d2:	b329      	cbz	r1, 2a20 <nrfx_gpiote_output_configure+0x64>
    29d4:	4620      	mov	r0, r4
    29d6:	f7ff fe63 	bl	26a0 <pin_is_output.constprop.0>
    29da:	b918      	cbnz	r0, 29e4 <nrfx_gpiote_output_configure+0x28>
    29dc:	4620      	mov	r0, r4
    29de:	f7ff fe6b 	bl	26b8 <pin_in_use_by_te.constprop.0>
    29e2:	bb18      	cbnz	r0, 2a2c <nrfx_gpiote_output_configure+0x70>
    29e4:	4f33      	ldr	r7, [pc, #204]	; (2ab4 <nrfx_gpiote_output_configure+0xf8>)
    29e6:	f106 0908 	add.w	r9, r6, #8
    29ea:	f837 3019 	ldrh.w	r3, [r7, r9, lsl #1]
    29ee:	f013 0f1c 	tst.w	r3, #28
    29f2:	d002      	beq.n	29fa <nrfx_gpiote_output_configure+0x3e>
    29f4:	784b      	ldrb	r3, [r1, #1]
    29f6:	2b01      	cmp	r3, #1
    29f8:	d018      	beq.n	2a2c <nrfx_gpiote_output_configure+0x70>
    29fa:	2301      	movs	r3, #1
    29fc:	f88d 300f 	strb.w	r3, [sp, #15]
    2a00:	2300      	movs	r3, #0
    2a02:	1c4a      	adds	r2, r1, #1
    2a04:	e9cd 1300 	strd	r1, r3, [sp]
    2a08:	4620      	mov	r0, r4
    2a0a:	1c8b      	adds	r3, r1, #2
    2a0c:	f10d 010f 	add.w	r1, sp, #15
    2a10:	f001 ff53 	bl	48ba <nrf_gpio_reconfigure>
    2a14:	f837 3019 	ldrh.w	r3, [r7, r9, lsl #1]
    2a18:	f043 0303 	orr.w	r3, r3, #3
    2a1c:	f827 3019 	strh.w	r3, [r7, r9, lsl #1]
    2a20:	2d00      	cmp	r5, #0
    2a22:	d044      	beq.n	2aae <nrfx_gpiote_output_configure+0xf2>
    2a24:	4620      	mov	r0, r4
    2a26:	f7ff fe3b 	bl	26a0 <pin_is_output.constprop.0>
    2a2a:	b918      	cbnz	r0, 2a34 <nrfx_gpiote_output_configure+0x78>
    2a2c:	4822      	ldr	r0, [pc, #136]	; (2ab8 <nrfx_gpiote_output_configure+0xfc>)
    2a2e:	b005      	add	sp, #20
    2a30:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    2a34:	2200      	movs	r2, #0
    2a36:	f895 c000 	ldrb.w	ip, [r5]
    2a3a:	f8d8 3000 	ldr.w	r3, [r8]
    2a3e:	4f1d      	ldr	r7, [pc, #116]	; (2ab4 <nrfx_gpiote_output_configure+0xf8>)
    2a40:	eb03 038c 	add.w	r3, r3, ip, lsl #2
    2a44:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    2a48:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    2a4c:	f106 0208 	add.w	r2, r6, #8
    2a50:	f837 1012 	ldrh.w	r1, [r7, r2, lsl #1]
    2a54:	ea4f 0e8c 	mov.w	lr, ip, lsl #2
    2a58:	f021 0120 	bic.w	r1, r1, #32
    2a5c:	04c9      	lsls	r1, r1, #19
    2a5e:	0cc9      	lsrs	r1, r1, #19
    2a60:	f827 1012 	strh.w	r1, [r7, r2, lsl #1]
    2a64:	786e      	ldrb	r6, [r5, #1]
    2a66:	b316      	cbz	r6, 2aae <nrfx_gpiote_output_configure+0xf2>
    2a68:	f8d8 0000 	ldr.w	r0, [r8]
    2a6c:	78ad      	ldrb	r5, [r5, #2]
    2a6e:	4470      	add	r0, lr
    2a70:	f8d0 3510 	ldr.w	r3, [r0, #1296]	; 0x510
    2a74:	0436      	lsls	r6, r6, #16
    2a76:	f423 1399 	bic.w	r3, r3, #1253376	; 0x132000
    2a7a:	f423 53f8 	bic.w	r3, r3, #7936	; 0x1f00
    2a7e:	f8c0 3510 	str.w	r3, [r0, #1296]	; 0x510
    2a82:	0223      	lsls	r3, r4, #8
    2a84:	f403 537c 	and.w	r3, r3, #16128	; 0x3f00
    2a88:	f406 3640 	and.w	r6, r6, #196608	; 0x30000
    2a8c:	052d      	lsls	r5, r5, #20
    2a8e:	f8d0 e510 	ldr.w	lr, [r0, #1296]	; 0x510
    2a92:	4333      	orrs	r3, r6
    2a94:	f405 1580 	and.w	r5, r5, #1048576	; 0x100000
    2a98:	432b      	orrs	r3, r5
    2a9a:	ea41 314c 	orr.w	r1, r1, ip, lsl #13
    2a9e:	ea43 030e 	orr.w	r3, r3, lr
    2aa2:	f041 0120 	orr.w	r1, r1, #32
    2aa6:	f8c0 3510 	str.w	r3, [r0, #1296]	; 0x510
    2aaa:	f827 1012 	strh.w	r1, [r7, r2, lsl #1]
    2aae:	4803      	ldr	r0, [pc, #12]	; (2abc <nrfx_gpiote_output_configure+0x100>)
    2ab0:	e7bd      	b.n	2a2e <nrfx_gpiote_output_configure+0x72>
    2ab2:	bf00      	nop
    2ab4:	20000020 	.word	0x20000020
    2ab8:	0bad0004 	.word	0x0bad0004
    2abc:	0bad0000 	.word	0x0bad0000

00002ac0 <nrfx_gpiote_global_callback_set>:
    2ac0:	4b01      	ldr	r3, [pc, #4]	; (2ac8 <nrfx_gpiote_global_callback_set+0x8>)
    2ac2:	e9c3 1202 	strd	r1, r2, [r3, #8]
    2ac6:	4770      	bx	lr
    2ac8:	20000020 	.word	0x20000020

00002acc <nrfx_gpiote_channel_get>:
    2acc:	b510      	push	{r4, lr}
    2ace:	4608      	mov	r0, r1
    2ad0:	4614      	mov	r4, r2
    2ad2:	f7ff fdf1 	bl	26b8 <pin_in_use_by_te.constprop.0>
    2ad6:	b150      	cbz	r0, 2aee <nrfx_gpiote_channel_get+0x22>
    2ad8:	4608      	mov	r0, r1
    2ada:	f7ff fdab 	bl	2634 <get_pin_idx>
    2ade:	4b05      	ldr	r3, [pc, #20]	; (2af4 <nrfx_gpiote_channel_get+0x28>)
    2ae0:	3008      	adds	r0, #8
    2ae2:	f833 3010 	ldrh.w	r3, [r3, r0, lsl #1]
    2ae6:	4804      	ldr	r0, [pc, #16]	; (2af8 <nrfx_gpiote_channel_get+0x2c>)
    2ae8:	0b5b      	lsrs	r3, r3, #13
    2aea:	7023      	strb	r3, [r4, #0]
    2aec:	bd10      	pop	{r4, pc}
    2aee:	4803      	ldr	r0, [pc, #12]	; (2afc <nrfx_gpiote_channel_get+0x30>)
    2af0:	e7fc      	b.n	2aec <nrfx_gpiote_channel_get+0x20>
    2af2:	bf00      	nop
    2af4:	20000020 	.word	0x20000020
    2af8:	0bad0000 	.word	0x0bad0000
    2afc:	0bad0004 	.word	0x0bad0004

00002b00 <nrfx_gpiote_init>:
    2b00:	b570      	push	{r4, r5, r6, lr}
    2b02:	4d15      	ldr	r5, [pc, #84]	; (2b58 <nrfx_gpiote_init+0x58>)
    2b04:	4606      	mov	r6, r0
    2b06:	f895 4080 	ldrb.w	r4, [r5, #128]	; 0x80
    2b0a:	bb1c      	cbnz	r4, 2b54 <nrfx_gpiote_init+0x54>
    2b0c:	4621      	mov	r1, r4
    2b0e:	2260      	movs	r2, #96	; 0x60
    2b10:	f105 0010 	add.w	r0, r5, #16
    2b14:	f002 f86c 	bl	4bf0 <memset>
    2b18:	4621      	mov	r1, r4
    2b1a:	6830      	ldr	r0, [r6, #0]
    2b1c:	6f2e      	ldr	r6, [r5, #112]	; 0x70
    2b1e:	428e      	cmp	r6, r1
    2b20:	d10e      	bne.n	2b40 <nrfx_gpiote_init+0x40>
    2b22:	2300      	movs	r3, #0
    2b24:	f8c0 317c 	str.w	r3, [r0, #380]	; 0x17c
    2b28:	f8d0 317c 	ldr.w	r3, [r0, #380]	; 0x17c
    2b2c:	f340 3007 	sbfx	r0, r0, #12, #8
    2b30:	f7fe f860 	bl	bf4 <arch_irq_enable>
    2b34:	2301      	movs	r3, #1
    2b36:	4809      	ldr	r0, [pc, #36]	; (2b5c <nrfx_gpiote_init+0x5c>)
    2b38:	f885 3080 	strb.w	r3, [r5, #128]	; 0x80
    2b3c:	67ab      	str	r3, [r5, #120]	; 0x78
    2b3e:	bd70      	pop	{r4, r5, r6, pc}
    2b40:	b2cb      	uxtb	r3, r1
    2b42:	009b      	lsls	r3, r3, #2
    2b44:	f503 7280 	add.w	r2, r3, #256	; 0x100
    2b48:	2b7c      	cmp	r3, #124	; 0x7c
    2b4a:	bf04      	itt	eq
    2b4c:	5084      	streq	r4, [r0, r2]
    2b4e:	5883      	ldreq	r3, [r0, r2]
    2b50:	3101      	adds	r1, #1
    2b52:	e7e4      	b.n	2b1e <nrfx_gpiote_init+0x1e>
    2b54:	4802      	ldr	r0, [pc, #8]	; (2b60 <nrfx_gpiote_init+0x60>)
    2b56:	e7f2      	b.n	2b3e <nrfx_gpiote_init+0x3e>
    2b58:	20000020 	.word	0x20000020
    2b5c:	0bad0000 	.word	0x0bad0000
    2b60:	0bad000c 	.word	0x0bad000c

00002b64 <nrfx_gpiote_init_check>:
    2b64:	4b03      	ldr	r3, [pc, #12]	; (2b74 <nrfx_gpiote_init_check+0x10>)
    2b66:	f893 0080 	ldrb.w	r0, [r3, #128]	; 0x80
    2b6a:	3800      	subs	r0, #0
    2b6c:	bf18      	it	ne
    2b6e:	2001      	movne	r0, #1
    2b70:	4770      	bx	lr
    2b72:	bf00      	nop
    2b74:	20000020 	.word	0x20000020

00002b78 <nrfx_gpiote_channel_free>:
    2b78:	4801      	ldr	r0, [pc, #4]	; (2b80 <nrfx_gpiote_channel_free+0x8>)
    2b7a:	f7ff bc39 	b.w	23f0 <nrfx_flag32_free>
    2b7e:	bf00      	nop
    2b80:	20000094 	.word	0x20000094

00002b84 <nrfx_gpiote_channel_alloc>:
    2b84:	4801      	ldr	r0, [pc, #4]	; (2b8c <nrfx_gpiote_channel_alloc+0x8>)
    2b86:	f7ff bc13 	b.w	23b0 <nrfx_flag32_alloc>
    2b8a:	bf00      	nop
    2b8c:	20000094 	.word	0x20000094

00002b90 <nrfx_gpiote_trigger_enable>:
    2b90:	b573      	push	{r0, r1, r4, r5, r6, lr}
    2b92:	6803      	ldr	r3, [r0, #0]
    2b94:	4616      	mov	r6, r2
    2b96:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    2b9a:	4605      	mov	r5, r0
    2b9c:	2a00      	cmp	r2, #0
    2b9e:	bfa8      	it	ge
    2ba0:	f04f 4200 	movge.w	r2, #2147483648	; 0x80000000
    2ba4:	4608      	mov	r0, r1
    2ba6:	bfa8      	it	ge
    2ba8:	f8c3 2304 	strge.w	r2, [r3, #772]	; 0x304
    2bac:	460c      	mov	r4, r1
    2bae:	f7ff fd83 	bl	26b8 <pin_in_use_by_te.constprop.0>
    2bb2:	b300      	cbz	r0, 2bf6 <nrfx_gpiote_trigger_enable+0x66>
    2bb4:	4608      	mov	r0, r1
    2bb6:	f7ff fd73 	bl	26a0 <pin_is_output.constprop.0>
    2bba:	4601      	mov	r1, r0
    2bbc:	b9d8      	cbnz	r0, 2bf6 <nrfx_gpiote_trigger_enable+0x66>
    2bbe:	4620      	mov	r0, r4
    2bc0:	f7ff fd62 	bl	2688 <pin_te_get.constprop.0>
    2bc4:	b204      	sxth	r4, r0
    2bc6:	00a4      	lsls	r4, r4, #2
    2bc8:	4603      	mov	r3, r0
    2bca:	6828      	ldr	r0, [r5, #0]
    2bcc:	f504 7280 	add.w	r2, r4, #256	; 0x100
    2bd0:	5081      	str	r1, [r0, r2]
    2bd2:	6829      	ldr	r1, [r5, #0]
    2bd4:	5882      	ldr	r2, [r0, r2]
    2bd6:	4421      	add	r1, r4
    2bd8:	f8d1 2510 	ldr.w	r2, [r1, #1296]	; 0x510
    2bdc:	f042 0201 	orr.w	r2, r2, #1
    2be0:	f8c1 2510 	str.w	r2, [r1, #1296]	; 0x510
    2be4:	b12e      	cbz	r6, 2bf2 <nrfx_gpiote_trigger_enable+0x62>
    2be6:	2201      	movs	r2, #1
    2be8:	6829      	ldr	r1, [r5, #0]
    2bea:	fa02 f303 	lsl.w	r3, r2, r3
    2bee:	f8c1 3304 	str.w	r3, [r1, #772]	; 0x304
    2bf2:	b002      	add	sp, #8
    2bf4:	bd70      	pop	{r4, r5, r6, pc}
    2bf6:	4620      	mov	r0, r4
    2bf8:	f7ff fd1c 	bl	2634 <get_pin_idx>
    2bfc:	4b0e      	ldr	r3, [pc, #56]	; (2c38 <nrfx_gpiote_trigger_enable+0xa8>)
    2bfe:	3008      	adds	r0, #8
    2c00:	f833 3010 	ldrh.w	r3, [r3, r0, lsl #1]
    2c04:	f3c3 0382 	ubfx	r3, r3, #2, #3
    2c08:	2b04      	cmp	r3, #4
    2c0a:	d011      	beq.n	2c30 <nrfx_gpiote_trigger_enable+0xa0>
    2c0c:	2b05      	cmp	r3, #5
    2c0e:	d011      	beq.n	2c34 <nrfx_gpiote_trigger_enable+0xa4>
    2c10:	a801      	add	r0, sp, #4
    2c12:	9401      	str	r4, [sp, #4]
    2c14:	f7ff fcfc 	bl	2610 <nrf_gpio_pin_port_decode>
    2c18:	9a01      	ldr	r2, [sp, #4]
    2c1a:	6903      	ldr	r3, [r0, #16]
    2c1c:	40d3      	lsrs	r3, r2
    2c1e:	f003 0301 	and.w	r3, r3, #1
    2c22:	1c99      	adds	r1, r3, #2
    2c24:	4620      	mov	r0, r4
    2c26:	b002      	add	sp, #8
    2c28:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    2c2c:	f001 be8e 	b.w	494c <nrf_gpio_cfg_sense_set>
    2c30:	2103      	movs	r1, #3
    2c32:	e7f7      	b.n	2c24 <nrfx_gpiote_trigger_enable+0x94>
    2c34:	2102      	movs	r1, #2
    2c36:	e7f5      	b.n	2c24 <nrfx_gpiote_trigger_enable+0x94>
    2c38:	20000020 	.word	0x20000020

00002c3c <nrfx_gpiote_0_irq_handler>:
    2c3c:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    2c40:	4b68      	ldr	r3, [pc, #416]	; (2de4 <nrfx_gpiote_0_irq_handler+0x1a8>)
    2c42:	f8df 81a4 	ldr.w	r8, [pc, #420]	; 2de8 <nrfx_gpiote_0_irq_handler+0x1ac>
    2c46:	f8d3 0304 	ldr.w	r0, [r3, #772]	; 0x304
    2c4a:	f8d8 1070 	ldr.w	r1, [r8, #112]	; 0x70
    2c4e:	b2c0      	uxtb	r0, r0
    2c50:	b089      	sub	sp, #36	; 0x24
    2c52:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    2c56:	f7ff fd85 	bl	2764 <__nrfy_internal_gpiote_events_process.constprop.0>
    2c5a:	1e05      	subs	r5, r0, #0
    2c5c:	da2f      	bge.n	2cbe <nrfx_gpiote_0_irq_handler+0x82>
    2c5e:	46c2      	mov	sl, r8
    2c60:	2300      	movs	r3, #0
    2c62:	f85a 1f7c 	ldr.w	r1, [sl, #124]!
    2c66:	a806      	add	r0, sp, #24
    2c68:	e9cd 3306 	strd	r3, r3, [sp, #24]
    2c6c:	f7ff fd30 	bl	26d0 <latch_pending_read_and_check>
    2c70:	f04f 0b00 	mov.w	fp, #0
    2c74:	4b5d      	ldr	r3, [pc, #372]	; (2dec <nrfx_gpiote_0_irq_handler+0x1b0>)
    2c76:	f10d 0918 	add.w	r9, sp, #24
    2c7a:	9301      	str	r3, [sp, #4]
    2c7c:	9a01      	ldr	r2, [sp, #4]
    2c7e:	f812 3b01 	ldrb.w	r3, [r2], #1
    2c82:	9201      	str	r2, [sp, #4]
    2c84:	08da      	lsrs	r2, r3, #3
    2c86:	f81a 2002 	ldrb.w	r2, [sl, r2]
    2c8a:	f003 0307 	and.w	r3, r3, #7
    2c8e:	fa22 f303 	lsr.w	r3, r2, r3
    2c92:	07da      	lsls	r2, r3, #31
    2c94:	d41c      	bmi.n	2cd0 <nrfx_gpiote_0_irq_handler+0x94>
    2c96:	f109 0904 	add.w	r9, r9, #4
    2c9a:	f1bb 0f00 	cmp.w	fp, #0
    2c9e:	d014      	beq.n	2cca <nrfx_gpiote_0_irq_handler+0x8e>
    2ca0:	f8d8 1070 	ldr.w	r1, [r8, #112]	; 0x70
    2ca4:	f04f 4000 	mov.w	r0, #2147483648	; 0x80000000
    2ca8:	f7ff fd5c 	bl	2764 <__nrfy_internal_gpiote_events_process.constprop.0>
    2cac:	f8d8 107c 	ldr.w	r1, [r8, #124]	; 0x7c
    2cb0:	a806      	add	r0, sp, #24
    2cb2:	f7ff fd0d 	bl	26d0 <latch_pending_read_and_check>
    2cb6:	2800      	cmp	r0, #0
    2cb8:	d1da      	bne.n	2c70 <nrfx_gpiote_0_irq_handler+0x34>
    2cba:	f025 4500 	bic.w	r5, r5, #2147483648	; 0x80000000
    2cbe:	2401      	movs	r4, #1
    2cc0:	2d00      	cmp	r5, #0
    2cc2:	d176      	bne.n	2db2 <nrfx_gpiote_0_irq_handler+0x176>
    2cc4:	b009      	add	sp, #36	; 0x24
    2cc6:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    2cca:	f04f 0b01 	mov.w	fp, #1
    2cce:	e7d5      	b.n	2c7c <nrfx_gpiote_0_irq_handler+0x40>
    2cd0:	4b47      	ldr	r3, [pc, #284]	; (2df0 <nrfx_gpiote_0_irq_handler+0x1b4>)
    2cd2:	445b      	add	r3, fp
    2cd4:	9302      	str	r3, [sp, #8]
    2cd6:	f8d9 1000 	ldr.w	r1, [r9]
    2cda:	2900      	cmp	r1, #0
    2cdc:	d0db      	beq.n	2c96 <nrfx_gpiote_0_irq_handler+0x5a>
    2cde:	fa91 f1a1 	rbit	r1, r1
    2ce2:	fab1 f181 	clz	r1, r1
    2ce6:	9b02      	ldr	r3, [sp, #8]
    2ce8:	781c      	ldrb	r4, [r3, #0]
    2cea:	ea41 1444 	orr.w	r4, r1, r4, lsl #5
    2cee:	4620      	mov	r0, r4
    2cf0:	f7ff fca0 	bl	2634 <get_pin_idx>
    2cf4:	3008      	adds	r0, #8
    2cf6:	f838 7010 	ldrh.w	r7, [r8, r0, lsl #1]
    2cfa:	08c8      	lsrs	r0, r1, #3
    2cfc:	08bb      	lsrs	r3, r7, #2
    2cfe:	9303      	str	r3, [sp, #12]
    2d00:	2301      	movs	r3, #1
    2d02:	f819 2000 	ldrb.w	r2, [r9, r0]
    2d06:	f001 0107 	and.w	r1, r1, #7
    2d0a:	fa03 f101 	lsl.w	r1, r3, r1
    2d0e:	ea22 0201 	bic.w	r2, r2, r1
    2d12:	f809 2000 	strb.w	r2, [r9, r0]
    2d16:	a805      	add	r0, sp, #20
    2d18:	9405      	str	r4, [sp, #20]
    2d1a:	f7ff fc79 	bl	2610 <nrf_gpio_pin_port_decode>
    2d1e:	9a05      	ldr	r2, [sp, #20]
    2d20:	9b03      	ldr	r3, [sp, #12]
    2d22:	3280      	adds	r2, #128	; 0x80
    2d24:	f850 2022 	ldr.w	r2, [r0, r2, lsl #2]
    2d28:	f3c7 0682 	ubfx	r6, r7, #2, #3
    2d2c:	075b      	lsls	r3, r3, #29
    2d2e:	4637      	mov	r7, r6
    2d30:	f3c2 4201 	ubfx	r2, r2, #16, #2
    2d34:	d522      	bpl.n	2d7c <nrfx_gpiote_0_irq_handler+0x140>
    2d36:	4620      	mov	r0, r4
    2d38:	4639      	mov	r1, r7
    2d3a:	b2d6      	uxtb	r6, r2
    2d3c:	f7ff fc84 	bl	2648 <call_handler.constprop.0>
    2d40:	a805      	add	r0, sp, #20
    2d42:	9405      	str	r4, [sp, #20]
    2d44:	f7ff fc64 	bl	2610 <nrf_gpio_pin_port_decode>
    2d48:	9b05      	ldr	r3, [sp, #20]
    2d4a:	3380      	adds	r3, #128	; 0x80
    2d4c:	f850 3023 	ldr.w	r3, [r0, r3, lsl #2]
    2d50:	f3c3 4301 	ubfx	r3, r3, #16, #2
    2d54:	429e      	cmp	r6, r3
    2d56:	d107      	bne.n	2d68 <nrfx_gpiote_0_irq_handler+0x12c>
    2d58:	2100      	movs	r1, #0
    2d5a:	4620      	mov	r0, r4
    2d5c:	f001 fdf6 	bl	494c <nrf_gpio_cfg_sense_set>
    2d60:	4631      	mov	r1, r6
    2d62:	4620      	mov	r0, r4
    2d64:	f001 fdf2 	bl	494c <nrf_gpio_cfg_sense_set>
    2d68:	a805      	add	r0, sp, #20
    2d6a:	9405      	str	r4, [sp, #20]
    2d6c:	f7ff fc50 	bl	2610 <nrf_gpio_pin_port_decode>
    2d70:	2201      	movs	r2, #1
    2d72:	9b05      	ldr	r3, [sp, #20]
    2d74:	fa02 f303 	lsl.w	r3, r2, r3
    2d78:	6203      	str	r3, [r0, #32]
    2d7a:	e7ac      	b.n	2cd6 <nrfx_gpiote_0_irq_handler+0x9a>
    2d7c:	2a02      	cmp	r2, #2
    2d7e:	d10c      	bne.n	2d9a <nrfx_gpiote_0_irq_handler+0x15e>
    2d80:	2103      	movs	r1, #3
    2d82:	4620      	mov	r0, r4
    2d84:	f001 fde2 	bl	494c <nrf_gpio_cfg_sense_set>
    2d88:	f006 0305 	and.w	r3, r6, #5
    2d8c:	2b01      	cmp	r3, #1
    2d8e:	d1eb      	bne.n	2d68 <nrfx_gpiote_0_irq_handler+0x12c>
    2d90:	4639      	mov	r1, r7
    2d92:	4620      	mov	r0, r4
    2d94:	f7ff fc58 	bl	2648 <call_handler.constprop.0>
    2d98:	e7e6      	b.n	2d68 <nrfx_gpiote_0_irq_handler+0x12c>
    2d9a:	2102      	movs	r1, #2
    2d9c:	4620      	mov	r0, r4
    2d9e:	9203      	str	r2, [sp, #12]
    2da0:	f001 fdd4 	bl	494c <nrf_gpio_cfg_sense_set>
    2da4:	2e03      	cmp	r6, #3
    2da6:	d0f3      	beq.n	2d90 <nrfx_gpiote_0_irq_handler+0x154>
    2da8:	9a03      	ldr	r2, [sp, #12]
    2daa:	2a03      	cmp	r2, #3
    2dac:	d1dc      	bne.n	2d68 <nrfx_gpiote_0_irq_handler+0x12c>
    2dae:	2e02      	cmp	r6, #2
    2db0:	e7ed      	b.n	2d8e <nrfx_gpiote_0_irq_handler+0x152>
    2db2:	fa95 f3a5 	rbit	r3, r5
    2db6:	fab3 f383 	clz	r3, r3
    2dba:	fa04 f203 	lsl.w	r2, r4, r3
    2dbe:	009b      	lsls	r3, r3, #2
    2dc0:	f103 43a0 	add.w	r3, r3, #1342177280	; 0x50000000
    2dc4:	f503 4350 	add.w	r3, r3, #53248	; 0xd000
    2dc8:	f8d3 0510 	ldr.w	r0, [r3, #1296]	; 0x510
    2dcc:	f8d3 1510 	ldr.w	r1, [r3, #1296]	; 0x510
    2dd0:	f3c0 2005 	ubfx	r0, r0, #8, #6
    2dd4:	f3c1 4101 	ubfx	r1, r1, #16, #2
    2dd8:	ea25 0502 	bic.w	r5, r5, r2
    2ddc:	f7ff fc34 	bl	2648 <call_handler.constprop.0>
    2de0:	e76e      	b.n	2cc0 <nrfx_gpiote_0_irq_handler+0x84>
    2de2:	bf00      	nop
    2de4:	5000d000 	.word	0x5000d000
    2de8:	20000020 	.word	0x20000020
    2dec:	00005460 	.word	0x00005460
    2df0:	00005460 	.word	0x00005460

00002df4 <z_fatal_error>:
    2df4:	b538      	push	{r3, r4, r5, lr}
    2df6:	f3ef 8511 	mrs	r5, BASEPRI
    2dfa:	2320      	movs	r3, #32
    2dfc:	f383 8812 	msr	BASEPRI_MAX, r3
    2e00:	f3bf 8f6f 	isb	sy
    2e04:	4b06      	ldr	r3, [pc, #24]	; (2e20 <z_fatal_error+0x2c>)
    2e06:	689c      	ldr	r4, [r3, #8]
    2e08:	f001 fdef 	bl	49ea <k_sys_fatal_error_handler>
    2e0c:	f385 8811 	msr	BASEPRI, r5
    2e10:	f3bf 8f6f 	isb	sy
    2e14:	4620      	mov	r0, r4
    2e16:	e8bd 4038 	ldmia.w	sp!, {r3, r4, r5, lr}
    2e1a:	f7fd be6d 	b.w	af8 <z_impl_k_thread_abort>
    2e1e:	bf00      	nop
    2e20:	200003d8 	.word	0x200003d8

00002e24 <z_sys_init_run_level>:
    2e24:	b538      	push	{r3, r4, r5, lr}
    2e26:	4b09      	ldr	r3, [pc, #36]	; (2e4c <z_sys_init_run_level+0x28>)
    2e28:	f853 4020 	ldr.w	r4, [r3, r0, lsl #2]
    2e2c:	3001      	adds	r0, #1
    2e2e:	f853 5020 	ldr.w	r5, [r3, r0, lsl #2]
    2e32:	42a5      	cmp	r5, r4
    2e34:	d800      	bhi.n	2e38 <z_sys_init_run_level+0x14>
    2e36:	bd38      	pop	{r3, r4, r5, pc}
    2e38:	6863      	ldr	r3, [r4, #4]
    2e3a:	b123      	cbz	r3, 2e46 <z_sys_init_run_level+0x22>
    2e3c:	4620      	mov	r0, r4
    2e3e:	f001 fdd7 	bl	49f0 <do_device_init>
    2e42:	3408      	adds	r4, #8
    2e44:	e7f5      	b.n	2e32 <z_sys_init_run_level+0xe>
    2e46:	6823      	ldr	r3, [r4, #0]
    2e48:	4798      	blx	r3
    2e4a:	e7fa      	b.n	2e42 <z_sys_init_run_level+0x1e>
    2e4c:	000050ec 	.word	0x000050ec

00002e50 <bg_thread_main>:
    2e50:	2201      	movs	r2, #1
    2e52:	b570      	push	{r4, r5, r6, lr}
    2e54:	4b2a      	ldr	r3, [pc, #168]	; (2f00 <bg_thread_main+0xb0>)
    2e56:	2003      	movs	r0, #3
    2e58:	b086      	sub	sp, #24
    2e5a:	701a      	strb	r2, [r3, #0]
    2e5c:	f7ff ffe2 	bl	2e24 <z_sys_init_run_level>
    2e60:	f000 fe2c 	bl	3abc <boot_banner>
    2e64:	f001 fde0 	bl	4a28 <z_init_static>
    2e68:	2004      	movs	r0, #4
    2e6a:	f7ff ffdb 	bl	2e24 <z_sys_init_run_level>
    2e6e:	4c25      	ldr	r4, [pc, #148]	; (2f04 <bg_thread_main+0xb4>)
    2e70:	4d25      	ldr	r5, [pc, #148]	; (2f08 <bg_thread_main+0xb8>)
    2e72:	4626      	mov	r6, r4
    2e74:	42ae      	cmp	r6, r5
    2e76:	f104 0430 	add.w	r4, r4, #48	; 0x30
    2e7a:	d310      	bcc.n	2e9e <bg_thread_main+0x4e>
    2e7c:	f000 fb40 	bl	3500 <k_sched_lock>
    2e80:	4c20      	ldr	r4, [pc, #128]	; (2f04 <bg_thread_main+0xb4>)
    2e82:	4e22      	ldr	r6, [pc, #136]	; (2f0c <bg_thread_main+0xbc>)
    2e84:	42ac      	cmp	r4, r5
    2e86:	d326      	bcc.n	2ed6 <bg_thread_main+0x86>
    2e88:	f000 fb4e 	bl	3528 <k_sched_unlock>
    2e8c:	f7fd faec 	bl	468 <main>
    2e90:	4a1f      	ldr	r2, [pc, #124]	; (2f10 <bg_thread_main+0xc0>)
    2e92:	7b13      	ldrb	r3, [r2, #12]
    2e94:	f023 0301 	bic.w	r3, r3, #1
    2e98:	7313      	strb	r3, [r2, #12]
    2e9a:	b006      	add	sp, #24
    2e9c:	bd70      	pop	{r4, r5, r6, pc}
    2e9e:	f854 3c0c 	ldr.w	r3, [r4, #-12]
    2ea2:	9305      	str	r3, [sp, #20]
    2ea4:	f854 3c10 	ldr.w	r3, [r4, #-16]
    2ea8:	9304      	str	r3, [sp, #16]
    2eaa:	f854 3c14 	ldr.w	r3, [r4, #-20]
    2eae:	9303      	str	r3, [sp, #12]
    2eb0:	f854 3c18 	ldr.w	r3, [r4, #-24]
    2eb4:	9302      	str	r3, [sp, #8]
    2eb6:	f854 3c1c 	ldr.w	r3, [r4, #-28]
    2eba:	9301      	str	r3, [sp, #4]
    2ebc:	f854 3c20 	ldr.w	r3, [r4, #-32]
    2ec0:	9300      	str	r3, [sp, #0]
    2ec2:	e954 230a 	ldrd	r2, r3, [r4, #-40]	; 0x28
    2ec6:	e954 010c 	ldrd	r0, r1, [r4, #-48]	; 0x30
    2eca:	f000 f92b 	bl	3124 <z_setup_new_thread>
    2ece:	f854 3c30 	ldr.w	r3, [r4, #-48]
    2ed2:	655e      	str	r6, [r3, #84]	; 0x54
    2ed4:	e7cd      	b.n	2e72 <bg_thread_main+0x22>
    2ed6:	e9d4 230a 	ldrd	r2, r3, [r4, #40]	; 0x28
    2eda:	f1b3 3fff 	cmp.w	r3, #4294967295	; 0xffffffff
    2ede:	bf08      	it	eq
    2ee0:	f1b2 3fff 	cmpeq.w	r2, #4294967295	; 0xffffffff
    2ee4:	d005      	beq.n	2ef2 <bg_thread_main+0xa2>
    2ee6:	ea52 0103 	orrs.w	r1, r2, r3
    2eea:	6820      	ldr	r0, [r4, #0]
    2eec:	d103      	bne.n	2ef6 <bg_thread_main+0xa6>
    2eee:	f001 fdad 	bl	4a4c <z_impl_k_thread_start>
    2ef2:	3430      	adds	r4, #48	; 0x30
    2ef4:	e7c6      	b.n	2e84 <bg_thread_main+0x34>
    2ef6:	4631      	mov	r1, r6
    2ef8:	3018      	adds	r0, #24
    2efa:	f000 fce5 	bl	38c8 <z_add_timeout>
    2efe:	e7f8      	b.n	2ef2 <bg_thread_main+0xa2>
    2f00:	2000040d 	.word	0x2000040d
    2f04:	00004f98 	.word	0x00004f98
    2f08:	00004f98 	.word	0x00004f98
    2f0c:	00004b59 	.word	0x00004b59
    2f10:	20000160 	.word	0x20000160

00002f14 <z_bss_zero>:
    2f14:	b508      	push	{r3, lr}
    2f16:	4803      	ldr	r0, [pc, #12]	; (2f24 <z_bss_zero+0x10>)
    2f18:	4a03      	ldr	r2, [pc, #12]	; (2f28 <z_bss_zero+0x14>)
    2f1a:	2100      	movs	r1, #0
    2f1c:	1a12      	subs	r2, r2, r0
    2f1e:	f001 fd7f 	bl	4a20 <z_early_memset>
    2f22:	bd08      	pop	{r3, pc}
    2f24:	200000b8 	.word	0x200000b8
    2f28:	20000410 	.word	0x20000410

00002f2c <z_init_cpu>:
    2f2c:	2300      	movs	r3, #0
    2f2e:	2201      	movs	r2, #1
    2f30:	b570      	push	{r4, r5, r6, lr}
    2f32:	b086      	sub	sp, #24
    2f34:	e9cd 2304 	strd	r2, r3, [sp, #16]
    2f38:	220f      	movs	r2, #15
    2f3a:	9301      	str	r3, [sp, #4]
    2f3c:	e9cd 3202 	strd	r3, r2, [sp, #8]
    2f40:	2314      	movs	r3, #20
    2f42:	f44f 72a0 	mov.w	r2, #320	; 0x140
    2f46:	4d0e      	ldr	r5, [pc, #56]	; (2f80 <z_init_cpu+0x54>)
    2f48:	4e0e      	ldr	r6, [pc, #56]	; (2f84 <z_init_cpu+0x58>)
    2f4a:	fb03 5500 	mla	r5, r3, r0, r5
    2f4e:	490e      	ldr	r1, [pc, #56]	; (2f88 <z_init_cpu+0x5c>)
    2f50:	eb06 16c0 	add.w	r6, r6, r0, lsl #7
    2f54:	4604      	mov	r4, r0
    2f56:	fb02 1100 	mla	r1, r2, r0, r1
    2f5a:	4b0c      	ldr	r3, [pc, #48]	; (2f8c <z_init_cpu+0x60>)
    2f5c:	4630      	mov	r0, r6
    2f5e:	9500      	str	r5, [sp, #0]
    2f60:	f000 f8e0 	bl	3124 <z_setup_new_thread>
    2f64:	7b73      	ldrb	r3, [r6, #13]
    2f66:	742c      	strb	r4, [r5, #16]
    2f68:	f023 0304 	bic.w	r3, r3, #4
    2f6c:	7373      	strb	r3, [r6, #13]
    2f6e:	4b08      	ldr	r3, [pc, #32]	; (2f90 <z_init_cpu+0x64>)
    2f70:	3401      	adds	r4, #1
    2f72:	eb03 23c4 	add.w	r3, r3, r4, lsl #11
    2f76:	60ee      	str	r6, [r5, #12]
    2f78:	606b      	str	r3, [r5, #4]
    2f7a:	b006      	add	sp, #24
    2f7c:	bd70      	pop	{r4, r5, r6, pc}
    2f7e:	bf00      	nop
    2f80:	200003d8 	.word	0x200003d8
    2f84:	200000e0 	.word	0x200000e0
    2f88:	20000c10 	.word	0x20000c10
    2f8c:	00004a2b 	.word	0x00004a2b
    2f90:	20000410 	.word	0x20000410

00002f94 <z_cstart>:
    2f94:	b5bf      	push	{r0, r1, r2, r3, r4, r5, r7, lr}
    2f96:	2000      	movs	r0, #0
    2f98:	f7ff ff44 	bl	2e24 <z_sys_init_run_level>
    2f9c:	4b2c      	ldr	r3, [pc, #176]	; (3050 <z_cstart+0xbc>)
    2f9e:	f503 6200 	add.w	r2, r3, #2048	; 0x800
    2fa2:	f382 8808 	msr	MSP, r2
    2fa6:	f383 880a 	msr	MSPLIM, r3
    2faa:	2400      	movs	r4, #0
    2fac:	23e0      	movs	r3, #224	; 0xe0
    2fae:	4d29      	ldr	r5, [pc, #164]	; (3054 <z_cstart+0xc0>)
    2fb0:	4e29      	ldr	r6, [pc, #164]	; (3058 <z_cstart+0xc4>)
    2fb2:	f885 3022 	strb.w	r3, [r5, #34]	; 0x22
    2fb6:	77ec      	strb	r4, [r5, #31]
    2fb8:	762c      	strb	r4, [r5, #24]
    2fba:	766c      	strb	r4, [r5, #25]
    2fbc:	76ac      	strb	r4, [r5, #26]
    2fbe:	f885 4020 	strb.w	r4, [r5, #32]
    2fc2:	6a6b      	ldr	r3, [r5, #36]	; 0x24
    2fc4:	4f25      	ldr	r7, [pc, #148]	; (305c <z_cstart+0xc8>)
    2fc6:	f443 23e0 	orr.w	r3, r3, #458752	; 0x70000
    2fca:	626b      	str	r3, [r5, #36]	; 0x24
    2fcc:	f885 4023 	strb.w	r4, [r5, #35]	; 0x23
    2fd0:	f7fd fd60 	bl	a94 <z_arm_fault_init>
    2fd4:	f7fd fea4 	bl	d20 <z_arm_cpu_idle_init>
    2fd8:	f04f 33ff 	mov.w	r3, #4294967295	; 0xffffffff
    2fdc:	62ab      	str	r3, [r5, #40]	; 0x28
    2fde:	62eb      	str	r3, [r5, #44]	; 0x2c
    2fe0:	f7fe f82a 	bl	1038 <z_arm_mpu_init>
    2fe4:	f7fd fec0 	bl	d68 <z_arm_configure_static_mpu_regions>
    2fe8:	f240 1201 	movw	r2, #257	; 0x101
    2fec:	4b1c      	ldr	r3, [pc, #112]	; (3060 <z_cstart+0xcc>)
    2fee:	4d1d      	ldr	r5, [pc, #116]	; (3064 <z_cstart+0xd0>)
    2ff0:	819a      	strh	r2, [r3, #12]
    2ff2:	60b3      	str	r3, [r6, #8]
    2ff4:	e9c3 4418 	strd	r4, r4, [r3, #96]	; 0x60
    2ff8:	66dc      	str	r4, [r3, #108]	; 0x6c
    2ffa:	f001 fce2 	bl	49c2 <z_device_state_init>
    2ffe:	2001      	movs	r0, #1
    3000:	f7ff ff10 	bl	2e24 <z_sys_init_run_level>
    3004:	2002      	movs	r0, #2
    3006:	f7ff ff0d 	bl	2e24 <z_sys_init_run_level>
    300a:	f000 fac1 	bl	3590 <z_sched_init>
    300e:	4b16      	ldr	r3, [pc, #88]	; (3068 <z_cstart+0xd4>)
    3010:	6175      	str	r5, [r6, #20]
    3012:	9305      	str	r3, [sp, #20]
    3014:	2301      	movs	r3, #1
    3016:	4915      	ldr	r1, [pc, #84]	; (306c <z_cstart+0xd8>)
    3018:	f44f 6280 	mov.w	r2, #1024	; 0x400
    301c:	e9cd 4303 	strd	r4, r3, [sp, #12]
    3020:	4628      	mov	r0, r5
    3022:	463b      	mov	r3, r7
    3024:	e9cd 4401 	strd	r4, r4, [sp, #4]
    3028:	9400      	str	r4, [sp, #0]
    302a:	f000 f87b 	bl	3124 <z_setup_new_thread>
    302e:	4606      	mov	r6, r0
    3030:	7b6a      	ldrb	r2, [r5, #13]
    3032:	4628      	mov	r0, r5
    3034:	f022 0204 	bic.w	r2, r2, #4
    3038:	736a      	strb	r2, [r5, #13]
    303a:	f001 fd43 	bl	4ac4 <z_ready_thread>
    303e:	4620      	mov	r0, r4
    3040:	f7ff ff74 	bl	2f2c <z_init_cpu>
    3044:	463a      	mov	r2, r7
    3046:	4631      	mov	r1, r6
    3048:	4628      	mov	r0, r5
    304a:	f7fd fe45 	bl	cd8 <arch_switch_to_main_thread>
    304e:	bf00      	nop
    3050:	20000410 	.word	0x20000410
    3054:	e000ed00 	.word	0xe000ed00
    3058:	200003d8 	.word	0x200003d8
    305c:	00002e51 	.word	0x00002e51
    3060:	200001e0 	.word	0x200001e0
    3064:	20000160 	.word	0x20000160
    3068:	00005462 	.word	0x00005462
    306c:	20000d50 	.word	0x20000d50

00003070 <z_impl_k_sem_give>:
    3070:	b570      	push	{r4, r5, r6, lr}
    3072:	f3ef 8611 	mrs	r6, BASEPRI
    3076:	2320      	movs	r3, #32
    3078:	f383 8812 	msr	BASEPRI_MAX, r3
    307c:	f3bf 8f6f 	isb	sy
    3080:	6804      	ldr	r4, [r0, #0]
    3082:	42a0      	cmp	r0, r4
    3084:	d01a      	beq.n	30bc <z_impl_k_sem_give+0x4c>
    3086:	b1cc      	cbz	r4, 30bc <z_impl_k_sem_give+0x4c>
    3088:	e9d4 3200 	ldrd	r3, r2, [r4]
    308c:	2500      	movs	r5, #0
    308e:	6013      	str	r3, [r2, #0]
    3090:	605a      	str	r2, [r3, #4]
    3092:	7b63      	ldrb	r3, [r4, #13]
    3094:	e9c4 5500 	strd	r5, r5, [r4]
    3098:	f023 0302 	bic.w	r3, r3, #2
    309c:	7363      	strb	r3, [r4, #13]
    309e:	60a5      	str	r5, [r4, #8]
    30a0:	f104 0018 	add.w	r0, r4, #24
    30a4:	f001 fd7e 	bl	4ba4 <z_abort_timeout>
    30a8:	4620      	mov	r0, r4
    30aa:	67a5      	str	r5, [r4, #120]	; 0x78
    30ac:	f001 fd0a 	bl	4ac4 <z_ready_thread>
    30b0:	4631      	mov	r1, r6
    30b2:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    30b6:	4807      	ldr	r0, [pc, #28]	; (30d4 <z_impl_k_sem_give+0x64>)
    30b8:	f000 b9de 	b.w	3478 <z_reschedule>
    30bc:	e9d0 3202 	ldrd	r3, r2, [r0, #8]
    30c0:	429a      	cmp	r2, r3
    30c2:	bf18      	it	ne
    30c4:	3301      	addne	r3, #1
    30c6:	6083      	str	r3, [r0, #8]
    30c8:	f386 8811 	msr	BASEPRI, r6
    30cc:	f3bf 8f6f 	isb	sy
    30d0:	bd70      	pop	{r4, r5, r6, pc}
    30d2:	bf00      	nop
    30d4:	2000040e 	.word	0x2000040e

000030d8 <z_impl_k_sem_take>:
    30d8:	b513      	push	{r0, r1, r4, lr}
    30da:	f3ef 8111 	mrs	r1, BASEPRI
    30de:	2420      	movs	r4, #32
    30e0:	f384 8812 	msr	BASEPRI_MAX, r4
    30e4:	f3bf 8f6f 	isb	sy
    30e8:	6884      	ldr	r4, [r0, #8]
    30ea:	b144      	cbz	r4, 30fe <z_impl_k_sem_take+0x26>
    30ec:	3c01      	subs	r4, #1
    30ee:	6084      	str	r4, [r0, #8]
    30f0:	f381 8811 	msr	BASEPRI, r1
    30f4:	f3bf 8f6f 	isb	sy
    30f8:	2000      	movs	r0, #0
    30fa:	b002      	add	sp, #8
    30fc:	bd10      	pop	{r4, pc}
    30fe:	ea52 0403 	orrs.w	r4, r2, r3
    3102:	d106      	bne.n	3112 <z_impl_k_sem_take+0x3a>
    3104:	f381 8811 	msr	BASEPRI, r1
    3108:	f3bf 8f6f 	isb	sy
    310c:	f06f 000f 	mvn.w	r0, #15
    3110:	e7f3      	b.n	30fa <z_impl_k_sem_take+0x22>
    3112:	e9cd 2300 	strd	r2, r3, [sp]
    3116:	4602      	mov	r2, r0
    3118:	4801      	ldr	r0, [pc, #4]	; (3120 <z_impl_k_sem_take+0x48>)
    311a:	f000 f981 	bl	3420 <z_pend_curr>
    311e:	e7ec      	b.n	30fa <z_impl_k_sem_take+0x22>
    3120:	2000040e 	.word	0x2000040e

00003124 <z_setup_new_thread>:
    3124:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    3128:	4698      	mov	r8, r3
    312a:	b085      	sub	sp, #20
    312c:	f100 0358 	add.w	r3, r0, #88	; 0x58
    3130:	e9c0 3316 	strd	r3, r3, [r0, #88]	; 0x58
    3134:	9b10      	ldr	r3, [sp, #64]	; 0x40
    3136:	2600      	movs	r6, #0
    3138:	7303      	strb	r3, [r0, #12]
    313a:	2304      	movs	r3, #4
    313c:	3207      	adds	r2, #7
    313e:	f022 0507 	bic.w	r5, r2, #7
    3142:	7343      	strb	r3, [r0, #13]
    3144:	9b0f      	ldr	r3, [sp, #60]	; 0x3c
    3146:	eb01 0905 	add.w	r9, r1, r5
    314a:	460f      	mov	r7, r1
    314c:	7383      	strb	r3, [r0, #14]
    314e:	4649      	mov	r1, r9
    3150:	e9c0 6606 	strd	r6, r6, [r0, #24]
    3154:	6086      	str	r6, [r0, #8]
    3156:	73c6      	strb	r6, [r0, #15]
    3158:	4604      	mov	r4, r0
    315a:	f7fd fb35 	bl	7c8 <arch_tls_stack_setup>
    315e:	9b0e      	ldr	r3, [sp, #56]	; 0x38
    3160:	3007      	adds	r0, #7
    3162:	f020 0007 	bic.w	r0, r0, #7
    3166:	66a0      	str	r0, [r4, #104]	; 0x68
    3168:	e9c4 7518 	strd	r7, r5, [r4, #96]	; 0x60
    316c:	9302      	str	r3, [sp, #8]
    316e:	9b0d      	ldr	r3, [sp, #52]	; 0x34
    3170:	eba9 0900 	sub.w	r9, r9, r0
    3174:	9301      	str	r3, [sp, #4]
    3176:	9b0c      	ldr	r3, [sp, #48]	; 0x30
    3178:	464a      	mov	r2, r9
    317a:	9300      	str	r3, [sp, #0]
    317c:	4639      	mov	r1, r7
    317e:	4643      	mov	r3, r8
    3180:	4620      	mov	r0, r4
    3182:	f7fd fd8d 	bl	ca0 <arch_new_thread>
    3186:	4b05      	ldr	r3, [pc, #20]	; (319c <z_setup_new_thread+0x78>)
    3188:	6566      	str	r6, [r4, #84]	; 0x54
    318a:	689b      	ldr	r3, [r3, #8]
    318c:	b103      	cbz	r3, 3190 <z_setup_new_thread+0x6c>
    318e:	6edb      	ldr	r3, [r3, #108]	; 0x6c
    3190:	4648      	mov	r0, r9
    3192:	66e3      	str	r3, [r4, #108]	; 0x6c
    3194:	b005      	add	sp, #20
    3196:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    319a:	bf00      	nop
    319c:	200003d8 	.word	0x200003d8

000031a0 <unready_thread>:
    31a0:	b538      	push	{r3, r4, r5, lr}
    31a2:	f990 200d 	ldrsb.w	r2, [r0, #13]
    31a6:	4601      	mov	r1, r0
    31a8:	2a00      	cmp	r2, #0
    31aa:	7b43      	ldrb	r3, [r0, #13]
    31ac:	da04      	bge.n	31b8 <unready_thread+0x18>
    31ae:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    31b2:	7343      	strb	r3, [r0, #13]
    31b4:	f001 fc4c 	bl	4a50 <sys_dlist_remove>
    31b8:	4d0d      	ldr	r5, [pc, #52]	; (31f0 <unready_thread+0x50>)
    31ba:	462a      	mov	r2, r5
    31bc:	f852 4f18 	ldr.w	r4, [r2, #24]!
    31c0:	68ab      	ldr	r3, [r5, #8]
    31c2:	4294      	cmp	r4, r2
    31c4:	d000      	beq.n	31c8 <unready_thread+0x28>
    31c6:	b904      	cbnz	r4, 31ca <unready_thread+0x2a>
    31c8:	68ec      	ldr	r4, [r5, #12]
    31ca:	428b      	cmp	r3, r1
    31cc:	d007      	beq.n	31de <unready_thread+0x3e>
    31ce:	7b5a      	ldrb	r2, [r3, #13]
    31d0:	06d2      	lsls	r2, r2, #27
    31d2:	d104      	bne.n	31de <unready_thread+0x3e>
    31d4:	89da      	ldrh	r2, [r3, #14]
    31d6:	2a7f      	cmp	r2, #127	; 0x7f
    31d8:	d901      	bls.n	31de <unready_thread+0x3e>
    31da:	69a2      	ldr	r2, [r4, #24]
    31dc:	b12a      	cbz	r2, 31ea <unready_thread+0x4a>
    31de:	42a3      	cmp	r3, r4
    31e0:	d002      	beq.n	31e8 <unready_thread+0x48>
    31e2:	4620      	mov	r0, r4
    31e4:	f000 fab8 	bl	3758 <z_reset_time_slice>
    31e8:	4623      	mov	r3, r4
    31ea:	616b      	str	r3, [r5, #20]
    31ec:	bd38      	pop	{r3, r4, r5, pc}
    31ee:	bf00      	nop
    31f0:	200003d8 	.word	0x200003d8

000031f4 <ready_thread>:
    31f4:	b570      	push	{r4, r5, r6, lr}
    31f6:	f990 300d 	ldrsb.w	r3, [r0, #13]
    31fa:	7b42      	ldrb	r2, [r0, #13]
    31fc:	2b00      	cmp	r3, #0
    31fe:	db36      	blt.n	326e <ready_thread+0x7a>
    3200:	06d1      	lsls	r1, r2, #27
    3202:	d134      	bne.n	326e <ready_thread+0x7a>
    3204:	6983      	ldr	r3, [r0, #24]
    3206:	2b00      	cmp	r3, #0
    3208:	d131      	bne.n	326e <ready_thread+0x7a>
    320a:	4c1c      	ldr	r4, [pc, #112]	; (327c <ready_thread+0x88>)
    320c:	f062 027f 	orn	r2, r2, #127	; 0x7f
    3210:	7342      	strb	r2, [r0, #13]
    3212:	4622      	mov	r2, r4
    3214:	f852 1f18 	ldr.w	r1, [r2, #24]!
    3218:	4291      	cmp	r1, r2
    321a:	bf18      	it	ne
    321c:	460b      	movne	r3, r1
    321e:	69e1      	ldr	r1, [r4, #28]
    3220:	b923      	cbnz	r3, 322c <ready_thread+0x38>
    3222:	e9c0 2100 	strd	r2, r1, [r0]
    3226:	6008      	str	r0, [r1, #0]
    3228:	61e0      	str	r0, [r4, #28]
    322a:	e00c      	b.n	3246 <ready_thread+0x52>
    322c:	f990 500e 	ldrsb.w	r5, [r0, #14]
    3230:	f993 600e 	ldrsb.w	r6, [r3, #14]
    3234:	42b5      	cmp	r5, r6
    3236:	d01b      	beq.n	3270 <ready_thread+0x7c>
    3238:	42ae      	cmp	r6, r5
    323a:	dd19      	ble.n	3270 <ready_thread+0x7c>
    323c:	6859      	ldr	r1, [r3, #4]
    323e:	e9c0 3100 	strd	r3, r1, [r0]
    3242:	6008      	str	r0, [r1, #0]
    3244:	6058      	str	r0, [r3, #4]
    3246:	69a5      	ldr	r5, [r4, #24]
    3248:	4295      	cmp	r5, r2
    324a:	d000      	beq.n	324e <ready_thread+0x5a>
    324c:	b905      	cbnz	r5, 3250 <ready_thread+0x5c>
    324e:	68e5      	ldr	r5, [r4, #12]
    3250:	68a3      	ldr	r3, [r4, #8]
    3252:	7b5a      	ldrb	r2, [r3, #13]
    3254:	06d2      	lsls	r2, r2, #27
    3256:	d104      	bne.n	3262 <ready_thread+0x6e>
    3258:	89da      	ldrh	r2, [r3, #14]
    325a:	2a7f      	cmp	r2, #127	; 0x7f
    325c:	d901      	bls.n	3262 <ready_thread+0x6e>
    325e:	69aa      	ldr	r2, [r5, #24]
    3260:	b152      	cbz	r2, 3278 <ready_thread+0x84>
    3262:	42ab      	cmp	r3, r5
    3264:	d002      	beq.n	326c <ready_thread+0x78>
    3266:	4628      	mov	r0, r5
    3268:	f000 fa76 	bl	3758 <z_reset_time_slice>
    326c:	6165      	str	r5, [r4, #20]
    326e:	bd70      	pop	{r4, r5, r6, pc}
    3270:	4299      	cmp	r1, r3
    3272:	d0d6      	beq.n	3222 <ready_thread+0x2e>
    3274:	681b      	ldr	r3, [r3, #0]
    3276:	e7d3      	b.n	3220 <ready_thread+0x2c>
    3278:	6163      	str	r3, [r4, #20]
    327a:	e7f8      	b.n	326e <ready_thread+0x7a>
    327c:	200003d8 	.word	0x200003d8

00003280 <z_thread_halt>:
    3280:	2a00      	cmp	r2, #0
    3282:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    3286:	bf0c      	ite	eq
    3288:	f04f 0910 	moveq.w	r9, #16
    328c:	f04f 0908 	movne.w	r9, #8
    3290:	7b42      	ldrb	r2, [r0, #13]
    3292:	4604      	mov	r4, r0
    3294:	ea19 0f02 	tst.w	r9, r2
    3298:	460f      	mov	r7, r1
    329a:	d121      	bne.n	32e0 <z_thread_halt+0x60>
    329c:	ea49 0302 	orr.w	r3, r9, r2
    32a0:	09d2      	lsrs	r2, r2, #7
    32a2:	d12a      	bne.n	32fa <z_thread_halt+0x7a>
    32a4:	7343      	strb	r3, [r0, #13]
    32a6:	f1b9 0f08 	cmp.w	r9, #8
    32aa:	d02c      	beq.n	3306 <z_thread_halt+0x86>
    32ac:	f04f 0800 	mov.w	r8, #0
    32b0:	4e34      	ldr	r6, [pc, #208]	; (3384 <z_thread_halt+0x104>)
    32b2:	4633      	mov	r3, r6
    32b4:	f853 5f18 	ldr.w	r5, [r3, #24]!
    32b8:	429d      	cmp	r5, r3
    32ba:	d000      	beq.n	32be <z_thread_halt+0x3e>
    32bc:	b905      	cbnz	r5, 32c0 <z_thread_halt+0x40>
    32be:	68f5      	ldr	r5, [r6, #12]
    32c0:	68b3      	ldr	r3, [r6, #8]
    32c2:	42ab      	cmp	r3, r5
    32c4:	d002      	beq.n	32cc <z_thread_halt+0x4c>
    32c6:	4628      	mov	r0, r5
    32c8:	f000 fa46 	bl	3758 <z_reset_time_slice>
    32cc:	f1b9 0f10 	cmp.w	r9, #16
    32d0:	6175      	str	r5, [r6, #20]
    32d2:	d144      	bne.n	335e <z_thread_halt+0xde>
    32d4:	f3bf 8f5f 	dmb	sy
    32d8:	7b63      	ldrb	r3, [r4, #13]
    32da:	f023 0360 	bic.w	r3, r3, #96	; 0x60
    32de:	7363      	strb	r3, [r4, #13]
    32e0:	4b28      	ldr	r3, [pc, #160]	; (3384 <z_thread_halt+0x104>)
    32e2:	689b      	ldr	r3, [r3, #8]
    32e4:	42a3      	cmp	r3, r4
    32e6:	d147      	bne.n	3378 <z_thread_halt+0xf8>
    32e8:	f3ef 8305 	mrs	r3, IPSR
    32ec:	2b00      	cmp	r3, #0
    32ee:	d143      	bne.n	3378 <z_thread_halt+0xf8>
    32f0:	4638      	mov	r0, r7
    32f2:	e8bd 43f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    32f6:	f7fd bc15 	b.w	b24 <arch_swap>
    32fa:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    32fe:	7343      	strb	r3, [r0, #13]
    3300:	f001 fba6 	bl	4a50 <sys_dlist_remove>
    3304:	e7cf      	b.n	32a6 <z_thread_halt+0x26>
    3306:	68a3      	ldr	r3, [r4, #8]
    3308:	b113      	cbz	r3, 3310 <z_thread_halt+0x90>
    330a:	4620      	mov	r0, r4
    330c:	f001 fba8 	bl	4a60 <unpend_thread_no_timeout>
    3310:	f104 0018 	add.w	r0, r4, #24
    3314:	f001 fc46 	bl	4ba4 <z_abort_timeout>
    3318:	6da5      	ldr	r5, [r4, #88]	; 0x58
    331a:	f104 0658 	add.w	r6, r4, #88	; 0x58
    331e:	42ae      	cmp	r6, r5
    3320:	d011      	beq.n	3346 <z_thread_halt+0xc6>
    3322:	f04f 0800 	mov.w	r8, #0
    3326:	b175      	cbz	r5, 3346 <z_thread_halt+0xc6>
    3328:	4628      	mov	r0, r5
    332a:	f001 fb99 	bl	4a60 <unpend_thread_no_timeout>
    332e:	f105 0018 	add.w	r0, r5, #24
    3332:	f001 fc37 	bl	4ba4 <z_abort_timeout>
    3336:	4628      	mov	r0, r5
    3338:	f8c5 8078 	str.w	r8, [r5, #120]	; 0x78
    333c:	f7ff ff5a 	bl	31f4 <ready_thread>
    3340:	6da5      	ldr	r5, [r4, #88]	; 0x58
    3342:	42ae      	cmp	r6, r5
    3344:	d1ef      	bne.n	3326 <z_thread_halt+0xa6>
    3346:	4b0f      	ldr	r3, [pc, #60]	; (3384 <z_thread_halt+0x104>)
    3348:	689b      	ldr	r3, [r3, #8]
    334a:	429c      	cmp	r4, r3
    334c:	d1ae      	bne.n	32ac <z_thread_halt+0x2c>
    334e:	f3ef 8805 	mrs	r8, IPSR
    3352:	f1b8 0800 	subs.w	r8, r8, #0
    3356:	bf18      	it	ne
    3358:	f04f 0801 	movne.w	r8, #1
    335c:	e7a8      	b.n	32b0 <z_thread_halt+0x30>
    335e:	f1b8 0f00 	cmp.w	r8, #0
    3362:	d0b7      	beq.n	32d4 <z_thread_halt+0x54>
    3364:	f240 1201 	movw	r2, #257	; 0x101
    3368:	4b07      	ldr	r3, [pc, #28]	; (3388 <z_thread_halt+0x108>)
    336a:	819a      	strh	r2, [r3, #12]
    336c:	2200      	movs	r2, #0
    336e:	60b3      	str	r3, [r6, #8]
    3370:	e9c3 2218 	strd	r2, r2, [r3, #96]	; 0x60
    3374:	66da      	str	r2, [r3, #108]	; 0x6c
    3376:	e7ad      	b.n	32d4 <z_thread_halt+0x54>
    3378:	f387 8811 	msr	BASEPRI, r7
    337c:	f3bf 8f6f 	isb	sy
    3380:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
    3384:	200003d8 	.word	0x200003d8
    3388:	200001e0 	.word	0x200001e0

0000338c <move_thread_to_end_of_prio_q>:
    338c:	b570      	push	{r4, r5, r6, lr}
    338e:	f990 200d 	ldrsb.w	r2, [r0, #13]
    3392:	4601      	mov	r1, r0
    3394:	2a00      	cmp	r2, #0
    3396:	7b43      	ldrb	r3, [r0, #13]
    3398:	da04      	bge.n	33a4 <move_thread_to_end_of_prio_q+0x18>
    339a:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    339e:	7343      	strb	r3, [r0, #13]
    33a0:	f001 fb56 	bl	4a50 <sys_dlist_remove>
    33a4:	4c1d      	ldr	r4, [pc, #116]	; (341c <move_thread_to_end_of_prio_q+0x90>)
    33a6:	7b4b      	ldrb	r3, [r1, #13]
    33a8:	4622      	mov	r2, r4
    33aa:	f063 037f 	orn	r3, r3, #127	; 0x7f
    33ae:	734b      	strb	r3, [r1, #13]
    33b0:	f852 3f18 	ldr.w	r3, [r2, #24]!
    33b4:	69e0      	ldr	r0, [r4, #28]
    33b6:	4293      	cmp	r3, r2
    33b8:	bf08      	it	eq
    33ba:	2300      	moveq	r3, #0
    33bc:	b923      	cbnz	r3, 33c8 <move_thread_to_end_of_prio_q+0x3c>
    33be:	e9c1 2000 	strd	r2, r0, [r1]
    33c2:	6001      	str	r1, [r0, #0]
    33c4:	61e1      	str	r1, [r4, #28]
    33c6:	e00c      	b.n	33e2 <move_thread_to_end_of_prio_q+0x56>
    33c8:	f991 500e 	ldrsb.w	r5, [r1, #14]
    33cc:	f993 600e 	ldrsb.w	r6, [r3, #14]
    33d0:	42b5      	cmp	r5, r6
    33d2:	d01e      	beq.n	3412 <move_thread_to_end_of_prio_q+0x86>
    33d4:	42ae      	cmp	r6, r5
    33d6:	dd1c      	ble.n	3412 <move_thread_to_end_of_prio_q+0x86>
    33d8:	6858      	ldr	r0, [r3, #4]
    33da:	e9c1 3000 	strd	r3, r0, [r1]
    33de:	6001      	str	r1, [r0, #0]
    33e0:	6059      	str	r1, [r3, #4]
    33e2:	69a5      	ldr	r5, [r4, #24]
    33e4:	68a3      	ldr	r3, [r4, #8]
    33e6:	4295      	cmp	r5, r2
    33e8:	d000      	beq.n	33ec <move_thread_to_end_of_prio_q+0x60>
    33ea:	b905      	cbnz	r5, 33ee <move_thread_to_end_of_prio_q+0x62>
    33ec:	68e5      	ldr	r5, [r4, #12]
    33ee:	428b      	cmp	r3, r1
    33f0:	d007      	beq.n	3402 <move_thread_to_end_of_prio_q+0x76>
    33f2:	7b5a      	ldrb	r2, [r3, #13]
    33f4:	06d2      	lsls	r2, r2, #27
    33f6:	d104      	bne.n	3402 <move_thread_to_end_of_prio_q+0x76>
    33f8:	89da      	ldrh	r2, [r3, #14]
    33fa:	2a7f      	cmp	r2, #127	; 0x7f
    33fc:	d901      	bls.n	3402 <move_thread_to_end_of_prio_q+0x76>
    33fe:	69aa      	ldr	r2, [r5, #24]
    3400:	b12a      	cbz	r2, 340e <move_thread_to_end_of_prio_q+0x82>
    3402:	42ab      	cmp	r3, r5
    3404:	d002      	beq.n	340c <move_thread_to_end_of_prio_q+0x80>
    3406:	4628      	mov	r0, r5
    3408:	f000 f9a6 	bl	3758 <z_reset_time_slice>
    340c:	462b      	mov	r3, r5
    340e:	6163      	str	r3, [r4, #20]
    3410:	bd70      	pop	{r4, r5, r6, pc}
    3412:	4298      	cmp	r0, r3
    3414:	d0d3      	beq.n	33be <move_thread_to_end_of_prio_q+0x32>
    3416:	681b      	ldr	r3, [r3, #0]
    3418:	e7d0      	b.n	33bc <move_thread_to_end_of_prio_q+0x30>
    341a:	bf00      	nop
    341c:	200003d8 	.word	0x200003d8

00003420 <z_pend_curr>:
    3420:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    3422:	4b12      	ldr	r3, [pc, #72]	; (346c <z_pend_curr+0x4c>)
    3424:	460c      	mov	r4, r1
    3426:	e9dd 7606 	ldrd	r7, r6, [sp, #24]
    342a:	4611      	mov	r1, r2
    342c:	6898      	ldr	r0, [r3, #8]
    342e:	4a10      	ldr	r2, [pc, #64]	; (3470 <z_pend_curr+0x50>)
    3430:	6010      	str	r0, [r2, #0]
    3432:	f3ef 8211 	mrs	r2, BASEPRI
    3436:	2220      	movs	r2, #32
    3438:	f382 8812 	msr	BASEPRI_MAX, r2
    343c:	f3bf 8f6f 	isb	sy
    3440:	689d      	ldr	r5, [r3, #8]
    3442:	4628      	mov	r0, r5
    3444:	f001 fb16 	bl	4a74 <add_to_waitq_locked>
    3448:	f1b6 3fff 	cmp.w	r6, #4294967295	; 0xffffffff
    344c:	bf08      	it	eq
    344e:	f1b7 3fff 	cmpeq.w	r7, #4294967295	; 0xffffffff
    3452:	d006      	beq.n	3462 <z_pend_curr+0x42>
    3454:	463a      	mov	r2, r7
    3456:	4633      	mov	r3, r6
    3458:	4906      	ldr	r1, [pc, #24]	; (3474 <z_pend_curr+0x54>)
    345a:	f105 0018 	add.w	r0, r5, #24
    345e:	f000 fa33 	bl	38c8 <z_add_timeout>
    3462:	4620      	mov	r0, r4
    3464:	e8bd 40f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, lr}
    3468:	f7fd bb5c 	b.w	b24 <arch_swap>
    346c:	200003d8 	.word	0x200003d8
    3470:	200003f8 	.word	0x200003f8
    3474:	00004b59 	.word	0x00004b59

00003478 <z_reschedule>:
    3478:	b949      	cbnz	r1, 348e <z_reschedule+0x16>
    347a:	f3ef 8005 	mrs	r0, IPSR
    347e:	b930      	cbnz	r0, 348e <z_reschedule+0x16>
    3480:	4b05      	ldr	r3, [pc, #20]	; (3498 <z_reschedule+0x20>)
    3482:	695a      	ldr	r2, [r3, #20]
    3484:	689b      	ldr	r3, [r3, #8]
    3486:	429a      	cmp	r2, r3
    3488:	d001      	beq.n	348e <z_reschedule+0x16>
    348a:	f7fd bb4b 	b.w	b24 <arch_swap>
    348e:	f381 8811 	msr	BASEPRI, r1
    3492:	f3bf 8f6f 	isb	sy
    3496:	4770      	bx	lr
    3498:	200003d8 	.word	0x200003d8

0000349c <z_sched_start>:
    349c:	b510      	push	{r4, lr}
    349e:	f3ef 8411 	mrs	r4, BASEPRI
    34a2:	2220      	movs	r2, #32
    34a4:	f382 8812 	msr	BASEPRI_MAX, r2
    34a8:	f3bf 8f6f 	isb	sy
    34ac:	7b42      	ldrb	r2, [r0, #13]
    34ae:	0751      	lsls	r1, r2, #29
    34b0:	d404      	bmi.n	34bc <z_sched_start+0x20>
    34b2:	f384 8811 	msr	BASEPRI, r4
    34b6:	f3bf 8f6f 	isb	sy
    34ba:	bd10      	pop	{r4, pc}
    34bc:	f022 0204 	bic.w	r2, r2, #4
    34c0:	7342      	strb	r2, [r0, #13]
    34c2:	f7ff fe97 	bl	31f4 <ready_thread>
    34c6:	4621      	mov	r1, r4
    34c8:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    34cc:	4801      	ldr	r0, [pc, #4]	; (34d4 <z_sched_start+0x38>)
    34ce:	f7ff bfd3 	b.w	3478 <z_reschedule>
    34d2:	bf00      	nop
    34d4:	2000040e 	.word	0x2000040e

000034d8 <z_reschedule_irqlock>:
    34d8:	4603      	mov	r3, r0
    34da:	b948      	cbnz	r0, 34f0 <z_reschedule_irqlock+0x18>
    34dc:	f3ef 8205 	mrs	r2, IPSR
    34e0:	b932      	cbnz	r2, 34f0 <z_reschedule_irqlock+0x18>
    34e2:	4a06      	ldr	r2, [pc, #24]	; (34fc <z_reschedule_irqlock+0x24>)
    34e4:	6951      	ldr	r1, [r2, #20]
    34e6:	6892      	ldr	r2, [r2, #8]
    34e8:	4291      	cmp	r1, r2
    34ea:	d001      	beq.n	34f0 <z_reschedule_irqlock+0x18>
    34ec:	f7fd bb1a 	b.w	b24 <arch_swap>
    34f0:	f383 8811 	msr	BASEPRI, r3
    34f4:	f3bf 8f6f 	isb	sy
    34f8:	4770      	bx	lr
    34fa:	bf00      	nop
    34fc:	200003d8 	.word	0x200003d8

00003500 <k_sched_lock>:
    3500:	f3ef 8111 	mrs	r1, BASEPRI
    3504:	2320      	movs	r3, #32
    3506:	f383 8812 	msr	BASEPRI_MAX, r3
    350a:	f3bf 8f6f 	isb	sy
    350e:	4b05      	ldr	r3, [pc, #20]	; (3524 <k_sched_lock+0x24>)
    3510:	689a      	ldr	r2, [r3, #8]
    3512:	7bd3      	ldrb	r3, [r2, #15]
    3514:	3b01      	subs	r3, #1
    3516:	73d3      	strb	r3, [r2, #15]
    3518:	f381 8811 	msr	BASEPRI, r1
    351c:	f3bf 8f6f 	isb	sy
    3520:	4770      	bx	lr
    3522:	bf00      	nop
    3524:	200003d8 	.word	0x200003d8

00003528 <k_sched_unlock>:
    3528:	b570      	push	{r4, r5, r6, lr}
    352a:	f3ef 8611 	mrs	r6, BASEPRI
    352e:	2320      	movs	r3, #32
    3530:	f383 8812 	msr	BASEPRI_MAX, r3
    3534:	f3bf 8f6f 	isb	sy
    3538:	4d14      	ldr	r5, [pc, #80]	; (358c <k_sched_unlock+0x64>)
    353a:	68ab      	ldr	r3, [r5, #8]
    353c:	7bda      	ldrb	r2, [r3, #15]
    353e:	3201      	adds	r2, #1
    3540:	73da      	strb	r2, [r3, #15]
    3542:	462a      	mov	r2, r5
    3544:	f852 4f18 	ldr.w	r4, [r2, #24]!
    3548:	4294      	cmp	r4, r2
    354a:	d000      	beq.n	354e <k_sched_unlock+0x26>
    354c:	b904      	cbnz	r4, 3550 <k_sched_unlock+0x28>
    354e:	68ec      	ldr	r4, [r5, #12]
    3550:	7b5a      	ldrb	r2, [r3, #13]
    3552:	06d2      	lsls	r2, r2, #27
    3554:	d104      	bne.n	3560 <k_sched_unlock+0x38>
    3556:	89da      	ldrh	r2, [r3, #14]
    3558:	2a7f      	cmp	r2, #127	; 0x7f
    355a:	d901      	bls.n	3560 <k_sched_unlock+0x38>
    355c:	69a2      	ldr	r2, [r4, #24]
    355e:	b12a      	cbz	r2, 356c <k_sched_unlock+0x44>
    3560:	42a3      	cmp	r3, r4
    3562:	d002      	beq.n	356a <k_sched_unlock+0x42>
    3564:	4620      	mov	r0, r4
    3566:	f000 f8f7 	bl	3758 <z_reset_time_slice>
    356a:	4623      	mov	r3, r4
    356c:	616b      	str	r3, [r5, #20]
    356e:	f386 8811 	msr	BASEPRI, r6
    3572:	f3bf 8f6f 	isb	sy
    3576:	f3ef 8011 	mrs	r0, BASEPRI
    357a:	2320      	movs	r3, #32
    357c:	f383 8812 	msr	BASEPRI_MAX, r3
    3580:	f3bf 8f6f 	isb	sy
    3584:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    3588:	f7ff bfa6 	b.w	34d8 <z_reschedule_irqlock>
    358c:	200003d8 	.word	0x200003d8

00003590 <z_sched_init>:
    3590:	4b02      	ldr	r3, [pc, #8]	; (359c <z_sched_init+0xc>)
    3592:	f103 0218 	add.w	r2, r3, #24
    3596:	e9c3 2206 	strd	r2, r2, [r3, #24]
    359a:	4770      	bx	lr
    359c:	200003d8 	.word	0x200003d8

000035a0 <z_impl_k_yield>:
    35a0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    35a2:	f3ef 8611 	mrs	r6, BASEPRI
    35a6:	2320      	movs	r3, #32
    35a8:	f383 8812 	msr	BASEPRI_MAX, r3
    35ac:	f3bf 8f6f 	isb	sy
    35b0:	4c1d      	ldr	r4, [pc, #116]	; (3628 <z_impl_k_yield+0x88>)
    35b2:	4621      	mov	r1, r4
    35b4:	68a0      	ldr	r0, [r4, #8]
    35b6:	7b43      	ldrb	r3, [r0, #13]
    35b8:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    35bc:	7343      	strb	r3, [r0, #13]
    35be:	f001 fa47 	bl	4a50 <sys_dlist_remove>
    35c2:	68a3      	ldr	r3, [r4, #8]
    35c4:	7b5a      	ldrb	r2, [r3, #13]
    35c6:	f062 027f 	orn	r2, r2, #127	; 0x7f
    35ca:	735a      	strb	r2, [r3, #13]
    35cc:	f851 2f18 	ldr.w	r2, [r1, #24]!
    35d0:	69e0      	ldr	r0, [r4, #28]
    35d2:	428a      	cmp	r2, r1
    35d4:	bf08      	it	eq
    35d6:	2200      	moveq	r2, #0
    35d8:	b922      	cbnz	r2, 35e4 <z_impl_k_yield+0x44>
    35da:	e9c3 1000 	strd	r1, r0, [r3]
    35de:	6003      	str	r3, [r0, #0]
    35e0:	61e3      	str	r3, [r4, #28]
    35e2:	e00c      	b.n	35fe <z_impl_k_yield+0x5e>
    35e4:	f993 500e 	ldrsb.w	r5, [r3, #14]
    35e8:	f992 700e 	ldrsb.w	r7, [r2, #14]
    35ec:	42bd      	cmp	r5, r7
    35ee:	d017      	beq.n	3620 <z_impl_k_yield+0x80>
    35f0:	42af      	cmp	r7, r5
    35f2:	dd15      	ble.n	3620 <z_impl_k_yield+0x80>
    35f4:	6850      	ldr	r0, [r2, #4]
    35f6:	e9c3 2000 	strd	r2, r0, [r3]
    35fa:	6003      	str	r3, [r0, #0]
    35fc:	6053      	str	r3, [r2, #4]
    35fe:	69a5      	ldr	r5, [r4, #24]
    3600:	428d      	cmp	r5, r1
    3602:	d000      	beq.n	3606 <z_impl_k_yield+0x66>
    3604:	b905      	cbnz	r5, 3608 <z_impl_k_yield+0x68>
    3606:	68e5      	ldr	r5, [r4, #12]
    3608:	68a3      	ldr	r3, [r4, #8]
    360a:	429d      	cmp	r5, r3
    360c:	d002      	beq.n	3614 <z_impl_k_yield+0x74>
    360e:	4628      	mov	r0, r5
    3610:	f000 f8a2 	bl	3758 <z_reset_time_slice>
    3614:	6165      	str	r5, [r4, #20]
    3616:	4630      	mov	r0, r6
    3618:	e8bd 40f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, lr}
    361c:	f7fd ba82 	b.w	b24 <arch_swap>
    3620:	4282      	cmp	r2, r0
    3622:	d0da      	beq.n	35da <z_impl_k_yield+0x3a>
    3624:	6812      	ldr	r2, [r2, #0]
    3626:	e7d7      	b.n	35d8 <z_impl_k_yield+0x38>
    3628:	200003d8 	.word	0x200003d8

0000362c <z_tick_sleep>:
    362c:	ea50 0301 	orrs.w	r3, r0, r1
    3630:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    3634:	4605      	mov	r5, r0
    3636:	460e      	mov	r6, r1
    3638:	d103      	bne.n	3642 <z_tick_sleep+0x16>
    363a:	f7ff ffb1 	bl	35a0 <z_impl_k_yield>
    363e:	2000      	movs	r0, #0
    3640:	e02b      	b.n	369a <z_tick_sleep+0x6e>
    3642:	1c83      	adds	r3, r0, #2
    3644:	f171 33ff 	sbcs.w	r3, r1, #4294967295	; 0xffffffff
    3648:	db29      	blt.n	369e <z_tick_sleep+0x72>
    364a:	f001 fac0 	bl	4bce <sys_clock_tick_get_32>
    364e:	182c      	adds	r4, r5, r0
    3650:	f3ef 8811 	mrs	r8, BASEPRI
    3654:	2320      	movs	r3, #32
    3656:	f383 8812 	msr	BASEPRI_MAX, r3
    365a:	f3bf 8f6f 	isb	sy
    365e:	4f12      	ldr	r7, [pc, #72]	; (36a8 <z_tick_sleep+0x7c>)
    3660:	4b12      	ldr	r3, [pc, #72]	; (36ac <z_tick_sleep+0x80>)
    3662:	68b8      	ldr	r0, [r7, #8]
    3664:	6018      	str	r0, [r3, #0]
    3666:	f7ff fd9b 	bl	31a0 <unready_thread>
    366a:	68b8      	ldr	r0, [r7, #8]
    366c:	4910      	ldr	r1, [pc, #64]	; (36b0 <z_tick_sleep+0x84>)
    366e:	462a      	mov	r2, r5
    3670:	4633      	mov	r3, r6
    3672:	3018      	adds	r0, #24
    3674:	f000 f928 	bl	38c8 <z_add_timeout>
    3678:	68ba      	ldr	r2, [r7, #8]
    367a:	4640      	mov	r0, r8
    367c:	7b53      	ldrb	r3, [r2, #13]
    367e:	f043 0310 	orr.w	r3, r3, #16
    3682:	7353      	strb	r3, [r2, #13]
    3684:	f7fd fa4e 	bl	b24 <arch_swap>
    3688:	f001 faa1 	bl	4bce <sys_clock_tick_get_32>
    368c:	1a20      	subs	r0, r4, r0
    368e:	eb63 0303 	sbc.w	r3, r3, r3
    3692:	2801      	cmp	r0, #1
    3694:	f173 0300 	sbcs.w	r3, r3, #0
    3698:	dbd1      	blt.n	363e <z_tick_sleep+0x12>
    369a:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    369e:	f06f 0401 	mvn.w	r4, #1
    36a2:	1a24      	subs	r4, r4, r0
    36a4:	e7d4      	b.n	3650 <z_tick_sleep+0x24>
    36a6:	bf00      	nop
    36a8:	200003d8 	.word	0x200003d8
    36ac:	200003f8 	.word	0x200003f8
    36b0:	00004b59 	.word	0x00004b59

000036b4 <z_impl_k_sleep>:
    36b4:	f1b1 3fff 	cmp.w	r1, #4294967295	; 0xffffffff
    36b8:	bf08      	it	eq
    36ba:	f1b0 3fff 	cmpeq.w	r0, #4294967295	; 0xffffffff
    36be:	b508      	push	{r3, lr}
    36c0:	d106      	bne.n	36d0 <z_impl_k_sleep+0x1c>
    36c2:	4b0a      	ldr	r3, [pc, #40]	; (36ec <z_impl_k_sleep+0x38>)
    36c4:	6898      	ldr	r0, [r3, #8]
    36c6:	f001 fa0c 	bl	4ae2 <z_impl_k_thread_suspend>
    36ca:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    36ce:	bd08      	pop	{r3, pc}
    36d0:	f7ff ffac 	bl	362c <z_tick_sleep>
    36d4:	f44f 717a 	mov.w	r1, #1000	; 0x3e8
    36d8:	f647 73ff 	movw	r3, #32767	; 0x7fff
    36dc:	2200      	movs	r2, #0
    36de:	fbc0 3201 	smlal	r3, r2, r0, r1
    36e2:	0bd8      	lsrs	r0, r3, #15
    36e4:	ea40 4042 	orr.w	r0, r0, r2, lsl #17
    36e8:	e7f1      	b.n	36ce <z_impl_k_sleep+0x1a>
    36ea:	bf00      	nop
    36ec:	200003d8 	.word	0x200003d8

000036f0 <z_impl_k_sched_current_thread_query>:
    36f0:	4b01      	ldr	r3, [pc, #4]	; (36f8 <z_impl_k_sched_current_thread_query+0x8>)
    36f2:	6898      	ldr	r0, [r3, #8]
    36f4:	4770      	bx	lr
    36f6:	bf00      	nop
    36f8:	200003d8 	.word	0x200003d8

000036fc <slice_timeout>:
    36fc:	2201      	movs	r2, #1
    36fe:	4b04      	ldr	r3, [pc, #16]	; (3710 <slice_timeout+0x14>)
    3700:	1ac0      	subs	r0, r0, r3
    3702:	4b04      	ldr	r3, [pc, #16]	; (3714 <slice_timeout+0x18>)
    3704:	10c0      	asrs	r0, r0, #3
    3706:	4358      	muls	r0, r3
    3708:	4b03      	ldr	r3, [pc, #12]	; (3718 <slice_timeout+0x1c>)
    370a:	541a      	strb	r2, [r3, r0]
    370c:	4770      	bx	lr
    370e:	bf00      	nop
    3710:	20000260 	.word	0x20000260
    3714:	aaaaaaab 	.word	0xaaaaaaab
    3718:	2000040e 	.word	0x2000040e

0000371c <thread_is_sliceable>:
    371c:	89c3      	ldrh	r3, [r0, #14]
    371e:	2b7f      	cmp	r3, #127	; 0x7f
    3720:	d812      	bhi.n	3748 <thread_is_sliceable+0x2c>
    3722:	4b0a      	ldr	r3, [pc, #40]	; (374c <thread_is_sliceable+0x30>)
    3724:	681b      	ldr	r3, [r3, #0]
    3726:	b163      	cbz	r3, 3742 <thread_is_sliceable+0x26>
    3728:	4b09      	ldr	r3, [pc, #36]	; (3750 <thread_is_sliceable+0x34>)
    372a:	f990 200e 	ldrsb.w	r2, [r0, #14]
    372e:	681b      	ldr	r3, [r3, #0]
    3730:	429a      	cmp	r2, r3
    3732:	db09      	blt.n	3748 <thread_is_sliceable+0x2c>
    3734:	7b43      	ldrb	r3, [r0, #13]
    3736:	06db      	lsls	r3, r3, #27
    3738:	d106      	bne.n	3748 <thread_is_sliceable+0x2c>
    373a:	4b06      	ldr	r3, [pc, #24]	; (3754 <thread_is_sliceable+0x38>)
    373c:	1ac3      	subs	r3, r0, r3
    373e:	bf18      	it	ne
    3740:	2301      	movne	r3, #1
    3742:	f003 0001 	and.w	r0, r3, #1
    3746:	4770      	bx	lr
    3748:	2300      	movs	r3, #0
    374a:	e7fa      	b.n	3742 <thread_is_sliceable+0x26>
    374c:	20000400 	.word	0x20000400
    3750:	200003fc 	.word	0x200003fc
    3754:	200000e0 	.word	0x200000e0

00003758 <z_reset_time_slice>:
    3758:	b570      	push	{r4, r5, r6, lr}
    375a:	4b0e      	ldr	r3, [pc, #56]	; (3794 <z_reset_time_slice+0x3c>)
    375c:	4c0e      	ldr	r4, [pc, #56]	; (3798 <z_reset_time_slice+0x40>)
    375e:	7c1e      	ldrb	r6, [r3, #16]
    3760:	4605      	mov	r5, r0
    3762:	eb06 0346 	add.w	r3, r6, r6, lsl #1
    3766:	eb04 04c3 	add.w	r4, r4, r3, lsl #3
    376a:	4620      	mov	r0, r4
    376c:	f001 fa1a 	bl	4ba4 <z_abort_timeout>
    3770:	2200      	movs	r2, #0
    3772:	4b0a      	ldr	r3, [pc, #40]	; (379c <z_reset_time_slice+0x44>)
    3774:	4628      	mov	r0, r5
    3776:	559a      	strb	r2, [r3, r6]
    3778:	f7ff ffd0 	bl	371c <thread_is_sliceable>
    377c:	b148      	cbz	r0, 3792 <z_reset_time_slice+0x3a>
    377e:	4b08      	ldr	r3, [pc, #32]	; (37a0 <z_reset_time_slice+0x48>)
    3780:	4620      	mov	r0, r4
    3782:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    3786:	681a      	ldr	r2, [r3, #0]
    3788:	4906      	ldr	r1, [pc, #24]	; (37a4 <z_reset_time_slice+0x4c>)
    378a:	3a01      	subs	r2, #1
    378c:	17d3      	asrs	r3, r2, #31
    378e:	f000 b89b 	b.w	38c8 <z_add_timeout>
    3792:	bd70      	pop	{r4, r5, r6, pc}
    3794:	200003d8 	.word	0x200003d8
    3798:	20000260 	.word	0x20000260
    379c:	2000040e 	.word	0x2000040e
    37a0:	20000400 	.word	0x20000400
    37a4:	000036fd 	.word	0x000036fd

000037a8 <z_time_slice>:
    37a8:	b538      	push	{r3, r4, r5, lr}
    37aa:	f3ef 8511 	mrs	r5, BASEPRI
    37ae:	2320      	movs	r3, #32
    37b0:	f383 8812 	msr	BASEPRI_MAX, r3
    37b4:	f3bf 8f6f 	isb	sy
    37b8:	4b10      	ldr	r3, [pc, #64]	; (37fc <z_time_slice+0x54>)
    37ba:	4a11      	ldr	r2, [pc, #68]	; (3800 <z_time_slice+0x58>)
    37bc:	689c      	ldr	r4, [r3, #8]
    37be:	6810      	ldr	r0, [r2, #0]
    37c0:	42a0      	cmp	r0, r4
    37c2:	d106      	bne.n	37d2 <z_time_slice+0x2a>
    37c4:	f7ff ffc8 	bl	3758 <z_reset_time_slice>
    37c8:	f385 8811 	msr	BASEPRI, r5
    37cc:	f3bf 8f6f 	isb	sy
    37d0:	bd38      	pop	{r3, r4, r5, pc}
    37d2:	2100      	movs	r1, #0
    37d4:	7c1b      	ldrb	r3, [r3, #16]
    37d6:	6011      	str	r1, [r2, #0]
    37d8:	4a0a      	ldr	r2, [pc, #40]	; (3804 <z_time_slice+0x5c>)
    37da:	5cd3      	ldrb	r3, [r2, r3]
    37dc:	2b00      	cmp	r3, #0
    37de:	d0f3      	beq.n	37c8 <z_time_slice+0x20>
    37e0:	4620      	mov	r0, r4
    37e2:	f7ff ff9b 	bl	371c <thread_is_sliceable>
    37e6:	2800      	cmp	r0, #0
    37e8:	d0ee      	beq.n	37c8 <z_time_slice+0x20>
    37ea:	7b63      	ldrb	r3, [r4, #13]
    37ec:	06db      	lsls	r3, r3, #27
    37ee:	d102      	bne.n	37f6 <z_time_slice+0x4e>
    37f0:	4620      	mov	r0, r4
    37f2:	f7ff fdcb 	bl	338c <move_thread_to_end_of_prio_q>
    37f6:	4620      	mov	r0, r4
    37f8:	e7e4      	b.n	37c4 <z_time_slice+0x1c>
    37fa:	bf00      	nop
    37fc:	200003d8 	.word	0x200003d8
    3800:	200003f8 	.word	0x200003f8
    3804:	2000040e 	.word	0x2000040e

00003808 <z_data_copy>:
    3808:	b508      	push	{r3, lr}
    380a:	4806      	ldr	r0, [pc, #24]	; (3824 <z_data_copy+0x1c>)
    380c:	4a06      	ldr	r2, [pc, #24]	; (3828 <z_data_copy+0x20>)
    380e:	4907      	ldr	r1, [pc, #28]	; (382c <z_data_copy+0x24>)
    3810:	1a12      	subs	r2, r2, r0
    3812:	f001 f907 	bl	4a24 <z_early_memcpy>
    3816:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
    381a:	4a05      	ldr	r2, [pc, #20]	; (3830 <z_data_copy+0x28>)
    381c:	4905      	ldr	r1, [pc, #20]	; (3834 <z_data_copy+0x2c>)
    381e:	4806      	ldr	r0, [pc, #24]	; (3838 <z_data_copy+0x30>)
    3820:	f001 b900 	b.w	4a24 <z_early_memcpy>
    3824:	20000000 	.word	0x20000000
    3828:	200000b4 	.word	0x200000b4
    382c:	000054a4 	.word	0x000054a4
    3830:	00000000 	.word	0x00000000
    3834:	000054a4 	.word	0x000054a4
    3838:	20000000 	.word	0x20000000

0000383c <elapsed>:
    383c:	4b03      	ldr	r3, [pc, #12]	; (384c <elapsed+0x10>)
    383e:	681b      	ldr	r3, [r3, #0]
    3840:	b90b      	cbnz	r3, 3846 <elapsed+0xa>
    3842:	f7fe bcb7 	b.w	21b4 <sys_clock_elapsed>
    3846:	2000      	movs	r0, #0
    3848:	4770      	bx	lr
    384a:	bf00      	nop
    384c:	20000404 	.word	0x20000404

00003850 <remove_timeout>:
    3850:	b530      	push	{r4, r5, lr}
    3852:	b170      	cbz	r0, 3872 <remove_timeout+0x22>
    3854:	4b0b      	ldr	r3, [pc, #44]	; (3884 <remove_timeout+0x34>)
    3856:	685b      	ldr	r3, [r3, #4]
    3858:	4298      	cmp	r0, r3
    385a:	d00a      	beq.n	3872 <remove_timeout+0x22>
    385c:	6803      	ldr	r3, [r0, #0]
    385e:	b143      	cbz	r3, 3872 <remove_timeout+0x22>
    3860:	e9d3 2104 	ldrd	r2, r1, [r3, #16]
    3864:	e9d0 4504 	ldrd	r4, r5, [r0, #16]
    3868:	1912      	adds	r2, r2, r4
    386a:	eb41 0105 	adc.w	r1, r1, r5
    386e:	e9c3 2104 	strd	r2, r1, [r3, #16]
    3872:	e9d0 3200 	ldrd	r3, r2, [r0]
    3876:	6013      	str	r3, [r2, #0]
    3878:	605a      	str	r2, [r3, #4]
    387a:	2300      	movs	r3, #0
    387c:	e9c0 3300 	strd	r3, r3, [r0]
    3880:	bd30      	pop	{r4, r5, pc}
    3882:	bf00      	nop
    3884:	200000a4 	.word	0x200000a4

00003888 <next_timeout>:
    3888:	b510      	push	{r4, lr}
    388a:	4b0e      	ldr	r3, [pc, #56]	; (38c4 <next_timeout+0x3c>)
    388c:	681c      	ldr	r4, [r3, #0]
    388e:	429c      	cmp	r4, r3
    3890:	d104      	bne.n	389c <next_timeout+0x14>
    3892:	f7ff ffd3 	bl	383c <elapsed>
    3896:	f06f 4000 	mvn.w	r0, #2147483648	; 0x80000000
    389a:	bd10      	pop	{r4, pc}
    389c:	f7ff ffce 	bl	383c <elapsed>
    38a0:	2c00      	cmp	r4, #0
    38a2:	d0f8      	beq.n	3896 <next_timeout+0xe>
    38a4:	e9d4 3204 	ldrd	r3, r2, [r4, #16]
    38a8:	1a1b      	subs	r3, r3, r0
    38aa:	eb62 72e0 	sbc.w	r2, r2, r0, asr #31
    38ae:	f1b3 4f00 	cmp.w	r3, #2147483648	; 0x80000000
    38b2:	f172 0100 	sbcs.w	r1, r2, #0
    38b6:	daee      	bge.n	3896 <next_timeout+0xe>
    38b8:	2a00      	cmp	r2, #0
    38ba:	bfac      	ite	ge
    38bc:	4618      	movge	r0, r3
    38be:	2000      	movlt	r0, #0
    38c0:	e7eb      	b.n	389a <next_timeout+0x12>
    38c2:	bf00      	nop
    38c4:	200000a4 	.word	0x200000a4

000038c8 <z_add_timeout>:
    38c8:	f1b3 3fff 	cmp.w	r3, #4294967295	; 0xffffffff
    38cc:	bf08      	it	eq
    38ce:	f1b2 3fff 	cmpeq.w	r2, #4294967295	; 0xffffffff
    38d2:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    38d4:	4604      	mov	r4, r0
    38d6:	461d      	mov	r5, r3
    38d8:	4616      	mov	r6, r2
    38da:	d05e      	beq.n	399a <z_add_timeout+0xd2>
    38dc:	6081      	str	r1, [r0, #8]
    38de:	f3ef 8711 	mrs	r7, BASEPRI
    38e2:	2320      	movs	r3, #32
    38e4:	f383 8812 	msr	BASEPRI_MAX, r3
    38e8:	f3bf 8f6f 	isb	sy
    38ec:	3201      	adds	r2, #1
    38ee:	f175 33ff 	sbcs.w	r3, r5, #4294967295	; 0xffffffff
    38f2:	da24      	bge.n	393e <z_add_timeout+0x76>
    38f4:	f06f 0301 	mvn.w	r3, #1
    38f8:	492d      	ldr	r1, [pc, #180]	; (39b0 <z_add_timeout+0xe8>)
    38fa:	e9d1 2000 	ldrd	r2, r0, [r1]
    38fe:	1a9b      	subs	r3, r3, r2
    3900:	f04f 32ff 	mov.w	r2, #4294967295	; 0xffffffff
    3904:	eb62 0000 	sbc.w	r0, r2, r0
    3908:	1b9e      	subs	r6, r3, r6
    390a:	eb60 0005 	sbc.w	r0, r0, r5
    390e:	2e01      	cmp	r6, #1
    3910:	f170 0300 	sbcs.w	r3, r0, #0
    3914:	da01      	bge.n	391a <z_add_timeout+0x52>
    3916:	2601      	movs	r6, #1
    3918:	2000      	movs	r0, #0
    391a:	e9c4 6004 	strd	r6, r0, [r4, #16]
    391e:	4e25      	ldr	r6, [pc, #148]	; (39b4 <z_add_timeout+0xec>)
    3920:	f8d6 c000 	ldr.w	ip, [r6]
    3924:	6875      	ldr	r5, [r6, #4]
    3926:	45b4      	cmp	ip, r6
    3928:	bf08      	it	eq
    392a:	f04f 0c00 	moveq.w	ip, #0
    392e:	f1bc 0f00 	cmp.w	ip, #0
    3932:	d10d      	bne.n	3950 <z_add_timeout+0x88>
    3934:	e9c4 6500 	strd	r6, r5, [r4]
    3938:	602c      	str	r4, [r5, #0]
    393a:	6074      	str	r4, [r6, #4]
    393c:	e01c      	b.n	3978 <z_add_timeout+0xb0>
    393e:	f7ff ff7d 	bl	383c <elapsed>
    3942:	3601      	adds	r6, #1
    3944:	f145 0500 	adc.w	r5, r5, #0
    3948:	1836      	adds	r6, r6, r0
    394a:	eb45 70e0 	adc.w	r0, r5, r0, asr #31
    394e:	e7e4      	b.n	391a <z_add_timeout+0x52>
    3950:	e9dc 2004 	ldrd	r2, r0, [ip, #16]
    3954:	e9d4 3104 	ldrd	r3, r1, [r4, #16]
    3958:	4293      	cmp	r3, r2
    395a:	eb71 0e00 	sbcs.w	lr, r1, r0
    395e:	da1d      	bge.n	399c <z_add_timeout+0xd4>
    3960:	1ad2      	subs	r2, r2, r3
    3962:	f8dc 3004 	ldr.w	r3, [ip, #4]
    3966:	eb60 0001 	sbc.w	r0, r0, r1
    396a:	e9cc 2004 	strd	r2, r0, [ip, #16]
    396e:	e9c4 c300 	strd	ip, r3, [r4]
    3972:	601c      	str	r4, [r3, #0]
    3974:	f8cc 4004 	str.w	r4, [ip, #4]
    3978:	6833      	ldr	r3, [r6, #0]
    397a:	42b3      	cmp	r3, r6
    397c:	d009      	beq.n	3992 <z_add_timeout+0xca>
    397e:	429c      	cmp	r4, r3
    3980:	d107      	bne.n	3992 <z_add_timeout+0xca>
    3982:	4b0d      	ldr	r3, [pc, #52]	; (39b8 <z_add_timeout+0xf0>)
    3984:	681c      	ldr	r4, [r3, #0]
    3986:	b924      	cbnz	r4, 3992 <z_add_timeout+0xca>
    3988:	f7ff ff7e 	bl	3888 <next_timeout>
    398c:	4621      	mov	r1, r4
    398e:	f7fe fbe3 	bl	2158 <sys_clock_set_timeout>
    3992:	f387 8811 	msr	BASEPRI, r7
    3996:	f3bf 8f6f 	isb	sy
    399a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    399c:	1a9b      	subs	r3, r3, r2
    399e:	eb61 0100 	sbc.w	r1, r1, r0
    39a2:	45ac      	cmp	ip, r5
    39a4:	e9c4 3104 	strd	r3, r1, [r4, #16]
    39a8:	d0c4      	beq.n	3934 <z_add_timeout+0x6c>
    39aa:	f8dc c000 	ldr.w	ip, [ip]
    39ae:	e7be      	b.n	392e <z_add_timeout+0x66>
    39b0:	20000278 	.word	0x20000278
    39b4:	200000a4 	.word	0x200000a4
    39b8:	20000404 	.word	0x20000404

000039bc <sys_clock_announce>:
    39bc:	e92d 4ff8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
    39c0:	f3ef 8c11 	mrs	ip, BASEPRI
    39c4:	2320      	movs	r3, #32
    39c6:	f383 8812 	msr	BASEPRI_MAX, r3
    39ca:	f3bf 8f6f 	isb	sy
    39ce:	f8df a0b0 	ldr.w	sl, [pc, #176]	; 3a80 <sys_clock_announce+0xc4>
    39d2:	f8df 90b0 	ldr.w	r9, [pc, #176]	; 3a84 <sys_clock_announce+0xc8>
    39d6:	2400      	movs	r4, #0
    39d8:	f8c9 0000 	str.w	r0, [r9]
    39dc:	f8da 0000 	ldr.w	r0, [sl]
    39e0:	2500      	movs	r5, #0
    39e2:	4550      	cmp	r0, sl
    39e4:	bf08      	it	eq
    39e6:	2000      	moveq	r0, #0
    39e8:	4f27      	ldr	r7, [pc, #156]	; (3a88 <sys_clock_announce+0xcc>)
    39ea:	46e0      	mov	r8, ip
    39ec:	e9d7 2100 	ldrd	r2, r1, [r7]
    39f0:	f8d9 3000 	ldr.w	r3, [r9]
    39f4:	b378      	cbz	r0, 3a56 <sys_clock_announce+0x9a>
    39f6:	e9d0 6c04 	ldrd	r6, ip, [r0, #16]
    39fa:	ea4f 7ee3 	mov.w	lr, r3, asr #31
    39fe:	42b3      	cmp	r3, r6
    3a00:	eb7e 0b0c 	sbcs.w	fp, lr, ip
    3a04:	da05      	bge.n	3a12 <sys_clock_announce+0x56>
    3a06:	1af6      	subs	r6, r6, r3
    3a08:	eb6c 040e 	sbc.w	r4, ip, lr
    3a0c:	e9c0 6404 	strd	r6, r4, [r0, #16]
    3a10:	e021      	b.n	3a56 <sys_clock_announce+0x9a>
    3a12:	18b2      	adds	r2, r6, r2
    3a14:	eb41 71e6 	adc.w	r1, r1, r6, asr #31
    3a18:	e9c0 4504 	strd	r4, r5, [r0, #16]
    3a1c:	e9c7 2100 	strd	r2, r1, [r7]
    3a20:	f7ff ff16 	bl	3850 <remove_timeout>
    3a24:	f388 8811 	msr	BASEPRI, r8
    3a28:	f3bf 8f6f 	isb	sy
    3a2c:	6883      	ldr	r3, [r0, #8]
    3a2e:	4798      	blx	r3
    3a30:	f3ef 8811 	mrs	r8, BASEPRI
    3a34:	2320      	movs	r3, #32
    3a36:	f383 8812 	msr	BASEPRI_MAX, r3
    3a3a:	f3bf 8f6f 	isb	sy
    3a3e:	f8d9 3000 	ldr.w	r3, [r9]
    3a42:	f8da 0000 	ldr.w	r0, [sl]
    3a46:	1b9b      	subs	r3, r3, r6
    3a48:	4550      	cmp	r0, sl
    3a4a:	46c4      	mov	ip, r8
    3a4c:	f8c9 3000 	str.w	r3, [r9]
    3a50:	d1cb      	bne.n	39ea <sys_clock_announce+0x2e>
    3a52:	e9d7 2100 	ldrd	r2, r1, [r7]
    3a56:	2400      	movs	r4, #0
    3a58:	189a      	adds	r2, r3, r2
    3a5a:	eb41 73e3 	adc.w	r3, r1, r3, asr #31
    3a5e:	e9c7 2300 	strd	r2, r3, [r7]
    3a62:	f8c9 4000 	str.w	r4, [r9]
    3a66:	f7ff ff0f 	bl	3888 <next_timeout>
    3a6a:	4621      	mov	r1, r4
    3a6c:	f7fe fb74 	bl	2158 <sys_clock_set_timeout>
    3a70:	f388 8811 	msr	BASEPRI, r8
    3a74:	f3bf 8f6f 	isb	sy
    3a78:	e8bd 4ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
    3a7c:	f7ff be94 	b.w	37a8 <z_time_slice>
    3a80:	200000a4 	.word	0x200000a4
    3a84:	20000404 	.word	0x20000404
    3a88:	20000278 	.word	0x20000278

00003a8c <sys_clock_tick_get>:
    3a8c:	b510      	push	{r4, lr}
    3a8e:	f3ef 8411 	mrs	r4, BASEPRI
    3a92:	2320      	movs	r3, #32
    3a94:	f383 8812 	msr	BASEPRI_MAX, r3
    3a98:	f3bf 8f6f 	isb	sy
    3a9c:	f7ff fece 	bl	383c <elapsed>
    3aa0:	4603      	mov	r3, r0
    3aa2:	4a05      	ldr	r2, [pc, #20]	; (3ab8 <sys_clock_tick_get+0x2c>)
    3aa4:	e9d2 0100 	ldrd	r0, r1, [r2]
    3aa8:	1818      	adds	r0, r3, r0
    3aaa:	eb41 71e3 	adc.w	r1, r1, r3, asr #31
    3aae:	f384 8811 	msr	BASEPRI, r4
    3ab2:	f3bf 8f6f 	isb	sy
    3ab6:	bd10      	pop	{r4, pc}
    3ab8:	20000278 	.word	0x20000278

00003abc <boot_banner>:
    3abc:	4801      	ldr	r0, [pc, #4]	; (3ac4 <boot_banner+0x8>)
    3abe:	f000 bb87 	b.w	41d0 <printk>
    3ac2:	bf00      	nop
    3ac4:	00005467 	.word	0x00005467

00003ac8 <printf>:
    3ac8:	b40f      	push	{r0, r1, r2, r3}
    3aca:	b507      	push	{r0, r1, r2, lr}
    3acc:	aa04      	add	r2, sp, #16
    3ace:	4b06      	ldr	r3, [pc, #24]	; (3ae8 <printf+0x20>)
    3ad0:	f852 1b04 	ldr.w	r1, [r2], #4
    3ad4:	6818      	ldr	r0, [r3, #0]
    3ad6:	9201      	str	r2, [sp, #4]
    3ad8:	f000 f828 	bl	3b2c <__l_vfprintf>
    3adc:	b003      	add	sp, #12
    3ade:	f85d eb04 	ldr.w	lr, [sp], #4
    3ae2:	b004      	add	sp, #16
    3ae4:	4770      	bx	lr
    3ae6:	bf00      	nop
    3ae8:	00004fec 	.word	0x00004fec

00003aec <puts>:
    3aec:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    3aee:	4b0e      	ldr	r3, [pc, #56]	; (3b28 <puts+0x3c>)
    3af0:	4606      	mov	r6, r0
    3af2:	681d      	ldr	r5, [r3, #0]
    3af4:	78ab      	ldrb	r3, [r5, #2]
    3af6:	079b      	lsls	r3, r3, #30
    3af8:	d512      	bpl.n	3b20 <puts+0x34>
    3afa:	686f      	ldr	r7, [r5, #4]
    3afc:	f816 4b01 	ldrb.w	r4, [r6], #1
    3b00:	4629      	mov	r1, r5
    3b02:	b92c      	cbnz	r4, 3b10 <puts+0x24>
    3b04:	200a      	movs	r0, #10
    3b06:	47b8      	blx	r7
    3b08:	2800      	cmp	r0, #0
    3b0a:	db05      	blt.n	3b18 <puts+0x2c>
    3b0c:	4620      	mov	r0, r4
    3b0e:	e009      	b.n	3b24 <puts+0x38>
    3b10:	4620      	mov	r0, r4
    3b12:	47b8      	blx	r7
    3b14:	2800      	cmp	r0, #0
    3b16:	daf1      	bge.n	3afc <puts+0x10>
    3b18:	78ab      	ldrb	r3, [r5, #2]
    3b1a:	f043 0304 	orr.w	r3, r3, #4
    3b1e:	70ab      	strb	r3, [r5, #2]
    3b20:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    3b24:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    3b26:	bf00      	nop
    3b28:	00004fec 	.word	0x00004fec

00003b2c <__l_vfprintf>:
    3b2c:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    3b30:	6843      	ldr	r3, [r0, #4]
    3b32:	b08d      	sub	sp, #52	; 0x34
    3b34:	4615      	mov	r5, r2
    3b36:	4680      	mov	r8, r0
    3b38:	9302      	str	r3, [sp, #8]
    3b3a:	7883      	ldrb	r3, [r0, #2]
    3b3c:	079a      	lsls	r2, r3, #30
    3b3e:	f140 810d 	bpl.w	3d5c <__l_vfprintf+0x230>
    3b42:	2400      	movs	r4, #0
    3b44:	780e      	ldrb	r6, [r1, #0]
    3b46:	2e00      	cmp	r6, #0
    3b48:	f000 810a 	beq.w	3d60 <__l_vfprintf+0x234>
    3b4c:	2e25      	cmp	r6, #37	; 0x25
    3b4e:	d00b      	beq.n	3b68 <__l_vfprintf+0x3c>
    3b50:	1c4b      	adds	r3, r1, #1
    3b52:	9303      	str	r3, [sp, #12]
    3b54:	3401      	adds	r4, #1
    3b56:	4641      	mov	r1, r8
    3b58:	4630      	mov	r0, r6
    3b5a:	9b02      	ldr	r3, [sp, #8]
    3b5c:	4798      	blx	r3
    3b5e:	2800      	cmp	r0, #0
    3b60:	f2c0 80f6 	blt.w	3d50 <__l_vfprintf+0x224>
    3b64:	9903      	ldr	r1, [sp, #12]
    3b66:	e7ed      	b.n	3b44 <__l_vfprintf+0x18>
    3b68:	784e      	ldrb	r6, [r1, #1]
    3b6a:	1c8b      	adds	r3, r1, #2
    3b6c:	2e25      	cmp	r6, #37	; 0x25
    3b6e:	9303      	str	r3, [sp, #12]
    3b70:	d0f0      	beq.n	3b54 <__l_vfprintf+0x28>
    3b72:	2700      	movs	r7, #0
    3b74:	46b9      	mov	r9, r7
    3b76:	46bb      	mov	fp, r7
    3b78:	f1bb 0f1f 	cmp.w	fp, #31
    3b7c:	d838      	bhi.n	3bf0 <__l_vfprintf+0xc4>
    3b7e:	f1a6 0320 	sub.w	r3, r6, #32
    3b82:	2b10      	cmp	r3, #16
    3b84:	d80a      	bhi.n	3b9c <__l_vfprintf+0x70>
    3b86:	e8df f003 	tbb	[pc, r3]
    3b8a:	092a      	.short	0x092a
    3b8c:	09093009 	.word	0x09093009
    3b90:	09092109 	.word	0x09092109
    3b94:	2d092809 	.word	0x2d092809
    3b98:	0909      	.short	0x0909
    3b9a:	1f          	.byte	0x1f
    3b9b:	00          	.byte	0x00
    3b9c:	f1a6 0330 	sub.w	r3, r6, #48	; 0x30
    3ba0:	2b09      	cmp	r3, #9
    3ba2:	d933      	bls.n	3c0c <__l_vfprintf+0xe0>
    3ba4:	2e2a      	cmp	r6, #42	; 0x2a
    3ba6:	d137      	bne.n	3c18 <__l_vfprintf+0xec>
    3ba8:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3bac:	f855 3b04 	ldr.w	r3, [r5], #4
    3bb0:	f040 8082 	bne.w	3cb8 <__l_vfprintf+0x18c>
    3bb4:	2b00      	cmp	r3, #0
    3bb6:	bfa7      	ittee	ge
    3bb8:	f04b 0b20 	orrge.w	fp, fp, #32
    3bbc:	4699      	movge	r9, r3
    3bbe:	f1c3 0900 	rsblt	r9, r3, #0
    3bc2:	f04b 0b28 	orrlt.w	fp, fp, #40	; 0x28
    3bc6:	e001      	b.n	3bcc <__l_vfprintf+0xa0>
    3bc8:	f04b 0b01 	orr.w	fp, fp, #1
    3bcc:	9b03      	ldr	r3, [sp, #12]
    3bce:	f813 6b01 	ldrb.w	r6, [r3], #1
    3bd2:	9303      	str	r3, [sp, #12]
    3bd4:	2e00      	cmp	r6, #0
    3bd6:	d1cf      	bne.n	3b78 <__l_vfprintf+0x4c>
    3bd8:	e030      	b.n	3c3c <__l_vfprintf+0x110>
    3bda:	f04b 0b02 	orr.w	fp, fp, #2
    3bde:	f04b 0b04 	orr.w	fp, fp, #4
    3be2:	e7f3      	b.n	3bcc <__l_vfprintf+0xa0>
    3be4:	f04b 0b08 	orr.w	fp, fp, #8
    3be8:	e7f0      	b.n	3bcc <__l_vfprintf+0xa0>
    3bea:	f04b 0b10 	orr.w	fp, fp, #16
    3bee:	e7ed      	b.n	3bcc <__l_vfprintf+0xa0>
    3bf0:	f1bb 0f7f 	cmp.w	fp, #127	; 0x7f
    3bf4:	d819      	bhi.n	3c2a <__l_vfprintf+0xfe>
    3bf6:	f1a6 0330 	sub.w	r3, r6, #48	; 0x30
    3bfa:	2b09      	cmp	r3, #9
    3bfc:	d8d2      	bhi.n	3ba4 <__l_vfprintf+0x78>
    3bfe:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3c02:	d003      	beq.n	3c0c <__l_vfprintf+0xe0>
    3c04:	210a      	movs	r1, #10
    3c06:	fb01 3707 	mla	r7, r1, r7, r3
    3c0a:	e7df      	b.n	3bcc <__l_vfprintf+0xa0>
    3c0c:	210a      	movs	r1, #10
    3c0e:	f04b 0b20 	orr.w	fp, fp, #32
    3c12:	fb01 3909 	mla	r9, r1, r9, r3
    3c16:	e7d9      	b.n	3bcc <__l_vfprintf+0xa0>
    3c18:	2e2e      	cmp	r6, #46	; 0x2e
    3c1a:	d106      	bne.n	3c2a <__l_vfprintf+0xfe>
    3c1c:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3c20:	f040 809e 	bne.w	3d60 <__l_vfprintf+0x234>
    3c24:	f04b 0b40 	orr.w	fp, fp, #64	; 0x40
    3c28:	e7d0      	b.n	3bcc <__l_vfprintf+0xa0>
    3c2a:	2e6c      	cmp	r6, #108	; 0x6c
    3c2c:	d031      	beq.n	3c92 <__l_vfprintf+0x166>
    3c2e:	d82b      	bhi.n	3c88 <__l_vfprintf+0x15c>
    3c30:	2e68      	cmp	r6, #104	; 0x68
    3c32:	d036      	beq.n	3ca2 <__l_vfprintf+0x176>
    3c34:	2e6a      	cmp	r6, #106	; 0x6a
    3c36:	d03c      	beq.n	3cb2 <__l_vfprintf+0x186>
    3c38:	2e4c      	cmp	r6, #76	; 0x4c
    3c3a:	d03a      	beq.n	3cb2 <__l_vfprintf+0x186>
    3c3c:	2f00      	cmp	r7, #0
    3c3e:	f046 0320 	orr.w	r3, r6, #32
    3c42:	bfb8      	it	lt
    3c44:	f02b 0240 	biclt.w	r2, fp, #64	; 0x40
    3c48:	f1a3 0165 	sub.w	r1, r3, #101	; 0x65
    3c4c:	bfbc      	itt	lt
    3c4e:	2700      	movlt	r7, #0
    3c50:	fa1f fb82 	uxthlt.w	fp, r2
    3c54:	2902      	cmp	r1, #2
    3c56:	d901      	bls.n	3c5c <__l_vfprintf+0x130>
    3c58:	2b61      	cmp	r3, #97	; 0x61
    3c5a:	d12f      	bne.n	3cbc <__l_vfprintf+0x190>
    3c5c:	3507      	adds	r5, #7
    3c5e:	2707      	movs	r7, #7
    3c60:	f8df a2ac 	ldr.w	sl, [pc, #684]	; 3f10 <__l_vfprintf+0x3e4>
    3c64:	f025 0507 	bic.w	r5, r5, #7
    3c68:	3508      	adds	r5, #8
    3c6a:	f01b 0f08 	tst.w	fp, #8
    3c6e:	d066      	beq.n	3d3e <__l_vfprintf+0x212>
    3c70:	eb0a 0b07 	add.w	fp, sl, r7
    3c74:	4656      	mov	r6, sl
    3c76:	455e      	cmp	r6, fp
    3c78:	d163      	bne.n	3d42 <__l_vfprintf+0x216>
    3c7a:	eba4 0a0a 	sub.w	sl, r4, sl
    3c7e:	eba9 0907 	sub.w	r9, r9, r7
    3c82:	eb06 020a 	add.w	r2, r6, sl
    3c86:	e16f      	b.n	3f68 <__l_vfprintf+0x43c>
    3c88:	2e74      	cmp	r6, #116	; 0x74
    3c8a:	d09f      	beq.n	3bcc <__l_vfprintf+0xa0>
    3c8c:	2e7a      	cmp	r6, #122	; 0x7a
    3c8e:	d09d      	beq.n	3bcc <__l_vfprintf+0xa0>
    3c90:	e7d4      	b.n	3c3c <__l_vfprintf+0x110>
    3c92:	f01b 0f80 	tst.w	fp, #128	; 0x80
    3c96:	bf18      	it	ne
    3c98:	f44b 7b00 	orrne.w	fp, fp, #512	; 0x200
    3c9c:	f04b 0b80 	orr.w	fp, fp, #128	; 0x80
    3ca0:	e794      	b.n	3bcc <__l_vfprintf+0xa0>
    3ca2:	f41b 7f80 	tst.w	fp, #256	; 0x100
    3ca6:	bf18      	it	ne
    3ca8:	f44b 7b00 	orrne.w	fp, fp, #512	; 0x200
    3cac:	f44b 7b80 	orr.w	fp, fp, #256	; 0x100
    3cb0:	e78c      	b.n	3bcc <__l_vfprintf+0xa0>
    3cb2:	f44b 7b20 	orr.w	fp, fp, #640	; 0x280
    3cb6:	e789      	b.n	3bcc <__l_vfprintf+0xa0>
    3cb8:	461f      	mov	r7, r3
    3cba:	e787      	b.n	3bcc <__l_vfprintf+0xa0>
    3cbc:	f1a6 0163 	sub.w	r1, r6, #99	; 0x63
    3cc0:	2912      	cmp	r1, #18
    3cc2:	f200 80f0 	bhi.w	3ea6 <__l_vfprintf+0x37a>
    3cc6:	e8df f011 	tbh	[pc, r1, lsl #1]
    3cca:	0013      	.short	0x0013
    3ccc:	00ee004f 	.word	0x00ee004f
    3cd0:	00ee00ee 	.word	0x00ee00ee
    3cd4:	004f00ee 	.word	0x004f00ee
    3cd8:	00ee00ee 	.word	0x00ee00ee
    3cdc:	00ee00ee 	.word	0x00ee00ee
    3ce0:	00fe00ee 	.word	0x00fe00ee
    3ce4:	00ee00e9 	.word	0x00ee00e9
    3ce8:	001b00ee 	.word	0x001b00ee
    3cec:	00af00ee 	.word	0x00af00ee
    3cf0:	f855 3b04 	ldr.w	r3, [r5], #4
    3cf4:	2701      	movs	r7, #1
    3cf6:	f10d 0a18 	add.w	sl, sp, #24
    3cfa:	f88d 3018 	strb.w	r3, [sp, #24]
    3cfe:	e7b4      	b.n	3c6a <__l_vfprintf+0x13e>
    3d00:	f855 ab04 	ldr.w	sl, [r5], #4
    3d04:	4b83      	ldr	r3, [pc, #524]	; (3f14 <__l_vfprintf+0x3e8>)
    3d06:	f1ba 0f00 	cmp.w	sl, #0
    3d0a:	bf08      	it	eq
    3d0c:	469a      	moveq	sl, r3
    3d0e:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3d12:	4650      	mov	r0, sl
    3d14:	bf14      	ite	ne
    3d16:	4639      	movne	r1, r7
    3d18:	f04f 31ff 	moveq.w	r1, #4294967295	; 0xffffffff
    3d1c:	f000 ff70 	bl	4c00 <strnlen>
    3d20:	4607      	mov	r7, r0
    3d22:	e7a2      	b.n	3c6a <__l_vfprintf+0x13e>
    3d24:	4641      	mov	r1, r8
    3d26:	2020      	movs	r0, #32
    3d28:	9b02      	ldr	r3, [sp, #8]
    3d2a:	4798      	blx	r3
    3d2c:	2800      	cmp	r0, #0
    3d2e:	db0f      	blt.n	3d50 <__l_vfprintf+0x224>
    3d30:	3e01      	subs	r6, #1
    3d32:	42b7      	cmp	r7, r6
    3d34:	d3f6      	bcc.n	3d24 <__l_vfprintf+0x1f8>
    3d36:	444c      	add	r4, r9
    3d38:	46b1      	mov	r9, r6
    3d3a:	1ba4      	subs	r4, r4, r6
    3d3c:	e798      	b.n	3c70 <__l_vfprintf+0x144>
    3d3e:	464e      	mov	r6, r9
    3d40:	e7f7      	b.n	3d32 <__l_vfprintf+0x206>
    3d42:	4641      	mov	r1, r8
    3d44:	f816 0b01 	ldrb.w	r0, [r6], #1
    3d48:	9b02      	ldr	r3, [sp, #8]
    3d4a:	4798      	blx	r3
    3d4c:	2800      	cmp	r0, #0
    3d4e:	da92      	bge.n	3c76 <__l_vfprintf+0x14a>
    3d50:	f898 3002 	ldrb.w	r3, [r8, #2]
    3d54:	f043 0304 	orr.w	r3, r3, #4
    3d58:	f888 3002 	strb.w	r3, [r8, #2]
    3d5c:	f04f 34ff 	mov.w	r4, #4294967295	; 0xffffffff
    3d60:	4620      	mov	r0, r4
    3d62:	b00d      	add	sp, #52	; 0x34
    3d64:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    3d68:	f01b 0f80 	tst.w	fp, #128	; 0x80
    3d6c:	d034      	beq.n	3dd8 <__l_vfprintf+0x2ac>
    3d6e:	f41b 7f00 	tst.w	fp, #512	; 0x200
    3d72:	d02c      	beq.n	3dce <__l_vfprintf+0x2a2>
    3d74:	3507      	adds	r5, #7
    3d76:	f025 0507 	bic.w	r5, r5, #7
    3d7a:	46aa      	mov	sl, r5
    3d7c:	6869      	ldr	r1, [r5, #4]
    3d7e:	f85a 0b08 	ldr.w	r0, [sl], #8
    3d82:	f02b 0510 	bic.w	r5, fp, #16
    3d86:	2900      	cmp	r1, #0
    3d88:	b2ad      	uxth	r5, r5
    3d8a:	da37      	bge.n	3dfc <__l_vfprintf+0x2d0>
    3d8c:	4240      	negs	r0, r0
    3d8e:	f445 6580 	orr.w	r5, r5, #1024	; 0x400
    3d92:	eb61 0141 	sbc.w	r1, r1, r1, lsl #1
    3d96:	f10d 0b18 	add.w	fp, sp, #24
    3d9a:	230a      	movs	r3, #10
    3d9c:	465a      	mov	r2, fp
    3d9e:	f000 ff3b 	bl	4c18 <__ultoa_invert>
    3da2:	eba0 030b 	sub.w	r3, r0, fp
    3da6:	9301      	str	r3, [sp, #4]
    3da8:	066b      	lsls	r3, r5, #25
    3daa:	d562      	bpl.n	3e72 <__l_vfprintf+0x346>
    3dac:	9b01      	ldr	r3, [sp, #4]
    3dae:	f025 0101 	bic.w	r1, r5, #1
    3db2:	429f      	cmp	r7, r3
    3db4:	b289      	uxth	r1, r1
    3db6:	f340 80a1 	ble.w	3efc <__l_vfprintf+0x3d0>
    3dba:	2e00      	cmp	r6, #0
    3dbc:	f000 8099 	beq.w	3ef2 <__l_vfprintf+0x3c6>
    3dc0:	f015 0210 	ands.w	r2, r5, #16
    3dc4:	f040 809c 	bne.w	3f00 <__l_vfprintf+0x3d4>
    3dc8:	46bb      	mov	fp, r7
    3dca:	460d      	mov	r5, r1
    3dcc:	e023      	b.n	3e16 <__l_vfprintf+0x2ea>
    3dce:	46aa      	mov	sl, r5
    3dd0:	f85a 0b04 	ldr.w	r0, [sl], #4
    3dd4:	17c1      	asrs	r1, r0, #31
    3dd6:	e7d4      	b.n	3d82 <__l_vfprintf+0x256>
    3dd8:	46aa      	mov	sl, r5
    3dda:	f41b 7f80 	tst.w	fp, #256	; 0x100
    3dde:	f85a 1b04 	ldr.w	r1, [sl], #4
    3de2:	d101      	bne.n	3de8 <__l_vfprintf+0x2bc>
    3de4:	4608      	mov	r0, r1
    3de6:	e7f5      	b.n	3dd4 <__l_vfprintf+0x2a8>
    3de8:	f41b 7f00 	tst.w	fp, #512	; 0x200
    3dec:	bf19      	ittee	ne
    3dee:	b248      	sxtbne	r0, r1
    3df0:	f341 11c0 	sbfxne	r1, r1, #7, #1
    3df4:	b208      	sxtheq	r0, r1
    3df6:	f341 31c0 	sbfxeq	r1, r1, #15, #1
    3dfa:	e7c2      	b.n	3d82 <__l_vfprintf+0x256>
    3dfc:	ea50 0301 	orrs.w	r3, r0, r1
    3e00:	d1c9      	bne.n	3d96 <__l_vfprintf+0x26a>
    3e02:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3e06:	d0c6      	beq.n	3d96 <__l_vfprintf+0x26a>
    3e08:	2f00      	cmp	r7, #0
    3e0a:	d1c4      	bne.n	3d96 <__l_vfprintf+0x26a>
    3e0c:	f02b 0211 	bic.w	r2, fp, #17
    3e10:	46bb      	mov	fp, r7
    3e12:	9701      	str	r7, [sp, #4]
    3e14:	b295      	uxth	r5, r2
    3e16:	f240 4106 	movw	r1, #1030	; 0x406
    3e1a:	ea15 0201 	ands.w	r2, r5, r1
    3e1e:	bf1c      	itt	ne
    3e20:	f10b 0b01 	addne.w	fp, fp, #1
    3e24:	2200      	movne	r2, #0
    3e26:	e02c      	b.n	3e82 <__l_vfprintf+0x356>
    3e28:	f02b 0210 	bic.w	r2, fp, #16
    3e2c:	230a      	movs	r3, #10
    3e2e:	fa1f fb82 	uxth.w	fp, r2
    3e32:	f01b 0c80 	ands.w	ip, fp, #128	; 0x80
    3e36:	d049      	beq.n	3ecc <__l_vfprintf+0x3a0>
    3e38:	f41b 7100 	ands.w	r1, fp, #512	; 0x200
    3e3c:	bf15      	itete	ne
    3e3e:	3507      	addne	r5, #7
    3e40:	46aa      	moveq	sl, r5
    3e42:	f025 0507 	bicne.w	r5, r5, #7
    3e46:	f85a 0b04 	ldreq.w	r0, [sl], #4
    3e4a:	bf1e      	ittt	ne
    3e4c:	46aa      	movne	sl, r5
    3e4e:	6869      	ldrne	r1, [r5, #4]
    3e50:	f85a 0b08 	ldrne.w	r0, [sl], #8
    3e54:	ea50 0501 	orrs.w	r5, r0, r1
    3e58:	d145      	bne.n	3ee6 <__l_vfprintf+0x3ba>
    3e5a:	f02b 0516 	bic.w	r5, fp, #22
    3e5e:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3e62:	b2ad      	uxth	r5, r5
    3e64:	d042      	beq.n	3eec <__l_vfprintf+0x3c0>
    3e66:	2f00      	cmp	r7, #0
    3e68:	d140      	bne.n	3eec <__l_vfprintf+0x3c0>
    3e6a:	f02b 0217 	bic.w	r2, fp, #23
    3e6e:	9701      	str	r7, [sp, #4]
    3e70:	b295      	uxth	r5, r2
    3e72:	f015 0210 	ands.w	r2, r5, #16
    3e76:	d048      	beq.n	3f0a <__l_vfprintf+0x3de>
    3e78:	9b01      	ldr	r3, [sp, #4]
    3e7a:	2e00      	cmp	r6, #0
    3e7c:	d142      	bne.n	3f04 <__l_vfprintf+0x3d8>
    3e7e:	f103 0b01 	add.w	fp, r3, #1
    3e82:	0729      	lsls	r1, r5, #28
    3e84:	d45a      	bmi.n	3f3c <__l_vfprintf+0x410>
    3e86:	07eb      	lsls	r3, r5, #31
    3e88:	d506      	bpl.n	3e98 <__l_vfprintf+0x36c>
    3e8a:	45d9      	cmp	r9, fp
    3e8c:	dd6f      	ble.n	3f6e <__l_vfprintf+0x442>
    3e8e:	eba9 030b 	sub.w	r3, r9, fp
    3e92:	9901      	ldr	r1, [sp, #4]
    3e94:	46cb      	mov	fp, r9
    3e96:	185f      	adds	r7, r3, r1
    3e98:	465b      	mov	r3, fp
    3e9a:	e049      	b.n	3f30 <__l_vfprintf+0x404>
    3e9c:	f04b 0b10 	orr.w	fp, fp, #16
    3ea0:	2310      	movs	r3, #16
    3ea2:	2678      	movs	r6, #120	; 0x78
    3ea4:	e7c5      	b.n	3e32 <__l_vfprintf+0x306>
    3ea6:	2b78      	cmp	r3, #120	; 0x78
    3ea8:	d104      	bne.n	3eb4 <__l_vfprintf+0x388>
    3eaa:	f1c6 0378 	rsb	r3, r6, #120	; 0x78
    3eae:	f043 0310 	orr.w	r3, r3, #16
    3eb2:	e7be      	b.n	3e32 <__l_vfprintf+0x306>
    3eb4:	4641      	mov	r1, r8
    3eb6:	2025      	movs	r0, #37	; 0x25
    3eb8:	9b02      	ldr	r3, [sp, #8]
    3eba:	4798      	blx	r3
    3ebc:	2800      	cmp	r0, #0
    3ebe:	f6ff af47 	blt.w	3d50 <__l_vfprintf+0x224>
    3ec2:	3402      	adds	r4, #2
    3ec4:	e647      	b.n	3b56 <__l_vfprintf+0x2a>
    3ec6:	2308      	movs	r3, #8
    3ec8:	2600      	movs	r6, #0
    3eca:	e7b2      	b.n	3e32 <__l_vfprintf+0x306>
    3ecc:	46aa      	mov	sl, r5
    3ece:	f41b 7180 	ands.w	r1, fp, #256	; 0x100
    3ed2:	f85a 0b04 	ldr.w	r0, [sl], #4
    3ed6:	d0bd      	beq.n	3e54 <__l_vfprintf+0x328>
    3ed8:	f41b 7100 	ands.w	r1, fp, #512	; 0x200
    3edc:	bf1a      	itte	ne
    3ede:	b2c0      	uxtbne	r0, r0
    3ee0:	4661      	movne	r1, ip
    3ee2:	b280      	uxtheq	r0, r0
    3ee4:	e7b6      	b.n	3e54 <__l_vfprintf+0x328>
    3ee6:	f02b 0206 	bic.w	r2, fp, #6
    3eea:	b295      	uxth	r5, r2
    3eec:	f10d 0b18 	add.w	fp, sp, #24
    3ef0:	e754      	b.n	3d9c <__l_vfprintf+0x270>
    3ef2:	f025 0511 	bic.w	r5, r5, #17
    3ef6:	46bb      	mov	fp, r7
    3ef8:	b2ad      	uxth	r5, r5
    3efa:	e78c      	b.n	3e16 <__l_vfprintf+0x2ea>
    3efc:	460d      	mov	r5, r1
    3efe:	e7b8      	b.n	3e72 <__l_vfprintf+0x346>
    3f00:	463b      	mov	r3, r7
    3f02:	460d      	mov	r5, r1
    3f04:	f103 0b02 	add.w	fp, r3, #2
    3f08:	e7bb      	b.n	3e82 <__l_vfprintf+0x356>
    3f0a:	f8dd b004 	ldr.w	fp, [sp, #4]
    3f0e:	e782      	b.n	3e16 <__l_vfprintf+0x2ea>
    3f10:	0000549a 	.word	0x0000549a
    3f14:	00005493 	.word	0x00005493
    3f18:	e9cd 3204 	strd	r3, r2, [sp, #16]
    3f1c:	4641      	mov	r1, r8
    3f1e:	2020      	movs	r0, #32
    3f20:	9b02      	ldr	r3, [sp, #8]
    3f22:	4798      	blx	r3
    3f24:	2800      	cmp	r0, #0
    3f26:	f6ff af13 	blt.w	3d50 <__l_vfprintf+0x224>
    3f2a:	9b04      	ldr	r3, [sp, #16]
    3f2c:	9a05      	ldr	r2, [sp, #20]
    3f2e:	3301      	adds	r3, #1
    3f30:	4599      	cmp	r9, r3
    3f32:	dcf1      	bgt.n	3f18 <__l_vfprintf+0x3ec>
    3f34:	eba4 010b 	sub.w	r1, r4, fp
    3f38:	469b      	mov	fp, r3
    3f3a:	18cc      	adds	r4, r1, r3
    3f3c:	b30a      	cbz	r2, 3f82 <__l_vfprintf+0x456>
    3f3e:	4641      	mov	r1, r8
    3f40:	2030      	movs	r0, #48	; 0x30
    3f42:	9b02      	ldr	r3, [sp, #8]
    3f44:	4798      	blx	r3
    3f46:	2800      	cmp	r0, #0
    3f48:	f6ff af02 	blt.w	3d50 <__l_vfprintf+0x224>
    3f4c:	b98e      	cbnz	r6, 3f72 <__l_vfprintf+0x446>
    3f4e:	3401      	adds	r4, #1
    3f50:	4427      	add	r7, r4
    3f52:	1b39      	subs	r1, r7, r4
    3f54:	9b01      	ldr	r3, [sp, #4]
    3f56:	4299      	cmp	r1, r3
    3f58:	dc24      	bgt.n	3fa4 <__l_vfprintf+0x478>
    3f5a:	461d      	mov	r5, r3
    3f5c:	bb55      	cbnz	r5, 3fb4 <__l_vfprintf+0x488>
    3f5e:	9a01      	ldr	r2, [sp, #4]
    3f60:	eba9 090b 	sub.w	r9, r9, fp
    3f64:	4655      	mov	r5, sl
    3f66:	4422      	add	r2, r4
    3f68:	4614      	mov	r4, r2
    3f6a:	4491      	add	r9, r2
    3f6c:	e033      	b.n	3fd6 <__l_vfprintf+0x4aa>
    3f6e:	9f01      	ldr	r7, [sp, #4]
    3f70:	e792      	b.n	3e98 <__l_vfprintf+0x36c>
    3f72:	3402      	adds	r4, #2
    3f74:	4641      	mov	r1, r8
    3f76:	4630      	mov	r0, r6
    3f78:	9b02      	ldr	r3, [sp, #8]
    3f7a:	4798      	blx	r3
    3f7c:	2800      	cmp	r0, #0
    3f7e:	dae7      	bge.n	3f50 <__l_vfprintf+0x424>
    3f80:	e6e6      	b.n	3d50 <__l_vfprintf+0x224>
    3f82:	f240 4106 	movw	r1, #1030	; 0x406
    3f86:	420d      	tst	r5, r1
    3f88:	d0e2      	beq.n	3f50 <__l_vfprintf+0x424>
    3f8a:	f015 0f02 	tst.w	r5, #2
    3f8e:	f104 0401 	add.w	r4, r4, #1
    3f92:	4641      	mov	r1, r8
    3f94:	bf14      	ite	ne
    3f96:	202b      	movne	r0, #43	; 0x2b
    3f98:	2020      	moveq	r0, #32
    3f9a:	f415 6f80 	tst.w	r5, #1024	; 0x400
    3f9e:	bf18      	it	ne
    3fa0:	202d      	movne	r0, #45	; 0x2d
    3fa2:	e7e9      	b.n	3f78 <__l_vfprintf+0x44c>
    3fa4:	4641      	mov	r1, r8
    3fa6:	2030      	movs	r0, #48	; 0x30
    3fa8:	9b02      	ldr	r3, [sp, #8]
    3faa:	3401      	adds	r4, #1
    3fac:	4798      	blx	r3
    3fae:	2800      	cmp	r0, #0
    3fb0:	dacf      	bge.n	3f52 <__l_vfprintf+0x426>
    3fb2:	e6cd      	b.n	3d50 <__l_vfprintf+0x224>
    3fb4:	ab06      	add	r3, sp, #24
    3fb6:	3d01      	subs	r5, #1
    3fb8:	4641      	mov	r1, r8
    3fba:	5d58      	ldrb	r0, [r3, r5]
    3fbc:	9b02      	ldr	r3, [sp, #8]
    3fbe:	4798      	blx	r3
    3fc0:	2800      	cmp	r0, #0
    3fc2:	dacb      	bge.n	3f5c <__l_vfprintf+0x430>
    3fc4:	e6c4      	b.n	3d50 <__l_vfprintf+0x224>
    3fc6:	4641      	mov	r1, r8
    3fc8:	2020      	movs	r0, #32
    3fca:	9b02      	ldr	r3, [sp, #8]
    3fcc:	3401      	adds	r4, #1
    3fce:	4798      	blx	r3
    3fd0:	2800      	cmp	r0, #0
    3fd2:	f6ff aebd 	blt.w	3d50 <__l_vfprintf+0x224>
    3fd6:	eba9 0304 	sub.w	r3, r9, r4
    3fda:	2b00      	cmp	r3, #0
    3fdc:	dcf3      	bgt.n	3fc6 <__l_vfprintf+0x49a>
    3fde:	e5c1      	b.n	3b64 <__l_vfprintf+0x38>

00003fe0 <_OffsetAbsSyms>:
    3fe0:	4770      	bx	lr

00003fe2 <gpio_pin_configure_dt>:
    3fe2:	4603      	mov	r3, r0
    3fe4:	b470      	push	{r4, r5, r6}
    3fe6:	460c      	mov	r4, r1
    3fe8:	88da      	ldrh	r2, [r3, #6]
    3fea:	6800      	ldr	r0, [r0, #0]
    3fec:	7919      	ldrb	r1, [r3, #4]
    3fee:	4322      	orrs	r2, r4
    3ff0:	2401      	movs	r4, #1
    3ff2:	6905      	ldr	r5, [r0, #16]
    3ff4:	408c      	lsls	r4, r1
    3ff6:	682b      	ldr	r3, [r5, #0]
    3ff8:	f012 0f01 	tst.w	r2, #1
    3ffc:	6886      	ldr	r6, [r0, #8]
    3ffe:	bf14      	ite	ne
    4000:	4323      	orrne	r3, r4
    4002:	43a3      	biceq	r3, r4
    4004:	602b      	str	r3, [r5, #0]
    4006:	6833      	ldr	r3, [r6, #0]
    4008:	bc70      	pop	{r4, r5, r6}
    400a:	4718      	bx	r3

0000400c <chunk_field>:
    400c:	6883      	ldr	r3, [r0, #8]
    400e:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    4012:	f5b3 4f00 	cmp.w	r3, #32768	; 0x8000
    4016:	bf2c      	ite	cs
    4018:	f851 0022 	ldrcs.w	r0, [r1, r2, lsl #2]
    401c:	f831 0012 	ldrhcc.w	r0, [r1, r2, lsl #1]
    4020:	4770      	bx	lr

00004022 <chunk_set>:
    4022:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    4026:	6880      	ldr	r0, [r0, #8]
    4028:	f5b0 4f00 	cmp.w	r0, #32768	; 0x8000
    402c:	bf2c      	ite	cs
    402e:	f841 3022 	strcs.w	r3, [r1, r2, lsl #2]
    4032:	f821 3012 	strhcc.w	r3, [r1, r2, lsl #1]
    4036:	4770      	bx	lr

00004038 <chunk_size>:
    4038:	2201      	movs	r2, #1
    403a:	b508      	push	{r3, lr}
    403c:	f7ff ffe6 	bl	400c <chunk_field>
    4040:	40d0      	lsrs	r0, r2
    4042:	bd08      	pop	{r3, pc}

00004044 <set_chunk_used>:
    4044:	6883      	ldr	r3, [r0, #8]
    4046:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    404a:	f5b3 4f00 	cmp.w	r3, #32768	; 0x8000
    404e:	d308      	bcc.n	4062 <set_chunk_used+0x1e>
    4050:	684b      	ldr	r3, [r1, #4]
    4052:	b11a      	cbz	r2, 405c <set_chunk_used+0x18>
    4054:	f043 0301 	orr.w	r3, r3, #1
    4058:	604b      	str	r3, [r1, #4]
    405a:	4770      	bx	lr
    405c:	f023 0301 	bic.w	r3, r3, #1
    4060:	e7fa      	b.n	4058 <set_chunk_used+0x14>
    4062:	884b      	ldrh	r3, [r1, #2]
    4064:	b11a      	cbz	r2, 406e <set_chunk_used+0x2a>
    4066:	f043 0301 	orr.w	r3, r3, #1
    406a:	804b      	strh	r3, [r1, #2]
    406c:	4770      	bx	lr
    406e:	f023 0301 	bic.w	r3, r3, #1
    4072:	e7fa      	b.n	406a <set_chunk_used+0x26>

00004074 <set_chunk_size>:
    4074:	0053      	lsls	r3, r2, #1
    4076:	2201      	movs	r2, #1
    4078:	f7ff bfd3 	b.w	4022 <chunk_set>

0000407c <bucket_idx.isra.0>:
    407c:	f5b0 4f00 	cmp.w	r0, #32768	; 0x8000
    4080:	bf34      	ite	cc
    4082:	2304      	movcc	r3, #4
    4084:	2308      	movcs	r3, #8
    4086:	1c48      	adds	r0, r1, #1
    4088:	3308      	adds	r3, #8
    408a:	eba0 00d3 	sub.w	r0, r0, r3, lsr #3
    408e:	fab0 f080 	clz	r0, r0
    4092:	f1c0 001f 	rsb	r0, r0, #31
    4096:	4770      	bx	lr

00004098 <free_list_add>:
    4098:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    409c:	460d      	mov	r5, r1
    409e:	6886      	ldr	r6, [r0, #8]
    40a0:	4604      	mov	r4, r0
    40a2:	f7ff ffc9 	bl	4038 <chunk_size>
    40a6:	f5b6 4f00 	cmp.w	r6, #32768	; 0x8000
    40aa:	4601      	mov	r1, r0
    40ac:	d301      	bcc.n	40b2 <free_list_add+0x1a>
    40ae:	2801      	cmp	r0, #1
    40b0:	d032      	beq.n	4118 <free_list_add+0x80>
    40b2:	4630      	mov	r0, r6
    40b4:	f7ff ffe2 	bl	407c <bucket_idx.isra.0>
    40b8:	eb04 0180 	add.w	r1, r4, r0, lsl #2
    40bc:	690e      	ldr	r6, [r1, #16]
    40be:	b996      	cbnz	r6, 40e6 <free_list_add+0x4e>
    40c0:	2201      	movs	r2, #1
    40c2:	68e3      	ldr	r3, [r4, #12]
    40c4:	4082      	lsls	r2, r0
    40c6:	4313      	orrs	r3, r2
    40c8:	60e3      	str	r3, [r4, #12]
    40ca:	2202      	movs	r2, #2
    40cc:	610d      	str	r5, [r1, #16]
    40ce:	462b      	mov	r3, r5
    40d0:	4629      	mov	r1, r5
    40d2:	4620      	mov	r0, r4
    40d4:	f7ff ffa5 	bl	4022 <chunk_set>
    40d8:	2203      	movs	r2, #3
    40da:	4629      	mov	r1, r5
    40dc:	4620      	mov	r0, r4
    40de:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    40e2:	f7ff bf9e 	b.w	4022 <chunk_set>
    40e6:	2202      	movs	r2, #2
    40e8:	4631      	mov	r1, r6
    40ea:	4620      	mov	r0, r4
    40ec:	f7ff ff8e 	bl	400c <chunk_field>
    40f0:	4607      	mov	r7, r0
    40f2:	4603      	mov	r3, r0
    40f4:	4629      	mov	r1, r5
    40f6:	4620      	mov	r0, r4
    40f8:	f7ff ff93 	bl	4022 <chunk_set>
    40fc:	2203      	movs	r2, #3
    40fe:	4633      	mov	r3, r6
    4100:	4629      	mov	r1, r5
    4102:	4620      	mov	r0, r4
    4104:	f7ff ff8d 	bl	4022 <chunk_set>
    4108:	4639      	mov	r1, r7
    410a:	462b      	mov	r3, r5
    410c:	4620      	mov	r0, r4
    410e:	f7ff ff88 	bl	4022 <chunk_set>
    4112:	2202      	movs	r2, #2
    4114:	4631      	mov	r1, r6
    4116:	e7e1      	b.n	40dc <free_list_add+0x44>
    4118:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

0000411c <sys_heap_init>:
    411c:	f5b2 2f80 	cmp.w	r2, #262144	; 0x40000
    4120:	bf2c      	ite	cs
    4122:	2308      	movcs	r3, #8
    4124:	2304      	movcc	r3, #4
    4126:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    412a:	2600      	movs	r6, #0
    412c:	1ad2      	subs	r2, r2, r3
    412e:	188c      	adds	r4, r1, r2
    4130:	1dcd      	adds	r5, r1, #7
    4132:	f025 0507 	bic.w	r5, r5, #7
    4136:	f024 0407 	bic.w	r4, r4, #7
    413a:	1b64      	subs	r4, r4, r5
    413c:	08e4      	lsrs	r4, r4, #3
    413e:	6005      	str	r5, [r0, #0]
    4140:	4621      	mov	r1, r4
    4142:	4620      	mov	r0, r4
    4144:	60ac      	str	r4, [r5, #8]
    4146:	60ee      	str	r6, [r5, #12]
    4148:	f7ff ff98 	bl	407c <bucket_idx.isra.0>
    414c:	1d42      	adds	r2, r0, #5
    414e:	0092      	lsls	r2, r2, #2
    4150:	3001      	adds	r0, #1
    4152:	f102 0707 	add.w	r7, r2, #7
    4156:	ea4f 07d7 	mov.w	r7, r7, lsr #3
    415a:	4631      	mov	r1, r6
    415c:	f1a2 0210 	sub.w	r2, r2, #16
    4160:	f105 0010 	add.w	r0, r5, #16
    4164:	bfb8      	it	lt
    4166:	4632      	movlt	r2, r6
    4168:	f000 fd42 	bl	4bf0 <memset>
    416c:	463a      	mov	r2, r7
    416e:	4631      	mov	r1, r6
    4170:	4628      	mov	r0, r5
    4172:	f7ff ff7f 	bl	4074 <set_chunk_size>
    4176:	4633      	mov	r3, r6
    4178:	4632      	mov	r2, r6
    417a:	4631      	mov	r1, r6
    417c:	4628      	mov	r0, r5
    417e:	f7ff ff50 	bl	4022 <chunk_set>
    4182:	eba4 0807 	sub.w	r8, r4, r7
    4186:	4628      	mov	r0, r5
    4188:	4631      	mov	r1, r6
    418a:	2201      	movs	r2, #1
    418c:	f7ff ff5a 	bl	4044 <set_chunk_used>
    4190:	4642      	mov	r2, r8
    4192:	4639      	mov	r1, r7
    4194:	f7ff ff6e 	bl	4074 <set_chunk_size>
    4198:	463b      	mov	r3, r7
    419a:	4632      	mov	r2, r6
    419c:	4639      	mov	r1, r7
    419e:	4628      	mov	r0, r5
    41a0:	f7ff ff3f 	bl	4022 <chunk_set>
    41a4:	4621      	mov	r1, r4
    41a6:	4628      	mov	r0, r5
    41a8:	f7ff ff64 	bl	4074 <set_chunk_size>
    41ac:	4643      	mov	r3, r8
    41ae:	4632      	mov	r2, r6
    41b0:	4621      	mov	r1, r4
    41b2:	4628      	mov	r0, r5
    41b4:	f7ff ff35 	bl	4022 <chunk_set>
    41b8:	4621      	mov	r1, r4
    41ba:	4628      	mov	r0, r5
    41bc:	2201      	movs	r2, #1
    41be:	f7ff ff41 	bl	4044 <set_chunk_used>
    41c2:	4639      	mov	r1, r7
    41c4:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    41c8:	f7ff bf66 	b.w	4098 <free_list_add>

000041cc <arch_printk_char_out>:
    41cc:	2000      	movs	r0, #0
    41ce:	4770      	bx	lr

000041d0 <printk>:
    41d0:	b40f      	push	{r0, r1, r2, r3}
    41d2:	b507      	push	{r0, r1, r2, lr}
    41d4:	a904      	add	r1, sp, #16
    41d6:	f851 0b04 	ldr.w	r0, [r1], #4
    41da:	9101      	str	r1, [sp, #4]
    41dc:	f7fc f9aa 	bl	534 <vprintk>
    41e0:	b003      	add	sp, #12
    41e2:	f85d eb04 	ldr.w	lr, [sp], #4
    41e6:	b004      	add	sp, #16
    41e8:	4770      	bx	lr

000041ea <process_recheck>:
    41ea:	8b03      	ldrh	r3, [r0, #24]
    41ec:	f013 0307 	ands.w	r3, r3, #7
    41f0:	d105      	bne.n	41fe <process_recheck+0x14>
    41f2:	6803      	ldr	r3, [r0, #0]
    41f4:	2b00      	cmp	r3, #0
    41f6:	bf0c      	ite	eq
    41f8:	2000      	moveq	r0, #0
    41fa:	2003      	movne	r0, #3
    41fc:	4770      	bx	lr
    41fe:	2b02      	cmp	r3, #2
    4200:	d105      	bne.n	420e <process_recheck+0x24>
    4202:	8b40      	ldrh	r0, [r0, #26]
    4204:	fab0 f080 	clz	r0, r0
    4208:	0940      	lsrs	r0, r0, #5
    420a:	0080      	lsls	r0, r0, #2
    420c:	4770      	bx	lr
    420e:	2b01      	cmp	r3, #1
    4210:	d105      	bne.n	421e <process_recheck+0x34>
    4212:	6803      	ldr	r3, [r0, #0]
    4214:	2b00      	cmp	r3, #0
    4216:	bf0c      	ite	eq
    4218:	2000      	moveq	r0, #0
    421a:	2005      	movne	r0, #5
    421c:	4770      	bx	lr
    421e:	2000      	movs	r0, #0
    4220:	4770      	bx	lr

00004222 <validate_args>:
    4222:	b510      	push	{r4, lr}
    4224:	460c      	mov	r4, r1
    4226:	b100      	cbz	r0, 422a <validate_args+0x8>
    4228:	b911      	cbnz	r1, 4230 <validate_args+0xe>
    422a:	f06f 0015 	mvn.w	r0, #21
    422e:	bd10      	pop	{r4, pc}
    4230:	1d08      	adds	r0, r1, #4
    4232:	f000 f893 	bl	435c <sys_notify_validate>
    4236:	2800      	cmp	r0, #0
    4238:	d1f9      	bne.n	422e <validate_args+0xc>
    423a:	68a3      	ldr	r3, [r4, #8]
    423c:	2b03      	cmp	r3, #3
    423e:	d9f6      	bls.n	422e <validate_args+0xc>
    4240:	e7f3      	b.n	422a <validate_args+0x8>

00004242 <notify_one>:
    4242:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    4246:	460d      	mov	r5, r1
    4248:	4607      	mov	r7, r0
    424a:	4619      	mov	r1, r3
    424c:	1d28      	adds	r0, r5, #4
    424e:	4690      	mov	r8, r2
    4250:	461e      	mov	r6, r3
    4252:	f000 f894 	bl	437e <sys_notify_finalize>
    4256:	4604      	mov	r4, r0
    4258:	b138      	cbz	r0, 426a <notify_one+0x28>
    425a:	4633      	mov	r3, r6
    425c:	4642      	mov	r2, r8
    425e:	4629      	mov	r1, r5
    4260:	4638      	mov	r0, r7
    4262:	46a4      	mov	ip, r4
    4264:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    4268:	4760      	bx	ip
    426a:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

0000426e <transition_complete>:
    426e:	b410      	push	{r4}
    4270:	f3ef 8211 	mrs	r2, BASEPRI
    4274:	2420      	movs	r4, #32
    4276:	f384 8812 	msr	BASEPRI_MAX, r4
    427a:	f3bf 8f6f 	isb	sy
    427e:	6141      	str	r1, [r0, #20]
    4280:	bc10      	pop	{r4}
    4282:	2101      	movs	r1, #1
    4284:	f7fc b988 	b.w	598 <process_event>

00004288 <onoff_manager_init>:
    4288:	b538      	push	{r3, r4, r5, lr}
    428a:	460c      	mov	r4, r1
    428c:	4605      	mov	r5, r0
    428e:	b158      	cbz	r0, 42a8 <onoff_manager_init+0x20>
    4290:	b151      	cbz	r1, 42a8 <onoff_manager_init+0x20>
    4292:	680b      	ldr	r3, [r1, #0]
    4294:	b143      	cbz	r3, 42a8 <onoff_manager_init+0x20>
    4296:	684b      	ldr	r3, [r1, #4]
    4298:	b133      	cbz	r3, 42a8 <onoff_manager_init+0x20>
    429a:	221c      	movs	r2, #28
    429c:	2100      	movs	r1, #0
    429e:	f000 fca7 	bl	4bf0 <memset>
    42a2:	2000      	movs	r0, #0
    42a4:	612c      	str	r4, [r5, #16]
    42a6:	bd38      	pop	{r3, r4, r5, pc}
    42a8:	f06f 0015 	mvn.w	r0, #21
    42ac:	e7fb      	b.n	42a6 <onoff_manager_init+0x1e>

000042ae <onoff_request>:
    42ae:	b570      	push	{r4, r5, r6, lr}
    42b0:	4605      	mov	r5, r0
    42b2:	460e      	mov	r6, r1
    42b4:	f7ff ffb5 	bl	4222 <validate_args>
    42b8:	1e04      	subs	r4, r0, #0
    42ba:	db14      	blt.n	42e6 <onoff_request+0x38>
    42bc:	f3ef 8211 	mrs	r2, BASEPRI
    42c0:	2320      	movs	r3, #32
    42c2:	f383 8812 	msr	BASEPRI_MAX, r3
    42c6:	f3bf 8f6f 	isb	sy
    42ca:	f64f 71ff 	movw	r1, #65535	; 0xffff
    42ce:	8b6b      	ldrh	r3, [r5, #26]
    42d0:	8b2c      	ldrh	r4, [r5, #24]
    42d2:	428b      	cmp	r3, r1
    42d4:	f004 0407 	and.w	r4, r4, #7
    42d8:	d107      	bne.n	42ea <onoff_request+0x3c>
    42da:	f382 8811 	msr	BASEPRI, r2
    42de:	f3bf 8f6f 	isb	sy
    42e2:	f06f 040a 	mvn.w	r4, #10
    42e6:	4620      	mov	r0, r4
    42e8:	bd70      	pop	{r4, r5, r6, pc}
    42ea:	2c02      	cmp	r4, #2
    42ec:	d10c      	bne.n	4308 <onoff_request+0x5a>
    42ee:	3301      	adds	r3, #1
    42f0:	836b      	strh	r3, [r5, #26]
    42f2:	f382 8811 	msr	BASEPRI, r2
    42f6:	f3bf 8f6f 	isb	sy
    42fa:	2300      	movs	r3, #0
    42fc:	4622      	mov	r2, r4
    42fe:	4631      	mov	r1, r6
    4300:	4628      	mov	r0, r5
    4302:	f7ff ff9e 	bl	4242 <notify_one>
    4306:	e7ee      	b.n	42e6 <onoff_request+0x38>
    4308:	2c06      	cmp	r4, #6
    430a:	d814      	bhi.n	4336 <onoff_request+0x88>
    430c:	e8df f004 	tbb	[pc, r4]
    4310:	13131304 	.word	0x13131304
    4314:	1a04      	.short	0x1a04
    4316:	04          	.byte	0x04
    4317:	00          	.byte	0x00
    4318:	2300      	movs	r3, #0
    431a:	6033      	str	r3, [r6, #0]
    431c:	686b      	ldr	r3, [r5, #4]
    431e:	b93b      	cbnz	r3, 4330 <onoff_request+0x82>
    4320:	e9c5 6600 	strd	r6, r6, [r5]
    4324:	b9ac      	cbnz	r4, 4352 <onoff_request+0xa4>
    4326:	2102      	movs	r1, #2
    4328:	4628      	mov	r0, r5
    432a:	f7fc f935 	bl	598 <process_event>
    432e:	e7da      	b.n	42e6 <onoff_request+0x38>
    4330:	601e      	str	r6, [r3, #0]
    4332:	606e      	str	r6, [r5, #4]
    4334:	e7f6      	b.n	4324 <onoff_request+0x76>
    4336:	f382 8811 	msr	BASEPRI, r2
    433a:	f3bf 8f6f 	isb	sy
    433e:	f06f 0404 	mvn.w	r4, #4
    4342:	e7d0      	b.n	42e6 <onoff_request+0x38>
    4344:	f382 8811 	msr	BASEPRI, r2
    4348:	f3bf 8f6f 	isb	sy
    434c:	f06f 0485 	mvn.w	r4, #133	; 0x85
    4350:	e7c9      	b.n	42e6 <onoff_request+0x38>
    4352:	f382 8811 	msr	BASEPRI, r2
    4356:	f3bf 8f6f 	isb	sy
    435a:	e7c4      	b.n	42e6 <onoff_request+0x38>

0000435c <sys_notify_validate>:
    435c:	4603      	mov	r3, r0
    435e:	b158      	cbz	r0, 4378 <sys_notify_validate+0x1c>
    4360:	6842      	ldr	r2, [r0, #4]
    4362:	f002 0203 	and.w	r2, r2, #3
    4366:	2a01      	cmp	r2, #1
    4368:	d003      	beq.n	4372 <sys_notify_validate+0x16>
    436a:	2a03      	cmp	r2, #3
    436c:	d104      	bne.n	4378 <sys_notify_validate+0x1c>
    436e:	6802      	ldr	r2, [r0, #0]
    4370:	b112      	cbz	r2, 4378 <sys_notify_validate+0x1c>
    4372:	2000      	movs	r0, #0
    4374:	6098      	str	r0, [r3, #8]
    4376:	4770      	bx	lr
    4378:	f06f 0015 	mvn.w	r0, #21
    437c:	4770      	bx	lr

0000437e <sys_notify_finalize>:
    437e:	6842      	ldr	r2, [r0, #4]
    4380:	4603      	mov	r3, r0
    4382:	f002 0203 	and.w	r2, r2, #3
    4386:	2a03      	cmp	r2, #3
    4388:	f04f 0200 	mov.w	r2, #0
    438c:	6081      	str	r1, [r0, #8]
    438e:	bf14      	ite	ne
    4390:	4610      	movne	r0, r2
    4392:	6800      	ldreq	r0, [r0, #0]
    4394:	605a      	str	r2, [r3, #4]
    4396:	4770      	bx	lr

00004398 <_ConfigAbsSyms>:
    4398:	4770      	bx	lr

0000439a <z_arm_fatal_error>:
    439a:	2801      	cmp	r0, #1
    439c:	d101      	bne.n	43a2 <z_arm_fatal_error+0x8>
    439e:	f3ef 8305 	mrs	r3, IPSR
    43a2:	f7fe bd27 	b.w	2df4 <z_fatal_error>

000043a6 <z_do_kernel_oops>:
    43a6:	4601      	mov	r1, r0
    43a8:	6800      	ldr	r0, [r0, #0]
    43aa:	f7ff bff6 	b.w	439a <z_arm_fatal_error>

000043ae <z_arm_nmi>:
    43ae:	b508      	push	{r3, lr}
    43b0:	f7fc fa06 	bl	7c0 <z_SysNmiOnReset>
    43b4:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
    43b8:	f7fc ba26 	b.w	808 <z_arm_exc_exit>

000043bc <z_irq_spurious>:
    43bc:	2100      	movs	r1, #0
    43be:	2001      	movs	r0, #1
    43c0:	f7ff bfeb 	b.w	439a <z_arm_fatal_error>

000043c4 <configure_builtin_stack_guard>:
    43c4:	6e03      	ldr	r3, [r0, #96]	; 0x60
    43c6:	f383 880b 	msr	PSPLIM, r3
    43ca:	4770      	bx	lr

000043cc <arch_irq_unlock_outlined>:
    43cc:	b661      	cpsie	f
    43ce:	b662      	cpsie	i
    43d0:	f380 8811 	msr	BASEPRI, r0
    43d4:	f3bf 8f6f 	isb	sy
    43d8:	4770      	bx	lr

000043da <arch_cpu_idle>:
    43da:	b508      	push	{r3, lr}
    43dc:	b672      	cpsid	i
    43de:	2300      	movs	r3, #0
    43e0:	f383 8811 	msr	BASEPRI, r3
    43e4:	f3bf 8f6f 	isb	sy
    43e8:	f7fc ff56 	bl	1298 <z_arm_on_enter_cpu_idle>
    43ec:	b150      	cbz	r0, 4404 <arch_cpu_idle+0x2a>
    43ee:	f3bf 8f4f 	dsb	sy
    43f2:	bf30      	wfi
    43f4:	bf00      	nop
    43f6:	bf00      	nop
    43f8:	bf00      	nop
    43fa:	bf00      	nop
    43fc:	bf00      	nop
    43fe:	bf00      	nop
    4400:	bf00      	nop
    4402:	bf00      	nop
    4404:	b662      	cpsie	i
    4406:	f3bf 8f6f 	isb	sy
    440a:	bd08      	pop	{r3, pc}

0000440c <arch_cpu_atomic_idle>:
    440c:	b510      	push	{r4, lr}
    440e:	4604      	mov	r4, r0
    4410:	b672      	cpsid	i
    4412:	2300      	movs	r3, #0
    4414:	f383 8811 	msr	BASEPRI, r3
    4418:	f3bf 8f6f 	isb	sy
    441c:	f7fc ff3c 	bl	1298 <z_arm_on_enter_cpu_idle>
    4420:	b150      	cbz	r0, 4438 <arch_cpu_atomic_idle+0x2c>
    4422:	f3bf 8f4f 	dsb	sy
    4426:	bf20      	wfe
    4428:	bf00      	nop
    442a:	bf00      	nop
    442c:	bf00      	nop
    442e:	bf00      	nop
    4430:	bf00      	nop
    4432:	bf00      	nop
    4434:	bf00      	nop
    4436:	bf00      	nop
    4438:	f384 8811 	msr	BASEPRI, r4
    443c:	f3bf 8f6f 	isb	sy
    4440:	b662      	cpsie	i
    4442:	bd10      	pop	{r4, pc}

00004444 <arm_cmse_mpu_region_get>:
    4444:	e840 f300 	tt	r3, r0
    4448:	f413 3f80 	tst.w	r3, #65536	; 0x10000
    444c:	b2d8      	uxtb	r0, r3
    444e:	bf08      	it	eq
    4450:	f06f 0015 	mvneq.w	r0, #21
    4454:	4770      	bx	lr

00004456 <mpu_configure_region>:
    4456:	b530      	push	{r4, r5, lr}
    4458:	680c      	ldr	r4, [r1, #0]
    445a:	684b      	ldr	r3, [r1, #4]
    445c:	b085      	sub	sp, #20
    445e:	890a      	ldrh	r2, [r1, #8]
    4460:	894d      	ldrh	r5, [r1, #10]
    4462:	9400      	str	r4, [sp, #0]
    4464:	3b01      	subs	r3, #1
    4466:	f024 041f 	bic.w	r4, r4, #31
    446a:	4423      	add	r3, r4
    446c:	f002 021f 	and.w	r2, r2, #31
    4470:	ea42 1245 	orr.w	r2, r2, r5, lsl #5
    4474:	f023 031f 	bic.w	r3, r3, #31
    4478:	4669      	mov	r1, sp
    447a:	f88d 2008 	strb.w	r2, [sp, #8]
    447e:	9303      	str	r3, [sp, #12]
    4480:	f7fc fca8 	bl	dd4 <region_allocate_and_init>
    4484:	b005      	add	sp, #20
    4486:	bd30      	pop	{r4, r5, pc}

00004488 <picolibc_put>:
    4488:	b508      	push	{r3, lr}
    448a:	f7fc fe63 	bl	1154 <z_impl_zephyr_fputc>
    448e:	2000      	movs	r0, #0
    4490:	bd08      	pop	{r3, pc}

00004492 <onoff_stop>:
    4492:	460b      	mov	r3, r1
    4494:	f04f 2250 	mov.w	r2, #1342197760	; 0x50005000
    4498:	2101      	movs	r1, #1
    449a:	f8c2 1614 	str.w	r1, [r2, #1556]	; 0x614
    449e:	2100      	movs	r1, #0
    44a0:	4718      	bx	r3

000044a2 <get_status>:
    44a2:	220c      	movs	r2, #12
    44a4:	6903      	ldr	r3, [r0, #16]
    44a6:	b2c9      	uxtb	r1, r1
    44a8:	fb01 3302 	mla	r3, r1, r2, r3
    44ac:	6f98      	ldr	r0, [r3, #120]	; 0x78
    44ae:	f000 0007 	and.w	r0, r0, #7
    44b2:	4770      	bx	lr

000044b4 <stop>:
    44b4:	b570      	push	{r4, r5, r6, lr}
    44b6:	b2c9      	uxtb	r1, r1
    44b8:	6903      	ldr	r3, [r0, #16]
    44ba:	f3ef 8511 	mrs	r5, BASEPRI
    44be:	2420      	movs	r4, #32
    44c0:	f384 8812 	msr	BASEPRI_MAX, r4
    44c4:	f3bf 8f6f 	isb	sy
    44c8:	260c      	movs	r6, #12
    44ca:	fb06 3401 	mla	r4, r6, r1, r3
    44ce:	6fa4      	ldr	r4, [r4, #120]	; 0x78
    44d0:	f014 04c0 	ands.w	r4, r4, #192	; 0xc0
    44d4:	d008      	beq.n	44e8 <stop+0x34>
    44d6:	42a2      	cmp	r2, r4
    44d8:	d006      	beq.n	44e8 <stop+0x34>
    44da:	f385 8811 	msr	BASEPRI, r5
    44de:	f3bf 8f6f 	isb	sy
    44e2:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    44e6:	bd70      	pop	{r4, r5, r6, pc}
    44e8:	2201      	movs	r2, #1
    44ea:	fb06 3301 	mla	r3, r6, r1, r3
    44ee:	679a      	str	r2, [r3, #120]	; 0x78
    44f0:	f385 8811 	msr	BASEPRI, r5
    44f4:	f3bf 8f6f 	isb	sy
    44f8:	6843      	ldr	r3, [r0, #4]
    44fa:	eb03 03c1 	add.w	r3, r3, r1, lsl #3
    44fe:	685b      	ldr	r3, [r3, #4]
    4500:	4798      	blx	r3
    4502:	2000      	movs	r0, #0
    4504:	e7ef      	b.n	44e6 <stop+0x32>

00004506 <api_stop>:
    4506:	2280      	movs	r2, #128	; 0x80
    4508:	f7ff bfd4 	b.w	44b4 <stop>

0000450c <async_start>:
    450c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    450e:	9f06      	ldr	r7, [sp, #24]
    4510:	6904      	ldr	r4, [r0, #16]
    4512:	b2c9      	uxtb	r1, r1
    4514:	f3ef 8611 	mrs	r6, BASEPRI
    4518:	2520      	movs	r5, #32
    451a:	f385 8812 	msr	BASEPRI_MAX, r5
    451e:	f3bf 8f6f 	isb	sy
    4522:	250c      	movs	r5, #12
    4524:	fb05 4401 	mla	r4, r5, r1, r4
    4528:	6fa5      	ldr	r5, [r4, #120]	; 0x78
    452a:	f005 0c07 	and.w	ip, r5, #7
    452e:	f1bc 0f01 	cmp.w	ip, #1
    4532:	d10c      	bne.n	454e <async_start+0x42>
    4534:	67a7      	str	r7, [r4, #120]	; 0x78
    4536:	f386 8811 	msr	BASEPRI, r6
    453a:	f3bf 8f6f 	isb	sy
    453e:	e9c4 231c 	strd	r2, r3, [r4, #112]	; 0x70
    4542:	6843      	ldr	r3, [r0, #4]
    4544:	f853 3031 	ldr.w	r3, [r3, r1, lsl #3]
    4548:	4798      	blx	r3
    454a:	2000      	movs	r0, #0
    454c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    454e:	f005 05c0 	and.w	r5, r5, #192	; 0xc0
    4552:	42af      	cmp	r7, r5
    4554:	f386 8811 	msr	BASEPRI, r6
    4558:	f3bf 8f6f 	isb	sy
    455c:	bf0c      	ite	eq
    455e:	f06f 0077 	mvneq.w	r0, #119	; 0x77
    4562:	f04f 30ff 	movne.w	r0, #4294967295	; 0xffffffff
    4566:	e7f1      	b.n	454c <async_start+0x40>

00004568 <api_start>:
    4568:	b513      	push	{r0, r1, r4, lr}
    456a:	2480      	movs	r4, #128	; 0x80
    456c:	9400      	str	r4, [sp, #0]
    456e:	f7ff ffcd 	bl	450c <async_start>
    4572:	b002      	add	sp, #8
    4574:	bd10      	pop	{r4, pc}

00004576 <onoff_started_callback>:
    4576:	b410      	push	{r4}
    4578:	241c      	movs	r4, #28
    457a:	6900      	ldr	r0, [r0, #16]
    457c:	b2cb      	uxtb	r3, r1
    457e:	fb03 0004 	mla	r0, r3, r4, r0
    4582:	2100      	movs	r1, #0
    4584:	bc10      	pop	{r4}
    4586:	4710      	bx	r2

00004588 <hfclkaudio_start>:
    4588:	2003      	movs	r0, #3
    458a:	f7fd bf7b 	b.w	2484 <nrfx_clock_start>

0000458e <hfclk192m_start>:
    458e:	2002      	movs	r0, #2
    4590:	f7fd bf78 	b.w	2484 <nrfx_clock_start>

00004594 <lfclk_start>:
    4594:	2000      	movs	r0, #0
    4596:	f7fd bf75 	b.w	2484 <nrfx_clock_start>

0000459a <hfclkaudio_stop>:
    459a:	2003      	movs	r0, #3
    459c:	f000 b98b 	b.w	48b6 <nrfx_clock_stop>

000045a0 <hfclk192m_stop>:
    45a0:	2002      	movs	r0, #2
    45a2:	f000 b988 	b.w	48b6 <nrfx_clock_stop>

000045a6 <lfclk_stop>:
    45a6:	2000      	movs	r0, #0
    45a8:	f000 b985 	b.w	48b6 <nrfx_clock_stop>

000045ac <blocking_start_callback>:
    45ac:	4610      	mov	r0, r2
    45ae:	f7fe bd5f 	b.w	3070 <z_impl_k_sem_give>

000045b2 <gpio_nrfx_port_get_raw>:
    45b2:	6843      	ldr	r3, [r0, #4]
    45b4:	2000      	movs	r0, #0
    45b6:	685b      	ldr	r3, [r3, #4]
    45b8:	691b      	ldr	r3, [r3, #16]
    45ba:	600b      	str	r3, [r1, #0]
    45bc:	4770      	bx	lr

000045be <gpio_nrfx_port_set_masked_raw>:
    45be:	6843      	ldr	r3, [r0, #4]
    45c0:	ea02 0001 	and.w	r0, r2, r1
    45c4:	685b      	ldr	r3, [r3, #4]
    45c6:	ea21 0102 	bic.w	r1, r1, r2
    45ca:	6098      	str	r0, [r3, #8]
    45cc:	2000      	movs	r0, #0
    45ce:	60d9      	str	r1, [r3, #12]
    45d0:	4770      	bx	lr

000045d2 <gpio_nrfx_port_set_bits_raw>:
    45d2:	6843      	ldr	r3, [r0, #4]
    45d4:	2000      	movs	r0, #0
    45d6:	685b      	ldr	r3, [r3, #4]
    45d8:	6099      	str	r1, [r3, #8]
    45da:	4770      	bx	lr

000045dc <gpio_nrfx_port_clear_bits_raw>:
    45dc:	6843      	ldr	r3, [r0, #4]
    45de:	2000      	movs	r0, #0
    45e0:	685b      	ldr	r3, [r3, #4]
    45e2:	60d9      	str	r1, [r3, #12]
    45e4:	4770      	bx	lr

000045e6 <gpio_nrfx_port_toggle_bits>:
    45e6:	6843      	ldr	r3, [r0, #4]
    45e8:	685a      	ldr	r2, [r3, #4]
    45ea:	6853      	ldr	r3, [r2, #4]
    45ec:	ea21 0003 	bic.w	r0, r1, r3
    45f0:	400b      	ands	r3, r1
    45f2:	6090      	str	r0, [r2, #8]
    45f4:	2000      	movs	r0, #0
    45f6:	60d3      	str	r3, [r2, #12]
    45f8:	4770      	bx	lr

000045fa <gpio_nrfx_manage_callback>:
    45fa:	b510      	push	{r4, lr}
    45fc:	6903      	ldr	r3, [r0, #16]
    45fe:	6858      	ldr	r0, [r3, #4]
    4600:	b1f8      	cbz	r0, 4642 <gpio_nrfx_manage_callback+0x48>
    4602:	4288      	cmp	r0, r1
    4604:	d119      	bne.n	463a <gpio_nrfx_manage_callback+0x40>
    4606:	689c      	ldr	r4, [r3, #8]
    4608:	6808      	ldr	r0, [r1, #0]
    460a:	42a1      	cmp	r1, r4
    460c:	6058      	str	r0, [r3, #4]
    460e:	d100      	bne.n	4612 <gpio_nrfx_manage_callback+0x18>
    4610:	6098      	str	r0, [r3, #8]
    4612:	2000      	movs	r0, #0
    4614:	6008      	str	r0, [r1, #0]
    4616:	b12a      	cbz	r2, 4624 <gpio_nrfx_manage_callback+0x2a>
    4618:	685a      	ldr	r2, [r3, #4]
    461a:	600a      	str	r2, [r1, #0]
    461c:	689a      	ldr	r2, [r3, #8]
    461e:	6059      	str	r1, [r3, #4]
    4620:	b902      	cbnz	r2, 4624 <gpio_nrfx_manage_callback+0x2a>
    4622:	6099      	str	r1, [r3, #8]
    4624:	2000      	movs	r0, #0
    4626:	e010      	b.n	464a <gpio_nrfx_manage_callback+0x50>
    4628:	4281      	cmp	r1, r0
    462a:	d106      	bne.n	463a <gpio_nrfx_manage_callback+0x40>
    462c:	6808      	ldr	r0, [r1, #0]
    462e:	6020      	str	r0, [r4, #0]
    4630:	6898      	ldr	r0, [r3, #8]
    4632:	4281      	cmp	r1, r0
    4634:	d1ed      	bne.n	4612 <gpio_nrfx_manage_callback+0x18>
    4636:	609c      	str	r4, [r3, #8]
    4638:	e7eb      	b.n	4612 <gpio_nrfx_manage_callback+0x18>
    463a:	4604      	mov	r4, r0
    463c:	6800      	ldr	r0, [r0, #0]
    463e:	2800      	cmp	r0, #0
    4640:	d1f2      	bne.n	4628 <gpio_nrfx_manage_callback+0x2e>
    4642:	2a00      	cmp	r2, #0
    4644:	d1e8      	bne.n	4618 <gpio_nrfx_manage_callback+0x1e>
    4646:	f06f 0015 	mvn.w	r0, #21
    464a:	bd10      	pop	{r4, pc}

0000464c <pinctrl_lookup_state>:
    464c:	b530      	push	{r4, r5, lr}
    464e:	6843      	ldr	r3, [r0, #4]
    4650:	6013      	str	r3, [r2, #0]
    4652:	7a05      	ldrb	r5, [r0, #8]
    4654:	6844      	ldr	r4, [r0, #4]
    4656:	eb04 04c5 	add.w	r4, r4, r5, lsl #3
    465a:	42a3      	cmp	r3, r4
    465c:	d302      	bcc.n	4664 <pinctrl_lookup_state+0x18>
    465e:	f06f 0001 	mvn.w	r0, #1
    4662:	bd30      	pop	{r4, r5, pc}
    4664:	795c      	ldrb	r4, [r3, #5]
    4666:	428c      	cmp	r4, r1
    4668:	d001      	beq.n	466e <pinctrl_lookup_state+0x22>
    466a:	3308      	adds	r3, #8
    466c:	e7f0      	b.n	4650 <pinctrl_lookup_state+0x4>
    466e:	2000      	movs	r0, #0
    4670:	e7f7      	b.n	4662 <pinctrl_lookup_state+0x16>

00004672 <uarte_nrfx_err_check>:
    4672:	6843      	ldr	r3, [r0, #4]
    4674:	681b      	ldr	r3, [r3, #0]
    4676:	f8d3 0480 	ldr.w	r0, [r3, #1152]	; 0x480
    467a:	f8c3 0480 	str.w	r0, [r3, #1152]	; 0x480
    467e:	4770      	bx	lr

00004680 <uarte_nrfx_poll_in>:
    4680:	6842      	ldr	r2, [r0, #4]
    4682:	6813      	ldr	r3, [r2, #0]
    4684:	f8d3 0110 	ldr.w	r0, [r3, #272]	; 0x110
    4688:	b150      	cbz	r0, 46a0 <uarte_nrfx_poll_in+0x20>
    468a:	2000      	movs	r0, #0
    468c:	6a12      	ldr	r2, [r2, #32]
    468e:	7812      	ldrb	r2, [r2, #0]
    4690:	700a      	strb	r2, [r1, #0]
    4692:	f8c3 0110 	str.w	r0, [r3, #272]	; 0x110
    4696:	f8d3 2110 	ldr.w	r2, [r3, #272]	; 0x110
    469a:	2201      	movs	r2, #1
    469c:	601a      	str	r2, [r3, #0]
    469e:	4770      	bx	lr
    46a0:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    46a4:	4770      	bx	lr

000046a6 <is_tx_ready.isra.0>:
    46a6:	6802      	ldr	r2, [r0, #0]
    46a8:	4603      	mov	r3, r0
    46aa:	f8d2 0158 	ldr.w	r0, [r2, #344]	; 0x158
    46ae:	b940      	cbnz	r0, 46c2 <is_tx_ready.isra.0+0x1c>
    46b0:	685b      	ldr	r3, [r3, #4]
    46b2:	07db      	lsls	r3, r3, #31
    46b4:	d406      	bmi.n	46c4 <is_tx_ready.isra.0+0x1e>
    46b6:	f8d2 0120 	ldr.w	r0, [r2, #288]	; 0x120
    46ba:	3800      	subs	r0, #0
    46bc:	bf18      	it	ne
    46be:	2001      	movne	r0, #1
    46c0:	4770      	bx	lr
    46c2:	2001      	movs	r0, #1
    46c4:	4770      	bx	lr

000046c6 <uarte_nrfx_isr_int>:
    46c6:	6843      	ldr	r3, [r0, #4]
    46c8:	681b      	ldr	r3, [r3, #0]
    46ca:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    46ce:	05d2      	lsls	r2, r2, #23
    46d0:	d517      	bpl.n	4702 <uarte_nrfx_isr_int+0x3c>
    46d2:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    46d6:	b1a2      	cbz	r2, 4702 <uarte_nrfx_isr_int+0x3c>
    46d8:	f3ef 8211 	mrs	r2, BASEPRI
    46dc:	2120      	movs	r1, #32
    46de:	f381 8812 	msr	BASEPRI_MAX, r1
    46e2:	f3bf 8f6f 	isb	sy
    46e6:	f8d3 1120 	ldr.w	r1, [r3, #288]	; 0x120
    46ea:	b131      	cbz	r1, 46fa <uarte_nrfx_isr_int+0x34>
    46ec:	2100      	movs	r1, #0
    46ee:	f8c3 1120 	str.w	r1, [r3, #288]	; 0x120
    46f2:	f8d3 1120 	ldr.w	r1, [r3, #288]	; 0x120
    46f6:	2101      	movs	r1, #1
    46f8:	60d9      	str	r1, [r3, #12]
    46fa:	f382 8811 	msr	BASEPRI, r2
    46fe:	f3bf 8f6f 	isb	sy
    4702:	f8d3 3158 	ldr.w	r3, [r3, #344]	; 0x158
    4706:	4770      	bx	lr

00004708 <event_clear>:
    4708:	2200      	movs	r2, #0
    470a:	f100 0350 	add.w	r3, r0, #80	; 0x50
    470e:	009b      	lsls	r3, r3, #2
    4710:	b29b      	uxth	r3, r3
    4712:	f103 2350 	add.w	r3, r3, #1342197760	; 0x50005000
    4716:	f503 3380 	add.w	r3, r3, #65536	; 0x10000
    471a:	601a      	str	r2, [r3, #0]
    471c:	681b      	ldr	r3, [r3, #0]
    471e:	4770      	bx	lr

00004720 <sys_clock_cycle_get_32>:
    4720:	b508      	push	{r3, lr}
    4722:	f7fd fbb5 	bl	1e90 <z_nrf_rtc_timer_read>
    4726:	bd08      	pop	{r3, pc}

00004728 <nrfx_isr>:
    4728:	4700      	bx	r0

0000472a <nrfx_busy_wait>:
    472a:	f000 b946 	b.w	49ba <z_impl_k_busy_wait>

0000472e <nrfx_gppi_event_endpoint_setup>:
    472e:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    4732:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    4736:	4770      	bx	lr

00004738 <nrfx_gppi_task_endpoint_setup>:
    4738:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    473c:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    4740:	4770      	bx	lr

00004742 <nrfx_gppi_channel_endpoints_setup>:
    4742:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    4746:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    474a:	f8c2 0080 	str.w	r0, [r2, #128]	; 0x80
    474e:	4770      	bx	lr

00004750 <nrfx_gppi_channel_alloc>:
    4750:	f7fd bf58 	b.w	2604 <nrfx_dppi_channel_alloc>

00004754 <clock_stop>:
    4754:	b573      	push	{r0, r1, r4, r5, r6, lr}
    4756:	2803      	cmp	r0, #3
    4758:	d85d      	bhi.n	4816 <clock_stop+0xc2>
    475a:	e8df f000 	tbb	[pc, r0]
    475e:	1802      	.short	0x1802
    4760:	3426      	.short	0x3426
    4762:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    4766:	2202      	movs	r2, #2
    4768:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    476c:	2201      	movs	r2, #1
    476e:	60da      	str	r2, [r3, #12]
    4770:	2200      	movs	r2, #0
    4772:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    4776:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    477a:	2400      	movs	r4, #0
    477c:	2301      	movs	r3, #1
    477e:	f88d 3007 	strb.w	r3, [sp, #7]
    4782:	2803      	cmp	r0, #3
    4784:	d847      	bhi.n	4816 <clock_stop+0xc2>
    4786:	e8df f000 	tbb	[pc, r0]
    478a:	482c      	.short	0x482c
    478c:	8265      	.short	0x8265
    478e:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    4792:	2201      	movs	r2, #1
    4794:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    4798:	605a      	str	r2, [r3, #4]
    479a:	2200      	movs	r2, #0
    479c:	f8c3 2100 	str.w	r2, [r3, #256]	; 0x100
    47a0:	f8d3 3100 	ldr.w	r3, [r3, #256]	; 0x100
    47a4:	f10d 0407 	add.w	r4, sp, #7
    47a8:	e7e8      	b.n	477c <clock_stop+0x28>
    47aa:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    47ae:	f44f 7200 	mov.w	r2, #512	; 0x200
    47b2:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    47b6:	2201      	movs	r2, #1
    47b8:	625a      	str	r2, [r3, #36]	; 0x24
    47ba:	2200      	movs	r2, #0
    47bc:	f8c3 2124 	str.w	r2, [r3, #292]	; 0x124
    47c0:	f8d3 3124 	ldr.w	r3, [r3, #292]	; 0x124
    47c4:	e7d9      	b.n	477a <clock_stop+0x26>
    47c6:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    47ca:	f44f 7280 	mov.w	r2, #256	; 0x100
    47ce:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    47d2:	2201      	movs	r2, #1
    47d4:	61da      	str	r2, [r3, #28]
    47d6:	2200      	movs	r2, #0
    47d8:	f8c3 2120 	str.w	r2, [r3, #288]	; 0x120
    47dc:	f8d3 3120 	ldr.w	r3, [r3, #288]	; 0x120
    47e0:	e7cb      	b.n	477a <clock_stop+0x26>
    47e2:	f242 7510 	movw	r5, #10000	; 0x2710
    47e6:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    47ea:	f8d6 3418 	ldr.w	r3, [r6, #1048]	; 0x418
    47ee:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    47f2:	b934      	cbnz	r4, 4802 <clock_stop+0xae>
    47f4:	b17b      	cbz	r3, 4816 <clock_stop+0xc2>
    47f6:	2001      	movs	r0, #1
    47f8:	f7ff ff97 	bl	472a <nrfx_busy_wait>
    47fc:	3d01      	subs	r5, #1
    47fe:	d1f4      	bne.n	47ea <clock_stop+0x96>
    4800:	e009      	b.n	4816 <clock_stop+0xc2>
    4802:	f8d6 2418 	ldr.w	r2, [r6, #1048]	; 0x418
    4806:	f002 0203 	and.w	r2, r2, #3
    480a:	7022      	strb	r2, [r4, #0]
    480c:	b11b      	cbz	r3, 4816 <clock_stop+0xc2>
    480e:	f89d 0007 	ldrb.w	r0, [sp, #7]
    4812:	2801      	cmp	r0, #1
    4814:	d0f0      	beq.n	47f8 <clock_stop+0xa4>
    4816:	b002      	add	sp, #8
    4818:	bd70      	pop	{r4, r5, r6, pc}
    481a:	f242 7510 	movw	r5, #10000	; 0x2710
    481e:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    4822:	f8d6 340c 	ldr.w	r3, [r6, #1036]	; 0x40c
    4826:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    482a:	b93c      	cbnz	r4, 483c <clock_stop+0xe8>
    482c:	2b00      	cmp	r3, #0
    482e:	d0f2      	beq.n	4816 <clock_stop+0xc2>
    4830:	2001      	movs	r0, #1
    4832:	f7ff ff7a 	bl	472a <nrfx_busy_wait>
    4836:	3d01      	subs	r5, #1
    4838:	d1f3      	bne.n	4822 <clock_stop+0xce>
    483a:	e7ec      	b.n	4816 <clock_stop+0xc2>
    483c:	f8d6 240c 	ldr.w	r2, [r6, #1036]	; 0x40c
    4840:	f002 0201 	and.w	r2, r2, #1
    4844:	7022      	strb	r2, [r4, #0]
    4846:	2b00      	cmp	r3, #0
    4848:	d0e5      	beq.n	4816 <clock_stop+0xc2>
    484a:	f89d 0007 	ldrb.w	r0, [sp, #7]
    484e:	2801      	cmp	r0, #1
    4850:	d0ef      	beq.n	4832 <clock_stop+0xde>
    4852:	e7e0      	b.n	4816 <clock_stop+0xc2>
    4854:	f242 7510 	movw	r5, #10000	; 0x2710
    4858:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    485c:	f8d6 345c 	ldr.w	r3, [r6, #1116]	; 0x45c
    4860:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    4864:	b93c      	cbnz	r4, 4876 <clock_stop+0x122>
    4866:	2b00      	cmp	r3, #0
    4868:	d0d5      	beq.n	4816 <clock_stop+0xc2>
    486a:	2001      	movs	r0, #1
    486c:	f7ff ff5d 	bl	472a <nrfx_busy_wait>
    4870:	3d01      	subs	r5, #1
    4872:	d1f3      	bne.n	485c <clock_stop+0x108>
    4874:	e7cf      	b.n	4816 <clock_stop+0xc2>
    4876:	f8d6 245c 	ldr.w	r2, [r6, #1116]	; 0x45c
    487a:	f002 0201 	and.w	r2, r2, #1
    487e:	7022      	strb	r2, [r4, #0]
    4880:	2b00      	cmp	r3, #0
    4882:	d0c8      	beq.n	4816 <clock_stop+0xc2>
    4884:	f89d 0007 	ldrb.w	r0, [sp, #7]
    4888:	2801      	cmp	r0, #1
    488a:	d0ef      	beq.n	486c <clock_stop+0x118>
    488c:	e7c3      	b.n	4816 <clock_stop+0xc2>
    488e:	f242 7510 	movw	r5, #10000	; 0x2710
    4892:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    4896:	f8d6 3454 	ldr.w	r3, [r6, #1108]	; 0x454
    489a:	03db      	lsls	r3, r3, #15
    489c:	d5bb      	bpl.n	4816 <clock_stop+0xc2>
    489e:	b92c      	cbnz	r4, 48ac <clock_stop+0x158>
    48a0:	2001      	movs	r0, #1
    48a2:	f7ff ff42 	bl	472a <nrfx_busy_wait>
    48a6:	3d01      	subs	r5, #1
    48a8:	d1f5      	bne.n	4896 <clock_stop+0x142>
    48aa:	e7b4      	b.n	4816 <clock_stop+0xc2>
    48ac:	f89d 0007 	ldrb.w	r0, [sp, #7]
    48b0:	2801      	cmp	r0, #1
    48b2:	d0f6      	beq.n	48a2 <clock_stop+0x14e>
    48b4:	e7af      	b.n	4816 <clock_stop+0xc2>

000048b6 <nrfx_clock_stop>:
    48b6:	f7ff bf4d 	b.w	4754 <clock_stop>

000048ba <nrf_gpio_reconfigure>:
    48ba:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    48bc:	4616      	mov	r6, r2
    48be:	e9dd 4708 	ldrd	r4, r7, [sp, #32]
    48c2:	9001      	str	r0, [sp, #4]
    48c4:	a801      	add	r0, sp, #4
    48c6:	461d      	mov	r5, r3
    48c8:	f7fd fea2 	bl	2610 <nrf_gpio_pin_port_decode>
    48cc:	9b01      	ldr	r3, [sp, #4]
    48ce:	f1b6 0c00 	subs.w	ip, r6, #0
    48d2:	bf18      	it	ne
    48d4:	f04f 0c01 	movne.w	ip, #1
    48d8:	eb00 0083 	add.w	r0, r0, r3, lsl #2
    48dc:	1e0b      	subs	r3, r1, #0
    48de:	bf18      	it	ne
    48e0:	2301      	movne	r3, #1
    48e2:	2d00      	cmp	r5, #0
    48e4:	ea43 034c 	orr.w	r3, r3, ip, lsl #1
    48e8:	bf14      	ite	ne
    48ea:	f04f 0c0c 	movne.w	ip, #12
    48ee:	f04f 0c00 	moveq.w	ip, #0
    48f2:	2c00      	cmp	r4, #0
    48f4:	ea43 030c 	orr.w	r3, r3, ip
    48f8:	bf14      	ite	ne
    48fa:	f44f 6c70 	movne.w	ip, #3840	; 0xf00
    48fe:	f04f 0c00 	moveq.w	ip, #0
    4902:	2f00      	cmp	r7, #0
    4904:	ea43 030c 	orr.w	r3, r3, ip
    4908:	bf14      	ite	ne
    490a:	f44f 3c40 	movne.w	ip, #196608	; 0x30000
    490e:	f04f 0c00 	moveq.w	ip, #0
    4912:	f8d0 2200 	ldr.w	r2, [r0, #512]	; 0x200
    4916:	ea43 030c 	orr.w	r3, r3, ip
    491a:	ea22 0303 	bic.w	r3, r2, r3
    491e:	b101      	cbz	r1, 4922 <nrf_gpio_reconfigure+0x68>
    4920:	7809      	ldrb	r1, [r1, #0]
    4922:	b10e      	cbz	r6, 4928 <nrf_gpio_reconfigure+0x6e>
    4924:	7836      	ldrb	r6, [r6, #0]
    4926:	0076      	lsls	r6, r6, #1
    4928:	4319      	orrs	r1, r3
    492a:	b10d      	cbz	r5, 4930 <nrf_gpio_reconfigure+0x76>
    492c:	782d      	ldrb	r5, [r5, #0]
    492e:	00ad      	lsls	r5, r5, #2
    4930:	4331      	orrs	r1, r6
    4932:	b10c      	cbz	r4, 4938 <nrf_gpio_reconfigure+0x7e>
    4934:	7824      	ldrb	r4, [r4, #0]
    4936:	0224      	lsls	r4, r4, #8
    4938:	4329      	orrs	r1, r5
    493a:	b10f      	cbz	r7, 4940 <nrf_gpio_reconfigure+0x86>
    493c:	783f      	ldrb	r7, [r7, #0]
    493e:	043f      	lsls	r7, r7, #16
    4940:	430c      	orrs	r4, r1
    4942:	433c      	orrs	r4, r7
    4944:	f8c0 4200 	str.w	r4, [r0, #512]	; 0x200
    4948:	b003      	add	sp, #12
    494a:	bdf0      	pop	{r4, r5, r6, r7, pc}

0000494c <nrf_gpio_cfg_sense_set>:
    494c:	b51f      	push	{r0, r1, r2, r3, r4, lr}
    494e:	f10d 030f 	add.w	r3, sp, #15
    4952:	9301      	str	r3, [sp, #4]
    4954:	2300      	movs	r3, #0
    4956:	f88d 100f 	strb.w	r1, [sp, #15]
    495a:	461a      	mov	r2, r3
    495c:	4619      	mov	r1, r3
    495e:	9300      	str	r3, [sp, #0]
    4960:	f7ff ffab 	bl	48ba <nrf_gpio_reconfigure>
    4964:	b005      	add	sp, #20
    4966:	f85d fb04 	ldr.w	pc, [sp], #4

0000496a <pin_trigger_disable>:
    496a:	b538      	push	{r3, r4, r5, lr}
    496c:	4605      	mov	r5, r0
    496e:	4608      	mov	r0, r1
    4970:	460c      	mov	r4, r1
    4972:	f7fd fea1 	bl	26b8 <pin_in_use_by_te.constprop.0>
    4976:	b1b0      	cbz	r0, 49a6 <pin_trigger_disable+0x3c>
    4978:	4608      	mov	r0, r1
    497a:	f7fd fe91 	bl	26a0 <pin_is_output.constprop.0>
    497e:	b990      	cbnz	r0, 49a6 <pin_trigger_disable+0x3c>
    4980:	4608      	mov	r0, r1
    4982:	f7fd fe81 	bl	2688 <pin_te_get.constprop.0>
    4986:	2301      	movs	r3, #1
    4988:	682a      	ldr	r2, [r5, #0]
    498a:	4083      	lsls	r3, r0
    498c:	f8c2 3308 	str.w	r3, [r2, #776]	; 0x308
    4990:	682a      	ldr	r2, [r5, #0]
    4992:	b203      	sxth	r3, r0
    4994:	eb02 0383 	add.w	r3, r2, r3, lsl #2
    4998:	f8d3 2510 	ldr.w	r2, [r3, #1296]	; 0x510
    499c:	f022 0203 	bic.w	r2, r2, #3
    49a0:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    49a4:	bd38      	pop	{r3, r4, r5, pc}
    49a6:	4620      	mov	r0, r4
    49a8:	e8bd 4038 	ldmia.w	sp!, {r3, r4, r5, lr}
    49ac:	2100      	movs	r1, #0
    49ae:	f7ff bfcd 	b.w	494c <nrf_gpio_cfg_sense_set>

000049b2 <nrfx_gpiote_pin_uninit>:
    49b2:	f7fd bf05 	b.w	27c0 <pin_uninit>

000049b6 <nrfx_gpiote_trigger_disable>:
    49b6:	f7ff bfd8 	b.w	496a <pin_trigger_disable>

000049ba <z_impl_k_busy_wait>:
    49ba:	b108      	cbz	r0, 49c0 <z_impl_k_busy_wait+0x6>
    49bc:	f7fc bc9e 	b.w	12fc <arch_busy_wait>
    49c0:	4770      	bx	lr

000049c2 <z_device_state_init>:
    49c2:	4770      	bx	lr

000049c4 <z_impl_device_is_ready>:
    49c4:	b140      	cbz	r0, 49d8 <z_impl_device_is_ready+0x14>
    49c6:	68c3      	ldr	r3, [r0, #12]
    49c8:	7858      	ldrb	r0, [r3, #1]
    49ca:	f010 0001 	ands.w	r0, r0, #1
    49ce:	bf1e      	ittt	ne
    49d0:	7818      	ldrbne	r0, [r3, #0]
    49d2:	fab0 f080 	clzne	r0, r0
    49d6:	0940      	lsrne	r0, r0, #5
    49d8:	4770      	bx	lr

000049da <arch_system_halt>:
    49da:	f3ef 8311 	mrs	r3, BASEPRI
    49de:	2320      	movs	r3, #32
    49e0:	f383 8812 	msr	BASEPRI_MAX, r3
    49e4:	f3bf 8f6f 	isb	sy
    49e8:	e7fe      	b.n	49e8 <arch_system_halt+0xe>

000049ea <k_sys_fatal_error_handler>:
    49ea:	b508      	push	{r3, lr}
    49ec:	f7ff fff5 	bl	49da <arch_system_halt>

000049f0 <do_device_init>:
    49f0:	b510      	push	{r4, lr}
    49f2:	e9d0 3400 	ldrd	r3, r4, [r0]
    49f6:	b933      	cbnz	r3, 4a06 <do_device_init+0x16>
    49f8:	2000      	movs	r0, #0
    49fa:	68e2      	ldr	r2, [r4, #12]
    49fc:	7853      	ldrb	r3, [r2, #1]
    49fe:	f043 0301 	orr.w	r3, r3, #1
    4a02:	7053      	strb	r3, [r2, #1]
    4a04:	bd10      	pop	{r4, pc}
    4a06:	4620      	mov	r0, r4
    4a08:	4798      	blx	r3
    4a0a:	2800      	cmp	r0, #0
    4a0c:	d0f4      	beq.n	49f8 <do_device_init+0x8>
    4a0e:	2800      	cmp	r0, #0
    4a10:	bfb8      	it	lt
    4a12:	4240      	neglt	r0, r0
    4a14:	28ff      	cmp	r0, #255	; 0xff
    4a16:	bfa8      	it	ge
    4a18:	20ff      	movge	r0, #255	; 0xff
    4a1a:	68e3      	ldr	r3, [r4, #12]
    4a1c:	7018      	strb	r0, [r3, #0]
    4a1e:	e7ec      	b.n	49fa <do_device_init+0xa>

00004a20 <z_early_memset>:
    4a20:	f000 b8e6 	b.w	4bf0 <memset>

00004a24 <z_early_memcpy>:
    4a24:	f000 b8d7 	b.w	4bd6 <memcpy>

00004a28 <z_init_static>:
    4a28:	4770      	bx	lr

00004a2a <idle>:
    4a2a:	2420      	movs	r4, #32
    4a2c:	b508      	push	{r3, lr}
    4a2e:	f3ef 8311 	mrs	r3, BASEPRI
    4a32:	f384 8812 	msr	BASEPRI_MAX, r4
    4a36:	f3bf 8f6f 	isb	sy
    4a3a:	f7ff fcce 	bl	43da <arch_cpu_idle>
    4a3e:	e7f6      	b.n	4a2e <idle+0x4>

00004a40 <k_is_in_isr>:
    4a40:	f3ef 8005 	mrs	r0, IPSR
    4a44:	3800      	subs	r0, #0
    4a46:	bf18      	it	ne
    4a48:	2001      	movne	r0, #1
    4a4a:	4770      	bx	lr

00004a4c <z_impl_k_thread_start>:
    4a4c:	f7fe bd26 	b.w	349c <z_sched_start>

00004a50 <sys_dlist_remove>:
    4a50:	e9d0 3200 	ldrd	r3, r2, [r0]
    4a54:	6013      	str	r3, [r2, #0]
    4a56:	605a      	str	r2, [r3, #4]
    4a58:	2300      	movs	r3, #0
    4a5a:	e9c0 3300 	strd	r3, r3, [r0]
    4a5e:	4770      	bx	lr

00004a60 <unpend_thread_no_timeout>:
    4a60:	b508      	push	{r3, lr}
    4a62:	f7ff fff5 	bl	4a50 <sys_dlist_remove>
    4a66:	7b43      	ldrb	r3, [r0, #13]
    4a68:	f023 0302 	bic.w	r3, r3, #2
    4a6c:	7343      	strb	r3, [r0, #13]
    4a6e:	2300      	movs	r3, #0
    4a70:	6083      	str	r3, [r0, #8]
    4a72:	bd08      	pop	{r3, pc}

00004a74 <add_to_waitq_locked>:
    4a74:	b538      	push	{r3, r4, r5, lr}
    4a76:	4604      	mov	r4, r0
    4a78:	460d      	mov	r5, r1
    4a7a:	f7fe fb91 	bl	31a0 <unready_thread>
    4a7e:	7b63      	ldrb	r3, [r4, #13]
    4a80:	f043 0302 	orr.w	r3, r3, #2
    4a84:	7363      	strb	r3, [r4, #13]
    4a86:	b1e5      	cbz	r5, 4ac2 <add_to_waitq_locked+0x4e>
    4a88:	60a5      	str	r5, [r4, #8]
    4a8a:	682b      	ldr	r3, [r5, #0]
    4a8c:	429d      	cmp	r5, r3
    4a8e:	d109      	bne.n	4aa4 <add_to_waitq_locked+0x30>
    4a90:	686b      	ldr	r3, [r5, #4]
    4a92:	e9c4 5300 	strd	r5, r3, [r4]
    4a96:	601c      	str	r4, [r3, #0]
    4a98:	606c      	str	r4, [r5, #4]
    4a9a:	e012      	b.n	4ac2 <add_to_waitq_locked+0x4e>
    4a9c:	686a      	ldr	r2, [r5, #4]
    4a9e:	429a      	cmp	r2, r3
    4aa0:	d0f6      	beq.n	4a90 <add_to_waitq_locked+0x1c>
    4aa2:	681b      	ldr	r3, [r3, #0]
    4aa4:	2b00      	cmp	r3, #0
    4aa6:	d0f3      	beq.n	4a90 <add_to_waitq_locked+0x1c>
    4aa8:	f994 200e 	ldrsb.w	r2, [r4, #14]
    4aac:	f993 100e 	ldrsb.w	r1, [r3, #14]
    4ab0:	428a      	cmp	r2, r1
    4ab2:	d0f3      	beq.n	4a9c <add_to_waitq_locked+0x28>
    4ab4:	4291      	cmp	r1, r2
    4ab6:	ddf1      	ble.n	4a9c <add_to_waitq_locked+0x28>
    4ab8:	685a      	ldr	r2, [r3, #4]
    4aba:	e9c4 3200 	strd	r3, r2, [r4]
    4abe:	6014      	str	r4, [r2, #0]
    4ac0:	605c      	str	r4, [r3, #4]
    4ac2:	bd38      	pop	{r3, r4, r5, pc}

00004ac4 <z_ready_thread>:
    4ac4:	b510      	push	{r4, lr}
    4ac6:	f3ef 8411 	mrs	r4, BASEPRI
    4aca:	2320      	movs	r3, #32
    4acc:	f383 8812 	msr	BASEPRI_MAX, r3
    4ad0:	f3bf 8f6f 	isb	sy
    4ad4:	f7fe fb8e 	bl	31f4 <ready_thread>
    4ad8:	f384 8811 	msr	BASEPRI, r4
    4adc:	f3bf 8f6f 	isb	sy
    4ae0:	bd10      	pop	{r4, pc}

00004ae2 <z_impl_k_thread_suspend>:
    4ae2:	b510      	push	{r4, lr}
    4ae4:	4604      	mov	r4, r0
    4ae6:	3018      	adds	r0, #24
    4ae8:	f000 f85c 	bl	4ba4 <z_abort_timeout>
    4aec:	f3ef 8111 	mrs	r1, BASEPRI
    4af0:	2320      	movs	r3, #32
    4af2:	f383 8812 	msr	BASEPRI_MAX, r3
    4af6:	f3bf 8f6f 	isb	sy
    4afa:	7b62      	ldrb	r2, [r4, #13]
    4afc:	f012 0210 	ands.w	r2, r2, #16
    4b00:	d004      	beq.n	4b0c <z_impl_k_thread_suspend+0x2a>
    4b02:	f381 8811 	msr	BASEPRI, r1
    4b06:	f3bf 8f6f 	isb	sy
    4b0a:	bd10      	pop	{r4, pc}
    4b0c:	4620      	mov	r0, r4
    4b0e:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    4b12:	f7fe bbb5 	b.w	3280 <z_thread_halt>

00004b16 <z_sched_wake_thread>:
    4b16:	b538      	push	{r3, r4, r5, lr}
    4b18:	4604      	mov	r4, r0
    4b1a:	f3ef 8511 	mrs	r5, BASEPRI
    4b1e:	2320      	movs	r3, #32
    4b20:	f383 8812 	msr	BASEPRI_MAX, r3
    4b24:	f3bf 8f6f 	isb	sy
    4b28:	7b43      	ldrb	r3, [r0, #13]
    4b2a:	f013 0f28 	tst.w	r3, #40	; 0x28
    4b2e:	d10b      	bne.n	4b48 <z_sched_wake_thread+0x32>
    4b30:	6883      	ldr	r3, [r0, #8]
    4b32:	b10b      	cbz	r3, 4b38 <z_sched_wake_thread+0x22>
    4b34:	f7ff ff94 	bl	4a60 <unpend_thread_no_timeout>
    4b38:	7b63      	ldrb	r3, [r4, #13]
    4b3a:	b951      	cbnz	r1, 4b52 <z_sched_wake_thread+0x3c>
    4b3c:	f003 03fb 	and.w	r3, r3, #251	; 0xfb
    4b40:	4620      	mov	r0, r4
    4b42:	7363      	strb	r3, [r4, #13]
    4b44:	f7fe fb56 	bl	31f4 <ready_thread>
    4b48:	f385 8811 	msr	BASEPRI, r5
    4b4c:	f3bf 8f6f 	isb	sy
    4b50:	bd38      	pop	{r3, r4, r5, pc}
    4b52:	f003 03eb 	and.w	r3, r3, #235	; 0xeb
    4b56:	e7f3      	b.n	4b40 <z_sched_wake_thread+0x2a>

00004b58 <z_thread_timeout>:
    4b58:	2101      	movs	r1, #1
    4b5a:	3818      	subs	r0, #24
    4b5c:	f7ff bfdb 	b.w	4b16 <z_sched_wake_thread>

00004b60 <z_thread_abort>:
    4b60:	f3ef 8111 	mrs	r1, BASEPRI
    4b64:	2220      	movs	r2, #32
    4b66:	f382 8812 	msr	BASEPRI_MAX, r2
    4b6a:	f3bf 8f6f 	isb	sy
    4b6e:	7b02      	ldrb	r2, [r0, #12]
    4b70:	07d2      	lsls	r2, r2, #31
    4b72:	d50c      	bpl.n	4b8e <z_thread_abort+0x2e>
    4b74:	f381 8811 	msr	BASEPRI, r1
    4b78:	f3bf 8f6f 	isb	sy
    4b7c:	2300      	movs	r3, #0
    4b7e:	f383 8811 	msr	BASEPRI, r3
    4b82:	f3bf 8f6f 	isb	sy
    4b86:	2304      	movs	r3, #4
    4b88:	4618      	mov	r0, r3
    4b8a:	df02      	svc	2
    4b8c:	4770      	bx	lr
    4b8e:	7b43      	ldrb	r3, [r0, #13]
    4b90:	071b      	lsls	r3, r3, #28
    4b92:	d504      	bpl.n	4b9e <z_thread_abort+0x3e>
    4b94:	f381 8811 	msr	BASEPRI, r1
    4b98:	f3bf 8f6f 	isb	sy
    4b9c:	4770      	bx	lr
    4b9e:	2201      	movs	r2, #1
    4ba0:	f7fe bb6e 	b.w	3280 <z_thread_halt>

00004ba4 <z_abort_timeout>:
    4ba4:	b510      	push	{r4, lr}
    4ba6:	f3ef 8411 	mrs	r4, BASEPRI
    4baa:	2220      	movs	r2, #32
    4bac:	f382 8812 	msr	BASEPRI_MAX, r2
    4bb0:	f3bf 8f6f 	isb	sy
    4bb4:	6803      	ldr	r3, [r0, #0]
    4bb6:	b13b      	cbz	r3, 4bc8 <z_abort_timeout+0x24>
    4bb8:	f7fe fe4a 	bl	3850 <remove_timeout>
    4bbc:	2000      	movs	r0, #0
    4bbe:	f384 8811 	msr	BASEPRI, r4
    4bc2:	f3bf 8f6f 	isb	sy
    4bc6:	bd10      	pop	{r4, pc}
    4bc8:	f06f 0015 	mvn.w	r0, #21
    4bcc:	e7f7      	b.n	4bbe <z_abort_timeout+0x1a>

00004bce <sys_clock_tick_get_32>:
    4bce:	b508      	push	{r3, lr}
    4bd0:	f7fe ff5c 	bl	3a8c <sys_clock_tick_get>
    4bd4:	bd08      	pop	{r3, pc}

00004bd6 <memcpy>:
    4bd6:	440a      	add	r2, r1
    4bd8:	1e43      	subs	r3, r0, #1
    4bda:	4291      	cmp	r1, r2
    4bdc:	d100      	bne.n	4be0 <memcpy+0xa>
    4bde:	4770      	bx	lr
    4be0:	b510      	push	{r4, lr}
    4be2:	f811 4b01 	ldrb.w	r4, [r1], #1
    4be6:	4291      	cmp	r1, r2
    4be8:	f803 4f01 	strb.w	r4, [r3, #1]!
    4bec:	d1f9      	bne.n	4be2 <memcpy+0xc>
    4bee:	bd10      	pop	{r4, pc}

00004bf0 <memset>:
    4bf0:	4402      	add	r2, r0
    4bf2:	4603      	mov	r3, r0
    4bf4:	4293      	cmp	r3, r2
    4bf6:	d100      	bne.n	4bfa <memset+0xa>
    4bf8:	4770      	bx	lr
    4bfa:	f803 1b01 	strb.w	r1, [r3], #1
    4bfe:	e7f9      	b.n	4bf4 <memset+0x4>

00004c00 <strnlen>:
    4c00:	4602      	mov	r2, r0
    4c02:	4401      	add	r1, r0
    4c04:	b510      	push	{r4, lr}
    4c06:	428a      	cmp	r2, r1
    4c08:	4613      	mov	r3, r2
    4c0a:	d003      	beq.n	4c14 <strnlen+0x14>
    4c0c:	781c      	ldrb	r4, [r3, #0]
    4c0e:	3201      	adds	r2, #1
    4c10:	2c00      	cmp	r4, #0
    4c12:	d1f8      	bne.n	4c06 <strnlen+0x6>
    4c14:	1a18      	subs	r0, r3, r0
    4c16:	bd10      	pop	{r4, pc}

00004c18 <__ultoa_invert>:
    4c18:	b5f0      	push	{r4, r5, r6, r7, lr}
    4c1a:	f1c3 0737 	rsb	r7, r3, #55	; 0x37
    4c1e:	4604      	mov	r4, r0
    4c20:	f003 031f 	and.w	r3, r3, #31
    4c24:	4610      	mov	r0, r2
    4c26:	b2ff      	uxtb	r7, r7
    4c28:	2b08      	cmp	r3, #8
    4c2a:	b2e6      	uxtb	r6, r4
    4c2c:	d032      	beq.n	4c94 <__ultoa_invert+0x7c>
    4c2e:	2b10      	cmp	r3, #16
    4c30:	d03d      	beq.n	4cae <__ultoa_invert+0x96>
    4c32:	0865      	lsrs	r5, r4, #1
    4c34:	08a4      	lsrs	r4, r4, #2
    4c36:	ea45 75c1 	orr.w	r5, r5, r1, lsl #31
    4c3a:	ea44 7481 	orr.w	r4, r4, r1, lsl #30
    4c3e:	088a      	lsrs	r2, r1, #2
    4c40:	192d      	adds	r5, r5, r4
    4c42:	eb42 0251 	adc.w	r2, r2, r1, lsr #1
    4c46:	0929      	lsrs	r1, r5, #4
    4c48:	ea41 7102 	orr.w	r1, r1, r2, lsl #28
    4c4c:	186d      	adds	r5, r5, r1
    4c4e:	eb42 1212 	adc.w	r2, r2, r2, lsr #4
    4c52:	0a29      	lsrs	r1, r5, #8
    4c54:	ea41 6102 	orr.w	r1, r1, r2, lsl #24
    4c58:	186d      	adds	r5, r5, r1
    4c5a:	eb42 2212 	adc.w	r2, r2, r2, lsr #8
    4c5e:	0c29      	lsrs	r1, r5, #16
    4c60:	ea41 4102 	orr.w	r1, r1, r2, lsl #16
    4c64:	186d      	adds	r5, r5, r1
    4c66:	eb42 4212 	adc.w	r2, r2, r2, lsr #16
    4c6a:	18ad      	adds	r5, r5, r2
    4c6c:	f142 0200 	adc.w	r2, r2, #0
    4c70:	08ec      	lsrs	r4, r5, #3
    4c72:	ea44 7442 	orr.w	r4, r4, r2, lsl #29
    4c76:	08d1      	lsrs	r1, r2, #3
    4c78:	eb04 0284 	add.w	r2, r4, r4, lsl #2
    4c7c:	eba6 0542 	sub.w	r5, r6, r2, lsl #1
    4c80:	b2ed      	uxtb	r5, r5
    4c82:	2d09      	cmp	r5, #9
    4c84:	d90c      	bls.n	4ca0 <__ultoa_invert+0x88>
    4c86:	3401      	adds	r4, #1
    4c88:	f1a5 050a 	sub.w	r5, r5, #10
    4c8c:	f141 0100 	adc.w	r1, r1, #0
    4c90:	b2ed      	uxtb	r5, r5
    4c92:	e012      	b.n	4cba <__ultoa_invert+0xa2>
    4c94:	08e4      	lsrs	r4, r4, #3
    4c96:	f006 0507 	and.w	r5, r6, #7
    4c9a:	ea44 7441 	orr.w	r4, r4, r1, lsl #29
    4c9e:	08c9      	lsrs	r1, r1, #3
    4ca0:	3530      	adds	r5, #48	; 0x30
    4ca2:	ea54 0201 	orrs.w	r2, r4, r1
    4ca6:	f800 5b01 	strb.w	r5, [r0], #1
    4caa:	d1bd      	bne.n	4c28 <__ultoa_invert+0x10>
    4cac:	bdf0      	pop	{r4, r5, r6, r7, pc}
    4cae:	0924      	lsrs	r4, r4, #4
    4cb0:	f006 050f 	and.w	r5, r6, #15
    4cb4:	ea44 7401 	orr.w	r4, r4, r1, lsl #28
    4cb8:	0909      	lsrs	r1, r1, #4
    4cba:	2d09      	cmp	r5, #9
    4cbc:	bf84      	itt	hi
    4cbe:	19ed      	addhi	r5, r5, r7
    4cc0:	b2ed      	uxtbhi	r5, r5
    4cc2:	e7ed      	b.n	4ca0 <__ultoa_invert+0x88>

00004cc4 <__aeabi_read_tp>:
    4cc4:	4801      	ldr	r0, [pc, #4]	; (4ccc <__aeabi_read_tp+0x8>)
    4cc6:	6800      	ldr	r0, [r0, #0]
    4cc8:	4770      	bx	lr
    4cca:	0000      	.short	0x0000
    4ccc:	20000290 	.word	0x20000290
