
zephyr.elf:     file format elf32-littlearm


Disassembly of section rom_start:

00000000 <_vector_table>:
   0:	38 11 00 20 61 0a 00 00 1d 43 00 00 4d 0a 00 00     8.. a....C..M...
  10:	4d 0a 00 00 4d 0a 00 00 4d 0a 00 00 4d 0a 00 00     M...M...M...M...
	...
  2c:	6d 0b 00 00 4d 0a 00 00 00 00 00 00 2d 0b 00 00     m...M.......-...
  3c:	4d 0a 00 00                                         M...

00000040 <_irq_vector_table>:
  40:	dd 0c 00 00 dd 0c 00 00 dd 0c 00 00 dd 0c 00 00     ................
  50:	dd 0c 00 00 dd 0c 00 00 dd 0c 00 00 dd 0c 00 00     ................
  60:	dd 0c 00 00 dd 0c 00 00 dd 0c 00 00 dd 0c 00 00     ................
  70:	dd 0c 00 00 dd 0c 00 00 dd 0c 00 00 dd 0c 00 00     ................
  80:	dd 0c 00 00 dd 0c 00 00 dd 0c 00 00 dd 0c 00 00     ................
  90:	dd 0c 00 00 dd 0c 00 00 dd 0c 00 00 dd 0c 00 00     ................
  a0:	dd 0c 00 00 dd 0c 00 00 dd 0c 00 00 dd 0c 00 00     ................
  b0:	dd 0c 00 00 dd 0c 00 00 dd 0c 00 00 dd 0c 00 00     ................
  c0:	dd 0c 00 00 dd 0c 00 00 dd 0c 00 00 dd 0c 00 00     ................
  d0:	dd 0c 00 00 dd 0c 00 00 dd 0c 00 00 dd 0c 00 00     ................
  e0:	dd 0c 00 00 dd 0c 00 00 dd 0c 00 00 dd 0c 00 00     ................
  f0:	dd 0c 00 00 dd 0c 00 00 dd 0c 00 00 dd 0c 00 00     ................
 100:	dd 0c 00 00 dd 0c 00 00 dd 0c 00 00 dd 0c 00 00     ................
 110:	dd 0c 00 00 dd 0c 00 00 dd 0c 00 00 dd 0c 00 00     ................
 120:	dd 0c 00 00 dd 0c 00 00 dd 0c 00 00 dd 0c 00 00     ................
 130:	dd 0c 00 00 dd 0c 00 00 dd 0c 00 00 dd 0c 00 00     ................
 140:	dd 0c 00 00 dd 0c 00 00 dd 0c 00 00 dd 0c 00 00     ................
 150:	dd 0c 00 00                                         ....

Disassembly of section text:

00000154 <gpio_pin_toggle_dt.constprop.0.isra.0>:
     154:	4802      	ldr	r0, [pc, #8]	; (160 <gpio_pin_toggle_dt.constprop.0.isra.0+0xc>)
     156:	f04f 5180 	mov.w	r1, #268435456	; 0x10000000
     15a:	6883      	ldr	r3, [r0, #8]
     15c:	695b      	ldr	r3, [r3, #20]
     15e:	4718      	bx	r3
     160:	00004cb8 	.word	0x00004cb8

00000164 <init_fun>:
     164:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
     168:	4c81      	ldr	r4, [pc, #516]	; (370 <CONFIG_SRAM_SIZE+0x1b0>)
     16a:	4882      	ldr	r0, [pc, #520]	; (374 <CONFIG_SRAM_SIZE+0x1b4>)
     16c:	f003 fc8a 	bl	3a84 <puts>
     170:	f8d4 2100 	ldr.w	r2, [r4, #256]	; 0x100
     174:	4980      	ldr	r1, [pc, #512]	; (378 <CONFIG_SRAM_SIZE+0x1b8>)
     176:	4881      	ldr	r0, [pc, #516]	; (37c <CONFIG_SRAM_SIZE+0x1bc>)
     178:	f003 fc72 	bl	3a60 <printf>
     17c:	f8d4 2104 	ldr.w	r2, [r4, #260]	; 0x104
     180:	497f      	ldr	r1, [pc, #508]	; (380 <CONFIG_SRAM_SIZE+0x1c0>)
     182:	4880      	ldr	r0, [pc, #512]	; (384 <CONFIG_SRAM_SIZE+0x1c4>)
     184:	f003 fc6c 	bl	3a60 <printf>
     188:	f8d4 2108 	ldr.w	r2, [r4, #264]	; 0x108
     18c:	497e      	ldr	r1, [pc, #504]	; (388 <CONFIG_SRAM_SIZE+0x1c8>)
     18e:	487f      	ldr	r0, [pc, #508]	; (38c <CONFIG_SRAM_SIZE+0x1cc>)
     190:	f003 fc66 	bl	3a60 <printf>
     194:	f8d4 2180 	ldr.w	r2, [r4, #384]	; 0x180
     198:	497d      	ldr	r1, [pc, #500]	; (390 <CONFIG_SRAM_SIZE+0x1d0>)
     19a:	487e      	ldr	r0, [pc, #504]	; (394 <CONFIG_SRAM_SIZE+0x1d4>)
     19c:	f003 fc60 	bl	3a60 <printf>
     1a0:	f8d4 2184 	ldr.w	r2, [r4, #388]	; 0x184
     1a4:	497c      	ldr	r1, [pc, #496]	; (398 <CONFIG_SRAM_SIZE+0x1d8>)
     1a6:	487d      	ldr	r0, [pc, #500]	; (39c <CONFIG_SRAM_SIZE+0x1dc>)
     1a8:	f003 fc5a 	bl	3a60 <printf>
     1ac:	f8d4 2188 	ldr.w	r2, [r4, #392]	; 0x188
     1b0:	497b      	ldr	r1, [pc, #492]	; (3a0 <CONFIG_SRAM_SIZE+0x1e0>)
     1b2:	487c      	ldr	r0, [pc, #496]	; (3a4 <CONFIG_SRAM_SIZE+0x1e4>)
     1b4:	f003 fc54 	bl	3a60 <printf>
     1b8:	f8d4 2300 	ldr.w	r2, [r4, #768]	; 0x300
     1bc:	497a      	ldr	r1, [pc, #488]	; (3a8 <CONFIG_SRAM_SIZE+0x1e8>)
     1be:	487b      	ldr	r0, [pc, #492]	; (3ac <CONFIG_SRAM_SIZE+0x1ec>)
     1c0:	f003 fc4e 	bl	3a60 <printf>
     1c4:	f8d4 2304 	ldr.w	r2, [r4, #772]	; 0x304
     1c8:	4979      	ldr	r1, [pc, #484]	; (3b0 <CONFIG_SRAM_SIZE+0x1f0>)
     1ca:	487a      	ldr	r0, [pc, #488]	; (3b4 <CONFIG_SRAM_SIZE+0x1f4>)
     1cc:	f003 fc48 	bl	3a60 <printf>
     1d0:	f8d4 2308 	ldr.w	r2, [r4, #776]	; 0x308
     1d4:	4978      	ldr	r1, [pc, #480]	; (3b8 <CONFIG_SRAM_SIZE+0x1f8>)
     1d6:	4879      	ldr	r0, [pc, #484]	; (3bc <CONFIG_SRAM_SIZE+0x1fc>)
     1d8:	f003 fc42 	bl	3a60 <printf>
     1dc:	f8d4 2400 	ldr.w	r2, [r4, #1024]	; 0x400
     1e0:	4977      	ldr	r1, [pc, #476]	; (3c0 <CONFIG_SRAM_SIZE+0x200>)
     1e2:	4878      	ldr	r0, [pc, #480]	; (3c4 <CONFIG_SRAM_SIZE+0x204>)
     1e4:	f003 fc3c 	bl	3a60 <printf>
     1e8:	f8d4 2404 	ldr.w	r2, [r4, #1028]	; 0x404
     1ec:	4976      	ldr	r1, [pc, #472]	; (3c8 <CONFIG_SRAM_SIZE+0x208>)
     1ee:	4877      	ldr	r0, [pc, #476]	; (3cc <CONFIG_SRAM_SIZE+0x20c>)
     1f0:	f003 fc36 	bl	3a60 <printf>
     1f4:	f8d4 3440 	ldr.w	r3, [r4, #1088]	; 0x440
     1f8:	2100      	movs	r1, #0
     1fa:	4a75      	ldr	r2, [pc, #468]	; (3d0 <CONFIG_SRAM_SIZE+0x210>)
     1fc:	4875      	ldr	r0, [pc, #468]	; (3d4 <CONFIG_SRAM_SIZE+0x214>)
     1fe:	f003 fc2f 	bl	3a60 <printf>
     202:	2311      	movs	r3, #17
     204:	f8c4 3440 	str.w	r3, [r4, #1088]	; 0x440
     208:	f8d4 3440 	ldr.w	r3, [r4, #1088]	; 0x440
     20c:	2100      	movs	r1, #0
     20e:	4a70      	ldr	r2, [pc, #448]	; (3d0 <CONFIG_SRAM_SIZE+0x210>)
     210:	4870      	ldr	r0, [pc, #448]	; (3d4 <CONFIG_SRAM_SIZE+0x214>)
     212:	f003 fc25 	bl	3a60 <printf>
     216:	f8d4 3480 	ldr.w	r3, [r4, #1152]	; 0x480
     21a:	2100      	movs	r1, #0
     21c:	4a6e      	ldr	r2, [pc, #440]	; (3d8 <CONFIG_SRAM_SIZE+0x218>)
     21e:	486f      	ldr	r0, [pc, #444]	; (3dc <CONFIG_SRAM_SIZE+0x21c>)
     220:	f003 fc1e 	bl	3a60 <printf>
     224:	f8d4 3484 	ldr.w	r3, [r4, #1156]	; 0x484
     228:	2100      	movs	r1, #0
     22a:	4a6d      	ldr	r2, [pc, #436]	; (3e0 <CONFIG_SRAM_SIZE+0x220>)
     22c:	486d      	ldr	r0, [pc, #436]	; (3e4 <CONFIG_SRAM_SIZE+0x224>)
     22e:	f003 fc17 	bl	3a60 <printf>
     232:	f8d4 34c0 	ldr.w	r3, [r4, #1216]	; 0x4c0
     236:	2100      	movs	r1, #0
     238:	4a6b      	ldr	r2, [pc, #428]	; (3e8 <CONFIG_SRAM_SIZE+0x228>)
     23a:	486c      	ldr	r0, [pc, #432]	; (3ec <CONFIG_SRAM_SIZE+0x22c>)
     23c:	f003 fc10 	bl	3a60 <printf>
     240:	f8d4 34c4 	ldr.w	r3, [r4, #1220]	; 0x4c4
     244:	2100      	movs	r1, #0
     246:	4a6a      	ldr	r2, [pc, #424]	; (3f0 <CONFIG_SRAM_SIZE+0x230>)
     248:	486a      	ldr	r0, [pc, #424]	; (3f4 <CONFIG_SRAM_SIZE+0x234>)
     24a:	f003 fc09 	bl	3a60 <printf>
     24e:	f8d4 3500 	ldr.w	r3, [r4, #1280]	; 0x500
     252:	2100      	movs	r1, #0
     254:	4a68      	ldr	r2, [pc, #416]	; (3f8 <CONFIG_SRAM_SIZE+0x238>)
     256:	4869      	ldr	r0, [pc, #420]	; (3fc <CONFIG_SRAM_SIZE+0x23c>)
     258:	f003 fc02 	bl	3a60 <printf>
     25c:	f8d4 3508 	ldr.w	r3, [r4, #1288]	; 0x508
     260:	2101      	movs	r1, #1
     262:	4a67      	ldr	r2, [pc, #412]	; (400 <CONFIG_FLASH_SIZE>)
     264:	4865      	ldr	r0, [pc, #404]	; (3fc <CONFIG_SRAM_SIZE+0x23c>)
     266:	f003 fbfb 	bl	3a60 <printf>
     26a:	f8d4 3504 	ldr.w	r3, [r4, #1284]	; 0x504
     26e:	2100      	movs	r1, #0
     270:	4a64      	ldr	r2, [pc, #400]	; (404 <CONFIG_FLASH_SIZE+0x4>)
     272:	4865      	ldr	r0, [pc, #404]	; (408 <CONFIG_FLASH_SIZE+0x8>)
     274:	f003 fbf4 	bl	3a60 <printf>
     278:	f8d4 350c 	ldr.w	r3, [r4, #1292]	; 0x50c
     27c:	2101      	movs	r1, #1
     27e:	4a63      	ldr	r2, [pc, #396]	; (40c <CONFIG_FLASH_SIZE+0xc>)
     280:	4861      	ldr	r0, [pc, #388]	; (408 <CONFIG_FLASH_SIZE+0x8>)
     282:	f003 fbed 	bl	3a60 <printf>
     286:	f8d4 3540 	ldr.w	r3, [r4, #1344]	; 0x540
     28a:	2100      	movs	r1, #0
     28c:	4a60      	ldr	r2, [pc, #384]	; (410 <CONFIG_FLASH_SIZE+0x10>)
     28e:	4861      	ldr	r0, [pc, #388]	; (414 <CONFIG_FLASH_SIZE+0x14>)
     290:	f003 fbe6 	bl	3a60 <printf>
     294:	f8d4 3548 	ldr.w	r3, [r4, #1352]	; 0x548
     298:	2101      	movs	r1, #1
     29a:	4a5f      	ldr	r2, [pc, #380]	; (418 <CONFIG_FLASH_SIZE+0x18>)
     29c:	485d      	ldr	r0, [pc, #372]	; (414 <CONFIG_FLASH_SIZE+0x14>)
     29e:	f003 fbdf 	bl	3a60 <printf>
     2a2:	f8d4 3544 	ldr.w	r3, [r4, #1348]	; 0x544
     2a6:	2100      	movs	r1, #0
     2a8:	4a5c      	ldr	r2, [pc, #368]	; (41c <CONFIG_FLASH_SIZE+0x1c>)
     2aa:	485d      	ldr	r0, [pc, #372]	; (420 <CONFIG_FLASH_SIZE+0x20>)
     2ac:	f003 fbd8 	bl	3a60 <printf>
     2b0:	f8d4 354c 	ldr.w	r3, [r4, #1356]	; 0x54c
     2b4:	2101      	movs	r1, #1
     2b6:	4a5b      	ldr	r2, [pc, #364]	; (424 <CONFIG_FLASH_SIZE+0x24>)
     2b8:	4859      	ldr	r0, [pc, #356]	; (420 <CONFIG_FLASH_SIZE+0x20>)
     2ba:	f003 fbd1 	bl	3a60 <printf>
     2be:	2400      	movs	r4, #0
     2c0:	4d59      	ldr	r5, [pc, #356]	; (428 <CONFIG_FLASH_SIZE+0x28>)
     2c2:	00a2      	lsls	r2, r4, #2
     2c4:	f102 42a0 	add.w	r2, r2, #1342177280	; 0x50000000
     2c8:	f502 5258 	add.w	r2, r2, #13824	; 0x3600
     2cc:	4621      	mov	r1, r4
     2ce:	4628      	mov	r0, r5
     2d0:	6813      	ldr	r3, [r2, #0]
     2d2:	3401      	adds	r4, #1
     2d4:	f003 fbc4 	bl	3a60 <printf>
     2d8:	2c40      	cmp	r4, #64	; 0x40
     2da:	d1f2      	bne.n	2c2 <CONFIG_SRAM_SIZE+0x102>
     2dc:	2400      	movs	r4, #0
     2de:	4d53      	ldr	r5, [pc, #332]	; (42c <CONFIG_FLASH_SIZE+0x2c>)
     2e0:	00a2      	lsls	r2, r4, #2
     2e2:	f102 42a0 	add.w	r2, r2, #1342177280	; 0x50000000
     2e6:	f502 525c 	add.w	r2, r2, #14080	; 0x3700
     2ea:	4621      	mov	r1, r4
     2ec:	4628      	mov	r0, r5
     2ee:	6813      	ldr	r3, [r2, #0]
     2f0:	3401      	adds	r4, #1
     2f2:	f003 fbb5 	bl	3a60 <printf>
     2f6:	2c40      	cmp	r4, #64	; 0x40
     2f8:	d1f2      	bne.n	2e0 <CONFIG_SRAM_SIZE+0x120>
     2fa:	2500      	movs	r5, #0
     2fc:	4f4c      	ldr	r7, [pc, #304]	; (430 <CONFIG_FLASH_SIZE+0x30>)
     2fe:	f8df 8134 	ldr.w	r8, [pc, #308]	; 434 <CONFIG_FLASH_SIZE+0x34>
     302:	00ac      	lsls	r4, r5, #2
     304:	f104 44a0 	add.w	r4, r4, #1342177280	; 0x50000000
     308:	f504 5460 	add.w	r4, r4, #14336	; 0x3800
     30c:	4629      	mov	r1, r5
     30e:	4622      	mov	r2, r4
     310:	6823      	ldr	r3, [r4, #0]
     312:	4638      	mov	r0, r7
     314:	f003 fba4 	bl	3a60 <printf>
     318:	6826      	ldr	r6, [r4, #0]
     31a:	4629      	mov	r1, r5
     31c:	f026 0603 	bic.w	r6, r6, #3
     320:	4633      	mov	r3, r6
     322:	4622      	mov	r2, r4
     324:	4640      	mov	r0, r8
     326:	f003 fb9b 	bl	3a60 <printf>
     32a:	6026      	str	r6, [r4, #0]
     32c:	4629      	mov	r1, r5
     32e:	4622      	mov	r2, r4
     330:	4638      	mov	r0, r7
     332:	6823      	ldr	r3, [r4, #0]
     334:	3501      	adds	r5, #1
     336:	f003 fb93 	bl	3a60 <printf>
     33a:	2dff      	cmp	r5, #255	; 0xff
     33c:	d1e1      	bne.n	302 <CONFIG_SRAM_SIZE+0x142>
     33e:	4c0c      	ldr	r4, [pc, #48]	; (370 <CONFIG_SRAM_SIZE+0x1b0>)
     340:	483d      	ldr	r0, [pc, #244]	; (438 <CONFIG_FLASH_SIZE+0x38>)
     342:	f003 fb9f 	bl	3a84 <puts>
     346:	f8d4 1440 	ldr.w	r1, [r4, #1088]	; 0x440
     34a:	483c      	ldr	r0, [pc, #240]	; (43c <CONFIG_FLASH_SIZE+0x3c>)
     34c:	f003 fb88 	bl	3a60 <printf>
     350:	f8d4 1440 	ldr.w	r1, [r4, #1088]	; 0x440
     354:	483a      	ldr	r0, [pc, #232]	; (440 <CONFIG_FLASH_SIZE+0x40>)
     356:	f003 fb83 	bl	3a60 <printf>
     35a:	483a      	ldr	r0, [pc, #232]	; (444 <CONFIG_FLASH_SIZE+0x44>)
     35c:	f003 fb92 	bl	3a84 <puts>
     360:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
     364:	f44f 20a0 	mov.w	r0, #327680	; 0x50000
     368:	2100      	movs	r1, #0
     36a:	f003 b96f 	b.w	364c <z_impl_k_sleep>
     36e:	bf00      	nop
     370:	50003000 	.word	0x50003000
     374:	00005064 	.word	0x00005064
     378:	50003100 	.word	0x50003100
     37c:	00005078 	.word	0x00005078
     380:	50003104 	.word	0x50003104
     384:	00005097 	.word	0x00005097
     388:	50003108 	.word	0x50003108
     38c:	000050b8 	.word	0x000050b8
     390:	50003180 	.word	0x50003180
     394:	000050da 	.word	0x000050da
     398:	50003184 	.word	0x50003184
     39c:	000050fa 	.word	0x000050fa
     3a0:	50003188 	.word	0x50003188
     3a4:	0000511c 	.word	0x0000511c
     3a8:	50003300 	.word	0x50003300
     3ac:	0000513f 	.word	0x0000513f
     3b0:	50003304 	.word	0x50003304
     3b4:	00005153 	.word	0x00005153
     3b8:	50003308 	.word	0x50003308
     3bc:	0000516a 	.word	0x0000516a
     3c0:	50003400 	.word	0x50003400
     3c4:	00005181 	.word	0x00005181
     3c8:	50003404 	.word	0x50003404
     3cc:	00005193 	.word	0x00005193
     3d0:	50003440 	.word	0x50003440
     3d4:	000051a9 	.word	0x000051a9
     3d8:	50003480 	.word	0x50003480
     3dc:	000051ca 	.word	0x000051ca
     3e0:	50003484 	.word	0x50003484
     3e4:	000051e6 	.word	0x000051e6
     3e8:	500034c0 	.word	0x500034c0
     3ec:	00005202 	.word	0x00005202
     3f0:	500034c4 	.word	0x500034c4
     3f4:	00005222 	.word	0x00005222
     3f8:	50003500 	.word	0x50003500
     3fc:	00005242 	.word	0x00005242
     400:	50003508 	.word	0x50003508
     404:	50003504 	.word	0x50003504
     408:	00005262 	.word	0x00005262
     40c:	5000350c 	.word	0x5000350c
     410:	50003540 	.word	0x50003540
     414:	00005282 	.word	0x00005282
     418:	50003548 	.word	0x50003548
     41c:	50003544 	.word	0x50003544
     420:	000052a0 	.word	0x000052a0
     424:	5000354c 	.word	0x5000354c
     428:	000052be 	.word	0x000052be
     42c:	000052e1 	.word	0x000052e1
     430:	00005302 	.word	0x00005302
     434:	00005322 	.word	0x00005322
     438:	00005347 	.word	0x00005347
     43c:	00005361 	.word	0x00005361
     440:	0000527b 	.word	0x0000527b
     444:	00005367 	.word	0x00005367

00000448 <auxiliary_function>:
     448:	4a04      	ldr	r2, [pc, #16]	; (45c <auxiliary_function+0x14>)
     44a:	e9d2 3100 	ldrd	r3, r1, [r2]
     44e:	3301      	adds	r3, #1
     450:	f141 0100 	adc.w	r1, r1, #0
     454:	e9c2 3100 	strd	r3, r1, [r2]
     458:	4770      	bx	lr
     45a:	bf00      	nop
     45c:	200000b0 	.word	0x200000b0

00000460 <main>:
     460:	b510      	push	{r4, lr}
     462:	4c12      	ldr	r4, [pc, #72]	; (4ac <main+0x4c>)
     464:	4620      	mov	r0, r4
     466:	f004 fa64 	bl	4932 <z_impl_device_is_ready>
     46a:	b1e8      	cbz	r0, 4a8 <main+0x48>
     46c:	f7ff fe7a 	bl	164 <init_fun>
     470:	f7ff ffea 	bl	448 <auxiliary_function>
     474:	6922      	ldr	r2, [r4, #16]
     476:	68a1      	ldr	r1, [r4, #8]
     478:	6813      	ldr	r3, [r2, #0]
     47a:	4620      	mov	r0, r4
     47c:	f043 5380 	orr.w	r3, r3, #268435456	; 0x10000000
     480:	6013      	str	r3, [r2, #0]
     482:	680b      	ldr	r3, [r1, #0]
     484:	4a0a      	ldr	r2, [pc, #40]	; (4b0 <main+0x50>)
     486:	211c      	movs	r1, #28
     488:	4798      	blx	r3
     48a:	2800      	cmp	r0, #0
     48c:	db0c      	blt.n	4a8 <main+0x48>
     48e:	f7ff ffdb 	bl	448 <auxiliary_function>
     492:	f7ff fe5f 	bl	154 <gpio_pin_toggle_dt.constprop.0.isra.0>
     496:	2100      	movs	r1, #0
     498:	f44f 4000 	mov.w	r0, #32768	; 0x8000
     49c:	f003 f8d6 	bl	364c <z_impl_k_sleep>
     4a0:	f7ff fe58 	bl	154 <gpio_pin_toggle_dt.constprop.0.isra.0>
     4a4:	f7ff ffd0 	bl	448 <auxiliary_function>
     4a8:	2000      	movs	r0, #0
     4aa:	bd10      	pop	{r4, pc}
     4ac:	00004cb8 	.word	0x00004cb8
     4b0:	00060001 	.word	0x00060001

000004b4 <char_out>:
     4b4:	4b01      	ldr	r3, [pc, #4]	; (4bc <char_out+0x8>)
     4b6:	681b      	ldr	r3, [r3, #0]
     4b8:	4718      	bx	r3
     4ba:	bf00      	nop
     4bc:	20000000 	.word	0x20000000

000004c0 <__printk_hook_install>:
     4c0:	4b01      	ldr	r3, [pc, #4]	; (4c8 <__printk_hook_install+0x8>)
     4c2:	6018      	str	r0, [r3, #0]
     4c4:	4770      	bx	lr
     4c6:	bf00      	nop
     4c8:	20000000 	.word	0x20000000

000004cc <vprintk>:
     4cc:	b530      	push	{r4, r5, lr}
     4ce:	b085      	sub	sp, #20
     4d0:	4604      	mov	r4, r0
     4d2:	460d      	mov	r5, r1
     4d4:	2210      	movs	r2, #16
     4d6:	2100      	movs	r1, #0
     4d8:	4668      	mov	r0, sp
     4da:	f004 fb40 	bl	4b5e <memset>
     4de:	2302      	movs	r3, #2
     4e0:	f88d 3002 	strb.w	r3, [sp, #2]
     4e4:	4b04      	ldr	r3, [pc, #16]	; (4f8 <vprintk+0x2c>)
     4e6:	462a      	mov	r2, r5
     4e8:	4621      	mov	r1, r4
     4ea:	4668      	mov	r0, sp
     4ec:	9301      	str	r3, [sp, #4]
     4ee:	f003 fae9 	bl	3ac4 <__l_vfprintf>
     4f2:	b005      	add	sp, #20
     4f4:	bd30      	pop	{r4, r5, pc}
     4f6:	bf00      	nop
     4f8:	000004b5 	.word	0x000004b5

000004fc <z_thread_entry>:
     4fc:	b580      	push	{r7, lr}
     4fe:	4605      	mov	r5, r0
     500:	460e      	mov	r6, r1
     502:	4617      	mov	r7, r2
     504:	4698      	mov	r8, r3
     506:	f003 f8bf 	bl	3688 <z_impl_k_sched_current_thread_query>
     50a:	4603      	mov	r3, r0
     50c:	f004 fb92 	bl	4c34 <__aeabi_read_tp>
     510:	4604      	mov	r4, r0
     512:	f8df 9018 	ldr.w	r9, [pc, #24]	; 52c <z_thread_entry+0x30>
     516:	4642      	mov	r2, r8
     518:	f849 3000 	str.w	r3, [r9, r0]
     51c:	4639      	mov	r1, r7
     51e:	4630      	mov	r0, r6
     520:	47a8      	blx	r5
     522:	f854 0009 	ldr.w	r0, [r4, r9]
     526:	f000 fab3 	bl	a90 <z_impl_k_thread_abort>
     52a:	bf00      	nop
     52c:	00000008 	.word	0x00000008

00000530 <process_event>:
     530:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
     534:	8b05      	ldrh	r5, [r0, #24]
     536:	4604      	mov	r4, r0
     538:	0728      	lsls	r0, r5, #28
     53a:	4690      	mov	r8, r2
     53c:	d411      	bmi.n	562 <process_event+0x32>
     53e:	2902      	cmp	r1, #2
     540:	f005 0507 	and.w	r5, r5, #7
     544:	f040 80cc 	bne.w	6e0 <process_event+0x1b0>
     548:	4620      	mov	r0, r4
     54a:	f003 fe05 	bl	4158 <process_recheck>
     54e:	b178      	cbz	r0, 570 <process_event+0x40>
     550:	3801      	subs	r0, #1
     552:	8b21      	ldrh	r1, [r4, #24]
     554:	2804      	cmp	r0, #4
     556:	d811      	bhi.n	57c <process_event+0x4c>
     558:	e8df f000 	tbb	[pc, r0]
     55c:	856d10c2 	.word	0x856d10c2
     560:	95          	.byte	0x95
     561:	00          	.byte	0x00
     562:	2901      	cmp	r1, #1
     564:	bf0c      	ite	eq
     566:	f045 0510 	orreq.w	r5, r5, #16
     56a:	f045 0520 	orrne.w	r5, r5, #32
     56e:	8325      	strh	r5, [r4, #24]
     570:	f388 8811 	msr	BASEPRI, r8
     574:	f3bf 8f6f 	isb	sy
     578:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
     57c:	f001 0a07 	and.w	sl, r1, #7
     580:	45aa      	cmp	sl, r5
     582:	f000 80a5 	beq.w	6d0 <process_event+0x1a0>
     586:	2700      	movs	r7, #0
     588:	46b9      	mov	r9, r7
     58a:	463e      	mov	r6, r7
     58c:	68a3      	ldr	r3, [r4, #8]
     58e:	2b00      	cmp	r3, #0
     590:	f000 80bc 	beq.w	70c <process_event+0x1dc>
     594:	f041 0108 	orr.w	r1, r1, #8
     598:	8321      	strh	r1, [r4, #24]
     59a:	f388 8811 	msr	BASEPRI, r8
     59e:	f3bf 8f6f 	isb	sy
     5a2:	68a1      	ldr	r1, [r4, #8]
     5a4:	2900      	cmp	r1, #0
     5a6:	f000 80ba 	beq.w	71e <process_event+0x1ee>
     5aa:	680d      	ldr	r5, [r1, #0]
     5ac:	2900      	cmp	r1, #0
     5ae:	f000 80b6 	beq.w	71e <process_event+0x1ee>
     5b2:	4633      	mov	r3, r6
     5b4:	4652      	mov	r2, sl
     5b6:	4620      	mov	r0, r4
     5b8:	f8d1 8004 	ldr.w	r8, [r1, #4]
     5bc:	47c0      	blx	r8
     5be:	2d00      	cmp	r5, #0
     5c0:	d076      	beq.n	6b0 <process_event+0x180>
     5c2:	682b      	ldr	r3, [r5, #0]
     5c4:	4629      	mov	r1, r5
     5c6:	461d      	mov	r5, r3
     5c8:	e7f0      	b.n	5ac <process_event+0x7c>
     5ca:	f001 0307 	and.w	r3, r1, #7
     5ce:	1f5a      	subs	r2, r3, #5
     5d0:	2a01      	cmp	r2, #1
     5d2:	d81b      	bhi.n	60c <process_event+0xdc>
     5d4:	2200      	movs	r2, #0
     5d6:	f021 0107 	bic.w	r1, r1, #7
     5da:	2b06      	cmp	r3, #6
     5dc:	6827      	ldr	r7, [r4, #0]
     5de:	b289      	uxth	r1, r1
     5e0:	e9c4 2200 	strd	r2, r2, [r4]
     5e4:	d109      	bne.n	5fa <process_event+0xca>
     5e6:	463b      	mov	r3, r7
     5e8:	e003      	b.n	5f2 <process_event+0xc2>
     5ea:	8b62      	ldrh	r2, [r4, #26]
     5ec:	3201      	adds	r2, #1
     5ee:	8362      	strh	r2, [r4, #26]
     5f0:	681b      	ldr	r3, [r3, #0]
     5f2:	2b00      	cmp	r3, #0
     5f4:	d1f9      	bne.n	5ea <process_event+0xba>
     5f6:	f041 0102 	orr.w	r1, r1, #2
     5fa:	4620      	mov	r0, r4
     5fc:	8321      	strh	r1, [r4, #24]
     5fe:	f003 fdab 	bl	4158 <process_recheck>
     602:	2800      	cmp	r0, #0
     604:	d07a      	beq.n	6fc <process_event+0x1cc>
     606:	f041 0120 	orr.w	r1, r1, #32
     60a:	e076      	b.n	6fa <process_event+0x1ca>
     60c:	2b04      	cmp	r3, #4
     60e:	d10a      	bne.n	626 <process_event+0xf6>
     610:	f021 0107 	bic.w	r1, r1, #7
     614:	b289      	uxth	r1, r1
     616:	4620      	mov	r0, r4
     618:	8321      	strh	r1, [r4, #24]
     61a:	f003 fd9d 	bl	4158 <process_recheck>
     61e:	b110      	cbz	r0, 626 <process_event+0xf6>
     620:	f041 0120 	orr.w	r1, r1, #32
     624:	8321      	strh	r1, [r4, #24]
     626:	8b21      	ldrh	r1, [r4, #24]
     628:	f001 0a07 	and.w	sl, r1, #7
     62c:	45aa      	cmp	sl, r5
     62e:	d04f      	beq.n	6d0 <process_event+0x1a0>
     630:	2700      	movs	r7, #0
     632:	46b9      	mov	r9, r7
     634:	e7aa      	b.n	58c <process_event+0x5c>
     636:	6923      	ldr	r3, [r4, #16]
     638:	f021 0107 	bic.w	r1, r1, #7
     63c:	f041 0106 	orr.w	r1, r1, #6
     640:	2d06      	cmp	r5, #6
     642:	f8d3 9000 	ldr.w	r9, [r3]
     646:	8321      	strh	r1, [r4, #24]
     648:	d12d      	bne.n	6a6 <process_event+0x176>
     64a:	f1b9 0f00 	cmp.w	r9, #0
     64e:	d03f      	beq.n	6d0 <process_event+0x1a0>
     650:	f041 0108 	orr.w	r1, r1, #8
     654:	8321      	strh	r1, [r4, #24]
     656:	f388 8811 	msr	BASEPRI, r8
     65a:	f3bf 8f6f 	isb	sy
     65e:	4620      	mov	r0, r4
     660:	4939      	ldr	r1, [pc, #228]	; (748 <process_event+0x218>)
     662:	47c8      	blx	r9
     664:	e029      	b.n	6ba <process_event+0x18a>
     666:	f021 0107 	bic.w	r1, r1, #7
     66a:	6923      	ldr	r3, [r4, #16]
     66c:	f041 0104 	orr.w	r1, r1, #4
     670:	b289      	uxth	r1, r1
     672:	2d04      	cmp	r5, #4
     674:	f8d3 9004 	ldr.w	r9, [r3, #4]
     678:	8321      	strh	r1, [r4, #24]
     67a:	d0e6      	beq.n	64a <process_event+0x11a>
     67c:	2700      	movs	r7, #0
     67e:	f04f 0a04 	mov.w	sl, #4
     682:	463e      	mov	r6, r7
     684:	e782      	b.n	58c <process_event+0x5c>
     686:	f021 0107 	bic.w	r1, r1, #7
     68a:	6923      	ldr	r3, [r4, #16]
     68c:	f041 0105 	orr.w	r1, r1, #5
     690:	b289      	uxth	r1, r1
     692:	2d05      	cmp	r5, #5
     694:	f8d3 9008 	ldr.w	r9, [r3, #8]
     698:	8321      	strh	r1, [r4, #24]
     69a:	d0d6      	beq.n	64a <process_event+0x11a>
     69c:	2700      	movs	r7, #0
     69e:	f04f 0a05 	mov.w	sl, #5
     6a2:	463e      	mov	r6, r7
     6a4:	e772      	b.n	58c <process_event+0x5c>
     6a6:	2700      	movs	r7, #0
     6a8:	f04f 0a06 	mov.w	sl, #6
     6ac:	463e      	mov	r6, r7
     6ae:	e76d      	b.n	58c <process_event+0x5c>
     6b0:	462b      	mov	r3, r5
     6b2:	e787      	b.n	5c4 <process_event+0x94>
     6b4:	f1b9 0f00 	cmp.w	r9, #0
     6b8:	d1d1      	bne.n	65e <process_event+0x12e>
     6ba:	f3ef 8811 	mrs	r8, BASEPRI
     6be:	2320      	movs	r3, #32
     6c0:	f383 8812 	msr	BASEPRI_MAX, r3
     6c4:	f3bf 8f6f 	isb	sy
     6c8:	8b23      	ldrh	r3, [r4, #24]
     6ca:	f023 0308 	bic.w	r3, r3, #8
     6ce:	8323      	strh	r3, [r4, #24]
     6d0:	8b25      	ldrh	r5, [r4, #24]
     6d2:	06ea      	lsls	r2, r5, #27
     6d4:	d52e      	bpl.n	734 <process_event+0x204>
     6d6:	f025 0310 	bic.w	r3, r5, #16
     6da:	8323      	strh	r3, [r4, #24]
     6dc:	f005 0507 	and.w	r5, r5, #7
     6e0:	6966      	ldr	r6, [r4, #20]
     6e2:	8b21      	ldrh	r1, [r4, #24]
     6e4:	2e00      	cmp	r6, #0
     6e6:	f6bf af70 	bge.w	5ca <process_event+0x9a>
     6ea:	2300      	movs	r3, #0
     6ec:	6827      	ldr	r7, [r4, #0]
     6ee:	e9c4 3300 	strd	r3, r3, [r4]
     6f2:	f021 0107 	bic.w	r1, r1, #7
     6f6:	f041 0101 	orr.w	r1, r1, #1
     6fa:	8321      	strh	r1, [r4, #24]
     6fc:	8b21      	ldrh	r1, [r4, #24]
     6fe:	f04f 0900 	mov.w	r9, #0
     702:	f001 0a07 	and.w	sl, r1, #7
     706:	45aa      	cmp	sl, r5
     708:	f47f af40 	bne.w	58c <process_event+0x5c>
     70c:	2f00      	cmp	r7, #0
     70e:	d09c      	beq.n	64a <process_event+0x11a>
     710:	f041 0108 	orr.w	r1, r1, #8
     714:	8321      	strh	r1, [r4, #24]
     716:	f388 8811 	msr	BASEPRI, r8
     71a:	f3bf 8f6f 	isb	sy
     71e:	2f00      	cmp	r7, #0
     720:	d0c8      	beq.n	6b4 <process_event+0x184>
     722:	683d      	ldr	r5, [r7, #0]
     724:	4639      	mov	r1, r7
     726:	4633      	mov	r3, r6
     728:	4652      	mov	r2, sl
     72a:	4620      	mov	r0, r4
     72c:	f003 fd40 	bl	41b0 <notify_one>
     730:	462f      	mov	r7, r5
     732:	e7f4      	b.n	71e <process_event+0x1ee>
     734:	06ab      	lsls	r3, r5, #26
     736:	f57f af1b 	bpl.w	570 <process_event+0x40>
     73a:	f025 0320 	bic.w	r3, r5, #32
     73e:	8323      	strh	r3, [r4, #24]
     740:	f005 0507 	and.w	r5, r5, #7
     744:	e700      	b.n	548 <process_event+0x18>
     746:	bf00      	nop
     748:	000041dd 	.word	0x000041dd

0000074c <mem_attr_get_regions>:
     74c:	4b01      	ldr	r3, [pc, #4]	; (754 <mem_attr_get_regions+0x8>)
     74e:	6003      	str	r3, [r0, #0]
     750:	2000      	movs	r0, #0
     752:	4770      	bx	lr
     754:	00004f18 	.word	0x00004f18

00000758 <z_SysNmiOnReset>:
     758:	bf30      	wfi
     75a:	f7ff bffd 	b.w	758 <z_SysNmiOnReset>
     75e:	bf00      	nop

00000760 <arch_tls_stack_setup>:
     760:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
     764:	4605      	mov	r5, r0
     766:	4e0b      	ldr	r6, [pc, #44]	; (794 <arch_tls_stack_setup+0x34>)
     768:	f8df 802c 	ldr.w	r8, [pc, #44]	; 798 <arch_tls_stack_setup+0x38>
     76c:	4632      	mov	r2, r6
     76e:	eb06 0708 	add.w	r7, r6, r8
     772:	1bcc      	subs	r4, r1, r7
     774:	4620      	mov	r0, r4
     776:	4909      	ldr	r1, [pc, #36]	; (79c <arch_tls_stack_setup+0x3c>)
     778:	f004 f9e4 	bl	4b44 <memcpy>
     77c:	19a0      	adds	r0, r4, r6
     77e:	4642      	mov	r2, r8
     780:	2100      	movs	r1, #0
     782:	3c08      	subs	r4, #8
     784:	f004 f9eb 	bl	4b5e <memset>
     788:	672c      	str	r4, [r5, #112]	; 0x70
     78a:	f107 0008 	add.w	r0, r7, #8
     78e:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
     792:	bf00      	nop
     794:	00000000 	.word	0x00000000
     798:	00000004 	.word	0x00000004
     79c:	00004f08 	.word	0x00004f08

000007a0 <z_arm_exc_exit>:
     7a0:	4a07      	ldr	r2, [pc, #28]	; (7c0 <z_arm_exc_exit+0x20>)
     7a2:	6893      	ldr	r3, [r2, #8]
     7a4:	f993 100e 	ldrsb.w	r1, [r3, #14]
     7a8:	2900      	cmp	r1, #0
     7aa:	db07      	blt.n	7bc <z_arm_exc_exit+0x1c>
     7ac:	6952      	ldr	r2, [r2, #20]
     7ae:	4293      	cmp	r3, r2
     7b0:	bf1f      	itttt	ne
     7b2:	4a04      	ldrne	r2, [pc, #16]	; (7c4 <z_arm_exc_exit+0x24>)
     7b4:	6853      	ldrne	r3, [r2, #4]
     7b6:	f043 5380 	orrne.w	r3, r3, #268435456	; 0x10000000
     7ba:	6053      	strne	r3, [r2, #4]
     7bc:	4770      	bx	lr
     7be:	bf00      	nop
     7c0:	200003c0 	.word	0x200003c0
     7c4:	e000ed00 	.word	0xe000ed00

000007c8 <usage_fault.constprop.0>:
     7c8:	4b15      	ldr	r3, [pc, #84]	; (820 <CONFIG_ISR_STACK_SIZE+0x20>)
     7ca:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     7cc:	f012 7f00 	tst.w	r2, #33554432	; 0x2000000
     7d0:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     7d2:	bf14      	ite	ne
     7d4:	201e      	movne	r0, #30
     7d6:	201d      	moveq	r0, #29
     7d8:	f012 7f80 	tst.w	r2, #16777216	; 0x1000000
     7dc:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     7de:	bf18      	it	ne
     7e0:	201f      	movne	r0, #31
     7e2:	f412 1f80 	tst.w	r2, #1048576	; 0x100000
     7e6:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     7e8:	bf18      	it	ne
     7ea:	2002      	movne	r0, #2
     7ec:	f412 2f00 	tst.w	r2, #524288	; 0x80000
     7f0:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     7f2:	bf18      	it	ne
     7f4:	2021      	movne	r0, #33	; 0x21
     7f6:	f412 2f80 	tst.w	r2, #262144	; 0x40000
     7fa:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     7fc:	bf18      	it	ne
     7fe:	2022      	movne	r0, #34	; 0x22
     800:	f412 3f00 	tst.w	r2, #131072	; 0x20000
     804:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     806:	bf18      	it	ne
     808:	2023      	movne	r0, #35	; 0x23
     80a:	f412 3f80 	tst.w	r2, #65536	; 0x10000
     80e:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     810:	bf18      	it	ne
     812:	2024      	movne	r0, #36	; 0x24
     814:	ea6f 4202 	mvn.w	r2, r2, lsl #16
     818:	ea6f 4212 	mvn.w	r2, r2, lsr #16
     81c:	629a      	str	r2, [r3, #40]	; 0x28
     81e:	4770      	bx	lr
     820:	e000ed00 	.word	0xe000ed00

00000824 <bus_fault.constprop.0>:
     824:	b510      	push	{r4, lr}
     826:	4b19      	ldr	r3, [pc, #100]	; (88c <bus_fault.constprop.0+0x68>)
     828:	4602      	mov	r2, r0
     82a:	6a98      	ldr	r0, [r3, #40]	; 0x28
     82c:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     82e:	f410 5f80 	tst.w	r0, #4096	; 0x1000
     832:	bf14      	ite	ne
     834:	2017      	movne	r0, #23
     836:	2016      	moveq	r0, #22
     838:	f414 6f00 	tst.w	r4, #2048	; 0x800
     83c:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     83e:	bf18      	it	ne
     840:	2018      	movne	r0, #24
     842:	05a4      	lsls	r4, r4, #22
     844:	d509      	bpl.n	85a <bus_fault.constprop.0+0x36>
     846:	6b98      	ldr	r0, [r3, #56]	; 0x38
     848:	6a98      	ldr	r0, [r3, #40]	; 0x28
     84a:	0400      	lsls	r0, r0, #16
     84c:	d504      	bpl.n	858 <bus_fault.constprop.0+0x34>
     84e:	b11a      	cbz	r2, 858 <bus_fault.constprop.0+0x34>
     850:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     852:	f422 4200 	bic.w	r2, r2, #32768	; 0x8000
     856:	629a      	str	r2, [r3, #40]	; 0x28
     858:	2019      	movs	r0, #25
     85a:	4b0c      	ldr	r3, [pc, #48]	; (88c <bus_fault.constprop.0+0x68>)
     85c:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     85e:	f412 6f80 	tst.w	r2, #1024	; 0x400
     862:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     864:	bf18      	it	ne
     866:	201a      	movne	r0, #26
     868:	05d2      	lsls	r2, r2, #23
     86a:	d40c      	bmi.n	886 <bus_fault.constprop.0+0x62>
     86c:	6a9b      	ldr	r3, [r3, #40]	; 0x28
     86e:	f413 5f00 	tst.w	r3, #8192	; 0x2000
     872:	bf18      	it	ne
     874:	201c      	movne	r0, #28
     876:	4a05      	ldr	r2, [pc, #20]	; (88c <bus_fault.constprop.0+0x68>)
     878:	6a93      	ldr	r3, [r2, #40]	; 0x28
     87a:	f443 437f 	orr.w	r3, r3, #65280	; 0xff00
     87e:	6293      	str	r3, [r2, #40]	; 0x28
     880:	2300      	movs	r3, #0
     882:	700b      	strb	r3, [r1, #0]
     884:	bd10      	pop	{r4, pc}
     886:	201b      	movs	r0, #27
     888:	e7f5      	b.n	876 <bus_fault.constprop.0+0x52>
     88a:	bf00      	nop
     88c:	e000ed00 	.word	0xe000ed00

00000890 <mem_manage_fault.constprop.0>:
     890:	b510      	push	{r4, lr}
     892:	4b1c      	ldr	r3, [pc, #112]	; (904 <mem_manage_fault.constprop.0+0x74>)
     894:	4602      	mov	r2, r0
     896:	6a98      	ldr	r0, [r3, #40]	; 0x28
     898:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     89a:	f010 0f10 	tst.w	r0, #16
     89e:	bf14      	ite	ne
     8a0:	2011      	movne	r0, #17
     8a2:	2010      	moveq	r0, #16
     8a4:	f014 0f08 	tst.w	r4, #8
     8a8:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     8aa:	bf18      	it	ne
     8ac:	2012      	movne	r0, #18
     8ae:	07a4      	lsls	r4, r4, #30
     8b0:	d509      	bpl.n	8c6 <mem_manage_fault.constprop.0+0x36>
     8b2:	6b58      	ldr	r0, [r3, #52]	; 0x34
     8b4:	6a98      	ldr	r0, [r3, #40]	; 0x28
     8b6:	0600      	lsls	r0, r0, #24
     8b8:	d504      	bpl.n	8c4 <mem_manage_fault.constprop.0+0x34>
     8ba:	b11a      	cbz	r2, 8c4 <mem_manage_fault.constprop.0+0x34>
     8bc:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     8be:	f022 0280 	bic.w	r2, r2, #128	; 0x80
     8c2:	629a      	str	r2, [r3, #40]	; 0x28
     8c4:	2013      	movs	r0, #19
     8c6:	4b0f      	ldr	r3, [pc, #60]	; (904 <mem_manage_fault.constprop.0+0x74>)
     8c8:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     8ca:	f012 0f01 	tst.w	r2, #1
     8ce:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     8d0:	bf18      	it	ne
     8d2:	2014      	movne	r0, #20
     8d4:	f012 0f20 	tst.w	r2, #32
     8d8:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     8da:	bf18      	it	ne
     8dc:	2015      	movne	r0, #21
     8de:	06d4      	lsls	r4, r2, #27
     8e0:	bf58      	it	pl
     8e2:	6a9b      	ldrpl	r3, [r3, #40]	; 0x28
     8e4:	4b07      	ldr	r3, [pc, #28]	; (904 <mem_manage_fault.constprop.0+0x74>)
     8e6:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     8e8:	0692      	lsls	r2, r2, #26
     8ea:	bf42      	ittt	mi
     8ec:	6a5a      	ldrmi	r2, [r3, #36]	; 0x24
     8ee:	f422 5200 	bicmi.w	r2, r2, #8192	; 0x2000
     8f2:	625a      	strmi	r2, [r3, #36]	; 0x24
     8f4:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     8f6:	f042 02ff 	orr.w	r2, r2, #255	; 0xff
     8fa:	629a      	str	r2, [r3, #40]	; 0x28
     8fc:	2300      	movs	r3, #0
     8fe:	700b      	strb	r3, [r1, #0]
     900:	bd10      	pop	{r4, pc}
     902:	bf00      	nop
     904:	e000ed00 	.word	0xe000ed00

00000908 <z_arm_fault>:
     908:	b5f0      	push	{r4, r5, r6, r7, lr}
     90a:	4b47      	ldr	r3, [pc, #284]	; (a28 <z_arm_fault+0x120>)
     90c:	4604      	mov	r4, r0
     90e:	685b      	ldr	r3, [r3, #4]
     910:	2500      	movs	r5, #0
     912:	b08b      	sub	sp, #44	; 0x2c
     914:	f3c3 0308 	ubfx	r3, r3, #0, #9
     918:	f385 8811 	msr	BASEPRI, r5
     91c:	f3bf 8f6f 	isb	sy
     920:	f002 407f 	and.w	r0, r2, #4278190080	; 0xff000000
     924:	f1b0 4f7f 	cmp.w	r0, #4278190080	; 0xff000000
     928:	d111      	bne.n	94e <z_arm_fault+0x46>
     92a:	f002 000c 	and.w	r0, r2, #12
     92e:	2808      	cmp	r0, #8
     930:	d00d      	beq.n	94e <z_arm_fault+0x46>
     932:	0710      	lsls	r0, r2, #28
     934:	bf4c      	ite	mi
     936:	460c      	movmi	r4, r1
     938:	2501      	movpl	r5, #1
     93a:	2200      	movs	r2, #0
     93c:	3b03      	subs	r3, #3
     93e:	f88d 2007 	strb.w	r2, [sp, #7]
     942:	2b03      	cmp	r3, #3
     944:	d805      	bhi.n	952 <z_arm_fault+0x4a>
     946:	e8df f003 	tbb	[pc, r3]
     94a:	6224      	.short	0x6224
     94c:	5f66      	.short	0x5f66
     94e:	462c      	mov	r4, r5
     950:	e7f3      	b.n	93a <z_arm_fault+0x32>
     952:	2300      	movs	r3, #0
     954:	f89d 2007 	ldrb.w	r2, [sp, #7]
     958:	b9ca      	cbnz	r2, 98e <z_arm_fault+0x86>
     95a:	ae02      	add	r6, sp, #8
     95c:	f104 0720 	add.w	r7, r4, #32
     960:	4632      	mov	r2, r6
     962:	6820      	ldr	r0, [r4, #0]
     964:	6861      	ldr	r1, [r4, #4]
     966:	3408      	adds	r4, #8
     968:	c203      	stmia	r2!, {r0, r1}
     96a:	42bc      	cmp	r4, r7
     96c:	4616      	mov	r6, r2
     96e:	d1f7      	bne.n	960 <z_arm_fault+0x58>
     970:	9a09      	ldr	r2, [sp, #36]	; 0x24
     972:	2d00      	cmp	r5, #0
     974:	d053      	beq.n	a1e <z_arm_fault+0x116>
     976:	f3c2 0108 	ubfx	r1, r2, #0, #9
     97a:	b921      	cbnz	r1, 986 <z_arm_fault+0x7e>
     97c:	ea6f 2252 	mvn.w	r2, r2, lsr #9
     980:	ea6f 2242 	mvn.w	r2, r2, lsl #9
     984:	9209      	str	r2, [sp, #36]	; 0x24
     986:	4618      	mov	r0, r3
     988:	a902      	add	r1, sp, #8
     98a:	f003 fcbd 	bl	4308 <z_arm_fatal_error>
     98e:	b00b      	add	sp, #44	; 0x2c
     990:	bdf0      	pop	{r4, r5, r6, r7, pc}
     992:	4b25      	ldr	r3, [pc, #148]	; (a28 <z_arm_fault+0x120>)
     994:	6ada      	ldr	r2, [r3, #44]	; 0x2c
     996:	0791      	lsls	r1, r2, #30
     998:	d4db      	bmi.n	952 <z_arm_fault+0x4a>
     99a:	6ada      	ldr	r2, [r3, #44]	; 0x2c
     99c:	2a00      	cmp	r2, #0
     99e:	dbd8      	blt.n	952 <z_arm_fault+0x4a>
     9a0:	6ada      	ldr	r2, [r3, #44]	; 0x2c
     9a2:	0052      	lsls	r2, r2, #1
     9a4:	d5d5      	bpl.n	952 <z_arm_fault+0x4a>
     9a6:	695a      	ldr	r2, [r3, #20]
     9a8:	69a1      	ldr	r1, [r4, #24]
     9aa:	f442 7280 	orr.w	r2, r2, #256	; 0x100
     9ae:	615a      	str	r2, [r3, #20]
     9b0:	f3bf 8f4f 	dsb	sy
     9b4:	f3bf 8f6f 	isb	sy
     9b8:	695a      	ldr	r2, [r3, #20]
     9ba:	f831 1c02 	ldrh.w	r1, [r1, #-2]
     9be:	f422 7280 	bic.w	r2, r2, #256	; 0x100
     9c2:	615a      	str	r2, [r3, #20]
     9c4:	f3bf 8f4f 	dsb	sy
     9c8:	f3bf 8f6f 	isb	sy
     9cc:	f64d 7202 	movw	r2, #57090	; 0xdf02
     9d0:	4291      	cmp	r1, r2
     9d2:	d009      	beq.n	9e8 <z_arm_fault+0xe0>
     9d4:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     9d6:	b2d2      	uxtb	r2, r2
     9d8:	b142      	cbz	r2, 9ec <z_arm_fault+0xe4>
     9da:	2001      	movs	r0, #1
     9dc:	f10d 0107 	add.w	r1, sp, #7
     9e0:	f7ff ff56 	bl	890 <mem_manage_fault.constprop.0>
     9e4:	4603      	mov	r3, r0
     9e6:	e7b5      	b.n	954 <z_arm_fault+0x4c>
     9e8:	6823      	ldr	r3, [r4, #0]
     9ea:	e7b3      	b.n	954 <z_arm_fault+0x4c>
     9ec:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     9ee:	f412 4f7f 	tst.w	r2, #65280	; 0xff00
     9f2:	d005      	beq.n	a00 <z_arm_fault+0xf8>
     9f4:	2001      	movs	r0, #1
     9f6:	f10d 0107 	add.w	r1, sp, #7
     9fa:	f7ff ff13 	bl	824 <bus_fault.constprop.0>
     9fe:	e7f1      	b.n	9e4 <z_arm_fault+0xdc>
     a00:	6a9b      	ldr	r3, [r3, #40]	; 0x28
     a02:	f5b3 3f80 	cmp.w	r3, #65536	; 0x10000
     a06:	d3a4      	bcc.n	952 <z_arm_fault+0x4a>
     a08:	f7ff fede 	bl	7c8 <usage_fault.constprop.0>
     a0c:	e7ea      	b.n	9e4 <z_arm_fault+0xdc>
     a0e:	2000      	movs	r0, #0
     a10:	f10d 0107 	add.w	r1, sp, #7
     a14:	e7e4      	b.n	9e0 <z_arm_fault+0xd8>
     a16:	2000      	movs	r0, #0
     a18:	f10d 0107 	add.w	r1, sp, #7
     a1c:	e7ed      	b.n	9fa <z_arm_fault+0xf2>
     a1e:	f422 72ff 	bic.w	r2, r2, #510	; 0x1fe
     a22:	f022 0201 	bic.w	r2, r2, #1
     a26:	e7ad      	b.n	984 <z_arm_fault+0x7c>
     a28:	e000ed00 	.word	0xe000ed00

00000a2c <z_arm_fault_init>:
     a2c:	4b06      	ldr	r3, [pc, #24]	; (a48 <z_arm_fault_init+0x1c>)
     a2e:	695a      	ldr	r2, [r3, #20]
     a30:	f042 0210 	orr.w	r2, r2, #16
     a34:	615a      	str	r2, [r3, #20]
     a36:	695a      	ldr	r2, [r3, #20]
     a38:	f442 6280 	orr.w	r2, r2, #1024	; 0x400
     a3c:	615a      	str	r2, [r3, #20]
     a3e:	695a      	ldr	r2, [r3, #20]
     a40:	f022 0208 	bic.w	r2, r2, #8
     a44:	615a      	str	r2, [r3, #20]
     a46:	4770      	bx	lr
     a48:	e000ed00 	.word	0xe000ed00

00000a4c <z_arm_bus_fault>:
     a4c:	f3ef 8008 	mrs	r0, MSP
     a50:	f3ef 8109 	mrs	r1, PSP
     a54:	b501      	push	{r0, lr}
     a56:	4672      	mov	r2, lr
     a58:	f7ff ff56 	bl	908 <z_arm_fault>
     a5c:	bd01      	pop	{r0, pc}
     a5e:	bf00      	nop

00000a60 <__start>:
     a60:	f001 fb90 	bl	2184 <SystemInit>
     a64:	2020      	movs	r0, #32
     a66:	f380 8811 	msr	BASEPRI, r0
     a6a:	4808      	ldr	r0, [pc, #32]	; (a8c <__start+0x2c>)
     a6c:	f44f 6100 	mov.w	r1, #2048	; 0x800
     a70:	1840      	adds	r0, r0, r1
     a72:	f380 8809 	msr	PSP, r0
     a76:	f3ef 8014 	mrs	r0, CONTROL
     a7a:	2102      	movs	r1, #2
     a7c:	4308      	orrs	r0, r1
     a7e:	f380 8814 	msr	CONTROL, r0
     a82:	f3bf 8f6f 	isb	sy
     a86:	f000 f8b3 	bl	bf0 <z_prep_c>
     a8a:	0000      	.short	0x0000
     a8c:	200003f8 	.word	0x200003f8

00000a90 <z_impl_k_thread_abort>:
     a90:	4b08      	ldr	r3, [pc, #32]	; (ab4 <z_impl_k_thread_abort+0x24>)
     a92:	689b      	ldr	r3, [r3, #8]
     a94:	4283      	cmp	r3, r0
     a96:	d10b      	bne.n	ab0 <z_impl_k_thread_abort+0x20>
     a98:	f3ef 8305 	mrs	r3, IPSR
     a9c:	b143      	cbz	r3, ab0 <z_impl_k_thread_abort+0x20>
     a9e:	4b06      	ldr	r3, [pc, #24]	; (ab8 <z_impl_k_thread_abort+0x28>)
     aa0:	685a      	ldr	r2, [r3, #4]
     aa2:	f042 5280 	orr.w	r2, r2, #268435456	; 0x10000000
     aa6:	605a      	str	r2, [r3, #4]
     aa8:	6a5a      	ldr	r2, [r3, #36]	; 0x24
     aaa:	f422 4200 	bic.w	r2, r2, #32768	; 0x8000
     aae:	625a      	str	r2, [r3, #36]	; 0x24
     ab0:	f004 b80d 	b.w	4ace <z_thread_abort>
     ab4:	200003c0 	.word	0x200003c0
     ab8:	e000ed00 	.word	0xe000ed00

00000abc <arch_swap>:
     abc:	f06f 010a 	mvn.w	r1, #10
     ac0:	4a08      	ldr	r2, [pc, #32]	; (ae4 <arch_swap+0x28>)
     ac2:	6893      	ldr	r3, [r2, #8]
     ac4:	6799      	str	r1, [r3, #120]	; 0x78
     ac6:	4908      	ldr	r1, [pc, #32]	; (ae8 <arch_swap+0x2c>)
     ac8:	6758      	str	r0, [r3, #116]	; 0x74
     aca:	684b      	ldr	r3, [r1, #4]
     acc:	f043 5380 	orr.w	r3, r3, #268435456	; 0x10000000
     ad0:	604b      	str	r3, [r1, #4]
     ad2:	2300      	movs	r3, #0
     ad4:	f383 8811 	msr	BASEPRI, r3
     ad8:	f3bf 8f6f 	isb	sy
     adc:	6893      	ldr	r3, [r2, #8]
     ade:	6f98      	ldr	r0, [r3, #120]	; 0x78
     ae0:	4770      	bx	lr
     ae2:	bf00      	nop
     ae4:	200003c0 	.word	0x200003c0
     ae8:	e000ed00 	.word	0xe000ed00

00000aec <z_arm_pendsv_c>:
     aec:	f3ef 8311 	mrs	r3, BASEPRI
     af0:	2320      	movs	r3, #32
     af2:	f383 8812 	msr	BASEPRI_MAX, r3
     af6:	f3bf 8f6f 	isb	sy
     afa:	f04f 6100 	mov.w	r1, #134217728	; 0x8000000
     afe:	4a08      	ldr	r2, [pc, #32]	; (b20 <z_arm_pendsv_c+0x34>)
     b00:	6953      	ldr	r3, [r2, #20]
     b02:	6093      	str	r3, [r2, #8]
     b04:	4a07      	ldr	r2, [pc, #28]	; (b24 <z_arm_pendsv_c+0x38>)
     b06:	6051      	str	r1, [r2, #4]
     b08:	6f19      	ldr	r1, [r3, #112]	; 0x70
     b0a:	4a07      	ldr	r2, [pc, #28]	; (b28 <z_arm_pendsv_c+0x3c>)
     b0c:	6011      	str	r1, [r2, #0]
     b0e:	2100      	movs	r1, #0
     b10:	6f5a      	ldr	r2, [r3, #116]	; 0x74
     b12:	6759      	str	r1, [r3, #116]	; 0x74
     b14:	f382 8811 	msr	BASEPRI, r2
     b18:	f3bf 8f6f 	isb	sy
     b1c:	4770      	bx	lr
     b1e:	bf00      	nop
     b20:	200003c0 	.word	0x200003c0
     b24:	e000ed00 	.word	0xe000ed00
     b28:	20000278 	.word	0x20000278

00000b2c <z_arm_pendsv>:
     b2c:	490e      	ldr	r1, [pc, #56]	; (b68 <z_arm_pendsv+0x3c>)
     b2e:	688a      	ldr	r2, [r1, #8]
     b30:	f04f 0030 	mov.w	r0, #48	; 0x30
     b34:	4410      	add	r0, r2
     b36:	f3ef 8c09 	mrs	ip, PSP
     b3a:	e880 1ff0 	stmia.w	r0, {r4, r5, r6, r7, r8, r9, sl, fp, ip}
     b3e:	4674      	mov	r4, lr
     b40:	4670      	mov	r0, lr
     b42:	f7ff ffd3 	bl	aec <z_arm_pendsv_c>
     b46:	46a6      	mov	lr, r4
     b48:	4907      	ldr	r1, [pc, #28]	; (b68 <z_arm_pendsv+0x3c>)
     b4a:	688a      	ldr	r2, [r1, #8]
     b4c:	f102 0030 	add.w	r0, r2, #48	; 0x30
     b50:	e890 1ff0 	ldmia.w	r0, {r4, r5, r6, r7, r8, r9, sl, fp, ip}
     b54:	f38c 8809 	msr	PSP, ip
     b58:	f102 0000 	add.w	r0, r2, #0
     b5c:	b504      	push	{r2, lr}
     b5e:	f003 fbe8 	bl	4332 <configure_builtin_stack_guard>
     b62:	e8bd 4004 	ldmia.w	sp!, {r2, lr}
     b66:	4770      	bx	lr
     b68:	200003c0 	.word	0x200003c0

00000b6c <z_arm_svc>:
     b6c:	f01e 0f04 	tst.w	lr, #4
     b70:	bf0c      	ite	eq
     b72:	f3ef 8008 	mrseq	r0, MSP
     b76:	f3ef 8009 	mrsne	r0, PSP
     b7a:	6981      	ldr	r1, [r0, #24]
     b7c:	f811 1c02 	ldrb.w	r1, [r1, #-2]
     b80:	2902      	cmp	r1, #2
     b82:	d0ff      	beq.n	b84 <_oops>

00000b84 <_oops>:
     b84:	b501      	push	{r0, lr}
     b86:	f003 fbc5 	bl	4314 <z_do_kernel_oops>
     b8a:	bd01      	pop	{r0, pc}

00000b8c <arch_irq_enable>:
     b8c:	b240      	sxtb	r0, r0
     b8e:	2800      	cmp	r0, #0
     b90:	db07      	blt.n	ba2 <arch_irq_enable+0x16>
     b92:	2301      	movs	r3, #1
     b94:	0941      	lsrs	r1, r0, #5
     b96:	4a03      	ldr	r2, [pc, #12]	; (ba4 <arch_irq_enable+0x18>)
     b98:	f000 001f 	and.w	r0, r0, #31
     b9c:	4083      	lsls	r3, r0
     b9e:	f842 3021 	str.w	r3, [r2, r1, lsl #2]
     ba2:	4770      	bx	lr
     ba4:	e000e100 	.word	0xe000e100

00000ba8 <arch_irq_is_enabled>:
     ba8:	4b05      	ldr	r3, [pc, #20]	; (bc0 <arch_irq_is_enabled+0x18>)
     baa:	0942      	lsrs	r2, r0, #5
     bac:	f853 2022 	ldr.w	r2, [r3, r2, lsl #2]
     bb0:	2301      	movs	r3, #1
     bb2:	f000 001f 	and.w	r0, r0, #31
     bb6:	fa03 f000 	lsl.w	r0, r3, r0
     bba:	4010      	ands	r0, r2
     bbc:	4770      	bx	lr
     bbe:	bf00      	nop
     bc0:	e000e100 	.word	0xe000e100

00000bc4 <z_arm_irq_priority_set>:
     bc4:	b240      	sxtb	r0, r0
     bc6:	2800      	cmp	r0, #0
     bc8:	f101 0101 	add.w	r1, r1, #1
     bcc:	bfac      	ite	ge
     bce:	f100 4060 	addge.w	r0, r0, #3758096384	; 0xe0000000
     bd2:	4b06      	ldrlt	r3, [pc, #24]	; (bec <z_arm_irq_priority_set+0x28>)
     bd4:	ea4f 1141 	mov.w	r1, r1, lsl #5
     bd8:	b2c9      	uxtb	r1, r1
     bda:	bfab      	itete	ge
     bdc:	f500 4061 	addge.w	r0, r0, #57600	; 0xe100
     be0:	f000 000f 	andlt.w	r0, r0, #15
     be4:	f880 1300 	strbge.w	r1, [r0, #768]	; 0x300
     be8:	5419      	strblt	r1, [r3, r0]
     bea:	4770      	bx	lr
     bec:	e000ed14 	.word	0xe000ed14

00000bf0 <z_prep_c>:
     bf0:	4a0f      	ldr	r2, [pc, #60]	; (c30 <z_prep_c+0x40>)
     bf2:	b508      	push	{r3, lr}
     bf4:	4b0f      	ldr	r3, [pc, #60]	; (c34 <z_prep_c+0x44>)
     bf6:	f022 027f 	bic.w	r2, r2, #127	; 0x7f
     bfa:	609a      	str	r2, [r3, #8]
     bfc:	f3bf 8f4f 	dsb	sy
     c00:	f3bf 8f6f 	isb	sy
     c04:	f8d3 2088 	ldr.w	r2, [r3, #136]	; 0x88
     c08:	f422 0270 	bic.w	r2, r2, #15728640	; 0xf00000
     c0c:	f8c3 2088 	str.w	r2, [r3, #136]	; 0x88
     c10:	f3ef 8314 	mrs	r3, CONTROL
     c14:	f023 0304 	bic.w	r3, r3, #4
     c18:	f383 8814 	msr	CONTROL, r3
     c1c:	f3bf 8f6f 	isb	sy
     c20:	f002 f944 	bl	2eac <z_bss_zero>
     c24:	f002 fdbc 	bl	37a0 <z_data_copy>
     c28:	f000 f84c 	bl	cc4 <z_arm_interrupt_init>
     c2c:	f002 f97e 	bl	2f2c <z_cstart>
     c30:	00000000 	.word	0x00000000
     c34:	e000ed00 	.word	0xe000ed00

00000c38 <arch_new_thread>:
     c38:	f842 3c20 	str.w	r3, [r2, #-32]
     c3c:	9b00      	ldr	r3, [sp, #0]
     c3e:	490b      	ldr	r1, [pc, #44]	; (c6c <arch_new_thread+0x34>)
     c40:	f842 3c1c 	str.w	r3, [r2, #-28]
     c44:	9b01      	ldr	r3, [sp, #4]
     c46:	f021 0101 	bic.w	r1, r1, #1
     c4a:	f842 3c18 	str.w	r3, [r2, #-24]
     c4e:	9b02      	ldr	r3, [sp, #8]
     c50:	f842 1c08 	str.w	r1, [r2, #-8]
     c54:	f842 3c14 	str.w	r3, [r2, #-20]
     c58:	f04f 7380 	mov.w	r3, #16777216	; 0x1000000
     c5c:	f842 3c04 	str.w	r3, [r2, #-4]
     c60:	2300      	movs	r3, #0
     c62:	3a20      	subs	r2, #32
     c64:	6502      	str	r2, [r0, #80]	; 0x50
     c66:	6743      	str	r3, [r0, #116]	; 0x74
     c68:	4770      	bx	lr
     c6a:	bf00      	nop
     c6c:	000004fd 	.word	0x000004fd

00000c70 <arch_switch_to_main_thread>:
     c70:	b500      	push	{lr}
     c72:	4b0d      	ldr	r3, [pc, #52]	; (ca8 <arch_switch_to_main_thread+0x38>)
     c74:	4615      	mov	r5, r2
     c76:	6098      	str	r0, [r3, #8]
     c78:	6f02      	ldr	r2, [r0, #112]	; 0x70
     c7a:	4b0c      	ldr	r3, [pc, #48]	; (cac <arch_switch_to_main_thread+0x3c>)
     c7c:	460e      	mov	r6, r1
     c7e:	601a      	str	r2, [r3, #0]
     c80:	6e03      	ldr	r3, [r0, #96]	; 0x60
     c82:	f383 880b 	msr	PSPLIM, r3
     c86:	462c      	mov	r4, r5
     c88:	f386 8809 	msr	PSP, r6
     c8c:	f04f 0000 	mov.w	r0, #0
     c90:	4b07      	ldr	r3, [pc, #28]	; (cb0 <arch_switch_to_main_thread+0x40>)
     c92:	4798      	blx	r3
     c94:	4620      	mov	r0, r4
     c96:	f04f 0100 	mov.w	r1, #0
     c9a:	f04f 0200 	mov.w	r2, #0
     c9e:	f04f 0300 	mov.w	r3, #0
     ca2:	4c04      	ldr	r4, [pc, #16]	; (cb4 <arch_switch_to_main_thread+0x44>)
     ca4:	4720      	bx	r4
     ca6:	bf00      	nop
     ca8:	200003c0 	.word	0x200003c0
     cac:	20000278 	.word	0x20000278
     cb0:	0000433b 	.word	0x0000433b
     cb4:	000004fd 	.word	0x000004fd

00000cb8 <z_arm_cpu_idle_init>:
     cb8:	2210      	movs	r2, #16
     cba:	4b01      	ldr	r3, [pc, #4]	; (cc0 <z_arm_cpu_idle_init+0x8>)
     cbc:	611a      	str	r2, [r3, #16]
     cbe:	4770      	bx	lr
     cc0:	e000ed00 	.word	0xe000ed00

00000cc4 <z_arm_interrupt_init>:
     cc4:	2300      	movs	r3, #0
     cc6:	2120      	movs	r1, #32
     cc8:	4803      	ldr	r0, [pc, #12]	; (cd8 <z_arm_interrupt_init+0x14>)
     cca:	18c2      	adds	r2, r0, r3
     ccc:	3301      	adds	r3, #1
     cce:	2b45      	cmp	r3, #69	; 0x45
     cd0:	f882 1300 	strb.w	r1, [r2, #768]	; 0x300
     cd4:	d1f9      	bne.n	cca <z_arm_interrupt_init+0x6>
     cd6:	4770      	bx	lr
     cd8:	e000e100 	.word	0xe000e100

00000cdc <_isr_wrapper>:
     cdc:	b508      	push	{r3, lr}
     cde:	f3ef 8305 	mrs	r3, IPSR
     ce2:	4a06      	ldr	r2, [pc, #24]	; (cfc <_isr_wrapper+0x20>)
     ce4:	3b10      	subs	r3, #16
     ce6:	eb02 01c3 	add.w	r1, r2, r3, lsl #3
     cea:	f852 0033 	ldr.w	r0, [r2, r3, lsl #3]
     cee:	6849      	ldr	r1, [r1, #4]
     cf0:	4788      	blx	r1
     cf2:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
     cf6:	f7ff bd53 	b.w	7a0 <z_arm_exc_exit>
     cfa:	bf00      	nop
     cfc:	00004ce0 	.word	0x00004ce0

00000d00 <z_arm_configure_static_mpu_regions>:
     d00:	b51f      	push	{r0, r1, r2, r3, r4, lr}
     d02:	4c09      	ldr	r4, [pc, #36]	; (d28 <z_arm_configure_static_mpu_regions+0x28>)
     d04:	4a09      	ldr	r2, [pc, #36]	; (d2c <z_arm_configure_static_mpu_regions+0x2c>)
     d06:	4623      	mov	r3, r4
     d08:	2101      	movs	r1, #1
     d0a:	4809      	ldr	r0, [pc, #36]	; (d30 <z_arm_configure_static_mpu_regions+0x30>)
     d0c:	f000 f8fa 	bl	f04 <arm_core_mpu_configure_static_mpu_regions>
     d10:	2300      	movs	r3, #0
     d12:	9303      	str	r3, [sp, #12]
     d14:	4b07      	ldr	r3, [pc, #28]	; (d34 <z_arm_configure_static_mpu_regions+0x34>)
     d16:	2101      	movs	r1, #1
     d18:	1ae4      	subs	r4, r4, r3
     d1a:	a801      	add	r0, sp, #4
     d1c:	9301      	str	r3, [sp, #4]
     d1e:	9402      	str	r4, [sp, #8]
     d20:	f000 f8fa 	bl	f18 <arm_core_mpu_mark_areas_for_dynamic_regions>
     d24:	b004      	add	sp, #16
     d26:	bd10      	pop	{r4, pc}
     d28:	20070000 	.word	0x20070000
     d2c:	20000000 	.word	0x20000000
     d30:	00004f18 	.word	0x00004f18
     d34:	200000b0 	.word	0x200000b0

00000d38 <region_init>:
     d38:	b510      	push	{r4, lr}
     d3a:	7a0c      	ldrb	r4, [r1, #8]
     d3c:	680b      	ldr	r3, [r1, #0]
     d3e:	f004 021f 	and.w	r2, r4, #31
     d42:	f023 031f 	bic.w	r3, r3, #31
     d46:	431a      	orrs	r2, r3
     d48:	68cb      	ldr	r3, [r1, #12]
     d4a:	0964      	lsrs	r4, r4, #5
     d4c:	f023 031f 	bic.w	r3, r3, #31
     d50:	4905      	ldr	r1, [pc, #20]	; (d68 <region_init+0x30>)
     d52:	ea43 0344 	orr.w	r3, r3, r4, lsl #1
     d56:	f043 0301 	orr.w	r3, r3, #1
     d5a:	f8c1 0098 	str.w	r0, [r1, #152]	; 0x98
     d5e:	f8c1 209c 	str.w	r2, [r1, #156]	; 0x9c
     d62:	f8c1 30a0 	str.w	r3, [r1, #160]	; 0xa0
     d66:	bd10      	pop	{r4, pc}
     d68:	e000ed00 	.word	0xe000ed00

00000d6c <region_allocate_and_init>:
     d6c:	b510      	push	{r4, lr}
     d6e:	4b07      	ldr	r3, [pc, #28]	; (d8c <region_allocate_and_init+0x20>)
     d70:	f8d3 3090 	ldr.w	r3, [r3, #144]	; 0x90
     d74:	f3c3 2307 	ubfx	r3, r3, #8, #8
     d78:	3b01      	subs	r3, #1
     d7a:	4298      	cmp	r0, r3
     d7c:	d802      	bhi.n	d84 <region_allocate_and_init+0x18>
     d7e:	f7ff ffdb 	bl	d38 <region_init>
     d82:	bd10      	pop	{r4, pc}
     d84:	f06f 0015 	mvn.w	r0, #21
     d88:	e7fb      	b.n	d82 <region_allocate_and_init+0x16>
     d8a:	bf00      	nop
     d8c:	e000ed00 	.word	0xe000ed00

00000d90 <mpu_configure_regions_and_partition.constprop.0>:
     d90:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
     d94:	460f      	mov	r7, r1
     d96:	4614      	mov	r4, r2
     d98:	4606      	mov	r6, r0
     d9a:	f04f 0800 	mov.w	r8, #0
     d9e:	4d4d      	ldr	r5, [pc, #308]	; (ed4 <mpu_configure_regions_and_partition.constprop.0+0x144>)
     da0:	b085      	sub	sp, #20
     da2:	45b8      	cmp	r8, r7
     da4:	f280 8092 	bge.w	ecc <mpu_configure_regions_and_partition.constprop.0+0x13c>
     da8:	f8d6 9004 	ldr.w	r9, [r6, #4]
     dac:	f1b9 0f00 	cmp.w	r9, #0
     db0:	d036      	beq.n	e20 <mpu_configure_regions_and_partition.constprop.0+0x90>
     db2:	f1b9 0f1f 	cmp.w	r9, #31
     db6:	f240 8087 	bls.w	ec8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     dba:	f019 0f1f 	tst.w	r9, #31
     dbe:	f040 8083 	bne.w	ec8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     dc2:	f8d6 a000 	ldr.w	sl, [r6]
     dc6:	f01a 0f1f 	tst.w	sl, #31
     dca:	d17d      	bne.n	ec8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     dcc:	4650      	mov	r0, sl
     dce:	f003 faf0 	bl	43b2 <arm_cmse_mpu_region_get>
     dd2:	4683      	mov	fp, r0
     dd4:	eb09 000a 	add.w	r0, r9, sl
     dd8:	3801      	subs	r0, #1
     dda:	f003 faea 	bl	43b2 <arm_cmse_mpu_region_get>
     dde:	4583      	cmp	fp, r0
     de0:	d172      	bne.n	ec8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     de2:	f11b 0f16 	cmn.w	fp, #22
     de6:	d06f      	beq.n	ec8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     de8:	455c      	cmp	r4, fp
     dea:	dd6d      	ble.n	ec8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     dec:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     df0:	f8d5 109c 	ldr.w	r1, [r5, #156]	; 0x9c
     df4:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     df8:	f8d5 30a0 	ldr.w	r3, [r5, #160]	; 0xa0
     dfc:	f021 011f 	bic.w	r1, r1, #31
     e00:	f043 0a1f 	orr.w	sl, r3, #31
     e04:	e9d6 3200 	ldrd	r3, r2, [r6]
     e08:	441a      	add	r2, r3
     e0a:	4299      	cmp	r1, r3
     e0c:	f102 39ff 	add.w	r9, r2, #4294967295	; 0xffffffff
     e10:	d11e      	bne.n	e50 <mpu_configure_regions_and_partition.constprop.0+0xc0>
     e12:	45ca      	cmp	sl, r9
     e14:	d108      	bne.n	e28 <mpu_configure_regions_and_partition.constprop.0+0x98>
     e16:	4631      	mov	r1, r6
     e18:	fa5f f08b 	uxtb.w	r0, fp
     e1c:	f003 fad2 	bl	43c4 <mpu_configure_region>
     e20:	f108 0801 	add.w	r8, r8, #1
     e24:	360c      	adds	r6, #12
     e26:	e7bc      	b.n	da2 <mpu_configure_regions_and_partition.constprop.0+0x12>
     e28:	4631      	mov	r1, r6
     e2a:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     e2e:	f8d5 309c 	ldr.w	r3, [r5, #156]	; 0x9c
     e32:	f022 021f 	bic.w	r2, r2, #31
     e36:	f003 031f 	and.w	r3, r3, #31
     e3a:	4313      	orrs	r3, r2
     e3c:	f8c5 309c 	str.w	r3, [r5, #156]	; 0x9c
     e40:	b2e0      	uxtb	r0, r4
     e42:	f003 fabf 	bl	43c4 <mpu_configure_region>
     e46:	f110 0f16 	cmn.w	r0, #22
     e4a:	d03d      	beq.n	ec8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     e4c:	1c44      	adds	r4, r0, #1
     e4e:	e7e7      	b.n	e20 <mpu_configure_regions_and_partition.constprop.0+0x90>
     e50:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     e54:	f8d5 20a0 	ldr.w	r2, [r5, #160]	; 0xa0
     e58:	3b01      	subs	r3, #1
     e5a:	f023 031f 	bic.w	r3, r3, #31
     e5e:	f002 021f 	and.w	r2, r2, #31
     e62:	4313      	orrs	r3, r2
     e64:	45ca      	cmp	sl, r9
     e66:	4631      	mov	r1, r6
     e68:	b2e0      	uxtb	r0, r4
     e6a:	f8c5 30a0 	str.w	r3, [r5, #160]	; 0xa0
     e6e:	d0e8      	beq.n	e42 <mpu_configure_regions_and_partition.constprop.0+0xb2>
     e70:	f003 faa8 	bl	43c4 <mpu_configure_region>
     e74:	f110 0f16 	cmn.w	r0, #22
     e78:	d026      	beq.n	ec8 <mpu_configure_regions_and_partition.constprop.0+0x138>
     e7a:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
     e7e:	f8d5 209c 	ldr.w	r2, [r5, #156]	; 0x9c
     e82:	f89d 3008 	ldrb.w	r3, [sp, #8]
     e86:	f10a 3aff 	add.w	sl, sl, #4294967295	; 0xffffffff
     e8a:	f362 0304 	bfi	r3, r2, #0, #5
     e8e:	f88d 3008 	strb.w	r3, [sp, #8]
     e92:	f8d5 30a0 	ldr.w	r3, [r5, #160]	; 0xa0
     e96:	f89d 2008 	ldrb.w	r2, [sp, #8]
     e9a:	085b      	lsrs	r3, r3, #1
     e9c:	f363 1247 	bfi	r2, r3, #5, #3
     ea0:	f88d 2008 	strb.w	r2, [sp, #8]
     ea4:	e9d6 3200 	ldrd	r3, r2, [r6]
     ea8:	4413      	add	r3, r2
     eaa:	9300      	str	r3, [sp, #0]
     eac:	f023 031f 	bic.w	r3, r3, #31
     eb0:	4453      	add	r3, sl
     eb2:	eba3 0309 	sub.w	r3, r3, r9
     eb6:	3001      	adds	r0, #1
     eb8:	f023 031f 	bic.w	r3, r3, #31
     ebc:	4669      	mov	r1, sp
     ebe:	b2c0      	uxtb	r0, r0
     ec0:	9303      	str	r3, [sp, #12]
     ec2:	f7ff ff53 	bl	d6c <region_allocate_and_init>
     ec6:	e7be      	b.n	e46 <mpu_configure_regions_and_partition.constprop.0+0xb6>
     ec8:	f06f 0415 	mvn.w	r4, #21
     ecc:	4620      	mov	r0, r4
     ece:	b005      	add	sp, #20
     ed0:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
     ed4:	e000ed00 	.word	0xe000ed00

00000ed8 <arm_core_mpu_enable>:
     ed8:	2205      	movs	r2, #5
     eda:	4b04      	ldr	r3, [pc, #16]	; (eec <arm_core_mpu_enable+0x14>)
     edc:	f8c3 2094 	str.w	r2, [r3, #148]	; 0x94
     ee0:	f3bf 8f4f 	dsb	sy
     ee4:	f3bf 8f6f 	isb	sy
     ee8:	4770      	bx	lr
     eea:	bf00      	nop
     eec:	e000ed00 	.word	0xe000ed00

00000ef0 <arm_core_mpu_disable>:
     ef0:	f3bf 8f5f 	dmb	sy
     ef4:	2200      	movs	r2, #0
     ef6:	4b02      	ldr	r3, [pc, #8]	; (f00 <arm_core_mpu_disable+0x10>)
     ef8:	f8c3 2094 	str.w	r2, [r3, #148]	; 0x94
     efc:	4770      	bx	lr
     efe:	bf00      	nop
     f00:	e000ed00 	.word	0xe000ed00

00000f04 <arm_core_mpu_configure_static_mpu_regions>:
     f04:	b510      	push	{r4, lr}
     f06:	4c03      	ldr	r4, [pc, #12]	; (f14 <arm_core_mpu_configure_static_mpu_regions+0x10>)
     f08:	7822      	ldrb	r2, [r4, #0]
     f0a:	f7ff ff41 	bl	d90 <mpu_configure_regions_and_partition.constprop.0>
     f0e:	7020      	strb	r0, [r4, #0]
     f10:	bd10      	pop	{r4, pc}
     f12:	bf00      	nop
     f14:	200003f0 	.word	0x200003f0

00000f18 <arm_core_mpu_mark_areas_for_dynamic_regions>:
     f18:	e92d 4ff7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
     f1c:	4d29      	ldr	r5, [pc, #164]	; (fc4 <arm_core_mpu_mark_areas_for_dynamic_regions+0xac>)
     f1e:	468a      	mov	sl, r1
     f20:	4606      	mov	r6, r0
     f22:	f04f 0800 	mov.w	r8, #0
     f26:	46ab      	mov	fp, r5
     f28:	4f27      	ldr	r7, [pc, #156]	; (fc8 <arm_core_mpu_mark_areas_for_dynamic_regions+0xb0>)
     f2a:	45d0      	cmp	r8, sl
     f2c:	da1b      	bge.n	f66 <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
     f2e:	f8d6 9004 	ldr.w	r9, [r6, #4]
     f32:	f1b9 0f00 	cmp.w	r9, #0
     f36:	d03f      	beq.n	fb8 <arm_core_mpu_mark_areas_for_dynamic_regions+0xa0>
     f38:	6831      	ldr	r1, [r6, #0]
     f3a:	4608      	mov	r0, r1
     f3c:	9101      	str	r1, [sp, #4]
     f3e:	f003 fa38 	bl	43b2 <arm_cmse_mpu_region_get>
     f42:	9901      	ldr	r1, [sp, #4]
     f44:	4604      	mov	r4, r0
     f46:	eb09 0001 	add.w	r0, r9, r1
     f4a:	3801      	subs	r0, #1
     f4c:	f003 fa31 	bl	43b2 <arm_cmse_mpu_region_get>
     f50:	4284      	cmp	r4, r0
     f52:	f04f 0214 	mov.w	r2, #20
     f56:	4b1d      	ldr	r3, [pc, #116]	; (fcc <arm_core_mpu_mark_areas_for_dynamic_regions+0xb4>)
     f58:	d008      	beq.n	f6c <arm_core_mpu_mark_areas_for_dynamic_regions+0x54>
     f5a:	fb02 f308 	mul.w	r3, r2, r8
     f5e:	f06f 0215 	mvn.w	r2, #21
     f62:	f84b 2003 	str.w	r2, [fp, r3]
     f66:	b003      	add	sp, #12
     f68:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
     f6c:	f114 0f16 	cmn.w	r4, #22
     f70:	602c      	str	r4, [r5, #0]
     f72:	d0f8      	beq.n	f66 <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
     f74:	7819      	ldrb	r1, [r3, #0]
     f76:	42a1      	cmp	r1, r4
     f78:	ddf5      	ble.n	f66 <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
     f7a:	fb02 b008 	mla	r0, r2, r8, fp
     f7e:	f8c7 4098 	str.w	r4, [r7, #152]	; 0x98
     f82:	f8c7 4098 	str.w	r4, [r7, #152]	; 0x98
     f86:	f8d7 409c 	ldr.w	r4, [r7, #156]	; 0x9c
     f8a:	f100 0108 	add.w	r1, r0, #8
     f8e:	7b00      	ldrb	r0, [r0, #12]
     f90:	f364 0004 	bfi	r0, r4, #0, #5
     f94:	7108      	strb	r0, [r1, #4]
     f96:	f8d7 00a0 	ldr.w	r0, [r7, #160]	; 0xa0
     f9a:	790c      	ldrb	r4, [r1, #4]
     f9c:	0840      	lsrs	r0, r0, #1
     f9e:	f360 1447 	bfi	r4, r0, #5, #3
     fa2:	710c      	strb	r4, [r1, #4]
     fa4:	f8d7 109c 	ldr.w	r1, [r7, #156]	; 0x9c
     fa8:	f021 011f 	bic.w	r1, r1, #31
     fac:	6069      	str	r1, [r5, #4]
     fae:	f8d7 10a0 	ldr.w	r1, [r7, #160]	; 0xa0
     fb2:	f021 011f 	bic.w	r1, r1, #31
     fb6:	6129      	str	r1, [r5, #16]
     fb8:	f108 0801 	add.w	r8, r8, #1
     fbc:	3514      	adds	r5, #20
     fbe:	360c      	adds	r6, #12
     fc0:	e7b3      	b.n	f2a <arm_core_mpu_mark_areas_for_dynamic_regions+0x12>
     fc2:	bf00      	nop
     fc4:	2000027c 	.word	0x2000027c
     fc8:	e000ed00 	.word	0xe000ed00
     fcc:	200003f0 	.word	0x200003f0

00000fd0 <z_arm_mpu_init>:
     fd0:	b5f0      	push	{r4, r5, r6, r7, lr}
     fd2:	4941      	ldr	r1, [pc, #260]	; (10d8 <z_arm_mpu_init+0x108>)
     fd4:	4c41      	ldr	r4, [pc, #260]	; (10dc <z_arm_mpu_init+0x10c>)
     fd6:	f8d1 3090 	ldr.w	r3, [r1, #144]	; 0x90
     fda:	6825      	ldr	r5, [r4, #0]
     fdc:	f3c3 2307 	ubfx	r3, r3, #8, #8
     fe0:	429d      	cmp	r5, r3
     fe2:	b087      	sub	sp, #28
     fe4:	d875      	bhi.n	10d2 <z_arm_mpu_init+0x102>
     fe6:	2000      	movs	r0, #0
     fe8:	f7ff ff82 	bl	ef0 <arm_core_mpu_disable>
     fec:	4b3c      	ldr	r3, [pc, #240]	; (10e0 <z_arm_mpu_init+0x110>)
     fee:	f8c1 30c0 	str.w	r3, [r1, #192]	; 0xc0
     ff2:	4285      	cmp	r5, r0
     ff4:	d116      	bne.n	1024 <z_arm_mpu_init+0x54>
     ff6:	4c3b      	ldr	r4, [pc, #236]	; (10e4 <z_arm_mpu_init+0x114>)
     ff8:	a801      	add	r0, sp, #4
     ffa:	7025      	strb	r5, [r4, #0]
     ffc:	f7ff fba6 	bl	74c <mem_attr_get_regions>
    1000:	2500      	movs	r5, #0
    1002:	4606      	mov	r6, r0
    1004:	4f38      	ldr	r7, [pc, #224]	; (10e8 <z_arm_mpu_init+0x118>)
    1006:	42ae      	cmp	r6, r5
    1008:	d113      	bne.n	1032 <z_arm_mpu_init+0x62>
    100a:	2000      	movs	r0, #0
    100c:	7823      	ldrb	r3, [r4, #0]
    100e:	4932      	ldr	r1, [pc, #200]	; (10d8 <z_arm_mpu_init+0x108>)
    1010:	f8d1 2090 	ldr.w	r2, [r1, #144]	; 0x90
    1014:	f3c2 2207 	ubfx	r2, r2, #8, #8
    1018:	4293      	cmp	r3, r2
    101a:	db54      	blt.n	10c6 <z_arm_mpu_init+0xf6>
    101c:	f7ff ff5c 	bl	ed8 <arm_core_mpu_enable>
    1020:	2000      	movs	r0, #0
    1022:	e02f      	b.n	1084 <z_arm_mpu_init+0xb4>
    1024:	6861      	ldr	r1, [r4, #4]
    1026:	eb01 1100 	add.w	r1, r1, r0, lsl #4
    102a:	f7ff fe85 	bl	d38 <region_init>
    102e:	3001      	adds	r0, #1
    1030:	e7df      	b.n	ff2 <z_arm_mpu_init+0x22>
    1032:	9901      	ldr	r1, [sp, #4]
    1034:	0128      	lsls	r0, r5, #4
    1036:	eb01 1305 	add.w	r3, r1, r5, lsl #4
    103a:	68da      	ldr	r2, [r3, #12]
    103c:	403a      	ands	r2, r7
    103e:	f5b2 1f00 	cmp.w	r2, #2097152	; 0x200000
    1042:	d021      	beq.n	1088 <z_arm_mpu_init+0xb8>
    1044:	f5b2 0f80 	cmp.w	r2, #4194304	; 0x400000
    1048:	d02b      	beq.n	10a2 <z_arm_mpu_init+0xd2>
    104a:	f5b2 1f80 	cmp.w	r2, #1048576	; 0x100000
    104e:	d138      	bne.n	10c2 <z_arm_mpu_init+0xf2>
    1050:	685a      	ldr	r2, [r3, #4]
    1052:	689b      	ldr	r3, [r3, #8]
    1054:	5809      	ldr	r1, [r1, r0]
    1056:	3b01      	subs	r3, #1
    1058:	f022 001f 	bic.w	r0, r2, #31
    105c:	4403      	add	r3, r0
    105e:	2001      	movs	r0, #1
    1060:	4684      	mov	ip, r0
    1062:	f023 031f 	bic.w	r3, r3, #31
    1066:	ea40 104c 	orr.w	r0, r0, ip, lsl #5
    106a:	e9cd 2102 	strd	r2, r1, [sp, #8]
    106e:	f88d 0010 	strb.w	r0, [sp, #16]
    1072:	a902      	add	r1, sp, #8
    1074:	7820      	ldrb	r0, [r4, #0]
    1076:	9305      	str	r3, [sp, #20]
    1078:	f7ff fe78 	bl	d6c <region_allocate_and_init>
    107c:	2800      	cmp	r0, #0
    107e:	da1d      	bge.n	10bc <z_arm_mpu_init+0xec>
    1080:	f06f 0015 	mvn.w	r0, #21
    1084:	b007      	add	sp, #28
    1086:	bdf0      	pop	{r4, r5, r6, r7, pc}
    1088:	685a      	ldr	r2, [r3, #4]
    108a:	689b      	ldr	r3, [r3, #8]
    108c:	5809      	ldr	r1, [r1, r0]
    108e:	3b01      	subs	r3, #1
    1090:	f022 001f 	bic.w	r0, r2, #31
    1094:	4403      	add	r3, r0
    1096:	f04f 0c02 	mov.w	ip, #2
    109a:	2001      	movs	r0, #1
    109c:	f023 031f 	bic.w	r3, r3, #31
    10a0:	e7e1      	b.n	1066 <z_arm_mpu_init+0x96>
    10a2:	685a      	ldr	r2, [r3, #4]
    10a4:	689b      	ldr	r3, [r3, #8]
    10a6:	5809      	ldr	r1, [r1, r0]
    10a8:	3b01      	subs	r3, #1
    10aa:	f022 001f 	bic.w	r0, r2, #31
    10ae:	4403      	add	r3, r0
    10b0:	f04f 0c00 	mov.w	ip, #0
    10b4:	2006      	movs	r0, #6
    10b6:	f023 031f 	bic.w	r3, r3, #31
    10ba:	e7d4      	b.n	1066 <z_arm_mpu_init+0x96>
    10bc:	7823      	ldrb	r3, [r4, #0]
    10be:	3301      	adds	r3, #1
    10c0:	7023      	strb	r3, [r4, #0]
    10c2:	3501      	adds	r5, #1
    10c4:	e79f      	b.n	1006 <z_arm_mpu_init+0x36>
    10c6:	f8c1 3098 	str.w	r3, [r1, #152]	; 0x98
    10ca:	f8c1 00a0 	str.w	r0, [r1, #160]	; 0xa0
    10ce:	3301      	adds	r3, #1
    10d0:	e79e      	b.n	1010 <z_arm_mpu_init+0x40>
    10d2:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    10d6:	e7d5      	b.n	1084 <z_arm_mpu_init+0xb4>
    10d8:	e000ed00 	.word	0xe000ed00
    10dc:	00004f24 	.word	0x00004f24
    10e0:	0044ffaa 	.word	0x0044ffaa
    10e4:	200003f0 	.word	0x200003f0
    10e8:	fff00000 	.word	0xfff00000

000010ec <z_impl_zephyr_fputc>:
    10ec:	b508      	push	{r3, lr}
    10ee:	4b02      	ldr	r3, [pc, #8]	; (10f8 <z_impl_zephyr_fputc+0xc>)
    10f0:	681b      	ldr	r3, [r3, #0]
    10f2:	4798      	blx	r3
    10f4:	2000      	movs	r0, #0
    10f6:	bd08      	pop	{r3, pc}
    10f8:	20000290 	.word	0x20000290

000010fc <__stdout_hook_install>:
    10fc:	4b03      	ldr	r3, [pc, #12]	; (110c <__stdout_hook_install+0x10>)
    10fe:	4a04      	ldr	r2, [pc, #16]	; (1110 <__stdout_hook_install+0x14>)
    1100:	6018      	str	r0, [r3, #0]
    1102:	7893      	ldrb	r3, [r2, #2]
    1104:	f043 0302 	orr.w	r3, r3, #2
    1108:	7093      	strb	r3, [r2, #2]
    110a:	4770      	bx	lr
    110c:	20000290 	.word	0x20000290
    1110:	20000004 	.word	0x20000004

00001114 <malloc_prepare>:
    1114:	b508      	push	{r3, lr}
    1116:	4906      	ldr	r1, [pc, #24]	; (1130 <malloc_prepare+0x1c>)
    1118:	4806      	ldr	r0, [pc, #24]	; (1134 <malloc_prepare+0x20>)
    111a:	f021 0107 	bic.w	r1, r1, #7
    111e:	f1c1 5200 	rsb	r2, r1, #536870912	; 0x20000000
    1122:	f502 22e0 	add.w	r2, r2, #458752	; 0x70000
    1126:	f002 ffb0 	bl	408a <sys_heap_init>
    112a:	2000      	movs	r0, #0
    112c:	bd08      	pop	{r3, pc}
    112e:	bf00      	nop
    1130:	2000113f 	.word	0x2000113f
    1134:	20000294 	.word	0x20000294

00001138 <nrf_gpio_pin_control_select>:
    1138:	f000 021f 	and.w	r2, r0, #31
    113c:	0940      	lsrs	r0, r0, #5
    113e:	d00d      	beq.n	115c <nrf_gpio_pin_control_select+0x24>
    1140:	2801      	cmp	r0, #1
    1142:	d10d      	bne.n	1160 <nrf_gpio_pin_control_select+0x28>
    1144:	4b09      	ldr	r3, [pc, #36]	; (116c <nrf_gpio_pin_control_select+0x34>)
    1146:	eb03 0382 	add.w	r3, r3, r2, lsl #2
    114a:	f8d3 2200 	ldr.w	r2, [r3, #512]	; 0x200
    114e:	f022 42e0 	bic.w	r2, r2, #1879048192	; 0x70000000
    1152:	ea42 7101 	orr.w	r1, r2, r1, lsl #28
    1156:	f8c3 1200 	str.w	r1, [r3, #512]	; 0x200
    115a:	4770      	bx	lr
    115c:	4b04      	ldr	r3, [pc, #16]	; (1170 <nrf_gpio_pin_control_select+0x38>)
    115e:	e7f2      	b.n	1146 <nrf_gpio_pin_control_select+0xe>
    1160:	2300      	movs	r3, #0
    1162:	3280      	adds	r2, #128	; 0x80
    1164:	f853 3022 	ldr.w	r3, [r3, r2, lsl #2]
    1168:	deff      	udf	#255	; 0xff
    116a:	bf00      	nop
    116c:	50842800 	.word	0x50842800
    1170:	50842500 	.word	0x50842500

00001174 <nordicsemi_nrf53_init>:
    1174:	b538      	push	{r3, r4, r5, lr}
    1176:	2401      	movs	r4, #1
    1178:	4b13      	ldr	r3, [pc, #76]	; (11c8 <nordicsemi_nrf53_init+0x54>)
    117a:	4d14      	ldr	r5, [pc, #80]	; (11cc <nordicsemi_nrf53_init+0x58>)
    117c:	f8c3 4500 	str.w	r4, [r3, #1280]	; 0x500
    1180:	2302      	movs	r3, #2
    1182:	2103      	movs	r1, #3
    1184:	f8c5 36d0 	str.w	r3, [r5, #1744]	; 0x6d0
    1188:	2000      	movs	r0, #0
    118a:	f7ff ffd5 	bl	1138 <nrf_gpio_pin_control_select>
    118e:	4620      	mov	r0, r4
    1190:	2103      	movs	r1, #3
    1192:	f7ff ffd1 	bl	1138 <nrf_gpio_pin_control_select>
    1196:	f8c5 4704 	str.w	r4, [r5, #1796]	; 0x704
    119a:	4621      	mov	r1, r4
    119c:	f8c5 4904 	str.w	r4, [r5, #2308]	; 0x904
    11a0:	2021      	movs	r0, #33	; 0x21
    11a2:	f8c5 4b00 	str.w	r4, [r5, #2816]	; 0xb00
    11a6:	f7ff ffc7 	bl	1138 <nrf_gpio_pin_control_select>
    11aa:	4621      	mov	r1, r4
    11ac:	2020      	movs	r0, #32
    11ae:	f7ff ffc3 	bl	1138 <nrf_gpio_pin_control_select>
    11b2:	4621      	mov	r1, r4
    11b4:	200b      	movs	r0, #11
    11b6:	f7ff ffbf 	bl	1138 <nrf_gpio_pin_control_select>
    11ba:	4621      	mov	r1, r4
    11bc:	200a      	movs	r0, #10
    11be:	f7ff ffbb 	bl	1138 <nrf_gpio_pin_control_select>
    11c2:	2000      	movs	r0, #0
    11c4:	bd38      	pop	{r3, r4, r5, pc}
    11c6:	bf00      	nop
    11c8:	50001000 	.word	0x50001000
    11cc:	50004000 	.word	0x50004000

000011d0 <rtc_pretick_init>:
    11d0:	b507      	push	{r0, r1, r2, lr}
    11d2:	f10d 0007 	add.w	r0, sp, #7
    11d6:	f003 fa72 	bl	46be <nrfx_gppi_channel_alloc>
    11da:	4b11      	ldr	r3, [pc, #68]	; (1220 <rtc_pretick_init+0x50>)
    11dc:	4298      	cmp	r0, r3
    11de:	d11c      	bne.n	121a <rtc_pretick_init+0x4a>
    11e0:	f44f 6280 	mov.w	r2, #1024	; 0x400
    11e4:	4b0f      	ldr	r3, [pc, #60]	; (1224 <rtc_pretick_init+0x54>)
    11e6:	4910      	ldr	r1, [pc, #64]	; (1228 <rtc_pretick_init+0x58>)
    11e8:	f8c3 25b8 	str.w	r2, [r3, #1464]	; 0x5b8
    11ec:	f44f 6200 	mov.w	r2, #2048	; 0x800
    11f0:	f8c3 253c 	str.w	r2, [r3, #1340]	; 0x53c
    11f4:	f89d 0007 	ldrb.w	r0, [sp, #7]
    11f8:	f003 fa55 	bl	46a6 <nrfx_gppi_task_endpoint_setup>
    11fc:	490b      	ldr	r1, [pc, #44]	; (122c <rtc_pretick_init+0x5c>)
    11fe:	f89d 0007 	ldrb.w	r0, [sp, #7]
    1202:	f003 fa4b 	bl	469c <nrfx_gppi_event_endpoint_setup>
    1206:	2001      	movs	r0, #1
    1208:	f89d 3007 	ldrb.w	r3, [sp, #7]
    120c:	4098      	lsls	r0, r3
    120e:	f001 f8d7 	bl	23c0 <nrfx_gppi_channels_enable>
    1212:	2000      	movs	r0, #0
    1214:	b003      	add	sp, #12
    1216:	f85d fb04 	ldr.w	pc, [sp], #4
    121a:	f06f 000b 	mvn.w	r0, #11
    121e:	e7f9      	b.n	1214 <rtc_pretick_init+0x44>
    1220:	0bad0000 	.word	0x0bad0000
    1224:	5002a000 	.word	0x5002a000
    1228:	5002a02c 	.word	0x5002a02c
    122c:	5002a128 	.word	0x5002a128

00001230 <z_arm_on_enter_cpu_idle>:
    1230:	2305      	movs	r3, #5
    1232:	b570      	push	{r4, r5, r6, lr}
    1234:	4d14      	ldr	r5, [pc, #80]	; (1288 <z_arm_on_enter_cpu_idle+0x58>)
    1236:	4e15      	ldr	r6, [pc, #84]	; (128c <z_arm_on_enter_cpu_idle+0x5c>)
    1238:	782c      	ldrb	r4, [r5, #0]
    123a:	3401      	adds	r4, #1
    123c:	fbb4 f3f3 	udiv	r3, r4, r3
    1240:	eb03 0383 	add.w	r3, r3, r3, lsl #2
    1244:	1ae4      	subs	r4, r4, r3
    1246:	f003 fa22 	bl	468e <sys_clock_cycle_get_32>
    124a:	4a11      	ldr	r2, [pc, #68]	; (1290 <z_arm_on_enter_cpu_idle+0x60>)
    124c:	7813      	ldrb	r3, [r2, #0]
    124e:	b123      	cbz	r3, 125a <z_arm_on_enter_cpu_idle+0x2a>
    1250:	f856 3024 	ldr.w	r3, [r6, r4, lsl #2]
    1254:	1ac0      	subs	r0, r0, r3
    1256:	2807      	cmp	r0, #7
    1258:	d914      	bls.n	1284 <z_arm_on_enter_cpu_idle+0x54>
    125a:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    125e:	f8d3 1114 	ldr.w	r1, [r3, #276]	; 0x114
    1262:	b141      	cbz	r1, 1276 <z_arm_on_enter_cpu_idle+0x46>
    1264:	2100      	movs	r1, #0
    1266:	f8c3 1114 	str.w	r1, [r3, #276]	; 0x114
    126a:	f8d3 3114 	ldr.w	r3, [r3, #276]	; 0x114
    126e:	702c      	strb	r4, [r5, #0]
    1270:	b90c      	cbnz	r4, 1276 <z_arm_on_enter_cpu_idle+0x46>
    1272:	2301      	movs	r3, #1
    1274:	7013      	strb	r3, [r2, #0]
    1276:	782c      	ldrb	r4, [r5, #0]
    1278:	f003 fa09 	bl	468e <sys_clock_cycle_get_32>
    127c:	f846 0024 	str.w	r0, [r6, r4, lsl #2]
    1280:	2001      	movs	r0, #1
    1282:	bd70      	pop	{r4, r5, r6, pc}
    1284:	2000      	movs	r0, #0
    1286:	e7fc      	b.n	1282 <z_arm_on_enter_cpu_idle+0x52>
    1288:	200003f2 	.word	0x200003f2
    128c:	200002a0 	.word	0x200002a0
    1290:	200003f1 	.word	0x200003f1

00001294 <arch_busy_wait>:
    1294:	b148      	cbz	r0, 12aa <arch_busy_wait+0x16>
    1296:	4b05      	ldr	r3, [pc, #20]	; (12ac <arch_busy_wait+0x18>)
    1298:	4a05      	ldr	r2, [pc, #20]	; (12b0 <arch_busy_wait+0x1c>)
    129a:	681b      	ldr	r3, [r3, #0]
    129c:	fbb3 f3f2 	udiv	r3, r3, r2
    12a0:	4358      	muls	r0, r3
    12a2:	4b04      	ldr	r3, [pc, #16]	; (12b4 <arch_busy_wait+0x20>)
    12a4:	f043 0301 	orr.w	r3, r3, #1
    12a8:	4718      	bx	r3
    12aa:	4770      	bx	lr
    12ac:	20000014 	.word	0x20000014
    12b0:	000f4240 	.word	0x000f4240
    12b4:	00004f10 	.word	0x00004f10

000012b8 <nrf53_cpunet_mgmt_init>:
    12b8:	4901      	ldr	r1, [pc, #4]	; (12c0 <nrf53_cpunet_mgmt_init+0x8>)
    12ba:	4802      	ldr	r0, [pc, #8]	; (12c4 <nrf53_cpunet_mgmt_init+0xc>)
    12bc:	f002 bf9b 	b.w	41f6 <onoff_manager_init>
    12c0:	00004f50 	.word	0x00004f50
    12c4:	200002b4 	.word	0x200002b4

000012c8 <onoff_start>:
    12c8:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    12cc:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    12d0:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    12d4:	4606      	mov	r6, r0
    12d6:	2a07      	cmp	r2, #7
    12d8:	460d      	mov	r5, r1
    12da:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    12de:	d120      	bne.n	1322 <onoff_start+0x5a>
    12e0:	3b02      	subs	r3, #2
    12e2:	2b03      	cmp	r3, #3
    12e4:	d802      	bhi.n	12ec <onoff_start+0x24>
    12e6:	4a12      	ldr	r2, [pc, #72]	; (1330 <onoff_start+0x68>)
    12e8:	5cd3      	ldrb	r3, [r2, r3]
    12ea:	b1d3      	cbz	r3, 1322 <onoff_start+0x5a>
    12ec:	f04f 2450 	mov.w	r4, #1342197760	; 0x50005000
    12f0:	f04f 0801 	mov.w	r8, #1
    12f4:	2700      	movs	r7, #0
    12f6:	2005      	movs	r0, #5
    12f8:	f8c4 8618 	str.w	r8, [r4, #1560]	; 0x618
    12fc:	f8c4 7614 	str.w	r7, [r4, #1556]	; 0x614
    1300:	f003 f9ca 	bl	4698 <nrfx_busy_wait>
    1304:	4640      	mov	r0, r8
    1306:	f8c4 8614 	str.w	r8, [r4, #1556]	; 0x614
    130a:	f003 f9c5 	bl	4698 <nrfx_busy_wait>
    130e:	f8c4 7614 	str.w	r7, [r4, #1556]	; 0x614
    1312:	f8c4 7618 	str.w	r7, [r4, #1560]	; 0x618
    1316:	4630      	mov	r0, r6
    1318:	462b      	mov	r3, r5
    131a:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    131e:	2100      	movs	r1, #0
    1320:	4718      	bx	r3
    1322:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    1326:	2200      	movs	r2, #0
    1328:	f8c3 2614 	str.w	r2, [r3, #1556]	; 0x614
    132c:	e7f3      	b.n	1316 <onoff_start+0x4e>
    132e:	bf00      	nop
    1330:	0000538f 	.word	0x0000538f

00001334 <onoff_stop>:
    1334:	4b08      	ldr	r3, [pc, #32]	; (1358 <onoff_stop+0x24>)
    1336:	b570      	push	{r4, r5, r6, lr}
    1338:	1ac3      	subs	r3, r0, r3
    133a:	460d      	mov	r5, r1
    133c:	4907      	ldr	r1, [pc, #28]	; (135c <onoff_stop+0x28>)
    133e:	109b      	asrs	r3, r3, #2
    1340:	4604      	mov	r4, r0
    1342:	4359      	muls	r1, r3
    1344:	2240      	movs	r2, #64	; 0x40
    1346:	4806      	ldr	r0, [pc, #24]	; (1360 <onoff_stop+0x2c>)
    1348:	f003 f86b 	bl	4422 <stop>
    134c:	462b      	mov	r3, r5
    134e:	4601      	mov	r1, r0
    1350:	4620      	mov	r0, r4
    1352:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    1356:	4718      	bx	r3
    1358:	200002e4 	.word	0x200002e4
    135c:	b6db6db7 	.word	0xb6db6db7
    1360:	00004c90 	.word	0x00004c90

00001364 <onoff_start>:
    1364:	2340      	movs	r3, #64	; 0x40
    1366:	b573      	push	{r0, r1, r4, r5, r6, lr}
    1368:	4c0b      	ldr	r4, [pc, #44]	; (1398 <onoff_start+0x34>)
    136a:	9300      	str	r3, [sp, #0]
    136c:	1b04      	subs	r4, r0, r4
    136e:	460b      	mov	r3, r1
    1370:	460d      	mov	r5, r1
    1372:	490a      	ldr	r1, [pc, #40]	; (139c <onoff_start+0x38>)
    1374:	10a4      	asrs	r4, r4, #2
    1376:	4361      	muls	r1, r4
    1378:	4606      	mov	r6, r0
    137a:	4a09      	ldr	r2, [pc, #36]	; (13a0 <onoff_start+0x3c>)
    137c:	4809      	ldr	r0, [pc, #36]	; (13a4 <onoff_start+0x40>)
    137e:	f003 f87c 	bl	447a <async_start>
    1382:	1e01      	subs	r1, r0, #0
    1384:	da05      	bge.n	1392 <onoff_start+0x2e>
    1386:	4630      	mov	r0, r6
    1388:	462b      	mov	r3, r5
    138a:	b002      	add	sp, #8
    138c:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    1390:	4718      	bx	r3
    1392:	b002      	add	sp, #8
    1394:	bd70      	pop	{r4, r5, r6, pc}
    1396:	bf00      	nop
    1398:	200002e4 	.word	0x200002e4
    139c:	b6db6db7 	.word	0xb6db6db7
    13a0:	000044e5 	.word	0x000044e5
    13a4:	00004c90 	.word	0x00004c90

000013a8 <generic_hfclk_stop>:
    13a8:	b510      	push	{r4, lr}
    13aa:	f3ef 8411 	mrs	r4, BASEPRI
    13ae:	2320      	movs	r3, #32
    13b0:	f383 8812 	msr	BASEPRI_MAX, r3
    13b4:	f3bf 8f6f 	isb	sy
    13b8:	4a07      	ldr	r2, [pc, #28]	; (13d8 <generic_hfclk_stop+0x30>)
    13ba:	6813      	ldr	r3, [r2, #0]
    13bc:	f023 0102 	bic.w	r1, r3, #2
    13c0:	07db      	lsls	r3, r3, #31
    13c2:	6011      	str	r1, [r2, #0]
    13c4:	d402      	bmi.n	13cc <generic_hfclk_stop+0x24>
    13c6:	2001      	movs	r0, #1
    13c8:	f003 fa2c 	bl	4824 <nrfx_clock_stop>
    13cc:	f384 8811 	msr	BASEPRI, r4
    13d0:	f3bf 8f6f 	isb	sy
    13d4:	bd10      	pop	{r4, pc}
    13d6:	bf00      	nop
    13d8:	20000384 	.word	0x20000384

000013dc <clk_init>:
    13dc:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    13e0:	2200      	movs	r2, #0
    13e2:	2101      	movs	r1, #1
    13e4:	4606      	mov	r6, r0
    13e6:	2005      	movs	r0, #5
    13e8:	f7ff fbec 	bl	bc4 <z_arm_irq_priority_set>
    13ec:	4811      	ldr	r0, [pc, #68]	; (1434 <clk_init+0x58>)
    13ee:	f000 ffed 	bl	23cc <nrfx_clock_init>
    13f2:	4b11      	ldr	r3, [pc, #68]	; (1438 <clk_init+0x5c>)
    13f4:	4298      	cmp	r0, r3
    13f6:	d119      	bne.n	142c <clk_init+0x50>
    13f8:	f000 fff8 	bl	23ec <nrfx_clock_enable>
    13fc:	2400      	movs	r4, #0
    13fe:	f04f 091c 	mov.w	r9, #28
    1402:	270c      	movs	r7, #12
    1404:	f8df 8034 	ldr.w	r8, [pc, #52]	; 143c <clk_init+0x60>
    1408:	6935      	ldr	r5, [r6, #16]
    140a:	4641      	mov	r1, r8
    140c:	fb09 5004 	mla	r0, r9, r4, r5
    1410:	f002 fef1 	bl	41f6 <onoff_manager_init>
    1414:	2800      	cmp	r0, #0
    1416:	db07      	blt.n	1428 <clk_init+0x4c>
    1418:	2301      	movs	r3, #1
    141a:	fb07 5504 	mla	r5, r7, r4, r5
    141e:	441c      	add	r4, r3
    1420:	2c04      	cmp	r4, #4
    1422:	67ab      	str	r3, [r5, #120]	; 0x78
    1424:	d1f0      	bne.n	1408 <clk_init+0x2c>
    1426:	2000      	movs	r0, #0
    1428:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
    142c:	f06f 0004 	mvn.w	r0, #4
    1430:	e7fa      	b.n	1428 <clk_init+0x4c>
    1432:	bf00      	nop
    1434:	00001539 	.word	0x00001539
    1438:	0bad0000 	.word	0x0bad0000
    143c:	00004f5c 	.word	0x00004f5c

00001440 <api_blocking_start>:
    1440:	b51f      	push	{r0, r1, r2, r3, r4, lr}
    1442:	2200      	movs	r2, #0
    1444:	2301      	movs	r3, #1
    1446:	e9cd 2302 	strd	r2, r3, [sp, #8]
    144a:	466b      	mov	r3, sp
    144c:	4a08      	ldr	r2, [pc, #32]	; (1470 <api_blocking_start+0x30>)
    144e:	f8cd d000 	str.w	sp, [sp]
    1452:	f8cd d004 	str.w	sp, [sp, #4]
    1456:	f003 f83e 	bl	44d6 <api_start>
    145a:	2800      	cmp	r0, #0
    145c:	db05      	blt.n	146a <api_blocking_start+0x2a>
    145e:	f44f 4280 	mov.w	r2, #16384	; 0x4000
    1462:	2300      	movs	r3, #0
    1464:	4668      	mov	r0, sp
    1466:	f001 fe03 	bl	3070 <z_impl_k_sem_take>
    146a:	b005      	add	sp, #20
    146c:	f85d fb04 	ldr.w	pc, [sp], #4
    1470:	0000451b 	.word	0x0000451b

00001474 <clkstarted_handle.constprop.0>:
    1474:	220c      	movs	r2, #12
    1476:	4b10      	ldr	r3, [pc, #64]	; (14b8 <clkstarted_handle.constprop.0+0x44>)
    1478:	4601      	mov	r1, r0
    147a:	fb02 3300 	mla	r3, r2, r0, r3
    147e:	2000      	movs	r0, #0
    1480:	b430      	push	{r4, r5}
    1482:	e9d3 521c 	ldrd	r5, r2, [r3, #112]	; 0x70
    1486:	6718      	str	r0, [r3, #112]	; 0x70
    1488:	f3ef 8011 	mrs	r0, BASEPRI
    148c:	2420      	movs	r4, #32
    148e:	f384 8812 	msr	BASEPRI_MAX, r4
    1492:	f3bf 8f6f 	isb	sy
    1496:	6f9c      	ldr	r4, [r3, #120]	; 0x78
    1498:	f004 04c0 	and.w	r4, r4, #192	; 0xc0
    149c:	f044 0402 	orr.w	r4, r4, #2
    14a0:	679c      	str	r4, [r3, #120]	; 0x78
    14a2:	f380 8811 	msr	BASEPRI, r0
    14a6:	f3bf 8f6f 	isb	sy
    14aa:	b11d      	cbz	r5, 14b4 <clkstarted_handle.constprop.0+0x40>
    14ac:	462b      	mov	r3, r5
    14ae:	bc30      	pop	{r4, r5}
    14b0:	4802      	ldr	r0, [pc, #8]	; (14bc <clkstarted_handle.constprop.0+0x48>)
    14b2:	4718      	bx	r3
    14b4:	bc30      	pop	{r4, r5}
    14b6:	4770      	bx	lr
    14b8:	200002e4 	.word	0x200002e4
    14bc:	00004c90 	.word	0x00004c90

000014c0 <generic_hfclk_start>:
    14c0:	b410      	push	{r4}
    14c2:	f3ef 8211 	mrs	r2, BASEPRI
    14c6:	2320      	movs	r3, #32
    14c8:	f383 8812 	msr	BASEPRI_MAX, r3
    14cc:	f3bf 8f6f 	isb	sy
    14d0:	4817      	ldr	r0, [pc, #92]	; (1530 <generic_hfclk_start+0x70>)
    14d2:	6801      	ldr	r1, [r0, #0]
    14d4:	f041 0402 	orr.w	r4, r1, #2
    14d8:	6004      	str	r4, [r0, #0]
    14da:	07c8      	lsls	r0, r1, #31
    14dc:	d407      	bmi.n	14ee <generic_hfclk_start+0x2e>
    14de:	f382 8811 	msr	BASEPRI, r2
    14e2:	f3bf 8f6f 	isb	sy
    14e6:	2001      	movs	r0, #1
    14e8:	bc10      	pop	{r4}
    14ea:	f000 bf97 	b.w	241c <nrfx_clock_start>
    14ee:	f04f 2150 	mov.w	r1, #1342197760	; 0x50005000
    14f2:	f8d1 040c 	ldr.w	r0, [r1, #1036]	; 0x40c
    14f6:	f8d1 140c 	ldr.w	r1, [r1, #1036]	; 0x40c
    14fa:	07c9      	lsls	r1, r1, #31
    14fc:	d5ef      	bpl.n	14de <generic_hfclk_start+0x1e>
    14fe:	f3ef 8011 	mrs	r0, BASEPRI
    1502:	f383 8812 	msr	BASEPRI_MAX, r3
    1506:	f3bf 8f6f 	isb	sy
    150a:	490a      	ldr	r1, [pc, #40]	; (1534 <generic_hfclk_start+0x74>)
    150c:	6f8b      	ldr	r3, [r1, #120]	; 0x78
    150e:	f003 03c0 	and.w	r3, r3, #192	; 0xc0
    1512:	f043 0302 	orr.w	r3, r3, #2
    1516:	678b      	str	r3, [r1, #120]	; 0x78
    1518:	f380 8811 	msr	BASEPRI, r0
    151c:	f3bf 8f6f 	isb	sy
    1520:	f382 8811 	msr	BASEPRI, r2
    1524:	f3bf 8f6f 	isb	sy
    1528:	2000      	movs	r0, #0
    152a:	bc10      	pop	{r4}
    152c:	f7ff bfa2 	b.w	1474 <clkstarted_handle.constprop.0>
    1530:	20000384 	.word	0x20000384
    1534:	200002e4 	.word	0x200002e4

00001538 <clock_event_handler>:
    1538:	2806      	cmp	r0, #6
    153a:	d812      	bhi.n	1562 <clock_event_handler+0x2a>
    153c:	e8df f000 	tbb	[pc, r0]
    1540:	11110f04 	.word	0x11110f04
    1544:	0d11      	.short	0x0d11
    1546:	0b          	.byte	0x0b
    1547:	00          	.byte	0x00
    1548:	4b06      	ldr	r3, [pc, #24]	; (1564 <clock_event_handler+0x2c>)
    154a:	6f98      	ldr	r0, [r3, #120]	; 0x78
    154c:	f010 0007 	ands.w	r0, r0, #7
    1550:	d107      	bne.n	1562 <clock_event_handler+0x2a>
    1552:	f7ff bf8f 	b.w	1474 <clkstarted_handle.constprop.0>
    1556:	2002      	movs	r0, #2
    1558:	e7fb      	b.n	1552 <clock_event_handler+0x1a>
    155a:	2003      	movs	r0, #3
    155c:	e7f9      	b.n	1552 <clock_event_handler+0x1a>
    155e:	2001      	movs	r0, #1
    1560:	e7f7      	b.n	1552 <clock_event_handler+0x1a>
    1562:	4770      	bx	lr
    1564:	200002e4 	.word	0x200002e4

00001568 <z_nrf_clock_control_lf_on>:
    1568:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    156c:	2201      	movs	r2, #1
    156e:	4607      	mov	r7, r0
    1570:	4936      	ldr	r1, [pc, #216]	; (164c <z_nrf_clock_control_lf_on+0xe4>)
    1572:	e8d1 3fef 	ldaex	r3, [r1]
    1576:	e8c1 2fe0 	stlex	r0, r2, [r1]
    157a:	2800      	cmp	r0, #0
    157c:	d1f9      	bne.n	1572 <z_nrf_clock_control_lf_on+0xa>
    157e:	b933      	cbnz	r3, 158e <z_nrf_clock_control_lf_on+0x26>
    1580:	4933      	ldr	r1, [pc, #204]	; (1650 <z_nrf_clock_control_lf_on+0xe8>)
    1582:	4834      	ldr	r0, [pc, #208]	; (1654 <z_nrf_clock_control_lf_on+0xec>)
    1584:	604b      	str	r3, [r1, #4]
    1586:	60cb      	str	r3, [r1, #12]
    1588:	608a      	str	r2, [r1, #8]
    158a:	f002 fe47 	bl	421c <onoff_request>
    158e:	1e7b      	subs	r3, r7, #1
    1590:	2b01      	cmp	r3, #1
    1592:	d82b      	bhi.n	15ec <z_nrf_clock_control_lf_on+0x84>
    1594:	2f01      	cmp	r7, #1
    1596:	d107      	bne.n	15a8 <z_nrf_clock_control_lf_on+0x40>
    1598:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    159c:	f8d3 341c 	ldr.w	r3, [r3, #1052]	; 0x41c
    15a0:	f003 0303 	and.w	r3, r3, #3
    15a4:	2b02      	cmp	r3, #2
    15a6:	d021      	beq.n	15ec <z_nrf_clock_control_lf_on+0x84>
    15a8:	f003 fa01 	bl	49ae <k_is_in_isr>
    15ac:	4605      	mov	r5, r0
    15ae:	b9f8      	cbnz	r0, 15f0 <z_nrf_clock_control_lf_on+0x88>
    15b0:	4b29      	ldr	r3, [pc, #164]	; (1658 <z_nrf_clock_control_lf_on+0xf0>)
    15b2:	781b      	ldrb	r3, [r3, #0]
    15b4:	b1e3      	cbz	r3, 15f0 <z_nrf_clock_control_lf_on+0x88>
    15b6:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    15ba:	2202      	movs	r2, #2
    15bc:	4606      	mov	r6, r0
    15be:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    15c2:	f04f 2450 	mov.w	r4, #1342197760	; 0x50005000
    15c6:	f8df 8094 	ldr.w	r8, [pc, #148]	; 165c <z_nrf_clock_control_lf_on+0xf4>
    15ca:	f8d4 2418 	ldr.w	r2, [r4, #1048]	; 0x418
    15ce:	f8d4 3418 	ldr.w	r3, [r4, #1048]	; 0x418
    15d2:	03d2      	lsls	r2, r2, #15
    15d4:	d515      	bpl.n	1602 <z_nrf_clock_control_lf_on+0x9a>
    15d6:	f003 0303 	and.w	r3, r3, #3
    15da:	2b02      	cmp	r3, #2
    15dc:	d001      	beq.n	15e2 <z_nrf_clock_control_lf_on+0x7a>
    15de:	2f01      	cmp	r7, #1
    15e0:	d10f      	bne.n	1602 <z_nrf_clock_control_lf_on+0x9a>
    15e2:	b36d      	cbz	r5, 1640 <z_nrf_clock_control_lf_on+0xd8>
    15e4:	f386 8811 	msr	BASEPRI, r6
    15e8:	f3bf 8f6f 	isb	sy
    15ec:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    15f0:	f3ef 8611 	mrs	r6, BASEPRI
    15f4:	2320      	movs	r3, #32
    15f6:	f383 8812 	msr	BASEPRI_MAX, r3
    15fa:	f3bf 8f6f 	isb	sy
    15fe:	2501      	movs	r5, #1
    1600:	e7df      	b.n	15c2 <z_nrf_clock_control_lf_on+0x5a>
    1602:	b1c5      	cbz	r5, 1636 <z_nrf_clock_control_lf_on+0xce>
    1604:	4630      	mov	r0, r6
    1606:	f002 feb8 	bl	437a <arch_cpu_atomic_idle>
    160a:	f8d4 3518 	ldr.w	r3, [r4, #1304]	; 0x518
    160e:	b2db      	uxtb	r3, r3
    1610:	2b01      	cmp	r3, #1
    1612:	d1da      	bne.n	15ca <z_nrf_clock_control_lf_on+0x62>
    1614:	f8d4 2104 	ldr.w	r2, [r4, #260]	; 0x104
    1618:	2a00      	cmp	r2, #0
    161a:	d0d6      	beq.n	15ca <z_nrf_clock_control_lf_on+0x62>
    161c:	2200      	movs	r2, #0
    161e:	f8c4 2104 	str.w	r2, [r4, #260]	; 0x104
    1622:	f8d4 2104 	ldr.w	r2, [r4, #260]	; 0x104
    1626:	2202      	movs	r2, #2
    1628:	f8c4 2518 	str.w	r2, [r4, #1304]	; 0x518
    162c:	2220      	movs	r2, #32
    162e:	f8c8 2180 	str.w	r2, [r8, #384]	; 0x180
    1632:	60a3      	str	r3, [r4, #8]
    1634:	e7c9      	b.n	15ca <z_nrf_clock_control_lf_on+0x62>
    1636:	2100      	movs	r1, #0
    1638:	2021      	movs	r0, #33	; 0x21
    163a:	f002 f807 	bl	364c <z_impl_k_sleep>
    163e:	e7e4      	b.n	160a <z_nrf_clock_control_lf_on+0xa2>
    1640:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    1644:	2202      	movs	r2, #2
    1646:	f8c3 2304 	str.w	r2, [r3, #772]	; 0x304
    164a:	e7cf      	b.n	15ec <z_nrf_clock_control_lf_on+0x84>
    164c:	200002e0 	.word	0x200002e0
    1650:	200002d0 	.word	0x200002d0
    1654:	20000300 	.word	0x20000300
    1658:	200003f5 	.word	0x200003f5
    165c:	e000e100 	.word	0xe000e100

00001660 <uart_console_init>:
    1660:	b508      	push	{r3, lr}
    1662:	4807      	ldr	r0, [pc, #28]	; (1680 <uart_console_init+0x20>)
    1664:	f003 f965 	bl	4932 <z_impl_device_is_ready>
    1668:	b138      	cbz	r0, 167a <uart_console_init+0x1a>
    166a:	4806      	ldr	r0, [pc, #24]	; (1684 <uart_console_init+0x24>)
    166c:	f7ff fd46 	bl	10fc <__stdout_hook_install>
    1670:	4804      	ldr	r0, [pc, #16]	; (1684 <uart_console_init+0x24>)
    1672:	f7fe ff25 	bl	4c0 <__printk_hook_install>
    1676:	2000      	movs	r0, #0
    1678:	bd08      	pop	{r3, pc}
    167a:	f06f 0012 	mvn.w	r0, #18
    167e:	e7fb      	b.n	1678 <uart_console_init+0x18>
    1680:	00004ccc 	.word	0x00004ccc
    1684:	00001689 	.word	0x00001689

00001688 <console_out>:
    1688:	280a      	cmp	r0, #10
    168a:	b538      	push	{r3, r4, r5, lr}
    168c:	4604      	mov	r4, r0
    168e:	4d07      	ldr	r5, [pc, #28]	; (16ac <console_out+0x24>)
    1690:	d104      	bne.n	169c <console_out+0x14>
    1692:	68ab      	ldr	r3, [r5, #8]
    1694:	210d      	movs	r1, #13
    1696:	4628      	mov	r0, r5
    1698:	685b      	ldr	r3, [r3, #4]
    169a:	4798      	blx	r3
    169c:	68ab      	ldr	r3, [r5, #8]
    169e:	4803      	ldr	r0, [pc, #12]	; (16ac <console_out+0x24>)
    16a0:	685b      	ldr	r3, [r3, #4]
    16a2:	b2e1      	uxtb	r1, r4
    16a4:	4798      	blx	r3
    16a6:	4620      	mov	r0, r4
    16a8:	bd38      	pop	{r3, r4, r5, pc}
    16aa:	bf00      	nop
    16ac:	00004ccc 	.word	0x00004ccc

000016b0 <gpio_nrfx_pin_interrupt_configure>:
    16b0:	b5f0      	push	{r4, r5, r6, r7, lr}
    16b2:	6840      	ldr	r0, [r0, #4]
    16b4:	f001 041f 	and.w	r4, r1, #31
    16b8:	7b05      	ldrb	r5, [r0, #12]
    16ba:	b087      	sub	sp, #28
    16bc:	ea44 1445 	orr.w	r4, r4, r5, lsl #5
    16c0:	6905      	ldr	r5, [r0, #16]
    16c2:	2d00      	cmp	r5, #0
    16c4:	d063      	beq.n	178e <gpio_nrfx_pin_interrupt_configure+0xde>
    16c6:	f5b2 1f00 	cmp.w	r2, #2097152	; 0x200000
    16ca:	f100 0510 	add.w	r5, r0, #16
    16ce:	d106      	bne.n	16de <gpio_nrfx_pin_interrupt_configure+0x2e>
    16d0:	4621      	mov	r1, r4
    16d2:	4628      	mov	r0, r5
    16d4:	f003 f926 	bl	4924 <nrfx_gpiote_trigger_disable>
    16d8:	2000      	movs	r0, #0
    16da:	b007      	add	sp, #28
    16dc:	bdf0      	pop	{r4, r5, r6, r7, pc}
    16de:	2700      	movs	r7, #0
    16e0:	f5b2 0f80 	cmp.w	r2, #4194304	; 0x400000
    16e4:	ae01      	add	r6, sp, #4
    16e6:	9701      	str	r7, [sp, #4]
    16e8:	6077      	str	r7, [r6, #4]
    16ea:	d139      	bne.n	1760 <gpio_nrfx_pin_interrupt_configure+0xb0>
    16ec:	f1b3 7f00 	cmp.w	r3, #33554432	; 0x2000000
    16f0:	bf14      	ite	ne
    16f2:	2305      	movne	r3, #5
    16f4:	2304      	moveq	r3, #4
    16f6:	f88d 3004 	strb.w	r3, [sp, #4]
    16fa:	2300      	movs	r3, #0
    16fc:	e9cd 6304 	strd	r6, r3, [sp, #16]
    1700:	9303      	str	r3, [sp, #12]
    1702:	6883      	ldr	r3, [r0, #8]
    1704:	fa23 f101 	lsr.w	r1, r3, r1
    1708:	f011 0101 	ands.w	r1, r1, #1
    170c:	d11a      	bne.n	1744 <gpio_nrfx_pin_interrupt_configure+0x94>
    170e:	f1b2 7fa0 	cmp.w	r2, #20971520	; 0x1400000
    1712:	d117      	bne.n	1744 <gpio_nrfx_pin_interrupt_configure+0x94>
    1714:	f004 031f 	and.w	r3, r4, #31
    1718:	0962      	lsrs	r2, r4, #5
    171a:	f103 0380 	add.w	r3, r3, #128	; 0x80
    171e:	d02a      	beq.n	1776 <gpio_nrfx_pin_interrupt_configure+0xc6>
    1720:	2a01      	cmp	r2, #1
    1722:	d13a      	bne.n	179a <gpio_nrfx_pin_interrupt_configure+0xea>
    1724:	4a1e      	ldr	r2, [pc, #120]	; (17a0 <gpio_nrfx_pin_interrupt_configure+0xf0>)
    1726:	f852 3023 	ldr.w	r3, [r2, r3, lsl #2]
    172a:	07db      	lsls	r3, r3, #31
    172c:	d40a      	bmi.n	1744 <gpio_nrfx_pin_interrupt_configure+0x94>
    172e:	f10d 0603 	add.w	r6, sp, #3
    1732:	4632      	mov	r2, r6
    1734:	4621      	mov	r1, r4
    1736:	4628      	mov	r0, r5
    1738:	f001 f994 	bl	2a64 <nrfx_gpiote_channel_get>
    173c:	4b19      	ldr	r3, [pc, #100]	; (17a4 <gpio_nrfx_pin_interrupt_configure+0xf4>)
    173e:	4298      	cmp	r0, r3
    1740:	d01b      	beq.n	177a <gpio_nrfx_pin_interrupt_configure+0xca>
    1742:	9602      	str	r6, [sp, #8]
    1744:	4621      	mov	r1, r4
    1746:	4628      	mov	r0, r5
    1748:	aa03      	add	r2, sp, #12
    174a:	f001 f847 	bl	27dc <nrfx_gpiote_input_configure>
    174e:	4b16      	ldr	r3, [pc, #88]	; (17a8 <gpio_nrfx_pin_interrupt_configure+0xf8>)
    1750:	4298      	cmp	r0, r3
    1752:	d11f      	bne.n	1794 <gpio_nrfx_pin_interrupt_configure+0xe4>
    1754:	2201      	movs	r2, #1
    1756:	4621      	mov	r1, r4
    1758:	4628      	mov	r0, r5
    175a:	f001 f9e5 	bl	2b28 <nrfx_gpiote_trigger_enable>
    175e:	e7bb      	b.n	16d8 <gpio_nrfx_pin_interrupt_configure+0x28>
    1760:	f1b3 6fc0 	cmp.w	r3, #100663296	; 0x6000000
    1764:	d005      	beq.n	1772 <gpio_nrfx_pin_interrupt_configure+0xc2>
    1766:	f1b3 7f00 	cmp.w	r3, #33554432	; 0x2000000
    176a:	bf14      	ite	ne
    176c:	2301      	movne	r3, #1
    176e:	2302      	moveq	r3, #2
    1770:	e7c1      	b.n	16f6 <gpio_nrfx_pin_interrupt_configure+0x46>
    1772:	2303      	movs	r3, #3
    1774:	e7bf      	b.n	16f6 <gpio_nrfx_pin_interrupt_configure+0x46>
    1776:	4a0d      	ldr	r2, [pc, #52]	; (17ac <gpio_nrfx_pin_interrupt_configure+0xfc>)
    1778:	e7d5      	b.n	1726 <gpio_nrfx_pin_interrupt_configure+0x76>
    177a:	4631      	mov	r1, r6
    177c:	4628      	mov	r0, r5
    177e:	f001 f9cd 	bl	2b1c <nrfx_gpiote_channel_alloc>
    1782:	4b09      	ldr	r3, [pc, #36]	; (17a8 <gpio_nrfx_pin_interrupt_configure+0xf8>)
    1784:	4298      	cmp	r0, r3
    1786:	d0dc      	beq.n	1742 <gpio_nrfx_pin_interrupt_configure+0x92>
    1788:	f06f 000b 	mvn.w	r0, #11
    178c:	e7a5      	b.n	16da <gpio_nrfx_pin_interrupt_configure+0x2a>
    178e:	f06f 0085 	mvn.w	r0, #133	; 0x85
    1792:	e7a2      	b.n	16da <gpio_nrfx_pin_interrupt_configure+0x2a>
    1794:	f06f 0015 	mvn.w	r0, #21
    1798:	e79f      	b.n	16da <gpio_nrfx_pin_interrupt_configure+0x2a>
    179a:	f851 3023 	ldr.w	r3, [r1, r3, lsl #2]
    179e:	deff      	udf	#255	; 0xff
    17a0:	50842800 	.word	0x50842800
    17a4:	0bad0004 	.word	0x0bad0004
    17a8:	0bad0000 	.word	0x0bad0000
    17ac:	50842500 	.word	0x50842500

000017b0 <gpio_nrfx_init>:
    17b0:	b538      	push	{r3, r4, r5, lr}
    17b2:	6845      	ldr	r5, [r0, #4]
    17b4:	692b      	ldr	r3, [r5, #16]
    17b6:	b1b3      	cbz	r3, 17e6 <gpio_nrfx_init+0x36>
    17b8:	3510      	adds	r5, #16
    17ba:	4628      	mov	r0, r5
    17bc:	f001 f99e 	bl	2afc <nrfx_gpiote_init_check>
    17c0:	4604      	mov	r4, r0
    17c2:	b980      	cbnz	r0, 17e6 <gpio_nrfx_init+0x36>
    17c4:	4601      	mov	r1, r0
    17c6:	4628      	mov	r0, r5
    17c8:	f001 f966 	bl	2a98 <nrfx_gpiote_init>
    17cc:	4b08      	ldr	r3, [pc, #32]	; (17f0 <gpio_nrfx_init+0x40>)
    17ce:	4298      	cmp	r0, r3
    17d0:	d10b      	bne.n	17ea <gpio_nrfx_init+0x3a>
    17d2:	4622      	mov	r2, r4
    17d4:	4628      	mov	r0, r5
    17d6:	4907      	ldr	r1, [pc, #28]	; (17f4 <gpio_nrfx_init+0x44>)
    17d8:	f001 f93e 	bl	2a58 <nrfx_gpiote_global_callback_set>
    17dc:	4622      	mov	r2, r4
    17de:	2105      	movs	r1, #5
    17e0:	200d      	movs	r0, #13
    17e2:	f7ff f9ef 	bl	bc4 <z_arm_irq_priority_set>
    17e6:	2000      	movs	r0, #0
    17e8:	bd38      	pop	{r3, r4, r5, pc}
    17ea:	f06f 0004 	mvn.w	r0, #4
    17ee:	e7fb      	b.n	17e8 <gpio_nrfx_init+0x38>
    17f0:	0bad0000 	.word	0x0bad0000
    17f4:	000017f9 	.word	0x000017f9

000017f8 <nrfx_gpio_handler>:
    17f8:	0942      	lsrs	r2, r0, #5
    17fa:	4603      	mov	r3, r0
    17fc:	b570      	push	{r4, r5, r6, lr}
    17fe:	d002      	beq.n	1806 <nrfx_gpio_handler+0xe>
    1800:	2a01      	cmp	r2, #1
    1802:	d017      	beq.n	1834 <nrfx_gpio_handler+0x3c>
    1804:	bd70      	pop	{r4, r5, r6, pc}
    1806:	4e0d      	ldr	r6, [pc, #52]	; (183c <nrfx_gpio_handler+0x44>)
    1808:	6932      	ldr	r2, [r6, #16]
    180a:	6851      	ldr	r1, [r2, #4]
    180c:	2900      	cmp	r1, #0
    180e:	d0f9      	beq.n	1804 <nrfx_gpio_handler+0xc>
    1810:	2501      	movs	r5, #1
    1812:	f003 031f 	and.w	r3, r3, #31
    1816:	680c      	ldr	r4, [r1, #0]
    1818:	409d      	lsls	r5, r3
    181a:	2900      	cmp	r1, #0
    181c:	d0f2      	beq.n	1804 <nrfx_gpio_handler+0xc>
    181e:	688a      	ldr	r2, [r1, #8]
    1820:	402a      	ands	r2, r5
    1822:	d002      	beq.n	182a <nrfx_gpio_handler+0x32>
    1824:	4630      	mov	r0, r6
    1826:	684b      	ldr	r3, [r1, #4]
    1828:	4798      	blx	r3
    182a:	b12c      	cbz	r4, 1838 <nrfx_gpio_handler+0x40>
    182c:	6823      	ldr	r3, [r4, #0]
    182e:	4621      	mov	r1, r4
    1830:	461c      	mov	r4, r3
    1832:	e7f2      	b.n	181a <nrfx_gpio_handler+0x22>
    1834:	4e02      	ldr	r6, [pc, #8]	; (1840 <nrfx_gpio_handler+0x48>)
    1836:	e7e7      	b.n	1808 <nrfx_gpio_handler+0x10>
    1838:	4623      	mov	r3, r4
    183a:	e7f8      	b.n	182e <nrfx_gpio_handler+0x36>
    183c:	00004cb8 	.word	0x00004cb8
    1840:	00004ca4 	.word	0x00004ca4

00001844 <gpio_nrfx_pin_configure>:
    1844:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    1848:	f240 3506 	movw	r5, #774	; 0x306
    184c:	6846      	ldr	r6, [r0, #4]
    184e:	06d0      	lsls	r0, r2, #27
    1850:	bf48      	it	mi
    1852:	2003      	movmi	r0, #3
    1854:	7b33      	ldrb	r3, [r6, #12]
    1856:	ea02 0505 	and.w	r5, r2, r5
    185a:	bf58      	it	pl
    185c:	f3c2 1040 	ubfxpl	r0, r2, #5, #1
    1860:	b087      	sub	sp, #28
    1862:	f001 071f 	and.w	r7, r1, #31
    1866:	f5b5 7f83 	cmp.w	r5, #262	; 0x106
    186a:	4614      	mov	r4, r2
    186c:	ea47 1743 	orr.w	r7, r7, r3, lsl #5
    1870:	f88d 0003 	strb.w	r0, [sp, #3]
    1874:	d043      	beq.n	18fe <gpio_nrfx_pin_configure+0xba>
    1876:	d80f      	bhi.n	1898 <gpio_nrfx_pin_configure+0x54>
    1878:	2d06      	cmp	r5, #6
    187a:	d018      	beq.n	18ae <gpio_nrfx_pin_configure+0x6a>
    187c:	d807      	bhi.n	188e <gpio_nrfx_pin_configure+0x4a>
    187e:	b1b5      	cbz	r5, 18ae <gpio_nrfx_pin_configure+0x6a>
    1880:	2d02      	cmp	r5, #2
    1882:	d03e      	beq.n	1902 <gpio_nrfx_pin_configure+0xbe>
    1884:	f06f 0015 	mvn.w	r0, #21
    1888:	b007      	add	sp, #28
    188a:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    188e:	f5b5 7f80 	cmp.w	r5, #256	; 0x100
    1892:	d1f7      	bne.n	1884 <gpio_nrfx_pin_configure+0x40>
    1894:	2501      	movs	r5, #1
    1896:	e00a      	b.n	18ae <gpio_nrfx_pin_configure+0x6a>
    1898:	f240 2202 	movw	r2, #514	; 0x202
    189c:	4295      	cmp	r5, r2
    189e:	d032      	beq.n	1906 <gpio_nrfx_pin_configure+0xc2>
    18a0:	f5b5 7f40 	cmp.w	r5, #768	; 0x300
    18a4:	d031      	beq.n	190a <gpio_nrfx_pin_configure+0xc6>
    18a6:	f5b5 7f00 	cmp.w	r5, #512	; 0x200
    18aa:	d1eb      	bne.n	1884 <gpio_nrfx_pin_configure+0x40>
    18ac:	2502      	movs	r5, #2
    18ae:	0322      	lsls	r2, r4, #12
    18b0:	d52d      	bpl.n	190e <gpio_nrfx_pin_configure+0xca>
    18b2:	2301      	movs	r3, #1
    18b4:	6872      	ldr	r2, [r6, #4]
    18b6:	408b      	lsls	r3, r1
    18b8:	6093      	str	r3, [r2, #8]
    18ba:	6932      	ldr	r2, [r6, #16]
    18bc:	bb82      	cbnz	r2, 1920 <gpio_nrfx_pin_configure+0xdc>
    18be:	f007 031f 	and.w	r3, r7, #31
    18c2:	097f      	lsrs	r7, r7, #5
    18c4:	d02a      	beq.n	191c <gpio_nrfx_pin_configure+0xd8>
    18c6:	2f01      	cmp	r7, #1
    18c8:	d177      	bne.n	19ba <gpio_nrfx_pin_configure+0x176>
    18ca:	4a3e      	ldr	r2, [pc, #248]	; (19c4 <gpio_nrfx_pin_configure+0x180>)
    18cc:	eb02 0283 	add.w	r2, r2, r3, lsl #2
    18d0:	f484 3380 	eor.w	r3, r4, #65536	; 0x10000
    18d4:	f8d2 1200 	ldr.w	r1, [r2, #512]	; 0x200
    18d8:	f3c3 4300 	ubfx	r3, r3, #16, #1
    18dc:	f3c4 4440 	ubfx	r4, r4, #17, #1
    18e0:	ea44 0443 	orr.w	r4, r4, r3, lsl #1
    18e4:	f421 6170 	bic.w	r1, r1, #3840	; 0xf00
    18e8:	ea44 0480 	orr.w	r4, r4, r0, lsl #2
    18ec:	f021 010f 	bic.w	r1, r1, #15
    18f0:	ea44 2305 	orr.w	r3, r4, r5, lsl #8
    18f4:	430b      	orrs	r3, r1
    18f6:	f8c2 3200 	str.w	r3, [r2, #512]	; 0x200
    18fa:	2000      	movs	r0, #0
    18fc:	e7c4      	b.n	1888 <gpio_nrfx_pin_configure+0x44>
    18fe:	2507      	movs	r5, #7
    1900:	e7d5      	b.n	18ae <gpio_nrfx_pin_configure+0x6a>
    1902:	2504      	movs	r5, #4
    1904:	e7d3      	b.n	18ae <gpio_nrfx_pin_configure+0x6a>
    1906:	2505      	movs	r5, #5
    1908:	e7d1      	b.n	18ae <gpio_nrfx_pin_configure+0x6a>
    190a:	2503      	movs	r5, #3
    190c:	e7cf      	b.n	18ae <gpio_nrfx_pin_configure+0x6a>
    190e:	0363      	lsls	r3, r4, #13
    1910:	bf41      	itttt	mi
    1912:	2301      	movmi	r3, #1
    1914:	6872      	ldrmi	r2, [r6, #4]
    1916:	408b      	lslmi	r3, r1
    1918:	60d3      	strmi	r3, [r2, #12]
    191a:	e7ce      	b.n	18ba <gpio_nrfx_pin_configure+0x76>
    191c:	4a2a      	ldr	r2, [pc, #168]	; (19c8 <gpio_nrfx_pin_configure+0x184>)
    191e:	e7d5      	b.n	18cc <gpio_nrfx_pin_configure+0x88>
    1920:	3610      	adds	r6, #16
    1922:	4639      	mov	r1, r7
    1924:	4630      	mov	r0, r6
    1926:	f10d 0202 	add.w	r2, sp, #2
    192a:	f001 f89b 	bl	2a64 <nrfx_gpiote_channel_get>
    192e:	f414 3f40 	tst.w	r4, #196608	; 0x30000
    1932:	4680      	mov	r8, r0
    1934:	d10c      	bne.n	1950 <gpio_nrfx_pin_configure+0x10c>
    1936:	4639      	mov	r1, r7
    1938:	4630      	mov	r0, r6
    193a:	f002 fff1 	bl	4920 <nrfx_gpiote_pin_uninit>
    193e:	4b23      	ldr	r3, [pc, #140]	; (19cc <gpio_nrfx_pin_configure+0x188>)
    1940:	4598      	cmp	r8, r3
    1942:	d1da      	bne.n	18fa <gpio_nrfx_pin_configure+0xb6>
    1944:	4630      	mov	r0, r6
    1946:	f89d 1002 	ldrb.w	r1, [sp, #2]
    194a:	f001 f8e1 	bl	2b10 <nrfx_gpiote_channel_free>
    194e:	e7d4      	b.n	18fa <gpio_nrfx_pin_configure+0xb6>
    1950:	f04f 0900 	mov.w	r9, #0
    1954:	ab01      	add	r3, sp, #4
    1956:	4639      	mov	r1, r7
    1958:	4630      	mov	r0, r6
    195a:	aa03      	add	r2, sp, #12
    195c:	e9cd 3904 	strd	r3, r9, [sp, #16]
    1960:	e9cd 9901 	strd	r9, r9, [sp, #4]
    1964:	f8cd 900c 	str.w	r9, [sp, #12]
    1968:	f000 ff38 	bl	27dc <nrfx_gpiote_input_configure>
    196c:	4b17      	ldr	r3, [pc, #92]	; (19cc <gpio_nrfx_pin_configure+0x188>)
    196e:	4298      	cmp	r0, r3
    1970:	d188      	bne.n	1884 <gpio_nrfx_pin_configure+0x40>
    1972:	f414 3300 	ands.w	r3, r4, #131072	; 0x20000
    1976:	d015      	beq.n	19a4 <gpio_nrfx_pin_configure+0x160>
    1978:	f89d 3003 	ldrb.w	r3, [sp, #3]
    197c:	f484 3480 	eor.w	r4, r4, #65536	; 0x10000
    1980:	f3c4 4400 	ubfx	r4, r4, #16, #1
    1984:	f88d 300e 	strb.w	r3, [sp, #14]
    1988:	4639      	mov	r1, r7
    198a:	464b      	mov	r3, r9
    198c:	4630      	mov	r0, r6
    198e:	aa03      	add	r2, sp, #12
    1990:	f88d 500c 	strb.w	r5, [sp, #12]
    1994:	f88d 400d 	strb.w	r4, [sp, #13]
    1998:	f000 ffdc 	bl	2954 <nrfx_gpiote_output_configure>
    199c:	4b0b      	ldr	r3, [pc, #44]	; (19cc <gpio_nrfx_pin_configure+0x188>)
    199e:	4298      	cmp	r0, r3
    19a0:	d0cd      	beq.n	193e <gpio_nrfx_pin_configure+0xfa>
    19a2:	e76f      	b.n	1884 <gpio_nrfx_pin_configure+0x40>
    19a4:	e9cd 3304 	strd	r3, r3, [sp, #16]
    19a8:	4639      	mov	r1, r7
    19aa:	f10d 0303 	add.w	r3, sp, #3
    19ae:	4630      	mov	r0, r6
    19b0:	aa03      	add	r2, sp, #12
    19b2:	9303      	str	r3, [sp, #12]
    19b4:	f000 ff12 	bl	27dc <nrfx_gpiote_input_configure>
    19b8:	e7f0      	b.n	199c <gpio_nrfx_pin_configure+0x158>
    19ba:	3380      	adds	r3, #128	; 0x80
    19bc:	f852 3023 	ldr.w	r3, [r2, r3, lsl #2]
    19c0:	deff      	udf	#255	; 0xff
    19c2:	bf00      	nop
    19c4:	50842800 	.word	0x50842800
    19c8:	50842500 	.word	0x50842500
    19cc:	0bad0000 	.word	0x0bad0000

000019d0 <nrf_gpio_pin_port_decode>:
    19d0:	6803      	ldr	r3, [r0, #0]
    19d2:	f003 021f 	and.w	r2, r3, #31
    19d6:	095b      	lsrs	r3, r3, #5
    19d8:	6002      	str	r2, [r0, #0]
    19da:	d004      	beq.n	19e6 <nrf_gpio_pin_port_decode+0x16>
    19dc:	2b01      	cmp	r3, #1
    19de:	4803      	ldr	r0, [pc, #12]	; (19ec <nrf_gpio_pin_port_decode+0x1c>)
    19e0:	bf18      	it	ne
    19e2:	2000      	movne	r0, #0
    19e4:	4770      	bx	lr
    19e6:	4802      	ldr	r0, [pc, #8]	; (19f0 <nrf_gpio_pin_port_decode+0x20>)
    19e8:	4770      	bx	lr
    19ea:	bf00      	nop
    19ec:	50842800 	.word	0x50842800
    19f0:	50842500 	.word	0x50842500

000019f4 <pinctrl_configure_pins>:
    19f4:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    19f8:	4615      	mov	r5, r2
    19fa:	4683      	mov	fp, r0
    19fc:	f240 18ff 	movw	r8, #511	; 0x1ff
    1a00:	f8df 9188 	ldr.w	r9, [pc, #392]	; 1b8c <pinctrl_configure_pins+0x198>
    1a04:	f8df a188 	ldr.w	sl, [pc, #392]	; 1b90 <pinctrl_configure_pins+0x19c>
    1a08:	b085      	sub	sp, #20
    1a0a:	eb00 0181 	add.w	r1, r0, r1, lsl #2
    1a0e:	4559      	cmp	r1, fp
    1a10:	d103      	bne.n	1a1a <pinctrl_configure_pins+0x26>
    1a12:	2000      	movs	r0, #0
    1a14:	b005      	add	sp, #20
    1a16:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    1a1a:	f8db 3000 	ldr.w	r3, [fp]
    1a1e:	f3c3 22c3 	ubfx	r2, r3, #11, #4
    1a22:	2a08      	cmp	r2, #8
    1a24:	f3c3 0408 	ubfx	r4, r3, #0, #9
    1a28:	f200 80aa 	bhi.w	1b80 <pinctrl_configure_pins+0x18c>
    1a2c:	0c9b      	lsrs	r3, r3, #18
    1a2e:	4544      	cmp	r4, r8
    1a30:	bf08      	it	eq
    1a32:	f04f 34ff 	moveq.w	r4, #4294967295	; 0xffffffff
    1a36:	f819 7002 	ldrb.w	r7, [r9, r2]
    1a3a:	2b22      	cmp	r3, #34	; 0x22
    1a3c:	f200 80a3 	bhi.w	1b86 <pinctrl_configure_pins+0x192>
    1a40:	e8df f003 	tbb	[pc, r3]
    1a44:	221f1912 	.word	0x221f1912
    1a48:	a1222b25 	.word	0xa1222b25
    1a4c:	3aa1a1a1 	.word	0x3aa1a1a1
    1a50:	a1a1a167 	.word	0xa1a1a167
    1a54:	a1a1a1a1 	.word	0xa1a1a1a1
    1a58:	7f6aa1a1 	.word	0x7f6aa1a1
    1a5c:	a1a18582 	.word	0xa1a18582
    1a60:	928f88a1 	.word	0x928f88a1
    1a64:	9895      	.short	0x9895
    1a66:	9b          	.byte	0x9b
    1a67:	00          	.byte	0x00
    1a68:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    1a6c:	1c60      	adds	r0, r4, #1
    1a6e:	d15d      	bne.n	1b2c <pinctrl_configure_pins+0x138>
    1a70:	f10b 0b04 	add.w	fp, fp, #4
    1a74:	e7cb      	b.n	1a0e <pinctrl_configure_pins+0x1a>
    1a76:	f8c5 4514 	str.w	r4, [r5, #1300]	; 0x514
    1a7a:	1c62      	adds	r2, r4, #1
    1a7c:	d0f8      	beq.n	1a70 <pinctrl_configure_pins+0x7c>
    1a7e:	2600      	movs	r6, #0
    1a80:	e05d      	b.n	1b3e <pinctrl_configure_pins+0x14a>
    1a82:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    1a86:	e7f1      	b.n	1a6c <pinctrl_configure_pins+0x78>
    1a88:	f8c5 4510 	str.w	r4, [r5, #1296]	; 0x510
    1a8c:	e7f5      	b.n	1a7a <pinctrl_configure_pins+0x86>
    1a8e:	1c63      	adds	r3, r4, #1
    1a90:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    1a94:	d0ec      	beq.n	1a70 <pinctrl_configure_pins+0x7c>
    1a96:	2600      	movs	r6, #0
    1a98:	e004      	b.n	1aa4 <pinctrl_configure_pins+0xb0>
    1a9a:	1c66      	adds	r6, r4, #1
    1a9c:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    1aa0:	d0e6      	beq.n	1a70 <pinctrl_configure_pins+0x7c>
    1aa2:	2601      	movs	r6, #1
    1aa4:	a803      	add	r0, sp, #12
    1aa6:	9403      	str	r4, [sp, #12]
    1aa8:	f7ff ff92 	bl	19d0 <nrf_gpio_pin_port_decode>
    1aac:	2201      	movs	r2, #1
    1aae:	9b03      	ldr	r3, [sp, #12]
    1ab0:	fa02 f303 	lsl.w	r3, r2, r3
    1ab4:	60c3      	str	r3, [r0, #12]
    1ab6:	e008      	b.n	1aca <pinctrl_configure_pins+0xd6>
    1ab8:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    1abc:	2f00      	cmp	r7, #0
    1abe:	d1dc      	bne.n	1a7a <pinctrl_configure_pins+0x86>
    1ac0:	1c63      	adds	r3, r4, #1
    1ac2:	d0d5      	beq.n	1a70 <pinctrl_configure_pins+0x7c>
    1ac4:	2600      	movs	r6, #0
    1ac6:	2706      	movs	r7, #6
    1ac8:	4632      	mov	r2, r6
    1aca:	f8db 3000 	ldr.w	r3, [fp]
    1ace:	9403      	str	r4, [sp, #12]
    1ad0:	f403 4000 	and.w	r0, r3, #32768	; 0x8000
    1ad4:	2800      	cmp	r0, #0
    1ad6:	bf18      	it	ne
    1ad8:	2200      	movne	r2, #0
    1ada:	a803      	add	r0, sp, #12
    1adc:	bf18      	it	ne
    1ade:	2601      	movne	r6, #1
    1ae0:	9301      	str	r3, [sp, #4]
    1ae2:	9200      	str	r2, [sp, #0]
    1ae4:	f7ff ff74 	bl	19d0 <nrf_gpio_pin_port_decode>
    1ae8:	9c03      	ldr	r4, [sp, #12]
    1aea:	9b01      	ldr	r3, [sp, #4]
    1aec:	eb00 0084 	add.w	r0, r0, r4, lsl #2
    1af0:	f8d0 4200 	ldr.w	r4, [r0, #512]	; 0x200
    1af4:	f3c3 2c41 	ubfx	ip, r3, #9, #2
    1af8:	9a00      	ldr	r2, [sp, #0]
    1afa:	023b      	lsls	r3, r7, #8
    1afc:	ea43 038c 	orr.w	r3, r3, ip, lsl #2
    1b00:	4313      	orrs	r3, r2
    1b02:	ea04 040a 	and.w	r4, r4, sl
    1b06:	4323      	orrs	r3, r4
    1b08:	ea43 0346 	orr.w	r3, r3, r6, lsl #1
    1b0c:	f8c0 3200 	str.w	r3, [r0, #512]	; 0x200
    1b10:	e7ae      	b.n	1a70 <pinctrl_configure_pins+0x7c>
    1b12:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    1b16:	e7d1      	b.n	1abc <pinctrl_configure_pins+0xc8>
    1b18:	f8c5 4560 	str.w	r4, [r5, #1376]	; 0x560
    1b1c:	1c60      	adds	r0, r4, #1
    1b1e:	f8db 3000 	ldr.w	r3, [fp]
    1b22:	d0a5      	beq.n	1a70 <pinctrl_configure_pins+0x7c>
    1b24:	f3c3 4300 	ubfx	r3, r3, #16, #1
    1b28:	2b00      	cmp	r3, #0
    1b2a:	d0ba      	beq.n	1aa2 <pinctrl_configure_pins+0xae>
    1b2c:	2601      	movs	r6, #1
    1b2e:	a803      	add	r0, sp, #12
    1b30:	9403      	str	r4, [sp, #12]
    1b32:	f7ff ff4d 	bl	19d0 <nrf_gpio_pin_port_decode>
    1b36:	9b03      	ldr	r3, [sp, #12]
    1b38:	fa06 f303 	lsl.w	r3, r6, r3
    1b3c:	6083      	str	r3, [r0, #8]
    1b3e:	4632      	mov	r2, r6
    1b40:	e7c3      	b.n	1aca <pinctrl_configure_pins+0xd6>
    1b42:	f8c5 4564 	str.w	r4, [r5, #1380]	; 0x564
    1b46:	e7e9      	b.n	1b1c <pinctrl_configure_pins+0x128>
    1b48:	f8c5 4568 	str.w	r4, [r5, #1384]	; 0x568
    1b4c:	e7e6      	b.n	1b1c <pinctrl_configure_pins+0x128>
    1b4e:	f8c5 456c 	str.w	r4, [r5, #1388]	; 0x56c
    1b52:	e7e3      	b.n	1b1c <pinctrl_configure_pins+0x128>
    1b54:	f8c5 4524 	str.w	r4, [r5, #1316]	; 0x524
    1b58:	1c62      	adds	r2, r4, #1
    1b5a:	d089      	beq.n	1a70 <pinctrl_configure_pins+0x7c>
    1b5c:	2601      	movs	r6, #1
    1b5e:	2200      	movs	r2, #0
    1b60:	e7b3      	b.n	1aca <pinctrl_configure_pins+0xd6>
    1b62:	f8c5 4528 	str.w	r4, [r5, #1320]	; 0x528
    1b66:	e781      	b.n	1a6c <pinctrl_configure_pins+0x78>
    1b68:	f8c5 4530 	str.w	r4, [r5, #1328]	; 0x530
    1b6c:	e7f4      	b.n	1b58 <pinctrl_configure_pins+0x164>
    1b6e:	f8c5 4534 	str.w	r4, [r5, #1332]	; 0x534
    1b72:	e7f1      	b.n	1b58 <pinctrl_configure_pins+0x164>
    1b74:	f8c5 4538 	str.w	r4, [r5, #1336]	; 0x538
    1b78:	e7ee      	b.n	1b58 <pinctrl_configure_pins+0x164>
    1b7a:	f8c5 453c 	str.w	r4, [r5, #1340]	; 0x53c
    1b7e:	e775      	b.n	1a6c <pinctrl_configure_pins+0x78>
    1b80:	f06f 0015 	mvn.w	r0, #21
    1b84:	e746      	b.n	1a14 <pinctrl_configure_pins+0x20>
    1b86:	f06f 0085 	mvn.w	r0, #133	; 0x85
    1b8a:	e743      	b.n	1a14 <pinctrl_configure_pins+0x20>
    1b8c:	000053b6 	.word	0x000053b6
    1b90:	fffcf0f0 	.word	0xfffcf0f0

00001b94 <uarte_nrfx_poll_out>:
    1b94:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    1b98:	4604      	mov	r4, r0
    1b9a:	460d      	mov	r5, r1
    1b9c:	6847      	ldr	r7, [r0, #4]
    1b9e:	f002 ff06 	bl	49ae <k_is_in_isr>
    1ba2:	f04f 0820 	mov.w	r8, #32
    1ba6:	b988      	cbnz	r0, 1bcc <uarte_nrfx_poll_out+0x38>
    1ba8:	4b26      	ldr	r3, [pc, #152]	; (1c44 <uarte_nrfx_poll_out+0xb0>)
    1baa:	781b      	ldrb	r3, [r3, #0]
    1bac:	b173      	cbz	r3, 1bcc <uarte_nrfx_poll_out+0x38>
    1bae:	2664      	movs	r6, #100	; 0x64
    1bb0:	6860      	ldr	r0, [r4, #4]
    1bb2:	f002 fd2f 	bl	4614 <is_tx_ready.isra.0>
    1bb6:	b9f0      	cbnz	r0, 1bf6 <uarte_nrfx_poll_out+0x62>
    1bb8:	2001      	movs	r0, #1
    1bba:	f002 fd6d 	bl	4698 <nrfx_busy_wait>
    1bbe:	3e01      	subs	r6, #1
    1bc0:	d1f6      	bne.n	1bb0 <uarte_nrfx_poll_out+0x1c>
    1bc2:	2100      	movs	r1, #0
    1bc4:	2021      	movs	r0, #33	; 0x21
    1bc6:	f001 fd41 	bl	364c <z_impl_k_sleep>
    1bca:	e7f0      	b.n	1bae <uarte_nrfx_poll_out+0x1a>
    1bcc:	f3ef 8611 	mrs	r6, BASEPRI
    1bd0:	4631      	mov	r1, r6
    1bd2:	f388 8812 	msr	BASEPRI_MAX, r8
    1bd6:	f3bf 8f6f 	isb	sy
    1bda:	6860      	ldr	r0, [r4, #4]
    1bdc:	f002 fd1a 	bl	4614 <is_tx_ready.isra.0>
    1be0:	b9a8      	cbnz	r0, 1c0e <uarte_nrfx_poll_out+0x7a>
    1be2:	f386 8811 	msr	BASEPRI, r6
    1be6:	f3bf 8f6f 	isb	sy
    1bea:	e7ef      	b.n	1bcc <uarte_nrfx_poll_out+0x38>
    1bec:	f386 8811 	msr	BASEPRI, r6
    1bf0:	f3bf 8f6f 	isb	sy
    1bf4:	e7e5      	b.n	1bc2 <uarte_nrfx_poll_out+0x2e>
    1bf6:	f3ef 8611 	mrs	r6, BASEPRI
    1bfa:	4631      	mov	r1, r6
    1bfc:	f388 8812 	msr	BASEPRI_MAX, r8
    1c00:	f3bf 8f6f 	isb	sy
    1c04:	6860      	ldr	r0, [r4, #4]
    1c06:	f002 fd05 	bl	4614 <is_tx_ready.isra.0>
    1c0a:	2800      	cmp	r0, #0
    1c0c:	d0ee      	beq.n	1bec <uarte_nrfx_poll_out+0x58>
    1c0e:	69fb      	ldr	r3, [r7, #28]
    1c10:	2000      	movs	r0, #0
    1c12:	701d      	strb	r5, [r3, #0]
    1c14:	6863      	ldr	r3, [r4, #4]
    1c16:	69fa      	ldr	r2, [r7, #28]
    1c18:	681b      	ldr	r3, [r3, #0]
    1c1a:	f8c3 2544 	str.w	r2, [r3, #1348]	; 0x544
    1c1e:	2201      	movs	r2, #1
    1c20:	f8c3 2548 	str.w	r2, [r3, #1352]	; 0x548
    1c24:	f8c3 0120 	str.w	r0, [r3, #288]	; 0x120
    1c28:	f8d3 4120 	ldr.w	r4, [r3, #288]	; 0x120
    1c2c:	f8c3 0158 	str.w	r0, [r3, #344]	; 0x158
    1c30:	f8d3 0158 	ldr.w	r0, [r3, #344]	; 0x158
    1c34:	609a      	str	r2, [r3, #8]
    1c36:	f381 8811 	msr	BASEPRI, r1
    1c3a:	f3bf 8f6f 	isb	sy
    1c3e:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    1c42:	bf00      	nop
    1c44:	200003f5 	.word	0x200003f5

00001c48 <uarte_0_init>:
    1c48:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    1c4a:	4605      	mov	r5, r0
    1c4c:	2200      	movs	r2, #0
    1c4e:	2101      	movs	r1, #1
    1c50:	2008      	movs	r0, #8
    1c52:	f7fe ffb7 	bl	bc4 <z_arm_irq_priority_set>
    1c56:	2008      	movs	r0, #8
    1c58:	f7fe ff98 	bl	b8c <arch_irq_enable>
    1c5c:	686b      	ldr	r3, [r5, #4]
    1c5e:	691a      	ldr	r2, [r3, #16]
    1c60:	6818      	ldr	r0, [r3, #0]
    1c62:	f8c0 2524 	str.w	r2, [r0, #1316]	; 0x524
    1c66:	7d99      	ldrb	r1, [r3, #22]
    1c68:	7d5a      	ldrb	r2, [r3, #21]
    1c6a:	430a      	orrs	r2, r1
    1c6c:	8b19      	ldrh	r1, [r3, #24]
    1c6e:	7d1b      	ldrb	r3, [r3, #20]
    1c70:	430b      	orrs	r3, r1
    1c72:	4313      	orrs	r3, r2
    1c74:	f8c0 356c 	str.w	r3, [r0, #1388]	; 0x56c
    1c78:	686e      	ldr	r6, [r5, #4]
    1c7a:	e9d6 4300 	ldrd	r4, r3, [r6]
    1c7e:	f013 0301 	ands.w	r3, r3, #1
    1c82:	d048      	beq.n	1d16 <uarte_0_init+0xce>
    1c84:	692f      	ldr	r7, [r5, #16]
    1c86:	f107 0008 	add.w	r0, r7, #8
    1c8a:	f002 fd18 	bl	46be <nrfx_gppi_channel_alloc>
    1c8e:	4b30      	ldr	r3, [pc, #192]	; (1d50 <uarte_0_init+0x108>)
    1c90:	4298      	cmp	r0, r3
    1c92:	d15a      	bne.n	1d4a <uarte_0_init+0x102>
    1c94:	7a38      	ldrb	r0, [r7, #8]
    1c96:	f104 020c 	add.w	r2, r4, #12
    1c9a:	f504 7190 	add.w	r1, r4, #288	; 0x120
    1c9e:	f002 fd07 	bl	46b0 <nrfx_gppi_channel_endpoints_setup>
    1ca2:	7a38      	ldrb	r0, [r7, #8]
    1ca4:	2701      	movs	r7, #1
    1ca6:	fa07 f000 	lsl.w	r0, r7, r0
    1caa:	f000 fb89 	bl	23c0 <nrfx_gppi_channels_enable>
    1cae:	2308      	movs	r3, #8
    1cb0:	f8c4 3500 	str.w	r3, [r4, #1280]	; 0x500
    1cb4:	69f3      	ldr	r3, [r6, #28]
    1cb6:	f8c4 3544 	str.w	r3, [r4, #1348]	; 0x544
    1cba:	2300      	movs	r3, #0
    1cbc:	f8c4 3548 	str.w	r3, [r4, #1352]	; 0x548
    1cc0:	60a7      	str	r7, [r4, #8]
    1cc2:	f8d4 3158 	ldr.w	r3, [r4, #344]	; 0x158
    1cc6:	2b00      	cmp	r3, #0
    1cc8:	d0fb      	beq.n	1cc2 <uarte_0_init+0x7a>
    1cca:	2100      	movs	r1, #0
    1ccc:	f8c4 1500 	str.w	r1, [r4, #1280]	; 0x500
    1cd0:	686b      	ldr	r3, [r5, #4]
    1cd2:	aa01      	add	r2, sp, #4
    1cd4:	68dc      	ldr	r4, [r3, #12]
    1cd6:	4620      	mov	r0, r4
    1cd8:	f002 fc6f 	bl	45ba <pinctrl_lookup_state>
    1cdc:	2800      	cmp	r0, #0
    1cde:	db05      	blt.n	1cec <uarte_0_init+0xa4>
    1ce0:	9b01      	ldr	r3, [sp, #4]
    1ce2:	6822      	ldr	r2, [r4, #0]
    1ce4:	7919      	ldrb	r1, [r3, #4]
    1ce6:	6818      	ldr	r0, [r3, #0]
    1ce8:	f7ff fe84 	bl	19f4 <pinctrl_configure_pins>
    1cec:	2108      	movs	r1, #8
    1cee:	686a      	ldr	r2, [r5, #4]
    1cf0:	6813      	ldr	r3, [r2, #0]
    1cf2:	f8c3 1500 	str.w	r1, [r3, #1280]	; 0x500
    1cf6:	7a11      	ldrb	r1, [r2, #8]
    1cf8:	b951      	cbnz	r1, 1d10 <uarte_0_init+0xc8>
    1cfa:	6a12      	ldr	r2, [r2, #32]
    1cfc:	f8c3 2534 	str.w	r2, [r3, #1332]	; 0x534
    1d00:	2201      	movs	r2, #1
    1d02:	f8c3 2538 	str.w	r2, [r3, #1336]	; 0x538
    1d06:	f8c3 1110 	str.w	r1, [r3, #272]	; 0x110
    1d0a:	f8d3 1110 	ldr.w	r1, [r3, #272]	; 0x110
    1d0e:	601a      	str	r2, [r3, #0]
    1d10:	2000      	movs	r0, #0
    1d12:	b003      	add	sp, #12
    1d14:	bdf0      	pop	{r4, r5, r6, r7, pc}
    1d16:	2208      	movs	r2, #8
    1d18:	f8c4 2500 	str.w	r2, [r4, #1280]	; 0x500
    1d1c:	69f2      	ldr	r2, [r6, #28]
    1d1e:	f8c4 2544 	str.w	r2, [r4, #1348]	; 0x544
    1d22:	f8c4 3548 	str.w	r3, [r4, #1352]	; 0x548
    1d26:	2301      	movs	r3, #1
    1d28:	60a3      	str	r3, [r4, #8]
    1d2a:	f8d4 3120 	ldr.w	r3, [r4, #288]	; 0x120
    1d2e:	2b00      	cmp	r3, #0
    1d30:	d0fb      	beq.n	1d2a <uarte_0_init+0xe2>
    1d32:	2300      	movs	r3, #0
    1d34:	f8c4 3120 	str.w	r3, [r4, #288]	; 0x120
    1d38:	f8d4 3120 	ldr.w	r3, [r4, #288]	; 0x120
    1d3c:	2301      	movs	r3, #1
    1d3e:	60e3      	str	r3, [r4, #12]
    1d40:	f44f 7380 	mov.w	r3, #256	; 0x100
    1d44:	f8c4 3304 	str.w	r3, [r4, #772]	; 0x304
    1d48:	e7bb      	b.n	1cc2 <uarte_0_init+0x7a>
    1d4a:	f06f 0004 	mvn.w	r0, #4
    1d4e:	e7e0      	b.n	1d12 <uarte_0_init+0xca>
    1d50:	0bad0000 	.word	0x0bad0000

00001d54 <compare_int_lock>:
    1d54:	2301      	movs	r3, #1
    1d56:	4083      	lsls	r3, r0
    1d58:	b570      	push	{r4, r5, r6, lr}
    1d5a:	43dc      	mvns	r4, r3
    1d5c:	4a0b      	ldr	r2, [pc, #44]	; (1d8c <compare_int_lock+0x38>)
    1d5e:	e8d2 1fef 	ldaex	r1, [r2]
    1d62:	ea01 0504 	and.w	r5, r1, r4
    1d66:	e8c2 5fe6 	stlex	r6, r5, [r2]
    1d6a:	2e00      	cmp	r6, #0
    1d6c:	d1f7      	bne.n	1d5e <compare_int_lock+0xa>
    1d6e:	f44f 3280 	mov.w	r2, #65536	; 0x10000
    1d72:	4082      	lsls	r2, r0
    1d74:	4806      	ldr	r0, [pc, #24]	; (1d90 <compare_int_lock+0x3c>)
    1d76:	f8c0 2308 	str.w	r2, [r0, #776]	; 0x308
    1d7a:	f3bf 8f5f 	dmb	sy
    1d7e:	f3bf 8f6f 	isb	sy
    1d82:	420b      	tst	r3, r1
    1d84:	bf14      	ite	ne
    1d86:	2001      	movne	r0, #1
    1d88:	2000      	moveq	r0, #0
    1d8a:	bd70      	pop	{r4, r5, r6, pc}
    1d8c:	200003b0 	.word	0x200003b0
    1d90:	50015000 	.word	0x50015000

00001d94 <sys_clock_timeout_handler>:
    1d94:	b470      	push	{r4, r5, r6}
    1d96:	490e      	ldr	r1, [pc, #56]	; (1dd0 <sys_clock_timeout_handler+0x3c>)
    1d98:	f022 467f 	bic.w	r6, r2, #4278190080	; 0xff000000
    1d9c:	e9d1 3400 	ldrd	r3, r4, [r1]
    1da0:	1ad0      	subs	r0, r2, r3
    1da2:	18c3      	adds	r3, r0, r3
    1da4:	f144 0400 	adc.w	r4, r4, #0
    1da8:	e9c1 3400 	strd	r3, r4, [r1]
    1dac:	f5a6 1300 	sub.w	r3, r6, #2097152	; 0x200000
    1db0:	f5b3 0f40 	cmp.w	r3, #12582912	; 0xc00000
    1db4:	d209      	bcs.n	1dca <sys_clock_timeout_handler+0x36>
    1db6:	4b07      	ldr	r3, [pc, #28]	; (1dd4 <sys_clock_timeout_handler+0x40>)
    1db8:	681b      	ldr	r3, [r3, #0]
    1dba:	0a1a      	lsrs	r2, r3, #8
    1dbc:	061b      	lsls	r3, r3, #24
    1dbe:	199c      	adds	r4, r3, r6
    1dc0:	4b05      	ldr	r3, [pc, #20]	; (1dd8 <sys_clock_timeout_handler+0x44>)
    1dc2:	f142 0500 	adc.w	r5, r2, #0
    1dc6:	e9c3 4500 	strd	r4, r5, [r3]
    1dca:	bc70      	pop	{r4, r5, r6}
    1dcc:	f001 bdc2 	b.w	3954 <sys_clock_announce>
    1dd0:	200000c8 	.word	0x200000c8
    1dd4:	200003b4 	.word	0x200003b4
    1dd8:	200000d0 	.word	0x200000d0

00001ddc <compare_int_unlock>:
    1ddc:	b1d9      	cbz	r1, 1e16 <compare_int_unlock+0x3a>
    1dde:	2301      	movs	r3, #1
    1de0:	4a0d      	ldr	r2, [pc, #52]	; (1e18 <compare_int_unlock+0x3c>)
    1de2:	4083      	lsls	r3, r0
    1de4:	e8d2 cfef 	ldaex	ip, [r2]
    1de8:	ea4c 0c03 	orr.w	ip, ip, r3
    1dec:	e8c2 cfe1 	stlex	r1, ip, [r2]
    1df0:	2900      	cmp	r1, #0
    1df2:	d1f7      	bne.n	1de4 <compare_int_unlock+0x8>
    1df4:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    1df8:	4a08      	ldr	r2, [pc, #32]	; (1e1c <compare_int_unlock+0x40>)
    1dfa:	4083      	lsls	r3, r0
    1dfc:	f8c2 3304 	str.w	r3, [r2, #772]	; 0x304
    1e00:	4b07      	ldr	r3, [pc, #28]	; (1e20 <compare_int_unlock+0x44>)
    1e02:	e8d3 3faf 	lda	r3, [r3]
    1e06:	40c3      	lsrs	r3, r0
    1e08:	07db      	lsls	r3, r3, #31
    1e0a:	bf42      	ittt	mi
    1e0c:	f44f 1200 	movmi.w	r2, #2097152	; 0x200000
    1e10:	4b04      	ldrmi	r3, [pc, #16]	; (1e24 <compare_int_unlock+0x48>)
    1e12:	f8c3 2100 	strmi.w	r2, [r3, #256]	; 0x100
    1e16:	4770      	bx	lr
    1e18:	200003b0 	.word	0x200003b0
    1e1c:	50015000 	.word	0x50015000
    1e20:	200003ac 	.word	0x200003ac
    1e24:	e000e100 	.word	0xe000e100

00001e28 <z_nrf_rtc_timer_read>:
    1e28:	4b0d      	ldr	r3, [pc, #52]	; (1e60 <z_nrf_rtc_timer_read+0x38>)
    1e2a:	6818      	ldr	r0, [r3, #0]
    1e2c:	0a01      	lsrs	r1, r0, #8
    1e2e:	0600      	lsls	r0, r0, #24
    1e30:	f3bf 8f5f 	dmb	sy
    1e34:	4b0b      	ldr	r3, [pc, #44]	; (1e64 <z_nrf_rtc_timer_read+0x3c>)
    1e36:	f8d3 3504 	ldr.w	r3, [r3, #1284]	; 0x504
    1e3a:	1818      	adds	r0, r3, r0
    1e3c:	f141 0100 	adc.w	r1, r1, #0
    1e40:	f5b3 1f80 	cmp.w	r3, #1048576	; 0x100000
    1e44:	d20a      	bcs.n	1e5c <z_nrf_rtc_timer_read+0x34>
    1e46:	4b08      	ldr	r3, [pc, #32]	; (1e68 <z_nrf_rtc_timer_read+0x40>)
    1e48:	e9d3 2300 	ldrd	r2, r3, [r3]
    1e4c:	4290      	cmp	r0, r2
    1e4e:	eb71 0303 	sbcs.w	r3, r1, r3
    1e52:	d203      	bcs.n	1e5c <z_nrf_rtc_timer_read+0x34>
    1e54:	f110 7080 	adds.w	r0, r0, #16777216	; 0x1000000
    1e58:	f141 0100 	adc.w	r1, r1, #0
    1e5c:	4770      	bx	lr
    1e5e:	bf00      	nop
    1e60:	200003b4 	.word	0x200003b4
    1e64:	50015000 	.word	0x50015000
    1e68:	200000d0 	.word	0x200000d0

00001e6c <compare_set>:
    1e6c:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    1e70:	b085      	sub	sp, #20
    1e72:	4616      	mov	r6, r2
    1e74:	461f      	mov	r7, r3
    1e76:	4604      	mov	r4, r0
    1e78:	f89d a040 	ldrb.w	sl, [sp, #64]	; 0x40
    1e7c:	f7ff ff6a 	bl	1d54 <compare_int_lock>
    1e80:	9001      	str	r0, [sp, #4]
    1e82:	f7ff ffd1 	bl	1e28 <z_nrf_rtc_timer_read>
    1e86:	42b0      	cmp	r0, r6
    1e88:	eb71 0307 	sbcs.w	r3, r1, r7
    1e8c:	d252      	bcs.n	1f34 <compare_set+0xc8>
    1e8e:	4b3b      	ldr	r3, [pc, #236]	; (1f7c <compare_set+0x110>)
    1e90:	1a30      	subs	r0, r6, r0
    1e92:	eb67 0101 	sbc.w	r1, r7, r1
    1e96:	4298      	cmp	r0, r3
    1e98:	f171 0100 	sbcs.w	r1, r1, #0
    1e9c:	d24d      	bcs.n	1f3a <compare_set+0xce>
    1e9e:	4b38      	ldr	r3, [pc, #224]	; (1f80 <compare_set+0x114>)
    1ea0:	eb03 1304 	add.w	r3, r3, r4, lsl #4
    1ea4:	e9d3 2302 	ldrd	r2, r3, [r3, #8]
    1ea8:	429f      	cmp	r7, r3
    1eaa:	bf08      	it	eq
    1eac:	4296      	cmpeq	r6, r2
    1eae:	d058      	beq.n	1f62 <compare_set+0xf6>
    1eb0:	f44f 3880 	mov.w	r8, #65536	; 0x10000
    1eb4:	4933      	ldr	r1, [pc, #204]	; (1f84 <compare_set+0x118>)
    1eb6:	fa08 f804 	lsl.w	r8, r8, r4
    1eba:	4620      	mov	r0, r4
    1ebc:	f026 4b7f 	bic.w	fp, r6, #4278190080	; 0xff000000
    1ec0:	f8c1 8348 	str.w	r8, [r1, #840]	; 0x348
    1ec4:	f002 fbd7 	bl	4676 <event_clear>
    1ec8:	f04f 0903 	mov.w	r9, #3
    1ecc:	4658      	mov	r0, fp
    1ece:	f104 0550 	add.w	r5, r4, #80	; 0x50
    1ed2:	00ad      	lsls	r5, r5, #2
    1ed4:	b2ad      	uxth	r5, r5
    1ed6:	f105 2550 	add.w	r5, r5, #1342197760	; 0x50005000
    1eda:	f504 73a8 	add.w	r3, r4, #336	; 0x150
    1ede:	f505 3580 	add.w	r5, r5, #65536	; 0x10000
    1ee2:	9302      	str	r3, [sp, #8]
    1ee4:	9a02      	ldr	r2, [sp, #8]
    1ee6:	f020 437f 	bic.w	r3, r0, #4278190080	; 0xff000000
    1eea:	f841 3022 	str.w	r3, [r1, r2, lsl #2]
    1eee:	f8c1 8344 	str.w	r8, [r1, #836]	; 0x344
    1ef2:	f8d1 3504 	ldr.w	r3, [r1, #1284]	; 0x504
    1ef6:	4a24      	ldr	r2, [pc, #144]	; (1f88 <compare_set+0x11c>)
    1ef8:	1ac0      	subs	r0, r0, r3
    1efa:	3803      	subs	r0, #3
    1efc:	f020 407f 	bic.w	r0, r0, #4278190080	; 0xff000000
    1f00:	4290      	cmp	r0, r2
    1f02:	d92e      	bls.n	1f62 <compare_set+0xf6>
    1f04:	6828      	ldr	r0, [r5, #0]
    1f06:	b168      	cbz	r0, 1f24 <compare_set+0xb8>
    1f08:	f8d1 3504 	ldr.w	r3, [r1, #1284]	; 0x504
    1f0c:	eba3 000b 	sub.w	r0, r3, fp
    1f10:	f020 407f 	bic.w	r0, r0, #4278190080	; 0xff000000
    1f14:	f5b0 0f00 	cmp.w	r0, #8388608	; 0x800000
    1f18:	9303      	str	r3, [sp, #12]
    1f1a:	d922      	bls.n	1f62 <compare_set+0xf6>
    1f1c:	4620      	mov	r0, r4
    1f1e:	f002 fbaa 	bl	4676 <event_clear>
    1f22:	9b03      	ldr	r3, [sp, #12]
    1f24:	f1ba 0f00 	cmp.w	sl, #0
    1f28:	d107      	bne.n	1f3a <compare_set+0xce>
    1f2a:	eb09 0003 	add.w	r0, r9, r3
    1f2e:	f109 0901 	add.w	r9, r9, #1
    1f32:	e7d7      	b.n	1ee4 <compare_set+0x78>
    1f34:	f1ba 0f00 	cmp.w	sl, #0
    1f38:	d009      	beq.n	1f4e <compare_set+0xe2>
    1f3a:	f06f 0515 	mvn.w	r5, #21
    1f3e:	4620      	mov	r0, r4
    1f40:	9901      	ldr	r1, [sp, #4]
    1f42:	f7ff ff4b 	bl	1ddc <compare_int_unlock>
    1f46:	4628      	mov	r0, r5
    1f48:	b005      	add	sp, #20
    1f4a:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    1f4e:	2301      	movs	r3, #1
    1f50:	4a0e      	ldr	r2, [pc, #56]	; (1f8c <compare_set+0x120>)
    1f52:	40a3      	lsls	r3, r4
    1f54:	e8d2 0fef 	ldaex	r0, [r2]
    1f58:	4318      	orrs	r0, r3
    1f5a:	e8c2 0fe1 	stlex	r1, r0, [r2]
    1f5e:	2900      	cmp	r1, #0
    1f60:	d1f8      	bne.n	1f54 <compare_set+0xe8>
    1f62:	4907      	ldr	r1, [pc, #28]	; (1f80 <compare_set+0x114>)
    1f64:	980e      	ldr	r0, [sp, #56]	; 0x38
    1f66:	0123      	lsls	r3, r4, #4
    1f68:	50c8      	str	r0, [r1, r3]
    1f6a:	9b0f      	ldr	r3, [sp, #60]	; 0x3c
    1f6c:	eb01 1204 	add.w	r2, r1, r4, lsl #4
    1f70:	2500      	movs	r5, #0
    1f72:	e9c2 6702 	strd	r6, r7, [r2, #8]
    1f76:	6053      	str	r3, [r2, #4]
    1f78:	e7e1      	b.n	1f3e <compare_set+0xd2>
    1f7a:	bf00      	nop
    1f7c:	00800001 	.word	0x00800001
    1f80:	200000b8 	.word	0x200000b8
    1f84:	50015000 	.word	0x50015000
    1f88:	007ffffd 	.word	0x007ffffd
    1f8c:	200003ac 	.word	0x200003ac

00001f90 <sys_clock_driver_init>:
    1f90:	b57f      	push	{r0, r1, r2, r3, r4, r5, r6, lr}
    1f92:	2500      	movs	r5, #0
    1f94:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    1f98:	f04f 31ff 	mov.w	r1, #4294967295	; 0xffffffff
    1f9c:	4c19      	ldr	r4, [pc, #100]	; (2004 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x4>)
    1f9e:	4b1a      	ldr	r3, [pc, #104]	; (2008 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x8>)
    1fa0:	2602      	movs	r6, #2
    1fa2:	f8c4 3308 	str.w	r3, [r4, #776]	; 0x308
    1fa6:	f8c4 3348 	str.w	r3, [r4, #840]	; 0x348
    1faa:	4b18      	ldr	r3, [pc, #96]	; (200c <CONFIG_NRF_SPU_RAM_REGION_SIZE+0xc>)
    1fac:	f8c4 5508 	str.w	r5, [r4, #1288]	; 0x508
    1fb0:	e9c3 0102 	strd	r0, r1, [r3, #8]
    1fb4:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    1fb8:	f44f 1200 	mov.w	r2, #2097152	; 0x200000
    1fbc:	f8c4 3304 	str.w	r3, [r4, #772]	; 0x304
    1fc0:	4b13      	ldr	r3, [pc, #76]	; (2010 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x10>)
    1fc2:	2101      	movs	r1, #1
    1fc4:	f8c4 6304 	str.w	r6, [r4, #772]	; 0x304
    1fc8:	2015      	movs	r0, #21
    1fca:	f8c3 2180 	str.w	r2, [r3, #384]	; 0x180
    1fce:	462a      	mov	r2, r5
    1fd0:	f7fe fdf8 	bl	bc4 <z_arm_irq_priority_set>
    1fd4:	2015      	movs	r0, #21
    1fd6:	f7fe fdd9 	bl	b8c <arch_irq_enable>
    1fda:	2301      	movs	r3, #1
    1fdc:	4a0d      	ldr	r2, [pc, #52]	; (2014 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x14>)
    1fde:	60a3      	str	r3, [r4, #8]
    1fe0:	6023      	str	r3, [r4, #0]
    1fe2:	6013      	str	r3, [r2, #0]
    1fe4:	4b0c      	ldr	r3, [pc, #48]	; (2018 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x18>)
    1fe6:	4a0d      	ldr	r2, [pc, #52]	; (201c <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x1c>)
    1fe8:	9300      	str	r3, [sp, #0]
    1fea:	4628      	mov	r0, r5
    1fec:	2300      	movs	r3, #0
    1fee:	e9cd 5501 	strd	r5, r5, [sp, #4]
    1ff2:	f7ff ff3b 	bl	1e6c <compare_set>
    1ff6:	4630      	mov	r0, r6
    1ff8:	f7ff fab6 	bl	1568 <z_nrf_clock_control_lf_on>
    1ffc:	4628      	mov	r0, r5
    1ffe:	b004      	add	sp, #16
    2000:	bd70      	pop	{r4, r5, r6, pc}
    2002:	bf00      	nop
    2004:	50015000 	.word	0x50015000
    2008:	000f0003 	.word	0x000f0003
    200c:	200000b8 	.word	0x200000b8
    2010:	e000e100 	.word	0xe000e100
    2014:	200003b0 	.word	0x200003b0
    2018:	00001d95 	.word	0x00001d95
    201c:	007fffff 	.word	0x007fffff

00002020 <rtc_nrf_isr>:
    2020:	e92d 43f7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
    2024:	4b2e      	ldr	r3, [pc, #184]	; (20e0 <rtc_nrf_isr+0xc0>)
    2026:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    202a:	0790      	lsls	r0, r2, #30
    202c:	d50b      	bpl.n	2046 <rtc_nrf_isr+0x26>
    202e:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    2032:	b142      	cbz	r2, 2046 <rtc_nrf_isr+0x26>
    2034:	2200      	movs	r2, #0
    2036:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    203a:	4a2a      	ldr	r2, [pc, #168]	; (20e4 <rtc_nrf_isr+0xc4>)
    203c:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    2040:	6813      	ldr	r3, [r2, #0]
    2042:	3301      	adds	r3, #1
    2044:	6013      	str	r3, [r2, #0]
    2046:	4a26      	ldr	r2, [pc, #152]	; (20e0 <rtc_nrf_isr+0xc0>)
    2048:	f8d2 3304 	ldr.w	r3, [r2, #772]	; 0x304
    204c:	03d9      	lsls	r1, r3, #15
    204e:	d526      	bpl.n	209e <rtc_nrf_isr+0x7e>
    2050:	4b25      	ldr	r3, [pc, #148]	; (20e8 <rtc_nrf_isr+0xc8>)
    2052:	e8d3 1fef 	ldaex	r1, [r3]
    2056:	f021 0001 	bic.w	r0, r1, #1
    205a:	e8c3 0fe4 	stlex	r4, r0, [r3]
    205e:	2c00      	cmp	r4, #0
    2060:	d1f7      	bne.n	2052 <rtc_nrf_isr+0x32>
    2062:	07cb      	lsls	r3, r1, #31
    2064:	d402      	bmi.n	206c <rtc_nrf_isr+0x4c>
    2066:	f8d2 3140 	ldr.w	r3, [r2, #320]	; 0x140
    206a:	b1c3      	cbz	r3, 209e <rtc_nrf_isr+0x7e>
    206c:	2500      	movs	r5, #0
    206e:	4c1c      	ldr	r4, [pc, #112]	; (20e0 <rtc_nrf_isr+0xc0>)
    2070:	f8c4 5140 	str.w	r5, [r4, #320]	; 0x140
    2074:	f8d4 3140 	ldr.w	r3, [r4, #320]	; 0x140
    2078:	f7ff fed6 	bl	1e28 <z_nrf_rtc_timer_read>
    207c:	f3ef 8211 	mrs	r2, BASEPRI
    2080:	2320      	movs	r3, #32
    2082:	f383 8812 	msr	BASEPRI_MAX, r3
    2086:	f3bf 8f6f 	isb	sy
    208a:	4b18      	ldr	r3, [pc, #96]	; (20ec <rtc_nrf_isr+0xcc>)
    208c:	e9d3 6702 	ldrd	r6, r7, [r3, #8]
    2090:	42b0      	cmp	r0, r6
    2092:	41b9      	sbcs	r1, r7
    2094:	d206      	bcs.n	20a4 <rtc_nrf_isr+0x84>
    2096:	f382 8811 	msr	BASEPRI, r2
    209a:	f3bf 8f6f 	isb	sy
    209e:	b003      	add	sp, #12
    20a0:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    20a4:	f04f 38ff 	mov.w	r8, #4294967295	; 0xffffffff
    20a8:	e9d3 1000 	ldrd	r1, r0, [r3]
    20ac:	f04f 39ff 	mov.w	r9, #4294967295	; 0xffffffff
    20b0:	601d      	str	r5, [r3, #0]
    20b2:	e9c3 8902 	strd	r8, r9, [r3, #8]
    20b6:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    20ba:	f8c4 3348 	str.w	r3, [r4, #840]	; 0x348
    20be:	f8c4 5140 	str.w	r5, [r4, #320]	; 0x140
    20c2:	f8d4 3140 	ldr.w	r3, [r4, #320]	; 0x140
    20c6:	f382 8811 	msr	BASEPRI, r2
    20ca:	f3bf 8f6f 	isb	sy
    20ce:	2900      	cmp	r1, #0
    20d0:	d0e5      	beq.n	209e <rtc_nrf_isr+0x7e>
    20d2:	9000      	str	r0, [sp, #0]
    20d4:	4632      	mov	r2, r6
    20d6:	463b      	mov	r3, r7
    20d8:	4628      	mov	r0, r5
    20da:	4788      	blx	r1
    20dc:	e7df      	b.n	209e <rtc_nrf_isr+0x7e>
    20de:	bf00      	nop
    20e0:	50015000 	.word	0x50015000
    20e4:	200003b4 	.word	0x200003b4
    20e8:	200003ac 	.word	0x200003ac
    20ec:	200000b8 	.word	0x200000b8

000020f0 <sys_clock_set_timeout>:
    20f0:	b530      	push	{r4, r5, lr}
    20f2:	1c43      	adds	r3, r0, #1
    20f4:	4c12      	ldr	r4, [pc, #72]	; (2140 <sys_clock_set_timeout+0x50>)
    20f6:	b085      	sub	sp, #20
    20f8:	d005      	beq.n	2106 <sys_clock_set_timeout+0x16>
    20fa:	4284      	cmp	r4, r0
    20fc:	bfa8      	it	ge
    20fe:	4604      	movge	r4, r0
    2100:	2c01      	cmp	r4, #1
    2102:	bfb8      	it	lt
    2104:	2401      	movlt	r4, #1
    2106:	f7ff fe8f 	bl	1e28 <z_nrf_rtc_timer_read>
    210a:	4b0e      	ldr	r3, [pc, #56]	; (2144 <sys_clock_set_timeout+0x54>)
    210c:	4d0c      	ldr	r5, [pc, #48]	; (2140 <sys_clock_set_timeout+0x50>)
    210e:	e9d3 1300 	ldrd	r1, r3, [r3]
    2112:	1a40      	subs	r0, r0, r1
    2114:	f5b0 0f00 	cmp.w	r0, #8388608	; 0x800000
    2118:	d20f      	bcs.n	213a <sys_clock_set_timeout+0x4a>
    211a:	1822      	adds	r2, r4, r0
    211c:	42aa      	cmp	r2, r5
    211e:	bf28      	it	cs
    2120:	462a      	movcs	r2, r5
    2122:	2000      	movs	r0, #0
    2124:	1852      	adds	r2, r2, r1
    2126:	4908      	ldr	r1, [pc, #32]	; (2148 <sys_clock_set_timeout+0x58>)
    2128:	e9cd 0001 	strd	r0, r0, [sp, #4]
    212c:	9100      	str	r1, [sp, #0]
    212e:	f143 0300 	adc.w	r3, r3, #0
    2132:	f7ff fe9b 	bl	1e6c <compare_set>
    2136:	b005      	add	sp, #20
    2138:	bd30      	pop	{r4, r5, pc}
    213a:	462a      	mov	r2, r5
    213c:	e7f1      	b.n	2122 <sys_clock_set_timeout+0x32>
    213e:	bf00      	nop
    2140:	007fffff 	.word	0x007fffff
    2144:	200000c8 	.word	0x200000c8
    2148:	00001d95 	.word	0x00001d95

0000214c <sys_clock_elapsed>:
    214c:	b508      	push	{r3, lr}
    214e:	f7ff fe6b 	bl	1e28 <z_nrf_rtc_timer_read>
    2152:	4b02      	ldr	r3, [pc, #8]	; (215c <sys_clock_elapsed+0x10>)
    2154:	681b      	ldr	r3, [r3, #0]
    2156:	1ac0      	subs	r0, r0, r3
    2158:	bd08      	pop	{r3, pc}
    215a:	bf00      	nop
    215c:	200000c8 	.word	0x200000c8

00002160 <nrf53_errata_42>:
    2160:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    2164:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    2168:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    216c:	2a07      	cmp	r2, #7
    216e:	d105      	bne.n	217c <nrf53_errata_42+0x1c>
    2170:	3b02      	subs	r3, #2
    2172:	2b03      	cmp	r3, #3
    2174:	d802      	bhi.n	217c <nrf53_errata_42+0x1c>
    2176:	4a02      	ldr	r2, [pc, #8]	; (2180 <nrf53_errata_42+0x20>)
    2178:	5cd0      	ldrb	r0, [r2, r3]
    217a:	4770      	bx	lr
    217c:	2000      	movs	r0, #0
    217e:	4770      	bx	lr
    2180:	000053d1 	.word	0x000053d1

00002184 <SystemInit>:
    2184:	b508      	push	{r3, lr}
    2186:	f7ff ffeb 	bl	2160 <nrf53_errata_42>
    218a:	b158      	cbz	r0, 21a4 <SystemInit+0x20>
    218c:	4b64      	ldr	r3, [pc, #400]	; (2320 <SystemInit+0x19c>)
    218e:	f8d3 2a20 	ldr.w	r2, [r3, #2592]	; 0xa20
    2192:	b93a      	cbnz	r2, 21a4 <SystemInit+0x20>
    2194:	210d      	movs	r1, #13
    2196:	f8c3 1a20 	str.w	r1, [r3, #2592]	; 0xa20
    219a:	2101      	movs	r1, #1
    219c:	f8c3 191c 	str.w	r1, [r3, #2332]	; 0x91c
    21a0:	f8c3 291c 	str.w	r2, [r3, #2332]	; 0x91c
    21a4:	2200      	movs	r2, #0
    21a6:	00d3      	lsls	r3, r2, #3
    21a8:	f503 037f 	add.w	r3, r3, #16711680	; 0xff0000
    21ac:	f8d3 1300 	ldr.w	r1, [r3, #768]	; 0x300
    21b0:	3101      	adds	r1, #1
    21b2:	d007      	beq.n	21c4 <SystemInit+0x40>
    21b4:	f8d3 1300 	ldr.w	r1, [r3, #768]	; 0x300
    21b8:	3201      	adds	r2, #1
    21ba:	f8d3 3304 	ldr.w	r3, [r3, #772]	; 0x304
    21be:	2a20      	cmp	r2, #32
    21c0:	600b      	str	r3, [r1, #0]
    21c2:	d1f0      	bne.n	21a6 <SystemInit+0x22>
    21c4:	f7ff ffcc 	bl	2160 <nrf53_errata_42>
    21c8:	2800      	cmp	r0, #0
    21ca:	f040 80a0 	bne.w	230e <SystemInit+0x18a>
    21ce:	f7ff ffc7 	bl	2160 <nrf53_errata_42>
    21d2:	b140      	cbz	r0, 21e6 <SystemInit+0x62>
    21d4:	4b53      	ldr	r3, [pc, #332]	; (2324 <SystemInit+0x1a0>)
    21d6:	4a54      	ldr	r2, [pc, #336]	; (2328 <SystemInit+0x1a4>)
    21d8:	f8c3 2530 	str.w	r2, [r3, #1328]	; 0x530
    21dc:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    21e0:	2201      	movs	r2, #1
    21e2:	f8c3 2558 	str.w	r2, [r3, #1368]	; 0x558
    21e6:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    21ea:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    21ee:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    21f2:	2a07      	cmp	r2, #7
    21f4:	d109      	bne.n	220a <SystemInit+0x86>
    21f6:	3b02      	subs	r3, #2
    21f8:	2b03      	cmp	r3, #3
    21fa:	d806      	bhi.n	220a <SystemInit+0x86>
    21fc:	4a4b      	ldr	r2, [pc, #300]	; (232c <SystemInit+0x1a8>)
    21fe:	5cd3      	ldrb	r3, [r2, r3]
    2200:	b11b      	cbz	r3, 220a <SystemInit+0x86>
    2202:	2200      	movs	r2, #0
    2204:	4b4a      	ldr	r3, [pc, #296]	; (2330 <SystemInit+0x1ac>)
    2206:	f8c3 254c 	str.w	r2, [r3, #1356]	; 0x54c
    220a:	f7ff ffa9 	bl	2160 <nrf53_errata_42>
    220e:	b150      	cbz	r0, 2226 <SystemInit+0xa2>
    2210:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2214:	f8d3 2400 	ldr.w	r2, [r3, #1024]	; 0x400
    2218:	07d1      	lsls	r1, r2, #31
    221a:	bf42      	ittt	mi
    221c:	2200      	movmi	r2, #0
    221e:	f8c3 2114 	strmi.w	r2, [r3, #276]	; 0x114
    2222:	f8c3 2118 	strmi.w	r2, [r3, #280]	; 0x118
    2226:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    222a:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    222e:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    2232:	2a07      	cmp	r2, #7
    2234:	d109      	bne.n	224a <SystemInit+0xc6>
    2236:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    223a:	f8d3 2400 	ldr.w	r2, [r3, #1024]	; 0x400
    223e:	07d2      	lsls	r2, r2, #31
    2240:	bf44      	itt	mi
    2242:	f06f 0201 	mvnmi.w	r2, #1
    2246:	f8c3 2400 	strmi.w	r2, [r3, #1024]	; 0x400
    224a:	f7ff ff89 	bl	2160 <nrf53_errata_42>
    224e:	b118      	cbz	r0, 2258 <SystemInit+0xd4>
    2250:	2265      	movs	r2, #101	; 0x65
    2252:	4b33      	ldr	r3, [pc, #204]	; (2320 <SystemInit+0x19c>)
    2254:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    2258:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    225c:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    2260:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    2264:	2a07      	cmp	r2, #7
    2266:	d116      	bne.n	2296 <SystemInit+0x112>
    2268:	4b31      	ldr	r3, [pc, #196]	; (2330 <SystemInit+0x1ac>)
    226a:	f8d3 3420 	ldr.w	r3, [r3, #1056]	; 0x420
    226e:	2b00      	cmp	r3, #0
    2270:	da11      	bge.n	2296 <SystemInit+0x112>
    2272:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2276:	2203      	movs	r2, #3
    2278:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    227c:	2201      	movs	r2, #1
    227e:	609a      	str	r2, [r3, #8]
    2280:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    2284:	2a00      	cmp	r2, #0
    2286:	d0fb      	beq.n	2280 <SystemInit+0xfc>
    2288:	2200      	movs	r2, #0
    228a:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    228e:	2201      	movs	r2, #1
    2290:	60da      	str	r2, [r3, #12]
    2292:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    2296:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    229a:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    229e:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    22a2:	2a07      	cmp	r2, #7
    22a4:	d123      	bne.n	22ee <SystemInit+0x16a>
    22a6:	3b02      	subs	r3, #2
    22a8:	2b03      	cmp	r3, #3
    22aa:	d802      	bhi.n	22b2 <SystemInit+0x12e>
    22ac:	4a21      	ldr	r2, [pc, #132]	; (2334 <SystemInit+0x1b0>)
    22ae:	5cd3      	ldrb	r3, [r2, r3]
    22b0:	b1eb      	cbz	r3, 22ee <SystemInit+0x16a>
    22b2:	227e      	movs	r2, #126	; 0x7e
    22b4:	4b1a      	ldr	r3, [pc, #104]	; (2320 <SystemInit+0x19c>)
    22b6:	491b      	ldr	r1, [pc, #108]	; (2324 <SystemInit+0x1a0>)
    22b8:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    22bc:	f8c3 293c 	str.w	r2, [r3, #2364]	; 0x93c
    22c0:	237f      	movs	r3, #127	; 0x7f
    22c2:	4a1d      	ldr	r2, [pc, #116]	; (2338 <SystemInit+0x1b4>)
    22c4:	f8c2 3118 	str.w	r3, [r2, #280]	; 0x118
    22c8:	2300      	movs	r3, #0
    22ca:	f8c1 3e04 	str.w	r3, [r1, #3588]	; 0xe04
    22ce:	f8c1 3e08 	str.w	r3, [r1, #3592]	; 0xe08
    22d2:	f501 2148 	add.w	r1, r1, #819200	; 0xc8000
    22d6:	f8c1 3110 	str.w	r3, [r1, #272]	; 0x110
    22da:	f8c2 3124 	str.w	r3, [r2, #292]	; 0x124
    22de:	f8c2 312c 	str.w	r3, [r2, #300]	; 0x12c
    22e2:	f502 12ff 	add.w	r2, r2, #2088960	; 0x1fe000
    22e6:	f502 5280 	add.w	r2, r2, #4096	; 0x1000
    22ea:	f8c2 32a0 	str.w	r3, [r2, #672]	; 0x2a0
    22ee:	4a13      	ldr	r2, [pc, #76]	; (233c <SystemInit+0x1b8>)
    22f0:	f8d2 308c 	ldr.w	r3, [r2, #140]	; 0x8c
    22f4:	f443 6340 	orr.w	r3, r3, #3072	; 0xc00
    22f8:	f8c2 308c 	str.w	r3, [r2, #140]	; 0x8c
    22fc:	4a10      	ldr	r2, [pc, #64]	; (2340 <SystemInit+0x1bc>)
    22fe:	4b11      	ldr	r3, [pc, #68]	; (2344 <SystemInit+0x1c0>)
    2300:	6811      	ldr	r1, [r2, #0]
    2302:	f8c3 1544 	str.w	r1, [r3, #1348]	; 0x544
    2306:	69d2      	ldr	r2, [r2, #28]
    2308:	f8c3 254c 	str.w	r2, [r3, #1356]	; 0x54c
    230c:	bd08      	pop	{r3, pc}
    230e:	2229      	movs	r2, #41	; 0x29
    2310:	4b03      	ldr	r3, [pc, #12]	; (2320 <SystemInit+0x19c>)
    2312:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    2316:	2203      	movs	r2, #3
    2318:	f8c3 273c 	str.w	r2, [r3, #1852]	; 0x73c
    231c:	e757      	b.n	21ce <SystemInit+0x4a>
    231e:	bf00      	nop
    2320:	50004000 	.word	0x50004000
    2324:	50039000 	.word	0x50039000
    2328:	beef0044 	.word	0xbeef0044
    232c:	000053cd 	.word	0x000053cd
    2330:	50032000 	.word	0x50032000
    2334:	000053c9 	.word	0x000053c9
    2338:	50002000 	.word	0x50002000
    233c:	e000ed00 	.word	0xe000ed00
    2340:	00ff8000 	.word	0x00ff8000
    2344:	50006000 	.word	0x50006000

00002348 <nrfx_flag32_alloc>:
    2348:	b530      	push	{r4, r5, lr}
    234a:	6804      	ldr	r4, [r0, #0]
    234c:	b1ac      	cbz	r4, 237a <nrfx_flag32_alloc+0x32>
    234e:	fab4 f384 	clz	r3, r4
    2352:	2201      	movs	r2, #1
    2354:	f1c3 031f 	rsb	r3, r3, #31
    2358:	b2db      	uxtb	r3, r3
    235a:	409a      	lsls	r2, r3
    235c:	ea24 0202 	bic.w	r2, r4, r2
    2360:	e8d0 5fef 	ldaex	r5, [r0]
    2364:	42a5      	cmp	r5, r4
    2366:	d104      	bne.n	2372 <nrfx_flag32_alloc+0x2a>
    2368:	e8c0 2fec 	stlex	ip, r2, [r0]
    236c:	f1bc 0f00 	cmp.w	ip, #0
    2370:	d1f6      	bne.n	2360 <nrfx_flag32_alloc+0x18>
    2372:	d1ea      	bne.n	234a <nrfx_flag32_alloc+0x2>
    2374:	4802      	ldr	r0, [pc, #8]	; (2380 <nrfx_flag32_alloc+0x38>)
    2376:	700b      	strb	r3, [r1, #0]
    2378:	bd30      	pop	{r4, r5, pc}
    237a:	4802      	ldr	r0, [pc, #8]	; (2384 <nrfx_flag32_alloc+0x3c>)
    237c:	e7fc      	b.n	2378 <nrfx_flag32_alloc+0x30>
    237e:	bf00      	nop
    2380:	0bad0000 	.word	0x0bad0000
    2384:	0bad0002 	.word	0x0bad0002

00002388 <nrfx_flag32_free>:
    2388:	b510      	push	{r4, lr}
    238a:	6803      	ldr	r3, [r0, #0]
    238c:	40cb      	lsrs	r3, r1
    238e:	07db      	lsls	r3, r3, #31
    2390:	d410      	bmi.n	23b4 <nrfx_flag32_free+0x2c>
    2392:	2301      	movs	r3, #1
    2394:	408b      	lsls	r3, r1
    2396:	6802      	ldr	r2, [r0, #0]
    2398:	ea43 0102 	orr.w	r1, r3, r2
    239c:	e8d0 4fef 	ldaex	r4, [r0]
    23a0:	4294      	cmp	r4, r2
    23a2:	d104      	bne.n	23ae <nrfx_flag32_free+0x26>
    23a4:	e8c0 1fec 	stlex	ip, r1, [r0]
    23a8:	f1bc 0f00 	cmp.w	ip, #0
    23ac:	d1f6      	bne.n	239c <nrfx_flag32_free+0x14>
    23ae:	d1f2      	bne.n	2396 <nrfx_flag32_free+0xe>
    23b0:	4801      	ldr	r0, [pc, #4]	; (23b8 <nrfx_flag32_free+0x30>)
    23b2:	bd10      	pop	{r4, pc}
    23b4:	4801      	ldr	r0, [pc, #4]	; (23bc <nrfx_flag32_free+0x34>)
    23b6:	e7fc      	b.n	23b2 <nrfx_flag32_free+0x2a>
    23b8:	0bad0000 	.word	0x0bad0000
    23bc:	0bad0004 	.word	0x0bad0004

000023c0 <nrfx_gppi_channels_enable>:
    23c0:	4b01      	ldr	r3, [pc, #4]	; (23c8 <nrfx_gppi_channels_enable+0x8>)
    23c2:	f8c3 0504 	str.w	r0, [r3, #1284]	; 0x504
    23c6:	4770      	bx	lr
    23c8:	50017000 	.word	0x50017000

000023cc <nrfx_clock_init>:
    23cc:	4b04      	ldr	r3, [pc, #16]	; (23e0 <nrfx_clock_init+0x14>)
    23ce:	791a      	ldrb	r2, [r3, #4]
    23d0:	b922      	cbnz	r2, 23dc <nrfx_clock_init+0x10>
    23d2:	2201      	movs	r2, #1
    23d4:	6018      	str	r0, [r3, #0]
    23d6:	711a      	strb	r2, [r3, #4]
    23d8:	4802      	ldr	r0, [pc, #8]	; (23e4 <nrfx_clock_init+0x18>)
    23da:	4770      	bx	lr
    23dc:	4802      	ldr	r0, [pc, #8]	; (23e8 <nrfx_clock_init+0x1c>)
    23de:	4770      	bx	lr
    23e0:	200003b8 	.word	0x200003b8
    23e4:	0bad0000 	.word	0x0bad0000
    23e8:	0bad000c 	.word	0x0bad000c

000023ec <nrfx_clock_enable>:
    23ec:	b508      	push	{r3, lr}
    23ee:	4b0a      	ldr	r3, [pc, #40]	; (2418 <nrfx_clock_enable+0x2c>)
    23f0:	681b      	ldr	r3, [r3, #0]
    23f2:	b133      	cbz	r3, 2402 <nrfx_clock_enable+0x16>
    23f4:	2005      	movs	r0, #5
    23f6:	f7fe fbd7 	bl	ba8 <arch_irq_is_enabled>
    23fa:	b910      	cbnz	r0, 2402 <nrfx_clock_enable+0x16>
    23fc:	2005      	movs	r0, #5
    23fe:	f7fe fbc5 	bl	b8c <arch_irq_enable>
    2402:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2406:	2201      	movs	r2, #1
    2408:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    240c:	f8c3 2514 	str.w	r2, [r3, #1300]	; 0x514
    2410:	f8c3 2580 	str.w	r2, [r3, #1408]	; 0x580
    2414:	bd08      	pop	{r3, pc}
    2416:	bf00      	nop
    2418:	200003b8 	.word	0x200003b8

0000241c <nrfx_clock_start>:
    241c:	b510      	push	{r4, lr}
    241e:	2803      	cmp	r0, #3
    2420:	d845      	bhi.n	24ae <nrfx_clock_start+0x92>
    2422:	e8df f000 	tbb	[pc, r0]
    2426:	0218      	.short	0x0218
    2428:	4f55      	.short	0x4f55
    242a:	2200      	movs	r2, #0
    242c:	f44f 7380 	mov.w	r3, #256	; 0x100
    2430:	2101      	movs	r1, #1
    2432:	2000      	movs	r0, #0
    2434:	f103 2350 	add.w	r3, r3, #1342197760	; 0x50005000
    2438:	6018      	str	r0, [r3, #0]
    243a:	681c      	ldr	r4, [r3, #0]
    243c:	2401      	movs	r4, #1
    243e:	f102 2250 	add.w	r2, r2, #1342197760	; 0x50005000
    2442:	6014      	str	r4, [r2, #0]
    2444:	4a28      	ldr	r2, [pc, #160]	; (24e8 <nrfx_clock_start+0xcc>)
    2446:	6812      	ldr	r2, [r2, #0]
    2448:	2a00      	cmp	r2, #0
    244a:	d047      	beq.n	24dc <nrfx_clock_start+0xc0>
    244c:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2450:	f8c3 1304 	str.w	r1, [r3, #772]	; 0x304
    2454:	e02b      	b.n	24ae <nrfx_clock_start+0x92>
    2456:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    245a:	f8d3 1418 	ldr.w	r1, [r3, #1048]	; 0x418
    245e:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    2462:	03c9      	lsls	r1, r1, #15
    2464:	d512      	bpl.n	248c <nrfx_clock_start+0x70>
    2466:	f002 0303 	and.w	r3, r2, #3
    246a:	2b02      	cmp	r3, #2
    246c:	d005      	beq.n	247a <nrfx_clock_start+0x5e>
    246e:	2b01      	cmp	r3, #1
    2470:	d002      	beq.n	2478 <nrfx_clock_start+0x5c>
    2472:	2000      	movs	r0, #0
    2474:	f002 f925 	bl	46c2 <clock_stop>
    2478:	2301      	movs	r3, #1
    247a:	f04f 2250 	mov.w	r2, #1342197760	; 0x50005000
    247e:	2102      	movs	r1, #2
    2480:	f8c2 3518 	str.w	r3, [r2, #1304]	; 0x518
    2484:	2208      	movs	r2, #8
    2486:	f44f 7382 	mov.w	r3, #260	; 0x104
    248a:	e7d2      	b.n	2432 <nrfx_clock_start+0x16>
    248c:	f8d3 2414 	ldr.w	r2, [r3, #1044]	; 0x414
    2490:	07d2      	lsls	r2, r2, #31
    2492:	d5f1      	bpl.n	2478 <nrfx_clock_start+0x5c>
    2494:	f8d3 241c 	ldr.w	r2, [r3, #1052]	; 0x41c
    2498:	f002 0203 	and.w	r2, r2, #3
    249c:	3a01      	subs	r2, #1
    249e:	2a01      	cmp	r2, #1
    24a0:	d8e7      	bhi.n	2472 <nrfx_clock_start+0x56>
    24a2:	4a11      	ldr	r2, [pc, #68]	; (24e8 <nrfx_clock_start+0xcc>)
    24a4:	6812      	ldr	r2, [r2, #0]
    24a6:	b11a      	cbz	r2, 24b0 <nrfx_clock_start+0x94>
    24a8:	2202      	movs	r2, #2
    24aa:	f8c3 2304 	str.w	r2, [r3, #772]	; 0x304
    24ae:	bd10      	pop	{r4, pc}
    24b0:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    24b4:	2a00      	cmp	r2, #0
    24b6:	d0fb      	beq.n	24b0 <nrfx_clock_start+0x94>
    24b8:	2200      	movs	r2, #0
    24ba:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    24be:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    24c2:	e7f4      	b.n	24ae <nrfx_clock_start+0x92>
    24c4:	2218      	movs	r2, #24
    24c6:	f44f 7390 	mov.w	r3, #288	; 0x120
    24ca:	f44f 7180 	mov.w	r1, #256	; 0x100
    24ce:	e7b0      	b.n	2432 <nrfx_clock_start+0x16>
    24d0:	2220      	movs	r2, #32
    24d2:	f44f 7392 	mov.w	r3, #292	; 0x124
    24d6:	f44f 7100 	mov.w	r1, #512	; 0x200
    24da:	e7aa      	b.n	2432 <nrfx_clock_start+0x16>
    24dc:	681a      	ldr	r2, [r3, #0]
    24de:	2a00      	cmp	r2, #0
    24e0:	d0fc      	beq.n	24dc <nrfx_clock_start+0xc0>
    24e2:	6018      	str	r0, [r3, #0]
    24e4:	681b      	ldr	r3, [r3, #0]
    24e6:	e7e2      	b.n	24ae <nrfx_clock_start+0x92>
    24e8:	200003b8 	.word	0x200003b8

000024ec <nrfx_power_clock_irq_handler>:
    24ec:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    24f0:	b510      	push	{r4, lr}
    24f2:	f8d3 2100 	ldr.w	r2, [r3, #256]	; 0x100
    24f6:	b152      	cbz	r2, 250e <nrfx_power_clock_irq_handler+0x22>
    24f8:	2000      	movs	r0, #0
    24fa:	f8c3 0100 	str.w	r0, [r3, #256]	; 0x100
    24fe:	f8d3 2100 	ldr.w	r2, [r3, #256]	; 0x100
    2502:	2201      	movs	r2, #1
    2504:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    2508:	4b23      	ldr	r3, [pc, #140]	; (2598 <nrfx_power_clock_irq_handler+0xac>)
    250a:	681b      	ldr	r3, [r3, #0]
    250c:	4798      	blx	r3
    250e:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2512:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    2516:	b182      	cbz	r2, 253a <nrfx_power_clock_irq_handler+0x4e>
    2518:	2200      	movs	r2, #0
    251a:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    251e:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    2522:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    2526:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    252a:	2102      	movs	r1, #2
    252c:	f002 0203 	and.w	r2, r2, #3
    2530:	2a01      	cmp	r2, #1
    2532:	d128      	bne.n	2586 <nrfx_power_clock_irq_handler+0x9a>
    2534:	f8c3 1518 	str.w	r1, [r3, #1304]	; 0x518
    2538:	609a      	str	r2, [r3, #8]
    253a:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    253e:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    2542:	b162      	cbz	r2, 255e <nrfx_power_clock_irq_handler+0x72>
    2544:	2200      	movs	r2, #0
    2546:	f8c3 2120 	str.w	r2, [r3, #288]	; 0x120
    254a:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    254e:	f44f 7280 	mov.w	r2, #256	; 0x100
    2552:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    2556:	4b10      	ldr	r3, [pc, #64]	; (2598 <nrfx_power_clock_irq_handler+0xac>)
    2558:	2005      	movs	r0, #5
    255a:	681b      	ldr	r3, [r3, #0]
    255c:	4798      	blx	r3
    255e:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2562:	f8d3 2124 	ldr.w	r2, [r3, #292]	; 0x124
    2566:	b1aa      	cbz	r2, 2594 <nrfx_power_clock_irq_handler+0xa8>
    2568:	2200      	movs	r2, #0
    256a:	f8c3 2124 	str.w	r2, [r3, #292]	; 0x124
    256e:	f8d3 2124 	ldr.w	r2, [r3, #292]	; 0x124
    2572:	f44f 7200 	mov.w	r2, #512	; 0x200
    2576:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    257a:	4b07      	ldr	r3, [pc, #28]	; (2598 <nrfx_power_clock_irq_handler+0xac>)
    257c:	2006      	movs	r0, #6
    257e:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    2582:	681b      	ldr	r3, [r3, #0]
    2584:	4718      	bx	r3
    2586:	f8c3 1308 	str.w	r1, [r3, #776]	; 0x308
    258a:	4b03      	ldr	r3, [pc, #12]	; (2598 <nrfx_power_clock_irq_handler+0xac>)
    258c:	2001      	movs	r0, #1
    258e:	681b      	ldr	r3, [r3, #0]
    2590:	4798      	blx	r3
    2592:	e7d2      	b.n	253a <nrfx_power_clock_irq_handler+0x4e>
    2594:	bd10      	pop	{r4, pc}
    2596:	bf00      	nop
    2598:	200003b8 	.word	0x200003b8

0000259c <nrfx_dppi_channel_alloc>:
    259c:	4601      	mov	r1, r0
    259e:	4801      	ldr	r0, [pc, #4]	; (25a4 <nrfx_dppi_channel_alloc+0x8>)
    25a0:	f7ff bed2 	b.w	2348 <nrfx_flag32_alloc>
    25a4:	20000018 	.word	0x20000018

000025a8 <nrf_gpio_pin_port_decode>:
    25a8:	6803      	ldr	r3, [r0, #0]
    25aa:	f003 021f 	and.w	r2, r3, #31
    25ae:	095b      	lsrs	r3, r3, #5
    25b0:	6002      	str	r2, [r0, #0]
    25b2:	d004      	beq.n	25be <nrf_gpio_pin_port_decode+0x16>
    25b4:	2b01      	cmp	r3, #1
    25b6:	4803      	ldr	r0, [pc, #12]	; (25c4 <nrf_gpio_pin_port_decode+0x1c>)
    25b8:	bf18      	it	ne
    25ba:	2000      	movne	r0, #0
    25bc:	4770      	bx	lr
    25be:	4802      	ldr	r0, [pc, #8]	; (25c8 <nrf_gpio_pin_port_decode+0x20>)
    25c0:	4770      	bx	lr
    25c2:	bf00      	nop
    25c4:	50842800 	.word	0x50842800
    25c8:	50842500 	.word	0x50842500

000025cc <get_pin_idx>:
    25cc:	4a03      	ldr	r2, [pc, #12]	; (25dc <get_pin_idx+0x10>)
    25ce:	0943      	lsrs	r3, r0, #5
    25d0:	5cd3      	ldrb	r3, [r2, r3]
    25d2:	f000 001f 	and.w	r0, r0, #31
    25d6:	4418      	add	r0, r3
    25d8:	b2c0      	uxtb	r0, r0
    25da:	4770      	bx	lr
    25dc:	000053d5 	.word	0x000053d5

000025e0 <call_handler.constprop.0>:
    25e0:	b570      	push	{r4, r5, r6, lr}
    25e2:	4605      	mov	r5, r0
    25e4:	f7ff fff2 	bl	25cc <get_pin_idx>
    25e8:	4c0c      	ldr	r4, [pc, #48]	; (261c <call_handler.constprop.0+0x3c>)
    25ea:	3008      	adds	r0, #8
    25ec:	f834 3010 	ldrh.w	r3, [r4, r0, lsl #1]
    25f0:	460e      	mov	r6, r1
    25f2:	05da      	lsls	r2, r3, #23
    25f4:	d508      	bpl.n	2608 <call_handler.constprop.0+0x28>
    25f6:	f3c3 2343 	ubfx	r3, r3, #9, #4
    25fa:	eb04 02c3 	add.w	r2, r4, r3, lsl #3
    25fe:	4628      	mov	r0, r5
    2600:	f854 3033 	ldr.w	r3, [r4, r3, lsl #3]
    2604:	6852      	ldr	r2, [r2, #4]
    2606:	4798      	blx	r3
    2608:	68a3      	ldr	r3, [r4, #8]
    260a:	b12b      	cbz	r3, 2618 <call_handler.constprop.0+0x38>
    260c:	4631      	mov	r1, r6
    260e:	4628      	mov	r0, r5
    2610:	68e2      	ldr	r2, [r4, #12]
    2612:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    2616:	4718      	bx	r3
    2618:	bd70      	pop	{r4, r5, r6, pc}
    261a:	bf00      	nop
    261c:	2000001c 	.word	0x2000001c

00002620 <pin_te_get.constprop.0>:
    2620:	b508      	push	{r3, lr}
    2622:	f7ff ffd3 	bl	25cc <get_pin_idx>
    2626:	4b03      	ldr	r3, [pc, #12]	; (2634 <pin_te_get.constprop.0+0x14>)
    2628:	3008      	adds	r0, #8
    262a:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    262e:	0b40      	lsrs	r0, r0, #13
    2630:	bd08      	pop	{r3, pc}
    2632:	bf00      	nop
    2634:	2000001c 	.word	0x2000001c

00002638 <pin_is_output.constprop.0>:
    2638:	b508      	push	{r3, lr}
    263a:	f7ff ffc7 	bl	25cc <get_pin_idx>
    263e:	4b03      	ldr	r3, [pc, #12]	; (264c <pin_is_output.constprop.0+0x14>)
    2640:	3008      	adds	r0, #8
    2642:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    2646:	f3c0 0040 	ubfx	r0, r0, #1, #1
    264a:	bd08      	pop	{r3, pc}
    264c:	2000001c 	.word	0x2000001c

00002650 <pin_in_use_by_te.constprop.0>:
    2650:	b508      	push	{r3, lr}
    2652:	f7ff ffbb 	bl	25cc <get_pin_idx>
    2656:	4b03      	ldr	r3, [pc, #12]	; (2664 <pin_in_use_by_te.constprop.0+0x14>)
    2658:	3008      	adds	r0, #8
    265a:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    265e:	f3c0 1040 	ubfx	r0, r0, #5, #1
    2662:	bd08      	pop	{r3, pc}
    2664:	2000001c 	.word	0x2000001c

00002668 <latch_pending_read_and_check>:
    2668:	4603      	mov	r3, r0
    266a:	f011 0001 	ands.w	r0, r1, #1
    266e:	b510      	push	{r4, lr}
    2670:	b2cc      	uxtb	r4, r1
    2672:	d10b      	bne.n	268c <latch_pending_read_and_check+0x24>
    2674:	07a2      	lsls	r2, r4, #30
    2676:	f3c4 0040 	ubfx	r0, r4, #1, #1
    267a:	d50d      	bpl.n	2698 <latch_pending_read_and_check+0x30>
    267c:	4a07      	ldr	r2, [pc, #28]	; (269c <latch_pending_read_and_check+0x34>)
    267e:	6a10      	ldr	r0, [r2, #32]
    2680:	6058      	str	r0, [r3, #4]
    2682:	6210      	str	r0, [r2, #32]
    2684:	3800      	subs	r0, #0
    2686:	bf18      	it	ne
    2688:	2001      	movne	r0, #1
    268a:	e005      	b.n	2698 <latch_pending_read_and_check+0x30>
    268c:	4904      	ldr	r1, [pc, #16]	; (26a0 <latch_pending_read_and_check+0x38>)
    268e:	6a0a      	ldr	r2, [r1, #32]
    2690:	601a      	str	r2, [r3, #0]
    2692:	620a      	str	r2, [r1, #32]
    2694:	2a00      	cmp	r2, #0
    2696:	d0ed      	beq.n	2674 <latch_pending_read_and_check+0xc>
    2698:	bd10      	pop	{r4, pc}
    269a:	bf00      	nop
    269c:	50842800 	.word	0x50842800
    26a0:	50842500 	.word	0x50842500

000026a4 <release_handler.isra.0>:
    26a4:	b510      	push	{r4, lr}
    26a6:	f7ff ff91 	bl	25cc <get_pin_idx>
    26aa:	4a12      	ldr	r2, [pc, #72]	; (26f4 <release_handler.isra.0+0x50>)
    26ac:	3008      	adds	r0, #8
    26ae:	f832 3010 	ldrh.w	r3, [r2, r0, lsl #1]
    26b2:	05d9      	lsls	r1, r3, #23
    26b4:	d51c      	bpl.n	26f0 <release_handler.isra.0+0x4c>
    26b6:	f3c3 2143 	ubfx	r1, r3, #9, #4
    26ba:	f423 53f8 	bic.w	r3, r3, #7936	; 0x1f00
    26be:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    26c2:	2000      	movs	r0, #0
    26c4:	f102 040e 	add.w	r4, r2, #14
    26c8:	f834 3f02 	ldrh.w	r3, [r4, #2]!
    26cc:	f413 7f80 	tst.w	r3, #256	; 0x100
    26d0:	d003      	beq.n	26da <release_handler.isra.0+0x36>
    26d2:	f3c3 2343 	ubfx	r3, r3, #9, #4
    26d6:	4299      	cmp	r1, r3
    26d8:	d00a      	beq.n	26f0 <release_handler.isra.0+0x4c>
    26da:	3001      	adds	r0, #1
    26dc:	2830      	cmp	r0, #48	; 0x30
    26de:	d1f3      	bne.n	26c8 <release_handler.isra.0+0x24>
    26e0:	2300      	movs	r3, #0
    26e2:	f842 3031 	str.w	r3, [r2, r1, lsl #3]
    26e6:	4804      	ldr	r0, [pc, #16]	; (26f8 <release_handler.isra.0+0x54>)
    26e8:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    26ec:	f7ff be4c 	b.w	2388 <nrfx_flag32_free>
    26f0:	bd10      	pop	{r4, pc}
    26f2:	bf00      	nop
    26f4:	2000001c 	.word	0x2000001c
    26f8:	20000094 	.word	0x20000094

000026fc <__nrfy_internal_gpiote_events_process.constprop.0>:
    26fc:	b5f0      	push	{r4, r5, r6, r7, lr}
    26fe:	4605      	mov	r5, r0
    2700:	2000      	movs	r0, #0
    2702:	2601      	movs	r6, #1
    2704:	4604      	mov	r4, r0
    2706:	4607      	mov	r7, r0
    2708:	428c      	cmp	r4, r1
    270a:	d10b      	bne.n	2724 <__nrfy_internal_gpiote_events_process.constprop.0+0x28>
    270c:	4b11      	ldr	r3, [pc, #68]	; (2754 <__nrfy_internal_gpiote_events_process.constprop.0+0x58>)
    270e:	f8d3 217c 	ldr.w	r2, [r3, #380]	; 0x17c
    2712:	b132      	cbz	r2, 2722 <__nrfy_internal_gpiote_events_process.constprop.0+0x26>
    2714:	2200      	movs	r2, #0
    2716:	f8c3 217c 	str.w	r2, [r3, #380]	; 0x17c
    271a:	f8d3 317c 	ldr.w	r3, [r3, #380]	; 0x17c
    271e:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    2722:	bdf0      	pop	{r4, r5, r6, r7, pc}
    2724:	b2e3      	uxtb	r3, r4
    2726:	009b      	lsls	r3, r3, #2
    2728:	f503 7280 	add.w	r2, r3, #256	; 0x100
    272c:	089b      	lsrs	r3, r3, #2
    272e:	fa06 f303 	lsl.w	r3, r6, r3
    2732:	421d      	tst	r5, r3
    2734:	d00b      	beq.n	274e <__nrfy_internal_gpiote_events_process.constprop.0+0x52>
    2736:	f102 42a0 	add.w	r2, r2, #1342177280	; 0x50000000
    273a:	f502 4250 	add.w	r2, r2, #53248	; 0xd000
    273e:	f8d2 c000 	ldr.w	ip, [r2]
    2742:	f1bc 0f00 	cmp.w	ip, #0
    2746:	d002      	beq.n	274e <__nrfy_internal_gpiote_events_process.constprop.0+0x52>
    2748:	6017      	str	r7, [r2, #0]
    274a:	6812      	ldr	r2, [r2, #0]
    274c:	4318      	orrs	r0, r3
    274e:	3401      	adds	r4, #1
    2750:	e7da      	b.n	2708 <__nrfy_internal_gpiote_events_process.constprop.0+0xc>
    2752:	bf00      	nop
    2754:	5000d000 	.word	0x5000d000

00002758 <pin_uninit>:
    2758:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    275a:	4606      	mov	r6, r0
    275c:	4608      	mov	r0, r1
    275e:	f7ff ff35 	bl	25cc <get_pin_idx>
    2762:	4f1a      	ldr	r7, [pc, #104]	; (27cc <pin_uninit+0x74>)
    2764:	f100 0508 	add.w	r5, r0, #8
    2768:	f837 3015 	ldrh.w	r3, [r7, r5, lsl #1]
    276c:	460c      	mov	r4, r1
    276e:	07db      	lsls	r3, r3, #31
    2770:	d52a      	bpl.n	27c8 <pin_uninit+0x70>
    2772:	4630      	mov	r0, r6
    2774:	f002 f8b0 	bl	48d8 <pin_trigger_disable>
    2778:	4620      	mov	r0, r4
    277a:	f7ff ff69 	bl	2650 <pin_in_use_by_te.constprop.0>
    277e:	b158      	cbz	r0, 2798 <pin_uninit+0x40>
    2780:	4620      	mov	r0, r4
    2782:	f7ff ff4d 	bl	2620 <pin_te_get.constprop.0>
    2786:	2200      	movs	r2, #0
    2788:	6831      	ldr	r1, [r6, #0]
    278a:	b200      	sxth	r0, r0
    278c:	eb01 0380 	add.w	r3, r1, r0, lsl #2
    2790:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    2794:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    2798:	4620      	mov	r0, r4
    279a:	f7ff ff83 	bl	26a4 <release_handler.isra.0>
    279e:	2300      	movs	r3, #0
    27a0:	a801      	add	r0, sp, #4
    27a2:	f827 3015 	strh.w	r3, [r7, r5, lsl #1]
    27a6:	9401      	str	r4, [sp, #4]
    27a8:	f7ff fefe 	bl	25a8 <nrf_gpio_pin_port_decode>
    27ac:	9b01      	ldr	r3, [sp, #4]
    27ae:	eb00 0083 	add.w	r0, r0, r3, lsl #2
    27b2:	f8d0 2200 	ldr.w	r2, [r0, #512]	; 0x200
    27b6:	4b06      	ldr	r3, [pc, #24]	; (27d0 <pin_uninit+0x78>)
    27b8:	4013      	ands	r3, r2
    27ba:	f043 0302 	orr.w	r3, r3, #2
    27be:	f8c0 3200 	str.w	r3, [r0, #512]	; 0x200
    27c2:	4804      	ldr	r0, [pc, #16]	; (27d4 <pin_uninit+0x7c>)
    27c4:	b003      	add	sp, #12
    27c6:	bdf0      	pop	{r4, r5, r6, r7, pc}
    27c8:	4803      	ldr	r0, [pc, #12]	; (27d8 <pin_uninit+0x80>)
    27ca:	e7fb      	b.n	27c4 <pin_uninit+0x6c>
    27cc:	2000001c 	.word	0x2000001c
    27d0:	fffcf0f0 	.word	0xfffcf0f0
    27d4:	0bad0000 	.word	0x0bad0000
    27d8:	0bad0004 	.word	0x0bad0004

000027dc <nrfx_gpiote_input_configure>:
    27dc:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    27e0:	4616      	mov	r6, r2
    27e2:	4680      	mov	r8, r0
    27e4:	b085      	sub	sp, #20
    27e6:	4608      	mov	r0, r1
    27e8:	f7ff fef0 	bl	25cc <get_pin_idx>
    27ec:	460d      	mov	r5, r1
    27ee:	6831      	ldr	r1, [r6, #0]
    27f0:	4604      	mov	r4, r0
    27f2:	b309      	cbz	r1, 2838 <nrfx_gpiote_input_configure+0x5c>
    27f4:	4628      	mov	r0, r5
    27f6:	f7ff ff1f 	bl	2638 <pin_is_output.constprop.0>
    27fa:	b118      	cbz	r0, 2804 <nrfx_gpiote_input_configure+0x28>
    27fc:	4628      	mov	r0, r5
    27fe:	f7ff ff27 	bl	2650 <pin_in_use_by_te.constprop.0>
    2802:	bb10      	cbnz	r0, 284a <nrfx_gpiote_input_configure+0x6e>
    2804:	2300      	movs	r3, #0
    2806:	f10d 020f 	add.w	r2, sp, #15
    280a:	e9cd 3300 	strd	r3, r3, [sp]
    280e:	f88d 300e 	strb.w	r3, [sp, #14]
    2812:	f88d 300f 	strb.w	r3, [sp, #15]
    2816:	4628      	mov	r0, r5
    2818:	460b      	mov	r3, r1
    281a:	f10d 010e 	add.w	r1, sp, #14
    281e:	f002 f803 	bl	4828 <nrf_gpio_reconfigure>
    2822:	4a48      	ldr	r2, [pc, #288]	; (2944 <nrfx_gpiote_input_configure+0x168>)
    2824:	f104 0108 	add.w	r1, r4, #8
    2828:	f832 3011 	ldrh.w	r3, [r2, r1, lsl #1]
    282c:	f023 0302 	bic.w	r3, r3, #2
    2830:	f043 0301 	orr.w	r3, r3, #1
    2834:	f822 3011 	strh.w	r3, [r2, r1, lsl #1]
    2838:	6873      	ldr	r3, [r6, #4]
    283a:	b37b      	cbz	r3, 289c <nrfx_gpiote_input_configure+0xc0>
    283c:	4628      	mov	r0, r5
    283e:	781f      	ldrb	r7, [r3, #0]
    2840:	6859      	ldr	r1, [r3, #4]
    2842:	f7ff fef9 	bl	2638 <pin_is_output.constprop.0>
    2846:	b110      	cbz	r0, 284e <nrfx_gpiote_input_configure+0x72>
    2848:	b1e9      	cbz	r1, 2886 <nrfx_gpiote_input_configure+0xaa>
    284a:	483f      	ldr	r0, [pc, #252]	; (2948 <nrfx_gpiote_input_configure+0x16c>)
    284c:	e029      	b.n	28a2 <nrfx_gpiote_input_configure+0xc6>
    284e:	4a3d      	ldr	r2, [pc, #244]	; (2944 <nrfx_gpiote_input_configure+0x168>)
    2850:	f104 0008 	add.w	r0, r4, #8
    2854:	f832 3010 	ldrh.w	r3, [r2, r0, lsl #1]
    2858:	f023 0320 	bic.w	r3, r3, #32
    285c:	04db      	lsls	r3, r3, #19
    285e:	0cdb      	lsrs	r3, r3, #19
    2860:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    2864:	b179      	cbz	r1, 2886 <nrfx_gpiote_input_configure+0xaa>
    2866:	2f03      	cmp	r7, #3
    2868:	d8ef      	bhi.n	284a <nrfx_gpiote_input_configure+0x6e>
    286a:	6871      	ldr	r1, [r6, #4]
    286c:	f8d1 e004 	ldr.w	lr, [r1, #4]
    2870:	f8d8 1000 	ldr.w	r1, [r8]
    2874:	f89e c000 	ldrb.w	ip, [lr]
    2878:	eb01 018c 	add.w	r1, r1, ip, lsl #2
    287c:	b9a7      	cbnz	r7, 28a8 <nrfx_gpiote_input_configure+0xcc>
    287e:	f8c1 7510 	str.w	r7, [r1, #1296]	; 0x510
    2882:	f8c1 7510 	str.w	r7, [r1, #1296]	; 0x510
    2886:	4a2f      	ldr	r2, [pc, #188]	; (2944 <nrfx_gpiote_input_configure+0x168>)
    2888:	f104 0108 	add.w	r1, r4, #8
    288c:	f832 3011 	ldrh.w	r3, [r2, r1, lsl #1]
    2890:	f023 031c 	bic.w	r3, r3, #28
    2894:	ea43 0387 	orr.w	r3, r3, r7, lsl #2
    2898:	f822 3011 	strh.w	r3, [r2, r1, lsl #1]
    289c:	68b3      	ldr	r3, [r6, #8]
    289e:	bb3b      	cbnz	r3, 28f0 <nrfx_gpiote_input_configure+0x114>
    28a0:	482a      	ldr	r0, [pc, #168]	; (294c <nrfx_gpiote_input_configure+0x170>)
    28a2:	b005      	add	sp, #20
    28a4:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    28a8:	f8d1 e510 	ldr.w	lr, [r1, #1296]	; 0x510
    28ac:	ea43 334c 	orr.w	r3, r3, ip, lsl #13
    28b0:	f02e 0e03 	bic.w	lr, lr, #3
    28b4:	f8c1 e510 	str.w	lr, [r1, #1296]	; 0x510
    28b8:	f8d8 1000 	ldr.w	r1, [r8]
    28bc:	f043 0320 	orr.w	r3, r3, #32
    28c0:	eb01 0e8c 	add.w	lr, r1, ip, lsl #2
    28c4:	f8de 1510 	ldr.w	r1, [lr, #1296]	; 0x510
    28c8:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    28cc:	f421 314f 	bic.w	r1, r1, #211968	; 0x33c00
    28d0:	f421 7140 	bic.w	r1, r1, #768	; 0x300
    28d4:	f8ce 1510 	str.w	r1, [lr, #1296]	; 0x510
    28d8:	0229      	lsls	r1, r5, #8
    28da:	f8de 8510 	ldr.w	r8, [lr, #1296]	; 0x510
    28de:	f401 517c 	and.w	r1, r1, #16128	; 0x3f00
    28e2:	ea41 4107 	orr.w	r1, r1, r7, lsl #16
    28e6:	ea41 0108 	orr.w	r1, r1, r8
    28ea:	f8ce 1510 	str.w	r1, [lr, #1296]	; 0x510
    28ee:	e7ca      	b.n	2886 <nrfx_gpiote_input_configure+0xaa>
    28f0:	4628      	mov	r0, r5
    28f2:	e9d3 6700 	ldrd	r6, r7, [r3]
    28f6:	f7ff fed5 	bl	26a4 <release_handler.isra.0>
    28fa:	2e00      	cmp	r6, #0
    28fc:	d0d0      	beq.n	28a0 <nrfx_gpiote_input_configure+0xc4>
    28fe:	4d11      	ldr	r5, [pc, #68]	; (2944 <nrfx_gpiote_input_configure+0x168>)
    2900:	e9d5 2300 	ldrd	r2, r3, [r5]
    2904:	4296      	cmp	r6, r2
    2906:	d103      	bne.n	2910 <nrfx_gpiote_input_configure+0x134>
    2908:	429f      	cmp	r7, r3
    290a:	d101      	bne.n	2910 <nrfx_gpiote_input_configure+0x134>
    290c:	2200      	movs	r2, #0
    290e:	e009      	b.n	2924 <nrfx_gpiote_input_configure+0x148>
    2910:	480f      	ldr	r0, [pc, #60]	; (2950 <nrfx_gpiote_input_configure+0x174>)
    2912:	f10d 010f 	add.w	r1, sp, #15
    2916:	f7ff fd17 	bl	2348 <nrfx_flag32_alloc>
    291a:	4b0c      	ldr	r3, [pc, #48]	; (294c <nrfx_gpiote_input_configure+0x170>)
    291c:	4298      	cmp	r0, r3
    291e:	d1c0      	bne.n	28a2 <nrfx_gpiote_input_configure+0xc6>
    2920:	f89d 200f 	ldrb.w	r2, [sp, #15]
    2924:	eb05 03c2 	add.w	r3, r5, r2, lsl #3
    2928:	3408      	adds	r4, #8
    292a:	605f      	str	r7, [r3, #4]
    292c:	f835 3014 	ldrh.w	r3, [r5, r4, lsl #1]
    2930:	f845 6032 	str.w	r6, [r5, r2, lsl #3]
    2934:	ea43 2342 	orr.w	r3, r3, r2, lsl #9
    2938:	f443 7380 	orr.w	r3, r3, #256	; 0x100
    293c:	f825 3014 	strh.w	r3, [r5, r4, lsl #1]
    2940:	e7ae      	b.n	28a0 <nrfx_gpiote_input_configure+0xc4>
    2942:	bf00      	nop
    2944:	2000001c 	.word	0x2000001c
    2948:	0bad0004 	.word	0x0bad0004
    294c:	0bad0000 	.word	0x0bad0000
    2950:	20000094 	.word	0x20000094

00002954 <nrfx_gpiote_output_configure>:
    2954:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    2958:	460c      	mov	r4, r1
    295a:	4680      	mov	r8, r0
    295c:	b085      	sub	sp, #20
    295e:	4620      	mov	r0, r4
    2960:	4611      	mov	r1, r2
    2962:	461d      	mov	r5, r3
    2964:	f7ff fe32 	bl	25cc <get_pin_idx>
    2968:	4606      	mov	r6, r0
    296a:	b329      	cbz	r1, 29b8 <nrfx_gpiote_output_configure+0x64>
    296c:	4620      	mov	r0, r4
    296e:	f7ff fe63 	bl	2638 <pin_is_output.constprop.0>
    2972:	b918      	cbnz	r0, 297c <nrfx_gpiote_output_configure+0x28>
    2974:	4620      	mov	r0, r4
    2976:	f7ff fe6b 	bl	2650 <pin_in_use_by_te.constprop.0>
    297a:	bb18      	cbnz	r0, 29c4 <nrfx_gpiote_output_configure+0x70>
    297c:	4f33      	ldr	r7, [pc, #204]	; (2a4c <nrfx_gpiote_output_configure+0xf8>)
    297e:	f106 0908 	add.w	r9, r6, #8
    2982:	f837 3019 	ldrh.w	r3, [r7, r9, lsl #1]
    2986:	f013 0f1c 	tst.w	r3, #28
    298a:	d002      	beq.n	2992 <nrfx_gpiote_output_configure+0x3e>
    298c:	784b      	ldrb	r3, [r1, #1]
    298e:	2b01      	cmp	r3, #1
    2990:	d018      	beq.n	29c4 <nrfx_gpiote_output_configure+0x70>
    2992:	2301      	movs	r3, #1
    2994:	f88d 300f 	strb.w	r3, [sp, #15]
    2998:	2300      	movs	r3, #0
    299a:	1c4a      	adds	r2, r1, #1
    299c:	e9cd 1300 	strd	r1, r3, [sp]
    29a0:	4620      	mov	r0, r4
    29a2:	1c8b      	adds	r3, r1, #2
    29a4:	f10d 010f 	add.w	r1, sp, #15
    29a8:	f001 ff3e 	bl	4828 <nrf_gpio_reconfigure>
    29ac:	f837 3019 	ldrh.w	r3, [r7, r9, lsl #1]
    29b0:	f043 0303 	orr.w	r3, r3, #3
    29b4:	f827 3019 	strh.w	r3, [r7, r9, lsl #1]
    29b8:	2d00      	cmp	r5, #0
    29ba:	d044      	beq.n	2a46 <nrfx_gpiote_output_configure+0xf2>
    29bc:	4620      	mov	r0, r4
    29be:	f7ff fe3b 	bl	2638 <pin_is_output.constprop.0>
    29c2:	b918      	cbnz	r0, 29cc <nrfx_gpiote_output_configure+0x78>
    29c4:	4822      	ldr	r0, [pc, #136]	; (2a50 <nrfx_gpiote_output_configure+0xfc>)
    29c6:	b005      	add	sp, #20
    29c8:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    29cc:	2200      	movs	r2, #0
    29ce:	f895 c000 	ldrb.w	ip, [r5]
    29d2:	f8d8 3000 	ldr.w	r3, [r8]
    29d6:	4f1d      	ldr	r7, [pc, #116]	; (2a4c <nrfx_gpiote_output_configure+0xf8>)
    29d8:	eb03 038c 	add.w	r3, r3, ip, lsl #2
    29dc:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    29e0:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    29e4:	f106 0208 	add.w	r2, r6, #8
    29e8:	f837 1012 	ldrh.w	r1, [r7, r2, lsl #1]
    29ec:	ea4f 0e8c 	mov.w	lr, ip, lsl #2
    29f0:	f021 0120 	bic.w	r1, r1, #32
    29f4:	04c9      	lsls	r1, r1, #19
    29f6:	0cc9      	lsrs	r1, r1, #19
    29f8:	f827 1012 	strh.w	r1, [r7, r2, lsl #1]
    29fc:	786e      	ldrb	r6, [r5, #1]
    29fe:	b316      	cbz	r6, 2a46 <nrfx_gpiote_output_configure+0xf2>
    2a00:	f8d8 0000 	ldr.w	r0, [r8]
    2a04:	78ad      	ldrb	r5, [r5, #2]
    2a06:	4470      	add	r0, lr
    2a08:	f8d0 3510 	ldr.w	r3, [r0, #1296]	; 0x510
    2a0c:	0436      	lsls	r6, r6, #16
    2a0e:	f423 1399 	bic.w	r3, r3, #1253376	; 0x132000
    2a12:	f423 53f8 	bic.w	r3, r3, #7936	; 0x1f00
    2a16:	f8c0 3510 	str.w	r3, [r0, #1296]	; 0x510
    2a1a:	0223      	lsls	r3, r4, #8
    2a1c:	f403 537c 	and.w	r3, r3, #16128	; 0x3f00
    2a20:	f406 3640 	and.w	r6, r6, #196608	; 0x30000
    2a24:	052d      	lsls	r5, r5, #20
    2a26:	f8d0 e510 	ldr.w	lr, [r0, #1296]	; 0x510
    2a2a:	4333      	orrs	r3, r6
    2a2c:	f405 1580 	and.w	r5, r5, #1048576	; 0x100000
    2a30:	432b      	orrs	r3, r5
    2a32:	ea41 314c 	orr.w	r1, r1, ip, lsl #13
    2a36:	ea43 030e 	orr.w	r3, r3, lr
    2a3a:	f041 0120 	orr.w	r1, r1, #32
    2a3e:	f8c0 3510 	str.w	r3, [r0, #1296]	; 0x510
    2a42:	f827 1012 	strh.w	r1, [r7, r2, lsl #1]
    2a46:	4803      	ldr	r0, [pc, #12]	; (2a54 <nrfx_gpiote_output_configure+0x100>)
    2a48:	e7bd      	b.n	29c6 <nrfx_gpiote_output_configure+0x72>
    2a4a:	bf00      	nop
    2a4c:	2000001c 	.word	0x2000001c
    2a50:	0bad0004 	.word	0x0bad0004
    2a54:	0bad0000 	.word	0x0bad0000

00002a58 <nrfx_gpiote_global_callback_set>:
    2a58:	4b01      	ldr	r3, [pc, #4]	; (2a60 <nrfx_gpiote_global_callback_set+0x8>)
    2a5a:	e9c3 1202 	strd	r1, r2, [r3, #8]
    2a5e:	4770      	bx	lr
    2a60:	2000001c 	.word	0x2000001c

00002a64 <nrfx_gpiote_channel_get>:
    2a64:	b510      	push	{r4, lr}
    2a66:	4608      	mov	r0, r1
    2a68:	4614      	mov	r4, r2
    2a6a:	f7ff fdf1 	bl	2650 <pin_in_use_by_te.constprop.0>
    2a6e:	b150      	cbz	r0, 2a86 <nrfx_gpiote_channel_get+0x22>
    2a70:	4608      	mov	r0, r1
    2a72:	f7ff fdab 	bl	25cc <get_pin_idx>
    2a76:	4b05      	ldr	r3, [pc, #20]	; (2a8c <nrfx_gpiote_channel_get+0x28>)
    2a78:	3008      	adds	r0, #8
    2a7a:	f833 3010 	ldrh.w	r3, [r3, r0, lsl #1]
    2a7e:	4804      	ldr	r0, [pc, #16]	; (2a90 <nrfx_gpiote_channel_get+0x2c>)
    2a80:	0b5b      	lsrs	r3, r3, #13
    2a82:	7023      	strb	r3, [r4, #0]
    2a84:	bd10      	pop	{r4, pc}
    2a86:	4803      	ldr	r0, [pc, #12]	; (2a94 <nrfx_gpiote_channel_get+0x30>)
    2a88:	e7fc      	b.n	2a84 <nrfx_gpiote_channel_get+0x20>
    2a8a:	bf00      	nop
    2a8c:	2000001c 	.word	0x2000001c
    2a90:	0bad0000 	.word	0x0bad0000
    2a94:	0bad0004 	.word	0x0bad0004

00002a98 <nrfx_gpiote_init>:
    2a98:	b570      	push	{r4, r5, r6, lr}
    2a9a:	4d15      	ldr	r5, [pc, #84]	; (2af0 <nrfx_gpiote_init+0x58>)
    2a9c:	4606      	mov	r6, r0
    2a9e:	f895 4080 	ldrb.w	r4, [r5, #128]	; 0x80
    2aa2:	bb1c      	cbnz	r4, 2aec <nrfx_gpiote_init+0x54>
    2aa4:	4621      	mov	r1, r4
    2aa6:	2260      	movs	r2, #96	; 0x60
    2aa8:	f105 0010 	add.w	r0, r5, #16
    2aac:	f002 f857 	bl	4b5e <memset>
    2ab0:	4621      	mov	r1, r4
    2ab2:	6830      	ldr	r0, [r6, #0]
    2ab4:	6f2e      	ldr	r6, [r5, #112]	; 0x70
    2ab6:	428e      	cmp	r6, r1
    2ab8:	d10e      	bne.n	2ad8 <nrfx_gpiote_init+0x40>
    2aba:	2300      	movs	r3, #0
    2abc:	f8c0 317c 	str.w	r3, [r0, #380]	; 0x17c
    2ac0:	f8d0 317c 	ldr.w	r3, [r0, #380]	; 0x17c
    2ac4:	f340 3007 	sbfx	r0, r0, #12, #8
    2ac8:	f7fe f860 	bl	b8c <arch_irq_enable>
    2acc:	2301      	movs	r3, #1
    2ace:	4809      	ldr	r0, [pc, #36]	; (2af4 <nrfx_gpiote_init+0x5c>)
    2ad0:	f885 3080 	strb.w	r3, [r5, #128]	; 0x80
    2ad4:	67ab      	str	r3, [r5, #120]	; 0x78
    2ad6:	bd70      	pop	{r4, r5, r6, pc}
    2ad8:	b2cb      	uxtb	r3, r1
    2ada:	009b      	lsls	r3, r3, #2
    2adc:	f503 7280 	add.w	r2, r3, #256	; 0x100
    2ae0:	2b7c      	cmp	r3, #124	; 0x7c
    2ae2:	bf04      	itt	eq
    2ae4:	5084      	streq	r4, [r0, r2]
    2ae6:	5883      	ldreq	r3, [r0, r2]
    2ae8:	3101      	adds	r1, #1
    2aea:	e7e4      	b.n	2ab6 <nrfx_gpiote_init+0x1e>
    2aec:	4802      	ldr	r0, [pc, #8]	; (2af8 <nrfx_gpiote_init+0x60>)
    2aee:	e7f2      	b.n	2ad6 <nrfx_gpiote_init+0x3e>
    2af0:	2000001c 	.word	0x2000001c
    2af4:	0bad0000 	.word	0x0bad0000
    2af8:	0bad000c 	.word	0x0bad000c

00002afc <nrfx_gpiote_init_check>:
    2afc:	4b03      	ldr	r3, [pc, #12]	; (2b0c <nrfx_gpiote_init_check+0x10>)
    2afe:	f893 0080 	ldrb.w	r0, [r3, #128]	; 0x80
    2b02:	3800      	subs	r0, #0
    2b04:	bf18      	it	ne
    2b06:	2001      	movne	r0, #1
    2b08:	4770      	bx	lr
    2b0a:	bf00      	nop
    2b0c:	2000001c 	.word	0x2000001c

00002b10 <nrfx_gpiote_channel_free>:
    2b10:	4801      	ldr	r0, [pc, #4]	; (2b18 <nrfx_gpiote_channel_free+0x8>)
    2b12:	f7ff bc39 	b.w	2388 <nrfx_flag32_free>
    2b16:	bf00      	nop
    2b18:	20000090 	.word	0x20000090

00002b1c <nrfx_gpiote_channel_alloc>:
    2b1c:	4801      	ldr	r0, [pc, #4]	; (2b24 <nrfx_gpiote_channel_alloc+0x8>)
    2b1e:	f7ff bc13 	b.w	2348 <nrfx_flag32_alloc>
    2b22:	bf00      	nop
    2b24:	20000090 	.word	0x20000090

00002b28 <nrfx_gpiote_trigger_enable>:
    2b28:	b573      	push	{r0, r1, r4, r5, r6, lr}
    2b2a:	6803      	ldr	r3, [r0, #0]
    2b2c:	4616      	mov	r6, r2
    2b2e:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    2b32:	4605      	mov	r5, r0
    2b34:	2a00      	cmp	r2, #0
    2b36:	bfa8      	it	ge
    2b38:	f04f 4200 	movge.w	r2, #2147483648	; 0x80000000
    2b3c:	4608      	mov	r0, r1
    2b3e:	bfa8      	it	ge
    2b40:	f8c3 2304 	strge.w	r2, [r3, #772]	; 0x304
    2b44:	460c      	mov	r4, r1
    2b46:	f7ff fd83 	bl	2650 <pin_in_use_by_te.constprop.0>
    2b4a:	b300      	cbz	r0, 2b8e <nrfx_gpiote_trigger_enable+0x66>
    2b4c:	4608      	mov	r0, r1
    2b4e:	f7ff fd73 	bl	2638 <pin_is_output.constprop.0>
    2b52:	4601      	mov	r1, r0
    2b54:	b9d8      	cbnz	r0, 2b8e <nrfx_gpiote_trigger_enable+0x66>
    2b56:	4620      	mov	r0, r4
    2b58:	f7ff fd62 	bl	2620 <pin_te_get.constprop.0>
    2b5c:	b204      	sxth	r4, r0
    2b5e:	00a4      	lsls	r4, r4, #2
    2b60:	4603      	mov	r3, r0
    2b62:	6828      	ldr	r0, [r5, #0]
    2b64:	f504 7280 	add.w	r2, r4, #256	; 0x100
    2b68:	5081      	str	r1, [r0, r2]
    2b6a:	6829      	ldr	r1, [r5, #0]
    2b6c:	5882      	ldr	r2, [r0, r2]
    2b6e:	4421      	add	r1, r4
    2b70:	f8d1 2510 	ldr.w	r2, [r1, #1296]	; 0x510
    2b74:	f042 0201 	orr.w	r2, r2, #1
    2b78:	f8c1 2510 	str.w	r2, [r1, #1296]	; 0x510
    2b7c:	b12e      	cbz	r6, 2b8a <nrfx_gpiote_trigger_enable+0x62>
    2b7e:	2201      	movs	r2, #1
    2b80:	6829      	ldr	r1, [r5, #0]
    2b82:	fa02 f303 	lsl.w	r3, r2, r3
    2b86:	f8c1 3304 	str.w	r3, [r1, #772]	; 0x304
    2b8a:	b002      	add	sp, #8
    2b8c:	bd70      	pop	{r4, r5, r6, pc}
    2b8e:	4620      	mov	r0, r4
    2b90:	f7ff fd1c 	bl	25cc <get_pin_idx>
    2b94:	4b0e      	ldr	r3, [pc, #56]	; (2bd0 <nrfx_gpiote_trigger_enable+0xa8>)
    2b96:	3008      	adds	r0, #8
    2b98:	f833 3010 	ldrh.w	r3, [r3, r0, lsl #1]
    2b9c:	f3c3 0382 	ubfx	r3, r3, #2, #3
    2ba0:	2b04      	cmp	r3, #4
    2ba2:	d011      	beq.n	2bc8 <nrfx_gpiote_trigger_enable+0xa0>
    2ba4:	2b05      	cmp	r3, #5
    2ba6:	d011      	beq.n	2bcc <nrfx_gpiote_trigger_enable+0xa4>
    2ba8:	a801      	add	r0, sp, #4
    2baa:	9401      	str	r4, [sp, #4]
    2bac:	f7ff fcfc 	bl	25a8 <nrf_gpio_pin_port_decode>
    2bb0:	9a01      	ldr	r2, [sp, #4]
    2bb2:	6903      	ldr	r3, [r0, #16]
    2bb4:	40d3      	lsrs	r3, r2
    2bb6:	f003 0301 	and.w	r3, r3, #1
    2bba:	1c99      	adds	r1, r3, #2
    2bbc:	4620      	mov	r0, r4
    2bbe:	b002      	add	sp, #8
    2bc0:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    2bc4:	f001 be79 	b.w	48ba <nrf_gpio_cfg_sense_set>
    2bc8:	2103      	movs	r1, #3
    2bca:	e7f7      	b.n	2bbc <nrfx_gpiote_trigger_enable+0x94>
    2bcc:	2102      	movs	r1, #2
    2bce:	e7f5      	b.n	2bbc <nrfx_gpiote_trigger_enable+0x94>
    2bd0:	2000001c 	.word	0x2000001c

00002bd4 <nrfx_gpiote_0_irq_handler>:
    2bd4:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    2bd8:	4b68      	ldr	r3, [pc, #416]	; (2d7c <nrfx_gpiote_0_irq_handler+0x1a8>)
    2bda:	f8df 81a4 	ldr.w	r8, [pc, #420]	; 2d80 <nrfx_gpiote_0_irq_handler+0x1ac>
    2bde:	f8d3 0304 	ldr.w	r0, [r3, #772]	; 0x304
    2be2:	f8d8 1070 	ldr.w	r1, [r8, #112]	; 0x70
    2be6:	b2c0      	uxtb	r0, r0
    2be8:	b089      	sub	sp, #36	; 0x24
    2bea:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    2bee:	f7ff fd85 	bl	26fc <__nrfy_internal_gpiote_events_process.constprop.0>
    2bf2:	1e05      	subs	r5, r0, #0
    2bf4:	da2f      	bge.n	2c56 <nrfx_gpiote_0_irq_handler+0x82>
    2bf6:	46c2      	mov	sl, r8
    2bf8:	2300      	movs	r3, #0
    2bfa:	f85a 1f7c 	ldr.w	r1, [sl, #124]!
    2bfe:	a806      	add	r0, sp, #24
    2c00:	e9cd 3306 	strd	r3, r3, [sp, #24]
    2c04:	f7ff fd30 	bl	2668 <latch_pending_read_and_check>
    2c08:	f04f 0b00 	mov.w	fp, #0
    2c0c:	4b5d      	ldr	r3, [pc, #372]	; (2d84 <nrfx_gpiote_0_irq_handler+0x1b0>)
    2c0e:	f10d 0918 	add.w	r9, sp, #24
    2c12:	9301      	str	r3, [sp, #4]
    2c14:	9a01      	ldr	r2, [sp, #4]
    2c16:	f812 3b01 	ldrb.w	r3, [r2], #1
    2c1a:	9201      	str	r2, [sp, #4]
    2c1c:	08da      	lsrs	r2, r3, #3
    2c1e:	f81a 2002 	ldrb.w	r2, [sl, r2]
    2c22:	f003 0307 	and.w	r3, r3, #7
    2c26:	fa22 f303 	lsr.w	r3, r2, r3
    2c2a:	07da      	lsls	r2, r3, #31
    2c2c:	d41c      	bmi.n	2c68 <nrfx_gpiote_0_irq_handler+0x94>
    2c2e:	f109 0904 	add.w	r9, r9, #4
    2c32:	f1bb 0f00 	cmp.w	fp, #0
    2c36:	d014      	beq.n	2c62 <nrfx_gpiote_0_irq_handler+0x8e>
    2c38:	f8d8 1070 	ldr.w	r1, [r8, #112]	; 0x70
    2c3c:	f04f 4000 	mov.w	r0, #2147483648	; 0x80000000
    2c40:	f7ff fd5c 	bl	26fc <__nrfy_internal_gpiote_events_process.constprop.0>
    2c44:	f8d8 107c 	ldr.w	r1, [r8, #124]	; 0x7c
    2c48:	a806      	add	r0, sp, #24
    2c4a:	f7ff fd0d 	bl	2668 <latch_pending_read_and_check>
    2c4e:	2800      	cmp	r0, #0
    2c50:	d1da      	bne.n	2c08 <nrfx_gpiote_0_irq_handler+0x34>
    2c52:	f025 4500 	bic.w	r5, r5, #2147483648	; 0x80000000
    2c56:	2401      	movs	r4, #1
    2c58:	2d00      	cmp	r5, #0
    2c5a:	d176      	bne.n	2d4a <nrfx_gpiote_0_irq_handler+0x176>
    2c5c:	b009      	add	sp, #36	; 0x24
    2c5e:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    2c62:	f04f 0b01 	mov.w	fp, #1
    2c66:	e7d5      	b.n	2c14 <nrfx_gpiote_0_irq_handler+0x40>
    2c68:	4b47      	ldr	r3, [pc, #284]	; (2d88 <nrfx_gpiote_0_irq_handler+0x1b4>)
    2c6a:	445b      	add	r3, fp
    2c6c:	9302      	str	r3, [sp, #8]
    2c6e:	f8d9 1000 	ldr.w	r1, [r9]
    2c72:	2900      	cmp	r1, #0
    2c74:	d0db      	beq.n	2c2e <nrfx_gpiote_0_irq_handler+0x5a>
    2c76:	fa91 f1a1 	rbit	r1, r1
    2c7a:	fab1 f181 	clz	r1, r1
    2c7e:	9b02      	ldr	r3, [sp, #8]
    2c80:	781c      	ldrb	r4, [r3, #0]
    2c82:	ea41 1444 	orr.w	r4, r1, r4, lsl #5
    2c86:	4620      	mov	r0, r4
    2c88:	f7ff fca0 	bl	25cc <get_pin_idx>
    2c8c:	3008      	adds	r0, #8
    2c8e:	f838 7010 	ldrh.w	r7, [r8, r0, lsl #1]
    2c92:	08c8      	lsrs	r0, r1, #3
    2c94:	08bb      	lsrs	r3, r7, #2
    2c96:	9303      	str	r3, [sp, #12]
    2c98:	2301      	movs	r3, #1
    2c9a:	f819 2000 	ldrb.w	r2, [r9, r0]
    2c9e:	f001 0107 	and.w	r1, r1, #7
    2ca2:	fa03 f101 	lsl.w	r1, r3, r1
    2ca6:	ea22 0201 	bic.w	r2, r2, r1
    2caa:	f809 2000 	strb.w	r2, [r9, r0]
    2cae:	a805      	add	r0, sp, #20
    2cb0:	9405      	str	r4, [sp, #20]
    2cb2:	f7ff fc79 	bl	25a8 <nrf_gpio_pin_port_decode>
    2cb6:	9a05      	ldr	r2, [sp, #20]
    2cb8:	9b03      	ldr	r3, [sp, #12]
    2cba:	3280      	adds	r2, #128	; 0x80
    2cbc:	f850 2022 	ldr.w	r2, [r0, r2, lsl #2]
    2cc0:	f3c7 0682 	ubfx	r6, r7, #2, #3
    2cc4:	075b      	lsls	r3, r3, #29
    2cc6:	4637      	mov	r7, r6
    2cc8:	f3c2 4201 	ubfx	r2, r2, #16, #2
    2ccc:	d522      	bpl.n	2d14 <nrfx_gpiote_0_irq_handler+0x140>
    2cce:	4620      	mov	r0, r4
    2cd0:	4639      	mov	r1, r7
    2cd2:	b2d6      	uxtb	r6, r2
    2cd4:	f7ff fc84 	bl	25e0 <call_handler.constprop.0>
    2cd8:	a805      	add	r0, sp, #20
    2cda:	9405      	str	r4, [sp, #20]
    2cdc:	f7ff fc64 	bl	25a8 <nrf_gpio_pin_port_decode>
    2ce0:	9b05      	ldr	r3, [sp, #20]
    2ce2:	3380      	adds	r3, #128	; 0x80
    2ce4:	f850 3023 	ldr.w	r3, [r0, r3, lsl #2]
    2ce8:	f3c3 4301 	ubfx	r3, r3, #16, #2
    2cec:	429e      	cmp	r6, r3
    2cee:	d107      	bne.n	2d00 <nrfx_gpiote_0_irq_handler+0x12c>
    2cf0:	2100      	movs	r1, #0
    2cf2:	4620      	mov	r0, r4
    2cf4:	f001 fde1 	bl	48ba <nrf_gpio_cfg_sense_set>
    2cf8:	4631      	mov	r1, r6
    2cfa:	4620      	mov	r0, r4
    2cfc:	f001 fddd 	bl	48ba <nrf_gpio_cfg_sense_set>
    2d00:	a805      	add	r0, sp, #20
    2d02:	9405      	str	r4, [sp, #20]
    2d04:	f7ff fc50 	bl	25a8 <nrf_gpio_pin_port_decode>
    2d08:	2201      	movs	r2, #1
    2d0a:	9b05      	ldr	r3, [sp, #20]
    2d0c:	fa02 f303 	lsl.w	r3, r2, r3
    2d10:	6203      	str	r3, [r0, #32]
    2d12:	e7ac      	b.n	2c6e <nrfx_gpiote_0_irq_handler+0x9a>
    2d14:	2a02      	cmp	r2, #2
    2d16:	d10c      	bne.n	2d32 <nrfx_gpiote_0_irq_handler+0x15e>
    2d18:	2103      	movs	r1, #3
    2d1a:	4620      	mov	r0, r4
    2d1c:	f001 fdcd 	bl	48ba <nrf_gpio_cfg_sense_set>
    2d20:	f006 0305 	and.w	r3, r6, #5
    2d24:	2b01      	cmp	r3, #1
    2d26:	d1eb      	bne.n	2d00 <nrfx_gpiote_0_irq_handler+0x12c>
    2d28:	4639      	mov	r1, r7
    2d2a:	4620      	mov	r0, r4
    2d2c:	f7ff fc58 	bl	25e0 <call_handler.constprop.0>
    2d30:	e7e6      	b.n	2d00 <nrfx_gpiote_0_irq_handler+0x12c>
    2d32:	2102      	movs	r1, #2
    2d34:	4620      	mov	r0, r4
    2d36:	9203      	str	r2, [sp, #12]
    2d38:	f001 fdbf 	bl	48ba <nrf_gpio_cfg_sense_set>
    2d3c:	2e03      	cmp	r6, #3
    2d3e:	d0f3      	beq.n	2d28 <nrfx_gpiote_0_irq_handler+0x154>
    2d40:	9a03      	ldr	r2, [sp, #12]
    2d42:	2a03      	cmp	r2, #3
    2d44:	d1dc      	bne.n	2d00 <nrfx_gpiote_0_irq_handler+0x12c>
    2d46:	2e02      	cmp	r6, #2
    2d48:	e7ed      	b.n	2d26 <nrfx_gpiote_0_irq_handler+0x152>
    2d4a:	fa95 f3a5 	rbit	r3, r5
    2d4e:	fab3 f383 	clz	r3, r3
    2d52:	fa04 f203 	lsl.w	r2, r4, r3
    2d56:	009b      	lsls	r3, r3, #2
    2d58:	f103 43a0 	add.w	r3, r3, #1342177280	; 0x50000000
    2d5c:	f503 4350 	add.w	r3, r3, #53248	; 0xd000
    2d60:	f8d3 0510 	ldr.w	r0, [r3, #1296]	; 0x510
    2d64:	f8d3 1510 	ldr.w	r1, [r3, #1296]	; 0x510
    2d68:	f3c0 2005 	ubfx	r0, r0, #8, #6
    2d6c:	f3c1 4101 	ubfx	r1, r1, #16, #2
    2d70:	ea25 0502 	bic.w	r5, r5, r2
    2d74:	f7ff fc34 	bl	25e0 <call_handler.constprop.0>
    2d78:	e76e      	b.n	2c58 <nrfx_gpiote_0_irq_handler+0x84>
    2d7a:	bf00      	nop
    2d7c:	5000d000 	.word	0x5000d000
    2d80:	2000001c 	.word	0x2000001c
    2d84:	000053e5 	.word	0x000053e5
    2d88:	000053e5 	.word	0x000053e5

00002d8c <z_fatal_error>:
    2d8c:	b538      	push	{r3, r4, r5, lr}
    2d8e:	f3ef 8511 	mrs	r5, BASEPRI
    2d92:	2320      	movs	r3, #32
    2d94:	f383 8812 	msr	BASEPRI_MAX, r3
    2d98:	f3bf 8f6f 	isb	sy
    2d9c:	4b06      	ldr	r3, [pc, #24]	; (2db8 <z_fatal_error+0x2c>)
    2d9e:	689c      	ldr	r4, [r3, #8]
    2da0:	f001 fdda 	bl	4958 <k_sys_fatal_error_handler>
    2da4:	f385 8811 	msr	BASEPRI, r5
    2da8:	f3bf 8f6f 	isb	sy
    2dac:	4620      	mov	r0, r4
    2dae:	e8bd 4038 	ldmia.w	sp!, {r3, r4, r5, lr}
    2db2:	f7fd be6d 	b.w	a90 <z_impl_k_thread_abort>
    2db6:	bf00      	nop
    2db8:	200003c0 	.word	0x200003c0

00002dbc <z_sys_init_run_level>:
    2dbc:	b538      	push	{r3, r4, r5, lr}
    2dbe:	4b09      	ldr	r3, [pc, #36]	; (2de4 <z_sys_init_run_level+0x28>)
    2dc0:	f853 4020 	ldr.w	r4, [r3, r0, lsl #2]
    2dc4:	3001      	adds	r0, #1
    2dc6:	f853 5020 	ldr.w	r5, [r3, r0, lsl #2]
    2dca:	42a5      	cmp	r5, r4
    2dcc:	d800      	bhi.n	2dd0 <z_sys_init_run_level+0x14>
    2dce:	bd38      	pop	{r3, r4, r5, pc}
    2dd0:	6863      	ldr	r3, [r4, #4]
    2dd2:	b123      	cbz	r3, 2dde <z_sys_init_run_level+0x22>
    2dd4:	4620      	mov	r0, r4
    2dd6:	f001 fdc2 	bl	495e <do_device_init>
    2dda:	3408      	adds	r4, #8
    2ddc:	e7f5      	b.n	2dca <z_sys_init_run_level+0xe>
    2dde:	6823      	ldr	r3, [r4, #0]
    2de0:	4798      	blx	r3
    2de2:	e7fa      	b.n	2dda <z_sys_init_run_level+0x1e>
    2de4:	0000504c 	.word	0x0000504c

00002de8 <bg_thread_main>:
    2de8:	2201      	movs	r2, #1
    2dea:	b570      	push	{r4, r5, r6, lr}
    2dec:	4b2a      	ldr	r3, [pc, #168]	; (2e98 <bg_thread_main+0xb0>)
    2dee:	2003      	movs	r0, #3
    2df0:	b086      	sub	sp, #24
    2df2:	701a      	strb	r2, [r3, #0]
    2df4:	f7ff ffe2 	bl	2dbc <z_sys_init_run_level>
    2df8:	f000 fe2c 	bl	3a54 <boot_banner>
    2dfc:	f001 fdcb 	bl	4996 <z_init_static>
    2e00:	2004      	movs	r0, #4
    2e02:	f7ff ffdb 	bl	2dbc <z_sys_init_run_level>
    2e06:	4c25      	ldr	r4, [pc, #148]	; (2e9c <bg_thread_main+0xb4>)
    2e08:	4d25      	ldr	r5, [pc, #148]	; (2ea0 <bg_thread_main+0xb8>)
    2e0a:	4626      	mov	r6, r4
    2e0c:	42ae      	cmp	r6, r5
    2e0e:	f104 0430 	add.w	r4, r4, #48	; 0x30
    2e12:	d310      	bcc.n	2e36 <bg_thread_main+0x4e>
    2e14:	f000 fb40 	bl	3498 <k_sched_lock>
    2e18:	4c20      	ldr	r4, [pc, #128]	; (2e9c <bg_thread_main+0xb4>)
    2e1a:	4e22      	ldr	r6, [pc, #136]	; (2ea4 <bg_thread_main+0xbc>)
    2e1c:	42ac      	cmp	r4, r5
    2e1e:	d326      	bcc.n	2e6e <bg_thread_main+0x86>
    2e20:	f000 fb4e 	bl	34c0 <k_sched_unlock>
    2e24:	f7fd fb1c 	bl	460 <main>
    2e28:	4a1f      	ldr	r2, [pc, #124]	; (2ea8 <bg_thread_main+0xc0>)
    2e2a:	7b13      	ldrb	r3, [r2, #12]
    2e2c:	f023 0301 	bic.w	r3, r3, #1
    2e30:	7313      	strb	r3, [r2, #12]
    2e32:	b006      	add	sp, #24
    2e34:	bd70      	pop	{r4, r5, r6, pc}
    2e36:	f854 3c0c 	ldr.w	r3, [r4, #-12]
    2e3a:	9305      	str	r3, [sp, #20]
    2e3c:	f854 3c10 	ldr.w	r3, [r4, #-16]
    2e40:	9304      	str	r3, [sp, #16]
    2e42:	f854 3c14 	ldr.w	r3, [r4, #-20]
    2e46:	9303      	str	r3, [sp, #12]
    2e48:	f854 3c18 	ldr.w	r3, [r4, #-24]
    2e4c:	9302      	str	r3, [sp, #8]
    2e4e:	f854 3c1c 	ldr.w	r3, [r4, #-28]
    2e52:	9301      	str	r3, [sp, #4]
    2e54:	f854 3c20 	ldr.w	r3, [r4, #-32]
    2e58:	9300      	str	r3, [sp, #0]
    2e5a:	e954 230a 	ldrd	r2, r3, [r4, #-40]	; 0x28
    2e5e:	e954 010c 	ldrd	r0, r1, [r4, #-48]	; 0x30
    2e62:	f000 f92b 	bl	30bc <z_setup_new_thread>
    2e66:	f854 3c30 	ldr.w	r3, [r4, #-48]
    2e6a:	655e      	str	r6, [r3, #84]	; 0x54
    2e6c:	e7cd      	b.n	2e0a <bg_thread_main+0x22>
    2e6e:	e9d4 230a 	ldrd	r2, r3, [r4, #40]	; 0x28
    2e72:	f1b3 3fff 	cmp.w	r3, #4294967295	; 0xffffffff
    2e76:	bf08      	it	eq
    2e78:	f1b2 3fff 	cmpeq.w	r2, #4294967295	; 0xffffffff
    2e7c:	d005      	beq.n	2e8a <bg_thread_main+0xa2>
    2e7e:	ea52 0103 	orrs.w	r1, r2, r3
    2e82:	6820      	ldr	r0, [r4, #0]
    2e84:	d103      	bne.n	2e8e <bg_thread_main+0xa6>
    2e86:	f001 fd98 	bl	49ba <z_impl_k_thread_start>
    2e8a:	3430      	adds	r4, #48	; 0x30
    2e8c:	e7c6      	b.n	2e1c <bg_thread_main+0x34>
    2e8e:	4631      	mov	r1, r6
    2e90:	3018      	adds	r0, #24
    2e92:	f000 fce5 	bl	3860 <z_add_timeout>
    2e96:	e7f8      	b.n	2e8a <bg_thread_main+0xa2>
    2e98:	200003f5 	.word	0x200003f5
    2e9c:	00004f08 	.word	0x00004f08
    2ea0:	00004f08 	.word	0x00004f08
    2ea4:	00004ac7 	.word	0x00004ac7
    2ea8:	20000158 	.word	0x20000158

00002eac <z_bss_zero>:
    2eac:	b508      	push	{r3, lr}
    2eae:	4803      	ldr	r0, [pc, #12]	; (2ebc <z_bss_zero+0x10>)
    2eb0:	4a03      	ldr	r2, [pc, #12]	; (2ec0 <z_bss_zero+0x14>)
    2eb2:	2100      	movs	r1, #0
    2eb4:	1a12      	subs	r2, r2, r0
    2eb6:	f001 fd6a 	bl	498e <z_early_memset>
    2eba:	bd08      	pop	{r3, pc}
    2ebc:	200000b0 	.word	0x200000b0
    2ec0:	200003f8 	.word	0x200003f8

00002ec4 <z_init_cpu>:
    2ec4:	2300      	movs	r3, #0
    2ec6:	2201      	movs	r2, #1
    2ec8:	b570      	push	{r4, r5, r6, lr}
    2eca:	b086      	sub	sp, #24
    2ecc:	e9cd 2304 	strd	r2, r3, [sp, #16]
    2ed0:	220f      	movs	r2, #15
    2ed2:	9301      	str	r3, [sp, #4]
    2ed4:	e9cd 3202 	strd	r3, r2, [sp, #8]
    2ed8:	2314      	movs	r3, #20
    2eda:	f44f 72a0 	mov.w	r2, #320	; 0x140
    2ede:	4d0e      	ldr	r5, [pc, #56]	; (2f18 <z_init_cpu+0x54>)
    2ee0:	4e0e      	ldr	r6, [pc, #56]	; (2f1c <z_init_cpu+0x58>)
    2ee2:	fb03 5500 	mla	r5, r3, r0, r5
    2ee6:	490e      	ldr	r1, [pc, #56]	; (2f20 <z_init_cpu+0x5c>)
    2ee8:	eb06 16c0 	add.w	r6, r6, r0, lsl #7
    2eec:	4604      	mov	r4, r0
    2eee:	fb02 1100 	mla	r1, r2, r0, r1
    2ef2:	4b0c      	ldr	r3, [pc, #48]	; (2f24 <z_init_cpu+0x60>)
    2ef4:	4630      	mov	r0, r6
    2ef6:	9500      	str	r5, [sp, #0]
    2ef8:	f000 f8e0 	bl	30bc <z_setup_new_thread>
    2efc:	7b73      	ldrb	r3, [r6, #13]
    2efe:	742c      	strb	r4, [r5, #16]
    2f00:	f023 0304 	bic.w	r3, r3, #4
    2f04:	7373      	strb	r3, [r6, #13]
    2f06:	4b08      	ldr	r3, [pc, #32]	; (2f28 <z_init_cpu+0x64>)
    2f08:	3401      	adds	r4, #1
    2f0a:	eb03 23c4 	add.w	r3, r3, r4, lsl #11
    2f0e:	60ee      	str	r6, [r5, #12]
    2f10:	606b      	str	r3, [r5, #4]
    2f12:	b006      	add	sp, #24
    2f14:	bd70      	pop	{r4, r5, r6, pc}
    2f16:	bf00      	nop
    2f18:	200003c0 	.word	0x200003c0
    2f1c:	200000d8 	.word	0x200000d8
    2f20:	20000bf8 	.word	0x20000bf8
    2f24:	00004999 	.word	0x00004999
    2f28:	200003f8 	.word	0x200003f8

00002f2c <z_cstart>:
    2f2c:	b5bf      	push	{r0, r1, r2, r3, r4, r5, r7, lr}
    2f2e:	2000      	movs	r0, #0
    2f30:	f7ff ff44 	bl	2dbc <z_sys_init_run_level>
    2f34:	4b2c      	ldr	r3, [pc, #176]	; (2fe8 <z_cstart+0xbc>)
    2f36:	f503 6200 	add.w	r2, r3, #2048	; 0x800
    2f3a:	f382 8808 	msr	MSP, r2
    2f3e:	f383 880a 	msr	MSPLIM, r3
    2f42:	2400      	movs	r4, #0
    2f44:	23e0      	movs	r3, #224	; 0xe0
    2f46:	4d29      	ldr	r5, [pc, #164]	; (2fec <z_cstart+0xc0>)
    2f48:	4e29      	ldr	r6, [pc, #164]	; (2ff0 <z_cstart+0xc4>)
    2f4a:	f885 3022 	strb.w	r3, [r5, #34]	; 0x22
    2f4e:	77ec      	strb	r4, [r5, #31]
    2f50:	762c      	strb	r4, [r5, #24]
    2f52:	766c      	strb	r4, [r5, #25]
    2f54:	76ac      	strb	r4, [r5, #26]
    2f56:	f885 4020 	strb.w	r4, [r5, #32]
    2f5a:	6a6b      	ldr	r3, [r5, #36]	; 0x24
    2f5c:	4f25      	ldr	r7, [pc, #148]	; (2ff4 <z_cstart+0xc8>)
    2f5e:	f443 23e0 	orr.w	r3, r3, #458752	; 0x70000
    2f62:	626b      	str	r3, [r5, #36]	; 0x24
    2f64:	f885 4023 	strb.w	r4, [r5, #35]	; 0x23
    2f68:	f7fd fd60 	bl	a2c <z_arm_fault_init>
    2f6c:	f7fd fea4 	bl	cb8 <z_arm_cpu_idle_init>
    2f70:	f04f 33ff 	mov.w	r3, #4294967295	; 0xffffffff
    2f74:	62ab      	str	r3, [r5, #40]	; 0x28
    2f76:	62eb      	str	r3, [r5, #44]	; 0x2c
    2f78:	f7fe f82a 	bl	fd0 <z_arm_mpu_init>
    2f7c:	f7fd fec0 	bl	d00 <z_arm_configure_static_mpu_regions>
    2f80:	f240 1201 	movw	r2, #257	; 0x101
    2f84:	4b1c      	ldr	r3, [pc, #112]	; (2ff8 <z_cstart+0xcc>)
    2f86:	4d1d      	ldr	r5, [pc, #116]	; (2ffc <z_cstart+0xd0>)
    2f88:	819a      	strh	r2, [r3, #12]
    2f8a:	60b3      	str	r3, [r6, #8]
    2f8c:	e9c3 4418 	strd	r4, r4, [r3, #96]	; 0x60
    2f90:	66dc      	str	r4, [r3, #108]	; 0x6c
    2f92:	f001 fccd 	bl	4930 <z_device_state_init>
    2f96:	2001      	movs	r0, #1
    2f98:	f7ff ff10 	bl	2dbc <z_sys_init_run_level>
    2f9c:	2002      	movs	r0, #2
    2f9e:	f7ff ff0d 	bl	2dbc <z_sys_init_run_level>
    2fa2:	f000 fac1 	bl	3528 <z_sched_init>
    2fa6:	4b16      	ldr	r3, [pc, #88]	; (3000 <z_cstart+0xd4>)
    2fa8:	6175      	str	r5, [r6, #20]
    2faa:	9305      	str	r3, [sp, #20]
    2fac:	2301      	movs	r3, #1
    2fae:	4915      	ldr	r1, [pc, #84]	; (3004 <z_cstart+0xd8>)
    2fb0:	f44f 6280 	mov.w	r2, #1024	; 0x400
    2fb4:	e9cd 4303 	strd	r4, r3, [sp, #12]
    2fb8:	4628      	mov	r0, r5
    2fba:	463b      	mov	r3, r7
    2fbc:	e9cd 4401 	strd	r4, r4, [sp, #4]
    2fc0:	9400      	str	r4, [sp, #0]
    2fc2:	f000 f87b 	bl	30bc <z_setup_new_thread>
    2fc6:	4606      	mov	r6, r0
    2fc8:	7b6a      	ldrb	r2, [r5, #13]
    2fca:	4628      	mov	r0, r5
    2fcc:	f022 0204 	bic.w	r2, r2, #4
    2fd0:	736a      	strb	r2, [r5, #13]
    2fd2:	f001 fd2e 	bl	4a32 <z_ready_thread>
    2fd6:	4620      	mov	r0, r4
    2fd8:	f7ff ff74 	bl	2ec4 <z_init_cpu>
    2fdc:	463a      	mov	r2, r7
    2fde:	4631      	mov	r1, r6
    2fe0:	4628      	mov	r0, r5
    2fe2:	f7fd fe45 	bl	c70 <arch_switch_to_main_thread>
    2fe6:	bf00      	nop
    2fe8:	200003f8 	.word	0x200003f8
    2fec:	e000ed00 	.word	0xe000ed00
    2ff0:	200003c0 	.word	0x200003c0
    2ff4:	00002de9 	.word	0x00002de9
    2ff8:	200001d8 	.word	0x200001d8
    2ffc:	20000158 	.word	0x20000158
    3000:	000053e7 	.word	0x000053e7
    3004:	20000d38 	.word	0x20000d38

00003008 <z_impl_k_sem_give>:
    3008:	b570      	push	{r4, r5, r6, lr}
    300a:	f3ef 8611 	mrs	r6, BASEPRI
    300e:	2320      	movs	r3, #32
    3010:	f383 8812 	msr	BASEPRI_MAX, r3
    3014:	f3bf 8f6f 	isb	sy
    3018:	6804      	ldr	r4, [r0, #0]
    301a:	42a0      	cmp	r0, r4
    301c:	d01a      	beq.n	3054 <z_impl_k_sem_give+0x4c>
    301e:	b1cc      	cbz	r4, 3054 <z_impl_k_sem_give+0x4c>
    3020:	e9d4 3200 	ldrd	r3, r2, [r4]
    3024:	2500      	movs	r5, #0
    3026:	6013      	str	r3, [r2, #0]
    3028:	605a      	str	r2, [r3, #4]
    302a:	7b63      	ldrb	r3, [r4, #13]
    302c:	e9c4 5500 	strd	r5, r5, [r4]
    3030:	f023 0302 	bic.w	r3, r3, #2
    3034:	7363      	strb	r3, [r4, #13]
    3036:	60a5      	str	r5, [r4, #8]
    3038:	f104 0018 	add.w	r0, r4, #24
    303c:	f001 fd69 	bl	4b12 <z_abort_timeout>
    3040:	4620      	mov	r0, r4
    3042:	67a5      	str	r5, [r4, #120]	; 0x78
    3044:	f001 fcf5 	bl	4a32 <z_ready_thread>
    3048:	4631      	mov	r1, r6
    304a:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    304e:	4807      	ldr	r0, [pc, #28]	; (306c <z_impl_k_sem_give+0x64>)
    3050:	f000 b9de 	b.w	3410 <z_reschedule>
    3054:	e9d0 3202 	ldrd	r3, r2, [r0, #8]
    3058:	429a      	cmp	r2, r3
    305a:	bf18      	it	ne
    305c:	3301      	addne	r3, #1
    305e:	6083      	str	r3, [r0, #8]
    3060:	f386 8811 	msr	BASEPRI, r6
    3064:	f3bf 8f6f 	isb	sy
    3068:	bd70      	pop	{r4, r5, r6, pc}
    306a:	bf00      	nop
    306c:	200003f6 	.word	0x200003f6

00003070 <z_impl_k_sem_take>:
    3070:	b513      	push	{r0, r1, r4, lr}
    3072:	f3ef 8111 	mrs	r1, BASEPRI
    3076:	2420      	movs	r4, #32
    3078:	f384 8812 	msr	BASEPRI_MAX, r4
    307c:	f3bf 8f6f 	isb	sy
    3080:	6884      	ldr	r4, [r0, #8]
    3082:	b144      	cbz	r4, 3096 <z_impl_k_sem_take+0x26>
    3084:	3c01      	subs	r4, #1
    3086:	6084      	str	r4, [r0, #8]
    3088:	f381 8811 	msr	BASEPRI, r1
    308c:	f3bf 8f6f 	isb	sy
    3090:	2000      	movs	r0, #0
    3092:	b002      	add	sp, #8
    3094:	bd10      	pop	{r4, pc}
    3096:	ea52 0403 	orrs.w	r4, r2, r3
    309a:	d106      	bne.n	30aa <z_impl_k_sem_take+0x3a>
    309c:	f381 8811 	msr	BASEPRI, r1
    30a0:	f3bf 8f6f 	isb	sy
    30a4:	f06f 000f 	mvn.w	r0, #15
    30a8:	e7f3      	b.n	3092 <z_impl_k_sem_take+0x22>
    30aa:	e9cd 2300 	strd	r2, r3, [sp]
    30ae:	4602      	mov	r2, r0
    30b0:	4801      	ldr	r0, [pc, #4]	; (30b8 <z_impl_k_sem_take+0x48>)
    30b2:	f000 f981 	bl	33b8 <z_pend_curr>
    30b6:	e7ec      	b.n	3092 <z_impl_k_sem_take+0x22>
    30b8:	200003f6 	.word	0x200003f6

000030bc <z_setup_new_thread>:
    30bc:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    30c0:	4698      	mov	r8, r3
    30c2:	b085      	sub	sp, #20
    30c4:	f100 0358 	add.w	r3, r0, #88	; 0x58
    30c8:	e9c0 3316 	strd	r3, r3, [r0, #88]	; 0x58
    30cc:	9b10      	ldr	r3, [sp, #64]	; 0x40
    30ce:	2600      	movs	r6, #0
    30d0:	7303      	strb	r3, [r0, #12]
    30d2:	2304      	movs	r3, #4
    30d4:	3207      	adds	r2, #7
    30d6:	f022 0507 	bic.w	r5, r2, #7
    30da:	7343      	strb	r3, [r0, #13]
    30dc:	9b0f      	ldr	r3, [sp, #60]	; 0x3c
    30de:	eb01 0905 	add.w	r9, r1, r5
    30e2:	460f      	mov	r7, r1
    30e4:	7383      	strb	r3, [r0, #14]
    30e6:	4649      	mov	r1, r9
    30e8:	e9c0 6606 	strd	r6, r6, [r0, #24]
    30ec:	6086      	str	r6, [r0, #8]
    30ee:	73c6      	strb	r6, [r0, #15]
    30f0:	4604      	mov	r4, r0
    30f2:	f7fd fb35 	bl	760 <arch_tls_stack_setup>
    30f6:	9b0e      	ldr	r3, [sp, #56]	; 0x38
    30f8:	3007      	adds	r0, #7
    30fa:	f020 0007 	bic.w	r0, r0, #7
    30fe:	66a0      	str	r0, [r4, #104]	; 0x68
    3100:	e9c4 7518 	strd	r7, r5, [r4, #96]	; 0x60
    3104:	9302      	str	r3, [sp, #8]
    3106:	9b0d      	ldr	r3, [sp, #52]	; 0x34
    3108:	eba9 0900 	sub.w	r9, r9, r0
    310c:	9301      	str	r3, [sp, #4]
    310e:	9b0c      	ldr	r3, [sp, #48]	; 0x30
    3110:	464a      	mov	r2, r9
    3112:	9300      	str	r3, [sp, #0]
    3114:	4639      	mov	r1, r7
    3116:	4643      	mov	r3, r8
    3118:	4620      	mov	r0, r4
    311a:	f7fd fd8d 	bl	c38 <arch_new_thread>
    311e:	4b05      	ldr	r3, [pc, #20]	; (3134 <z_setup_new_thread+0x78>)
    3120:	6566      	str	r6, [r4, #84]	; 0x54
    3122:	689b      	ldr	r3, [r3, #8]
    3124:	b103      	cbz	r3, 3128 <z_setup_new_thread+0x6c>
    3126:	6edb      	ldr	r3, [r3, #108]	; 0x6c
    3128:	4648      	mov	r0, r9
    312a:	66e3      	str	r3, [r4, #108]	; 0x6c
    312c:	b005      	add	sp, #20
    312e:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    3132:	bf00      	nop
    3134:	200003c0 	.word	0x200003c0

00003138 <unready_thread>:
    3138:	b538      	push	{r3, r4, r5, lr}
    313a:	f990 200d 	ldrsb.w	r2, [r0, #13]
    313e:	4601      	mov	r1, r0
    3140:	2a00      	cmp	r2, #0
    3142:	7b43      	ldrb	r3, [r0, #13]
    3144:	da04      	bge.n	3150 <unready_thread+0x18>
    3146:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    314a:	7343      	strb	r3, [r0, #13]
    314c:	f001 fc37 	bl	49be <sys_dlist_remove>
    3150:	4d0d      	ldr	r5, [pc, #52]	; (3188 <unready_thread+0x50>)
    3152:	462a      	mov	r2, r5
    3154:	f852 4f18 	ldr.w	r4, [r2, #24]!
    3158:	68ab      	ldr	r3, [r5, #8]
    315a:	4294      	cmp	r4, r2
    315c:	d000      	beq.n	3160 <unready_thread+0x28>
    315e:	b904      	cbnz	r4, 3162 <unready_thread+0x2a>
    3160:	68ec      	ldr	r4, [r5, #12]
    3162:	428b      	cmp	r3, r1
    3164:	d007      	beq.n	3176 <unready_thread+0x3e>
    3166:	7b5a      	ldrb	r2, [r3, #13]
    3168:	06d2      	lsls	r2, r2, #27
    316a:	d104      	bne.n	3176 <unready_thread+0x3e>
    316c:	89da      	ldrh	r2, [r3, #14]
    316e:	2a7f      	cmp	r2, #127	; 0x7f
    3170:	d901      	bls.n	3176 <unready_thread+0x3e>
    3172:	69a2      	ldr	r2, [r4, #24]
    3174:	b12a      	cbz	r2, 3182 <unready_thread+0x4a>
    3176:	42a3      	cmp	r3, r4
    3178:	d002      	beq.n	3180 <unready_thread+0x48>
    317a:	4620      	mov	r0, r4
    317c:	f000 fab8 	bl	36f0 <z_reset_time_slice>
    3180:	4623      	mov	r3, r4
    3182:	616b      	str	r3, [r5, #20]
    3184:	bd38      	pop	{r3, r4, r5, pc}
    3186:	bf00      	nop
    3188:	200003c0 	.word	0x200003c0

0000318c <ready_thread>:
    318c:	b570      	push	{r4, r5, r6, lr}
    318e:	f990 300d 	ldrsb.w	r3, [r0, #13]
    3192:	7b42      	ldrb	r2, [r0, #13]
    3194:	2b00      	cmp	r3, #0
    3196:	db36      	blt.n	3206 <ready_thread+0x7a>
    3198:	06d1      	lsls	r1, r2, #27
    319a:	d134      	bne.n	3206 <ready_thread+0x7a>
    319c:	6983      	ldr	r3, [r0, #24]
    319e:	2b00      	cmp	r3, #0
    31a0:	d131      	bne.n	3206 <ready_thread+0x7a>
    31a2:	4c1c      	ldr	r4, [pc, #112]	; (3214 <ready_thread+0x88>)
    31a4:	f062 027f 	orn	r2, r2, #127	; 0x7f
    31a8:	7342      	strb	r2, [r0, #13]
    31aa:	4622      	mov	r2, r4
    31ac:	f852 1f18 	ldr.w	r1, [r2, #24]!
    31b0:	4291      	cmp	r1, r2
    31b2:	bf18      	it	ne
    31b4:	460b      	movne	r3, r1
    31b6:	69e1      	ldr	r1, [r4, #28]
    31b8:	b923      	cbnz	r3, 31c4 <ready_thread+0x38>
    31ba:	e9c0 2100 	strd	r2, r1, [r0]
    31be:	6008      	str	r0, [r1, #0]
    31c0:	61e0      	str	r0, [r4, #28]
    31c2:	e00c      	b.n	31de <ready_thread+0x52>
    31c4:	f990 500e 	ldrsb.w	r5, [r0, #14]
    31c8:	f993 600e 	ldrsb.w	r6, [r3, #14]
    31cc:	42b5      	cmp	r5, r6
    31ce:	d01b      	beq.n	3208 <ready_thread+0x7c>
    31d0:	42ae      	cmp	r6, r5
    31d2:	dd19      	ble.n	3208 <ready_thread+0x7c>
    31d4:	6859      	ldr	r1, [r3, #4]
    31d6:	e9c0 3100 	strd	r3, r1, [r0]
    31da:	6008      	str	r0, [r1, #0]
    31dc:	6058      	str	r0, [r3, #4]
    31de:	69a5      	ldr	r5, [r4, #24]
    31e0:	4295      	cmp	r5, r2
    31e2:	d000      	beq.n	31e6 <ready_thread+0x5a>
    31e4:	b905      	cbnz	r5, 31e8 <ready_thread+0x5c>
    31e6:	68e5      	ldr	r5, [r4, #12]
    31e8:	68a3      	ldr	r3, [r4, #8]
    31ea:	7b5a      	ldrb	r2, [r3, #13]
    31ec:	06d2      	lsls	r2, r2, #27
    31ee:	d104      	bne.n	31fa <ready_thread+0x6e>
    31f0:	89da      	ldrh	r2, [r3, #14]
    31f2:	2a7f      	cmp	r2, #127	; 0x7f
    31f4:	d901      	bls.n	31fa <ready_thread+0x6e>
    31f6:	69aa      	ldr	r2, [r5, #24]
    31f8:	b152      	cbz	r2, 3210 <ready_thread+0x84>
    31fa:	42ab      	cmp	r3, r5
    31fc:	d002      	beq.n	3204 <ready_thread+0x78>
    31fe:	4628      	mov	r0, r5
    3200:	f000 fa76 	bl	36f0 <z_reset_time_slice>
    3204:	6165      	str	r5, [r4, #20]
    3206:	bd70      	pop	{r4, r5, r6, pc}
    3208:	4299      	cmp	r1, r3
    320a:	d0d6      	beq.n	31ba <ready_thread+0x2e>
    320c:	681b      	ldr	r3, [r3, #0]
    320e:	e7d3      	b.n	31b8 <ready_thread+0x2c>
    3210:	6163      	str	r3, [r4, #20]
    3212:	e7f8      	b.n	3206 <ready_thread+0x7a>
    3214:	200003c0 	.word	0x200003c0

00003218 <z_thread_halt>:
    3218:	2a00      	cmp	r2, #0
    321a:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    321e:	bf0c      	ite	eq
    3220:	f04f 0910 	moveq.w	r9, #16
    3224:	f04f 0908 	movne.w	r9, #8
    3228:	7b42      	ldrb	r2, [r0, #13]
    322a:	4604      	mov	r4, r0
    322c:	ea19 0f02 	tst.w	r9, r2
    3230:	460f      	mov	r7, r1
    3232:	d121      	bne.n	3278 <z_thread_halt+0x60>
    3234:	ea49 0302 	orr.w	r3, r9, r2
    3238:	09d2      	lsrs	r2, r2, #7
    323a:	d12a      	bne.n	3292 <z_thread_halt+0x7a>
    323c:	7343      	strb	r3, [r0, #13]
    323e:	f1b9 0f08 	cmp.w	r9, #8
    3242:	d02c      	beq.n	329e <z_thread_halt+0x86>
    3244:	f04f 0800 	mov.w	r8, #0
    3248:	4e34      	ldr	r6, [pc, #208]	; (331c <z_thread_halt+0x104>)
    324a:	4633      	mov	r3, r6
    324c:	f853 5f18 	ldr.w	r5, [r3, #24]!
    3250:	429d      	cmp	r5, r3
    3252:	d000      	beq.n	3256 <z_thread_halt+0x3e>
    3254:	b905      	cbnz	r5, 3258 <z_thread_halt+0x40>
    3256:	68f5      	ldr	r5, [r6, #12]
    3258:	68b3      	ldr	r3, [r6, #8]
    325a:	42ab      	cmp	r3, r5
    325c:	d002      	beq.n	3264 <z_thread_halt+0x4c>
    325e:	4628      	mov	r0, r5
    3260:	f000 fa46 	bl	36f0 <z_reset_time_slice>
    3264:	f1b9 0f10 	cmp.w	r9, #16
    3268:	6175      	str	r5, [r6, #20]
    326a:	d144      	bne.n	32f6 <z_thread_halt+0xde>
    326c:	f3bf 8f5f 	dmb	sy
    3270:	7b63      	ldrb	r3, [r4, #13]
    3272:	f023 0360 	bic.w	r3, r3, #96	; 0x60
    3276:	7363      	strb	r3, [r4, #13]
    3278:	4b28      	ldr	r3, [pc, #160]	; (331c <z_thread_halt+0x104>)
    327a:	689b      	ldr	r3, [r3, #8]
    327c:	42a3      	cmp	r3, r4
    327e:	d147      	bne.n	3310 <z_thread_halt+0xf8>
    3280:	f3ef 8305 	mrs	r3, IPSR
    3284:	2b00      	cmp	r3, #0
    3286:	d143      	bne.n	3310 <z_thread_halt+0xf8>
    3288:	4638      	mov	r0, r7
    328a:	e8bd 43f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    328e:	f7fd bc15 	b.w	abc <arch_swap>
    3292:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    3296:	7343      	strb	r3, [r0, #13]
    3298:	f001 fb91 	bl	49be <sys_dlist_remove>
    329c:	e7cf      	b.n	323e <z_thread_halt+0x26>
    329e:	68a3      	ldr	r3, [r4, #8]
    32a0:	b113      	cbz	r3, 32a8 <z_thread_halt+0x90>
    32a2:	4620      	mov	r0, r4
    32a4:	f001 fb93 	bl	49ce <unpend_thread_no_timeout>
    32a8:	f104 0018 	add.w	r0, r4, #24
    32ac:	f001 fc31 	bl	4b12 <z_abort_timeout>
    32b0:	6da5      	ldr	r5, [r4, #88]	; 0x58
    32b2:	f104 0658 	add.w	r6, r4, #88	; 0x58
    32b6:	42ae      	cmp	r6, r5
    32b8:	d011      	beq.n	32de <z_thread_halt+0xc6>
    32ba:	f04f 0800 	mov.w	r8, #0
    32be:	b175      	cbz	r5, 32de <z_thread_halt+0xc6>
    32c0:	4628      	mov	r0, r5
    32c2:	f001 fb84 	bl	49ce <unpend_thread_no_timeout>
    32c6:	f105 0018 	add.w	r0, r5, #24
    32ca:	f001 fc22 	bl	4b12 <z_abort_timeout>
    32ce:	4628      	mov	r0, r5
    32d0:	f8c5 8078 	str.w	r8, [r5, #120]	; 0x78
    32d4:	f7ff ff5a 	bl	318c <ready_thread>
    32d8:	6da5      	ldr	r5, [r4, #88]	; 0x58
    32da:	42ae      	cmp	r6, r5
    32dc:	d1ef      	bne.n	32be <z_thread_halt+0xa6>
    32de:	4b0f      	ldr	r3, [pc, #60]	; (331c <z_thread_halt+0x104>)
    32e0:	689b      	ldr	r3, [r3, #8]
    32e2:	429c      	cmp	r4, r3
    32e4:	d1ae      	bne.n	3244 <z_thread_halt+0x2c>
    32e6:	f3ef 8805 	mrs	r8, IPSR
    32ea:	f1b8 0800 	subs.w	r8, r8, #0
    32ee:	bf18      	it	ne
    32f0:	f04f 0801 	movne.w	r8, #1
    32f4:	e7a8      	b.n	3248 <z_thread_halt+0x30>
    32f6:	f1b8 0f00 	cmp.w	r8, #0
    32fa:	d0b7      	beq.n	326c <z_thread_halt+0x54>
    32fc:	f240 1201 	movw	r2, #257	; 0x101
    3300:	4b07      	ldr	r3, [pc, #28]	; (3320 <z_thread_halt+0x108>)
    3302:	819a      	strh	r2, [r3, #12]
    3304:	2200      	movs	r2, #0
    3306:	60b3      	str	r3, [r6, #8]
    3308:	e9c3 2218 	strd	r2, r2, [r3, #96]	; 0x60
    330c:	66da      	str	r2, [r3, #108]	; 0x6c
    330e:	e7ad      	b.n	326c <z_thread_halt+0x54>
    3310:	f387 8811 	msr	BASEPRI, r7
    3314:	f3bf 8f6f 	isb	sy
    3318:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
    331c:	200003c0 	.word	0x200003c0
    3320:	200001d8 	.word	0x200001d8

00003324 <move_thread_to_end_of_prio_q>:
    3324:	b570      	push	{r4, r5, r6, lr}
    3326:	f990 200d 	ldrsb.w	r2, [r0, #13]
    332a:	4601      	mov	r1, r0
    332c:	2a00      	cmp	r2, #0
    332e:	7b43      	ldrb	r3, [r0, #13]
    3330:	da04      	bge.n	333c <move_thread_to_end_of_prio_q+0x18>
    3332:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    3336:	7343      	strb	r3, [r0, #13]
    3338:	f001 fb41 	bl	49be <sys_dlist_remove>
    333c:	4c1d      	ldr	r4, [pc, #116]	; (33b4 <move_thread_to_end_of_prio_q+0x90>)
    333e:	7b4b      	ldrb	r3, [r1, #13]
    3340:	4622      	mov	r2, r4
    3342:	f063 037f 	orn	r3, r3, #127	; 0x7f
    3346:	734b      	strb	r3, [r1, #13]
    3348:	f852 3f18 	ldr.w	r3, [r2, #24]!
    334c:	69e0      	ldr	r0, [r4, #28]
    334e:	4293      	cmp	r3, r2
    3350:	bf08      	it	eq
    3352:	2300      	moveq	r3, #0
    3354:	b923      	cbnz	r3, 3360 <move_thread_to_end_of_prio_q+0x3c>
    3356:	e9c1 2000 	strd	r2, r0, [r1]
    335a:	6001      	str	r1, [r0, #0]
    335c:	61e1      	str	r1, [r4, #28]
    335e:	e00c      	b.n	337a <move_thread_to_end_of_prio_q+0x56>
    3360:	f991 500e 	ldrsb.w	r5, [r1, #14]
    3364:	f993 600e 	ldrsb.w	r6, [r3, #14]
    3368:	42b5      	cmp	r5, r6
    336a:	d01e      	beq.n	33aa <move_thread_to_end_of_prio_q+0x86>
    336c:	42ae      	cmp	r6, r5
    336e:	dd1c      	ble.n	33aa <move_thread_to_end_of_prio_q+0x86>
    3370:	6858      	ldr	r0, [r3, #4]
    3372:	e9c1 3000 	strd	r3, r0, [r1]
    3376:	6001      	str	r1, [r0, #0]
    3378:	6059      	str	r1, [r3, #4]
    337a:	69a5      	ldr	r5, [r4, #24]
    337c:	68a3      	ldr	r3, [r4, #8]
    337e:	4295      	cmp	r5, r2
    3380:	d000      	beq.n	3384 <move_thread_to_end_of_prio_q+0x60>
    3382:	b905      	cbnz	r5, 3386 <move_thread_to_end_of_prio_q+0x62>
    3384:	68e5      	ldr	r5, [r4, #12]
    3386:	428b      	cmp	r3, r1
    3388:	d007      	beq.n	339a <move_thread_to_end_of_prio_q+0x76>
    338a:	7b5a      	ldrb	r2, [r3, #13]
    338c:	06d2      	lsls	r2, r2, #27
    338e:	d104      	bne.n	339a <move_thread_to_end_of_prio_q+0x76>
    3390:	89da      	ldrh	r2, [r3, #14]
    3392:	2a7f      	cmp	r2, #127	; 0x7f
    3394:	d901      	bls.n	339a <move_thread_to_end_of_prio_q+0x76>
    3396:	69aa      	ldr	r2, [r5, #24]
    3398:	b12a      	cbz	r2, 33a6 <move_thread_to_end_of_prio_q+0x82>
    339a:	42ab      	cmp	r3, r5
    339c:	d002      	beq.n	33a4 <move_thread_to_end_of_prio_q+0x80>
    339e:	4628      	mov	r0, r5
    33a0:	f000 f9a6 	bl	36f0 <z_reset_time_slice>
    33a4:	462b      	mov	r3, r5
    33a6:	6163      	str	r3, [r4, #20]
    33a8:	bd70      	pop	{r4, r5, r6, pc}
    33aa:	4298      	cmp	r0, r3
    33ac:	d0d3      	beq.n	3356 <move_thread_to_end_of_prio_q+0x32>
    33ae:	681b      	ldr	r3, [r3, #0]
    33b0:	e7d0      	b.n	3354 <move_thread_to_end_of_prio_q+0x30>
    33b2:	bf00      	nop
    33b4:	200003c0 	.word	0x200003c0

000033b8 <z_pend_curr>:
    33b8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    33ba:	4b12      	ldr	r3, [pc, #72]	; (3404 <z_pend_curr+0x4c>)
    33bc:	460c      	mov	r4, r1
    33be:	e9dd 7606 	ldrd	r7, r6, [sp, #24]
    33c2:	4611      	mov	r1, r2
    33c4:	6898      	ldr	r0, [r3, #8]
    33c6:	4a10      	ldr	r2, [pc, #64]	; (3408 <z_pend_curr+0x50>)
    33c8:	6010      	str	r0, [r2, #0]
    33ca:	f3ef 8211 	mrs	r2, BASEPRI
    33ce:	2220      	movs	r2, #32
    33d0:	f382 8812 	msr	BASEPRI_MAX, r2
    33d4:	f3bf 8f6f 	isb	sy
    33d8:	689d      	ldr	r5, [r3, #8]
    33da:	4628      	mov	r0, r5
    33dc:	f001 fb01 	bl	49e2 <add_to_waitq_locked>
    33e0:	f1b6 3fff 	cmp.w	r6, #4294967295	; 0xffffffff
    33e4:	bf08      	it	eq
    33e6:	f1b7 3fff 	cmpeq.w	r7, #4294967295	; 0xffffffff
    33ea:	d006      	beq.n	33fa <z_pend_curr+0x42>
    33ec:	463a      	mov	r2, r7
    33ee:	4633      	mov	r3, r6
    33f0:	4906      	ldr	r1, [pc, #24]	; (340c <z_pend_curr+0x54>)
    33f2:	f105 0018 	add.w	r0, r5, #24
    33f6:	f000 fa33 	bl	3860 <z_add_timeout>
    33fa:	4620      	mov	r0, r4
    33fc:	e8bd 40f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, lr}
    3400:	f7fd bb5c 	b.w	abc <arch_swap>
    3404:	200003c0 	.word	0x200003c0
    3408:	200003e0 	.word	0x200003e0
    340c:	00004ac7 	.word	0x00004ac7

00003410 <z_reschedule>:
    3410:	b949      	cbnz	r1, 3426 <z_reschedule+0x16>
    3412:	f3ef 8005 	mrs	r0, IPSR
    3416:	b930      	cbnz	r0, 3426 <z_reschedule+0x16>
    3418:	4b05      	ldr	r3, [pc, #20]	; (3430 <z_reschedule+0x20>)
    341a:	695a      	ldr	r2, [r3, #20]
    341c:	689b      	ldr	r3, [r3, #8]
    341e:	429a      	cmp	r2, r3
    3420:	d001      	beq.n	3426 <z_reschedule+0x16>
    3422:	f7fd bb4b 	b.w	abc <arch_swap>
    3426:	f381 8811 	msr	BASEPRI, r1
    342a:	f3bf 8f6f 	isb	sy
    342e:	4770      	bx	lr
    3430:	200003c0 	.word	0x200003c0

00003434 <z_sched_start>:
    3434:	b510      	push	{r4, lr}
    3436:	f3ef 8411 	mrs	r4, BASEPRI
    343a:	2220      	movs	r2, #32
    343c:	f382 8812 	msr	BASEPRI_MAX, r2
    3440:	f3bf 8f6f 	isb	sy
    3444:	7b42      	ldrb	r2, [r0, #13]
    3446:	0751      	lsls	r1, r2, #29
    3448:	d404      	bmi.n	3454 <z_sched_start+0x20>
    344a:	f384 8811 	msr	BASEPRI, r4
    344e:	f3bf 8f6f 	isb	sy
    3452:	bd10      	pop	{r4, pc}
    3454:	f022 0204 	bic.w	r2, r2, #4
    3458:	7342      	strb	r2, [r0, #13]
    345a:	f7ff fe97 	bl	318c <ready_thread>
    345e:	4621      	mov	r1, r4
    3460:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    3464:	4801      	ldr	r0, [pc, #4]	; (346c <z_sched_start+0x38>)
    3466:	f7ff bfd3 	b.w	3410 <z_reschedule>
    346a:	bf00      	nop
    346c:	200003f6 	.word	0x200003f6

00003470 <z_reschedule_irqlock>:
    3470:	4603      	mov	r3, r0
    3472:	b948      	cbnz	r0, 3488 <z_reschedule_irqlock+0x18>
    3474:	f3ef 8205 	mrs	r2, IPSR
    3478:	b932      	cbnz	r2, 3488 <z_reschedule_irqlock+0x18>
    347a:	4a06      	ldr	r2, [pc, #24]	; (3494 <z_reschedule_irqlock+0x24>)
    347c:	6951      	ldr	r1, [r2, #20]
    347e:	6892      	ldr	r2, [r2, #8]
    3480:	4291      	cmp	r1, r2
    3482:	d001      	beq.n	3488 <z_reschedule_irqlock+0x18>
    3484:	f7fd bb1a 	b.w	abc <arch_swap>
    3488:	f383 8811 	msr	BASEPRI, r3
    348c:	f3bf 8f6f 	isb	sy
    3490:	4770      	bx	lr
    3492:	bf00      	nop
    3494:	200003c0 	.word	0x200003c0

00003498 <k_sched_lock>:
    3498:	f3ef 8111 	mrs	r1, BASEPRI
    349c:	2320      	movs	r3, #32
    349e:	f383 8812 	msr	BASEPRI_MAX, r3
    34a2:	f3bf 8f6f 	isb	sy
    34a6:	4b05      	ldr	r3, [pc, #20]	; (34bc <k_sched_lock+0x24>)
    34a8:	689a      	ldr	r2, [r3, #8]
    34aa:	7bd3      	ldrb	r3, [r2, #15]
    34ac:	3b01      	subs	r3, #1
    34ae:	73d3      	strb	r3, [r2, #15]
    34b0:	f381 8811 	msr	BASEPRI, r1
    34b4:	f3bf 8f6f 	isb	sy
    34b8:	4770      	bx	lr
    34ba:	bf00      	nop
    34bc:	200003c0 	.word	0x200003c0

000034c0 <k_sched_unlock>:
    34c0:	b570      	push	{r4, r5, r6, lr}
    34c2:	f3ef 8611 	mrs	r6, BASEPRI
    34c6:	2320      	movs	r3, #32
    34c8:	f383 8812 	msr	BASEPRI_MAX, r3
    34cc:	f3bf 8f6f 	isb	sy
    34d0:	4d14      	ldr	r5, [pc, #80]	; (3524 <k_sched_unlock+0x64>)
    34d2:	68ab      	ldr	r3, [r5, #8]
    34d4:	7bda      	ldrb	r2, [r3, #15]
    34d6:	3201      	adds	r2, #1
    34d8:	73da      	strb	r2, [r3, #15]
    34da:	462a      	mov	r2, r5
    34dc:	f852 4f18 	ldr.w	r4, [r2, #24]!
    34e0:	4294      	cmp	r4, r2
    34e2:	d000      	beq.n	34e6 <k_sched_unlock+0x26>
    34e4:	b904      	cbnz	r4, 34e8 <k_sched_unlock+0x28>
    34e6:	68ec      	ldr	r4, [r5, #12]
    34e8:	7b5a      	ldrb	r2, [r3, #13]
    34ea:	06d2      	lsls	r2, r2, #27
    34ec:	d104      	bne.n	34f8 <k_sched_unlock+0x38>
    34ee:	89da      	ldrh	r2, [r3, #14]
    34f0:	2a7f      	cmp	r2, #127	; 0x7f
    34f2:	d901      	bls.n	34f8 <k_sched_unlock+0x38>
    34f4:	69a2      	ldr	r2, [r4, #24]
    34f6:	b12a      	cbz	r2, 3504 <k_sched_unlock+0x44>
    34f8:	42a3      	cmp	r3, r4
    34fa:	d002      	beq.n	3502 <k_sched_unlock+0x42>
    34fc:	4620      	mov	r0, r4
    34fe:	f000 f8f7 	bl	36f0 <z_reset_time_slice>
    3502:	4623      	mov	r3, r4
    3504:	616b      	str	r3, [r5, #20]
    3506:	f386 8811 	msr	BASEPRI, r6
    350a:	f3bf 8f6f 	isb	sy
    350e:	f3ef 8011 	mrs	r0, BASEPRI
    3512:	2320      	movs	r3, #32
    3514:	f383 8812 	msr	BASEPRI_MAX, r3
    3518:	f3bf 8f6f 	isb	sy
    351c:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    3520:	f7ff bfa6 	b.w	3470 <z_reschedule_irqlock>
    3524:	200003c0 	.word	0x200003c0

00003528 <z_sched_init>:
    3528:	4b02      	ldr	r3, [pc, #8]	; (3534 <z_sched_init+0xc>)
    352a:	f103 0218 	add.w	r2, r3, #24
    352e:	e9c3 2206 	strd	r2, r2, [r3, #24]
    3532:	4770      	bx	lr
    3534:	200003c0 	.word	0x200003c0

00003538 <z_impl_k_yield>:
    3538:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    353a:	f3ef 8611 	mrs	r6, BASEPRI
    353e:	2320      	movs	r3, #32
    3540:	f383 8812 	msr	BASEPRI_MAX, r3
    3544:	f3bf 8f6f 	isb	sy
    3548:	4c1d      	ldr	r4, [pc, #116]	; (35c0 <z_impl_k_yield+0x88>)
    354a:	4621      	mov	r1, r4
    354c:	68a0      	ldr	r0, [r4, #8]
    354e:	7b43      	ldrb	r3, [r0, #13]
    3550:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    3554:	7343      	strb	r3, [r0, #13]
    3556:	f001 fa32 	bl	49be <sys_dlist_remove>
    355a:	68a3      	ldr	r3, [r4, #8]
    355c:	7b5a      	ldrb	r2, [r3, #13]
    355e:	f062 027f 	orn	r2, r2, #127	; 0x7f
    3562:	735a      	strb	r2, [r3, #13]
    3564:	f851 2f18 	ldr.w	r2, [r1, #24]!
    3568:	69e0      	ldr	r0, [r4, #28]
    356a:	428a      	cmp	r2, r1
    356c:	bf08      	it	eq
    356e:	2200      	moveq	r2, #0
    3570:	b922      	cbnz	r2, 357c <z_impl_k_yield+0x44>
    3572:	e9c3 1000 	strd	r1, r0, [r3]
    3576:	6003      	str	r3, [r0, #0]
    3578:	61e3      	str	r3, [r4, #28]
    357a:	e00c      	b.n	3596 <z_impl_k_yield+0x5e>
    357c:	f993 500e 	ldrsb.w	r5, [r3, #14]
    3580:	f992 700e 	ldrsb.w	r7, [r2, #14]
    3584:	42bd      	cmp	r5, r7
    3586:	d017      	beq.n	35b8 <z_impl_k_yield+0x80>
    3588:	42af      	cmp	r7, r5
    358a:	dd15      	ble.n	35b8 <z_impl_k_yield+0x80>
    358c:	6850      	ldr	r0, [r2, #4]
    358e:	e9c3 2000 	strd	r2, r0, [r3]
    3592:	6003      	str	r3, [r0, #0]
    3594:	6053      	str	r3, [r2, #4]
    3596:	69a5      	ldr	r5, [r4, #24]
    3598:	428d      	cmp	r5, r1
    359a:	d000      	beq.n	359e <z_impl_k_yield+0x66>
    359c:	b905      	cbnz	r5, 35a0 <z_impl_k_yield+0x68>
    359e:	68e5      	ldr	r5, [r4, #12]
    35a0:	68a3      	ldr	r3, [r4, #8]
    35a2:	429d      	cmp	r5, r3
    35a4:	d002      	beq.n	35ac <z_impl_k_yield+0x74>
    35a6:	4628      	mov	r0, r5
    35a8:	f000 f8a2 	bl	36f0 <z_reset_time_slice>
    35ac:	6165      	str	r5, [r4, #20]
    35ae:	4630      	mov	r0, r6
    35b0:	e8bd 40f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, lr}
    35b4:	f7fd ba82 	b.w	abc <arch_swap>
    35b8:	4282      	cmp	r2, r0
    35ba:	d0da      	beq.n	3572 <z_impl_k_yield+0x3a>
    35bc:	6812      	ldr	r2, [r2, #0]
    35be:	e7d7      	b.n	3570 <z_impl_k_yield+0x38>
    35c0:	200003c0 	.word	0x200003c0

000035c4 <z_tick_sleep>:
    35c4:	ea50 0301 	orrs.w	r3, r0, r1
    35c8:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    35cc:	4605      	mov	r5, r0
    35ce:	460e      	mov	r6, r1
    35d0:	d103      	bne.n	35da <z_tick_sleep+0x16>
    35d2:	f7ff ffb1 	bl	3538 <z_impl_k_yield>
    35d6:	2000      	movs	r0, #0
    35d8:	e02b      	b.n	3632 <z_tick_sleep+0x6e>
    35da:	1c83      	adds	r3, r0, #2
    35dc:	f171 33ff 	sbcs.w	r3, r1, #4294967295	; 0xffffffff
    35e0:	db29      	blt.n	3636 <z_tick_sleep+0x72>
    35e2:	f001 faab 	bl	4b3c <sys_clock_tick_get_32>
    35e6:	182c      	adds	r4, r5, r0
    35e8:	f3ef 8811 	mrs	r8, BASEPRI
    35ec:	2320      	movs	r3, #32
    35ee:	f383 8812 	msr	BASEPRI_MAX, r3
    35f2:	f3bf 8f6f 	isb	sy
    35f6:	4f12      	ldr	r7, [pc, #72]	; (3640 <z_tick_sleep+0x7c>)
    35f8:	4b12      	ldr	r3, [pc, #72]	; (3644 <z_tick_sleep+0x80>)
    35fa:	68b8      	ldr	r0, [r7, #8]
    35fc:	6018      	str	r0, [r3, #0]
    35fe:	f7ff fd9b 	bl	3138 <unready_thread>
    3602:	68b8      	ldr	r0, [r7, #8]
    3604:	4910      	ldr	r1, [pc, #64]	; (3648 <z_tick_sleep+0x84>)
    3606:	462a      	mov	r2, r5
    3608:	4633      	mov	r3, r6
    360a:	3018      	adds	r0, #24
    360c:	f000 f928 	bl	3860 <z_add_timeout>
    3610:	68ba      	ldr	r2, [r7, #8]
    3612:	4640      	mov	r0, r8
    3614:	7b53      	ldrb	r3, [r2, #13]
    3616:	f043 0310 	orr.w	r3, r3, #16
    361a:	7353      	strb	r3, [r2, #13]
    361c:	f7fd fa4e 	bl	abc <arch_swap>
    3620:	f001 fa8c 	bl	4b3c <sys_clock_tick_get_32>
    3624:	1a20      	subs	r0, r4, r0
    3626:	eb63 0303 	sbc.w	r3, r3, r3
    362a:	2801      	cmp	r0, #1
    362c:	f173 0300 	sbcs.w	r3, r3, #0
    3630:	dbd1      	blt.n	35d6 <z_tick_sleep+0x12>
    3632:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    3636:	f06f 0401 	mvn.w	r4, #1
    363a:	1a24      	subs	r4, r4, r0
    363c:	e7d4      	b.n	35e8 <z_tick_sleep+0x24>
    363e:	bf00      	nop
    3640:	200003c0 	.word	0x200003c0
    3644:	200003e0 	.word	0x200003e0
    3648:	00004ac7 	.word	0x00004ac7

0000364c <z_impl_k_sleep>:
    364c:	f1b1 3fff 	cmp.w	r1, #4294967295	; 0xffffffff
    3650:	bf08      	it	eq
    3652:	f1b0 3fff 	cmpeq.w	r0, #4294967295	; 0xffffffff
    3656:	b508      	push	{r3, lr}
    3658:	d106      	bne.n	3668 <z_impl_k_sleep+0x1c>
    365a:	4b0a      	ldr	r3, [pc, #40]	; (3684 <z_impl_k_sleep+0x38>)
    365c:	6898      	ldr	r0, [r3, #8]
    365e:	f001 f9f7 	bl	4a50 <z_impl_k_thread_suspend>
    3662:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    3666:	bd08      	pop	{r3, pc}
    3668:	f7ff ffac 	bl	35c4 <z_tick_sleep>
    366c:	f44f 717a 	mov.w	r1, #1000	; 0x3e8
    3670:	f647 73ff 	movw	r3, #32767	; 0x7fff
    3674:	2200      	movs	r2, #0
    3676:	fbc0 3201 	smlal	r3, r2, r0, r1
    367a:	0bd8      	lsrs	r0, r3, #15
    367c:	ea40 4042 	orr.w	r0, r0, r2, lsl #17
    3680:	e7f1      	b.n	3666 <z_impl_k_sleep+0x1a>
    3682:	bf00      	nop
    3684:	200003c0 	.word	0x200003c0

00003688 <z_impl_k_sched_current_thread_query>:
    3688:	4b01      	ldr	r3, [pc, #4]	; (3690 <z_impl_k_sched_current_thread_query+0x8>)
    368a:	6898      	ldr	r0, [r3, #8]
    368c:	4770      	bx	lr
    368e:	bf00      	nop
    3690:	200003c0 	.word	0x200003c0

00003694 <slice_timeout>:
    3694:	2201      	movs	r2, #1
    3696:	4b04      	ldr	r3, [pc, #16]	; (36a8 <slice_timeout+0x14>)
    3698:	1ac0      	subs	r0, r0, r3
    369a:	4b04      	ldr	r3, [pc, #16]	; (36ac <slice_timeout+0x18>)
    369c:	10c0      	asrs	r0, r0, #3
    369e:	4358      	muls	r0, r3
    36a0:	4b03      	ldr	r3, [pc, #12]	; (36b0 <slice_timeout+0x1c>)
    36a2:	541a      	strb	r2, [r3, r0]
    36a4:	4770      	bx	lr
    36a6:	bf00      	nop
    36a8:	20000258 	.word	0x20000258
    36ac:	aaaaaaab 	.word	0xaaaaaaab
    36b0:	200003f6 	.word	0x200003f6

000036b4 <thread_is_sliceable>:
    36b4:	89c3      	ldrh	r3, [r0, #14]
    36b6:	2b7f      	cmp	r3, #127	; 0x7f
    36b8:	d812      	bhi.n	36e0 <thread_is_sliceable+0x2c>
    36ba:	4b0a      	ldr	r3, [pc, #40]	; (36e4 <thread_is_sliceable+0x30>)
    36bc:	681b      	ldr	r3, [r3, #0]
    36be:	b163      	cbz	r3, 36da <thread_is_sliceable+0x26>
    36c0:	4b09      	ldr	r3, [pc, #36]	; (36e8 <thread_is_sliceable+0x34>)
    36c2:	f990 200e 	ldrsb.w	r2, [r0, #14]
    36c6:	681b      	ldr	r3, [r3, #0]
    36c8:	429a      	cmp	r2, r3
    36ca:	db09      	blt.n	36e0 <thread_is_sliceable+0x2c>
    36cc:	7b43      	ldrb	r3, [r0, #13]
    36ce:	06db      	lsls	r3, r3, #27
    36d0:	d106      	bne.n	36e0 <thread_is_sliceable+0x2c>
    36d2:	4b06      	ldr	r3, [pc, #24]	; (36ec <thread_is_sliceable+0x38>)
    36d4:	1ac3      	subs	r3, r0, r3
    36d6:	bf18      	it	ne
    36d8:	2301      	movne	r3, #1
    36da:	f003 0001 	and.w	r0, r3, #1
    36de:	4770      	bx	lr
    36e0:	2300      	movs	r3, #0
    36e2:	e7fa      	b.n	36da <thread_is_sliceable+0x26>
    36e4:	200003e8 	.word	0x200003e8
    36e8:	200003e4 	.word	0x200003e4
    36ec:	200000d8 	.word	0x200000d8

000036f0 <z_reset_time_slice>:
    36f0:	b570      	push	{r4, r5, r6, lr}
    36f2:	4b0e      	ldr	r3, [pc, #56]	; (372c <z_reset_time_slice+0x3c>)
    36f4:	4c0e      	ldr	r4, [pc, #56]	; (3730 <z_reset_time_slice+0x40>)
    36f6:	7c1e      	ldrb	r6, [r3, #16]
    36f8:	4605      	mov	r5, r0
    36fa:	eb06 0346 	add.w	r3, r6, r6, lsl #1
    36fe:	eb04 04c3 	add.w	r4, r4, r3, lsl #3
    3702:	4620      	mov	r0, r4
    3704:	f001 fa05 	bl	4b12 <z_abort_timeout>
    3708:	2200      	movs	r2, #0
    370a:	4b0a      	ldr	r3, [pc, #40]	; (3734 <z_reset_time_slice+0x44>)
    370c:	4628      	mov	r0, r5
    370e:	559a      	strb	r2, [r3, r6]
    3710:	f7ff ffd0 	bl	36b4 <thread_is_sliceable>
    3714:	b148      	cbz	r0, 372a <z_reset_time_slice+0x3a>
    3716:	4b08      	ldr	r3, [pc, #32]	; (3738 <z_reset_time_slice+0x48>)
    3718:	4620      	mov	r0, r4
    371a:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    371e:	681a      	ldr	r2, [r3, #0]
    3720:	4906      	ldr	r1, [pc, #24]	; (373c <z_reset_time_slice+0x4c>)
    3722:	3a01      	subs	r2, #1
    3724:	17d3      	asrs	r3, r2, #31
    3726:	f000 b89b 	b.w	3860 <z_add_timeout>
    372a:	bd70      	pop	{r4, r5, r6, pc}
    372c:	200003c0 	.word	0x200003c0
    3730:	20000258 	.word	0x20000258
    3734:	200003f6 	.word	0x200003f6
    3738:	200003e8 	.word	0x200003e8
    373c:	00003695 	.word	0x00003695

00003740 <z_time_slice>:
    3740:	b538      	push	{r3, r4, r5, lr}
    3742:	f3ef 8511 	mrs	r5, BASEPRI
    3746:	2320      	movs	r3, #32
    3748:	f383 8812 	msr	BASEPRI_MAX, r3
    374c:	f3bf 8f6f 	isb	sy
    3750:	4b10      	ldr	r3, [pc, #64]	; (3794 <z_time_slice+0x54>)
    3752:	4a11      	ldr	r2, [pc, #68]	; (3798 <z_time_slice+0x58>)
    3754:	689c      	ldr	r4, [r3, #8]
    3756:	6810      	ldr	r0, [r2, #0]
    3758:	42a0      	cmp	r0, r4
    375a:	d106      	bne.n	376a <z_time_slice+0x2a>
    375c:	f7ff ffc8 	bl	36f0 <z_reset_time_slice>
    3760:	f385 8811 	msr	BASEPRI, r5
    3764:	f3bf 8f6f 	isb	sy
    3768:	bd38      	pop	{r3, r4, r5, pc}
    376a:	2100      	movs	r1, #0
    376c:	7c1b      	ldrb	r3, [r3, #16]
    376e:	6011      	str	r1, [r2, #0]
    3770:	4a0a      	ldr	r2, [pc, #40]	; (379c <z_time_slice+0x5c>)
    3772:	5cd3      	ldrb	r3, [r2, r3]
    3774:	2b00      	cmp	r3, #0
    3776:	d0f3      	beq.n	3760 <z_time_slice+0x20>
    3778:	4620      	mov	r0, r4
    377a:	f7ff ff9b 	bl	36b4 <thread_is_sliceable>
    377e:	2800      	cmp	r0, #0
    3780:	d0ee      	beq.n	3760 <z_time_slice+0x20>
    3782:	7b63      	ldrb	r3, [r4, #13]
    3784:	06db      	lsls	r3, r3, #27
    3786:	d102      	bne.n	378e <z_time_slice+0x4e>
    3788:	4620      	mov	r0, r4
    378a:	f7ff fdcb 	bl	3324 <move_thread_to_end_of_prio_q>
    378e:	4620      	mov	r0, r4
    3790:	e7e4      	b.n	375c <z_time_slice+0x1c>
    3792:	bf00      	nop
    3794:	200003c0 	.word	0x200003c0
    3798:	200003e0 	.word	0x200003e0
    379c:	200003f6 	.word	0x200003f6

000037a0 <z_data_copy>:
    37a0:	b508      	push	{r3, lr}
    37a2:	4806      	ldr	r0, [pc, #24]	; (37bc <z_data_copy+0x1c>)
    37a4:	4a06      	ldr	r2, [pc, #24]	; (37c0 <z_data_copy+0x20>)
    37a6:	4907      	ldr	r1, [pc, #28]	; (37c4 <z_data_copy+0x24>)
    37a8:	1a12      	subs	r2, r2, r0
    37aa:	f001 f8f2 	bl	4992 <z_early_memcpy>
    37ae:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
    37b2:	4a05      	ldr	r2, [pc, #20]	; (37c8 <z_data_copy+0x28>)
    37b4:	4905      	ldr	r1, [pc, #20]	; (37cc <z_data_copy+0x2c>)
    37b6:	4806      	ldr	r0, [pc, #24]	; (37d0 <z_data_copy+0x30>)
    37b8:	f001 b8eb 	b.w	4992 <z_early_memcpy>
    37bc:	20000000 	.word	0x20000000
    37c0:	200000b0 	.word	0x200000b0
    37c4:	00005428 	.word	0x00005428
    37c8:	00000000 	.word	0x00000000
    37cc:	00005428 	.word	0x00005428
    37d0:	20000000 	.word	0x20000000

000037d4 <elapsed>:
    37d4:	4b03      	ldr	r3, [pc, #12]	; (37e4 <elapsed+0x10>)
    37d6:	681b      	ldr	r3, [r3, #0]
    37d8:	b90b      	cbnz	r3, 37de <elapsed+0xa>
    37da:	f7fe bcb7 	b.w	214c <sys_clock_elapsed>
    37de:	2000      	movs	r0, #0
    37e0:	4770      	bx	lr
    37e2:	bf00      	nop
    37e4:	200003ec 	.word	0x200003ec

000037e8 <remove_timeout>:
    37e8:	b530      	push	{r4, r5, lr}
    37ea:	b170      	cbz	r0, 380a <remove_timeout+0x22>
    37ec:	4b0b      	ldr	r3, [pc, #44]	; (381c <remove_timeout+0x34>)
    37ee:	685b      	ldr	r3, [r3, #4]
    37f0:	4298      	cmp	r0, r3
    37f2:	d00a      	beq.n	380a <remove_timeout+0x22>
    37f4:	6803      	ldr	r3, [r0, #0]
    37f6:	b143      	cbz	r3, 380a <remove_timeout+0x22>
    37f8:	e9d3 2104 	ldrd	r2, r1, [r3, #16]
    37fc:	e9d0 4504 	ldrd	r4, r5, [r0, #16]
    3800:	1912      	adds	r2, r2, r4
    3802:	eb41 0105 	adc.w	r1, r1, r5
    3806:	e9c3 2104 	strd	r2, r1, [r3, #16]
    380a:	e9d0 3200 	ldrd	r3, r2, [r0]
    380e:	6013      	str	r3, [r2, #0]
    3810:	605a      	str	r2, [r3, #4]
    3812:	2300      	movs	r3, #0
    3814:	e9c0 3300 	strd	r3, r3, [r0]
    3818:	bd30      	pop	{r4, r5, pc}
    381a:	bf00      	nop
    381c:	200000a0 	.word	0x200000a0

00003820 <next_timeout>:
    3820:	b510      	push	{r4, lr}
    3822:	4b0e      	ldr	r3, [pc, #56]	; (385c <next_timeout+0x3c>)
    3824:	681c      	ldr	r4, [r3, #0]
    3826:	429c      	cmp	r4, r3
    3828:	d104      	bne.n	3834 <next_timeout+0x14>
    382a:	f7ff ffd3 	bl	37d4 <elapsed>
    382e:	f06f 4000 	mvn.w	r0, #2147483648	; 0x80000000
    3832:	bd10      	pop	{r4, pc}
    3834:	f7ff ffce 	bl	37d4 <elapsed>
    3838:	2c00      	cmp	r4, #0
    383a:	d0f8      	beq.n	382e <next_timeout+0xe>
    383c:	e9d4 3204 	ldrd	r3, r2, [r4, #16]
    3840:	1a1b      	subs	r3, r3, r0
    3842:	eb62 72e0 	sbc.w	r2, r2, r0, asr #31
    3846:	f1b3 4f00 	cmp.w	r3, #2147483648	; 0x80000000
    384a:	f172 0100 	sbcs.w	r1, r2, #0
    384e:	daee      	bge.n	382e <next_timeout+0xe>
    3850:	2a00      	cmp	r2, #0
    3852:	bfac      	ite	ge
    3854:	4618      	movge	r0, r3
    3856:	2000      	movlt	r0, #0
    3858:	e7eb      	b.n	3832 <next_timeout+0x12>
    385a:	bf00      	nop
    385c:	200000a0 	.word	0x200000a0

00003860 <z_add_timeout>:
    3860:	f1b3 3fff 	cmp.w	r3, #4294967295	; 0xffffffff
    3864:	bf08      	it	eq
    3866:	f1b2 3fff 	cmpeq.w	r2, #4294967295	; 0xffffffff
    386a:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    386c:	4604      	mov	r4, r0
    386e:	461d      	mov	r5, r3
    3870:	4616      	mov	r6, r2
    3872:	d05e      	beq.n	3932 <z_add_timeout+0xd2>
    3874:	6081      	str	r1, [r0, #8]
    3876:	f3ef 8711 	mrs	r7, BASEPRI
    387a:	2320      	movs	r3, #32
    387c:	f383 8812 	msr	BASEPRI_MAX, r3
    3880:	f3bf 8f6f 	isb	sy
    3884:	3201      	adds	r2, #1
    3886:	f175 33ff 	sbcs.w	r3, r5, #4294967295	; 0xffffffff
    388a:	da24      	bge.n	38d6 <z_add_timeout+0x76>
    388c:	f06f 0301 	mvn.w	r3, #1
    3890:	492d      	ldr	r1, [pc, #180]	; (3948 <z_add_timeout+0xe8>)
    3892:	e9d1 2000 	ldrd	r2, r0, [r1]
    3896:	1a9b      	subs	r3, r3, r2
    3898:	f04f 32ff 	mov.w	r2, #4294967295	; 0xffffffff
    389c:	eb62 0000 	sbc.w	r0, r2, r0
    38a0:	1b9e      	subs	r6, r3, r6
    38a2:	eb60 0005 	sbc.w	r0, r0, r5
    38a6:	2e01      	cmp	r6, #1
    38a8:	f170 0300 	sbcs.w	r3, r0, #0
    38ac:	da01      	bge.n	38b2 <z_add_timeout+0x52>
    38ae:	2601      	movs	r6, #1
    38b0:	2000      	movs	r0, #0
    38b2:	e9c4 6004 	strd	r6, r0, [r4, #16]
    38b6:	4e25      	ldr	r6, [pc, #148]	; (394c <z_add_timeout+0xec>)
    38b8:	f8d6 c000 	ldr.w	ip, [r6]
    38bc:	6875      	ldr	r5, [r6, #4]
    38be:	45b4      	cmp	ip, r6
    38c0:	bf08      	it	eq
    38c2:	f04f 0c00 	moveq.w	ip, #0
    38c6:	f1bc 0f00 	cmp.w	ip, #0
    38ca:	d10d      	bne.n	38e8 <z_add_timeout+0x88>
    38cc:	e9c4 6500 	strd	r6, r5, [r4]
    38d0:	602c      	str	r4, [r5, #0]
    38d2:	6074      	str	r4, [r6, #4]
    38d4:	e01c      	b.n	3910 <z_add_timeout+0xb0>
    38d6:	f7ff ff7d 	bl	37d4 <elapsed>
    38da:	3601      	adds	r6, #1
    38dc:	f145 0500 	adc.w	r5, r5, #0
    38e0:	1836      	adds	r6, r6, r0
    38e2:	eb45 70e0 	adc.w	r0, r5, r0, asr #31
    38e6:	e7e4      	b.n	38b2 <z_add_timeout+0x52>
    38e8:	e9dc 2004 	ldrd	r2, r0, [ip, #16]
    38ec:	e9d4 3104 	ldrd	r3, r1, [r4, #16]
    38f0:	4293      	cmp	r3, r2
    38f2:	eb71 0e00 	sbcs.w	lr, r1, r0
    38f6:	da1d      	bge.n	3934 <z_add_timeout+0xd4>
    38f8:	1ad2      	subs	r2, r2, r3
    38fa:	f8dc 3004 	ldr.w	r3, [ip, #4]
    38fe:	eb60 0001 	sbc.w	r0, r0, r1
    3902:	e9cc 2004 	strd	r2, r0, [ip, #16]
    3906:	e9c4 c300 	strd	ip, r3, [r4]
    390a:	601c      	str	r4, [r3, #0]
    390c:	f8cc 4004 	str.w	r4, [ip, #4]
    3910:	6833      	ldr	r3, [r6, #0]
    3912:	42b3      	cmp	r3, r6
    3914:	d009      	beq.n	392a <z_add_timeout+0xca>
    3916:	429c      	cmp	r4, r3
    3918:	d107      	bne.n	392a <z_add_timeout+0xca>
    391a:	4b0d      	ldr	r3, [pc, #52]	; (3950 <z_add_timeout+0xf0>)
    391c:	681c      	ldr	r4, [r3, #0]
    391e:	b924      	cbnz	r4, 392a <z_add_timeout+0xca>
    3920:	f7ff ff7e 	bl	3820 <next_timeout>
    3924:	4621      	mov	r1, r4
    3926:	f7fe fbe3 	bl	20f0 <sys_clock_set_timeout>
    392a:	f387 8811 	msr	BASEPRI, r7
    392e:	f3bf 8f6f 	isb	sy
    3932:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    3934:	1a9b      	subs	r3, r3, r2
    3936:	eb61 0100 	sbc.w	r1, r1, r0
    393a:	45ac      	cmp	ip, r5
    393c:	e9c4 3104 	strd	r3, r1, [r4, #16]
    3940:	d0c4      	beq.n	38cc <z_add_timeout+0x6c>
    3942:	f8dc c000 	ldr.w	ip, [ip]
    3946:	e7be      	b.n	38c6 <z_add_timeout+0x66>
    3948:	20000270 	.word	0x20000270
    394c:	200000a0 	.word	0x200000a0
    3950:	200003ec 	.word	0x200003ec

00003954 <sys_clock_announce>:
    3954:	e92d 4ff8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
    3958:	f3ef 8c11 	mrs	ip, BASEPRI
    395c:	2320      	movs	r3, #32
    395e:	f383 8812 	msr	BASEPRI_MAX, r3
    3962:	f3bf 8f6f 	isb	sy
    3966:	f8df a0b0 	ldr.w	sl, [pc, #176]	; 3a18 <sys_clock_announce+0xc4>
    396a:	f8df 90b0 	ldr.w	r9, [pc, #176]	; 3a1c <sys_clock_announce+0xc8>
    396e:	2400      	movs	r4, #0
    3970:	f8c9 0000 	str.w	r0, [r9]
    3974:	f8da 0000 	ldr.w	r0, [sl]
    3978:	2500      	movs	r5, #0
    397a:	4550      	cmp	r0, sl
    397c:	bf08      	it	eq
    397e:	2000      	moveq	r0, #0
    3980:	4f27      	ldr	r7, [pc, #156]	; (3a20 <sys_clock_announce+0xcc>)
    3982:	46e0      	mov	r8, ip
    3984:	e9d7 2100 	ldrd	r2, r1, [r7]
    3988:	f8d9 3000 	ldr.w	r3, [r9]
    398c:	b378      	cbz	r0, 39ee <sys_clock_announce+0x9a>
    398e:	e9d0 6c04 	ldrd	r6, ip, [r0, #16]
    3992:	ea4f 7ee3 	mov.w	lr, r3, asr #31
    3996:	42b3      	cmp	r3, r6
    3998:	eb7e 0b0c 	sbcs.w	fp, lr, ip
    399c:	da05      	bge.n	39aa <sys_clock_announce+0x56>
    399e:	1af6      	subs	r6, r6, r3
    39a0:	eb6c 040e 	sbc.w	r4, ip, lr
    39a4:	e9c0 6404 	strd	r6, r4, [r0, #16]
    39a8:	e021      	b.n	39ee <sys_clock_announce+0x9a>
    39aa:	18b2      	adds	r2, r6, r2
    39ac:	eb41 71e6 	adc.w	r1, r1, r6, asr #31
    39b0:	e9c0 4504 	strd	r4, r5, [r0, #16]
    39b4:	e9c7 2100 	strd	r2, r1, [r7]
    39b8:	f7ff ff16 	bl	37e8 <remove_timeout>
    39bc:	f388 8811 	msr	BASEPRI, r8
    39c0:	f3bf 8f6f 	isb	sy
    39c4:	6883      	ldr	r3, [r0, #8]
    39c6:	4798      	blx	r3
    39c8:	f3ef 8811 	mrs	r8, BASEPRI
    39cc:	2320      	movs	r3, #32
    39ce:	f383 8812 	msr	BASEPRI_MAX, r3
    39d2:	f3bf 8f6f 	isb	sy
    39d6:	f8d9 3000 	ldr.w	r3, [r9]
    39da:	f8da 0000 	ldr.w	r0, [sl]
    39de:	1b9b      	subs	r3, r3, r6
    39e0:	4550      	cmp	r0, sl
    39e2:	46c4      	mov	ip, r8
    39e4:	f8c9 3000 	str.w	r3, [r9]
    39e8:	d1cb      	bne.n	3982 <sys_clock_announce+0x2e>
    39ea:	e9d7 2100 	ldrd	r2, r1, [r7]
    39ee:	2400      	movs	r4, #0
    39f0:	189a      	adds	r2, r3, r2
    39f2:	eb41 73e3 	adc.w	r3, r1, r3, asr #31
    39f6:	e9c7 2300 	strd	r2, r3, [r7]
    39fa:	f8c9 4000 	str.w	r4, [r9]
    39fe:	f7ff ff0f 	bl	3820 <next_timeout>
    3a02:	4621      	mov	r1, r4
    3a04:	f7fe fb74 	bl	20f0 <sys_clock_set_timeout>
    3a08:	f388 8811 	msr	BASEPRI, r8
    3a0c:	f3bf 8f6f 	isb	sy
    3a10:	e8bd 4ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
    3a14:	f7ff be94 	b.w	3740 <z_time_slice>
    3a18:	200000a0 	.word	0x200000a0
    3a1c:	200003ec 	.word	0x200003ec
    3a20:	20000270 	.word	0x20000270

00003a24 <sys_clock_tick_get>:
    3a24:	b510      	push	{r4, lr}
    3a26:	f3ef 8411 	mrs	r4, BASEPRI
    3a2a:	2320      	movs	r3, #32
    3a2c:	f383 8812 	msr	BASEPRI_MAX, r3
    3a30:	f3bf 8f6f 	isb	sy
    3a34:	f7ff fece 	bl	37d4 <elapsed>
    3a38:	4603      	mov	r3, r0
    3a3a:	4a05      	ldr	r2, [pc, #20]	; (3a50 <sys_clock_tick_get+0x2c>)
    3a3c:	e9d2 0100 	ldrd	r0, r1, [r2]
    3a40:	1818      	adds	r0, r3, r0
    3a42:	eb41 71e3 	adc.w	r1, r1, r3, asr #31
    3a46:	f384 8811 	msr	BASEPRI, r4
    3a4a:	f3bf 8f6f 	isb	sy
    3a4e:	bd10      	pop	{r4, pc}
    3a50:	20000270 	.word	0x20000270

00003a54 <boot_banner>:
    3a54:	4801      	ldr	r0, [pc, #4]	; (3a5c <boot_banner+0x8>)
    3a56:	f000 bb72 	b.w	413e <printk>
    3a5a:	bf00      	nop
    3a5c:	000053ec 	.word	0x000053ec

00003a60 <printf>:
    3a60:	b40f      	push	{r0, r1, r2, r3}
    3a62:	b507      	push	{r0, r1, r2, lr}
    3a64:	aa04      	add	r2, sp, #16
    3a66:	4b06      	ldr	r3, [pc, #24]	; (3a80 <printf+0x20>)
    3a68:	f852 1b04 	ldr.w	r1, [r2], #4
    3a6c:	6818      	ldr	r0, [r3, #0]
    3a6e:	9201      	str	r2, [sp, #4]
    3a70:	f000 f828 	bl	3ac4 <__l_vfprintf>
    3a74:	b003      	add	sp, #12
    3a76:	f85d eb04 	ldr.w	lr, [sp], #4
    3a7a:	b004      	add	sp, #16
    3a7c:	4770      	bx	lr
    3a7e:	bf00      	nop
    3a80:	00004f4c 	.word	0x00004f4c

00003a84 <puts>:
    3a84:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    3a86:	4b0e      	ldr	r3, [pc, #56]	; (3ac0 <puts+0x3c>)
    3a88:	4606      	mov	r6, r0
    3a8a:	681d      	ldr	r5, [r3, #0]
    3a8c:	78ab      	ldrb	r3, [r5, #2]
    3a8e:	079b      	lsls	r3, r3, #30
    3a90:	d512      	bpl.n	3ab8 <puts+0x34>
    3a92:	686f      	ldr	r7, [r5, #4]
    3a94:	f816 4b01 	ldrb.w	r4, [r6], #1
    3a98:	4629      	mov	r1, r5
    3a9a:	b92c      	cbnz	r4, 3aa8 <puts+0x24>
    3a9c:	200a      	movs	r0, #10
    3a9e:	47b8      	blx	r7
    3aa0:	2800      	cmp	r0, #0
    3aa2:	db05      	blt.n	3ab0 <puts+0x2c>
    3aa4:	4620      	mov	r0, r4
    3aa6:	e009      	b.n	3abc <puts+0x38>
    3aa8:	4620      	mov	r0, r4
    3aaa:	47b8      	blx	r7
    3aac:	2800      	cmp	r0, #0
    3aae:	daf1      	bge.n	3a94 <puts+0x10>
    3ab0:	78ab      	ldrb	r3, [r5, #2]
    3ab2:	f043 0304 	orr.w	r3, r3, #4
    3ab6:	70ab      	strb	r3, [r5, #2]
    3ab8:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    3abc:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    3abe:	bf00      	nop
    3ac0:	00004f4c 	.word	0x00004f4c

00003ac4 <__l_vfprintf>:
    3ac4:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    3ac8:	6843      	ldr	r3, [r0, #4]
    3aca:	b08d      	sub	sp, #52	; 0x34
    3acc:	4615      	mov	r5, r2
    3ace:	4680      	mov	r8, r0
    3ad0:	9302      	str	r3, [sp, #8]
    3ad2:	7883      	ldrb	r3, [r0, #2]
    3ad4:	079a      	lsls	r2, r3, #30
    3ad6:	f140 810d 	bpl.w	3cf4 <__l_vfprintf+0x230>
    3ada:	2400      	movs	r4, #0
    3adc:	780e      	ldrb	r6, [r1, #0]
    3ade:	2e00      	cmp	r6, #0
    3ae0:	f000 810a 	beq.w	3cf8 <__l_vfprintf+0x234>
    3ae4:	2e25      	cmp	r6, #37	; 0x25
    3ae6:	d00b      	beq.n	3b00 <__l_vfprintf+0x3c>
    3ae8:	1c4b      	adds	r3, r1, #1
    3aea:	9303      	str	r3, [sp, #12]
    3aec:	3401      	adds	r4, #1
    3aee:	4641      	mov	r1, r8
    3af0:	4630      	mov	r0, r6
    3af2:	9b02      	ldr	r3, [sp, #8]
    3af4:	4798      	blx	r3
    3af6:	2800      	cmp	r0, #0
    3af8:	f2c0 80f6 	blt.w	3ce8 <__l_vfprintf+0x224>
    3afc:	9903      	ldr	r1, [sp, #12]
    3afe:	e7ed      	b.n	3adc <__l_vfprintf+0x18>
    3b00:	784e      	ldrb	r6, [r1, #1]
    3b02:	1c8b      	adds	r3, r1, #2
    3b04:	2e25      	cmp	r6, #37	; 0x25
    3b06:	9303      	str	r3, [sp, #12]
    3b08:	d0f0      	beq.n	3aec <__l_vfprintf+0x28>
    3b0a:	2700      	movs	r7, #0
    3b0c:	46b9      	mov	r9, r7
    3b0e:	46bb      	mov	fp, r7
    3b10:	f1bb 0f1f 	cmp.w	fp, #31
    3b14:	d838      	bhi.n	3b88 <__l_vfprintf+0xc4>
    3b16:	f1a6 0320 	sub.w	r3, r6, #32
    3b1a:	2b10      	cmp	r3, #16
    3b1c:	d80a      	bhi.n	3b34 <__l_vfprintf+0x70>
    3b1e:	e8df f003 	tbb	[pc, r3]
    3b22:	092a      	.short	0x092a
    3b24:	09093009 	.word	0x09093009
    3b28:	09092109 	.word	0x09092109
    3b2c:	2d092809 	.word	0x2d092809
    3b30:	0909      	.short	0x0909
    3b32:	1f          	.byte	0x1f
    3b33:	00          	.byte	0x00
    3b34:	f1a6 0330 	sub.w	r3, r6, #48	; 0x30
    3b38:	2b09      	cmp	r3, #9
    3b3a:	d933      	bls.n	3ba4 <__l_vfprintf+0xe0>
    3b3c:	2e2a      	cmp	r6, #42	; 0x2a
    3b3e:	d137      	bne.n	3bb0 <__l_vfprintf+0xec>
    3b40:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3b44:	f855 3b04 	ldr.w	r3, [r5], #4
    3b48:	f040 8082 	bne.w	3c50 <__l_vfprintf+0x18c>
    3b4c:	2b00      	cmp	r3, #0
    3b4e:	bfa7      	ittee	ge
    3b50:	f04b 0b20 	orrge.w	fp, fp, #32
    3b54:	4699      	movge	r9, r3
    3b56:	f1c3 0900 	rsblt	r9, r3, #0
    3b5a:	f04b 0b28 	orrlt.w	fp, fp, #40	; 0x28
    3b5e:	e001      	b.n	3b64 <__l_vfprintf+0xa0>
    3b60:	f04b 0b01 	orr.w	fp, fp, #1
    3b64:	9b03      	ldr	r3, [sp, #12]
    3b66:	f813 6b01 	ldrb.w	r6, [r3], #1
    3b6a:	9303      	str	r3, [sp, #12]
    3b6c:	2e00      	cmp	r6, #0
    3b6e:	d1cf      	bne.n	3b10 <__l_vfprintf+0x4c>
    3b70:	e030      	b.n	3bd4 <__l_vfprintf+0x110>
    3b72:	f04b 0b02 	orr.w	fp, fp, #2
    3b76:	f04b 0b04 	orr.w	fp, fp, #4
    3b7a:	e7f3      	b.n	3b64 <__l_vfprintf+0xa0>
    3b7c:	f04b 0b08 	orr.w	fp, fp, #8
    3b80:	e7f0      	b.n	3b64 <__l_vfprintf+0xa0>
    3b82:	f04b 0b10 	orr.w	fp, fp, #16
    3b86:	e7ed      	b.n	3b64 <__l_vfprintf+0xa0>
    3b88:	f1bb 0f7f 	cmp.w	fp, #127	; 0x7f
    3b8c:	d819      	bhi.n	3bc2 <__l_vfprintf+0xfe>
    3b8e:	f1a6 0330 	sub.w	r3, r6, #48	; 0x30
    3b92:	2b09      	cmp	r3, #9
    3b94:	d8d2      	bhi.n	3b3c <__l_vfprintf+0x78>
    3b96:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3b9a:	d003      	beq.n	3ba4 <__l_vfprintf+0xe0>
    3b9c:	210a      	movs	r1, #10
    3b9e:	fb01 3707 	mla	r7, r1, r7, r3
    3ba2:	e7df      	b.n	3b64 <__l_vfprintf+0xa0>
    3ba4:	210a      	movs	r1, #10
    3ba6:	f04b 0b20 	orr.w	fp, fp, #32
    3baa:	fb01 3909 	mla	r9, r1, r9, r3
    3bae:	e7d9      	b.n	3b64 <__l_vfprintf+0xa0>
    3bb0:	2e2e      	cmp	r6, #46	; 0x2e
    3bb2:	d106      	bne.n	3bc2 <__l_vfprintf+0xfe>
    3bb4:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3bb8:	f040 809e 	bne.w	3cf8 <__l_vfprintf+0x234>
    3bbc:	f04b 0b40 	orr.w	fp, fp, #64	; 0x40
    3bc0:	e7d0      	b.n	3b64 <__l_vfprintf+0xa0>
    3bc2:	2e6c      	cmp	r6, #108	; 0x6c
    3bc4:	d031      	beq.n	3c2a <__l_vfprintf+0x166>
    3bc6:	d82b      	bhi.n	3c20 <__l_vfprintf+0x15c>
    3bc8:	2e68      	cmp	r6, #104	; 0x68
    3bca:	d036      	beq.n	3c3a <__l_vfprintf+0x176>
    3bcc:	2e6a      	cmp	r6, #106	; 0x6a
    3bce:	d03c      	beq.n	3c4a <__l_vfprintf+0x186>
    3bd0:	2e4c      	cmp	r6, #76	; 0x4c
    3bd2:	d03a      	beq.n	3c4a <__l_vfprintf+0x186>
    3bd4:	2f00      	cmp	r7, #0
    3bd6:	f046 0320 	orr.w	r3, r6, #32
    3bda:	bfb8      	it	lt
    3bdc:	f02b 0240 	biclt.w	r2, fp, #64	; 0x40
    3be0:	f1a3 0165 	sub.w	r1, r3, #101	; 0x65
    3be4:	bfbc      	itt	lt
    3be6:	2700      	movlt	r7, #0
    3be8:	fa1f fb82 	uxthlt.w	fp, r2
    3bec:	2902      	cmp	r1, #2
    3bee:	d901      	bls.n	3bf4 <__l_vfprintf+0x130>
    3bf0:	2b61      	cmp	r3, #97	; 0x61
    3bf2:	d12f      	bne.n	3c54 <__l_vfprintf+0x190>
    3bf4:	3507      	adds	r5, #7
    3bf6:	2707      	movs	r7, #7
    3bf8:	f8df a2ac 	ldr.w	sl, [pc, #684]	; 3ea8 <__l_vfprintf+0x3e4>
    3bfc:	f025 0507 	bic.w	r5, r5, #7
    3c00:	3508      	adds	r5, #8
    3c02:	f01b 0f08 	tst.w	fp, #8
    3c06:	d066      	beq.n	3cd6 <__l_vfprintf+0x212>
    3c08:	eb0a 0b07 	add.w	fp, sl, r7
    3c0c:	4656      	mov	r6, sl
    3c0e:	455e      	cmp	r6, fp
    3c10:	d163      	bne.n	3cda <__l_vfprintf+0x216>
    3c12:	eba4 0a0a 	sub.w	sl, r4, sl
    3c16:	eba9 0907 	sub.w	r9, r9, r7
    3c1a:	eb06 020a 	add.w	r2, r6, sl
    3c1e:	e16f      	b.n	3f00 <__l_vfprintf+0x43c>
    3c20:	2e74      	cmp	r6, #116	; 0x74
    3c22:	d09f      	beq.n	3b64 <__l_vfprintf+0xa0>
    3c24:	2e7a      	cmp	r6, #122	; 0x7a
    3c26:	d09d      	beq.n	3b64 <__l_vfprintf+0xa0>
    3c28:	e7d4      	b.n	3bd4 <__l_vfprintf+0x110>
    3c2a:	f01b 0f80 	tst.w	fp, #128	; 0x80
    3c2e:	bf18      	it	ne
    3c30:	f44b 7b00 	orrne.w	fp, fp, #512	; 0x200
    3c34:	f04b 0b80 	orr.w	fp, fp, #128	; 0x80
    3c38:	e794      	b.n	3b64 <__l_vfprintf+0xa0>
    3c3a:	f41b 7f80 	tst.w	fp, #256	; 0x100
    3c3e:	bf18      	it	ne
    3c40:	f44b 7b00 	orrne.w	fp, fp, #512	; 0x200
    3c44:	f44b 7b80 	orr.w	fp, fp, #256	; 0x100
    3c48:	e78c      	b.n	3b64 <__l_vfprintf+0xa0>
    3c4a:	f44b 7b20 	orr.w	fp, fp, #640	; 0x280
    3c4e:	e789      	b.n	3b64 <__l_vfprintf+0xa0>
    3c50:	461f      	mov	r7, r3
    3c52:	e787      	b.n	3b64 <__l_vfprintf+0xa0>
    3c54:	f1a6 0163 	sub.w	r1, r6, #99	; 0x63
    3c58:	2912      	cmp	r1, #18
    3c5a:	f200 80f0 	bhi.w	3e3e <__l_vfprintf+0x37a>
    3c5e:	e8df f011 	tbh	[pc, r1, lsl #1]
    3c62:	0013      	.short	0x0013
    3c64:	00ee004f 	.word	0x00ee004f
    3c68:	00ee00ee 	.word	0x00ee00ee
    3c6c:	004f00ee 	.word	0x004f00ee
    3c70:	00ee00ee 	.word	0x00ee00ee
    3c74:	00ee00ee 	.word	0x00ee00ee
    3c78:	00fe00ee 	.word	0x00fe00ee
    3c7c:	00ee00e9 	.word	0x00ee00e9
    3c80:	001b00ee 	.word	0x001b00ee
    3c84:	00af00ee 	.word	0x00af00ee
    3c88:	f855 3b04 	ldr.w	r3, [r5], #4
    3c8c:	2701      	movs	r7, #1
    3c8e:	f10d 0a18 	add.w	sl, sp, #24
    3c92:	f88d 3018 	strb.w	r3, [sp, #24]
    3c96:	e7b4      	b.n	3c02 <__l_vfprintf+0x13e>
    3c98:	f855 ab04 	ldr.w	sl, [r5], #4
    3c9c:	4b83      	ldr	r3, [pc, #524]	; (3eac <__l_vfprintf+0x3e8>)
    3c9e:	f1ba 0f00 	cmp.w	sl, #0
    3ca2:	bf08      	it	eq
    3ca4:	469a      	moveq	sl, r3
    3ca6:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3caa:	4650      	mov	r0, sl
    3cac:	bf14      	ite	ne
    3cae:	4639      	movne	r1, r7
    3cb0:	f04f 31ff 	moveq.w	r1, #4294967295	; 0xffffffff
    3cb4:	f000 ff5b 	bl	4b6e <strnlen>
    3cb8:	4607      	mov	r7, r0
    3cba:	e7a2      	b.n	3c02 <__l_vfprintf+0x13e>
    3cbc:	4641      	mov	r1, r8
    3cbe:	2020      	movs	r0, #32
    3cc0:	9b02      	ldr	r3, [sp, #8]
    3cc2:	4798      	blx	r3
    3cc4:	2800      	cmp	r0, #0
    3cc6:	db0f      	blt.n	3ce8 <__l_vfprintf+0x224>
    3cc8:	3e01      	subs	r6, #1
    3cca:	42b7      	cmp	r7, r6
    3ccc:	d3f6      	bcc.n	3cbc <__l_vfprintf+0x1f8>
    3cce:	444c      	add	r4, r9
    3cd0:	46b1      	mov	r9, r6
    3cd2:	1ba4      	subs	r4, r4, r6
    3cd4:	e798      	b.n	3c08 <__l_vfprintf+0x144>
    3cd6:	464e      	mov	r6, r9
    3cd8:	e7f7      	b.n	3cca <__l_vfprintf+0x206>
    3cda:	4641      	mov	r1, r8
    3cdc:	f816 0b01 	ldrb.w	r0, [r6], #1
    3ce0:	9b02      	ldr	r3, [sp, #8]
    3ce2:	4798      	blx	r3
    3ce4:	2800      	cmp	r0, #0
    3ce6:	da92      	bge.n	3c0e <__l_vfprintf+0x14a>
    3ce8:	f898 3002 	ldrb.w	r3, [r8, #2]
    3cec:	f043 0304 	orr.w	r3, r3, #4
    3cf0:	f888 3002 	strb.w	r3, [r8, #2]
    3cf4:	f04f 34ff 	mov.w	r4, #4294967295	; 0xffffffff
    3cf8:	4620      	mov	r0, r4
    3cfa:	b00d      	add	sp, #52	; 0x34
    3cfc:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    3d00:	f01b 0f80 	tst.w	fp, #128	; 0x80
    3d04:	d034      	beq.n	3d70 <__l_vfprintf+0x2ac>
    3d06:	f41b 7f00 	tst.w	fp, #512	; 0x200
    3d0a:	d02c      	beq.n	3d66 <__l_vfprintf+0x2a2>
    3d0c:	3507      	adds	r5, #7
    3d0e:	f025 0507 	bic.w	r5, r5, #7
    3d12:	46aa      	mov	sl, r5
    3d14:	6869      	ldr	r1, [r5, #4]
    3d16:	f85a 0b08 	ldr.w	r0, [sl], #8
    3d1a:	f02b 0510 	bic.w	r5, fp, #16
    3d1e:	2900      	cmp	r1, #0
    3d20:	b2ad      	uxth	r5, r5
    3d22:	da37      	bge.n	3d94 <__l_vfprintf+0x2d0>
    3d24:	4240      	negs	r0, r0
    3d26:	f445 6580 	orr.w	r5, r5, #1024	; 0x400
    3d2a:	eb61 0141 	sbc.w	r1, r1, r1, lsl #1
    3d2e:	f10d 0b18 	add.w	fp, sp, #24
    3d32:	230a      	movs	r3, #10
    3d34:	465a      	mov	r2, fp
    3d36:	f000 ff26 	bl	4b86 <__ultoa_invert>
    3d3a:	eba0 030b 	sub.w	r3, r0, fp
    3d3e:	9301      	str	r3, [sp, #4]
    3d40:	066b      	lsls	r3, r5, #25
    3d42:	d562      	bpl.n	3e0a <__l_vfprintf+0x346>
    3d44:	9b01      	ldr	r3, [sp, #4]
    3d46:	f025 0101 	bic.w	r1, r5, #1
    3d4a:	429f      	cmp	r7, r3
    3d4c:	b289      	uxth	r1, r1
    3d4e:	f340 80a1 	ble.w	3e94 <__l_vfprintf+0x3d0>
    3d52:	2e00      	cmp	r6, #0
    3d54:	f000 8099 	beq.w	3e8a <__l_vfprintf+0x3c6>
    3d58:	f015 0210 	ands.w	r2, r5, #16
    3d5c:	f040 809c 	bne.w	3e98 <__l_vfprintf+0x3d4>
    3d60:	46bb      	mov	fp, r7
    3d62:	460d      	mov	r5, r1
    3d64:	e023      	b.n	3dae <__l_vfprintf+0x2ea>
    3d66:	46aa      	mov	sl, r5
    3d68:	f85a 0b04 	ldr.w	r0, [sl], #4
    3d6c:	17c1      	asrs	r1, r0, #31
    3d6e:	e7d4      	b.n	3d1a <__l_vfprintf+0x256>
    3d70:	46aa      	mov	sl, r5
    3d72:	f41b 7f80 	tst.w	fp, #256	; 0x100
    3d76:	f85a 1b04 	ldr.w	r1, [sl], #4
    3d7a:	d101      	bne.n	3d80 <__l_vfprintf+0x2bc>
    3d7c:	4608      	mov	r0, r1
    3d7e:	e7f5      	b.n	3d6c <__l_vfprintf+0x2a8>
    3d80:	f41b 7f00 	tst.w	fp, #512	; 0x200
    3d84:	bf19      	ittee	ne
    3d86:	b248      	sxtbne	r0, r1
    3d88:	f341 11c0 	sbfxne	r1, r1, #7, #1
    3d8c:	b208      	sxtheq	r0, r1
    3d8e:	f341 31c0 	sbfxeq	r1, r1, #15, #1
    3d92:	e7c2      	b.n	3d1a <__l_vfprintf+0x256>
    3d94:	ea50 0301 	orrs.w	r3, r0, r1
    3d98:	d1c9      	bne.n	3d2e <__l_vfprintf+0x26a>
    3d9a:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3d9e:	d0c6      	beq.n	3d2e <__l_vfprintf+0x26a>
    3da0:	2f00      	cmp	r7, #0
    3da2:	d1c4      	bne.n	3d2e <__l_vfprintf+0x26a>
    3da4:	f02b 0211 	bic.w	r2, fp, #17
    3da8:	46bb      	mov	fp, r7
    3daa:	9701      	str	r7, [sp, #4]
    3dac:	b295      	uxth	r5, r2
    3dae:	f240 4106 	movw	r1, #1030	; 0x406
    3db2:	ea15 0201 	ands.w	r2, r5, r1
    3db6:	bf1c      	itt	ne
    3db8:	f10b 0b01 	addne.w	fp, fp, #1
    3dbc:	2200      	movne	r2, #0
    3dbe:	e02c      	b.n	3e1a <__l_vfprintf+0x356>
    3dc0:	f02b 0210 	bic.w	r2, fp, #16
    3dc4:	230a      	movs	r3, #10
    3dc6:	fa1f fb82 	uxth.w	fp, r2
    3dca:	f01b 0c80 	ands.w	ip, fp, #128	; 0x80
    3dce:	d049      	beq.n	3e64 <__l_vfprintf+0x3a0>
    3dd0:	f41b 7100 	ands.w	r1, fp, #512	; 0x200
    3dd4:	bf15      	itete	ne
    3dd6:	3507      	addne	r5, #7
    3dd8:	46aa      	moveq	sl, r5
    3dda:	f025 0507 	bicne.w	r5, r5, #7
    3dde:	f85a 0b04 	ldreq.w	r0, [sl], #4
    3de2:	bf1e      	ittt	ne
    3de4:	46aa      	movne	sl, r5
    3de6:	6869      	ldrne	r1, [r5, #4]
    3de8:	f85a 0b08 	ldrne.w	r0, [sl], #8
    3dec:	ea50 0501 	orrs.w	r5, r0, r1
    3df0:	d145      	bne.n	3e7e <__l_vfprintf+0x3ba>
    3df2:	f02b 0516 	bic.w	r5, fp, #22
    3df6:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3dfa:	b2ad      	uxth	r5, r5
    3dfc:	d042      	beq.n	3e84 <__l_vfprintf+0x3c0>
    3dfe:	2f00      	cmp	r7, #0
    3e00:	d140      	bne.n	3e84 <__l_vfprintf+0x3c0>
    3e02:	f02b 0217 	bic.w	r2, fp, #23
    3e06:	9701      	str	r7, [sp, #4]
    3e08:	b295      	uxth	r5, r2
    3e0a:	f015 0210 	ands.w	r2, r5, #16
    3e0e:	d048      	beq.n	3ea2 <__l_vfprintf+0x3de>
    3e10:	9b01      	ldr	r3, [sp, #4]
    3e12:	2e00      	cmp	r6, #0
    3e14:	d142      	bne.n	3e9c <__l_vfprintf+0x3d8>
    3e16:	f103 0b01 	add.w	fp, r3, #1
    3e1a:	0729      	lsls	r1, r5, #28
    3e1c:	d45a      	bmi.n	3ed4 <__l_vfprintf+0x410>
    3e1e:	07eb      	lsls	r3, r5, #31
    3e20:	d506      	bpl.n	3e30 <__l_vfprintf+0x36c>
    3e22:	45d9      	cmp	r9, fp
    3e24:	dd6f      	ble.n	3f06 <__l_vfprintf+0x442>
    3e26:	eba9 030b 	sub.w	r3, r9, fp
    3e2a:	9901      	ldr	r1, [sp, #4]
    3e2c:	46cb      	mov	fp, r9
    3e2e:	185f      	adds	r7, r3, r1
    3e30:	465b      	mov	r3, fp
    3e32:	e049      	b.n	3ec8 <__l_vfprintf+0x404>
    3e34:	f04b 0b10 	orr.w	fp, fp, #16
    3e38:	2310      	movs	r3, #16
    3e3a:	2678      	movs	r6, #120	; 0x78
    3e3c:	e7c5      	b.n	3dca <__l_vfprintf+0x306>
    3e3e:	2b78      	cmp	r3, #120	; 0x78
    3e40:	d104      	bne.n	3e4c <__l_vfprintf+0x388>
    3e42:	f1c6 0378 	rsb	r3, r6, #120	; 0x78
    3e46:	f043 0310 	orr.w	r3, r3, #16
    3e4a:	e7be      	b.n	3dca <__l_vfprintf+0x306>
    3e4c:	4641      	mov	r1, r8
    3e4e:	2025      	movs	r0, #37	; 0x25
    3e50:	9b02      	ldr	r3, [sp, #8]
    3e52:	4798      	blx	r3
    3e54:	2800      	cmp	r0, #0
    3e56:	f6ff af47 	blt.w	3ce8 <__l_vfprintf+0x224>
    3e5a:	3402      	adds	r4, #2
    3e5c:	e647      	b.n	3aee <__l_vfprintf+0x2a>
    3e5e:	2308      	movs	r3, #8
    3e60:	2600      	movs	r6, #0
    3e62:	e7b2      	b.n	3dca <__l_vfprintf+0x306>
    3e64:	46aa      	mov	sl, r5
    3e66:	f41b 7180 	ands.w	r1, fp, #256	; 0x100
    3e6a:	f85a 0b04 	ldr.w	r0, [sl], #4
    3e6e:	d0bd      	beq.n	3dec <__l_vfprintf+0x328>
    3e70:	f41b 7100 	ands.w	r1, fp, #512	; 0x200
    3e74:	bf1a      	itte	ne
    3e76:	b2c0      	uxtbne	r0, r0
    3e78:	4661      	movne	r1, ip
    3e7a:	b280      	uxtheq	r0, r0
    3e7c:	e7b6      	b.n	3dec <__l_vfprintf+0x328>
    3e7e:	f02b 0206 	bic.w	r2, fp, #6
    3e82:	b295      	uxth	r5, r2
    3e84:	f10d 0b18 	add.w	fp, sp, #24
    3e88:	e754      	b.n	3d34 <__l_vfprintf+0x270>
    3e8a:	f025 0511 	bic.w	r5, r5, #17
    3e8e:	46bb      	mov	fp, r7
    3e90:	b2ad      	uxth	r5, r5
    3e92:	e78c      	b.n	3dae <__l_vfprintf+0x2ea>
    3e94:	460d      	mov	r5, r1
    3e96:	e7b8      	b.n	3e0a <__l_vfprintf+0x346>
    3e98:	463b      	mov	r3, r7
    3e9a:	460d      	mov	r5, r1
    3e9c:	f103 0b02 	add.w	fp, r3, #2
    3ea0:	e7bb      	b.n	3e1a <__l_vfprintf+0x356>
    3ea2:	f8dd b004 	ldr.w	fp, [sp, #4]
    3ea6:	e782      	b.n	3dae <__l_vfprintf+0x2ea>
    3ea8:	0000541f 	.word	0x0000541f
    3eac:	00005418 	.word	0x00005418
    3eb0:	e9cd 3204 	strd	r3, r2, [sp, #16]
    3eb4:	4641      	mov	r1, r8
    3eb6:	2020      	movs	r0, #32
    3eb8:	9b02      	ldr	r3, [sp, #8]
    3eba:	4798      	blx	r3
    3ebc:	2800      	cmp	r0, #0
    3ebe:	f6ff af13 	blt.w	3ce8 <__l_vfprintf+0x224>
    3ec2:	9b04      	ldr	r3, [sp, #16]
    3ec4:	9a05      	ldr	r2, [sp, #20]
    3ec6:	3301      	adds	r3, #1
    3ec8:	4599      	cmp	r9, r3
    3eca:	dcf1      	bgt.n	3eb0 <__l_vfprintf+0x3ec>
    3ecc:	eba4 010b 	sub.w	r1, r4, fp
    3ed0:	469b      	mov	fp, r3
    3ed2:	18cc      	adds	r4, r1, r3
    3ed4:	b30a      	cbz	r2, 3f1a <__l_vfprintf+0x456>
    3ed6:	4641      	mov	r1, r8
    3ed8:	2030      	movs	r0, #48	; 0x30
    3eda:	9b02      	ldr	r3, [sp, #8]
    3edc:	4798      	blx	r3
    3ede:	2800      	cmp	r0, #0
    3ee0:	f6ff af02 	blt.w	3ce8 <__l_vfprintf+0x224>
    3ee4:	b98e      	cbnz	r6, 3f0a <__l_vfprintf+0x446>
    3ee6:	3401      	adds	r4, #1
    3ee8:	4427      	add	r7, r4
    3eea:	1b39      	subs	r1, r7, r4
    3eec:	9b01      	ldr	r3, [sp, #4]
    3eee:	4299      	cmp	r1, r3
    3ef0:	dc24      	bgt.n	3f3c <__l_vfprintf+0x478>
    3ef2:	461d      	mov	r5, r3
    3ef4:	bb55      	cbnz	r5, 3f4c <__l_vfprintf+0x488>
    3ef6:	9a01      	ldr	r2, [sp, #4]
    3ef8:	eba9 090b 	sub.w	r9, r9, fp
    3efc:	4655      	mov	r5, sl
    3efe:	4422      	add	r2, r4
    3f00:	4614      	mov	r4, r2
    3f02:	4491      	add	r9, r2
    3f04:	e033      	b.n	3f6e <__l_vfprintf+0x4aa>
    3f06:	9f01      	ldr	r7, [sp, #4]
    3f08:	e792      	b.n	3e30 <__l_vfprintf+0x36c>
    3f0a:	3402      	adds	r4, #2
    3f0c:	4641      	mov	r1, r8
    3f0e:	4630      	mov	r0, r6
    3f10:	9b02      	ldr	r3, [sp, #8]
    3f12:	4798      	blx	r3
    3f14:	2800      	cmp	r0, #0
    3f16:	dae7      	bge.n	3ee8 <__l_vfprintf+0x424>
    3f18:	e6e6      	b.n	3ce8 <__l_vfprintf+0x224>
    3f1a:	f240 4106 	movw	r1, #1030	; 0x406
    3f1e:	420d      	tst	r5, r1
    3f20:	d0e2      	beq.n	3ee8 <__l_vfprintf+0x424>
    3f22:	f015 0f02 	tst.w	r5, #2
    3f26:	f104 0401 	add.w	r4, r4, #1
    3f2a:	4641      	mov	r1, r8
    3f2c:	bf14      	ite	ne
    3f2e:	202b      	movne	r0, #43	; 0x2b
    3f30:	2020      	moveq	r0, #32
    3f32:	f415 6f80 	tst.w	r5, #1024	; 0x400
    3f36:	bf18      	it	ne
    3f38:	202d      	movne	r0, #45	; 0x2d
    3f3a:	e7e9      	b.n	3f10 <__l_vfprintf+0x44c>
    3f3c:	4641      	mov	r1, r8
    3f3e:	2030      	movs	r0, #48	; 0x30
    3f40:	9b02      	ldr	r3, [sp, #8]
    3f42:	3401      	adds	r4, #1
    3f44:	4798      	blx	r3
    3f46:	2800      	cmp	r0, #0
    3f48:	dacf      	bge.n	3eea <__l_vfprintf+0x426>
    3f4a:	e6cd      	b.n	3ce8 <__l_vfprintf+0x224>
    3f4c:	ab06      	add	r3, sp, #24
    3f4e:	3d01      	subs	r5, #1
    3f50:	4641      	mov	r1, r8
    3f52:	5d58      	ldrb	r0, [r3, r5]
    3f54:	9b02      	ldr	r3, [sp, #8]
    3f56:	4798      	blx	r3
    3f58:	2800      	cmp	r0, #0
    3f5a:	dacb      	bge.n	3ef4 <__l_vfprintf+0x430>
    3f5c:	e6c4      	b.n	3ce8 <__l_vfprintf+0x224>
    3f5e:	4641      	mov	r1, r8
    3f60:	2020      	movs	r0, #32
    3f62:	9b02      	ldr	r3, [sp, #8]
    3f64:	3401      	adds	r4, #1
    3f66:	4798      	blx	r3
    3f68:	2800      	cmp	r0, #0
    3f6a:	f6ff aebd 	blt.w	3ce8 <__l_vfprintf+0x224>
    3f6e:	eba9 0304 	sub.w	r3, r9, r4
    3f72:	2b00      	cmp	r3, #0
    3f74:	dcf3      	bgt.n	3f5e <__l_vfprintf+0x49a>
    3f76:	e5c1      	b.n	3afc <__l_vfprintf+0x38>

00003f78 <_OffsetAbsSyms>:
    3f78:	4770      	bx	lr

00003f7a <chunk_field>:
    3f7a:	6883      	ldr	r3, [r0, #8]
    3f7c:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    3f80:	f5b3 4f00 	cmp.w	r3, #32768	; 0x8000
    3f84:	bf2c      	ite	cs
    3f86:	f851 0022 	ldrcs.w	r0, [r1, r2, lsl #2]
    3f8a:	f831 0012 	ldrhcc.w	r0, [r1, r2, lsl #1]
    3f8e:	4770      	bx	lr

00003f90 <chunk_set>:
    3f90:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    3f94:	6880      	ldr	r0, [r0, #8]
    3f96:	f5b0 4f00 	cmp.w	r0, #32768	; 0x8000
    3f9a:	bf2c      	ite	cs
    3f9c:	f841 3022 	strcs.w	r3, [r1, r2, lsl #2]
    3fa0:	f821 3012 	strhcc.w	r3, [r1, r2, lsl #1]
    3fa4:	4770      	bx	lr

00003fa6 <chunk_size>:
    3fa6:	2201      	movs	r2, #1
    3fa8:	b508      	push	{r3, lr}
    3faa:	f7ff ffe6 	bl	3f7a <chunk_field>
    3fae:	40d0      	lsrs	r0, r2
    3fb0:	bd08      	pop	{r3, pc}

00003fb2 <set_chunk_used>:
    3fb2:	6883      	ldr	r3, [r0, #8]
    3fb4:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    3fb8:	f5b3 4f00 	cmp.w	r3, #32768	; 0x8000
    3fbc:	d308      	bcc.n	3fd0 <set_chunk_used+0x1e>
    3fbe:	684b      	ldr	r3, [r1, #4]
    3fc0:	b11a      	cbz	r2, 3fca <set_chunk_used+0x18>
    3fc2:	f043 0301 	orr.w	r3, r3, #1
    3fc6:	604b      	str	r3, [r1, #4]
    3fc8:	4770      	bx	lr
    3fca:	f023 0301 	bic.w	r3, r3, #1
    3fce:	e7fa      	b.n	3fc6 <set_chunk_used+0x14>
    3fd0:	884b      	ldrh	r3, [r1, #2]
    3fd2:	b11a      	cbz	r2, 3fdc <set_chunk_used+0x2a>
    3fd4:	f043 0301 	orr.w	r3, r3, #1
    3fd8:	804b      	strh	r3, [r1, #2]
    3fda:	4770      	bx	lr
    3fdc:	f023 0301 	bic.w	r3, r3, #1
    3fe0:	e7fa      	b.n	3fd8 <set_chunk_used+0x26>

00003fe2 <set_chunk_size>:
    3fe2:	0053      	lsls	r3, r2, #1
    3fe4:	2201      	movs	r2, #1
    3fe6:	f7ff bfd3 	b.w	3f90 <chunk_set>

00003fea <bucket_idx.isra.0>:
    3fea:	f5b0 4f00 	cmp.w	r0, #32768	; 0x8000
    3fee:	bf34      	ite	cc
    3ff0:	2304      	movcc	r3, #4
    3ff2:	2308      	movcs	r3, #8
    3ff4:	1c48      	adds	r0, r1, #1
    3ff6:	3308      	adds	r3, #8
    3ff8:	eba0 00d3 	sub.w	r0, r0, r3, lsr #3
    3ffc:	fab0 f080 	clz	r0, r0
    4000:	f1c0 001f 	rsb	r0, r0, #31
    4004:	4770      	bx	lr

00004006 <free_list_add>:
    4006:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    400a:	460d      	mov	r5, r1
    400c:	6886      	ldr	r6, [r0, #8]
    400e:	4604      	mov	r4, r0
    4010:	f7ff ffc9 	bl	3fa6 <chunk_size>
    4014:	f5b6 4f00 	cmp.w	r6, #32768	; 0x8000
    4018:	4601      	mov	r1, r0
    401a:	d301      	bcc.n	4020 <free_list_add+0x1a>
    401c:	2801      	cmp	r0, #1
    401e:	d032      	beq.n	4086 <free_list_add+0x80>
    4020:	4630      	mov	r0, r6
    4022:	f7ff ffe2 	bl	3fea <bucket_idx.isra.0>
    4026:	eb04 0180 	add.w	r1, r4, r0, lsl #2
    402a:	690e      	ldr	r6, [r1, #16]
    402c:	b996      	cbnz	r6, 4054 <free_list_add+0x4e>
    402e:	2201      	movs	r2, #1
    4030:	68e3      	ldr	r3, [r4, #12]
    4032:	4082      	lsls	r2, r0
    4034:	4313      	orrs	r3, r2
    4036:	60e3      	str	r3, [r4, #12]
    4038:	2202      	movs	r2, #2
    403a:	610d      	str	r5, [r1, #16]
    403c:	462b      	mov	r3, r5
    403e:	4629      	mov	r1, r5
    4040:	4620      	mov	r0, r4
    4042:	f7ff ffa5 	bl	3f90 <chunk_set>
    4046:	2203      	movs	r2, #3
    4048:	4629      	mov	r1, r5
    404a:	4620      	mov	r0, r4
    404c:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    4050:	f7ff bf9e 	b.w	3f90 <chunk_set>
    4054:	2202      	movs	r2, #2
    4056:	4631      	mov	r1, r6
    4058:	4620      	mov	r0, r4
    405a:	f7ff ff8e 	bl	3f7a <chunk_field>
    405e:	4607      	mov	r7, r0
    4060:	4603      	mov	r3, r0
    4062:	4629      	mov	r1, r5
    4064:	4620      	mov	r0, r4
    4066:	f7ff ff93 	bl	3f90 <chunk_set>
    406a:	2203      	movs	r2, #3
    406c:	4633      	mov	r3, r6
    406e:	4629      	mov	r1, r5
    4070:	4620      	mov	r0, r4
    4072:	f7ff ff8d 	bl	3f90 <chunk_set>
    4076:	4639      	mov	r1, r7
    4078:	462b      	mov	r3, r5
    407a:	4620      	mov	r0, r4
    407c:	f7ff ff88 	bl	3f90 <chunk_set>
    4080:	2202      	movs	r2, #2
    4082:	4631      	mov	r1, r6
    4084:	e7e1      	b.n	404a <free_list_add+0x44>
    4086:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

0000408a <sys_heap_init>:
    408a:	f5b2 2f80 	cmp.w	r2, #262144	; 0x40000
    408e:	bf2c      	ite	cs
    4090:	2308      	movcs	r3, #8
    4092:	2304      	movcc	r3, #4
    4094:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    4098:	2600      	movs	r6, #0
    409a:	1ad2      	subs	r2, r2, r3
    409c:	188c      	adds	r4, r1, r2
    409e:	1dcd      	adds	r5, r1, #7
    40a0:	f025 0507 	bic.w	r5, r5, #7
    40a4:	f024 0407 	bic.w	r4, r4, #7
    40a8:	1b64      	subs	r4, r4, r5
    40aa:	08e4      	lsrs	r4, r4, #3
    40ac:	6005      	str	r5, [r0, #0]
    40ae:	4621      	mov	r1, r4
    40b0:	4620      	mov	r0, r4
    40b2:	60ac      	str	r4, [r5, #8]
    40b4:	60ee      	str	r6, [r5, #12]
    40b6:	f7ff ff98 	bl	3fea <bucket_idx.isra.0>
    40ba:	1d42      	adds	r2, r0, #5
    40bc:	0092      	lsls	r2, r2, #2
    40be:	3001      	adds	r0, #1
    40c0:	f102 0707 	add.w	r7, r2, #7
    40c4:	ea4f 07d7 	mov.w	r7, r7, lsr #3
    40c8:	4631      	mov	r1, r6
    40ca:	f1a2 0210 	sub.w	r2, r2, #16
    40ce:	f105 0010 	add.w	r0, r5, #16
    40d2:	bfb8      	it	lt
    40d4:	4632      	movlt	r2, r6
    40d6:	f000 fd42 	bl	4b5e <memset>
    40da:	463a      	mov	r2, r7
    40dc:	4631      	mov	r1, r6
    40de:	4628      	mov	r0, r5
    40e0:	f7ff ff7f 	bl	3fe2 <set_chunk_size>
    40e4:	4633      	mov	r3, r6
    40e6:	4632      	mov	r2, r6
    40e8:	4631      	mov	r1, r6
    40ea:	4628      	mov	r0, r5
    40ec:	f7ff ff50 	bl	3f90 <chunk_set>
    40f0:	eba4 0807 	sub.w	r8, r4, r7
    40f4:	4628      	mov	r0, r5
    40f6:	4631      	mov	r1, r6
    40f8:	2201      	movs	r2, #1
    40fa:	f7ff ff5a 	bl	3fb2 <set_chunk_used>
    40fe:	4642      	mov	r2, r8
    4100:	4639      	mov	r1, r7
    4102:	f7ff ff6e 	bl	3fe2 <set_chunk_size>
    4106:	463b      	mov	r3, r7
    4108:	4632      	mov	r2, r6
    410a:	4639      	mov	r1, r7
    410c:	4628      	mov	r0, r5
    410e:	f7ff ff3f 	bl	3f90 <chunk_set>
    4112:	4621      	mov	r1, r4
    4114:	4628      	mov	r0, r5
    4116:	f7ff ff64 	bl	3fe2 <set_chunk_size>
    411a:	4643      	mov	r3, r8
    411c:	4632      	mov	r2, r6
    411e:	4621      	mov	r1, r4
    4120:	4628      	mov	r0, r5
    4122:	f7ff ff35 	bl	3f90 <chunk_set>
    4126:	4621      	mov	r1, r4
    4128:	4628      	mov	r0, r5
    412a:	2201      	movs	r2, #1
    412c:	f7ff ff41 	bl	3fb2 <set_chunk_used>
    4130:	4639      	mov	r1, r7
    4132:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    4136:	f7ff bf66 	b.w	4006 <free_list_add>

0000413a <arch_printk_char_out>:
    413a:	2000      	movs	r0, #0
    413c:	4770      	bx	lr

0000413e <printk>:
    413e:	b40f      	push	{r0, r1, r2, r3}
    4140:	b507      	push	{r0, r1, r2, lr}
    4142:	a904      	add	r1, sp, #16
    4144:	f851 0b04 	ldr.w	r0, [r1], #4
    4148:	9101      	str	r1, [sp, #4]
    414a:	f7fc f9bf 	bl	4cc <vprintk>
    414e:	b003      	add	sp, #12
    4150:	f85d eb04 	ldr.w	lr, [sp], #4
    4154:	b004      	add	sp, #16
    4156:	4770      	bx	lr

00004158 <process_recheck>:
    4158:	8b03      	ldrh	r3, [r0, #24]
    415a:	f013 0307 	ands.w	r3, r3, #7
    415e:	d105      	bne.n	416c <process_recheck+0x14>
    4160:	6803      	ldr	r3, [r0, #0]
    4162:	2b00      	cmp	r3, #0
    4164:	bf0c      	ite	eq
    4166:	2000      	moveq	r0, #0
    4168:	2003      	movne	r0, #3
    416a:	4770      	bx	lr
    416c:	2b02      	cmp	r3, #2
    416e:	d105      	bne.n	417c <process_recheck+0x24>
    4170:	8b40      	ldrh	r0, [r0, #26]
    4172:	fab0 f080 	clz	r0, r0
    4176:	0940      	lsrs	r0, r0, #5
    4178:	0080      	lsls	r0, r0, #2
    417a:	4770      	bx	lr
    417c:	2b01      	cmp	r3, #1
    417e:	d105      	bne.n	418c <process_recheck+0x34>
    4180:	6803      	ldr	r3, [r0, #0]
    4182:	2b00      	cmp	r3, #0
    4184:	bf0c      	ite	eq
    4186:	2000      	moveq	r0, #0
    4188:	2005      	movne	r0, #5
    418a:	4770      	bx	lr
    418c:	2000      	movs	r0, #0
    418e:	4770      	bx	lr

00004190 <validate_args>:
    4190:	b510      	push	{r4, lr}
    4192:	460c      	mov	r4, r1
    4194:	b100      	cbz	r0, 4198 <validate_args+0x8>
    4196:	b911      	cbnz	r1, 419e <validate_args+0xe>
    4198:	f06f 0015 	mvn.w	r0, #21
    419c:	bd10      	pop	{r4, pc}
    419e:	1d08      	adds	r0, r1, #4
    41a0:	f000 f893 	bl	42ca <sys_notify_validate>
    41a4:	2800      	cmp	r0, #0
    41a6:	d1f9      	bne.n	419c <validate_args+0xc>
    41a8:	68a3      	ldr	r3, [r4, #8]
    41aa:	2b03      	cmp	r3, #3
    41ac:	d9f6      	bls.n	419c <validate_args+0xc>
    41ae:	e7f3      	b.n	4198 <validate_args+0x8>

000041b0 <notify_one>:
    41b0:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    41b4:	460d      	mov	r5, r1
    41b6:	4607      	mov	r7, r0
    41b8:	4619      	mov	r1, r3
    41ba:	1d28      	adds	r0, r5, #4
    41bc:	4690      	mov	r8, r2
    41be:	461e      	mov	r6, r3
    41c0:	f000 f894 	bl	42ec <sys_notify_finalize>
    41c4:	4604      	mov	r4, r0
    41c6:	b138      	cbz	r0, 41d8 <notify_one+0x28>
    41c8:	4633      	mov	r3, r6
    41ca:	4642      	mov	r2, r8
    41cc:	4629      	mov	r1, r5
    41ce:	4638      	mov	r0, r7
    41d0:	46a4      	mov	ip, r4
    41d2:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    41d6:	4760      	bx	ip
    41d8:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

000041dc <transition_complete>:
    41dc:	b410      	push	{r4}
    41de:	f3ef 8211 	mrs	r2, BASEPRI
    41e2:	2420      	movs	r4, #32
    41e4:	f384 8812 	msr	BASEPRI_MAX, r4
    41e8:	f3bf 8f6f 	isb	sy
    41ec:	6141      	str	r1, [r0, #20]
    41ee:	bc10      	pop	{r4}
    41f0:	2101      	movs	r1, #1
    41f2:	f7fc b99d 	b.w	530 <process_event>

000041f6 <onoff_manager_init>:
    41f6:	b538      	push	{r3, r4, r5, lr}
    41f8:	460c      	mov	r4, r1
    41fa:	4605      	mov	r5, r0
    41fc:	b158      	cbz	r0, 4216 <onoff_manager_init+0x20>
    41fe:	b151      	cbz	r1, 4216 <onoff_manager_init+0x20>
    4200:	680b      	ldr	r3, [r1, #0]
    4202:	b143      	cbz	r3, 4216 <onoff_manager_init+0x20>
    4204:	684b      	ldr	r3, [r1, #4]
    4206:	b133      	cbz	r3, 4216 <onoff_manager_init+0x20>
    4208:	221c      	movs	r2, #28
    420a:	2100      	movs	r1, #0
    420c:	f000 fca7 	bl	4b5e <memset>
    4210:	2000      	movs	r0, #0
    4212:	612c      	str	r4, [r5, #16]
    4214:	bd38      	pop	{r3, r4, r5, pc}
    4216:	f06f 0015 	mvn.w	r0, #21
    421a:	e7fb      	b.n	4214 <onoff_manager_init+0x1e>

0000421c <onoff_request>:
    421c:	b570      	push	{r4, r5, r6, lr}
    421e:	4605      	mov	r5, r0
    4220:	460e      	mov	r6, r1
    4222:	f7ff ffb5 	bl	4190 <validate_args>
    4226:	1e04      	subs	r4, r0, #0
    4228:	db14      	blt.n	4254 <onoff_request+0x38>
    422a:	f3ef 8211 	mrs	r2, BASEPRI
    422e:	2320      	movs	r3, #32
    4230:	f383 8812 	msr	BASEPRI_MAX, r3
    4234:	f3bf 8f6f 	isb	sy
    4238:	f64f 71ff 	movw	r1, #65535	; 0xffff
    423c:	8b6b      	ldrh	r3, [r5, #26]
    423e:	8b2c      	ldrh	r4, [r5, #24]
    4240:	428b      	cmp	r3, r1
    4242:	f004 0407 	and.w	r4, r4, #7
    4246:	d107      	bne.n	4258 <onoff_request+0x3c>
    4248:	f382 8811 	msr	BASEPRI, r2
    424c:	f3bf 8f6f 	isb	sy
    4250:	f06f 040a 	mvn.w	r4, #10
    4254:	4620      	mov	r0, r4
    4256:	bd70      	pop	{r4, r5, r6, pc}
    4258:	2c02      	cmp	r4, #2
    425a:	d10c      	bne.n	4276 <onoff_request+0x5a>
    425c:	3301      	adds	r3, #1
    425e:	836b      	strh	r3, [r5, #26]
    4260:	f382 8811 	msr	BASEPRI, r2
    4264:	f3bf 8f6f 	isb	sy
    4268:	2300      	movs	r3, #0
    426a:	4622      	mov	r2, r4
    426c:	4631      	mov	r1, r6
    426e:	4628      	mov	r0, r5
    4270:	f7ff ff9e 	bl	41b0 <notify_one>
    4274:	e7ee      	b.n	4254 <onoff_request+0x38>
    4276:	2c06      	cmp	r4, #6
    4278:	d814      	bhi.n	42a4 <onoff_request+0x88>
    427a:	e8df f004 	tbb	[pc, r4]
    427e:	1304      	.short	0x1304
    4280:	1a041313 	.word	0x1a041313
    4284:	04          	.byte	0x04
    4285:	00          	.byte	0x00
    4286:	2300      	movs	r3, #0
    4288:	6033      	str	r3, [r6, #0]
    428a:	686b      	ldr	r3, [r5, #4]
    428c:	b93b      	cbnz	r3, 429e <onoff_request+0x82>
    428e:	e9c5 6600 	strd	r6, r6, [r5]
    4292:	b9ac      	cbnz	r4, 42c0 <onoff_request+0xa4>
    4294:	2102      	movs	r1, #2
    4296:	4628      	mov	r0, r5
    4298:	f7fc f94a 	bl	530 <process_event>
    429c:	e7da      	b.n	4254 <onoff_request+0x38>
    429e:	601e      	str	r6, [r3, #0]
    42a0:	606e      	str	r6, [r5, #4]
    42a2:	e7f6      	b.n	4292 <onoff_request+0x76>
    42a4:	f382 8811 	msr	BASEPRI, r2
    42a8:	f3bf 8f6f 	isb	sy
    42ac:	f06f 0404 	mvn.w	r4, #4
    42b0:	e7d0      	b.n	4254 <onoff_request+0x38>
    42b2:	f382 8811 	msr	BASEPRI, r2
    42b6:	f3bf 8f6f 	isb	sy
    42ba:	f06f 0485 	mvn.w	r4, #133	; 0x85
    42be:	e7c9      	b.n	4254 <onoff_request+0x38>
    42c0:	f382 8811 	msr	BASEPRI, r2
    42c4:	f3bf 8f6f 	isb	sy
    42c8:	e7c4      	b.n	4254 <onoff_request+0x38>

000042ca <sys_notify_validate>:
    42ca:	4603      	mov	r3, r0
    42cc:	b158      	cbz	r0, 42e6 <sys_notify_validate+0x1c>
    42ce:	6842      	ldr	r2, [r0, #4]
    42d0:	f002 0203 	and.w	r2, r2, #3
    42d4:	2a01      	cmp	r2, #1
    42d6:	d003      	beq.n	42e0 <sys_notify_validate+0x16>
    42d8:	2a03      	cmp	r2, #3
    42da:	d104      	bne.n	42e6 <sys_notify_validate+0x1c>
    42dc:	6802      	ldr	r2, [r0, #0]
    42de:	b112      	cbz	r2, 42e6 <sys_notify_validate+0x1c>
    42e0:	2000      	movs	r0, #0
    42e2:	6098      	str	r0, [r3, #8]
    42e4:	4770      	bx	lr
    42e6:	f06f 0015 	mvn.w	r0, #21
    42ea:	4770      	bx	lr

000042ec <sys_notify_finalize>:
    42ec:	6842      	ldr	r2, [r0, #4]
    42ee:	4603      	mov	r3, r0
    42f0:	f002 0203 	and.w	r2, r2, #3
    42f4:	2a03      	cmp	r2, #3
    42f6:	f04f 0200 	mov.w	r2, #0
    42fa:	6081      	str	r1, [r0, #8]
    42fc:	bf14      	ite	ne
    42fe:	4610      	movne	r0, r2
    4300:	6800      	ldreq	r0, [r0, #0]
    4302:	605a      	str	r2, [r3, #4]
    4304:	4770      	bx	lr

00004306 <_ConfigAbsSyms>:
    4306:	4770      	bx	lr

00004308 <z_arm_fatal_error>:
    4308:	2801      	cmp	r0, #1
    430a:	d101      	bne.n	4310 <z_arm_fatal_error+0x8>
    430c:	f3ef 8305 	mrs	r3, IPSR
    4310:	f7fe bd3c 	b.w	2d8c <z_fatal_error>

00004314 <z_do_kernel_oops>:
    4314:	4601      	mov	r1, r0
    4316:	6800      	ldr	r0, [r0, #0]
    4318:	f7ff bff6 	b.w	4308 <z_arm_fatal_error>

0000431c <z_arm_nmi>:
    431c:	b508      	push	{r3, lr}
    431e:	f7fc fa1b 	bl	758 <z_SysNmiOnReset>
    4322:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
    4326:	f7fc ba3b 	b.w	7a0 <z_arm_exc_exit>

0000432a <z_irq_spurious>:
    432a:	2100      	movs	r1, #0
    432c:	2001      	movs	r0, #1
    432e:	f7ff bfeb 	b.w	4308 <z_arm_fatal_error>

00004332 <configure_builtin_stack_guard>:
    4332:	6e03      	ldr	r3, [r0, #96]	; 0x60
    4334:	f383 880b 	msr	PSPLIM, r3
    4338:	4770      	bx	lr

0000433a <arch_irq_unlock_outlined>:
    433a:	b661      	cpsie	f
    433c:	b662      	cpsie	i
    433e:	f380 8811 	msr	BASEPRI, r0
    4342:	f3bf 8f6f 	isb	sy
    4346:	4770      	bx	lr

00004348 <arch_cpu_idle>:
    4348:	b508      	push	{r3, lr}
    434a:	b672      	cpsid	i
    434c:	2300      	movs	r3, #0
    434e:	f383 8811 	msr	BASEPRI, r3
    4352:	f3bf 8f6f 	isb	sy
    4356:	f7fc ff6b 	bl	1230 <z_arm_on_enter_cpu_idle>
    435a:	b150      	cbz	r0, 4372 <arch_cpu_idle+0x2a>
    435c:	f3bf 8f4f 	dsb	sy
    4360:	bf30      	wfi
    4362:	bf00      	nop
    4364:	bf00      	nop
    4366:	bf00      	nop
    4368:	bf00      	nop
    436a:	bf00      	nop
    436c:	bf00      	nop
    436e:	bf00      	nop
    4370:	bf00      	nop
    4372:	b662      	cpsie	i
    4374:	f3bf 8f6f 	isb	sy
    4378:	bd08      	pop	{r3, pc}

0000437a <arch_cpu_atomic_idle>:
    437a:	b510      	push	{r4, lr}
    437c:	4604      	mov	r4, r0
    437e:	b672      	cpsid	i
    4380:	2300      	movs	r3, #0
    4382:	f383 8811 	msr	BASEPRI, r3
    4386:	f3bf 8f6f 	isb	sy
    438a:	f7fc ff51 	bl	1230 <z_arm_on_enter_cpu_idle>
    438e:	b150      	cbz	r0, 43a6 <arch_cpu_atomic_idle+0x2c>
    4390:	f3bf 8f4f 	dsb	sy
    4394:	bf20      	wfe
    4396:	bf00      	nop
    4398:	bf00      	nop
    439a:	bf00      	nop
    439c:	bf00      	nop
    439e:	bf00      	nop
    43a0:	bf00      	nop
    43a2:	bf00      	nop
    43a4:	bf00      	nop
    43a6:	f384 8811 	msr	BASEPRI, r4
    43aa:	f3bf 8f6f 	isb	sy
    43ae:	b662      	cpsie	i
    43b0:	bd10      	pop	{r4, pc}

000043b2 <arm_cmse_mpu_region_get>:
    43b2:	e840 f300 	tt	r3, r0
    43b6:	f413 3f80 	tst.w	r3, #65536	; 0x10000
    43ba:	b2d8      	uxtb	r0, r3
    43bc:	bf08      	it	eq
    43be:	f06f 0015 	mvneq.w	r0, #21
    43c2:	4770      	bx	lr

000043c4 <mpu_configure_region>:
    43c4:	b530      	push	{r4, r5, lr}
    43c6:	680c      	ldr	r4, [r1, #0]
    43c8:	684b      	ldr	r3, [r1, #4]
    43ca:	b085      	sub	sp, #20
    43cc:	890a      	ldrh	r2, [r1, #8]
    43ce:	894d      	ldrh	r5, [r1, #10]
    43d0:	9400      	str	r4, [sp, #0]
    43d2:	3b01      	subs	r3, #1
    43d4:	f024 041f 	bic.w	r4, r4, #31
    43d8:	4423      	add	r3, r4
    43da:	f002 021f 	and.w	r2, r2, #31
    43de:	ea42 1245 	orr.w	r2, r2, r5, lsl #5
    43e2:	f023 031f 	bic.w	r3, r3, #31
    43e6:	4669      	mov	r1, sp
    43e8:	f88d 2008 	strb.w	r2, [sp, #8]
    43ec:	9303      	str	r3, [sp, #12]
    43ee:	f7fc fcbd 	bl	d6c <region_allocate_and_init>
    43f2:	b005      	add	sp, #20
    43f4:	bd30      	pop	{r4, r5, pc}

000043f6 <picolibc_put>:
    43f6:	b508      	push	{r3, lr}
    43f8:	f7fc fe78 	bl	10ec <z_impl_zephyr_fputc>
    43fc:	2000      	movs	r0, #0
    43fe:	bd08      	pop	{r3, pc}

00004400 <onoff_stop>:
    4400:	460b      	mov	r3, r1
    4402:	f04f 2250 	mov.w	r2, #1342197760	; 0x50005000
    4406:	2101      	movs	r1, #1
    4408:	f8c2 1614 	str.w	r1, [r2, #1556]	; 0x614
    440c:	2100      	movs	r1, #0
    440e:	4718      	bx	r3

00004410 <get_status>:
    4410:	220c      	movs	r2, #12
    4412:	6903      	ldr	r3, [r0, #16]
    4414:	b2c9      	uxtb	r1, r1
    4416:	fb01 3302 	mla	r3, r1, r2, r3
    441a:	6f98      	ldr	r0, [r3, #120]	; 0x78
    441c:	f000 0007 	and.w	r0, r0, #7
    4420:	4770      	bx	lr

00004422 <stop>:
    4422:	b570      	push	{r4, r5, r6, lr}
    4424:	b2c9      	uxtb	r1, r1
    4426:	6903      	ldr	r3, [r0, #16]
    4428:	f3ef 8511 	mrs	r5, BASEPRI
    442c:	2420      	movs	r4, #32
    442e:	f384 8812 	msr	BASEPRI_MAX, r4
    4432:	f3bf 8f6f 	isb	sy
    4436:	260c      	movs	r6, #12
    4438:	fb06 3401 	mla	r4, r6, r1, r3
    443c:	6fa4      	ldr	r4, [r4, #120]	; 0x78
    443e:	f014 04c0 	ands.w	r4, r4, #192	; 0xc0
    4442:	d008      	beq.n	4456 <stop+0x34>
    4444:	42a2      	cmp	r2, r4
    4446:	d006      	beq.n	4456 <stop+0x34>
    4448:	f385 8811 	msr	BASEPRI, r5
    444c:	f3bf 8f6f 	isb	sy
    4450:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    4454:	bd70      	pop	{r4, r5, r6, pc}
    4456:	2201      	movs	r2, #1
    4458:	fb06 3301 	mla	r3, r6, r1, r3
    445c:	679a      	str	r2, [r3, #120]	; 0x78
    445e:	f385 8811 	msr	BASEPRI, r5
    4462:	f3bf 8f6f 	isb	sy
    4466:	6843      	ldr	r3, [r0, #4]
    4468:	eb03 03c1 	add.w	r3, r3, r1, lsl #3
    446c:	685b      	ldr	r3, [r3, #4]
    446e:	4798      	blx	r3
    4470:	2000      	movs	r0, #0
    4472:	e7ef      	b.n	4454 <stop+0x32>

00004474 <api_stop>:
    4474:	2280      	movs	r2, #128	; 0x80
    4476:	f7ff bfd4 	b.w	4422 <stop>

0000447a <async_start>:
    447a:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    447c:	9f06      	ldr	r7, [sp, #24]
    447e:	6904      	ldr	r4, [r0, #16]
    4480:	b2c9      	uxtb	r1, r1
    4482:	f3ef 8611 	mrs	r6, BASEPRI
    4486:	2520      	movs	r5, #32
    4488:	f385 8812 	msr	BASEPRI_MAX, r5
    448c:	f3bf 8f6f 	isb	sy
    4490:	250c      	movs	r5, #12
    4492:	fb05 4401 	mla	r4, r5, r1, r4
    4496:	6fa5      	ldr	r5, [r4, #120]	; 0x78
    4498:	f005 0c07 	and.w	ip, r5, #7
    449c:	f1bc 0f01 	cmp.w	ip, #1
    44a0:	d10c      	bne.n	44bc <async_start+0x42>
    44a2:	67a7      	str	r7, [r4, #120]	; 0x78
    44a4:	f386 8811 	msr	BASEPRI, r6
    44a8:	f3bf 8f6f 	isb	sy
    44ac:	e9c4 231c 	strd	r2, r3, [r4, #112]	; 0x70
    44b0:	6843      	ldr	r3, [r0, #4]
    44b2:	f853 3031 	ldr.w	r3, [r3, r1, lsl #3]
    44b6:	4798      	blx	r3
    44b8:	2000      	movs	r0, #0
    44ba:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    44bc:	f005 05c0 	and.w	r5, r5, #192	; 0xc0
    44c0:	42af      	cmp	r7, r5
    44c2:	f386 8811 	msr	BASEPRI, r6
    44c6:	f3bf 8f6f 	isb	sy
    44ca:	bf0c      	ite	eq
    44cc:	f06f 0077 	mvneq.w	r0, #119	; 0x77
    44d0:	f04f 30ff 	movne.w	r0, #4294967295	; 0xffffffff
    44d4:	e7f1      	b.n	44ba <async_start+0x40>

000044d6 <api_start>:
    44d6:	b513      	push	{r0, r1, r4, lr}
    44d8:	2480      	movs	r4, #128	; 0x80
    44da:	9400      	str	r4, [sp, #0]
    44dc:	f7ff ffcd 	bl	447a <async_start>
    44e0:	b002      	add	sp, #8
    44e2:	bd10      	pop	{r4, pc}

000044e4 <onoff_started_callback>:
    44e4:	b410      	push	{r4}
    44e6:	241c      	movs	r4, #28
    44e8:	6900      	ldr	r0, [r0, #16]
    44ea:	b2cb      	uxtb	r3, r1
    44ec:	fb03 0004 	mla	r0, r3, r4, r0
    44f0:	2100      	movs	r1, #0
    44f2:	bc10      	pop	{r4}
    44f4:	4710      	bx	r2

000044f6 <hfclkaudio_start>:
    44f6:	2003      	movs	r0, #3
    44f8:	f7fd bf90 	b.w	241c <nrfx_clock_start>

000044fc <hfclk192m_start>:
    44fc:	2002      	movs	r0, #2
    44fe:	f7fd bf8d 	b.w	241c <nrfx_clock_start>

00004502 <lfclk_start>:
    4502:	2000      	movs	r0, #0
    4504:	f7fd bf8a 	b.w	241c <nrfx_clock_start>

00004508 <hfclkaudio_stop>:
    4508:	2003      	movs	r0, #3
    450a:	f000 b98b 	b.w	4824 <nrfx_clock_stop>

0000450e <hfclk192m_stop>:
    450e:	2002      	movs	r0, #2
    4510:	f000 b988 	b.w	4824 <nrfx_clock_stop>

00004514 <lfclk_stop>:
    4514:	2000      	movs	r0, #0
    4516:	f000 b985 	b.w	4824 <nrfx_clock_stop>

0000451a <blocking_start_callback>:
    451a:	4610      	mov	r0, r2
    451c:	f7fe bd74 	b.w	3008 <z_impl_k_sem_give>

00004520 <gpio_nrfx_port_get_raw>:
    4520:	6843      	ldr	r3, [r0, #4]
    4522:	2000      	movs	r0, #0
    4524:	685b      	ldr	r3, [r3, #4]
    4526:	691b      	ldr	r3, [r3, #16]
    4528:	600b      	str	r3, [r1, #0]
    452a:	4770      	bx	lr

0000452c <gpio_nrfx_port_set_masked_raw>:
    452c:	6843      	ldr	r3, [r0, #4]
    452e:	ea02 0001 	and.w	r0, r2, r1
    4532:	685b      	ldr	r3, [r3, #4]
    4534:	ea21 0102 	bic.w	r1, r1, r2
    4538:	6098      	str	r0, [r3, #8]
    453a:	2000      	movs	r0, #0
    453c:	60d9      	str	r1, [r3, #12]
    453e:	4770      	bx	lr

00004540 <gpio_nrfx_port_set_bits_raw>:
    4540:	6843      	ldr	r3, [r0, #4]
    4542:	2000      	movs	r0, #0
    4544:	685b      	ldr	r3, [r3, #4]
    4546:	6099      	str	r1, [r3, #8]
    4548:	4770      	bx	lr

0000454a <gpio_nrfx_port_clear_bits_raw>:
    454a:	6843      	ldr	r3, [r0, #4]
    454c:	2000      	movs	r0, #0
    454e:	685b      	ldr	r3, [r3, #4]
    4550:	60d9      	str	r1, [r3, #12]
    4552:	4770      	bx	lr

00004554 <gpio_nrfx_port_toggle_bits>:
    4554:	6843      	ldr	r3, [r0, #4]
    4556:	685a      	ldr	r2, [r3, #4]
    4558:	6853      	ldr	r3, [r2, #4]
    455a:	ea21 0003 	bic.w	r0, r1, r3
    455e:	400b      	ands	r3, r1
    4560:	6090      	str	r0, [r2, #8]
    4562:	2000      	movs	r0, #0
    4564:	60d3      	str	r3, [r2, #12]
    4566:	4770      	bx	lr

00004568 <gpio_nrfx_manage_callback>:
    4568:	b510      	push	{r4, lr}
    456a:	6903      	ldr	r3, [r0, #16]
    456c:	6858      	ldr	r0, [r3, #4]
    456e:	b1f8      	cbz	r0, 45b0 <gpio_nrfx_manage_callback+0x48>
    4570:	4288      	cmp	r0, r1
    4572:	d119      	bne.n	45a8 <gpio_nrfx_manage_callback+0x40>
    4574:	689c      	ldr	r4, [r3, #8]
    4576:	6808      	ldr	r0, [r1, #0]
    4578:	42a1      	cmp	r1, r4
    457a:	6058      	str	r0, [r3, #4]
    457c:	d100      	bne.n	4580 <gpio_nrfx_manage_callback+0x18>
    457e:	6098      	str	r0, [r3, #8]
    4580:	2000      	movs	r0, #0
    4582:	6008      	str	r0, [r1, #0]
    4584:	b12a      	cbz	r2, 4592 <gpio_nrfx_manage_callback+0x2a>
    4586:	685a      	ldr	r2, [r3, #4]
    4588:	600a      	str	r2, [r1, #0]
    458a:	689a      	ldr	r2, [r3, #8]
    458c:	6059      	str	r1, [r3, #4]
    458e:	b902      	cbnz	r2, 4592 <gpio_nrfx_manage_callback+0x2a>
    4590:	6099      	str	r1, [r3, #8]
    4592:	2000      	movs	r0, #0
    4594:	e010      	b.n	45b8 <gpio_nrfx_manage_callback+0x50>
    4596:	4281      	cmp	r1, r0
    4598:	d106      	bne.n	45a8 <gpio_nrfx_manage_callback+0x40>
    459a:	6808      	ldr	r0, [r1, #0]
    459c:	6020      	str	r0, [r4, #0]
    459e:	6898      	ldr	r0, [r3, #8]
    45a0:	4281      	cmp	r1, r0
    45a2:	d1ed      	bne.n	4580 <gpio_nrfx_manage_callback+0x18>
    45a4:	609c      	str	r4, [r3, #8]
    45a6:	e7eb      	b.n	4580 <gpio_nrfx_manage_callback+0x18>
    45a8:	4604      	mov	r4, r0
    45aa:	6800      	ldr	r0, [r0, #0]
    45ac:	2800      	cmp	r0, #0
    45ae:	d1f2      	bne.n	4596 <gpio_nrfx_manage_callback+0x2e>
    45b0:	2a00      	cmp	r2, #0
    45b2:	d1e8      	bne.n	4586 <gpio_nrfx_manage_callback+0x1e>
    45b4:	f06f 0015 	mvn.w	r0, #21
    45b8:	bd10      	pop	{r4, pc}

000045ba <pinctrl_lookup_state>:
    45ba:	b530      	push	{r4, r5, lr}
    45bc:	6843      	ldr	r3, [r0, #4]
    45be:	6013      	str	r3, [r2, #0]
    45c0:	7a05      	ldrb	r5, [r0, #8]
    45c2:	6844      	ldr	r4, [r0, #4]
    45c4:	eb04 04c5 	add.w	r4, r4, r5, lsl #3
    45c8:	42a3      	cmp	r3, r4
    45ca:	d302      	bcc.n	45d2 <pinctrl_lookup_state+0x18>
    45cc:	f06f 0001 	mvn.w	r0, #1
    45d0:	bd30      	pop	{r4, r5, pc}
    45d2:	795c      	ldrb	r4, [r3, #5]
    45d4:	428c      	cmp	r4, r1
    45d6:	d001      	beq.n	45dc <pinctrl_lookup_state+0x22>
    45d8:	3308      	adds	r3, #8
    45da:	e7f0      	b.n	45be <pinctrl_lookup_state+0x4>
    45dc:	2000      	movs	r0, #0
    45de:	e7f7      	b.n	45d0 <pinctrl_lookup_state+0x16>

000045e0 <uarte_nrfx_err_check>:
    45e0:	6843      	ldr	r3, [r0, #4]
    45e2:	681b      	ldr	r3, [r3, #0]
    45e4:	f8d3 0480 	ldr.w	r0, [r3, #1152]	; 0x480
    45e8:	f8c3 0480 	str.w	r0, [r3, #1152]	; 0x480
    45ec:	4770      	bx	lr

000045ee <uarte_nrfx_poll_in>:
    45ee:	6842      	ldr	r2, [r0, #4]
    45f0:	6813      	ldr	r3, [r2, #0]
    45f2:	f8d3 0110 	ldr.w	r0, [r3, #272]	; 0x110
    45f6:	b150      	cbz	r0, 460e <uarte_nrfx_poll_in+0x20>
    45f8:	2000      	movs	r0, #0
    45fa:	6a12      	ldr	r2, [r2, #32]
    45fc:	7812      	ldrb	r2, [r2, #0]
    45fe:	700a      	strb	r2, [r1, #0]
    4600:	f8c3 0110 	str.w	r0, [r3, #272]	; 0x110
    4604:	f8d3 2110 	ldr.w	r2, [r3, #272]	; 0x110
    4608:	2201      	movs	r2, #1
    460a:	601a      	str	r2, [r3, #0]
    460c:	4770      	bx	lr
    460e:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    4612:	4770      	bx	lr

00004614 <is_tx_ready.isra.0>:
    4614:	6802      	ldr	r2, [r0, #0]
    4616:	4603      	mov	r3, r0
    4618:	f8d2 0158 	ldr.w	r0, [r2, #344]	; 0x158
    461c:	b940      	cbnz	r0, 4630 <is_tx_ready.isra.0+0x1c>
    461e:	685b      	ldr	r3, [r3, #4]
    4620:	07db      	lsls	r3, r3, #31
    4622:	d406      	bmi.n	4632 <is_tx_ready.isra.0+0x1e>
    4624:	f8d2 0120 	ldr.w	r0, [r2, #288]	; 0x120
    4628:	3800      	subs	r0, #0
    462a:	bf18      	it	ne
    462c:	2001      	movne	r0, #1
    462e:	4770      	bx	lr
    4630:	2001      	movs	r0, #1
    4632:	4770      	bx	lr

00004634 <uarte_nrfx_isr_int>:
    4634:	6843      	ldr	r3, [r0, #4]
    4636:	681b      	ldr	r3, [r3, #0]
    4638:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    463c:	05d2      	lsls	r2, r2, #23
    463e:	d517      	bpl.n	4670 <uarte_nrfx_isr_int+0x3c>
    4640:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    4644:	b1a2      	cbz	r2, 4670 <uarte_nrfx_isr_int+0x3c>
    4646:	f3ef 8211 	mrs	r2, BASEPRI
    464a:	2120      	movs	r1, #32
    464c:	f381 8812 	msr	BASEPRI_MAX, r1
    4650:	f3bf 8f6f 	isb	sy
    4654:	f8d3 1120 	ldr.w	r1, [r3, #288]	; 0x120
    4658:	b131      	cbz	r1, 4668 <uarte_nrfx_isr_int+0x34>
    465a:	2100      	movs	r1, #0
    465c:	f8c3 1120 	str.w	r1, [r3, #288]	; 0x120
    4660:	f8d3 1120 	ldr.w	r1, [r3, #288]	; 0x120
    4664:	2101      	movs	r1, #1
    4666:	60d9      	str	r1, [r3, #12]
    4668:	f382 8811 	msr	BASEPRI, r2
    466c:	f3bf 8f6f 	isb	sy
    4670:	f8d3 3158 	ldr.w	r3, [r3, #344]	; 0x158
    4674:	4770      	bx	lr

00004676 <event_clear>:
    4676:	2200      	movs	r2, #0
    4678:	f100 0350 	add.w	r3, r0, #80	; 0x50
    467c:	009b      	lsls	r3, r3, #2
    467e:	b29b      	uxth	r3, r3
    4680:	f103 2350 	add.w	r3, r3, #1342197760	; 0x50005000
    4684:	f503 3380 	add.w	r3, r3, #65536	; 0x10000
    4688:	601a      	str	r2, [r3, #0]
    468a:	681b      	ldr	r3, [r3, #0]
    468c:	4770      	bx	lr

0000468e <sys_clock_cycle_get_32>:
    468e:	b508      	push	{r3, lr}
    4690:	f7fd fbca 	bl	1e28 <z_nrf_rtc_timer_read>
    4694:	bd08      	pop	{r3, pc}

00004696 <nrfx_isr>:
    4696:	4700      	bx	r0

00004698 <nrfx_busy_wait>:
    4698:	f000 b946 	b.w	4928 <z_impl_k_busy_wait>

0000469c <nrfx_gppi_event_endpoint_setup>:
    469c:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    46a0:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    46a4:	4770      	bx	lr

000046a6 <nrfx_gppi_task_endpoint_setup>:
    46a6:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    46aa:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    46ae:	4770      	bx	lr

000046b0 <nrfx_gppi_channel_endpoints_setup>:
    46b0:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    46b4:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    46b8:	f8c2 0080 	str.w	r0, [r2, #128]	; 0x80
    46bc:	4770      	bx	lr

000046be <nrfx_gppi_channel_alloc>:
    46be:	f7fd bf6d 	b.w	259c <nrfx_dppi_channel_alloc>

000046c2 <clock_stop>:
    46c2:	b573      	push	{r0, r1, r4, r5, r6, lr}
    46c4:	2803      	cmp	r0, #3
    46c6:	d85d      	bhi.n	4784 <clock_stop+0xc2>
    46c8:	e8df f000 	tbb	[pc, r0]
    46cc:	34261802 	.word	0x34261802
    46d0:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    46d4:	2202      	movs	r2, #2
    46d6:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    46da:	2201      	movs	r2, #1
    46dc:	60da      	str	r2, [r3, #12]
    46de:	2200      	movs	r2, #0
    46e0:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    46e4:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    46e8:	2400      	movs	r4, #0
    46ea:	2301      	movs	r3, #1
    46ec:	f88d 3007 	strb.w	r3, [sp, #7]
    46f0:	2803      	cmp	r0, #3
    46f2:	d847      	bhi.n	4784 <clock_stop+0xc2>
    46f4:	e8df f000 	tbb	[pc, r0]
    46f8:	8265482c 	.word	0x8265482c
    46fc:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    4700:	2201      	movs	r2, #1
    4702:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    4706:	605a      	str	r2, [r3, #4]
    4708:	2200      	movs	r2, #0
    470a:	f8c3 2100 	str.w	r2, [r3, #256]	; 0x100
    470e:	f8d3 3100 	ldr.w	r3, [r3, #256]	; 0x100
    4712:	f10d 0407 	add.w	r4, sp, #7
    4716:	e7e8      	b.n	46ea <clock_stop+0x28>
    4718:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    471c:	f44f 7200 	mov.w	r2, #512	; 0x200
    4720:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    4724:	2201      	movs	r2, #1
    4726:	625a      	str	r2, [r3, #36]	; 0x24
    4728:	2200      	movs	r2, #0
    472a:	f8c3 2124 	str.w	r2, [r3, #292]	; 0x124
    472e:	f8d3 3124 	ldr.w	r3, [r3, #292]	; 0x124
    4732:	e7d9      	b.n	46e8 <clock_stop+0x26>
    4734:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    4738:	f44f 7280 	mov.w	r2, #256	; 0x100
    473c:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    4740:	2201      	movs	r2, #1
    4742:	61da      	str	r2, [r3, #28]
    4744:	2200      	movs	r2, #0
    4746:	f8c3 2120 	str.w	r2, [r3, #288]	; 0x120
    474a:	f8d3 3120 	ldr.w	r3, [r3, #288]	; 0x120
    474e:	e7cb      	b.n	46e8 <clock_stop+0x26>
    4750:	f242 7510 	movw	r5, #10000	; 0x2710
    4754:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    4758:	f8d6 3418 	ldr.w	r3, [r6, #1048]	; 0x418
    475c:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    4760:	b934      	cbnz	r4, 4770 <clock_stop+0xae>
    4762:	b17b      	cbz	r3, 4784 <clock_stop+0xc2>
    4764:	2001      	movs	r0, #1
    4766:	f7ff ff97 	bl	4698 <nrfx_busy_wait>
    476a:	3d01      	subs	r5, #1
    476c:	d1f4      	bne.n	4758 <clock_stop+0x96>
    476e:	e009      	b.n	4784 <clock_stop+0xc2>
    4770:	f8d6 2418 	ldr.w	r2, [r6, #1048]	; 0x418
    4774:	f002 0203 	and.w	r2, r2, #3
    4778:	7022      	strb	r2, [r4, #0]
    477a:	b11b      	cbz	r3, 4784 <clock_stop+0xc2>
    477c:	f89d 0007 	ldrb.w	r0, [sp, #7]
    4780:	2801      	cmp	r0, #1
    4782:	d0f0      	beq.n	4766 <clock_stop+0xa4>
    4784:	b002      	add	sp, #8
    4786:	bd70      	pop	{r4, r5, r6, pc}
    4788:	f242 7510 	movw	r5, #10000	; 0x2710
    478c:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    4790:	f8d6 340c 	ldr.w	r3, [r6, #1036]	; 0x40c
    4794:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    4798:	b93c      	cbnz	r4, 47aa <clock_stop+0xe8>
    479a:	2b00      	cmp	r3, #0
    479c:	d0f2      	beq.n	4784 <clock_stop+0xc2>
    479e:	2001      	movs	r0, #1
    47a0:	f7ff ff7a 	bl	4698 <nrfx_busy_wait>
    47a4:	3d01      	subs	r5, #1
    47a6:	d1f3      	bne.n	4790 <clock_stop+0xce>
    47a8:	e7ec      	b.n	4784 <clock_stop+0xc2>
    47aa:	f8d6 240c 	ldr.w	r2, [r6, #1036]	; 0x40c
    47ae:	f002 0201 	and.w	r2, r2, #1
    47b2:	7022      	strb	r2, [r4, #0]
    47b4:	2b00      	cmp	r3, #0
    47b6:	d0e5      	beq.n	4784 <clock_stop+0xc2>
    47b8:	f89d 0007 	ldrb.w	r0, [sp, #7]
    47bc:	2801      	cmp	r0, #1
    47be:	d0ef      	beq.n	47a0 <clock_stop+0xde>
    47c0:	e7e0      	b.n	4784 <clock_stop+0xc2>
    47c2:	f242 7510 	movw	r5, #10000	; 0x2710
    47c6:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    47ca:	f8d6 345c 	ldr.w	r3, [r6, #1116]	; 0x45c
    47ce:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    47d2:	b93c      	cbnz	r4, 47e4 <clock_stop+0x122>
    47d4:	2b00      	cmp	r3, #0
    47d6:	d0d5      	beq.n	4784 <clock_stop+0xc2>
    47d8:	2001      	movs	r0, #1
    47da:	f7ff ff5d 	bl	4698 <nrfx_busy_wait>
    47de:	3d01      	subs	r5, #1
    47e0:	d1f3      	bne.n	47ca <clock_stop+0x108>
    47e2:	e7cf      	b.n	4784 <clock_stop+0xc2>
    47e4:	f8d6 245c 	ldr.w	r2, [r6, #1116]	; 0x45c
    47e8:	f002 0201 	and.w	r2, r2, #1
    47ec:	7022      	strb	r2, [r4, #0]
    47ee:	2b00      	cmp	r3, #0
    47f0:	d0c8      	beq.n	4784 <clock_stop+0xc2>
    47f2:	f89d 0007 	ldrb.w	r0, [sp, #7]
    47f6:	2801      	cmp	r0, #1
    47f8:	d0ef      	beq.n	47da <clock_stop+0x118>
    47fa:	e7c3      	b.n	4784 <clock_stop+0xc2>
    47fc:	f242 7510 	movw	r5, #10000	; 0x2710
    4800:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    4804:	f8d6 3454 	ldr.w	r3, [r6, #1108]	; 0x454
    4808:	03db      	lsls	r3, r3, #15
    480a:	d5bb      	bpl.n	4784 <clock_stop+0xc2>
    480c:	b92c      	cbnz	r4, 481a <clock_stop+0x158>
    480e:	2001      	movs	r0, #1
    4810:	f7ff ff42 	bl	4698 <nrfx_busy_wait>
    4814:	3d01      	subs	r5, #1
    4816:	d1f5      	bne.n	4804 <clock_stop+0x142>
    4818:	e7b4      	b.n	4784 <clock_stop+0xc2>
    481a:	f89d 0007 	ldrb.w	r0, [sp, #7]
    481e:	2801      	cmp	r0, #1
    4820:	d0f6      	beq.n	4810 <clock_stop+0x14e>
    4822:	e7af      	b.n	4784 <clock_stop+0xc2>

00004824 <nrfx_clock_stop>:
    4824:	f7ff bf4d 	b.w	46c2 <clock_stop>

00004828 <nrf_gpio_reconfigure>:
    4828:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    482a:	4616      	mov	r6, r2
    482c:	e9dd 4708 	ldrd	r4, r7, [sp, #32]
    4830:	9001      	str	r0, [sp, #4]
    4832:	a801      	add	r0, sp, #4
    4834:	461d      	mov	r5, r3
    4836:	f7fd feb7 	bl	25a8 <nrf_gpio_pin_port_decode>
    483a:	9b01      	ldr	r3, [sp, #4]
    483c:	f1b6 0c00 	subs.w	ip, r6, #0
    4840:	bf18      	it	ne
    4842:	f04f 0c01 	movne.w	ip, #1
    4846:	eb00 0083 	add.w	r0, r0, r3, lsl #2
    484a:	1e0b      	subs	r3, r1, #0
    484c:	bf18      	it	ne
    484e:	2301      	movne	r3, #1
    4850:	2d00      	cmp	r5, #0
    4852:	ea43 034c 	orr.w	r3, r3, ip, lsl #1
    4856:	bf14      	ite	ne
    4858:	f04f 0c0c 	movne.w	ip, #12
    485c:	f04f 0c00 	moveq.w	ip, #0
    4860:	2c00      	cmp	r4, #0
    4862:	ea43 030c 	orr.w	r3, r3, ip
    4866:	bf14      	ite	ne
    4868:	f44f 6c70 	movne.w	ip, #3840	; 0xf00
    486c:	f04f 0c00 	moveq.w	ip, #0
    4870:	2f00      	cmp	r7, #0
    4872:	ea43 030c 	orr.w	r3, r3, ip
    4876:	bf14      	ite	ne
    4878:	f44f 3c40 	movne.w	ip, #196608	; 0x30000
    487c:	f04f 0c00 	moveq.w	ip, #0
    4880:	f8d0 2200 	ldr.w	r2, [r0, #512]	; 0x200
    4884:	ea43 030c 	orr.w	r3, r3, ip
    4888:	ea22 0303 	bic.w	r3, r2, r3
    488c:	b101      	cbz	r1, 4890 <nrf_gpio_reconfigure+0x68>
    488e:	7809      	ldrb	r1, [r1, #0]
    4890:	b10e      	cbz	r6, 4896 <nrf_gpio_reconfigure+0x6e>
    4892:	7836      	ldrb	r6, [r6, #0]
    4894:	0076      	lsls	r6, r6, #1
    4896:	4319      	orrs	r1, r3
    4898:	b10d      	cbz	r5, 489e <nrf_gpio_reconfigure+0x76>
    489a:	782d      	ldrb	r5, [r5, #0]
    489c:	00ad      	lsls	r5, r5, #2
    489e:	4331      	orrs	r1, r6
    48a0:	b10c      	cbz	r4, 48a6 <nrf_gpio_reconfigure+0x7e>
    48a2:	7824      	ldrb	r4, [r4, #0]
    48a4:	0224      	lsls	r4, r4, #8
    48a6:	4329      	orrs	r1, r5
    48a8:	b10f      	cbz	r7, 48ae <nrf_gpio_reconfigure+0x86>
    48aa:	783f      	ldrb	r7, [r7, #0]
    48ac:	043f      	lsls	r7, r7, #16
    48ae:	430c      	orrs	r4, r1
    48b0:	433c      	orrs	r4, r7
    48b2:	f8c0 4200 	str.w	r4, [r0, #512]	; 0x200
    48b6:	b003      	add	sp, #12
    48b8:	bdf0      	pop	{r4, r5, r6, r7, pc}

000048ba <nrf_gpio_cfg_sense_set>:
    48ba:	b51f      	push	{r0, r1, r2, r3, r4, lr}
    48bc:	f10d 030f 	add.w	r3, sp, #15
    48c0:	9301      	str	r3, [sp, #4]
    48c2:	2300      	movs	r3, #0
    48c4:	f88d 100f 	strb.w	r1, [sp, #15]
    48c8:	461a      	mov	r2, r3
    48ca:	4619      	mov	r1, r3
    48cc:	9300      	str	r3, [sp, #0]
    48ce:	f7ff ffab 	bl	4828 <nrf_gpio_reconfigure>
    48d2:	b005      	add	sp, #20
    48d4:	f85d fb04 	ldr.w	pc, [sp], #4

000048d8 <pin_trigger_disable>:
    48d8:	b538      	push	{r3, r4, r5, lr}
    48da:	4605      	mov	r5, r0
    48dc:	4608      	mov	r0, r1
    48de:	460c      	mov	r4, r1
    48e0:	f7fd feb6 	bl	2650 <pin_in_use_by_te.constprop.0>
    48e4:	b1b0      	cbz	r0, 4914 <pin_trigger_disable+0x3c>
    48e6:	4608      	mov	r0, r1
    48e8:	f7fd fea6 	bl	2638 <pin_is_output.constprop.0>
    48ec:	b990      	cbnz	r0, 4914 <pin_trigger_disable+0x3c>
    48ee:	4608      	mov	r0, r1
    48f0:	f7fd fe96 	bl	2620 <pin_te_get.constprop.0>
    48f4:	2301      	movs	r3, #1
    48f6:	682a      	ldr	r2, [r5, #0]
    48f8:	4083      	lsls	r3, r0
    48fa:	f8c2 3308 	str.w	r3, [r2, #776]	; 0x308
    48fe:	682a      	ldr	r2, [r5, #0]
    4900:	b203      	sxth	r3, r0
    4902:	eb02 0383 	add.w	r3, r2, r3, lsl #2
    4906:	f8d3 2510 	ldr.w	r2, [r3, #1296]	; 0x510
    490a:	f022 0203 	bic.w	r2, r2, #3
    490e:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    4912:	bd38      	pop	{r3, r4, r5, pc}
    4914:	4620      	mov	r0, r4
    4916:	e8bd 4038 	ldmia.w	sp!, {r3, r4, r5, lr}
    491a:	2100      	movs	r1, #0
    491c:	f7ff bfcd 	b.w	48ba <nrf_gpio_cfg_sense_set>

00004920 <nrfx_gpiote_pin_uninit>:
    4920:	f7fd bf1a 	b.w	2758 <pin_uninit>

00004924 <nrfx_gpiote_trigger_disable>:
    4924:	f7ff bfd8 	b.w	48d8 <pin_trigger_disable>

00004928 <z_impl_k_busy_wait>:
    4928:	b108      	cbz	r0, 492e <z_impl_k_busy_wait+0x6>
    492a:	f7fc bcb3 	b.w	1294 <arch_busy_wait>
    492e:	4770      	bx	lr

00004930 <z_device_state_init>:
    4930:	4770      	bx	lr

00004932 <z_impl_device_is_ready>:
    4932:	b140      	cbz	r0, 4946 <z_impl_device_is_ready+0x14>
    4934:	68c3      	ldr	r3, [r0, #12]
    4936:	7858      	ldrb	r0, [r3, #1]
    4938:	f010 0001 	ands.w	r0, r0, #1
    493c:	bf1e      	ittt	ne
    493e:	7818      	ldrbne	r0, [r3, #0]
    4940:	fab0 f080 	clzne	r0, r0
    4944:	0940      	lsrne	r0, r0, #5
    4946:	4770      	bx	lr

00004948 <arch_system_halt>:
    4948:	f3ef 8311 	mrs	r3, BASEPRI
    494c:	2320      	movs	r3, #32
    494e:	f383 8812 	msr	BASEPRI_MAX, r3
    4952:	f3bf 8f6f 	isb	sy
    4956:	e7fe      	b.n	4956 <arch_system_halt+0xe>

00004958 <k_sys_fatal_error_handler>:
    4958:	b508      	push	{r3, lr}
    495a:	f7ff fff5 	bl	4948 <arch_system_halt>

0000495e <do_device_init>:
    495e:	b510      	push	{r4, lr}
    4960:	e9d0 3400 	ldrd	r3, r4, [r0]
    4964:	b933      	cbnz	r3, 4974 <do_device_init+0x16>
    4966:	2000      	movs	r0, #0
    4968:	68e2      	ldr	r2, [r4, #12]
    496a:	7853      	ldrb	r3, [r2, #1]
    496c:	f043 0301 	orr.w	r3, r3, #1
    4970:	7053      	strb	r3, [r2, #1]
    4972:	bd10      	pop	{r4, pc}
    4974:	4620      	mov	r0, r4
    4976:	4798      	blx	r3
    4978:	2800      	cmp	r0, #0
    497a:	d0f4      	beq.n	4966 <do_device_init+0x8>
    497c:	2800      	cmp	r0, #0
    497e:	bfb8      	it	lt
    4980:	4240      	neglt	r0, r0
    4982:	28ff      	cmp	r0, #255	; 0xff
    4984:	bfa8      	it	ge
    4986:	20ff      	movge	r0, #255	; 0xff
    4988:	68e3      	ldr	r3, [r4, #12]
    498a:	7018      	strb	r0, [r3, #0]
    498c:	e7ec      	b.n	4968 <do_device_init+0xa>

0000498e <z_early_memset>:
    498e:	f000 b8e6 	b.w	4b5e <memset>

00004992 <z_early_memcpy>:
    4992:	f000 b8d7 	b.w	4b44 <memcpy>

00004996 <z_init_static>:
    4996:	4770      	bx	lr

00004998 <idle>:
    4998:	2420      	movs	r4, #32
    499a:	b508      	push	{r3, lr}
    499c:	f3ef 8311 	mrs	r3, BASEPRI
    49a0:	f384 8812 	msr	BASEPRI_MAX, r4
    49a4:	f3bf 8f6f 	isb	sy
    49a8:	f7ff fcce 	bl	4348 <arch_cpu_idle>
    49ac:	e7f6      	b.n	499c <idle+0x4>

000049ae <k_is_in_isr>:
    49ae:	f3ef 8005 	mrs	r0, IPSR
    49b2:	3800      	subs	r0, #0
    49b4:	bf18      	it	ne
    49b6:	2001      	movne	r0, #1
    49b8:	4770      	bx	lr

000049ba <z_impl_k_thread_start>:
    49ba:	f7fe bd3b 	b.w	3434 <z_sched_start>

000049be <sys_dlist_remove>:
    49be:	e9d0 3200 	ldrd	r3, r2, [r0]
    49c2:	6013      	str	r3, [r2, #0]
    49c4:	605a      	str	r2, [r3, #4]
    49c6:	2300      	movs	r3, #0
    49c8:	e9c0 3300 	strd	r3, r3, [r0]
    49cc:	4770      	bx	lr

000049ce <unpend_thread_no_timeout>:
    49ce:	b508      	push	{r3, lr}
    49d0:	f7ff fff5 	bl	49be <sys_dlist_remove>
    49d4:	7b43      	ldrb	r3, [r0, #13]
    49d6:	f023 0302 	bic.w	r3, r3, #2
    49da:	7343      	strb	r3, [r0, #13]
    49dc:	2300      	movs	r3, #0
    49de:	6083      	str	r3, [r0, #8]
    49e0:	bd08      	pop	{r3, pc}

000049e2 <add_to_waitq_locked>:
    49e2:	b538      	push	{r3, r4, r5, lr}
    49e4:	4604      	mov	r4, r0
    49e6:	460d      	mov	r5, r1
    49e8:	f7fe fba6 	bl	3138 <unready_thread>
    49ec:	7b63      	ldrb	r3, [r4, #13]
    49ee:	f043 0302 	orr.w	r3, r3, #2
    49f2:	7363      	strb	r3, [r4, #13]
    49f4:	b1e5      	cbz	r5, 4a30 <add_to_waitq_locked+0x4e>
    49f6:	60a5      	str	r5, [r4, #8]
    49f8:	682b      	ldr	r3, [r5, #0]
    49fa:	429d      	cmp	r5, r3
    49fc:	d109      	bne.n	4a12 <add_to_waitq_locked+0x30>
    49fe:	686b      	ldr	r3, [r5, #4]
    4a00:	e9c4 5300 	strd	r5, r3, [r4]
    4a04:	601c      	str	r4, [r3, #0]
    4a06:	606c      	str	r4, [r5, #4]
    4a08:	e012      	b.n	4a30 <add_to_waitq_locked+0x4e>
    4a0a:	686a      	ldr	r2, [r5, #4]
    4a0c:	429a      	cmp	r2, r3
    4a0e:	d0f6      	beq.n	49fe <add_to_waitq_locked+0x1c>
    4a10:	681b      	ldr	r3, [r3, #0]
    4a12:	2b00      	cmp	r3, #0
    4a14:	d0f3      	beq.n	49fe <add_to_waitq_locked+0x1c>
    4a16:	f994 200e 	ldrsb.w	r2, [r4, #14]
    4a1a:	f993 100e 	ldrsb.w	r1, [r3, #14]
    4a1e:	428a      	cmp	r2, r1
    4a20:	d0f3      	beq.n	4a0a <add_to_waitq_locked+0x28>
    4a22:	4291      	cmp	r1, r2
    4a24:	ddf1      	ble.n	4a0a <add_to_waitq_locked+0x28>
    4a26:	685a      	ldr	r2, [r3, #4]
    4a28:	e9c4 3200 	strd	r3, r2, [r4]
    4a2c:	6014      	str	r4, [r2, #0]
    4a2e:	605c      	str	r4, [r3, #4]
    4a30:	bd38      	pop	{r3, r4, r5, pc}

00004a32 <z_ready_thread>:
    4a32:	b510      	push	{r4, lr}
    4a34:	f3ef 8411 	mrs	r4, BASEPRI
    4a38:	2320      	movs	r3, #32
    4a3a:	f383 8812 	msr	BASEPRI_MAX, r3
    4a3e:	f3bf 8f6f 	isb	sy
    4a42:	f7fe fba3 	bl	318c <ready_thread>
    4a46:	f384 8811 	msr	BASEPRI, r4
    4a4a:	f3bf 8f6f 	isb	sy
    4a4e:	bd10      	pop	{r4, pc}

00004a50 <z_impl_k_thread_suspend>:
    4a50:	b510      	push	{r4, lr}
    4a52:	4604      	mov	r4, r0
    4a54:	3018      	adds	r0, #24
    4a56:	f000 f85c 	bl	4b12 <z_abort_timeout>
    4a5a:	f3ef 8111 	mrs	r1, BASEPRI
    4a5e:	2320      	movs	r3, #32
    4a60:	f383 8812 	msr	BASEPRI_MAX, r3
    4a64:	f3bf 8f6f 	isb	sy
    4a68:	7b62      	ldrb	r2, [r4, #13]
    4a6a:	f012 0210 	ands.w	r2, r2, #16
    4a6e:	d004      	beq.n	4a7a <z_impl_k_thread_suspend+0x2a>
    4a70:	f381 8811 	msr	BASEPRI, r1
    4a74:	f3bf 8f6f 	isb	sy
    4a78:	bd10      	pop	{r4, pc}
    4a7a:	4620      	mov	r0, r4
    4a7c:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    4a80:	f7fe bbca 	b.w	3218 <z_thread_halt>

00004a84 <z_sched_wake_thread>:
    4a84:	b538      	push	{r3, r4, r5, lr}
    4a86:	4604      	mov	r4, r0
    4a88:	f3ef 8511 	mrs	r5, BASEPRI
    4a8c:	2320      	movs	r3, #32
    4a8e:	f383 8812 	msr	BASEPRI_MAX, r3
    4a92:	f3bf 8f6f 	isb	sy
    4a96:	7b43      	ldrb	r3, [r0, #13]
    4a98:	f013 0f28 	tst.w	r3, #40	; 0x28
    4a9c:	d10b      	bne.n	4ab6 <z_sched_wake_thread+0x32>
    4a9e:	6883      	ldr	r3, [r0, #8]
    4aa0:	b10b      	cbz	r3, 4aa6 <z_sched_wake_thread+0x22>
    4aa2:	f7ff ff94 	bl	49ce <unpend_thread_no_timeout>
    4aa6:	7b63      	ldrb	r3, [r4, #13]
    4aa8:	b951      	cbnz	r1, 4ac0 <z_sched_wake_thread+0x3c>
    4aaa:	f003 03fb 	and.w	r3, r3, #251	; 0xfb
    4aae:	4620      	mov	r0, r4
    4ab0:	7363      	strb	r3, [r4, #13]
    4ab2:	f7fe fb6b 	bl	318c <ready_thread>
    4ab6:	f385 8811 	msr	BASEPRI, r5
    4aba:	f3bf 8f6f 	isb	sy
    4abe:	bd38      	pop	{r3, r4, r5, pc}
    4ac0:	f003 03eb 	and.w	r3, r3, #235	; 0xeb
    4ac4:	e7f3      	b.n	4aae <z_sched_wake_thread+0x2a>

00004ac6 <z_thread_timeout>:
    4ac6:	2101      	movs	r1, #1
    4ac8:	3818      	subs	r0, #24
    4aca:	f7ff bfdb 	b.w	4a84 <z_sched_wake_thread>

00004ace <z_thread_abort>:
    4ace:	f3ef 8111 	mrs	r1, BASEPRI
    4ad2:	2220      	movs	r2, #32
    4ad4:	f382 8812 	msr	BASEPRI_MAX, r2
    4ad8:	f3bf 8f6f 	isb	sy
    4adc:	7b02      	ldrb	r2, [r0, #12]
    4ade:	07d2      	lsls	r2, r2, #31
    4ae0:	d50c      	bpl.n	4afc <z_thread_abort+0x2e>
    4ae2:	f381 8811 	msr	BASEPRI, r1
    4ae6:	f3bf 8f6f 	isb	sy
    4aea:	2300      	movs	r3, #0
    4aec:	f383 8811 	msr	BASEPRI, r3
    4af0:	f3bf 8f6f 	isb	sy
    4af4:	2304      	movs	r3, #4
    4af6:	4618      	mov	r0, r3
    4af8:	df02      	svc	2
    4afa:	4770      	bx	lr
    4afc:	7b43      	ldrb	r3, [r0, #13]
    4afe:	071b      	lsls	r3, r3, #28
    4b00:	d504      	bpl.n	4b0c <z_thread_abort+0x3e>
    4b02:	f381 8811 	msr	BASEPRI, r1
    4b06:	f3bf 8f6f 	isb	sy
    4b0a:	4770      	bx	lr
    4b0c:	2201      	movs	r2, #1
    4b0e:	f7fe bb83 	b.w	3218 <z_thread_halt>

00004b12 <z_abort_timeout>:
    4b12:	b510      	push	{r4, lr}
    4b14:	f3ef 8411 	mrs	r4, BASEPRI
    4b18:	2220      	movs	r2, #32
    4b1a:	f382 8812 	msr	BASEPRI_MAX, r2
    4b1e:	f3bf 8f6f 	isb	sy
    4b22:	6803      	ldr	r3, [r0, #0]
    4b24:	b13b      	cbz	r3, 4b36 <z_abort_timeout+0x24>
    4b26:	f7fe fe5f 	bl	37e8 <remove_timeout>
    4b2a:	2000      	movs	r0, #0
    4b2c:	f384 8811 	msr	BASEPRI, r4
    4b30:	f3bf 8f6f 	isb	sy
    4b34:	bd10      	pop	{r4, pc}
    4b36:	f06f 0015 	mvn.w	r0, #21
    4b3a:	e7f7      	b.n	4b2c <z_abort_timeout+0x1a>

00004b3c <sys_clock_tick_get_32>:
    4b3c:	b508      	push	{r3, lr}
    4b3e:	f7fe ff71 	bl	3a24 <sys_clock_tick_get>
    4b42:	bd08      	pop	{r3, pc}

00004b44 <memcpy>:
    4b44:	440a      	add	r2, r1
    4b46:	1e43      	subs	r3, r0, #1
    4b48:	4291      	cmp	r1, r2
    4b4a:	d100      	bne.n	4b4e <memcpy+0xa>
    4b4c:	4770      	bx	lr
    4b4e:	b510      	push	{r4, lr}
    4b50:	f811 4b01 	ldrb.w	r4, [r1], #1
    4b54:	4291      	cmp	r1, r2
    4b56:	f803 4f01 	strb.w	r4, [r3, #1]!
    4b5a:	d1f9      	bne.n	4b50 <memcpy+0xc>
    4b5c:	bd10      	pop	{r4, pc}

00004b5e <memset>:
    4b5e:	4402      	add	r2, r0
    4b60:	4603      	mov	r3, r0
    4b62:	4293      	cmp	r3, r2
    4b64:	d100      	bne.n	4b68 <memset+0xa>
    4b66:	4770      	bx	lr
    4b68:	f803 1b01 	strb.w	r1, [r3], #1
    4b6c:	e7f9      	b.n	4b62 <memset+0x4>

00004b6e <strnlen>:
    4b6e:	4602      	mov	r2, r0
    4b70:	4401      	add	r1, r0
    4b72:	b510      	push	{r4, lr}
    4b74:	428a      	cmp	r2, r1
    4b76:	4613      	mov	r3, r2
    4b78:	d003      	beq.n	4b82 <strnlen+0x14>
    4b7a:	781c      	ldrb	r4, [r3, #0]
    4b7c:	3201      	adds	r2, #1
    4b7e:	2c00      	cmp	r4, #0
    4b80:	d1f8      	bne.n	4b74 <strnlen+0x6>
    4b82:	1a18      	subs	r0, r3, r0
    4b84:	bd10      	pop	{r4, pc}

00004b86 <__ultoa_invert>:
    4b86:	b5f0      	push	{r4, r5, r6, r7, lr}
    4b88:	f1c3 0737 	rsb	r7, r3, #55	; 0x37
    4b8c:	4604      	mov	r4, r0
    4b8e:	f003 031f 	and.w	r3, r3, #31
    4b92:	4610      	mov	r0, r2
    4b94:	b2ff      	uxtb	r7, r7
    4b96:	2b08      	cmp	r3, #8
    4b98:	b2e6      	uxtb	r6, r4
    4b9a:	d032      	beq.n	4c02 <__ultoa_invert+0x7c>
    4b9c:	2b10      	cmp	r3, #16
    4b9e:	d03d      	beq.n	4c1c <__ultoa_invert+0x96>
    4ba0:	0865      	lsrs	r5, r4, #1
    4ba2:	08a4      	lsrs	r4, r4, #2
    4ba4:	ea45 75c1 	orr.w	r5, r5, r1, lsl #31
    4ba8:	ea44 7481 	orr.w	r4, r4, r1, lsl #30
    4bac:	088a      	lsrs	r2, r1, #2
    4bae:	192d      	adds	r5, r5, r4
    4bb0:	eb42 0251 	adc.w	r2, r2, r1, lsr #1
    4bb4:	0929      	lsrs	r1, r5, #4
    4bb6:	ea41 7102 	orr.w	r1, r1, r2, lsl #28
    4bba:	186d      	adds	r5, r5, r1
    4bbc:	eb42 1212 	adc.w	r2, r2, r2, lsr #4
    4bc0:	0a29      	lsrs	r1, r5, #8
    4bc2:	ea41 6102 	orr.w	r1, r1, r2, lsl #24
    4bc6:	186d      	adds	r5, r5, r1
    4bc8:	eb42 2212 	adc.w	r2, r2, r2, lsr #8
    4bcc:	0c29      	lsrs	r1, r5, #16
    4bce:	ea41 4102 	orr.w	r1, r1, r2, lsl #16
    4bd2:	186d      	adds	r5, r5, r1
    4bd4:	eb42 4212 	adc.w	r2, r2, r2, lsr #16
    4bd8:	18ad      	adds	r5, r5, r2
    4bda:	f142 0200 	adc.w	r2, r2, #0
    4bde:	08ec      	lsrs	r4, r5, #3
    4be0:	ea44 7442 	orr.w	r4, r4, r2, lsl #29
    4be4:	08d1      	lsrs	r1, r2, #3
    4be6:	eb04 0284 	add.w	r2, r4, r4, lsl #2
    4bea:	eba6 0542 	sub.w	r5, r6, r2, lsl #1
    4bee:	b2ed      	uxtb	r5, r5
    4bf0:	2d09      	cmp	r5, #9
    4bf2:	d90c      	bls.n	4c0e <__ultoa_invert+0x88>
    4bf4:	3401      	adds	r4, #1
    4bf6:	f1a5 050a 	sub.w	r5, r5, #10
    4bfa:	f141 0100 	adc.w	r1, r1, #0
    4bfe:	b2ed      	uxtb	r5, r5
    4c00:	e012      	b.n	4c28 <__ultoa_invert+0xa2>
    4c02:	08e4      	lsrs	r4, r4, #3
    4c04:	f006 0507 	and.w	r5, r6, #7
    4c08:	ea44 7441 	orr.w	r4, r4, r1, lsl #29
    4c0c:	08c9      	lsrs	r1, r1, #3
    4c0e:	3530      	adds	r5, #48	; 0x30
    4c10:	ea54 0201 	orrs.w	r2, r4, r1
    4c14:	f800 5b01 	strb.w	r5, [r0], #1
    4c18:	d1bd      	bne.n	4b96 <__ultoa_invert+0x10>
    4c1a:	bdf0      	pop	{r4, r5, r6, r7, pc}
    4c1c:	0924      	lsrs	r4, r4, #4
    4c1e:	f006 050f 	and.w	r5, r6, #15
    4c22:	ea44 7401 	orr.w	r4, r4, r1, lsl #28
    4c26:	0909      	lsrs	r1, r1, #4
    4c28:	2d09      	cmp	r5, #9
    4c2a:	bf84      	itt	hi
    4c2c:	19ed      	addhi	r5, r5, r7
    4c2e:	b2ed      	uxtbhi	r5, r5
    4c30:	e7ed      	b.n	4c0e <__ultoa_invert+0x88>
	...

00004c34 <__aeabi_read_tp>:
    4c34:	4801      	ldr	r0, [pc, #4]	; (4c3c <__aeabi_read_tp+0x8>)
    4c36:	6800      	ldr	r0, [r0, #0]
    4c38:	4770      	bx	lr
    4c3a:	0000      	.short	0x0000
    4c3c:	20000278 	.word	0x20000278
