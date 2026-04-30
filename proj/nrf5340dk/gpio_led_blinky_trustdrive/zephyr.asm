
zephyr.elf:     file format elf32-littlearm


Disassembly of section rom_start:

00000000 <_vector_table>:
   0:	38 11 00 20 21 0d 00 00 fd 45 00 00 0d 0d 00 00     8.. !....E......
  10:	0d 0d 00 00 0d 0d 00 00 0d 0d 00 00 0d 0d 00 00     ................
	...
  2c:	2d 0e 00 00 0d 0d 00 00 00 00 00 00 ed 0d 00 00     -...............
  3c:	0d 0d 00 00                                         ....

00000040 <_irq_vector_table>:
  40:	9d 0f 00 00 9d 0f 00 00 9d 0f 00 00 9d 0f 00 00     ................
  50:	9d 0f 00 00 9d 0f 00 00 9d 0f 00 00 9d 0f 00 00     ................
  60:	9d 0f 00 00 9d 0f 00 00 9d 0f 00 00 9d 0f 00 00     ................
  70:	9d 0f 00 00 9d 0f 00 00 9d 0f 00 00 9d 0f 00 00     ................
  80:	9d 0f 00 00 9d 0f 00 00 9d 0f 00 00 9d 0f 00 00     ................
  90:	9d 0f 00 00 9d 0f 00 00 9d 0f 00 00 9d 0f 00 00     ................
  a0:	9d 0f 00 00 9d 0f 00 00 9d 0f 00 00 9d 0f 00 00     ................
  b0:	9d 0f 00 00 9d 0f 00 00 9d 0f 00 00 9d 0f 00 00     ................
  c0:	9d 0f 00 00 9d 0f 00 00 9d 0f 00 00 9d 0f 00 00     ................
  d0:	9d 0f 00 00 9d 0f 00 00 9d 0f 00 00 9d 0f 00 00     ................
  e0:	9d 0f 00 00 9d 0f 00 00 9d 0f 00 00 9d 0f 00 00     ................
  f0:	9d 0f 00 00 9d 0f 00 00 9d 0f 00 00 9d 0f 00 00     ................
 100:	9d 0f 00 00 9d 0f 00 00 9d 0f 00 00 9d 0f 00 00     ................
 110:	9d 0f 00 00 9d 0f 00 00 9d 0f 00 00 9d 0f 00 00     ................
 120:	9d 0f 00 00 9d 0f 00 00 9d 0f 00 00 9d 0f 00 00     ................
 130:	9d 0f 00 00 9d 0f 00 00 9d 0f 00 00 9d 0f 00 00     ................
 140:	9d 0f 00 00 9d 0f 00 00 9d 0f 00 00 9d 0f 00 00     ................
 150:	9d 0f 00 00                                         ....

Disassembly of section text:

00000154 <__aeabi_uldivmod>:
     154:	b953      	cbnz	r3, 16c <__aeabi_uldivmod+0x18>
     156:	b94a      	cbnz	r2, 16c <__aeabi_uldivmod+0x18>
     158:	2900      	cmp	r1, #0
     15a:	bf08      	it	eq
     15c:	2800      	cmpeq	r0, #0
     15e:	bf1c      	itt	ne
     160:	f04f 31ff 	movne.w	r1, #4294967295	; 0xffffffff
     164:	f04f 30ff 	movne.w	r0, #4294967295	; 0xffffffff
     168:	f000 b80c 	b.w	184 <__aeabi_idiv0>
     16c:	f1ad 0c08 	sub.w	ip, sp, #8
     170:	e96d ce04 	strd	ip, lr, [sp, #-16]!
     174:	f000 f808 	bl	188 <__udivmoddi4>
     178:	f8dd e004 	ldr.w	lr, [sp, #4]
     17c:	e9dd 2302 	ldrd	r2, r3, [sp, #8]
     180:	b004      	add	sp, #16
     182:	4770      	bx	lr

00000184 <__aeabi_idiv0>:
     184:	4770      	bx	lr
     186:	bf00      	nop

00000188 <__udivmoddi4>:
     188:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
     18c:	4686      	mov	lr, r0
     18e:	468c      	mov	ip, r1
     190:	4608      	mov	r0, r1
     192:	9e08      	ldr	r6, [sp, #32]
     194:	4615      	mov	r5, r2
     196:	4674      	mov	r4, lr
     198:	4619      	mov	r1, r3
     19a:	2b00      	cmp	r3, #0
     19c:	f040 80c1 	bne.w	322 <CONFIG_SRAM_SIZE+0x162>
     1a0:	4285      	cmp	r5, r0
     1a2:	fab2 f282 	clz	r2, r2
     1a6:	d945      	bls.n	234 <CONFIG_SRAM_SIZE+0x74>
     1a8:	b14a      	cbz	r2, 1be <__udivmoddi4+0x36>
     1aa:	f1c2 0320 	rsb	r3, r2, #32
     1ae:	fa00 fc02 	lsl.w	ip, r0, r2
     1b2:	4095      	lsls	r5, r2
     1b4:	4094      	lsls	r4, r2
     1b6:	fa2e f303 	lsr.w	r3, lr, r3
     1ba:	ea43 0c0c 	orr.w	ip, r3, ip
     1be:	ea4f 4e15 	mov.w	lr, r5, lsr #16
     1c2:	b2a8      	uxth	r0, r5
     1c4:	0c23      	lsrs	r3, r4, #16
     1c6:	fbbc f8fe 	udiv	r8, ip, lr
     1ca:	fb0e cc18 	mls	ip, lr, r8, ip
     1ce:	fb08 f900 	mul.w	r9, r8, r0
     1d2:	ea43 430c 	orr.w	r3, r3, ip, lsl #16
     1d6:	4599      	cmp	r9, r3
     1d8:	d928      	bls.n	22c <CONFIG_SRAM_SIZE+0x6c>
     1da:	18eb      	adds	r3, r5, r3
     1dc:	f108 37ff 	add.w	r7, r8, #4294967295	; 0xffffffff
     1e0:	d204      	bcs.n	1ec <CONFIG_SRAM_SIZE+0x2c>
     1e2:	4599      	cmp	r9, r3
     1e4:	d902      	bls.n	1ec <CONFIG_SRAM_SIZE+0x2c>
     1e6:	f1a8 0702 	sub.w	r7, r8, #2
     1ea:	442b      	add	r3, r5
     1ec:	eba3 0309 	sub.w	r3, r3, r9
     1f0:	b2a4      	uxth	r4, r4
     1f2:	fbb3 fcfe 	udiv	ip, r3, lr
     1f6:	fb0e 331c 	mls	r3, lr, ip, r3
     1fa:	fb0c f000 	mul.w	r0, ip, r0
     1fe:	ea44 4403 	orr.w	r4, r4, r3, lsl #16
     202:	42a0      	cmp	r0, r4
     204:	d914      	bls.n	230 <CONFIG_SRAM_SIZE+0x70>
     206:	192c      	adds	r4, r5, r4
     208:	f10c 33ff 	add.w	r3, ip, #4294967295	; 0xffffffff
     20c:	d204      	bcs.n	218 <CONFIG_SRAM_SIZE+0x58>
     20e:	42a0      	cmp	r0, r4
     210:	d902      	bls.n	218 <CONFIG_SRAM_SIZE+0x58>
     212:	f1ac 0302 	sub.w	r3, ip, #2
     216:	442c      	add	r4, r5
     218:	1a24      	subs	r4, r4, r0
     21a:	ea43 4007 	orr.w	r0, r3, r7, lsl #16
     21e:	b11e      	cbz	r6, 228 <CONFIG_SRAM_SIZE+0x68>
     220:	40d4      	lsrs	r4, r2
     222:	2300      	movs	r3, #0
     224:	6034      	str	r4, [r6, #0]
     226:	6073      	str	r3, [r6, #4]
     228:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
     22c:	4647      	mov	r7, r8
     22e:	e7dd      	b.n	1ec <CONFIG_SRAM_SIZE+0x2c>
     230:	4663      	mov	r3, ip
     232:	e7f1      	b.n	218 <CONFIG_SRAM_SIZE+0x58>
     234:	bb92      	cbnz	r2, 29c <CONFIG_SRAM_SIZE+0xdc>
     236:	1b43      	subs	r3, r0, r5
     238:	2101      	movs	r1, #1
     23a:	ea4f 4e15 	mov.w	lr, r5, lsr #16
     23e:	b2af      	uxth	r7, r5
     240:	0c20      	lsrs	r0, r4, #16
     242:	fbb3 fcfe 	udiv	ip, r3, lr
     246:	fb0e 331c 	mls	r3, lr, ip, r3
     24a:	fb0c f807 	mul.w	r8, ip, r7
     24e:	ea40 4303 	orr.w	r3, r0, r3, lsl #16
     252:	4598      	cmp	r8, r3
     254:	d961      	bls.n	31a <CONFIG_SRAM_SIZE+0x15a>
     256:	18eb      	adds	r3, r5, r3
     258:	f10c 30ff 	add.w	r0, ip, #4294967295	; 0xffffffff
     25c:	d204      	bcs.n	268 <CONFIG_SRAM_SIZE+0xa8>
     25e:	4598      	cmp	r8, r3
     260:	d902      	bls.n	268 <CONFIG_SRAM_SIZE+0xa8>
     262:	f1ac 0002 	sub.w	r0, ip, #2
     266:	442b      	add	r3, r5
     268:	eba3 0308 	sub.w	r3, r3, r8
     26c:	b2a4      	uxth	r4, r4
     26e:	fbb3 fcfe 	udiv	ip, r3, lr
     272:	fb0e 331c 	mls	r3, lr, ip, r3
     276:	fb0c f707 	mul.w	r7, ip, r7
     27a:	ea44 4403 	orr.w	r4, r4, r3, lsl #16
     27e:	42a7      	cmp	r7, r4
     280:	d94d      	bls.n	31e <CONFIG_SRAM_SIZE+0x15e>
     282:	192c      	adds	r4, r5, r4
     284:	f10c 33ff 	add.w	r3, ip, #4294967295	; 0xffffffff
     288:	d204      	bcs.n	294 <CONFIG_SRAM_SIZE+0xd4>
     28a:	42a7      	cmp	r7, r4
     28c:	d902      	bls.n	294 <CONFIG_SRAM_SIZE+0xd4>
     28e:	f1ac 0302 	sub.w	r3, ip, #2
     292:	442c      	add	r4, r5
     294:	1be4      	subs	r4, r4, r7
     296:	ea43 4000 	orr.w	r0, r3, r0, lsl #16
     29a:	e7c0      	b.n	21e <CONFIG_SRAM_SIZE+0x5e>
     29c:	f1c2 0320 	rsb	r3, r2, #32
     2a0:	4095      	lsls	r5, r2
     2a2:	4094      	lsls	r4, r2
     2a4:	fa20 f103 	lsr.w	r1, r0, r3
     2a8:	fa2e f303 	lsr.w	r3, lr, r3
     2ac:	ea4f 4e15 	mov.w	lr, r5, lsr #16
     2b0:	4090      	lsls	r0, r2
     2b2:	b2af      	uxth	r7, r5
     2b4:	4303      	orrs	r3, r0
     2b6:	fbb1 fcfe 	udiv	ip, r1, lr
     2ba:	fb0e 101c 	mls	r0, lr, ip, r1
     2be:	0c19      	lsrs	r1, r3, #16
     2c0:	fb0c f807 	mul.w	r8, ip, r7
     2c4:	ea41 4100 	orr.w	r1, r1, r0, lsl #16
     2c8:	4588      	cmp	r8, r1
     2ca:	d922      	bls.n	312 <CONFIG_SRAM_SIZE+0x152>
     2cc:	1869      	adds	r1, r5, r1
     2ce:	f10c 30ff 	add.w	r0, ip, #4294967295	; 0xffffffff
     2d2:	d204      	bcs.n	2de <CONFIG_SRAM_SIZE+0x11e>
     2d4:	4588      	cmp	r8, r1
     2d6:	d902      	bls.n	2de <CONFIG_SRAM_SIZE+0x11e>
     2d8:	f1ac 0002 	sub.w	r0, ip, #2
     2dc:	4429      	add	r1, r5
     2de:	eba1 0108 	sub.w	r1, r1, r8
     2e2:	b29b      	uxth	r3, r3
     2e4:	fbb1 fcfe 	udiv	ip, r1, lr
     2e8:	fb0e 111c 	mls	r1, lr, ip, r1
     2ec:	fb0c f707 	mul.w	r7, ip, r7
     2f0:	ea43 4301 	orr.w	r3, r3, r1, lsl #16
     2f4:	429f      	cmp	r7, r3
     2f6:	d90e      	bls.n	316 <CONFIG_SRAM_SIZE+0x156>
     2f8:	18eb      	adds	r3, r5, r3
     2fa:	f10c 31ff 	add.w	r1, ip, #4294967295	; 0xffffffff
     2fe:	d204      	bcs.n	30a <CONFIG_SRAM_SIZE+0x14a>
     300:	429f      	cmp	r7, r3
     302:	d902      	bls.n	30a <CONFIG_SRAM_SIZE+0x14a>
     304:	f1ac 0102 	sub.w	r1, ip, #2
     308:	442b      	add	r3, r5
     30a:	1bdb      	subs	r3, r3, r7
     30c:	ea41 4100 	orr.w	r1, r1, r0, lsl #16
     310:	e793      	b.n	23a <CONFIG_SRAM_SIZE+0x7a>
     312:	4660      	mov	r0, ip
     314:	e7e3      	b.n	2de <CONFIG_SRAM_SIZE+0x11e>
     316:	4661      	mov	r1, ip
     318:	e7f7      	b.n	30a <CONFIG_SRAM_SIZE+0x14a>
     31a:	4660      	mov	r0, ip
     31c:	e7a4      	b.n	268 <CONFIG_SRAM_SIZE+0xa8>
     31e:	4663      	mov	r3, ip
     320:	e7b8      	b.n	294 <CONFIG_SRAM_SIZE+0xd4>
     322:	4283      	cmp	r3, r0
     324:	d906      	bls.n	334 <CONFIG_SRAM_SIZE+0x174>
     326:	b916      	cbnz	r6, 32e <CONFIG_SRAM_SIZE+0x16e>
     328:	2100      	movs	r1, #0
     32a:	4608      	mov	r0, r1
     32c:	e77c      	b.n	228 <CONFIG_SRAM_SIZE+0x68>
     32e:	e9c6 e000 	strd	lr, r0, [r6]
     332:	e7f9      	b.n	328 <CONFIG_SRAM_SIZE+0x168>
     334:	fab3 f783 	clz	r7, r3
     338:	b98f      	cbnz	r7, 35e <CONFIG_SRAM_SIZE+0x19e>
     33a:	4283      	cmp	r3, r0
     33c:	d301      	bcc.n	342 <CONFIG_SRAM_SIZE+0x182>
     33e:	4572      	cmp	r2, lr
     340:	d808      	bhi.n	354 <CONFIG_SRAM_SIZE+0x194>
     342:	ebbe 0402 	subs.w	r4, lr, r2
     346:	eb60 0303 	sbc.w	r3, r0, r3
     34a:	2001      	movs	r0, #1
     34c:	469c      	mov	ip, r3
     34e:	b91e      	cbnz	r6, 358 <CONFIG_SRAM_SIZE+0x198>
     350:	2100      	movs	r1, #0
     352:	e769      	b.n	228 <CONFIG_SRAM_SIZE+0x68>
     354:	4638      	mov	r0, r7
     356:	e7fa      	b.n	34e <CONFIG_SRAM_SIZE+0x18e>
     358:	e9c6 4c00 	strd	r4, ip, [r6]
     35c:	e7f8      	b.n	350 <CONFIG_SRAM_SIZE+0x190>
     35e:	f1c7 0c20 	rsb	ip, r7, #32
     362:	40bb      	lsls	r3, r7
     364:	fa0e f507 	lsl.w	r5, lr, r7
     368:	fa22 f40c 	lsr.w	r4, r2, ip
     36c:	fa2e f10c 	lsr.w	r1, lr, ip
     370:	40ba      	lsls	r2, r7
     372:	431c      	orrs	r4, r3
     374:	fa20 f30c 	lsr.w	r3, r0, ip
     378:	40b8      	lsls	r0, r7
     37a:	ea4f 4914 	mov.w	r9, r4, lsr #16
     37e:	4301      	orrs	r1, r0
     380:	fa1f fe84 	uxth.w	lr, r4
     384:	fbb3 f8f9 	udiv	r8, r3, r9
     388:	fb09 3018 	mls	r0, r9, r8, r3
     38c:	0c0b      	lsrs	r3, r1, #16
     38e:	fb08 fa0e 	mul.w	sl, r8, lr
     392:	ea43 4300 	orr.w	r3, r3, r0, lsl #16
     396:	459a      	cmp	sl, r3
     398:	d940      	bls.n	41c <CONFIG_FLASH_SIZE+0x1c>
     39a:	18e3      	adds	r3, r4, r3
     39c:	f108 30ff 	add.w	r0, r8, #4294967295	; 0xffffffff
     3a0:	d204      	bcs.n	3ac <CONFIG_SRAM_SIZE+0x1ec>
     3a2:	459a      	cmp	sl, r3
     3a4:	d902      	bls.n	3ac <CONFIG_SRAM_SIZE+0x1ec>
     3a6:	f1a8 0002 	sub.w	r0, r8, #2
     3aa:	4423      	add	r3, r4
     3ac:	eba3 030a 	sub.w	r3, r3, sl
     3b0:	b289      	uxth	r1, r1
     3b2:	fbb3 f8f9 	udiv	r8, r3, r9
     3b6:	fb09 3318 	mls	r3, r9, r8, r3
     3ba:	fb08 fe0e 	mul.w	lr, r8, lr
     3be:	ea41 4103 	orr.w	r1, r1, r3, lsl #16
     3c2:	458e      	cmp	lr, r1
     3c4:	d92c      	bls.n	420 <CONFIG_FLASH_SIZE+0x20>
     3c6:	1861      	adds	r1, r4, r1
     3c8:	f108 33ff 	add.w	r3, r8, #4294967295	; 0xffffffff
     3cc:	d204      	bcs.n	3d8 <CONFIG_SRAM_SIZE+0x218>
     3ce:	458e      	cmp	lr, r1
     3d0:	d902      	bls.n	3d8 <CONFIG_SRAM_SIZE+0x218>
     3d2:	f1a8 0302 	sub.w	r3, r8, #2
     3d6:	4421      	add	r1, r4
     3d8:	ea43 4000 	orr.w	r0, r3, r0, lsl #16
     3dc:	eba1 010e 	sub.w	r1, r1, lr
     3e0:	fba0 9802 	umull	r9, r8, r0, r2
     3e4:	4541      	cmp	r1, r8
     3e6:	46ce      	mov	lr, r9
     3e8:	4643      	mov	r3, r8
     3ea:	d302      	bcc.n	3f2 <CONFIG_SRAM_SIZE+0x232>
     3ec:	d106      	bne.n	3fc <CONFIG_SRAM_SIZE+0x23c>
     3ee:	454d      	cmp	r5, r9
     3f0:	d204      	bcs.n	3fc <CONFIG_SRAM_SIZE+0x23c>
     3f2:	3801      	subs	r0, #1
     3f4:	ebb9 0e02 	subs.w	lr, r9, r2
     3f8:	eb68 0304 	sbc.w	r3, r8, r4
     3fc:	2e00      	cmp	r6, #0
     3fe:	d0a7      	beq.n	350 <CONFIG_SRAM_SIZE+0x190>
     400:	ebb5 020e 	subs.w	r2, r5, lr
     404:	eb61 0103 	sbc.w	r1, r1, r3
     408:	fa01 fc0c 	lsl.w	ip, r1, ip
     40c:	fa22 f307 	lsr.w	r3, r2, r7
     410:	40f9      	lsrs	r1, r7
     412:	ea4c 0303 	orr.w	r3, ip, r3
     416:	e9c6 3100 	strd	r3, r1, [r6]
     41a:	e799      	b.n	350 <CONFIG_SRAM_SIZE+0x190>
     41c:	4640      	mov	r0, r8
     41e:	e7c5      	b.n	3ac <CONFIG_SRAM_SIZE+0x1ec>
     420:	4643      	mov	r3, r8
     422:	e7d9      	b.n	3d8 <CONFIG_SRAM_SIZE+0x218>

00000424 <init_fun>:
     424:	b570      	push	{r4, r5, r6, lr}
     426:	4c7e      	ldr	r4, [pc, #504]	; (620 <init_fun+0x1fc>)
     428:	487e      	ldr	r0, [pc, #504]	; (624 <init_fun+0x200>)
     42a:	f003 fc8b 	bl	3d44 <puts>
     42e:	f8d4 2100 	ldr.w	r2, [r4, #256]	; 0x100
     432:	497d      	ldr	r1, [pc, #500]	; (628 <init_fun+0x204>)
     434:	487d      	ldr	r0, [pc, #500]	; (62c <init_fun+0x208>)
     436:	f003 fc73 	bl	3d20 <printf>
     43a:	f8d4 2104 	ldr.w	r2, [r4, #260]	; 0x104
     43e:	497c      	ldr	r1, [pc, #496]	; (630 <init_fun+0x20c>)
     440:	487c      	ldr	r0, [pc, #496]	; (634 <init_fun+0x210>)
     442:	f003 fc6d 	bl	3d20 <printf>
     446:	f8d4 2108 	ldr.w	r2, [r4, #264]	; 0x108
     44a:	497b      	ldr	r1, [pc, #492]	; (638 <init_fun+0x214>)
     44c:	487b      	ldr	r0, [pc, #492]	; (63c <init_fun+0x218>)
     44e:	f003 fc67 	bl	3d20 <printf>
     452:	f8d4 2180 	ldr.w	r2, [r4, #384]	; 0x180
     456:	497a      	ldr	r1, [pc, #488]	; (640 <init_fun+0x21c>)
     458:	487a      	ldr	r0, [pc, #488]	; (644 <init_fun+0x220>)
     45a:	f003 fc61 	bl	3d20 <printf>
     45e:	f8d4 2184 	ldr.w	r2, [r4, #388]	; 0x184
     462:	4979      	ldr	r1, [pc, #484]	; (648 <init_fun+0x224>)
     464:	4879      	ldr	r0, [pc, #484]	; (64c <init_fun+0x228>)
     466:	f003 fc5b 	bl	3d20 <printf>
     46a:	f8d4 2188 	ldr.w	r2, [r4, #392]	; 0x188
     46e:	4978      	ldr	r1, [pc, #480]	; (650 <init_fun+0x22c>)
     470:	4878      	ldr	r0, [pc, #480]	; (654 <init_fun+0x230>)
     472:	f003 fc55 	bl	3d20 <printf>
     476:	f8d4 2300 	ldr.w	r2, [r4, #768]	; 0x300
     47a:	4977      	ldr	r1, [pc, #476]	; (658 <init_fun+0x234>)
     47c:	4877      	ldr	r0, [pc, #476]	; (65c <init_fun+0x238>)
     47e:	f003 fc4f 	bl	3d20 <printf>
     482:	f8d4 2304 	ldr.w	r2, [r4, #772]	; 0x304
     486:	4976      	ldr	r1, [pc, #472]	; (660 <init_fun+0x23c>)
     488:	4876      	ldr	r0, [pc, #472]	; (664 <init_fun+0x240>)
     48a:	f003 fc49 	bl	3d20 <printf>
     48e:	f8d4 2308 	ldr.w	r2, [r4, #776]	; 0x308
     492:	4975      	ldr	r1, [pc, #468]	; (668 <init_fun+0x244>)
     494:	4875      	ldr	r0, [pc, #468]	; (66c <init_fun+0x248>)
     496:	f003 fc43 	bl	3d20 <printf>
     49a:	f8d4 2400 	ldr.w	r2, [r4, #1024]	; 0x400
     49e:	4974      	ldr	r1, [pc, #464]	; (670 <init_fun+0x24c>)
     4a0:	4874      	ldr	r0, [pc, #464]	; (674 <init_fun+0x250>)
     4a2:	f003 fc3d 	bl	3d20 <printf>
     4a6:	f8d4 2404 	ldr.w	r2, [r4, #1028]	; 0x404
     4aa:	4973      	ldr	r1, [pc, #460]	; (678 <init_fun+0x254>)
     4ac:	4873      	ldr	r0, [pc, #460]	; (67c <init_fun+0x258>)
     4ae:	f003 fc37 	bl	3d20 <printf>
     4b2:	f8d4 3440 	ldr.w	r3, [r4, #1088]	; 0x440
     4b6:	2100      	movs	r1, #0
     4b8:	4a71      	ldr	r2, [pc, #452]	; (680 <init_fun+0x25c>)
     4ba:	4872      	ldr	r0, [pc, #456]	; (684 <init_fun+0x260>)
     4bc:	f003 fc30 	bl	3d20 <printf>
     4c0:	2311      	movs	r3, #17
     4c2:	f8c4 3440 	str.w	r3, [r4, #1088]	; 0x440
     4c6:	f8d4 3440 	ldr.w	r3, [r4, #1088]	; 0x440
     4ca:	2100      	movs	r1, #0
     4cc:	4a6c      	ldr	r2, [pc, #432]	; (680 <init_fun+0x25c>)
     4ce:	486d      	ldr	r0, [pc, #436]	; (684 <init_fun+0x260>)
     4d0:	f003 fc26 	bl	3d20 <printf>
     4d4:	f8d4 3480 	ldr.w	r3, [r4, #1152]	; 0x480
     4d8:	2100      	movs	r1, #0
     4da:	4a6b      	ldr	r2, [pc, #428]	; (688 <init_fun+0x264>)
     4dc:	486b      	ldr	r0, [pc, #428]	; (68c <init_fun+0x268>)
     4de:	f003 fc1f 	bl	3d20 <printf>
     4e2:	f8d4 3484 	ldr.w	r3, [r4, #1156]	; 0x484
     4e6:	2100      	movs	r1, #0
     4e8:	4a69      	ldr	r2, [pc, #420]	; (690 <init_fun+0x26c>)
     4ea:	486a      	ldr	r0, [pc, #424]	; (694 <init_fun+0x270>)
     4ec:	f003 fc18 	bl	3d20 <printf>
     4f0:	f8d4 34c0 	ldr.w	r3, [r4, #1216]	; 0x4c0
     4f4:	2100      	movs	r1, #0
     4f6:	4a68      	ldr	r2, [pc, #416]	; (698 <init_fun+0x274>)
     4f8:	4868      	ldr	r0, [pc, #416]	; (69c <init_fun+0x278>)
     4fa:	f003 fc11 	bl	3d20 <printf>
     4fe:	f8d4 34c4 	ldr.w	r3, [r4, #1220]	; 0x4c4
     502:	2100      	movs	r1, #0
     504:	4a66      	ldr	r2, [pc, #408]	; (6a0 <init_fun+0x27c>)
     506:	4867      	ldr	r0, [pc, #412]	; (6a4 <init_fun+0x280>)
     508:	f003 fc0a 	bl	3d20 <printf>
     50c:	f8d4 3500 	ldr.w	r3, [r4, #1280]	; 0x500
     510:	2100      	movs	r1, #0
     512:	4a65      	ldr	r2, [pc, #404]	; (6a8 <init_fun+0x284>)
     514:	4865      	ldr	r0, [pc, #404]	; (6ac <init_fun+0x288>)
     516:	f003 fc03 	bl	3d20 <printf>
     51a:	f8d4 3508 	ldr.w	r3, [r4, #1288]	; 0x508
     51e:	2101      	movs	r1, #1
     520:	4a63      	ldr	r2, [pc, #396]	; (6b0 <init_fun+0x28c>)
     522:	4862      	ldr	r0, [pc, #392]	; (6ac <init_fun+0x288>)
     524:	f003 fbfc 	bl	3d20 <printf>
     528:	f8d4 3504 	ldr.w	r3, [r4, #1284]	; 0x504
     52c:	2100      	movs	r1, #0
     52e:	4a61      	ldr	r2, [pc, #388]	; (6b4 <init_fun+0x290>)
     530:	4861      	ldr	r0, [pc, #388]	; (6b8 <init_fun+0x294>)
     532:	f003 fbf5 	bl	3d20 <printf>
     536:	f8d4 350c 	ldr.w	r3, [r4, #1292]	; 0x50c
     53a:	2101      	movs	r1, #1
     53c:	4a5f      	ldr	r2, [pc, #380]	; (6bc <init_fun+0x298>)
     53e:	485e      	ldr	r0, [pc, #376]	; (6b8 <init_fun+0x294>)
     540:	f003 fbee 	bl	3d20 <printf>
     544:	f8d4 3540 	ldr.w	r3, [r4, #1344]	; 0x540
     548:	2100      	movs	r1, #0
     54a:	4a5d      	ldr	r2, [pc, #372]	; (6c0 <init_fun+0x29c>)
     54c:	485d      	ldr	r0, [pc, #372]	; (6c4 <init_fun+0x2a0>)
     54e:	f003 fbe7 	bl	3d20 <printf>
     552:	f8d4 3548 	ldr.w	r3, [r4, #1352]	; 0x548
     556:	2101      	movs	r1, #1
     558:	4a5b      	ldr	r2, [pc, #364]	; (6c8 <init_fun+0x2a4>)
     55a:	485a      	ldr	r0, [pc, #360]	; (6c4 <init_fun+0x2a0>)
     55c:	f003 fbe0 	bl	3d20 <printf>
     560:	f8d4 3544 	ldr.w	r3, [r4, #1348]	; 0x544
     564:	2100      	movs	r1, #0
     566:	4a59      	ldr	r2, [pc, #356]	; (6cc <init_fun+0x2a8>)
     568:	4859      	ldr	r0, [pc, #356]	; (6d0 <init_fun+0x2ac>)
     56a:	f003 fbd9 	bl	3d20 <printf>
     56e:	f8d4 354c 	ldr.w	r3, [r4, #1356]	; 0x54c
     572:	2101      	movs	r1, #1
     574:	4a57      	ldr	r2, [pc, #348]	; (6d4 <init_fun+0x2b0>)
     576:	4856      	ldr	r0, [pc, #344]	; (6d0 <init_fun+0x2ac>)
     578:	f003 fbd2 	bl	3d20 <printf>
     57c:	2400      	movs	r4, #0
     57e:	4d56      	ldr	r5, [pc, #344]	; (6d8 <init_fun+0x2b4>)
     580:	00a2      	lsls	r2, r4, #2
     582:	f102 42a0 	add.w	r2, r2, #1342177280	; 0x50000000
     586:	f502 5258 	add.w	r2, r2, #13824	; 0x3600
     58a:	4621      	mov	r1, r4
     58c:	4628      	mov	r0, r5
     58e:	6813      	ldr	r3, [r2, #0]
     590:	3401      	adds	r4, #1
     592:	f003 fbc5 	bl	3d20 <printf>
     596:	2c40      	cmp	r4, #64	; 0x40
     598:	d1f2      	bne.n	580 <init_fun+0x15c>
     59a:	2400      	movs	r4, #0
     59c:	4d4f      	ldr	r5, [pc, #316]	; (6dc <init_fun+0x2b8>)
     59e:	00a2      	lsls	r2, r4, #2
     5a0:	f102 42a0 	add.w	r2, r2, #1342177280	; 0x50000000
     5a4:	f502 525c 	add.w	r2, r2, #14080	; 0x3700
     5a8:	4621      	mov	r1, r4
     5aa:	4628      	mov	r0, r5
     5ac:	6813      	ldr	r3, [r2, #0]
     5ae:	3401      	adds	r4, #1
     5b0:	f003 fbb6 	bl	3d20 <printf>
     5b4:	2c40      	cmp	r4, #64	; 0x40
     5b6:	d1f2      	bne.n	59e <init_fun+0x17a>
     5b8:	2500      	movs	r5, #0
     5ba:	4e49      	ldr	r6, [pc, #292]	; (6e0 <init_fun+0x2bc>)
     5bc:	00ac      	lsls	r4, r5, #2
     5be:	f104 44a0 	add.w	r4, r4, #1342177280	; 0x50000000
     5c2:	f504 5460 	add.w	r4, r4, #14336	; 0x3800
     5c6:	4622      	mov	r2, r4
     5c8:	4629      	mov	r1, r5
     5ca:	6823      	ldr	r3, [r4, #0]
     5cc:	4844      	ldr	r0, [pc, #272]	; (6e0 <init_fun+0x2bc>)
     5ce:	f003 fba7 	bl	3d20 <printf>
     5d2:	2d0b      	cmp	r5, #11
     5d4:	d10b      	bne.n	5ee <init_fun+0x1ca>
     5d6:	6823      	ldr	r3, [r4, #0]
     5d8:	4629      	mov	r1, r5
     5da:	f043 0330 	orr.w	r3, r3, #48	; 0x30
     5de:	6023      	str	r3, [r4, #0]
     5e0:	4622      	mov	r2, r4
     5e2:	4630      	mov	r0, r6
     5e4:	6823      	ldr	r3, [r4, #0]
     5e6:	f003 fb9b 	bl	3d20 <printf>
     5ea:	250c      	movs	r5, #12
     5ec:	e7e6      	b.n	5bc <init_fun+0x198>
     5ee:	3501      	adds	r5, #1
     5f0:	2dff      	cmp	r5, #255	; 0xff
     5f2:	d1e3      	bne.n	5bc <init_fun+0x198>
     5f4:	4c0a      	ldr	r4, [pc, #40]	; (620 <init_fun+0x1fc>)
     5f6:	483b      	ldr	r0, [pc, #236]	; (6e4 <init_fun+0x2c0>)
     5f8:	f003 fba4 	bl	3d44 <puts>
     5fc:	f8d4 1440 	ldr.w	r1, [r4, #1088]	; 0x440
     600:	4839      	ldr	r0, [pc, #228]	; (6e8 <init_fun+0x2c4>)
     602:	f003 fb8d 	bl	3d20 <printf>
     606:	f8d4 1440 	ldr.w	r1, [r4, #1088]	; 0x440
     60a:	4838      	ldr	r0, [pc, #224]	; (6ec <init_fun+0x2c8>)
     60c:	f003 fb88 	bl	3d20 <printf>
     610:	4837      	ldr	r0, [pc, #220]	; (6f0 <init_fun+0x2cc>)
     612:	f003 fb97 	bl	3d44 <puts>
     616:	f241 3088 	movw	r0, #5000	; 0x1388
     61a:	f003 fe0e 	bl	423a <k_msleep.isra.0>
     61e:	bd70      	pop	{r4, r5, r6, pc}
     620:	50003000 	.word	0x50003000
     624:	00005344 	.word	0x00005344
     628:	50003100 	.word	0x50003100
     62c:	00005358 	.word	0x00005358
     630:	50003104 	.word	0x50003104
     634:	00005377 	.word	0x00005377
     638:	50003108 	.word	0x50003108
     63c:	00005398 	.word	0x00005398
     640:	50003180 	.word	0x50003180
     644:	000053ba 	.word	0x000053ba
     648:	50003184 	.word	0x50003184
     64c:	000053da 	.word	0x000053da
     650:	50003188 	.word	0x50003188
     654:	000053fc 	.word	0x000053fc
     658:	50003300 	.word	0x50003300
     65c:	0000541f 	.word	0x0000541f
     660:	50003304 	.word	0x50003304
     664:	00005433 	.word	0x00005433
     668:	50003308 	.word	0x50003308
     66c:	0000544a 	.word	0x0000544a
     670:	50003400 	.word	0x50003400
     674:	00005461 	.word	0x00005461
     678:	50003404 	.word	0x50003404
     67c:	00005473 	.word	0x00005473
     680:	50003440 	.word	0x50003440
     684:	00005489 	.word	0x00005489
     688:	50003480 	.word	0x50003480
     68c:	000054aa 	.word	0x000054aa
     690:	50003484 	.word	0x50003484
     694:	000054c6 	.word	0x000054c6
     698:	500034c0 	.word	0x500034c0
     69c:	000054e2 	.word	0x000054e2
     6a0:	500034c4 	.word	0x500034c4
     6a4:	00005502 	.word	0x00005502
     6a8:	50003500 	.word	0x50003500
     6ac:	00005522 	.word	0x00005522
     6b0:	50003508 	.word	0x50003508
     6b4:	50003504 	.word	0x50003504
     6b8:	00005542 	.word	0x00005542
     6bc:	5000350c 	.word	0x5000350c
     6c0:	50003540 	.word	0x50003540
     6c4:	00005562 	.word	0x00005562
     6c8:	50003548 	.word	0x50003548
     6cc:	50003544 	.word	0x50003544
     6d0:	00005580 	.word	0x00005580
     6d4:	5000354c 	.word	0x5000354c
     6d8:	0000559e 	.word	0x0000559e
     6dc:	000055c1 	.word	0x000055c1
     6e0:	000055e2 	.word	0x000055e2
     6e4:	00005602 	.word	0x00005602
     6e8:	0000561c 	.word	0x0000561c
     6ec:	0000555b 	.word	0x0000555b
     6f0:	00005622 	.word	0x00005622

000006f4 <auxiliary_function>:
     6f4:	4a04      	ldr	r2, [pc, #16]	; (708 <auxiliary_function+0x14>)
     6f6:	e9d2 3100 	ldrd	r3, r1, [r2]
     6fa:	3301      	adds	r3, #1
     6fc:	f141 0100 	adc.w	r1, r1, #0
     700:	e9c2 3100 	strd	r3, r1, [r2]
     704:	4770      	bx	lr
     706:	bf00      	nop
     708:	200000b0 	.word	0x200000b0

0000070c <main>:
     70c:	b570      	push	{r4, r5, r6, lr}
     70e:	4c17      	ldr	r4, [pc, #92]	; (76c <main+0x60>)
     710:	4620      	mov	r0, r4
     712:	f004 fa7e 	bl	4c12 <z_impl_device_is_ready>
     716:	b330      	cbz	r0, 766 <main+0x5a>
     718:	f7ff fe84 	bl	424 <init_fun>
     71c:	f241 3088 	movw	r0, #5000	; 0x1388
     720:	f003 fd8b 	bl	423a <k_msleep.isra.0>
     724:	f7ff ffe6 	bl	6f4 <auxiliary_function>
     728:	6922      	ldr	r2, [r4, #16]
     72a:	68a6      	ldr	r6, [r4, #8]
     72c:	6813      	ldr	r3, [r2, #0]
     72e:	211c      	movs	r1, #28
     730:	f043 5380 	orr.w	r3, r3, #268435456	; 0x10000000
     734:	6013      	str	r3, [r2, #0]
     736:	4620      	mov	r0, r4
     738:	6833      	ldr	r3, [r6, #0]
     73a:	4a0d      	ldr	r2, [pc, #52]	; (770 <main+0x64>)
     73c:	4798      	blx	r3
     73e:	2800      	cmp	r0, #0
     740:	db11      	blt.n	766 <main+0x5a>
     742:	f7ff ffd7 	bl	6f4 <auxiliary_function>
     746:	250a      	movs	r5, #10
     748:	f04f 5180 	mov.w	r1, #268435456	; 0x10000000
     74c:	4620      	mov	r0, r4
     74e:	6973      	ldr	r3, [r6, #20]
     750:	4798      	blx	r3
     752:	2800      	cmp	r0, #0
     754:	db07      	blt.n	766 <main+0x5a>
     756:	f44f 70fa 	mov.w	r0, #500	; 0x1f4
     75a:	f003 fd6e 	bl	423a <k_msleep.isra.0>
     75e:	3d01      	subs	r5, #1
     760:	d1f2      	bne.n	748 <main+0x3c>
     762:	f7ff ffc7 	bl	6f4 <auxiliary_function>
     766:	2000      	movs	r0, #0
     768:	bd70      	pop	{r4, r5, r6, pc}
     76a:	bf00      	nop
     76c:	00004fa0 	.word	0x00004fa0
     770:	00060001 	.word	0x00060001

00000774 <char_out>:
     774:	4b01      	ldr	r3, [pc, #4]	; (77c <char_out+0x8>)
     776:	681b      	ldr	r3, [r3, #0]
     778:	4718      	bx	r3
     77a:	bf00      	nop
     77c:	20000000 	.word	0x20000000

00000780 <__printk_hook_install>:
     780:	4b01      	ldr	r3, [pc, #4]	; (788 <__printk_hook_install+0x8>)
     782:	6018      	str	r0, [r3, #0]
     784:	4770      	bx	lr
     786:	bf00      	nop
     788:	20000000 	.word	0x20000000

0000078c <vprintk>:
     78c:	b530      	push	{r4, r5, lr}
     78e:	b085      	sub	sp, #20
     790:	4604      	mov	r4, r0
     792:	460d      	mov	r5, r1
     794:	2210      	movs	r2, #16
     796:	2100      	movs	r1, #0
     798:	4668      	mov	r0, sp
     79a:	f004 fb50 	bl	4e3e <memset>
     79e:	2302      	movs	r3, #2
     7a0:	f88d 3002 	strb.w	r3, [sp, #2]
     7a4:	4b04      	ldr	r3, [pc, #16]	; (7b8 <vprintk+0x2c>)
     7a6:	462a      	mov	r2, r5
     7a8:	4621      	mov	r1, r4
     7aa:	4668      	mov	r0, sp
     7ac:	9301      	str	r3, [sp, #4]
     7ae:	f003 fae9 	bl	3d84 <__l_vfprintf>
     7b2:	b005      	add	sp, #20
     7b4:	bd30      	pop	{r4, r5, pc}
     7b6:	bf00      	nop
     7b8:	00000775 	.word	0x00000775

000007bc <z_thread_entry>:
     7bc:	b580      	push	{r7, lr}
     7be:	4605      	mov	r5, r0
     7c0:	460e      	mov	r6, r1
     7c2:	4617      	mov	r7, r2
     7c4:	4698      	mov	r8, r3
     7c6:	f003 f8bf 	bl	3948 <z_impl_k_sched_current_thread_query>
     7ca:	4603      	mov	r3, r0
     7cc:	f004 fba2 	bl	4f14 <__aeabi_read_tp>
     7d0:	4604      	mov	r4, r0
     7d2:	f8df 9018 	ldr.w	r9, [pc, #24]	; 7ec <z_thread_entry+0x30>
     7d6:	4642      	mov	r2, r8
     7d8:	f849 3000 	str.w	r3, [r9, r0]
     7dc:	4639      	mov	r1, r7
     7de:	4630      	mov	r0, r6
     7e0:	47a8      	blx	r5
     7e2:	f854 0009 	ldr.w	r0, [r4, r9]
     7e6:	f000 fab3 	bl	d50 <z_impl_k_thread_abort>
     7ea:	bf00      	nop
     7ec:	00000008 	.word	0x00000008

000007f0 <process_event>:
     7f0:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
     7f4:	8b05      	ldrh	r5, [r0, #24]
     7f6:	4604      	mov	r4, r0
     7f8:	0728      	lsls	r0, r5, #28
     7fa:	4690      	mov	r8, r2
     7fc:	d411      	bmi.n	822 <CONFIG_ISR_STACK_SIZE+0x22>
     7fe:	2902      	cmp	r1, #2
     800:	f005 0507 	and.w	r5, r5, #7
     804:	f040 80cc 	bne.w	9a0 <CONFIG_ISR_STACK_SIZE+0x1a0>
     808:	4620      	mov	r0, r4
     80a:	f003 fe15 	bl	4438 <process_recheck>
     80e:	b178      	cbz	r0, 830 <CONFIG_ISR_STACK_SIZE+0x30>
     810:	3801      	subs	r0, #1
     812:	8b21      	ldrh	r1, [r4, #24]
     814:	2804      	cmp	r0, #4
     816:	d811      	bhi.n	83c <CONFIG_ISR_STACK_SIZE+0x3c>
     818:	e8df f000 	tbb	[pc, r0]
     81c:	856d10c2 	.word	0x856d10c2
     820:	95          	.byte	0x95
     821:	00          	.byte	0x00
     822:	2901      	cmp	r1, #1
     824:	bf0c      	ite	eq
     826:	f045 0510 	orreq.w	r5, r5, #16
     82a:	f045 0520 	orrne.w	r5, r5, #32
     82e:	8325      	strh	r5, [r4, #24]
     830:	f388 8811 	msr	BASEPRI, r8
     834:	f3bf 8f6f 	isb	sy
     838:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
     83c:	f001 0a07 	and.w	sl, r1, #7
     840:	45aa      	cmp	sl, r5
     842:	f000 80a5 	beq.w	990 <CONFIG_ISR_STACK_SIZE+0x190>
     846:	2700      	movs	r7, #0
     848:	46b9      	mov	r9, r7
     84a:	463e      	mov	r6, r7
     84c:	68a3      	ldr	r3, [r4, #8]
     84e:	2b00      	cmp	r3, #0
     850:	f000 80bc 	beq.w	9cc <CONFIG_ISR_STACK_SIZE+0x1cc>
     854:	f041 0108 	orr.w	r1, r1, #8
     858:	8321      	strh	r1, [r4, #24]
     85a:	f388 8811 	msr	BASEPRI, r8
     85e:	f3bf 8f6f 	isb	sy
     862:	68a1      	ldr	r1, [r4, #8]
     864:	2900      	cmp	r1, #0
     866:	f000 80ba 	beq.w	9de <CONFIG_ISR_STACK_SIZE+0x1de>
     86a:	680d      	ldr	r5, [r1, #0]
     86c:	2900      	cmp	r1, #0
     86e:	f000 80b6 	beq.w	9de <CONFIG_ISR_STACK_SIZE+0x1de>
     872:	4633      	mov	r3, r6
     874:	4652      	mov	r2, sl
     876:	4620      	mov	r0, r4
     878:	f8d1 8004 	ldr.w	r8, [r1, #4]
     87c:	47c0      	blx	r8
     87e:	2d00      	cmp	r5, #0
     880:	d076      	beq.n	970 <CONFIG_ISR_STACK_SIZE+0x170>
     882:	682b      	ldr	r3, [r5, #0]
     884:	4629      	mov	r1, r5
     886:	461d      	mov	r5, r3
     888:	e7f0      	b.n	86c <CONFIG_ISR_STACK_SIZE+0x6c>
     88a:	f001 0307 	and.w	r3, r1, #7
     88e:	1f5a      	subs	r2, r3, #5
     890:	2a01      	cmp	r2, #1
     892:	d81b      	bhi.n	8cc <CONFIG_ISR_STACK_SIZE+0xcc>
     894:	2200      	movs	r2, #0
     896:	f021 0107 	bic.w	r1, r1, #7
     89a:	2b06      	cmp	r3, #6
     89c:	6827      	ldr	r7, [r4, #0]
     89e:	b289      	uxth	r1, r1
     8a0:	e9c4 2200 	strd	r2, r2, [r4]
     8a4:	d109      	bne.n	8ba <CONFIG_ISR_STACK_SIZE+0xba>
     8a6:	463b      	mov	r3, r7
     8a8:	e003      	b.n	8b2 <CONFIG_ISR_STACK_SIZE+0xb2>
     8aa:	8b62      	ldrh	r2, [r4, #26]
     8ac:	3201      	adds	r2, #1
     8ae:	8362      	strh	r2, [r4, #26]
     8b0:	681b      	ldr	r3, [r3, #0]
     8b2:	2b00      	cmp	r3, #0
     8b4:	d1f9      	bne.n	8aa <CONFIG_ISR_STACK_SIZE+0xaa>
     8b6:	f041 0102 	orr.w	r1, r1, #2
     8ba:	4620      	mov	r0, r4
     8bc:	8321      	strh	r1, [r4, #24]
     8be:	f003 fdbb 	bl	4438 <process_recheck>
     8c2:	2800      	cmp	r0, #0
     8c4:	d07a      	beq.n	9bc <CONFIG_ISR_STACK_SIZE+0x1bc>
     8c6:	f041 0120 	orr.w	r1, r1, #32
     8ca:	e076      	b.n	9ba <CONFIG_ISR_STACK_SIZE+0x1ba>
     8cc:	2b04      	cmp	r3, #4
     8ce:	d10a      	bne.n	8e6 <CONFIG_ISR_STACK_SIZE+0xe6>
     8d0:	f021 0107 	bic.w	r1, r1, #7
     8d4:	b289      	uxth	r1, r1
     8d6:	4620      	mov	r0, r4
     8d8:	8321      	strh	r1, [r4, #24]
     8da:	f003 fdad 	bl	4438 <process_recheck>
     8de:	b110      	cbz	r0, 8e6 <CONFIG_ISR_STACK_SIZE+0xe6>
     8e0:	f041 0120 	orr.w	r1, r1, #32
     8e4:	8321      	strh	r1, [r4, #24]
     8e6:	8b21      	ldrh	r1, [r4, #24]
     8e8:	f001 0a07 	and.w	sl, r1, #7
     8ec:	45aa      	cmp	sl, r5
     8ee:	d04f      	beq.n	990 <CONFIG_ISR_STACK_SIZE+0x190>
     8f0:	2700      	movs	r7, #0
     8f2:	46b9      	mov	r9, r7
     8f4:	e7aa      	b.n	84c <CONFIG_ISR_STACK_SIZE+0x4c>
     8f6:	6923      	ldr	r3, [r4, #16]
     8f8:	f021 0107 	bic.w	r1, r1, #7
     8fc:	f041 0106 	orr.w	r1, r1, #6
     900:	2d06      	cmp	r5, #6
     902:	f8d3 9000 	ldr.w	r9, [r3]
     906:	8321      	strh	r1, [r4, #24]
     908:	d12d      	bne.n	966 <CONFIG_ISR_STACK_SIZE+0x166>
     90a:	f1b9 0f00 	cmp.w	r9, #0
     90e:	d03f      	beq.n	990 <CONFIG_ISR_STACK_SIZE+0x190>
     910:	f041 0108 	orr.w	r1, r1, #8
     914:	8321      	strh	r1, [r4, #24]
     916:	f388 8811 	msr	BASEPRI, r8
     91a:	f3bf 8f6f 	isb	sy
     91e:	4620      	mov	r0, r4
     920:	4939      	ldr	r1, [pc, #228]	; (a08 <CONFIG_ISR_STACK_SIZE+0x208>)
     922:	47c8      	blx	r9
     924:	e029      	b.n	97a <CONFIG_ISR_STACK_SIZE+0x17a>
     926:	f021 0107 	bic.w	r1, r1, #7
     92a:	6923      	ldr	r3, [r4, #16]
     92c:	f041 0104 	orr.w	r1, r1, #4
     930:	b289      	uxth	r1, r1
     932:	2d04      	cmp	r5, #4
     934:	f8d3 9004 	ldr.w	r9, [r3, #4]
     938:	8321      	strh	r1, [r4, #24]
     93a:	d0e6      	beq.n	90a <CONFIG_ISR_STACK_SIZE+0x10a>
     93c:	2700      	movs	r7, #0
     93e:	f04f 0a04 	mov.w	sl, #4
     942:	463e      	mov	r6, r7
     944:	e782      	b.n	84c <CONFIG_ISR_STACK_SIZE+0x4c>
     946:	f021 0107 	bic.w	r1, r1, #7
     94a:	6923      	ldr	r3, [r4, #16]
     94c:	f041 0105 	orr.w	r1, r1, #5
     950:	b289      	uxth	r1, r1
     952:	2d05      	cmp	r5, #5
     954:	f8d3 9008 	ldr.w	r9, [r3, #8]
     958:	8321      	strh	r1, [r4, #24]
     95a:	d0d6      	beq.n	90a <CONFIG_ISR_STACK_SIZE+0x10a>
     95c:	2700      	movs	r7, #0
     95e:	f04f 0a05 	mov.w	sl, #5
     962:	463e      	mov	r6, r7
     964:	e772      	b.n	84c <CONFIG_ISR_STACK_SIZE+0x4c>
     966:	2700      	movs	r7, #0
     968:	f04f 0a06 	mov.w	sl, #6
     96c:	463e      	mov	r6, r7
     96e:	e76d      	b.n	84c <CONFIG_ISR_STACK_SIZE+0x4c>
     970:	462b      	mov	r3, r5
     972:	e787      	b.n	884 <CONFIG_ISR_STACK_SIZE+0x84>
     974:	f1b9 0f00 	cmp.w	r9, #0
     978:	d1d1      	bne.n	91e <CONFIG_ISR_STACK_SIZE+0x11e>
     97a:	f3ef 8811 	mrs	r8, BASEPRI
     97e:	2320      	movs	r3, #32
     980:	f383 8812 	msr	BASEPRI_MAX, r3
     984:	f3bf 8f6f 	isb	sy
     988:	8b23      	ldrh	r3, [r4, #24]
     98a:	f023 0308 	bic.w	r3, r3, #8
     98e:	8323      	strh	r3, [r4, #24]
     990:	8b25      	ldrh	r5, [r4, #24]
     992:	06ea      	lsls	r2, r5, #27
     994:	d52e      	bpl.n	9f4 <CONFIG_ISR_STACK_SIZE+0x1f4>
     996:	f025 0310 	bic.w	r3, r5, #16
     99a:	8323      	strh	r3, [r4, #24]
     99c:	f005 0507 	and.w	r5, r5, #7
     9a0:	6966      	ldr	r6, [r4, #20]
     9a2:	8b21      	ldrh	r1, [r4, #24]
     9a4:	2e00      	cmp	r6, #0
     9a6:	f6bf af70 	bge.w	88a <CONFIG_ISR_STACK_SIZE+0x8a>
     9aa:	2300      	movs	r3, #0
     9ac:	6827      	ldr	r7, [r4, #0]
     9ae:	e9c4 3300 	strd	r3, r3, [r4]
     9b2:	f021 0107 	bic.w	r1, r1, #7
     9b6:	f041 0101 	orr.w	r1, r1, #1
     9ba:	8321      	strh	r1, [r4, #24]
     9bc:	8b21      	ldrh	r1, [r4, #24]
     9be:	f04f 0900 	mov.w	r9, #0
     9c2:	f001 0a07 	and.w	sl, r1, #7
     9c6:	45aa      	cmp	sl, r5
     9c8:	f47f af40 	bne.w	84c <CONFIG_ISR_STACK_SIZE+0x4c>
     9cc:	2f00      	cmp	r7, #0
     9ce:	d09c      	beq.n	90a <CONFIG_ISR_STACK_SIZE+0x10a>
     9d0:	f041 0108 	orr.w	r1, r1, #8
     9d4:	8321      	strh	r1, [r4, #24]
     9d6:	f388 8811 	msr	BASEPRI, r8
     9da:	f3bf 8f6f 	isb	sy
     9de:	2f00      	cmp	r7, #0
     9e0:	d0c8      	beq.n	974 <CONFIG_ISR_STACK_SIZE+0x174>
     9e2:	683d      	ldr	r5, [r7, #0]
     9e4:	4639      	mov	r1, r7
     9e6:	4633      	mov	r3, r6
     9e8:	4652      	mov	r2, sl
     9ea:	4620      	mov	r0, r4
     9ec:	f003 fd50 	bl	4490 <notify_one>
     9f0:	462f      	mov	r7, r5
     9f2:	e7f4      	b.n	9de <CONFIG_ISR_STACK_SIZE+0x1de>
     9f4:	06ab      	lsls	r3, r5, #26
     9f6:	f57f af1b 	bpl.w	830 <CONFIG_ISR_STACK_SIZE+0x30>
     9fa:	f025 0320 	bic.w	r3, r5, #32
     9fe:	8323      	strh	r3, [r4, #24]
     a00:	f005 0507 	and.w	r5, r5, #7
     a04:	e700      	b.n	808 <CONFIG_ISR_STACK_SIZE+0x8>
     a06:	bf00      	nop
     a08:	000044bd 	.word	0x000044bd

00000a0c <mem_attr_get_regions>:
     a0c:	4b01      	ldr	r3, [pc, #4]	; (a14 <mem_attr_get_regions+0x8>)
     a0e:	6003      	str	r3, [r0, #0]
     a10:	2000      	movs	r0, #0
     a12:	4770      	bx	lr
     a14:	000051f8 	.word	0x000051f8

00000a18 <z_SysNmiOnReset>:
     a18:	bf30      	wfi
     a1a:	f7ff bffd 	b.w	a18 <z_SysNmiOnReset>
     a1e:	bf00      	nop

00000a20 <arch_tls_stack_setup>:
     a20:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
     a24:	4605      	mov	r5, r0
     a26:	4e0b      	ldr	r6, [pc, #44]	; (a54 <arch_tls_stack_setup+0x34>)
     a28:	f8df 802c 	ldr.w	r8, [pc, #44]	; a58 <arch_tls_stack_setup+0x38>
     a2c:	4632      	mov	r2, r6
     a2e:	eb06 0708 	add.w	r7, r6, r8
     a32:	1bcc      	subs	r4, r1, r7
     a34:	4620      	mov	r0, r4
     a36:	4909      	ldr	r1, [pc, #36]	; (a5c <arch_tls_stack_setup+0x3c>)
     a38:	f004 f9f4 	bl	4e24 <memcpy>
     a3c:	19a0      	adds	r0, r4, r6
     a3e:	4642      	mov	r2, r8
     a40:	2100      	movs	r1, #0
     a42:	3c08      	subs	r4, #8
     a44:	f004 f9fb 	bl	4e3e <memset>
     a48:	672c      	str	r4, [r5, #112]	; 0x70
     a4a:	f107 0008 	add.w	r0, r7, #8
     a4e:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
     a52:	bf00      	nop
     a54:	00000000 	.word	0x00000000
     a58:	00000004 	.word	0x00000004
     a5c:	000051f0 	.word	0x000051f0

00000a60 <z_arm_exc_exit>:
     a60:	4a07      	ldr	r2, [pc, #28]	; (a80 <z_arm_exc_exit+0x20>)
     a62:	6893      	ldr	r3, [r2, #8]
     a64:	f993 100e 	ldrsb.w	r1, [r3, #14]
     a68:	2900      	cmp	r1, #0
     a6a:	db07      	blt.n	a7c <z_arm_exc_exit+0x1c>
     a6c:	6952      	ldr	r2, [r2, #20]
     a6e:	4293      	cmp	r3, r2
     a70:	bf1f      	itttt	ne
     a72:	4a04      	ldrne	r2, [pc, #16]	; (a84 <z_arm_exc_exit+0x24>)
     a74:	6853      	ldrne	r3, [r2, #4]
     a76:	f043 5380 	orrne.w	r3, r3, #268435456	; 0x10000000
     a7a:	6053      	strne	r3, [r2, #4]
     a7c:	4770      	bx	lr
     a7e:	bf00      	nop
     a80:	200003c0 	.word	0x200003c0
     a84:	e000ed00 	.word	0xe000ed00

00000a88 <usage_fault.constprop.0>:
     a88:	4b15      	ldr	r3, [pc, #84]	; (ae0 <usage_fault.constprop.0+0x58>)
     a8a:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     a8c:	f012 7f00 	tst.w	r2, #33554432	; 0x2000000
     a90:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     a92:	bf14      	ite	ne
     a94:	201e      	movne	r0, #30
     a96:	201d      	moveq	r0, #29
     a98:	f012 7f80 	tst.w	r2, #16777216	; 0x1000000
     a9c:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     a9e:	bf18      	it	ne
     aa0:	201f      	movne	r0, #31
     aa2:	f412 1f80 	tst.w	r2, #1048576	; 0x100000
     aa6:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     aa8:	bf18      	it	ne
     aaa:	2002      	movne	r0, #2
     aac:	f412 2f00 	tst.w	r2, #524288	; 0x80000
     ab0:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     ab2:	bf18      	it	ne
     ab4:	2021      	movne	r0, #33	; 0x21
     ab6:	f412 2f80 	tst.w	r2, #262144	; 0x40000
     aba:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     abc:	bf18      	it	ne
     abe:	2022      	movne	r0, #34	; 0x22
     ac0:	f412 3f00 	tst.w	r2, #131072	; 0x20000
     ac4:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     ac6:	bf18      	it	ne
     ac8:	2023      	movne	r0, #35	; 0x23
     aca:	f412 3f80 	tst.w	r2, #65536	; 0x10000
     ace:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     ad0:	bf18      	it	ne
     ad2:	2024      	movne	r0, #36	; 0x24
     ad4:	ea6f 4202 	mvn.w	r2, r2, lsl #16
     ad8:	ea6f 4212 	mvn.w	r2, r2, lsr #16
     adc:	629a      	str	r2, [r3, #40]	; 0x28
     ade:	4770      	bx	lr
     ae0:	e000ed00 	.word	0xe000ed00

00000ae4 <bus_fault.constprop.0>:
     ae4:	b510      	push	{r4, lr}
     ae6:	4b19      	ldr	r3, [pc, #100]	; (b4c <bus_fault.constprop.0+0x68>)
     ae8:	4602      	mov	r2, r0
     aea:	6a98      	ldr	r0, [r3, #40]	; 0x28
     aec:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     aee:	f410 5f80 	tst.w	r0, #4096	; 0x1000
     af2:	bf14      	ite	ne
     af4:	2017      	movne	r0, #23
     af6:	2016      	moveq	r0, #22
     af8:	f414 6f00 	tst.w	r4, #2048	; 0x800
     afc:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     afe:	bf18      	it	ne
     b00:	2018      	movne	r0, #24
     b02:	05a4      	lsls	r4, r4, #22
     b04:	d509      	bpl.n	b1a <bus_fault.constprop.0+0x36>
     b06:	6b98      	ldr	r0, [r3, #56]	; 0x38
     b08:	6a98      	ldr	r0, [r3, #40]	; 0x28
     b0a:	0400      	lsls	r0, r0, #16
     b0c:	d504      	bpl.n	b18 <bus_fault.constprop.0+0x34>
     b0e:	b11a      	cbz	r2, b18 <bus_fault.constprop.0+0x34>
     b10:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     b12:	f422 4200 	bic.w	r2, r2, #32768	; 0x8000
     b16:	629a      	str	r2, [r3, #40]	; 0x28
     b18:	2019      	movs	r0, #25
     b1a:	4b0c      	ldr	r3, [pc, #48]	; (b4c <bus_fault.constprop.0+0x68>)
     b1c:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     b1e:	f412 6f80 	tst.w	r2, #1024	; 0x400
     b22:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     b24:	bf18      	it	ne
     b26:	201a      	movne	r0, #26
     b28:	05d2      	lsls	r2, r2, #23
     b2a:	d40c      	bmi.n	b46 <bus_fault.constprop.0+0x62>
     b2c:	6a9b      	ldr	r3, [r3, #40]	; 0x28
     b2e:	f413 5f00 	tst.w	r3, #8192	; 0x2000
     b32:	bf18      	it	ne
     b34:	201c      	movne	r0, #28
     b36:	4a05      	ldr	r2, [pc, #20]	; (b4c <bus_fault.constprop.0+0x68>)
     b38:	6a93      	ldr	r3, [r2, #40]	; 0x28
     b3a:	f443 437f 	orr.w	r3, r3, #65280	; 0xff00
     b3e:	6293      	str	r3, [r2, #40]	; 0x28
     b40:	2300      	movs	r3, #0
     b42:	700b      	strb	r3, [r1, #0]
     b44:	bd10      	pop	{r4, pc}
     b46:	201b      	movs	r0, #27
     b48:	e7f5      	b.n	b36 <bus_fault.constprop.0+0x52>
     b4a:	bf00      	nop
     b4c:	e000ed00 	.word	0xe000ed00

00000b50 <mem_manage_fault.constprop.0>:
     b50:	b510      	push	{r4, lr}
     b52:	4b1c      	ldr	r3, [pc, #112]	; (bc4 <mem_manage_fault.constprop.0+0x74>)
     b54:	4602      	mov	r2, r0
     b56:	6a98      	ldr	r0, [r3, #40]	; 0x28
     b58:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     b5a:	f010 0f10 	tst.w	r0, #16
     b5e:	bf14      	ite	ne
     b60:	2011      	movne	r0, #17
     b62:	2010      	moveq	r0, #16
     b64:	f014 0f08 	tst.w	r4, #8
     b68:	6a9c      	ldr	r4, [r3, #40]	; 0x28
     b6a:	bf18      	it	ne
     b6c:	2012      	movne	r0, #18
     b6e:	07a4      	lsls	r4, r4, #30
     b70:	d509      	bpl.n	b86 <mem_manage_fault.constprop.0+0x36>
     b72:	6b58      	ldr	r0, [r3, #52]	; 0x34
     b74:	6a98      	ldr	r0, [r3, #40]	; 0x28
     b76:	0600      	lsls	r0, r0, #24
     b78:	d504      	bpl.n	b84 <mem_manage_fault.constprop.0+0x34>
     b7a:	b11a      	cbz	r2, b84 <mem_manage_fault.constprop.0+0x34>
     b7c:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     b7e:	f022 0280 	bic.w	r2, r2, #128	; 0x80
     b82:	629a      	str	r2, [r3, #40]	; 0x28
     b84:	2013      	movs	r0, #19
     b86:	4b0f      	ldr	r3, [pc, #60]	; (bc4 <mem_manage_fault.constprop.0+0x74>)
     b88:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     b8a:	f012 0f01 	tst.w	r2, #1
     b8e:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     b90:	bf18      	it	ne
     b92:	2014      	movne	r0, #20
     b94:	f012 0f20 	tst.w	r2, #32
     b98:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     b9a:	bf18      	it	ne
     b9c:	2015      	movne	r0, #21
     b9e:	06d4      	lsls	r4, r2, #27
     ba0:	bf58      	it	pl
     ba2:	6a9b      	ldrpl	r3, [r3, #40]	; 0x28
     ba4:	4b07      	ldr	r3, [pc, #28]	; (bc4 <mem_manage_fault.constprop.0+0x74>)
     ba6:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     ba8:	0692      	lsls	r2, r2, #26
     baa:	bf42      	ittt	mi
     bac:	6a5a      	ldrmi	r2, [r3, #36]	; 0x24
     bae:	f422 5200 	bicmi.w	r2, r2, #8192	; 0x2000
     bb2:	625a      	strmi	r2, [r3, #36]	; 0x24
     bb4:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     bb6:	f042 02ff 	orr.w	r2, r2, #255	; 0xff
     bba:	629a      	str	r2, [r3, #40]	; 0x28
     bbc:	2300      	movs	r3, #0
     bbe:	700b      	strb	r3, [r1, #0]
     bc0:	bd10      	pop	{r4, pc}
     bc2:	bf00      	nop
     bc4:	e000ed00 	.word	0xe000ed00

00000bc8 <z_arm_fault>:
     bc8:	b5f0      	push	{r4, r5, r6, r7, lr}
     bca:	4b47      	ldr	r3, [pc, #284]	; (ce8 <z_arm_fault+0x120>)
     bcc:	4604      	mov	r4, r0
     bce:	685b      	ldr	r3, [r3, #4]
     bd0:	2500      	movs	r5, #0
     bd2:	b08b      	sub	sp, #44	; 0x2c
     bd4:	f3c3 0308 	ubfx	r3, r3, #0, #9
     bd8:	f385 8811 	msr	BASEPRI, r5
     bdc:	f3bf 8f6f 	isb	sy
     be0:	f002 407f 	and.w	r0, r2, #4278190080	; 0xff000000
     be4:	f1b0 4f7f 	cmp.w	r0, #4278190080	; 0xff000000
     be8:	d111      	bne.n	c0e <z_arm_fault+0x46>
     bea:	f002 000c 	and.w	r0, r2, #12
     bee:	2808      	cmp	r0, #8
     bf0:	d00d      	beq.n	c0e <z_arm_fault+0x46>
     bf2:	0710      	lsls	r0, r2, #28
     bf4:	bf4c      	ite	mi
     bf6:	460c      	movmi	r4, r1
     bf8:	2501      	movpl	r5, #1
     bfa:	2200      	movs	r2, #0
     bfc:	3b03      	subs	r3, #3
     bfe:	f88d 2007 	strb.w	r2, [sp, #7]
     c02:	2b03      	cmp	r3, #3
     c04:	d805      	bhi.n	c12 <z_arm_fault+0x4a>
     c06:	e8df f003 	tbb	[pc, r3]
     c0a:	6224      	.short	0x6224
     c0c:	5f66      	.short	0x5f66
     c0e:	462c      	mov	r4, r5
     c10:	e7f3      	b.n	bfa <z_arm_fault+0x32>
     c12:	2300      	movs	r3, #0
     c14:	f89d 2007 	ldrb.w	r2, [sp, #7]
     c18:	b9ca      	cbnz	r2, c4e <z_arm_fault+0x86>
     c1a:	ae02      	add	r6, sp, #8
     c1c:	f104 0720 	add.w	r7, r4, #32
     c20:	4632      	mov	r2, r6
     c22:	6820      	ldr	r0, [r4, #0]
     c24:	6861      	ldr	r1, [r4, #4]
     c26:	3408      	adds	r4, #8
     c28:	c203      	stmia	r2!, {r0, r1}
     c2a:	42bc      	cmp	r4, r7
     c2c:	4616      	mov	r6, r2
     c2e:	d1f7      	bne.n	c20 <z_arm_fault+0x58>
     c30:	9a09      	ldr	r2, [sp, #36]	; 0x24
     c32:	2d00      	cmp	r5, #0
     c34:	d053      	beq.n	cde <z_arm_fault+0x116>
     c36:	f3c2 0108 	ubfx	r1, r2, #0, #9
     c3a:	b921      	cbnz	r1, c46 <z_arm_fault+0x7e>
     c3c:	ea6f 2252 	mvn.w	r2, r2, lsr #9
     c40:	ea6f 2242 	mvn.w	r2, r2, lsl #9
     c44:	9209      	str	r2, [sp, #36]	; 0x24
     c46:	4618      	mov	r0, r3
     c48:	a902      	add	r1, sp, #8
     c4a:	f003 fccd 	bl	45e8 <z_arm_fatal_error>
     c4e:	b00b      	add	sp, #44	; 0x2c
     c50:	bdf0      	pop	{r4, r5, r6, r7, pc}
     c52:	4b25      	ldr	r3, [pc, #148]	; (ce8 <z_arm_fault+0x120>)
     c54:	6ada      	ldr	r2, [r3, #44]	; 0x2c
     c56:	0791      	lsls	r1, r2, #30
     c58:	d4db      	bmi.n	c12 <z_arm_fault+0x4a>
     c5a:	6ada      	ldr	r2, [r3, #44]	; 0x2c
     c5c:	2a00      	cmp	r2, #0
     c5e:	dbd8      	blt.n	c12 <z_arm_fault+0x4a>
     c60:	6ada      	ldr	r2, [r3, #44]	; 0x2c
     c62:	0052      	lsls	r2, r2, #1
     c64:	d5d5      	bpl.n	c12 <z_arm_fault+0x4a>
     c66:	695a      	ldr	r2, [r3, #20]
     c68:	69a1      	ldr	r1, [r4, #24]
     c6a:	f442 7280 	orr.w	r2, r2, #256	; 0x100
     c6e:	615a      	str	r2, [r3, #20]
     c70:	f3bf 8f4f 	dsb	sy
     c74:	f3bf 8f6f 	isb	sy
     c78:	695a      	ldr	r2, [r3, #20]
     c7a:	f831 1c02 	ldrh.w	r1, [r1, #-2]
     c7e:	f422 7280 	bic.w	r2, r2, #256	; 0x100
     c82:	615a      	str	r2, [r3, #20]
     c84:	f3bf 8f4f 	dsb	sy
     c88:	f3bf 8f6f 	isb	sy
     c8c:	f64d 7202 	movw	r2, #57090	; 0xdf02
     c90:	4291      	cmp	r1, r2
     c92:	d009      	beq.n	ca8 <z_arm_fault+0xe0>
     c94:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     c96:	b2d2      	uxtb	r2, r2
     c98:	b142      	cbz	r2, cac <z_arm_fault+0xe4>
     c9a:	2001      	movs	r0, #1
     c9c:	f10d 0107 	add.w	r1, sp, #7
     ca0:	f7ff ff56 	bl	b50 <mem_manage_fault.constprop.0>
     ca4:	4603      	mov	r3, r0
     ca6:	e7b5      	b.n	c14 <z_arm_fault+0x4c>
     ca8:	6823      	ldr	r3, [r4, #0]
     caa:	e7b3      	b.n	c14 <z_arm_fault+0x4c>
     cac:	6a9a      	ldr	r2, [r3, #40]	; 0x28
     cae:	f412 4f7f 	tst.w	r2, #65280	; 0xff00
     cb2:	d005      	beq.n	cc0 <z_arm_fault+0xf8>
     cb4:	2001      	movs	r0, #1
     cb6:	f10d 0107 	add.w	r1, sp, #7
     cba:	f7ff ff13 	bl	ae4 <bus_fault.constprop.0>
     cbe:	e7f1      	b.n	ca4 <z_arm_fault+0xdc>
     cc0:	6a9b      	ldr	r3, [r3, #40]	; 0x28
     cc2:	f5b3 3f80 	cmp.w	r3, #65536	; 0x10000
     cc6:	d3a4      	bcc.n	c12 <z_arm_fault+0x4a>
     cc8:	f7ff fede 	bl	a88 <usage_fault.constprop.0>
     ccc:	e7ea      	b.n	ca4 <z_arm_fault+0xdc>
     cce:	2000      	movs	r0, #0
     cd0:	f10d 0107 	add.w	r1, sp, #7
     cd4:	e7e4      	b.n	ca0 <z_arm_fault+0xd8>
     cd6:	2000      	movs	r0, #0
     cd8:	f10d 0107 	add.w	r1, sp, #7
     cdc:	e7ed      	b.n	cba <z_arm_fault+0xf2>
     cde:	f422 72ff 	bic.w	r2, r2, #510	; 0x1fe
     ce2:	f022 0201 	bic.w	r2, r2, #1
     ce6:	e7ad      	b.n	c44 <z_arm_fault+0x7c>
     ce8:	e000ed00 	.word	0xe000ed00

00000cec <z_arm_fault_init>:
     cec:	4b06      	ldr	r3, [pc, #24]	; (d08 <z_arm_fault_init+0x1c>)
     cee:	695a      	ldr	r2, [r3, #20]
     cf0:	f042 0210 	orr.w	r2, r2, #16
     cf4:	615a      	str	r2, [r3, #20]
     cf6:	695a      	ldr	r2, [r3, #20]
     cf8:	f442 6280 	orr.w	r2, r2, #1024	; 0x400
     cfc:	615a      	str	r2, [r3, #20]
     cfe:	695a      	ldr	r2, [r3, #20]
     d00:	f022 0208 	bic.w	r2, r2, #8
     d04:	615a      	str	r2, [r3, #20]
     d06:	4770      	bx	lr
     d08:	e000ed00 	.word	0xe000ed00

00000d0c <z_arm_bus_fault>:
     d0c:	f3ef 8008 	mrs	r0, MSP
     d10:	f3ef 8109 	mrs	r1, PSP
     d14:	b501      	push	{r0, lr}
     d16:	4672      	mov	r2, lr
     d18:	f7ff ff56 	bl	bc8 <z_arm_fault>
     d1c:	bd01      	pop	{r0, pc}
     d1e:	bf00      	nop

00000d20 <__start>:
     d20:	f001 fb90 	bl	2444 <SystemInit>
     d24:	2020      	movs	r0, #32
     d26:	f380 8811 	msr	BASEPRI, r0
     d2a:	4808      	ldr	r0, [pc, #32]	; (d4c <__start+0x2c>)
     d2c:	f44f 6100 	mov.w	r1, #2048	; 0x800
     d30:	1840      	adds	r0, r0, r1
     d32:	f380 8809 	msr	PSP, r0
     d36:	f3ef 8014 	mrs	r0, CONTROL
     d3a:	2102      	movs	r1, #2
     d3c:	4308      	orrs	r0, r1
     d3e:	f380 8814 	msr	CONTROL, r0
     d42:	f3bf 8f6f 	isb	sy
     d46:	f000 f8b3 	bl	eb0 <z_prep_c>
     d4a:	0000      	.short	0x0000
     d4c:	200003f8 	.word	0x200003f8

00000d50 <z_impl_k_thread_abort>:
     d50:	4b08      	ldr	r3, [pc, #32]	; (d74 <z_impl_k_thread_abort+0x24>)
     d52:	689b      	ldr	r3, [r3, #8]
     d54:	4283      	cmp	r3, r0
     d56:	d10b      	bne.n	d70 <z_impl_k_thread_abort+0x20>
     d58:	f3ef 8305 	mrs	r3, IPSR
     d5c:	b143      	cbz	r3, d70 <z_impl_k_thread_abort+0x20>
     d5e:	4b06      	ldr	r3, [pc, #24]	; (d78 <z_impl_k_thread_abort+0x28>)
     d60:	685a      	ldr	r2, [r3, #4]
     d62:	f042 5280 	orr.w	r2, r2, #268435456	; 0x10000000
     d66:	605a      	str	r2, [r3, #4]
     d68:	6a5a      	ldr	r2, [r3, #36]	; 0x24
     d6a:	f422 4200 	bic.w	r2, r2, #32768	; 0x8000
     d6e:	625a      	str	r2, [r3, #36]	; 0x24
     d70:	f004 b81d 	b.w	4dae <z_thread_abort>
     d74:	200003c0 	.word	0x200003c0
     d78:	e000ed00 	.word	0xe000ed00

00000d7c <arch_swap>:
     d7c:	f06f 010a 	mvn.w	r1, #10
     d80:	4a08      	ldr	r2, [pc, #32]	; (da4 <arch_swap+0x28>)
     d82:	6893      	ldr	r3, [r2, #8]
     d84:	6799      	str	r1, [r3, #120]	; 0x78
     d86:	4908      	ldr	r1, [pc, #32]	; (da8 <arch_swap+0x2c>)
     d88:	6758      	str	r0, [r3, #116]	; 0x74
     d8a:	684b      	ldr	r3, [r1, #4]
     d8c:	f043 5380 	orr.w	r3, r3, #268435456	; 0x10000000
     d90:	604b      	str	r3, [r1, #4]
     d92:	2300      	movs	r3, #0
     d94:	f383 8811 	msr	BASEPRI, r3
     d98:	f3bf 8f6f 	isb	sy
     d9c:	6893      	ldr	r3, [r2, #8]
     d9e:	6f98      	ldr	r0, [r3, #120]	; 0x78
     da0:	4770      	bx	lr
     da2:	bf00      	nop
     da4:	200003c0 	.word	0x200003c0
     da8:	e000ed00 	.word	0xe000ed00

00000dac <z_arm_pendsv_c>:
     dac:	f3ef 8311 	mrs	r3, BASEPRI
     db0:	2320      	movs	r3, #32
     db2:	f383 8812 	msr	BASEPRI_MAX, r3
     db6:	f3bf 8f6f 	isb	sy
     dba:	f04f 6100 	mov.w	r1, #134217728	; 0x8000000
     dbe:	4a08      	ldr	r2, [pc, #32]	; (de0 <z_arm_pendsv_c+0x34>)
     dc0:	6953      	ldr	r3, [r2, #20]
     dc2:	6093      	str	r3, [r2, #8]
     dc4:	4a07      	ldr	r2, [pc, #28]	; (de4 <z_arm_pendsv_c+0x38>)
     dc6:	6051      	str	r1, [r2, #4]
     dc8:	6f19      	ldr	r1, [r3, #112]	; 0x70
     dca:	4a07      	ldr	r2, [pc, #28]	; (de8 <z_arm_pendsv_c+0x3c>)
     dcc:	6011      	str	r1, [r2, #0]
     dce:	2100      	movs	r1, #0
     dd0:	6f5a      	ldr	r2, [r3, #116]	; 0x74
     dd2:	6759      	str	r1, [r3, #116]	; 0x74
     dd4:	f382 8811 	msr	BASEPRI, r2
     dd8:	f3bf 8f6f 	isb	sy
     ddc:	4770      	bx	lr
     dde:	bf00      	nop
     de0:	200003c0 	.word	0x200003c0
     de4:	e000ed00 	.word	0xe000ed00
     de8:	20000278 	.word	0x20000278

00000dec <z_arm_pendsv>:
     dec:	490e      	ldr	r1, [pc, #56]	; (e28 <z_arm_pendsv+0x3c>)
     dee:	688a      	ldr	r2, [r1, #8]
     df0:	f04f 0030 	mov.w	r0, #48	; 0x30
     df4:	4410      	add	r0, r2
     df6:	f3ef 8c09 	mrs	ip, PSP
     dfa:	e880 1ff0 	stmia.w	r0, {r4, r5, r6, r7, r8, r9, sl, fp, ip}
     dfe:	4674      	mov	r4, lr
     e00:	4670      	mov	r0, lr
     e02:	f7ff ffd3 	bl	dac <z_arm_pendsv_c>
     e06:	46a6      	mov	lr, r4
     e08:	4907      	ldr	r1, [pc, #28]	; (e28 <z_arm_pendsv+0x3c>)
     e0a:	688a      	ldr	r2, [r1, #8]
     e0c:	f102 0030 	add.w	r0, r2, #48	; 0x30
     e10:	e890 1ff0 	ldmia.w	r0, {r4, r5, r6, r7, r8, r9, sl, fp, ip}
     e14:	f38c 8809 	msr	PSP, ip
     e18:	f102 0000 	add.w	r0, r2, #0
     e1c:	b504      	push	{r2, lr}
     e1e:	f003 fbf8 	bl	4612 <configure_builtin_stack_guard>
     e22:	e8bd 4004 	ldmia.w	sp!, {r2, lr}
     e26:	4770      	bx	lr
     e28:	200003c0 	.word	0x200003c0

00000e2c <z_arm_svc>:
     e2c:	f01e 0f04 	tst.w	lr, #4
     e30:	bf0c      	ite	eq
     e32:	f3ef 8008 	mrseq	r0, MSP
     e36:	f3ef 8009 	mrsne	r0, PSP
     e3a:	6981      	ldr	r1, [r0, #24]
     e3c:	f811 1c02 	ldrb.w	r1, [r1, #-2]
     e40:	2902      	cmp	r1, #2
     e42:	d0ff      	beq.n	e44 <_oops>

00000e44 <_oops>:
     e44:	b501      	push	{r0, lr}
     e46:	f003 fbd5 	bl	45f4 <z_do_kernel_oops>
     e4a:	bd01      	pop	{r0, pc}

00000e4c <arch_irq_enable>:
     e4c:	b240      	sxtb	r0, r0
     e4e:	2800      	cmp	r0, #0
     e50:	db07      	blt.n	e62 <arch_irq_enable+0x16>
     e52:	2301      	movs	r3, #1
     e54:	0941      	lsrs	r1, r0, #5
     e56:	4a03      	ldr	r2, [pc, #12]	; (e64 <arch_irq_enable+0x18>)
     e58:	f000 001f 	and.w	r0, r0, #31
     e5c:	4083      	lsls	r3, r0
     e5e:	f842 3021 	str.w	r3, [r2, r1, lsl #2]
     e62:	4770      	bx	lr
     e64:	e000e100 	.word	0xe000e100

00000e68 <arch_irq_is_enabled>:
     e68:	4b05      	ldr	r3, [pc, #20]	; (e80 <arch_irq_is_enabled+0x18>)
     e6a:	0942      	lsrs	r2, r0, #5
     e6c:	f853 2022 	ldr.w	r2, [r3, r2, lsl #2]
     e70:	2301      	movs	r3, #1
     e72:	f000 001f 	and.w	r0, r0, #31
     e76:	fa03 f000 	lsl.w	r0, r3, r0
     e7a:	4010      	ands	r0, r2
     e7c:	4770      	bx	lr
     e7e:	bf00      	nop
     e80:	e000e100 	.word	0xe000e100

00000e84 <z_arm_irq_priority_set>:
     e84:	b240      	sxtb	r0, r0
     e86:	2800      	cmp	r0, #0
     e88:	f101 0101 	add.w	r1, r1, #1
     e8c:	bfac      	ite	ge
     e8e:	f100 4060 	addge.w	r0, r0, #3758096384	; 0xe0000000
     e92:	4b06      	ldrlt	r3, [pc, #24]	; (eac <z_arm_irq_priority_set+0x28>)
     e94:	ea4f 1141 	mov.w	r1, r1, lsl #5
     e98:	b2c9      	uxtb	r1, r1
     e9a:	bfab      	itete	ge
     e9c:	f500 4061 	addge.w	r0, r0, #57600	; 0xe100
     ea0:	f000 000f 	andlt.w	r0, r0, #15
     ea4:	f880 1300 	strbge.w	r1, [r0, #768]	; 0x300
     ea8:	5419      	strblt	r1, [r3, r0]
     eaa:	4770      	bx	lr
     eac:	e000ed14 	.word	0xe000ed14

00000eb0 <z_prep_c>:
     eb0:	4a0f      	ldr	r2, [pc, #60]	; (ef0 <z_prep_c+0x40>)
     eb2:	b508      	push	{r3, lr}
     eb4:	4b0f      	ldr	r3, [pc, #60]	; (ef4 <z_prep_c+0x44>)
     eb6:	f022 027f 	bic.w	r2, r2, #127	; 0x7f
     eba:	609a      	str	r2, [r3, #8]
     ebc:	f3bf 8f4f 	dsb	sy
     ec0:	f3bf 8f6f 	isb	sy
     ec4:	f8d3 2088 	ldr.w	r2, [r3, #136]	; 0x88
     ec8:	f422 0270 	bic.w	r2, r2, #15728640	; 0xf00000
     ecc:	f8c3 2088 	str.w	r2, [r3, #136]	; 0x88
     ed0:	f3ef 8314 	mrs	r3, CONTROL
     ed4:	f023 0304 	bic.w	r3, r3, #4
     ed8:	f383 8814 	msr	CONTROL, r3
     edc:	f3bf 8f6f 	isb	sy
     ee0:	f002 f944 	bl	316c <z_bss_zero>
     ee4:	f002 fdbc 	bl	3a60 <z_data_copy>
     ee8:	f000 f84c 	bl	f84 <z_arm_interrupt_init>
     eec:	f002 f97e 	bl	31ec <z_cstart>
     ef0:	00000000 	.word	0x00000000
     ef4:	e000ed00 	.word	0xe000ed00

00000ef8 <arch_new_thread>:
     ef8:	f842 3c20 	str.w	r3, [r2, #-32]
     efc:	9b00      	ldr	r3, [sp, #0]
     efe:	490b      	ldr	r1, [pc, #44]	; (f2c <arch_new_thread+0x34>)
     f00:	f842 3c1c 	str.w	r3, [r2, #-28]
     f04:	9b01      	ldr	r3, [sp, #4]
     f06:	f021 0101 	bic.w	r1, r1, #1
     f0a:	f842 3c18 	str.w	r3, [r2, #-24]
     f0e:	9b02      	ldr	r3, [sp, #8]
     f10:	f842 1c08 	str.w	r1, [r2, #-8]
     f14:	f842 3c14 	str.w	r3, [r2, #-20]
     f18:	f04f 7380 	mov.w	r3, #16777216	; 0x1000000
     f1c:	f842 3c04 	str.w	r3, [r2, #-4]
     f20:	2300      	movs	r3, #0
     f22:	3a20      	subs	r2, #32
     f24:	6502      	str	r2, [r0, #80]	; 0x50
     f26:	6743      	str	r3, [r0, #116]	; 0x74
     f28:	4770      	bx	lr
     f2a:	bf00      	nop
     f2c:	000007bd 	.word	0x000007bd

00000f30 <arch_switch_to_main_thread>:
     f30:	b500      	push	{lr}
     f32:	4b0d      	ldr	r3, [pc, #52]	; (f68 <arch_switch_to_main_thread+0x38>)
     f34:	4615      	mov	r5, r2
     f36:	6098      	str	r0, [r3, #8]
     f38:	6f02      	ldr	r2, [r0, #112]	; 0x70
     f3a:	4b0c      	ldr	r3, [pc, #48]	; (f6c <arch_switch_to_main_thread+0x3c>)
     f3c:	460e      	mov	r6, r1
     f3e:	601a      	str	r2, [r3, #0]
     f40:	6e03      	ldr	r3, [r0, #96]	; 0x60
     f42:	f383 880b 	msr	PSPLIM, r3
     f46:	462c      	mov	r4, r5
     f48:	f386 8809 	msr	PSP, r6
     f4c:	f04f 0000 	mov.w	r0, #0
     f50:	4b07      	ldr	r3, [pc, #28]	; (f70 <arch_switch_to_main_thread+0x40>)
     f52:	4798      	blx	r3
     f54:	4620      	mov	r0, r4
     f56:	f04f 0100 	mov.w	r1, #0
     f5a:	f04f 0200 	mov.w	r2, #0
     f5e:	f04f 0300 	mov.w	r3, #0
     f62:	4c04      	ldr	r4, [pc, #16]	; (f74 <arch_switch_to_main_thread+0x44>)
     f64:	4720      	bx	r4
     f66:	bf00      	nop
     f68:	200003c0 	.word	0x200003c0
     f6c:	20000278 	.word	0x20000278
     f70:	0000461b 	.word	0x0000461b
     f74:	000007bd 	.word	0x000007bd

00000f78 <z_arm_cpu_idle_init>:
     f78:	2210      	movs	r2, #16
     f7a:	4b01      	ldr	r3, [pc, #4]	; (f80 <z_arm_cpu_idle_init+0x8>)
     f7c:	611a      	str	r2, [r3, #16]
     f7e:	4770      	bx	lr
     f80:	e000ed00 	.word	0xe000ed00

00000f84 <z_arm_interrupt_init>:
     f84:	2300      	movs	r3, #0
     f86:	2120      	movs	r1, #32
     f88:	4803      	ldr	r0, [pc, #12]	; (f98 <z_arm_interrupt_init+0x14>)
     f8a:	18c2      	adds	r2, r0, r3
     f8c:	3301      	adds	r3, #1
     f8e:	2b45      	cmp	r3, #69	; 0x45
     f90:	f882 1300 	strb.w	r1, [r2, #768]	; 0x300
     f94:	d1f9      	bne.n	f8a <z_arm_interrupt_init+0x6>
     f96:	4770      	bx	lr
     f98:	e000e100 	.word	0xe000e100

00000f9c <_isr_wrapper>:
     f9c:	b508      	push	{r3, lr}
     f9e:	f3ef 8305 	mrs	r3, IPSR
     fa2:	4a06      	ldr	r2, [pc, #24]	; (fbc <_isr_wrapper+0x20>)
     fa4:	3b10      	subs	r3, #16
     fa6:	eb02 01c3 	add.w	r1, r2, r3, lsl #3
     faa:	f852 0033 	ldr.w	r0, [r2, r3, lsl #3]
     fae:	6849      	ldr	r1, [r1, #4]
     fb0:	4788      	blx	r1
     fb2:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
     fb6:	f7ff bd53 	b.w	a60 <z_arm_exc_exit>
     fba:	bf00      	nop
     fbc:	00004fc8 	.word	0x00004fc8

00000fc0 <z_arm_configure_static_mpu_regions>:
     fc0:	b51f      	push	{r0, r1, r2, r3, r4, lr}
     fc2:	4c09      	ldr	r4, [pc, #36]	; (fe8 <z_arm_configure_static_mpu_regions+0x28>)
     fc4:	4a09      	ldr	r2, [pc, #36]	; (fec <z_arm_configure_static_mpu_regions+0x2c>)
     fc6:	4623      	mov	r3, r4
     fc8:	2101      	movs	r1, #1
     fca:	4809      	ldr	r0, [pc, #36]	; (ff0 <z_arm_configure_static_mpu_regions+0x30>)
     fcc:	f000 f8fa 	bl	11c4 <arm_core_mpu_configure_static_mpu_regions>
     fd0:	2300      	movs	r3, #0
     fd2:	9303      	str	r3, [sp, #12]
     fd4:	4b07      	ldr	r3, [pc, #28]	; (ff4 <z_arm_configure_static_mpu_regions+0x34>)
     fd6:	2101      	movs	r1, #1
     fd8:	1ae4      	subs	r4, r4, r3
     fda:	a801      	add	r0, sp, #4
     fdc:	9301      	str	r3, [sp, #4]
     fde:	9402      	str	r4, [sp, #8]
     fe0:	f000 f8fa 	bl	11d8 <arm_core_mpu_mark_areas_for_dynamic_regions>
     fe4:	b004      	add	sp, #16
     fe6:	bd10      	pop	{r4, pc}
     fe8:	20070000 	.word	0x20070000
     fec:	20000000 	.word	0x20000000
     ff0:	000051f8 	.word	0x000051f8
     ff4:	200000b0 	.word	0x200000b0

00000ff8 <region_init>:
     ff8:	b510      	push	{r4, lr}
     ffa:	7a0c      	ldrb	r4, [r1, #8]
     ffc:	680b      	ldr	r3, [r1, #0]
     ffe:	f004 021f 	and.w	r2, r4, #31
    1002:	f023 031f 	bic.w	r3, r3, #31
    1006:	431a      	orrs	r2, r3
    1008:	68cb      	ldr	r3, [r1, #12]
    100a:	0964      	lsrs	r4, r4, #5
    100c:	f023 031f 	bic.w	r3, r3, #31
    1010:	4905      	ldr	r1, [pc, #20]	; (1028 <region_init+0x30>)
    1012:	ea43 0344 	orr.w	r3, r3, r4, lsl #1
    1016:	f043 0301 	orr.w	r3, r3, #1
    101a:	f8c1 0098 	str.w	r0, [r1, #152]	; 0x98
    101e:	f8c1 209c 	str.w	r2, [r1, #156]	; 0x9c
    1022:	f8c1 30a0 	str.w	r3, [r1, #160]	; 0xa0
    1026:	bd10      	pop	{r4, pc}
    1028:	e000ed00 	.word	0xe000ed00

0000102c <region_allocate_and_init>:
    102c:	b510      	push	{r4, lr}
    102e:	4b07      	ldr	r3, [pc, #28]	; (104c <region_allocate_and_init+0x20>)
    1030:	f8d3 3090 	ldr.w	r3, [r3, #144]	; 0x90
    1034:	f3c3 2307 	ubfx	r3, r3, #8, #8
    1038:	3b01      	subs	r3, #1
    103a:	4298      	cmp	r0, r3
    103c:	d802      	bhi.n	1044 <region_allocate_and_init+0x18>
    103e:	f7ff ffdb 	bl	ff8 <region_init>
    1042:	bd10      	pop	{r4, pc}
    1044:	f06f 0015 	mvn.w	r0, #21
    1048:	e7fb      	b.n	1042 <region_allocate_and_init+0x16>
    104a:	bf00      	nop
    104c:	e000ed00 	.word	0xe000ed00

00001050 <mpu_configure_regions_and_partition.constprop.0>:
    1050:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    1054:	460f      	mov	r7, r1
    1056:	4614      	mov	r4, r2
    1058:	4606      	mov	r6, r0
    105a:	f04f 0800 	mov.w	r8, #0
    105e:	4d4d      	ldr	r5, [pc, #308]	; (1194 <_image_ram_size+0x5c>)
    1060:	b085      	sub	sp, #20
    1062:	45b8      	cmp	r8, r7
    1064:	f280 8092 	bge.w	118c <_image_ram_size+0x54>
    1068:	f8d6 9004 	ldr.w	r9, [r6, #4]
    106c:	f1b9 0f00 	cmp.w	r9, #0
    1070:	d036      	beq.n	10e0 <mpu_configure_regions_and_partition.constprop.0+0x90>
    1072:	f1b9 0f1f 	cmp.w	r9, #31
    1076:	f240 8087 	bls.w	1188 <_image_ram_size+0x50>
    107a:	f019 0f1f 	tst.w	r9, #31
    107e:	f040 8083 	bne.w	1188 <_image_ram_size+0x50>
    1082:	f8d6 a000 	ldr.w	sl, [r6]
    1086:	f01a 0f1f 	tst.w	sl, #31
    108a:	d17d      	bne.n	1188 <_image_ram_size+0x50>
    108c:	4650      	mov	r0, sl
    108e:	f003 fb00 	bl	4692 <arm_cmse_mpu_region_get>
    1092:	4683      	mov	fp, r0
    1094:	eb09 000a 	add.w	r0, r9, sl
    1098:	3801      	subs	r0, #1
    109a:	f003 fafa 	bl	4692 <arm_cmse_mpu_region_get>
    109e:	4583      	cmp	fp, r0
    10a0:	d172      	bne.n	1188 <_image_ram_size+0x50>
    10a2:	f11b 0f16 	cmn.w	fp, #22
    10a6:	d06f      	beq.n	1188 <_image_ram_size+0x50>
    10a8:	455c      	cmp	r4, fp
    10aa:	dd6d      	ble.n	1188 <_image_ram_size+0x50>
    10ac:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
    10b0:	f8d5 109c 	ldr.w	r1, [r5, #156]	; 0x9c
    10b4:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
    10b8:	f8d5 30a0 	ldr.w	r3, [r5, #160]	; 0xa0
    10bc:	f021 011f 	bic.w	r1, r1, #31
    10c0:	f043 0a1f 	orr.w	sl, r3, #31
    10c4:	e9d6 3200 	ldrd	r3, r2, [r6]
    10c8:	441a      	add	r2, r3
    10ca:	4299      	cmp	r1, r3
    10cc:	f102 39ff 	add.w	r9, r2, #4294967295	; 0xffffffff
    10d0:	d11e      	bne.n	1110 <mpu_configure_regions_and_partition.constprop.0+0xc0>
    10d2:	45ca      	cmp	sl, r9
    10d4:	d108      	bne.n	10e8 <mpu_configure_regions_and_partition.constprop.0+0x98>
    10d6:	4631      	mov	r1, r6
    10d8:	fa5f f08b 	uxtb.w	r0, fp
    10dc:	f003 fae2 	bl	46a4 <mpu_configure_region>
    10e0:	f108 0801 	add.w	r8, r8, #1
    10e4:	360c      	adds	r6, #12
    10e6:	e7bc      	b.n	1062 <mpu_configure_regions_and_partition.constprop.0+0x12>
    10e8:	4631      	mov	r1, r6
    10ea:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
    10ee:	f8d5 309c 	ldr.w	r3, [r5, #156]	; 0x9c
    10f2:	f022 021f 	bic.w	r2, r2, #31
    10f6:	f003 031f 	and.w	r3, r3, #31
    10fa:	4313      	orrs	r3, r2
    10fc:	f8c5 309c 	str.w	r3, [r5, #156]	; 0x9c
    1100:	b2e0      	uxtb	r0, r4
    1102:	f003 facf 	bl	46a4 <mpu_configure_region>
    1106:	f110 0f16 	cmn.w	r0, #22
    110a:	d03d      	beq.n	1188 <_image_ram_size+0x50>
    110c:	1c44      	adds	r4, r0, #1
    110e:	e7e7      	b.n	10e0 <mpu_configure_regions_and_partition.constprop.0+0x90>
    1110:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
    1114:	f8d5 20a0 	ldr.w	r2, [r5, #160]	; 0xa0
    1118:	3b01      	subs	r3, #1
    111a:	f023 031f 	bic.w	r3, r3, #31
    111e:	f002 021f 	and.w	r2, r2, #31
    1122:	4313      	orrs	r3, r2
    1124:	45ca      	cmp	sl, r9
    1126:	4631      	mov	r1, r6
    1128:	b2e0      	uxtb	r0, r4
    112a:	f8c5 30a0 	str.w	r3, [r5, #160]	; 0xa0
    112e:	d0e8      	beq.n	1102 <mpu_configure_regions_and_partition.constprop.0+0xb2>
    1130:	f003 fab8 	bl	46a4 <mpu_configure_region>
    1134:	f110 0f16 	cmn.w	r0, #22
    1138:	d026      	beq.n	1188 <_image_ram_size+0x50>
    113a:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
    113e:	f8d5 209c 	ldr.w	r2, [r5, #156]	; 0x9c
    1142:	f89d 3008 	ldrb.w	r3, [sp, #8]
    1146:	f10a 3aff 	add.w	sl, sl, #4294967295	; 0xffffffff
    114a:	f362 0304 	bfi	r3, r2, #0, #5
    114e:	f88d 3008 	strb.w	r3, [sp, #8]
    1152:	f8d5 30a0 	ldr.w	r3, [r5, #160]	; 0xa0
    1156:	f89d 2008 	ldrb.w	r2, [sp, #8]
    115a:	085b      	lsrs	r3, r3, #1
    115c:	f363 1247 	bfi	r2, r3, #5, #3
    1160:	f88d 2008 	strb.w	r2, [sp, #8]
    1164:	e9d6 3200 	ldrd	r3, r2, [r6]
    1168:	4413      	add	r3, r2
    116a:	9300      	str	r3, [sp, #0]
    116c:	f023 031f 	bic.w	r3, r3, #31
    1170:	4453      	add	r3, sl
    1172:	eba3 0309 	sub.w	r3, r3, r9
    1176:	3001      	adds	r0, #1
    1178:	f023 031f 	bic.w	r3, r3, #31
    117c:	4669      	mov	r1, sp
    117e:	b2c0      	uxtb	r0, r0
    1180:	9303      	str	r3, [sp, #12]
    1182:	f7ff ff53 	bl	102c <region_allocate_and_init>
    1186:	e7be      	b.n	1106 <mpu_configure_regions_and_partition.constprop.0+0xb6>
    1188:	f06f 0415 	mvn.w	r4, #21
    118c:	4620      	mov	r0, r4
    118e:	b005      	add	sp, #20
    1190:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    1194:	e000ed00 	.word	0xe000ed00

00001198 <arm_core_mpu_enable>:
    1198:	2205      	movs	r2, #5
    119a:	4b04      	ldr	r3, [pc, #16]	; (11ac <arm_core_mpu_enable+0x14>)
    119c:	f8c3 2094 	str.w	r2, [r3, #148]	; 0x94
    11a0:	f3bf 8f4f 	dsb	sy
    11a4:	f3bf 8f6f 	isb	sy
    11a8:	4770      	bx	lr
    11aa:	bf00      	nop
    11ac:	e000ed00 	.word	0xe000ed00

000011b0 <arm_core_mpu_disable>:
    11b0:	f3bf 8f5f 	dmb	sy
    11b4:	2200      	movs	r2, #0
    11b6:	4b02      	ldr	r3, [pc, #8]	; (11c0 <arm_core_mpu_disable+0x10>)
    11b8:	f8c3 2094 	str.w	r2, [r3, #148]	; 0x94
    11bc:	4770      	bx	lr
    11be:	bf00      	nop
    11c0:	e000ed00 	.word	0xe000ed00

000011c4 <arm_core_mpu_configure_static_mpu_regions>:
    11c4:	b510      	push	{r4, lr}
    11c6:	4c03      	ldr	r4, [pc, #12]	; (11d4 <arm_core_mpu_configure_static_mpu_regions+0x10>)
    11c8:	7822      	ldrb	r2, [r4, #0]
    11ca:	f7ff ff41 	bl	1050 <mpu_configure_regions_and_partition.constprop.0>
    11ce:	7020      	strb	r0, [r4, #0]
    11d0:	bd10      	pop	{r4, pc}
    11d2:	bf00      	nop
    11d4:	200003f0 	.word	0x200003f0

000011d8 <arm_core_mpu_mark_areas_for_dynamic_regions>:
    11d8:	e92d 4ff7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
    11dc:	4d29      	ldr	r5, [pc, #164]	; (1284 <arm_core_mpu_mark_areas_for_dynamic_regions+0xac>)
    11de:	468a      	mov	sl, r1
    11e0:	4606      	mov	r6, r0
    11e2:	f04f 0800 	mov.w	r8, #0
    11e6:	46ab      	mov	fp, r5
    11e8:	4f27      	ldr	r7, [pc, #156]	; (1288 <arm_core_mpu_mark_areas_for_dynamic_regions+0xb0>)
    11ea:	45d0      	cmp	r8, sl
    11ec:	da1b      	bge.n	1226 <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
    11ee:	f8d6 9004 	ldr.w	r9, [r6, #4]
    11f2:	f1b9 0f00 	cmp.w	r9, #0
    11f6:	d03f      	beq.n	1278 <arm_core_mpu_mark_areas_for_dynamic_regions+0xa0>
    11f8:	6831      	ldr	r1, [r6, #0]
    11fa:	4608      	mov	r0, r1
    11fc:	9101      	str	r1, [sp, #4]
    11fe:	f003 fa48 	bl	4692 <arm_cmse_mpu_region_get>
    1202:	9901      	ldr	r1, [sp, #4]
    1204:	4604      	mov	r4, r0
    1206:	eb09 0001 	add.w	r0, r9, r1
    120a:	3801      	subs	r0, #1
    120c:	f003 fa41 	bl	4692 <arm_cmse_mpu_region_get>
    1210:	4284      	cmp	r4, r0
    1212:	f04f 0214 	mov.w	r2, #20
    1216:	4b1d      	ldr	r3, [pc, #116]	; (128c <arm_core_mpu_mark_areas_for_dynamic_regions+0xb4>)
    1218:	d008      	beq.n	122c <arm_core_mpu_mark_areas_for_dynamic_regions+0x54>
    121a:	fb02 f308 	mul.w	r3, r2, r8
    121e:	f06f 0215 	mvn.w	r2, #21
    1222:	f84b 2003 	str.w	r2, [fp, r3]
    1226:	b003      	add	sp, #12
    1228:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    122c:	f114 0f16 	cmn.w	r4, #22
    1230:	602c      	str	r4, [r5, #0]
    1232:	d0f8      	beq.n	1226 <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
    1234:	7819      	ldrb	r1, [r3, #0]
    1236:	42a1      	cmp	r1, r4
    1238:	ddf5      	ble.n	1226 <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
    123a:	fb02 b008 	mla	r0, r2, r8, fp
    123e:	f8c7 4098 	str.w	r4, [r7, #152]	; 0x98
    1242:	f8c7 4098 	str.w	r4, [r7, #152]	; 0x98
    1246:	f8d7 409c 	ldr.w	r4, [r7, #156]	; 0x9c
    124a:	f100 0108 	add.w	r1, r0, #8
    124e:	7b00      	ldrb	r0, [r0, #12]
    1250:	f364 0004 	bfi	r0, r4, #0, #5
    1254:	7108      	strb	r0, [r1, #4]
    1256:	f8d7 00a0 	ldr.w	r0, [r7, #160]	; 0xa0
    125a:	790c      	ldrb	r4, [r1, #4]
    125c:	0840      	lsrs	r0, r0, #1
    125e:	f360 1447 	bfi	r4, r0, #5, #3
    1262:	710c      	strb	r4, [r1, #4]
    1264:	f8d7 109c 	ldr.w	r1, [r7, #156]	; 0x9c
    1268:	f021 011f 	bic.w	r1, r1, #31
    126c:	6069      	str	r1, [r5, #4]
    126e:	f8d7 10a0 	ldr.w	r1, [r7, #160]	; 0xa0
    1272:	f021 011f 	bic.w	r1, r1, #31
    1276:	6129      	str	r1, [r5, #16]
    1278:	f108 0801 	add.w	r8, r8, #1
    127c:	3514      	adds	r5, #20
    127e:	360c      	adds	r6, #12
    1280:	e7b3      	b.n	11ea <arm_core_mpu_mark_areas_for_dynamic_regions+0x12>
    1282:	bf00      	nop
    1284:	2000027c 	.word	0x2000027c
    1288:	e000ed00 	.word	0xe000ed00
    128c:	200003f0 	.word	0x200003f0

00001290 <z_arm_mpu_init>:
    1290:	b5f0      	push	{r4, r5, r6, r7, lr}
    1292:	4941      	ldr	r1, [pc, #260]	; (1398 <z_arm_mpu_init+0x108>)
    1294:	4c41      	ldr	r4, [pc, #260]	; (139c <z_arm_mpu_init+0x10c>)
    1296:	f8d1 3090 	ldr.w	r3, [r1, #144]	; 0x90
    129a:	6825      	ldr	r5, [r4, #0]
    129c:	f3c3 2307 	ubfx	r3, r3, #8, #8
    12a0:	429d      	cmp	r5, r3
    12a2:	b087      	sub	sp, #28
    12a4:	d875      	bhi.n	1392 <z_arm_mpu_init+0x102>
    12a6:	2000      	movs	r0, #0
    12a8:	f7ff ff82 	bl	11b0 <arm_core_mpu_disable>
    12ac:	4b3c      	ldr	r3, [pc, #240]	; (13a0 <z_arm_mpu_init+0x110>)
    12ae:	f8c1 30c0 	str.w	r3, [r1, #192]	; 0xc0
    12b2:	4285      	cmp	r5, r0
    12b4:	d116      	bne.n	12e4 <z_arm_mpu_init+0x54>
    12b6:	4c3b      	ldr	r4, [pc, #236]	; (13a4 <z_arm_mpu_init+0x114>)
    12b8:	a801      	add	r0, sp, #4
    12ba:	7025      	strb	r5, [r4, #0]
    12bc:	f7ff fba6 	bl	a0c <mem_attr_get_regions>
    12c0:	2500      	movs	r5, #0
    12c2:	4606      	mov	r6, r0
    12c4:	4f38      	ldr	r7, [pc, #224]	; (13a8 <z_arm_mpu_init+0x118>)
    12c6:	42ae      	cmp	r6, r5
    12c8:	d113      	bne.n	12f2 <z_arm_mpu_init+0x62>
    12ca:	2000      	movs	r0, #0
    12cc:	7823      	ldrb	r3, [r4, #0]
    12ce:	4932      	ldr	r1, [pc, #200]	; (1398 <z_arm_mpu_init+0x108>)
    12d0:	f8d1 2090 	ldr.w	r2, [r1, #144]	; 0x90
    12d4:	f3c2 2207 	ubfx	r2, r2, #8, #8
    12d8:	4293      	cmp	r3, r2
    12da:	db54      	blt.n	1386 <z_arm_mpu_init+0xf6>
    12dc:	f7ff ff5c 	bl	1198 <arm_core_mpu_enable>
    12e0:	2000      	movs	r0, #0
    12e2:	e02f      	b.n	1344 <z_arm_mpu_init+0xb4>
    12e4:	6861      	ldr	r1, [r4, #4]
    12e6:	eb01 1100 	add.w	r1, r1, r0, lsl #4
    12ea:	f7ff fe85 	bl	ff8 <region_init>
    12ee:	3001      	adds	r0, #1
    12f0:	e7df      	b.n	12b2 <z_arm_mpu_init+0x22>
    12f2:	9901      	ldr	r1, [sp, #4]
    12f4:	0128      	lsls	r0, r5, #4
    12f6:	eb01 1305 	add.w	r3, r1, r5, lsl #4
    12fa:	68da      	ldr	r2, [r3, #12]
    12fc:	403a      	ands	r2, r7
    12fe:	f5b2 1f00 	cmp.w	r2, #2097152	; 0x200000
    1302:	d021      	beq.n	1348 <z_arm_mpu_init+0xb8>
    1304:	f5b2 0f80 	cmp.w	r2, #4194304	; 0x400000
    1308:	d02b      	beq.n	1362 <z_arm_mpu_init+0xd2>
    130a:	f5b2 1f80 	cmp.w	r2, #1048576	; 0x100000
    130e:	d138      	bne.n	1382 <z_arm_mpu_init+0xf2>
    1310:	685a      	ldr	r2, [r3, #4]
    1312:	689b      	ldr	r3, [r3, #8]
    1314:	5809      	ldr	r1, [r1, r0]
    1316:	3b01      	subs	r3, #1
    1318:	f022 001f 	bic.w	r0, r2, #31
    131c:	4403      	add	r3, r0
    131e:	2001      	movs	r0, #1
    1320:	4684      	mov	ip, r0
    1322:	f023 031f 	bic.w	r3, r3, #31
    1326:	ea40 104c 	orr.w	r0, r0, ip, lsl #5
    132a:	e9cd 2102 	strd	r2, r1, [sp, #8]
    132e:	f88d 0010 	strb.w	r0, [sp, #16]
    1332:	a902      	add	r1, sp, #8
    1334:	7820      	ldrb	r0, [r4, #0]
    1336:	9305      	str	r3, [sp, #20]
    1338:	f7ff fe78 	bl	102c <region_allocate_and_init>
    133c:	2800      	cmp	r0, #0
    133e:	da1d      	bge.n	137c <z_arm_mpu_init+0xec>
    1340:	f06f 0015 	mvn.w	r0, #21
    1344:	b007      	add	sp, #28
    1346:	bdf0      	pop	{r4, r5, r6, r7, pc}
    1348:	685a      	ldr	r2, [r3, #4]
    134a:	689b      	ldr	r3, [r3, #8]
    134c:	5809      	ldr	r1, [r1, r0]
    134e:	3b01      	subs	r3, #1
    1350:	f022 001f 	bic.w	r0, r2, #31
    1354:	4403      	add	r3, r0
    1356:	f04f 0c02 	mov.w	ip, #2
    135a:	2001      	movs	r0, #1
    135c:	f023 031f 	bic.w	r3, r3, #31
    1360:	e7e1      	b.n	1326 <z_arm_mpu_init+0x96>
    1362:	685a      	ldr	r2, [r3, #4]
    1364:	689b      	ldr	r3, [r3, #8]
    1366:	5809      	ldr	r1, [r1, r0]
    1368:	3b01      	subs	r3, #1
    136a:	f022 001f 	bic.w	r0, r2, #31
    136e:	4403      	add	r3, r0
    1370:	f04f 0c00 	mov.w	ip, #0
    1374:	2006      	movs	r0, #6
    1376:	f023 031f 	bic.w	r3, r3, #31
    137a:	e7d4      	b.n	1326 <z_arm_mpu_init+0x96>
    137c:	7823      	ldrb	r3, [r4, #0]
    137e:	3301      	adds	r3, #1
    1380:	7023      	strb	r3, [r4, #0]
    1382:	3501      	adds	r5, #1
    1384:	e79f      	b.n	12c6 <z_arm_mpu_init+0x36>
    1386:	f8c1 3098 	str.w	r3, [r1, #152]	; 0x98
    138a:	f8c1 00a0 	str.w	r0, [r1, #160]	; 0xa0
    138e:	3301      	adds	r3, #1
    1390:	e79e      	b.n	12d0 <z_arm_mpu_init+0x40>
    1392:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    1396:	e7d5      	b.n	1344 <z_arm_mpu_init+0xb4>
    1398:	e000ed00 	.word	0xe000ed00
    139c:	00005204 	.word	0x00005204
    13a0:	0044ffaa 	.word	0x0044ffaa
    13a4:	200003f0 	.word	0x200003f0
    13a8:	fff00000 	.word	0xfff00000

000013ac <z_impl_zephyr_fputc>:
    13ac:	b508      	push	{r3, lr}
    13ae:	4b02      	ldr	r3, [pc, #8]	; (13b8 <z_impl_zephyr_fputc+0xc>)
    13b0:	681b      	ldr	r3, [r3, #0]
    13b2:	4798      	blx	r3
    13b4:	2000      	movs	r0, #0
    13b6:	bd08      	pop	{r3, pc}
    13b8:	20000290 	.word	0x20000290

000013bc <__stdout_hook_install>:
    13bc:	4b03      	ldr	r3, [pc, #12]	; (13cc <__stdout_hook_install+0x10>)
    13be:	4a04      	ldr	r2, [pc, #16]	; (13d0 <__stdout_hook_install+0x14>)
    13c0:	6018      	str	r0, [r3, #0]
    13c2:	7893      	ldrb	r3, [r2, #2]
    13c4:	f043 0302 	orr.w	r3, r3, #2
    13c8:	7093      	strb	r3, [r2, #2]
    13ca:	4770      	bx	lr
    13cc:	20000290 	.word	0x20000290
    13d0:	20000004 	.word	0x20000004

000013d4 <malloc_prepare>:
    13d4:	b508      	push	{r3, lr}
    13d6:	4906      	ldr	r1, [pc, #24]	; (13f0 <malloc_prepare+0x1c>)
    13d8:	4806      	ldr	r0, [pc, #24]	; (13f4 <malloc_prepare+0x20>)
    13da:	f021 0107 	bic.w	r1, r1, #7
    13de:	f1c1 5200 	rsb	r2, r1, #536870912	; 0x20000000
    13e2:	f502 22e0 	add.w	r2, r2, #458752	; 0x70000
    13e6:	f002 ffc0 	bl	436a <sys_heap_init>
    13ea:	2000      	movs	r0, #0
    13ec:	bd08      	pop	{r3, pc}
    13ee:	bf00      	nop
    13f0:	2000113f 	.word	0x2000113f
    13f4:	20000294 	.word	0x20000294

000013f8 <nrf_gpio_pin_control_select>:
    13f8:	f000 021f 	and.w	r2, r0, #31
    13fc:	0940      	lsrs	r0, r0, #5
    13fe:	d00d      	beq.n	141c <nrf_gpio_pin_control_select+0x24>
    1400:	2801      	cmp	r0, #1
    1402:	d10d      	bne.n	1420 <nrf_gpio_pin_control_select+0x28>
    1404:	4b09      	ldr	r3, [pc, #36]	; (142c <nrf_gpio_pin_control_select+0x34>)
    1406:	eb03 0382 	add.w	r3, r3, r2, lsl #2
    140a:	f8d3 2200 	ldr.w	r2, [r3, #512]	; 0x200
    140e:	f022 42e0 	bic.w	r2, r2, #1879048192	; 0x70000000
    1412:	ea42 7101 	orr.w	r1, r2, r1, lsl #28
    1416:	f8c3 1200 	str.w	r1, [r3, #512]	; 0x200
    141a:	4770      	bx	lr
    141c:	4b04      	ldr	r3, [pc, #16]	; (1430 <nrf_gpio_pin_control_select+0x38>)
    141e:	e7f2      	b.n	1406 <nrf_gpio_pin_control_select+0xe>
    1420:	2300      	movs	r3, #0
    1422:	3280      	adds	r2, #128	; 0x80
    1424:	f853 3022 	ldr.w	r3, [r3, r2, lsl #2]
    1428:	deff      	udf	#255	; 0xff
    142a:	bf00      	nop
    142c:	50842800 	.word	0x50842800
    1430:	50842500 	.word	0x50842500

00001434 <nordicsemi_nrf53_init>:
    1434:	b538      	push	{r3, r4, r5, lr}
    1436:	2401      	movs	r4, #1
    1438:	4b13      	ldr	r3, [pc, #76]	; (1488 <nordicsemi_nrf53_init+0x54>)
    143a:	4d14      	ldr	r5, [pc, #80]	; (148c <nordicsemi_nrf53_init+0x58>)
    143c:	f8c3 4500 	str.w	r4, [r3, #1280]	; 0x500
    1440:	2302      	movs	r3, #2
    1442:	2103      	movs	r1, #3
    1444:	f8c5 36d0 	str.w	r3, [r5, #1744]	; 0x6d0
    1448:	2000      	movs	r0, #0
    144a:	f7ff ffd5 	bl	13f8 <nrf_gpio_pin_control_select>
    144e:	4620      	mov	r0, r4
    1450:	2103      	movs	r1, #3
    1452:	f7ff ffd1 	bl	13f8 <nrf_gpio_pin_control_select>
    1456:	f8c5 4704 	str.w	r4, [r5, #1796]	; 0x704
    145a:	4621      	mov	r1, r4
    145c:	f8c5 4904 	str.w	r4, [r5, #2308]	; 0x904
    1460:	2021      	movs	r0, #33	; 0x21
    1462:	f8c5 4b00 	str.w	r4, [r5, #2816]	; 0xb00
    1466:	f7ff ffc7 	bl	13f8 <nrf_gpio_pin_control_select>
    146a:	4621      	mov	r1, r4
    146c:	2020      	movs	r0, #32
    146e:	f7ff ffc3 	bl	13f8 <nrf_gpio_pin_control_select>
    1472:	4621      	mov	r1, r4
    1474:	200b      	movs	r0, #11
    1476:	f7ff ffbf 	bl	13f8 <nrf_gpio_pin_control_select>
    147a:	4621      	mov	r1, r4
    147c:	200a      	movs	r0, #10
    147e:	f7ff ffbb 	bl	13f8 <nrf_gpio_pin_control_select>
    1482:	2000      	movs	r0, #0
    1484:	bd38      	pop	{r3, r4, r5, pc}
    1486:	bf00      	nop
    1488:	50001000 	.word	0x50001000
    148c:	50004000 	.word	0x50004000

00001490 <rtc_pretick_init>:
    1490:	b507      	push	{r0, r1, r2, lr}
    1492:	f10d 0007 	add.w	r0, sp, #7
    1496:	f003 fa82 	bl	499e <nrfx_gppi_channel_alloc>
    149a:	4b11      	ldr	r3, [pc, #68]	; (14e0 <rtc_pretick_init+0x50>)
    149c:	4298      	cmp	r0, r3
    149e:	d11c      	bne.n	14da <rtc_pretick_init+0x4a>
    14a0:	f44f 6280 	mov.w	r2, #1024	; 0x400
    14a4:	4b0f      	ldr	r3, [pc, #60]	; (14e4 <rtc_pretick_init+0x54>)
    14a6:	4910      	ldr	r1, [pc, #64]	; (14e8 <rtc_pretick_init+0x58>)
    14a8:	f8c3 25b8 	str.w	r2, [r3, #1464]	; 0x5b8
    14ac:	f44f 6200 	mov.w	r2, #2048	; 0x800
    14b0:	f8c3 253c 	str.w	r2, [r3, #1340]	; 0x53c
    14b4:	f89d 0007 	ldrb.w	r0, [sp, #7]
    14b8:	f003 fa65 	bl	4986 <nrfx_gppi_task_endpoint_setup>
    14bc:	490b      	ldr	r1, [pc, #44]	; (14ec <rtc_pretick_init+0x5c>)
    14be:	f89d 0007 	ldrb.w	r0, [sp, #7]
    14c2:	f003 fa5b 	bl	497c <nrfx_gppi_event_endpoint_setup>
    14c6:	2001      	movs	r0, #1
    14c8:	f89d 3007 	ldrb.w	r3, [sp, #7]
    14cc:	4098      	lsls	r0, r3
    14ce:	f001 f8d7 	bl	2680 <nrfx_gppi_channels_enable>
    14d2:	2000      	movs	r0, #0
    14d4:	b003      	add	sp, #12
    14d6:	f85d fb04 	ldr.w	pc, [sp], #4
    14da:	f06f 000b 	mvn.w	r0, #11
    14de:	e7f9      	b.n	14d4 <rtc_pretick_init+0x44>
    14e0:	0bad0000 	.word	0x0bad0000
    14e4:	5002a000 	.word	0x5002a000
    14e8:	5002a02c 	.word	0x5002a02c
    14ec:	5002a128 	.word	0x5002a128

000014f0 <z_arm_on_enter_cpu_idle>:
    14f0:	2305      	movs	r3, #5
    14f2:	b570      	push	{r4, r5, r6, lr}
    14f4:	4d14      	ldr	r5, [pc, #80]	; (1548 <z_arm_on_enter_cpu_idle+0x58>)
    14f6:	4e15      	ldr	r6, [pc, #84]	; (154c <z_arm_on_enter_cpu_idle+0x5c>)
    14f8:	782c      	ldrb	r4, [r5, #0]
    14fa:	3401      	adds	r4, #1
    14fc:	fbb4 f3f3 	udiv	r3, r4, r3
    1500:	eb03 0383 	add.w	r3, r3, r3, lsl #2
    1504:	1ae4      	subs	r4, r4, r3
    1506:	f003 fa32 	bl	496e <sys_clock_cycle_get_32>
    150a:	4a11      	ldr	r2, [pc, #68]	; (1550 <z_arm_on_enter_cpu_idle+0x60>)
    150c:	7813      	ldrb	r3, [r2, #0]
    150e:	b123      	cbz	r3, 151a <z_arm_on_enter_cpu_idle+0x2a>
    1510:	f856 3024 	ldr.w	r3, [r6, r4, lsl #2]
    1514:	1ac0      	subs	r0, r0, r3
    1516:	2807      	cmp	r0, #7
    1518:	d914      	bls.n	1544 <z_arm_on_enter_cpu_idle+0x54>
    151a:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    151e:	f8d3 1114 	ldr.w	r1, [r3, #276]	; 0x114
    1522:	b141      	cbz	r1, 1536 <z_arm_on_enter_cpu_idle+0x46>
    1524:	2100      	movs	r1, #0
    1526:	f8c3 1114 	str.w	r1, [r3, #276]	; 0x114
    152a:	f8d3 3114 	ldr.w	r3, [r3, #276]	; 0x114
    152e:	702c      	strb	r4, [r5, #0]
    1530:	b90c      	cbnz	r4, 1536 <z_arm_on_enter_cpu_idle+0x46>
    1532:	2301      	movs	r3, #1
    1534:	7013      	strb	r3, [r2, #0]
    1536:	782c      	ldrb	r4, [r5, #0]
    1538:	f003 fa19 	bl	496e <sys_clock_cycle_get_32>
    153c:	f846 0024 	str.w	r0, [r6, r4, lsl #2]
    1540:	2001      	movs	r0, #1
    1542:	bd70      	pop	{r4, r5, r6, pc}
    1544:	2000      	movs	r0, #0
    1546:	e7fc      	b.n	1542 <z_arm_on_enter_cpu_idle+0x52>
    1548:	200003f2 	.word	0x200003f2
    154c:	200002a0 	.word	0x200002a0
    1550:	200003f1 	.word	0x200003f1

00001554 <arch_busy_wait>:
    1554:	b148      	cbz	r0, 156a <arch_busy_wait+0x16>
    1556:	4b05      	ldr	r3, [pc, #20]	; (156c <arch_busy_wait+0x18>)
    1558:	4a05      	ldr	r2, [pc, #20]	; (1570 <arch_busy_wait+0x1c>)
    155a:	681b      	ldr	r3, [r3, #0]
    155c:	fbb3 f3f2 	udiv	r3, r3, r2
    1560:	4358      	muls	r0, r3
    1562:	4b04      	ldr	r3, [pc, #16]	; (1574 <arch_busy_wait+0x20>)
    1564:	f043 0301 	orr.w	r3, r3, #1
    1568:	4718      	bx	r3
    156a:	4770      	bx	lr
    156c:	20000014 	.word	0x20000014
    1570:	000f4240 	.word	0x000f4240
    1574:	000051f0 	.word	0x000051f0

00001578 <nrf53_cpunet_mgmt_init>:
    1578:	4901      	ldr	r1, [pc, #4]	; (1580 <nrf53_cpunet_mgmt_init+0x8>)
    157a:	4802      	ldr	r0, [pc, #8]	; (1584 <nrf53_cpunet_mgmt_init+0xc>)
    157c:	f002 bfab 	b.w	44d6 <onoff_manager_init>
    1580:	00005230 	.word	0x00005230
    1584:	200002b4 	.word	0x200002b4

00001588 <onoff_start>:
    1588:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    158c:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    1590:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    1594:	4606      	mov	r6, r0
    1596:	2a07      	cmp	r2, #7
    1598:	460d      	mov	r5, r1
    159a:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    159e:	d120      	bne.n	15e2 <onoff_start+0x5a>
    15a0:	3b02      	subs	r3, #2
    15a2:	2b03      	cmp	r3, #3
    15a4:	d802      	bhi.n	15ac <onoff_start+0x24>
    15a6:	4a12      	ldr	r2, [pc, #72]	; (15f0 <onoff_start+0x68>)
    15a8:	5cd3      	ldrb	r3, [r2, r3]
    15aa:	b1d3      	cbz	r3, 15e2 <onoff_start+0x5a>
    15ac:	f04f 2450 	mov.w	r4, #1342197760	; 0x50005000
    15b0:	f04f 0801 	mov.w	r8, #1
    15b4:	2700      	movs	r7, #0
    15b6:	2005      	movs	r0, #5
    15b8:	f8c4 8618 	str.w	r8, [r4, #1560]	; 0x618
    15bc:	f8c4 7614 	str.w	r7, [r4, #1556]	; 0x614
    15c0:	f003 f9da 	bl	4978 <nrfx_busy_wait>
    15c4:	4640      	mov	r0, r8
    15c6:	f8c4 8614 	str.w	r8, [r4, #1556]	; 0x614
    15ca:	f003 f9d5 	bl	4978 <nrfx_busy_wait>
    15ce:	f8c4 7614 	str.w	r7, [r4, #1556]	; 0x614
    15d2:	f8c4 7618 	str.w	r7, [r4, #1560]	; 0x618
    15d6:	4630      	mov	r0, r6
    15d8:	462b      	mov	r3, r5
    15da:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    15de:	2100      	movs	r1, #0
    15e0:	4718      	bx	r3
    15e2:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    15e6:	2200      	movs	r2, #0
    15e8:	f8c3 2614 	str.w	r2, [r3, #1556]	; 0x614
    15ec:	e7f3      	b.n	15d6 <onoff_start+0x4e>
    15ee:	bf00      	nop
    15f0:	0000564a 	.word	0x0000564a

000015f4 <onoff_stop>:
    15f4:	4b08      	ldr	r3, [pc, #32]	; (1618 <onoff_stop+0x24>)
    15f6:	b570      	push	{r4, r5, r6, lr}
    15f8:	1ac3      	subs	r3, r0, r3
    15fa:	460d      	mov	r5, r1
    15fc:	4907      	ldr	r1, [pc, #28]	; (161c <onoff_stop+0x28>)
    15fe:	109b      	asrs	r3, r3, #2
    1600:	4604      	mov	r4, r0
    1602:	4359      	muls	r1, r3
    1604:	2240      	movs	r2, #64	; 0x40
    1606:	4806      	ldr	r0, [pc, #24]	; (1620 <onoff_stop+0x2c>)
    1608:	f003 f87b 	bl	4702 <stop>
    160c:	462b      	mov	r3, r5
    160e:	4601      	mov	r1, r0
    1610:	4620      	mov	r0, r4
    1612:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    1616:	4718      	bx	r3
    1618:	200002e4 	.word	0x200002e4
    161c:	b6db6db7 	.word	0xb6db6db7
    1620:	00004f78 	.word	0x00004f78

00001624 <onoff_start>:
    1624:	2340      	movs	r3, #64	; 0x40
    1626:	b573      	push	{r0, r1, r4, r5, r6, lr}
    1628:	4c0b      	ldr	r4, [pc, #44]	; (1658 <onoff_start+0x34>)
    162a:	9300      	str	r3, [sp, #0]
    162c:	1b04      	subs	r4, r0, r4
    162e:	460b      	mov	r3, r1
    1630:	460d      	mov	r5, r1
    1632:	490a      	ldr	r1, [pc, #40]	; (165c <onoff_start+0x38>)
    1634:	10a4      	asrs	r4, r4, #2
    1636:	4361      	muls	r1, r4
    1638:	4606      	mov	r6, r0
    163a:	4a09      	ldr	r2, [pc, #36]	; (1660 <onoff_start+0x3c>)
    163c:	4809      	ldr	r0, [pc, #36]	; (1664 <onoff_start+0x40>)
    163e:	f003 f88c 	bl	475a <async_start>
    1642:	1e01      	subs	r1, r0, #0
    1644:	da05      	bge.n	1652 <onoff_start+0x2e>
    1646:	4630      	mov	r0, r6
    1648:	462b      	mov	r3, r5
    164a:	b002      	add	sp, #8
    164c:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    1650:	4718      	bx	r3
    1652:	b002      	add	sp, #8
    1654:	bd70      	pop	{r4, r5, r6, pc}
    1656:	bf00      	nop
    1658:	200002e4 	.word	0x200002e4
    165c:	b6db6db7 	.word	0xb6db6db7
    1660:	000047c5 	.word	0x000047c5
    1664:	00004f78 	.word	0x00004f78

00001668 <generic_hfclk_stop>:
    1668:	b510      	push	{r4, lr}
    166a:	f3ef 8411 	mrs	r4, BASEPRI
    166e:	2320      	movs	r3, #32
    1670:	f383 8812 	msr	BASEPRI_MAX, r3
    1674:	f3bf 8f6f 	isb	sy
    1678:	4a07      	ldr	r2, [pc, #28]	; (1698 <generic_hfclk_stop+0x30>)
    167a:	6813      	ldr	r3, [r2, #0]
    167c:	f023 0102 	bic.w	r1, r3, #2
    1680:	07db      	lsls	r3, r3, #31
    1682:	6011      	str	r1, [r2, #0]
    1684:	d402      	bmi.n	168c <generic_hfclk_stop+0x24>
    1686:	2001      	movs	r0, #1
    1688:	f003 fa3c 	bl	4b04 <nrfx_clock_stop>
    168c:	f384 8811 	msr	BASEPRI, r4
    1690:	f3bf 8f6f 	isb	sy
    1694:	bd10      	pop	{r4, pc}
    1696:	bf00      	nop
    1698:	20000384 	.word	0x20000384

0000169c <clk_init>:
    169c:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    16a0:	2200      	movs	r2, #0
    16a2:	2101      	movs	r1, #1
    16a4:	4606      	mov	r6, r0
    16a6:	2005      	movs	r0, #5
    16a8:	f7ff fbec 	bl	e84 <z_arm_irq_priority_set>
    16ac:	4811      	ldr	r0, [pc, #68]	; (16f4 <clk_init+0x58>)
    16ae:	f000 ffed 	bl	268c <nrfx_clock_init>
    16b2:	4b11      	ldr	r3, [pc, #68]	; (16f8 <clk_init+0x5c>)
    16b4:	4298      	cmp	r0, r3
    16b6:	d119      	bne.n	16ec <clk_init+0x50>
    16b8:	f000 fff8 	bl	26ac <nrfx_clock_enable>
    16bc:	2400      	movs	r4, #0
    16be:	f04f 091c 	mov.w	r9, #28
    16c2:	270c      	movs	r7, #12
    16c4:	f8df 8034 	ldr.w	r8, [pc, #52]	; 16fc <clk_init+0x60>
    16c8:	6935      	ldr	r5, [r6, #16]
    16ca:	4641      	mov	r1, r8
    16cc:	fb09 5004 	mla	r0, r9, r4, r5
    16d0:	f002 ff01 	bl	44d6 <onoff_manager_init>
    16d4:	2800      	cmp	r0, #0
    16d6:	db07      	blt.n	16e8 <clk_init+0x4c>
    16d8:	2301      	movs	r3, #1
    16da:	fb07 5504 	mla	r5, r7, r4, r5
    16de:	441c      	add	r4, r3
    16e0:	2c04      	cmp	r4, #4
    16e2:	67ab      	str	r3, [r5, #120]	; 0x78
    16e4:	d1f0      	bne.n	16c8 <clk_init+0x2c>
    16e6:	2000      	movs	r0, #0
    16e8:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
    16ec:	f06f 0004 	mvn.w	r0, #4
    16f0:	e7fa      	b.n	16e8 <clk_init+0x4c>
    16f2:	bf00      	nop
    16f4:	000017f9 	.word	0x000017f9
    16f8:	0bad0000 	.word	0x0bad0000
    16fc:	0000523c 	.word	0x0000523c

00001700 <api_blocking_start>:
    1700:	b51f      	push	{r0, r1, r2, r3, r4, lr}
    1702:	2200      	movs	r2, #0
    1704:	2301      	movs	r3, #1
    1706:	e9cd 2302 	strd	r2, r3, [sp, #8]
    170a:	466b      	mov	r3, sp
    170c:	4a08      	ldr	r2, [pc, #32]	; (1730 <api_blocking_start+0x30>)
    170e:	f8cd d000 	str.w	sp, [sp]
    1712:	f8cd d004 	str.w	sp, [sp, #4]
    1716:	f003 f84e 	bl	47b6 <api_start>
    171a:	2800      	cmp	r0, #0
    171c:	db05      	blt.n	172a <api_blocking_start+0x2a>
    171e:	f44f 4280 	mov.w	r2, #16384	; 0x4000
    1722:	2300      	movs	r3, #0
    1724:	4668      	mov	r0, sp
    1726:	f001 fe03 	bl	3330 <z_impl_k_sem_take>
    172a:	b005      	add	sp, #20
    172c:	f85d fb04 	ldr.w	pc, [sp], #4
    1730:	000047fb 	.word	0x000047fb

00001734 <clkstarted_handle.constprop.0>:
    1734:	220c      	movs	r2, #12
    1736:	4b10      	ldr	r3, [pc, #64]	; (1778 <clkstarted_handle.constprop.0+0x44>)
    1738:	4601      	mov	r1, r0
    173a:	fb02 3300 	mla	r3, r2, r0, r3
    173e:	2000      	movs	r0, #0
    1740:	b430      	push	{r4, r5}
    1742:	e9d3 521c 	ldrd	r5, r2, [r3, #112]	; 0x70
    1746:	6718      	str	r0, [r3, #112]	; 0x70
    1748:	f3ef 8011 	mrs	r0, BASEPRI
    174c:	2420      	movs	r4, #32
    174e:	f384 8812 	msr	BASEPRI_MAX, r4
    1752:	f3bf 8f6f 	isb	sy
    1756:	6f9c      	ldr	r4, [r3, #120]	; 0x78
    1758:	f004 04c0 	and.w	r4, r4, #192	; 0xc0
    175c:	f044 0402 	orr.w	r4, r4, #2
    1760:	679c      	str	r4, [r3, #120]	; 0x78
    1762:	f380 8811 	msr	BASEPRI, r0
    1766:	f3bf 8f6f 	isb	sy
    176a:	b11d      	cbz	r5, 1774 <clkstarted_handle.constprop.0+0x40>
    176c:	462b      	mov	r3, r5
    176e:	bc30      	pop	{r4, r5}
    1770:	4802      	ldr	r0, [pc, #8]	; (177c <clkstarted_handle.constprop.0+0x48>)
    1772:	4718      	bx	r3
    1774:	bc30      	pop	{r4, r5}
    1776:	4770      	bx	lr
    1778:	200002e4 	.word	0x200002e4
    177c:	00004f78 	.word	0x00004f78

00001780 <generic_hfclk_start>:
    1780:	b410      	push	{r4}
    1782:	f3ef 8211 	mrs	r2, BASEPRI
    1786:	2320      	movs	r3, #32
    1788:	f383 8812 	msr	BASEPRI_MAX, r3
    178c:	f3bf 8f6f 	isb	sy
    1790:	4817      	ldr	r0, [pc, #92]	; (17f0 <generic_hfclk_start+0x70>)
    1792:	6801      	ldr	r1, [r0, #0]
    1794:	f041 0402 	orr.w	r4, r1, #2
    1798:	6004      	str	r4, [r0, #0]
    179a:	07c8      	lsls	r0, r1, #31
    179c:	d407      	bmi.n	17ae <generic_hfclk_start+0x2e>
    179e:	f382 8811 	msr	BASEPRI, r2
    17a2:	f3bf 8f6f 	isb	sy
    17a6:	2001      	movs	r0, #1
    17a8:	bc10      	pop	{r4}
    17aa:	f000 bf97 	b.w	26dc <nrfx_clock_start>
    17ae:	f04f 2150 	mov.w	r1, #1342197760	; 0x50005000
    17b2:	f8d1 040c 	ldr.w	r0, [r1, #1036]	; 0x40c
    17b6:	f8d1 140c 	ldr.w	r1, [r1, #1036]	; 0x40c
    17ba:	07c9      	lsls	r1, r1, #31
    17bc:	d5ef      	bpl.n	179e <generic_hfclk_start+0x1e>
    17be:	f3ef 8011 	mrs	r0, BASEPRI
    17c2:	f383 8812 	msr	BASEPRI_MAX, r3
    17c6:	f3bf 8f6f 	isb	sy
    17ca:	490a      	ldr	r1, [pc, #40]	; (17f4 <generic_hfclk_start+0x74>)
    17cc:	6f8b      	ldr	r3, [r1, #120]	; 0x78
    17ce:	f003 03c0 	and.w	r3, r3, #192	; 0xc0
    17d2:	f043 0302 	orr.w	r3, r3, #2
    17d6:	678b      	str	r3, [r1, #120]	; 0x78
    17d8:	f380 8811 	msr	BASEPRI, r0
    17dc:	f3bf 8f6f 	isb	sy
    17e0:	f382 8811 	msr	BASEPRI, r2
    17e4:	f3bf 8f6f 	isb	sy
    17e8:	2000      	movs	r0, #0
    17ea:	bc10      	pop	{r4}
    17ec:	f7ff bfa2 	b.w	1734 <clkstarted_handle.constprop.0>
    17f0:	20000384 	.word	0x20000384
    17f4:	200002e4 	.word	0x200002e4

000017f8 <clock_event_handler>:
    17f8:	2806      	cmp	r0, #6
    17fa:	d812      	bhi.n	1822 <clock_event_handler+0x2a>
    17fc:	e8df f000 	tbb	[pc, r0]
    1800:	11110f04 	.word	0x11110f04
    1804:	0d11      	.short	0x0d11
    1806:	0b          	.byte	0x0b
    1807:	00          	.byte	0x00
    1808:	4b06      	ldr	r3, [pc, #24]	; (1824 <clock_event_handler+0x2c>)
    180a:	6f98      	ldr	r0, [r3, #120]	; 0x78
    180c:	f010 0007 	ands.w	r0, r0, #7
    1810:	d107      	bne.n	1822 <clock_event_handler+0x2a>
    1812:	f7ff bf8f 	b.w	1734 <clkstarted_handle.constprop.0>
    1816:	2002      	movs	r0, #2
    1818:	e7fb      	b.n	1812 <clock_event_handler+0x1a>
    181a:	2003      	movs	r0, #3
    181c:	e7f9      	b.n	1812 <clock_event_handler+0x1a>
    181e:	2001      	movs	r0, #1
    1820:	e7f7      	b.n	1812 <clock_event_handler+0x1a>
    1822:	4770      	bx	lr
    1824:	200002e4 	.word	0x200002e4

00001828 <z_nrf_clock_control_lf_on>:
    1828:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    182c:	2201      	movs	r2, #1
    182e:	4607      	mov	r7, r0
    1830:	4936      	ldr	r1, [pc, #216]	; (190c <z_nrf_clock_control_lf_on+0xe4>)
    1832:	e8d1 3fef 	ldaex	r3, [r1]
    1836:	e8c1 2fe0 	stlex	r0, r2, [r1]
    183a:	2800      	cmp	r0, #0
    183c:	d1f9      	bne.n	1832 <z_nrf_clock_control_lf_on+0xa>
    183e:	b933      	cbnz	r3, 184e <z_nrf_clock_control_lf_on+0x26>
    1840:	4933      	ldr	r1, [pc, #204]	; (1910 <z_nrf_clock_control_lf_on+0xe8>)
    1842:	4834      	ldr	r0, [pc, #208]	; (1914 <z_nrf_clock_control_lf_on+0xec>)
    1844:	604b      	str	r3, [r1, #4]
    1846:	60cb      	str	r3, [r1, #12]
    1848:	608a      	str	r2, [r1, #8]
    184a:	f002 fe57 	bl	44fc <onoff_request>
    184e:	1e7b      	subs	r3, r7, #1
    1850:	2b01      	cmp	r3, #1
    1852:	d82b      	bhi.n	18ac <z_nrf_clock_control_lf_on+0x84>
    1854:	2f01      	cmp	r7, #1
    1856:	d107      	bne.n	1868 <z_nrf_clock_control_lf_on+0x40>
    1858:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    185c:	f8d3 341c 	ldr.w	r3, [r3, #1052]	; 0x41c
    1860:	f003 0303 	and.w	r3, r3, #3
    1864:	2b02      	cmp	r3, #2
    1866:	d021      	beq.n	18ac <z_nrf_clock_control_lf_on+0x84>
    1868:	f003 fa11 	bl	4c8e <k_is_in_isr>
    186c:	4605      	mov	r5, r0
    186e:	b9f8      	cbnz	r0, 18b0 <z_nrf_clock_control_lf_on+0x88>
    1870:	4b29      	ldr	r3, [pc, #164]	; (1918 <z_nrf_clock_control_lf_on+0xf0>)
    1872:	781b      	ldrb	r3, [r3, #0]
    1874:	b1e3      	cbz	r3, 18b0 <z_nrf_clock_control_lf_on+0x88>
    1876:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    187a:	2202      	movs	r2, #2
    187c:	4606      	mov	r6, r0
    187e:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    1882:	f04f 2450 	mov.w	r4, #1342197760	; 0x50005000
    1886:	f8df 8094 	ldr.w	r8, [pc, #148]	; 191c <z_nrf_clock_control_lf_on+0xf4>
    188a:	f8d4 2418 	ldr.w	r2, [r4, #1048]	; 0x418
    188e:	f8d4 3418 	ldr.w	r3, [r4, #1048]	; 0x418
    1892:	03d2      	lsls	r2, r2, #15
    1894:	d515      	bpl.n	18c2 <z_nrf_clock_control_lf_on+0x9a>
    1896:	f003 0303 	and.w	r3, r3, #3
    189a:	2b02      	cmp	r3, #2
    189c:	d001      	beq.n	18a2 <z_nrf_clock_control_lf_on+0x7a>
    189e:	2f01      	cmp	r7, #1
    18a0:	d10f      	bne.n	18c2 <z_nrf_clock_control_lf_on+0x9a>
    18a2:	b36d      	cbz	r5, 1900 <z_nrf_clock_control_lf_on+0xd8>
    18a4:	f386 8811 	msr	BASEPRI, r6
    18a8:	f3bf 8f6f 	isb	sy
    18ac:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    18b0:	f3ef 8611 	mrs	r6, BASEPRI
    18b4:	2320      	movs	r3, #32
    18b6:	f383 8812 	msr	BASEPRI_MAX, r3
    18ba:	f3bf 8f6f 	isb	sy
    18be:	2501      	movs	r5, #1
    18c0:	e7df      	b.n	1882 <z_nrf_clock_control_lf_on+0x5a>
    18c2:	b1c5      	cbz	r5, 18f6 <z_nrf_clock_control_lf_on+0xce>
    18c4:	4630      	mov	r0, r6
    18c6:	f002 fec8 	bl	465a <arch_cpu_atomic_idle>
    18ca:	f8d4 3518 	ldr.w	r3, [r4, #1304]	; 0x518
    18ce:	b2db      	uxtb	r3, r3
    18d0:	2b01      	cmp	r3, #1
    18d2:	d1da      	bne.n	188a <z_nrf_clock_control_lf_on+0x62>
    18d4:	f8d4 2104 	ldr.w	r2, [r4, #260]	; 0x104
    18d8:	2a00      	cmp	r2, #0
    18da:	d0d6      	beq.n	188a <z_nrf_clock_control_lf_on+0x62>
    18dc:	2200      	movs	r2, #0
    18de:	f8c4 2104 	str.w	r2, [r4, #260]	; 0x104
    18e2:	f8d4 2104 	ldr.w	r2, [r4, #260]	; 0x104
    18e6:	2202      	movs	r2, #2
    18e8:	f8c4 2518 	str.w	r2, [r4, #1304]	; 0x518
    18ec:	2220      	movs	r2, #32
    18ee:	f8c8 2180 	str.w	r2, [r8, #384]	; 0x180
    18f2:	60a3      	str	r3, [r4, #8]
    18f4:	e7c9      	b.n	188a <z_nrf_clock_control_lf_on+0x62>
    18f6:	2100      	movs	r1, #0
    18f8:	2021      	movs	r0, #33	; 0x21
    18fa:	f002 f807 	bl	390c <z_impl_k_sleep>
    18fe:	e7e4      	b.n	18ca <z_nrf_clock_control_lf_on+0xa2>
    1900:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    1904:	2202      	movs	r2, #2
    1906:	f8c3 2304 	str.w	r2, [r3, #772]	; 0x304
    190a:	e7cf      	b.n	18ac <z_nrf_clock_control_lf_on+0x84>
    190c:	200002e0 	.word	0x200002e0
    1910:	200002d0 	.word	0x200002d0
    1914:	20000300 	.word	0x20000300
    1918:	200003f5 	.word	0x200003f5
    191c:	e000e100 	.word	0xe000e100

00001920 <uart_console_init>:
    1920:	b508      	push	{r3, lr}
    1922:	4807      	ldr	r0, [pc, #28]	; (1940 <uart_console_init+0x20>)
    1924:	f003 f975 	bl	4c12 <z_impl_device_is_ready>
    1928:	b138      	cbz	r0, 193a <uart_console_init+0x1a>
    192a:	4806      	ldr	r0, [pc, #24]	; (1944 <uart_console_init+0x24>)
    192c:	f7ff fd46 	bl	13bc <__stdout_hook_install>
    1930:	4804      	ldr	r0, [pc, #16]	; (1944 <uart_console_init+0x24>)
    1932:	f7fe ff25 	bl	780 <__printk_hook_install>
    1936:	2000      	movs	r0, #0
    1938:	bd08      	pop	{r3, pc}
    193a:	f06f 0012 	mvn.w	r0, #18
    193e:	e7fb      	b.n	1938 <uart_console_init+0x18>
    1940:	00004fb4 	.word	0x00004fb4
    1944:	00001949 	.word	0x00001949

00001948 <console_out>:
    1948:	280a      	cmp	r0, #10
    194a:	b538      	push	{r3, r4, r5, lr}
    194c:	4604      	mov	r4, r0
    194e:	4d07      	ldr	r5, [pc, #28]	; (196c <console_out+0x24>)
    1950:	d104      	bne.n	195c <console_out+0x14>
    1952:	68ab      	ldr	r3, [r5, #8]
    1954:	210d      	movs	r1, #13
    1956:	4628      	mov	r0, r5
    1958:	685b      	ldr	r3, [r3, #4]
    195a:	4798      	blx	r3
    195c:	68ab      	ldr	r3, [r5, #8]
    195e:	4803      	ldr	r0, [pc, #12]	; (196c <console_out+0x24>)
    1960:	685b      	ldr	r3, [r3, #4]
    1962:	b2e1      	uxtb	r1, r4
    1964:	4798      	blx	r3
    1966:	4620      	mov	r0, r4
    1968:	bd38      	pop	{r3, r4, r5, pc}
    196a:	bf00      	nop
    196c:	00004fb4 	.word	0x00004fb4

00001970 <gpio_nrfx_pin_interrupt_configure>:
    1970:	b5f0      	push	{r4, r5, r6, r7, lr}
    1972:	6840      	ldr	r0, [r0, #4]
    1974:	f001 041f 	and.w	r4, r1, #31
    1978:	7b05      	ldrb	r5, [r0, #12]
    197a:	b087      	sub	sp, #28
    197c:	ea44 1445 	orr.w	r4, r4, r5, lsl #5
    1980:	6905      	ldr	r5, [r0, #16]
    1982:	2d00      	cmp	r5, #0
    1984:	d063      	beq.n	1a4e <gpio_nrfx_pin_interrupt_configure+0xde>
    1986:	f5b2 1f00 	cmp.w	r2, #2097152	; 0x200000
    198a:	f100 0510 	add.w	r5, r0, #16
    198e:	d106      	bne.n	199e <gpio_nrfx_pin_interrupt_configure+0x2e>
    1990:	4621      	mov	r1, r4
    1992:	4628      	mov	r0, r5
    1994:	f003 f936 	bl	4c04 <nrfx_gpiote_trigger_disable>
    1998:	2000      	movs	r0, #0
    199a:	b007      	add	sp, #28
    199c:	bdf0      	pop	{r4, r5, r6, r7, pc}
    199e:	2700      	movs	r7, #0
    19a0:	f5b2 0f80 	cmp.w	r2, #4194304	; 0x400000
    19a4:	ae01      	add	r6, sp, #4
    19a6:	9701      	str	r7, [sp, #4]
    19a8:	6077      	str	r7, [r6, #4]
    19aa:	d139      	bne.n	1a20 <gpio_nrfx_pin_interrupt_configure+0xb0>
    19ac:	f1b3 7f00 	cmp.w	r3, #33554432	; 0x2000000
    19b0:	bf14      	ite	ne
    19b2:	2305      	movne	r3, #5
    19b4:	2304      	moveq	r3, #4
    19b6:	f88d 3004 	strb.w	r3, [sp, #4]
    19ba:	2300      	movs	r3, #0
    19bc:	e9cd 6304 	strd	r6, r3, [sp, #16]
    19c0:	9303      	str	r3, [sp, #12]
    19c2:	6883      	ldr	r3, [r0, #8]
    19c4:	fa23 f101 	lsr.w	r1, r3, r1
    19c8:	f011 0101 	ands.w	r1, r1, #1
    19cc:	d11a      	bne.n	1a04 <gpio_nrfx_pin_interrupt_configure+0x94>
    19ce:	f1b2 7fa0 	cmp.w	r2, #20971520	; 0x1400000
    19d2:	d117      	bne.n	1a04 <gpio_nrfx_pin_interrupt_configure+0x94>
    19d4:	f004 031f 	and.w	r3, r4, #31
    19d8:	0962      	lsrs	r2, r4, #5
    19da:	f103 0380 	add.w	r3, r3, #128	; 0x80
    19de:	d02a      	beq.n	1a36 <gpio_nrfx_pin_interrupt_configure+0xc6>
    19e0:	2a01      	cmp	r2, #1
    19e2:	d13a      	bne.n	1a5a <gpio_nrfx_pin_interrupt_configure+0xea>
    19e4:	4a1e      	ldr	r2, [pc, #120]	; (1a60 <gpio_nrfx_pin_interrupt_configure+0xf0>)
    19e6:	f852 3023 	ldr.w	r3, [r2, r3, lsl #2]
    19ea:	07db      	lsls	r3, r3, #31
    19ec:	d40a      	bmi.n	1a04 <gpio_nrfx_pin_interrupt_configure+0x94>
    19ee:	f10d 0603 	add.w	r6, sp, #3
    19f2:	4632      	mov	r2, r6
    19f4:	4621      	mov	r1, r4
    19f6:	4628      	mov	r0, r5
    19f8:	f001 f994 	bl	2d24 <nrfx_gpiote_channel_get>
    19fc:	4b19      	ldr	r3, [pc, #100]	; (1a64 <gpio_nrfx_pin_interrupt_configure+0xf4>)
    19fe:	4298      	cmp	r0, r3
    1a00:	d01b      	beq.n	1a3a <gpio_nrfx_pin_interrupt_configure+0xca>
    1a02:	9602      	str	r6, [sp, #8]
    1a04:	4621      	mov	r1, r4
    1a06:	4628      	mov	r0, r5
    1a08:	aa03      	add	r2, sp, #12
    1a0a:	f001 f847 	bl	2a9c <nrfx_gpiote_input_configure>
    1a0e:	4b16      	ldr	r3, [pc, #88]	; (1a68 <gpio_nrfx_pin_interrupt_configure+0xf8>)
    1a10:	4298      	cmp	r0, r3
    1a12:	d11f      	bne.n	1a54 <gpio_nrfx_pin_interrupt_configure+0xe4>
    1a14:	2201      	movs	r2, #1
    1a16:	4621      	mov	r1, r4
    1a18:	4628      	mov	r0, r5
    1a1a:	f001 f9e5 	bl	2de8 <nrfx_gpiote_trigger_enable>
    1a1e:	e7bb      	b.n	1998 <gpio_nrfx_pin_interrupt_configure+0x28>
    1a20:	f1b3 6fc0 	cmp.w	r3, #100663296	; 0x6000000
    1a24:	d005      	beq.n	1a32 <gpio_nrfx_pin_interrupt_configure+0xc2>
    1a26:	f1b3 7f00 	cmp.w	r3, #33554432	; 0x2000000
    1a2a:	bf14      	ite	ne
    1a2c:	2301      	movne	r3, #1
    1a2e:	2302      	moveq	r3, #2
    1a30:	e7c1      	b.n	19b6 <gpio_nrfx_pin_interrupt_configure+0x46>
    1a32:	2303      	movs	r3, #3
    1a34:	e7bf      	b.n	19b6 <gpio_nrfx_pin_interrupt_configure+0x46>
    1a36:	4a0d      	ldr	r2, [pc, #52]	; (1a6c <gpio_nrfx_pin_interrupt_configure+0xfc>)
    1a38:	e7d5      	b.n	19e6 <gpio_nrfx_pin_interrupt_configure+0x76>
    1a3a:	4631      	mov	r1, r6
    1a3c:	4628      	mov	r0, r5
    1a3e:	f001 f9cd 	bl	2ddc <nrfx_gpiote_channel_alloc>
    1a42:	4b09      	ldr	r3, [pc, #36]	; (1a68 <gpio_nrfx_pin_interrupt_configure+0xf8>)
    1a44:	4298      	cmp	r0, r3
    1a46:	d0dc      	beq.n	1a02 <gpio_nrfx_pin_interrupt_configure+0x92>
    1a48:	f06f 000b 	mvn.w	r0, #11
    1a4c:	e7a5      	b.n	199a <gpio_nrfx_pin_interrupt_configure+0x2a>
    1a4e:	f06f 0085 	mvn.w	r0, #133	; 0x85
    1a52:	e7a2      	b.n	199a <gpio_nrfx_pin_interrupt_configure+0x2a>
    1a54:	f06f 0015 	mvn.w	r0, #21
    1a58:	e79f      	b.n	199a <gpio_nrfx_pin_interrupt_configure+0x2a>
    1a5a:	f851 3023 	ldr.w	r3, [r1, r3, lsl #2]
    1a5e:	deff      	udf	#255	; 0xff
    1a60:	50842800 	.word	0x50842800
    1a64:	0bad0004 	.word	0x0bad0004
    1a68:	0bad0000 	.word	0x0bad0000
    1a6c:	50842500 	.word	0x50842500

00001a70 <gpio_nrfx_init>:
    1a70:	b538      	push	{r3, r4, r5, lr}
    1a72:	6845      	ldr	r5, [r0, #4]
    1a74:	692b      	ldr	r3, [r5, #16]
    1a76:	b1b3      	cbz	r3, 1aa6 <gpio_nrfx_init+0x36>
    1a78:	3510      	adds	r5, #16
    1a7a:	4628      	mov	r0, r5
    1a7c:	f001 f99e 	bl	2dbc <nrfx_gpiote_init_check>
    1a80:	4604      	mov	r4, r0
    1a82:	b980      	cbnz	r0, 1aa6 <gpio_nrfx_init+0x36>
    1a84:	4601      	mov	r1, r0
    1a86:	4628      	mov	r0, r5
    1a88:	f001 f966 	bl	2d58 <nrfx_gpiote_init>
    1a8c:	4b08      	ldr	r3, [pc, #32]	; (1ab0 <gpio_nrfx_init+0x40>)
    1a8e:	4298      	cmp	r0, r3
    1a90:	d10b      	bne.n	1aaa <gpio_nrfx_init+0x3a>
    1a92:	4622      	mov	r2, r4
    1a94:	4628      	mov	r0, r5
    1a96:	4907      	ldr	r1, [pc, #28]	; (1ab4 <gpio_nrfx_init+0x44>)
    1a98:	f001 f93e 	bl	2d18 <nrfx_gpiote_global_callback_set>
    1a9c:	4622      	mov	r2, r4
    1a9e:	2105      	movs	r1, #5
    1aa0:	200d      	movs	r0, #13
    1aa2:	f7ff f9ef 	bl	e84 <z_arm_irq_priority_set>
    1aa6:	2000      	movs	r0, #0
    1aa8:	bd38      	pop	{r3, r4, r5, pc}
    1aaa:	f06f 0004 	mvn.w	r0, #4
    1aae:	e7fb      	b.n	1aa8 <gpio_nrfx_init+0x38>
    1ab0:	0bad0000 	.word	0x0bad0000
    1ab4:	00001ab9 	.word	0x00001ab9

00001ab8 <nrfx_gpio_handler>:
    1ab8:	0942      	lsrs	r2, r0, #5
    1aba:	4603      	mov	r3, r0
    1abc:	b570      	push	{r4, r5, r6, lr}
    1abe:	d002      	beq.n	1ac6 <nrfx_gpio_handler+0xe>
    1ac0:	2a01      	cmp	r2, #1
    1ac2:	d017      	beq.n	1af4 <nrfx_gpio_handler+0x3c>
    1ac4:	bd70      	pop	{r4, r5, r6, pc}
    1ac6:	4e0d      	ldr	r6, [pc, #52]	; (1afc <nrfx_gpio_handler+0x44>)
    1ac8:	6932      	ldr	r2, [r6, #16]
    1aca:	6851      	ldr	r1, [r2, #4]
    1acc:	2900      	cmp	r1, #0
    1ace:	d0f9      	beq.n	1ac4 <nrfx_gpio_handler+0xc>
    1ad0:	2501      	movs	r5, #1
    1ad2:	f003 031f 	and.w	r3, r3, #31
    1ad6:	680c      	ldr	r4, [r1, #0]
    1ad8:	409d      	lsls	r5, r3
    1ada:	2900      	cmp	r1, #0
    1adc:	d0f2      	beq.n	1ac4 <nrfx_gpio_handler+0xc>
    1ade:	688a      	ldr	r2, [r1, #8]
    1ae0:	402a      	ands	r2, r5
    1ae2:	d002      	beq.n	1aea <nrfx_gpio_handler+0x32>
    1ae4:	4630      	mov	r0, r6
    1ae6:	684b      	ldr	r3, [r1, #4]
    1ae8:	4798      	blx	r3
    1aea:	b12c      	cbz	r4, 1af8 <nrfx_gpio_handler+0x40>
    1aec:	6823      	ldr	r3, [r4, #0]
    1aee:	4621      	mov	r1, r4
    1af0:	461c      	mov	r4, r3
    1af2:	e7f2      	b.n	1ada <nrfx_gpio_handler+0x22>
    1af4:	4e02      	ldr	r6, [pc, #8]	; (1b00 <nrfx_gpio_handler+0x48>)
    1af6:	e7e7      	b.n	1ac8 <nrfx_gpio_handler+0x10>
    1af8:	4623      	mov	r3, r4
    1afa:	e7f8      	b.n	1aee <nrfx_gpio_handler+0x36>
    1afc:	00004fa0 	.word	0x00004fa0
    1b00:	00004f8c 	.word	0x00004f8c

00001b04 <gpio_nrfx_pin_configure>:
    1b04:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    1b08:	f240 3506 	movw	r5, #774	; 0x306
    1b0c:	6846      	ldr	r6, [r0, #4]
    1b0e:	06d0      	lsls	r0, r2, #27
    1b10:	bf48      	it	mi
    1b12:	2003      	movmi	r0, #3
    1b14:	7b33      	ldrb	r3, [r6, #12]
    1b16:	ea02 0505 	and.w	r5, r2, r5
    1b1a:	bf58      	it	pl
    1b1c:	f3c2 1040 	ubfxpl	r0, r2, #5, #1
    1b20:	b087      	sub	sp, #28
    1b22:	f001 071f 	and.w	r7, r1, #31
    1b26:	f5b5 7f83 	cmp.w	r5, #262	; 0x106
    1b2a:	4614      	mov	r4, r2
    1b2c:	ea47 1743 	orr.w	r7, r7, r3, lsl #5
    1b30:	f88d 0003 	strb.w	r0, [sp, #3]
    1b34:	d043      	beq.n	1bbe <gpio_nrfx_pin_configure+0xba>
    1b36:	d80f      	bhi.n	1b58 <gpio_nrfx_pin_configure+0x54>
    1b38:	2d06      	cmp	r5, #6
    1b3a:	d018      	beq.n	1b6e <gpio_nrfx_pin_configure+0x6a>
    1b3c:	d807      	bhi.n	1b4e <gpio_nrfx_pin_configure+0x4a>
    1b3e:	b1b5      	cbz	r5, 1b6e <gpio_nrfx_pin_configure+0x6a>
    1b40:	2d02      	cmp	r5, #2
    1b42:	d03e      	beq.n	1bc2 <gpio_nrfx_pin_configure+0xbe>
    1b44:	f06f 0015 	mvn.w	r0, #21
    1b48:	b007      	add	sp, #28
    1b4a:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    1b4e:	f5b5 7f80 	cmp.w	r5, #256	; 0x100
    1b52:	d1f7      	bne.n	1b44 <gpio_nrfx_pin_configure+0x40>
    1b54:	2501      	movs	r5, #1
    1b56:	e00a      	b.n	1b6e <gpio_nrfx_pin_configure+0x6a>
    1b58:	f240 2202 	movw	r2, #514	; 0x202
    1b5c:	4295      	cmp	r5, r2
    1b5e:	d032      	beq.n	1bc6 <gpio_nrfx_pin_configure+0xc2>
    1b60:	f5b5 7f40 	cmp.w	r5, #768	; 0x300
    1b64:	d031      	beq.n	1bca <gpio_nrfx_pin_configure+0xc6>
    1b66:	f5b5 7f00 	cmp.w	r5, #512	; 0x200
    1b6a:	d1eb      	bne.n	1b44 <gpio_nrfx_pin_configure+0x40>
    1b6c:	2502      	movs	r5, #2
    1b6e:	0322      	lsls	r2, r4, #12
    1b70:	d52d      	bpl.n	1bce <gpio_nrfx_pin_configure+0xca>
    1b72:	2301      	movs	r3, #1
    1b74:	6872      	ldr	r2, [r6, #4]
    1b76:	408b      	lsls	r3, r1
    1b78:	6093      	str	r3, [r2, #8]
    1b7a:	6932      	ldr	r2, [r6, #16]
    1b7c:	bb82      	cbnz	r2, 1be0 <gpio_nrfx_pin_configure+0xdc>
    1b7e:	f007 031f 	and.w	r3, r7, #31
    1b82:	097f      	lsrs	r7, r7, #5
    1b84:	d02a      	beq.n	1bdc <gpio_nrfx_pin_configure+0xd8>
    1b86:	2f01      	cmp	r7, #1
    1b88:	d177      	bne.n	1c7a <gpio_nrfx_pin_configure+0x176>
    1b8a:	4a3e      	ldr	r2, [pc, #248]	; (1c84 <gpio_nrfx_pin_configure+0x180>)
    1b8c:	eb02 0283 	add.w	r2, r2, r3, lsl #2
    1b90:	f484 3380 	eor.w	r3, r4, #65536	; 0x10000
    1b94:	f8d2 1200 	ldr.w	r1, [r2, #512]	; 0x200
    1b98:	f3c3 4300 	ubfx	r3, r3, #16, #1
    1b9c:	f3c4 4440 	ubfx	r4, r4, #17, #1
    1ba0:	ea44 0443 	orr.w	r4, r4, r3, lsl #1
    1ba4:	f421 6170 	bic.w	r1, r1, #3840	; 0xf00
    1ba8:	ea44 0480 	orr.w	r4, r4, r0, lsl #2
    1bac:	f021 010f 	bic.w	r1, r1, #15
    1bb0:	ea44 2305 	orr.w	r3, r4, r5, lsl #8
    1bb4:	430b      	orrs	r3, r1
    1bb6:	f8c2 3200 	str.w	r3, [r2, #512]	; 0x200
    1bba:	2000      	movs	r0, #0
    1bbc:	e7c4      	b.n	1b48 <gpio_nrfx_pin_configure+0x44>
    1bbe:	2507      	movs	r5, #7
    1bc0:	e7d5      	b.n	1b6e <gpio_nrfx_pin_configure+0x6a>
    1bc2:	2504      	movs	r5, #4
    1bc4:	e7d3      	b.n	1b6e <gpio_nrfx_pin_configure+0x6a>
    1bc6:	2505      	movs	r5, #5
    1bc8:	e7d1      	b.n	1b6e <gpio_nrfx_pin_configure+0x6a>
    1bca:	2503      	movs	r5, #3
    1bcc:	e7cf      	b.n	1b6e <gpio_nrfx_pin_configure+0x6a>
    1bce:	0363      	lsls	r3, r4, #13
    1bd0:	bf41      	itttt	mi
    1bd2:	2301      	movmi	r3, #1
    1bd4:	6872      	ldrmi	r2, [r6, #4]
    1bd6:	408b      	lslmi	r3, r1
    1bd8:	60d3      	strmi	r3, [r2, #12]
    1bda:	e7ce      	b.n	1b7a <gpio_nrfx_pin_configure+0x76>
    1bdc:	4a2a      	ldr	r2, [pc, #168]	; (1c88 <gpio_nrfx_pin_configure+0x184>)
    1bde:	e7d5      	b.n	1b8c <gpio_nrfx_pin_configure+0x88>
    1be0:	3610      	adds	r6, #16
    1be2:	4639      	mov	r1, r7
    1be4:	4630      	mov	r0, r6
    1be6:	f10d 0202 	add.w	r2, sp, #2
    1bea:	f001 f89b 	bl	2d24 <nrfx_gpiote_channel_get>
    1bee:	f414 3f40 	tst.w	r4, #196608	; 0x30000
    1bf2:	4680      	mov	r8, r0
    1bf4:	d10c      	bne.n	1c10 <gpio_nrfx_pin_configure+0x10c>
    1bf6:	4639      	mov	r1, r7
    1bf8:	4630      	mov	r0, r6
    1bfa:	f003 f801 	bl	4c00 <nrfx_gpiote_pin_uninit>
    1bfe:	4b23      	ldr	r3, [pc, #140]	; (1c8c <gpio_nrfx_pin_configure+0x188>)
    1c00:	4598      	cmp	r8, r3
    1c02:	d1da      	bne.n	1bba <gpio_nrfx_pin_configure+0xb6>
    1c04:	4630      	mov	r0, r6
    1c06:	f89d 1002 	ldrb.w	r1, [sp, #2]
    1c0a:	f001 f8e1 	bl	2dd0 <nrfx_gpiote_channel_free>
    1c0e:	e7d4      	b.n	1bba <gpio_nrfx_pin_configure+0xb6>
    1c10:	f04f 0900 	mov.w	r9, #0
    1c14:	ab01      	add	r3, sp, #4
    1c16:	4639      	mov	r1, r7
    1c18:	4630      	mov	r0, r6
    1c1a:	aa03      	add	r2, sp, #12
    1c1c:	e9cd 3904 	strd	r3, r9, [sp, #16]
    1c20:	e9cd 9901 	strd	r9, r9, [sp, #4]
    1c24:	f8cd 900c 	str.w	r9, [sp, #12]
    1c28:	f000 ff38 	bl	2a9c <nrfx_gpiote_input_configure>
    1c2c:	4b17      	ldr	r3, [pc, #92]	; (1c8c <gpio_nrfx_pin_configure+0x188>)
    1c2e:	4298      	cmp	r0, r3
    1c30:	d188      	bne.n	1b44 <gpio_nrfx_pin_configure+0x40>
    1c32:	f414 3300 	ands.w	r3, r4, #131072	; 0x20000
    1c36:	d015      	beq.n	1c64 <gpio_nrfx_pin_configure+0x160>
    1c38:	f89d 3003 	ldrb.w	r3, [sp, #3]
    1c3c:	f484 3480 	eor.w	r4, r4, #65536	; 0x10000
    1c40:	f3c4 4400 	ubfx	r4, r4, #16, #1
    1c44:	f88d 300e 	strb.w	r3, [sp, #14]
    1c48:	4639      	mov	r1, r7
    1c4a:	464b      	mov	r3, r9
    1c4c:	4630      	mov	r0, r6
    1c4e:	aa03      	add	r2, sp, #12
    1c50:	f88d 500c 	strb.w	r5, [sp, #12]
    1c54:	f88d 400d 	strb.w	r4, [sp, #13]
    1c58:	f000 ffdc 	bl	2c14 <nrfx_gpiote_output_configure>
    1c5c:	4b0b      	ldr	r3, [pc, #44]	; (1c8c <gpio_nrfx_pin_configure+0x188>)
    1c5e:	4298      	cmp	r0, r3
    1c60:	d0cd      	beq.n	1bfe <gpio_nrfx_pin_configure+0xfa>
    1c62:	e76f      	b.n	1b44 <gpio_nrfx_pin_configure+0x40>
    1c64:	e9cd 3304 	strd	r3, r3, [sp, #16]
    1c68:	4639      	mov	r1, r7
    1c6a:	f10d 0303 	add.w	r3, sp, #3
    1c6e:	4630      	mov	r0, r6
    1c70:	aa03      	add	r2, sp, #12
    1c72:	9303      	str	r3, [sp, #12]
    1c74:	f000 ff12 	bl	2a9c <nrfx_gpiote_input_configure>
    1c78:	e7f0      	b.n	1c5c <gpio_nrfx_pin_configure+0x158>
    1c7a:	3380      	adds	r3, #128	; 0x80
    1c7c:	f852 3023 	ldr.w	r3, [r2, r3, lsl #2]
    1c80:	deff      	udf	#255	; 0xff
    1c82:	bf00      	nop
    1c84:	50842800 	.word	0x50842800
    1c88:	50842500 	.word	0x50842500
    1c8c:	0bad0000 	.word	0x0bad0000

00001c90 <nrf_gpio_pin_port_decode>:
    1c90:	6803      	ldr	r3, [r0, #0]
    1c92:	f003 021f 	and.w	r2, r3, #31
    1c96:	095b      	lsrs	r3, r3, #5
    1c98:	6002      	str	r2, [r0, #0]
    1c9a:	d004      	beq.n	1ca6 <nrf_gpio_pin_port_decode+0x16>
    1c9c:	2b01      	cmp	r3, #1
    1c9e:	4803      	ldr	r0, [pc, #12]	; (1cac <nrf_gpio_pin_port_decode+0x1c>)
    1ca0:	bf18      	it	ne
    1ca2:	2000      	movne	r0, #0
    1ca4:	4770      	bx	lr
    1ca6:	4802      	ldr	r0, [pc, #8]	; (1cb0 <nrf_gpio_pin_port_decode+0x20>)
    1ca8:	4770      	bx	lr
    1caa:	bf00      	nop
    1cac:	50842800 	.word	0x50842800
    1cb0:	50842500 	.word	0x50842500

00001cb4 <pinctrl_configure_pins>:
    1cb4:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    1cb8:	4615      	mov	r5, r2
    1cba:	4683      	mov	fp, r0
    1cbc:	f240 18ff 	movw	r8, #511	; 0x1ff
    1cc0:	f8df 9188 	ldr.w	r9, [pc, #392]	; 1e4c <pinctrl_configure_pins+0x198>
    1cc4:	f8df a188 	ldr.w	sl, [pc, #392]	; 1e50 <pinctrl_configure_pins+0x19c>
    1cc8:	b085      	sub	sp, #20
    1cca:	eb00 0181 	add.w	r1, r0, r1, lsl #2
    1cce:	4559      	cmp	r1, fp
    1cd0:	d103      	bne.n	1cda <pinctrl_configure_pins+0x26>
    1cd2:	2000      	movs	r0, #0
    1cd4:	b005      	add	sp, #20
    1cd6:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    1cda:	f8db 3000 	ldr.w	r3, [fp]
    1cde:	f3c3 22c3 	ubfx	r2, r3, #11, #4
    1ce2:	2a08      	cmp	r2, #8
    1ce4:	f3c3 0408 	ubfx	r4, r3, #0, #9
    1ce8:	f200 80aa 	bhi.w	1e40 <pinctrl_configure_pins+0x18c>
    1cec:	0c9b      	lsrs	r3, r3, #18
    1cee:	4544      	cmp	r4, r8
    1cf0:	bf08      	it	eq
    1cf2:	f04f 34ff 	moveq.w	r4, #4294967295	; 0xffffffff
    1cf6:	f819 7002 	ldrb.w	r7, [r9, r2]
    1cfa:	2b22      	cmp	r3, #34	; 0x22
    1cfc:	f200 80a3 	bhi.w	1e46 <pinctrl_configure_pins+0x192>
    1d00:	e8df f003 	tbb	[pc, r3]
    1d04:	221f1912 	.word	0x221f1912
    1d08:	a1222b25 	.word	0xa1222b25
    1d0c:	3aa1a1a1 	.word	0x3aa1a1a1
    1d10:	a1a1a167 	.word	0xa1a1a167
    1d14:	a1a1a1a1 	.word	0xa1a1a1a1
    1d18:	7f6aa1a1 	.word	0x7f6aa1a1
    1d1c:	a1a18582 	.word	0xa1a18582
    1d20:	928f88a1 	.word	0x928f88a1
    1d24:	9895      	.short	0x9895
    1d26:	9b          	.byte	0x9b
    1d27:	00          	.byte	0x00
    1d28:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    1d2c:	1c60      	adds	r0, r4, #1
    1d2e:	d15d      	bne.n	1dec <pinctrl_configure_pins+0x138>
    1d30:	f10b 0b04 	add.w	fp, fp, #4
    1d34:	e7cb      	b.n	1cce <pinctrl_configure_pins+0x1a>
    1d36:	f8c5 4514 	str.w	r4, [r5, #1300]	; 0x514
    1d3a:	1c62      	adds	r2, r4, #1
    1d3c:	d0f8      	beq.n	1d30 <pinctrl_configure_pins+0x7c>
    1d3e:	2600      	movs	r6, #0
    1d40:	e05d      	b.n	1dfe <pinctrl_configure_pins+0x14a>
    1d42:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    1d46:	e7f1      	b.n	1d2c <pinctrl_configure_pins+0x78>
    1d48:	f8c5 4510 	str.w	r4, [r5, #1296]	; 0x510
    1d4c:	e7f5      	b.n	1d3a <pinctrl_configure_pins+0x86>
    1d4e:	1c63      	adds	r3, r4, #1
    1d50:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    1d54:	d0ec      	beq.n	1d30 <pinctrl_configure_pins+0x7c>
    1d56:	2600      	movs	r6, #0
    1d58:	e004      	b.n	1d64 <pinctrl_configure_pins+0xb0>
    1d5a:	1c66      	adds	r6, r4, #1
    1d5c:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    1d60:	d0e6      	beq.n	1d30 <pinctrl_configure_pins+0x7c>
    1d62:	2601      	movs	r6, #1
    1d64:	a803      	add	r0, sp, #12
    1d66:	9403      	str	r4, [sp, #12]
    1d68:	f7ff ff92 	bl	1c90 <nrf_gpio_pin_port_decode>
    1d6c:	2201      	movs	r2, #1
    1d6e:	9b03      	ldr	r3, [sp, #12]
    1d70:	fa02 f303 	lsl.w	r3, r2, r3
    1d74:	60c3      	str	r3, [r0, #12]
    1d76:	e008      	b.n	1d8a <pinctrl_configure_pins+0xd6>
    1d78:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    1d7c:	2f00      	cmp	r7, #0
    1d7e:	d1dc      	bne.n	1d3a <pinctrl_configure_pins+0x86>
    1d80:	1c63      	adds	r3, r4, #1
    1d82:	d0d5      	beq.n	1d30 <pinctrl_configure_pins+0x7c>
    1d84:	2600      	movs	r6, #0
    1d86:	2706      	movs	r7, #6
    1d88:	4632      	mov	r2, r6
    1d8a:	f8db 3000 	ldr.w	r3, [fp]
    1d8e:	9403      	str	r4, [sp, #12]
    1d90:	f403 4000 	and.w	r0, r3, #32768	; 0x8000
    1d94:	2800      	cmp	r0, #0
    1d96:	bf18      	it	ne
    1d98:	2200      	movne	r2, #0
    1d9a:	a803      	add	r0, sp, #12
    1d9c:	bf18      	it	ne
    1d9e:	2601      	movne	r6, #1
    1da0:	9301      	str	r3, [sp, #4]
    1da2:	9200      	str	r2, [sp, #0]
    1da4:	f7ff ff74 	bl	1c90 <nrf_gpio_pin_port_decode>
    1da8:	9c03      	ldr	r4, [sp, #12]
    1daa:	9b01      	ldr	r3, [sp, #4]
    1dac:	eb00 0084 	add.w	r0, r0, r4, lsl #2
    1db0:	f8d0 4200 	ldr.w	r4, [r0, #512]	; 0x200
    1db4:	f3c3 2c41 	ubfx	ip, r3, #9, #2
    1db8:	9a00      	ldr	r2, [sp, #0]
    1dba:	023b      	lsls	r3, r7, #8
    1dbc:	ea43 038c 	orr.w	r3, r3, ip, lsl #2
    1dc0:	4313      	orrs	r3, r2
    1dc2:	ea04 040a 	and.w	r4, r4, sl
    1dc6:	4323      	orrs	r3, r4
    1dc8:	ea43 0346 	orr.w	r3, r3, r6, lsl #1
    1dcc:	f8c0 3200 	str.w	r3, [r0, #512]	; 0x200
    1dd0:	e7ae      	b.n	1d30 <pinctrl_configure_pins+0x7c>
    1dd2:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    1dd6:	e7d1      	b.n	1d7c <pinctrl_configure_pins+0xc8>
    1dd8:	f8c5 4560 	str.w	r4, [r5, #1376]	; 0x560
    1ddc:	1c60      	adds	r0, r4, #1
    1dde:	f8db 3000 	ldr.w	r3, [fp]
    1de2:	d0a5      	beq.n	1d30 <pinctrl_configure_pins+0x7c>
    1de4:	f3c3 4300 	ubfx	r3, r3, #16, #1
    1de8:	2b00      	cmp	r3, #0
    1dea:	d0ba      	beq.n	1d62 <pinctrl_configure_pins+0xae>
    1dec:	2601      	movs	r6, #1
    1dee:	a803      	add	r0, sp, #12
    1df0:	9403      	str	r4, [sp, #12]
    1df2:	f7ff ff4d 	bl	1c90 <nrf_gpio_pin_port_decode>
    1df6:	9b03      	ldr	r3, [sp, #12]
    1df8:	fa06 f303 	lsl.w	r3, r6, r3
    1dfc:	6083      	str	r3, [r0, #8]
    1dfe:	4632      	mov	r2, r6
    1e00:	e7c3      	b.n	1d8a <pinctrl_configure_pins+0xd6>
    1e02:	f8c5 4564 	str.w	r4, [r5, #1380]	; 0x564
    1e06:	e7e9      	b.n	1ddc <pinctrl_configure_pins+0x128>
    1e08:	f8c5 4568 	str.w	r4, [r5, #1384]	; 0x568
    1e0c:	e7e6      	b.n	1ddc <pinctrl_configure_pins+0x128>
    1e0e:	f8c5 456c 	str.w	r4, [r5, #1388]	; 0x56c
    1e12:	e7e3      	b.n	1ddc <pinctrl_configure_pins+0x128>
    1e14:	f8c5 4524 	str.w	r4, [r5, #1316]	; 0x524
    1e18:	1c62      	adds	r2, r4, #1
    1e1a:	d089      	beq.n	1d30 <pinctrl_configure_pins+0x7c>
    1e1c:	2601      	movs	r6, #1
    1e1e:	2200      	movs	r2, #0
    1e20:	e7b3      	b.n	1d8a <pinctrl_configure_pins+0xd6>
    1e22:	f8c5 4528 	str.w	r4, [r5, #1320]	; 0x528
    1e26:	e781      	b.n	1d2c <pinctrl_configure_pins+0x78>
    1e28:	f8c5 4530 	str.w	r4, [r5, #1328]	; 0x530
    1e2c:	e7f4      	b.n	1e18 <pinctrl_configure_pins+0x164>
    1e2e:	f8c5 4534 	str.w	r4, [r5, #1332]	; 0x534
    1e32:	e7f1      	b.n	1e18 <pinctrl_configure_pins+0x164>
    1e34:	f8c5 4538 	str.w	r4, [r5, #1336]	; 0x538
    1e38:	e7ee      	b.n	1e18 <pinctrl_configure_pins+0x164>
    1e3a:	f8c5 453c 	str.w	r4, [r5, #1340]	; 0x53c
    1e3e:	e775      	b.n	1d2c <pinctrl_configure_pins+0x78>
    1e40:	f06f 0015 	mvn.w	r0, #21
    1e44:	e746      	b.n	1cd4 <pinctrl_configure_pins+0x20>
    1e46:	f06f 0085 	mvn.w	r0, #133	; 0x85
    1e4a:	e743      	b.n	1cd4 <pinctrl_configure_pins+0x20>
    1e4c:	00005671 	.word	0x00005671
    1e50:	fffcf0f0 	.word	0xfffcf0f0

00001e54 <uarte_nrfx_poll_out>:
    1e54:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    1e58:	4604      	mov	r4, r0
    1e5a:	460d      	mov	r5, r1
    1e5c:	6847      	ldr	r7, [r0, #4]
    1e5e:	f002 ff16 	bl	4c8e <k_is_in_isr>
    1e62:	f04f 0820 	mov.w	r8, #32
    1e66:	b988      	cbnz	r0, 1e8c <uarte_nrfx_poll_out+0x38>
    1e68:	4b26      	ldr	r3, [pc, #152]	; (1f04 <uarte_nrfx_poll_out+0xb0>)
    1e6a:	781b      	ldrb	r3, [r3, #0]
    1e6c:	b173      	cbz	r3, 1e8c <uarte_nrfx_poll_out+0x38>
    1e6e:	2664      	movs	r6, #100	; 0x64
    1e70:	6860      	ldr	r0, [r4, #4]
    1e72:	f002 fd3f 	bl	48f4 <is_tx_ready.isra.0>
    1e76:	b9f0      	cbnz	r0, 1eb6 <uarte_nrfx_poll_out+0x62>
    1e78:	2001      	movs	r0, #1
    1e7a:	f002 fd7d 	bl	4978 <nrfx_busy_wait>
    1e7e:	3e01      	subs	r6, #1
    1e80:	d1f6      	bne.n	1e70 <uarte_nrfx_poll_out+0x1c>
    1e82:	2100      	movs	r1, #0
    1e84:	2021      	movs	r0, #33	; 0x21
    1e86:	f001 fd41 	bl	390c <z_impl_k_sleep>
    1e8a:	e7f0      	b.n	1e6e <uarte_nrfx_poll_out+0x1a>
    1e8c:	f3ef 8611 	mrs	r6, BASEPRI
    1e90:	4631      	mov	r1, r6
    1e92:	f388 8812 	msr	BASEPRI_MAX, r8
    1e96:	f3bf 8f6f 	isb	sy
    1e9a:	6860      	ldr	r0, [r4, #4]
    1e9c:	f002 fd2a 	bl	48f4 <is_tx_ready.isra.0>
    1ea0:	b9a8      	cbnz	r0, 1ece <uarte_nrfx_poll_out+0x7a>
    1ea2:	f386 8811 	msr	BASEPRI, r6
    1ea6:	f3bf 8f6f 	isb	sy
    1eaa:	e7ef      	b.n	1e8c <uarte_nrfx_poll_out+0x38>
    1eac:	f386 8811 	msr	BASEPRI, r6
    1eb0:	f3bf 8f6f 	isb	sy
    1eb4:	e7e5      	b.n	1e82 <uarte_nrfx_poll_out+0x2e>
    1eb6:	f3ef 8611 	mrs	r6, BASEPRI
    1eba:	4631      	mov	r1, r6
    1ebc:	f388 8812 	msr	BASEPRI_MAX, r8
    1ec0:	f3bf 8f6f 	isb	sy
    1ec4:	6860      	ldr	r0, [r4, #4]
    1ec6:	f002 fd15 	bl	48f4 <is_tx_ready.isra.0>
    1eca:	2800      	cmp	r0, #0
    1ecc:	d0ee      	beq.n	1eac <uarte_nrfx_poll_out+0x58>
    1ece:	69fb      	ldr	r3, [r7, #28]
    1ed0:	2000      	movs	r0, #0
    1ed2:	701d      	strb	r5, [r3, #0]
    1ed4:	6863      	ldr	r3, [r4, #4]
    1ed6:	69fa      	ldr	r2, [r7, #28]
    1ed8:	681b      	ldr	r3, [r3, #0]
    1eda:	f8c3 2544 	str.w	r2, [r3, #1348]	; 0x544
    1ede:	2201      	movs	r2, #1
    1ee0:	f8c3 2548 	str.w	r2, [r3, #1352]	; 0x548
    1ee4:	f8c3 0120 	str.w	r0, [r3, #288]	; 0x120
    1ee8:	f8d3 4120 	ldr.w	r4, [r3, #288]	; 0x120
    1eec:	f8c3 0158 	str.w	r0, [r3, #344]	; 0x158
    1ef0:	f8d3 0158 	ldr.w	r0, [r3, #344]	; 0x158
    1ef4:	609a      	str	r2, [r3, #8]
    1ef6:	f381 8811 	msr	BASEPRI, r1
    1efa:	f3bf 8f6f 	isb	sy
    1efe:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    1f02:	bf00      	nop
    1f04:	200003f5 	.word	0x200003f5

00001f08 <uarte_0_init>:
    1f08:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    1f0a:	4605      	mov	r5, r0
    1f0c:	2200      	movs	r2, #0
    1f0e:	2101      	movs	r1, #1
    1f10:	2008      	movs	r0, #8
    1f12:	f7fe ffb7 	bl	e84 <z_arm_irq_priority_set>
    1f16:	2008      	movs	r0, #8
    1f18:	f7fe ff98 	bl	e4c <arch_irq_enable>
    1f1c:	686b      	ldr	r3, [r5, #4]
    1f1e:	691a      	ldr	r2, [r3, #16]
    1f20:	6818      	ldr	r0, [r3, #0]
    1f22:	f8c0 2524 	str.w	r2, [r0, #1316]	; 0x524
    1f26:	7d99      	ldrb	r1, [r3, #22]
    1f28:	7d5a      	ldrb	r2, [r3, #21]
    1f2a:	430a      	orrs	r2, r1
    1f2c:	8b19      	ldrh	r1, [r3, #24]
    1f2e:	7d1b      	ldrb	r3, [r3, #20]
    1f30:	430b      	orrs	r3, r1
    1f32:	4313      	orrs	r3, r2
    1f34:	f8c0 356c 	str.w	r3, [r0, #1388]	; 0x56c
    1f38:	686e      	ldr	r6, [r5, #4]
    1f3a:	e9d6 4300 	ldrd	r4, r3, [r6]
    1f3e:	f013 0301 	ands.w	r3, r3, #1
    1f42:	d048      	beq.n	1fd6 <uarte_0_init+0xce>
    1f44:	692f      	ldr	r7, [r5, #16]
    1f46:	f107 0008 	add.w	r0, r7, #8
    1f4a:	f002 fd28 	bl	499e <nrfx_gppi_channel_alloc>
    1f4e:	4b30      	ldr	r3, [pc, #192]	; (2010 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x10>)
    1f50:	4298      	cmp	r0, r3
    1f52:	d15a      	bne.n	200a <CONFIG_NRF_SPU_RAM_REGION_SIZE+0xa>
    1f54:	7a38      	ldrb	r0, [r7, #8]
    1f56:	f104 020c 	add.w	r2, r4, #12
    1f5a:	f504 7190 	add.w	r1, r4, #288	; 0x120
    1f5e:	f002 fd17 	bl	4990 <nrfx_gppi_channel_endpoints_setup>
    1f62:	7a38      	ldrb	r0, [r7, #8]
    1f64:	2701      	movs	r7, #1
    1f66:	fa07 f000 	lsl.w	r0, r7, r0
    1f6a:	f000 fb89 	bl	2680 <nrfx_gppi_channels_enable>
    1f6e:	2308      	movs	r3, #8
    1f70:	f8c4 3500 	str.w	r3, [r4, #1280]	; 0x500
    1f74:	69f3      	ldr	r3, [r6, #28]
    1f76:	f8c4 3544 	str.w	r3, [r4, #1348]	; 0x544
    1f7a:	2300      	movs	r3, #0
    1f7c:	f8c4 3548 	str.w	r3, [r4, #1352]	; 0x548
    1f80:	60a7      	str	r7, [r4, #8]
    1f82:	f8d4 3158 	ldr.w	r3, [r4, #344]	; 0x158
    1f86:	2b00      	cmp	r3, #0
    1f88:	d0fb      	beq.n	1f82 <uarte_0_init+0x7a>
    1f8a:	2100      	movs	r1, #0
    1f8c:	f8c4 1500 	str.w	r1, [r4, #1280]	; 0x500
    1f90:	686b      	ldr	r3, [r5, #4]
    1f92:	aa01      	add	r2, sp, #4
    1f94:	68dc      	ldr	r4, [r3, #12]
    1f96:	4620      	mov	r0, r4
    1f98:	f002 fc7f 	bl	489a <pinctrl_lookup_state>
    1f9c:	2800      	cmp	r0, #0
    1f9e:	db05      	blt.n	1fac <uarte_0_init+0xa4>
    1fa0:	9b01      	ldr	r3, [sp, #4]
    1fa2:	6822      	ldr	r2, [r4, #0]
    1fa4:	7919      	ldrb	r1, [r3, #4]
    1fa6:	6818      	ldr	r0, [r3, #0]
    1fa8:	f7ff fe84 	bl	1cb4 <pinctrl_configure_pins>
    1fac:	2108      	movs	r1, #8
    1fae:	686a      	ldr	r2, [r5, #4]
    1fb0:	6813      	ldr	r3, [r2, #0]
    1fb2:	f8c3 1500 	str.w	r1, [r3, #1280]	; 0x500
    1fb6:	7a11      	ldrb	r1, [r2, #8]
    1fb8:	b951      	cbnz	r1, 1fd0 <uarte_0_init+0xc8>
    1fba:	6a12      	ldr	r2, [r2, #32]
    1fbc:	f8c3 2534 	str.w	r2, [r3, #1332]	; 0x534
    1fc0:	2201      	movs	r2, #1
    1fc2:	f8c3 2538 	str.w	r2, [r3, #1336]	; 0x538
    1fc6:	f8c3 1110 	str.w	r1, [r3, #272]	; 0x110
    1fca:	f8d3 1110 	ldr.w	r1, [r3, #272]	; 0x110
    1fce:	601a      	str	r2, [r3, #0]
    1fd0:	2000      	movs	r0, #0
    1fd2:	b003      	add	sp, #12
    1fd4:	bdf0      	pop	{r4, r5, r6, r7, pc}
    1fd6:	2208      	movs	r2, #8
    1fd8:	f8c4 2500 	str.w	r2, [r4, #1280]	; 0x500
    1fdc:	69f2      	ldr	r2, [r6, #28]
    1fde:	f8c4 2544 	str.w	r2, [r4, #1348]	; 0x544
    1fe2:	f8c4 3548 	str.w	r3, [r4, #1352]	; 0x548
    1fe6:	2301      	movs	r3, #1
    1fe8:	60a3      	str	r3, [r4, #8]
    1fea:	f8d4 3120 	ldr.w	r3, [r4, #288]	; 0x120
    1fee:	2b00      	cmp	r3, #0
    1ff0:	d0fb      	beq.n	1fea <uarte_0_init+0xe2>
    1ff2:	2300      	movs	r3, #0
    1ff4:	f8c4 3120 	str.w	r3, [r4, #288]	; 0x120
    1ff8:	f8d4 3120 	ldr.w	r3, [r4, #288]	; 0x120
    1ffc:	2301      	movs	r3, #1
    1ffe:	60e3      	str	r3, [r4, #12]
    2000:	f44f 7380 	mov.w	r3, #256	; 0x100
    2004:	f8c4 3304 	str.w	r3, [r4, #772]	; 0x304
    2008:	e7bb      	b.n	1f82 <uarte_0_init+0x7a>
    200a:	f06f 0004 	mvn.w	r0, #4
    200e:	e7e0      	b.n	1fd2 <uarte_0_init+0xca>
    2010:	0bad0000 	.word	0x0bad0000

00002014 <compare_int_lock>:
    2014:	2301      	movs	r3, #1
    2016:	4083      	lsls	r3, r0
    2018:	b570      	push	{r4, r5, r6, lr}
    201a:	43dc      	mvns	r4, r3
    201c:	4a0b      	ldr	r2, [pc, #44]	; (204c <compare_int_lock+0x38>)
    201e:	e8d2 1fef 	ldaex	r1, [r2]
    2022:	ea01 0504 	and.w	r5, r1, r4
    2026:	e8c2 5fe6 	stlex	r6, r5, [r2]
    202a:	2e00      	cmp	r6, #0
    202c:	d1f7      	bne.n	201e <compare_int_lock+0xa>
    202e:	f44f 3280 	mov.w	r2, #65536	; 0x10000
    2032:	4082      	lsls	r2, r0
    2034:	4806      	ldr	r0, [pc, #24]	; (2050 <compare_int_lock+0x3c>)
    2036:	f8c0 2308 	str.w	r2, [r0, #776]	; 0x308
    203a:	f3bf 8f5f 	dmb	sy
    203e:	f3bf 8f6f 	isb	sy
    2042:	420b      	tst	r3, r1
    2044:	bf14      	ite	ne
    2046:	2001      	movne	r0, #1
    2048:	2000      	moveq	r0, #0
    204a:	bd70      	pop	{r4, r5, r6, pc}
    204c:	200003b0 	.word	0x200003b0
    2050:	50015000 	.word	0x50015000

00002054 <sys_clock_timeout_handler>:
    2054:	b470      	push	{r4, r5, r6}
    2056:	490e      	ldr	r1, [pc, #56]	; (2090 <sys_clock_timeout_handler+0x3c>)
    2058:	f022 467f 	bic.w	r6, r2, #4278190080	; 0xff000000
    205c:	e9d1 3400 	ldrd	r3, r4, [r1]
    2060:	1ad0      	subs	r0, r2, r3
    2062:	18c3      	adds	r3, r0, r3
    2064:	f144 0400 	adc.w	r4, r4, #0
    2068:	e9c1 3400 	strd	r3, r4, [r1]
    206c:	f5a6 1300 	sub.w	r3, r6, #2097152	; 0x200000
    2070:	f5b3 0f40 	cmp.w	r3, #12582912	; 0xc00000
    2074:	d209      	bcs.n	208a <sys_clock_timeout_handler+0x36>
    2076:	4b07      	ldr	r3, [pc, #28]	; (2094 <sys_clock_timeout_handler+0x40>)
    2078:	681b      	ldr	r3, [r3, #0]
    207a:	0a1a      	lsrs	r2, r3, #8
    207c:	061b      	lsls	r3, r3, #24
    207e:	199c      	adds	r4, r3, r6
    2080:	4b05      	ldr	r3, [pc, #20]	; (2098 <sys_clock_timeout_handler+0x44>)
    2082:	f142 0500 	adc.w	r5, r2, #0
    2086:	e9c3 4500 	strd	r4, r5, [r3]
    208a:	bc70      	pop	{r4, r5, r6}
    208c:	f001 bdc2 	b.w	3c14 <sys_clock_announce>
    2090:	200000c8 	.word	0x200000c8
    2094:	200003b4 	.word	0x200003b4
    2098:	200000d0 	.word	0x200000d0

0000209c <compare_int_unlock>:
    209c:	b1d9      	cbz	r1, 20d6 <compare_int_unlock+0x3a>
    209e:	2301      	movs	r3, #1
    20a0:	4a0d      	ldr	r2, [pc, #52]	; (20d8 <compare_int_unlock+0x3c>)
    20a2:	4083      	lsls	r3, r0
    20a4:	e8d2 cfef 	ldaex	ip, [r2]
    20a8:	ea4c 0c03 	orr.w	ip, ip, r3
    20ac:	e8c2 cfe1 	stlex	r1, ip, [r2]
    20b0:	2900      	cmp	r1, #0
    20b2:	d1f7      	bne.n	20a4 <compare_int_unlock+0x8>
    20b4:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    20b8:	4a08      	ldr	r2, [pc, #32]	; (20dc <compare_int_unlock+0x40>)
    20ba:	4083      	lsls	r3, r0
    20bc:	f8c2 3304 	str.w	r3, [r2, #772]	; 0x304
    20c0:	4b07      	ldr	r3, [pc, #28]	; (20e0 <compare_int_unlock+0x44>)
    20c2:	e8d3 3faf 	lda	r3, [r3]
    20c6:	40c3      	lsrs	r3, r0
    20c8:	07db      	lsls	r3, r3, #31
    20ca:	bf42      	ittt	mi
    20cc:	f44f 1200 	movmi.w	r2, #2097152	; 0x200000
    20d0:	4b04      	ldrmi	r3, [pc, #16]	; (20e4 <compare_int_unlock+0x48>)
    20d2:	f8c3 2100 	strmi.w	r2, [r3, #256]	; 0x100
    20d6:	4770      	bx	lr
    20d8:	200003b0 	.word	0x200003b0
    20dc:	50015000 	.word	0x50015000
    20e0:	200003ac 	.word	0x200003ac
    20e4:	e000e100 	.word	0xe000e100

000020e8 <z_nrf_rtc_timer_read>:
    20e8:	4b0d      	ldr	r3, [pc, #52]	; (2120 <z_nrf_rtc_timer_read+0x38>)
    20ea:	6818      	ldr	r0, [r3, #0]
    20ec:	0a01      	lsrs	r1, r0, #8
    20ee:	0600      	lsls	r0, r0, #24
    20f0:	f3bf 8f5f 	dmb	sy
    20f4:	4b0b      	ldr	r3, [pc, #44]	; (2124 <z_nrf_rtc_timer_read+0x3c>)
    20f6:	f8d3 3504 	ldr.w	r3, [r3, #1284]	; 0x504
    20fa:	1818      	adds	r0, r3, r0
    20fc:	f141 0100 	adc.w	r1, r1, #0
    2100:	f5b3 1f80 	cmp.w	r3, #1048576	; 0x100000
    2104:	d20a      	bcs.n	211c <z_nrf_rtc_timer_read+0x34>
    2106:	4b08      	ldr	r3, [pc, #32]	; (2128 <z_nrf_rtc_timer_read+0x40>)
    2108:	e9d3 2300 	ldrd	r2, r3, [r3]
    210c:	4290      	cmp	r0, r2
    210e:	eb71 0303 	sbcs.w	r3, r1, r3
    2112:	d203      	bcs.n	211c <z_nrf_rtc_timer_read+0x34>
    2114:	f110 7080 	adds.w	r0, r0, #16777216	; 0x1000000
    2118:	f141 0100 	adc.w	r1, r1, #0
    211c:	4770      	bx	lr
    211e:	bf00      	nop
    2120:	200003b4 	.word	0x200003b4
    2124:	50015000 	.word	0x50015000
    2128:	200000d0 	.word	0x200000d0

0000212c <compare_set>:
    212c:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    2130:	b085      	sub	sp, #20
    2132:	4616      	mov	r6, r2
    2134:	461f      	mov	r7, r3
    2136:	4604      	mov	r4, r0
    2138:	f89d a040 	ldrb.w	sl, [sp, #64]	; 0x40
    213c:	f7ff ff6a 	bl	2014 <compare_int_lock>
    2140:	9001      	str	r0, [sp, #4]
    2142:	f7ff ffd1 	bl	20e8 <z_nrf_rtc_timer_read>
    2146:	42b0      	cmp	r0, r6
    2148:	eb71 0307 	sbcs.w	r3, r1, r7
    214c:	d252      	bcs.n	21f4 <compare_set+0xc8>
    214e:	4b3b      	ldr	r3, [pc, #236]	; (223c <compare_set+0x110>)
    2150:	1a30      	subs	r0, r6, r0
    2152:	eb67 0101 	sbc.w	r1, r7, r1
    2156:	4298      	cmp	r0, r3
    2158:	f171 0100 	sbcs.w	r1, r1, #0
    215c:	d24d      	bcs.n	21fa <compare_set+0xce>
    215e:	4b38      	ldr	r3, [pc, #224]	; (2240 <compare_set+0x114>)
    2160:	eb03 1304 	add.w	r3, r3, r4, lsl #4
    2164:	e9d3 2302 	ldrd	r2, r3, [r3, #8]
    2168:	429f      	cmp	r7, r3
    216a:	bf08      	it	eq
    216c:	4296      	cmpeq	r6, r2
    216e:	d058      	beq.n	2222 <compare_set+0xf6>
    2170:	f44f 3880 	mov.w	r8, #65536	; 0x10000
    2174:	4933      	ldr	r1, [pc, #204]	; (2244 <compare_set+0x118>)
    2176:	fa08 f804 	lsl.w	r8, r8, r4
    217a:	4620      	mov	r0, r4
    217c:	f026 4b7f 	bic.w	fp, r6, #4278190080	; 0xff000000
    2180:	f8c1 8348 	str.w	r8, [r1, #840]	; 0x348
    2184:	f002 fbe7 	bl	4956 <event_clear>
    2188:	f04f 0903 	mov.w	r9, #3
    218c:	4658      	mov	r0, fp
    218e:	f104 0550 	add.w	r5, r4, #80	; 0x50
    2192:	00ad      	lsls	r5, r5, #2
    2194:	b2ad      	uxth	r5, r5
    2196:	f105 2550 	add.w	r5, r5, #1342197760	; 0x50005000
    219a:	f504 73a8 	add.w	r3, r4, #336	; 0x150
    219e:	f505 3580 	add.w	r5, r5, #65536	; 0x10000
    21a2:	9302      	str	r3, [sp, #8]
    21a4:	9a02      	ldr	r2, [sp, #8]
    21a6:	f020 437f 	bic.w	r3, r0, #4278190080	; 0xff000000
    21aa:	f841 3022 	str.w	r3, [r1, r2, lsl #2]
    21ae:	f8c1 8344 	str.w	r8, [r1, #836]	; 0x344
    21b2:	f8d1 3504 	ldr.w	r3, [r1, #1284]	; 0x504
    21b6:	4a24      	ldr	r2, [pc, #144]	; (2248 <compare_set+0x11c>)
    21b8:	1ac0      	subs	r0, r0, r3
    21ba:	3803      	subs	r0, #3
    21bc:	f020 407f 	bic.w	r0, r0, #4278190080	; 0xff000000
    21c0:	4290      	cmp	r0, r2
    21c2:	d92e      	bls.n	2222 <compare_set+0xf6>
    21c4:	6828      	ldr	r0, [r5, #0]
    21c6:	b168      	cbz	r0, 21e4 <compare_set+0xb8>
    21c8:	f8d1 3504 	ldr.w	r3, [r1, #1284]	; 0x504
    21cc:	eba3 000b 	sub.w	r0, r3, fp
    21d0:	f020 407f 	bic.w	r0, r0, #4278190080	; 0xff000000
    21d4:	f5b0 0f00 	cmp.w	r0, #8388608	; 0x800000
    21d8:	9303      	str	r3, [sp, #12]
    21da:	d922      	bls.n	2222 <compare_set+0xf6>
    21dc:	4620      	mov	r0, r4
    21de:	f002 fbba 	bl	4956 <event_clear>
    21e2:	9b03      	ldr	r3, [sp, #12]
    21e4:	f1ba 0f00 	cmp.w	sl, #0
    21e8:	d107      	bne.n	21fa <compare_set+0xce>
    21ea:	eb09 0003 	add.w	r0, r9, r3
    21ee:	f109 0901 	add.w	r9, r9, #1
    21f2:	e7d7      	b.n	21a4 <compare_set+0x78>
    21f4:	f1ba 0f00 	cmp.w	sl, #0
    21f8:	d009      	beq.n	220e <compare_set+0xe2>
    21fa:	f06f 0515 	mvn.w	r5, #21
    21fe:	4620      	mov	r0, r4
    2200:	9901      	ldr	r1, [sp, #4]
    2202:	f7ff ff4b 	bl	209c <compare_int_unlock>
    2206:	4628      	mov	r0, r5
    2208:	b005      	add	sp, #20
    220a:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    220e:	2301      	movs	r3, #1
    2210:	4a0e      	ldr	r2, [pc, #56]	; (224c <compare_set+0x120>)
    2212:	40a3      	lsls	r3, r4
    2214:	e8d2 0fef 	ldaex	r0, [r2]
    2218:	4318      	orrs	r0, r3
    221a:	e8c2 0fe1 	stlex	r1, r0, [r2]
    221e:	2900      	cmp	r1, #0
    2220:	d1f8      	bne.n	2214 <compare_set+0xe8>
    2222:	4907      	ldr	r1, [pc, #28]	; (2240 <compare_set+0x114>)
    2224:	980e      	ldr	r0, [sp, #56]	; 0x38
    2226:	0123      	lsls	r3, r4, #4
    2228:	50c8      	str	r0, [r1, r3]
    222a:	9b0f      	ldr	r3, [sp, #60]	; 0x3c
    222c:	eb01 1204 	add.w	r2, r1, r4, lsl #4
    2230:	2500      	movs	r5, #0
    2232:	e9c2 6702 	strd	r6, r7, [r2, #8]
    2236:	6053      	str	r3, [r2, #4]
    2238:	e7e1      	b.n	21fe <compare_set+0xd2>
    223a:	bf00      	nop
    223c:	00800001 	.word	0x00800001
    2240:	200000b8 	.word	0x200000b8
    2244:	50015000 	.word	0x50015000
    2248:	007ffffd 	.word	0x007ffffd
    224c:	200003ac 	.word	0x200003ac

00002250 <sys_clock_driver_init>:
    2250:	b57f      	push	{r0, r1, r2, r3, r4, r5, r6, lr}
    2252:	2500      	movs	r5, #0
    2254:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    2258:	f04f 31ff 	mov.w	r1, #4294967295	; 0xffffffff
    225c:	4c19      	ldr	r4, [pc, #100]	; (22c4 <sys_clock_driver_init+0x74>)
    225e:	4b1a      	ldr	r3, [pc, #104]	; (22c8 <sys_clock_driver_init+0x78>)
    2260:	2602      	movs	r6, #2
    2262:	f8c4 3308 	str.w	r3, [r4, #776]	; 0x308
    2266:	f8c4 3348 	str.w	r3, [r4, #840]	; 0x348
    226a:	4b18      	ldr	r3, [pc, #96]	; (22cc <sys_clock_driver_init+0x7c>)
    226c:	f8c4 5508 	str.w	r5, [r4, #1288]	; 0x508
    2270:	e9c3 0102 	strd	r0, r1, [r3, #8]
    2274:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    2278:	f44f 1200 	mov.w	r2, #2097152	; 0x200000
    227c:	f8c4 3304 	str.w	r3, [r4, #772]	; 0x304
    2280:	4b13      	ldr	r3, [pc, #76]	; (22d0 <sys_clock_driver_init+0x80>)
    2282:	2101      	movs	r1, #1
    2284:	f8c4 6304 	str.w	r6, [r4, #772]	; 0x304
    2288:	2015      	movs	r0, #21
    228a:	f8c3 2180 	str.w	r2, [r3, #384]	; 0x180
    228e:	462a      	mov	r2, r5
    2290:	f7fe fdf8 	bl	e84 <z_arm_irq_priority_set>
    2294:	2015      	movs	r0, #21
    2296:	f7fe fdd9 	bl	e4c <arch_irq_enable>
    229a:	2301      	movs	r3, #1
    229c:	4a0d      	ldr	r2, [pc, #52]	; (22d4 <sys_clock_driver_init+0x84>)
    229e:	60a3      	str	r3, [r4, #8]
    22a0:	6023      	str	r3, [r4, #0]
    22a2:	6013      	str	r3, [r2, #0]
    22a4:	4b0c      	ldr	r3, [pc, #48]	; (22d8 <sys_clock_driver_init+0x88>)
    22a6:	4a0d      	ldr	r2, [pc, #52]	; (22dc <sys_clock_driver_init+0x8c>)
    22a8:	9300      	str	r3, [sp, #0]
    22aa:	4628      	mov	r0, r5
    22ac:	2300      	movs	r3, #0
    22ae:	e9cd 5501 	strd	r5, r5, [sp, #4]
    22b2:	f7ff ff3b 	bl	212c <compare_set>
    22b6:	4630      	mov	r0, r6
    22b8:	f7ff fab6 	bl	1828 <z_nrf_clock_control_lf_on>
    22bc:	4628      	mov	r0, r5
    22be:	b004      	add	sp, #16
    22c0:	bd70      	pop	{r4, r5, r6, pc}
    22c2:	bf00      	nop
    22c4:	50015000 	.word	0x50015000
    22c8:	000f0003 	.word	0x000f0003
    22cc:	200000b8 	.word	0x200000b8
    22d0:	e000e100 	.word	0xe000e100
    22d4:	200003b0 	.word	0x200003b0
    22d8:	00002055 	.word	0x00002055
    22dc:	007fffff 	.word	0x007fffff

000022e0 <rtc_nrf_isr>:
    22e0:	e92d 43f7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
    22e4:	4b2e      	ldr	r3, [pc, #184]	; (23a0 <rtc_nrf_isr+0xc0>)
    22e6:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    22ea:	0790      	lsls	r0, r2, #30
    22ec:	d50b      	bpl.n	2306 <rtc_nrf_isr+0x26>
    22ee:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    22f2:	b142      	cbz	r2, 2306 <rtc_nrf_isr+0x26>
    22f4:	2200      	movs	r2, #0
    22f6:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    22fa:	4a2a      	ldr	r2, [pc, #168]	; (23a4 <rtc_nrf_isr+0xc4>)
    22fc:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    2300:	6813      	ldr	r3, [r2, #0]
    2302:	3301      	adds	r3, #1
    2304:	6013      	str	r3, [r2, #0]
    2306:	4a26      	ldr	r2, [pc, #152]	; (23a0 <rtc_nrf_isr+0xc0>)
    2308:	f8d2 3304 	ldr.w	r3, [r2, #772]	; 0x304
    230c:	03d9      	lsls	r1, r3, #15
    230e:	d526      	bpl.n	235e <rtc_nrf_isr+0x7e>
    2310:	4b25      	ldr	r3, [pc, #148]	; (23a8 <rtc_nrf_isr+0xc8>)
    2312:	e8d3 1fef 	ldaex	r1, [r3]
    2316:	f021 0001 	bic.w	r0, r1, #1
    231a:	e8c3 0fe4 	stlex	r4, r0, [r3]
    231e:	2c00      	cmp	r4, #0
    2320:	d1f7      	bne.n	2312 <rtc_nrf_isr+0x32>
    2322:	07cb      	lsls	r3, r1, #31
    2324:	d402      	bmi.n	232c <rtc_nrf_isr+0x4c>
    2326:	f8d2 3140 	ldr.w	r3, [r2, #320]	; 0x140
    232a:	b1c3      	cbz	r3, 235e <rtc_nrf_isr+0x7e>
    232c:	2500      	movs	r5, #0
    232e:	4c1c      	ldr	r4, [pc, #112]	; (23a0 <rtc_nrf_isr+0xc0>)
    2330:	f8c4 5140 	str.w	r5, [r4, #320]	; 0x140
    2334:	f8d4 3140 	ldr.w	r3, [r4, #320]	; 0x140
    2338:	f7ff fed6 	bl	20e8 <z_nrf_rtc_timer_read>
    233c:	f3ef 8211 	mrs	r2, BASEPRI
    2340:	2320      	movs	r3, #32
    2342:	f383 8812 	msr	BASEPRI_MAX, r3
    2346:	f3bf 8f6f 	isb	sy
    234a:	4b18      	ldr	r3, [pc, #96]	; (23ac <rtc_nrf_isr+0xcc>)
    234c:	e9d3 6702 	ldrd	r6, r7, [r3, #8]
    2350:	42b0      	cmp	r0, r6
    2352:	41b9      	sbcs	r1, r7
    2354:	d206      	bcs.n	2364 <rtc_nrf_isr+0x84>
    2356:	f382 8811 	msr	BASEPRI, r2
    235a:	f3bf 8f6f 	isb	sy
    235e:	b003      	add	sp, #12
    2360:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    2364:	f04f 38ff 	mov.w	r8, #4294967295	; 0xffffffff
    2368:	e9d3 1000 	ldrd	r1, r0, [r3]
    236c:	f04f 39ff 	mov.w	r9, #4294967295	; 0xffffffff
    2370:	601d      	str	r5, [r3, #0]
    2372:	e9c3 8902 	strd	r8, r9, [r3, #8]
    2376:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    237a:	f8c4 3348 	str.w	r3, [r4, #840]	; 0x348
    237e:	f8c4 5140 	str.w	r5, [r4, #320]	; 0x140
    2382:	f8d4 3140 	ldr.w	r3, [r4, #320]	; 0x140
    2386:	f382 8811 	msr	BASEPRI, r2
    238a:	f3bf 8f6f 	isb	sy
    238e:	2900      	cmp	r1, #0
    2390:	d0e5      	beq.n	235e <rtc_nrf_isr+0x7e>
    2392:	9000      	str	r0, [sp, #0]
    2394:	4632      	mov	r2, r6
    2396:	463b      	mov	r3, r7
    2398:	4628      	mov	r0, r5
    239a:	4788      	blx	r1
    239c:	e7df      	b.n	235e <rtc_nrf_isr+0x7e>
    239e:	bf00      	nop
    23a0:	50015000 	.word	0x50015000
    23a4:	200003b4 	.word	0x200003b4
    23a8:	200003ac 	.word	0x200003ac
    23ac:	200000b8 	.word	0x200000b8

000023b0 <sys_clock_set_timeout>:
    23b0:	b530      	push	{r4, r5, lr}
    23b2:	1c43      	adds	r3, r0, #1
    23b4:	4c12      	ldr	r4, [pc, #72]	; (2400 <sys_clock_set_timeout+0x50>)
    23b6:	b085      	sub	sp, #20
    23b8:	d005      	beq.n	23c6 <sys_clock_set_timeout+0x16>
    23ba:	4284      	cmp	r4, r0
    23bc:	bfa8      	it	ge
    23be:	4604      	movge	r4, r0
    23c0:	2c01      	cmp	r4, #1
    23c2:	bfb8      	it	lt
    23c4:	2401      	movlt	r4, #1
    23c6:	f7ff fe8f 	bl	20e8 <z_nrf_rtc_timer_read>
    23ca:	4b0e      	ldr	r3, [pc, #56]	; (2404 <sys_clock_set_timeout+0x54>)
    23cc:	4d0c      	ldr	r5, [pc, #48]	; (2400 <sys_clock_set_timeout+0x50>)
    23ce:	e9d3 1300 	ldrd	r1, r3, [r3]
    23d2:	1a40      	subs	r0, r0, r1
    23d4:	f5b0 0f00 	cmp.w	r0, #8388608	; 0x800000
    23d8:	d20f      	bcs.n	23fa <sys_clock_set_timeout+0x4a>
    23da:	1822      	adds	r2, r4, r0
    23dc:	42aa      	cmp	r2, r5
    23de:	bf28      	it	cs
    23e0:	462a      	movcs	r2, r5
    23e2:	2000      	movs	r0, #0
    23e4:	1852      	adds	r2, r2, r1
    23e6:	4908      	ldr	r1, [pc, #32]	; (2408 <sys_clock_set_timeout+0x58>)
    23e8:	e9cd 0001 	strd	r0, r0, [sp, #4]
    23ec:	9100      	str	r1, [sp, #0]
    23ee:	f143 0300 	adc.w	r3, r3, #0
    23f2:	f7ff fe9b 	bl	212c <compare_set>
    23f6:	b005      	add	sp, #20
    23f8:	bd30      	pop	{r4, r5, pc}
    23fa:	462a      	mov	r2, r5
    23fc:	e7f1      	b.n	23e2 <sys_clock_set_timeout+0x32>
    23fe:	bf00      	nop
    2400:	007fffff 	.word	0x007fffff
    2404:	200000c8 	.word	0x200000c8
    2408:	00002055 	.word	0x00002055

0000240c <sys_clock_elapsed>:
    240c:	b508      	push	{r3, lr}
    240e:	f7ff fe6b 	bl	20e8 <z_nrf_rtc_timer_read>
    2412:	4b02      	ldr	r3, [pc, #8]	; (241c <sys_clock_elapsed+0x10>)
    2414:	681b      	ldr	r3, [r3, #0]
    2416:	1ac0      	subs	r0, r0, r3
    2418:	bd08      	pop	{r3, pc}
    241a:	bf00      	nop
    241c:	200000c8 	.word	0x200000c8

00002420 <nrf53_errata_42>:
    2420:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    2424:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    2428:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    242c:	2a07      	cmp	r2, #7
    242e:	d105      	bne.n	243c <nrf53_errata_42+0x1c>
    2430:	3b02      	subs	r3, #2
    2432:	2b03      	cmp	r3, #3
    2434:	d802      	bhi.n	243c <nrf53_errata_42+0x1c>
    2436:	4a02      	ldr	r2, [pc, #8]	; (2440 <nrf53_errata_42+0x20>)
    2438:	5cd0      	ldrb	r0, [r2, r3]
    243a:	4770      	bx	lr
    243c:	2000      	movs	r0, #0
    243e:	4770      	bx	lr
    2440:	0000568c 	.word	0x0000568c

00002444 <SystemInit>:
    2444:	b508      	push	{r3, lr}
    2446:	f7ff ffeb 	bl	2420 <nrf53_errata_42>
    244a:	b158      	cbz	r0, 2464 <SystemInit+0x20>
    244c:	4b64      	ldr	r3, [pc, #400]	; (25e0 <SystemInit+0x19c>)
    244e:	f8d3 2a20 	ldr.w	r2, [r3, #2592]	; 0xa20
    2452:	b93a      	cbnz	r2, 2464 <SystemInit+0x20>
    2454:	210d      	movs	r1, #13
    2456:	f8c3 1a20 	str.w	r1, [r3, #2592]	; 0xa20
    245a:	2101      	movs	r1, #1
    245c:	f8c3 191c 	str.w	r1, [r3, #2332]	; 0x91c
    2460:	f8c3 291c 	str.w	r2, [r3, #2332]	; 0x91c
    2464:	2200      	movs	r2, #0
    2466:	00d3      	lsls	r3, r2, #3
    2468:	f503 037f 	add.w	r3, r3, #16711680	; 0xff0000
    246c:	f8d3 1300 	ldr.w	r1, [r3, #768]	; 0x300
    2470:	3101      	adds	r1, #1
    2472:	d007      	beq.n	2484 <SystemInit+0x40>
    2474:	f8d3 1300 	ldr.w	r1, [r3, #768]	; 0x300
    2478:	3201      	adds	r2, #1
    247a:	f8d3 3304 	ldr.w	r3, [r3, #772]	; 0x304
    247e:	2a20      	cmp	r2, #32
    2480:	600b      	str	r3, [r1, #0]
    2482:	d1f0      	bne.n	2466 <SystemInit+0x22>
    2484:	f7ff ffcc 	bl	2420 <nrf53_errata_42>
    2488:	2800      	cmp	r0, #0
    248a:	f040 80a0 	bne.w	25ce <SystemInit+0x18a>
    248e:	f7ff ffc7 	bl	2420 <nrf53_errata_42>
    2492:	b140      	cbz	r0, 24a6 <SystemInit+0x62>
    2494:	4b53      	ldr	r3, [pc, #332]	; (25e4 <SystemInit+0x1a0>)
    2496:	4a54      	ldr	r2, [pc, #336]	; (25e8 <SystemInit+0x1a4>)
    2498:	f8c3 2530 	str.w	r2, [r3, #1328]	; 0x530
    249c:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    24a0:	2201      	movs	r2, #1
    24a2:	f8c3 2558 	str.w	r2, [r3, #1368]	; 0x558
    24a6:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    24aa:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    24ae:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    24b2:	2a07      	cmp	r2, #7
    24b4:	d109      	bne.n	24ca <SystemInit+0x86>
    24b6:	3b02      	subs	r3, #2
    24b8:	2b03      	cmp	r3, #3
    24ba:	d806      	bhi.n	24ca <SystemInit+0x86>
    24bc:	4a4b      	ldr	r2, [pc, #300]	; (25ec <SystemInit+0x1a8>)
    24be:	5cd3      	ldrb	r3, [r2, r3]
    24c0:	b11b      	cbz	r3, 24ca <SystemInit+0x86>
    24c2:	2200      	movs	r2, #0
    24c4:	4b4a      	ldr	r3, [pc, #296]	; (25f0 <SystemInit+0x1ac>)
    24c6:	f8c3 254c 	str.w	r2, [r3, #1356]	; 0x54c
    24ca:	f7ff ffa9 	bl	2420 <nrf53_errata_42>
    24ce:	b150      	cbz	r0, 24e6 <SystemInit+0xa2>
    24d0:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    24d4:	f8d3 2400 	ldr.w	r2, [r3, #1024]	; 0x400
    24d8:	07d1      	lsls	r1, r2, #31
    24da:	bf42      	ittt	mi
    24dc:	2200      	movmi	r2, #0
    24de:	f8c3 2114 	strmi.w	r2, [r3, #276]	; 0x114
    24e2:	f8c3 2118 	strmi.w	r2, [r3, #280]	; 0x118
    24e6:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    24ea:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    24ee:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    24f2:	2a07      	cmp	r2, #7
    24f4:	d109      	bne.n	250a <SystemInit+0xc6>
    24f6:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    24fa:	f8d3 2400 	ldr.w	r2, [r3, #1024]	; 0x400
    24fe:	07d2      	lsls	r2, r2, #31
    2500:	bf44      	itt	mi
    2502:	f06f 0201 	mvnmi.w	r2, #1
    2506:	f8c3 2400 	strmi.w	r2, [r3, #1024]	; 0x400
    250a:	f7ff ff89 	bl	2420 <nrf53_errata_42>
    250e:	b118      	cbz	r0, 2518 <SystemInit+0xd4>
    2510:	2265      	movs	r2, #101	; 0x65
    2512:	4b33      	ldr	r3, [pc, #204]	; (25e0 <SystemInit+0x19c>)
    2514:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    2518:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    251c:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    2520:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    2524:	2a07      	cmp	r2, #7
    2526:	d116      	bne.n	2556 <SystemInit+0x112>
    2528:	4b31      	ldr	r3, [pc, #196]	; (25f0 <SystemInit+0x1ac>)
    252a:	f8d3 3420 	ldr.w	r3, [r3, #1056]	; 0x420
    252e:	2b00      	cmp	r3, #0
    2530:	da11      	bge.n	2556 <SystemInit+0x112>
    2532:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2536:	2203      	movs	r2, #3
    2538:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    253c:	2201      	movs	r2, #1
    253e:	609a      	str	r2, [r3, #8]
    2540:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    2544:	2a00      	cmp	r2, #0
    2546:	d0fb      	beq.n	2540 <SystemInit+0xfc>
    2548:	2200      	movs	r2, #0
    254a:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    254e:	2201      	movs	r2, #1
    2550:	60da      	str	r2, [r3, #12]
    2552:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    2556:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    255a:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    255e:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    2562:	2a07      	cmp	r2, #7
    2564:	d123      	bne.n	25ae <SystemInit+0x16a>
    2566:	3b02      	subs	r3, #2
    2568:	2b03      	cmp	r3, #3
    256a:	d802      	bhi.n	2572 <SystemInit+0x12e>
    256c:	4a21      	ldr	r2, [pc, #132]	; (25f4 <SystemInit+0x1b0>)
    256e:	5cd3      	ldrb	r3, [r2, r3]
    2570:	b1eb      	cbz	r3, 25ae <SystemInit+0x16a>
    2572:	227e      	movs	r2, #126	; 0x7e
    2574:	4b1a      	ldr	r3, [pc, #104]	; (25e0 <SystemInit+0x19c>)
    2576:	491b      	ldr	r1, [pc, #108]	; (25e4 <SystemInit+0x1a0>)
    2578:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    257c:	f8c3 293c 	str.w	r2, [r3, #2364]	; 0x93c
    2580:	237f      	movs	r3, #127	; 0x7f
    2582:	4a1d      	ldr	r2, [pc, #116]	; (25f8 <SystemInit+0x1b4>)
    2584:	f8c2 3118 	str.w	r3, [r2, #280]	; 0x118
    2588:	2300      	movs	r3, #0
    258a:	f8c1 3e04 	str.w	r3, [r1, #3588]	; 0xe04
    258e:	f8c1 3e08 	str.w	r3, [r1, #3592]	; 0xe08
    2592:	f501 2148 	add.w	r1, r1, #819200	; 0xc8000
    2596:	f8c1 3110 	str.w	r3, [r1, #272]	; 0x110
    259a:	f8c2 3124 	str.w	r3, [r2, #292]	; 0x124
    259e:	f8c2 312c 	str.w	r3, [r2, #300]	; 0x12c
    25a2:	f502 12ff 	add.w	r2, r2, #2088960	; 0x1fe000
    25a6:	f502 5280 	add.w	r2, r2, #4096	; 0x1000
    25aa:	f8c2 32a0 	str.w	r3, [r2, #672]	; 0x2a0
    25ae:	4a13      	ldr	r2, [pc, #76]	; (25fc <SystemInit+0x1b8>)
    25b0:	f8d2 308c 	ldr.w	r3, [r2, #140]	; 0x8c
    25b4:	f443 6340 	orr.w	r3, r3, #3072	; 0xc00
    25b8:	f8c2 308c 	str.w	r3, [r2, #140]	; 0x8c
    25bc:	4a10      	ldr	r2, [pc, #64]	; (2600 <SystemInit+0x1bc>)
    25be:	4b11      	ldr	r3, [pc, #68]	; (2604 <SystemInit+0x1c0>)
    25c0:	6811      	ldr	r1, [r2, #0]
    25c2:	f8c3 1544 	str.w	r1, [r3, #1348]	; 0x544
    25c6:	69d2      	ldr	r2, [r2, #28]
    25c8:	f8c3 254c 	str.w	r2, [r3, #1356]	; 0x54c
    25cc:	bd08      	pop	{r3, pc}
    25ce:	2229      	movs	r2, #41	; 0x29
    25d0:	4b03      	ldr	r3, [pc, #12]	; (25e0 <SystemInit+0x19c>)
    25d2:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    25d6:	2203      	movs	r2, #3
    25d8:	f8c3 273c 	str.w	r2, [r3, #1852]	; 0x73c
    25dc:	e757      	b.n	248e <SystemInit+0x4a>
    25de:	bf00      	nop
    25e0:	50004000 	.word	0x50004000
    25e4:	50039000 	.word	0x50039000
    25e8:	beef0044 	.word	0xbeef0044
    25ec:	00005688 	.word	0x00005688
    25f0:	50032000 	.word	0x50032000
    25f4:	00005684 	.word	0x00005684
    25f8:	50002000 	.word	0x50002000
    25fc:	e000ed00 	.word	0xe000ed00
    2600:	00ff8000 	.word	0x00ff8000
    2604:	50006000 	.word	0x50006000

00002608 <nrfx_flag32_alloc>:
    2608:	b530      	push	{r4, r5, lr}
    260a:	6804      	ldr	r4, [r0, #0]
    260c:	b1ac      	cbz	r4, 263a <nrfx_flag32_alloc+0x32>
    260e:	fab4 f384 	clz	r3, r4
    2612:	2201      	movs	r2, #1
    2614:	f1c3 031f 	rsb	r3, r3, #31
    2618:	b2db      	uxtb	r3, r3
    261a:	409a      	lsls	r2, r3
    261c:	ea24 0202 	bic.w	r2, r4, r2
    2620:	e8d0 5fef 	ldaex	r5, [r0]
    2624:	42a5      	cmp	r5, r4
    2626:	d104      	bne.n	2632 <nrfx_flag32_alloc+0x2a>
    2628:	e8c0 2fec 	stlex	ip, r2, [r0]
    262c:	f1bc 0f00 	cmp.w	ip, #0
    2630:	d1f6      	bne.n	2620 <nrfx_flag32_alloc+0x18>
    2632:	d1ea      	bne.n	260a <nrfx_flag32_alloc+0x2>
    2634:	4802      	ldr	r0, [pc, #8]	; (2640 <nrfx_flag32_alloc+0x38>)
    2636:	700b      	strb	r3, [r1, #0]
    2638:	bd30      	pop	{r4, r5, pc}
    263a:	4802      	ldr	r0, [pc, #8]	; (2644 <nrfx_flag32_alloc+0x3c>)
    263c:	e7fc      	b.n	2638 <nrfx_flag32_alloc+0x30>
    263e:	bf00      	nop
    2640:	0bad0000 	.word	0x0bad0000
    2644:	0bad0002 	.word	0x0bad0002

00002648 <nrfx_flag32_free>:
    2648:	b510      	push	{r4, lr}
    264a:	6803      	ldr	r3, [r0, #0]
    264c:	40cb      	lsrs	r3, r1
    264e:	07db      	lsls	r3, r3, #31
    2650:	d410      	bmi.n	2674 <nrfx_flag32_free+0x2c>
    2652:	2301      	movs	r3, #1
    2654:	408b      	lsls	r3, r1
    2656:	6802      	ldr	r2, [r0, #0]
    2658:	ea43 0102 	orr.w	r1, r3, r2
    265c:	e8d0 4fef 	ldaex	r4, [r0]
    2660:	4294      	cmp	r4, r2
    2662:	d104      	bne.n	266e <nrfx_flag32_free+0x26>
    2664:	e8c0 1fec 	stlex	ip, r1, [r0]
    2668:	f1bc 0f00 	cmp.w	ip, #0
    266c:	d1f6      	bne.n	265c <nrfx_flag32_free+0x14>
    266e:	d1f2      	bne.n	2656 <nrfx_flag32_free+0xe>
    2670:	4801      	ldr	r0, [pc, #4]	; (2678 <nrfx_flag32_free+0x30>)
    2672:	bd10      	pop	{r4, pc}
    2674:	4801      	ldr	r0, [pc, #4]	; (267c <nrfx_flag32_free+0x34>)
    2676:	e7fc      	b.n	2672 <nrfx_flag32_free+0x2a>
    2678:	0bad0000 	.word	0x0bad0000
    267c:	0bad0004 	.word	0x0bad0004

00002680 <nrfx_gppi_channels_enable>:
    2680:	4b01      	ldr	r3, [pc, #4]	; (2688 <nrfx_gppi_channels_enable+0x8>)
    2682:	f8c3 0504 	str.w	r0, [r3, #1284]	; 0x504
    2686:	4770      	bx	lr
    2688:	50017000 	.word	0x50017000

0000268c <nrfx_clock_init>:
    268c:	4b04      	ldr	r3, [pc, #16]	; (26a0 <nrfx_clock_init+0x14>)
    268e:	791a      	ldrb	r2, [r3, #4]
    2690:	b922      	cbnz	r2, 269c <nrfx_clock_init+0x10>
    2692:	2201      	movs	r2, #1
    2694:	6018      	str	r0, [r3, #0]
    2696:	711a      	strb	r2, [r3, #4]
    2698:	4802      	ldr	r0, [pc, #8]	; (26a4 <nrfx_clock_init+0x18>)
    269a:	4770      	bx	lr
    269c:	4802      	ldr	r0, [pc, #8]	; (26a8 <nrfx_clock_init+0x1c>)
    269e:	4770      	bx	lr
    26a0:	200003b8 	.word	0x200003b8
    26a4:	0bad0000 	.word	0x0bad0000
    26a8:	0bad000c 	.word	0x0bad000c

000026ac <nrfx_clock_enable>:
    26ac:	b508      	push	{r3, lr}
    26ae:	4b0a      	ldr	r3, [pc, #40]	; (26d8 <nrfx_clock_enable+0x2c>)
    26b0:	681b      	ldr	r3, [r3, #0]
    26b2:	b133      	cbz	r3, 26c2 <nrfx_clock_enable+0x16>
    26b4:	2005      	movs	r0, #5
    26b6:	f7fe fbd7 	bl	e68 <arch_irq_is_enabled>
    26ba:	b910      	cbnz	r0, 26c2 <nrfx_clock_enable+0x16>
    26bc:	2005      	movs	r0, #5
    26be:	f7fe fbc5 	bl	e4c <arch_irq_enable>
    26c2:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    26c6:	2201      	movs	r2, #1
    26c8:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    26cc:	f8c3 2514 	str.w	r2, [r3, #1300]	; 0x514
    26d0:	f8c3 2580 	str.w	r2, [r3, #1408]	; 0x580
    26d4:	bd08      	pop	{r3, pc}
    26d6:	bf00      	nop
    26d8:	200003b8 	.word	0x200003b8

000026dc <nrfx_clock_start>:
    26dc:	b510      	push	{r4, lr}
    26de:	2803      	cmp	r0, #3
    26e0:	d845      	bhi.n	276e <nrfx_clock_start+0x92>
    26e2:	e8df f000 	tbb	[pc, r0]
    26e6:	0218      	.short	0x0218
    26e8:	4f55      	.short	0x4f55
    26ea:	2200      	movs	r2, #0
    26ec:	f44f 7380 	mov.w	r3, #256	; 0x100
    26f0:	2101      	movs	r1, #1
    26f2:	2000      	movs	r0, #0
    26f4:	f103 2350 	add.w	r3, r3, #1342197760	; 0x50005000
    26f8:	6018      	str	r0, [r3, #0]
    26fa:	681c      	ldr	r4, [r3, #0]
    26fc:	2401      	movs	r4, #1
    26fe:	f102 2250 	add.w	r2, r2, #1342197760	; 0x50005000
    2702:	6014      	str	r4, [r2, #0]
    2704:	4a28      	ldr	r2, [pc, #160]	; (27a8 <nrfx_clock_start+0xcc>)
    2706:	6812      	ldr	r2, [r2, #0]
    2708:	2a00      	cmp	r2, #0
    270a:	d047      	beq.n	279c <nrfx_clock_start+0xc0>
    270c:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2710:	f8c3 1304 	str.w	r1, [r3, #772]	; 0x304
    2714:	e02b      	b.n	276e <nrfx_clock_start+0x92>
    2716:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    271a:	f8d3 1418 	ldr.w	r1, [r3, #1048]	; 0x418
    271e:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    2722:	03c9      	lsls	r1, r1, #15
    2724:	d512      	bpl.n	274c <nrfx_clock_start+0x70>
    2726:	f002 0303 	and.w	r3, r2, #3
    272a:	2b02      	cmp	r3, #2
    272c:	d005      	beq.n	273a <nrfx_clock_start+0x5e>
    272e:	2b01      	cmp	r3, #1
    2730:	d002      	beq.n	2738 <nrfx_clock_start+0x5c>
    2732:	2000      	movs	r0, #0
    2734:	f002 f935 	bl	49a2 <clock_stop>
    2738:	2301      	movs	r3, #1
    273a:	f04f 2250 	mov.w	r2, #1342197760	; 0x50005000
    273e:	2102      	movs	r1, #2
    2740:	f8c2 3518 	str.w	r3, [r2, #1304]	; 0x518
    2744:	2208      	movs	r2, #8
    2746:	f44f 7382 	mov.w	r3, #260	; 0x104
    274a:	e7d2      	b.n	26f2 <nrfx_clock_start+0x16>
    274c:	f8d3 2414 	ldr.w	r2, [r3, #1044]	; 0x414
    2750:	07d2      	lsls	r2, r2, #31
    2752:	d5f1      	bpl.n	2738 <nrfx_clock_start+0x5c>
    2754:	f8d3 241c 	ldr.w	r2, [r3, #1052]	; 0x41c
    2758:	f002 0203 	and.w	r2, r2, #3
    275c:	3a01      	subs	r2, #1
    275e:	2a01      	cmp	r2, #1
    2760:	d8e7      	bhi.n	2732 <nrfx_clock_start+0x56>
    2762:	4a11      	ldr	r2, [pc, #68]	; (27a8 <nrfx_clock_start+0xcc>)
    2764:	6812      	ldr	r2, [r2, #0]
    2766:	b11a      	cbz	r2, 2770 <nrfx_clock_start+0x94>
    2768:	2202      	movs	r2, #2
    276a:	f8c3 2304 	str.w	r2, [r3, #772]	; 0x304
    276e:	bd10      	pop	{r4, pc}
    2770:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    2774:	2a00      	cmp	r2, #0
    2776:	d0fb      	beq.n	2770 <nrfx_clock_start+0x94>
    2778:	2200      	movs	r2, #0
    277a:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    277e:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    2782:	e7f4      	b.n	276e <nrfx_clock_start+0x92>
    2784:	2218      	movs	r2, #24
    2786:	f44f 7390 	mov.w	r3, #288	; 0x120
    278a:	f44f 7180 	mov.w	r1, #256	; 0x100
    278e:	e7b0      	b.n	26f2 <nrfx_clock_start+0x16>
    2790:	2220      	movs	r2, #32
    2792:	f44f 7392 	mov.w	r3, #292	; 0x124
    2796:	f44f 7100 	mov.w	r1, #512	; 0x200
    279a:	e7aa      	b.n	26f2 <nrfx_clock_start+0x16>
    279c:	681a      	ldr	r2, [r3, #0]
    279e:	2a00      	cmp	r2, #0
    27a0:	d0fc      	beq.n	279c <nrfx_clock_start+0xc0>
    27a2:	6018      	str	r0, [r3, #0]
    27a4:	681b      	ldr	r3, [r3, #0]
    27a6:	e7e2      	b.n	276e <nrfx_clock_start+0x92>
    27a8:	200003b8 	.word	0x200003b8

000027ac <nrfx_power_clock_irq_handler>:
    27ac:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    27b0:	b510      	push	{r4, lr}
    27b2:	f8d3 2100 	ldr.w	r2, [r3, #256]	; 0x100
    27b6:	b152      	cbz	r2, 27ce <nrfx_power_clock_irq_handler+0x22>
    27b8:	2000      	movs	r0, #0
    27ba:	f8c3 0100 	str.w	r0, [r3, #256]	; 0x100
    27be:	f8d3 2100 	ldr.w	r2, [r3, #256]	; 0x100
    27c2:	2201      	movs	r2, #1
    27c4:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    27c8:	4b23      	ldr	r3, [pc, #140]	; (2858 <nrfx_power_clock_irq_handler+0xac>)
    27ca:	681b      	ldr	r3, [r3, #0]
    27cc:	4798      	blx	r3
    27ce:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    27d2:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    27d6:	b182      	cbz	r2, 27fa <nrfx_power_clock_irq_handler+0x4e>
    27d8:	2200      	movs	r2, #0
    27da:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    27de:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    27e2:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    27e6:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    27ea:	2102      	movs	r1, #2
    27ec:	f002 0203 	and.w	r2, r2, #3
    27f0:	2a01      	cmp	r2, #1
    27f2:	d128      	bne.n	2846 <nrfx_power_clock_irq_handler+0x9a>
    27f4:	f8c3 1518 	str.w	r1, [r3, #1304]	; 0x518
    27f8:	609a      	str	r2, [r3, #8]
    27fa:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    27fe:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    2802:	b162      	cbz	r2, 281e <nrfx_power_clock_irq_handler+0x72>
    2804:	2200      	movs	r2, #0
    2806:	f8c3 2120 	str.w	r2, [r3, #288]	; 0x120
    280a:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    280e:	f44f 7280 	mov.w	r2, #256	; 0x100
    2812:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    2816:	4b10      	ldr	r3, [pc, #64]	; (2858 <nrfx_power_clock_irq_handler+0xac>)
    2818:	2005      	movs	r0, #5
    281a:	681b      	ldr	r3, [r3, #0]
    281c:	4798      	blx	r3
    281e:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    2822:	f8d3 2124 	ldr.w	r2, [r3, #292]	; 0x124
    2826:	b1aa      	cbz	r2, 2854 <nrfx_power_clock_irq_handler+0xa8>
    2828:	2200      	movs	r2, #0
    282a:	f8c3 2124 	str.w	r2, [r3, #292]	; 0x124
    282e:	f8d3 2124 	ldr.w	r2, [r3, #292]	; 0x124
    2832:	f44f 7200 	mov.w	r2, #512	; 0x200
    2836:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    283a:	4b07      	ldr	r3, [pc, #28]	; (2858 <nrfx_power_clock_irq_handler+0xac>)
    283c:	2006      	movs	r0, #6
    283e:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    2842:	681b      	ldr	r3, [r3, #0]
    2844:	4718      	bx	r3
    2846:	f8c3 1308 	str.w	r1, [r3, #776]	; 0x308
    284a:	4b03      	ldr	r3, [pc, #12]	; (2858 <nrfx_power_clock_irq_handler+0xac>)
    284c:	2001      	movs	r0, #1
    284e:	681b      	ldr	r3, [r3, #0]
    2850:	4798      	blx	r3
    2852:	e7d2      	b.n	27fa <nrfx_power_clock_irq_handler+0x4e>
    2854:	bd10      	pop	{r4, pc}
    2856:	bf00      	nop
    2858:	200003b8 	.word	0x200003b8

0000285c <nrfx_dppi_channel_alloc>:
    285c:	4601      	mov	r1, r0
    285e:	4801      	ldr	r0, [pc, #4]	; (2864 <nrfx_dppi_channel_alloc+0x8>)
    2860:	f7ff bed2 	b.w	2608 <nrfx_flag32_alloc>
    2864:	20000018 	.word	0x20000018

00002868 <nrf_gpio_pin_port_decode>:
    2868:	6803      	ldr	r3, [r0, #0]
    286a:	f003 021f 	and.w	r2, r3, #31
    286e:	095b      	lsrs	r3, r3, #5
    2870:	6002      	str	r2, [r0, #0]
    2872:	d004      	beq.n	287e <nrf_gpio_pin_port_decode+0x16>
    2874:	2b01      	cmp	r3, #1
    2876:	4803      	ldr	r0, [pc, #12]	; (2884 <nrf_gpio_pin_port_decode+0x1c>)
    2878:	bf18      	it	ne
    287a:	2000      	movne	r0, #0
    287c:	4770      	bx	lr
    287e:	4802      	ldr	r0, [pc, #8]	; (2888 <nrf_gpio_pin_port_decode+0x20>)
    2880:	4770      	bx	lr
    2882:	bf00      	nop
    2884:	50842800 	.word	0x50842800
    2888:	50842500 	.word	0x50842500

0000288c <get_pin_idx>:
    288c:	4a03      	ldr	r2, [pc, #12]	; (289c <get_pin_idx+0x10>)
    288e:	0943      	lsrs	r3, r0, #5
    2890:	5cd3      	ldrb	r3, [r2, r3]
    2892:	f000 001f 	and.w	r0, r0, #31
    2896:	4418      	add	r0, r3
    2898:	b2c0      	uxtb	r0, r0
    289a:	4770      	bx	lr
    289c:	00005690 	.word	0x00005690

000028a0 <call_handler.constprop.0>:
    28a0:	b570      	push	{r4, r5, r6, lr}
    28a2:	4605      	mov	r5, r0
    28a4:	f7ff fff2 	bl	288c <get_pin_idx>
    28a8:	4c0c      	ldr	r4, [pc, #48]	; (28dc <call_handler.constprop.0+0x3c>)
    28aa:	3008      	adds	r0, #8
    28ac:	f834 3010 	ldrh.w	r3, [r4, r0, lsl #1]
    28b0:	460e      	mov	r6, r1
    28b2:	05da      	lsls	r2, r3, #23
    28b4:	d508      	bpl.n	28c8 <call_handler.constprop.0+0x28>
    28b6:	f3c3 2343 	ubfx	r3, r3, #9, #4
    28ba:	eb04 02c3 	add.w	r2, r4, r3, lsl #3
    28be:	4628      	mov	r0, r5
    28c0:	f854 3033 	ldr.w	r3, [r4, r3, lsl #3]
    28c4:	6852      	ldr	r2, [r2, #4]
    28c6:	4798      	blx	r3
    28c8:	68a3      	ldr	r3, [r4, #8]
    28ca:	b12b      	cbz	r3, 28d8 <call_handler.constprop.0+0x38>
    28cc:	4631      	mov	r1, r6
    28ce:	4628      	mov	r0, r5
    28d0:	68e2      	ldr	r2, [r4, #12]
    28d2:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    28d6:	4718      	bx	r3
    28d8:	bd70      	pop	{r4, r5, r6, pc}
    28da:	bf00      	nop
    28dc:	2000001c 	.word	0x2000001c

000028e0 <pin_te_get.constprop.0>:
    28e0:	b508      	push	{r3, lr}
    28e2:	f7ff ffd3 	bl	288c <get_pin_idx>
    28e6:	4b03      	ldr	r3, [pc, #12]	; (28f4 <pin_te_get.constprop.0+0x14>)
    28e8:	3008      	adds	r0, #8
    28ea:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    28ee:	0b40      	lsrs	r0, r0, #13
    28f0:	bd08      	pop	{r3, pc}
    28f2:	bf00      	nop
    28f4:	2000001c 	.word	0x2000001c

000028f8 <pin_is_output.constprop.0>:
    28f8:	b508      	push	{r3, lr}
    28fa:	f7ff ffc7 	bl	288c <get_pin_idx>
    28fe:	4b03      	ldr	r3, [pc, #12]	; (290c <pin_is_output.constprop.0+0x14>)
    2900:	3008      	adds	r0, #8
    2902:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    2906:	f3c0 0040 	ubfx	r0, r0, #1, #1
    290a:	bd08      	pop	{r3, pc}
    290c:	2000001c 	.word	0x2000001c

00002910 <pin_in_use_by_te.constprop.0>:
    2910:	b508      	push	{r3, lr}
    2912:	f7ff ffbb 	bl	288c <get_pin_idx>
    2916:	4b03      	ldr	r3, [pc, #12]	; (2924 <pin_in_use_by_te.constprop.0+0x14>)
    2918:	3008      	adds	r0, #8
    291a:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    291e:	f3c0 1040 	ubfx	r0, r0, #5, #1
    2922:	bd08      	pop	{r3, pc}
    2924:	2000001c 	.word	0x2000001c

00002928 <latch_pending_read_and_check>:
    2928:	4603      	mov	r3, r0
    292a:	f011 0001 	ands.w	r0, r1, #1
    292e:	b510      	push	{r4, lr}
    2930:	b2cc      	uxtb	r4, r1
    2932:	d10b      	bne.n	294c <latch_pending_read_and_check+0x24>
    2934:	07a2      	lsls	r2, r4, #30
    2936:	f3c4 0040 	ubfx	r0, r4, #1, #1
    293a:	d50d      	bpl.n	2958 <latch_pending_read_and_check+0x30>
    293c:	4a07      	ldr	r2, [pc, #28]	; (295c <latch_pending_read_and_check+0x34>)
    293e:	6a10      	ldr	r0, [r2, #32]
    2940:	6058      	str	r0, [r3, #4]
    2942:	6210      	str	r0, [r2, #32]
    2944:	3800      	subs	r0, #0
    2946:	bf18      	it	ne
    2948:	2001      	movne	r0, #1
    294a:	e005      	b.n	2958 <latch_pending_read_and_check+0x30>
    294c:	4904      	ldr	r1, [pc, #16]	; (2960 <latch_pending_read_and_check+0x38>)
    294e:	6a0a      	ldr	r2, [r1, #32]
    2950:	601a      	str	r2, [r3, #0]
    2952:	620a      	str	r2, [r1, #32]
    2954:	2a00      	cmp	r2, #0
    2956:	d0ed      	beq.n	2934 <latch_pending_read_and_check+0xc>
    2958:	bd10      	pop	{r4, pc}
    295a:	bf00      	nop
    295c:	50842800 	.word	0x50842800
    2960:	50842500 	.word	0x50842500

00002964 <release_handler.isra.0>:
    2964:	b510      	push	{r4, lr}
    2966:	f7ff ff91 	bl	288c <get_pin_idx>
    296a:	4a12      	ldr	r2, [pc, #72]	; (29b4 <release_handler.isra.0+0x50>)
    296c:	3008      	adds	r0, #8
    296e:	f832 3010 	ldrh.w	r3, [r2, r0, lsl #1]
    2972:	05d9      	lsls	r1, r3, #23
    2974:	d51c      	bpl.n	29b0 <release_handler.isra.0+0x4c>
    2976:	f3c3 2143 	ubfx	r1, r3, #9, #4
    297a:	f423 53f8 	bic.w	r3, r3, #7936	; 0x1f00
    297e:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    2982:	2000      	movs	r0, #0
    2984:	f102 040e 	add.w	r4, r2, #14
    2988:	f834 3f02 	ldrh.w	r3, [r4, #2]!
    298c:	f413 7f80 	tst.w	r3, #256	; 0x100
    2990:	d003      	beq.n	299a <release_handler.isra.0+0x36>
    2992:	f3c3 2343 	ubfx	r3, r3, #9, #4
    2996:	4299      	cmp	r1, r3
    2998:	d00a      	beq.n	29b0 <release_handler.isra.0+0x4c>
    299a:	3001      	adds	r0, #1
    299c:	2830      	cmp	r0, #48	; 0x30
    299e:	d1f3      	bne.n	2988 <release_handler.isra.0+0x24>
    29a0:	2300      	movs	r3, #0
    29a2:	f842 3031 	str.w	r3, [r2, r1, lsl #3]
    29a6:	4804      	ldr	r0, [pc, #16]	; (29b8 <release_handler.isra.0+0x54>)
    29a8:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    29ac:	f7ff be4c 	b.w	2648 <nrfx_flag32_free>
    29b0:	bd10      	pop	{r4, pc}
    29b2:	bf00      	nop
    29b4:	2000001c 	.word	0x2000001c
    29b8:	20000094 	.word	0x20000094

000029bc <__nrfy_internal_gpiote_events_process.constprop.0>:
    29bc:	b5f0      	push	{r4, r5, r6, r7, lr}
    29be:	4605      	mov	r5, r0
    29c0:	2000      	movs	r0, #0
    29c2:	2601      	movs	r6, #1
    29c4:	4604      	mov	r4, r0
    29c6:	4607      	mov	r7, r0
    29c8:	428c      	cmp	r4, r1
    29ca:	d10b      	bne.n	29e4 <__nrfy_internal_gpiote_events_process.constprop.0+0x28>
    29cc:	4b11      	ldr	r3, [pc, #68]	; (2a14 <__nrfy_internal_gpiote_events_process.constprop.0+0x58>)
    29ce:	f8d3 217c 	ldr.w	r2, [r3, #380]	; 0x17c
    29d2:	b132      	cbz	r2, 29e2 <__nrfy_internal_gpiote_events_process.constprop.0+0x26>
    29d4:	2200      	movs	r2, #0
    29d6:	f8c3 217c 	str.w	r2, [r3, #380]	; 0x17c
    29da:	f8d3 317c 	ldr.w	r3, [r3, #380]	; 0x17c
    29de:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    29e2:	bdf0      	pop	{r4, r5, r6, r7, pc}
    29e4:	b2e3      	uxtb	r3, r4
    29e6:	009b      	lsls	r3, r3, #2
    29e8:	f503 7280 	add.w	r2, r3, #256	; 0x100
    29ec:	089b      	lsrs	r3, r3, #2
    29ee:	fa06 f303 	lsl.w	r3, r6, r3
    29f2:	421d      	tst	r5, r3
    29f4:	d00b      	beq.n	2a0e <__nrfy_internal_gpiote_events_process.constprop.0+0x52>
    29f6:	f102 42a0 	add.w	r2, r2, #1342177280	; 0x50000000
    29fa:	f502 4250 	add.w	r2, r2, #53248	; 0xd000
    29fe:	f8d2 c000 	ldr.w	ip, [r2]
    2a02:	f1bc 0f00 	cmp.w	ip, #0
    2a06:	d002      	beq.n	2a0e <__nrfy_internal_gpiote_events_process.constprop.0+0x52>
    2a08:	6017      	str	r7, [r2, #0]
    2a0a:	6812      	ldr	r2, [r2, #0]
    2a0c:	4318      	orrs	r0, r3
    2a0e:	3401      	adds	r4, #1
    2a10:	e7da      	b.n	29c8 <__nrfy_internal_gpiote_events_process.constprop.0+0xc>
    2a12:	bf00      	nop
    2a14:	5000d000 	.word	0x5000d000

00002a18 <pin_uninit>:
    2a18:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    2a1a:	4606      	mov	r6, r0
    2a1c:	4608      	mov	r0, r1
    2a1e:	f7ff ff35 	bl	288c <get_pin_idx>
    2a22:	4f1a      	ldr	r7, [pc, #104]	; (2a8c <pin_uninit+0x74>)
    2a24:	f100 0508 	add.w	r5, r0, #8
    2a28:	f837 3015 	ldrh.w	r3, [r7, r5, lsl #1]
    2a2c:	460c      	mov	r4, r1
    2a2e:	07db      	lsls	r3, r3, #31
    2a30:	d52a      	bpl.n	2a88 <pin_uninit+0x70>
    2a32:	4630      	mov	r0, r6
    2a34:	f002 f8c0 	bl	4bb8 <pin_trigger_disable>
    2a38:	4620      	mov	r0, r4
    2a3a:	f7ff ff69 	bl	2910 <pin_in_use_by_te.constprop.0>
    2a3e:	b158      	cbz	r0, 2a58 <pin_uninit+0x40>
    2a40:	4620      	mov	r0, r4
    2a42:	f7ff ff4d 	bl	28e0 <pin_te_get.constprop.0>
    2a46:	2200      	movs	r2, #0
    2a48:	6831      	ldr	r1, [r6, #0]
    2a4a:	b200      	sxth	r0, r0
    2a4c:	eb01 0380 	add.w	r3, r1, r0, lsl #2
    2a50:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    2a54:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    2a58:	4620      	mov	r0, r4
    2a5a:	f7ff ff83 	bl	2964 <release_handler.isra.0>
    2a5e:	2300      	movs	r3, #0
    2a60:	a801      	add	r0, sp, #4
    2a62:	f827 3015 	strh.w	r3, [r7, r5, lsl #1]
    2a66:	9401      	str	r4, [sp, #4]
    2a68:	f7ff fefe 	bl	2868 <nrf_gpio_pin_port_decode>
    2a6c:	9b01      	ldr	r3, [sp, #4]
    2a6e:	eb00 0083 	add.w	r0, r0, r3, lsl #2
    2a72:	f8d0 2200 	ldr.w	r2, [r0, #512]	; 0x200
    2a76:	4b06      	ldr	r3, [pc, #24]	; (2a90 <pin_uninit+0x78>)
    2a78:	4013      	ands	r3, r2
    2a7a:	f043 0302 	orr.w	r3, r3, #2
    2a7e:	f8c0 3200 	str.w	r3, [r0, #512]	; 0x200
    2a82:	4804      	ldr	r0, [pc, #16]	; (2a94 <pin_uninit+0x7c>)
    2a84:	b003      	add	sp, #12
    2a86:	bdf0      	pop	{r4, r5, r6, r7, pc}
    2a88:	4803      	ldr	r0, [pc, #12]	; (2a98 <pin_uninit+0x80>)
    2a8a:	e7fb      	b.n	2a84 <pin_uninit+0x6c>
    2a8c:	2000001c 	.word	0x2000001c
    2a90:	fffcf0f0 	.word	0xfffcf0f0
    2a94:	0bad0000 	.word	0x0bad0000
    2a98:	0bad0004 	.word	0x0bad0004

00002a9c <nrfx_gpiote_input_configure>:
    2a9c:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    2aa0:	4616      	mov	r6, r2
    2aa2:	4680      	mov	r8, r0
    2aa4:	b085      	sub	sp, #20
    2aa6:	4608      	mov	r0, r1
    2aa8:	f7ff fef0 	bl	288c <get_pin_idx>
    2aac:	460d      	mov	r5, r1
    2aae:	6831      	ldr	r1, [r6, #0]
    2ab0:	4604      	mov	r4, r0
    2ab2:	b309      	cbz	r1, 2af8 <nrfx_gpiote_input_configure+0x5c>
    2ab4:	4628      	mov	r0, r5
    2ab6:	f7ff ff1f 	bl	28f8 <pin_is_output.constprop.0>
    2aba:	b118      	cbz	r0, 2ac4 <nrfx_gpiote_input_configure+0x28>
    2abc:	4628      	mov	r0, r5
    2abe:	f7ff ff27 	bl	2910 <pin_in_use_by_te.constprop.0>
    2ac2:	bb10      	cbnz	r0, 2b0a <nrfx_gpiote_input_configure+0x6e>
    2ac4:	2300      	movs	r3, #0
    2ac6:	f10d 020f 	add.w	r2, sp, #15
    2aca:	e9cd 3300 	strd	r3, r3, [sp]
    2ace:	f88d 300e 	strb.w	r3, [sp, #14]
    2ad2:	f88d 300f 	strb.w	r3, [sp, #15]
    2ad6:	4628      	mov	r0, r5
    2ad8:	460b      	mov	r3, r1
    2ada:	f10d 010e 	add.w	r1, sp, #14
    2ade:	f002 f813 	bl	4b08 <nrf_gpio_reconfigure>
    2ae2:	4a48      	ldr	r2, [pc, #288]	; (2c04 <nrfx_gpiote_input_configure+0x168>)
    2ae4:	f104 0108 	add.w	r1, r4, #8
    2ae8:	f832 3011 	ldrh.w	r3, [r2, r1, lsl #1]
    2aec:	f023 0302 	bic.w	r3, r3, #2
    2af0:	f043 0301 	orr.w	r3, r3, #1
    2af4:	f822 3011 	strh.w	r3, [r2, r1, lsl #1]
    2af8:	6873      	ldr	r3, [r6, #4]
    2afa:	b37b      	cbz	r3, 2b5c <nrfx_gpiote_input_configure+0xc0>
    2afc:	4628      	mov	r0, r5
    2afe:	781f      	ldrb	r7, [r3, #0]
    2b00:	6859      	ldr	r1, [r3, #4]
    2b02:	f7ff fef9 	bl	28f8 <pin_is_output.constprop.0>
    2b06:	b110      	cbz	r0, 2b0e <nrfx_gpiote_input_configure+0x72>
    2b08:	b1e9      	cbz	r1, 2b46 <nrfx_gpiote_input_configure+0xaa>
    2b0a:	483f      	ldr	r0, [pc, #252]	; (2c08 <nrfx_gpiote_input_configure+0x16c>)
    2b0c:	e029      	b.n	2b62 <nrfx_gpiote_input_configure+0xc6>
    2b0e:	4a3d      	ldr	r2, [pc, #244]	; (2c04 <nrfx_gpiote_input_configure+0x168>)
    2b10:	f104 0008 	add.w	r0, r4, #8
    2b14:	f832 3010 	ldrh.w	r3, [r2, r0, lsl #1]
    2b18:	f023 0320 	bic.w	r3, r3, #32
    2b1c:	04db      	lsls	r3, r3, #19
    2b1e:	0cdb      	lsrs	r3, r3, #19
    2b20:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    2b24:	b179      	cbz	r1, 2b46 <nrfx_gpiote_input_configure+0xaa>
    2b26:	2f03      	cmp	r7, #3
    2b28:	d8ef      	bhi.n	2b0a <nrfx_gpiote_input_configure+0x6e>
    2b2a:	6871      	ldr	r1, [r6, #4]
    2b2c:	f8d1 e004 	ldr.w	lr, [r1, #4]
    2b30:	f8d8 1000 	ldr.w	r1, [r8]
    2b34:	f89e c000 	ldrb.w	ip, [lr]
    2b38:	eb01 018c 	add.w	r1, r1, ip, lsl #2
    2b3c:	b9a7      	cbnz	r7, 2b68 <nrfx_gpiote_input_configure+0xcc>
    2b3e:	f8c1 7510 	str.w	r7, [r1, #1296]	; 0x510
    2b42:	f8c1 7510 	str.w	r7, [r1, #1296]	; 0x510
    2b46:	4a2f      	ldr	r2, [pc, #188]	; (2c04 <nrfx_gpiote_input_configure+0x168>)
    2b48:	f104 0108 	add.w	r1, r4, #8
    2b4c:	f832 3011 	ldrh.w	r3, [r2, r1, lsl #1]
    2b50:	f023 031c 	bic.w	r3, r3, #28
    2b54:	ea43 0387 	orr.w	r3, r3, r7, lsl #2
    2b58:	f822 3011 	strh.w	r3, [r2, r1, lsl #1]
    2b5c:	68b3      	ldr	r3, [r6, #8]
    2b5e:	bb3b      	cbnz	r3, 2bb0 <nrfx_gpiote_input_configure+0x114>
    2b60:	482a      	ldr	r0, [pc, #168]	; (2c0c <nrfx_gpiote_input_configure+0x170>)
    2b62:	b005      	add	sp, #20
    2b64:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    2b68:	f8d1 e510 	ldr.w	lr, [r1, #1296]	; 0x510
    2b6c:	ea43 334c 	orr.w	r3, r3, ip, lsl #13
    2b70:	f02e 0e03 	bic.w	lr, lr, #3
    2b74:	f8c1 e510 	str.w	lr, [r1, #1296]	; 0x510
    2b78:	f8d8 1000 	ldr.w	r1, [r8]
    2b7c:	f043 0320 	orr.w	r3, r3, #32
    2b80:	eb01 0e8c 	add.w	lr, r1, ip, lsl #2
    2b84:	f8de 1510 	ldr.w	r1, [lr, #1296]	; 0x510
    2b88:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    2b8c:	f421 314f 	bic.w	r1, r1, #211968	; 0x33c00
    2b90:	f421 7140 	bic.w	r1, r1, #768	; 0x300
    2b94:	f8ce 1510 	str.w	r1, [lr, #1296]	; 0x510
    2b98:	0229      	lsls	r1, r5, #8
    2b9a:	f8de 8510 	ldr.w	r8, [lr, #1296]	; 0x510
    2b9e:	f401 517c 	and.w	r1, r1, #16128	; 0x3f00
    2ba2:	ea41 4107 	orr.w	r1, r1, r7, lsl #16
    2ba6:	ea41 0108 	orr.w	r1, r1, r8
    2baa:	f8ce 1510 	str.w	r1, [lr, #1296]	; 0x510
    2bae:	e7ca      	b.n	2b46 <nrfx_gpiote_input_configure+0xaa>
    2bb0:	4628      	mov	r0, r5
    2bb2:	e9d3 6700 	ldrd	r6, r7, [r3]
    2bb6:	f7ff fed5 	bl	2964 <release_handler.isra.0>
    2bba:	2e00      	cmp	r6, #0
    2bbc:	d0d0      	beq.n	2b60 <nrfx_gpiote_input_configure+0xc4>
    2bbe:	4d11      	ldr	r5, [pc, #68]	; (2c04 <nrfx_gpiote_input_configure+0x168>)
    2bc0:	e9d5 2300 	ldrd	r2, r3, [r5]
    2bc4:	4296      	cmp	r6, r2
    2bc6:	d103      	bne.n	2bd0 <nrfx_gpiote_input_configure+0x134>
    2bc8:	429f      	cmp	r7, r3
    2bca:	d101      	bne.n	2bd0 <nrfx_gpiote_input_configure+0x134>
    2bcc:	2200      	movs	r2, #0
    2bce:	e009      	b.n	2be4 <nrfx_gpiote_input_configure+0x148>
    2bd0:	480f      	ldr	r0, [pc, #60]	; (2c10 <nrfx_gpiote_input_configure+0x174>)
    2bd2:	f10d 010f 	add.w	r1, sp, #15
    2bd6:	f7ff fd17 	bl	2608 <nrfx_flag32_alloc>
    2bda:	4b0c      	ldr	r3, [pc, #48]	; (2c0c <nrfx_gpiote_input_configure+0x170>)
    2bdc:	4298      	cmp	r0, r3
    2bde:	d1c0      	bne.n	2b62 <nrfx_gpiote_input_configure+0xc6>
    2be0:	f89d 200f 	ldrb.w	r2, [sp, #15]
    2be4:	eb05 03c2 	add.w	r3, r5, r2, lsl #3
    2be8:	3408      	adds	r4, #8
    2bea:	605f      	str	r7, [r3, #4]
    2bec:	f835 3014 	ldrh.w	r3, [r5, r4, lsl #1]
    2bf0:	f845 6032 	str.w	r6, [r5, r2, lsl #3]
    2bf4:	ea43 2342 	orr.w	r3, r3, r2, lsl #9
    2bf8:	f443 7380 	orr.w	r3, r3, #256	; 0x100
    2bfc:	f825 3014 	strh.w	r3, [r5, r4, lsl #1]
    2c00:	e7ae      	b.n	2b60 <nrfx_gpiote_input_configure+0xc4>
    2c02:	bf00      	nop
    2c04:	2000001c 	.word	0x2000001c
    2c08:	0bad0004 	.word	0x0bad0004
    2c0c:	0bad0000 	.word	0x0bad0000
    2c10:	20000094 	.word	0x20000094

00002c14 <nrfx_gpiote_output_configure>:
    2c14:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    2c18:	460c      	mov	r4, r1
    2c1a:	4680      	mov	r8, r0
    2c1c:	b085      	sub	sp, #20
    2c1e:	4620      	mov	r0, r4
    2c20:	4611      	mov	r1, r2
    2c22:	461d      	mov	r5, r3
    2c24:	f7ff fe32 	bl	288c <get_pin_idx>
    2c28:	4606      	mov	r6, r0
    2c2a:	b329      	cbz	r1, 2c78 <nrfx_gpiote_output_configure+0x64>
    2c2c:	4620      	mov	r0, r4
    2c2e:	f7ff fe63 	bl	28f8 <pin_is_output.constprop.0>
    2c32:	b918      	cbnz	r0, 2c3c <nrfx_gpiote_output_configure+0x28>
    2c34:	4620      	mov	r0, r4
    2c36:	f7ff fe6b 	bl	2910 <pin_in_use_by_te.constprop.0>
    2c3a:	bb18      	cbnz	r0, 2c84 <nrfx_gpiote_output_configure+0x70>
    2c3c:	4f33      	ldr	r7, [pc, #204]	; (2d0c <nrfx_gpiote_output_configure+0xf8>)
    2c3e:	f106 0908 	add.w	r9, r6, #8
    2c42:	f837 3019 	ldrh.w	r3, [r7, r9, lsl #1]
    2c46:	f013 0f1c 	tst.w	r3, #28
    2c4a:	d002      	beq.n	2c52 <nrfx_gpiote_output_configure+0x3e>
    2c4c:	784b      	ldrb	r3, [r1, #1]
    2c4e:	2b01      	cmp	r3, #1
    2c50:	d018      	beq.n	2c84 <nrfx_gpiote_output_configure+0x70>
    2c52:	2301      	movs	r3, #1
    2c54:	f88d 300f 	strb.w	r3, [sp, #15]
    2c58:	2300      	movs	r3, #0
    2c5a:	1c4a      	adds	r2, r1, #1
    2c5c:	e9cd 1300 	strd	r1, r3, [sp]
    2c60:	4620      	mov	r0, r4
    2c62:	1c8b      	adds	r3, r1, #2
    2c64:	f10d 010f 	add.w	r1, sp, #15
    2c68:	f001 ff4e 	bl	4b08 <nrf_gpio_reconfigure>
    2c6c:	f837 3019 	ldrh.w	r3, [r7, r9, lsl #1]
    2c70:	f043 0303 	orr.w	r3, r3, #3
    2c74:	f827 3019 	strh.w	r3, [r7, r9, lsl #1]
    2c78:	2d00      	cmp	r5, #0
    2c7a:	d044      	beq.n	2d06 <nrfx_gpiote_output_configure+0xf2>
    2c7c:	4620      	mov	r0, r4
    2c7e:	f7ff fe3b 	bl	28f8 <pin_is_output.constprop.0>
    2c82:	b918      	cbnz	r0, 2c8c <nrfx_gpiote_output_configure+0x78>
    2c84:	4822      	ldr	r0, [pc, #136]	; (2d10 <nrfx_gpiote_output_configure+0xfc>)
    2c86:	b005      	add	sp, #20
    2c88:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    2c8c:	2200      	movs	r2, #0
    2c8e:	f895 c000 	ldrb.w	ip, [r5]
    2c92:	f8d8 3000 	ldr.w	r3, [r8]
    2c96:	4f1d      	ldr	r7, [pc, #116]	; (2d0c <nrfx_gpiote_output_configure+0xf8>)
    2c98:	eb03 038c 	add.w	r3, r3, ip, lsl #2
    2c9c:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    2ca0:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    2ca4:	f106 0208 	add.w	r2, r6, #8
    2ca8:	f837 1012 	ldrh.w	r1, [r7, r2, lsl #1]
    2cac:	ea4f 0e8c 	mov.w	lr, ip, lsl #2
    2cb0:	f021 0120 	bic.w	r1, r1, #32
    2cb4:	04c9      	lsls	r1, r1, #19
    2cb6:	0cc9      	lsrs	r1, r1, #19
    2cb8:	f827 1012 	strh.w	r1, [r7, r2, lsl #1]
    2cbc:	786e      	ldrb	r6, [r5, #1]
    2cbe:	b316      	cbz	r6, 2d06 <nrfx_gpiote_output_configure+0xf2>
    2cc0:	f8d8 0000 	ldr.w	r0, [r8]
    2cc4:	78ad      	ldrb	r5, [r5, #2]
    2cc6:	4470      	add	r0, lr
    2cc8:	f8d0 3510 	ldr.w	r3, [r0, #1296]	; 0x510
    2ccc:	0436      	lsls	r6, r6, #16
    2cce:	f423 1399 	bic.w	r3, r3, #1253376	; 0x132000
    2cd2:	f423 53f8 	bic.w	r3, r3, #7936	; 0x1f00
    2cd6:	f8c0 3510 	str.w	r3, [r0, #1296]	; 0x510
    2cda:	0223      	lsls	r3, r4, #8
    2cdc:	f403 537c 	and.w	r3, r3, #16128	; 0x3f00
    2ce0:	f406 3640 	and.w	r6, r6, #196608	; 0x30000
    2ce4:	052d      	lsls	r5, r5, #20
    2ce6:	f8d0 e510 	ldr.w	lr, [r0, #1296]	; 0x510
    2cea:	4333      	orrs	r3, r6
    2cec:	f405 1580 	and.w	r5, r5, #1048576	; 0x100000
    2cf0:	432b      	orrs	r3, r5
    2cf2:	ea41 314c 	orr.w	r1, r1, ip, lsl #13
    2cf6:	ea43 030e 	orr.w	r3, r3, lr
    2cfa:	f041 0120 	orr.w	r1, r1, #32
    2cfe:	f8c0 3510 	str.w	r3, [r0, #1296]	; 0x510
    2d02:	f827 1012 	strh.w	r1, [r7, r2, lsl #1]
    2d06:	4803      	ldr	r0, [pc, #12]	; (2d14 <nrfx_gpiote_output_configure+0x100>)
    2d08:	e7bd      	b.n	2c86 <nrfx_gpiote_output_configure+0x72>
    2d0a:	bf00      	nop
    2d0c:	2000001c 	.word	0x2000001c
    2d10:	0bad0004 	.word	0x0bad0004
    2d14:	0bad0000 	.word	0x0bad0000

00002d18 <nrfx_gpiote_global_callback_set>:
    2d18:	4b01      	ldr	r3, [pc, #4]	; (2d20 <nrfx_gpiote_global_callback_set+0x8>)
    2d1a:	e9c3 1202 	strd	r1, r2, [r3, #8]
    2d1e:	4770      	bx	lr
    2d20:	2000001c 	.word	0x2000001c

00002d24 <nrfx_gpiote_channel_get>:
    2d24:	b510      	push	{r4, lr}
    2d26:	4608      	mov	r0, r1
    2d28:	4614      	mov	r4, r2
    2d2a:	f7ff fdf1 	bl	2910 <pin_in_use_by_te.constprop.0>
    2d2e:	b150      	cbz	r0, 2d46 <nrfx_gpiote_channel_get+0x22>
    2d30:	4608      	mov	r0, r1
    2d32:	f7ff fdab 	bl	288c <get_pin_idx>
    2d36:	4b05      	ldr	r3, [pc, #20]	; (2d4c <nrfx_gpiote_channel_get+0x28>)
    2d38:	3008      	adds	r0, #8
    2d3a:	f833 3010 	ldrh.w	r3, [r3, r0, lsl #1]
    2d3e:	4804      	ldr	r0, [pc, #16]	; (2d50 <nrfx_gpiote_channel_get+0x2c>)
    2d40:	0b5b      	lsrs	r3, r3, #13
    2d42:	7023      	strb	r3, [r4, #0]
    2d44:	bd10      	pop	{r4, pc}
    2d46:	4803      	ldr	r0, [pc, #12]	; (2d54 <nrfx_gpiote_channel_get+0x30>)
    2d48:	e7fc      	b.n	2d44 <nrfx_gpiote_channel_get+0x20>
    2d4a:	bf00      	nop
    2d4c:	2000001c 	.word	0x2000001c
    2d50:	0bad0000 	.word	0x0bad0000
    2d54:	0bad0004 	.word	0x0bad0004

00002d58 <nrfx_gpiote_init>:
    2d58:	b570      	push	{r4, r5, r6, lr}
    2d5a:	4d15      	ldr	r5, [pc, #84]	; (2db0 <nrfx_gpiote_init+0x58>)
    2d5c:	4606      	mov	r6, r0
    2d5e:	f895 4080 	ldrb.w	r4, [r5, #128]	; 0x80
    2d62:	bb1c      	cbnz	r4, 2dac <nrfx_gpiote_init+0x54>
    2d64:	4621      	mov	r1, r4
    2d66:	2260      	movs	r2, #96	; 0x60
    2d68:	f105 0010 	add.w	r0, r5, #16
    2d6c:	f002 f867 	bl	4e3e <memset>
    2d70:	4621      	mov	r1, r4
    2d72:	6830      	ldr	r0, [r6, #0]
    2d74:	6f2e      	ldr	r6, [r5, #112]	; 0x70
    2d76:	428e      	cmp	r6, r1
    2d78:	d10e      	bne.n	2d98 <nrfx_gpiote_init+0x40>
    2d7a:	2300      	movs	r3, #0
    2d7c:	f8c0 317c 	str.w	r3, [r0, #380]	; 0x17c
    2d80:	f8d0 317c 	ldr.w	r3, [r0, #380]	; 0x17c
    2d84:	f340 3007 	sbfx	r0, r0, #12, #8
    2d88:	f7fe f860 	bl	e4c <arch_irq_enable>
    2d8c:	2301      	movs	r3, #1
    2d8e:	4809      	ldr	r0, [pc, #36]	; (2db4 <nrfx_gpiote_init+0x5c>)
    2d90:	f885 3080 	strb.w	r3, [r5, #128]	; 0x80
    2d94:	67ab      	str	r3, [r5, #120]	; 0x78
    2d96:	bd70      	pop	{r4, r5, r6, pc}
    2d98:	b2cb      	uxtb	r3, r1
    2d9a:	009b      	lsls	r3, r3, #2
    2d9c:	f503 7280 	add.w	r2, r3, #256	; 0x100
    2da0:	2b7c      	cmp	r3, #124	; 0x7c
    2da2:	bf04      	itt	eq
    2da4:	5084      	streq	r4, [r0, r2]
    2da6:	5883      	ldreq	r3, [r0, r2]
    2da8:	3101      	adds	r1, #1
    2daa:	e7e4      	b.n	2d76 <nrfx_gpiote_init+0x1e>
    2dac:	4802      	ldr	r0, [pc, #8]	; (2db8 <nrfx_gpiote_init+0x60>)
    2dae:	e7f2      	b.n	2d96 <nrfx_gpiote_init+0x3e>
    2db0:	2000001c 	.word	0x2000001c
    2db4:	0bad0000 	.word	0x0bad0000
    2db8:	0bad000c 	.word	0x0bad000c

00002dbc <nrfx_gpiote_init_check>:
    2dbc:	4b03      	ldr	r3, [pc, #12]	; (2dcc <nrfx_gpiote_init_check+0x10>)
    2dbe:	f893 0080 	ldrb.w	r0, [r3, #128]	; 0x80
    2dc2:	3800      	subs	r0, #0
    2dc4:	bf18      	it	ne
    2dc6:	2001      	movne	r0, #1
    2dc8:	4770      	bx	lr
    2dca:	bf00      	nop
    2dcc:	2000001c 	.word	0x2000001c

00002dd0 <nrfx_gpiote_channel_free>:
    2dd0:	4801      	ldr	r0, [pc, #4]	; (2dd8 <nrfx_gpiote_channel_free+0x8>)
    2dd2:	f7ff bc39 	b.w	2648 <nrfx_flag32_free>
    2dd6:	bf00      	nop
    2dd8:	20000090 	.word	0x20000090

00002ddc <nrfx_gpiote_channel_alloc>:
    2ddc:	4801      	ldr	r0, [pc, #4]	; (2de4 <nrfx_gpiote_channel_alloc+0x8>)
    2dde:	f7ff bc13 	b.w	2608 <nrfx_flag32_alloc>
    2de2:	bf00      	nop
    2de4:	20000090 	.word	0x20000090

00002de8 <nrfx_gpiote_trigger_enable>:
    2de8:	b573      	push	{r0, r1, r4, r5, r6, lr}
    2dea:	6803      	ldr	r3, [r0, #0]
    2dec:	4616      	mov	r6, r2
    2dee:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    2df2:	4605      	mov	r5, r0
    2df4:	2a00      	cmp	r2, #0
    2df6:	bfa8      	it	ge
    2df8:	f04f 4200 	movge.w	r2, #2147483648	; 0x80000000
    2dfc:	4608      	mov	r0, r1
    2dfe:	bfa8      	it	ge
    2e00:	f8c3 2304 	strge.w	r2, [r3, #772]	; 0x304
    2e04:	460c      	mov	r4, r1
    2e06:	f7ff fd83 	bl	2910 <pin_in_use_by_te.constprop.0>
    2e0a:	b300      	cbz	r0, 2e4e <nrfx_gpiote_trigger_enable+0x66>
    2e0c:	4608      	mov	r0, r1
    2e0e:	f7ff fd73 	bl	28f8 <pin_is_output.constprop.0>
    2e12:	4601      	mov	r1, r0
    2e14:	b9d8      	cbnz	r0, 2e4e <nrfx_gpiote_trigger_enable+0x66>
    2e16:	4620      	mov	r0, r4
    2e18:	f7ff fd62 	bl	28e0 <pin_te_get.constprop.0>
    2e1c:	b204      	sxth	r4, r0
    2e1e:	00a4      	lsls	r4, r4, #2
    2e20:	4603      	mov	r3, r0
    2e22:	6828      	ldr	r0, [r5, #0]
    2e24:	f504 7280 	add.w	r2, r4, #256	; 0x100
    2e28:	5081      	str	r1, [r0, r2]
    2e2a:	6829      	ldr	r1, [r5, #0]
    2e2c:	5882      	ldr	r2, [r0, r2]
    2e2e:	4421      	add	r1, r4
    2e30:	f8d1 2510 	ldr.w	r2, [r1, #1296]	; 0x510
    2e34:	f042 0201 	orr.w	r2, r2, #1
    2e38:	f8c1 2510 	str.w	r2, [r1, #1296]	; 0x510
    2e3c:	b12e      	cbz	r6, 2e4a <nrfx_gpiote_trigger_enable+0x62>
    2e3e:	2201      	movs	r2, #1
    2e40:	6829      	ldr	r1, [r5, #0]
    2e42:	fa02 f303 	lsl.w	r3, r2, r3
    2e46:	f8c1 3304 	str.w	r3, [r1, #772]	; 0x304
    2e4a:	b002      	add	sp, #8
    2e4c:	bd70      	pop	{r4, r5, r6, pc}
    2e4e:	4620      	mov	r0, r4
    2e50:	f7ff fd1c 	bl	288c <get_pin_idx>
    2e54:	4b0e      	ldr	r3, [pc, #56]	; (2e90 <nrfx_gpiote_trigger_enable+0xa8>)
    2e56:	3008      	adds	r0, #8
    2e58:	f833 3010 	ldrh.w	r3, [r3, r0, lsl #1]
    2e5c:	f3c3 0382 	ubfx	r3, r3, #2, #3
    2e60:	2b04      	cmp	r3, #4
    2e62:	d011      	beq.n	2e88 <nrfx_gpiote_trigger_enable+0xa0>
    2e64:	2b05      	cmp	r3, #5
    2e66:	d011      	beq.n	2e8c <nrfx_gpiote_trigger_enable+0xa4>
    2e68:	a801      	add	r0, sp, #4
    2e6a:	9401      	str	r4, [sp, #4]
    2e6c:	f7ff fcfc 	bl	2868 <nrf_gpio_pin_port_decode>
    2e70:	9a01      	ldr	r2, [sp, #4]
    2e72:	6903      	ldr	r3, [r0, #16]
    2e74:	40d3      	lsrs	r3, r2
    2e76:	f003 0301 	and.w	r3, r3, #1
    2e7a:	1c99      	adds	r1, r3, #2
    2e7c:	4620      	mov	r0, r4
    2e7e:	b002      	add	sp, #8
    2e80:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    2e84:	f001 be89 	b.w	4b9a <nrf_gpio_cfg_sense_set>
    2e88:	2103      	movs	r1, #3
    2e8a:	e7f7      	b.n	2e7c <nrfx_gpiote_trigger_enable+0x94>
    2e8c:	2102      	movs	r1, #2
    2e8e:	e7f5      	b.n	2e7c <nrfx_gpiote_trigger_enable+0x94>
    2e90:	2000001c 	.word	0x2000001c

00002e94 <nrfx_gpiote_0_irq_handler>:
    2e94:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    2e98:	4b68      	ldr	r3, [pc, #416]	; (303c <nrfx_gpiote_0_irq_handler+0x1a8>)
    2e9a:	f8df 81a4 	ldr.w	r8, [pc, #420]	; 3040 <nrfx_gpiote_0_irq_handler+0x1ac>
    2e9e:	f8d3 0304 	ldr.w	r0, [r3, #772]	; 0x304
    2ea2:	f8d8 1070 	ldr.w	r1, [r8, #112]	; 0x70
    2ea6:	b2c0      	uxtb	r0, r0
    2ea8:	b089      	sub	sp, #36	; 0x24
    2eaa:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    2eae:	f7ff fd85 	bl	29bc <__nrfy_internal_gpiote_events_process.constprop.0>
    2eb2:	1e05      	subs	r5, r0, #0
    2eb4:	da2f      	bge.n	2f16 <nrfx_gpiote_0_irq_handler+0x82>
    2eb6:	46c2      	mov	sl, r8
    2eb8:	2300      	movs	r3, #0
    2eba:	f85a 1f7c 	ldr.w	r1, [sl, #124]!
    2ebe:	a806      	add	r0, sp, #24
    2ec0:	e9cd 3306 	strd	r3, r3, [sp, #24]
    2ec4:	f7ff fd30 	bl	2928 <latch_pending_read_and_check>
    2ec8:	f04f 0b00 	mov.w	fp, #0
    2ecc:	4b5d      	ldr	r3, [pc, #372]	; (3044 <nrfx_gpiote_0_irq_handler+0x1b0>)
    2ece:	f10d 0918 	add.w	r9, sp, #24
    2ed2:	9301      	str	r3, [sp, #4]
    2ed4:	9a01      	ldr	r2, [sp, #4]
    2ed6:	f812 3b01 	ldrb.w	r3, [r2], #1
    2eda:	9201      	str	r2, [sp, #4]
    2edc:	08da      	lsrs	r2, r3, #3
    2ede:	f81a 2002 	ldrb.w	r2, [sl, r2]
    2ee2:	f003 0307 	and.w	r3, r3, #7
    2ee6:	fa22 f303 	lsr.w	r3, r2, r3
    2eea:	07da      	lsls	r2, r3, #31
    2eec:	d41c      	bmi.n	2f28 <nrfx_gpiote_0_irq_handler+0x94>
    2eee:	f109 0904 	add.w	r9, r9, #4
    2ef2:	f1bb 0f00 	cmp.w	fp, #0
    2ef6:	d014      	beq.n	2f22 <nrfx_gpiote_0_irq_handler+0x8e>
    2ef8:	f8d8 1070 	ldr.w	r1, [r8, #112]	; 0x70
    2efc:	f04f 4000 	mov.w	r0, #2147483648	; 0x80000000
    2f00:	f7ff fd5c 	bl	29bc <__nrfy_internal_gpiote_events_process.constprop.0>
    2f04:	f8d8 107c 	ldr.w	r1, [r8, #124]	; 0x7c
    2f08:	a806      	add	r0, sp, #24
    2f0a:	f7ff fd0d 	bl	2928 <latch_pending_read_and_check>
    2f0e:	2800      	cmp	r0, #0
    2f10:	d1da      	bne.n	2ec8 <nrfx_gpiote_0_irq_handler+0x34>
    2f12:	f025 4500 	bic.w	r5, r5, #2147483648	; 0x80000000
    2f16:	2401      	movs	r4, #1
    2f18:	2d00      	cmp	r5, #0
    2f1a:	d176      	bne.n	300a <nrfx_gpiote_0_irq_handler+0x176>
    2f1c:	b009      	add	sp, #36	; 0x24
    2f1e:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    2f22:	f04f 0b01 	mov.w	fp, #1
    2f26:	e7d5      	b.n	2ed4 <nrfx_gpiote_0_irq_handler+0x40>
    2f28:	4b47      	ldr	r3, [pc, #284]	; (3048 <nrfx_gpiote_0_irq_handler+0x1b4>)
    2f2a:	445b      	add	r3, fp
    2f2c:	9302      	str	r3, [sp, #8]
    2f2e:	f8d9 1000 	ldr.w	r1, [r9]
    2f32:	2900      	cmp	r1, #0
    2f34:	d0db      	beq.n	2eee <nrfx_gpiote_0_irq_handler+0x5a>
    2f36:	fa91 f1a1 	rbit	r1, r1
    2f3a:	fab1 f181 	clz	r1, r1
    2f3e:	9b02      	ldr	r3, [sp, #8]
    2f40:	781c      	ldrb	r4, [r3, #0]
    2f42:	ea41 1444 	orr.w	r4, r1, r4, lsl #5
    2f46:	4620      	mov	r0, r4
    2f48:	f7ff fca0 	bl	288c <get_pin_idx>
    2f4c:	3008      	adds	r0, #8
    2f4e:	f838 7010 	ldrh.w	r7, [r8, r0, lsl #1]
    2f52:	08c8      	lsrs	r0, r1, #3
    2f54:	08bb      	lsrs	r3, r7, #2
    2f56:	9303      	str	r3, [sp, #12]
    2f58:	2301      	movs	r3, #1
    2f5a:	f819 2000 	ldrb.w	r2, [r9, r0]
    2f5e:	f001 0107 	and.w	r1, r1, #7
    2f62:	fa03 f101 	lsl.w	r1, r3, r1
    2f66:	ea22 0201 	bic.w	r2, r2, r1
    2f6a:	f809 2000 	strb.w	r2, [r9, r0]
    2f6e:	a805      	add	r0, sp, #20
    2f70:	9405      	str	r4, [sp, #20]
    2f72:	f7ff fc79 	bl	2868 <nrf_gpio_pin_port_decode>
    2f76:	9a05      	ldr	r2, [sp, #20]
    2f78:	9b03      	ldr	r3, [sp, #12]
    2f7a:	3280      	adds	r2, #128	; 0x80
    2f7c:	f850 2022 	ldr.w	r2, [r0, r2, lsl #2]
    2f80:	f3c7 0682 	ubfx	r6, r7, #2, #3
    2f84:	075b      	lsls	r3, r3, #29
    2f86:	4637      	mov	r7, r6
    2f88:	f3c2 4201 	ubfx	r2, r2, #16, #2
    2f8c:	d522      	bpl.n	2fd4 <nrfx_gpiote_0_irq_handler+0x140>
    2f8e:	4620      	mov	r0, r4
    2f90:	4639      	mov	r1, r7
    2f92:	b2d6      	uxtb	r6, r2
    2f94:	f7ff fc84 	bl	28a0 <call_handler.constprop.0>
    2f98:	a805      	add	r0, sp, #20
    2f9a:	9405      	str	r4, [sp, #20]
    2f9c:	f7ff fc64 	bl	2868 <nrf_gpio_pin_port_decode>
    2fa0:	9b05      	ldr	r3, [sp, #20]
    2fa2:	3380      	adds	r3, #128	; 0x80
    2fa4:	f850 3023 	ldr.w	r3, [r0, r3, lsl #2]
    2fa8:	f3c3 4301 	ubfx	r3, r3, #16, #2
    2fac:	429e      	cmp	r6, r3
    2fae:	d107      	bne.n	2fc0 <nrfx_gpiote_0_irq_handler+0x12c>
    2fb0:	2100      	movs	r1, #0
    2fb2:	4620      	mov	r0, r4
    2fb4:	f001 fdf1 	bl	4b9a <nrf_gpio_cfg_sense_set>
    2fb8:	4631      	mov	r1, r6
    2fba:	4620      	mov	r0, r4
    2fbc:	f001 fded 	bl	4b9a <nrf_gpio_cfg_sense_set>
    2fc0:	a805      	add	r0, sp, #20
    2fc2:	9405      	str	r4, [sp, #20]
    2fc4:	f7ff fc50 	bl	2868 <nrf_gpio_pin_port_decode>
    2fc8:	2201      	movs	r2, #1
    2fca:	9b05      	ldr	r3, [sp, #20]
    2fcc:	fa02 f303 	lsl.w	r3, r2, r3
    2fd0:	6203      	str	r3, [r0, #32]
    2fd2:	e7ac      	b.n	2f2e <nrfx_gpiote_0_irq_handler+0x9a>
    2fd4:	2a02      	cmp	r2, #2
    2fd6:	d10c      	bne.n	2ff2 <nrfx_gpiote_0_irq_handler+0x15e>
    2fd8:	2103      	movs	r1, #3
    2fda:	4620      	mov	r0, r4
    2fdc:	f001 fddd 	bl	4b9a <nrf_gpio_cfg_sense_set>
    2fe0:	f006 0305 	and.w	r3, r6, #5
    2fe4:	2b01      	cmp	r3, #1
    2fe6:	d1eb      	bne.n	2fc0 <nrfx_gpiote_0_irq_handler+0x12c>
    2fe8:	4639      	mov	r1, r7
    2fea:	4620      	mov	r0, r4
    2fec:	f7ff fc58 	bl	28a0 <call_handler.constprop.0>
    2ff0:	e7e6      	b.n	2fc0 <nrfx_gpiote_0_irq_handler+0x12c>
    2ff2:	2102      	movs	r1, #2
    2ff4:	4620      	mov	r0, r4
    2ff6:	9203      	str	r2, [sp, #12]
    2ff8:	f001 fdcf 	bl	4b9a <nrf_gpio_cfg_sense_set>
    2ffc:	2e03      	cmp	r6, #3
    2ffe:	d0f3      	beq.n	2fe8 <nrfx_gpiote_0_irq_handler+0x154>
    3000:	9a03      	ldr	r2, [sp, #12]
    3002:	2a03      	cmp	r2, #3
    3004:	d1dc      	bne.n	2fc0 <nrfx_gpiote_0_irq_handler+0x12c>
    3006:	2e02      	cmp	r6, #2
    3008:	e7ed      	b.n	2fe6 <nrfx_gpiote_0_irq_handler+0x152>
    300a:	fa95 f3a5 	rbit	r3, r5
    300e:	fab3 f383 	clz	r3, r3
    3012:	fa04 f203 	lsl.w	r2, r4, r3
    3016:	009b      	lsls	r3, r3, #2
    3018:	f103 43a0 	add.w	r3, r3, #1342177280	; 0x50000000
    301c:	f503 4350 	add.w	r3, r3, #53248	; 0xd000
    3020:	f8d3 0510 	ldr.w	r0, [r3, #1296]	; 0x510
    3024:	f8d3 1510 	ldr.w	r1, [r3, #1296]	; 0x510
    3028:	f3c0 2005 	ubfx	r0, r0, #8, #6
    302c:	f3c1 4101 	ubfx	r1, r1, #16, #2
    3030:	ea25 0502 	bic.w	r5, r5, r2
    3034:	f7ff fc34 	bl	28a0 <call_handler.constprop.0>
    3038:	e76e      	b.n	2f18 <nrfx_gpiote_0_irq_handler+0x84>
    303a:	bf00      	nop
    303c:	5000d000 	.word	0x5000d000
    3040:	2000001c 	.word	0x2000001c
    3044:	000056a0 	.word	0x000056a0
    3048:	000056a0 	.word	0x000056a0

0000304c <z_fatal_error>:
    304c:	b538      	push	{r3, r4, r5, lr}
    304e:	f3ef 8511 	mrs	r5, BASEPRI
    3052:	2320      	movs	r3, #32
    3054:	f383 8812 	msr	BASEPRI_MAX, r3
    3058:	f3bf 8f6f 	isb	sy
    305c:	4b06      	ldr	r3, [pc, #24]	; (3078 <z_fatal_error+0x2c>)
    305e:	689c      	ldr	r4, [r3, #8]
    3060:	f001 fdea 	bl	4c38 <k_sys_fatal_error_handler>
    3064:	f385 8811 	msr	BASEPRI, r5
    3068:	f3bf 8f6f 	isb	sy
    306c:	4620      	mov	r0, r4
    306e:	e8bd 4038 	ldmia.w	sp!, {r3, r4, r5, lr}
    3072:	f7fd be6d 	b.w	d50 <z_impl_k_thread_abort>
    3076:	bf00      	nop
    3078:	200003c0 	.word	0x200003c0

0000307c <z_sys_init_run_level>:
    307c:	b538      	push	{r3, r4, r5, lr}
    307e:	4b09      	ldr	r3, [pc, #36]	; (30a4 <z_sys_init_run_level+0x28>)
    3080:	f853 4020 	ldr.w	r4, [r3, r0, lsl #2]
    3084:	3001      	adds	r0, #1
    3086:	f853 5020 	ldr.w	r5, [r3, r0, lsl #2]
    308a:	42a5      	cmp	r5, r4
    308c:	d800      	bhi.n	3090 <z_sys_init_run_level+0x14>
    308e:	bd38      	pop	{r3, r4, r5, pc}
    3090:	6863      	ldr	r3, [r4, #4]
    3092:	b123      	cbz	r3, 309e <z_sys_init_run_level+0x22>
    3094:	4620      	mov	r0, r4
    3096:	f001 fdd2 	bl	4c3e <do_device_init>
    309a:	3408      	adds	r4, #8
    309c:	e7f5      	b.n	308a <z_sys_init_run_level+0xe>
    309e:	6823      	ldr	r3, [r4, #0]
    30a0:	4798      	blx	r3
    30a2:	e7fa      	b.n	309a <z_sys_init_run_level+0x1e>
    30a4:	0000532c 	.word	0x0000532c

000030a8 <bg_thread_main>:
    30a8:	2201      	movs	r2, #1
    30aa:	b570      	push	{r4, r5, r6, lr}
    30ac:	4b2a      	ldr	r3, [pc, #168]	; (3158 <bg_thread_main+0xb0>)
    30ae:	2003      	movs	r0, #3
    30b0:	b086      	sub	sp, #24
    30b2:	701a      	strb	r2, [r3, #0]
    30b4:	f7ff ffe2 	bl	307c <z_sys_init_run_level>
    30b8:	f000 fe2c 	bl	3d14 <boot_banner>
    30bc:	f001 fddb 	bl	4c76 <z_init_static>
    30c0:	2004      	movs	r0, #4
    30c2:	f7ff ffdb 	bl	307c <z_sys_init_run_level>
    30c6:	4c25      	ldr	r4, [pc, #148]	; (315c <bg_thread_main+0xb4>)
    30c8:	4d25      	ldr	r5, [pc, #148]	; (3160 <bg_thread_main+0xb8>)
    30ca:	4626      	mov	r6, r4
    30cc:	42ae      	cmp	r6, r5
    30ce:	f104 0430 	add.w	r4, r4, #48	; 0x30
    30d2:	d310      	bcc.n	30f6 <bg_thread_main+0x4e>
    30d4:	f000 fb40 	bl	3758 <k_sched_lock>
    30d8:	4c20      	ldr	r4, [pc, #128]	; (315c <bg_thread_main+0xb4>)
    30da:	4e22      	ldr	r6, [pc, #136]	; (3164 <bg_thread_main+0xbc>)
    30dc:	42ac      	cmp	r4, r5
    30de:	d326      	bcc.n	312e <bg_thread_main+0x86>
    30e0:	f000 fb4e 	bl	3780 <k_sched_unlock>
    30e4:	f7fd fb12 	bl	70c <main>
    30e8:	4a1f      	ldr	r2, [pc, #124]	; (3168 <bg_thread_main+0xc0>)
    30ea:	7b13      	ldrb	r3, [r2, #12]
    30ec:	f023 0301 	bic.w	r3, r3, #1
    30f0:	7313      	strb	r3, [r2, #12]
    30f2:	b006      	add	sp, #24
    30f4:	bd70      	pop	{r4, r5, r6, pc}
    30f6:	f854 3c0c 	ldr.w	r3, [r4, #-12]
    30fa:	9305      	str	r3, [sp, #20]
    30fc:	f854 3c10 	ldr.w	r3, [r4, #-16]
    3100:	9304      	str	r3, [sp, #16]
    3102:	f854 3c14 	ldr.w	r3, [r4, #-20]
    3106:	9303      	str	r3, [sp, #12]
    3108:	f854 3c18 	ldr.w	r3, [r4, #-24]
    310c:	9302      	str	r3, [sp, #8]
    310e:	f854 3c1c 	ldr.w	r3, [r4, #-28]
    3112:	9301      	str	r3, [sp, #4]
    3114:	f854 3c20 	ldr.w	r3, [r4, #-32]
    3118:	9300      	str	r3, [sp, #0]
    311a:	e954 230a 	ldrd	r2, r3, [r4, #-40]	; 0x28
    311e:	e954 010c 	ldrd	r0, r1, [r4, #-48]	; 0x30
    3122:	f000 f92b 	bl	337c <z_setup_new_thread>
    3126:	f854 3c30 	ldr.w	r3, [r4, #-48]
    312a:	655e      	str	r6, [r3, #84]	; 0x54
    312c:	e7cd      	b.n	30ca <bg_thread_main+0x22>
    312e:	e9d4 230a 	ldrd	r2, r3, [r4, #40]	; 0x28
    3132:	f1b3 3fff 	cmp.w	r3, #4294967295	; 0xffffffff
    3136:	bf08      	it	eq
    3138:	f1b2 3fff 	cmpeq.w	r2, #4294967295	; 0xffffffff
    313c:	d005      	beq.n	314a <bg_thread_main+0xa2>
    313e:	ea52 0103 	orrs.w	r1, r2, r3
    3142:	6820      	ldr	r0, [r4, #0]
    3144:	d103      	bne.n	314e <bg_thread_main+0xa6>
    3146:	f001 fda8 	bl	4c9a <z_impl_k_thread_start>
    314a:	3430      	adds	r4, #48	; 0x30
    314c:	e7c6      	b.n	30dc <bg_thread_main+0x34>
    314e:	4631      	mov	r1, r6
    3150:	3018      	adds	r0, #24
    3152:	f000 fce5 	bl	3b20 <z_add_timeout>
    3156:	e7f8      	b.n	314a <bg_thread_main+0xa2>
    3158:	200003f5 	.word	0x200003f5
    315c:	000051f0 	.word	0x000051f0
    3160:	000051f0 	.word	0x000051f0
    3164:	00004da7 	.word	0x00004da7
    3168:	20000158 	.word	0x20000158

0000316c <z_bss_zero>:
    316c:	b508      	push	{r3, lr}
    316e:	4803      	ldr	r0, [pc, #12]	; (317c <z_bss_zero+0x10>)
    3170:	4a03      	ldr	r2, [pc, #12]	; (3180 <z_bss_zero+0x14>)
    3172:	2100      	movs	r1, #0
    3174:	1a12      	subs	r2, r2, r0
    3176:	f001 fd7a 	bl	4c6e <z_early_memset>
    317a:	bd08      	pop	{r3, pc}
    317c:	200000b0 	.word	0x200000b0
    3180:	200003f8 	.word	0x200003f8

00003184 <z_init_cpu>:
    3184:	2300      	movs	r3, #0
    3186:	2201      	movs	r2, #1
    3188:	b570      	push	{r4, r5, r6, lr}
    318a:	b086      	sub	sp, #24
    318c:	e9cd 2304 	strd	r2, r3, [sp, #16]
    3190:	220f      	movs	r2, #15
    3192:	9301      	str	r3, [sp, #4]
    3194:	e9cd 3202 	strd	r3, r2, [sp, #8]
    3198:	2314      	movs	r3, #20
    319a:	f44f 72a0 	mov.w	r2, #320	; 0x140
    319e:	4d0e      	ldr	r5, [pc, #56]	; (31d8 <z_init_cpu+0x54>)
    31a0:	4e0e      	ldr	r6, [pc, #56]	; (31dc <z_init_cpu+0x58>)
    31a2:	fb03 5500 	mla	r5, r3, r0, r5
    31a6:	490e      	ldr	r1, [pc, #56]	; (31e0 <z_init_cpu+0x5c>)
    31a8:	eb06 16c0 	add.w	r6, r6, r0, lsl #7
    31ac:	4604      	mov	r4, r0
    31ae:	fb02 1100 	mla	r1, r2, r0, r1
    31b2:	4b0c      	ldr	r3, [pc, #48]	; (31e4 <z_init_cpu+0x60>)
    31b4:	4630      	mov	r0, r6
    31b6:	9500      	str	r5, [sp, #0]
    31b8:	f000 f8e0 	bl	337c <z_setup_new_thread>
    31bc:	7b73      	ldrb	r3, [r6, #13]
    31be:	742c      	strb	r4, [r5, #16]
    31c0:	f023 0304 	bic.w	r3, r3, #4
    31c4:	7373      	strb	r3, [r6, #13]
    31c6:	4b08      	ldr	r3, [pc, #32]	; (31e8 <z_init_cpu+0x64>)
    31c8:	3401      	adds	r4, #1
    31ca:	eb03 23c4 	add.w	r3, r3, r4, lsl #11
    31ce:	60ee      	str	r6, [r5, #12]
    31d0:	606b      	str	r3, [r5, #4]
    31d2:	b006      	add	sp, #24
    31d4:	bd70      	pop	{r4, r5, r6, pc}
    31d6:	bf00      	nop
    31d8:	200003c0 	.word	0x200003c0
    31dc:	200000d8 	.word	0x200000d8
    31e0:	20000bf8 	.word	0x20000bf8
    31e4:	00004c79 	.word	0x00004c79
    31e8:	200003f8 	.word	0x200003f8

000031ec <z_cstart>:
    31ec:	b5bf      	push	{r0, r1, r2, r3, r4, r5, r7, lr}
    31ee:	2000      	movs	r0, #0
    31f0:	f7ff ff44 	bl	307c <z_sys_init_run_level>
    31f4:	4b2c      	ldr	r3, [pc, #176]	; (32a8 <z_cstart+0xbc>)
    31f6:	f503 6200 	add.w	r2, r3, #2048	; 0x800
    31fa:	f382 8808 	msr	MSP, r2
    31fe:	f383 880a 	msr	MSPLIM, r3
    3202:	2400      	movs	r4, #0
    3204:	23e0      	movs	r3, #224	; 0xe0
    3206:	4d29      	ldr	r5, [pc, #164]	; (32ac <z_cstart+0xc0>)
    3208:	4e29      	ldr	r6, [pc, #164]	; (32b0 <z_cstart+0xc4>)
    320a:	f885 3022 	strb.w	r3, [r5, #34]	; 0x22
    320e:	77ec      	strb	r4, [r5, #31]
    3210:	762c      	strb	r4, [r5, #24]
    3212:	766c      	strb	r4, [r5, #25]
    3214:	76ac      	strb	r4, [r5, #26]
    3216:	f885 4020 	strb.w	r4, [r5, #32]
    321a:	6a6b      	ldr	r3, [r5, #36]	; 0x24
    321c:	4f25      	ldr	r7, [pc, #148]	; (32b4 <z_cstart+0xc8>)
    321e:	f443 23e0 	orr.w	r3, r3, #458752	; 0x70000
    3222:	626b      	str	r3, [r5, #36]	; 0x24
    3224:	f885 4023 	strb.w	r4, [r5, #35]	; 0x23
    3228:	f7fd fd60 	bl	cec <z_arm_fault_init>
    322c:	f7fd fea4 	bl	f78 <z_arm_cpu_idle_init>
    3230:	f04f 33ff 	mov.w	r3, #4294967295	; 0xffffffff
    3234:	62ab      	str	r3, [r5, #40]	; 0x28
    3236:	62eb      	str	r3, [r5, #44]	; 0x2c
    3238:	f7fe f82a 	bl	1290 <z_arm_mpu_init>
    323c:	f7fd fec0 	bl	fc0 <z_arm_configure_static_mpu_regions>
    3240:	f240 1201 	movw	r2, #257	; 0x101
    3244:	4b1c      	ldr	r3, [pc, #112]	; (32b8 <z_cstart+0xcc>)
    3246:	4d1d      	ldr	r5, [pc, #116]	; (32bc <z_cstart+0xd0>)
    3248:	819a      	strh	r2, [r3, #12]
    324a:	60b3      	str	r3, [r6, #8]
    324c:	e9c3 4418 	strd	r4, r4, [r3, #96]	; 0x60
    3250:	66dc      	str	r4, [r3, #108]	; 0x6c
    3252:	f001 fcdd 	bl	4c10 <z_device_state_init>
    3256:	2001      	movs	r0, #1
    3258:	f7ff ff10 	bl	307c <z_sys_init_run_level>
    325c:	2002      	movs	r0, #2
    325e:	f7ff ff0d 	bl	307c <z_sys_init_run_level>
    3262:	f000 fac1 	bl	37e8 <z_sched_init>
    3266:	4b16      	ldr	r3, [pc, #88]	; (32c0 <z_cstart+0xd4>)
    3268:	6175      	str	r5, [r6, #20]
    326a:	9305      	str	r3, [sp, #20]
    326c:	2301      	movs	r3, #1
    326e:	4915      	ldr	r1, [pc, #84]	; (32c4 <z_cstart+0xd8>)
    3270:	f44f 6280 	mov.w	r2, #1024	; 0x400
    3274:	e9cd 4303 	strd	r4, r3, [sp, #12]
    3278:	4628      	mov	r0, r5
    327a:	463b      	mov	r3, r7
    327c:	e9cd 4401 	strd	r4, r4, [sp, #4]
    3280:	9400      	str	r4, [sp, #0]
    3282:	f000 f87b 	bl	337c <z_setup_new_thread>
    3286:	4606      	mov	r6, r0
    3288:	7b6a      	ldrb	r2, [r5, #13]
    328a:	4628      	mov	r0, r5
    328c:	f022 0204 	bic.w	r2, r2, #4
    3290:	736a      	strb	r2, [r5, #13]
    3292:	f001 fd3e 	bl	4d12 <z_ready_thread>
    3296:	4620      	mov	r0, r4
    3298:	f7ff ff74 	bl	3184 <z_init_cpu>
    329c:	463a      	mov	r2, r7
    329e:	4631      	mov	r1, r6
    32a0:	4628      	mov	r0, r5
    32a2:	f7fd fe45 	bl	f30 <arch_switch_to_main_thread>
    32a6:	bf00      	nop
    32a8:	200003f8 	.word	0x200003f8
    32ac:	e000ed00 	.word	0xe000ed00
    32b0:	200003c0 	.word	0x200003c0
    32b4:	000030a9 	.word	0x000030a9
    32b8:	200001d8 	.word	0x200001d8
    32bc:	20000158 	.word	0x20000158
    32c0:	000056a2 	.word	0x000056a2
    32c4:	20000d38 	.word	0x20000d38

000032c8 <z_impl_k_sem_give>:
    32c8:	b570      	push	{r4, r5, r6, lr}
    32ca:	f3ef 8611 	mrs	r6, BASEPRI
    32ce:	2320      	movs	r3, #32
    32d0:	f383 8812 	msr	BASEPRI_MAX, r3
    32d4:	f3bf 8f6f 	isb	sy
    32d8:	6804      	ldr	r4, [r0, #0]
    32da:	42a0      	cmp	r0, r4
    32dc:	d01a      	beq.n	3314 <z_impl_k_sem_give+0x4c>
    32de:	b1cc      	cbz	r4, 3314 <z_impl_k_sem_give+0x4c>
    32e0:	e9d4 3200 	ldrd	r3, r2, [r4]
    32e4:	2500      	movs	r5, #0
    32e6:	6013      	str	r3, [r2, #0]
    32e8:	605a      	str	r2, [r3, #4]
    32ea:	7b63      	ldrb	r3, [r4, #13]
    32ec:	e9c4 5500 	strd	r5, r5, [r4]
    32f0:	f023 0302 	bic.w	r3, r3, #2
    32f4:	7363      	strb	r3, [r4, #13]
    32f6:	60a5      	str	r5, [r4, #8]
    32f8:	f104 0018 	add.w	r0, r4, #24
    32fc:	f001 fd79 	bl	4df2 <z_abort_timeout>
    3300:	4620      	mov	r0, r4
    3302:	67a5      	str	r5, [r4, #120]	; 0x78
    3304:	f001 fd05 	bl	4d12 <z_ready_thread>
    3308:	4631      	mov	r1, r6
    330a:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    330e:	4807      	ldr	r0, [pc, #28]	; (332c <z_impl_k_sem_give+0x64>)
    3310:	f000 b9de 	b.w	36d0 <z_reschedule>
    3314:	e9d0 3202 	ldrd	r3, r2, [r0, #8]
    3318:	429a      	cmp	r2, r3
    331a:	bf18      	it	ne
    331c:	3301      	addne	r3, #1
    331e:	6083      	str	r3, [r0, #8]
    3320:	f386 8811 	msr	BASEPRI, r6
    3324:	f3bf 8f6f 	isb	sy
    3328:	bd70      	pop	{r4, r5, r6, pc}
    332a:	bf00      	nop
    332c:	200003f6 	.word	0x200003f6

00003330 <z_impl_k_sem_take>:
    3330:	b513      	push	{r0, r1, r4, lr}
    3332:	f3ef 8111 	mrs	r1, BASEPRI
    3336:	2420      	movs	r4, #32
    3338:	f384 8812 	msr	BASEPRI_MAX, r4
    333c:	f3bf 8f6f 	isb	sy
    3340:	6884      	ldr	r4, [r0, #8]
    3342:	b144      	cbz	r4, 3356 <z_impl_k_sem_take+0x26>
    3344:	3c01      	subs	r4, #1
    3346:	6084      	str	r4, [r0, #8]
    3348:	f381 8811 	msr	BASEPRI, r1
    334c:	f3bf 8f6f 	isb	sy
    3350:	2000      	movs	r0, #0
    3352:	b002      	add	sp, #8
    3354:	bd10      	pop	{r4, pc}
    3356:	ea52 0403 	orrs.w	r4, r2, r3
    335a:	d106      	bne.n	336a <z_impl_k_sem_take+0x3a>
    335c:	f381 8811 	msr	BASEPRI, r1
    3360:	f3bf 8f6f 	isb	sy
    3364:	f06f 000f 	mvn.w	r0, #15
    3368:	e7f3      	b.n	3352 <z_impl_k_sem_take+0x22>
    336a:	e9cd 2300 	strd	r2, r3, [sp]
    336e:	4602      	mov	r2, r0
    3370:	4801      	ldr	r0, [pc, #4]	; (3378 <z_impl_k_sem_take+0x48>)
    3372:	f000 f981 	bl	3678 <z_pend_curr>
    3376:	e7ec      	b.n	3352 <z_impl_k_sem_take+0x22>
    3378:	200003f6 	.word	0x200003f6

0000337c <z_setup_new_thread>:
    337c:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    3380:	4698      	mov	r8, r3
    3382:	b085      	sub	sp, #20
    3384:	f100 0358 	add.w	r3, r0, #88	; 0x58
    3388:	e9c0 3316 	strd	r3, r3, [r0, #88]	; 0x58
    338c:	9b10      	ldr	r3, [sp, #64]	; 0x40
    338e:	2600      	movs	r6, #0
    3390:	7303      	strb	r3, [r0, #12]
    3392:	2304      	movs	r3, #4
    3394:	3207      	adds	r2, #7
    3396:	f022 0507 	bic.w	r5, r2, #7
    339a:	7343      	strb	r3, [r0, #13]
    339c:	9b0f      	ldr	r3, [sp, #60]	; 0x3c
    339e:	eb01 0905 	add.w	r9, r1, r5
    33a2:	460f      	mov	r7, r1
    33a4:	7383      	strb	r3, [r0, #14]
    33a6:	4649      	mov	r1, r9
    33a8:	e9c0 6606 	strd	r6, r6, [r0, #24]
    33ac:	6086      	str	r6, [r0, #8]
    33ae:	73c6      	strb	r6, [r0, #15]
    33b0:	4604      	mov	r4, r0
    33b2:	f7fd fb35 	bl	a20 <arch_tls_stack_setup>
    33b6:	9b0e      	ldr	r3, [sp, #56]	; 0x38
    33b8:	3007      	adds	r0, #7
    33ba:	f020 0007 	bic.w	r0, r0, #7
    33be:	66a0      	str	r0, [r4, #104]	; 0x68
    33c0:	e9c4 7518 	strd	r7, r5, [r4, #96]	; 0x60
    33c4:	9302      	str	r3, [sp, #8]
    33c6:	9b0d      	ldr	r3, [sp, #52]	; 0x34
    33c8:	eba9 0900 	sub.w	r9, r9, r0
    33cc:	9301      	str	r3, [sp, #4]
    33ce:	9b0c      	ldr	r3, [sp, #48]	; 0x30
    33d0:	464a      	mov	r2, r9
    33d2:	9300      	str	r3, [sp, #0]
    33d4:	4639      	mov	r1, r7
    33d6:	4643      	mov	r3, r8
    33d8:	4620      	mov	r0, r4
    33da:	f7fd fd8d 	bl	ef8 <arch_new_thread>
    33de:	4b05      	ldr	r3, [pc, #20]	; (33f4 <z_setup_new_thread+0x78>)
    33e0:	6566      	str	r6, [r4, #84]	; 0x54
    33e2:	689b      	ldr	r3, [r3, #8]
    33e4:	b103      	cbz	r3, 33e8 <z_setup_new_thread+0x6c>
    33e6:	6edb      	ldr	r3, [r3, #108]	; 0x6c
    33e8:	4648      	mov	r0, r9
    33ea:	66e3      	str	r3, [r4, #108]	; 0x6c
    33ec:	b005      	add	sp, #20
    33ee:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    33f2:	bf00      	nop
    33f4:	200003c0 	.word	0x200003c0

000033f8 <unready_thread>:
    33f8:	b538      	push	{r3, r4, r5, lr}
    33fa:	f990 200d 	ldrsb.w	r2, [r0, #13]
    33fe:	4601      	mov	r1, r0
    3400:	2a00      	cmp	r2, #0
    3402:	7b43      	ldrb	r3, [r0, #13]
    3404:	da04      	bge.n	3410 <unready_thread+0x18>
    3406:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    340a:	7343      	strb	r3, [r0, #13]
    340c:	f001 fc47 	bl	4c9e <sys_dlist_remove>
    3410:	4d0d      	ldr	r5, [pc, #52]	; (3448 <unready_thread+0x50>)
    3412:	462a      	mov	r2, r5
    3414:	f852 4f18 	ldr.w	r4, [r2, #24]!
    3418:	68ab      	ldr	r3, [r5, #8]
    341a:	4294      	cmp	r4, r2
    341c:	d000      	beq.n	3420 <unready_thread+0x28>
    341e:	b904      	cbnz	r4, 3422 <unready_thread+0x2a>
    3420:	68ec      	ldr	r4, [r5, #12]
    3422:	428b      	cmp	r3, r1
    3424:	d007      	beq.n	3436 <unready_thread+0x3e>
    3426:	7b5a      	ldrb	r2, [r3, #13]
    3428:	06d2      	lsls	r2, r2, #27
    342a:	d104      	bne.n	3436 <unready_thread+0x3e>
    342c:	89da      	ldrh	r2, [r3, #14]
    342e:	2a7f      	cmp	r2, #127	; 0x7f
    3430:	d901      	bls.n	3436 <unready_thread+0x3e>
    3432:	69a2      	ldr	r2, [r4, #24]
    3434:	b12a      	cbz	r2, 3442 <unready_thread+0x4a>
    3436:	42a3      	cmp	r3, r4
    3438:	d002      	beq.n	3440 <unready_thread+0x48>
    343a:	4620      	mov	r0, r4
    343c:	f000 fab8 	bl	39b0 <z_reset_time_slice>
    3440:	4623      	mov	r3, r4
    3442:	616b      	str	r3, [r5, #20]
    3444:	bd38      	pop	{r3, r4, r5, pc}
    3446:	bf00      	nop
    3448:	200003c0 	.word	0x200003c0

0000344c <ready_thread>:
    344c:	b570      	push	{r4, r5, r6, lr}
    344e:	f990 300d 	ldrsb.w	r3, [r0, #13]
    3452:	7b42      	ldrb	r2, [r0, #13]
    3454:	2b00      	cmp	r3, #0
    3456:	db36      	blt.n	34c6 <ready_thread+0x7a>
    3458:	06d1      	lsls	r1, r2, #27
    345a:	d134      	bne.n	34c6 <ready_thread+0x7a>
    345c:	6983      	ldr	r3, [r0, #24]
    345e:	2b00      	cmp	r3, #0
    3460:	d131      	bne.n	34c6 <ready_thread+0x7a>
    3462:	4c1c      	ldr	r4, [pc, #112]	; (34d4 <ready_thread+0x88>)
    3464:	f062 027f 	orn	r2, r2, #127	; 0x7f
    3468:	7342      	strb	r2, [r0, #13]
    346a:	4622      	mov	r2, r4
    346c:	f852 1f18 	ldr.w	r1, [r2, #24]!
    3470:	4291      	cmp	r1, r2
    3472:	bf18      	it	ne
    3474:	460b      	movne	r3, r1
    3476:	69e1      	ldr	r1, [r4, #28]
    3478:	b923      	cbnz	r3, 3484 <ready_thread+0x38>
    347a:	e9c0 2100 	strd	r2, r1, [r0]
    347e:	6008      	str	r0, [r1, #0]
    3480:	61e0      	str	r0, [r4, #28]
    3482:	e00c      	b.n	349e <ready_thread+0x52>
    3484:	f990 500e 	ldrsb.w	r5, [r0, #14]
    3488:	f993 600e 	ldrsb.w	r6, [r3, #14]
    348c:	42b5      	cmp	r5, r6
    348e:	d01b      	beq.n	34c8 <ready_thread+0x7c>
    3490:	42ae      	cmp	r6, r5
    3492:	dd19      	ble.n	34c8 <ready_thread+0x7c>
    3494:	6859      	ldr	r1, [r3, #4]
    3496:	e9c0 3100 	strd	r3, r1, [r0]
    349a:	6008      	str	r0, [r1, #0]
    349c:	6058      	str	r0, [r3, #4]
    349e:	69a5      	ldr	r5, [r4, #24]
    34a0:	4295      	cmp	r5, r2
    34a2:	d000      	beq.n	34a6 <ready_thread+0x5a>
    34a4:	b905      	cbnz	r5, 34a8 <ready_thread+0x5c>
    34a6:	68e5      	ldr	r5, [r4, #12]
    34a8:	68a3      	ldr	r3, [r4, #8]
    34aa:	7b5a      	ldrb	r2, [r3, #13]
    34ac:	06d2      	lsls	r2, r2, #27
    34ae:	d104      	bne.n	34ba <ready_thread+0x6e>
    34b0:	89da      	ldrh	r2, [r3, #14]
    34b2:	2a7f      	cmp	r2, #127	; 0x7f
    34b4:	d901      	bls.n	34ba <ready_thread+0x6e>
    34b6:	69aa      	ldr	r2, [r5, #24]
    34b8:	b152      	cbz	r2, 34d0 <ready_thread+0x84>
    34ba:	42ab      	cmp	r3, r5
    34bc:	d002      	beq.n	34c4 <ready_thread+0x78>
    34be:	4628      	mov	r0, r5
    34c0:	f000 fa76 	bl	39b0 <z_reset_time_slice>
    34c4:	6165      	str	r5, [r4, #20]
    34c6:	bd70      	pop	{r4, r5, r6, pc}
    34c8:	4299      	cmp	r1, r3
    34ca:	d0d6      	beq.n	347a <ready_thread+0x2e>
    34cc:	681b      	ldr	r3, [r3, #0]
    34ce:	e7d3      	b.n	3478 <ready_thread+0x2c>
    34d0:	6163      	str	r3, [r4, #20]
    34d2:	e7f8      	b.n	34c6 <ready_thread+0x7a>
    34d4:	200003c0 	.word	0x200003c0

000034d8 <z_thread_halt>:
    34d8:	2a00      	cmp	r2, #0
    34da:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    34de:	bf0c      	ite	eq
    34e0:	f04f 0910 	moveq.w	r9, #16
    34e4:	f04f 0908 	movne.w	r9, #8
    34e8:	7b42      	ldrb	r2, [r0, #13]
    34ea:	4604      	mov	r4, r0
    34ec:	ea19 0f02 	tst.w	r9, r2
    34f0:	460f      	mov	r7, r1
    34f2:	d121      	bne.n	3538 <z_thread_halt+0x60>
    34f4:	ea49 0302 	orr.w	r3, r9, r2
    34f8:	09d2      	lsrs	r2, r2, #7
    34fa:	d12a      	bne.n	3552 <z_thread_halt+0x7a>
    34fc:	7343      	strb	r3, [r0, #13]
    34fe:	f1b9 0f08 	cmp.w	r9, #8
    3502:	d02c      	beq.n	355e <z_thread_halt+0x86>
    3504:	f04f 0800 	mov.w	r8, #0
    3508:	4e34      	ldr	r6, [pc, #208]	; (35dc <z_thread_halt+0x104>)
    350a:	4633      	mov	r3, r6
    350c:	f853 5f18 	ldr.w	r5, [r3, #24]!
    3510:	429d      	cmp	r5, r3
    3512:	d000      	beq.n	3516 <z_thread_halt+0x3e>
    3514:	b905      	cbnz	r5, 3518 <z_thread_halt+0x40>
    3516:	68f5      	ldr	r5, [r6, #12]
    3518:	68b3      	ldr	r3, [r6, #8]
    351a:	42ab      	cmp	r3, r5
    351c:	d002      	beq.n	3524 <z_thread_halt+0x4c>
    351e:	4628      	mov	r0, r5
    3520:	f000 fa46 	bl	39b0 <z_reset_time_slice>
    3524:	f1b9 0f10 	cmp.w	r9, #16
    3528:	6175      	str	r5, [r6, #20]
    352a:	d144      	bne.n	35b6 <z_thread_halt+0xde>
    352c:	f3bf 8f5f 	dmb	sy
    3530:	7b63      	ldrb	r3, [r4, #13]
    3532:	f023 0360 	bic.w	r3, r3, #96	; 0x60
    3536:	7363      	strb	r3, [r4, #13]
    3538:	4b28      	ldr	r3, [pc, #160]	; (35dc <z_thread_halt+0x104>)
    353a:	689b      	ldr	r3, [r3, #8]
    353c:	42a3      	cmp	r3, r4
    353e:	d147      	bne.n	35d0 <z_thread_halt+0xf8>
    3540:	f3ef 8305 	mrs	r3, IPSR
    3544:	2b00      	cmp	r3, #0
    3546:	d143      	bne.n	35d0 <z_thread_halt+0xf8>
    3548:	4638      	mov	r0, r7
    354a:	e8bd 43f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    354e:	f7fd bc15 	b.w	d7c <arch_swap>
    3552:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    3556:	7343      	strb	r3, [r0, #13]
    3558:	f001 fba1 	bl	4c9e <sys_dlist_remove>
    355c:	e7cf      	b.n	34fe <z_thread_halt+0x26>
    355e:	68a3      	ldr	r3, [r4, #8]
    3560:	b113      	cbz	r3, 3568 <z_thread_halt+0x90>
    3562:	4620      	mov	r0, r4
    3564:	f001 fba3 	bl	4cae <unpend_thread_no_timeout>
    3568:	f104 0018 	add.w	r0, r4, #24
    356c:	f001 fc41 	bl	4df2 <z_abort_timeout>
    3570:	6da5      	ldr	r5, [r4, #88]	; 0x58
    3572:	f104 0658 	add.w	r6, r4, #88	; 0x58
    3576:	42ae      	cmp	r6, r5
    3578:	d011      	beq.n	359e <z_thread_halt+0xc6>
    357a:	f04f 0800 	mov.w	r8, #0
    357e:	b175      	cbz	r5, 359e <z_thread_halt+0xc6>
    3580:	4628      	mov	r0, r5
    3582:	f001 fb94 	bl	4cae <unpend_thread_no_timeout>
    3586:	f105 0018 	add.w	r0, r5, #24
    358a:	f001 fc32 	bl	4df2 <z_abort_timeout>
    358e:	4628      	mov	r0, r5
    3590:	f8c5 8078 	str.w	r8, [r5, #120]	; 0x78
    3594:	f7ff ff5a 	bl	344c <ready_thread>
    3598:	6da5      	ldr	r5, [r4, #88]	; 0x58
    359a:	42ae      	cmp	r6, r5
    359c:	d1ef      	bne.n	357e <z_thread_halt+0xa6>
    359e:	4b0f      	ldr	r3, [pc, #60]	; (35dc <z_thread_halt+0x104>)
    35a0:	689b      	ldr	r3, [r3, #8]
    35a2:	429c      	cmp	r4, r3
    35a4:	d1ae      	bne.n	3504 <z_thread_halt+0x2c>
    35a6:	f3ef 8805 	mrs	r8, IPSR
    35aa:	f1b8 0800 	subs.w	r8, r8, #0
    35ae:	bf18      	it	ne
    35b0:	f04f 0801 	movne.w	r8, #1
    35b4:	e7a8      	b.n	3508 <z_thread_halt+0x30>
    35b6:	f1b8 0f00 	cmp.w	r8, #0
    35ba:	d0b7      	beq.n	352c <z_thread_halt+0x54>
    35bc:	f240 1201 	movw	r2, #257	; 0x101
    35c0:	4b07      	ldr	r3, [pc, #28]	; (35e0 <z_thread_halt+0x108>)
    35c2:	819a      	strh	r2, [r3, #12]
    35c4:	2200      	movs	r2, #0
    35c6:	60b3      	str	r3, [r6, #8]
    35c8:	e9c3 2218 	strd	r2, r2, [r3, #96]	; 0x60
    35cc:	66da      	str	r2, [r3, #108]	; 0x6c
    35ce:	e7ad      	b.n	352c <z_thread_halt+0x54>
    35d0:	f387 8811 	msr	BASEPRI, r7
    35d4:	f3bf 8f6f 	isb	sy
    35d8:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
    35dc:	200003c0 	.word	0x200003c0
    35e0:	200001d8 	.word	0x200001d8

000035e4 <move_thread_to_end_of_prio_q>:
    35e4:	b570      	push	{r4, r5, r6, lr}
    35e6:	f990 200d 	ldrsb.w	r2, [r0, #13]
    35ea:	4601      	mov	r1, r0
    35ec:	2a00      	cmp	r2, #0
    35ee:	7b43      	ldrb	r3, [r0, #13]
    35f0:	da04      	bge.n	35fc <move_thread_to_end_of_prio_q+0x18>
    35f2:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    35f6:	7343      	strb	r3, [r0, #13]
    35f8:	f001 fb51 	bl	4c9e <sys_dlist_remove>
    35fc:	4c1d      	ldr	r4, [pc, #116]	; (3674 <move_thread_to_end_of_prio_q+0x90>)
    35fe:	7b4b      	ldrb	r3, [r1, #13]
    3600:	4622      	mov	r2, r4
    3602:	f063 037f 	orn	r3, r3, #127	; 0x7f
    3606:	734b      	strb	r3, [r1, #13]
    3608:	f852 3f18 	ldr.w	r3, [r2, #24]!
    360c:	69e0      	ldr	r0, [r4, #28]
    360e:	4293      	cmp	r3, r2
    3610:	bf08      	it	eq
    3612:	2300      	moveq	r3, #0
    3614:	b923      	cbnz	r3, 3620 <move_thread_to_end_of_prio_q+0x3c>
    3616:	e9c1 2000 	strd	r2, r0, [r1]
    361a:	6001      	str	r1, [r0, #0]
    361c:	61e1      	str	r1, [r4, #28]
    361e:	e00c      	b.n	363a <move_thread_to_end_of_prio_q+0x56>
    3620:	f991 500e 	ldrsb.w	r5, [r1, #14]
    3624:	f993 600e 	ldrsb.w	r6, [r3, #14]
    3628:	42b5      	cmp	r5, r6
    362a:	d01e      	beq.n	366a <move_thread_to_end_of_prio_q+0x86>
    362c:	42ae      	cmp	r6, r5
    362e:	dd1c      	ble.n	366a <move_thread_to_end_of_prio_q+0x86>
    3630:	6858      	ldr	r0, [r3, #4]
    3632:	e9c1 3000 	strd	r3, r0, [r1]
    3636:	6001      	str	r1, [r0, #0]
    3638:	6059      	str	r1, [r3, #4]
    363a:	69a5      	ldr	r5, [r4, #24]
    363c:	68a3      	ldr	r3, [r4, #8]
    363e:	4295      	cmp	r5, r2
    3640:	d000      	beq.n	3644 <move_thread_to_end_of_prio_q+0x60>
    3642:	b905      	cbnz	r5, 3646 <move_thread_to_end_of_prio_q+0x62>
    3644:	68e5      	ldr	r5, [r4, #12]
    3646:	428b      	cmp	r3, r1
    3648:	d007      	beq.n	365a <move_thread_to_end_of_prio_q+0x76>
    364a:	7b5a      	ldrb	r2, [r3, #13]
    364c:	06d2      	lsls	r2, r2, #27
    364e:	d104      	bne.n	365a <move_thread_to_end_of_prio_q+0x76>
    3650:	89da      	ldrh	r2, [r3, #14]
    3652:	2a7f      	cmp	r2, #127	; 0x7f
    3654:	d901      	bls.n	365a <move_thread_to_end_of_prio_q+0x76>
    3656:	69aa      	ldr	r2, [r5, #24]
    3658:	b12a      	cbz	r2, 3666 <move_thread_to_end_of_prio_q+0x82>
    365a:	42ab      	cmp	r3, r5
    365c:	d002      	beq.n	3664 <move_thread_to_end_of_prio_q+0x80>
    365e:	4628      	mov	r0, r5
    3660:	f000 f9a6 	bl	39b0 <z_reset_time_slice>
    3664:	462b      	mov	r3, r5
    3666:	6163      	str	r3, [r4, #20]
    3668:	bd70      	pop	{r4, r5, r6, pc}
    366a:	4298      	cmp	r0, r3
    366c:	d0d3      	beq.n	3616 <move_thread_to_end_of_prio_q+0x32>
    366e:	681b      	ldr	r3, [r3, #0]
    3670:	e7d0      	b.n	3614 <move_thread_to_end_of_prio_q+0x30>
    3672:	bf00      	nop
    3674:	200003c0 	.word	0x200003c0

00003678 <z_pend_curr>:
    3678:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    367a:	4b12      	ldr	r3, [pc, #72]	; (36c4 <z_pend_curr+0x4c>)
    367c:	460c      	mov	r4, r1
    367e:	e9dd 7606 	ldrd	r7, r6, [sp, #24]
    3682:	4611      	mov	r1, r2
    3684:	6898      	ldr	r0, [r3, #8]
    3686:	4a10      	ldr	r2, [pc, #64]	; (36c8 <z_pend_curr+0x50>)
    3688:	6010      	str	r0, [r2, #0]
    368a:	f3ef 8211 	mrs	r2, BASEPRI
    368e:	2220      	movs	r2, #32
    3690:	f382 8812 	msr	BASEPRI_MAX, r2
    3694:	f3bf 8f6f 	isb	sy
    3698:	689d      	ldr	r5, [r3, #8]
    369a:	4628      	mov	r0, r5
    369c:	f001 fb11 	bl	4cc2 <add_to_waitq_locked>
    36a0:	f1b6 3fff 	cmp.w	r6, #4294967295	; 0xffffffff
    36a4:	bf08      	it	eq
    36a6:	f1b7 3fff 	cmpeq.w	r7, #4294967295	; 0xffffffff
    36aa:	d006      	beq.n	36ba <z_pend_curr+0x42>
    36ac:	463a      	mov	r2, r7
    36ae:	4633      	mov	r3, r6
    36b0:	4906      	ldr	r1, [pc, #24]	; (36cc <z_pend_curr+0x54>)
    36b2:	f105 0018 	add.w	r0, r5, #24
    36b6:	f000 fa33 	bl	3b20 <z_add_timeout>
    36ba:	4620      	mov	r0, r4
    36bc:	e8bd 40f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, lr}
    36c0:	f7fd bb5c 	b.w	d7c <arch_swap>
    36c4:	200003c0 	.word	0x200003c0
    36c8:	200003e0 	.word	0x200003e0
    36cc:	00004da7 	.word	0x00004da7

000036d0 <z_reschedule>:
    36d0:	b949      	cbnz	r1, 36e6 <z_reschedule+0x16>
    36d2:	f3ef 8005 	mrs	r0, IPSR
    36d6:	b930      	cbnz	r0, 36e6 <z_reschedule+0x16>
    36d8:	4b05      	ldr	r3, [pc, #20]	; (36f0 <z_reschedule+0x20>)
    36da:	695a      	ldr	r2, [r3, #20]
    36dc:	689b      	ldr	r3, [r3, #8]
    36de:	429a      	cmp	r2, r3
    36e0:	d001      	beq.n	36e6 <z_reschedule+0x16>
    36e2:	f7fd bb4b 	b.w	d7c <arch_swap>
    36e6:	f381 8811 	msr	BASEPRI, r1
    36ea:	f3bf 8f6f 	isb	sy
    36ee:	4770      	bx	lr
    36f0:	200003c0 	.word	0x200003c0

000036f4 <z_sched_start>:
    36f4:	b510      	push	{r4, lr}
    36f6:	f3ef 8411 	mrs	r4, BASEPRI
    36fa:	2220      	movs	r2, #32
    36fc:	f382 8812 	msr	BASEPRI_MAX, r2
    3700:	f3bf 8f6f 	isb	sy
    3704:	7b42      	ldrb	r2, [r0, #13]
    3706:	0751      	lsls	r1, r2, #29
    3708:	d404      	bmi.n	3714 <z_sched_start+0x20>
    370a:	f384 8811 	msr	BASEPRI, r4
    370e:	f3bf 8f6f 	isb	sy
    3712:	bd10      	pop	{r4, pc}
    3714:	f022 0204 	bic.w	r2, r2, #4
    3718:	7342      	strb	r2, [r0, #13]
    371a:	f7ff fe97 	bl	344c <ready_thread>
    371e:	4621      	mov	r1, r4
    3720:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    3724:	4801      	ldr	r0, [pc, #4]	; (372c <z_sched_start+0x38>)
    3726:	f7ff bfd3 	b.w	36d0 <z_reschedule>
    372a:	bf00      	nop
    372c:	200003f6 	.word	0x200003f6

00003730 <z_reschedule_irqlock>:
    3730:	4603      	mov	r3, r0
    3732:	b948      	cbnz	r0, 3748 <z_reschedule_irqlock+0x18>
    3734:	f3ef 8205 	mrs	r2, IPSR
    3738:	b932      	cbnz	r2, 3748 <z_reschedule_irqlock+0x18>
    373a:	4a06      	ldr	r2, [pc, #24]	; (3754 <z_reschedule_irqlock+0x24>)
    373c:	6951      	ldr	r1, [r2, #20]
    373e:	6892      	ldr	r2, [r2, #8]
    3740:	4291      	cmp	r1, r2
    3742:	d001      	beq.n	3748 <z_reschedule_irqlock+0x18>
    3744:	f7fd bb1a 	b.w	d7c <arch_swap>
    3748:	f383 8811 	msr	BASEPRI, r3
    374c:	f3bf 8f6f 	isb	sy
    3750:	4770      	bx	lr
    3752:	bf00      	nop
    3754:	200003c0 	.word	0x200003c0

00003758 <k_sched_lock>:
    3758:	f3ef 8111 	mrs	r1, BASEPRI
    375c:	2320      	movs	r3, #32
    375e:	f383 8812 	msr	BASEPRI_MAX, r3
    3762:	f3bf 8f6f 	isb	sy
    3766:	4b05      	ldr	r3, [pc, #20]	; (377c <k_sched_lock+0x24>)
    3768:	689a      	ldr	r2, [r3, #8]
    376a:	7bd3      	ldrb	r3, [r2, #15]
    376c:	3b01      	subs	r3, #1
    376e:	73d3      	strb	r3, [r2, #15]
    3770:	f381 8811 	msr	BASEPRI, r1
    3774:	f3bf 8f6f 	isb	sy
    3778:	4770      	bx	lr
    377a:	bf00      	nop
    377c:	200003c0 	.word	0x200003c0

00003780 <k_sched_unlock>:
    3780:	b570      	push	{r4, r5, r6, lr}
    3782:	f3ef 8611 	mrs	r6, BASEPRI
    3786:	2320      	movs	r3, #32
    3788:	f383 8812 	msr	BASEPRI_MAX, r3
    378c:	f3bf 8f6f 	isb	sy
    3790:	4d14      	ldr	r5, [pc, #80]	; (37e4 <k_sched_unlock+0x64>)
    3792:	68ab      	ldr	r3, [r5, #8]
    3794:	7bda      	ldrb	r2, [r3, #15]
    3796:	3201      	adds	r2, #1
    3798:	73da      	strb	r2, [r3, #15]
    379a:	462a      	mov	r2, r5
    379c:	f852 4f18 	ldr.w	r4, [r2, #24]!
    37a0:	4294      	cmp	r4, r2
    37a2:	d000      	beq.n	37a6 <k_sched_unlock+0x26>
    37a4:	b904      	cbnz	r4, 37a8 <k_sched_unlock+0x28>
    37a6:	68ec      	ldr	r4, [r5, #12]
    37a8:	7b5a      	ldrb	r2, [r3, #13]
    37aa:	06d2      	lsls	r2, r2, #27
    37ac:	d104      	bne.n	37b8 <k_sched_unlock+0x38>
    37ae:	89da      	ldrh	r2, [r3, #14]
    37b0:	2a7f      	cmp	r2, #127	; 0x7f
    37b2:	d901      	bls.n	37b8 <k_sched_unlock+0x38>
    37b4:	69a2      	ldr	r2, [r4, #24]
    37b6:	b12a      	cbz	r2, 37c4 <k_sched_unlock+0x44>
    37b8:	42a3      	cmp	r3, r4
    37ba:	d002      	beq.n	37c2 <k_sched_unlock+0x42>
    37bc:	4620      	mov	r0, r4
    37be:	f000 f8f7 	bl	39b0 <z_reset_time_slice>
    37c2:	4623      	mov	r3, r4
    37c4:	616b      	str	r3, [r5, #20]
    37c6:	f386 8811 	msr	BASEPRI, r6
    37ca:	f3bf 8f6f 	isb	sy
    37ce:	f3ef 8011 	mrs	r0, BASEPRI
    37d2:	2320      	movs	r3, #32
    37d4:	f383 8812 	msr	BASEPRI_MAX, r3
    37d8:	f3bf 8f6f 	isb	sy
    37dc:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    37e0:	f7ff bfa6 	b.w	3730 <z_reschedule_irqlock>
    37e4:	200003c0 	.word	0x200003c0

000037e8 <z_sched_init>:
    37e8:	4b02      	ldr	r3, [pc, #8]	; (37f4 <z_sched_init+0xc>)
    37ea:	f103 0218 	add.w	r2, r3, #24
    37ee:	e9c3 2206 	strd	r2, r2, [r3, #24]
    37f2:	4770      	bx	lr
    37f4:	200003c0 	.word	0x200003c0

000037f8 <z_impl_k_yield>:
    37f8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    37fa:	f3ef 8611 	mrs	r6, BASEPRI
    37fe:	2320      	movs	r3, #32
    3800:	f383 8812 	msr	BASEPRI_MAX, r3
    3804:	f3bf 8f6f 	isb	sy
    3808:	4c1d      	ldr	r4, [pc, #116]	; (3880 <z_impl_k_yield+0x88>)
    380a:	4621      	mov	r1, r4
    380c:	68a0      	ldr	r0, [r4, #8]
    380e:	7b43      	ldrb	r3, [r0, #13]
    3810:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    3814:	7343      	strb	r3, [r0, #13]
    3816:	f001 fa42 	bl	4c9e <sys_dlist_remove>
    381a:	68a3      	ldr	r3, [r4, #8]
    381c:	7b5a      	ldrb	r2, [r3, #13]
    381e:	f062 027f 	orn	r2, r2, #127	; 0x7f
    3822:	735a      	strb	r2, [r3, #13]
    3824:	f851 2f18 	ldr.w	r2, [r1, #24]!
    3828:	69e0      	ldr	r0, [r4, #28]
    382a:	428a      	cmp	r2, r1
    382c:	bf08      	it	eq
    382e:	2200      	moveq	r2, #0
    3830:	b922      	cbnz	r2, 383c <z_impl_k_yield+0x44>
    3832:	e9c3 1000 	strd	r1, r0, [r3]
    3836:	6003      	str	r3, [r0, #0]
    3838:	61e3      	str	r3, [r4, #28]
    383a:	e00c      	b.n	3856 <z_impl_k_yield+0x5e>
    383c:	f993 500e 	ldrsb.w	r5, [r3, #14]
    3840:	f992 700e 	ldrsb.w	r7, [r2, #14]
    3844:	42bd      	cmp	r5, r7
    3846:	d017      	beq.n	3878 <z_impl_k_yield+0x80>
    3848:	42af      	cmp	r7, r5
    384a:	dd15      	ble.n	3878 <z_impl_k_yield+0x80>
    384c:	6850      	ldr	r0, [r2, #4]
    384e:	e9c3 2000 	strd	r2, r0, [r3]
    3852:	6003      	str	r3, [r0, #0]
    3854:	6053      	str	r3, [r2, #4]
    3856:	69a5      	ldr	r5, [r4, #24]
    3858:	428d      	cmp	r5, r1
    385a:	d000      	beq.n	385e <z_impl_k_yield+0x66>
    385c:	b905      	cbnz	r5, 3860 <z_impl_k_yield+0x68>
    385e:	68e5      	ldr	r5, [r4, #12]
    3860:	68a3      	ldr	r3, [r4, #8]
    3862:	429d      	cmp	r5, r3
    3864:	d002      	beq.n	386c <z_impl_k_yield+0x74>
    3866:	4628      	mov	r0, r5
    3868:	f000 f8a2 	bl	39b0 <z_reset_time_slice>
    386c:	6165      	str	r5, [r4, #20]
    386e:	4630      	mov	r0, r6
    3870:	e8bd 40f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, lr}
    3874:	f7fd ba82 	b.w	d7c <arch_swap>
    3878:	4282      	cmp	r2, r0
    387a:	d0da      	beq.n	3832 <z_impl_k_yield+0x3a>
    387c:	6812      	ldr	r2, [r2, #0]
    387e:	e7d7      	b.n	3830 <z_impl_k_yield+0x38>
    3880:	200003c0 	.word	0x200003c0

00003884 <z_tick_sleep>:
    3884:	ea50 0301 	orrs.w	r3, r0, r1
    3888:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    388c:	4605      	mov	r5, r0
    388e:	460e      	mov	r6, r1
    3890:	d103      	bne.n	389a <z_tick_sleep+0x16>
    3892:	f7ff ffb1 	bl	37f8 <z_impl_k_yield>
    3896:	2000      	movs	r0, #0
    3898:	e02b      	b.n	38f2 <z_tick_sleep+0x6e>
    389a:	1c83      	adds	r3, r0, #2
    389c:	f171 33ff 	sbcs.w	r3, r1, #4294967295	; 0xffffffff
    38a0:	db29      	blt.n	38f6 <z_tick_sleep+0x72>
    38a2:	f001 fabb 	bl	4e1c <sys_clock_tick_get_32>
    38a6:	182c      	adds	r4, r5, r0
    38a8:	f3ef 8811 	mrs	r8, BASEPRI
    38ac:	2320      	movs	r3, #32
    38ae:	f383 8812 	msr	BASEPRI_MAX, r3
    38b2:	f3bf 8f6f 	isb	sy
    38b6:	4f12      	ldr	r7, [pc, #72]	; (3900 <z_tick_sleep+0x7c>)
    38b8:	4b12      	ldr	r3, [pc, #72]	; (3904 <z_tick_sleep+0x80>)
    38ba:	68b8      	ldr	r0, [r7, #8]
    38bc:	6018      	str	r0, [r3, #0]
    38be:	f7ff fd9b 	bl	33f8 <unready_thread>
    38c2:	68b8      	ldr	r0, [r7, #8]
    38c4:	4910      	ldr	r1, [pc, #64]	; (3908 <z_tick_sleep+0x84>)
    38c6:	462a      	mov	r2, r5
    38c8:	4633      	mov	r3, r6
    38ca:	3018      	adds	r0, #24
    38cc:	f000 f928 	bl	3b20 <z_add_timeout>
    38d0:	68ba      	ldr	r2, [r7, #8]
    38d2:	4640      	mov	r0, r8
    38d4:	7b53      	ldrb	r3, [r2, #13]
    38d6:	f043 0310 	orr.w	r3, r3, #16
    38da:	7353      	strb	r3, [r2, #13]
    38dc:	f7fd fa4e 	bl	d7c <arch_swap>
    38e0:	f001 fa9c 	bl	4e1c <sys_clock_tick_get_32>
    38e4:	1a20      	subs	r0, r4, r0
    38e6:	eb63 0303 	sbc.w	r3, r3, r3
    38ea:	2801      	cmp	r0, #1
    38ec:	f173 0300 	sbcs.w	r3, r3, #0
    38f0:	dbd1      	blt.n	3896 <z_tick_sleep+0x12>
    38f2:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    38f6:	f06f 0401 	mvn.w	r4, #1
    38fa:	1a24      	subs	r4, r4, r0
    38fc:	e7d4      	b.n	38a8 <z_tick_sleep+0x24>
    38fe:	bf00      	nop
    3900:	200003c0 	.word	0x200003c0
    3904:	200003e0 	.word	0x200003e0
    3908:	00004da7 	.word	0x00004da7

0000390c <z_impl_k_sleep>:
    390c:	f1b1 3fff 	cmp.w	r1, #4294967295	; 0xffffffff
    3910:	bf08      	it	eq
    3912:	f1b0 3fff 	cmpeq.w	r0, #4294967295	; 0xffffffff
    3916:	b508      	push	{r3, lr}
    3918:	d106      	bne.n	3928 <z_impl_k_sleep+0x1c>
    391a:	4b0a      	ldr	r3, [pc, #40]	; (3944 <z_impl_k_sleep+0x38>)
    391c:	6898      	ldr	r0, [r3, #8]
    391e:	f001 fa07 	bl	4d30 <z_impl_k_thread_suspend>
    3922:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    3926:	bd08      	pop	{r3, pc}
    3928:	f7ff ffac 	bl	3884 <z_tick_sleep>
    392c:	f44f 717a 	mov.w	r1, #1000	; 0x3e8
    3930:	f647 73ff 	movw	r3, #32767	; 0x7fff
    3934:	2200      	movs	r2, #0
    3936:	fbc0 3201 	smlal	r3, r2, r0, r1
    393a:	0bd8      	lsrs	r0, r3, #15
    393c:	ea40 4042 	orr.w	r0, r0, r2, lsl #17
    3940:	e7f1      	b.n	3926 <z_impl_k_sleep+0x1a>
    3942:	bf00      	nop
    3944:	200003c0 	.word	0x200003c0

00003948 <z_impl_k_sched_current_thread_query>:
    3948:	4b01      	ldr	r3, [pc, #4]	; (3950 <z_impl_k_sched_current_thread_query+0x8>)
    394a:	6898      	ldr	r0, [r3, #8]
    394c:	4770      	bx	lr
    394e:	bf00      	nop
    3950:	200003c0 	.word	0x200003c0

00003954 <slice_timeout>:
    3954:	2201      	movs	r2, #1
    3956:	4b04      	ldr	r3, [pc, #16]	; (3968 <slice_timeout+0x14>)
    3958:	1ac0      	subs	r0, r0, r3
    395a:	4b04      	ldr	r3, [pc, #16]	; (396c <slice_timeout+0x18>)
    395c:	10c0      	asrs	r0, r0, #3
    395e:	4358      	muls	r0, r3
    3960:	4b03      	ldr	r3, [pc, #12]	; (3970 <slice_timeout+0x1c>)
    3962:	541a      	strb	r2, [r3, r0]
    3964:	4770      	bx	lr
    3966:	bf00      	nop
    3968:	20000258 	.word	0x20000258
    396c:	aaaaaaab 	.word	0xaaaaaaab
    3970:	200003f6 	.word	0x200003f6

00003974 <thread_is_sliceable>:
    3974:	89c3      	ldrh	r3, [r0, #14]
    3976:	2b7f      	cmp	r3, #127	; 0x7f
    3978:	d812      	bhi.n	39a0 <thread_is_sliceable+0x2c>
    397a:	4b0a      	ldr	r3, [pc, #40]	; (39a4 <thread_is_sliceable+0x30>)
    397c:	681b      	ldr	r3, [r3, #0]
    397e:	b163      	cbz	r3, 399a <thread_is_sliceable+0x26>
    3980:	4b09      	ldr	r3, [pc, #36]	; (39a8 <thread_is_sliceable+0x34>)
    3982:	f990 200e 	ldrsb.w	r2, [r0, #14]
    3986:	681b      	ldr	r3, [r3, #0]
    3988:	429a      	cmp	r2, r3
    398a:	db09      	blt.n	39a0 <thread_is_sliceable+0x2c>
    398c:	7b43      	ldrb	r3, [r0, #13]
    398e:	06db      	lsls	r3, r3, #27
    3990:	d106      	bne.n	39a0 <thread_is_sliceable+0x2c>
    3992:	4b06      	ldr	r3, [pc, #24]	; (39ac <thread_is_sliceable+0x38>)
    3994:	1ac3      	subs	r3, r0, r3
    3996:	bf18      	it	ne
    3998:	2301      	movne	r3, #1
    399a:	f003 0001 	and.w	r0, r3, #1
    399e:	4770      	bx	lr
    39a0:	2300      	movs	r3, #0
    39a2:	e7fa      	b.n	399a <thread_is_sliceable+0x26>
    39a4:	200003e8 	.word	0x200003e8
    39a8:	200003e4 	.word	0x200003e4
    39ac:	200000d8 	.word	0x200000d8

000039b0 <z_reset_time_slice>:
    39b0:	b570      	push	{r4, r5, r6, lr}
    39b2:	4b0e      	ldr	r3, [pc, #56]	; (39ec <z_reset_time_slice+0x3c>)
    39b4:	4c0e      	ldr	r4, [pc, #56]	; (39f0 <z_reset_time_slice+0x40>)
    39b6:	7c1e      	ldrb	r6, [r3, #16]
    39b8:	4605      	mov	r5, r0
    39ba:	eb06 0346 	add.w	r3, r6, r6, lsl #1
    39be:	eb04 04c3 	add.w	r4, r4, r3, lsl #3
    39c2:	4620      	mov	r0, r4
    39c4:	f001 fa15 	bl	4df2 <z_abort_timeout>
    39c8:	2200      	movs	r2, #0
    39ca:	4b0a      	ldr	r3, [pc, #40]	; (39f4 <z_reset_time_slice+0x44>)
    39cc:	4628      	mov	r0, r5
    39ce:	559a      	strb	r2, [r3, r6]
    39d0:	f7ff ffd0 	bl	3974 <thread_is_sliceable>
    39d4:	b148      	cbz	r0, 39ea <z_reset_time_slice+0x3a>
    39d6:	4b08      	ldr	r3, [pc, #32]	; (39f8 <z_reset_time_slice+0x48>)
    39d8:	4620      	mov	r0, r4
    39da:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    39de:	681a      	ldr	r2, [r3, #0]
    39e0:	4906      	ldr	r1, [pc, #24]	; (39fc <z_reset_time_slice+0x4c>)
    39e2:	3a01      	subs	r2, #1
    39e4:	17d3      	asrs	r3, r2, #31
    39e6:	f000 b89b 	b.w	3b20 <z_add_timeout>
    39ea:	bd70      	pop	{r4, r5, r6, pc}
    39ec:	200003c0 	.word	0x200003c0
    39f0:	20000258 	.word	0x20000258
    39f4:	200003f6 	.word	0x200003f6
    39f8:	200003e8 	.word	0x200003e8
    39fc:	00003955 	.word	0x00003955

00003a00 <z_time_slice>:
    3a00:	b538      	push	{r3, r4, r5, lr}
    3a02:	f3ef 8511 	mrs	r5, BASEPRI
    3a06:	2320      	movs	r3, #32
    3a08:	f383 8812 	msr	BASEPRI_MAX, r3
    3a0c:	f3bf 8f6f 	isb	sy
    3a10:	4b10      	ldr	r3, [pc, #64]	; (3a54 <z_time_slice+0x54>)
    3a12:	4a11      	ldr	r2, [pc, #68]	; (3a58 <z_time_slice+0x58>)
    3a14:	689c      	ldr	r4, [r3, #8]
    3a16:	6810      	ldr	r0, [r2, #0]
    3a18:	42a0      	cmp	r0, r4
    3a1a:	d106      	bne.n	3a2a <z_time_slice+0x2a>
    3a1c:	f7ff ffc8 	bl	39b0 <z_reset_time_slice>
    3a20:	f385 8811 	msr	BASEPRI, r5
    3a24:	f3bf 8f6f 	isb	sy
    3a28:	bd38      	pop	{r3, r4, r5, pc}
    3a2a:	2100      	movs	r1, #0
    3a2c:	7c1b      	ldrb	r3, [r3, #16]
    3a2e:	6011      	str	r1, [r2, #0]
    3a30:	4a0a      	ldr	r2, [pc, #40]	; (3a5c <z_time_slice+0x5c>)
    3a32:	5cd3      	ldrb	r3, [r2, r3]
    3a34:	2b00      	cmp	r3, #0
    3a36:	d0f3      	beq.n	3a20 <z_time_slice+0x20>
    3a38:	4620      	mov	r0, r4
    3a3a:	f7ff ff9b 	bl	3974 <thread_is_sliceable>
    3a3e:	2800      	cmp	r0, #0
    3a40:	d0ee      	beq.n	3a20 <z_time_slice+0x20>
    3a42:	7b63      	ldrb	r3, [r4, #13]
    3a44:	06db      	lsls	r3, r3, #27
    3a46:	d102      	bne.n	3a4e <z_time_slice+0x4e>
    3a48:	4620      	mov	r0, r4
    3a4a:	f7ff fdcb 	bl	35e4 <move_thread_to_end_of_prio_q>
    3a4e:	4620      	mov	r0, r4
    3a50:	e7e4      	b.n	3a1c <z_time_slice+0x1c>
    3a52:	bf00      	nop
    3a54:	200003c0 	.word	0x200003c0
    3a58:	200003e0 	.word	0x200003e0
    3a5c:	200003f6 	.word	0x200003f6

00003a60 <z_data_copy>:
    3a60:	b508      	push	{r3, lr}
    3a62:	4806      	ldr	r0, [pc, #24]	; (3a7c <z_data_copy+0x1c>)
    3a64:	4a06      	ldr	r2, [pc, #24]	; (3a80 <z_data_copy+0x20>)
    3a66:	4907      	ldr	r1, [pc, #28]	; (3a84 <z_data_copy+0x24>)
    3a68:	1a12      	subs	r2, r2, r0
    3a6a:	f001 f902 	bl	4c72 <z_early_memcpy>
    3a6e:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
    3a72:	4a05      	ldr	r2, [pc, #20]	; (3a88 <z_data_copy+0x28>)
    3a74:	4905      	ldr	r1, [pc, #20]	; (3a8c <z_data_copy+0x2c>)
    3a76:	4806      	ldr	r0, [pc, #24]	; (3a90 <z_data_copy+0x30>)
    3a78:	f001 b8fb 	b.w	4c72 <z_early_memcpy>
    3a7c:	20000000 	.word	0x20000000
    3a80:	200000b0 	.word	0x200000b0
    3a84:	000056e4 	.word	0x000056e4
    3a88:	00000000 	.word	0x00000000
    3a8c:	000056e4 	.word	0x000056e4
    3a90:	20000000 	.word	0x20000000

00003a94 <elapsed>:
    3a94:	4b03      	ldr	r3, [pc, #12]	; (3aa4 <elapsed+0x10>)
    3a96:	681b      	ldr	r3, [r3, #0]
    3a98:	b90b      	cbnz	r3, 3a9e <elapsed+0xa>
    3a9a:	f7fe bcb7 	b.w	240c <sys_clock_elapsed>
    3a9e:	2000      	movs	r0, #0
    3aa0:	4770      	bx	lr
    3aa2:	bf00      	nop
    3aa4:	200003ec 	.word	0x200003ec

00003aa8 <remove_timeout>:
    3aa8:	b530      	push	{r4, r5, lr}
    3aaa:	b170      	cbz	r0, 3aca <remove_timeout+0x22>
    3aac:	4b0b      	ldr	r3, [pc, #44]	; (3adc <remove_timeout+0x34>)
    3aae:	685b      	ldr	r3, [r3, #4]
    3ab0:	4298      	cmp	r0, r3
    3ab2:	d00a      	beq.n	3aca <remove_timeout+0x22>
    3ab4:	6803      	ldr	r3, [r0, #0]
    3ab6:	b143      	cbz	r3, 3aca <remove_timeout+0x22>
    3ab8:	e9d3 2104 	ldrd	r2, r1, [r3, #16]
    3abc:	e9d0 4504 	ldrd	r4, r5, [r0, #16]
    3ac0:	1912      	adds	r2, r2, r4
    3ac2:	eb41 0105 	adc.w	r1, r1, r5
    3ac6:	e9c3 2104 	strd	r2, r1, [r3, #16]
    3aca:	e9d0 3200 	ldrd	r3, r2, [r0]
    3ace:	6013      	str	r3, [r2, #0]
    3ad0:	605a      	str	r2, [r3, #4]
    3ad2:	2300      	movs	r3, #0
    3ad4:	e9c0 3300 	strd	r3, r3, [r0]
    3ad8:	bd30      	pop	{r4, r5, pc}
    3ada:	bf00      	nop
    3adc:	200000a0 	.word	0x200000a0

00003ae0 <next_timeout>:
    3ae0:	b510      	push	{r4, lr}
    3ae2:	4b0e      	ldr	r3, [pc, #56]	; (3b1c <next_timeout+0x3c>)
    3ae4:	681c      	ldr	r4, [r3, #0]
    3ae6:	429c      	cmp	r4, r3
    3ae8:	d104      	bne.n	3af4 <next_timeout+0x14>
    3aea:	f7ff ffd3 	bl	3a94 <elapsed>
    3aee:	f06f 4000 	mvn.w	r0, #2147483648	; 0x80000000
    3af2:	bd10      	pop	{r4, pc}
    3af4:	f7ff ffce 	bl	3a94 <elapsed>
    3af8:	2c00      	cmp	r4, #0
    3afa:	d0f8      	beq.n	3aee <next_timeout+0xe>
    3afc:	e9d4 3204 	ldrd	r3, r2, [r4, #16]
    3b00:	1a1b      	subs	r3, r3, r0
    3b02:	eb62 72e0 	sbc.w	r2, r2, r0, asr #31
    3b06:	f1b3 4f00 	cmp.w	r3, #2147483648	; 0x80000000
    3b0a:	f172 0100 	sbcs.w	r1, r2, #0
    3b0e:	daee      	bge.n	3aee <next_timeout+0xe>
    3b10:	2a00      	cmp	r2, #0
    3b12:	bfac      	ite	ge
    3b14:	4618      	movge	r0, r3
    3b16:	2000      	movlt	r0, #0
    3b18:	e7eb      	b.n	3af2 <next_timeout+0x12>
    3b1a:	bf00      	nop
    3b1c:	200000a0 	.word	0x200000a0

00003b20 <z_add_timeout>:
    3b20:	f1b3 3fff 	cmp.w	r3, #4294967295	; 0xffffffff
    3b24:	bf08      	it	eq
    3b26:	f1b2 3fff 	cmpeq.w	r2, #4294967295	; 0xffffffff
    3b2a:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    3b2c:	4604      	mov	r4, r0
    3b2e:	461d      	mov	r5, r3
    3b30:	4616      	mov	r6, r2
    3b32:	d05e      	beq.n	3bf2 <z_add_timeout+0xd2>
    3b34:	6081      	str	r1, [r0, #8]
    3b36:	f3ef 8711 	mrs	r7, BASEPRI
    3b3a:	2320      	movs	r3, #32
    3b3c:	f383 8812 	msr	BASEPRI_MAX, r3
    3b40:	f3bf 8f6f 	isb	sy
    3b44:	3201      	adds	r2, #1
    3b46:	f175 33ff 	sbcs.w	r3, r5, #4294967295	; 0xffffffff
    3b4a:	da24      	bge.n	3b96 <z_add_timeout+0x76>
    3b4c:	f06f 0301 	mvn.w	r3, #1
    3b50:	492d      	ldr	r1, [pc, #180]	; (3c08 <z_add_timeout+0xe8>)
    3b52:	e9d1 2000 	ldrd	r2, r0, [r1]
    3b56:	1a9b      	subs	r3, r3, r2
    3b58:	f04f 32ff 	mov.w	r2, #4294967295	; 0xffffffff
    3b5c:	eb62 0000 	sbc.w	r0, r2, r0
    3b60:	1b9e      	subs	r6, r3, r6
    3b62:	eb60 0005 	sbc.w	r0, r0, r5
    3b66:	2e01      	cmp	r6, #1
    3b68:	f170 0300 	sbcs.w	r3, r0, #0
    3b6c:	da01      	bge.n	3b72 <z_add_timeout+0x52>
    3b6e:	2601      	movs	r6, #1
    3b70:	2000      	movs	r0, #0
    3b72:	e9c4 6004 	strd	r6, r0, [r4, #16]
    3b76:	4e25      	ldr	r6, [pc, #148]	; (3c0c <z_add_timeout+0xec>)
    3b78:	f8d6 c000 	ldr.w	ip, [r6]
    3b7c:	6875      	ldr	r5, [r6, #4]
    3b7e:	45b4      	cmp	ip, r6
    3b80:	bf08      	it	eq
    3b82:	f04f 0c00 	moveq.w	ip, #0
    3b86:	f1bc 0f00 	cmp.w	ip, #0
    3b8a:	d10d      	bne.n	3ba8 <z_add_timeout+0x88>
    3b8c:	e9c4 6500 	strd	r6, r5, [r4]
    3b90:	602c      	str	r4, [r5, #0]
    3b92:	6074      	str	r4, [r6, #4]
    3b94:	e01c      	b.n	3bd0 <z_add_timeout+0xb0>
    3b96:	f7ff ff7d 	bl	3a94 <elapsed>
    3b9a:	3601      	adds	r6, #1
    3b9c:	f145 0500 	adc.w	r5, r5, #0
    3ba0:	1836      	adds	r6, r6, r0
    3ba2:	eb45 70e0 	adc.w	r0, r5, r0, asr #31
    3ba6:	e7e4      	b.n	3b72 <z_add_timeout+0x52>
    3ba8:	e9dc 2004 	ldrd	r2, r0, [ip, #16]
    3bac:	e9d4 3104 	ldrd	r3, r1, [r4, #16]
    3bb0:	4293      	cmp	r3, r2
    3bb2:	eb71 0e00 	sbcs.w	lr, r1, r0
    3bb6:	da1d      	bge.n	3bf4 <z_add_timeout+0xd4>
    3bb8:	1ad2      	subs	r2, r2, r3
    3bba:	f8dc 3004 	ldr.w	r3, [ip, #4]
    3bbe:	eb60 0001 	sbc.w	r0, r0, r1
    3bc2:	e9cc 2004 	strd	r2, r0, [ip, #16]
    3bc6:	e9c4 c300 	strd	ip, r3, [r4]
    3bca:	601c      	str	r4, [r3, #0]
    3bcc:	f8cc 4004 	str.w	r4, [ip, #4]
    3bd0:	6833      	ldr	r3, [r6, #0]
    3bd2:	42b3      	cmp	r3, r6
    3bd4:	d009      	beq.n	3bea <z_add_timeout+0xca>
    3bd6:	429c      	cmp	r4, r3
    3bd8:	d107      	bne.n	3bea <z_add_timeout+0xca>
    3bda:	4b0d      	ldr	r3, [pc, #52]	; (3c10 <z_add_timeout+0xf0>)
    3bdc:	681c      	ldr	r4, [r3, #0]
    3bde:	b924      	cbnz	r4, 3bea <z_add_timeout+0xca>
    3be0:	f7ff ff7e 	bl	3ae0 <next_timeout>
    3be4:	4621      	mov	r1, r4
    3be6:	f7fe fbe3 	bl	23b0 <sys_clock_set_timeout>
    3bea:	f387 8811 	msr	BASEPRI, r7
    3bee:	f3bf 8f6f 	isb	sy
    3bf2:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    3bf4:	1a9b      	subs	r3, r3, r2
    3bf6:	eb61 0100 	sbc.w	r1, r1, r0
    3bfa:	45ac      	cmp	ip, r5
    3bfc:	e9c4 3104 	strd	r3, r1, [r4, #16]
    3c00:	d0c4      	beq.n	3b8c <z_add_timeout+0x6c>
    3c02:	f8dc c000 	ldr.w	ip, [ip]
    3c06:	e7be      	b.n	3b86 <z_add_timeout+0x66>
    3c08:	20000270 	.word	0x20000270
    3c0c:	200000a0 	.word	0x200000a0
    3c10:	200003ec 	.word	0x200003ec

00003c14 <sys_clock_announce>:
    3c14:	e92d 4ff8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
    3c18:	f3ef 8c11 	mrs	ip, BASEPRI
    3c1c:	2320      	movs	r3, #32
    3c1e:	f383 8812 	msr	BASEPRI_MAX, r3
    3c22:	f3bf 8f6f 	isb	sy
    3c26:	f8df a0b0 	ldr.w	sl, [pc, #176]	; 3cd8 <sys_clock_announce+0xc4>
    3c2a:	f8df 90b0 	ldr.w	r9, [pc, #176]	; 3cdc <sys_clock_announce+0xc8>
    3c2e:	2400      	movs	r4, #0
    3c30:	f8c9 0000 	str.w	r0, [r9]
    3c34:	f8da 0000 	ldr.w	r0, [sl]
    3c38:	2500      	movs	r5, #0
    3c3a:	4550      	cmp	r0, sl
    3c3c:	bf08      	it	eq
    3c3e:	2000      	moveq	r0, #0
    3c40:	4f27      	ldr	r7, [pc, #156]	; (3ce0 <sys_clock_announce+0xcc>)
    3c42:	46e0      	mov	r8, ip
    3c44:	e9d7 2100 	ldrd	r2, r1, [r7]
    3c48:	f8d9 3000 	ldr.w	r3, [r9]
    3c4c:	b378      	cbz	r0, 3cae <sys_clock_announce+0x9a>
    3c4e:	e9d0 6c04 	ldrd	r6, ip, [r0, #16]
    3c52:	ea4f 7ee3 	mov.w	lr, r3, asr #31
    3c56:	42b3      	cmp	r3, r6
    3c58:	eb7e 0b0c 	sbcs.w	fp, lr, ip
    3c5c:	da05      	bge.n	3c6a <sys_clock_announce+0x56>
    3c5e:	1af6      	subs	r6, r6, r3
    3c60:	eb6c 040e 	sbc.w	r4, ip, lr
    3c64:	e9c0 6404 	strd	r6, r4, [r0, #16]
    3c68:	e021      	b.n	3cae <sys_clock_announce+0x9a>
    3c6a:	18b2      	adds	r2, r6, r2
    3c6c:	eb41 71e6 	adc.w	r1, r1, r6, asr #31
    3c70:	e9c0 4504 	strd	r4, r5, [r0, #16]
    3c74:	e9c7 2100 	strd	r2, r1, [r7]
    3c78:	f7ff ff16 	bl	3aa8 <remove_timeout>
    3c7c:	f388 8811 	msr	BASEPRI, r8
    3c80:	f3bf 8f6f 	isb	sy
    3c84:	6883      	ldr	r3, [r0, #8]
    3c86:	4798      	blx	r3
    3c88:	f3ef 8811 	mrs	r8, BASEPRI
    3c8c:	2320      	movs	r3, #32
    3c8e:	f383 8812 	msr	BASEPRI_MAX, r3
    3c92:	f3bf 8f6f 	isb	sy
    3c96:	f8d9 3000 	ldr.w	r3, [r9]
    3c9a:	f8da 0000 	ldr.w	r0, [sl]
    3c9e:	1b9b      	subs	r3, r3, r6
    3ca0:	4550      	cmp	r0, sl
    3ca2:	46c4      	mov	ip, r8
    3ca4:	f8c9 3000 	str.w	r3, [r9]
    3ca8:	d1cb      	bne.n	3c42 <sys_clock_announce+0x2e>
    3caa:	e9d7 2100 	ldrd	r2, r1, [r7]
    3cae:	2400      	movs	r4, #0
    3cb0:	189a      	adds	r2, r3, r2
    3cb2:	eb41 73e3 	adc.w	r3, r1, r3, asr #31
    3cb6:	e9c7 2300 	strd	r2, r3, [r7]
    3cba:	f8c9 4000 	str.w	r4, [r9]
    3cbe:	f7ff ff0f 	bl	3ae0 <next_timeout>
    3cc2:	4621      	mov	r1, r4
    3cc4:	f7fe fb74 	bl	23b0 <sys_clock_set_timeout>
    3cc8:	f388 8811 	msr	BASEPRI, r8
    3ccc:	f3bf 8f6f 	isb	sy
    3cd0:	e8bd 4ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
    3cd4:	f7ff be94 	b.w	3a00 <z_time_slice>
    3cd8:	200000a0 	.word	0x200000a0
    3cdc:	200003ec 	.word	0x200003ec
    3ce0:	20000270 	.word	0x20000270

00003ce4 <sys_clock_tick_get>:
    3ce4:	b510      	push	{r4, lr}
    3ce6:	f3ef 8411 	mrs	r4, BASEPRI
    3cea:	2320      	movs	r3, #32
    3cec:	f383 8812 	msr	BASEPRI_MAX, r3
    3cf0:	f3bf 8f6f 	isb	sy
    3cf4:	f7ff fece 	bl	3a94 <elapsed>
    3cf8:	4603      	mov	r3, r0
    3cfa:	4a05      	ldr	r2, [pc, #20]	; (3d10 <sys_clock_tick_get+0x2c>)
    3cfc:	e9d2 0100 	ldrd	r0, r1, [r2]
    3d00:	1818      	adds	r0, r3, r0
    3d02:	eb41 71e3 	adc.w	r1, r1, r3, asr #31
    3d06:	f384 8811 	msr	BASEPRI, r4
    3d0a:	f3bf 8f6f 	isb	sy
    3d0e:	bd10      	pop	{r4, pc}
    3d10:	20000270 	.word	0x20000270

00003d14 <boot_banner>:
    3d14:	4801      	ldr	r0, [pc, #4]	; (3d1c <boot_banner+0x8>)
    3d16:	f000 bb82 	b.w	441e <printk>
    3d1a:	bf00      	nop
    3d1c:	000056a7 	.word	0x000056a7

00003d20 <printf>:
    3d20:	b40f      	push	{r0, r1, r2, r3}
    3d22:	b507      	push	{r0, r1, r2, lr}
    3d24:	aa04      	add	r2, sp, #16
    3d26:	4b06      	ldr	r3, [pc, #24]	; (3d40 <printf+0x20>)
    3d28:	f852 1b04 	ldr.w	r1, [r2], #4
    3d2c:	6818      	ldr	r0, [r3, #0]
    3d2e:	9201      	str	r2, [sp, #4]
    3d30:	f000 f828 	bl	3d84 <__l_vfprintf>
    3d34:	b003      	add	sp, #12
    3d36:	f85d eb04 	ldr.w	lr, [sp], #4
    3d3a:	b004      	add	sp, #16
    3d3c:	4770      	bx	lr
    3d3e:	bf00      	nop
    3d40:	0000522c 	.word	0x0000522c

00003d44 <puts>:
    3d44:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    3d46:	4b0e      	ldr	r3, [pc, #56]	; (3d80 <puts+0x3c>)
    3d48:	4606      	mov	r6, r0
    3d4a:	681d      	ldr	r5, [r3, #0]
    3d4c:	78ab      	ldrb	r3, [r5, #2]
    3d4e:	079b      	lsls	r3, r3, #30
    3d50:	d512      	bpl.n	3d78 <puts+0x34>
    3d52:	686f      	ldr	r7, [r5, #4]
    3d54:	f816 4b01 	ldrb.w	r4, [r6], #1
    3d58:	4629      	mov	r1, r5
    3d5a:	b92c      	cbnz	r4, 3d68 <puts+0x24>
    3d5c:	200a      	movs	r0, #10
    3d5e:	47b8      	blx	r7
    3d60:	2800      	cmp	r0, #0
    3d62:	db05      	blt.n	3d70 <puts+0x2c>
    3d64:	4620      	mov	r0, r4
    3d66:	e009      	b.n	3d7c <puts+0x38>
    3d68:	4620      	mov	r0, r4
    3d6a:	47b8      	blx	r7
    3d6c:	2800      	cmp	r0, #0
    3d6e:	daf1      	bge.n	3d54 <puts+0x10>
    3d70:	78ab      	ldrb	r3, [r5, #2]
    3d72:	f043 0304 	orr.w	r3, r3, #4
    3d76:	70ab      	strb	r3, [r5, #2]
    3d78:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    3d7c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    3d7e:	bf00      	nop
    3d80:	0000522c 	.word	0x0000522c

00003d84 <__l_vfprintf>:
    3d84:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    3d88:	6843      	ldr	r3, [r0, #4]
    3d8a:	b08d      	sub	sp, #52	; 0x34
    3d8c:	4615      	mov	r5, r2
    3d8e:	4680      	mov	r8, r0
    3d90:	9302      	str	r3, [sp, #8]
    3d92:	7883      	ldrb	r3, [r0, #2]
    3d94:	079a      	lsls	r2, r3, #30
    3d96:	f140 810d 	bpl.w	3fb4 <__l_vfprintf+0x230>
    3d9a:	2400      	movs	r4, #0
    3d9c:	780e      	ldrb	r6, [r1, #0]
    3d9e:	2e00      	cmp	r6, #0
    3da0:	f000 810a 	beq.w	3fb8 <__l_vfprintf+0x234>
    3da4:	2e25      	cmp	r6, #37	; 0x25
    3da6:	d00b      	beq.n	3dc0 <__l_vfprintf+0x3c>
    3da8:	1c4b      	adds	r3, r1, #1
    3daa:	9303      	str	r3, [sp, #12]
    3dac:	3401      	adds	r4, #1
    3dae:	4641      	mov	r1, r8
    3db0:	4630      	mov	r0, r6
    3db2:	9b02      	ldr	r3, [sp, #8]
    3db4:	4798      	blx	r3
    3db6:	2800      	cmp	r0, #0
    3db8:	f2c0 80f6 	blt.w	3fa8 <__l_vfprintf+0x224>
    3dbc:	9903      	ldr	r1, [sp, #12]
    3dbe:	e7ed      	b.n	3d9c <__l_vfprintf+0x18>
    3dc0:	784e      	ldrb	r6, [r1, #1]
    3dc2:	1c8b      	adds	r3, r1, #2
    3dc4:	2e25      	cmp	r6, #37	; 0x25
    3dc6:	9303      	str	r3, [sp, #12]
    3dc8:	d0f0      	beq.n	3dac <__l_vfprintf+0x28>
    3dca:	2700      	movs	r7, #0
    3dcc:	46b9      	mov	r9, r7
    3dce:	46bb      	mov	fp, r7
    3dd0:	f1bb 0f1f 	cmp.w	fp, #31
    3dd4:	d838      	bhi.n	3e48 <__l_vfprintf+0xc4>
    3dd6:	f1a6 0320 	sub.w	r3, r6, #32
    3dda:	2b10      	cmp	r3, #16
    3ddc:	d80a      	bhi.n	3df4 <__l_vfprintf+0x70>
    3dde:	e8df f003 	tbb	[pc, r3]
    3de2:	092a      	.short	0x092a
    3de4:	09093009 	.word	0x09093009
    3de8:	09092109 	.word	0x09092109
    3dec:	2d092809 	.word	0x2d092809
    3df0:	0909      	.short	0x0909
    3df2:	1f          	.byte	0x1f
    3df3:	00          	.byte	0x00
    3df4:	f1a6 0330 	sub.w	r3, r6, #48	; 0x30
    3df8:	2b09      	cmp	r3, #9
    3dfa:	d933      	bls.n	3e64 <__l_vfprintf+0xe0>
    3dfc:	2e2a      	cmp	r6, #42	; 0x2a
    3dfe:	d137      	bne.n	3e70 <__l_vfprintf+0xec>
    3e00:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3e04:	f855 3b04 	ldr.w	r3, [r5], #4
    3e08:	f040 8082 	bne.w	3f10 <__l_vfprintf+0x18c>
    3e0c:	2b00      	cmp	r3, #0
    3e0e:	bfa7      	ittee	ge
    3e10:	f04b 0b20 	orrge.w	fp, fp, #32
    3e14:	4699      	movge	r9, r3
    3e16:	f1c3 0900 	rsblt	r9, r3, #0
    3e1a:	f04b 0b28 	orrlt.w	fp, fp, #40	; 0x28
    3e1e:	e001      	b.n	3e24 <__l_vfprintf+0xa0>
    3e20:	f04b 0b01 	orr.w	fp, fp, #1
    3e24:	9b03      	ldr	r3, [sp, #12]
    3e26:	f813 6b01 	ldrb.w	r6, [r3], #1
    3e2a:	9303      	str	r3, [sp, #12]
    3e2c:	2e00      	cmp	r6, #0
    3e2e:	d1cf      	bne.n	3dd0 <__l_vfprintf+0x4c>
    3e30:	e030      	b.n	3e94 <__l_vfprintf+0x110>
    3e32:	f04b 0b02 	orr.w	fp, fp, #2
    3e36:	f04b 0b04 	orr.w	fp, fp, #4
    3e3a:	e7f3      	b.n	3e24 <__l_vfprintf+0xa0>
    3e3c:	f04b 0b08 	orr.w	fp, fp, #8
    3e40:	e7f0      	b.n	3e24 <__l_vfprintf+0xa0>
    3e42:	f04b 0b10 	orr.w	fp, fp, #16
    3e46:	e7ed      	b.n	3e24 <__l_vfprintf+0xa0>
    3e48:	f1bb 0f7f 	cmp.w	fp, #127	; 0x7f
    3e4c:	d819      	bhi.n	3e82 <__l_vfprintf+0xfe>
    3e4e:	f1a6 0330 	sub.w	r3, r6, #48	; 0x30
    3e52:	2b09      	cmp	r3, #9
    3e54:	d8d2      	bhi.n	3dfc <__l_vfprintf+0x78>
    3e56:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3e5a:	d003      	beq.n	3e64 <__l_vfprintf+0xe0>
    3e5c:	210a      	movs	r1, #10
    3e5e:	fb01 3707 	mla	r7, r1, r7, r3
    3e62:	e7df      	b.n	3e24 <__l_vfprintf+0xa0>
    3e64:	210a      	movs	r1, #10
    3e66:	f04b 0b20 	orr.w	fp, fp, #32
    3e6a:	fb01 3909 	mla	r9, r1, r9, r3
    3e6e:	e7d9      	b.n	3e24 <__l_vfprintf+0xa0>
    3e70:	2e2e      	cmp	r6, #46	; 0x2e
    3e72:	d106      	bne.n	3e82 <__l_vfprintf+0xfe>
    3e74:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3e78:	f040 809e 	bne.w	3fb8 <__l_vfprintf+0x234>
    3e7c:	f04b 0b40 	orr.w	fp, fp, #64	; 0x40
    3e80:	e7d0      	b.n	3e24 <__l_vfprintf+0xa0>
    3e82:	2e6c      	cmp	r6, #108	; 0x6c
    3e84:	d031      	beq.n	3eea <__l_vfprintf+0x166>
    3e86:	d82b      	bhi.n	3ee0 <__l_vfprintf+0x15c>
    3e88:	2e68      	cmp	r6, #104	; 0x68
    3e8a:	d036      	beq.n	3efa <__l_vfprintf+0x176>
    3e8c:	2e6a      	cmp	r6, #106	; 0x6a
    3e8e:	d03c      	beq.n	3f0a <__l_vfprintf+0x186>
    3e90:	2e4c      	cmp	r6, #76	; 0x4c
    3e92:	d03a      	beq.n	3f0a <__l_vfprintf+0x186>
    3e94:	2f00      	cmp	r7, #0
    3e96:	f046 0320 	orr.w	r3, r6, #32
    3e9a:	bfb8      	it	lt
    3e9c:	f02b 0240 	biclt.w	r2, fp, #64	; 0x40
    3ea0:	f1a3 0165 	sub.w	r1, r3, #101	; 0x65
    3ea4:	bfbc      	itt	lt
    3ea6:	2700      	movlt	r7, #0
    3ea8:	fa1f fb82 	uxthlt.w	fp, r2
    3eac:	2902      	cmp	r1, #2
    3eae:	d901      	bls.n	3eb4 <__l_vfprintf+0x130>
    3eb0:	2b61      	cmp	r3, #97	; 0x61
    3eb2:	d12f      	bne.n	3f14 <__l_vfprintf+0x190>
    3eb4:	3507      	adds	r5, #7
    3eb6:	2707      	movs	r7, #7
    3eb8:	f8df a2ac 	ldr.w	sl, [pc, #684]	; 4168 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x168>
    3ebc:	f025 0507 	bic.w	r5, r5, #7
    3ec0:	3508      	adds	r5, #8
    3ec2:	f01b 0f08 	tst.w	fp, #8
    3ec6:	d066      	beq.n	3f96 <__l_vfprintf+0x212>
    3ec8:	eb0a 0b07 	add.w	fp, sl, r7
    3ecc:	4656      	mov	r6, sl
    3ece:	455e      	cmp	r6, fp
    3ed0:	d163      	bne.n	3f9a <__l_vfprintf+0x216>
    3ed2:	eba4 0a0a 	sub.w	sl, r4, sl
    3ed6:	eba9 0907 	sub.w	r9, r9, r7
    3eda:	eb06 020a 	add.w	r2, r6, sl
    3ede:	e16f      	b.n	41c0 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x1c0>
    3ee0:	2e74      	cmp	r6, #116	; 0x74
    3ee2:	d09f      	beq.n	3e24 <__l_vfprintf+0xa0>
    3ee4:	2e7a      	cmp	r6, #122	; 0x7a
    3ee6:	d09d      	beq.n	3e24 <__l_vfprintf+0xa0>
    3ee8:	e7d4      	b.n	3e94 <__l_vfprintf+0x110>
    3eea:	f01b 0f80 	tst.w	fp, #128	; 0x80
    3eee:	bf18      	it	ne
    3ef0:	f44b 7b00 	orrne.w	fp, fp, #512	; 0x200
    3ef4:	f04b 0b80 	orr.w	fp, fp, #128	; 0x80
    3ef8:	e794      	b.n	3e24 <__l_vfprintf+0xa0>
    3efa:	f41b 7f80 	tst.w	fp, #256	; 0x100
    3efe:	bf18      	it	ne
    3f00:	f44b 7b00 	orrne.w	fp, fp, #512	; 0x200
    3f04:	f44b 7b80 	orr.w	fp, fp, #256	; 0x100
    3f08:	e78c      	b.n	3e24 <__l_vfprintf+0xa0>
    3f0a:	f44b 7b20 	orr.w	fp, fp, #640	; 0x280
    3f0e:	e789      	b.n	3e24 <__l_vfprintf+0xa0>
    3f10:	461f      	mov	r7, r3
    3f12:	e787      	b.n	3e24 <__l_vfprintf+0xa0>
    3f14:	f1a6 0163 	sub.w	r1, r6, #99	; 0x63
    3f18:	2912      	cmp	r1, #18
    3f1a:	f200 80f0 	bhi.w	40fe <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0xfe>
    3f1e:	e8df f011 	tbh	[pc, r1, lsl #1]
    3f22:	0013      	.short	0x0013
    3f24:	00ee004f 	.word	0x00ee004f
    3f28:	00ee00ee 	.word	0x00ee00ee
    3f2c:	004f00ee 	.word	0x004f00ee
    3f30:	00ee00ee 	.word	0x00ee00ee
    3f34:	00ee00ee 	.word	0x00ee00ee
    3f38:	00fe00ee 	.word	0x00fe00ee
    3f3c:	00ee00e9 	.word	0x00ee00e9
    3f40:	001b00ee 	.word	0x001b00ee
    3f44:	00af00ee 	.word	0x00af00ee
    3f48:	f855 3b04 	ldr.w	r3, [r5], #4
    3f4c:	2701      	movs	r7, #1
    3f4e:	f10d 0a18 	add.w	sl, sp, #24
    3f52:	f88d 3018 	strb.w	r3, [sp, #24]
    3f56:	e7b4      	b.n	3ec2 <__l_vfprintf+0x13e>
    3f58:	f855 ab04 	ldr.w	sl, [r5], #4
    3f5c:	4b83      	ldr	r3, [pc, #524]	; (416c <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x16c>)
    3f5e:	f1ba 0f00 	cmp.w	sl, #0
    3f62:	bf08      	it	eq
    3f64:	469a      	moveq	sl, r3
    3f66:	f01b 0f40 	tst.w	fp, #64	; 0x40
    3f6a:	4650      	mov	r0, sl
    3f6c:	bf14      	ite	ne
    3f6e:	4639      	movne	r1, r7
    3f70:	f04f 31ff 	moveq.w	r1, #4294967295	; 0xffffffff
    3f74:	f000 ff6b 	bl	4e4e <strnlen>
    3f78:	4607      	mov	r7, r0
    3f7a:	e7a2      	b.n	3ec2 <__l_vfprintf+0x13e>
    3f7c:	4641      	mov	r1, r8
    3f7e:	2020      	movs	r0, #32
    3f80:	9b02      	ldr	r3, [sp, #8]
    3f82:	4798      	blx	r3
    3f84:	2800      	cmp	r0, #0
    3f86:	db0f      	blt.n	3fa8 <__l_vfprintf+0x224>
    3f88:	3e01      	subs	r6, #1
    3f8a:	42b7      	cmp	r7, r6
    3f8c:	d3f6      	bcc.n	3f7c <__l_vfprintf+0x1f8>
    3f8e:	444c      	add	r4, r9
    3f90:	46b1      	mov	r9, r6
    3f92:	1ba4      	subs	r4, r4, r6
    3f94:	e798      	b.n	3ec8 <__l_vfprintf+0x144>
    3f96:	464e      	mov	r6, r9
    3f98:	e7f7      	b.n	3f8a <__l_vfprintf+0x206>
    3f9a:	4641      	mov	r1, r8
    3f9c:	f816 0b01 	ldrb.w	r0, [r6], #1
    3fa0:	9b02      	ldr	r3, [sp, #8]
    3fa2:	4798      	blx	r3
    3fa4:	2800      	cmp	r0, #0
    3fa6:	da92      	bge.n	3ece <__l_vfprintf+0x14a>
    3fa8:	f898 3002 	ldrb.w	r3, [r8, #2]
    3fac:	f043 0304 	orr.w	r3, r3, #4
    3fb0:	f888 3002 	strb.w	r3, [r8, #2]
    3fb4:	f04f 34ff 	mov.w	r4, #4294967295	; 0xffffffff
    3fb8:	4620      	mov	r0, r4
    3fba:	b00d      	add	sp, #52	; 0x34
    3fbc:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    3fc0:	f01b 0f80 	tst.w	fp, #128	; 0x80
    3fc4:	d034      	beq.n	4030 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x30>
    3fc6:	f41b 7f00 	tst.w	fp, #512	; 0x200
    3fca:	d02c      	beq.n	4026 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x26>
    3fcc:	3507      	adds	r5, #7
    3fce:	f025 0507 	bic.w	r5, r5, #7
    3fd2:	46aa      	mov	sl, r5
    3fd4:	6869      	ldr	r1, [r5, #4]
    3fd6:	f85a 0b08 	ldr.w	r0, [sl], #8
    3fda:	f02b 0510 	bic.w	r5, fp, #16
    3fde:	2900      	cmp	r1, #0
    3fe0:	b2ad      	uxth	r5, r5
    3fe2:	da37      	bge.n	4054 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x54>
    3fe4:	4240      	negs	r0, r0
    3fe6:	f445 6580 	orr.w	r5, r5, #1024	; 0x400
    3fea:	eb61 0141 	sbc.w	r1, r1, r1, lsl #1
    3fee:	f10d 0b18 	add.w	fp, sp, #24
    3ff2:	230a      	movs	r3, #10
    3ff4:	465a      	mov	r2, fp
    3ff6:	f000 ff36 	bl	4e66 <__ultoa_invert>
    3ffa:	eba0 030b 	sub.w	r3, r0, fp
    3ffe:	9301      	str	r3, [sp, #4]
    4000:	066b      	lsls	r3, r5, #25
    4002:	d562      	bpl.n	40ca <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0xca>
    4004:	9b01      	ldr	r3, [sp, #4]
    4006:	f025 0101 	bic.w	r1, r5, #1
    400a:	429f      	cmp	r7, r3
    400c:	b289      	uxth	r1, r1
    400e:	f340 80a1 	ble.w	4154 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x154>
    4012:	2e00      	cmp	r6, #0
    4014:	f000 8099 	beq.w	414a <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x14a>
    4018:	f015 0210 	ands.w	r2, r5, #16
    401c:	f040 809c 	bne.w	4158 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x158>
    4020:	46bb      	mov	fp, r7
    4022:	460d      	mov	r5, r1
    4024:	e023      	b.n	406e <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x6e>
    4026:	46aa      	mov	sl, r5
    4028:	f85a 0b04 	ldr.w	r0, [sl], #4
    402c:	17c1      	asrs	r1, r0, #31
    402e:	e7d4      	b.n	3fda <__l_vfprintf+0x256>
    4030:	46aa      	mov	sl, r5
    4032:	f41b 7f80 	tst.w	fp, #256	; 0x100
    4036:	f85a 1b04 	ldr.w	r1, [sl], #4
    403a:	d101      	bne.n	4040 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x40>
    403c:	4608      	mov	r0, r1
    403e:	e7f5      	b.n	402c <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x2c>
    4040:	f41b 7f00 	tst.w	fp, #512	; 0x200
    4044:	bf19      	ittee	ne
    4046:	b248      	sxtbne	r0, r1
    4048:	f341 11c0 	sbfxne	r1, r1, #7, #1
    404c:	b208      	sxtheq	r0, r1
    404e:	f341 31c0 	sbfxeq	r1, r1, #15, #1
    4052:	e7c2      	b.n	3fda <__l_vfprintf+0x256>
    4054:	ea50 0301 	orrs.w	r3, r0, r1
    4058:	d1c9      	bne.n	3fee <__l_vfprintf+0x26a>
    405a:	f01b 0f40 	tst.w	fp, #64	; 0x40
    405e:	d0c6      	beq.n	3fee <__l_vfprintf+0x26a>
    4060:	2f00      	cmp	r7, #0
    4062:	d1c4      	bne.n	3fee <__l_vfprintf+0x26a>
    4064:	f02b 0211 	bic.w	r2, fp, #17
    4068:	46bb      	mov	fp, r7
    406a:	9701      	str	r7, [sp, #4]
    406c:	b295      	uxth	r5, r2
    406e:	f240 4106 	movw	r1, #1030	; 0x406
    4072:	ea15 0201 	ands.w	r2, r5, r1
    4076:	bf1c      	itt	ne
    4078:	f10b 0b01 	addne.w	fp, fp, #1
    407c:	2200      	movne	r2, #0
    407e:	e02c      	b.n	40da <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0xda>
    4080:	f02b 0210 	bic.w	r2, fp, #16
    4084:	230a      	movs	r3, #10
    4086:	fa1f fb82 	uxth.w	fp, r2
    408a:	f01b 0c80 	ands.w	ip, fp, #128	; 0x80
    408e:	d049      	beq.n	4124 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x124>
    4090:	f41b 7100 	ands.w	r1, fp, #512	; 0x200
    4094:	bf15      	itete	ne
    4096:	3507      	addne	r5, #7
    4098:	46aa      	moveq	sl, r5
    409a:	f025 0507 	bicne.w	r5, r5, #7
    409e:	f85a 0b04 	ldreq.w	r0, [sl], #4
    40a2:	bf1e      	ittt	ne
    40a4:	46aa      	movne	sl, r5
    40a6:	6869      	ldrne	r1, [r5, #4]
    40a8:	f85a 0b08 	ldrne.w	r0, [sl], #8
    40ac:	ea50 0501 	orrs.w	r5, r0, r1
    40b0:	d145      	bne.n	413e <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x13e>
    40b2:	f02b 0516 	bic.w	r5, fp, #22
    40b6:	f01b 0f40 	tst.w	fp, #64	; 0x40
    40ba:	b2ad      	uxth	r5, r5
    40bc:	d042      	beq.n	4144 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x144>
    40be:	2f00      	cmp	r7, #0
    40c0:	d140      	bne.n	4144 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x144>
    40c2:	f02b 0217 	bic.w	r2, fp, #23
    40c6:	9701      	str	r7, [sp, #4]
    40c8:	b295      	uxth	r5, r2
    40ca:	f015 0210 	ands.w	r2, r5, #16
    40ce:	d048      	beq.n	4162 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x162>
    40d0:	9b01      	ldr	r3, [sp, #4]
    40d2:	2e00      	cmp	r6, #0
    40d4:	d142      	bne.n	415c <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x15c>
    40d6:	f103 0b01 	add.w	fp, r3, #1
    40da:	0729      	lsls	r1, r5, #28
    40dc:	d45a      	bmi.n	4194 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x194>
    40de:	07eb      	lsls	r3, r5, #31
    40e0:	d506      	bpl.n	40f0 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0xf0>
    40e2:	45d9      	cmp	r9, fp
    40e4:	dd6f      	ble.n	41c6 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x1c6>
    40e6:	eba9 030b 	sub.w	r3, r9, fp
    40ea:	9901      	ldr	r1, [sp, #4]
    40ec:	46cb      	mov	fp, r9
    40ee:	185f      	adds	r7, r3, r1
    40f0:	465b      	mov	r3, fp
    40f2:	e049      	b.n	4188 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x188>
    40f4:	f04b 0b10 	orr.w	fp, fp, #16
    40f8:	2310      	movs	r3, #16
    40fa:	2678      	movs	r6, #120	; 0x78
    40fc:	e7c5      	b.n	408a <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x8a>
    40fe:	2b78      	cmp	r3, #120	; 0x78
    4100:	d104      	bne.n	410c <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x10c>
    4102:	f1c6 0378 	rsb	r3, r6, #120	; 0x78
    4106:	f043 0310 	orr.w	r3, r3, #16
    410a:	e7be      	b.n	408a <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x8a>
    410c:	4641      	mov	r1, r8
    410e:	2025      	movs	r0, #37	; 0x25
    4110:	9b02      	ldr	r3, [sp, #8]
    4112:	4798      	blx	r3
    4114:	2800      	cmp	r0, #0
    4116:	f6ff af47 	blt.w	3fa8 <__l_vfprintf+0x224>
    411a:	3402      	adds	r4, #2
    411c:	e647      	b.n	3dae <__l_vfprintf+0x2a>
    411e:	2308      	movs	r3, #8
    4120:	2600      	movs	r6, #0
    4122:	e7b2      	b.n	408a <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x8a>
    4124:	46aa      	mov	sl, r5
    4126:	f41b 7180 	ands.w	r1, fp, #256	; 0x100
    412a:	f85a 0b04 	ldr.w	r0, [sl], #4
    412e:	d0bd      	beq.n	40ac <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0xac>
    4130:	f41b 7100 	ands.w	r1, fp, #512	; 0x200
    4134:	bf1a      	itte	ne
    4136:	b2c0      	uxtbne	r0, r0
    4138:	4661      	movne	r1, ip
    413a:	b280      	uxtheq	r0, r0
    413c:	e7b6      	b.n	40ac <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0xac>
    413e:	f02b 0206 	bic.w	r2, fp, #6
    4142:	b295      	uxth	r5, r2
    4144:	f10d 0b18 	add.w	fp, sp, #24
    4148:	e754      	b.n	3ff4 <__l_vfprintf+0x270>
    414a:	f025 0511 	bic.w	r5, r5, #17
    414e:	46bb      	mov	fp, r7
    4150:	b2ad      	uxth	r5, r5
    4152:	e78c      	b.n	406e <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x6e>
    4154:	460d      	mov	r5, r1
    4156:	e7b8      	b.n	40ca <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0xca>
    4158:	463b      	mov	r3, r7
    415a:	460d      	mov	r5, r1
    415c:	f103 0b02 	add.w	fp, r3, #2
    4160:	e7bb      	b.n	40da <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0xda>
    4162:	f8dd b004 	ldr.w	fp, [sp, #4]
    4166:	e782      	b.n	406e <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x6e>
    4168:	000056da 	.word	0x000056da
    416c:	000056d3 	.word	0x000056d3
    4170:	e9cd 3204 	strd	r3, r2, [sp, #16]
    4174:	4641      	mov	r1, r8
    4176:	2020      	movs	r0, #32
    4178:	9b02      	ldr	r3, [sp, #8]
    417a:	4798      	blx	r3
    417c:	2800      	cmp	r0, #0
    417e:	f6ff af13 	blt.w	3fa8 <__l_vfprintf+0x224>
    4182:	9b04      	ldr	r3, [sp, #16]
    4184:	9a05      	ldr	r2, [sp, #20]
    4186:	3301      	adds	r3, #1
    4188:	4599      	cmp	r9, r3
    418a:	dcf1      	bgt.n	4170 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x170>
    418c:	eba4 010b 	sub.w	r1, r4, fp
    4190:	469b      	mov	fp, r3
    4192:	18cc      	adds	r4, r1, r3
    4194:	b30a      	cbz	r2, 41da <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x1da>
    4196:	4641      	mov	r1, r8
    4198:	2030      	movs	r0, #48	; 0x30
    419a:	9b02      	ldr	r3, [sp, #8]
    419c:	4798      	blx	r3
    419e:	2800      	cmp	r0, #0
    41a0:	f6ff af02 	blt.w	3fa8 <__l_vfprintf+0x224>
    41a4:	b98e      	cbnz	r6, 41ca <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x1ca>
    41a6:	3401      	adds	r4, #1
    41a8:	4427      	add	r7, r4
    41aa:	1b39      	subs	r1, r7, r4
    41ac:	9b01      	ldr	r3, [sp, #4]
    41ae:	4299      	cmp	r1, r3
    41b0:	dc24      	bgt.n	41fc <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x1fc>
    41b2:	461d      	mov	r5, r3
    41b4:	bb55      	cbnz	r5, 420c <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x20c>
    41b6:	9a01      	ldr	r2, [sp, #4]
    41b8:	eba9 090b 	sub.w	r9, r9, fp
    41bc:	4655      	mov	r5, sl
    41be:	4422      	add	r2, r4
    41c0:	4614      	mov	r4, r2
    41c2:	4491      	add	r9, r2
    41c4:	e033      	b.n	422e <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x22e>
    41c6:	9f01      	ldr	r7, [sp, #4]
    41c8:	e792      	b.n	40f0 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0xf0>
    41ca:	3402      	adds	r4, #2
    41cc:	4641      	mov	r1, r8
    41ce:	4630      	mov	r0, r6
    41d0:	9b02      	ldr	r3, [sp, #8]
    41d2:	4798      	blx	r3
    41d4:	2800      	cmp	r0, #0
    41d6:	dae7      	bge.n	41a8 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x1a8>
    41d8:	e6e6      	b.n	3fa8 <__l_vfprintf+0x224>
    41da:	f240 4106 	movw	r1, #1030	; 0x406
    41de:	420d      	tst	r5, r1
    41e0:	d0e2      	beq.n	41a8 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x1a8>
    41e2:	f015 0f02 	tst.w	r5, #2
    41e6:	f104 0401 	add.w	r4, r4, #1
    41ea:	4641      	mov	r1, r8
    41ec:	bf14      	ite	ne
    41ee:	202b      	movne	r0, #43	; 0x2b
    41f0:	2020      	moveq	r0, #32
    41f2:	f415 6f80 	tst.w	r5, #1024	; 0x400
    41f6:	bf18      	it	ne
    41f8:	202d      	movne	r0, #45	; 0x2d
    41fa:	e7e9      	b.n	41d0 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x1d0>
    41fc:	4641      	mov	r1, r8
    41fe:	2030      	movs	r0, #48	; 0x30
    4200:	9b02      	ldr	r3, [sp, #8]
    4202:	3401      	adds	r4, #1
    4204:	4798      	blx	r3
    4206:	2800      	cmp	r0, #0
    4208:	dacf      	bge.n	41aa <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x1aa>
    420a:	e6cd      	b.n	3fa8 <__l_vfprintf+0x224>
    420c:	ab06      	add	r3, sp, #24
    420e:	3d01      	subs	r5, #1
    4210:	4641      	mov	r1, r8
    4212:	5d58      	ldrb	r0, [r3, r5]
    4214:	9b02      	ldr	r3, [sp, #8]
    4216:	4798      	blx	r3
    4218:	2800      	cmp	r0, #0
    421a:	dacb      	bge.n	41b4 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x1b4>
    421c:	e6c4      	b.n	3fa8 <__l_vfprintf+0x224>
    421e:	4641      	mov	r1, r8
    4220:	2020      	movs	r0, #32
    4222:	9b02      	ldr	r3, [sp, #8]
    4224:	3401      	adds	r4, #1
    4226:	4798      	blx	r3
    4228:	2800      	cmp	r0, #0
    422a:	f6ff aebd 	blt.w	3fa8 <__l_vfprintf+0x224>
    422e:	eba9 0304 	sub.w	r3, r9, r4
    4232:	2b00      	cmp	r3, #0
    4234:	dcf3      	bgt.n	421e <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x21e>
    4236:	e5c1      	b.n	3dbc <__l_vfprintf+0x38>

00004238 <_OffsetAbsSyms>:
    4238:	4770      	bx	lr

0000423a <k_msleep.isra.0>:
    423a:	4601      	mov	r1, r0
    423c:	f240 30e7 	movw	r0, #999	; 0x3e7
    4240:	b508      	push	{r3, lr}
    4242:	f44f 727a 	mov.w	r2, #1000	; 0x3e8
    4246:	2300      	movs	r3, #0
    4248:	eb00 30c1 	add.w	r0, r0, r1, lsl #15
    424c:	1449      	asrs	r1, r1, #17
    424e:	f7fb ff81 	bl	154 <__aeabi_uldivmod>
    4252:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
    4256:	f7ff bb59 	b.w	390c <z_impl_k_sleep>

0000425a <chunk_field>:
    425a:	6883      	ldr	r3, [r0, #8]
    425c:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    4260:	f5b3 4f00 	cmp.w	r3, #32768	; 0x8000
    4264:	bf2c      	ite	cs
    4266:	f851 0022 	ldrcs.w	r0, [r1, r2, lsl #2]
    426a:	f831 0012 	ldrhcc.w	r0, [r1, r2, lsl #1]
    426e:	4770      	bx	lr

00004270 <chunk_set>:
    4270:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    4274:	6880      	ldr	r0, [r0, #8]
    4276:	f5b0 4f00 	cmp.w	r0, #32768	; 0x8000
    427a:	bf2c      	ite	cs
    427c:	f841 3022 	strcs.w	r3, [r1, r2, lsl #2]
    4280:	f821 3012 	strhcc.w	r3, [r1, r2, lsl #1]
    4284:	4770      	bx	lr

00004286 <chunk_size>:
    4286:	2201      	movs	r2, #1
    4288:	b508      	push	{r3, lr}
    428a:	f7ff ffe6 	bl	425a <chunk_field>
    428e:	40d0      	lsrs	r0, r2
    4290:	bd08      	pop	{r3, pc}

00004292 <set_chunk_used>:
    4292:	6883      	ldr	r3, [r0, #8]
    4294:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    4298:	f5b3 4f00 	cmp.w	r3, #32768	; 0x8000
    429c:	d308      	bcc.n	42b0 <set_chunk_used+0x1e>
    429e:	684b      	ldr	r3, [r1, #4]
    42a0:	b11a      	cbz	r2, 42aa <set_chunk_used+0x18>
    42a2:	f043 0301 	orr.w	r3, r3, #1
    42a6:	604b      	str	r3, [r1, #4]
    42a8:	4770      	bx	lr
    42aa:	f023 0301 	bic.w	r3, r3, #1
    42ae:	e7fa      	b.n	42a6 <set_chunk_used+0x14>
    42b0:	884b      	ldrh	r3, [r1, #2]
    42b2:	b11a      	cbz	r2, 42bc <set_chunk_used+0x2a>
    42b4:	f043 0301 	orr.w	r3, r3, #1
    42b8:	804b      	strh	r3, [r1, #2]
    42ba:	4770      	bx	lr
    42bc:	f023 0301 	bic.w	r3, r3, #1
    42c0:	e7fa      	b.n	42b8 <set_chunk_used+0x26>

000042c2 <set_chunk_size>:
    42c2:	0053      	lsls	r3, r2, #1
    42c4:	2201      	movs	r2, #1
    42c6:	f7ff bfd3 	b.w	4270 <chunk_set>

000042ca <bucket_idx.isra.0>:
    42ca:	f5b0 4f00 	cmp.w	r0, #32768	; 0x8000
    42ce:	bf34      	ite	cc
    42d0:	2304      	movcc	r3, #4
    42d2:	2308      	movcs	r3, #8
    42d4:	1c48      	adds	r0, r1, #1
    42d6:	3308      	adds	r3, #8
    42d8:	eba0 00d3 	sub.w	r0, r0, r3, lsr #3
    42dc:	fab0 f080 	clz	r0, r0
    42e0:	f1c0 001f 	rsb	r0, r0, #31
    42e4:	4770      	bx	lr

000042e6 <free_list_add>:
    42e6:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    42ea:	460d      	mov	r5, r1
    42ec:	6886      	ldr	r6, [r0, #8]
    42ee:	4604      	mov	r4, r0
    42f0:	f7ff ffc9 	bl	4286 <chunk_size>
    42f4:	f5b6 4f00 	cmp.w	r6, #32768	; 0x8000
    42f8:	4601      	mov	r1, r0
    42fa:	d301      	bcc.n	4300 <free_list_add+0x1a>
    42fc:	2801      	cmp	r0, #1
    42fe:	d032      	beq.n	4366 <free_list_add+0x80>
    4300:	4630      	mov	r0, r6
    4302:	f7ff ffe2 	bl	42ca <bucket_idx.isra.0>
    4306:	eb04 0180 	add.w	r1, r4, r0, lsl #2
    430a:	690e      	ldr	r6, [r1, #16]
    430c:	b996      	cbnz	r6, 4334 <free_list_add+0x4e>
    430e:	2201      	movs	r2, #1
    4310:	68e3      	ldr	r3, [r4, #12]
    4312:	4082      	lsls	r2, r0
    4314:	4313      	orrs	r3, r2
    4316:	60e3      	str	r3, [r4, #12]
    4318:	2202      	movs	r2, #2
    431a:	610d      	str	r5, [r1, #16]
    431c:	462b      	mov	r3, r5
    431e:	4629      	mov	r1, r5
    4320:	4620      	mov	r0, r4
    4322:	f7ff ffa5 	bl	4270 <chunk_set>
    4326:	2203      	movs	r2, #3
    4328:	4629      	mov	r1, r5
    432a:	4620      	mov	r0, r4
    432c:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    4330:	f7ff bf9e 	b.w	4270 <chunk_set>
    4334:	2202      	movs	r2, #2
    4336:	4631      	mov	r1, r6
    4338:	4620      	mov	r0, r4
    433a:	f7ff ff8e 	bl	425a <chunk_field>
    433e:	4607      	mov	r7, r0
    4340:	4603      	mov	r3, r0
    4342:	4629      	mov	r1, r5
    4344:	4620      	mov	r0, r4
    4346:	f7ff ff93 	bl	4270 <chunk_set>
    434a:	2203      	movs	r2, #3
    434c:	4633      	mov	r3, r6
    434e:	4629      	mov	r1, r5
    4350:	4620      	mov	r0, r4
    4352:	f7ff ff8d 	bl	4270 <chunk_set>
    4356:	4639      	mov	r1, r7
    4358:	462b      	mov	r3, r5
    435a:	4620      	mov	r0, r4
    435c:	f7ff ff88 	bl	4270 <chunk_set>
    4360:	2202      	movs	r2, #2
    4362:	4631      	mov	r1, r6
    4364:	e7e1      	b.n	432a <free_list_add+0x44>
    4366:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

0000436a <sys_heap_init>:
    436a:	f5b2 2f80 	cmp.w	r2, #262144	; 0x40000
    436e:	bf2c      	ite	cs
    4370:	2308      	movcs	r3, #8
    4372:	2304      	movcc	r3, #4
    4374:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    4378:	2600      	movs	r6, #0
    437a:	1ad2      	subs	r2, r2, r3
    437c:	188c      	adds	r4, r1, r2
    437e:	1dcd      	adds	r5, r1, #7
    4380:	f025 0507 	bic.w	r5, r5, #7
    4384:	f024 0407 	bic.w	r4, r4, #7
    4388:	1b64      	subs	r4, r4, r5
    438a:	08e4      	lsrs	r4, r4, #3
    438c:	6005      	str	r5, [r0, #0]
    438e:	4621      	mov	r1, r4
    4390:	4620      	mov	r0, r4
    4392:	60ac      	str	r4, [r5, #8]
    4394:	60ee      	str	r6, [r5, #12]
    4396:	f7ff ff98 	bl	42ca <bucket_idx.isra.0>
    439a:	1d42      	adds	r2, r0, #5
    439c:	0092      	lsls	r2, r2, #2
    439e:	3001      	adds	r0, #1
    43a0:	f102 0707 	add.w	r7, r2, #7
    43a4:	ea4f 07d7 	mov.w	r7, r7, lsr #3
    43a8:	4631      	mov	r1, r6
    43aa:	f1a2 0210 	sub.w	r2, r2, #16
    43ae:	f105 0010 	add.w	r0, r5, #16
    43b2:	bfb8      	it	lt
    43b4:	4632      	movlt	r2, r6
    43b6:	f000 fd42 	bl	4e3e <memset>
    43ba:	463a      	mov	r2, r7
    43bc:	4631      	mov	r1, r6
    43be:	4628      	mov	r0, r5
    43c0:	f7ff ff7f 	bl	42c2 <set_chunk_size>
    43c4:	4633      	mov	r3, r6
    43c6:	4632      	mov	r2, r6
    43c8:	4631      	mov	r1, r6
    43ca:	4628      	mov	r0, r5
    43cc:	f7ff ff50 	bl	4270 <chunk_set>
    43d0:	eba4 0807 	sub.w	r8, r4, r7
    43d4:	4628      	mov	r0, r5
    43d6:	4631      	mov	r1, r6
    43d8:	2201      	movs	r2, #1
    43da:	f7ff ff5a 	bl	4292 <set_chunk_used>
    43de:	4642      	mov	r2, r8
    43e0:	4639      	mov	r1, r7
    43e2:	f7ff ff6e 	bl	42c2 <set_chunk_size>
    43e6:	463b      	mov	r3, r7
    43e8:	4632      	mov	r2, r6
    43ea:	4639      	mov	r1, r7
    43ec:	4628      	mov	r0, r5
    43ee:	f7ff ff3f 	bl	4270 <chunk_set>
    43f2:	4621      	mov	r1, r4
    43f4:	4628      	mov	r0, r5
    43f6:	f7ff ff64 	bl	42c2 <set_chunk_size>
    43fa:	4643      	mov	r3, r8
    43fc:	4632      	mov	r2, r6
    43fe:	4621      	mov	r1, r4
    4400:	4628      	mov	r0, r5
    4402:	f7ff ff35 	bl	4270 <chunk_set>
    4406:	4621      	mov	r1, r4
    4408:	4628      	mov	r0, r5
    440a:	2201      	movs	r2, #1
    440c:	f7ff ff41 	bl	4292 <set_chunk_used>
    4410:	4639      	mov	r1, r7
    4412:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    4416:	f7ff bf66 	b.w	42e6 <free_list_add>

0000441a <arch_printk_char_out>:
    441a:	2000      	movs	r0, #0
    441c:	4770      	bx	lr

0000441e <printk>:
    441e:	b40f      	push	{r0, r1, r2, r3}
    4420:	b507      	push	{r0, r1, r2, lr}
    4422:	a904      	add	r1, sp, #16
    4424:	f851 0b04 	ldr.w	r0, [r1], #4
    4428:	9101      	str	r1, [sp, #4]
    442a:	f7fc f9af 	bl	78c <vprintk>
    442e:	b003      	add	sp, #12
    4430:	f85d eb04 	ldr.w	lr, [sp], #4
    4434:	b004      	add	sp, #16
    4436:	4770      	bx	lr

00004438 <process_recheck>:
    4438:	8b03      	ldrh	r3, [r0, #24]
    443a:	f013 0307 	ands.w	r3, r3, #7
    443e:	d105      	bne.n	444c <process_recheck+0x14>
    4440:	6803      	ldr	r3, [r0, #0]
    4442:	2b00      	cmp	r3, #0
    4444:	bf0c      	ite	eq
    4446:	2000      	moveq	r0, #0
    4448:	2003      	movne	r0, #3
    444a:	4770      	bx	lr
    444c:	2b02      	cmp	r3, #2
    444e:	d105      	bne.n	445c <process_recheck+0x24>
    4450:	8b40      	ldrh	r0, [r0, #26]
    4452:	fab0 f080 	clz	r0, r0
    4456:	0940      	lsrs	r0, r0, #5
    4458:	0080      	lsls	r0, r0, #2
    445a:	4770      	bx	lr
    445c:	2b01      	cmp	r3, #1
    445e:	d105      	bne.n	446c <process_recheck+0x34>
    4460:	6803      	ldr	r3, [r0, #0]
    4462:	2b00      	cmp	r3, #0
    4464:	bf0c      	ite	eq
    4466:	2000      	moveq	r0, #0
    4468:	2005      	movne	r0, #5
    446a:	4770      	bx	lr
    446c:	2000      	movs	r0, #0
    446e:	4770      	bx	lr

00004470 <validate_args>:
    4470:	b510      	push	{r4, lr}
    4472:	460c      	mov	r4, r1
    4474:	b100      	cbz	r0, 4478 <validate_args+0x8>
    4476:	b911      	cbnz	r1, 447e <validate_args+0xe>
    4478:	f06f 0015 	mvn.w	r0, #21
    447c:	bd10      	pop	{r4, pc}
    447e:	1d08      	adds	r0, r1, #4
    4480:	f000 f893 	bl	45aa <sys_notify_validate>
    4484:	2800      	cmp	r0, #0
    4486:	d1f9      	bne.n	447c <validate_args+0xc>
    4488:	68a3      	ldr	r3, [r4, #8]
    448a:	2b03      	cmp	r3, #3
    448c:	d9f6      	bls.n	447c <validate_args+0xc>
    448e:	e7f3      	b.n	4478 <validate_args+0x8>

00004490 <notify_one>:
    4490:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    4494:	460d      	mov	r5, r1
    4496:	4607      	mov	r7, r0
    4498:	4619      	mov	r1, r3
    449a:	1d28      	adds	r0, r5, #4
    449c:	4690      	mov	r8, r2
    449e:	461e      	mov	r6, r3
    44a0:	f000 f894 	bl	45cc <sys_notify_finalize>
    44a4:	4604      	mov	r4, r0
    44a6:	b138      	cbz	r0, 44b8 <notify_one+0x28>
    44a8:	4633      	mov	r3, r6
    44aa:	4642      	mov	r2, r8
    44ac:	4629      	mov	r1, r5
    44ae:	4638      	mov	r0, r7
    44b0:	46a4      	mov	ip, r4
    44b2:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    44b6:	4760      	bx	ip
    44b8:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

000044bc <transition_complete>:
    44bc:	b410      	push	{r4}
    44be:	f3ef 8211 	mrs	r2, BASEPRI
    44c2:	2420      	movs	r4, #32
    44c4:	f384 8812 	msr	BASEPRI_MAX, r4
    44c8:	f3bf 8f6f 	isb	sy
    44cc:	6141      	str	r1, [r0, #20]
    44ce:	bc10      	pop	{r4}
    44d0:	2101      	movs	r1, #1
    44d2:	f7fc b98d 	b.w	7f0 <process_event>

000044d6 <onoff_manager_init>:
    44d6:	b538      	push	{r3, r4, r5, lr}
    44d8:	460c      	mov	r4, r1
    44da:	4605      	mov	r5, r0
    44dc:	b158      	cbz	r0, 44f6 <onoff_manager_init+0x20>
    44de:	b151      	cbz	r1, 44f6 <onoff_manager_init+0x20>
    44e0:	680b      	ldr	r3, [r1, #0]
    44e2:	b143      	cbz	r3, 44f6 <onoff_manager_init+0x20>
    44e4:	684b      	ldr	r3, [r1, #4]
    44e6:	b133      	cbz	r3, 44f6 <onoff_manager_init+0x20>
    44e8:	221c      	movs	r2, #28
    44ea:	2100      	movs	r1, #0
    44ec:	f000 fca7 	bl	4e3e <memset>
    44f0:	2000      	movs	r0, #0
    44f2:	612c      	str	r4, [r5, #16]
    44f4:	bd38      	pop	{r3, r4, r5, pc}
    44f6:	f06f 0015 	mvn.w	r0, #21
    44fa:	e7fb      	b.n	44f4 <onoff_manager_init+0x1e>

000044fc <onoff_request>:
    44fc:	b570      	push	{r4, r5, r6, lr}
    44fe:	4605      	mov	r5, r0
    4500:	460e      	mov	r6, r1
    4502:	f7ff ffb5 	bl	4470 <validate_args>
    4506:	1e04      	subs	r4, r0, #0
    4508:	db14      	blt.n	4534 <onoff_request+0x38>
    450a:	f3ef 8211 	mrs	r2, BASEPRI
    450e:	2320      	movs	r3, #32
    4510:	f383 8812 	msr	BASEPRI_MAX, r3
    4514:	f3bf 8f6f 	isb	sy
    4518:	f64f 71ff 	movw	r1, #65535	; 0xffff
    451c:	8b6b      	ldrh	r3, [r5, #26]
    451e:	8b2c      	ldrh	r4, [r5, #24]
    4520:	428b      	cmp	r3, r1
    4522:	f004 0407 	and.w	r4, r4, #7
    4526:	d107      	bne.n	4538 <onoff_request+0x3c>
    4528:	f382 8811 	msr	BASEPRI, r2
    452c:	f3bf 8f6f 	isb	sy
    4530:	f06f 040a 	mvn.w	r4, #10
    4534:	4620      	mov	r0, r4
    4536:	bd70      	pop	{r4, r5, r6, pc}
    4538:	2c02      	cmp	r4, #2
    453a:	d10c      	bne.n	4556 <onoff_request+0x5a>
    453c:	3301      	adds	r3, #1
    453e:	836b      	strh	r3, [r5, #26]
    4540:	f382 8811 	msr	BASEPRI, r2
    4544:	f3bf 8f6f 	isb	sy
    4548:	2300      	movs	r3, #0
    454a:	4622      	mov	r2, r4
    454c:	4631      	mov	r1, r6
    454e:	4628      	mov	r0, r5
    4550:	f7ff ff9e 	bl	4490 <notify_one>
    4554:	e7ee      	b.n	4534 <onoff_request+0x38>
    4556:	2c06      	cmp	r4, #6
    4558:	d814      	bhi.n	4584 <onoff_request+0x88>
    455a:	e8df f004 	tbb	[pc, r4]
    455e:	1304      	.short	0x1304
    4560:	1a041313 	.word	0x1a041313
    4564:	04          	.byte	0x04
    4565:	00          	.byte	0x00
    4566:	2300      	movs	r3, #0
    4568:	6033      	str	r3, [r6, #0]
    456a:	686b      	ldr	r3, [r5, #4]
    456c:	b93b      	cbnz	r3, 457e <onoff_request+0x82>
    456e:	e9c5 6600 	strd	r6, r6, [r5]
    4572:	b9ac      	cbnz	r4, 45a0 <onoff_request+0xa4>
    4574:	2102      	movs	r1, #2
    4576:	4628      	mov	r0, r5
    4578:	f7fc f93a 	bl	7f0 <process_event>
    457c:	e7da      	b.n	4534 <onoff_request+0x38>
    457e:	601e      	str	r6, [r3, #0]
    4580:	606e      	str	r6, [r5, #4]
    4582:	e7f6      	b.n	4572 <onoff_request+0x76>
    4584:	f382 8811 	msr	BASEPRI, r2
    4588:	f3bf 8f6f 	isb	sy
    458c:	f06f 0404 	mvn.w	r4, #4
    4590:	e7d0      	b.n	4534 <onoff_request+0x38>
    4592:	f382 8811 	msr	BASEPRI, r2
    4596:	f3bf 8f6f 	isb	sy
    459a:	f06f 0485 	mvn.w	r4, #133	; 0x85
    459e:	e7c9      	b.n	4534 <onoff_request+0x38>
    45a0:	f382 8811 	msr	BASEPRI, r2
    45a4:	f3bf 8f6f 	isb	sy
    45a8:	e7c4      	b.n	4534 <onoff_request+0x38>

000045aa <sys_notify_validate>:
    45aa:	4603      	mov	r3, r0
    45ac:	b158      	cbz	r0, 45c6 <sys_notify_validate+0x1c>
    45ae:	6842      	ldr	r2, [r0, #4]
    45b0:	f002 0203 	and.w	r2, r2, #3
    45b4:	2a01      	cmp	r2, #1
    45b6:	d003      	beq.n	45c0 <sys_notify_validate+0x16>
    45b8:	2a03      	cmp	r2, #3
    45ba:	d104      	bne.n	45c6 <sys_notify_validate+0x1c>
    45bc:	6802      	ldr	r2, [r0, #0]
    45be:	b112      	cbz	r2, 45c6 <sys_notify_validate+0x1c>
    45c0:	2000      	movs	r0, #0
    45c2:	6098      	str	r0, [r3, #8]
    45c4:	4770      	bx	lr
    45c6:	f06f 0015 	mvn.w	r0, #21
    45ca:	4770      	bx	lr

000045cc <sys_notify_finalize>:
    45cc:	6842      	ldr	r2, [r0, #4]
    45ce:	4603      	mov	r3, r0
    45d0:	f002 0203 	and.w	r2, r2, #3
    45d4:	2a03      	cmp	r2, #3
    45d6:	f04f 0200 	mov.w	r2, #0
    45da:	6081      	str	r1, [r0, #8]
    45dc:	bf14      	ite	ne
    45de:	4610      	movne	r0, r2
    45e0:	6800      	ldreq	r0, [r0, #0]
    45e2:	605a      	str	r2, [r3, #4]
    45e4:	4770      	bx	lr

000045e6 <_ConfigAbsSyms>:
    45e6:	4770      	bx	lr

000045e8 <z_arm_fatal_error>:
    45e8:	2801      	cmp	r0, #1
    45ea:	d101      	bne.n	45f0 <z_arm_fatal_error+0x8>
    45ec:	f3ef 8305 	mrs	r3, IPSR
    45f0:	f7fe bd2c 	b.w	304c <z_fatal_error>

000045f4 <z_do_kernel_oops>:
    45f4:	4601      	mov	r1, r0
    45f6:	6800      	ldr	r0, [r0, #0]
    45f8:	f7ff bff6 	b.w	45e8 <z_arm_fatal_error>

000045fc <z_arm_nmi>:
    45fc:	b508      	push	{r3, lr}
    45fe:	f7fc fa0b 	bl	a18 <z_SysNmiOnReset>
    4602:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
    4606:	f7fc ba2b 	b.w	a60 <z_arm_exc_exit>

0000460a <z_irq_spurious>:
    460a:	2100      	movs	r1, #0
    460c:	2001      	movs	r0, #1
    460e:	f7ff bfeb 	b.w	45e8 <z_arm_fatal_error>

00004612 <configure_builtin_stack_guard>:
    4612:	6e03      	ldr	r3, [r0, #96]	; 0x60
    4614:	f383 880b 	msr	PSPLIM, r3
    4618:	4770      	bx	lr

0000461a <arch_irq_unlock_outlined>:
    461a:	b661      	cpsie	f
    461c:	b662      	cpsie	i
    461e:	f380 8811 	msr	BASEPRI, r0
    4622:	f3bf 8f6f 	isb	sy
    4626:	4770      	bx	lr

00004628 <arch_cpu_idle>:
    4628:	b508      	push	{r3, lr}
    462a:	b672      	cpsid	i
    462c:	2300      	movs	r3, #0
    462e:	f383 8811 	msr	BASEPRI, r3
    4632:	f3bf 8f6f 	isb	sy
    4636:	f7fc ff5b 	bl	14f0 <z_arm_on_enter_cpu_idle>
    463a:	b150      	cbz	r0, 4652 <arch_cpu_idle+0x2a>
    463c:	f3bf 8f4f 	dsb	sy
    4640:	bf30      	wfi
    4642:	bf00      	nop
    4644:	bf00      	nop
    4646:	bf00      	nop
    4648:	bf00      	nop
    464a:	bf00      	nop
    464c:	bf00      	nop
    464e:	bf00      	nop
    4650:	bf00      	nop
    4652:	b662      	cpsie	i
    4654:	f3bf 8f6f 	isb	sy
    4658:	bd08      	pop	{r3, pc}

0000465a <arch_cpu_atomic_idle>:
    465a:	b510      	push	{r4, lr}
    465c:	4604      	mov	r4, r0
    465e:	b672      	cpsid	i
    4660:	2300      	movs	r3, #0
    4662:	f383 8811 	msr	BASEPRI, r3
    4666:	f3bf 8f6f 	isb	sy
    466a:	f7fc ff41 	bl	14f0 <z_arm_on_enter_cpu_idle>
    466e:	b150      	cbz	r0, 4686 <arch_cpu_atomic_idle+0x2c>
    4670:	f3bf 8f4f 	dsb	sy
    4674:	bf20      	wfe
    4676:	bf00      	nop
    4678:	bf00      	nop
    467a:	bf00      	nop
    467c:	bf00      	nop
    467e:	bf00      	nop
    4680:	bf00      	nop
    4682:	bf00      	nop
    4684:	bf00      	nop
    4686:	f384 8811 	msr	BASEPRI, r4
    468a:	f3bf 8f6f 	isb	sy
    468e:	b662      	cpsie	i
    4690:	bd10      	pop	{r4, pc}

00004692 <arm_cmse_mpu_region_get>:
    4692:	e840 f300 	tt	r3, r0
    4696:	f413 3f80 	tst.w	r3, #65536	; 0x10000
    469a:	b2d8      	uxtb	r0, r3
    469c:	bf08      	it	eq
    469e:	f06f 0015 	mvneq.w	r0, #21
    46a2:	4770      	bx	lr

000046a4 <mpu_configure_region>:
    46a4:	b530      	push	{r4, r5, lr}
    46a6:	680c      	ldr	r4, [r1, #0]
    46a8:	684b      	ldr	r3, [r1, #4]
    46aa:	b085      	sub	sp, #20
    46ac:	890a      	ldrh	r2, [r1, #8]
    46ae:	894d      	ldrh	r5, [r1, #10]
    46b0:	9400      	str	r4, [sp, #0]
    46b2:	3b01      	subs	r3, #1
    46b4:	f024 041f 	bic.w	r4, r4, #31
    46b8:	4423      	add	r3, r4
    46ba:	f002 021f 	and.w	r2, r2, #31
    46be:	ea42 1245 	orr.w	r2, r2, r5, lsl #5
    46c2:	f023 031f 	bic.w	r3, r3, #31
    46c6:	4669      	mov	r1, sp
    46c8:	f88d 2008 	strb.w	r2, [sp, #8]
    46cc:	9303      	str	r3, [sp, #12]
    46ce:	f7fc fcad 	bl	102c <region_allocate_and_init>
    46d2:	b005      	add	sp, #20
    46d4:	bd30      	pop	{r4, r5, pc}

000046d6 <picolibc_put>:
    46d6:	b508      	push	{r3, lr}
    46d8:	f7fc fe68 	bl	13ac <z_impl_zephyr_fputc>
    46dc:	2000      	movs	r0, #0
    46de:	bd08      	pop	{r3, pc}

000046e0 <onoff_stop>:
    46e0:	460b      	mov	r3, r1
    46e2:	f04f 2250 	mov.w	r2, #1342197760	; 0x50005000
    46e6:	2101      	movs	r1, #1
    46e8:	f8c2 1614 	str.w	r1, [r2, #1556]	; 0x614
    46ec:	2100      	movs	r1, #0
    46ee:	4718      	bx	r3

000046f0 <get_status>:
    46f0:	220c      	movs	r2, #12
    46f2:	6903      	ldr	r3, [r0, #16]
    46f4:	b2c9      	uxtb	r1, r1
    46f6:	fb01 3302 	mla	r3, r1, r2, r3
    46fa:	6f98      	ldr	r0, [r3, #120]	; 0x78
    46fc:	f000 0007 	and.w	r0, r0, #7
    4700:	4770      	bx	lr

00004702 <stop>:
    4702:	b570      	push	{r4, r5, r6, lr}
    4704:	b2c9      	uxtb	r1, r1
    4706:	6903      	ldr	r3, [r0, #16]
    4708:	f3ef 8511 	mrs	r5, BASEPRI
    470c:	2420      	movs	r4, #32
    470e:	f384 8812 	msr	BASEPRI_MAX, r4
    4712:	f3bf 8f6f 	isb	sy
    4716:	260c      	movs	r6, #12
    4718:	fb06 3401 	mla	r4, r6, r1, r3
    471c:	6fa4      	ldr	r4, [r4, #120]	; 0x78
    471e:	f014 04c0 	ands.w	r4, r4, #192	; 0xc0
    4722:	d008      	beq.n	4736 <stop+0x34>
    4724:	42a2      	cmp	r2, r4
    4726:	d006      	beq.n	4736 <stop+0x34>
    4728:	f385 8811 	msr	BASEPRI, r5
    472c:	f3bf 8f6f 	isb	sy
    4730:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    4734:	bd70      	pop	{r4, r5, r6, pc}
    4736:	2201      	movs	r2, #1
    4738:	fb06 3301 	mla	r3, r6, r1, r3
    473c:	679a      	str	r2, [r3, #120]	; 0x78
    473e:	f385 8811 	msr	BASEPRI, r5
    4742:	f3bf 8f6f 	isb	sy
    4746:	6843      	ldr	r3, [r0, #4]
    4748:	eb03 03c1 	add.w	r3, r3, r1, lsl #3
    474c:	685b      	ldr	r3, [r3, #4]
    474e:	4798      	blx	r3
    4750:	2000      	movs	r0, #0
    4752:	e7ef      	b.n	4734 <stop+0x32>

00004754 <api_stop>:
    4754:	2280      	movs	r2, #128	; 0x80
    4756:	f7ff bfd4 	b.w	4702 <stop>

0000475a <async_start>:
    475a:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    475c:	9f06      	ldr	r7, [sp, #24]
    475e:	6904      	ldr	r4, [r0, #16]
    4760:	b2c9      	uxtb	r1, r1
    4762:	f3ef 8611 	mrs	r6, BASEPRI
    4766:	2520      	movs	r5, #32
    4768:	f385 8812 	msr	BASEPRI_MAX, r5
    476c:	f3bf 8f6f 	isb	sy
    4770:	250c      	movs	r5, #12
    4772:	fb05 4401 	mla	r4, r5, r1, r4
    4776:	6fa5      	ldr	r5, [r4, #120]	; 0x78
    4778:	f005 0c07 	and.w	ip, r5, #7
    477c:	f1bc 0f01 	cmp.w	ip, #1
    4780:	d10c      	bne.n	479c <async_start+0x42>
    4782:	67a7      	str	r7, [r4, #120]	; 0x78
    4784:	f386 8811 	msr	BASEPRI, r6
    4788:	f3bf 8f6f 	isb	sy
    478c:	e9c4 231c 	strd	r2, r3, [r4, #112]	; 0x70
    4790:	6843      	ldr	r3, [r0, #4]
    4792:	f853 3031 	ldr.w	r3, [r3, r1, lsl #3]
    4796:	4798      	blx	r3
    4798:	2000      	movs	r0, #0
    479a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    479c:	f005 05c0 	and.w	r5, r5, #192	; 0xc0
    47a0:	42af      	cmp	r7, r5
    47a2:	f386 8811 	msr	BASEPRI, r6
    47a6:	f3bf 8f6f 	isb	sy
    47aa:	bf0c      	ite	eq
    47ac:	f06f 0077 	mvneq.w	r0, #119	; 0x77
    47b0:	f04f 30ff 	movne.w	r0, #4294967295	; 0xffffffff
    47b4:	e7f1      	b.n	479a <async_start+0x40>

000047b6 <api_start>:
    47b6:	b513      	push	{r0, r1, r4, lr}
    47b8:	2480      	movs	r4, #128	; 0x80
    47ba:	9400      	str	r4, [sp, #0]
    47bc:	f7ff ffcd 	bl	475a <async_start>
    47c0:	b002      	add	sp, #8
    47c2:	bd10      	pop	{r4, pc}

000047c4 <onoff_started_callback>:
    47c4:	b410      	push	{r4}
    47c6:	241c      	movs	r4, #28
    47c8:	6900      	ldr	r0, [r0, #16]
    47ca:	b2cb      	uxtb	r3, r1
    47cc:	fb03 0004 	mla	r0, r3, r4, r0
    47d0:	2100      	movs	r1, #0
    47d2:	bc10      	pop	{r4}
    47d4:	4710      	bx	r2

000047d6 <hfclkaudio_start>:
    47d6:	2003      	movs	r0, #3
    47d8:	f7fd bf80 	b.w	26dc <nrfx_clock_start>

000047dc <hfclk192m_start>:
    47dc:	2002      	movs	r0, #2
    47de:	f7fd bf7d 	b.w	26dc <nrfx_clock_start>

000047e2 <lfclk_start>:
    47e2:	2000      	movs	r0, #0
    47e4:	f7fd bf7a 	b.w	26dc <nrfx_clock_start>

000047e8 <hfclkaudio_stop>:
    47e8:	2003      	movs	r0, #3
    47ea:	f000 b98b 	b.w	4b04 <nrfx_clock_stop>

000047ee <hfclk192m_stop>:
    47ee:	2002      	movs	r0, #2
    47f0:	f000 b988 	b.w	4b04 <nrfx_clock_stop>

000047f4 <lfclk_stop>:
    47f4:	2000      	movs	r0, #0
    47f6:	f000 b985 	b.w	4b04 <nrfx_clock_stop>

000047fa <blocking_start_callback>:
    47fa:	4610      	mov	r0, r2
    47fc:	f7fe bd64 	b.w	32c8 <z_impl_k_sem_give>

00004800 <gpio_nrfx_port_get_raw>:
    4800:	6843      	ldr	r3, [r0, #4]
    4802:	2000      	movs	r0, #0
    4804:	685b      	ldr	r3, [r3, #4]
    4806:	691b      	ldr	r3, [r3, #16]
    4808:	600b      	str	r3, [r1, #0]
    480a:	4770      	bx	lr

0000480c <gpio_nrfx_port_set_masked_raw>:
    480c:	6843      	ldr	r3, [r0, #4]
    480e:	ea02 0001 	and.w	r0, r2, r1
    4812:	685b      	ldr	r3, [r3, #4]
    4814:	ea21 0102 	bic.w	r1, r1, r2
    4818:	6098      	str	r0, [r3, #8]
    481a:	2000      	movs	r0, #0
    481c:	60d9      	str	r1, [r3, #12]
    481e:	4770      	bx	lr

00004820 <gpio_nrfx_port_set_bits_raw>:
    4820:	6843      	ldr	r3, [r0, #4]
    4822:	2000      	movs	r0, #0
    4824:	685b      	ldr	r3, [r3, #4]
    4826:	6099      	str	r1, [r3, #8]
    4828:	4770      	bx	lr

0000482a <gpio_nrfx_port_clear_bits_raw>:
    482a:	6843      	ldr	r3, [r0, #4]
    482c:	2000      	movs	r0, #0
    482e:	685b      	ldr	r3, [r3, #4]
    4830:	60d9      	str	r1, [r3, #12]
    4832:	4770      	bx	lr

00004834 <gpio_nrfx_port_toggle_bits>:
    4834:	6843      	ldr	r3, [r0, #4]
    4836:	685a      	ldr	r2, [r3, #4]
    4838:	6853      	ldr	r3, [r2, #4]
    483a:	ea21 0003 	bic.w	r0, r1, r3
    483e:	400b      	ands	r3, r1
    4840:	6090      	str	r0, [r2, #8]
    4842:	2000      	movs	r0, #0
    4844:	60d3      	str	r3, [r2, #12]
    4846:	4770      	bx	lr

00004848 <gpio_nrfx_manage_callback>:
    4848:	b510      	push	{r4, lr}
    484a:	6903      	ldr	r3, [r0, #16]
    484c:	6858      	ldr	r0, [r3, #4]
    484e:	b1f8      	cbz	r0, 4890 <gpio_nrfx_manage_callback+0x48>
    4850:	4288      	cmp	r0, r1
    4852:	d119      	bne.n	4888 <gpio_nrfx_manage_callback+0x40>
    4854:	689c      	ldr	r4, [r3, #8]
    4856:	6808      	ldr	r0, [r1, #0]
    4858:	42a1      	cmp	r1, r4
    485a:	6058      	str	r0, [r3, #4]
    485c:	d100      	bne.n	4860 <gpio_nrfx_manage_callback+0x18>
    485e:	6098      	str	r0, [r3, #8]
    4860:	2000      	movs	r0, #0
    4862:	6008      	str	r0, [r1, #0]
    4864:	b12a      	cbz	r2, 4872 <gpio_nrfx_manage_callback+0x2a>
    4866:	685a      	ldr	r2, [r3, #4]
    4868:	600a      	str	r2, [r1, #0]
    486a:	689a      	ldr	r2, [r3, #8]
    486c:	6059      	str	r1, [r3, #4]
    486e:	b902      	cbnz	r2, 4872 <gpio_nrfx_manage_callback+0x2a>
    4870:	6099      	str	r1, [r3, #8]
    4872:	2000      	movs	r0, #0
    4874:	e010      	b.n	4898 <gpio_nrfx_manage_callback+0x50>
    4876:	4281      	cmp	r1, r0
    4878:	d106      	bne.n	4888 <gpio_nrfx_manage_callback+0x40>
    487a:	6808      	ldr	r0, [r1, #0]
    487c:	6020      	str	r0, [r4, #0]
    487e:	6898      	ldr	r0, [r3, #8]
    4880:	4281      	cmp	r1, r0
    4882:	d1ed      	bne.n	4860 <gpio_nrfx_manage_callback+0x18>
    4884:	609c      	str	r4, [r3, #8]
    4886:	e7eb      	b.n	4860 <gpio_nrfx_manage_callback+0x18>
    4888:	4604      	mov	r4, r0
    488a:	6800      	ldr	r0, [r0, #0]
    488c:	2800      	cmp	r0, #0
    488e:	d1f2      	bne.n	4876 <gpio_nrfx_manage_callback+0x2e>
    4890:	2a00      	cmp	r2, #0
    4892:	d1e8      	bne.n	4866 <gpio_nrfx_manage_callback+0x1e>
    4894:	f06f 0015 	mvn.w	r0, #21
    4898:	bd10      	pop	{r4, pc}

0000489a <pinctrl_lookup_state>:
    489a:	b530      	push	{r4, r5, lr}
    489c:	6843      	ldr	r3, [r0, #4]
    489e:	6013      	str	r3, [r2, #0]
    48a0:	7a05      	ldrb	r5, [r0, #8]
    48a2:	6844      	ldr	r4, [r0, #4]
    48a4:	eb04 04c5 	add.w	r4, r4, r5, lsl #3
    48a8:	42a3      	cmp	r3, r4
    48aa:	d302      	bcc.n	48b2 <pinctrl_lookup_state+0x18>
    48ac:	f06f 0001 	mvn.w	r0, #1
    48b0:	bd30      	pop	{r4, r5, pc}
    48b2:	795c      	ldrb	r4, [r3, #5]
    48b4:	428c      	cmp	r4, r1
    48b6:	d001      	beq.n	48bc <pinctrl_lookup_state+0x22>
    48b8:	3308      	adds	r3, #8
    48ba:	e7f0      	b.n	489e <pinctrl_lookup_state+0x4>
    48bc:	2000      	movs	r0, #0
    48be:	e7f7      	b.n	48b0 <pinctrl_lookup_state+0x16>

000048c0 <uarte_nrfx_err_check>:
    48c0:	6843      	ldr	r3, [r0, #4]
    48c2:	681b      	ldr	r3, [r3, #0]
    48c4:	f8d3 0480 	ldr.w	r0, [r3, #1152]	; 0x480
    48c8:	f8c3 0480 	str.w	r0, [r3, #1152]	; 0x480
    48cc:	4770      	bx	lr

000048ce <uarte_nrfx_poll_in>:
    48ce:	6842      	ldr	r2, [r0, #4]
    48d0:	6813      	ldr	r3, [r2, #0]
    48d2:	f8d3 0110 	ldr.w	r0, [r3, #272]	; 0x110
    48d6:	b150      	cbz	r0, 48ee <uarte_nrfx_poll_in+0x20>
    48d8:	2000      	movs	r0, #0
    48da:	6a12      	ldr	r2, [r2, #32]
    48dc:	7812      	ldrb	r2, [r2, #0]
    48de:	700a      	strb	r2, [r1, #0]
    48e0:	f8c3 0110 	str.w	r0, [r3, #272]	; 0x110
    48e4:	f8d3 2110 	ldr.w	r2, [r3, #272]	; 0x110
    48e8:	2201      	movs	r2, #1
    48ea:	601a      	str	r2, [r3, #0]
    48ec:	4770      	bx	lr
    48ee:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    48f2:	4770      	bx	lr

000048f4 <is_tx_ready.isra.0>:
    48f4:	6802      	ldr	r2, [r0, #0]
    48f6:	4603      	mov	r3, r0
    48f8:	f8d2 0158 	ldr.w	r0, [r2, #344]	; 0x158
    48fc:	b940      	cbnz	r0, 4910 <is_tx_ready.isra.0+0x1c>
    48fe:	685b      	ldr	r3, [r3, #4]
    4900:	07db      	lsls	r3, r3, #31
    4902:	d406      	bmi.n	4912 <is_tx_ready.isra.0+0x1e>
    4904:	f8d2 0120 	ldr.w	r0, [r2, #288]	; 0x120
    4908:	3800      	subs	r0, #0
    490a:	bf18      	it	ne
    490c:	2001      	movne	r0, #1
    490e:	4770      	bx	lr
    4910:	2001      	movs	r0, #1
    4912:	4770      	bx	lr

00004914 <uarte_nrfx_isr_int>:
    4914:	6843      	ldr	r3, [r0, #4]
    4916:	681b      	ldr	r3, [r3, #0]
    4918:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    491c:	05d2      	lsls	r2, r2, #23
    491e:	d517      	bpl.n	4950 <uarte_nrfx_isr_int+0x3c>
    4920:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    4924:	b1a2      	cbz	r2, 4950 <uarte_nrfx_isr_int+0x3c>
    4926:	f3ef 8211 	mrs	r2, BASEPRI
    492a:	2120      	movs	r1, #32
    492c:	f381 8812 	msr	BASEPRI_MAX, r1
    4930:	f3bf 8f6f 	isb	sy
    4934:	f8d3 1120 	ldr.w	r1, [r3, #288]	; 0x120
    4938:	b131      	cbz	r1, 4948 <uarte_nrfx_isr_int+0x34>
    493a:	2100      	movs	r1, #0
    493c:	f8c3 1120 	str.w	r1, [r3, #288]	; 0x120
    4940:	f8d3 1120 	ldr.w	r1, [r3, #288]	; 0x120
    4944:	2101      	movs	r1, #1
    4946:	60d9      	str	r1, [r3, #12]
    4948:	f382 8811 	msr	BASEPRI, r2
    494c:	f3bf 8f6f 	isb	sy
    4950:	f8d3 3158 	ldr.w	r3, [r3, #344]	; 0x158
    4954:	4770      	bx	lr

00004956 <event_clear>:
    4956:	2200      	movs	r2, #0
    4958:	f100 0350 	add.w	r3, r0, #80	; 0x50
    495c:	009b      	lsls	r3, r3, #2
    495e:	b29b      	uxth	r3, r3
    4960:	f103 2350 	add.w	r3, r3, #1342197760	; 0x50005000
    4964:	f503 3380 	add.w	r3, r3, #65536	; 0x10000
    4968:	601a      	str	r2, [r3, #0]
    496a:	681b      	ldr	r3, [r3, #0]
    496c:	4770      	bx	lr

0000496e <sys_clock_cycle_get_32>:
    496e:	b508      	push	{r3, lr}
    4970:	f7fd fbba 	bl	20e8 <z_nrf_rtc_timer_read>
    4974:	bd08      	pop	{r3, pc}

00004976 <nrfx_isr>:
    4976:	4700      	bx	r0

00004978 <nrfx_busy_wait>:
    4978:	f000 b946 	b.w	4c08 <z_impl_k_busy_wait>

0000497c <nrfx_gppi_event_endpoint_setup>:
    497c:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    4980:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    4984:	4770      	bx	lr

00004986 <nrfx_gppi_task_endpoint_setup>:
    4986:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    498a:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    498e:	4770      	bx	lr

00004990 <nrfx_gppi_channel_endpoints_setup>:
    4990:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    4994:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    4998:	f8c2 0080 	str.w	r0, [r2, #128]	; 0x80
    499c:	4770      	bx	lr

0000499e <nrfx_gppi_channel_alloc>:
    499e:	f7fd bf5d 	b.w	285c <nrfx_dppi_channel_alloc>

000049a2 <clock_stop>:
    49a2:	b573      	push	{r0, r1, r4, r5, r6, lr}
    49a4:	2803      	cmp	r0, #3
    49a6:	d85d      	bhi.n	4a64 <clock_stop+0xc2>
    49a8:	e8df f000 	tbb	[pc, r0]
    49ac:	34261802 	.word	0x34261802
    49b0:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    49b4:	2202      	movs	r2, #2
    49b6:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    49ba:	2201      	movs	r2, #1
    49bc:	60da      	str	r2, [r3, #12]
    49be:	2200      	movs	r2, #0
    49c0:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    49c4:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    49c8:	2400      	movs	r4, #0
    49ca:	2301      	movs	r3, #1
    49cc:	f88d 3007 	strb.w	r3, [sp, #7]
    49d0:	2803      	cmp	r0, #3
    49d2:	d847      	bhi.n	4a64 <clock_stop+0xc2>
    49d4:	e8df f000 	tbb	[pc, r0]
    49d8:	8265482c 	.word	0x8265482c
    49dc:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    49e0:	2201      	movs	r2, #1
    49e2:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    49e6:	605a      	str	r2, [r3, #4]
    49e8:	2200      	movs	r2, #0
    49ea:	f8c3 2100 	str.w	r2, [r3, #256]	; 0x100
    49ee:	f8d3 3100 	ldr.w	r3, [r3, #256]	; 0x100
    49f2:	f10d 0407 	add.w	r4, sp, #7
    49f6:	e7e8      	b.n	49ca <clock_stop+0x28>
    49f8:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    49fc:	f44f 7200 	mov.w	r2, #512	; 0x200
    4a00:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    4a04:	2201      	movs	r2, #1
    4a06:	625a      	str	r2, [r3, #36]	; 0x24
    4a08:	2200      	movs	r2, #0
    4a0a:	f8c3 2124 	str.w	r2, [r3, #292]	; 0x124
    4a0e:	f8d3 3124 	ldr.w	r3, [r3, #292]	; 0x124
    4a12:	e7d9      	b.n	49c8 <clock_stop+0x26>
    4a14:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    4a18:	f44f 7280 	mov.w	r2, #256	; 0x100
    4a1c:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    4a20:	2201      	movs	r2, #1
    4a22:	61da      	str	r2, [r3, #28]
    4a24:	2200      	movs	r2, #0
    4a26:	f8c3 2120 	str.w	r2, [r3, #288]	; 0x120
    4a2a:	f8d3 3120 	ldr.w	r3, [r3, #288]	; 0x120
    4a2e:	e7cb      	b.n	49c8 <clock_stop+0x26>
    4a30:	f242 7510 	movw	r5, #10000	; 0x2710
    4a34:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    4a38:	f8d6 3418 	ldr.w	r3, [r6, #1048]	; 0x418
    4a3c:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    4a40:	b934      	cbnz	r4, 4a50 <clock_stop+0xae>
    4a42:	b17b      	cbz	r3, 4a64 <clock_stop+0xc2>
    4a44:	2001      	movs	r0, #1
    4a46:	f7ff ff97 	bl	4978 <nrfx_busy_wait>
    4a4a:	3d01      	subs	r5, #1
    4a4c:	d1f4      	bne.n	4a38 <clock_stop+0x96>
    4a4e:	e009      	b.n	4a64 <clock_stop+0xc2>
    4a50:	f8d6 2418 	ldr.w	r2, [r6, #1048]	; 0x418
    4a54:	f002 0203 	and.w	r2, r2, #3
    4a58:	7022      	strb	r2, [r4, #0]
    4a5a:	b11b      	cbz	r3, 4a64 <clock_stop+0xc2>
    4a5c:	f89d 0007 	ldrb.w	r0, [sp, #7]
    4a60:	2801      	cmp	r0, #1
    4a62:	d0f0      	beq.n	4a46 <clock_stop+0xa4>
    4a64:	b002      	add	sp, #8
    4a66:	bd70      	pop	{r4, r5, r6, pc}
    4a68:	f242 7510 	movw	r5, #10000	; 0x2710
    4a6c:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    4a70:	f8d6 340c 	ldr.w	r3, [r6, #1036]	; 0x40c
    4a74:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    4a78:	b93c      	cbnz	r4, 4a8a <clock_stop+0xe8>
    4a7a:	2b00      	cmp	r3, #0
    4a7c:	d0f2      	beq.n	4a64 <clock_stop+0xc2>
    4a7e:	2001      	movs	r0, #1
    4a80:	f7ff ff7a 	bl	4978 <nrfx_busy_wait>
    4a84:	3d01      	subs	r5, #1
    4a86:	d1f3      	bne.n	4a70 <clock_stop+0xce>
    4a88:	e7ec      	b.n	4a64 <clock_stop+0xc2>
    4a8a:	f8d6 240c 	ldr.w	r2, [r6, #1036]	; 0x40c
    4a8e:	f002 0201 	and.w	r2, r2, #1
    4a92:	7022      	strb	r2, [r4, #0]
    4a94:	2b00      	cmp	r3, #0
    4a96:	d0e5      	beq.n	4a64 <clock_stop+0xc2>
    4a98:	f89d 0007 	ldrb.w	r0, [sp, #7]
    4a9c:	2801      	cmp	r0, #1
    4a9e:	d0ef      	beq.n	4a80 <clock_stop+0xde>
    4aa0:	e7e0      	b.n	4a64 <clock_stop+0xc2>
    4aa2:	f242 7510 	movw	r5, #10000	; 0x2710
    4aa6:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    4aaa:	f8d6 345c 	ldr.w	r3, [r6, #1116]	; 0x45c
    4aae:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    4ab2:	b93c      	cbnz	r4, 4ac4 <clock_stop+0x122>
    4ab4:	2b00      	cmp	r3, #0
    4ab6:	d0d5      	beq.n	4a64 <clock_stop+0xc2>
    4ab8:	2001      	movs	r0, #1
    4aba:	f7ff ff5d 	bl	4978 <nrfx_busy_wait>
    4abe:	3d01      	subs	r5, #1
    4ac0:	d1f3      	bne.n	4aaa <clock_stop+0x108>
    4ac2:	e7cf      	b.n	4a64 <clock_stop+0xc2>
    4ac4:	f8d6 245c 	ldr.w	r2, [r6, #1116]	; 0x45c
    4ac8:	f002 0201 	and.w	r2, r2, #1
    4acc:	7022      	strb	r2, [r4, #0]
    4ace:	2b00      	cmp	r3, #0
    4ad0:	d0c8      	beq.n	4a64 <clock_stop+0xc2>
    4ad2:	f89d 0007 	ldrb.w	r0, [sp, #7]
    4ad6:	2801      	cmp	r0, #1
    4ad8:	d0ef      	beq.n	4aba <clock_stop+0x118>
    4ada:	e7c3      	b.n	4a64 <clock_stop+0xc2>
    4adc:	f242 7510 	movw	r5, #10000	; 0x2710
    4ae0:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    4ae4:	f8d6 3454 	ldr.w	r3, [r6, #1108]	; 0x454
    4ae8:	03db      	lsls	r3, r3, #15
    4aea:	d5bb      	bpl.n	4a64 <clock_stop+0xc2>
    4aec:	b92c      	cbnz	r4, 4afa <clock_stop+0x158>
    4aee:	2001      	movs	r0, #1
    4af0:	f7ff ff42 	bl	4978 <nrfx_busy_wait>
    4af4:	3d01      	subs	r5, #1
    4af6:	d1f5      	bne.n	4ae4 <clock_stop+0x142>
    4af8:	e7b4      	b.n	4a64 <clock_stop+0xc2>
    4afa:	f89d 0007 	ldrb.w	r0, [sp, #7]
    4afe:	2801      	cmp	r0, #1
    4b00:	d0f6      	beq.n	4af0 <clock_stop+0x14e>
    4b02:	e7af      	b.n	4a64 <clock_stop+0xc2>

00004b04 <nrfx_clock_stop>:
    4b04:	f7ff bf4d 	b.w	49a2 <clock_stop>

00004b08 <nrf_gpio_reconfigure>:
    4b08:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    4b0a:	4616      	mov	r6, r2
    4b0c:	e9dd 4708 	ldrd	r4, r7, [sp, #32]
    4b10:	9001      	str	r0, [sp, #4]
    4b12:	a801      	add	r0, sp, #4
    4b14:	461d      	mov	r5, r3
    4b16:	f7fd fea7 	bl	2868 <nrf_gpio_pin_port_decode>
    4b1a:	9b01      	ldr	r3, [sp, #4]
    4b1c:	f1b6 0c00 	subs.w	ip, r6, #0
    4b20:	bf18      	it	ne
    4b22:	f04f 0c01 	movne.w	ip, #1
    4b26:	eb00 0083 	add.w	r0, r0, r3, lsl #2
    4b2a:	1e0b      	subs	r3, r1, #0
    4b2c:	bf18      	it	ne
    4b2e:	2301      	movne	r3, #1
    4b30:	2d00      	cmp	r5, #0
    4b32:	ea43 034c 	orr.w	r3, r3, ip, lsl #1
    4b36:	bf14      	ite	ne
    4b38:	f04f 0c0c 	movne.w	ip, #12
    4b3c:	f04f 0c00 	moveq.w	ip, #0
    4b40:	2c00      	cmp	r4, #0
    4b42:	ea43 030c 	orr.w	r3, r3, ip
    4b46:	bf14      	ite	ne
    4b48:	f44f 6c70 	movne.w	ip, #3840	; 0xf00
    4b4c:	f04f 0c00 	moveq.w	ip, #0
    4b50:	2f00      	cmp	r7, #0
    4b52:	ea43 030c 	orr.w	r3, r3, ip
    4b56:	bf14      	ite	ne
    4b58:	f44f 3c40 	movne.w	ip, #196608	; 0x30000
    4b5c:	f04f 0c00 	moveq.w	ip, #0
    4b60:	f8d0 2200 	ldr.w	r2, [r0, #512]	; 0x200
    4b64:	ea43 030c 	orr.w	r3, r3, ip
    4b68:	ea22 0303 	bic.w	r3, r2, r3
    4b6c:	b101      	cbz	r1, 4b70 <nrf_gpio_reconfigure+0x68>
    4b6e:	7809      	ldrb	r1, [r1, #0]
    4b70:	b10e      	cbz	r6, 4b76 <nrf_gpio_reconfigure+0x6e>
    4b72:	7836      	ldrb	r6, [r6, #0]
    4b74:	0076      	lsls	r6, r6, #1
    4b76:	4319      	orrs	r1, r3
    4b78:	b10d      	cbz	r5, 4b7e <nrf_gpio_reconfigure+0x76>
    4b7a:	782d      	ldrb	r5, [r5, #0]
    4b7c:	00ad      	lsls	r5, r5, #2
    4b7e:	4331      	orrs	r1, r6
    4b80:	b10c      	cbz	r4, 4b86 <nrf_gpio_reconfigure+0x7e>
    4b82:	7824      	ldrb	r4, [r4, #0]
    4b84:	0224      	lsls	r4, r4, #8
    4b86:	4329      	orrs	r1, r5
    4b88:	b10f      	cbz	r7, 4b8e <nrf_gpio_reconfigure+0x86>
    4b8a:	783f      	ldrb	r7, [r7, #0]
    4b8c:	043f      	lsls	r7, r7, #16
    4b8e:	430c      	orrs	r4, r1
    4b90:	433c      	orrs	r4, r7
    4b92:	f8c0 4200 	str.w	r4, [r0, #512]	; 0x200
    4b96:	b003      	add	sp, #12
    4b98:	bdf0      	pop	{r4, r5, r6, r7, pc}

00004b9a <nrf_gpio_cfg_sense_set>:
    4b9a:	b51f      	push	{r0, r1, r2, r3, r4, lr}
    4b9c:	f10d 030f 	add.w	r3, sp, #15
    4ba0:	9301      	str	r3, [sp, #4]
    4ba2:	2300      	movs	r3, #0
    4ba4:	f88d 100f 	strb.w	r1, [sp, #15]
    4ba8:	461a      	mov	r2, r3
    4baa:	4619      	mov	r1, r3
    4bac:	9300      	str	r3, [sp, #0]
    4bae:	f7ff ffab 	bl	4b08 <nrf_gpio_reconfigure>
    4bb2:	b005      	add	sp, #20
    4bb4:	f85d fb04 	ldr.w	pc, [sp], #4

00004bb8 <pin_trigger_disable>:
    4bb8:	b538      	push	{r3, r4, r5, lr}
    4bba:	4605      	mov	r5, r0
    4bbc:	4608      	mov	r0, r1
    4bbe:	460c      	mov	r4, r1
    4bc0:	f7fd fea6 	bl	2910 <pin_in_use_by_te.constprop.0>
    4bc4:	b1b0      	cbz	r0, 4bf4 <pin_trigger_disable+0x3c>
    4bc6:	4608      	mov	r0, r1
    4bc8:	f7fd fe96 	bl	28f8 <pin_is_output.constprop.0>
    4bcc:	b990      	cbnz	r0, 4bf4 <pin_trigger_disable+0x3c>
    4bce:	4608      	mov	r0, r1
    4bd0:	f7fd fe86 	bl	28e0 <pin_te_get.constprop.0>
    4bd4:	2301      	movs	r3, #1
    4bd6:	682a      	ldr	r2, [r5, #0]
    4bd8:	4083      	lsls	r3, r0
    4bda:	f8c2 3308 	str.w	r3, [r2, #776]	; 0x308
    4bde:	682a      	ldr	r2, [r5, #0]
    4be0:	b203      	sxth	r3, r0
    4be2:	eb02 0383 	add.w	r3, r2, r3, lsl #2
    4be6:	f8d3 2510 	ldr.w	r2, [r3, #1296]	; 0x510
    4bea:	f022 0203 	bic.w	r2, r2, #3
    4bee:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    4bf2:	bd38      	pop	{r3, r4, r5, pc}
    4bf4:	4620      	mov	r0, r4
    4bf6:	e8bd 4038 	ldmia.w	sp!, {r3, r4, r5, lr}
    4bfa:	2100      	movs	r1, #0
    4bfc:	f7ff bfcd 	b.w	4b9a <nrf_gpio_cfg_sense_set>

00004c00 <nrfx_gpiote_pin_uninit>:
    4c00:	f7fd bf0a 	b.w	2a18 <pin_uninit>

00004c04 <nrfx_gpiote_trigger_disable>:
    4c04:	f7ff bfd8 	b.w	4bb8 <pin_trigger_disable>

00004c08 <z_impl_k_busy_wait>:
    4c08:	b108      	cbz	r0, 4c0e <z_impl_k_busy_wait+0x6>
    4c0a:	f7fc bca3 	b.w	1554 <arch_busy_wait>
    4c0e:	4770      	bx	lr

00004c10 <z_device_state_init>:
    4c10:	4770      	bx	lr

00004c12 <z_impl_device_is_ready>:
    4c12:	b140      	cbz	r0, 4c26 <z_impl_device_is_ready+0x14>
    4c14:	68c3      	ldr	r3, [r0, #12]
    4c16:	7858      	ldrb	r0, [r3, #1]
    4c18:	f010 0001 	ands.w	r0, r0, #1
    4c1c:	bf1e      	ittt	ne
    4c1e:	7818      	ldrbne	r0, [r3, #0]
    4c20:	fab0 f080 	clzne	r0, r0
    4c24:	0940      	lsrne	r0, r0, #5
    4c26:	4770      	bx	lr

00004c28 <arch_system_halt>:
    4c28:	f3ef 8311 	mrs	r3, BASEPRI
    4c2c:	2320      	movs	r3, #32
    4c2e:	f383 8812 	msr	BASEPRI_MAX, r3
    4c32:	f3bf 8f6f 	isb	sy
    4c36:	e7fe      	b.n	4c36 <arch_system_halt+0xe>

00004c38 <k_sys_fatal_error_handler>:
    4c38:	b508      	push	{r3, lr}
    4c3a:	f7ff fff5 	bl	4c28 <arch_system_halt>

00004c3e <do_device_init>:
    4c3e:	b510      	push	{r4, lr}
    4c40:	e9d0 3400 	ldrd	r3, r4, [r0]
    4c44:	b933      	cbnz	r3, 4c54 <do_device_init+0x16>
    4c46:	2000      	movs	r0, #0
    4c48:	68e2      	ldr	r2, [r4, #12]
    4c4a:	7853      	ldrb	r3, [r2, #1]
    4c4c:	f043 0301 	orr.w	r3, r3, #1
    4c50:	7053      	strb	r3, [r2, #1]
    4c52:	bd10      	pop	{r4, pc}
    4c54:	4620      	mov	r0, r4
    4c56:	4798      	blx	r3
    4c58:	2800      	cmp	r0, #0
    4c5a:	d0f4      	beq.n	4c46 <do_device_init+0x8>
    4c5c:	2800      	cmp	r0, #0
    4c5e:	bfb8      	it	lt
    4c60:	4240      	neglt	r0, r0
    4c62:	28ff      	cmp	r0, #255	; 0xff
    4c64:	bfa8      	it	ge
    4c66:	20ff      	movge	r0, #255	; 0xff
    4c68:	68e3      	ldr	r3, [r4, #12]
    4c6a:	7018      	strb	r0, [r3, #0]
    4c6c:	e7ec      	b.n	4c48 <do_device_init+0xa>

00004c6e <z_early_memset>:
    4c6e:	f000 b8e6 	b.w	4e3e <memset>

00004c72 <z_early_memcpy>:
    4c72:	f000 b8d7 	b.w	4e24 <memcpy>

00004c76 <z_init_static>:
    4c76:	4770      	bx	lr

00004c78 <idle>:
    4c78:	2420      	movs	r4, #32
    4c7a:	b508      	push	{r3, lr}
    4c7c:	f3ef 8311 	mrs	r3, BASEPRI
    4c80:	f384 8812 	msr	BASEPRI_MAX, r4
    4c84:	f3bf 8f6f 	isb	sy
    4c88:	f7ff fcce 	bl	4628 <arch_cpu_idle>
    4c8c:	e7f6      	b.n	4c7c <idle+0x4>

00004c8e <k_is_in_isr>:
    4c8e:	f3ef 8005 	mrs	r0, IPSR
    4c92:	3800      	subs	r0, #0
    4c94:	bf18      	it	ne
    4c96:	2001      	movne	r0, #1
    4c98:	4770      	bx	lr

00004c9a <z_impl_k_thread_start>:
    4c9a:	f7fe bd2b 	b.w	36f4 <z_sched_start>

00004c9e <sys_dlist_remove>:
    4c9e:	e9d0 3200 	ldrd	r3, r2, [r0]
    4ca2:	6013      	str	r3, [r2, #0]
    4ca4:	605a      	str	r2, [r3, #4]
    4ca6:	2300      	movs	r3, #0
    4ca8:	e9c0 3300 	strd	r3, r3, [r0]
    4cac:	4770      	bx	lr

00004cae <unpend_thread_no_timeout>:
    4cae:	b508      	push	{r3, lr}
    4cb0:	f7ff fff5 	bl	4c9e <sys_dlist_remove>
    4cb4:	7b43      	ldrb	r3, [r0, #13]
    4cb6:	f023 0302 	bic.w	r3, r3, #2
    4cba:	7343      	strb	r3, [r0, #13]
    4cbc:	2300      	movs	r3, #0
    4cbe:	6083      	str	r3, [r0, #8]
    4cc0:	bd08      	pop	{r3, pc}

00004cc2 <add_to_waitq_locked>:
    4cc2:	b538      	push	{r3, r4, r5, lr}
    4cc4:	4604      	mov	r4, r0
    4cc6:	460d      	mov	r5, r1
    4cc8:	f7fe fb96 	bl	33f8 <unready_thread>
    4ccc:	7b63      	ldrb	r3, [r4, #13]
    4cce:	f043 0302 	orr.w	r3, r3, #2
    4cd2:	7363      	strb	r3, [r4, #13]
    4cd4:	b1e5      	cbz	r5, 4d10 <add_to_waitq_locked+0x4e>
    4cd6:	60a5      	str	r5, [r4, #8]
    4cd8:	682b      	ldr	r3, [r5, #0]
    4cda:	429d      	cmp	r5, r3
    4cdc:	d109      	bne.n	4cf2 <add_to_waitq_locked+0x30>
    4cde:	686b      	ldr	r3, [r5, #4]
    4ce0:	e9c4 5300 	strd	r5, r3, [r4]
    4ce4:	601c      	str	r4, [r3, #0]
    4ce6:	606c      	str	r4, [r5, #4]
    4ce8:	e012      	b.n	4d10 <add_to_waitq_locked+0x4e>
    4cea:	686a      	ldr	r2, [r5, #4]
    4cec:	429a      	cmp	r2, r3
    4cee:	d0f6      	beq.n	4cde <add_to_waitq_locked+0x1c>
    4cf0:	681b      	ldr	r3, [r3, #0]
    4cf2:	2b00      	cmp	r3, #0
    4cf4:	d0f3      	beq.n	4cde <add_to_waitq_locked+0x1c>
    4cf6:	f994 200e 	ldrsb.w	r2, [r4, #14]
    4cfa:	f993 100e 	ldrsb.w	r1, [r3, #14]
    4cfe:	428a      	cmp	r2, r1
    4d00:	d0f3      	beq.n	4cea <add_to_waitq_locked+0x28>
    4d02:	4291      	cmp	r1, r2
    4d04:	ddf1      	ble.n	4cea <add_to_waitq_locked+0x28>
    4d06:	685a      	ldr	r2, [r3, #4]
    4d08:	e9c4 3200 	strd	r3, r2, [r4]
    4d0c:	6014      	str	r4, [r2, #0]
    4d0e:	605c      	str	r4, [r3, #4]
    4d10:	bd38      	pop	{r3, r4, r5, pc}

00004d12 <z_ready_thread>:
    4d12:	b510      	push	{r4, lr}
    4d14:	f3ef 8411 	mrs	r4, BASEPRI
    4d18:	2320      	movs	r3, #32
    4d1a:	f383 8812 	msr	BASEPRI_MAX, r3
    4d1e:	f3bf 8f6f 	isb	sy
    4d22:	f7fe fb93 	bl	344c <ready_thread>
    4d26:	f384 8811 	msr	BASEPRI, r4
    4d2a:	f3bf 8f6f 	isb	sy
    4d2e:	bd10      	pop	{r4, pc}

00004d30 <z_impl_k_thread_suspend>:
    4d30:	b510      	push	{r4, lr}
    4d32:	4604      	mov	r4, r0
    4d34:	3018      	adds	r0, #24
    4d36:	f000 f85c 	bl	4df2 <z_abort_timeout>
    4d3a:	f3ef 8111 	mrs	r1, BASEPRI
    4d3e:	2320      	movs	r3, #32
    4d40:	f383 8812 	msr	BASEPRI_MAX, r3
    4d44:	f3bf 8f6f 	isb	sy
    4d48:	7b62      	ldrb	r2, [r4, #13]
    4d4a:	f012 0210 	ands.w	r2, r2, #16
    4d4e:	d004      	beq.n	4d5a <z_impl_k_thread_suspend+0x2a>
    4d50:	f381 8811 	msr	BASEPRI, r1
    4d54:	f3bf 8f6f 	isb	sy
    4d58:	bd10      	pop	{r4, pc}
    4d5a:	4620      	mov	r0, r4
    4d5c:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    4d60:	f7fe bbba 	b.w	34d8 <z_thread_halt>

00004d64 <z_sched_wake_thread>:
    4d64:	b538      	push	{r3, r4, r5, lr}
    4d66:	4604      	mov	r4, r0
    4d68:	f3ef 8511 	mrs	r5, BASEPRI
    4d6c:	2320      	movs	r3, #32
    4d6e:	f383 8812 	msr	BASEPRI_MAX, r3
    4d72:	f3bf 8f6f 	isb	sy
    4d76:	7b43      	ldrb	r3, [r0, #13]
    4d78:	f013 0f28 	tst.w	r3, #40	; 0x28
    4d7c:	d10b      	bne.n	4d96 <z_sched_wake_thread+0x32>
    4d7e:	6883      	ldr	r3, [r0, #8]
    4d80:	b10b      	cbz	r3, 4d86 <z_sched_wake_thread+0x22>
    4d82:	f7ff ff94 	bl	4cae <unpend_thread_no_timeout>
    4d86:	7b63      	ldrb	r3, [r4, #13]
    4d88:	b951      	cbnz	r1, 4da0 <z_sched_wake_thread+0x3c>
    4d8a:	f003 03fb 	and.w	r3, r3, #251	; 0xfb
    4d8e:	4620      	mov	r0, r4
    4d90:	7363      	strb	r3, [r4, #13]
    4d92:	f7fe fb5b 	bl	344c <ready_thread>
    4d96:	f385 8811 	msr	BASEPRI, r5
    4d9a:	f3bf 8f6f 	isb	sy
    4d9e:	bd38      	pop	{r3, r4, r5, pc}
    4da0:	f003 03eb 	and.w	r3, r3, #235	; 0xeb
    4da4:	e7f3      	b.n	4d8e <z_sched_wake_thread+0x2a>

00004da6 <z_thread_timeout>:
    4da6:	2101      	movs	r1, #1
    4da8:	3818      	subs	r0, #24
    4daa:	f7ff bfdb 	b.w	4d64 <z_sched_wake_thread>

00004dae <z_thread_abort>:
    4dae:	f3ef 8111 	mrs	r1, BASEPRI
    4db2:	2220      	movs	r2, #32
    4db4:	f382 8812 	msr	BASEPRI_MAX, r2
    4db8:	f3bf 8f6f 	isb	sy
    4dbc:	7b02      	ldrb	r2, [r0, #12]
    4dbe:	07d2      	lsls	r2, r2, #31
    4dc0:	d50c      	bpl.n	4ddc <z_thread_abort+0x2e>
    4dc2:	f381 8811 	msr	BASEPRI, r1
    4dc6:	f3bf 8f6f 	isb	sy
    4dca:	2300      	movs	r3, #0
    4dcc:	f383 8811 	msr	BASEPRI, r3
    4dd0:	f3bf 8f6f 	isb	sy
    4dd4:	2304      	movs	r3, #4
    4dd6:	4618      	mov	r0, r3
    4dd8:	df02      	svc	2
    4dda:	4770      	bx	lr
    4ddc:	7b43      	ldrb	r3, [r0, #13]
    4dde:	071b      	lsls	r3, r3, #28
    4de0:	d504      	bpl.n	4dec <z_thread_abort+0x3e>
    4de2:	f381 8811 	msr	BASEPRI, r1
    4de6:	f3bf 8f6f 	isb	sy
    4dea:	4770      	bx	lr
    4dec:	2201      	movs	r2, #1
    4dee:	f7fe bb73 	b.w	34d8 <z_thread_halt>

00004df2 <z_abort_timeout>:
    4df2:	b510      	push	{r4, lr}
    4df4:	f3ef 8411 	mrs	r4, BASEPRI
    4df8:	2220      	movs	r2, #32
    4dfa:	f382 8812 	msr	BASEPRI_MAX, r2
    4dfe:	f3bf 8f6f 	isb	sy
    4e02:	6803      	ldr	r3, [r0, #0]
    4e04:	b13b      	cbz	r3, 4e16 <z_abort_timeout+0x24>
    4e06:	f7fe fe4f 	bl	3aa8 <remove_timeout>
    4e0a:	2000      	movs	r0, #0
    4e0c:	f384 8811 	msr	BASEPRI, r4
    4e10:	f3bf 8f6f 	isb	sy
    4e14:	bd10      	pop	{r4, pc}
    4e16:	f06f 0015 	mvn.w	r0, #21
    4e1a:	e7f7      	b.n	4e0c <z_abort_timeout+0x1a>

00004e1c <sys_clock_tick_get_32>:
    4e1c:	b508      	push	{r3, lr}
    4e1e:	f7fe ff61 	bl	3ce4 <sys_clock_tick_get>
    4e22:	bd08      	pop	{r3, pc}

00004e24 <memcpy>:
    4e24:	440a      	add	r2, r1
    4e26:	1e43      	subs	r3, r0, #1
    4e28:	4291      	cmp	r1, r2
    4e2a:	d100      	bne.n	4e2e <memcpy+0xa>
    4e2c:	4770      	bx	lr
    4e2e:	b510      	push	{r4, lr}
    4e30:	f811 4b01 	ldrb.w	r4, [r1], #1
    4e34:	4291      	cmp	r1, r2
    4e36:	f803 4f01 	strb.w	r4, [r3, #1]!
    4e3a:	d1f9      	bne.n	4e30 <memcpy+0xc>
    4e3c:	bd10      	pop	{r4, pc}

00004e3e <memset>:
    4e3e:	4402      	add	r2, r0
    4e40:	4603      	mov	r3, r0
    4e42:	4293      	cmp	r3, r2
    4e44:	d100      	bne.n	4e48 <memset+0xa>
    4e46:	4770      	bx	lr
    4e48:	f803 1b01 	strb.w	r1, [r3], #1
    4e4c:	e7f9      	b.n	4e42 <memset+0x4>

00004e4e <strnlen>:
    4e4e:	4602      	mov	r2, r0
    4e50:	4401      	add	r1, r0
    4e52:	b510      	push	{r4, lr}
    4e54:	428a      	cmp	r2, r1
    4e56:	4613      	mov	r3, r2
    4e58:	d003      	beq.n	4e62 <strnlen+0x14>
    4e5a:	781c      	ldrb	r4, [r3, #0]
    4e5c:	3201      	adds	r2, #1
    4e5e:	2c00      	cmp	r4, #0
    4e60:	d1f8      	bne.n	4e54 <strnlen+0x6>
    4e62:	1a18      	subs	r0, r3, r0
    4e64:	bd10      	pop	{r4, pc}

00004e66 <__ultoa_invert>:
    4e66:	b5f0      	push	{r4, r5, r6, r7, lr}
    4e68:	f1c3 0737 	rsb	r7, r3, #55	; 0x37
    4e6c:	4604      	mov	r4, r0
    4e6e:	f003 031f 	and.w	r3, r3, #31
    4e72:	4610      	mov	r0, r2
    4e74:	b2ff      	uxtb	r7, r7
    4e76:	2b08      	cmp	r3, #8
    4e78:	b2e6      	uxtb	r6, r4
    4e7a:	d032      	beq.n	4ee2 <__ultoa_invert+0x7c>
    4e7c:	2b10      	cmp	r3, #16
    4e7e:	d03d      	beq.n	4efc <__ultoa_invert+0x96>
    4e80:	0865      	lsrs	r5, r4, #1
    4e82:	08a4      	lsrs	r4, r4, #2
    4e84:	ea45 75c1 	orr.w	r5, r5, r1, lsl #31
    4e88:	ea44 7481 	orr.w	r4, r4, r1, lsl #30
    4e8c:	088a      	lsrs	r2, r1, #2
    4e8e:	192d      	adds	r5, r5, r4
    4e90:	eb42 0251 	adc.w	r2, r2, r1, lsr #1
    4e94:	0929      	lsrs	r1, r5, #4
    4e96:	ea41 7102 	orr.w	r1, r1, r2, lsl #28
    4e9a:	186d      	adds	r5, r5, r1
    4e9c:	eb42 1212 	adc.w	r2, r2, r2, lsr #4
    4ea0:	0a29      	lsrs	r1, r5, #8
    4ea2:	ea41 6102 	orr.w	r1, r1, r2, lsl #24
    4ea6:	186d      	adds	r5, r5, r1
    4ea8:	eb42 2212 	adc.w	r2, r2, r2, lsr #8
    4eac:	0c29      	lsrs	r1, r5, #16
    4eae:	ea41 4102 	orr.w	r1, r1, r2, lsl #16
    4eb2:	186d      	adds	r5, r5, r1
    4eb4:	eb42 4212 	adc.w	r2, r2, r2, lsr #16
    4eb8:	18ad      	adds	r5, r5, r2
    4eba:	f142 0200 	adc.w	r2, r2, #0
    4ebe:	08ec      	lsrs	r4, r5, #3
    4ec0:	ea44 7442 	orr.w	r4, r4, r2, lsl #29
    4ec4:	08d1      	lsrs	r1, r2, #3
    4ec6:	eb04 0284 	add.w	r2, r4, r4, lsl #2
    4eca:	eba6 0542 	sub.w	r5, r6, r2, lsl #1
    4ece:	b2ed      	uxtb	r5, r5
    4ed0:	2d09      	cmp	r5, #9
    4ed2:	d90c      	bls.n	4eee <__ultoa_invert+0x88>
    4ed4:	3401      	adds	r4, #1
    4ed6:	f1a5 050a 	sub.w	r5, r5, #10
    4eda:	f141 0100 	adc.w	r1, r1, #0
    4ede:	b2ed      	uxtb	r5, r5
    4ee0:	e012      	b.n	4f08 <__ultoa_invert+0xa2>
    4ee2:	08e4      	lsrs	r4, r4, #3
    4ee4:	f006 0507 	and.w	r5, r6, #7
    4ee8:	ea44 7441 	orr.w	r4, r4, r1, lsl #29
    4eec:	08c9      	lsrs	r1, r1, #3
    4eee:	3530      	adds	r5, #48	; 0x30
    4ef0:	ea54 0201 	orrs.w	r2, r4, r1
    4ef4:	f800 5b01 	strb.w	r5, [r0], #1
    4ef8:	d1bd      	bne.n	4e76 <__ultoa_invert+0x10>
    4efa:	bdf0      	pop	{r4, r5, r6, r7, pc}
    4efc:	0924      	lsrs	r4, r4, #4
    4efe:	f006 050f 	and.w	r5, r6, #15
    4f02:	ea44 7401 	orr.w	r4, r4, r1, lsl #28
    4f06:	0909      	lsrs	r1, r1, #4
    4f08:	2d09      	cmp	r5, #9
    4f0a:	bf84      	itt	hi
    4f0c:	19ed      	addhi	r5, r5, r7
    4f0e:	b2ed      	uxtbhi	r5, r5
    4f10:	e7ed      	b.n	4eee <__ultoa_invert+0x88>
	...

00004f14 <__aeabi_read_tp>:
    4f14:	4801      	ldr	r0, [pc, #4]	; (4f1c <__aeabi_read_tp+0x8>)
    4f16:	6800      	ldr	r0, [r0, #0]
    4f18:	4770      	bx	lr
    4f1a:	0000      	.short	0x0000
    4f1c:	20000278 	.word	0x20000278
