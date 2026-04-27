
zephyr.elf:     file format elf32-littlearm


Disassembly of section rom_start:

08000000 <_vector_table>:
 8000000:	f0 10 00 20 3d 09 00 08 d3 2e 00 08 29 09 00 08     ... =.......)...
 8000010:	29 09 00 08 29 09 00 08 29 09 00 08 29 09 00 08     )...)...)...)...
	...
 800002c:	45 0a 00 08 29 09 00 08 00 00 00 00 05 0a 00 08     E...)...........
 800003c:	09 1a 00 08                                         ....

08000040 <_irq_vector_table>:
 8000040:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 8000050:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 8000060:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 8000070:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 8000080:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 8000090:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 80000a0:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 80000b0:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 80000c0:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 80000d0:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 80000e0:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 80000f0:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 8000100:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 8000110:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 8000120:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 8000130:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 8000140:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 8000150:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 8000160:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 8000170:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 8000180:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 8000190:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 80001a0:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 80001b0:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 80001c0:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 80001d0:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 80001e0:	99 0b 00 08 99 0b 00 08 99 0b 00 08 99 0b 00 08     ................
 80001f0:	99 0b 00 08                                         ....

Disassembly of section text:

080001f4 <__aeabi_uldivmod>:
 80001f4:	b953      	cbnz	r3, 800020c <__aeabi_uldivmod+0x18>
 80001f6:	b94a      	cbnz	r2, 800020c <__aeabi_uldivmod+0x18>
 80001f8:	2900      	cmp	r1, #0
 80001fa:	bf08      	it	eq
 80001fc:	2800      	cmpeq	r0, #0
 80001fe:	bf1c      	itt	ne
 8000200:	f04f 31ff 	movne.w	r1, #4294967295	; 0xffffffff
 8000204:	f04f 30ff 	movne.w	r0, #4294967295	; 0xffffffff
 8000208:	f000 b80c 	b.w	8000224 <__aeabi_idiv0>
 800020c:	f1ad 0c08 	sub.w	ip, sp, #8
 8000210:	e96d ce04 	strd	ip, lr, [sp, #-16]!
 8000214:	f000 f808 	bl	8000228 <__udivmoddi4>
 8000218:	f8dd e004 	ldr.w	lr, [sp, #4]
 800021c:	e9dd 2302 	ldrd	r2, r3, [sp, #8]
 8000220:	b004      	add	sp, #16
 8000222:	4770      	bx	lr

08000224 <__aeabi_idiv0>:
 8000224:	4770      	bx	lr
 8000226:	bf00      	nop

08000228 <__udivmoddi4>:
 8000228:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
 800022c:	4686      	mov	lr, r0
 800022e:	468c      	mov	ip, r1
 8000230:	4608      	mov	r0, r1
 8000232:	9e08      	ldr	r6, [sp, #32]
 8000234:	4615      	mov	r5, r2
 8000236:	4674      	mov	r4, lr
 8000238:	4619      	mov	r1, r3
 800023a:	2b00      	cmp	r3, #0
 800023c:	f040 80c1 	bne.w	80003c2 <__udivmoddi4+0x19a>
 8000240:	4285      	cmp	r5, r0
 8000242:	fab2 f282 	clz	r2, r2
 8000246:	d945      	bls.n	80002d4 <__udivmoddi4+0xac>
 8000248:	b14a      	cbz	r2, 800025e <__udivmoddi4+0x36>
 800024a:	f1c2 0320 	rsb	r3, r2, #32
 800024e:	fa00 fc02 	lsl.w	ip, r0, r2
 8000252:	4095      	lsls	r5, r2
 8000254:	4094      	lsls	r4, r2
 8000256:	fa2e f303 	lsr.w	r3, lr, r3
 800025a:	ea43 0c0c 	orr.w	ip, r3, ip
 800025e:	ea4f 4e15 	mov.w	lr, r5, lsr #16
 8000262:	b2a8      	uxth	r0, r5
 8000264:	0c23      	lsrs	r3, r4, #16
 8000266:	fbbc f8fe 	udiv	r8, ip, lr
 800026a:	fb0e cc18 	mls	ip, lr, r8, ip
 800026e:	fb08 f900 	mul.w	r9, r8, r0
 8000272:	ea43 430c 	orr.w	r3, r3, ip, lsl #16
 8000276:	4599      	cmp	r9, r3
 8000278:	d928      	bls.n	80002cc <__udivmoddi4+0xa4>
 800027a:	18eb      	adds	r3, r5, r3
 800027c:	f108 37ff 	add.w	r7, r8, #4294967295	; 0xffffffff
 8000280:	d204      	bcs.n	800028c <__udivmoddi4+0x64>
 8000282:	4599      	cmp	r9, r3
 8000284:	d902      	bls.n	800028c <__udivmoddi4+0x64>
 8000286:	f1a8 0702 	sub.w	r7, r8, #2
 800028a:	442b      	add	r3, r5
 800028c:	eba3 0309 	sub.w	r3, r3, r9
 8000290:	b2a4      	uxth	r4, r4
 8000292:	fbb3 fcfe 	udiv	ip, r3, lr
 8000296:	fb0e 331c 	mls	r3, lr, ip, r3
 800029a:	fb0c f000 	mul.w	r0, ip, r0
 800029e:	ea44 4403 	orr.w	r4, r4, r3, lsl #16
 80002a2:	42a0      	cmp	r0, r4
 80002a4:	d914      	bls.n	80002d0 <__udivmoddi4+0xa8>
 80002a6:	192c      	adds	r4, r5, r4
 80002a8:	f10c 33ff 	add.w	r3, ip, #4294967295	; 0xffffffff
 80002ac:	d204      	bcs.n	80002b8 <__udivmoddi4+0x90>
 80002ae:	42a0      	cmp	r0, r4
 80002b0:	d902      	bls.n	80002b8 <__udivmoddi4+0x90>
 80002b2:	f1ac 0302 	sub.w	r3, ip, #2
 80002b6:	442c      	add	r4, r5
 80002b8:	1a24      	subs	r4, r4, r0
 80002ba:	ea43 4007 	orr.w	r0, r3, r7, lsl #16
 80002be:	b11e      	cbz	r6, 80002c8 <__udivmoddi4+0xa0>
 80002c0:	40d4      	lsrs	r4, r2
 80002c2:	2300      	movs	r3, #0
 80002c4:	6034      	str	r4, [r6, #0]
 80002c6:	6073      	str	r3, [r6, #4]
 80002c8:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
 80002cc:	4647      	mov	r7, r8
 80002ce:	e7dd      	b.n	800028c <__udivmoddi4+0x64>
 80002d0:	4663      	mov	r3, ip
 80002d2:	e7f1      	b.n	80002b8 <__udivmoddi4+0x90>
 80002d4:	bb92      	cbnz	r2, 800033c <__udivmoddi4+0x114>
 80002d6:	1b43      	subs	r3, r0, r5
 80002d8:	2101      	movs	r1, #1
 80002da:	ea4f 4e15 	mov.w	lr, r5, lsr #16
 80002de:	b2af      	uxth	r7, r5
 80002e0:	0c20      	lsrs	r0, r4, #16
 80002e2:	fbb3 fcfe 	udiv	ip, r3, lr
 80002e6:	fb0e 331c 	mls	r3, lr, ip, r3
 80002ea:	fb0c f807 	mul.w	r8, ip, r7
 80002ee:	ea40 4303 	orr.w	r3, r0, r3, lsl #16
 80002f2:	4598      	cmp	r8, r3
 80002f4:	d961      	bls.n	80003ba <__udivmoddi4+0x192>
 80002f6:	18eb      	adds	r3, r5, r3
 80002f8:	f10c 30ff 	add.w	r0, ip, #4294967295	; 0xffffffff
 80002fc:	d204      	bcs.n	8000308 <__udivmoddi4+0xe0>
 80002fe:	4598      	cmp	r8, r3
 8000300:	d902      	bls.n	8000308 <__udivmoddi4+0xe0>
 8000302:	f1ac 0002 	sub.w	r0, ip, #2
 8000306:	442b      	add	r3, r5
 8000308:	eba3 0308 	sub.w	r3, r3, r8
 800030c:	b2a4      	uxth	r4, r4
 800030e:	fbb3 fcfe 	udiv	ip, r3, lr
 8000312:	fb0e 331c 	mls	r3, lr, ip, r3
 8000316:	fb0c f707 	mul.w	r7, ip, r7
 800031a:	ea44 4403 	orr.w	r4, r4, r3, lsl #16
 800031e:	42a7      	cmp	r7, r4
 8000320:	d94d      	bls.n	80003be <__udivmoddi4+0x196>
 8000322:	192c      	adds	r4, r5, r4
 8000324:	f10c 33ff 	add.w	r3, ip, #4294967295	; 0xffffffff
 8000328:	d204      	bcs.n	8000334 <__udivmoddi4+0x10c>
 800032a:	42a7      	cmp	r7, r4
 800032c:	d902      	bls.n	8000334 <__udivmoddi4+0x10c>
 800032e:	f1ac 0302 	sub.w	r3, ip, #2
 8000332:	442c      	add	r4, r5
 8000334:	1be4      	subs	r4, r4, r7
 8000336:	ea43 4000 	orr.w	r0, r3, r0, lsl #16
 800033a:	e7c0      	b.n	80002be <__udivmoddi4+0x96>
 800033c:	f1c2 0320 	rsb	r3, r2, #32
 8000340:	4095      	lsls	r5, r2
 8000342:	4094      	lsls	r4, r2
 8000344:	fa20 f103 	lsr.w	r1, r0, r3
 8000348:	fa2e f303 	lsr.w	r3, lr, r3
 800034c:	ea4f 4e15 	mov.w	lr, r5, lsr #16
 8000350:	4090      	lsls	r0, r2
 8000352:	b2af      	uxth	r7, r5
 8000354:	4303      	orrs	r3, r0
 8000356:	fbb1 fcfe 	udiv	ip, r1, lr
 800035a:	fb0e 101c 	mls	r0, lr, ip, r1
 800035e:	0c19      	lsrs	r1, r3, #16
 8000360:	fb0c f807 	mul.w	r8, ip, r7
 8000364:	ea41 4100 	orr.w	r1, r1, r0, lsl #16
 8000368:	4588      	cmp	r8, r1
 800036a:	d922      	bls.n	80003b2 <__udivmoddi4+0x18a>
 800036c:	1869      	adds	r1, r5, r1
 800036e:	f10c 30ff 	add.w	r0, ip, #4294967295	; 0xffffffff
 8000372:	d204      	bcs.n	800037e <__udivmoddi4+0x156>
 8000374:	4588      	cmp	r8, r1
 8000376:	d902      	bls.n	800037e <__udivmoddi4+0x156>
 8000378:	f1ac 0002 	sub.w	r0, ip, #2
 800037c:	4429      	add	r1, r5
 800037e:	eba1 0108 	sub.w	r1, r1, r8
 8000382:	b29b      	uxth	r3, r3
 8000384:	fbb1 fcfe 	udiv	ip, r1, lr
 8000388:	fb0e 111c 	mls	r1, lr, ip, r1
 800038c:	fb0c f707 	mul.w	r7, ip, r7
 8000390:	ea43 4301 	orr.w	r3, r3, r1, lsl #16
 8000394:	429f      	cmp	r7, r3
 8000396:	d90e      	bls.n	80003b6 <__udivmoddi4+0x18e>
 8000398:	18eb      	adds	r3, r5, r3
 800039a:	f10c 31ff 	add.w	r1, ip, #4294967295	; 0xffffffff
 800039e:	d204      	bcs.n	80003aa <__udivmoddi4+0x182>
 80003a0:	429f      	cmp	r7, r3
 80003a2:	d902      	bls.n	80003aa <__udivmoddi4+0x182>
 80003a4:	f1ac 0102 	sub.w	r1, ip, #2
 80003a8:	442b      	add	r3, r5
 80003aa:	1bdb      	subs	r3, r3, r7
 80003ac:	ea41 4100 	orr.w	r1, r1, r0, lsl #16
 80003b0:	e793      	b.n	80002da <__udivmoddi4+0xb2>
 80003b2:	4660      	mov	r0, ip
 80003b4:	e7e3      	b.n	800037e <__udivmoddi4+0x156>
 80003b6:	4661      	mov	r1, ip
 80003b8:	e7f7      	b.n	80003aa <__udivmoddi4+0x182>
 80003ba:	4660      	mov	r0, ip
 80003bc:	e7a4      	b.n	8000308 <__udivmoddi4+0xe0>
 80003be:	4663      	mov	r3, ip
 80003c0:	e7b8      	b.n	8000334 <__udivmoddi4+0x10c>
 80003c2:	4283      	cmp	r3, r0
 80003c4:	d906      	bls.n	80003d4 <__udivmoddi4+0x1ac>
 80003c6:	b916      	cbnz	r6, 80003ce <__udivmoddi4+0x1a6>
 80003c8:	2100      	movs	r1, #0
 80003ca:	4608      	mov	r0, r1
 80003cc:	e77c      	b.n	80002c8 <__udivmoddi4+0xa0>
 80003ce:	e9c6 e000 	strd	lr, r0, [r6]
 80003d2:	e7f9      	b.n	80003c8 <__udivmoddi4+0x1a0>
 80003d4:	fab3 f783 	clz	r7, r3
 80003d8:	b98f      	cbnz	r7, 80003fe <__udivmoddi4+0x1d6>
 80003da:	4283      	cmp	r3, r0
 80003dc:	d301      	bcc.n	80003e2 <__udivmoddi4+0x1ba>
 80003de:	4572      	cmp	r2, lr
 80003e0:	d808      	bhi.n	80003f4 <__udivmoddi4+0x1cc>
 80003e2:	ebbe 0402 	subs.w	r4, lr, r2
 80003e6:	eb60 0303 	sbc.w	r3, r0, r3
 80003ea:	2001      	movs	r0, #1
 80003ec:	469c      	mov	ip, r3
 80003ee:	b91e      	cbnz	r6, 80003f8 <__udivmoddi4+0x1d0>
 80003f0:	2100      	movs	r1, #0
 80003f2:	e769      	b.n	80002c8 <__udivmoddi4+0xa0>
 80003f4:	4638      	mov	r0, r7
 80003f6:	e7fa      	b.n	80003ee <__udivmoddi4+0x1c6>
 80003f8:	e9c6 4c00 	strd	r4, ip, [r6]
 80003fc:	e7f8      	b.n	80003f0 <__udivmoddi4+0x1c8>
 80003fe:	f1c7 0c20 	rsb	ip, r7, #32
 8000402:	40bb      	lsls	r3, r7
 8000404:	fa0e f507 	lsl.w	r5, lr, r7
 8000408:	fa22 f40c 	lsr.w	r4, r2, ip
 800040c:	fa2e f10c 	lsr.w	r1, lr, ip
 8000410:	40ba      	lsls	r2, r7
 8000412:	431c      	orrs	r4, r3
 8000414:	fa20 f30c 	lsr.w	r3, r0, ip
 8000418:	40b8      	lsls	r0, r7
 800041a:	ea4f 4914 	mov.w	r9, r4, lsr #16
 800041e:	4301      	orrs	r1, r0
 8000420:	fa1f fe84 	uxth.w	lr, r4
 8000424:	fbb3 f8f9 	udiv	r8, r3, r9
 8000428:	fb09 3018 	mls	r0, r9, r8, r3
 800042c:	0c0b      	lsrs	r3, r1, #16
 800042e:	fb08 fa0e 	mul.w	sl, r8, lr
 8000432:	ea43 4300 	orr.w	r3, r3, r0, lsl #16
 8000436:	459a      	cmp	sl, r3
 8000438:	d940      	bls.n	80004bc <__udivmoddi4+0x294>
 800043a:	18e3      	adds	r3, r4, r3
 800043c:	f108 30ff 	add.w	r0, r8, #4294967295	; 0xffffffff
 8000440:	d204      	bcs.n	800044c <__udivmoddi4+0x224>
 8000442:	459a      	cmp	sl, r3
 8000444:	d902      	bls.n	800044c <__udivmoddi4+0x224>
 8000446:	f1a8 0002 	sub.w	r0, r8, #2
 800044a:	4423      	add	r3, r4
 800044c:	eba3 030a 	sub.w	r3, r3, sl
 8000450:	b289      	uxth	r1, r1
 8000452:	fbb3 f8f9 	udiv	r8, r3, r9
 8000456:	fb09 3318 	mls	r3, r9, r8, r3
 800045a:	fb08 fe0e 	mul.w	lr, r8, lr
 800045e:	ea41 4103 	orr.w	r1, r1, r3, lsl #16
 8000462:	458e      	cmp	lr, r1
 8000464:	d92c      	bls.n	80004c0 <__udivmoddi4+0x298>
 8000466:	1861      	adds	r1, r4, r1
 8000468:	f108 33ff 	add.w	r3, r8, #4294967295	; 0xffffffff
 800046c:	d204      	bcs.n	8000478 <__udivmoddi4+0x250>
 800046e:	458e      	cmp	lr, r1
 8000470:	d902      	bls.n	8000478 <__udivmoddi4+0x250>
 8000472:	f1a8 0302 	sub.w	r3, r8, #2
 8000476:	4421      	add	r1, r4
 8000478:	ea43 4000 	orr.w	r0, r3, r0, lsl #16
 800047c:	eba1 010e 	sub.w	r1, r1, lr
 8000480:	fba0 9802 	umull	r9, r8, r0, r2
 8000484:	4541      	cmp	r1, r8
 8000486:	46ce      	mov	lr, r9
 8000488:	4643      	mov	r3, r8
 800048a:	d302      	bcc.n	8000492 <__udivmoddi4+0x26a>
 800048c:	d106      	bne.n	800049c <__udivmoddi4+0x274>
 800048e:	454d      	cmp	r5, r9
 8000490:	d204      	bcs.n	800049c <__udivmoddi4+0x274>
 8000492:	3801      	subs	r0, #1
 8000494:	ebb9 0e02 	subs.w	lr, r9, r2
 8000498:	eb68 0304 	sbc.w	r3, r8, r4
 800049c:	2e00      	cmp	r6, #0
 800049e:	d0a7      	beq.n	80003f0 <__udivmoddi4+0x1c8>
 80004a0:	ebb5 020e 	subs.w	r2, r5, lr
 80004a4:	eb61 0103 	sbc.w	r1, r1, r3
 80004a8:	fa01 fc0c 	lsl.w	ip, r1, ip
 80004ac:	fa22 f307 	lsr.w	r3, r2, r7
 80004b0:	40f9      	lsrs	r1, r7
 80004b2:	ea4c 0303 	orr.w	r3, ip, r3
 80004b6:	e9c6 3100 	strd	r3, r1, [r6]
 80004ba:	e799      	b.n	80003f0 <__udivmoddi4+0x1c8>
 80004bc:	4640      	mov	r0, r8
 80004be:	e7c5      	b.n	800044c <__udivmoddi4+0x224>
 80004c0:	4643      	mov	r3, r8
 80004c2:	e7d9      	b.n	8000478 <__udivmoddi4+0x250>

080004c4 <auxiliary_function>:
 80004c4:	4a04      	ldr	r2, [pc, #16]	; (80004d8 <auxiliary_function+0x14>)
 80004c6:	e9d2 3100 	ldrd	r3, r1, [r2]
 80004ca:	3301      	adds	r3, #1
 80004cc:	f141 0100 	adc.w	r1, r1, #0
 80004d0:	e9c2 3100 	strd	r3, r1, [r2]
 80004d4:	4770      	bx	lr
 80004d6:	bf00      	nop
 80004d8:	20000070 	.word	0x20000070

080004dc <main>:
 80004dc:	b570      	push	{r4, r5, r6, lr}
 80004de:	4c16      	ldr	r4, [pc, #88]	; (8000538 <main+0x5c>)
 80004e0:	4620      	mov	r0, r4
 80004e2:	f003 f90c 	bl	80036fe <z_impl_device_is_ready>
 80004e6:	b320      	cbz	r0, 8000532 <main+0x56>
 80004e8:	f242 7010 	movw	r0, #10000	; 0x2710
 80004ec:	f002 fc69 	bl	8002dc2 <k_msleep.isra.0>
 80004f0:	f7ff ffe8 	bl	80004c4 <auxiliary_function>
 80004f4:	6922      	ldr	r2, [r4, #16]
 80004f6:	68a6      	ldr	r6, [r4, #8]
 80004f8:	6813      	ldr	r3, [r2, #0]
 80004fa:	210c      	movs	r1, #12
 80004fc:	f443 5380 	orr.w	r3, r3, #4096	; 0x1000
 8000500:	6013      	str	r3, [r2, #0]
 8000502:	4620      	mov	r0, r4
 8000504:	6833      	ldr	r3, [r6, #0]
 8000506:	4a0d      	ldr	r2, [pc, #52]	; (800053c <main+0x60>)
 8000508:	4798      	blx	r3
 800050a:	2800      	cmp	r0, #0
 800050c:	db11      	blt.n	8000532 <main+0x56>
 800050e:	f7ff ffd9 	bl	80004c4 <auxiliary_function>
 8000512:	250a      	movs	r5, #10
 8000514:	f44f 5180 	mov.w	r1, #4096	; 0x1000
 8000518:	4620      	mov	r0, r4
 800051a:	6973      	ldr	r3, [r6, #20]
 800051c:	4798      	blx	r3
 800051e:	2800      	cmp	r0, #0
 8000520:	db07      	blt.n	8000532 <main+0x56>
 8000522:	f44f 707a 	mov.w	r0, #1000	; 0x3e8
 8000526:	f002 fc4c 	bl	8002dc2 <k_msleep.isra.0>
 800052a:	3d01      	subs	r5, #1
 800052c:	d1f2      	bne.n	8000514 <main+0x38>
 800052e:	f7ff ffc9 	bl	80004c4 <auxiliary_function>
 8000532:	2000      	movs	r0, #0
 8000534:	bd70      	pop	{r4, r5, r6, pc}
 8000536:	bf00      	nop
 8000538:	08003a90 	.word	0x08003a90
 800053c:	00060001 	.word	0x00060001

08000540 <char_out>:
 8000540:	4b01      	ldr	r3, [pc, #4]	; (8000548 <char_out+0x8>)
 8000542:	681b      	ldr	r3, [r3, #0]
 8000544:	4718      	bx	r3
 8000546:	bf00      	nop
 8000548:	20000000 	.word	0x20000000

0800054c <__printk_hook_install>:
 800054c:	4b01      	ldr	r3, [pc, #4]	; (8000554 <__printk_hook_install+0x8>)
 800054e:	6018      	str	r0, [r3, #0]
 8000550:	4770      	bx	lr
 8000552:	bf00      	nop
 8000554:	20000000 	.word	0x20000000

08000558 <vprintk>:
 8000558:	b530      	push	{r4, r5, lr}
 800055a:	b085      	sub	sp, #20
 800055c:	4604      	mov	r4, r0
 800055e:	460d      	mov	r5, r1
 8000560:	2210      	movs	r2, #16
 8000562:	2100      	movs	r1, #0
 8000564:	4668      	mov	r0, sp
 8000566:	f003 f9b2 	bl	80038ce <memset>
 800056a:	2302      	movs	r3, #2
 800056c:	f88d 3002 	strb.w	r3, [sp, #2]
 8000570:	4b04      	ldr	r3, [pc, #16]	; (8000584 <vprintk+0x2c>)
 8000572:	462a      	mov	r2, r5
 8000574:	4621      	mov	r1, r4
 8000576:	4668      	mov	r0, sp
 8000578:	9301      	str	r3, [sp, #4]
 800057a:	f002 f9c7 	bl	800290c <__l_vfprintf>
 800057e:	b005      	add	sp, #20
 8000580:	bd30      	pop	{r4, r5, pc}
 8000582:	bf00      	nop
 8000584:	08000541 	.word	0x08000541

08000588 <z_thread_entry>:
 8000588:	b580      	push	{r7, lr}
 800058a:	4605      	mov	r5, r0
 800058c:	460e      	mov	r6, r1
 800058e:	4617      	mov	r7, r2
 8000590:	4698      	mov	r8, r3
 8000592:	f001 ffcf 	bl	8002534 <z_impl_k_sched_current_thread_query>
 8000596:	4603      	mov	r3, r0
 8000598:	f003 fa04 	bl	80039a4 <__aeabi_read_tp>
 800059c:	4604      	mov	r4, r0
 800059e:	f8df 9018 	ldr.w	r9, [pc, #24]	; 80005b8 <z_thread_entry+0x30>
 80005a2:	4642      	mov	r2, r8
 80005a4:	f849 3000 	str.w	r3, [r9, r0]
 80005a8:	4639      	mov	r1, r7
 80005aa:	4630      	mov	r0, r6
 80005ac:	47a8      	blx	r5
 80005ae:	f854 0009 	ldr.w	r0, [r4, r9]
 80005b2:	f000 f9d9 	bl	8000968 <z_impl_k_thread_abort>
 80005b6:	bf00      	nop
 80005b8:	00000008 	.word	0x00000008

080005bc <st_stm32_common_config>:
 80005bc:	4a03      	ldr	r2, [pc, #12]	; (80005cc <st_stm32_common_config+0x10>)
 80005be:	2000      	movs	r0, #0
 80005c0:	6853      	ldr	r3, [r2, #4]
 80005c2:	f043 0302 	orr.w	r3, r3, #2
 80005c6:	6053      	str	r3, [r2, #4]
 80005c8:	4770      	bx	lr
 80005ca:	bf00      	nop
 80005cc:	e0044000 	.word	0xe0044000

080005d0 <soc_early_init_hook>:
 80005d0:	4b10      	ldr	r3, [pc, #64]	; (8000614 <soc_early_init_hook+0x44>)
 80005d2:	b082      	sub	sp, #8
 80005d4:	685a      	ldr	r2, [r3, #4]
 80005d6:	07d2      	lsls	r2, r2, #31
 80005d8:	d4fc      	bmi.n	80005d4 <soc_early_init_hook+0x4>
 80005da:	681a      	ldr	r2, [r3, #0]
 80005dc:	f042 0201 	orr.w	r2, r2, #1
 80005e0:	601a      	str	r2, [r3, #0]
 80005e2:	4b0d      	ldr	r3, [pc, #52]	; (8000618 <soc_early_init_hook+0x48>)
 80005e4:	4a0d      	ldr	r2, [pc, #52]	; (800061c <soc_early_init_hook+0x4c>)
 80005e6:	601a      	str	r2, [r3, #0]
 80005e8:	4b0d      	ldr	r3, [pc, #52]	; (8000620 <soc_early_init_hook+0x50>)
 80005ea:	6d9a      	ldr	r2, [r3, #88]	; 0x58
 80005ec:	f042 5280 	orr.w	r2, r2, #268435456	; 0x10000000
 80005f0:	659a      	str	r2, [r3, #88]	; 0x58
 80005f2:	6d9b      	ldr	r3, [r3, #88]	; 0x58
 80005f4:	f003 5380 	and.w	r3, r3, #268435456	; 0x10000000
 80005f8:	9301      	str	r3, [sp, #4]
 80005fa:	9b01      	ldr	r3, [sp, #4]
 80005fc:	4b09      	ldr	r3, [pc, #36]	; (8000624 <soc_early_init_hook+0x54>)
 80005fe:	681a      	ldr	r2, [r3, #0]
 8000600:	f422 62c0 	bic.w	r2, r2, #1536	; 0x600
 8000604:	601a      	str	r2, [r3, #0]
 8000606:	689a      	ldr	r2, [r3, #8]
 8000608:	f442 4280 	orr.w	r2, r2, #16384	; 0x4000
 800060c:	609a      	str	r2, [r3, #8]
 800060e:	b002      	add	sp, #8
 8000610:	4770      	bx	lr
 8000612:	bf00      	nop
 8000614:	40030400 	.word	0x40030400
 8000618:	20000034 	.word	0x20000034
 800061c:	003d0900 	.word	0x003d0900
 8000620:	40021000 	.word	0x40021000
 8000624:	40007000 	.word	0x40007000

08000628 <mem_attr_get_regions>:
 8000628:	4b01      	ldr	r3, [pc, #4]	; (8000630 <mem_attr_get_regions+0x8>)
 800062a:	6003      	str	r3, [r0, #0]
 800062c:	2000      	movs	r0, #0
 800062e:	4770      	bx	lr
 8000630:	08003eec 	.word	0x08003eec

08000634 <z_SysNmiOnReset>:
 8000634:	bf30      	wfi
 8000636:	f7ff bffd 	b.w	8000634 <z_SysNmiOnReset>
 800063a:	bf00      	nop

0800063c <arch_tls_stack_setup>:
 800063c:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
 8000640:	4605      	mov	r5, r0
 8000642:	4e0b      	ldr	r6, [pc, #44]	; (8000670 <arch_tls_stack_setup+0x34>)
 8000644:	f8df 802c 	ldr.w	r8, [pc, #44]	; 8000674 <arch_tls_stack_setup+0x38>
 8000648:	4632      	mov	r2, r6
 800064a:	eb06 0708 	add.w	r7, r6, r8
 800064e:	1bcc      	subs	r4, r1, r7
 8000650:	4620      	mov	r0, r4
 8000652:	4909      	ldr	r1, [pc, #36]	; (8000678 <arch_tls_stack_setup+0x3c>)
 8000654:	f003 f92e 	bl	80038b4 <memcpy>
 8000658:	19a0      	adds	r0, r4, r6
 800065a:	4642      	mov	r2, r8
 800065c:	2100      	movs	r1, #0
 800065e:	3c08      	subs	r4, #8
 8000660:	f003 f935 	bl	80038ce <memset>
 8000664:	672c      	str	r4, [r5, #112]	; 0x70
 8000666:	f107 0008 	add.w	r0, r7, #8
 800066a:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
 800066e:	bf00      	nop
 8000670:	00000000 	.word	0x00000000
 8000674:	00000004 	.word	0x00000004
 8000678:	08003eac 	.word	0x08003eac

0800067c <z_arm_exc_exit>:
 800067c:	4a07      	ldr	r2, [pc, #28]	; (800069c <z_arm_exc_exit+0x20>)
 800067e:	6893      	ldr	r3, [r2, #8]
 8000680:	f993 100e 	ldrsb.w	r1, [r3, #14]
 8000684:	2900      	cmp	r1, #0
 8000686:	db07      	blt.n	8000698 <z_arm_exc_exit+0x1c>
 8000688:	6952      	ldr	r2, [r2, #20]
 800068a:	4293      	cmp	r3, r2
 800068c:	bf1f      	itttt	ne
 800068e:	4a04      	ldrne	r2, [pc, #16]	; (80006a0 <z_arm_exc_exit+0x24>)
 8000690:	6853      	ldrne	r3, [r2, #4]
 8000692:	f043 5380 	orrne.w	r3, r3, #268435456	; 0x10000000
 8000696:	6053      	strne	r3, [r2, #4]
 8000698:	4770      	bx	lr
 800069a:	bf00      	nop
 800069c:	20000378 	.word	0x20000378
 80006a0:	e000ed00 	.word	0xe000ed00

080006a4 <usage_fault.constprop.0>:
 80006a4:	4b15      	ldr	r3, [pc, #84]	; (80006fc <usage_fault.constprop.0+0x58>)
 80006a6:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 80006a8:	f012 7f00 	tst.w	r2, #33554432	; 0x2000000
 80006ac:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 80006ae:	bf14      	ite	ne
 80006b0:	201e      	movne	r0, #30
 80006b2:	201d      	moveq	r0, #29
 80006b4:	f012 7f80 	tst.w	r2, #16777216	; 0x1000000
 80006b8:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 80006ba:	bf18      	it	ne
 80006bc:	201f      	movne	r0, #31
 80006be:	f412 1f80 	tst.w	r2, #1048576	; 0x100000
 80006c2:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 80006c4:	bf18      	it	ne
 80006c6:	2002      	movne	r0, #2
 80006c8:	f412 2f00 	tst.w	r2, #524288	; 0x80000
 80006cc:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 80006ce:	bf18      	it	ne
 80006d0:	2021      	movne	r0, #33	; 0x21
 80006d2:	f412 2f80 	tst.w	r2, #262144	; 0x40000
 80006d6:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 80006d8:	bf18      	it	ne
 80006da:	2022      	movne	r0, #34	; 0x22
 80006dc:	f412 3f00 	tst.w	r2, #131072	; 0x20000
 80006e0:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 80006e2:	bf18      	it	ne
 80006e4:	2023      	movne	r0, #35	; 0x23
 80006e6:	f412 3f80 	tst.w	r2, #65536	; 0x10000
 80006ea:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 80006ec:	bf18      	it	ne
 80006ee:	2024      	movne	r0, #36	; 0x24
 80006f0:	ea6f 4202 	mvn.w	r2, r2, lsl #16
 80006f4:	ea6f 4212 	mvn.w	r2, r2, lsr #16
 80006f8:	629a      	str	r2, [r3, #40]	; 0x28
 80006fa:	4770      	bx	lr
 80006fc:	e000ed00 	.word	0xe000ed00

08000700 <bus_fault.constprop.0>:
 8000700:	b510      	push	{r4, lr}
 8000702:	4b19      	ldr	r3, [pc, #100]	; (8000768 <bus_fault.constprop.0+0x68>)
 8000704:	4602      	mov	r2, r0
 8000706:	6a98      	ldr	r0, [r3, #40]	; 0x28
 8000708:	6a9c      	ldr	r4, [r3, #40]	; 0x28
 800070a:	f410 5f80 	tst.w	r0, #4096	; 0x1000
 800070e:	bf14      	ite	ne
 8000710:	2017      	movne	r0, #23
 8000712:	2016      	moveq	r0, #22
 8000714:	f414 6f00 	tst.w	r4, #2048	; 0x800
 8000718:	6a9c      	ldr	r4, [r3, #40]	; 0x28
 800071a:	bf18      	it	ne
 800071c:	2018      	movne	r0, #24
 800071e:	05a4      	lsls	r4, r4, #22
 8000720:	d509      	bpl.n	8000736 <bus_fault.constprop.0+0x36>
 8000722:	6b98      	ldr	r0, [r3, #56]	; 0x38
 8000724:	6a98      	ldr	r0, [r3, #40]	; 0x28
 8000726:	0400      	lsls	r0, r0, #16
 8000728:	d504      	bpl.n	8000734 <bus_fault.constprop.0+0x34>
 800072a:	b11a      	cbz	r2, 8000734 <bus_fault.constprop.0+0x34>
 800072c:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 800072e:	f422 4200 	bic.w	r2, r2, #32768	; 0x8000
 8000732:	629a      	str	r2, [r3, #40]	; 0x28
 8000734:	2019      	movs	r0, #25
 8000736:	4b0c      	ldr	r3, [pc, #48]	; (8000768 <bus_fault.constprop.0+0x68>)
 8000738:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 800073a:	f412 6f80 	tst.w	r2, #1024	; 0x400
 800073e:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 8000740:	bf18      	it	ne
 8000742:	201a      	movne	r0, #26
 8000744:	05d2      	lsls	r2, r2, #23
 8000746:	d40c      	bmi.n	8000762 <bus_fault.constprop.0+0x62>
 8000748:	6a9b      	ldr	r3, [r3, #40]	; 0x28
 800074a:	f413 5f00 	tst.w	r3, #8192	; 0x2000
 800074e:	bf18      	it	ne
 8000750:	201c      	movne	r0, #28
 8000752:	4a05      	ldr	r2, [pc, #20]	; (8000768 <bus_fault.constprop.0+0x68>)
 8000754:	6a93      	ldr	r3, [r2, #40]	; 0x28
 8000756:	f443 437f 	orr.w	r3, r3, #65280	; 0xff00
 800075a:	6293      	str	r3, [r2, #40]	; 0x28
 800075c:	2300      	movs	r3, #0
 800075e:	700b      	strb	r3, [r1, #0]
 8000760:	bd10      	pop	{r4, pc}
 8000762:	201b      	movs	r0, #27
 8000764:	e7f5      	b.n	8000752 <bus_fault.constprop.0+0x52>
 8000766:	bf00      	nop
 8000768:	e000ed00 	.word	0xe000ed00

0800076c <mem_manage_fault.constprop.0>:
 800076c:	b510      	push	{r4, lr}
 800076e:	4b1c      	ldr	r3, [pc, #112]	; (80007e0 <mem_manage_fault.constprop.0+0x74>)
 8000770:	4602      	mov	r2, r0
 8000772:	6a98      	ldr	r0, [r3, #40]	; 0x28
 8000774:	6a9c      	ldr	r4, [r3, #40]	; 0x28
 8000776:	f010 0f10 	tst.w	r0, #16
 800077a:	bf14      	ite	ne
 800077c:	2011      	movne	r0, #17
 800077e:	2010      	moveq	r0, #16
 8000780:	f014 0f08 	tst.w	r4, #8
 8000784:	6a9c      	ldr	r4, [r3, #40]	; 0x28
 8000786:	bf18      	it	ne
 8000788:	2012      	movne	r0, #18
 800078a:	07a4      	lsls	r4, r4, #30
 800078c:	d509      	bpl.n	80007a2 <mem_manage_fault.constprop.0+0x36>
 800078e:	6b58      	ldr	r0, [r3, #52]	; 0x34
 8000790:	6a98      	ldr	r0, [r3, #40]	; 0x28
 8000792:	0600      	lsls	r0, r0, #24
 8000794:	d504      	bpl.n	80007a0 <mem_manage_fault.constprop.0+0x34>
 8000796:	b11a      	cbz	r2, 80007a0 <mem_manage_fault.constprop.0+0x34>
 8000798:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 800079a:	f022 0280 	bic.w	r2, r2, #128	; 0x80
 800079e:	629a      	str	r2, [r3, #40]	; 0x28
 80007a0:	2013      	movs	r0, #19
 80007a2:	4b0f      	ldr	r3, [pc, #60]	; (80007e0 <mem_manage_fault.constprop.0+0x74>)
 80007a4:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 80007a6:	f012 0f01 	tst.w	r2, #1
 80007aa:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 80007ac:	bf18      	it	ne
 80007ae:	2014      	movne	r0, #20
 80007b0:	f012 0f20 	tst.w	r2, #32
 80007b4:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 80007b6:	bf18      	it	ne
 80007b8:	2015      	movne	r0, #21
 80007ba:	06d4      	lsls	r4, r2, #27
 80007bc:	bf58      	it	pl
 80007be:	6a9b      	ldrpl	r3, [r3, #40]	; 0x28
 80007c0:	4b07      	ldr	r3, [pc, #28]	; (80007e0 <mem_manage_fault.constprop.0+0x74>)
 80007c2:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 80007c4:	0692      	lsls	r2, r2, #26
 80007c6:	bf42      	ittt	mi
 80007c8:	6a5a      	ldrmi	r2, [r3, #36]	; 0x24
 80007ca:	f422 5200 	bicmi.w	r2, r2, #8192	; 0x2000
 80007ce:	625a      	strmi	r2, [r3, #36]	; 0x24
 80007d0:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 80007d2:	f042 02ff 	orr.w	r2, r2, #255	; 0xff
 80007d6:	629a      	str	r2, [r3, #40]	; 0x28
 80007d8:	2300      	movs	r3, #0
 80007da:	700b      	strb	r3, [r1, #0]
 80007dc:	bd10      	pop	{r4, pc}
 80007de:	bf00      	nop
 80007e0:	e000ed00 	.word	0xe000ed00

080007e4 <z_arm_fault>:
 80007e4:	b5f0      	push	{r4, r5, r6, r7, lr}
 80007e6:	4b47      	ldr	r3, [pc, #284]	; (8000904 <z_arm_fault+0x120>)
 80007e8:	4604      	mov	r4, r0
 80007ea:	685b      	ldr	r3, [r3, #4]
 80007ec:	2500      	movs	r5, #0
 80007ee:	b08b      	sub	sp, #44	; 0x2c
 80007f0:	f3c3 0308 	ubfx	r3, r3, #0, #9
 80007f4:	f385 8811 	msr	BASEPRI, r5
 80007f8:	f3bf 8f6f 	isb	sy
 80007fc:	f002 407f 	and.w	r0, r2, #4278190080	; 0xff000000
 8000800:	f1b0 4f7f 	cmp.w	r0, #4278190080	; 0xff000000
 8000804:	d111      	bne.n	800082a <z_arm_fault+0x46>
 8000806:	f002 000c 	and.w	r0, r2, #12
 800080a:	2808      	cmp	r0, #8
 800080c:	d00d      	beq.n	800082a <z_arm_fault+0x46>
 800080e:	0710      	lsls	r0, r2, #28
 8000810:	bf4c      	ite	mi
 8000812:	460c      	movmi	r4, r1
 8000814:	2501      	movpl	r5, #1
 8000816:	2200      	movs	r2, #0
 8000818:	3b03      	subs	r3, #3
 800081a:	f88d 2007 	strb.w	r2, [sp, #7]
 800081e:	2b03      	cmp	r3, #3
 8000820:	d805      	bhi.n	800082e <z_arm_fault+0x4a>
 8000822:	e8df f003 	tbb	[pc, r3]
 8000826:	6224      	.short	0x6224
 8000828:	5f66      	.short	0x5f66
 800082a:	462c      	mov	r4, r5
 800082c:	e7f3      	b.n	8000816 <z_arm_fault+0x32>
 800082e:	2300      	movs	r3, #0
 8000830:	f89d 2007 	ldrb.w	r2, [sp, #7]
 8000834:	b9ca      	cbnz	r2, 800086a <z_arm_fault+0x86>
 8000836:	ae02      	add	r6, sp, #8
 8000838:	f104 0720 	add.w	r7, r4, #32
 800083c:	4632      	mov	r2, r6
 800083e:	6820      	ldr	r0, [r4, #0]
 8000840:	6861      	ldr	r1, [r4, #4]
 8000842:	3408      	adds	r4, #8
 8000844:	c203      	stmia	r2!, {r0, r1}
 8000846:	42bc      	cmp	r4, r7
 8000848:	4616      	mov	r6, r2
 800084a:	d1f7      	bne.n	800083c <z_arm_fault+0x58>
 800084c:	9a09      	ldr	r2, [sp, #36]	; 0x24
 800084e:	2d00      	cmp	r5, #0
 8000850:	d053      	beq.n	80008fa <z_arm_fault+0x116>
 8000852:	f3c2 0108 	ubfx	r1, r2, #0, #9
 8000856:	b921      	cbnz	r1, 8000862 <z_arm_fault+0x7e>
 8000858:	ea6f 2252 	mvn.w	r2, r2, lsr #9
 800085c:	ea6f 2242 	mvn.w	r2, r2, lsl #9
 8000860:	9209      	str	r2, [sp, #36]	; 0x24
 8000862:	4618      	mov	r0, r3
 8000864:	a902      	add	r1, sp, #8
 8000866:	f002 fb2a 	bl	8002ebe <z_arm_fatal_error>
 800086a:	b00b      	add	sp, #44	; 0x2c
 800086c:	bdf0      	pop	{r4, r5, r6, r7, pc}
 800086e:	4b25      	ldr	r3, [pc, #148]	; (8000904 <z_arm_fault+0x120>)
 8000870:	6ada      	ldr	r2, [r3, #44]	; 0x2c
 8000872:	0791      	lsls	r1, r2, #30
 8000874:	d4db      	bmi.n	800082e <z_arm_fault+0x4a>
 8000876:	6ada      	ldr	r2, [r3, #44]	; 0x2c
 8000878:	2a00      	cmp	r2, #0
 800087a:	dbd8      	blt.n	800082e <z_arm_fault+0x4a>
 800087c:	6ada      	ldr	r2, [r3, #44]	; 0x2c
 800087e:	0052      	lsls	r2, r2, #1
 8000880:	d5d5      	bpl.n	800082e <z_arm_fault+0x4a>
 8000882:	695a      	ldr	r2, [r3, #20]
 8000884:	69a1      	ldr	r1, [r4, #24]
 8000886:	f442 7280 	orr.w	r2, r2, #256	; 0x100
 800088a:	615a      	str	r2, [r3, #20]
 800088c:	f3bf 8f4f 	dsb	sy
 8000890:	f3bf 8f6f 	isb	sy
 8000894:	695a      	ldr	r2, [r3, #20]
 8000896:	f831 1c02 	ldrh.w	r1, [r1, #-2]
 800089a:	f422 7280 	bic.w	r2, r2, #256	; 0x100
 800089e:	615a      	str	r2, [r3, #20]
 80008a0:	f3bf 8f4f 	dsb	sy
 80008a4:	f3bf 8f6f 	isb	sy
 80008a8:	f64d 7202 	movw	r2, #57090	; 0xdf02
 80008ac:	4291      	cmp	r1, r2
 80008ae:	d009      	beq.n	80008c4 <z_arm_fault+0xe0>
 80008b0:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 80008b2:	b2d2      	uxtb	r2, r2
 80008b4:	b142      	cbz	r2, 80008c8 <z_arm_fault+0xe4>
 80008b6:	2001      	movs	r0, #1
 80008b8:	f10d 0107 	add.w	r1, sp, #7
 80008bc:	f7ff ff56 	bl	800076c <mem_manage_fault.constprop.0>
 80008c0:	4603      	mov	r3, r0
 80008c2:	e7b5      	b.n	8000830 <z_arm_fault+0x4c>
 80008c4:	6823      	ldr	r3, [r4, #0]
 80008c6:	e7b3      	b.n	8000830 <z_arm_fault+0x4c>
 80008c8:	6a9a      	ldr	r2, [r3, #40]	; 0x28
 80008ca:	f412 4f7f 	tst.w	r2, #65280	; 0xff00
 80008ce:	d005      	beq.n	80008dc <z_arm_fault+0xf8>
 80008d0:	2001      	movs	r0, #1
 80008d2:	f10d 0107 	add.w	r1, sp, #7
 80008d6:	f7ff ff13 	bl	8000700 <bus_fault.constprop.0>
 80008da:	e7f1      	b.n	80008c0 <z_arm_fault+0xdc>
 80008dc:	6a9b      	ldr	r3, [r3, #40]	; 0x28
 80008de:	f5b3 3f80 	cmp.w	r3, #65536	; 0x10000
 80008e2:	d3a4      	bcc.n	800082e <z_arm_fault+0x4a>
 80008e4:	f7ff fede 	bl	80006a4 <usage_fault.constprop.0>
 80008e8:	e7ea      	b.n	80008c0 <z_arm_fault+0xdc>
 80008ea:	2000      	movs	r0, #0
 80008ec:	f10d 0107 	add.w	r1, sp, #7
 80008f0:	e7e4      	b.n	80008bc <z_arm_fault+0xd8>
 80008f2:	2000      	movs	r0, #0
 80008f4:	f10d 0107 	add.w	r1, sp, #7
 80008f8:	e7ed      	b.n	80008d6 <z_arm_fault+0xf2>
 80008fa:	f422 72ff 	bic.w	r2, r2, #510	; 0x1fe
 80008fe:	f022 0201 	bic.w	r2, r2, #1
 8000902:	e7ad      	b.n	8000860 <z_arm_fault+0x7c>
 8000904:	e000ed00 	.word	0xe000ed00

08000908 <z_arm_fault_init>:
 8000908:	4b06      	ldr	r3, [pc, #24]	; (8000924 <z_arm_fault_init+0x1c>)
 800090a:	695a      	ldr	r2, [r3, #20]
 800090c:	f042 0210 	orr.w	r2, r2, #16
 8000910:	615a      	str	r2, [r3, #20]
 8000912:	695a      	ldr	r2, [r3, #20]
 8000914:	f442 6280 	orr.w	r2, r2, #1024	; 0x400
 8000918:	615a      	str	r2, [r3, #20]
 800091a:	695a      	ldr	r2, [r3, #20]
 800091c:	f022 0208 	bic.w	r2, r2, #8
 8000920:	615a      	str	r2, [r3, #20]
 8000922:	4770      	bx	lr
 8000924:	e000ed00 	.word	0xe000ed00

08000928 <z_arm_bus_fault>:
 8000928:	f3ef 8008 	mrs	r0, MSP
 800092c:	f3ef 8109 	mrs	r1, PSP
 8000930:	b501      	push	{r0, lr}
 8000932:	4672      	mov	r2, lr
 8000934:	f7ff ff56 	bl	80007e4 <z_arm_fault>
 8000938:	bd01      	pop	{r0, pc}
 800093a:	bf00      	nop

0800093c <__start>:
 800093c:	2020      	movs	r0, #32
 800093e:	f380 8811 	msr	BASEPRI, r0
 8000942:	4808      	ldr	r0, [pc, #32]	; (8000964 <__start+0x28>)
 8000944:	f44f 6100 	mov.w	r1, #2048	; 0x800
 8000948:	1840      	adds	r0, r0, r1
 800094a:	f380 8809 	msr	PSP, r0
 800094e:	f3ef 8014 	mrs	r0, CONTROL
 8000952:	2102      	movs	r1, #2
 8000954:	4308      	orrs	r0, r1
 8000956:	f380 8814 	msr	CONTROL, r0
 800095a:	f3bf 8f6f 	isb	sy
 800095e:	f000 f8a5 	bl	8000aac <z_prep_c>
 8000962:	0000      	.short	0x0000
 8000964:	200003b0 	.word	0x200003b0

08000968 <z_impl_k_thread_abort>:
 8000968:	4b08      	ldr	r3, [pc, #32]	; (800098c <z_impl_k_thread_abort+0x24>)
 800096a:	689b      	ldr	r3, [r3, #8]
 800096c:	4283      	cmp	r3, r0
 800096e:	d10b      	bne.n	8000988 <z_impl_k_thread_abort+0x20>
 8000970:	f3ef 8305 	mrs	r3, IPSR
 8000974:	b143      	cbz	r3, 8000988 <z_impl_k_thread_abort+0x20>
 8000976:	4b06      	ldr	r3, [pc, #24]	; (8000990 <z_impl_k_thread_abort+0x28>)
 8000978:	685a      	ldr	r2, [r3, #4]
 800097a:	f042 5280 	orr.w	r2, r2, #268435456	; 0x10000000
 800097e:	605a      	str	r2, [r3, #4]
 8000980:	6a5a      	ldr	r2, [r3, #36]	; 0x24
 8000982:	f422 4200 	bic.w	r2, r2, #32768	; 0x8000
 8000986:	625a      	str	r2, [r3, #36]	; 0x24
 8000988:	f002 bf59 	b.w	800383e <z_thread_abort>
 800098c:	20000378 	.word	0x20000378
 8000990:	e000ed00 	.word	0xe000ed00

08000994 <arch_swap>:
 8000994:	f06f 010a 	mvn.w	r1, #10
 8000998:	4a08      	ldr	r2, [pc, #32]	; (80009bc <arch_swap+0x28>)
 800099a:	6893      	ldr	r3, [r2, #8]
 800099c:	6799      	str	r1, [r3, #120]	; 0x78
 800099e:	4908      	ldr	r1, [pc, #32]	; (80009c0 <arch_swap+0x2c>)
 80009a0:	6758      	str	r0, [r3, #116]	; 0x74
 80009a2:	684b      	ldr	r3, [r1, #4]
 80009a4:	f043 5380 	orr.w	r3, r3, #268435456	; 0x10000000
 80009a8:	604b      	str	r3, [r1, #4]
 80009aa:	2300      	movs	r3, #0
 80009ac:	f383 8811 	msr	BASEPRI, r3
 80009b0:	f3bf 8f6f 	isb	sy
 80009b4:	6893      	ldr	r3, [r2, #8]
 80009b6:	6f98      	ldr	r0, [r3, #120]	; 0x78
 80009b8:	4770      	bx	lr
 80009ba:	bf00      	nop
 80009bc:	20000378 	.word	0x20000378
 80009c0:	e000ed00 	.word	0xe000ed00

080009c4 <z_arm_pendsv_c>:
 80009c4:	f3ef 8311 	mrs	r3, BASEPRI
 80009c8:	2320      	movs	r3, #32
 80009ca:	f383 8812 	msr	BASEPRI_MAX, r3
 80009ce:	f3bf 8f6f 	isb	sy
 80009d2:	f04f 6100 	mov.w	r1, #134217728	; 0x8000000
 80009d6:	4a08      	ldr	r2, [pc, #32]	; (80009f8 <z_arm_pendsv_c+0x34>)
 80009d8:	6953      	ldr	r3, [r2, #20]
 80009da:	6093      	str	r3, [r2, #8]
 80009dc:	4a07      	ldr	r2, [pc, #28]	; (80009fc <z_arm_pendsv_c+0x38>)
 80009de:	6051      	str	r1, [r2, #4]
 80009e0:	6f19      	ldr	r1, [r3, #112]	; 0x70
 80009e2:	4a07      	ldr	r2, [pc, #28]	; (8000a00 <z_arm_pendsv_c+0x3c>)
 80009e4:	6011      	str	r1, [r2, #0]
 80009e6:	2100      	movs	r1, #0
 80009e8:	6f5a      	ldr	r2, [r3, #116]	; 0x74
 80009ea:	6759      	str	r1, [r3, #116]	; 0x74
 80009ec:	f382 8811 	msr	BASEPRI, r2
 80009f0:	f3bf 8f6f 	isb	sy
 80009f4:	4770      	bx	lr
 80009f6:	bf00      	nop
 80009f8:	20000378 	.word	0x20000378
 80009fc:	e000ed00 	.word	0xe000ed00
 8000a00:	20000228 	.word	0x20000228

08000a04 <z_arm_pendsv>:
 8000a04:	490e      	ldr	r1, [pc, #56]	; (8000a40 <z_arm_pendsv+0x3c>)
 8000a06:	688a      	ldr	r2, [r1, #8]
 8000a08:	f04f 0030 	mov.w	r0, #48	; 0x30
 8000a0c:	4410      	add	r0, r2
 8000a0e:	f3ef 8c09 	mrs	ip, PSP
 8000a12:	e880 1ff0 	stmia.w	r0, {r4, r5, r6, r7, r8, r9, sl, fp, ip}
 8000a16:	4674      	mov	r4, lr
 8000a18:	4670      	mov	r0, lr
 8000a1a:	f7ff ffd3 	bl	80009c4 <z_arm_pendsv_c>
 8000a1e:	46a6      	mov	lr, r4
 8000a20:	4907      	ldr	r1, [pc, #28]	; (8000a40 <z_arm_pendsv+0x3c>)
 8000a22:	688a      	ldr	r2, [r1, #8]
 8000a24:	f102 0030 	add.w	r0, r2, #48	; 0x30
 8000a28:	e890 1ff0 	ldmia.w	r0, {r4, r5, r6, r7, r8, r9, sl, fp, ip}
 8000a2c:	f38c 8809 	msr	PSP, ip
 8000a30:	f102 0000 	add.w	r0, r2, #0
 8000a34:	b504      	push	{r2, lr}
 8000a36:	f002 fa57 	bl	8002ee8 <configure_builtin_stack_guard>
 8000a3a:	e8bd 4004 	ldmia.w	sp!, {r2, lr}
 8000a3e:	4770      	bx	lr
 8000a40:	20000378 	.word	0x20000378

08000a44 <z_arm_svc>:
 8000a44:	f01e 0f04 	tst.w	lr, #4
 8000a48:	bf0c      	ite	eq
 8000a4a:	f3ef 8008 	mrseq	r0, MSP
 8000a4e:	f3ef 8009 	mrsne	r0, PSP
 8000a52:	6981      	ldr	r1, [r0, #24]
 8000a54:	f811 1c02 	ldrb.w	r1, [r1, #-2]
 8000a58:	2902      	cmp	r1, #2
 8000a5a:	d0ff      	beq.n	8000a5c <_oops>

08000a5c <_oops>:
 8000a5c:	b501      	push	{r0, lr}
 8000a5e:	f002 fa34 	bl	8002eca <z_do_kernel_oops>
 8000a62:	bd01      	pop	{r0, pc}

08000a64 <arch_irq_enable>:
 8000a64:	b240      	sxtb	r0, r0
 8000a66:	2800      	cmp	r0, #0
 8000a68:	db07      	blt.n	8000a7a <arch_irq_enable+0x16>
 8000a6a:	2301      	movs	r3, #1
 8000a6c:	0941      	lsrs	r1, r0, #5
 8000a6e:	4a03      	ldr	r2, [pc, #12]	; (8000a7c <arch_irq_enable+0x18>)
 8000a70:	f000 001f 	and.w	r0, r0, #31
 8000a74:	4083      	lsls	r3, r0
 8000a76:	f842 3021 	str.w	r3, [r2, r1, lsl #2]
 8000a7a:	4770      	bx	lr
 8000a7c:	e000e100 	.word	0xe000e100

08000a80 <z_arm_irq_priority_set>:
 8000a80:	b240      	sxtb	r0, r0
 8000a82:	2800      	cmp	r0, #0
 8000a84:	f101 0101 	add.w	r1, r1, #1
 8000a88:	bfac      	ite	ge
 8000a8a:	f100 4060 	addge.w	r0, r0, #3758096384	; 0xe0000000
 8000a8e:	4b06      	ldrlt	r3, [pc, #24]	; (8000aa8 <z_arm_irq_priority_set+0x28>)
 8000a90:	ea4f 1141 	mov.w	r1, r1, lsl #5
 8000a94:	b2c9      	uxtb	r1, r1
 8000a96:	bfab      	itete	ge
 8000a98:	f500 4061 	addge.w	r0, r0, #57600	; 0xe100
 8000a9c:	f000 000f 	andlt.w	r0, r0, #15
 8000aa0:	f880 1300 	strbge.w	r1, [r0, #768]	; 0x300
 8000aa4:	5419      	strblt	r1, [r3, r0]
 8000aa6:	4770      	bx	lr
 8000aa8:	e000ed14 	.word	0xe000ed14

08000aac <z_prep_c>:
 8000aac:	4a0f      	ldr	r2, [pc, #60]	; (8000aec <z_prep_c+0x40>)
 8000aae:	b508      	push	{r3, lr}
 8000ab0:	4b0f      	ldr	r3, [pc, #60]	; (8000af0 <z_prep_c+0x44>)
 8000ab2:	f022 027f 	bic.w	r2, r2, #127	; 0x7f
 8000ab6:	609a      	str	r2, [r3, #8]
 8000ab8:	f3bf 8f4f 	dsb	sy
 8000abc:	f3bf 8f6f 	isb	sy
 8000ac0:	f8d3 2088 	ldr.w	r2, [r3, #136]	; 0x88
 8000ac4:	f422 0270 	bic.w	r2, r2, #15728640	; 0xf00000
 8000ac8:	f8c3 2088 	str.w	r2, [r3, #136]	; 0x88
 8000acc:	f3ef 8314 	mrs	r3, CONTROL
 8000ad0:	f023 0304 	bic.w	r3, r3, #4
 8000ad4:	f383 8814 	msr	CONTROL, r3
 8000ad8:	f3bf 8f6f 	isb	sy
 8000adc:	f001 f9c2 	bl	8001e64 <z_bss_zero>
 8000ae0:	f001 fdb4 	bl	800264c <z_data_copy>
 8000ae4:	f000 f84c 	bl	8000b80 <z_arm_interrupt_init>
 8000ae8:	f001 f9fc 	bl	8001ee4 <z_cstart>
 8000aec:	08000000 	.word	0x08000000
 8000af0:	e000ed00 	.word	0xe000ed00

08000af4 <arch_new_thread>:
 8000af4:	f842 3c20 	str.w	r3, [r2, #-32]
 8000af8:	9b00      	ldr	r3, [sp, #0]
 8000afa:	490b      	ldr	r1, [pc, #44]	; (8000b28 <arch_new_thread+0x34>)
 8000afc:	f842 3c1c 	str.w	r3, [r2, #-28]
 8000b00:	9b01      	ldr	r3, [sp, #4]
 8000b02:	f021 0101 	bic.w	r1, r1, #1
 8000b06:	f842 3c18 	str.w	r3, [r2, #-24]
 8000b0a:	9b02      	ldr	r3, [sp, #8]
 8000b0c:	f842 1c08 	str.w	r1, [r2, #-8]
 8000b10:	f842 3c14 	str.w	r3, [r2, #-20]
 8000b14:	f04f 7380 	mov.w	r3, #16777216	; 0x1000000
 8000b18:	f842 3c04 	str.w	r3, [r2, #-4]
 8000b1c:	2300      	movs	r3, #0
 8000b1e:	3a20      	subs	r2, #32
 8000b20:	6502      	str	r2, [r0, #80]	; 0x50
 8000b22:	6743      	str	r3, [r0, #116]	; 0x74
 8000b24:	4770      	bx	lr
 8000b26:	bf00      	nop
 8000b28:	08000589 	.word	0x08000589

08000b2c <arch_switch_to_main_thread>:
 8000b2c:	b500      	push	{lr}
 8000b2e:	4b0d      	ldr	r3, [pc, #52]	; (8000b64 <arch_switch_to_main_thread+0x38>)
 8000b30:	4615      	mov	r5, r2
 8000b32:	6098      	str	r0, [r3, #8]
 8000b34:	6f02      	ldr	r2, [r0, #112]	; 0x70
 8000b36:	4b0c      	ldr	r3, [pc, #48]	; (8000b68 <arch_switch_to_main_thread+0x3c>)
 8000b38:	460e      	mov	r6, r1
 8000b3a:	601a      	str	r2, [r3, #0]
 8000b3c:	6e03      	ldr	r3, [r0, #96]	; 0x60
 8000b3e:	f383 880b 	msr	PSPLIM, r3
 8000b42:	462c      	mov	r4, r5
 8000b44:	f386 8809 	msr	PSP, r6
 8000b48:	f04f 0000 	mov.w	r0, #0
 8000b4c:	4b07      	ldr	r3, [pc, #28]	; (8000b6c <arch_switch_to_main_thread+0x40>)
 8000b4e:	4798      	blx	r3
 8000b50:	4620      	mov	r0, r4
 8000b52:	f04f 0100 	mov.w	r1, #0
 8000b56:	f04f 0200 	mov.w	r2, #0
 8000b5a:	f04f 0300 	mov.w	r3, #0
 8000b5e:	4c04      	ldr	r4, [pc, #16]	; (8000b70 <arch_switch_to_main_thread+0x44>)
 8000b60:	4720      	bx	r4
 8000b62:	bf00      	nop
 8000b64:	20000378 	.word	0x20000378
 8000b68:	20000228 	.word	0x20000228
 8000b6c:	08002ef1 	.word	0x08002ef1
 8000b70:	08000589 	.word	0x08000589

08000b74 <z_arm_cpu_idle_init>:
 8000b74:	2210      	movs	r2, #16
 8000b76:	4b01      	ldr	r3, [pc, #4]	; (8000b7c <z_arm_cpu_idle_init+0x8>)
 8000b78:	611a      	str	r2, [r3, #16]
 8000b7a:	4770      	bx	lr
 8000b7c:	e000ed00 	.word	0xe000ed00

08000b80 <z_arm_interrupt_init>:
 8000b80:	2300      	movs	r3, #0
 8000b82:	2120      	movs	r1, #32
 8000b84:	4803      	ldr	r0, [pc, #12]	; (8000b94 <z_arm_interrupt_init+0x14>)
 8000b86:	18c2      	adds	r2, r0, r3
 8000b88:	3301      	adds	r3, #1
 8000b8a:	2b6d      	cmp	r3, #109	; 0x6d
 8000b8c:	f882 1300 	strb.w	r1, [r2, #768]	; 0x300
 8000b90:	d1f9      	bne.n	8000b86 <z_arm_interrupt_init+0x6>
 8000b92:	4770      	bx	lr
 8000b94:	e000e100 	.word	0xe000e100

08000b98 <_isr_wrapper>:
 8000b98:	b508      	push	{r3, lr}
 8000b9a:	f3ef 8305 	mrs	r3, IPSR
 8000b9e:	4a06      	ldr	r2, [pc, #24]	; (8000bb8 <_isr_wrapper+0x20>)
 8000ba0:	3b10      	subs	r3, #16
 8000ba2:	eb02 01c3 	add.w	r1, r2, r3, lsl #3
 8000ba6:	f852 0033 	ldr.w	r0, [r2, r3, lsl #3]
 8000baa:	6849      	ldr	r1, [r1, #4]
 8000bac:	4788      	blx	r1
 8000bae:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
 8000bb2:	f7ff bd63 	b.w	800067c <z_arm_exc_exit>
 8000bb6:	bf00      	nop
 8000bb8:	08003b44 	.word	0x08003b44

08000bbc <z_arm_configure_static_mpu_regions>:
 8000bbc:	b51f      	push	{r0, r1, r2, r3, r4, lr}
 8000bbe:	4c09      	ldr	r4, [pc, #36]	; (8000be4 <z_arm_configure_static_mpu_regions+0x28>)
 8000bc0:	4a09      	ldr	r2, [pc, #36]	; (8000be8 <z_arm_configure_static_mpu_regions+0x2c>)
 8000bc2:	4623      	mov	r3, r4
 8000bc4:	2101      	movs	r1, #1
 8000bc6:	4809      	ldr	r0, [pc, #36]	; (8000bec <z_arm_configure_static_mpu_regions+0x30>)
 8000bc8:	f000 f8fa 	bl	8000dc0 <arm_core_mpu_configure_static_mpu_regions>
 8000bcc:	2300      	movs	r3, #0
 8000bce:	9303      	str	r3, [sp, #12]
 8000bd0:	4b07      	ldr	r3, [pc, #28]	; (8000bf0 <z_arm_configure_static_mpu_regions+0x34>)
 8000bd2:	2101      	movs	r1, #1
 8000bd4:	1ae4      	subs	r4, r4, r3
 8000bd6:	a801      	add	r0, sp, #4
 8000bd8:	9301      	str	r3, [sp, #4]
 8000bda:	9402      	str	r4, [sp, #8]
 8000bdc:	f000 f8fa 	bl	8000dd4 <arm_core_mpu_mark_areas_for_dynamic_regions>
 8000be0:	b004      	add	sp, #16
 8000be2:	bd10      	pop	{r4, pc}
 8000be4:	20030000 	.word	0x20030000
 8000be8:	20000000 	.word	0x20000000
 8000bec:	08003eec 	.word	0x08003eec
 8000bf0:	2000006a 	.word	0x2000006a

08000bf4 <region_init>:
 8000bf4:	b510      	push	{r4, lr}
 8000bf6:	7a0c      	ldrb	r4, [r1, #8]
 8000bf8:	680b      	ldr	r3, [r1, #0]
 8000bfa:	f004 021f 	and.w	r2, r4, #31
 8000bfe:	f023 031f 	bic.w	r3, r3, #31
 8000c02:	431a      	orrs	r2, r3
 8000c04:	68cb      	ldr	r3, [r1, #12]
 8000c06:	0964      	lsrs	r4, r4, #5
 8000c08:	f023 031f 	bic.w	r3, r3, #31
 8000c0c:	4905      	ldr	r1, [pc, #20]	; (8000c24 <region_init+0x30>)
 8000c0e:	ea43 0344 	orr.w	r3, r3, r4, lsl #1
 8000c12:	f043 0301 	orr.w	r3, r3, #1
 8000c16:	f8c1 0098 	str.w	r0, [r1, #152]	; 0x98
 8000c1a:	f8c1 209c 	str.w	r2, [r1, #156]	; 0x9c
 8000c1e:	f8c1 30a0 	str.w	r3, [r1, #160]	; 0xa0
 8000c22:	bd10      	pop	{r4, pc}
 8000c24:	e000ed00 	.word	0xe000ed00

08000c28 <region_allocate_and_init>:
 8000c28:	b510      	push	{r4, lr}
 8000c2a:	4b07      	ldr	r3, [pc, #28]	; (8000c48 <region_allocate_and_init+0x20>)
 8000c2c:	f8d3 3090 	ldr.w	r3, [r3, #144]	; 0x90
 8000c30:	f3c3 2307 	ubfx	r3, r3, #8, #8
 8000c34:	3b01      	subs	r3, #1
 8000c36:	4298      	cmp	r0, r3
 8000c38:	d802      	bhi.n	8000c40 <region_allocate_and_init+0x18>
 8000c3a:	f7ff ffdb 	bl	8000bf4 <region_init>
 8000c3e:	bd10      	pop	{r4, pc}
 8000c40:	f06f 0015 	mvn.w	r0, #21
 8000c44:	e7fb      	b.n	8000c3e <region_allocate_and_init+0x16>
 8000c46:	bf00      	nop
 8000c48:	e000ed00 	.word	0xe000ed00

08000c4c <mpu_configure_regions_and_partition.constprop.0>:
 8000c4c:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
 8000c50:	460f      	mov	r7, r1
 8000c52:	4614      	mov	r4, r2
 8000c54:	4606      	mov	r6, r0
 8000c56:	f04f 0800 	mov.w	r8, #0
 8000c5a:	4d4d      	ldr	r5, [pc, #308]	; (8000d90 <mpu_configure_regions_and_partition.constprop.0+0x144>)
 8000c5c:	b085      	sub	sp, #20
 8000c5e:	45b8      	cmp	r8, r7
 8000c60:	f280 8092 	bge.w	8000d88 <mpu_configure_regions_and_partition.constprop.0+0x13c>
 8000c64:	f8d6 9004 	ldr.w	r9, [r6, #4]
 8000c68:	f1b9 0f00 	cmp.w	r9, #0
 8000c6c:	d036      	beq.n	8000cdc <mpu_configure_regions_and_partition.constprop.0+0x90>
 8000c6e:	f1b9 0f1f 	cmp.w	r9, #31
 8000c72:	f240 8087 	bls.w	8000d84 <mpu_configure_regions_and_partition.constprop.0+0x138>
 8000c76:	f019 0f1f 	tst.w	r9, #31
 8000c7a:	f040 8083 	bne.w	8000d84 <mpu_configure_regions_and_partition.constprop.0+0x138>
 8000c7e:	f8d6 a000 	ldr.w	sl, [r6]
 8000c82:	f01a 0f1f 	tst.w	sl, #31
 8000c86:	d17d      	bne.n	8000d84 <mpu_configure_regions_and_partition.constprop.0+0x138>
 8000c88:	4650      	mov	r0, sl
 8000c8a:	f002 f945 	bl	8002f18 <arm_cmse_mpu_region_get>
 8000c8e:	4683      	mov	fp, r0
 8000c90:	eb09 000a 	add.w	r0, r9, sl
 8000c94:	3801      	subs	r0, #1
 8000c96:	f002 f93f 	bl	8002f18 <arm_cmse_mpu_region_get>
 8000c9a:	4583      	cmp	fp, r0
 8000c9c:	d172      	bne.n	8000d84 <mpu_configure_regions_and_partition.constprop.0+0x138>
 8000c9e:	f11b 0f16 	cmn.w	fp, #22
 8000ca2:	d06f      	beq.n	8000d84 <mpu_configure_regions_and_partition.constprop.0+0x138>
 8000ca4:	455c      	cmp	r4, fp
 8000ca6:	dd6d      	ble.n	8000d84 <mpu_configure_regions_and_partition.constprop.0+0x138>
 8000ca8:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
 8000cac:	f8d5 109c 	ldr.w	r1, [r5, #156]	; 0x9c
 8000cb0:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
 8000cb4:	f8d5 30a0 	ldr.w	r3, [r5, #160]	; 0xa0
 8000cb8:	f021 011f 	bic.w	r1, r1, #31
 8000cbc:	f043 0a1f 	orr.w	sl, r3, #31
 8000cc0:	e9d6 3200 	ldrd	r3, r2, [r6]
 8000cc4:	441a      	add	r2, r3
 8000cc6:	4299      	cmp	r1, r3
 8000cc8:	f102 39ff 	add.w	r9, r2, #4294967295	; 0xffffffff
 8000ccc:	d11e      	bne.n	8000d0c <mpu_configure_regions_and_partition.constprop.0+0xc0>
 8000cce:	45ca      	cmp	sl, r9
 8000cd0:	d108      	bne.n	8000ce4 <mpu_configure_regions_and_partition.constprop.0+0x98>
 8000cd2:	4631      	mov	r1, r6
 8000cd4:	fa5f f08b 	uxtb.w	r0, fp
 8000cd8:	f002 f927 	bl	8002f2a <mpu_configure_region>
 8000cdc:	f108 0801 	add.w	r8, r8, #1
 8000ce0:	360c      	adds	r6, #12
 8000ce2:	e7bc      	b.n	8000c5e <mpu_configure_regions_and_partition.constprop.0+0x12>
 8000ce4:	4631      	mov	r1, r6
 8000ce6:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
 8000cea:	f8d5 309c 	ldr.w	r3, [r5, #156]	; 0x9c
 8000cee:	f022 021f 	bic.w	r2, r2, #31
 8000cf2:	f003 031f 	and.w	r3, r3, #31
 8000cf6:	4313      	orrs	r3, r2
 8000cf8:	f8c5 309c 	str.w	r3, [r5, #156]	; 0x9c
 8000cfc:	b2e0      	uxtb	r0, r4
 8000cfe:	f002 f914 	bl	8002f2a <mpu_configure_region>
 8000d02:	f110 0f16 	cmn.w	r0, #22
 8000d06:	d03d      	beq.n	8000d84 <mpu_configure_regions_and_partition.constprop.0+0x138>
 8000d08:	1c44      	adds	r4, r0, #1
 8000d0a:	e7e7      	b.n	8000cdc <mpu_configure_regions_and_partition.constprop.0+0x90>
 8000d0c:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
 8000d10:	f8d5 20a0 	ldr.w	r2, [r5, #160]	; 0xa0
 8000d14:	3b01      	subs	r3, #1
 8000d16:	f023 031f 	bic.w	r3, r3, #31
 8000d1a:	f002 021f 	and.w	r2, r2, #31
 8000d1e:	4313      	orrs	r3, r2
 8000d20:	45ca      	cmp	sl, r9
 8000d22:	4631      	mov	r1, r6
 8000d24:	b2e0      	uxtb	r0, r4
 8000d26:	f8c5 30a0 	str.w	r3, [r5, #160]	; 0xa0
 8000d2a:	d0e8      	beq.n	8000cfe <mpu_configure_regions_and_partition.constprop.0+0xb2>
 8000d2c:	f002 f8fd 	bl	8002f2a <mpu_configure_region>
 8000d30:	f110 0f16 	cmn.w	r0, #22
 8000d34:	d026      	beq.n	8000d84 <mpu_configure_regions_and_partition.constprop.0+0x138>
 8000d36:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
 8000d3a:	f8d5 209c 	ldr.w	r2, [r5, #156]	; 0x9c
 8000d3e:	f89d 3008 	ldrb.w	r3, [sp, #8]
 8000d42:	f10a 3aff 	add.w	sl, sl, #4294967295	; 0xffffffff
 8000d46:	f362 0304 	bfi	r3, r2, #0, #5
 8000d4a:	f88d 3008 	strb.w	r3, [sp, #8]
 8000d4e:	f8d5 30a0 	ldr.w	r3, [r5, #160]	; 0xa0
 8000d52:	f89d 2008 	ldrb.w	r2, [sp, #8]
 8000d56:	085b      	lsrs	r3, r3, #1
 8000d58:	f363 1247 	bfi	r2, r3, #5, #3
 8000d5c:	f88d 2008 	strb.w	r2, [sp, #8]
 8000d60:	e9d6 3200 	ldrd	r3, r2, [r6]
 8000d64:	4413      	add	r3, r2
 8000d66:	9300      	str	r3, [sp, #0]
 8000d68:	f023 031f 	bic.w	r3, r3, #31
 8000d6c:	4453      	add	r3, sl
 8000d6e:	eba3 0309 	sub.w	r3, r3, r9
 8000d72:	3001      	adds	r0, #1
 8000d74:	f023 031f 	bic.w	r3, r3, #31
 8000d78:	4669      	mov	r1, sp
 8000d7a:	b2c0      	uxtb	r0, r0
 8000d7c:	9303      	str	r3, [sp, #12]
 8000d7e:	f7ff ff53 	bl	8000c28 <region_allocate_and_init>
 8000d82:	e7be      	b.n	8000d02 <mpu_configure_regions_and_partition.constprop.0+0xb6>
 8000d84:	f06f 0415 	mvn.w	r4, #21
 8000d88:	4620      	mov	r0, r4
 8000d8a:	b005      	add	sp, #20
 8000d8c:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
 8000d90:	e000ed00 	.word	0xe000ed00

08000d94 <arm_core_mpu_enable>:
 8000d94:	2205      	movs	r2, #5
 8000d96:	4b04      	ldr	r3, [pc, #16]	; (8000da8 <arm_core_mpu_enable+0x14>)
 8000d98:	f8c3 2094 	str.w	r2, [r3, #148]	; 0x94
 8000d9c:	f3bf 8f4f 	dsb	sy
 8000da0:	f3bf 8f6f 	isb	sy
 8000da4:	4770      	bx	lr
 8000da6:	bf00      	nop
 8000da8:	e000ed00 	.word	0xe000ed00

08000dac <arm_core_mpu_disable>:
 8000dac:	f3bf 8f5f 	dmb	sy
 8000db0:	2200      	movs	r2, #0
 8000db2:	4b02      	ldr	r3, [pc, #8]	; (8000dbc <arm_core_mpu_disable+0x10>)
 8000db4:	f8c3 2094 	str.w	r2, [r3, #148]	; 0x94
 8000db8:	4770      	bx	lr
 8000dba:	bf00      	nop
 8000dbc:	e000ed00 	.word	0xe000ed00

08000dc0 <arm_core_mpu_configure_static_mpu_regions>:
 8000dc0:	b510      	push	{r4, lr}
 8000dc2:	4c03      	ldr	r4, [pc, #12]	; (8000dd0 <arm_core_mpu_configure_static_mpu_regions+0x10>)
 8000dc4:	7822      	ldrb	r2, [r4, #0]
 8000dc6:	f7ff ff41 	bl	8000c4c <mpu_configure_regions_and_partition.constprop.0>
 8000dca:	7020      	strb	r0, [r4, #0]
 8000dcc:	bd10      	pop	{r4, pc}
 8000dce:	bf00      	nop
 8000dd0:	200003a8 	.word	0x200003a8

08000dd4 <arm_core_mpu_mark_areas_for_dynamic_regions>:
 8000dd4:	e92d 4ff7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
 8000dd8:	4d29      	ldr	r5, [pc, #164]	; (8000e80 <arm_core_mpu_mark_areas_for_dynamic_regions+0xac>)
 8000dda:	468a      	mov	sl, r1
 8000ddc:	4606      	mov	r6, r0
 8000dde:	f04f 0800 	mov.w	r8, #0
 8000de2:	46ab      	mov	fp, r5
 8000de4:	4f27      	ldr	r7, [pc, #156]	; (8000e84 <arm_core_mpu_mark_areas_for_dynamic_regions+0xb0>)
 8000de6:	45d0      	cmp	r8, sl
 8000de8:	da1b      	bge.n	8000e22 <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
 8000dea:	f8d6 9004 	ldr.w	r9, [r6, #4]
 8000dee:	f1b9 0f00 	cmp.w	r9, #0
 8000df2:	d03f      	beq.n	8000e74 <arm_core_mpu_mark_areas_for_dynamic_regions+0xa0>
 8000df4:	6831      	ldr	r1, [r6, #0]
 8000df6:	4608      	mov	r0, r1
 8000df8:	9101      	str	r1, [sp, #4]
 8000dfa:	f002 f88d 	bl	8002f18 <arm_cmse_mpu_region_get>
 8000dfe:	9901      	ldr	r1, [sp, #4]
 8000e00:	4604      	mov	r4, r0
 8000e02:	eb09 0001 	add.w	r0, r9, r1
 8000e06:	3801      	subs	r0, #1
 8000e08:	f002 f886 	bl	8002f18 <arm_cmse_mpu_region_get>
 8000e0c:	4284      	cmp	r4, r0
 8000e0e:	f04f 0214 	mov.w	r2, #20
 8000e12:	4b1d      	ldr	r3, [pc, #116]	; (8000e88 <arm_core_mpu_mark_areas_for_dynamic_regions+0xb4>)
 8000e14:	d008      	beq.n	8000e28 <arm_core_mpu_mark_areas_for_dynamic_regions+0x54>
 8000e16:	fb02 f308 	mul.w	r3, r2, r8
 8000e1a:	f06f 0215 	mvn.w	r2, #21
 8000e1e:	f84b 2003 	str.w	r2, [fp, r3]
 8000e22:	b003      	add	sp, #12
 8000e24:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
 8000e28:	f114 0f16 	cmn.w	r4, #22
 8000e2c:	602c      	str	r4, [r5, #0]
 8000e2e:	d0f8      	beq.n	8000e22 <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
 8000e30:	7819      	ldrb	r1, [r3, #0]
 8000e32:	42a1      	cmp	r1, r4
 8000e34:	ddf5      	ble.n	8000e22 <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
 8000e36:	fb02 b008 	mla	r0, r2, r8, fp
 8000e3a:	f8c7 4098 	str.w	r4, [r7, #152]	; 0x98
 8000e3e:	f8c7 4098 	str.w	r4, [r7, #152]	; 0x98
 8000e42:	f8d7 409c 	ldr.w	r4, [r7, #156]	; 0x9c
 8000e46:	f100 0108 	add.w	r1, r0, #8
 8000e4a:	7b00      	ldrb	r0, [r0, #12]
 8000e4c:	f364 0004 	bfi	r0, r4, #0, #5
 8000e50:	7108      	strb	r0, [r1, #4]
 8000e52:	f8d7 00a0 	ldr.w	r0, [r7, #160]	; 0xa0
 8000e56:	790c      	ldrb	r4, [r1, #4]
 8000e58:	0840      	lsrs	r0, r0, #1
 8000e5a:	f360 1447 	bfi	r4, r0, #5, #3
 8000e5e:	710c      	strb	r4, [r1, #4]
 8000e60:	f8d7 109c 	ldr.w	r1, [r7, #156]	; 0x9c
 8000e64:	f021 011f 	bic.w	r1, r1, #31
 8000e68:	6069      	str	r1, [r5, #4]
 8000e6a:	f8d7 10a0 	ldr.w	r1, [r7, #160]	; 0xa0
 8000e6e:	f021 011f 	bic.w	r1, r1, #31
 8000e72:	6129      	str	r1, [r5, #16]
 8000e74:	f108 0801 	add.w	r8, r8, #1
 8000e78:	3514      	adds	r5, #20
 8000e7a:	360c      	adds	r6, #12
 8000e7c:	e7b3      	b.n	8000de6 <arm_core_mpu_mark_areas_for_dynamic_regions+0x12>
 8000e7e:	bf00      	nop
 8000e80:	2000022c 	.word	0x2000022c
 8000e84:	e000ed00 	.word	0xe000ed00
 8000e88:	200003a8 	.word	0x200003a8

08000e8c <z_arm_mpu_init>:
 8000e8c:	b5f0      	push	{r4, r5, r6, r7, lr}
 8000e8e:	4941      	ldr	r1, [pc, #260]	; (8000f94 <z_arm_mpu_init+0x108>)
 8000e90:	4c41      	ldr	r4, [pc, #260]	; (8000f98 <z_arm_mpu_init+0x10c>)
 8000e92:	f8d1 3090 	ldr.w	r3, [r1, #144]	; 0x90
 8000e96:	6825      	ldr	r5, [r4, #0]
 8000e98:	f3c3 2307 	ubfx	r3, r3, #8, #8
 8000e9c:	429d      	cmp	r5, r3
 8000e9e:	b087      	sub	sp, #28
 8000ea0:	d875      	bhi.n	8000f8e <z_arm_mpu_init+0x102>
 8000ea2:	2000      	movs	r0, #0
 8000ea4:	f7ff ff82 	bl	8000dac <arm_core_mpu_disable>
 8000ea8:	4b3c      	ldr	r3, [pc, #240]	; (8000f9c <z_arm_mpu_init+0x110>)
 8000eaa:	f8c1 30c0 	str.w	r3, [r1, #192]	; 0xc0
 8000eae:	4285      	cmp	r5, r0
 8000eb0:	d116      	bne.n	8000ee0 <z_arm_mpu_init+0x54>
 8000eb2:	4c3b      	ldr	r4, [pc, #236]	; (8000fa0 <z_arm_mpu_init+0x114>)
 8000eb4:	a801      	add	r0, sp, #4
 8000eb6:	7025      	strb	r5, [r4, #0]
 8000eb8:	f7ff fbb6 	bl	8000628 <mem_attr_get_regions>
 8000ebc:	2500      	movs	r5, #0
 8000ebe:	4606      	mov	r6, r0
 8000ec0:	4f38      	ldr	r7, [pc, #224]	; (8000fa4 <z_arm_mpu_init+0x118>)
 8000ec2:	42ae      	cmp	r6, r5
 8000ec4:	d113      	bne.n	8000eee <z_arm_mpu_init+0x62>
 8000ec6:	2000      	movs	r0, #0
 8000ec8:	7823      	ldrb	r3, [r4, #0]
 8000eca:	4932      	ldr	r1, [pc, #200]	; (8000f94 <z_arm_mpu_init+0x108>)
 8000ecc:	f8d1 2090 	ldr.w	r2, [r1, #144]	; 0x90
 8000ed0:	f3c2 2207 	ubfx	r2, r2, #8, #8
 8000ed4:	4293      	cmp	r3, r2
 8000ed6:	db54      	blt.n	8000f82 <z_arm_mpu_init+0xf6>
 8000ed8:	f7ff ff5c 	bl	8000d94 <arm_core_mpu_enable>
 8000edc:	2000      	movs	r0, #0
 8000ede:	e02f      	b.n	8000f40 <z_arm_mpu_init+0xb4>
 8000ee0:	6861      	ldr	r1, [r4, #4]
 8000ee2:	eb01 1100 	add.w	r1, r1, r0, lsl #4
 8000ee6:	f7ff fe85 	bl	8000bf4 <region_init>
 8000eea:	3001      	adds	r0, #1
 8000eec:	e7df      	b.n	8000eae <z_arm_mpu_init+0x22>
 8000eee:	9901      	ldr	r1, [sp, #4]
 8000ef0:	0128      	lsls	r0, r5, #4
 8000ef2:	eb01 1305 	add.w	r3, r1, r5, lsl #4
 8000ef6:	68da      	ldr	r2, [r3, #12]
 8000ef8:	403a      	ands	r2, r7
 8000efa:	f5b2 1f00 	cmp.w	r2, #2097152	; 0x200000
 8000efe:	d021      	beq.n	8000f44 <z_arm_mpu_init+0xb8>
 8000f00:	f5b2 0f80 	cmp.w	r2, #4194304	; 0x400000
 8000f04:	d02b      	beq.n	8000f5e <z_arm_mpu_init+0xd2>
 8000f06:	f5b2 1f80 	cmp.w	r2, #1048576	; 0x100000
 8000f0a:	d138      	bne.n	8000f7e <z_arm_mpu_init+0xf2>
 8000f0c:	685a      	ldr	r2, [r3, #4]
 8000f0e:	689b      	ldr	r3, [r3, #8]
 8000f10:	5809      	ldr	r1, [r1, r0]
 8000f12:	3b01      	subs	r3, #1
 8000f14:	f022 001f 	bic.w	r0, r2, #31
 8000f18:	4403      	add	r3, r0
 8000f1a:	2001      	movs	r0, #1
 8000f1c:	4684      	mov	ip, r0
 8000f1e:	f023 031f 	bic.w	r3, r3, #31
 8000f22:	ea40 104c 	orr.w	r0, r0, ip, lsl #5
 8000f26:	e9cd 2102 	strd	r2, r1, [sp, #8]
 8000f2a:	f88d 0010 	strb.w	r0, [sp, #16]
 8000f2e:	a902      	add	r1, sp, #8
 8000f30:	7820      	ldrb	r0, [r4, #0]
 8000f32:	9305      	str	r3, [sp, #20]
 8000f34:	f7ff fe78 	bl	8000c28 <region_allocate_and_init>
 8000f38:	2800      	cmp	r0, #0
 8000f3a:	da1d      	bge.n	8000f78 <z_arm_mpu_init+0xec>
 8000f3c:	f06f 0015 	mvn.w	r0, #21
 8000f40:	b007      	add	sp, #28
 8000f42:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8000f44:	685a      	ldr	r2, [r3, #4]
 8000f46:	689b      	ldr	r3, [r3, #8]
 8000f48:	5809      	ldr	r1, [r1, r0]
 8000f4a:	3b01      	subs	r3, #1
 8000f4c:	f022 001f 	bic.w	r0, r2, #31
 8000f50:	4403      	add	r3, r0
 8000f52:	f04f 0c02 	mov.w	ip, #2
 8000f56:	2001      	movs	r0, #1
 8000f58:	f023 031f 	bic.w	r3, r3, #31
 8000f5c:	e7e1      	b.n	8000f22 <z_arm_mpu_init+0x96>
 8000f5e:	685a      	ldr	r2, [r3, #4]
 8000f60:	689b      	ldr	r3, [r3, #8]
 8000f62:	5809      	ldr	r1, [r1, r0]
 8000f64:	3b01      	subs	r3, #1
 8000f66:	f022 001f 	bic.w	r0, r2, #31
 8000f6a:	4403      	add	r3, r0
 8000f6c:	f04f 0c00 	mov.w	ip, #0
 8000f70:	2006      	movs	r0, #6
 8000f72:	f023 031f 	bic.w	r3, r3, #31
 8000f76:	e7d4      	b.n	8000f22 <z_arm_mpu_init+0x96>
 8000f78:	7823      	ldrb	r3, [r4, #0]
 8000f7a:	3301      	adds	r3, #1
 8000f7c:	7023      	strb	r3, [r4, #0]
 8000f7e:	3501      	adds	r5, #1
 8000f80:	e79f      	b.n	8000ec2 <z_arm_mpu_init+0x36>
 8000f82:	f8c1 3098 	str.w	r3, [r1, #152]	; 0x98
 8000f86:	f8c1 00a0 	str.w	r0, [r1, #160]	; 0xa0
 8000f8a:	3301      	adds	r3, #1
 8000f8c:	e79e      	b.n	8000ecc <z_arm_mpu_init+0x40>
 8000f8e:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
 8000f92:	e7d5      	b.n	8000f40 <z_arm_mpu_init+0xb4>
 8000f94:	e000ed00 	.word	0xe000ed00
 8000f98:	08003ef8 	.word	0x08003ef8
 8000f9c:	0044ffaa 	.word	0x0044ffaa
 8000fa0:	200003a8 	.word	0x200003a8
 8000fa4:	fff00000 	.word	0xfff00000

08000fa8 <z_impl_zephyr_fputc>:
 8000fa8:	b508      	push	{r3, lr}
 8000faa:	4b02      	ldr	r3, [pc, #8]	; (8000fb4 <z_impl_zephyr_fputc+0xc>)
 8000fac:	681b      	ldr	r3, [r3, #0]
 8000fae:	4798      	blx	r3
 8000fb0:	2000      	movs	r0, #0
 8000fb2:	bd08      	pop	{r3, pc}
 8000fb4:	20000240 	.word	0x20000240

08000fb8 <__stdout_hook_install>:
 8000fb8:	4b03      	ldr	r3, [pc, #12]	; (8000fc8 <__stdout_hook_install+0x10>)
 8000fba:	4a04      	ldr	r2, [pc, #16]	; (8000fcc <__stdout_hook_install+0x14>)
 8000fbc:	6018      	str	r0, [r3, #0]
 8000fbe:	7893      	ldrb	r3, [r2, #2]
 8000fc0:	f043 0302 	orr.w	r3, r3, #2
 8000fc4:	7093      	strb	r3, [r2, #2]
 8000fc6:	4770      	bx	lr
 8000fc8:	20000240 	.word	0x20000240
 8000fcc:	20000004 	.word	0x20000004

08000fd0 <malloc_prepare>:
 8000fd0:	b508      	push	{r3, lr}
 8000fd2:	4906      	ldr	r1, [pc, #24]	; (8000fec <malloc_prepare+0x1c>)
 8000fd4:	4806      	ldr	r0, [pc, #24]	; (8000ff0 <malloc_prepare+0x20>)
 8000fd6:	f021 0107 	bic.w	r1, r1, #7
 8000fda:	f1c1 5200 	rsb	r2, r1, #536870912	; 0x20000000
 8000fde:	f502 3240 	add.w	r2, r2, #196608	; 0x30000
 8000fe2:	f001 ff1f 	bl	8002e24 <sys_heap_init>
 8000fe6:	2000      	movs	r0, #0
 8000fe8:	bd08      	pop	{r3, pc}
 8000fea:	bf00      	nop
 8000fec:	200010f7 	.word	0x200010f7
 8000ff0:	20000244 	.word	0x20000244

08000ff4 <stm32_exti_isr>:
 8000ff4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 8000ff6:	4605      	mov	r5, r0
 8000ff8:	2400      	movs	r4, #0
 8000ffa:	4e10      	ldr	r6, [pc, #64]	; (800103c <stm32_exti_isr+0x48>)
 8000ffc:	4f10      	ldr	r7, [pc, #64]	; (8001040 <stm32_exti_isr+0x4c>)
 8000ffe:	2301      	movs	r3, #1
 8001000:	782a      	ldrb	r2, [r5, #0]
 8001002:	fa52 f284 	uxtab	r2, r2, r4
 8001006:	b2d1      	uxtb	r1, r2
 8001008:	fa03 f001 	lsl.w	r0, r3, r1
 800100c:	68f3      	ldr	r3, [r6, #12]
 800100e:	ea30 0303 	bics.w	r3, r0, r3
 8001012:	d003      	beq.n	800101c <stm32_exti_isr+0x28>
 8001014:	6933      	ldr	r3, [r6, #16]
 8001016:	ea30 0303 	bics.w	r3, r0, r3
 800101a:	d108      	bne.n	800102e <stm32_exti_isr+0x3a>
 800101c:	60f0      	str	r0, [r6, #12]
 800101e:	6130      	str	r0, [r6, #16]
 8001020:	f857 3032 	ldr.w	r3, [r7, r2, lsl #3]
 8001024:	b11b      	cbz	r3, 800102e <stm32_exti_isr+0x3a>
 8001026:	eb07 02c2 	add.w	r2, r7, r2, lsl #3
 800102a:	6851      	ldr	r1, [r2, #4]
 800102c:	4798      	blx	r3
 800102e:	786a      	ldrb	r2, [r5, #1]
 8001030:	3401      	adds	r4, #1
 8001032:	b2e3      	uxtb	r3, r4
 8001034:	429a      	cmp	r2, r3
 8001036:	d2e2      	bcs.n	8000ffe <stm32_exti_isr+0xa>
 8001038:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 800103a:	bf00      	nop
 800103c:	4002f400 	.word	0x4002f400
 8001040:	20000250 	.word	0x20000250

08001044 <stm32_fill_irq_table.constprop.0>:
 8001044:	4b01      	ldr	r3, [pc, #4]	; (800104c <stm32_fill_irq_table.constprop.0+0x8>)
 8001046:	5419      	strb	r1, [r3, r0]
 8001048:	4770      	bx	lr
 800104a:	bf00      	nop
 800104c:	20000040 	.word	0x20000040

08001050 <stm32_gpio_intc_enable_line>:
 8001050:	4603      	mov	r3, r0
 8001052:	b170      	cbz	r0, 8001072 <stm32_gpio_intc_enable_line+0x22>
 8001054:	fab0 f280 	clz	r2, r0
 8001058:	f1c2 021f 	rsb	r2, r2, #31
 800105c:	b2d2      	uxtb	r2, r2
 800105e:	4906      	ldr	r1, [pc, #24]	; (8001078 <stm32_gpio_intc_enable_line+0x28>)
 8001060:	5688      	ldrsb	r0, [r1, r2]
 8001062:	4a06      	ldr	r2, [pc, #24]	; (800107c <stm32_gpio_intc_enable_line+0x2c>)
 8001064:	f8d2 1080 	ldr.w	r1, [r2, #128]	; 0x80
 8001068:	430b      	orrs	r3, r1
 800106a:	f8c2 3080 	str.w	r3, [r2, #128]	; 0x80
 800106e:	f7ff bcf9 	b.w	8000a64 <arch_irq_enable>
 8001072:	22ff      	movs	r2, #255	; 0xff
 8001074:	e7f3      	b.n	800105e <stm32_gpio_intc_enable_line+0xe>
 8001076:	bf00      	nop
 8001078:	20000040 	.word	0x20000040
 800107c:	4002f400 	.word	0x4002f400

08001080 <stm32_gpio_intc_disable_line>:
 8001080:	4a03      	ldr	r2, [pc, #12]	; (8001090 <stm32_gpio_intc_disable_line+0x10>)
 8001082:	f8d2 3080 	ldr.w	r3, [r2, #128]	; 0x80
 8001086:	ea23 0300 	bic.w	r3, r3, r0
 800108a:	f8c2 3080 	str.w	r3, [r2, #128]	; 0x80
 800108e:	4770      	bx	lr
 8001090:	4002f400 	.word	0x4002f400

08001094 <stm32_gpio_intc_select_line_trigger>:
 8001094:	2903      	cmp	r1, #3
 8001096:	d821      	bhi.n	80010dc <stm32_gpio_intc_select_line_trigger+0x48>
 8001098:	e8df f001 	tbb	[pc, r1]
 800109c:	19100c02 	.word	0x19100c02
 80010a0:	4b0f      	ldr	r3, [pc, #60]	; (80010e0 <stm32_gpio_intc_select_line_trigger+0x4c>)
 80010a2:	681a      	ldr	r2, [r3, #0]
 80010a4:	ea22 0200 	bic.w	r2, r2, r0
 80010a8:	601a      	str	r2, [r3, #0]
 80010aa:	685a      	ldr	r2, [r3, #4]
 80010ac:	ea22 0200 	bic.w	r2, r2, r0
 80010b0:	605a      	str	r2, [r3, #4]
 80010b2:	4770      	bx	lr
 80010b4:	4b0a      	ldr	r3, [pc, #40]	; (80010e0 <stm32_gpio_intc_select_line_trigger+0x4c>)
 80010b6:	681a      	ldr	r2, [r3, #0]
 80010b8:	4302      	orrs	r2, r0
 80010ba:	e7f5      	b.n	80010a8 <stm32_gpio_intc_select_line_trigger+0x14>
 80010bc:	4b08      	ldr	r3, [pc, #32]	; (80010e0 <stm32_gpio_intc_select_line_trigger+0x4c>)
 80010be:	685a      	ldr	r2, [r3, #4]
 80010c0:	4302      	orrs	r2, r0
 80010c2:	605a      	str	r2, [r3, #4]
 80010c4:	681a      	ldr	r2, [r3, #0]
 80010c6:	ea22 0200 	bic.w	r2, r2, r0
 80010ca:	601a      	str	r2, [r3, #0]
 80010cc:	4770      	bx	lr
 80010ce:	4b04      	ldr	r3, [pc, #16]	; (80010e0 <stm32_gpio_intc_select_line_trigger+0x4c>)
 80010d0:	681a      	ldr	r2, [r3, #0]
 80010d2:	4302      	orrs	r2, r0
 80010d4:	601a      	str	r2, [r3, #0]
 80010d6:	685a      	ldr	r2, [r3, #4]
 80010d8:	4310      	orrs	r0, r2
 80010da:	6058      	str	r0, [r3, #4]
 80010dc:	4770      	bx	lr
 80010de:	bf00      	nop
 80010e0:	4002f400 	.word	0x4002f400

080010e4 <stm32_gpio_intc_set_irq_callback>:
 80010e4:	b530      	push	{r4, r5, lr}
 80010e6:	b1b0      	cbz	r0, 8001116 <stm32_gpio_intc_set_irq_callback+0x32>
 80010e8:	fab0 f380 	clz	r3, r0
 80010ec:	f1c3 031f 	rsb	r3, r3, #31
 80010f0:	b2db      	uxtb	r3, r3
 80010f2:	480b      	ldr	r0, [pc, #44]	; (8001120 <stm32_gpio_intc_set_irq_callback+0x3c>)
 80010f4:	f850 4033 	ldr.w	r4, [r0, r3, lsl #3]
 80010f8:	428c      	cmp	r4, r1
 80010fa:	d104      	bne.n	8001106 <stm32_gpio_intc_set_irq_callback+0x22>
 80010fc:	eb00 05c3 	add.w	r5, r0, r3, lsl #3
 8001100:	686d      	ldr	r5, [r5, #4]
 8001102:	4295      	cmp	r5, r2
 8001104:	d005      	beq.n	8001112 <stm32_gpio_intc_set_irq_callback+0x2e>
 8001106:	b944      	cbnz	r4, 800111a <stm32_gpio_intc_set_irq_callback+0x36>
 8001108:	f840 1033 	str.w	r1, [r0, r3, lsl #3]
 800110c:	eb00 00c3 	add.w	r0, r0, r3, lsl #3
 8001110:	6042      	str	r2, [r0, #4]
 8001112:	2000      	movs	r0, #0
 8001114:	bd30      	pop	{r4, r5, pc}
 8001116:	23ff      	movs	r3, #255	; 0xff
 8001118:	e7eb      	b.n	80010f2 <stm32_gpio_intc_set_irq_callback+0xe>
 800111a:	f06f 000f 	mvn.w	r0, #15
 800111e:	e7f9      	b.n	8001114 <stm32_gpio_intc_set_irq_callback+0x30>
 8001120:	20000250 	.word	0x20000250

08001124 <stm32_gpio_intc_remove_irq_callback>:
 8001124:	b160      	cbz	r0, 8001140 <stm32_gpio_intc_remove_irq_callback+0x1c>
 8001126:	fab0 f380 	clz	r3, r0
 800112a:	f1c3 031f 	rsb	r3, r3, #31
 800112e:	b2db      	uxtb	r3, r3
 8001130:	2100      	movs	r1, #0
 8001132:	4a04      	ldr	r2, [pc, #16]	; (8001144 <stm32_gpio_intc_remove_irq_callback+0x20>)
 8001134:	f842 1033 	str.w	r1, [r2, r3, lsl #3]
 8001138:	eb02 02c3 	add.w	r2, r2, r3, lsl #3
 800113c:	6051      	str	r1, [r2, #4]
 800113e:	4770      	bx	lr
 8001140:	23ff      	movs	r3, #255	; 0xff
 8001142:	e7f5      	b.n	8001130 <stm32_gpio_intc_remove_irq_callback+0xc>
 8001144:	20000250 	.word	0x20000250

08001148 <stm32_exti_get_line_src_port>:
 8001148:	00c3      	lsls	r3, r0, #3
 800114a:	4a07      	ldr	r2, [pc, #28]	; (8001168 <stm32_exti_get_line_src_port+0x20>)
 800114c:	f3c0 0081 	ubfx	r0, r0, #2, #2
 8001150:	3018      	adds	r0, #24
 8001152:	f852 2020 	ldr.w	r2, [r2, r0, lsl #2]
 8001156:	f003 0018 	and.w	r0, r3, #24
 800115a:	2307      	movs	r3, #7
 800115c:	4083      	lsls	r3, r0
 800115e:	4013      	ands	r3, r2
 8001160:	fa23 f000 	lsr.w	r0, r3, r0
 8001164:	4770      	bx	lr
 8001166:	bf00      	nop
 8001168:	4002f400 	.word	0x4002f400

0800116c <stm32_clock_control_get_subsys_rate>:
 800116c:	b510      	push	{r4, lr}
 800116e:	4b21      	ldr	r3, [pc, #132]	; (80011f4 <stm32_clock_control_get_subsys_rate+0x88>)
 8001170:	4614      	mov	r4, r2
 8001172:	6818      	ldr	r0, [r3, #0]
 8001174:	680b      	ldr	r3, [r1, #0]
 8001176:	2b07      	cmp	r3, #7
 8001178:	d015      	beq.n	80011a6 <stm32_clock_control_get_subsys_rate+0x3a>
 800117a:	2b0a      	cmp	r3, #10
 800117c:	d80a      	bhi.n	8001194 <stm32_clock_control_get_subsys_rate+0x28>
 800117e:	b193      	cbz	r3, 80011a6 <stm32_clock_control_get_subsys_rate+0x3a>
 8001180:	3b01      	subs	r3, #1
 8001182:	2b09      	cmp	r3, #9
 8001184:	d80f      	bhi.n	80011a6 <stm32_clock_control_get_subsys_rate+0x3a>
 8001186:	e8df f003 	tbb	[pc, r3]
 800118a:	1517      	.short	0x1517
 800118c:	2a322828 	.word	0x2a322828
 8001190:	22221a0e 	.word	0x22221a0e
 8001194:	2b58      	cmp	r3, #88	; 0x58
 8001196:	d00f      	beq.n	80011b8 <stm32_clock_control_get_subsys_rate+0x4c>
 8001198:	d808      	bhi.n	80011ac <stm32_clock_control_get_subsys_rate+0x40>
 800119a:	2b4c      	cmp	r3, #76	; 0x4c
 800119c:	d00c      	beq.n	80011b8 <stm32_clock_control_get_subsys_rate+0x4c>
 800119e:	2b50      	cmp	r3, #80	; 0x50
 80011a0:	d00a      	beq.n	80011b8 <stm32_clock_control_get_subsys_rate+0x4c>
 80011a2:	2b48      	cmp	r3, #72	; 0x48
 80011a4:	d008      	beq.n	80011b8 <stm32_clock_control_get_subsys_rate+0x4c>
 80011a6:	f06f 0085 	mvn.w	r0, #133	; 0x85
 80011aa:	e007      	b.n	80011bc <stm32_clock_control_get_subsys_rate+0x50>
 80011ac:	2b5c      	cmp	r3, #92	; 0x5c
 80011ae:	d003      	beq.n	80011b8 <stm32_clock_control_get_subsys_rate+0x4c>
 80011b0:	2b60      	cmp	r3, #96	; 0x60
 80011b2:	e7f7      	b.n	80011a4 <stm32_clock_control_get_subsys_rate+0x38>
 80011b4:	f44f 4000 	mov.w	r0, #32768	; 0x8000
 80011b8:	6020      	str	r0, [r4, #0]
 80011ba:	2000      	movs	r0, #0
 80011bc:	bd10      	pop	{r4, pc}
 80011be:	f000 f8ef 	bl	80013a0 <get_pllsrc_frequency>
 80011c2:	2337      	movs	r3, #55	; 0x37
 80011c4:	4358      	muls	r0, r3
 80011c6:	2307      	movs	r3, #7
 80011c8:	fbb0 f0f3 	udiv	r0, r0, r3
 80011cc:	e7f4      	b.n	80011b8 <stm32_clock_control_get_subsys_rate+0x4c>
 80011ce:	f000 f8e7 	bl	80013a0 <get_pllsrc_frequency>
 80011d2:	2337      	movs	r3, #55	; 0x37
 80011d4:	4358      	muls	r0, r3
 80011d6:	0840      	lsrs	r0, r0, #1
 80011d8:	e7ee      	b.n	80011b8 <stm32_clock_control_get_subsys_rate+0x4c>
 80011da:	2000      	movs	r0, #0
 80011dc:	e7ec      	b.n	80011b8 <stm32_clock_control_get_subsys_rate+0x4c>
 80011de:	4b06      	ldr	r3, [pc, #24]	; (80011f8 <stm32_clock_control_get_subsys_rate+0x8c>)
 80011e0:	4a06      	ldr	r2, [pc, #24]	; (80011fc <stm32_clock_control_get_subsys_rate+0x90>)
 80011e2:	681b      	ldr	r3, [r3, #0]
 80011e4:	f3c3 1303 	ubfx	r3, r3, #4, #4
 80011e8:	f852 0023 	ldr.w	r0, [r2, r3, lsl #2]
 80011ec:	e7e4      	b.n	80011b8 <stm32_clock_control_get_subsys_rate+0x4c>
 80011ee:	4804      	ldr	r0, [pc, #16]	; (8001200 <stm32_clock_control_get_subsys_rate+0x94>)
 80011f0:	e7e2      	b.n	80011b8 <stm32_clock_control_get_subsys_rate+0x4c>
 80011f2:	bf00      	nop
 80011f4:	20000034 	.word	0x20000034
 80011f8:	40021000 	.word	0x40021000
 80011fc:	08004100 	.word	0x08004100
 8001200:	02dc6c00 	.word	0x02dc6c00

08001204 <stm32_clock_control_init>:
 8001204:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 8001206:	4f61      	ldr	r7, [pc, #388]	; (800138c <stm32_clock_control_init+0x188>)
 8001208:	f000 f8e2 	bl	80013d0 <config_enable_default_clocks>
 800120c:	4638      	mov	r0, r7
 800120e:	f001 ffd0 	bl	80031b2 <config_regulator_voltage>
 8001212:	f000 fcc5 	bl	8001ba0 <HAL_RCC_GetSysClockFreq>
 8001216:	4c5e      	ldr	r4, [pc, #376]	; (8001390 <stm32_clock_control_init+0x18c>)
 8001218:	4a5e      	ldr	r2, [pc, #376]	; (8001394 <stm32_clock_control_init+0x190>)
 800121a:	68a3      	ldr	r3, [r4, #8]
 800121c:	7815      	ldrb	r5, [r2, #0]
 800121e:	f3c3 1303 	ubfx	r3, r3, #4, #4
 8001222:	5cd3      	ldrb	r3, [r2, r3]
 8001224:	fa47 f505 	asr.w	r5, r7, r5
 8001228:	fa20 f603 	lsr.w	r6, r0, r3
 800122c:	42ae      	cmp	r6, r5
 800122e:	d202      	bcs.n	8001236 <stm32_clock_control_init+0x32>
 8001230:	4628      	mov	r0, r5
 8001232:	f000 fd0d 	bl	8001c50 <LL_SetFlashLatency>
 8001236:	6823      	ldr	r3, [r4, #0]
 8001238:	f043 0308 	orr.w	r3, r3, #8
 800123c:	6023      	str	r3, [r4, #0]
 800123e:	6823      	ldr	r3, [r4, #0]
 8001240:	f023 03f0 	bic.w	r3, r3, #240	; 0xf0
 8001244:	f043 0360 	orr.w	r3, r3, #96	; 0x60
 8001248:	6023      	str	r3, [r4, #0]
 800124a:	6823      	ldr	r3, [r4, #0]
 800124c:	f043 0304 	orr.w	r3, r3, #4
 8001250:	6023      	str	r3, [r4, #0]
 8001252:	6863      	ldr	r3, [r4, #4]
 8001254:	f423 437f 	bic.w	r3, r3, #65280	; 0xff00
 8001258:	6063      	str	r3, [r4, #4]
 800125a:	6823      	ldr	r3, [r4, #0]
 800125c:	079b      	lsls	r3, r3, #30
 800125e:	d406      	bmi.n	800126e <stm32_clock_control_init+0x6a>
 8001260:	6823      	ldr	r3, [r4, #0]
 8001262:	f043 0301 	orr.w	r3, r3, #1
 8001266:	6023      	str	r3, [r4, #0]
 8001268:	6823      	ldr	r3, [r4, #0]
 800126a:	0798      	lsls	r0, r3, #30
 800126c:	d5fc      	bpl.n	8001268 <stm32_clock_control_init+0x64>
 800126e:	4b4a      	ldr	r3, [pc, #296]	; (8001398 <stm32_clock_control_init+0x194>)
 8001270:	681a      	ldr	r2, [r3, #0]
 8001272:	f442 7280 	orr.w	r2, r2, #256	; 0x100
 8001276:	601a      	str	r2, [r3, #0]
 8001278:	681a      	ldr	r2, [r3, #0]
 800127a:	05d1      	lsls	r1, r2, #23
 800127c:	d5fc      	bpl.n	8001278 <stm32_clock_control_init+0x74>
 800127e:	f8d4 3090 	ldr.w	r3, [r4, #144]	; 0x90
 8001282:	f043 0301 	orr.w	r3, r3, #1
 8001286:	f8c4 3090 	str.w	r3, [r4, #144]	; 0x90
 800128a:	f8d4 3090 	ldr.w	r3, [r4, #144]	; 0x90
 800128e:	079a      	lsls	r2, r3, #30
 8001290:	d5fb      	bpl.n	800128a <stm32_clock_control_init+0x86>
 8001292:	f8d4 3090 	ldr.w	r3, [r4, #144]	; 0x90
 8001296:	f043 0380 	orr.w	r3, r3, #128	; 0x80
 800129a:	f8c4 3090 	str.w	r3, [r4, #144]	; 0x90
 800129e:	f8d4 3090 	ldr.w	r3, [r4, #144]	; 0x90
 80012a2:	051b      	lsls	r3, r3, #20
 80012a4:	d5fb      	bpl.n	800129e <stm32_clock_control_init+0x9a>
 80012a6:	4a3c      	ldr	r2, [pc, #240]	; (8001398 <stm32_clock_control_init+0x194>)
 80012a8:	6813      	ldr	r3, [r2, #0]
 80012aa:	f423 7380 	bic.w	r3, r3, #256	; 0x100
 80012ae:	6013      	str	r3, [r2, #0]
 80012b0:	f8d4 3098 	ldr.w	r3, [r4, #152]	; 0x98
 80012b4:	f043 0301 	orr.w	r3, r3, #1
 80012b8:	f8c4 3098 	str.w	r3, [r4, #152]	; 0x98
 80012bc:	f8d4 3098 	ldr.w	r3, [r4, #152]	; 0x98
 80012c0:	0798      	lsls	r0, r3, #30
 80012c2:	d5fb      	bpl.n	80012bc <stm32_clock_control_init+0xb8>
 80012c4:	68a3      	ldr	r3, [r4, #8]
 80012c6:	f003 030c 	and.w	r3, r3, #12
 80012ca:	2b0c      	cmp	r3, #12
 80012cc:	d118      	bne.n	8001300 <stm32_clock_control_init+0xfc>
 80012ce:	6823      	ldr	r3, [r4, #0]
 80012d0:	0559      	lsls	r1, r3, #21
 80012d2:	d406      	bmi.n	80012e2 <stm32_clock_control_init+0xde>
 80012d4:	6823      	ldr	r3, [r4, #0]
 80012d6:	f443 7380 	orr.w	r3, r3, #256	; 0x100
 80012da:	6023      	str	r3, [r4, #0]
 80012dc:	6823      	ldr	r3, [r4, #0]
 80012de:	055a      	lsls	r2, r3, #21
 80012e0:	d5fc      	bpl.n	80012dc <stm32_clock_control_init+0xd8>
 80012e2:	68a3      	ldr	r3, [r4, #8]
 80012e4:	f023 0303 	bic.w	r3, r3, #3
 80012e8:	f043 0301 	orr.w	r3, r3, #1
 80012ec:	60a3      	str	r3, [r4, #8]
 80012ee:	68a3      	ldr	r3, [r4, #8]
 80012f0:	f003 030c 	and.w	r3, r3, #12
 80012f4:	2b04      	cmp	r3, #4
 80012f6:	d1fa      	bne.n	80012ee <stm32_clock_control_init+0xea>
 80012f8:	68a3      	ldr	r3, [r4, #8]
 80012fa:	f023 03f0 	bic.w	r3, r3, #240	; 0xf0
 80012fe:	60a3      	str	r3, [r4, #8]
 8001300:	6823      	ldr	r3, [r4, #0]
 8001302:	f023 7380 	bic.w	r3, r3, #16777216	; 0x1000000
 8001306:	6023      	str	r3, [r4, #0]
 8001308:	68e3      	ldr	r3, [r4, #12]
 800130a:	f023 5360 	bic.w	r3, r3, #939524096	; 0x38000000
 800130e:	f423 3300 	bic.w	r3, r3, #131072	; 0x20000
 8001312:	f043 5360 	orr.w	r3, r3, #939524096	; 0x38000000
 8001316:	60e3      	str	r3, [r4, #12]
 8001318:	68e3      	ldr	r3, [r4, #12]
 800131a:	f443 3380 	orr.w	r3, r3, #65536	; 0x10000
 800131e:	60e3      	str	r3, [r4, #12]
 8001320:	68e3      	ldr	r3, [r4, #12]
 8001322:	f423 03c0 	bic.w	r3, r3, #6291456	; 0x600000
 8001326:	60e3      	str	r3, [r4, #12]
 8001328:	68e3      	ldr	r3, [r4, #12]
 800132a:	f443 1380 	orr.w	r3, r3, #1048576	; 0x100000
 800132e:	60e3      	str	r3, [r4, #12]
 8001330:	f000 f83c 	bl	80013ac <config_pll_sysclock>
 8001334:	6823      	ldr	r3, [r4, #0]
 8001336:	f043 7380 	orr.w	r3, r3, #16777216	; 0x1000000
 800133a:	6023      	str	r3, [r4, #0]
 800133c:	6823      	ldr	r3, [r4, #0]
 800133e:	019b      	lsls	r3, r3, #6
 8001340:	d5fc      	bpl.n	800133c <stm32_clock_control_init+0x138>
 8001342:	68a3      	ldr	r3, [r4, #8]
 8001344:	f023 03f0 	bic.w	r3, r3, #240	; 0xf0
 8001348:	f043 0380 	orr.w	r3, r3, #128	; 0x80
 800134c:	60a3      	str	r3, [r4, #8]
 800134e:	68a3      	ldr	r3, [r4, #8]
 8001350:	f043 0303 	orr.w	r3, r3, #3
 8001354:	60a3      	str	r3, [r4, #8]
 8001356:	68a3      	ldr	r3, [r4, #8]
 8001358:	f003 030c 	and.w	r3, r3, #12
 800135c:	2b0c      	cmp	r3, #12
 800135e:	d1fa      	bne.n	8001356 <stm32_clock_control_init+0x152>
 8001360:	68a3      	ldr	r3, [r4, #8]
 8001362:	42ae      	cmp	r6, r5
 8001364:	f023 03f0 	bic.w	r3, r3, #240	; 0xf0
 8001368:	60a3      	str	r3, [r4, #8]
 800136a:	d302      	bcc.n	8001372 <stm32_clock_control_init+0x16e>
 800136c:	4628      	mov	r0, r5
 800136e:	f000 fc6f 	bl	8001c50 <LL_SetFlashLatency>
 8001372:	4b0a      	ldr	r3, [pc, #40]	; (800139c <stm32_clock_control_init+0x198>)
 8001374:	2000      	movs	r0, #0
 8001376:	601f      	str	r7, [r3, #0]
 8001378:	68a3      	ldr	r3, [r4, #8]
 800137a:	f423 63e0 	bic.w	r3, r3, #1792	; 0x700
 800137e:	60a3      	str	r3, [r4, #8]
 8001380:	68a3      	ldr	r3, [r4, #8]
 8001382:	f423 5360 	bic.w	r3, r3, #14336	; 0x3800
 8001386:	60a3      	str	r3, [r4, #8]
 8001388:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 800138a:	bf00      	nop
 800138c:	068e7780 	.word	0x068e7780
 8001390:	40021000 	.word	0x40021000
 8001394:	08004259 	.word	0x08004259
 8001398:	40007000 	.word	0x40007000
 800139c:	20000034 	.word	0x20000034

080013a0 <get_pllsrc_frequency>:
 80013a0:	4b01      	ldr	r3, [pc, #4]	; (80013a8 <get_pllsrc_frequency+0x8>)
 80013a2:	6998      	ldr	r0, [r3, #24]
 80013a4:	4770      	bx	lr
 80013a6:	bf00      	nop
 80013a8:	08004100 	.word	0x08004100

080013ac <config_pll_sysclock>:
 80013ac:	4a06      	ldr	r2, [pc, #24]	; (80013c8 <config_pll_sysclock+0x1c>)
 80013ae:	4b07      	ldr	r3, [pc, #28]	; (80013cc <config_pll_sysclock+0x20>)
 80013b0:	68d1      	ldr	r1, [r2, #12]
 80013b2:	400b      	ands	r3, r1
 80013b4:	f443 535c 	orr.w	r3, r3, #14080	; 0x3700
 80013b8:	f043 0301 	orr.w	r3, r3, #1
 80013bc:	60d3      	str	r3, [r2, #12]
 80013be:	68d3      	ldr	r3, [r2, #12]
 80013c0:	f043 7380 	orr.w	r3, r3, #16777216	; 0x1000000
 80013c4:	60d3      	str	r3, [r2, #12]
 80013c6:	4770      	bx	lr
 80013c8:	40021000 	.word	0x40021000
 80013cc:	f9ff800c 	.word	0xf9ff800c

080013d0 <config_enable_default_clocks>:
 80013d0:	4b06      	ldr	r3, [pc, #24]	; (80013ec <config_enable_default_clocks+0x1c>)
 80013d2:	b082      	sub	sp, #8
 80013d4:	6d9a      	ldr	r2, [r3, #88]	; 0x58
 80013d6:	f042 5280 	orr.w	r2, r2, #268435456	; 0x10000000
 80013da:	659a      	str	r2, [r3, #88]	; 0x58
 80013dc:	6d9b      	ldr	r3, [r3, #88]	; 0x58
 80013de:	f003 5380 	and.w	r3, r3, #268435456	; 0x10000000
 80013e2:	9301      	str	r3, [sp, #4]
 80013e4:	9b01      	ldr	r3, [sp, #4]
 80013e6:	b002      	add	sp, #8
 80013e8:	4770      	bx	lr
 80013ea:	bf00      	nop
 80013ec:	40021000 	.word	0x40021000

080013f0 <uart_console_init>:
 80013f0:	b508      	push	{r3, lr}
 80013f2:	4807      	ldr	r0, [pc, #28]	; (8001410 <uart_console_init+0x20>)
 80013f4:	f002 f983 	bl	80036fe <z_impl_device_is_ready>
 80013f8:	b138      	cbz	r0, 800140a <uart_console_init+0x1a>
 80013fa:	4806      	ldr	r0, [pc, #24]	; (8001414 <uart_console_init+0x24>)
 80013fc:	f7ff fddc 	bl	8000fb8 <__stdout_hook_install>
 8001400:	4804      	ldr	r0, [pc, #16]	; (8001414 <uart_console_init+0x24>)
 8001402:	f7ff f8a3 	bl	800054c <__printk_hook_install>
 8001406:	2000      	movs	r0, #0
 8001408:	bd08      	pop	{r3, pc}
 800140a:	f06f 0012 	mvn.w	r0, #18
 800140e:	e7fb      	b.n	8001408 <uart_console_init+0x18>
 8001410:	08003b30 	.word	0x08003b30
 8001414:	08001419 	.word	0x08001419

08001418 <console_out>:
 8001418:	280a      	cmp	r0, #10
 800141a:	b538      	push	{r3, r4, r5, lr}
 800141c:	4604      	mov	r4, r0
 800141e:	4d07      	ldr	r5, [pc, #28]	; (800143c <console_out+0x24>)
 8001420:	d104      	bne.n	800142c <console_out+0x14>
 8001422:	68ab      	ldr	r3, [r5, #8]
 8001424:	210d      	movs	r1, #13
 8001426:	4628      	mov	r0, r5
 8001428:	685b      	ldr	r3, [r3, #4]
 800142a:	4798      	blx	r3
 800142c:	68ab      	ldr	r3, [r5, #8]
 800142e:	4803      	ldr	r0, [pc, #12]	; (800143c <console_out+0x24>)
 8001430:	685b      	ldr	r3, [r3, #4]
 8001432:	b2e1      	uxtb	r1, r4
 8001434:	4798      	blx	r3
 8001436:	4620      	mov	r0, r4
 8001438:	bd38      	pop	{r3, r4, r5, pc}
 800143a:	bf00      	nop
 800143c:	08003b30 	.word	0x08003b30

08001440 <gpio_stm32_pin_interrupt_configure>:
 8001440:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
 8001444:	f8d0 8004 	ldr.w	r8, [r0, #4]
 8001448:	4617      	mov	r7, r2
 800144a:	f8d0 9010 	ldr.w	r9, [r0, #16]
 800144e:	f8d8 0008 	ldr.w	r0, [r8, #8]
 8001452:	460d      	mov	r5, r1
 8001454:	461e      	mov	r6, r3
 8001456:	f001 fe19 	bl	800308c <stm32_gpio_intc_get_pin_irq_line>
 800145a:	f5b7 1f00 	cmp.w	r7, #2097152	; 0x200000
 800145e:	4604      	mov	r4, r0
 8001460:	d116      	bne.n	8001490 <gpio_stm32_pin_interrupt_configure+0x50>
 8001462:	4628      	mov	r0, r5
 8001464:	f8d8 4008 	ldr.w	r4, [r8, #8]
 8001468:	f7ff fe6e 	bl	8001148 <stm32_exti_get_line_src_port>
 800146c:	4284      	cmp	r4, r0
 800146e:	d10c      	bne.n	800148a <gpio_stm32_pin_interrupt_configure+0x4a>
 8001470:	4629      	mov	r1, r5
 8001472:	f001 fe0b 	bl	800308c <stm32_gpio_intc_get_pin_irq_line>
 8001476:	4604      	mov	r4, r0
 8001478:	f7ff fe02 	bl	8001080 <stm32_gpio_intc_disable_line>
 800147c:	4620      	mov	r0, r4
 800147e:	f7ff fe51 	bl	8001124 <stm32_gpio_intc_remove_irq_callback>
 8001482:	2100      	movs	r1, #0
 8001484:	4620      	mov	r0, r4
 8001486:	f7ff fe05 	bl	8001094 <stm32_gpio_intc_select_line_trigger>
 800148a:	2000      	movs	r0, #0
 800148c:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
 8001490:	f5b7 0f80 	cmp.w	r7, #4194304	; 0x400000
 8001494:	d020      	beq.n	80014d8 <gpio_stm32_pin_interrupt_configure+0x98>
 8001496:	f1b6 6f80 	cmp.w	r6, #67108864	; 0x4000000
 800149a:	d019      	beq.n	80014d0 <gpio_stm32_pin_interrupt_configure+0x90>
 800149c:	f1b6 6fc0 	cmp.w	r6, #100663296	; 0x6000000
 80014a0:	d018      	beq.n	80014d4 <gpio_stm32_pin_interrupt_configure+0x94>
 80014a2:	f1b6 7f00 	cmp.w	r6, #33554432	; 0x2000000
 80014a6:	d11a      	bne.n	80014de <gpio_stm32_pin_interrupt_configure+0x9e>
 80014a8:	2602      	movs	r6, #2
 80014aa:	464a      	mov	r2, r9
 80014ac:	4620      	mov	r0, r4
 80014ae:	490f      	ldr	r1, [pc, #60]	; (80014ec <gpio_stm32_pin_interrupt_configure+0xac>)
 80014b0:	f7ff fe18 	bl	80010e4 <stm32_gpio_intc_set_irq_callback>
 80014b4:	b9b0      	cbnz	r0, 80014e4 <gpio_stm32_pin_interrupt_configure+0xa4>
 80014b6:	4628      	mov	r0, r5
 80014b8:	f8d8 1008 	ldr.w	r1, [r8, #8]
 80014bc:	f001 fde9 	bl	8003092 <stm32_exti_set_line_src_port>
 80014c0:	4620      	mov	r0, r4
 80014c2:	4631      	mov	r1, r6
 80014c4:	f7ff fde6 	bl	8001094 <stm32_gpio_intc_select_line_trigger>
 80014c8:	4620      	mov	r0, r4
 80014ca:	f7ff fdc1 	bl	8001050 <stm32_gpio_intc_enable_line>
 80014ce:	e7dc      	b.n	800148a <gpio_stm32_pin_interrupt_configure+0x4a>
 80014d0:	2601      	movs	r6, #1
 80014d2:	e7ea      	b.n	80014aa <gpio_stm32_pin_interrupt_configure+0x6a>
 80014d4:	2603      	movs	r6, #3
 80014d6:	e7e8      	b.n	80014aa <gpio_stm32_pin_interrupt_configure+0x6a>
 80014d8:	f06f 0085 	mvn.w	r0, #133	; 0x85
 80014dc:	e7d6      	b.n	800148c <gpio_stm32_pin_interrupt_configure+0x4c>
 80014de:	f06f 0015 	mvn.w	r0, #21
 80014e2:	e7d3      	b.n	800148c <gpio_stm32_pin_interrupt_configure+0x4c>
 80014e4:	f06f 000f 	mvn.w	r0, #15
 80014e8:	e7d0      	b.n	800148c <gpio_stm32_pin_interrupt_configure+0x4c>
 80014ea:	bf00      	nop
 80014ec:	0800346d 	.word	0x0800346d

080014f0 <gpio_stm32_init>:
 80014f0:	b538      	push	{r3, r4, r5, lr}
 80014f2:	6903      	ldr	r3, [r0, #16]
 80014f4:	4604      	mov	r4, r0
 80014f6:	6058      	str	r0, [r3, #4]
 80014f8:	4d0a      	ldr	r5, [pc, #40]	; (8001524 <gpio_stm32_init+0x34>)
 80014fa:	4628      	mov	r0, r5
 80014fc:	f002 f8ff 	bl	80036fe <z_impl_device_is_ready>
 8001500:	b168      	cbz	r0, 800151e <gpio_stm32_init+0x2e>
 8001502:	4a09      	ldr	r2, [pc, #36]	; (8001528 <gpio_stm32_init+0x38>)
 8001504:	4628      	mov	r0, r5
 8001506:	6853      	ldr	r3, [r2, #4]
 8001508:	f443 7300 	orr.w	r3, r3, #512	; 0x200
 800150c:	6053      	str	r3, [r2, #4]
 800150e:	6861      	ldr	r1, [r4, #4]
 8001510:	68ab      	ldr	r3, [r5, #8]
 8001512:	310c      	adds	r1, #12
 8001514:	681b      	ldr	r3, [r3, #0]
 8001516:	4798      	blx	r3
 8001518:	ea00 70e0 	and.w	r0, r0, r0, asr #31
 800151c:	bd38      	pop	{r3, r4, r5, pc}
 800151e:	f06f 0012 	mvn.w	r0, #18
 8001522:	e7fb      	b.n	800151c <gpio_stm32_init+0x2c>
 8001524:	08003a40 	.word	0x08003a40
 8001528:	40007000 	.word	0x40007000

0800152c <pinctrl_configure_pins>:
 800152c:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
 8001530:	4604      	mov	r4, r0
 8001532:	2500      	movs	r5, #0
 8001534:	4f1d      	ldr	r7, [pc, #116]	; (80015ac <pinctrl_configure_pins+0x80>)
 8001536:	eb00 06c1 	add.w	r6, r0, r1, lsl #3
 800153a:	42b4      	cmp	r4, r6
 800153c:	d101      	bne.n	8001542 <pinctrl_configure_pins+0x16>
 800153e:	2000      	movs	r0, #0
 8001540:	e014      	b.n	800156c <pinctrl_configure_pins+0x40>
 8001542:	6820      	ldr	r0, [r4, #0]
 8001544:	06c3      	lsls	r3, r0, #27
 8001546:	f000 091f 	and.w	r9, r0, #31
 800154a:	d411      	bmi.n	8001570 <pinctrl_configure_pins+0x44>
 800154c:	6865      	ldr	r5, [r4, #4]
 800154e:	f045 0520 	orr.w	r5, r5, #32
 8001552:	f3c0 1a48 	ubfx	sl, r0, #5, #9
 8001556:	f3c0 2044 	ubfx	r0, r0, #9, #5
 800155a:	280f      	cmp	r0, #15
 800155c:	d823      	bhi.n	80015a6 <pinctrl_configure_pins+0x7a>
 800155e:	f857 8020 	ldr.w	r8, [r7, r0, lsl #2]
 8001562:	f1b8 0f00 	cmp.w	r8, #0
 8001566:	d10d      	bne.n	8001584 <pinctrl_configure_pins+0x58>
 8001568:	f06f 0012 	mvn.w	r0, #18
 800156c:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
 8001570:	f1b9 0f10 	cmp.w	r9, #16
 8001574:	d004      	beq.n	8001580 <pinctrl_configure_pins+0x54>
 8001576:	f1b9 0f11 	cmp.w	r9, #17
 800157a:	d1ea      	bne.n	8001552 <pinctrl_configure_pins+0x26>
 800157c:	6865      	ldr	r5, [r4, #4]
 800157e:	e7e8      	b.n	8001552 <pinctrl_configure_pins+0x26>
 8001580:	2530      	movs	r5, #48	; 0x30
 8001582:	e7e6      	b.n	8001552 <pinctrl_configure_pins+0x26>
 8001584:	4640      	mov	r0, r8
 8001586:	f002 f8ba 	bl	80036fe <z_impl_device_is_ready>
 800158a:	2800      	cmp	r0, #0
 800158c:	d0ec      	beq.n	8001568 <pinctrl_configure_pins+0x3c>
 800158e:	464b      	mov	r3, r9
 8001590:	462a      	mov	r2, r5
 8001592:	4640      	mov	r0, r8
 8001594:	f00a 010f 	and.w	r1, sl, #15
 8001598:	f001 ff7e 	bl	8003498 <gpio_stm32_configure>
 800159c:	2800      	cmp	r0, #0
 800159e:	f104 0408 	add.w	r4, r4, #8
 80015a2:	daca      	bge.n	800153a <pinctrl_configure_pins+0xe>
 80015a4:	e7e2      	b.n	800156c <pinctrl_configure_pins+0x40>
 80015a6:	f06f 0015 	mvn.w	r0, #21
 80015aa:	e7df      	b.n	800156c <pinctrl_configure_pins+0x40>
 80015ac:	08004000 	.word	0x08004000

080015b0 <uart_stm32_parameters_set>:
 80015b0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 80015b2:	460c      	mov	r4, r1
 80015b4:	6903      	ldr	r3, [r0, #16]
 80015b6:	6841      	ldr	r1, [r0, #4]
 80015b8:	685d      	ldr	r5, [r3, #4]
 80015ba:	7923      	ldrb	r3, [r4, #4]
 80015bc:	2b01      	cmp	r3, #1
 80015be:	d015      	beq.n	80015ec <uart_stm32_parameters_set+0x3c>
 80015c0:	1e9f      	subs	r7, r3, #2
 80015c2:	427e      	negs	r6, r7
 80015c4:	417e      	adcs	r6, r7
 80015c6:	02b6      	lsls	r6, r6, #10
 80015c8:	7962      	ldrb	r2, [r4, #5]
 80015ca:	2a02      	cmp	r2, #2
 80015cc:	bf96      	itet	ls
 80015ce:	4f44      	ldrls	r7, [pc, #272]	; (80016e0 <uart_stm32_parameters_set+0x130>)
 80015d0:	f44f 5700 	movhi.w	r7, #8192	; 0x2000
 80015d4:	f837 7012 	ldrhls.w	r7, [r7, r2, lsl #1]
 80015d8:	79a2      	ldrb	r2, [r4, #6]
 80015da:	2a02      	cmp	r2, #2
 80015dc:	d009      	beq.n	80015f2 <uart_stm32_parameters_set+0x42>
 80015de:	2a04      	cmp	r2, #4
 80015e0:	d02f      	beq.n	8001642 <uart_stm32_parameters_set+0x92>
 80015e2:	3b00      	subs	r3, #0
 80015e4:	bf18      	it	ne
 80015e6:	2301      	movne	r3, #1
 80015e8:	031b      	lsls	r3, r3, #12
 80015ea:	e006      	b.n	80015fa <uart_stm32_parameters_set+0x4a>
 80015ec:	f44f 66c0 	mov.w	r6, #1536	; 0x600
 80015f0:	e7ea      	b.n	80015c8 <uart_stm32_parameters_set+0x18>
 80015f2:	fab3 f383 	clz	r3, r3
 80015f6:	095b      	lsrs	r3, r3, #5
 80015f8:	071b      	lsls	r3, r3, #28
 80015fa:	79e2      	ldrb	r2, [r4, #7]
 80015fc:	6809      	ldr	r1, [r1, #0]
 80015fe:	2a01      	cmp	r2, #1
 8001600:	bf14      	ite	ne
 8001602:	f04f 0c00 	movne.w	ip, #0
 8001606:	f44f 7c40 	moveq.w	ip, #768	; 0x300
 800160a:	42a5      	cmp	r5, r4
 800160c:	d11c      	bne.n	8001648 <uart_stm32_parameters_set+0x98>
 800160e:	680a      	ldr	r2, [r1, #0]
 8001610:	f022 5280 	bic.w	r2, r2, #268435456	; 0x10000000
 8001614:	f422 52b0 	bic.w	r2, r2, #5632	; 0x1600
 8001618:	4332      	orrs	r2, r6
 800161a:	431a      	orrs	r2, r3
 800161c:	600a      	str	r2, [r1, #0]
 800161e:	684b      	ldr	r3, [r1, #4]
 8001620:	f423 5340 	bic.w	r3, r3, #12288	; 0x3000
 8001624:	433b      	orrs	r3, r7
 8001626:	604b      	str	r3, [r1, #4]
 8001628:	6843      	ldr	r3, [r0, #4]
 800162a:	681a      	ldr	r2, [r3, #0]
 800162c:	6893      	ldr	r3, [r2, #8]
 800162e:	f423 7340 	bic.w	r3, r3, #768	; 0x300
 8001632:	ea43 030c 	orr.w	r3, r3, ip
 8001636:	6093      	str	r3, [r2, #8]
 8001638:	6829      	ldr	r1, [r5, #0]
 800163a:	e8bd 40f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, lr}
 800163e:	f001 bfcd 	b.w	80035dc <uart_stm32_set_baudrate>
 8001642:	f44f 5380 	mov.w	r3, #4096	; 0x1000
 8001646:	e7d8      	b.n	80015fa <uart_stm32_parameters_set+0x4a>
 8001648:	f8d1 e000 	ldr.w	lr, [r1]
 800164c:	f40e 6ec0 	and.w	lr, lr, #1536	; 0x600
 8001650:	4576      	cmp	r6, lr
 8001652:	bf1f      	itttt	ne
 8001654:	f8d1 e000 	ldrne.w	lr, [r1]
 8001658:	f42e 6ec0 	bicne.w	lr, lr, #1536	; 0x600
 800165c:	ea4e 0606 	orrne.w	r6, lr, r6
 8001660:	600e      	strne	r6, [r1, #0]
 8001662:	6841      	ldr	r1, [r0, #4]
 8001664:	680e      	ldr	r6, [r1, #0]
 8001666:	6871      	ldr	r1, [r6, #4]
 8001668:	f401 5140 	and.w	r1, r1, #12288	; 0x3000
 800166c:	428f      	cmp	r7, r1
 800166e:	bf1f      	itttt	ne
 8001670:	6871      	ldrne	r1, [r6, #4]
 8001672:	f421 5140 	bicne.w	r1, r1, #12288	; 0x3000
 8001676:	4339      	orrne	r1, r7
 8001678:	6071      	strne	r1, [r6, #4]
 800167a:	6841      	ldr	r1, [r0, #4]
 800167c:	680e      	ldr	r6, [r1, #0]
 800167e:	6831      	ldr	r1, [r6, #0]
 8001680:	f001 2110 	and.w	r1, r1, #268439552	; 0x10001000
 8001684:	428b      	cmp	r3, r1
 8001686:	bf1f      	itttt	ne
 8001688:	6831      	ldrne	r1, [r6, #0]
 800168a:	f021 2110 	bicne.w	r1, r1, #268439552	; 0x10001000
 800168e:	430b      	orrne	r3, r1
 8001690:	6033      	strne	r3, [r6, #0]
 8001692:	6843      	ldr	r3, [r0, #4]
 8001694:	6819      	ldr	r1, [r3, #0]
 8001696:	688b      	ldr	r3, [r1, #8]
 8001698:	f403 7340 	and.w	r3, r3, #768	; 0x300
 800169c:	459c      	cmp	ip, r3
 800169e:	bf1f      	itttt	ne
 80016a0:	688b      	ldrne	r3, [r1, #8]
 80016a2:	f423 7340 	bicne.w	r3, r3, #768	; 0x300
 80016a6:	ea43 030c 	orrne.w	r3, r3, ip
 80016aa:	608b      	strne	r3, [r1, #8]
 80016ac:	6843      	ldr	r3, [r0, #4]
 80016ae:	681b      	ldr	r3, [r3, #0]
 80016b0:	6899      	ldr	r1, [r3, #8]
 80016b2:	0449      	lsls	r1, r1, #17
 80016b4:	d505      	bpl.n	80016c2 <uart_stm32_parameters_set+0x112>
 80016b6:	2a03      	cmp	r2, #3
 80016b8:	d009      	beq.n	80016ce <uart_stm32_parameters_set+0x11e>
 80016ba:	689a      	ldr	r2, [r3, #8]
 80016bc:	f422 4280 	bic.w	r2, r2, #16384	; 0x4000
 80016c0:	e004      	b.n	80016cc <uart_stm32_parameters_set+0x11c>
 80016c2:	2a03      	cmp	r2, #3
 80016c4:	d103      	bne.n	80016ce <uart_stm32_parameters_set+0x11e>
 80016c6:	689a      	ldr	r2, [r3, #8]
 80016c8:	f442 4280 	orr.w	r2, r2, #16384	; 0x4000
 80016cc:	609a      	str	r2, [r3, #8]
 80016ce:	6821      	ldr	r1, [r4, #0]
 80016d0:	682b      	ldr	r3, [r5, #0]
 80016d2:	4299      	cmp	r1, r3
 80016d4:	d003      	beq.n	80016de <uart_stm32_parameters_set+0x12e>
 80016d6:	f001 ff81 	bl	80035dc <uart_stm32_set_baudrate>
 80016da:	6823      	ldr	r3, [r4, #0]
 80016dc:	602b      	str	r3, [r5, #0]
 80016de:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 80016e0:	08004158 	.word	0x08004158

080016e4 <uart_stm32_init>:
 80016e4:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 80016e6:	4606      	mov	r6, r0
 80016e8:	6844      	ldr	r4, [r0, #4]
 80016ea:	6905      	ldr	r5, [r0, #16]
 80016ec:	4850      	ldr	r0, [pc, #320]	; (8001830 <uart_stm32_init+0x14c>)
 80016ee:	6028      	str	r0, [r5, #0]
 80016f0:	f002 f805 	bl	80036fe <z_impl_device_is_ready>
 80016f4:	2800      	cmp	r0, #0
 80016f6:	f000 8094 	beq.w	8001822 <uart_stm32_init+0x13e>
 80016fa:	6828      	ldr	r0, [r5, #0]
 80016fc:	68e1      	ldr	r1, [r4, #12]
 80016fe:	6883      	ldr	r3, [r0, #8]
 8001700:	681b      	ldr	r3, [r3, #0]
 8001702:	4798      	blx	r3
 8001704:	2800      	cmp	r0, #0
 8001706:	f2c0 808e 	blt.w	8001826 <uart_stm32_init+0x142>
 800170a:	2100      	movs	r1, #0
 800170c:	6a20      	ldr	r0, [r4, #32]
 800170e:	aa01      	add	r2, sp, #4
 8001710:	f001 fed7 	bl	80034c2 <pinctrl_lookup_state>
 8001714:	2800      	cmp	r0, #0
 8001716:	f2c0 8086 	blt.w	8001826 <uart_stm32_init+0x142>
 800171a:	9b01      	ldr	r3, [sp, #4]
 800171c:	2200      	movs	r2, #0
 800171e:	7919      	ldrb	r1, [r3, #4]
 8001720:	6818      	ldr	r0, [r3, #0]
 8001722:	f7ff ff03 	bl	800152c <pinctrl_configure_pins>
 8001726:	2800      	cmp	r0, #0
 8001728:	db7d      	blt.n	8001826 <uart_stm32_init+0x142>
 800172a:	6875      	ldr	r5, [r6, #4]
 800172c:	6933      	ldr	r3, [r6, #16]
 800172e:	682c      	ldr	r4, [r5, #0]
 8001730:	685f      	ldr	r7, [r3, #4]
 8001732:	6823      	ldr	r3, [r4, #0]
 8001734:	f023 0301 	bic.w	r3, r3, #1
 8001738:	6023      	str	r3, [r4, #0]
 800173a:	6868      	ldr	r0, [r5, #4]
 800173c:	f001 ffdf 	bl	80036fe <z_impl_device_is_ready>
 8001740:	2800      	cmp	r0, #0
 8001742:	d06e      	beq.n	8001822 <uart_stm32_init+0x13e>
 8001744:	e9d5 0101 	ldrd	r0, r1, [r5, #4]
 8001748:	6883      	ldr	r3, [r0, #8]
 800174a:	68db      	ldr	r3, [r3, #12]
 800174c:	b103      	cbz	r3, 8001750 <uart_stm32_init+0x6c>
 800174e:	4798      	blx	r3
 8001750:	e854 3f00 	ldrex	r3, [r4]
 8001754:	f043 030c 	orr.w	r3, r3, #12
 8001758:	e844 3200 	strex	r2, r3, [r4]
 800175c:	2a00      	cmp	r2, #0
 800175e:	d1f7      	bne.n	8001750 <uart_stm32_init+0x6c>
 8001760:	4639      	mov	r1, r7
 8001762:	4630      	mov	r0, r6
 8001764:	f7ff ff24 	bl	80015b0 <uart_stm32_parameters_set>
 8001768:	7d2b      	ldrb	r3, [r5, #20]
 800176a:	b11b      	cbz	r3, 8001774 <uart_stm32_init+0x90>
 800176c:	68a3      	ldr	r3, [r4, #8]
 800176e:	f043 0308 	orr.w	r3, r3, #8
 8001772:	60a3      	str	r3, [r4, #8]
 8001774:	7d6b      	ldrb	r3, [r5, #21]
 8001776:	b11b      	cbz	r3, 8001780 <uart_stm32_init+0x9c>
 8001778:	6863      	ldr	r3, [r4, #4]
 800177a:	f443 4300 	orr.w	r3, r3, #32768	; 0x8000
 800177e:	6063      	str	r3, [r4, #4]
 8001780:	7dab      	ldrb	r3, [r5, #22]
 8001782:	b11b      	cbz	r3, 800178c <uart_stm32_init+0xa8>
 8001784:	6863      	ldr	r3, [r4, #4]
 8001786:	f443 3380 	orr.w	r3, r3, #65536	; 0x10000
 800178a:	6063      	str	r3, [r4, #4]
 800178c:	7deb      	ldrb	r3, [r5, #23]
 800178e:	b11b      	cbz	r3, 8001798 <uart_stm32_init+0xb4>
 8001790:	6863      	ldr	r3, [r4, #4]
 8001792:	f443 3300 	orr.w	r3, r3, #131072	; 0x20000
 8001796:	6063      	str	r3, [r4, #4]
 8001798:	7e2b      	ldrb	r3, [r5, #24]
 800179a:	b383      	cbz	r3, 80017fe <uart_stm32_init+0x11a>
 800179c:	4b25      	ldr	r3, [pc, #148]	; (8001834 <uart_stm32_init+0x150>)
 800179e:	429c      	cmp	r4, r3
 80017a0:	d013      	beq.n	80017ca <uart_stm32_init+0xe6>
 80017a2:	f5a3 4374 	sub.w	r3, r3, #62464	; 0xf400
 80017a6:	429c      	cmp	r4, r3
 80017a8:	d00f      	beq.n	80017ca <uart_stm32_init+0xe6>
 80017aa:	f503 6380 	add.w	r3, r3, #1024	; 0x400
 80017ae:	429c      	cmp	r4, r3
 80017b0:	d00b      	beq.n	80017ca <uart_stm32_init+0xe6>
 80017b2:	f503 6380 	add.w	r3, r3, #1024	; 0x400
 80017b6:	429c      	cmp	r4, r3
 80017b8:	d007      	beq.n	80017ca <uart_stm32_init+0xe6>
 80017ba:	f503 6380 	add.w	r3, r3, #1024	; 0x400
 80017be:	429c      	cmp	r4, r3
 80017c0:	d003      	beq.n	80017ca <uart_stm32_init+0xe6>
 80017c2:	f503 5340 	add.w	r3, r3, #12288	; 0x3000
 80017c6:	429c      	cmp	r4, r3
 80017c8:	d12f      	bne.n	800182a <uart_stm32_init+0x146>
 80017ca:	6873      	ldr	r3, [r6, #4]
 80017cc:	681a      	ldr	r2, [r3, #0]
 80017ce:	6893      	ldr	r3, [r2, #8]
 80017d0:	f443 4380 	orr.w	r3, r3, #16384	; 0x4000
 80017d4:	6093      	str	r3, [r2, #8]
 80017d6:	6823      	ldr	r3, [r4, #0]
 80017d8:	7e6a      	ldrb	r2, [r5, #25]
 80017da:	f023 7378 	bic.w	r3, r3, #65011712	; 0x3e00000
 80017de:	ea43 5342 	orr.w	r3, r3, r2, lsl #21
 80017e2:	6023      	str	r3, [r4, #0]
 80017e4:	6823      	ldr	r3, [r4, #0]
 80017e6:	7eaa      	ldrb	r2, [r5, #26]
 80017e8:	f423 13f8 	bic.w	r3, r3, #2031616	; 0x1f0000
 80017ec:	ea43 4302 	orr.w	r3, r3, r2, lsl #16
 80017f0:	6023      	str	r3, [r4, #0]
 80017f2:	7eeb      	ldrb	r3, [r5, #27]
 80017f4:	b11b      	cbz	r3, 80017fe <uart_stm32_init+0x11a>
 80017f6:	68a3      	ldr	r3, [r4, #8]
 80017f8:	f443 4300 	orr.w	r3, r3, #32768	; 0x8000
 80017fc:	60a3      	str	r3, [r4, #8]
 80017fe:	7f2b      	ldrb	r3, [r5, #28]
 8001800:	b11b      	cbz	r3, 800180a <uart_stm32_init+0x126>
 8001802:	6823      	ldr	r3, [r4, #0]
 8001804:	f043 5300 	orr.w	r3, r3, #536870912	; 0x20000000
 8001808:	6023      	str	r3, [r4, #0]
 800180a:	6823      	ldr	r3, [r4, #0]
 800180c:	f043 0301 	orr.w	r3, r3, #1
 8001810:	6023      	str	r3, [r4, #0]
 8001812:	69e3      	ldr	r3, [r4, #28]
 8001814:	029a      	lsls	r2, r3, #10
 8001816:	d5fc      	bpl.n	8001812 <uart_stm32_init+0x12e>
 8001818:	69e3      	ldr	r3, [r4, #28]
 800181a:	025b      	lsls	r3, r3, #9
 800181c:	d5fc      	bpl.n	8001818 <uart_stm32_init+0x134>
 800181e:	2000      	movs	r0, #0
 8001820:	e001      	b.n	8001826 <uart_stm32_init+0x142>
 8001822:	f06f 0012 	mvn.w	r0, #18
 8001826:	b003      	add	sp, #12
 8001828:	bdf0      	pop	{r4, r5, r6, r7, pc}
 800182a:	f06f 0015 	mvn.w	r0, #21
 800182e:	e7fa      	b.n	8001826 <uart_stm32_init+0x142>
 8001830:	08003a40 	.word	0x08003a40
 8001834:	40013800 	.word	0x40013800

08001838 <uart_stm32_configure>:
 8001838:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 800183a:	6843      	ldr	r3, [r0, #4]
 800183c:	4602      	mov	r2, r0
 800183e:	681c      	ldr	r4, [r3, #0]
 8001840:	6903      	ldr	r3, [r0, #16]
 8001842:	7908      	ldrb	r0, [r1, #4]
 8001844:	685d      	ldr	r5, [r3, #4]
 8001846:	2801      	cmp	r0, #1
 8001848:	460e      	mov	r6, r1
 800184a:	f891 e005 	ldrb.w	lr, [r1, #5]
 800184e:	798b      	ldrb	r3, [r1, #6]
 8001850:	d11c      	bne.n	800188c <uart_stm32_configure+0x54>
 8001852:	f1be 0f02 	cmp.w	lr, #2
 8001856:	d968      	bls.n	800192a <uart_stm32_configure+0xf2>
 8001858:	2b02      	cmp	r3, #2
 800185a:	461f      	mov	r7, r3
 800185c:	f44f 61c0 	mov.w	r1, #1536	; 0x600
 8001860:	f44f 5c00 	mov.w	ip, #8192	; 0x2000
 8001864:	d079      	beq.n	800195a <uart_stm32_configure+0x122>
 8001866:	2b04      	cmp	r3, #4
 8001868:	d072      	beq.n	8001950 <uart_stm32_configure+0x118>
 800186a:	b120      	cbz	r0, 8001876 <uart_stm32_configure+0x3e>
 800186c:	1ec3      	subs	r3, r0, #3
 800186e:	2b01      	cmp	r3, #1
 8001870:	d970      	bls.n	8001954 <uart_stm32_configure+0x11c>
 8001872:	f44f 5080 	mov.w	r0, #4096	; 0x1000
 8001876:	f5bc 5f80 	cmp.w	ip, #4096	; 0x1000
 800187a:	d078      	beq.n	800196e <uart_stm32_configure+0x136>
 800187c:	f5bc 5f40 	cmp.w	ip, #12288	; 0x3000
 8001880:	d077      	beq.n	8001972 <uart_stm32_configure+0x13a>
 8001882:	f1bc 0f00 	cmp.w	ip, #0
 8001886:	d11c      	bne.n	80018c2 <uart_stm32_configure+0x8a>
 8001888:	2301      	movs	r3, #1
 800188a:	e01b      	b.n	80018c4 <uart_stm32_configure+0x8c>
 800188c:	2802      	cmp	r0, #2
 800188e:	d10a      	bne.n	80018a6 <uart_stm32_configure+0x6e>
 8001890:	f1be 0f02 	cmp.w	lr, #2
 8001894:	d955      	bls.n	8001942 <uart_stm32_configure+0x10a>
 8001896:	2b02      	cmp	r3, #2
 8001898:	461f      	mov	r7, r3
 800189a:	f44f 6180 	mov.w	r1, #1024	; 0x400
 800189e:	d00b      	beq.n	80018b8 <uart_stm32_configure+0x80>
 80018a0:	f44f 5c00 	mov.w	ip, #8192	; 0x2000
 80018a4:	e7df      	b.n	8001866 <uart_stm32_configure+0x2e>
 80018a6:	f1be 0f02 	cmp.w	lr, #2
 80018aa:	d94d      	bls.n	8001948 <uart_stm32_configure+0x110>
 80018ac:	2b02      	cmp	r3, #2
 80018ae:	461f      	mov	r7, r3
 80018b0:	d14c      	bne.n	800194c <uart_stm32_configure+0x114>
 80018b2:	2800      	cmp	r0, #0
 80018b4:	d057      	beq.n	8001966 <uart_stm32_configure+0x12e>
 80018b6:	2100      	movs	r1, #0
 80018b8:	1ec3      	subs	r3, r0, #3
 80018ba:	2b01      	cmp	r3, #1
 80018bc:	d94a      	bls.n	8001954 <uart_stm32_configure+0x11c>
 80018be:	2000      	movs	r0, #0
 80018c0:	2702      	movs	r7, #2
 80018c2:	2303      	movs	r3, #3
 80018c4:	4573      	cmp	r3, lr
 80018c6:	d145      	bne.n	8001954 <uart_stm32_configure+0x11c>
 80018c8:	f001 fe46 	bl	8003558 <uart_stm32_ll2cfg_databits>
 80018cc:	42b8      	cmp	r0, r7
 80018ce:	d141      	bne.n	8001954 <uart_stm32_configure+0x11c>
 80018d0:	79f3      	ldrb	r3, [r6, #7]
 80018d2:	b1c3      	cbz	r3, 8001906 <uart_stm32_configure+0xce>
 80018d4:	2b01      	cmp	r3, #1
 80018d6:	d14e      	bne.n	8001976 <uart_stm32_configure+0x13e>
 80018d8:	4b28      	ldr	r3, [pc, #160]	; (800197c <uart_stm32_configure+0x144>)
 80018da:	429c      	cmp	r4, r3
 80018dc:	d013      	beq.n	8001906 <uart_stm32_configure+0xce>
 80018de:	f5a3 4374 	sub.w	r3, r3, #62464	; 0xf400
 80018e2:	429c      	cmp	r4, r3
 80018e4:	d00f      	beq.n	8001906 <uart_stm32_configure+0xce>
 80018e6:	f503 6380 	add.w	r3, r3, #1024	; 0x400
 80018ea:	429c      	cmp	r4, r3
 80018ec:	d00b      	beq.n	8001906 <uart_stm32_configure+0xce>
 80018ee:	f503 6380 	add.w	r3, r3, #1024	; 0x400
 80018f2:	429c      	cmp	r4, r3
 80018f4:	d007      	beq.n	8001906 <uart_stm32_configure+0xce>
 80018f6:	f503 6380 	add.w	r3, r3, #1024	; 0x400
 80018fa:	429c      	cmp	r4, r3
 80018fc:	d003      	beq.n	8001906 <uart_stm32_configure+0xce>
 80018fe:	f503 5340 	add.w	r3, r3, #12288	; 0x3000
 8001902:	429c      	cmp	r4, r3
 8001904:	d126      	bne.n	8001954 <uart_stm32_configure+0x11c>
 8001906:	6823      	ldr	r3, [r4, #0]
 8001908:	4631      	mov	r1, r6
 800190a:	f023 0301 	bic.w	r3, r3, #1
 800190e:	4610      	mov	r0, r2
 8001910:	6023      	str	r3, [r4, #0]
 8001912:	f7ff fe4d 	bl	80015b0 <uart_stm32_parameters_set>
 8001916:	6823      	ldr	r3, [r4, #0]
 8001918:	f043 0301 	orr.w	r3, r3, #1
 800191c:	6023      	str	r3, [r4, #0]
 800191e:	e896 0003 	ldmia.w	r6, {r0, r1}
 8001922:	e885 0003 	stmia.w	r5, {r0, r1}
 8001926:	2000      	movs	r0, #0
 8001928:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 800192a:	f44f 61c0 	mov.w	r1, #1536	; 0x600
 800192e:	4f14      	ldr	r7, [pc, #80]	; (8001980 <uart_stm32_configure+0x148>)
 8001930:	2b02      	cmp	r3, #2
 8001932:	f837 c01e 	ldrh.w	ip, [r7, lr, lsl #1]
 8001936:	461f      	mov	r7, r3
 8001938:	d195      	bne.n	8001866 <uart_stm32_configure+0x2e>
 800193a:	b970      	cbnz	r0, 800195a <uart_stm32_configure+0x122>
 800193c:	f04f 5080 	mov.w	r0, #268435456	; 0x10000000
 8001940:	e799      	b.n	8001876 <uart_stm32_configure+0x3e>
 8001942:	f44f 6180 	mov.w	r1, #1024	; 0x400
 8001946:	e7f2      	b.n	800192e <uart_stm32_configure+0xf6>
 8001948:	2100      	movs	r1, #0
 800194a:	e7f0      	b.n	800192e <uart_stm32_configure+0xf6>
 800194c:	2100      	movs	r1, #0
 800194e:	e7a7      	b.n	80018a0 <uart_stm32_configure+0x68>
 8001950:	2800      	cmp	r0, #0
 8001952:	d08e      	beq.n	8001872 <uart_stm32_configure+0x3a>
 8001954:	f06f 0085 	mvn.w	r0, #133	; 0x85
 8001958:	e7e6      	b.n	8001928 <uart_stm32_configure+0xf0>
 800195a:	1ec3      	subs	r3, r0, #3
 800195c:	2b01      	cmp	r3, #1
 800195e:	d9f9      	bls.n	8001954 <uart_stm32_configure+0x11c>
 8001960:	2702      	movs	r7, #2
 8001962:	2000      	movs	r0, #0
 8001964:	e787      	b.n	8001876 <uart_stm32_configure+0x3e>
 8001966:	4601      	mov	r1, r0
 8001968:	f04f 5080 	mov.w	r0, #268435456	; 0x10000000
 800196c:	e7a9      	b.n	80018c2 <uart_stm32_configure+0x8a>
 800196e:	2300      	movs	r3, #0
 8001970:	e7a8      	b.n	80018c4 <uart_stm32_configure+0x8c>
 8001972:	2302      	movs	r3, #2
 8001974:	e7a6      	b.n	80018c4 <uart_stm32_configure+0x8c>
 8001976:	2b03      	cmp	r3, #3
 8001978:	d0ae      	beq.n	80018d8 <uart_stm32_configure+0xa0>
 800197a:	e7eb      	b.n	8001954 <uart_stm32_configure+0x11c>
 800197c:	40013800 	.word	0x40013800
 8001980:	08004158 	.word	0x08004158

08001984 <elapsed>:
 8001984:	f04f 23e0 	mov.w	r3, #3758153728	; 0xe000e000
 8001988:	b510      	push	{r4, lr}
 800198a:	490f      	ldr	r1, [pc, #60]	; (80019c8 <elapsed+0x44>)
 800198c:	699c      	ldr	r4, [r3, #24]
 800198e:	691a      	ldr	r2, [r3, #16]
 8001990:	6808      	ldr	r0, [r1, #0]
 8001992:	699b      	ldr	r3, [r3, #24]
 8001994:	490d      	ldr	r1, [pc, #52]	; (80019cc <elapsed+0x48>)
 8001996:	f402 3280 	and.w	r2, r2, #65536	; 0x10000
 800199a:	b934      	cbnz	r4, 80019aa <elapsed+0x26>
 800199c:	b993      	cbnz	r3, 80019c4 <elapsed+0x40>
 800199e:	4603      	mov	r3, r0
 80019a0:	b94a      	cbnz	r2, 80019b6 <elapsed+0x32>
 80019a2:	680a      	ldr	r2, [r1, #0]
 80019a4:	4410      	add	r0, r2
 80019a6:	1ac0      	subs	r0, r0, r3
 80019a8:	bd10      	pop	{r4, pc}
 80019aa:	2b00      	cmp	r3, #0
 80019ac:	bf08      	it	eq
 80019ae:	4603      	moveq	r3, r0
 80019b0:	b90a      	cbnz	r2, 80019b6 <elapsed+0x32>
 80019b2:	42a3      	cmp	r3, r4
 80019b4:	d9f5      	bls.n	80019a2 <elapsed+0x1e>
 80019b6:	680a      	ldr	r2, [r1, #0]
 80019b8:	4402      	add	r2, r0
 80019ba:	600a      	str	r2, [r1, #0]
 80019bc:	f04f 22e0 	mov.w	r2, #3758153728	; 0xe000e000
 80019c0:	6912      	ldr	r2, [r2, #16]
 80019c2:	e7ee      	b.n	80019a2 <elapsed+0x1e>
 80019c4:	4604      	mov	r4, r0
 80019c6:	e7f3      	b.n	80019b0 <elapsed+0x2c>
 80019c8:	20000374 	.word	0x20000374
 80019cc:	20000370 	.word	0x20000370

080019d0 <sys_clock_driver_init>:
 80019d0:	2220      	movs	r2, #32
 80019d2:	4b0a      	ldr	r3, [pc, #40]	; (80019fc <sys_clock_driver_init+0x2c>)
 80019d4:	2000      	movs	r0, #0
 80019d6:	f883 2023 	strb.w	r2, [r3, #35]	; 0x23
 80019da:	f642 22f8 	movw	r2, #11000	; 0x2af8
 80019de:	4b08      	ldr	r3, [pc, #32]	; (8001a00 <sys_clock_driver_init+0x30>)
 80019e0:	601a      	str	r2, [r3, #0]
 80019e2:	4b08      	ldr	r3, [pc, #32]	; (8001a04 <sys_clock_driver_init+0x34>)
 80019e4:	f642 22f7 	movw	r2, #10999	; 0x2af7
 80019e8:	6018      	str	r0, [r3, #0]
 80019ea:	f04f 23e0 	mov.w	r3, #3758153728	; 0xe000e000
 80019ee:	615a      	str	r2, [r3, #20]
 80019f0:	6198      	str	r0, [r3, #24]
 80019f2:	691a      	ldr	r2, [r3, #16]
 80019f4:	f042 0207 	orr.w	r2, r2, #7
 80019f8:	611a      	str	r2, [r3, #16]
 80019fa:	4770      	bx	lr
 80019fc:	e000ed00 	.word	0xe000ed00
 8001a00:	20000374 	.word	0x20000374
 8001a04:	20000370 	.word	0x20000370

08001a08 <sys_clock_isr>:
 8001a08:	4668      	mov	r0, sp
 8001a0a:	f020 0107 	bic.w	r1, r0, #7
 8001a0e:	468d      	mov	sp, r1
 8001a10:	b519      	push	{r0, r3, r4, lr}
 8001a12:	f7ff ffb7 	bl	8001984 <elapsed>
 8001a16:	4911      	ldr	r1, [pc, #68]	; (8001a5c <sys_clock_isr+0x54>)
 8001a18:	4b11      	ldr	r3, [pc, #68]	; (8001a60 <sys_clock_isr+0x58>)
 8001a1a:	6808      	ldr	r0, [r1, #0]
 8001a1c:	e9d3 4200 	ldrd	r4, r2, [r3]
 8001a20:	1900      	adds	r0, r0, r4
 8001a22:	f142 0200 	adc.w	r2, r2, #0
 8001a26:	e9c3 0200 	strd	r0, r2, [r3]
 8001a2a:	2300      	movs	r3, #0
 8001a2c:	600b      	str	r3, [r1, #0]
 8001a2e:	f642 23f8 	movw	r3, #11000	; 0x2af8
 8001a32:	4a0c      	ldr	r2, [pc, #48]	; (8001a64 <sys_clock_isr+0x5c>)
 8001a34:	e9d2 4100 	ldrd	r4, r1, [r2]
 8001a38:	1b00      	subs	r0, r0, r4
 8001a3a:	fbb0 f0f3 	udiv	r0, r0, r3
 8001a3e:	4343      	muls	r3, r0
 8001a40:	191b      	adds	r3, r3, r4
 8001a42:	f141 0100 	adc.w	r1, r1, #0
 8001a46:	e9c2 3100 	strd	r3, r1, [r2]
 8001a4a:	f000 fed9 	bl	8002800 <sys_clock_announce>
 8001a4e:	f7fe fe15 	bl	800067c <z_arm_exc_exit>
 8001a52:	e8bd 4019 	ldmia.w	sp!, {r0, r3, r4, lr}
 8001a56:	4685      	mov	sp, r0
 8001a58:	4770      	bx	lr
 8001a5a:	bf00      	nop
 8001a5c:	20000370 	.word	0x20000370
 8001a60:	20000080 	.word	0x20000080
 8001a64:	20000078 	.word	0x20000078

08001a68 <sys_clock_set_timeout>:
 8001a68:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
 8001a6c:	f8df 80e0 	ldr.w	r8, [pc, #224]	; 8001b50 <sys_clock_set_timeout+0xe8>
 8001a70:	b199      	cbz	r1, 8001a9a <sys_clock_set_timeout+0x32>
 8001a72:	1c42      	adds	r2, r0, #1
 8001a74:	d10b      	bne.n	8001a8e <sys_clock_set_timeout+0x26>
 8001a76:	f04f 22e0 	mov.w	r2, #3758153728	; 0xe000e000
 8001a7a:	6913      	ldr	r3, [r2, #16]
 8001a7c:	f023 0301 	bic.w	r3, r3, #1
 8001a80:	6113      	str	r3, [r2, #16]
 8001a82:	f04f 437f 	mov.w	r3, #4278190080	; 0xff000000
 8001a86:	f8c8 3000 	str.w	r3, [r8]
 8001a8a:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
 8001a8e:	f8d8 6000 	ldr.w	r6, [r8]
 8001a92:	2801      	cmp	r0, #1
 8001a94:	dc07      	bgt.n	8001aa6 <sys_clock_set_timeout+0x3e>
 8001a96:	2700      	movs	r7, #0
 8001a98:	e00b      	b.n	8001ab2 <sys_clock_set_timeout+0x4a>
 8001a9a:	1c43      	adds	r3, r0, #1
 8001a9c:	f8d8 6000 	ldr.w	r6, [r8]
 8001aa0:	d1f7      	bne.n	8001a92 <sys_clock_set_timeout+0x2a>
 8001aa2:	f240 50f4 	movw	r0, #1524	; 0x5f4
 8001aa6:	f240 53f5 	movw	r3, #1525	; 0x5f5
 8001aaa:	4298      	cmp	r0, r3
 8001aac:	bfa8      	it	ge
 8001aae:	4618      	movge	r0, r3
 8001ab0:	1e47      	subs	r7, r0, #1
 8001ab2:	f3ef 8511 	mrs	r5, BASEPRI
 8001ab6:	2320      	movs	r3, #32
 8001ab8:	f383 8812 	msr	BASEPRI_MAX, r3
 8001abc:	f3bf 8f6f 	isb	sy
 8001ac0:	f7ff ff60 	bl	8001984 <elapsed>
 8001ac4:	f04f 23e0 	mov.w	r3, #3758153728	; 0xe000e000
 8001ac8:	4c22      	ldr	r4, [pc, #136]	; (8001b54 <sys_clock_set_timeout+0xec>)
 8001aca:	6999      	ldr	r1, [r3, #24]
 8001acc:	e9d4 2300 	ldrd	r2, r3, [r4]
 8001ad0:	1880      	adds	r0, r0, r2
 8001ad2:	f04f 0200 	mov.w	r2, #0
 8001ad6:	f143 0300 	adc.w	r3, r3, #0
 8001ada:	e9c4 0300 	strd	r0, r3, [r4]
 8001ade:	4b1e      	ldr	r3, [pc, #120]	; (8001b58 <sys_clock_set_timeout+0xf0>)
 8001ae0:	601a      	str	r2, [r3, #0]
 8001ae2:	4b1e      	ldr	r3, [pc, #120]	; (8001b5c <sys_clock_set_timeout+0xf4>)
 8001ae4:	681a      	ldr	r2, [r3, #0]
 8001ae6:	1a83      	subs	r3, r0, r2
 8001ae8:	d42e      	bmi.n	8001b48 <sys_clock_set_timeout+0xe0>
 8001aea:	f642 2cf8 	movw	ip, #11000	; 0x2af8
 8001aee:	fb0c 3307 	mla	r3, ip, r7, r3
 8001af2:	f503 532b 	add.w	r3, r3, #10944	; 0x2ac0
 8001af6:	3337      	adds	r3, #55	; 0x37
 8001af8:	fbb3 f7fc 	udiv	r7, r3, ip
 8001afc:	1a13      	subs	r3, r2, r0
 8001afe:	fb0c 3307 	mla	r3, ip, r7, r3
 8001b02:	f5b3 6f80 	cmp.w	r3, #1024	; 0x400
 8001b06:	bf38      	it	cc
 8001b08:	f44f 6380 	movcc.w	r3, #1024	; 0x400
 8001b0c:	4a14      	ldr	r2, [pc, #80]	; (8001b60 <sys_clock_set_timeout+0xf8>)
 8001b0e:	4293      	cmp	r3, r2
 8001b10:	bf28      	it	cs
 8001b12:	4613      	movcs	r3, r2
 8001b14:	f04f 22e0 	mov.w	r2, #3758153728	; 0xe000e000
 8001b18:	f8c8 3000 	str.w	r3, [r8]
 8001b1c:	3b01      	subs	r3, #1
 8001b1e:	6990      	ldr	r0, [r2, #24]
 8001b20:	6153      	str	r3, [r2, #20]
 8001b22:	2300      	movs	r3, #0
 8001b24:	4281      	cmp	r1, r0
 8001b26:	6193      	str	r3, [r2, #24]
 8001b28:	eba1 0300 	sub.w	r3, r1, r0
 8001b2c:	bf38      	it	cc
 8001b2e:	199b      	addcc	r3, r3, r6
 8001b30:	e9d4 1200 	ldrd	r1, r2, [r4]
 8001b34:	185b      	adds	r3, r3, r1
 8001b36:	f142 0200 	adc.w	r2, r2, #0
 8001b3a:	e9c4 3200 	strd	r3, r2, [r4]
 8001b3e:	f385 8811 	msr	BASEPRI, r5
 8001b42:	f3bf 8f6f 	isb	sy
 8001b46:	e7a0      	b.n	8001a8a <sys_clock_set_timeout+0x22>
 8001b48:	f44f 6380 	mov.w	r3, #1024	; 0x400
 8001b4c:	e7e2      	b.n	8001b14 <sys_clock_set_timeout+0xac>
 8001b4e:	bf00      	nop
 8001b50:	20000374 	.word	0x20000374
 8001b54:	20000080 	.word	0x20000080
 8001b58:	20000370 	.word	0x20000370
 8001b5c:	20000078 	.word	0x20000078
 8001b60:	00ffcc60 	.word	0x00ffcc60

08001b64 <sys_clock_elapsed>:
 8001b64:	b538      	push	{r3, r4, r5, lr}
 8001b66:	f3ef 8511 	mrs	r5, BASEPRI
 8001b6a:	2320      	movs	r3, #32
 8001b6c:	f383 8812 	msr	BASEPRI_MAX, r3
 8001b70:	f3bf 8f6f 	isb	sy
 8001b74:	4b08      	ldr	r3, [pc, #32]	; (8001b98 <sys_clock_elapsed+0x34>)
 8001b76:	681c      	ldr	r4, [r3, #0]
 8001b78:	4b08      	ldr	r3, [pc, #32]	; (8001b9c <sys_clock_elapsed+0x38>)
 8001b7a:	681b      	ldr	r3, [r3, #0]
 8001b7c:	1ae4      	subs	r4, r4, r3
 8001b7e:	f7ff ff01 	bl	8001984 <elapsed>
 8001b82:	f385 8811 	msr	BASEPRI, r5
 8001b86:	f3bf 8f6f 	isb	sy
 8001b8a:	f642 23f8 	movw	r3, #11000	; 0x2af8
 8001b8e:	4420      	add	r0, r4
 8001b90:	fbb0 f0f3 	udiv	r0, r0, r3
 8001b94:	bd38      	pop	{r3, r4, r5, pc}
 8001b96:	bf00      	nop
 8001b98:	20000080 	.word	0x20000080
 8001b9c:	20000078 	.word	0x20000078

08001ba0 <HAL_RCC_GetSysClockFreq>:
 8001ba0:	4b27      	ldr	r3, [pc, #156]	; (8001c40 <HAL_RCC_GetSysClockFreq+0xa0>)
 8001ba2:	689a      	ldr	r2, [r3, #8]
 8001ba4:	68d9      	ldr	r1, [r3, #12]
 8001ba6:	f012 020c 	ands.w	r2, r2, #12
 8001baa:	d005      	beq.n	8001bb8 <HAL_RCC_GetSysClockFreq+0x18>
 8001bac:	2a0c      	cmp	r2, #12
 8001bae:	d115      	bne.n	8001bdc <HAL_RCC_GetSysClockFreq+0x3c>
 8001bb0:	f001 0103 	and.w	r1, r1, #3
 8001bb4:	2901      	cmp	r1, #1
 8001bb6:	d118      	bne.n	8001bea <HAL_RCC_GetSysClockFreq+0x4a>
 8001bb8:	6819      	ldr	r1, [r3, #0]
 8001bba:	4822      	ldr	r0, [pc, #136]	; (8001c44 <HAL_RCC_GetSysClockFreq+0xa4>)
 8001bbc:	0709      	lsls	r1, r1, #28
 8001bbe:	bf55      	itete	pl
 8001bc0:	f8d3 1094 	ldrpl.w	r1, [r3, #148]	; 0x94
 8001bc4:	6819      	ldrmi	r1, [r3, #0]
 8001bc6:	f3c1 2103 	ubfxpl	r1, r1, #8, #4
 8001bca:	f3c1 1103 	ubfxmi	r1, r1, #4, #4
 8001bce:	f850 0021 	ldr.w	r0, [r0, r1, lsl #2]
 8001bd2:	b112      	cbz	r2, 8001bda <HAL_RCC_GetSysClockFreq+0x3a>
 8001bd4:	2a0c      	cmp	r2, #12
 8001bd6:	d009      	beq.n	8001bec <HAL_RCC_GetSysClockFreq+0x4c>
 8001bd8:	2000      	movs	r0, #0
 8001bda:	4770      	bx	lr
 8001bdc:	2a04      	cmp	r2, #4
 8001bde:	d02c      	beq.n	8001c3a <HAL_RCC_GetSysClockFreq+0x9a>
 8001be0:	2a08      	cmp	r2, #8
 8001be2:	4819      	ldr	r0, [pc, #100]	; (8001c48 <HAL_RCC_GetSysClockFreq+0xa8>)
 8001be4:	bf18      	it	ne
 8001be6:	2000      	movne	r0, #0
 8001be8:	4770      	bx	lr
 8001bea:	2000      	movs	r0, #0
 8001bec:	68d9      	ldr	r1, [r3, #12]
 8001bee:	68da      	ldr	r2, [r3, #12]
 8001bf0:	f001 0103 	and.w	r1, r1, #3
 8001bf4:	f3c2 1203 	ubfx	r2, r2, #4, #4
 8001bf8:	2902      	cmp	r1, #2
 8001bfa:	f102 0201 	add.w	r2, r2, #1
 8001bfe:	d008      	beq.n	8001c12 <HAL_RCC_GetSysClockFreq+0x72>
 8001c00:	2903      	cmp	r1, #3
 8001c02:	d015      	beq.n	8001c30 <HAL_RCC_GetSysClockFreq+0x90>
 8001c04:	fbb0 f0f2 	udiv	r0, r0, r2
 8001c08:	68d9      	ldr	r1, [r3, #12]
 8001c0a:	f3c1 2106 	ubfx	r1, r1, #8, #7
 8001c0e:	4348      	muls	r0, r1
 8001c10:	e006      	b.n	8001c20 <HAL_RCC_GetSysClockFreq+0x80>
 8001c12:	68d8      	ldr	r0, [r3, #12]
 8001c14:	490d      	ldr	r1, [pc, #52]	; (8001c4c <HAL_RCC_GetSysClockFreq+0xac>)
 8001c16:	f3c0 2006 	ubfx	r0, r0, #8, #7
 8001c1a:	fbb1 f2f2 	udiv	r2, r1, r2
 8001c1e:	4350      	muls	r0, r2
 8001c20:	68db      	ldr	r3, [r3, #12]
 8001c22:	f3c3 6341 	ubfx	r3, r3, #25, #2
 8001c26:	3301      	adds	r3, #1
 8001c28:	005b      	lsls	r3, r3, #1
 8001c2a:	fbb0 f0f3 	udiv	r0, r0, r3
 8001c2e:	4770      	bx	lr
 8001c30:	68d8      	ldr	r0, [r3, #12]
 8001c32:	4905      	ldr	r1, [pc, #20]	; (8001c48 <HAL_RCC_GetSysClockFreq+0xa8>)
 8001c34:	f3c0 2006 	ubfx	r0, r0, #8, #7
 8001c38:	e7ef      	b.n	8001c1a <HAL_RCC_GetSysClockFreq+0x7a>
 8001c3a:	4804      	ldr	r0, [pc, #16]	; (8001c4c <HAL_RCC_GetSysClockFreq+0xac>)
 8001c3c:	4770      	bx	lr
 8001c3e:	bf00      	nop
 8001c40:	40021000 	.word	0x40021000
 8001c44:	08004100 	.word	0x08004100
 8001c48:	007a1200 	.word	0x007a1200
 8001c4c:	00f42400 	.word	0x00f42400

08001c50 <LL_SetFlashLatency>:
 8001c50:	b5f0      	push	{r4, r5, r6, r7, lr}
 8001c52:	4c34      	ldr	r4, [pc, #208]	; (8001d24 <LL_SetFlashLatency+0xd4>)
 8001c54:	b091      	sub	sp, #68	; 0x44
 8001c56:	ad04      	add	r5, sp, #16
 8001c58:	4607      	mov	r7, r0
 8001c5a:	cc0f      	ldmia	r4!, {r0, r1, r2, r3}
 8001c5c:	c50f      	stmia	r5!, {r0, r1, r2, r3}
 8001c5e:	e894 0003 	ldmia.w	r4, {r0, r1}
 8001c62:	e885 0003 	stmia.w	r5, {r0, r1}
 8001c66:	466d      	mov	r5, sp
 8001c68:	f104 0308 	add.w	r3, r4, #8
 8001c6c:	ae0a      	add	r6, sp, #40	; 0x28
 8001c6e:	3418      	adds	r4, #24
 8001c70:	cb0f      	ldmia	r3, {r0, r1, r2, r3}
 8001c72:	e885 000f 	stmia.w	r5, {r0, r1, r2, r3}
 8001c76:	cc0f      	ldmia	r4!, {r0, r1, r2, r3}
 8001c78:	c60f      	stmia	r6!, {r0, r1, r2, r3}
 8001c7a:	e894 0003 	ldmia.w	r4, {r0, r1}
 8001c7e:	e886 0003 	stmia.w	r6, {r0, r1}
 8001c82:	b33f      	cbz	r7, 8001cd4 <LL_SetFlashLatency+0x84>
 8001c84:	4a28      	ldr	r2, [pc, #160]	; (8001d28 <LL_SetFlashLatency+0xd8>)
 8001c86:	6813      	ldr	r3, [r2, #0]
 8001c88:	f413 63c0 	ands.w	r3, r3, #1536	; 0x600
 8001c8c:	d124      	bne.n	8001cd8 <LL_SetFlashLatency+0x88>
 8001c8e:	4a27      	ldr	r2, [pc, #156]	; (8001d2c <LL_SetFlashLatency+0xdc>)
 8001c90:	4297      	cmp	r7, r2
 8001c92:	d81f      	bhi.n	8001cd4 <LL_SetFlashLatency+0x84>
 8001c94:	aa04      	add	r2, sp, #16
 8001c96:	f852 1b04 	ldr.w	r1, [r2], #4
 8001c9a:	42b9      	cmp	r1, r7
 8001c9c:	d317      	bcc.n	8001cce <LL_SetFlashLatency+0x7e>
 8001c9e:	aa10      	add	r2, sp, #64	; 0x40
 8001ca0:	eb02 0383 	add.w	r3, r2, r3, lsl #2
 8001ca4:	f853 0c18 	ldr.w	r0, [r3, #-24]
 8001ca8:	4a21      	ldr	r2, [pc, #132]	; (8001d30 <LL_SetFlashLatency+0xe0>)
 8001caa:	6813      	ldr	r3, [r2, #0]
 8001cac:	f023 030f 	bic.w	r3, r3, #15
 8001cb0:	4303      	orrs	r3, r0
 8001cb2:	6013      	str	r3, [r2, #0]
 8001cb4:	6813      	ldr	r3, [r2, #0]
 8001cb6:	f003 030f 	and.w	r3, r3, #15
 8001cba:	4298      	cmp	r0, r3
 8001cbc:	bf1c      	itt	ne
 8001cbe:	6813      	ldrne	r3, [r2, #0]
 8001cc0:	f003 030f 	andne.w	r3, r3, #15
 8001cc4:	1ac0      	subs	r0, r0, r3
 8001cc6:	bf18      	it	ne
 8001cc8:	2001      	movne	r0, #1
 8001cca:	b011      	add	sp, #68	; 0x44
 8001ccc:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8001cce:	3301      	adds	r3, #1
 8001cd0:	2b06      	cmp	r3, #6
 8001cd2:	d1e0      	bne.n	8001c96 <LL_SetFlashLatency+0x46>
 8001cd4:	2001      	movs	r0, #1
 8001cd6:	e7f8      	b.n	8001cca <LL_SetFlashLatency+0x7a>
 8001cd8:	6813      	ldr	r3, [r2, #0]
 8001cda:	f403 63c0 	and.w	r3, r3, #1536	; 0x600
 8001cde:	f5b3 7f00 	cmp.w	r3, #512	; 0x200
 8001ce2:	d10b      	bne.n	8001cfc <LL_SetFlashLatency+0xac>
 8001ce4:	4b13      	ldr	r3, [pc, #76]	; (8001d34 <LL_SetFlashLatency+0xe4>)
 8001ce6:	429f      	cmp	r7, r3
 8001ce8:	d8f4      	bhi.n	8001cd4 <LL_SetFlashLatency+0x84>
 8001cea:	2300      	movs	r3, #0
 8001cec:	f855 2b04 	ldr.w	r2, [r5], #4
 8001cf0:	42ba      	cmp	r2, r7
 8001cf2:	d2d4      	bcs.n	8001c9e <LL_SetFlashLatency+0x4e>
 8001cf4:	3301      	adds	r3, #1
 8001cf6:	2b04      	cmp	r3, #4
 8001cf8:	d1f8      	bne.n	8001cec <LL_SetFlashLatency+0x9c>
 8001cfa:	e7eb      	b.n	8001cd4 <LL_SetFlashLatency+0x84>
 8001cfc:	4b0e      	ldr	r3, [pc, #56]	; (8001d38 <LL_SetFlashLatency+0xe8>)
 8001cfe:	429f      	cmp	r7, r3
 8001d00:	d8e8      	bhi.n	8001cd4 <LL_SetFlashLatency+0x84>
 8001d02:	4b0e      	ldr	r3, [pc, #56]	; (8001d3c <LL_SetFlashLatency+0xec>)
 8001d04:	429f      	cmp	r7, r3
 8001d06:	d90a      	bls.n	8001d1e <LL_SetFlashLatency+0xce>
 8001d08:	4b0d      	ldr	r3, [pc, #52]	; (8001d40 <LL_SetFlashLatency+0xf0>)
 8001d0a:	429f      	cmp	r7, r3
 8001d0c:	bf8c      	ite	hi
 8001d0e:	2002      	movhi	r0, #2
 8001d10:	2001      	movls	r0, #1
 8001d12:	ab10      	add	r3, sp, #64	; 0x40
 8001d14:	eb03 0080 	add.w	r0, r3, r0, lsl #2
 8001d18:	f850 0c18 	ldr.w	r0, [r0, #-24]
 8001d1c:	e7c4      	b.n	8001ca8 <LL_SetFlashLatency+0x58>
 8001d1e:	2000      	movs	r0, #0
 8001d20:	e7f7      	b.n	8001d12 <LL_SetFlashLatency+0xc2>
 8001d22:	bf00      	nop
 8001d24:	08003eac 	.word	0x08003eac
 8001d28:	40007000 	.word	0x40007000
 8001d2c:	068e7780 	.word	0x068e7780
 8001d30:	40022000 	.word	0x40022000
 8001d34:	04c4b400 	.word	0x04c4b400
 8001d38:	018cba80 	.word	0x018cba80
 8001d3c:	007a1200 	.word	0x007a1200
 8001d40:	00f42400 	.word	0x00f42400

08001d44 <z_fatal_error>:
 8001d44:	b538      	push	{r3, r4, r5, lr}
 8001d46:	f3ef 8511 	mrs	r5, BASEPRI
 8001d4a:	2320      	movs	r3, #32
 8001d4c:	f383 8812 	msr	BASEPRI_MAX, r3
 8001d50:	f3bf 8f6f 	isb	sy
 8001d54:	4b06      	ldr	r3, [pc, #24]	; (8001d70 <z_fatal_error+0x2c>)
 8001d56:	689c      	ldr	r4, [r3, #8]
 8001d58:	f001 fce4 	bl	8003724 <k_sys_fatal_error_handler>
 8001d5c:	f385 8811 	msr	BASEPRI, r5
 8001d60:	f3bf 8f6f 	isb	sy
 8001d64:	4620      	mov	r0, r4
 8001d66:	e8bd 4038 	ldmia.w	sp!, {r3, r4, r5, lr}
 8001d6a:	f7fe bdfd 	b.w	8000968 <z_impl_k_thread_abort>
 8001d6e:	bf00      	nop
 8001d70:	20000378 	.word	0x20000378

08001d74 <z_sys_init_run_level>:
 8001d74:	b538      	push	{r3, r4, r5, lr}
 8001d76:	4b09      	ldr	r3, [pc, #36]	; (8001d9c <z_sys_init_run_level+0x28>)
 8001d78:	f853 4020 	ldr.w	r4, [r3, r0, lsl #2]
 8001d7c:	3001      	adds	r0, #1
 8001d7e:	f853 5020 	ldr.w	r5, [r3, r0, lsl #2]
 8001d82:	42a5      	cmp	r5, r4
 8001d84:	d800      	bhi.n	8001d88 <z_sys_init_run_level+0x14>
 8001d86:	bd38      	pop	{r3, r4, r5, pc}
 8001d88:	6863      	ldr	r3, [r4, #4]
 8001d8a:	b123      	cbz	r3, 8001d96 <z_sys_init_run_level+0x22>
 8001d8c:	4620      	mov	r0, r4
 8001d8e:	f001 fccc 	bl	800372a <do_device_init>
 8001d92:	3408      	adds	r4, #8
 8001d94:	e7f5      	b.n	8001d82 <z_sys_init_run_level+0xe>
 8001d96:	6823      	ldr	r3, [r4, #0]
 8001d98:	4798      	blx	r3
 8001d9a:	e7fa      	b.n	8001d92 <z_sys_init_run_level+0x1e>
 8001d9c:	08004140 	.word	0x08004140

08001da0 <bg_thread_main>:
 8001da0:	2201      	movs	r2, #1
 8001da2:	b570      	push	{r4, r5, r6, lr}
 8001da4:	4b2a      	ldr	r3, [pc, #168]	; (8001e50 <bg_thread_main+0xb0>)
 8001da6:	2003      	movs	r0, #3
 8001da8:	b086      	sub	sp, #24
 8001daa:	701a      	strb	r2, [r3, #0]
 8001dac:	f7ff ffe2 	bl	8001d74 <z_sys_init_run_level>
 8001db0:	f000 fda6 	bl	8002900 <boot_banner>
 8001db4:	f001 fcd5 	bl	8003762 <z_init_static>
 8001db8:	2004      	movs	r0, #4
 8001dba:	f7ff ffdb 	bl	8001d74 <z_sys_init_run_level>
 8001dbe:	4c25      	ldr	r4, [pc, #148]	; (8001e54 <bg_thread_main+0xb4>)
 8001dc0:	4d25      	ldr	r5, [pc, #148]	; (8001e58 <bg_thread_main+0xb8>)
 8001dc2:	4626      	mov	r6, r4
 8001dc4:	42ae      	cmp	r6, r5
 8001dc6:	f104 0430 	add.w	r4, r4, #48	; 0x30
 8001dca:	d310      	bcc.n	8001dee <bg_thread_main+0x4e>
 8001dcc:	f000 faba 	bl	8002344 <k_sched_lock>
 8001dd0:	4c20      	ldr	r4, [pc, #128]	; (8001e54 <bg_thread_main+0xb4>)
 8001dd2:	4e22      	ldr	r6, [pc, #136]	; (8001e5c <bg_thread_main+0xbc>)
 8001dd4:	42ac      	cmp	r4, r5
 8001dd6:	d326      	bcc.n	8001e26 <bg_thread_main+0x86>
 8001dd8:	f000 fac8 	bl	800236c <k_sched_unlock>
 8001ddc:	f7fe fb7e 	bl	80004dc <main>
 8001de0:	4a1f      	ldr	r2, [pc, #124]	; (8001e60 <bg_thread_main+0xc0>)
 8001de2:	7b13      	ldrb	r3, [r2, #12]
 8001de4:	f023 0301 	bic.w	r3, r3, #1
 8001de8:	7313      	strb	r3, [r2, #12]
 8001dea:	b006      	add	sp, #24
 8001dec:	bd70      	pop	{r4, r5, r6, pc}
 8001dee:	f854 3c0c 	ldr.w	r3, [r4, #-12]
 8001df2:	9305      	str	r3, [sp, #20]
 8001df4:	f854 3c10 	ldr.w	r3, [r4, #-16]
 8001df8:	9304      	str	r3, [sp, #16]
 8001dfa:	f854 3c14 	ldr.w	r3, [r4, #-20]
 8001dfe:	9303      	str	r3, [sp, #12]
 8001e00:	f854 3c18 	ldr.w	r3, [r4, #-24]
 8001e04:	9302      	str	r3, [sp, #8]
 8001e06:	f854 3c1c 	ldr.w	r3, [r4, #-28]
 8001e0a:	9301      	str	r3, [sp, #4]
 8001e0c:	f854 3c20 	ldr.w	r3, [r4, #-32]
 8001e10:	9300      	str	r3, [sp, #0]
 8001e12:	e954 230a 	ldrd	r2, r3, [r4, #-40]	; 0x28
 8001e16:	e954 010c 	ldrd	r0, r1, [r4, #-48]	; 0x30
 8001e1a:	f000 f8d1 	bl	8001fc0 <z_setup_new_thread>
 8001e1e:	f854 3c30 	ldr.w	r3, [r4, #-48]
 8001e22:	655e      	str	r6, [r3, #84]	; 0x54
 8001e24:	e7cd      	b.n	8001dc2 <bg_thread_main+0x22>
 8001e26:	e9d4 230a 	ldrd	r2, r3, [r4, #40]	; 0x28
 8001e2a:	f1b3 3fff 	cmp.w	r3, #4294967295	; 0xffffffff
 8001e2e:	bf08      	it	eq
 8001e30:	f1b2 3fff 	cmpeq.w	r2, #4294967295	; 0xffffffff
 8001e34:	d005      	beq.n	8001e42 <bg_thread_main+0xa2>
 8001e36:	ea52 0103 	orrs.w	r1, r2, r3
 8001e3a:	6820      	ldr	r0, [r4, #0]
 8001e3c:	d103      	bne.n	8001e46 <bg_thread_main+0xa6>
 8001e3e:	f001 fc9c 	bl	800377a <z_impl_k_thread_start>
 8001e42:	3430      	adds	r4, #48	; 0x30
 8001e44:	e7c6      	b.n	8001dd4 <bg_thread_main+0x34>
 8001e46:	4631      	mov	r1, r6
 8001e48:	3018      	adds	r0, #24
 8001e4a:	f000 fc5f 	bl	800270c <z_add_timeout>
 8001e4e:	e7f8      	b.n	8001e42 <bg_thread_main+0xa2>
 8001e50:	200003a9 	.word	0x200003a9
 8001e54:	08003eac 	.word	0x08003eac
 8001e58:	08003eac 	.word	0x08003eac
 8001e5c:	08003837 	.word	0x08003837
 8001e60:	20000108 	.word	0x20000108

08001e64 <z_bss_zero>:
 8001e64:	b508      	push	{r3, lr}
 8001e66:	4803      	ldr	r0, [pc, #12]	; (8001e74 <z_bss_zero+0x10>)
 8001e68:	4a03      	ldr	r2, [pc, #12]	; (8001e78 <z_bss_zero+0x14>)
 8001e6a:	2100      	movs	r1, #0
 8001e6c:	1a12      	subs	r2, r2, r0
 8001e6e:	f001 fc74 	bl	800375a <z_early_memset>
 8001e72:	bd08      	pop	{r3, pc}
 8001e74:	20000070 	.word	0x20000070
 8001e78:	200003ac 	.word	0x200003ac

08001e7c <z_init_cpu>:
 8001e7c:	2300      	movs	r3, #0
 8001e7e:	2201      	movs	r2, #1
 8001e80:	b570      	push	{r4, r5, r6, lr}
 8001e82:	b086      	sub	sp, #24
 8001e84:	e9cd 2304 	strd	r2, r3, [sp, #16]
 8001e88:	220f      	movs	r2, #15
 8001e8a:	9301      	str	r3, [sp, #4]
 8001e8c:	e9cd 3202 	strd	r3, r2, [sp, #8]
 8001e90:	2314      	movs	r3, #20
 8001e92:	f44f 72a0 	mov.w	r2, #320	; 0x140
 8001e96:	4d0e      	ldr	r5, [pc, #56]	; (8001ed0 <z_init_cpu+0x54>)
 8001e98:	4e0e      	ldr	r6, [pc, #56]	; (8001ed4 <z_init_cpu+0x58>)
 8001e9a:	fb03 5500 	mla	r5, r3, r0, r5
 8001e9e:	490e      	ldr	r1, [pc, #56]	; (8001ed8 <z_init_cpu+0x5c>)
 8001ea0:	eb06 16c0 	add.w	r6, r6, r0, lsl #7
 8001ea4:	4604      	mov	r4, r0
 8001ea6:	fb02 1100 	mla	r1, r2, r0, r1
 8001eaa:	4b0c      	ldr	r3, [pc, #48]	; (8001edc <z_init_cpu+0x60>)
 8001eac:	4630      	mov	r0, r6
 8001eae:	9500      	str	r5, [sp, #0]
 8001eb0:	f000 f886 	bl	8001fc0 <z_setup_new_thread>
 8001eb4:	7b73      	ldrb	r3, [r6, #13]
 8001eb6:	742c      	strb	r4, [r5, #16]
 8001eb8:	f023 0304 	bic.w	r3, r3, #4
 8001ebc:	7373      	strb	r3, [r6, #13]
 8001ebe:	4b08      	ldr	r3, [pc, #32]	; (8001ee0 <z_init_cpu+0x64>)
 8001ec0:	3401      	adds	r4, #1
 8001ec2:	eb03 23c4 	add.w	r3, r3, r4, lsl #11
 8001ec6:	60ee      	str	r6, [r5, #12]
 8001ec8:	606b      	str	r3, [r5, #4]
 8001eca:	b006      	add	sp, #24
 8001ecc:	bd70      	pop	{r4, r5, r6, pc}
 8001ece:	bf00      	nop
 8001ed0:	20000378 	.word	0x20000378
 8001ed4:	20000088 	.word	0x20000088
 8001ed8:	20000bb0 	.word	0x20000bb0
 8001edc:	08003765 	.word	0x08003765
 8001ee0:	200003b0 	.word	0x200003b0

08001ee4 <z_cstart>:
 8001ee4:	b5bf      	push	{r0, r1, r2, r3, r4, r5, r7, lr}
 8001ee6:	2000      	movs	r0, #0
 8001ee8:	f7ff ff44 	bl	8001d74 <z_sys_init_run_level>
 8001eec:	4b2c      	ldr	r3, [pc, #176]	; (8001fa0 <z_cstart+0xbc>)
 8001eee:	f503 6200 	add.w	r2, r3, #2048	; 0x800
 8001ef2:	f382 8808 	msr	MSP, r2
 8001ef6:	f383 880a 	msr	MSPLIM, r3
 8001efa:	2400      	movs	r4, #0
 8001efc:	23e0      	movs	r3, #224	; 0xe0
 8001efe:	4d29      	ldr	r5, [pc, #164]	; (8001fa4 <z_cstart+0xc0>)
 8001f00:	4e29      	ldr	r6, [pc, #164]	; (8001fa8 <z_cstart+0xc4>)
 8001f02:	f885 3022 	strb.w	r3, [r5, #34]	; 0x22
 8001f06:	77ec      	strb	r4, [r5, #31]
 8001f08:	762c      	strb	r4, [r5, #24]
 8001f0a:	766c      	strb	r4, [r5, #25]
 8001f0c:	76ac      	strb	r4, [r5, #26]
 8001f0e:	f885 4020 	strb.w	r4, [r5, #32]
 8001f12:	6a6b      	ldr	r3, [r5, #36]	; 0x24
 8001f14:	4f25      	ldr	r7, [pc, #148]	; (8001fac <z_cstart+0xc8>)
 8001f16:	f443 23e0 	orr.w	r3, r3, #458752	; 0x70000
 8001f1a:	626b      	str	r3, [r5, #36]	; 0x24
 8001f1c:	f7fe fcf4 	bl	8000908 <z_arm_fault_init>
 8001f20:	f7fe fe28 	bl	8000b74 <z_arm_cpu_idle_init>
 8001f24:	f04f 33ff 	mov.w	r3, #4294967295	; 0xffffffff
 8001f28:	62ab      	str	r3, [r5, #40]	; 0x28
 8001f2a:	62eb      	str	r3, [r5, #44]	; 0x2c
 8001f2c:	f7fe ffae 	bl	8000e8c <z_arm_mpu_init>
 8001f30:	f7fe fe44 	bl	8000bbc <z_arm_configure_static_mpu_regions>
 8001f34:	f240 1201 	movw	r2, #257	; 0x101
 8001f38:	4b1d      	ldr	r3, [pc, #116]	; (8001fb0 <z_cstart+0xcc>)
 8001f3a:	4d1e      	ldr	r5, [pc, #120]	; (8001fb4 <z_cstart+0xd0>)
 8001f3c:	819a      	strh	r2, [r3, #12]
 8001f3e:	60b3      	str	r3, [r6, #8]
 8001f40:	e9c3 4418 	strd	r4, r4, [r3, #96]	; 0x60
 8001f44:	66dc      	str	r4, [r3, #108]	; 0x6c
 8001f46:	f001 fbd9 	bl	80036fc <z_device_state_init>
 8001f4a:	f7fe fb41 	bl	80005d0 <soc_early_init_hook>
 8001f4e:	2001      	movs	r0, #1
 8001f50:	f7ff ff10 	bl	8001d74 <z_sys_init_run_level>
 8001f54:	2002      	movs	r0, #2
 8001f56:	f7ff ff0d 	bl	8001d74 <z_sys_init_run_level>
 8001f5a:	f000 fa3b 	bl	80023d4 <z_sched_init>
 8001f5e:	4b16      	ldr	r3, [pc, #88]	; (8001fb8 <z_cstart+0xd4>)
 8001f60:	6175      	str	r5, [r6, #20]
 8001f62:	9305      	str	r3, [sp, #20]
 8001f64:	2301      	movs	r3, #1
 8001f66:	4915      	ldr	r1, [pc, #84]	; (8001fbc <z_cstart+0xd8>)
 8001f68:	f44f 6280 	mov.w	r2, #1024	; 0x400
 8001f6c:	e9cd 4303 	strd	r4, r3, [sp, #12]
 8001f70:	4628      	mov	r0, r5
 8001f72:	463b      	mov	r3, r7
 8001f74:	e9cd 4401 	strd	r4, r4, [sp, #4]
 8001f78:	9400      	str	r4, [sp, #0]
 8001f7a:	f000 f821 	bl	8001fc0 <z_setup_new_thread>
 8001f7e:	4606      	mov	r6, r0
 8001f80:	7b6a      	ldrb	r2, [r5, #13]
 8001f82:	4628      	mov	r0, r5
 8001f84:	f022 0204 	bic.w	r2, r2, #4
 8001f88:	736a      	strb	r2, [r5, #13]
 8001f8a:	f001 fc0a 	bl	80037a2 <z_ready_thread>
 8001f8e:	4620      	mov	r0, r4
 8001f90:	f7ff ff74 	bl	8001e7c <z_init_cpu>
 8001f94:	463a      	mov	r2, r7
 8001f96:	4631      	mov	r1, r6
 8001f98:	4628      	mov	r0, r5
 8001f9a:	f7fe fdc7 	bl	8000b2c <arch_switch_to_main_thread>
 8001f9e:	bf00      	nop
 8001fa0:	200003b0 	.word	0x200003b0
 8001fa4:	e000ed00 	.word	0xe000ed00
 8001fa8:	20000378 	.word	0x20000378
 8001fac:	08001da1 	.word	0x08001da1
 8001fb0:	20000188 	.word	0x20000188
 8001fb4:	20000108 	.word	0x20000108
 8001fb8:	08004269 	.word	0x08004269
 8001fbc:	20000cf0 	.word	0x20000cf0

08001fc0 <z_setup_new_thread>:
 8001fc0:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
 8001fc4:	4698      	mov	r8, r3
 8001fc6:	b085      	sub	sp, #20
 8001fc8:	f100 0358 	add.w	r3, r0, #88	; 0x58
 8001fcc:	e9c0 3316 	strd	r3, r3, [r0, #88]	; 0x58
 8001fd0:	9b10      	ldr	r3, [sp, #64]	; 0x40
 8001fd2:	2600      	movs	r6, #0
 8001fd4:	7303      	strb	r3, [r0, #12]
 8001fd6:	2304      	movs	r3, #4
 8001fd8:	3207      	adds	r2, #7
 8001fda:	f022 0507 	bic.w	r5, r2, #7
 8001fde:	7343      	strb	r3, [r0, #13]
 8001fe0:	9b0f      	ldr	r3, [sp, #60]	; 0x3c
 8001fe2:	eb01 0905 	add.w	r9, r1, r5
 8001fe6:	460f      	mov	r7, r1
 8001fe8:	7383      	strb	r3, [r0, #14]
 8001fea:	4649      	mov	r1, r9
 8001fec:	e9c0 6606 	strd	r6, r6, [r0, #24]
 8001ff0:	6086      	str	r6, [r0, #8]
 8001ff2:	73c6      	strb	r6, [r0, #15]
 8001ff4:	4604      	mov	r4, r0
 8001ff6:	f7fe fb21 	bl	800063c <arch_tls_stack_setup>
 8001ffa:	9b0e      	ldr	r3, [sp, #56]	; 0x38
 8001ffc:	3007      	adds	r0, #7
 8001ffe:	f020 0007 	bic.w	r0, r0, #7
 8002002:	66a0      	str	r0, [r4, #104]	; 0x68
 8002004:	e9c4 7518 	strd	r7, r5, [r4, #96]	; 0x60
 8002008:	9302      	str	r3, [sp, #8]
 800200a:	9b0d      	ldr	r3, [sp, #52]	; 0x34
 800200c:	eba9 0900 	sub.w	r9, r9, r0
 8002010:	9301      	str	r3, [sp, #4]
 8002012:	9b0c      	ldr	r3, [sp, #48]	; 0x30
 8002014:	464a      	mov	r2, r9
 8002016:	9300      	str	r3, [sp, #0]
 8002018:	4639      	mov	r1, r7
 800201a:	4643      	mov	r3, r8
 800201c:	4620      	mov	r0, r4
 800201e:	f7fe fd69 	bl	8000af4 <arch_new_thread>
 8002022:	4b05      	ldr	r3, [pc, #20]	; (8002038 <z_setup_new_thread+0x78>)
 8002024:	6566      	str	r6, [r4, #84]	; 0x54
 8002026:	689b      	ldr	r3, [r3, #8]
 8002028:	b103      	cbz	r3, 800202c <z_setup_new_thread+0x6c>
 800202a:	6edb      	ldr	r3, [r3, #108]	; 0x6c
 800202c:	4648      	mov	r0, r9
 800202e:	66e3      	str	r3, [r4, #108]	; 0x6c
 8002030:	b005      	add	sp, #20
 8002032:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
 8002036:	bf00      	nop
 8002038:	20000378 	.word	0x20000378

0800203c <unready_thread>:
 800203c:	b538      	push	{r3, r4, r5, lr}
 800203e:	f990 200d 	ldrsb.w	r2, [r0, #13]
 8002042:	4601      	mov	r1, r0
 8002044:	2a00      	cmp	r2, #0
 8002046:	7b43      	ldrb	r3, [r0, #13]
 8002048:	da04      	bge.n	8002054 <unready_thread+0x18>
 800204a:	f003 037f 	and.w	r3, r3, #127	; 0x7f
 800204e:	7343      	strb	r3, [r0, #13]
 8002050:	f001 fb95 	bl	800377e <sys_dlist_remove>
 8002054:	4d0d      	ldr	r5, [pc, #52]	; (800208c <unready_thread+0x50>)
 8002056:	462a      	mov	r2, r5
 8002058:	f852 4f18 	ldr.w	r4, [r2, #24]!
 800205c:	68ab      	ldr	r3, [r5, #8]
 800205e:	4294      	cmp	r4, r2
 8002060:	d000      	beq.n	8002064 <unready_thread+0x28>
 8002062:	b904      	cbnz	r4, 8002066 <unready_thread+0x2a>
 8002064:	68ec      	ldr	r4, [r5, #12]
 8002066:	428b      	cmp	r3, r1
 8002068:	d007      	beq.n	800207a <unready_thread+0x3e>
 800206a:	7b5a      	ldrb	r2, [r3, #13]
 800206c:	06d2      	lsls	r2, r2, #27
 800206e:	d104      	bne.n	800207a <unready_thread+0x3e>
 8002070:	89da      	ldrh	r2, [r3, #14]
 8002072:	2a7f      	cmp	r2, #127	; 0x7f
 8002074:	d901      	bls.n	800207a <unready_thread+0x3e>
 8002076:	69a2      	ldr	r2, [r4, #24]
 8002078:	b12a      	cbz	r2, 8002086 <unready_thread+0x4a>
 800207a:	42a3      	cmp	r3, r4
 800207c:	d002      	beq.n	8002084 <unready_thread+0x48>
 800207e:	4620      	mov	r0, r4
 8002080:	f000 fa8c 	bl	800259c <z_reset_time_slice>
 8002084:	4623      	mov	r3, r4
 8002086:	616b      	str	r3, [r5, #20]
 8002088:	bd38      	pop	{r3, r4, r5, pc}
 800208a:	bf00      	nop
 800208c:	20000378 	.word	0x20000378

08002090 <ready_thread>:
 8002090:	b570      	push	{r4, r5, r6, lr}
 8002092:	f990 300d 	ldrsb.w	r3, [r0, #13]
 8002096:	7b42      	ldrb	r2, [r0, #13]
 8002098:	2b00      	cmp	r3, #0
 800209a:	db36      	blt.n	800210a <ready_thread+0x7a>
 800209c:	06d1      	lsls	r1, r2, #27
 800209e:	d134      	bne.n	800210a <ready_thread+0x7a>
 80020a0:	6983      	ldr	r3, [r0, #24]
 80020a2:	2b00      	cmp	r3, #0
 80020a4:	d131      	bne.n	800210a <ready_thread+0x7a>
 80020a6:	4c1c      	ldr	r4, [pc, #112]	; (8002118 <ready_thread+0x88>)
 80020a8:	f062 027f 	orn	r2, r2, #127	; 0x7f
 80020ac:	7342      	strb	r2, [r0, #13]
 80020ae:	4622      	mov	r2, r4
 80020b0:	f852 1f18 	ldr.w	r1, [r2, #24]!
 80020b4:	4291      	cmp	r1, r2
 80020b6:	bf18      	it	ne
 80020b8:	460b      	movne	r3, r1
 80020ba:	69e1      	ldr	r1, [r4, #28]
 80020bc:	b923      	cbnz	r3, 80020c8 <ready_thread+0x38>
 80020be:	e9c0 2100 	strd	r2, r1, [r0]
 80020c2:	6008      	str	r0, [r1, #0]
 80020c4:	61e0      	str	r0, [r4, #28]
 80020c6:	e00c      	b.n	80020e2 <ready_thread+0x52>
 80020c8:	f990 500e 	ldrsb.w	r5, [r0, #14]
 80020cc:	f993 600e 	ldrsb.w	r6, [r3, #14]
 80020d0:	42b5      	cmp	r5, r6
 80020d2:	d01b      	beq.n	800210c <ready_thread+0x7c>
 80020d4:	42ae      	cmp	r6, r5
 80020d6:	dd19      	ble.n	800210c <ready_thread+0x7c>
 80020d8:	6859      	ldr	r1, [r3, #4]
 80020da:	e9c0 3100 	strd	r3, r1, [r0]
 80020de:	6008      	str	r0, [r1, #0]
 80020e0:	6058      	str	r0, [r3, #4]
 80020e2:	69a5      	ldr	r5, [r4, #24]
 80020e4:	4295      	cmp	r5, r2
 80020e6:	d000      	beq.n	80020ea <ready_thread+0x5a>
 80020e8:	b905      	cbnz	r5, 80020ec <ready_thread+0x5c>
 80020ea:	68e5      	ldr	r5, [r4, #12]
 80020ec:	68a3      	ldr	r3, [r4, #8]
 80020ee:	7b5a      	ldrb	r2, [r3, #13]
 80020f0:	06d2      	lsls	r2, r2, #27
 80020f2:	d104      	bne.n	80020fe <ready_thread+0x6e>
 80020f4:	89da      	ldrh	r2, [r3, #14]
 80020f6:	2a7f      	cmp	r2, #127	; 0x7f
 80020f8:	d901      	bls.n	80020fe <ready_thread+0x6e>
 80020fa:	69aa      	ldr	r2, [r5, #24]
 80020fc:	b152      	cbz	r2, 8002114 <ready_thread+0x84>
 80020fe:	42ab      	cmp	r3, r5
 8002100:	d002      	beq.n	8002108 <ready_thread+0x78>
 8002102:	4628      	mov	r0, r5
 8002104:	f000 fa4a 	bl	800259c <z_reset_time_slice>
 8002108:	6165      	str	r5, [r4, #20]
 800210a:	bd70      	pop	{r4, r5, r6, pc}
 800210c:	4299      	cmp	r1, r3
 800210e:	d0d6      	beq.n	80020be <ready_thread+0x2e>
 8002110:	681b      	ldr	r3, [r3, #0]
 8002112:	e7d3      	b.n	80020bc <ready_thread+0x2c>
 8002114:	6163      	str	r3, [r4, #20]
 8002116:	e7f8      	b.n	800210a <ready_thread+0x7a>
 8002118:	20000378 	.word	0x20000378

0800211c <z_thread_halt>:
 800211c:	2a00      	cmp	r2, #0
 800211e:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
 8002122:	bf0c      	ite	eq
 8002124:	f04f 0910 	moveq.w	r9, #16
 8002128:	f04f 0908 	movne.w	r9, #8
 800212c:	7b42      	ldrb	r2, [r0, #13]
 800212e:	4604      	mov	r4, r0
 8002130:	ea19 0f02 	tst.w	r9, r2
 8002134:	460f      	mov	r7, r1
 8002136:	d121      	bne.n	800217c <z_thread_halt+0x60>
 8002138:	ea49 0302 	orr.w	r3, r9, r2
 800213c:	09d2      	lsrs	r2, r2, #7
 800213e:	d12a      	bne.n	8002196 <z_thread_halt+0x7a>
 8002140:	7343      	strb	r3, [r0, #13]
 8002142:	f1b9 0f08 	cmp.w	r9, #8
 8002146:	d02c      	beq.n	80021a2 <z_thread_halt+0x86>
 8002148:	f04f 0800 	mov.w	r8, #0
 800214c:	4e34      	ldr	r6, [pc, #208]	; (8002220 <z_thread_halt+0x104>)
 800214e:	4633      	mov	r3, r6
 8002150:	f853 5f18 	ldr.w	r5, [r3, #24]!
 8002154:	429d      	cmp	r5, r3
 8002156:	d000      	beq.n	800215a <z_thread_halt+0x3e>
 8002158:	b905      	cbnz	r5, 800215c <z_thread_halt+0x40>
 800215a:	68f5      	ldr	r5, [r6, #12]
 800215c:	68b3      	ldr	r3, [r6, #8]
 800215e:	42ab      	cmp	r3, r5
 8002160:	d002      	beq.n	8002168 <z_thread_halt+0x4c>
 8002162:	4628      	mov	r0, r5
 8002164:	f000 fa1a 	bl	800259c <z_reset_time_slice>
 8002168:	f1b9 0f10 	cmp.w	r9, #16
 800216c:	6175      	str	r5, [r6, #20]
 800216e:	d144      	bne.n	80021fa <z_thread_halt+0xde>
 8002170:	f3bf 8f5f 	dmb	sy
 8002174:	7b63      	ldrb	r3, [r4, #13]
 8002176:	f023 0360 	bic.w	r3, r3, #96	; 0x60
 800217a:	7363      	strb	r3, [r4, #13]
 800217c:	4b28      	ldr	r3, [pc, #160]	; (8002220 <z_thread_halt+0x104>)
 800217e:	689b      	ldr	r3, [r3, #8]
 8002180:	42a3      	cmp	r3, r4
 8002182:	d147      	bne.n	8002214 <z_thread_halt+0xf8>
 8002184:	f3ef 8305 	mrs	r3, IPSR
 8002188:	2b00      	cmp	r3, #0
 800218a:	d143      	bne.n	8002214 <z_thread_halt+0xf8>
 800218c:	4638      	mov	r0, r7
 800218e:	e8bd 43f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
 8002192:	f7fe bbff 	b.w	8000994 <arch_swap>
 8002196:	f003 037f 	and.w	r3, r3, #127	; 0x7f
 800219a:	7343      	strb	r3, [r0, #13]
 800219c:	f001 faef 	bl	800377e <sys_dlist_remove>
 80021a0:	e7cf      	b.n	8002142 <z_thread_halt+0x26>
 80021a2:	68a3      	ldr	r3, [r4, #8]
 80021a4:	b113      	cbz	r3, 80021ac <z_thread_halt+0x90>
 80021a6:	4620      	mov	r0, r4
 80021a8:	f001 faf1 	bl	800378e <unpend_thread_no_timeout>
 80021ac:	f104 0018 	add.w	r0, r4, #24
 80021b0:	f001 fb67 	bl	8003882 <z_abort_timeout>
 80021b4:	6da5      	ldr	r5, [r4, #88]	; 0x58
 80021b6:	f104 0658 	add.w	r6, r4, #88	; 0x58
 80021ba:	42ae      	cmp	r6, r5
 80021bc:	d011      	beq.n	80021e2 <z_thread_halt+0xc6>
 80021be:	f04f 0800 	mov.w	r8, #0
 80021c2:	b175      	cbz	r5, 80021e2 <z_thread_halt+0xc6>
 80021c4:	4628      	mov	r0, r5
 80021c6:	f001 fae2 	bl	800378e <unpend_thread_no_timeout>
 80021ca:	f105 0018 	add.w	r0, r5, #24
 80021ce:	f001 fb58 	bl	8003882 <z_abort_timeout>
 80021d2:	4628      	mov	r0, r5
 80021d4:	f8c5 8078 	str.w	r8, [r5, #120]	; 0x78
 80021d8:	f7ff ff5a 	bl	8002090 <ready_thread>
 80021dc:	6da5      	ldr	r5, [r4, #88]	; 0x58
 80021de:	42ae      	cmp	r6, r5
 80021e0:	d1ef      	bne.n	80021c2 <z_thread_halt+0xa6>
 80021e2:	4b0f      	ldr	r3, [pc, #60]	; (8002220 <z_thread_halt+0x104>)
 80021e4:	689b      	ldr	r3, [r3, #8]
 80021e6:	429c      	cmp	r4, r3
 80021e8:	d1ae      	bne.n	8002148 <z_thread_halt+0x2c>
 80021ea:	f3ef 8805 	mrs	r8, IPSR
 80021ee:	f1b8 0800 	subs.w	r8, r8, #0
 80021f2:	bf18      	it	ne
 80021f4:	f04f 0801 	movne.w	r8, #1
 80021f8:	e7a8      	b.n	800214c <z_thread_halt+0x30>
 80021fa:	f1b8 0f00 	cmp.w	r8, #0
 80021fe:	d0b7      	beq.n	8002170 <z_thread_halt+0x54>
 8002200:	f240 1201 	movw	r2, #257	; 0x101
 8002204:	4b07      	ldr	r3, [pc, #28]	; (8002224 <z_thread_halt+0x108>)
 8002206:	819a      	strh	r2, [r3, #12]
 8002208:	2200      	movs	r2, #0
 800220a:	60b3      	str	r3, [r6, #8]
 800220c:	e9c3 2218 	strd	r2, r2, [r3, #96]	; 0x60
 8002210:	66da      	str	r2, [r3, #108]	; 0x6c
 8002212:	e7ad      	b.n	8002170 <z_thread_halt+0x54>
 8002214:	f387 8811 	msr	BASEPRI, r7
 8002218:	f3bf 8f6f 	isb	sy
 800221c:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
 8002220:	20000378 	.word	0x20000378
 8002224:	20000188 	.word	0x20000188

08002228 <move_thread_to_end_of_prio_q>:
 8002228:	b570      	push	{r4, r5, r6, lr}
 800222a:	f990 200d 	ldrsb.w	r2, [r0, #13]
 800222e:	4601      	mov	r1, r0
 8002230:	2a00      	cmp	r2, #0
 8002232:	7b43      	ldrb	r3, [r0, #13]
 8002234:	da04      	bge.n	8002240 <move_thread_to_end_of_prio_q+0x18>
 8002236:	f003 037f 	and.w	r3, r3, #127	; 0x7f
 800223a:	7343      	strb	r3, [r0, #13]
 800223c:	f001 fa9f 	bl	800377e <sys_dlist_remove>
 8002240:	4c1d      	ldr	r4, [pc, #116]	; (80022b8 <move_thread_to_end_of_prio_q+0x90>)
 8002242:	7b4b      	ldrb	r3, [r1, #13]
 8002244:	4622      	mov	r2, r4
 8002246:	f063 037f 	orn	r3, r3, #127	; 0x7f
 800224a:	734b      	strb	r3, [r1, #13]
 800224c:	f852 3f18 	ldr.w	r3, [r2, #24]!
 8002250:	69e0      	ldr	r0, [r4, #28]
 8002252:	4293      	cmp	r3, r2
 8002254:	bf08      	it	eq
 8002256:	2300      	moveq	r3, #0
 8002258:	b923      	cbnz	r3, 8002264 <move_thread_to_end_of_prio_q+0x3c>
 800225a:	e9c1 2000 	strd	r2, r0, [r1]
 800225e:	6001      	str	r1, [r0, #0]
 8002260:	61e1      	str	r1, [r4, #28]
 8002262:	e00c      	b.n	800227e <move_thread_to_end_of_prio_q+0x56>
 8002264:	f991 500e 	ldrsb.w	r5, [r1, #14]
 8002268:	f993 600e 	ldrsb.w	r6, [r3, #14]
 800226c:	42b5      	cmp	r5, r6
 800226e:	d01e      	beq.n	80022ae <move_thread_to_end_of_prio_q+0x86>
 8002270:	42ae      	cmp	r6, r5
 8002272:	dd1c      	ble.n	80022ae <move_thread_to_end_of_prio_q+0x86>
 8002274:	6858      	ldr	r0, [r3, #4]
 8002276:	e9c1 3000 	strd	r3, r0, [r1]
 800227a:	6001      	str	r1, [r0, #0]
 800227c:	6059      	str	r1, [r3, #4]
 800227e:	69a5      	ldr	r5, [r4, #24]
 8002280:	68a3      	ldr	r3, [r4, #8]
 8002282:	4295      	cmp	r5, r2
 8002284:	d000      	beq.n	8002288 <move_thread_to_end_of_prio_q+0x60>
 8002286:	b905      	cbnz	r5, 800228a <move_thread_to_end_of_prio_q+0x62>
 8002288:	68e5      	ldr	r5, [r4, #12]
 800228a:	428b      	cmp	r3, r1
 800228c:	d007      	beq.n	800229e <move_thread_to_end_of_prio_q+0x76>
 800228e:	7b5a      	ldrb	r2, [r3, #13]
 8002290:	06d2      	lsls	r2, r2, #27
 8002292:	d104      	bne.n	800229e <move_thread_to_end_of_prio_q+0x76>
 8002294:	89da      	ldrh	r2, [r3, #14]
 8002296:	2a7f      	cmp	r2, #127	; 0x7f
 8002298:	d901      	bls.n	800229e <move_thread_to_end_of_prio_q+0x76>
 800229a:	69aa      	ldr	r2, [r5, #24]
 800229c:	b12a      	cbz	r2, 80022aa <move_thread_to_end_of_prio_q+0x82>
 800229e:	42ab      	cmp	r3, r5
 80022a0:	d002      	beq.n	80022a8 <move_thread_to_end_of_prio_q+0x80>
 80022a2:	4628      	mov	r0, r5
 80022a4:	f000 f97a 	bl	800259c <z_reset_time_slice>
 80022a8:	462b      	mov	r3, r5
 80022aa:	6163      	str	r3, [r4, #20]
 80022ac:	bd70      	pop	{r4, r5, r6, pc}
 80022ae:	4298      	cmp	r0, r3
 80022b0:	d0d3      	beq.n	800225a <move_thread_to_end_of_prio_q+0x32>
 80022b2:	681b      	ldr	r3, [r3, #0]
 80022b4:	e7d0      	b.n	8002258 <move_thread_to_end_of_prio_q+0x30>
 80022b6:	bf00      	nop
 80022b8:	20000378 	.word	0x20000378

080022bc <z_reschedule>:
 80022bc:	b949      	cbnz	r1, 80022d2 <z_reschedule+0x16>
 80022be:	f3ef 8005 	mrs	r0, IPSR
 80022c2:	b930      	cbnz	r0, 80022d2 <z_reschedule+0x16>
 80022c4:	4b05      	ldr	r3, [pc, #20]	; (80022dc <z_reschedule+0x20>)
 80022c6:	695a      	ldr	r2, [r3, #20]
 80022c8:	689b      	ldr	r3, [r3, #8]
 80022ca:	429a      	cmp	r2, r3
 80022cc:	d001      	beq.n	80022d2 <z_reschedule+0x16>
 80022ce:	f7fe bb61 	b.w	8000994 <arch_swap>
 80022d2:	f381 8811 	msr	BASEPRI, r1
 80022d6:	f3bf 8f6f 	isb	sy
 80022da:	4770      	bx	lr
 80022dc:	20000378 	.word	0x20000378

080022e0 <z_sched_start>:
 80022e0:	b510      	push	{r4, lr}
 80022e2:	f3ef 8411 	mrs	r4, BASEPRI
 80022e6:	2220      	movs	r2, #32
 80022e8:	f382 8812 	msr	BASEPRI_MAX, r2
 80022ec:	f3bf 8f6f 	isb	sy
 80022f0:	7b42      	ldrb	r2, [r0, #13]
 80022f2:	0751      	lsls	r1, r2, #29
 80022f4:	d404      	bmi.n	8002300 <z_sched_start+0x20>
 80022f6:	f384 8811 	msr	BASEPRI, r4
 80022fa:	f3bf 8f6f 	isb	sy
 80022fe:	bd10      	pop	{r4, pc}
 8002300:	f022 0204 	bic.w	r2, r2, #4
 8002304:	7342      	strb	r2, [r0, #13]
 8002306:	f7ff fec3 	bl	8002090 <ready_thread>
 800230a:	4621      	mov	r1, r4
 800230c:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
 8002310:	4801      	ldr	r0, [pc, #4]	; (8002318 <z_sched_start+0x38>)
 8002312:	f7ff bfd3 	b.w	80022bc <z_reschedule>
 8002316:	bf00      	nop
 8002318:	200003aa 	.word	0x200003aa

0800231c <z_reschedule_irqlock>:
 800231c:	4603      	mov	r3, r0
 800231e:	b948      	cbnz	r0, 8002334 <z_reschedule_irqlock+0x18>
 8002320:	f3ef 8205 	mrs	r2, IPSR
 8002324:	b932      	cbnz	r2, 8002334 <z_reschedule_irqlock+0x18>
 8002326:	4a06      	ldr	r2, [pc, #24]	; (8002340 <z_reschedule_irqlock+0x24>)
 8002328:	6951      	ldr	r1, [r2, #20]
 800232a:	6892      	ldr	r2, [r2, #8]
 800232c:	4291      	cmp	r1, r2
 800232e:	d001      	beq.n	8002334 <z_reschedule_irqlock+0x18>
 8002330:	f7fe bb30 	b.w	8000994 <arch_swap>
 8002334:	f383 8811 	msr	BASEPRI, r3
 8002338:	f3bf 8f6f 	isb	sy
 800233c:	4770      	bx	lr
 800233e:	bf00      	nop
 8002340:	20000378 	.word	0x20000378

08002344 <k_sched_lock>:
 8002344:	f3ef 8111 	mrs	r1, BASEPRI
 8002348:	2320      	movs	r3, #32
 800234a:	f383 8812 	msr	BASEPRI_MAX, r3
 800234e:	f3bf 8f6f 	isb	sy
 8002352:	4b05      	ldr	r3, [pc, #20]	; (8002368 <k_sched_lock+0x24>)
 8002354:	689a      	ldr	r2, [r3, #8]
 8002356:	7bd3      	ldrb	r3, [r2, #15]
 8002358:	3b01      	subs	r3, #1
 800235a:	73d3      	strb	r3, [r2, #15]
 800235c:	f381 8811 	msr	BASEPRI, r1
 8002360:	f3bf 8f6f 	isb	sy
 8002364:	4770      	bx	lr
 8002366:	bf00      	nop
 8002368:	20000378 	.word	0x20000378

0800236c <k_sched_unlock>:
 800236c:	b570      	push	{r4, r5, r6, lr}
 800236e:	f3ef 8611 	mrs	r6, BASEPRI
 8002372:	2320      	movs	r3, #32
 8002374:	f383 8812 	msr	BASEPRI_MAX, r3
 8002378:	f3bf 8f6f 	isb	sy
 800237c:	4d14      	ldr	r5, [pc, #80]	; (80023d0 <k_sched_unlock+0x64>)
 800237e:	68ab      	ldr	r3, [r5, #8]
 8002380:	7bda      	ldrb	r2, [r3, #15]
 8002382:	3201      	adds	r2, #1
 8002384:	73da      	strb	r2, [r3, #15]
 8002386:	462a      	mov	r2, r5
 8002388:	f852 4f18 	ldr.w	r4, [r2, #24]!
 800238c:	4294      	cmp	r4, r2
 800238e:	d000      	beq.n	8002392 <k_sched_unlock+0x26>
 8002390:	b904      	cbnz	r4, 8002394 <k_sched_unlock+0x28>
 8002392:	68ec      	ldr	r4, [r5, #12]
 8002394:	7b5a      	ldrb	r2, [r3, #13]
 8002396:	06d2      	lsls	r2, r2, #27
 8002398:	d104      	bne.n	80023a4 <k_sched_unlock+0x38>
 800239a:	89da      	ldrh	r2, [r3, #14]
 800239c:	2a7f      	cmp	r2, #127	; 0x7f
 800239e:	d901      	bls.n	80023a4 <k_sched_unlock+0x38>
 80023a0:	69a2      	ldr	r2, [r4, #24]
 80023a2:	b12a      	cbz	r2, 80023b0 <k_sched_unlock+0x44>
 80023a4:	42a3      	cmp	r3, r4
 80023a6:	d002      	beq.n	80023ae <k_sched_unlock+0x42>
 80023a8:	4620      	mov	r0, r4
 80023aa:	f000 f8f7 	bl	800259c <z_reset_time_slice>
 80023ae:	4623      	mov	r3, r4
 80023b0:	616b      	str	r3, [r5, #20]
 80023b2:	f386 8811 	msr	BASEPRI, r6
 80023b6:	f3bf 8f6f 	isb	sy
 80023ba:	f3ef 8011 	mrs	r0, BASEPRI
 80023be:	2320      	movs	r3, #32
 80023c0:	f383 8812 	msr	BASEPRI_MAX, r3
 80023c4:	f3bf 8f6f 	isb	sy
 80023c8:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
 80023cc:	f7ff bfa6 	b.w	800231c <z_reschedule_irqlock>
 80023d0:	20000378 	.word	0x20000378

080023d4 <z_sched_init>:
 80023d4:	4b02      	ldr	r3, [pc, #8]	; (80023e0 <z_sched_init+0xc>)
 80023d6:	f103 0218 	add.w	r2, r3, #24
 80023da:	e9c3 2206 	strd	r2, r2, [r3, #24]
 80023de:	4770      	bx	lr
 80023e0:	20000378 	.word	0x20000378

080023e4 <z_impl_k_yield>:
 80023e4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 80023e6:	f3ef 8611 	mrs	r6, BASEPRI
 80023ea:	2320      	movs	r3, #32
 80023ec:	f383 8812 	msr	BASEPRI_MAX, r3
 80023f0:	f3bf 8f6f 	isb	sy
 80023f4:	4c1d      	ldr	r4, [pc, #116]	; (800246c <z_impl_k_yield+0x88>)
 80023f6:	4621      	mov	r1, r4
 80023f8:	68a0      	ldr	r0, [r4, #8]
 80023fa:	7b43      	ldrb	r3, [r0, #13]
 80023fc:	f003 037f 	and.w	r3, r3, #127	; 0x7f
 8002400:	7343      	strb	r3, [r0, #13]
 8002402:	f001 f9bc 	bl	800377e <sys_dlist_remove>
 8002406:	68a3      	ldr	r3, [r4, #8]
 8002408:	7b5a      	ldrb	r2, [r3, #13]
 800240a:	f062 027f 	orn	r2, r2, #127	; 0x7f
 800240e:	735a      	strb	r2, [r3, #13]
 8002410:	f851 2f18 	ldr.w	r2, [r1, #24]!
 8002414:	69e0      	ldr	r0, [r4, #28]
 8002416:	428a      	cmp	r2, r1
 8002418:	bf08      	it	eq
 800241a:	2200      	moveq	r2, #0
 800241c:	b922      	cbnz	r2, 8002428 <z_impl_k_yield+0x44>
 800241e:	e9c3 1000 	strd	r1, r0, [r3]
 8002422:	6003      	str	r3, [r0, #0]
 8002424:	61e3      	str	r3, [r4, #28]
 8002426:	e00c      	b.n	8002442 <z_impl_k_yield+0x5e>
 8002428:	f993 500e 	ldrsb.w	r5, [r3, #14]
 800242c:	f992 700e 	ldrsb.w	r7, [r2, #14]
 8002430:	42bd      	cmp	r5, r7
 8002432:	d017      	beq.n	8002464 <z_impl_k_yield+0x80>
 8002434:	42af      	cmp	r7, r5
 8002436:	dd15      	ble.n	8002464 <z_impl_k_yield+0x80>
 8002438:	6850      	ldr	r0, [r2, #4]
 800243a:	e9c3 2000 	strd	r2, r0, [r3]
 800243e:	6003      	str	r3, [r0, #0]
 8002440:	6053      	str	r3, [r2, #4]
 8002442:	69a5      	ldr	r5, [r4, #24]
 8002444:	428d      	cmp	r5, r1
 8002446:	d000      	beq.n	800244a <z_impl_k_yield+0x66>
 8002448:	b905      	cbnz	r5, 800244c <z_impl_k_yield+0x68>
 800244a:	68e5      	ldr	r5, [r4, #12]
 800244c:	68a3      	ldr	r3, [r4, #8]
 800244e:	429d      	cmp	r5, r3
 8002450:	d002      	beq.n	8002458 <z_impl_k_yield+0x74>
 8002452:	4628      	mov	r0, r5
 8002454:	f000 f8a2 	bl	800259c <z_reset_time_slice>
 8002458:	6165      	str	r5, [r4, #20]
 800245a:	4630      	mov	r0, r6
 800245c:	e8bd 40f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, lr}
 8002460:	f7fe ba98 	b.w	8000994 <arch_swap>
 8002464:	4282      	cmp	r2, r0
 8002466:	d0da      	beq.n	800241e <z_impl_k_yield+0x3a>
 8002468:	6812      	ldr	r2, [r2, #0]
 800246a:	e7d7      	b.n	800241c <z_impl_k_yield+0x38>
 800246c:	20000378 	.word	0x20000378

08002470 <z_tick_sleep>:
 8002470:	ea50 0301 	orrs.w	r3, r0, r1
 8002474:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
 8002478:	4605      	mov	r5, r0
 800247a:	460e      	mov	r6, r1
 800247c:	d103      	bne.n	8002486 <z_tick_sleep+0x16>
 800247e:	f7ff ffb1 	bl	80023e4 <z_impl_k_yield>
 8002482:	2000      	movs	r0, #0
 8002484:	e02b      	b.n	80024de <z_tick_sleep+0x6e>
 8002486:	1c83      	adds	r3, r0, #2
 8002488:	f171 33ff 	sbcs.w	r3, r1, #4294967295	; 0xffffffff
 800248c:	db29      	blt.n	80024e2 <z_tick_sleep+0x72>
 800248e:	f001 fa0d 	bl	80038ac <sys_clock_tick_get_32>
 8002492:	182c      	adds	r4, r5, r0
 8002494:	f3ef 8811 	mrs	r8, BASEPRI
 8002498:	2320      	movs	r3, #32
 800249a:	f383 8812 	msr	BASEPRI_MAX, r3
 800249e:	f3bf 8f6f 	isb	sy
 80024a2:	4f12      	ldr	r7, [pc, #72]	; (80024ec <z_tick_sleep+0x7c>)
 80024a4:	4b12      	ldr	r3, [pc, #72]	; (80024f0 <z_tick_sleep+0x80>)
 80024a6:	68b8      	ldr	r0, [r7, #8]
 80024a8:	6018      	str	r0, [r3, #0]
 80024aa:	f7ff fdc7 	bl	800203c <unready_thread>
 80024ae:	68b8      	ldr	r0, [r7, #8]
 80024b0:	4910      	ldr	r1, [pc, #64]	; (80024f4 <z_tick_sleep+0x84>)
 80024b2:	462a      	mov	r2, r5
 80024b4:	4633      	mov	r3, r6
 80024b6:	3018      	adds	r0, #24
 80024b8:	f000 f928 	bl	800270c <z_add_timeout>
 80024bc:	68ba      	ldr	r2, [r7, #8]
 80024be:	4640      	mov	r0, r8
 80024c0:	7b53      	ldrb	r3, [r2, #13]
 80024c2:	f043 0310 	orr.w	r3, r3, #16
 80024c6:	7353      	strb	r3, [r2, #13]
 80024c8:	f7fe fa64 	bl	8000994 <arch_swap>
 80024cc:	f001 f9ee 	bl	80038ac <sys_clock_tick_get_32>
 80024d0:	1a20      	subs	r0, r4, r0
 80024d2:	eb63 0303 	sbc.w	r3, r3, r3
 80024d6:	2801      	cmp	r0, #1
 80024d8:	f173 0300 	sbcs.w	r3, r3, #0
 80024dc:	dbd1      	blt.n	8002482 <z_tick_sleep+0x12>
 80024de:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
 80024e2:	f06f 0401 	mvn.w	r4, #1
 80024e6:	1a24      	subs	r4, r4, r0
 80024e8:	e7d4      	b.n	8002494 <z_tick_sleep+0x24>
 80024ea:	bf00      	nop
 80024ec:	20000378 	.word	0x20000378
 80024f0:	20000398 	.word	0x20000398
 80024f4:	08003837 	.word	0x08003837

080024f8 <z_impl_k_sleep>:
 80024f8:	f1b1 3fff 	cmp.w	r1, #4294967295	; 0xffffffff
 80024fc:	bf08      	it	eq
 80024fe:	f1b0 3fff 	cmpeq.w	r0, #4294967295	; 0xffffffff
 8002502:	b508      	push	{r3, lr}
 8002504:	d106      	bne.n	8002514 <z_impl_k_sleep+0x1c>
 8002506:	4b0a      	ldr	r3, [pc, #40]	; (8002530 <z_impl_k_sleep+0x38>)
 8002508:	6898      	ldr	r0, [r3, #8]
 800250a:	f001 f959 	bl	80037c0 <z_impl_k_thread_suspend>
 800250e:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
 8002512:	bd08      	pop	{r3, pc}
 8002514:	f7ff ffac 	bl	8002470 <z_tick_sleep>
 8002518:	17c1      	asrs	r1, r0, #31
 800251a:	3009      	adds	r0, #9
 800251c:	f04f 020a 	mov.w	r2, #10
 8002520:	f04f 0300 	mov.w	r3, #0
 8002524:	f141 0100 	adc.w	r1, r1, #0
 8002528:	f7fd fe64 	bl	80001f4 <__aeabi_uldivmod>
 800252c:	e7f1      	b.n	8002512 <z_impl_k_sleep+0x1a>
 800252e:	bf00      	nop
 8002530:	20000378 	.word	0x20000378

08002534 <z_impl_k_sched_current_thread_query>:
 8002534:	4b01      	ldr	r3, [pc, #4]	; (800253c <z_impl_k_sched_current_thread_query+0x8>)
 8002536:	6898      	ldr	r0, [r3, #8]
 8002538:	4770      	bx	lr
 800253a:	bf00      	nop
 800253c:	20000378 	.word	0x20000378

08002540 <slice_timeout>:
 8002540:	2201      	movs	r2, #1
 8002542:	4b04      	ldr	r3, [pc, #16]	; (8002554 <slice_timeout+0x14>)
 8002544:	1ac0      	subs	r0, r0, r3
 8002546:	4b04      	ldr	r3, [pc, #16]	; (8002558 <slice_timeout+0x18>)
 8002548:	10c0      	asrs	r0, r0, #3
 800254a:	4358      	muls	r0, r3
 800254c:	4b03      	ldr	r3, [pc, #12]	; (800255c <slice_timeout+0x1c>)
 800254e:	541a      	strb	r2, [r3, r0]
 8002550:	4770      	bx	lr
 8002552:	bf00      	nop
 8002554:	20000208 	.word	0x20000208
 8002558:	aaaaaaab 	.word	0xaaaaaaab
 800255c:	200003aa 	.word	0x200003aa

08002560 <thread_is_sliceable>:
 8002560:	89c3      	ldrh	r3, [r0, #14]
 8002562:	2b7f      	cmp	r3, #127	; 0x7f
 8002564:	d812      	bhi.n	800258c <thread_is_sliceable+0x2c>
 8002566:	4b0a      	ldr	r3, [pc, #40]	; (8002590 <thread_is_sliceable+0x30>)
 8002568:	681b      	ldr	r3, [r3, #0]
 800256a:	b163      	cbz	r3, 8002586 <thread_is_sliceable+0x26>
 800256c:	4b09      	ldr	r3, [pc, #36]	; (8002594 <thread_is_sliceable+0x34>)
 800256e:	f990 200e 	ldrsb.w	r2, [r0, #14]
 8002572:	681b      	ldr	r3, [r3, #0]
 8002574:	429a      	cmp	r2, r3
 8002576:	db09      	blt.n	800258c <thread_is_sliceable+0x2c>
 8002578:	7b43      	ldrb	r3, [r0, #13]
 800257a:	06db      	lsls	r3, r3, #27
 800257c:	d106      	bne.n	800258c <thread_is_sliceable+0x2c>
 800257e:	4b06      	ldr	r3, [pc, #24]	; (8002598 <thread_is_sliceable+0x38>)
 8002580:	1ac3      	subs	r3, r0, r3
 8002582:	bf18      	it	ne
 8002584:	2301      	movne	r3, #1
 8002586:	f003 0001 	and.w	r0, r3, #1
 800258a:	4770      	bx	lr
 800258c:	2300      	movs	r3, #0
 800258e:	e7fa      	b.n	8002586 <thread_is_sliceable+0x26>
 8002590:	200003a0 	.word	0x200003a0
 8002594:	2000039c 	.word	0x2000039c
 8002598:	20000088 	.word	0x20000088

0800259c <z_reset_time_slice>:
 800259c:	b570      	push	{r4, r5, r6, lr}
 800259e:	4b0e      	ldr	r3, [pc, #56]	; (80025d8 <z_reset_time_slice+0x3c>)
 80025a0:	4c0e      	ldr	r4, [pc, #56]	; (80025dc <z_reset_time_slice+0x40>)
 80025a2:	7c1e      	ldrb	r6, [r3, #16]
 80025a4:	4605      	mov	r5, r0
 80025a6:	eb06 0346 	add.w	r3, r6, r6, lsl #1
 80025aa:	eb04 04c3 	add.w	r4, r4, r3, lsl #3
 80025ae:	4620      	mov	r0, r4
 80025b0:	f001 f967 	bl	8003882 <z_abort_timeout>
 80025b4:	2200      	movs	r2, #0
 80025b6:	4b0a      	ldr	r3, [pc, #40]	; (80025e0 <z_reset_time_slice+0x44>)
 80025b8:	4628      	mov	r0, r5
 80025ba:	559a      	strb	r2, [r3, r6]
 80025bc:	f7ff ffd0 	bl	8002560 <thread_is_sliceable>
 80025c0:	b148      	cbz	r0, 80025d6 <z_reset_time_slice+0x3a>
 80025c2:	4b08      	ldr	r3, [pc, #32]	; (80025e4 <z_reset_time_slice+0x48>)
 80025c4:	4620      	mov	r0, r4
 80025c6:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
 80025ca:	681a      	ldr	r2, [r3, #0]
 80025cc:	4906      	ldr	r1, [pc, #24]	; (80025e8 <z_reset_time_slice+0x4c>)
 80025ce:	3a01      	subs	r2, #1
 80025d0:	17d3      	asrs	r3, r2, #31
 80025d2:	f000 b89b 	b.w	800270c <z_add_timeout>
 80025d6:	bd70      	pop	{r4, r5, r6, pc}
 80025d8:	20000378 	.word	0x20000378
 80025dc:	20000208 	.word	0x20000208
 80025e0:	200003aa 	.word	0x200003aa
 80025e4:	200003a0 	.word	0x200003a0
 80025e8:	08002541 	.word	0x08002541

080025ec <z_time_slice>:
 80025ec:	b538      	push	{r3, r4, r5, lr}
 80025ee:	f3ef 8511 	mrs	r5, BASEPRI
 80025f2:	2320      	movs	r3, #32
 80025f4:	f383 8812 	msr	BASEPRI_MAX, r3
 80025f8:	f3bf 8f6f 	isb	sy
 80025fc:	4b10      	ldr	r3, [pc, #64]	; (8002640 <z_time_slice+0x54>)
 80025fe:	4a11      	ldr	r2, [pc, #68]	; (8002644 <z_time_slice+0x58>)
 8002600:	689c      	ldr	r4, [r3, #8]
 8002602:	6810      	ldr	r0, [r2, #0]
 8002604:	42a0      	cmp	r0, r4
 8002606:	d106      	bne.n	8002616 <z_time_slice+0x2a>
 8002608:	f7ff ffc8 	bl	800259c <z_reset_time_slice>
 800260c:	f385 8811 	msr	BASEPRI, r5
 8002610:	f3bf 8f6f 	isb	sy
 8002614:	bd38      	pop	{r3, r4, r5, pc}
 8002616:	2100      	movs	r1, #0
 8002618:	7c1b      	ldrb	r3, [r3, #16]
 800261a:	6011      	str	r1, [r2, #0]
 800261c:	4a0a      	ldr	r2, [pc, #40]	; (8002648 <z_time_slice+0x5c>)
 800261e:	5cd3      	ldrb	r3, [r2, r3]
 8002620:	2b00      	cmp	r3, #0
 8002622:	d0f3      	beq.n	800260c <z_time_slice+0x20>
 8002624:	4620      	mov	r0, r4
 8002626:	f7ff ff9b 	bl	8002560 <thread_is_sliceable>
 800262a:	2800      	cmp	r0, #0
 800262c:	d0ee      	beq.n	800260c <z_time_slice+0x20>
 800262e:	7b63      	ldrb	r3, [r4, #13]
 8002630:	06db      	lsls	r3, r3, #27
 8002632:	d102      	bne.n	800263a <z_time_slice+0x4e>
 8002634:	4620      	mov	r0, r4
 8002636:	f7ff fdf7 	bl	8002228 <move_thread_to_end_of_prio_q>
 800263a:	4620      	mov	r0, r4
 800263c:	e7e4      	b.n	8002608 <z_time_slice+0x1c>
 800263e:	bf00      	nop
 8002640:	20000378 	.word	0x20000378
 8002644:	20000398 	.word	0x20000398
 8002648:	200003aa 	.word	0x200003aa

0800264c <z_data_copy>:
 800264c:	b508      	push	{r3, lr}
 800264e:	4806      	ldr	r0, [pc, #24]	; (8002668 <z_data_copy+0x1c>)
 8002650:	4a06      	ldr	r2, [pc, #24]	; (800266c <z_data_copy+0x20>)
 8002652:	4907      	ldr	r1, [pc, #28]	; (8002670 <z_data_copy+0x24>)
 8002654:	1a12      	subs	r2, r2, r0
 8002656:	f001 f882 	bl	800375e <z_early_memcpy>
 800265a:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
 800265e:	4a05      	ldr	r2, [pc, #20]	; (8002674 <z_data_copy+0x28>)
 8002660:	4905      	ldr	r1, [pc, #20]	; (8002678 <z_data_copy+0x2c>)
 8002662:	4806      	ldr	r0, [pc, #24]	; (800267c <z_data_copy+0x30>)
 8002664:	f001 b87b 	b.w	800375e <z_early_memcpy>
 8002668:	20000000 	.word	0x20000000
 800266c:	2000006a 	.word	0x2000006a
 8002670:	080042ac 	.word	0x080042ac
 8002674:	00000000 	.word	0x00000000
 8002678:	080042ac 	.word	0x080042ac
 800267c:	20000000 	.word	0x20000000

08002680 <elapsed>:
 8002680:	4b03      	ldr	r3, [pc, #12]	; (8002690 <elapsed+0x10>)
 8002682:	681b      	ldr	r3, [r3, #0]
 8002684:	b90b      	cbnz	r3, 800268a <elapsed+0xa>
 8002686:	f7ff ba6d 	b.w	8001b64 <sys_clock_elapsed>
 800268a:	2000      	movs	r0, #0
 800268c:	4770      	bx	lr
 800268e:	bf00      	nop
 8002690:	200003a4 	.word	0x200003a4

08002694 <remove_timeout>:
 8002694:	b530      	push	{r4, r5, lr}
 8002696:	b170      	cbz	r0, 80026b6 <remove_timeout+0x22>
 8002698:	4b0b      	ldr	r3, [pc, #44]	; (80026c8 <remove_timeout+0x34>)
 800269a:	685b      	ldr	r3, [r3, #4]
 800269c:	4298      	cmp	r0, r3
 800269e:	d00a      	beq.n	80026b6 <remove_timeout+0x22>
 80026a0:	6803      	ldr	r3, [r0, #0]
 80026a2:	b143      	cbz	r3, 80026b6 <remove_timeout+0x22>
 80026a4:	e9d3 2104 	ldrd	r2, r1, [r3, #16]
 80026a8:	e9d0 4504 	ldrd	r4, r5, [r0, #16]
 80026ac:	1912      	adds	r2, r2, r4
 80026ae:	eb41 0105 	adc.w	r1, r1, r5
 80026b2:	e9c3 2104 	strd	r2, r1, [r3, #16]
 80026b6:	e9d0 3200 	ldrd	r3, r2, [r0]
 80026ba:	6013      	str	r3, [r2, #0]
 80026bc:	605a      	str	r2, [r3, #4]
 80026be:	2300      	movs	r3, #0
 80026c0:	e9c0 3300 	strd	r3, r3, [r0]
 80026c4:	bd30      	pop	{r4, r5, pc}
 80026c6:	bf00      	nop
 80026c8:	20000038 	.word	0x20000038

080026cc <next_timeout>:
 80026cc:	b510      	push	{r4, lr}
 80026ce:	4b0e      	ldr	r3, [pc, #56]	; (8002708 <next_timeout+0x3c>)
 80026d0:	681c      	ldr	r4, [r3, #0]
 80026d2:	429c      	cmp	r4, r3
 80026d4:	d104      	bne.n	80026e0 <next_timeout+0x14>
 80026d6:	f7ff ffd3 	bl	8002680 <elapsed>
 80026da:	f06f 4000 	mvn.w	r0, #2147483648	; 0x80000000
 80026de:	bd10      	pop	{r4, pc}
 80026e0:	f7ff ffce 	bl	8002680 <elapsed>
 80026e4:	2c00      	cmp	r4, #0
 80026e6:	d0f8      	beq.n	80026da <next_timeout+0xe>
 80026e8:	e9d4 3204 	ldrd	r3, r2, [r4, #16]
 80026ec:	1a1b      	subs	r3, r3, r0
 80026ee:	eb62 72e0 	sbc.w	r2, r2, r0, asr #31
 80026f2:	f1b3 4f00 	cmp.w	r3, #2147483648	; 0x80000000
 80026f6:	f172 0100 	sbcs.w	r1, r2, #0
 80026fa:	daee      	bge.n	80026da <next_timeout+0xe>
 80026fc:	2a00      	cmp	r2, #0
 80026fe:	bfac      	ite	ge
 8002700:	4618      	movge	r0, r3
 8002702:	2000      	movlt	r0, #0
 8002704:	e7eb      	b.n	80026de <next_timeout+0x12>
 8002706:	bf00      	nop
 8002708:	20000038 	.word	0x20000038

0800270c <z_add_timeout>:
 800270c:	f1b3 3fff 	cmp.w	r3, #4294967295	; 0xffffffff
 8002710:	bf08      	it	eq
 8002712:	f1b2 3fff 	cmpeq.w	r2, #4294967295	; 0xffffffff
 8002716:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 8002718:	4604      	mov	r4, r0
 800271a:	461d      	mov	r5, r3
 800271c:	4616      	mov	r6, r2
 800271e:	d05e      	beq.n	80027de <z_add_timeout+0xd2>
 8002720:	6081      	str	r1, [r0, #8]
 8002722:	f3ef 8711 	mrs	r7, BASEPRI
 8002726:	2320      	movs	r3, #32
 8002728:	f383 8812 	msr	BASEPRI_MAX, r3
 800272c:	f3bf 8f6f 	isb	sy
 8002730:	3201      	adds	r2, #1
 8002732:	f175 33ff 	sbcs.w	r3, r5, #4294967295	; 0xffffffff
 8002736:	da24      	bge.n	8002782 <z_add_timeout+0x76>
 8002738:	f06f 0301 	mvn.w	r3, #1
 800273c:	492d      	ldr	r1, [pc, #180]	; (80027f4 <z_add_timeout+0xe8>)
 800273e:	e9d1 2000 	ldrd	r2, r0, [r1]
 8002742:	1a9b      	subs	r3, r3, r2
 8002744:	f04f 32ff 	mov.w	r2, #4294967295	; 0xffffffff
 8002748:	eb62 0000 	sbc.w	r0, r2, r0
 800274c:	1b9e      	subs	r6, r3, r6
 800274e:	eb60 0005 	sbc.w	r0, r0, r5
 8002752:	2e01      	cmp	r6, #1
 8002754:	f170 0300 	sbcs.w	r3, r0, #0
 8002758:	da01      	bge.n	800275e <z_add_timeout+0x52>
 800275a:	2601      	movs	r6, #1
 800275c:	2000      	movs	r0, #0
 800275e:	e9c4 6004 	strd	r6, r0, [r4, #16]
 8002762:	4e25      	ldr	r6, [pc, #148]	; (80027f8 <z_add_timeout+0xec>)
 8002764:	f8d6 c000 	ldr.w	ip, [r6]
 8002768:	6875      	ldr	r5, [r6, #4]
 800276a:	45b4      	cmp	ip, r6
 800276c:	bf08      	it	eq
 800276e:	f04f 0c00 	moveq.w	ip, #0
 8002772:	f1bc 0f00 	cmp.w	ip, #0
 8002776:	d10d      	bne.n	8002794 <z_add_timeout+0x88>
 8002778:	e9c4 6500 	strd	r6, r5, [r4]
 800277c:	602c      	str	r4, [r5, #0]
 800277e:	6074      	str	r4, [r6, #4]
 8002780:	e01c      	b.n	80027bc <z_add_timeout+0xb0>
 8002782:	f7ff ff7d 	bl	8002680 <elapsed>
 8002786:	3601      	adds	r6, #1
 8002788:	f145 0500 	adc.w	r5, r5, #0
 800278c:	1836      	adds	r6, r6, r0
 800278e:	eb45 70e0 	adc.w	r0, r5, r0, asr #31
 8002792:	e7e4      	b.n	800275e <z_add_timeout+0x52>
 8002794:	e9dc 2004 	ldrd	r2, r0, [ip, #16]
 8002798:	e9d4 3104 	ldrd	r3, r1, [r4, #16]
 800279c:	4293      	cmp	r3, r2
 800279e:	eb71 0e00 	sbcs.w	lr, r1, r0
 80027a2:	da1d      	bge.n	80027e0 <z_add_timeout+0xd4>
 80027a4:	1ad2      	subs	r2, r2, r3
 80027a6:	f8dc 3004 	ldr.w	r3, [ip, #4]
 80027aa:	eb60 0001 	sbc.w	r0, r0, r1
 80027ae:	e9cc 2004 	strd	r2, r0, [ip, #16]
 80027b2:	e9c4 c300 	strd	ip, r3, [r4]
 80027b6:	601c      	str	r4, [r3, #0]
 80027b8:	f8cc 4004 	str.w	r4, [ip, #4]
 80027bc:	6833      	ldr	r3, [r6, #0]
 80027be:	42b3      	cmp	r3, r6
 80027c0:	d009      	beq.n	80027d6 <z_add_timeout+0xca>
 80027c2:	429c      	cmp	r4, r3
 80027c4:	d107      	bne.n	80027d6 <z_add_timeout+0xca>
 80027c6:	4b0d      	ldr	r3, [pc, #52]	; (80027fc <z_add_timeout+0xf0>)
 80027c8:	681c      	ldr	r4, [r3, #0]
 80027ca:	b924      	cbnz	r4, 80027d6 <z_add_timeout+0xca>
 80027cc:	f7ff ff7e 	bl	80026cc <next_timeout>
 80027d0:	4621      	mov	r1, r4
 80027d2:	f7ff f949 	bl	8001a68 <sys_clock_set_timeout>
 80027d6:	f387 8811 	msr	BASEPRI, r7
 80027da:	f3bf 8f6f 	isb	sy
 80027de:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 80027e0:	1a9b      	subs	r3, r3, r2
 80027e2:	eb61 0100 	sbc.w	r1, r1, r0
 80027e6:	45ac      	cmp	ip, r5
 80027e8:	e9c4 3104 	strd	r3, r1, [r4, #16]
 80027ec:	d0c4      	beq.n	8002778 <z_add_timeout+0x6c>
 80027ee:	f8dc c000 	ldr.w	ip, [ip]
 80027f2:	e7be      	b.n	8002772 <z_add_timeout+0x66>
 80027f4:	20000220 	.word	0x20000220
 80027f8:	20000038 	.word	0x20000038
 80027fc:	200003a4 	.word	0x200003a4

08002800 <sys_clock_announce>:
 8002800:	e92d 4ff8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
 8002804:	f3ef 8c11 	mrs	ip, BASEPRI
 8002808:	2320      	movs	r3, #32
 800280a:	f383 8812 	msr	BASEPRI_MAX, r3
 800280e:	f3bf 8f6f 	isb	sy
 8002812:	f8df a0b0 	ldr.w	sl, [pc, #176]	; 80028c4 <sys_clock_announce+0xc4>
 8002816:	f8df 90b0 	ldr.w	r9, [pc, #176]	; 80028c8 <sys_clock_announce+0xc8>
 800281a:	2400      	movs	r4, #0
 800281c:	f8c9 0000 	str.w	r0, [r9]
 8002820:	f8da 0000 	ldr.w	r0, [sl]
 8002824:	2500      	movs	r5, #0
 8002826:	4550      	cmp	r0, sl
 8002828:	bf08      	it	eq
 800282a:	2000      	moveq	r0, #0
 800282c:	4f27      	ldr	r7, [pc, #156]	; (80028cc <sys_clock_announce+0xcc>)
 800282e:	46e0      	mov	r8, ip
 8002830:	e9d7 2100 	ldrd	r2, r1, [r7]
 8002834:	f8d9 3000 	ldr.w	r3, [r9]
 8002838:	b378      	cbz	r0, 800289a <sys_clock_announce+0x9a>
 800283a:	e9d0 6c04 	ldrd	r6, ip, [r0, #16]
 800283e:	ea4f 7ee3 	mov.w	lr, r3, asr #31
 8002842:	42b3      	cmp	r3, r6
 8002844:	eb7e 0b0c 	sbcs.w	fp, lr, ip
 8002848:	da05      	bge.n	8002856 <sys_clock_announce+0x56>
 800284a:	1af6      	subs	r6, r6, r3
 800284c:	eb6c 040e 	sbc.w	r4, ip, lr
 8002850:	e9c0 6404 	strd	r6, r4, [r0, #16]
 8002854:	e021      	b.n	800289a <sys_clock_announce+0x9a>
 8002856:	18b2      	adds	r2, r6, r2
 8002858:	eb41 71e6 	adc.w	r1, r1, r6, asr #31
 800285c:	e9c0 4504 	strd	r4, r5, [r0, #16]
 8002860:	e9c7 2100 	strd	r2, r1, [r7]
 8002864:	f7ff ff16 	bl	8002694 <remove_timeout>
 8002868:	f388 8811 	msr	BASEPRI, r8
 800286c:	f3bf 8f6f 	isb	sy
 8002870:	6883      	ldr	r3, [r0, #8]
 8002872:	4798      	blx	r3
 8002874:	f3ef 8811 	mrs	r8, BASEPRI
 8002878:	2320      	movs	r3, #32
 800287a:	f383 8812 	msr	BASEPRI_MAX, r3
 800287e:	f3bf 8f6f 	isb	sy
 8002882:	f8d9 3000 	ldr.w	r3, [r9]
 8002886:	f8da 0000 	ldr.w	r0, [sl]
 800288a:	1b9b      	subs	r3, r3, r6
 800288c:	4550      	cmp	r0, sl
 800288e:	46c4      	mov	ip, r8
 8002890:	f8c9 3000 	str.w	r3, [r9]
 8002894:	d1cb      	bne.n	800282e <sys_clock_announce+0x2e>
 8002896:	e9d7 2100 	ldrd	r2, r1, [r7]
 800289a:	2400      	movs	r4, #0
 800289c:	189a      	adds	r2, r3, r2
 800289e:	eb41 73e3 	adc.w	r3, r1, r3, asr #31
 80028a2:	e9c7 2300 	strd	r2, r3, [r7]
 80028a6:	f8c9 4000 	str.w	r4, [r9]
 80028aa:	f7ff ff0f 	bl	80026cc <next_timeout>
 80028ae:	4621      	mov	r1, r4
 80028b0:	f7ff f8da 	bl	8001a68 <sys_clock_set_timeout>
 80028b4:	f388 8811 	msr	BASEPRI, r8
 80028b8:	f3bf 8f6f 	isb	sy
 80028bc:	e8bd 4ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
 80028c0:	f7ff be94 	b.w	80025ec <z_time_slice>
 80028c4:	20000038 	.word	0x20000038
 80028c8:	200003a4 	.word	0x200003a4
 80028cc:	20000220 	.word	0x20000220

080028d0 <sys_clock_tick_get>:
 80028d0:	b510      	push	{r4, lr}
 80028d2:	f3ef 8411 	mrs	r4, BASEPRI
 80028d6:	2320      	movs	r3, #32
 80028d8:	f383 8812 	msr	BASEPRI_MAX, r3
 80028dc:	f3bf 8f6f 	isb	sy
 80028e0:	f7ff fece 	bl	8002680 <elapsed>
 80028e4:	4603      	mov	r3, r0
 80028e6:	4a05      	ldr	r2, [pc, #20]	; (80028fc <sys_clock_tick_get+0x2c>)
 80028e8:	e9d2 0100 	ldrd	r0, r1, [r2]
 80028ec:	1818      	adds	r0, r3, r0
 80028ee:	eb41 71e3 	adc.w	r1, r1, r3, asr #31
 80028f2:	f384 8811 	msr	BASEPRI, r4
 80028f6:	f3bf 8f6f 	isb	sy
 80028fa:	bd10      	pop	{r4, pc}
 80028fc:	20000220 	.word	0x20000220

08002900 <boot_banner>:
 8002900:	4801      	ldr	r0, [pc, #4]	; (8002908 <boot_banner+0x8>)
 8002902:	f000 bace 	b.w	8002ea2 <printk>
 8002906:	bf00      	nop
 8002908:	0800426e 	.word	0x0800426e

0800290c <__l_vfprintf>:
 800290c:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
 8002910:	6843      	ldr	r3, [r0, #4]
 8002912:	b08d      	sub	sp, #52	; 0x34
 8002914:	4615      	mov	r5, r2
 8002916:	4680      	mov	r8, r0
 8002918:	9302      	str	r3, [sp, #8]
 800291a:	7883      	ldrb	r3, [r0, #2]
 800291c:	079a      	lsls	r2, r3, #30
 800291e:	f140 810d 	bpl.w	8002b3c <__l_vfprintf+0x230>
 8002922:	2400      	movs	r4, #0
 8002924:	780e      	ldrb	r6, [r1, #0]
 8002926:	2e00      	cmp	r6, #0
 8002928:	f000 810a 	beq.w	8002b40 <__l_vfprintf+0x234>
 800292c:	2e25      	cmp	r6, #37	; 0x25
 800292e:	d00b      	beq.n	8002948 <__l_vfprintf+0x3c>
 8002930:	1c4b      	adds	r3, r1, #1
 8002932:	9303      	str	r3, [sp, #12]
 8002934:	3401      	adds	r4, #1
 8002936:	4641      	mov	r1, r8
 8002938:	4630      	mov	r0, r6
 800293a:	9b02      	ldr	r3, [sp, #8]
 800293c:	4798      	blx	r3
 800293e:	2800      	cmp	r0, #0
 8002940:	f2c0 80f6 	blt.w	8002b30 <__l_vfprintf+0x224>
 8002944:	9903      	ldr	r1, [sp, #12]
 8002946:	e7ed      	b.n	8002924 <__l_vfprintf+0x18>
 8002948:	784e      	ldrb	r6, [r1, #1]
 800294a:	1c8b      	adds	r3, r1, #2
 800294c:	2e25      	cmp	r6, #37	; 0x25
 800294e:	9303      	str	r3, [sp, #12]
 8002950:	d0f0      	beq.n	8002934 <__l_vfprintf+0x28>
 8002952:	2700      	movs	r7, #0
 8002954:	46b9      	mov	r9, r7
 8002956:	46bb      	mov	fp, r7
 8002958:	f1bb 0f1f 	cmp.w	fp, #31
 800295c:	d838      	bhi.n	80029d0 <__l_vfprintf+0xc4>
 800295e:	f1a6 0320 	sub.w	r3, r6, #32
 8002962:	2b10      	cmp	r3, #16
 8002964:	d80a      	bhi.n	800297c <__l_vfprintf+0x70>
 8002966:	e8df f003 	tbb	[pc, r3]
 800296a:	092a      	.short	0x092a
 800296c:	09093009 	.word	0x09093009
 8002970:	09092109 	.word	0x09092109
 8002974:	2d092809 	.word	0x2d092809
 8002978:	0909      	.short	0x0909
 800297a:	1f          	.byte	0x1f
 800297b:	00          	.byte	0x00
 800297c:	f1a6 0330 	sub.w	r3, r6, #48	; 0x30
 8002980:	2b09      	cmp	r3, #9
 8002982:	d933      	bls.n	80029ec <__l_vfprintf+0xe0>
 8002984:	2e2a      	cmp	r6, #42	; 0x2a
 8002986:	d137      	bne.n	80029f8 <__l_vfprintf+0xec>
 8002988:	f01b 0f40 	tst.w	fp, #64	; 0x40
 800298c:	f855 3b04 	ldr.w	r3, [r5], #4
 8002990:	f040 8082 	bne.w	8002a98 <__l_vfprintf+0x18c>
 8002994:	2b00      	cmp	r3, #0
 8002996:	bfa7      	ittee	ge
 8002998:	f04b 0b20 	orrge.w	fp, fp, #32
 800299c:	4699      	movge	r9, r3
 800299e:	f1c3 0900 	rsblt	r9, r3, #0
 80029a2:	f04b 0b28 	orrlt.w	fp, fp, #40	; 0x28
 80029a6:	e001      	b.n	80029ac <__l_vfprintf+0xa0>
 80029a8:	f04b 0b01 	orr.w	fp, fp, #1
 80029ac:	9b03      	ldr	r3, [sp, #12]
 80029ae:	f813 6b01 	ldrb.w	r6, [r3], #1
 80029b2:	9303      	str	r3, [sp, #12]
 80029b4:	2e00      	cmp	r6, #0
 80029b6:	d1cf      	bne.n	8002958 <__l_vfprintf+0x4c>
 80029b8:	e030      	b.n	8002a1c <__l_vfprintf+0x110>
 80029ba:	f04b 0b02 	orr.w	fp, fp, #2
 80029be:	f04b 0b04 	orr.w	fp, fp, #4
 80029c2:	e7f3      	b.n	80029ac <__l_vfprintf+0xa0>
 80029c4:	f04b 0b08 	orr.w	fp, fp, #8
 80029c8:	e7f0      	b.n	80029ac <__l_vfprintf+0xa0>
 80029ca:	f04b 0b10 	orr.w	fp, fp, #16
 80029ce:	e7ed      	b.n	80029ac <__l_vfprintf+0xa0>
 80029d0:	f1bb 0f7f 	cmp.w	fp, #127	; 0x7f
 80029d4:	d819      	bhi.n	8002a0a <__l_vfprintf+0xfe>
 80029d6:	f1a6 0330 	sub.w	r3, r6, #48	; 0x30
 80029da:	2b09      	cmp	r3, #9
 80029dc:	d8d2      	bhi.n	8002984 <__l_vfprintf+0x78>
 80029de:	f01b 0f40 	tst.w	fp, #64	; 0x40
 80029e2:	d003      	beq.n	80029ec <__l_vfprintf+0xe0>
 80029e4:	210a      	movs	r1, #10
 80029e6:	fb01 3707 	mla	r7, r1, r7, r3
 80029ea:	e7df      	b.n	80029ac <__l_vfprintf+0xa0>
 80029ec:	210a      	movs	r1, #10
 80029ee:	f04b 0b20 	orr.w	fp, fp, #32
 80029f2:	fb01 3909 	mla	r9, r1, r9, r3
 80029f6:	e7d9      	b.n	80029ac <__l_vfprintf+0xa0>
 80029f8:	2e2e      	cmp	r6, #46	; 0x2e
 80029fa:	d106      	bne.n	8002a0a <__l_vfprintf+0xfe>
 80029fc:	f01b 0f40 	tst.w	fp, #64	; 0x40
 8002a00:	f040 809e 	bne.w	8002b40 <__l_vfprintf+0x234>
 8002a04:	f04b 0b40 	orr.w	fp, fp, #64	; 0x40
 8002a08:	e7d0      	b.n	80029ac <__l_vfprintf+0xa0>
 8002a0a:	2e6c      	cmp	r6, #108	; 0x6c
 8002a0c:	d031      	beq.n	8002a72 <__l_vfprintf+0x166>
 8002a0e:	d82b      	bhi.n	8002a68 <__l_vfprintf+0x15c>
 8002a10:	2e68      	cmp	r6, #104	; 0x68
 8002a12:	d036      	beq.n	8002a82 <__l_vfprintf+0x176>
 8002a14:	2e6a      	cmp	r6, #106	; 0x6a
 8002a16:	d03c      	beq.n	8002a92 <__l_vfprintf+0x186>
 8002a18:	2e4c      	cmp	r6, #76	; 0x4c
 8002a1a:	d03a      	beq.n	8002a92 <__l_vfprintf+0x186>
 8002a1c:	2f00      	cmp	r7, #0
 8002a1e:	f046 0320 	orr.w	r3, r6, #32
 8002a22:	bfb8      	it	lt
 8002a24:	f02b 0240 	biclt.w	r2, fp, #64	; 0x40
 8002a28:	f1a3 0165 	sub.w	r1, r3, #101	; 0x65
 8002a2c:	bfbc      	itt	lt
 8002a2e:	2700      	movlt	r7, #0
 8002a30:	fa1f fb82 	uxthlt.w	fp, r2
 8002a34:	2902      	cmp	r1, #2
 8002a36:	d901      	bls.n	8002a3c <__l_vfprintf+0x130>
 8002a38:	2b61      	cmp	r3, #97	; 0x61
 8002a3a:	d12f      	bne.n	8002a9c <__l_vfprintf+0x190>
 8002a3c:	3507      	adds	r5, #7
 8002a3e:	2707      	movs	r7, #7
 8002a40:	f8df a2ac 	ldr.w	sl, [pc, #684]	; 8002cf0 <__l_vfprintf+0x3e4>
 8002a44:	f025 0507 	bic.w	r5, r5, #7
 8002a48:	3508      	adds	r5, #8
 8002a4a:	f01b 0f08 	tst.w	fp, #8
 8002a4e:	d066      	beq.n	8002b1e <__l_vfprintf+0x212>
 8002a50:	eb0a 0b07 	add.w	fp, sl, r7
 8002a54:	4656      	mov	r6, sl
 8002a56:	455e      	cmp	r6, fp
 8002a58:	d163      	bne.n	8002b22 <__l_vfprintf+0x216>
 8002a5a:	eba4 0a0a 	sub.w	sl, r4, sl
 8002a5e:	eba9 0907 	sub.w	r9, r9, r7
 8002a62:	eb06 020a 	add.w	r2, r6, sl
 8002a66:	e16f      	b.n	8002d48 <__l_vfprintf+0x43c>
 8002a68:	2e74      	cmp	r6, #116	; 0x74
 8002a6a:	d09f      	beq.n	80029ac <__l_vfprintf+0xa0>
 8002a6c:	2e7a      	cmp	r6, #122	; 0x7a
 8002a6e:	d09d      	beq.n	80029ac <__l_vfprintf+0xa0>
 8002a70:	e7d4      	b.n	8002a1c <__l_vfprintf+0x110>
 8002a72:	f01b 0f80 	tst.w	fp, #128	; 0x80
 8002a76:	bf18      	it	ne
 8002a78:	f44b 7b00 	orrne.w	fp, fp, #512	; 0x200
 8002a7c:	f04b 0b80 	orr.w	fp, fp, #128	; 0x80
 8002a80:	e794      	b.n	80029ac <__l_vfprintf+0xa0>
 8002a82:	f41b 7f80 	tst.w	fp, #256	; 0x100
 8002a86:	bf18      	it	ne
 8002a88:	f44b 7b00 	orrne.w	fp, fp, #512	; 0x200
 8002a8c:	f44b 7b80 	orr.w	fp, fp, #256	; 0x100
 8002a90:	e78c      	b.n	80029ac <__l_vfprintf+0xa0>
 8002a92:	f44b 7b20 	orr.w	fp, fp, #640	; 0x280
 8002a96:	e789      	b.n	80029ac <__l_vfprintf+0xa0>
 8002a98:	461f      	mov	r7, r3
 8002a9a:	e787      	b.n	80029ac <__l_vfprintf+0xa0>
 8002a9c:	f1a6 0163 	sub.w	r1, r6, #99	; 0x63
 8002aa0:	2912      	cmp	r1, #18
 8002aa2:	f200 80f0 	bhi.w	8002c86 <__l_vfprintf+0x37a>
 8002aa6:	e8df f011 	tbh	[pc, r1, lsl #1]
 8002aaa:	0013      	.short	0x0013
 8002aac:	00ee004f 	.word	0x00ee004f
 8002ab0:	00ee00ee 	.word	0x00ee00ee
 8002ab4:	004f00ee 	.word	0x004f00ee
 8002ab8:	00ee00ee 	.word	0x00ee00ee
 8002abc:	00ee00ee 	.word	0x00ee00ee
 8002ac0:	00fe00ee 	.word	0x00fe00ee
 8002ac4:	00ee00e9 	.word	0x00ee00e9
 8002ac8:	001b00ee 	.word	0x001b00ee
 8002acc:	00af00ee 	.word	0x00af00ee
 8002ad0:	f855 3b04 	ldr.w	r3, [r5], #4
 8002ad4:	2701      	movs	r7, #1
 8002ad6:	f10d 0a18 	add.w	sl, sp, #24
 8002ada:	f88d 3018 	strb.w	r3, [sp, #24]
 8002ade:	e7b4      	b.n	8002a4a <__l_vfprintf+0x13e>
 8002ae0:	f855 ab04 	ldr.w	sl, [r5], #4
 8002ae4:	4b83      	ldr	r3, [pc, #524]	; (8002cf4 <__l_vfprintf+0x3e8>)
 8002ae6:	f1ba 0f00 	cmp.w	sl, #0
 8002aea:	bf08      	it	eq
 8002aec:	469a      	moveq	sl, r3
 8002aee:	f01b 0f40 	tst.w	fp, #64	; 0x40
 8002af2:	4650      	mov	r0, sl
 8002af4:	bf14      	ite	ne
 8002af6:	4639      	movne	r1, r7
 8002af8:	f04f 31ff 	moveq.w	r1, #4294967295	; 0xffffffff
 8002afc:	f000 feef 	bl	80038de <strnlen>
 8002b00:	4607      	mov	r7, r0
 8002b02:	e7a2      	b.n	8002a4a <__l_vfprintf+0x13e>
 8002b04:	4641      	mov	r1, r8
 8002b06:	2020      	movs	r0, #32
 8002b08:	9b02      	ldr	r3, [sp, #8]
 8002b0a:	4798      	blx	r3
 8002b0c:	2800      	cmp	r0, #0
 8002b0e:	db0f      	blt.n	8002b30 <__l_vfprintf+0x224>
 8002b10:	3e01      	subs	r6, #1
 8002b12:	42b7      	cmp	r7, r6
 8002b14:	d3f6      	bcc.n	8002b04 <__l_vfprintf+0x1f8>
 8002b16:	444c      	add	r4, r9
 8002b18:	46b1      	mov	r9, r6
 8002b1a:	1ba4      	subs	r4, r4, r6
 8002b1c:	e798      	b.n	8002a50 <__l_vfprintf+0x144>
 8002b1e:	464e      	mov	r6, r9
 8002b20:	e7f7      	b.n	8002b12 <__l_vfprintf+0x206>
 8002b22:	4641      	mov	r1, r8
 8002b24:	f816 0b01 	ldrb.w	r0, [r6], #1
 8002b28:	9b02      	ldr	r3, [sp, #8]
 8002b2a:	4798      	blx	r3
 8002b2c:	2800      	cmp	r0, #0
 8002b2e:	da92      	bge.n	8002a56 <__l_vfprintf+0x14a>
 8002b30:	f898 3002 	ldrb.w	r3, [r8, #2]
 8002b34:	f043 0304 	orr.w	r3, r3, #4
 8002b38:	f888 3002 	strb.w	r3, [r8, #2]
 8002b3c:	f04f 34ff 	mov.w	r4, #4294967295	; 0xffffffff
 8002b40:	4620      	mov	r0, r4
 8002b42:	b00d      	add	sp, #52	; 0x34
 8002b44:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
 8002b48:	f01b 0f80 	tst.w	fp, #128	; 0x80
 8002b4c:	d034      	beq.n	8002bb8 <__l_vfprintf+0x2ac>
 8002b4e:	f41b 7f00 	tst.w	fp, #512	; 0x200
 8002b52:	d02c      	beq.n	8002bae <__l_vfprintf+0x2a2>
 8002b54:	3507      	adds	r5, #7
 8002b56:	f025 0507 	bic.w	r5, r5, #7
 8002b5a:	46aa      	mov	sl, r5
 8002b5c:	6869      	ldr	r1, [r5, #4]
 8002b5e:	f85a 0b08 	ldr.w	r0, [sl], #8
 8002b62:	f02b 0510 	bic.w	r5, fp, #16
 8002b66:	2900      	cmp	r1, #0
 8002b68:	b2ad      	uxth	r5, r5
 8002b6a:	da37      	bge.n	8002bdc <__l_vfprintf+0x2d0>
 8002b6c:	4240      	negs	r0, r0
 8002b6e:	f445 6580 	orr.w	r5, r5, #1024	; 0x400
 8002b72:	eb61 0141 	sbc.w	r1, r1, r1, lsl #1
 8002b76:	f10d 0b18 	add.w	fp, sp, #24
 8002b7a:	230a      	movs	r3, #10
 8002b7c:	465a      	mov	r2, fp
 8002b7e:	f000 feba 	bl	80038f6 <__ultoa_invert>
 8002b82:	eba0 030b 	sub.w	r3, r0, fp
 8002b86:	9301      	str	r3, [sp, #4]
 8002b88:	066b      	lsls	r3, r5, #25
 8002b8a:	d562      	bpl.n	8002c52 <__l_vfprintf+0x346>
 8002b8c:	9b01      	ldr	r3, [sp, #4]
 8002b8e:	f025 0101 	bic.w	r1, r5, #1
 8002b92:	429f      	cmp	r7, r3
 8002b94:	b289      	uxth	r1, r1
 8002b96:	f340 80a1 	ble.w	8002cdc <__l_vfprintf+0x3d0>
 8002b9a:	2e00      	cmp	r6, #0
 8002b9c:	f000 8099 	beq.w	8002cd2 <__l_vfprintf+0x3c6>
 8002ba0:	f015 0210 	ands.w	r2, r5, #16
 8002ba4:	f040 809c 	bne.w	8002ce0 <__l_vfprintf+0x3d4>
 8002ba8:	46bb      	mov	fp, r7
 8002baa:	460d      	mov	r5, r1
 8002bac:	e023      	b.n	8002bf6 <__l_vfprintf+0x2ea>
 8002bae:	46aa      	mov	sl, r5
 8002bb0:	f85a 0b04 	ldr.w	r0, [sl], #4
 8002bb4:	17c1      	asrs	r1, r0, #31
 8002bb6:	e7d4      	b.n	8002b62 <__l_vfprintf+0x256>
 8002bb8:	46aa      	mov	sl, r5
 8002bba:	f41b 7f80 	tst.w	fp, #256	; 0x100
 8002bbe:	f85a 1b04 	ldr.w	r1, [sl], #4
 8002bc2:	d101      	bne.n	8002bc8 <__l_vfprintf+0x2bc>
 8002bc4:	4608      	mov	r0, r1
 8002bc6:	e7f5      	b.n	8002bb4 <__l_vfprintf+0x2a8>
 8002bc8:	f41b 7f00 	tst.w	fp, #512	; 0x200
 8002bcc:	bf19      	ittee	ne
 8002bce:	b248      	sxtbne	r0, r1
 8002bd0:	f341 11c0 	sbfxne	r1, r1, #7, #1
 8002bd4:	b208      	sxtheq	r0, r1
 8002bd6:	f341 31c0 	sbfxeq	r1, r1, #15, #1
 8002bda:	e7c2      	b.n	8002b62 <__l_vfprintf+0x256>
 8002bdc:	ea50 0301 	orrs.w	r3, r0, r1
 8002be0:	d1c9      	bne.n	8002b76 <__l_vfprintf+0x26a>
 8002be2:	f01b 0f40 	tst.w	fp, #64	; 0x40
 8002be6:	d0c6      	beq.n	8002b76 <__l_vfprintf+0x26a>
 8002be8:	2f00      	cmp	r7, #0
 8002bea:	d1c4      	bne.n	8002b76 <__l_vfprintf+0x26a>
 8002bec:	f02b 0211 	bic.w	r2, fp, #17
 8002bf0:	46bb      	mov	fp, r7
 8002bf2:	9701      	str	r7, [sp, #4]
 8002bf4:	b295      	uxth	r5, r2
 8002bf6:	f240 4106 	movw	r1, #1030	; 0x406
 8002bfa:	ea15 0201 	ands.w	r2, r5, r1
 8002bfe:	bf1c      	itt	ne
 8002c00:	f10b 0b01 	addne.w	fp, fp, #1
 8002c04:	2200      	movne	r2, #0
 8002c06:	e02c      	b.n	8002c62 <__l_vfprintf+0x356>
 8002c08:	f02b 0210 	bic.w	r2, fp, #16
 8002c0c:	230a      	movs	r3, #10
 8002c0e:	fa1f fb82 	uxth.w	fp, r2
 8002c12:	f01b 0c80 	ands.w	ip, fp, #128	; 0x80
 8002c16:	d049      	beq.n	8002cac <__l_vfprintf+0x3a0>
 8002c18:	f41b 7100 	ands.w	r1, fp, #512	; 0x200
 8002c1c:	bf15      	itete	ne
 8002c1e:	3507      	addne	r5, #7
 8002c20:	46aa      	moveq	sl, r5
 8002c22:	f025 0507 	bicne.w	r5, r5, #7
 8002c26:	f85a 0b04 	ldreq.w	r0, [sl], #4
 8002c2a:	bf1e      	ittt	ne
 8002c2c:	46aa      	movne	sl, r5
 8002c2e:	6869      	ldrne	r1, [r5, #4]
 8002c30:	f85a 0b08 	ldrne.w	r0, [sl], #8
 8002c34:	ea50 0501 	orrs.w	r5, r0, r1
 8002c38:	d145      	bne.n	8002cc6 <__l_vfprintf+0x3ba>
 8002c3a:	f02b 0516 	bic.w	r5, fp, #22
 8002c3e:	f01b 0f40 	tst.w	fp, #64	; 0x40
 8002c42:	b2ad      	uxth	r5, r5
 8002c44:	d042      	beq.n	8002ccc <__l_vfprintf+0x3c0>
 8002c46:	2f00      	cmp	r7, #0
 8002c48:	d140      	bne.n	8002ccc <__l_vfprintf+0x3c0>
 8002c4a:	f02b 0217 	bic.w	r2, fp, #23
 8002c4e:	9701      	str	r7, [sp, #4]
 8002c50:	b295      	uxth	r5, r2
 8002c52:	f015 0210 	ands.w	r2, r5, #16
 8002c56:	d048      	beq.n	8002cea <__l_vfprintf+0x3de>
 8002c58:	9b01      	ldr	r3, [sp, #4]
 8002c5a:	2e00      	cmp	r6, #0
 8002c5c:	d142      	bne.n	8002ce4 <__l_vfprintf+0x3d8>
 8002c5e:	f103 0b01 	add.w	fp, r3, #1
 8002c62:	0729      	lsls	r1, r5, #28
 8002c64:	d45a      	bmi.n	8002d1c <__l_vfprintf+0x410>
 8002c66:	07eb      	lsls	r3, r5, #31
 8002c68:	d506      	bpl.n	8002c78 <__l_vfprintf+0x36c>
 8002c6a:	45d9      	cmp	r9, fp
 8002c6c:	dd6f      	ble.n	8002d4e <__l_vfprintf+0x442>
 8002c6e:	eba9 030b 	sub.w	r3, r9, fp
 8002c72:	9901      	ldr	r1, [sp, #4]
 8002c74:	46cb      	mov	fp, r9
 8002c76:	185f      	adds	r7, r3, r1
 8002c78:	465b      	mov	r3, fp
 8002c7a:	e049      	b.n	8002d10 <__l_vfprintf+0x404>
 8002c7c:	f04b 0b10 	orr.w	fp, fp, #16
 8002c80:	2310      	movs	r3, #16
 8002c82:	2678      	movs	r6, #120	; 0x78
 8002c84:	e7c5      	b.n	8002c12 <__l_vfprintf+0x306>
 8002c86:	2b78      	cmp	r3, #120	; 0x78
 8002c88:	d104      	bne.n	8002c94 <__l_vfprintf+0x388>
 8002c8a:	f1c6 0378 	rsb	r3, r6, #120	; 0x78
 8002c8e:	f043 0310 	orr.w	r3, r3, #16
 8002c92:	e7be      	b.n	8002c12 <__l_vfprintf+0x306>
 8002c94:	4641      	mov	r1, r8
 8002c96:	2025      	movs	r0, #37	; 0x25
 8002c98:	9b02      	ldr	r3, [sp, #8]
 8002c9a:	4798      	blx	r3
 8002c9c:	2800      	cmp	r0, #0
 8002c9e:	f6ff af47 	blt.w	8002b30 <__l_vfprintf+0x224>
 8002ca2:	3402      	adds	r4, #2
 8002ca4:	e647      	b.n	8002936 <__l_vfprintf+0x2a>
 8002ca6:	2308      	movs	r3, #8
 8002ca8:	2600      	movs	r6, #0
 8002caa:	e7b2      	b.n	8002c12 <__l_vfprintf+0x306>
 8002cac:	46aa      	mov	sl, r5
 8002cae:	f41b 7180 	ands.w	r1, fp, #256	; 0x100
 8002cb2:	f85a 0b04 	ldr.w	r0, [sl], #4
 8002cb6:	d0bd      	beq.n	8002c34 <__l_vfprintf+0x328>
 8002cb8:	f41b 7100 	ands.w	r1, fp, #512	; 0x200
 8002cbc:	bf1a      	itte	ne
 8002cbe:	b2c0      	uxtbne	r0, r0
 8002cc0:	4661      	movne	r1, ip
 8002cc2:	b280      	uxtheq	r0, r0
 8002cc4:	e7b6      	b.n	8002c34 <__l_vfprintf+0x328>
 8002cc6:	f02b 0206 	bic.w	r2, fp, #6
 8002cca:	b295      	uxth	r5, r2
 8002ccc:	f10d 0b18 	add.w	fp, sp, #24
 8002cd0:	e754      	b.n	8002b7c <__l_vfprintf+0x270>
 8002cd2:	f025 0511 	bic.w	r5, r5, #17
 8002cd6:	46bb      	mov	fp, r7
 8002cd8:	b2ad      	uxth	r5, r5
 8002cda:	e78c      	b.n	8002bf6 <__l_vfprintf+0x2ea>
 8002cdc:	460d      	mov	r5, r1
 8002cde:	e7b8      	b.n	8002c52 <__l_vfprintf+0x346>
 8002ce0:	463b      	mov	r3, r7
 8002ce2:	460d      	mov	r5, r1
 8002ce4:	f103 0b02 	add.w	fp, r3, #2
 8002ce8:	e7bb      	b.n	8002c62 <__l_vfprintf+0x356>
 8002cea:	f8dd b004 	ldr.w	fp, [sp, #4]
 8002cee:	e782      	b.n	8002bf6 <__l_vfprintf+0x2ea>
 8002cf0:	080042a1 	.word	0x080042a1
 8002cf4:	0800429a 	.word	0x0800429a
 8002cf8:	e9cd 3204 	strd	r3, r2, [sp, #16]
 8002cfc:	4641      	mov	r1, r8
 8002cfe:	2020      	movs	r0, #32
 8002d00:	9b02      	ldr	r3, [sp, #8]
 8002d02:	4798      	blx	r3
 8002d04:	2800      	cmp	r0, #0
 8002d06:	f6ff af13 	blt.w	8002b30 <__l_vfprintf+0x224>
 8002d0a:	9b04      	ldr	r3, [sp, #16]
 8002d0c:	9a05      	ldr	r2, [sp, #20]
 8002d0e:	3301      	adds	r3, #1
 8002d10:	4599      	cmp	r9, r3
 8002d12:	dcf1      	bgt.n	8002cf8 <__l_vfprintf+0x3ec>
 8002d14:	eba4 010b 	sub.w	r1, r4, fp
 8002d18:	469b      	mov	fp, r3
 8002d1a:	18cc      	adds	r4, r1, r3
 8002d1c:	b30a      	cbz	r2, 8002d62 <__l_vfprintf+0x456>
 8002d1e:	4641      	mov	r1, r8
 8002d20:	2030      	movs	r0, #48	; 0x30
 8002d22:	9b02      	ldr	r3, [sp, #8]
 8002d24:	4798      	blx	r3
 8002d26:	2800      	cmp	r0, #0
 8002d28:	f6ff af02 	blt.w	8002b30 <__l_vfprintf+0x224>
 8002d2c:	b98e      	cbnz	r6, 8002d52 <__l_vfprintf+0x446>
 8002d2e:	3401      	adds	r4, #1
 8002d30:	4427      	add	r7, r4
 8002d32:	1b39      	subs	r1, r7, r4
 8002d34:	9b01      	ldr	r3, [sp, #4]
 8002d36:	4299      	cmp	r1, r3
 8002d38:	dc24      	bgt.n	8002d84 <__l_vfprintf+0x478>
 8002d3a:	461d      	mov	r5, r3
 8002d3c:	bb55      	cbnz	r5, 8002d94 <__l_vfprintf+0x488>
 8002d3e:	9a01      	ldr	r2, [sp, #4]
 8002d40:	eba9 090b 	sub.w	r9, r9, fp
 8002d44:	4655      	mov	r5, sl
 8002d46:	4422      	add	r2, r4
 8002d48:	4614      	mov	r4, r2
 8002d4a:	4491      	add	r9, r2
 8002d4c:	e033      	b.n	8002db6 <__l_vfprintf+0x4aa>
 8002d4e:	9f01      	ldr	r7, [sp, #4]
 8002d50:	e792      	b.n	8002c78 <__l_vfprintf+0x36c>
 8002d52:	3402      	adds	r4, #2
 8002d54:	4641      	mov	r1, r8
 8002d56:	4630      	mov	r0, r6
 8002d58:	9b02      	ldr	r3, [sp, #8]
 8002d5a:	4798      	blx	r3
 8002d5c:	2800      	cmp	r0, #0
 8002d5e:	dae7      	bge.n	8002d30 <__l_vfprintf+0x424>
 8002d60:	e6e6      	b.n	8002b30 <__l_vfprintf+0x224>
 8002d62:	f240 4106 	movw	r1, #1030	; 0x406
 8002d66:	420d      	tst	r5, r1
 8002d68:	d0e2      	beq.n	8002d30 <__l_vfprintf+0x424>
 8002d6a:	f015 0f02 	tst.w	r5, #2
 8002d6e:	f104 0401 	add.w	r4, r4, #1
 8002d72:	4641      	mov	r1, r8
 8002d74:	bf14      	ite	ne
 8002d76:	202b      	movne	r0, #43	; 0x2b
 8002d78:	2020      	moveq	r0, #32
 8002d7a:	f415 6f80 	tst.w	r5, #1024	; 0x400
 8002d7e:	bf18      	it	ne
 8002d80:	202d      	movne	r0, #45	; 0x2d
 8002d82:	e7e9      	b.n	8002d58 <__l_vfprintf+0x44c>
 8002d84:	4641      	mov	r1, r8
 8002d86:	2030      	movs	r0, #48	; 0x30
 8002d88:	9b02      	ldr	r3, [sp, #8]
 8002d8a:	3401      	adds	r4, #1
 8002d8c:	4798      	blx	r3
 8002d8e:	2800      	cmp	r0, #0
 8002d90:	dacf      	bge.n	8002d32 <__l_vfprintf+0x426>
 8002d92:	e6cd      	b.n	8002b30 <__l_vfprintf+0x224>
 8002d94:	ab06      	add	r3, sp, #24
 8002d96:	3d01      	subs	r5, #1
 8002d98:	4641      	mov	r1, r8
 8002d9a:	5d58      	ldrb	r0, [r3, r5]
 8002d9c:	9b02      	ldr	r3, [sp, #8]
 8002d9e:	4798      	blx	r3
 8002da0:	2800      	cmp	r0, #0
 8002da2:	dacb      	bge.n	8002d3c <__l_vfprintf+0x430>
 8002da4:	e6c4      	b.n	8002b30 <__l_vfprintf+0x224>
 8002da6:	4641      	mov	r1, r8
 8002da8:	2020      	movs	r0, #32
 8002daa:	9b02      	ldr	r3, [sp, #8]
 8002dac:	3401      	adds	r4, #1
 8002dae:	4798      	blx	r3
 8002db0:	2800      	cmp	r0, #0
 8002db2:	f6ff aebd 	blt.w	8002b30 <__l_vfprintf+0x224>
 8002db6:	eba9 0304 	sub.w	r3, r9, r4
 8002dba:	2b00      	cmp	r3, #0
 8002dbc:	dcf3      	bgt.n	8002da6 <__l_vfprintf+0x49a>
 8002dbe:	e5c1      	b.n	8002944 <__l_vfprintf+0x38>

08002dc0 <_OffsetAbsSyms>:
 8002dc0:	4770      	bx	lr

08002dc2 <k_msleep.isra.0>:
 8002dc2:	210a      	movs	r1, #10
 8002dc4:	fb80 0101 	smull	r0, r1, r0, r1
 8002dc8:	f7ff bb96 	b.w	80024f8 <z_impl_k_sleep>

08002dcc <chunk_size>:
 8002dcc:	eb00 00c1 	add.w	r0, r0, r1, lsl #3
 8002dd0:	8840      	ldrh	r0, [r0, #2]
 8002dd2:	0840      	lsrs	r0, r0, #1
 8002dd4:	4770      	bx	lr

08002dd6 <free_list_add>:
 8002dd6:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 8002dd8:	4603      	mov	r3, r0
 8002dda:	f7ff fff7 	bl	8002dcc <chunk_size>
 8002dde:	fab0 f080 	clz	r0, r0
 8002de2:	f1c0 001f 	rsb	r0, r0, #31
 8002de6:	eb03 0c80 	add.w	ip, r3, r0, lsl #2
 8002dea:	f8dc 6010 	ldr.w	r6, [ip, #16]
 8002dee:	00ca      	lsls	r2, r1, #3
 8002df0:	1d17      	adds	r7, r2, #4
 8002df2:	460c      	mov	r4, r1
 8002df4:	3206      	adds	r2, #6
 8002df6:	b28d      	uxth	r5, r1
 8002df8:	b956      	cbnz	r6, 8002e10 <free_list_add+0x3a>
 8002dfa:	2101      	movs	r1, #1
 8002dfc:	fa01 f000 	lsl.w	r0, r1, r0
 8002e00:	68d9      	ldr	r1, [r3, #12]
 8002e02:	4301      	orrs	r1, r0
 8002e04:	60d9      	str	r1, [r3, #12]
 8002e06:	f8cc 4010 	str.w	r4, [ip, #16]
 8002e0a:	53dd      	strh	r5, [r3, r7]
 8002e0c:	529d      	strh	r5, [r3, r2]
 8002e0e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 8002e10:	00f1      	lsls	r1, r6, #3
 8002e12:	3104      	adds	r1, #4
 8002e14:	5a58      	ldrh	r0, [r3, r1]
 8002e16:	53d8      	strh	r0, [r3, r7]
 8002e18:	eb03 00c0 	add.w	r0, r3, r0, lsl #3
 8002e1c:	529e      	strh	r6, [r3, r2]
 8002e1e:	80c5      	strh	r5, [r0, #6]
 8002e20:	525d      	strh	r5, [r3, r1]
 8002e22:	e7f4      	b.n	8002e0e <free_list_add+0x38>

08002e24 <sys_heap_init>:
 8002e24:	3a04      	subs	r2, #4
 8002e26:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
 8002e2a:	1dcc      	adds	r4, r1, #7
 8002e2c:	4411      	add	r1, r2
 8002e2e:	f024 0407 	bic.w	r4, r4, #7
 8002e32:	f021 0107 	bic.w	r1, r1, #7
 8002e36:	1b0e      	subs	r6, r1, r4
 8002e38:	08f7      	lsrs	r7, r6, #3
 8002e3a:	fab7 f287 	clz	r2, r7
 8002e3e:	f04f 0800 	mov.w	r8, #0
 8002e42:	f1c2 0524 	rsb	r5, r2, #36	; 0x24
 8002e46:	00ad      	lsls	r5, r5, #2
 8002e48:	3507      	adds	r5, #7
 8002e4a:	f1c2 0220 	rsb	r2, r2, #32
 8002e4e:	08ed      	lsrs	r5, r5, #3
 8002e50:	6004      	str	r4, [r0, #0]
 8002e52:	4641      	mov	r1, r8
 8002e54:	60a7      	str	r7, [r4, #8]
 8002e56:	f8c4 800c 	str.w	r8, [r4, #12]
 8002e5a:	0092      	lsls	r2, r2, #2
 8002e5c:	f104 0010 	add.w	r0, r4, #16
 8002e60:	f000 fd35 	bl	80038ce <memset>
 8002e64:	006b      	lsls	r3, r5, #1
 8002e66:	f043 0301 	orr.w	r3, r3, #1
 8002e6a:	8063      	strh	r3, [r4, #2]
 8002e6c:	1b7b      	subs	r3, r7, r5
 8002e6e:	eb04 02c5 	add.w	r2, r4, r5, lsl #3
 8002e72:	0059      	lsls	r1, r3, #1
 8002e74:	f8a4 8000 	strh.w	r8, [r4]
 8002e78:	8051      	strh	r1, [r2, #2]
 8002e7a:	19a2      	adds	r2, r4, r6
 8002e7c:	f824 5035 	strh.w	r5, [r4, r5, lsl #3]
 8002e80:	f8a2 8002 	strh.w	r8, [r2, #2]
 8002e84:	53a3      	strh	r3, [r4, r6]
 8002e86:	eb04 03c7 	add.w	r3, r4, r7, lsl #3
 8002e8a:	885a      	ldrh	r2, [r3, #2]
 8002e8c:	4629      	mov	r1, r5
 8002e8e:	f042 0201 	orr.w	r2, r2, #1
 8002e92:	805a      	strh	r2, [r3, #2]
 8002e94:	4620      	mov	r0, r4
 8002e96:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
 8002e9a:	f7ff bf9c 	b.w	8002dd6 <free_list_add>

08002e9e <arch_printk_char_out>:
 8002e9e:	2000      	movs	r0, #0
 8002ea0:	4770      	bx	lr

08002ea2 <printk>:
 8002ea2:	b40f      	push	{r0, r1, r2, r3}
 8002ea4:	b507      	push	{r0, r1, r2, lr}
 8002ea6:	a904      	add	r1, sp, #16
 8002ea8:	f851 0b04 	ldr.w	r0, [r1], #4
 8002eac:	9101      	str	r1, [sp, #4]
 8002eae:	f7fd fb53 	bl	8000558 <vprintk>
 8002eb2:	b003      	add	sp, #12
 8002eb4:	f85d eb04 	ldr.w	lr, [sp], #4
 8002eb8:	b004      	add	sp, #16
 8002eba:	4770      	bx	lr

08002ebc <_ConfigAbsSyms>:
 8002ebc:	4770      	bx	lr

08002ebe <z_arm_fatal_error>:
 8002ebe:	2801      	cmp	r0, #1
 8002ec0:	d101      	bne.n	8002ec6 <z_arm_fatal_error+0x8>
 8002ec2:	f3ef 8305 	mrs	r3, IPSR
 8002ec6:	f7fe bf3d 	b.w	8001d44 <z_fatal_error>

08002eca <z_do_kernel_oops>:
 8002eca:	4601      	mov	r1, r0
 8002ecc:	6800      	ldr	r0, [r0, #0]
 8002ece:	f7ff bff6 	b.w	8002ebe <z_arm_fatal_error>

08002ed2 <z_arm_nmi>:
 8002ed2:	b508      	push	{r3, lr}
 8002ed4:	f7fd fbae 	bl	8000634 <z_SysNmiOnReset>
 8002ed8:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
 8002edc:	f7fd bbce 	b.w	800067c <z_arm_exc_exit>

08002ee0 <z_irq_spurious>:
 8002ee0:	2100      	movs	r1, #0
 8002ee2:	2001      	movs	r0, #1
 8002ee4:	f7ff bfeb 	b.w	8002ebe <z_arm_fatal_error>

08002ee8 <configure_builtin_stack_guard>:
 8002ee8:	6e03      	ldr	r3, [r0, #96]	; 0x60
 8002eea:	f383 880b 	msr	PSPLIM, r3
 8002eee:	4770      	bx	lr

08002ef0 <arch_irq_unlock_outlined>:
 8002ef0:	b661      	cpsie	f
 8002ef2:	b662      	cpsie	i
 8002ef4:	f380 8811 	msr	BASEPRI, r0
 8002ef8:	f3bf 8f6f 	isb	sy
 8002efc:	4770      	bx	lr

08002efe <arch_cpu_idle>:
 8002efe:	b672      	cpsid	i
 8002f00:	2300      	movs	r3, #0
 8002f02:	f383 8811 	msr	BASEPRI, r3
 8002f06:	f3bf 8f6f 	isb	sy
 8002f0a:	f3bf 8f4f 	dsb	sy
 8002f0e:	bf30      	wfi
 8002f10:	b662      	cpsie	i
 8002f12:	f3bf 8f6f 	isb	sy
 8002f16:	4770      	bx	lr

08002f18 <arm_cmse_mpu_region_get>:
 8002f18:	e840 f300 	tt	r3, r0
 8002f1c:	f413 3f80 	tst.w	r3, #65536	; 0x10000
 8002f20:	b2d8      	uxtb	r0, r3
 8002f22:	bf08      	it	eq
 8002f24:	f06f 0015 	mvneq.w	r0, #21
 8002f28:	4770      	bx	lr

08002f2a <mpu_configure_region>:
 8002f2a:	b530      	push	{r4, r5, lr}
 8002f2c:	680c      	ldr	r4, [r1, #0]
 8002f2e:	684b      	ldr	r3, [r1, #4]
 8002f30:	b085      	sub	sp, #20
 8002f32:	890a      	ldrh	r2, [r1, #8]
 8002f34:	894d      	ldrh	r5, [r1, #10]
 8002f36:	9400      	str	r4, [sp, #0]
 8002f38:	3b01      	subs	r3, #1
 8002f3a:	f024 041f 	bic.w	r4, r4, #31
 8002f3e:	4423      	add	r3, r4
 8002f40:	f002 021f 	and.w	r2, r2, #31
 8002f44:	ea42 1245 	orr.w	r2, r2, r5, lsl #5
 8002f48:	f023 031f 	bic.w	r3, r3, #31
 8002f4c:	4669      	mov	r1, sp
 8002f4e:	f88d 2008 	strb.w	r2, [sp, #8]
 8002f52:	9303      	str	r3, [sp, #12]
 8002f54:	f7fd fe68 	bl	8000c28 <region_allocate_and_init>
 8002f58:	b005      	add	sp, #20
 8002f5a:	bd30      	pop	{r4, r5, pc}

08002f5c <picolibc_put>:
 8002f5c:	b508      	push	{r3, lr}
 8002f5e:	f7fe f823 	bl	8000fa8 <z_impl_zephyr_fputc>
 8002f62:	2000      	movs	r0, #0
 8002f64:	bd08      	pop	{r3, pc}

08002f66 <stm32_exti_init>:
 8002f66:	2000      	movs	r0, #0
 8002f68:	b508      	push	{r3, lr}
 8002f6a:	210b      	movs	r1, #11
 8002f6c:	f7fe f86a 	bl	8001044 <stm32_fill_irq_table.constprop.0>
 8002f70:	4602      	mov	r2, r0
 8002f72:	4601      	mov	r1, r0
 8002f74:	200b      	movs	r0, #11
 8002f76:	f7fd fd83 	bl	8000a80 <z_arm_irq_priority_set>
 8002f7a:	2200      	movs	r2, #0
 8002f7c:	210c      	movs	r1, #12
 8002f7e:	2001      	movs	r0, #1
 8002f80:	f7fe f860 	bl	8001044 <stm32_fill_irq_table.constprop.0>
 8002f84:	4611      	mov	r1, r2
 8002f86:	200c      	movs	r0, #12
 8002f88:	f7fd fd7a 	bl	8000a80 <z_arm_irq_priority_set>
 8002f8c:	2200      	movs	r2, #0
 8002f8e:	210d      	movs	r1, #13
 8002f90:	2002      	movs	r0, #2
 8002f92:	f7fe f857 	bl	8001044 <stm32_fill_irq_table.constprop.0>
 8002f96:	4611      	mov	r1, r2
 8002f98:	200d      	movs	r0, #13
 8002f9a:	f7fd fd71 	bl	8000a80 <z_arm_irq_priority_set>
 8002f9e:	2200      	movs	r2, #0
 8002fa0:	210e      	movs	r1, #14
 8002fa2:	2003      	movs	r0, #3
 8002fa4:	f7fe f84e 	bl	8001044 <stm32_fill_irq_table.constprop.0>
 8002fa8:	4611      	mov	r1, r2
 8002faa:	200e      	movs	r0, #14
 8002fac:	f7fd fd68 	bl	8000a80 <z_arm_irq_priority_set>
 8002fb0:	2200      	movs	r2, #0
 8002fb2:	210f      	movs	r1, #15
 8002fb4:	2004      	movs	r0, #4
 8002fb6:	f7fe f845 	bl	8001044 <stm32_fill_irq_table.constprop.0>
 8002fba:	4611      	mov	r1, r2
 8002fbc:	200f      	movs	r0, #15
 8002fbe:	f7fd fd5f 	bl	8000a80 <z_arm_irq_priority_set>
 8002fc2:	2200      	movs	r2, #0
 8002fc4:	2110      	movs	r1, #16
 8002fc6:	2005      	movs	r0, #5
 8002fc8:	f7fe f83c 	bl	8001044 <stm32_fill_irq_table.constprop.0>
 8002fcc:	4611      	mov	r1, r2
 8002fce:	2010      	movs	r0, #16
 8002fd0:	f7fd fd56 	bl	8000a80 <z_arm_irq_priority_set>
 8002fd4:	2200      	movs	r2, #0
 8002fd6:	2111      	movs	r1, #17
 8002fd8:	2006      	movs	r0, #6
 8002fda:	f7fe f833 	bl	8001044 <stm32_fill_irq_table.constprop.0>
 8002fde:	4611      	mov	r1, r2
 8002fe0:	2011      	movs	r0, #17
 8002fe2:	f7fd fd4d 	bl	8000a80 <z_arm_irq_priority_set>
 8002fe6:	2200      	movs	r2, #0
 8002fe8:	2112      	movs	r1, #18
 8002fea:	2007      	movs	r0, #7
 8002fec:	f7fe f82a 	bl	8001044 <stm32_fill_irq_table.constprop.0>
 8002ff0:	4611      	mov	r1, r2
 8002ff2:	2012      	movs	r0, #18
 8002ff4:	f7fd fd44 	bl	8000a80 <z_arm_irq_priority_set>
 8002ff8:	2200      	movs	r2, #0
 8002ffa:	2113      	movs	r1, #19
 8002ffc:	2008      	movs	r0, #8
 8002ffe:	f7fe f821 	bl	8001044 <stm32_fill_irq_table.constprop.0>
 8003002:	4611      	mov	r1, r2
 8003004:	2013      	movs	r0, #19
 8003006:	f7fd fd3b 	bl	8000a80 <z_arm_irq_priority_set>
 800300a:	2200      	movs	r2, #0
 800300c:	2114      	movs	r1, #20
 800300e:	2009      	movs	r0, #9
 8003010:	f7fe f818 	bl	8001044 <stm32_fill_irq_table.constprop.0>
 8003014:	4611      	mov	r1, r2
 8003016:	2014      	movs	r0, #20
 8003018:	f7fd fd32 	bl	8000a80 <z_arm_irq_priority_set>
 800301c:	2200      	movs	r2, #0
 800301e:	2115      	movs	r1, #21
 8003020:	200a      	movs	r0, #10
 8003022:	f7fe f80f 	bl	8001044 <stm32_fill_irq_table.constprop.0>
 8003026:	4611      	mov	r1, r2
 8003028:	2015      	movs	r0, #21
 800302a:	f7fd fd29 	bl	8000a80 <z_arm_irq_priority_set>
 800302e:	2200      	movs	r2, #0
 8003030:	2116      	movs	r1, #22
 8003032:	200b      	movs	r0, #11
 8003034:	f7fe f806 	bl	8001044 <stm32_fill_irq_table.constprop.0>
 8003038:	4611      	mov	r1, r2
 800303a:	2016      	movs	r0, #22
 800303c:	f7fd fd20 	bl	8000a80 <z_arm_irq_priority_set>
 8003040:	2200      	movs	r2, #0
 8003042:	2117      	movs	r1, #23
 8003044:	200c      	movs	r0, #12
 8003046:	f7fd fffd 	bl	8001044 <stm32_fill_irq_table.constprop.0>
 800304a:	4611      	mov	r1, r2
 800304c:	2017      	movs	r0, #23
 800304e:	f7fd fd17 	bl	8000a80 <z_arm_irq_priority_set>
 8003052:	2200      	movs	r2, #0
 8003054:	2118      	movs	r1, #24
 8003056:	200d      	movs	r0, #13
 8003058:	f7fd fff4 	bl	8001044 <stm32_fill_irq_table.constprop.0>
 800305c:	4611      	mov	r1, r2
 800305e:	2018      	movs	r0, #24
 8003060:	f7fd fd0e 	bl	8000a80 <z_arm_irq_priority_set>
 8003064:	2200      	movs	r2, #0
 8003066:	2119      	movs	r1, #25
 8003068:	200e      	movs	r0, #14
 800306a:	f7fd ffeb 	bl	8001044 <stm32_fill_irq_table.constprop.0>
 800306e:	4611      	mov	r1, r2
 8003070:	2019      	movs	r0, #25
 8003072:	f7fd fd05 	bl	8000a80 <z_arm_irq_priority_set>
 8003076:	2200      	movs	r2, #0
 8003078:	211a      	movs	r1, #26
 800307a:	200f      	movs	r0, #15
 800307c:	f7fd ffe2 	bl	8001044 <stm32_fill_irq_table.constprop.0>
 8003080:	4611      	mov	r1, r2
 8003082:	201a      	movs	r0, #26
 8003084:	f7fd fcfc 	bl	8000a80 <z_arm_irq_priority_set>
 8003088:	2000      	movs	r0, #0
 800308a:	bd08      	pop	{r3, pc}

0800308c <stm32_gpio_intc_get_pin_irq_line>:
 800308c:	2001      	movs	r0, #1
 800308e:	4088      	lsls	r0, r1
 8003090:	4770      	bx	lr

08003092 <stm32_exti_set_line_src_port>:
 8003092:	b510      	push	{r4, lr}
 8003094:	2407      	movs	r4, #7
 8003096:	00c2      	lsls	r2, r0, #3
 8003098:	f000 000c 	and.w	r0, r0, #12
 800309c:	f100 4080 	add.w	r0, r0, #1073741824	; 0x40000000
 80030a0:	f500 303d 	add.w	r0, r0, #193536	; 0x2f400
 80030a4:	6e03      	ldr	r3, [r0, #96]	; 0x60
 80030a6:	f002 0218 	and.w	r2, r2, #24
 80030aa:	4094      	lsls	r4, r2
 80030ac:	ea23 0304 	bic.w	r3, r3, r4
 80030b0:	4091      	lsls	r1, r2
 80030b2:	430b      	orrs	r3, r1
 80030b4:	6603      	str	r3, [r0, #96]	; 0x60
 80030b6:	bd10      	pop	{r4, pc}

080030b8 <stm32_clock_control_on>:
 80030b8:	680b      	ldr	r3, [r1, #0]
 80030ba:	b082      	sub	sp, #8
 80030bc:	f1a3 0248 	sub.w	r2, r3, #72	; 0x48
 80030c0:	2a18      	cmp	r2, #24
 80030c2:	d812      	bhi.n	80030ea <stm32_clock_control_on+0x32>
 80030c4:	f103 4380 	add.w	r3, r3, #1073741824	; 0x40000000
 80030c8:	f503 3304 	add.w	r3, r3, #135168	; 0x21000
 80030cc:	681a      	ldr	r2, [r3, #0]
 80030ce:	6848      	ldr	r0, [r1, #4]
 80030d0:	4302      	orrs	r2, r0
 80030d2:	2000      	movs	r0, #0
 80030d4:	601a      	str	r2, [r3, #0]
 80030d6:	680b      	ldr	r3, [r1, #0]
 80030d8:	f103 4380 	add.w	r3, r3, #1073741824	; 0x40000000
 80030dc:	f503 3304 	add.w	r3, r3, #135168	; 0x21000
 80030e0:	681b      	ldr	r3, [r3, #0]
 80030e2:	9301      	str	r3, [sp, #4]
 80030e4:	9b01      	ldr	r3, [sp, #4]
 80030e6:	b002      	add	sp, #8
 80030e8:	4770      	bx	lr
 80030ea:	f06f 0085 	mvn.w	r0, #133	; 0x85
 80030ee:	e7fa      	b.n	80030e6 <stm32_clock_control_on+0x2e>

080030f0 <stm32_clock_control_off>:
 80030f0:	680b      	ldr	r3, [r1, #0]
 80030f2:	f1a3 0248 	sub.w	r2, r3, #72	; 0x48
 80030f6:	2a18      	cmp	r2, #24
 80030f8:	bf9f      	itttt	ls
 80030fa:	f103 4380 	addls.w	r3, r3, #1073741824	; 0x40000000
 80030fe:	f503 3304 	addls.w	r3, r3, #135168	; 0x21000
 8003102:	681a      	ldrls	r2, [r3, #0]
 8003104:	6849      	ldrls	r1, [r1, #4]
 8003106:	bf9b      	ittet	ls
 8003108:	2000      	movls	r0, #0
 800310a:	438a      	bicls	r2, r1
 800310c:	f06f 0085 	mvnhi.w	r0, #133	; 0x85
 8003110:	601a      	strls	r2, [r3, #0]
 8003112:	4770      	bx	lr

08003114 <enabled_clock>:
 8003114:	2802      	cmp	r0, #2
 8003116:	d805      	bhi.n	8003124 <enabled_clock+0x10>
 8003118:	2800      	cmp	r0, #0
 800311a:	bf14      	ite	ne
 800311c:	2000      	movne	r0, #0
 800311e:	f06f 0085 	mvneq.w	r0, #133	; 0x85
 8003122:	4770      	bx	lr
 8003124:	3805      	subs	r0, #5
 8003126:	2805      	cmp	r0, #5
 8003128:	bf8c      	ite	hi
 800312a:	f06f 0085 	mvnhi.w	r0, #133	; 0x85
 800312e:	2000      	movls	r0, #0
 8003130:	4770      	bx	lr

08003132 <stm32_clock_control_configure>:
 8003132:	b510      	push	{r4, lr}
 8003134:	6808      	ldr	r0, [r1, #0]
 8003136:	f7ff ffed 	bl	8003114 <enabled_clock>
 800313a:	2800      	cmp	r0, #0
 800313c:	db20      	blt.n	8003180 <stm32_clock_control_configure+0x4e>
 800313e:	684a      	ldr	r2, [r1, #4]
 8003140:	2aff      	cmp	r2, #255	; 0xff
 8003142:	d01c      	beq.n	800317e <stm32_clock_control_configure+0x4c>
 8003144:	b2d3      	uxtb	r3, r2
 8003146:	f103 4380 	add.w	r3, r3, #1073741824	; 0x40000000
 800314a:	f503 3304 	add.w	r3, r3, #135168	; 0x21000
 800314e:	6818      	ldr	r0, [r3, #0]
 8003150:	f3c2 3442 	ubfx	r4, r2, #13, #3
 8003154:	f3c2 2204 	ubfx	r2, r2, #8, #5
 8003158:	fa04 f202 	lsl.w	r2, r4, r2
 800315c:	ea20 0202 	bic.w	r2, r0, r2
 8003160:	601a      	str	r2, [r3, #0]
 8003162:	6849      	ldr	r1, [r1, #4]
 8003164:	b2cb      	uxtb	r3, r1
 8003166:	f103 4380 	add.w	r3, r3, #1073741824	; 0x40000000
 800316a:	f503 3304 	add.w	r3, r3, #135168	; 0x21000
 800316e:	6818      	ldr	r0, [r3, #0]
 8003170:	f3c1 4202 	ubfx	r2, r1, #16, #3
 8003174:	f3c1 2104 	ubfx	r1, r1, #8, #5
 8003178:	408a      	lsls	r2, r1
 800317a:	4302      	orrs	r2, r0
 800317c:	601a      	str	r2, [r3, #0]
 800317e:	2000      	movs	r0, #0
 8003180:	bd10      	pop	{r4, pc}

08003182 <stm32_clock_control_get_status>:
 8003182:	6808      	ldr	r0, [r1, #0]
 8003184:	b508      	push	{r3, lr}
 8003186:	f1a0 0348 	sub.w	r3, r0, #72	; 0x48
 800318a:	2b18      	cmp	r3, #24
 800318c:	d80a      	bhi.n	80031a4 <stm32_clock_control_get_status+0x22>
 800318e:	f100 4080 	add.w	r0, r0, #1073741824	; 0x40000000
 8003192:	f500 3004 	add.w	r0, r0, #135168	; 0x21000
 8003196:	6802      	ldr	r2, [r0, #0]
 8003198:	684b      	ldr	r3, [r1, #4]
 800319a:	4393      	bics	r3, r2
 800319c:	bf14      	ite	ne
 800319e:	2001      	movne	r0, #1
 80031a0:	2002      	moveq	r0, #2
 80031a2:	bd08      	pop	{r3, pc}
 80031a4:	f7ff ffb6 	bl	8003114 <enabled_clock>
 80031a8:	2800      	cmp	r0, #0
 80031aa:	bf14      	ite	ne
 80031ac:	2001      	movne	r0, #1
 80031ae:	2002      	moveq	r0, #2
 80031b0:	e7f7      	b.n	80031a2 <stm32_clock_control_get_status+0x20>

080031b2 <config_regulator_voltage>:
 80031b2:	4770      	bx	lr

080031b4 <gpio_stm32_port_get_raw>:
 80031b4:	6843      	ldr	r3, [r0, #4]
 80031b6:	2000      	movs	r0, #0
 80031b8:	685b      	ldr	r3, [r3, #4]
 80031ba:	691b      	ldr	r3, [r3, #16]
 80031bc:	600b      	str	r3, [r1, #0]
 80031be:	4770      	bx	lr

080031c0 <gpio_stm32_port_set_masked_raw>:
 80031c0:	6843      	ldr	r3, [r0, #4]
 80031c2:	685b      	ldr	r3, [r3, #4]
 80031c4:	6958      	ldr	r0, [r3, #20]
 80031c6:	4042      	eors	r2, r0
 80031c8:	400a      	ands	r2, r1
 80031ca:	4042      	eors	r2, r0
 80031cc:	615a      	str	r2, [r3, #20]
 80031ce:	2000      	movs	r0, #0
 80031d0:	4770      	bx	lr

080031d2 <gpio_stm32_port_set_bits_raw>:
 80031d2:	6843      	ldr	r3, [r0, #4]
 80031d4:	2000      	movs	r0, #0
 80031d6:	685b      	ldr	r3, [r3, #4]
 80031d8:	6199      	str	r1, [r3, #24]
 80031da:	4770      	bx	lr

080031dc <gpio_stm32_port_clear_bits_raw>:
 80031dc:	6843      	ldr	r3, [r0, #4]
 80031de:	2000      	movs	r0, #0
 80031e0:	685b      	ldr	r3, [r3, #4]
 80031e2:	6299      	str	r1, [r3, #40]	; 0x28
 80031e4:	4770      	bx	lr

080031e6 <gpio_stm32_port_toggle_bits>:
 80031e6:	6843      	ldr	r3, [r0, #4]
 80031e8:	2000      	movs	r0, #0
 80031ea:	685a      	ldr	r2, [r3, #4]
 80031ec:	6953      	ldr	r3, [r2, #20]
 80031ee:	404b      	eors	r3, r1
 80031f0:	6153      	str	r3, [r2, #20]
 80031f2:	4770      	bx	lr

080031f4 <gpio_stm32_manage_callback>:
 80031f4:	b510      	push	{r4, lr}
 80031f6:	6903      	ldr	r3, [r0, #16]
 80031f8:	6898      	ldr	r0, [r3, #8]
 80031fa:	b1f8      	cbz	r0, 800323c <gpio_stm32_manage_callback+0x48>
 80031fc:	4288      	cmp	r0, r1
 80031fe:	d119      	bne.n	8003234 <gpio_stm32_manage_callback+0x40>
 8003200:	68dc      	ldr	r4, [r3, #12]
 8003202:	6808      	ldr	r0, [r1, #0]
 8003204:	42a1      	cmp	r1, r4
 8003206:	6098      	str	r0, [r3, #8]
 8003208:	d100      	bne.n	800320c <gpio_stm32_manage_callback+0x18>
 800320a:	60d8      	str	r0, [r3, #12]
 800320c:	2000      	movs	r0, #0
 800320e:	6008      	str	r0, [r1, #0]
 8003210:	b12a      	cbz	r2, 800321e <gpio_stm32_manage_callback+0x2a>
 8003212:	689a      	ldr	r2, [r3, #8]
 8003214:	600a      	str	r2, [r1, #0]
 8003216:	68da      	ldr	r2, [r3, #12]
 8003218:	6099      	str	r1, [r3, #8]
 800321a:	b902      	cbnz	r2, 800321e <gpio_stm32_manage_callback+0x2a>
 800321c:	60d9      	str	r1, [r3, #12]
 800321e:	2000      	movs	r0, #0
 8003220:	e010      	b.n	8003244 <gpio_stm32_manage_callback+0x50>
 8003222:	4281      	cmp	r1, r0
 8003224:	d106      	bne.n	8003234 <gpio_stm32_manage_callback+0x40>
 8003226:	6808      	ldr	r0, [r1, #0]
 8003228:	6020      	str	r0, [r4, #0]
 800322a:	68d8      	ldr	r0, [r3, #12]
 800322c:	4281      	cmp	r1, r0
 800322e:	d1ed      	bne.n	800320c <gpio_stm32_manage_callback+0x18>
 8003230:	60dc      	str	r4, [r3, #12]
 8003232:	e7eb      	b.n	800320c <gpio_stm32_manage_callback+0x18>
 8003234:	4604      	mov	r4, r0
 8003236:	6800      	ldr	r0, [r0, #0]
 8003238:	2800      	cmp	r0, #0
 800323a:	d1f2      	bne.n	8003222 <gpio_stm32_manage_callback+0x2e>
 800323c:	2a00      	cmp	r2, #0
 800323e:	d1e8      	bne.n	8003212 <gpio_stm32_manage_callback+0x1e>
 8003240:	f06f 0015 	mvn.w	r0, #21
 8003244:	bd10      	pop	{r4, pc}

08003246 <gpio_stm32_configure_raw.isra.0>:
 8003246:	b5f0      	push	{r4, r5, r6, r7, lr}
 8003248:	6844      	ldr	r4, [r0, #4]
 800324a:	2001      	movs	r0, #1
 800324c:	6867      	ldr	r7, [r4, #4]
 800324e:	4088      	lsls	r0, r1
 8003250:	461e      	mov	r6, r3
 8003252:	f3c2 1380 	ubfx	r3, r2, #6, #1
 8003256:	ea27 0700 	bic.w	r7, r7, r0
 800325a:	408b      	lsls	r3, r1
 800325c:	433b      	orrs	r3, r7
 800325e:	fa90 f7a0 	rbit	r7, r0
 8003262:	fab7 f787 	clz	r7, r7
 8003266:	f04f 0e03 	mov.w	lr, #3
 800326a:	6063      	str	r3, [r4, #4]
 800326c:	f8d4 c008 	ldr.w	ip, [r4, #8]
 8003270:	007f      	lsls	r7, r7, #1
 8003272:	fa0e f707 	lsl.w	r7, lr, r7
 8003276:	ea2c 0c07 	bic.w	ip, ip, r7
 800327a:	fa90 f7a0 	rbit	r7, r0
 800327e:	fab7 f787 	clz	r7, r7
 8003282:	f3c2 13c1 	ubfx	r3, r2, #7, #2
 8003286:	007f      	lsls	r7, r7, #1
 8003288:	40bb      	lsls	r3, r7
 800328a:	ea43 030c 	orr.w	r3, r3, ip
 800328e:	60a3      	str	r3, [r4, #8]
 8003290:	fa90 f3a0 	rbit	r3, r0
 8003294:	fab3 f383 	clz	r3, r3
 8003298:	68e7      	ldr	r7, [r4, #12]
 800329a:	005b      	lsls	r3, r3, #1
 800329c:	fa0e f303 	lsl.w	r3, lr, r3
 80032a0:	ea27 0703 	bic.w	r7, r7, r3
 80032a4:	fa90 f3a0 	rbit	r3, r0
 80032a8:	fab3 f383 	clz	r3, r3
 80032ac:	f002 0530 	and.w	r5, r2, #48	; 0x30
 80032b0:	005b      	lsls	r3, r3, #1
 80032b2:	f3c2 2241 	ubfx	r2, r2, #9, #2
 80032b6:	409a      	lsls	r2, r3
 80032b8:	433a      	orrs	r2, r7
 80032ba:	2d20      	cmp	r5, #32
 80032bc:	60e2      	str	r2, [r4, #12]
 80032be:	d116      	bne.n	80032ee <gpio_stm32_configure_raw.isra.0+0xa8>
 80032c0:	2907      	cmp	r1, #7
 80032c2:	d82b      	bhi.n	800331c <gpio_stm32_configure_raw.isra.0+0xd6>
 80032c4:	fa90 f3a0 	rbit	r3, r0
 80032c8:	6a22      	ldr	r2, [r4, #32]
 80032ca:	b32b      	cbz	r3, 8003318 <gpio_stm32_configure_raw.isra.0+0xd2>
 80032cc:	fab3 f383 	clz	r3, r3
 80032d0:	210f      	movs	r1, #15
 80032d2:	009b      	lsls	r3, r3, #2
 80032d4:	fa01 f303 	lsl.w	r3, r1, r3
 80032d8:	ea22 0203 	bic.w	r2, r2, r3
 80032dc:	fa90 f3a0 	rbit	r3, r0
 80032e0:	fab3 f383 	clz	r3, r3
 80032e4:	009b      	lsls	r3, r3, #2
 80032e6:	fa06 f303 	lsl.w	r3, r6, r3
 80032ea:	4313      	orrs	r3, r2
 80032ec:	6223      	str	r3, [r4, #32]
 80032ee:	fa90 f3a0 	rbit	r3, r0
 80032f2:	fab3 f383 	clz	r3, r3
 80032f6:	fa90 f0a0 	rbit	r0, r0
 80032fa:	2103      	movs	r1, #3
 80032fc:	fab0 f080 	clz	r0, r0
 8003300:	6822      	ldr	r2, [r4, #0]
 8003302:	005b      	lsls	r3, r3, #1
 8003304:	092d      	lsrs	r5, r5, #4
 8003306:	fa01 f303 	lsl.w	r3, r1, r3
 800330a:	0040      	lsls	r0, r0, #1
 800330c:	ea22 0303 	bic.w	r3, r2, r3
 8003310:	4085      	lsls	r5, r0
 8003312:	431d      	orrs	r5, r3
 8003314:	6025      	str	r5, [r4, #0]
 8003316:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8003318:	462b      	mov	r3, r5
 800331a:	e7d9      	b.n	80032d0 <gpio_stm32_configure_raw.isra.0+0x8a>
 800331c:	0a03      	lsrs	r3, r0, #8
 800331e:	6a61      	ldr	r1, [r4, #36]	; 0x24
 8003320:	fa93 f2a3 	rbit	r2, r3
 8003324:	b182      	cbz	r2, 8003348 <gpio_stm32_configure_raw.isra.0+0x102>
 8003326:	fab2 f282 	clz	r2, r2
 800332a:	fa93 f3a3 	rbit	r3, r3
 800332e:	270f      	movs	r7, #15
 8003330:	fab3 f383 	clz	r3, r3
 8003334:	0092      	lsls	r2, r2, #2
 8003336:	fa07 f202 	lsl.w	r2, r7, r2
 800333a:	009b      	lsls	r3, r3, #2
 800333c:	ea21 0202 	bic.w	r2, r1, r2
 8003340:	409e      	lsls	r6, r3
 8003342:	4316      	orrs	r6, r2
 8003344:	6266      	str	r6, [r4, #36]	; 0x24
 8003346:	e7d2      	b.n	80032ee <gpio_stm32_configure_raw.isra.0+0xa8>
 8003348:	462a      	mov	r2, r5
 800334a:	e7ee      	b.n	800332a <gpio_stm32_configure_raw.isra.0+0xe4>

0800334c <gpio_stm32_config>:
 800334c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 800334e:	f412 3c00 	ands.w	ip, r2, #131072	; 0x20000
 8003352:	460c      	mov	r4, r1
 8003354:	4613      	mov	r3, r2
 8003356:	6906      	ldr	r6, [r0, #16]
 8003358:	d027      	beq.n	80033aa <gpio_stm32_config+0x5e>
 800335a:	0791      	lsls	r1, r2, #30
 800335c:	d51e      	bpl.n	800339c <gpio_stm32_config+0x50>
 800335e:	075a      	lsls	r2, r3, #29
 8003360:	f140 8081 	bpl.w	8003466 <gpio_stm32_config+0x11a>
 8003364:	2250      	movs	r2, #80	; 0x50
 8003366:	06df      	lsls	r7, r3, #27
 8003368:	f403 3540 	and.w	r5, r3, #196608	; 0x30000
 800336c:	d518      	bpl.n	80033a0 <gpio_stm32_config+0x54>
 800336e:	f442 7200 	orr.w	r2, r2, #512	; 0x200
 8003372:	b125      	cbz	r5, 800337e <gpio_stm32_config+0x32>
 8003374:	6931      	ldr	r1, [r6, #16]
 8003376:	fa21 f704 	lsr.w	r7, r1, r4
 800337a:	07ff      	lsls	r7, r7, #31
 800337c:	d546      	bpl.n	800340c <gpio_stm32_config+0xc0>
 800337e:	031f      	lsls	r7, r3, #12
 8003380:	6841      	ldr	r1, [r0, #4]
 8003382:	d569      	bpl.n	8003458 <gpio_stm32_config+0x10c>
 8003384:	2301      	movs	r3, #1
 8003386:	6849      	ldr	r1, [r1, #4]
 8003388:	40a3      	lsls	r3, r4
 800338a:	618b      	str	r3, [r1, #24]
 800338c:	2300      	movs	r3, #0
 800338e:	4621      	mov	r1, r4
 8003390:	6840      	ldr	r0, [r0, #4]
 8003392:	f7ff ff58 	bl	8003246 <gpio_stm32_configure_raw.isra.0>
 8003396:	2d00      	cmp	r5, #0
 8003398:	d14c      	bne.n	8003434 <gpio_stm32_config+0xe8>
 800339a:	e014      	b.n	80033c6 <gpio_stm32_config+0x7a>
 800339c:	2210      	movs	r2, #16
 800339e:	e7e2      	b.n	8003366 <gpio_stm32_config+0x1a>
 80033a0:	0699      	lsls	r1, r3, #26
 80033a2:	d5e6      	bpl.n	8003372 <gpio_stm32_config+0x26>
 80033a4:	f442 6280 	orr.w	r2, r2, #1024	; 0x400
 80033a8:	e7e3      	b.n	8003372 <gpio_stm32_config+0x26>
 80033aa:	03d7      	lsls	r7, r2, #15
 80033ac:	f402 3540 	and.w	r5, r2, #196608	; 0x30000
 80033b0:	d520      	bpl.n	80033f4 <gpio_stm32_config+0xa8>
 80033b2:	06da      	lsls	r2, r3, #27
 80033b4:	d512      	bpl.n	80033dc <gpio_stm32_config+0x90>
 80033b6:	2d00      	cmp	r5, #0
 80033b8:	d146      	bne.n	8003448 <gpio_stm32_config+0xfc>
 80033ba:	462b      	mov	r3, r5
 80033bc:	f44f 7200 	mov.w	r2, #512	; 0x200
 80033c0:	6840      	ldr	r0, [r0, #4]
 80033c2:	f7ff ff40 	bl	8003246 <gpio_stm32_configure_raw.isra.0>
 80033c6:	6933      	ldr	r3, [r6, #16]
 80033c8:	fa23 f204 	lsr.w	r2, r3, r4
 80033cc:	07d2      	lsls	r2, r2, #31
 80033ce:	d531      	bpl.n	8003434 <gpio_stm32_config+0xe8>
 80033d0:	2201      	movs	r2, #1
 80033d2:	40a2      	lsls	r2, r4
 80033d4:	ea23 0302 	bic.w	r3, r3, r2
 80033d8:	6133      	str	r3, [r6, #16]
 80033da:	e02b      	b.n	8003434 <gpio_stm32_config+0xe8>
 80033dc:	f013 0720 	ands.w	r7, r3, #32
 80033e0:	d004      	beq.n	80033ec <gpio_stm32_config+0xa0>
 80033e2:	bb4d      	cbnz	r5, 8003438 <gpio_stm32_config+0xec>
 80033e4:	462b      	mov	r3, r5
 80033e6:	f44f 6280 	mov.w	r2, #1024	; 0x400
 80033ea:	e7e9      	b.n	80033c0 <gpio_stm32_config+0x74>
 80033ec:	b9b5      	cbnz	r5, 800341c <gpio_stm32_config+0xd0>
 80033ee:	462b      	mov	r3, r5
 80033f0:	462a      	mov	r2, r5
 80033f2:	e7e5      	b.n	80033c0 <gpio_stm32_config+0x74>
 80033f4:	b915      	cbnz	r5, 80033fc <gpio_stm32_config+0xb0>
 80033f6:	462b      	mov	r3, r5
 80033f8:	2230      	movs	r2, #48	; 0x30
 80033fa:	e7e1      	b.n	80033c0 <gpio_stm32_config+0x74>
 80033fc:	6931      	ldr	r1, [r6, #16]
 80033fe:	fa21 f204 	lsr.w	r2, r1, r4
 8003402:	f012 0f01 	tst.w	r2, #1
 8003406:	f04f 0230 	mov.w	r2, #48	; 0x30
 800340a:	d10e      	bne.n	800342a <gpio_stm32_config+0xde>
 800340c:	2701      	movs	r7, #1
 800340e:	40a7      	lsls	r7, r4
 8003410:	4339      	orrs	r1, r7
 8003412:	6131      	str	r1, [r6, #16]
 8003414:	f1bc 0f00 	cmp.w	ip, #0
 8003418:	d1b1      	bne.n	800337e <gpio_stm32_config+0x32>
 800341a:	e006      	b.n	800342a <gpio_stm32_config+0xde>
 800341c:	6931      	ldr	r1, [r6, #16]
 800341e:	fa21 f204 	lsr.w	r2, r1, r4
 8003422:	f012 0201 	ands.w	r2, r2, #1
 8003426:	d0f1      	beq.n	800340c <gpio_stm32_config+0xc0>
 8003428:	463a      	mov	r2, r7
 800342a:	2300      	movs	r3, #0
 800342c:	4621      	mov	r1, r4
 800342e:	6840      	ldr	r0, [r0, #4]
 8003430:	f7ff ff09 	bl	8003246 <gpio_stm32_configure_raw.isra.0>
 8003434:	2000      	movs	r0, #0
 8003436:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 8003438:	6931      	ldr	r1, [r6, #16]
 800343a:	fa21 f204 	lsr.w	r2, r1, r4
 800343e:	f012 0f01 	tst.w	r2, #1
 8003442:	f44f 6280 	mov.w	r2, #1024	; 0x400
 8003446:	e7e0      	b.n	800340a <gpio_stm32_config+0xbe>
 8003448:	6931      	ldr	r1, [r6, #16]
 800344a:	fa21 f204 	lsr.w	r2, r1, r4
 800344e:	f012 0f01 	tst.w	r2, #1
 8003452:	f44f 7200 	mov.w	r2, #512	; 0x200
 8003456:	e7d8      	b.n	800340a <gpio_stm32_config+0xbe>
 8003458:	035f      	lsls	r7, r3, #13
 800345a:	bf41      	itttt	mi
 800345c:	2301      	movmi	r3, #1
 800345e:	6849      	ldrmi	r1, [r1, #4]
 8003460:	40a3      	lslmi	r3, r4
 8003462:	628b      	strmi	r3, [r1, #40]	; 0x28
 8003464:	e792      	b.n	800338c <gpio_stm32_config+0x40>
 8003466:	f06f 0085 	mvn.w	r0, #133	; 0x85
 800346a:	e7e4      	b.n	8003436 <gpio_stm32_config+0xea>

0800346c <gpio_stm32_isr>:
 800346c:	b570      	push	{r4, r5, r6, lr}
 800346e:	460b      	mov	r3, r1
 8003470:	6889      	ldr	r1, [r1, #8]
 8003472:	4605      	mov	r5, r0
 8003474:	b111      	cbz	r1, 800347c <gpio_stm32_isr+0x10>
 8003476:	685e      	ldr	r6, [r3, #4]
 8003478:	680c      	ldr	r4, [r1, #0]
 800347a:	b901      	cbnz	r1, 800347e <gpio_stm32_isr+0x12>
 800347c:	bd70      	pop	{r4, r5, r6, pc}
 800347e:	688a      	ldr	r2, [r1, #8]
 8003480:	402a      	ands	r2, r5
 8003482:	d002      	beq.n	800348a <gpio_stm32_isr+0x1e>
 8003484:	4630      	mov	r0, r6
 8003486:	684b      	ldr	r3, [r1, #4]
 8003488:	4798      	blx	r3
 800348a:	b11c      	cbz	r4, 8003494 <gpio_stm32_isr+0x28>
 800348c:	6823      	ldr	r3, [r4, #0]
 800348e:	4621      	mov	r1, r4
 8003490:	461c      	mov	r4, r3
 8003492:	e7f2      	b.n	800347a <gpio_stm32_isr+0xe>
 8003494:	4623      	mov	r3, r4
 8003496:	e7fa      	b.n	800348e <gpio_stm32_isr+0x22>

08003498 <gpio_stm32_configure>:
 8003498:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 800349a:	461f      	mov	r7, r3
 800349c:	4604      	mov	r4, r0
 800349e:	6840      	ldr	r0, [r0, #4]
 80034a0:	460e      	mov	r6, r1
 80034a2:	4615      	mov	r5, r2
 80034a4:	f7ff fecf 	bl	8003246 <gpio_stm32_configure_raw.isra.0>
 80034a8:	2f11      	cmp	r7, #17
 80034aa:	d108      	bne.n	80034be <gpio_stm32_configure+0x26>
 80034ac:	2301      	movs	r3, #1
 80034ae:	fa03 f606 	lsl.w	r6, r3, r6
 80034b2:	6863      	ldr	r3, [r4, #4]
 80034b4:	052a      	lsls	r2, r5, #20
 80034b6:	685b      	ldr	r3, [r3, #4]
 80034b8:	bf4c      	ite	mi
 80034ba:	619e      	strmi	r6, [r3, #24]
 80034bc:	629e      	strpl	r6, [r3, #40]	; 0x28
 80034be:	2000      	movs	r0, #0
 80034c0:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}

080034c2 <pinctrl_lookup_state>:
 80034c2:	b530      	push	{r4, r5, lr}
 80034c4:	6803      	ldr	r3, [r0, #0]
 80034c6:	6013      	str	r3, [r2, #0]
 80034c8:	7905      	ldrb	r5, [r0, #4]
 80034ca:	6804      	ldr	r4, [r0, #0]
 80034cc:	eb04 04c5 	add.w	r4, r4, r5, lsl #3
 80034d0:	42a3      	cmp	r3, r4
 80034d2:	d302      	bcc.n	80034da <pinctrl_lookup_state+0x18>
 80034d4:	f06f 0001 	mvn.w	r0, #1
 80034d8:	bd30      	pop	{r4, r5, pc}
 80034da:	795c      	ldrb	r4, [r3, #5]
 80034dc:	428c      	cmp	r4, r1
 80034de:	d001      	beq.n	80034e4 <pinctrl_lookup_state+0x22>
 80034e0:	3308      	adds	r3, #8
 80034e2:	e7f0      	b.n	80034c6 <pinctrl_lookup_state+0x4>
 80034e4:	2000      	movs	r0, #0
 80034e6:	e7f7      	b.n	80034d8 <pinctrl_lookup_state+0x16>

080034e8 <reset_stm32_status>:
 80034e8:	6843      	ldr	r3, [r0, #4]
 80034ea:	f3c1 104b 	ubfx	r0, r1, #5, #12
 80034ee:	681b      	ldr	r3, [r3, #0]
 80034f0:	f001 011f 	and.w	r1, r1, #31
 80034f4:	58c0      	ldr	r0, [r0, r3]
 80034f6:	2301      	movs	r3, #1
 80034f8:	408b      	lsls	r3, r1
 80034fa:	4203      	tst	r3, r0
 80034fc:	bf14      	ite	ne
 80034fe:	2301      	movne	r3, #1
 8003500:	2300      	moveq	r3, #0
 8003502:	2000      	movs	r0, #0
 8003504:	7013      	strb	r3, [r2, #0]
 8003506:	4770      	bx	lr

08003508 <reset_stm32_line_assert>:
 8003508:	b510      	push	{r4, lr}
 800350a:	6843      	ldr	r3, [r0, #4]
 800350c:	f3c1 104b 	ubfx	r0, r1, #5, #12
 8003510:	681a      	ldr	r2, [r3, #0]
 8003512:	2301      	movs	r3, #1
 8003514:	5884      	ldr	r4, [r0, r2]
 8003516:	f001 011f 	and.w	r1, r1, #31
 800351a:	408b      	lsls	r3, r1
 800351c:	4323      	orrs	r3, r4
 800351e:	5083      	str	r3, [r0, r2]
 8003520:	2000      	movs	r0, #0
 8003522:	bd10      	pop	{r4, pc}

08003524 <reset_stm32_line_deassert>:
 8003524:	2201      	movs	r2, #1
 8003526:	b510      	push	{r4, lr}
 8003528:	6843      	ldr	r3, [r0, #4]
 800352a:	f3c1 144b 	ubfx	r4, r1, #5, #12
 800352e:	6818      	ldr	r0, [r3, #0]
 8003530:	f001 011f 	and.w	r1, r1, #31
 8003534:	5823      	ldr	r3, [r4, r0]
 8003536:	408a      	lsls	r2, r1
 8003538:	ea23 0302 	bic.w	r3, r3, r2
 800353c:	5023      	str	r3, [r4, r0]
 800353e:	2000      	movs	r0, #0
 8003540:	bd10      	pop	{r4, pc}

08003542 <reset_stm32_line_toggle>:
 8003542:	b538      	push	{r3, r4, r5, lr}
 8003544:	4604      	mov	r4, r0
 8003546:	460d      	mov	r5, r1
 8003548:	f7ff ffde 	bl	8003508 <reset_stm32_line_assert>
 800354c:	4629      	mov	r1, r5
 800354e:	4620      	mov	r0, r4
 8003550:	f7ff ffe8 	bl	8003524 <reset_stm32_line_deassert>
 8003554:	2000      	movs	r0, #0
 8003556:	bd38      	pop	{r3, r4, r5, pc}

08003558 <uart_stm32_ll2cfg_databits>:
 8003558:	f5b0 5f80 	cmp.w	r0, #4096	; 0x1000
 800355c:	d007      	beq.n	800356e <uart_stm32_ll2cfg_databits+0x16>
 800355e:	f1b0 5f80 	cmp.w	r0, #268435456	; 0x10000000
 8003562:	d109      	bne.n	8003578 <uart_stm32_ll2cfg_databits+0x20>
 8003564:	2900      	cmp	r1, #0
 8003566:	bf14      	ite	ne
 8003568:	2001      	movne	r0, #1
 800356a:	2002      	moveq	r0, #2
 800356c:	4770      	bx	lr
 800356e:	2900      	cmp	r1, #0
 8003570:	bf14      	ite	ne
 8003572:	2003      	movne	r0, #3
 8003574:	2004      	moveq	r0, #4
 8003576:	4770      	bx	lr
 8003578:	2900      	cmp	r1, #0
 800357a:	bf14      	ite	ne
 800357c:	2002      	movne	r0, #2
 800357e:	2003      	moveq	r0, #3
 8003580:	4770      	bx	lr

08003582 <uart_stm32_err_check>:
 8003582:	6843      	ldr	r3, [r0, #4]
 8003584:	681b      	ldr	r3, [r3, #0]
 8003586:	69d8      	ldr	r0, [r3, #28]
 8003588:	69da      	ldr	r2, [r3, #28]
 800358a:	f3c0 00c0 	ubfx	r0, r0, #3, #1
 800358e:	07d1      	lsls	r1, r2, #31
 8003590:	69da      	ldr	r2, [r3, #28]
 8003592:	bf48      	it	mi
 8003594:	f040 0002 	orrmi.w	r0, r0, #2
 8003598:	0792      	lsls	r2, r2, #30
 800359a:	69da      	ldr	r2, [r3, #28]
 800359c:	bf48      	it	mi
 800359e:	f040 0004 	orrmi.w	r0, r0, #4
 80035a2:	0751      	lsls	r1, r2, #29
 80035a4:	69da      	ldr	r2, [r3, #28]
 80035a6:	bf48      	it	mi
 80035a8:	f040 0020 	orrmi.w	r0, r0, #32
 80035ac:	05d2      	lsls	r2, r2, #23
 80035ae:	bf42      	ittt	mi
 80035b0:	f44f 7280 	movmi.w	r2, #256	; 0x100
 80035b4:	f040 0008 	orrmi.w	r0, r0, #8
 80035b8:	621a      	strmi	r2, [r3, #32]
 80035ba:	07c1      	lsls	r1, r0, #31
 80035bc:	bf44      	itt	mi
 80035be:	2208      	movmi	r2, #8
 80035c0:	621a      	strmi	r2, [r3, #32]
 80035c2:	0782      	lsls	r2, r0, #30
 80035c4:	bf44      	itt	mi
 80035c6:	2201      	movmi	r2, #1
 80035c8:	621a      	strmi	r2, [r3, #32]
 80035ca:	0741      	lsls	r1, r0, #29
 80035cc:	bf44      	itt	mi
 80035ce:	2202      	movmi	r2, #2
 80035d0:	621a      	strmi	r2, [r3, #32]
 80035d2:	0682      	lsls	r2, r0, #26
 80035d4:	bf44      	itt	mi
 80035d6:	2204      	movmi	r2, #4
 80035d8:	621a      	strmi	r2, [r3, #32]
 80035da:	4770      	bx	lr

080035dc <uart_stm32_set_baudrate>:
 80035dc:	b537      	push	{r0, r1, r2, r4, r5, lr}
 80035de:	6902      	ldr	r2, [r0, #16]
 80035e0:	6843      	ldr	r3, [r0, #4]
 80035e2:	6810      	ldr	r0, [r2, #0]
 80035e4:	460c      	mov	r4, r1
 80035e6:	681d      	ldr	r5, [r3, #0]
 80035e8:	68d9      	ldr	r1, [r3, #12]
 80035ea:	6883      	ldr	r3, [r0, #8]
 80035ec:	68db      	ldr	r3, [r3, #12]
 80035ee:	b17b      	cbz	r3, 8003610 <uart_stm32_set_baudrate+0x34>
 80035f0:	aa01      	add	r2, sp, #4
 80035f2:	4798      	blx	r3
 80035f4:	2800      	cmp	r0, #0
 80035f6:	db0b      	blt.n	8003610 <uart_stm32_set_baudrate+0x34>
 80035f8:	682b      	ldr	r3, [r5, #0]
 80035fa:	f423 4300 	bic.w	r3, r3, #32768	; 0x8000
 80035fe:	602b      	str	r3, [r5, #0]
 8003600:	9901      	ldr	r1, [sp, #4]
 8003602:	b12c      	cbz	r4, 8003610 <uart_stm32_set_baudrate+0x34>
 8003604:	eb01 0154 	add.w	r1, r1, r4, lsr #1
 8003608:	fbb1 f1f4 	udiv	r1, r1, r4
 800360c:	b289      	uxth	r1, r1
 800360e:	60e9      	str	r1, [r5, #12]
 8003610:	b003      	add	sp, #12
 8003612:	bd30      	pop	{r4, r5, pc}

08003614 <uart_stm32_poll_out>:
 8003614:	b510      	push	{r4, lr}
 8003616:	6843      	ldr	r3, [r0, #4]
 8003618:	2020      	movs	r0, #32
 800361a:	681b      	ldr	r3, [r3, #0]
 800361c:	69da      	ldr	r2, [r3, #28]
 800361e:	0612      	lsls	r2, r2, #24
 8003620:	d5fc      	bpl.n	800361c <uart_stm32_poll_out+0x8>
 8003622:	f3ef 8211 	mrs	r2, BASEPRI
 8003626:	f380 8812 	msr	BASEPRI_MAX, r0
 800362a:	f3bf 8f6f 	isb	sy
 800362e:	69dc      	ldr	r4, [r3, #28]
 8003630:	0624      	lsls	r4, r4, #24
 8003632:	d404      	bmi.n	800363e <uart_stm32_poll_out+0x2a>
 8003634:	f382 8811 	msr	BASEPRI, r2
 8003638:	f3bf 8f6f 	isb	sy
 800363c:	e7ee      	b.n	800361c <uart_stm32_poll_out+0x8>
 800363e:	6299      	str	r1, [r3, #40]	; 0x28
 8003640:	f382 8811 	msr	BASEPRI, r2
 8003644:	f3bf 8f6f 	isb	sy
 8003648:	bd10      	pop	{r4, pc}

0800364a <uart_stm32_poll_in>:
 800364a:	6843      	ldr	r3, [r0, #4]
 800364c:	681b      	ldr	r3, [r3, #0]
 800364e:	69da      	ldr	r2, [r3, #28]
 8003650:	0710      	lsls	r0, r2, #28
 8003652:	bf44      	itt	mi
 8003654:	2208      	movmi	r2, #8
 8003656:	621a      	strmi	r2, [r3, #32]
 8003658:	69da      	ldr	r2, [r3, #28]
 800365a:	0692      	lsls	r2, r2, #26
 800365c:	bf43      	ittte	mi
 800365e:	6a5b      	ldrmi	r3, [r3, #36]	; 0x24
 8003660:	2000      	movmi	r0, #0
 8003662:	700b      	strbmi	r3, [r1, #0]
 8003664:	f04f 30ff 	movpl.w	r0, #4294967295	; 0xffffffff
 8003668:	4770      	bx	lr

0800366a <uart_stm32_config_get>:
 800366a:	b510      	push	{r4, lr}
 800366c:	6902      	ldr	r2, [r0, #16]
 800366e:	4604      	mov	r4, r0
 8003670:	6852      	ldr	r2, [r2, #4]
 8003672:	460b      	mov	r3, r1
 8003674:	6812      	ldr	r2, [r2, #0]
 8003676:	600a      	str	r2, [r1, #0]
 8003678:	6842      	ldr	r2, [r0, #4]
 800367a:	6812      	ldr	r2, [r2, #0]
 800367c:	6812      	ldr	r2, [r2, #0]
 800367e:	f402 62c0 	and.w	r2, r2, #1536	; 0x600
 8003682:	f5b2 6f80 	cmp.w	r2, #1024	; 0x400
 8003686:	d033      	beq.n	80036f0 <uart_stm32_config_get+0x86>
 8003688:	f5a2 60c0 	sub.w	r0, r2, #1536	; 0x600
 800368c:	4242      	negs	r2, r0
 800368e:	4142      	adcs	r2, r0
 8003690:	711a      	strb	r2, [r3, #4]
 8003692:	6862      	ldr	r2, [r4, #4]
 8003694:	6812      	ldr	r2, [r2, #0]
 8003696:	6852      	ldr	r2, [r2, #4]
 8003698:	f402 5240 	and.w	r2, r2, #12288	; 0x3000
 800369c:	f5b2 5f80 	cmp.w	r2, #4096	; 0x1000
 80036a0:	d028      	beq.n	80036f4 <uart_stm32_config_get+0x8a>
 80036a2:	f5b2 5f40 	cmp.w	r2, #12288	; 0x3000
 80036a6:	d027      	beq.n	80036f8 <uart_stm32_config_get+0x8e>
 80036a8:	2a00      	cmp	r2, #0
 80036aa:	bf0c      	ite	eq
 80036ac:	2201      	moveq	r2, #1
 80036ae:	2203      	movne	r2, #3
 80036b0:	715a      	strb	r2, [r3, #5]
 80036b2:	6862      	ldr	r2, [r4, #4]
 80036b4:	6812      	ldr	r2, [r2, #0]
 80036b6:	6810      	ldr	r0, [r2, #0]
 80036b8:	6811      	ldr	r1, [r2, #0]
 80036ba:	f000 2010 	and.w	r0, r0, #268439552	; 0x10001000
 80036be:	f401 61c0 	and.w	r1, r1, #1536	; 0x600
 80036c2:	f7ff ff49 	bl	8003558 <uart_stm32_ll2cfg_databits>
 80036c6:	7198      	strb	r0, [r3, #6]
 80036c8:	6862      	ldr	r2, [r4, #4]
 80036ca:	2000      	movs	r0, #0
 80036cc:	6812      	ldr	r2, [r2, #0]
 80036ce:	6892      	ldr	r2, [r2, #8]
 80036d0:	f402 7240 	and.w	r2, r2, #768	; 0x300
 80036d4:	f5a2 7140 	sub.w	r1, r2, #768	; 0x300
 80036d8:	424a      	negs	r2, r1
 80036da:	414a      	adcs	r2, r1
 80036dc:	71da      	strb	r2, [r3, #7]
 80036de:	6861      	ldr	r1, [r4, #4]
 80036e0:	6809      	ldr	r1, [r1, #0]
 80036e2:	6889      	ldr	r1, [r1, #8]
 80036e4:	f411 4f80 	tst.w	r1, #16384	; 0x4000
 80036e8:	bf18      	it	ne
 80036ea:	2203      	movne	r2, #3
 80036ec:	71da      	strb	r2, [r3, #7]
 80036ee:	bd10      	pop	{r4, pc}
 80036f0:	2202      	movs	r2, #2
 80036f2:	e7cd      	b.n	8003690 <uart_stm32_config_get+0x26>
 80036f4:	2200      	movs	r2, #0
 80036f6:	e7db      	b.n	80036b0 <uart_stm32_config_get+0x46>
 80036f8:	2202      	movs	r2, #2
 80036fa:	e7d9      	b.n	80036b0 <uart_stm32_config_get+0x46>

080036fc <z_device_state_init>:
 80036fc:	4770      	bx	lr

080036fe <z_impl_device_is_ready>:
 80036fe:	b140      	cbz	r0, 8003712 <z_impl_device_is_ready+0x14>
 8003700:	68c3      	ldr	r3, [r0, #12]
 8003702:	7858      	ldrb	r0, [r3, #1]
 8003704:	f010 0001 	ands.w	r0, r0, #1
 8003708:	bf1e      	ittt	ne
 800370a:	7818      	ldrbne	r0, [r3, #0]
 800370c:	fab0 f080 	clzne	r0, r0
 8003710:	0940      	lsrne	r0, r0, #5
 8003712:	4770      	bx	lr

08003714 <arch_system_halt>:
 8003714:	f3ef 8311 	mrs	r3, BASEPRI
 8003718:	2320      	movs	r3, #32
 800371a:	f383 8812 	msr	BASEPRI_MAX, r3
 800371e:	f3bf 8f6f 	isb	sy
 8003722:	e7fe      	b.n	8003722 <arch_system_halt+0xe>

08003724 <k_sys_fatal_error_handler>:
 8003724:	b508      	push	{r3, lr}
 8003726:	f7ff fff5 	bl	8003714 <arch_system_halt>

0800372a <do_device_init>:
 800372a:	b510      	push	{r4, lr}
 800372c:	e9d0 3400 	ldrd	r3, r4, [r0]
 8003730:	b933      	cbnz	r3, 8003740 <do_device_init+0x16>
 8003732:	2000      	movs	r0, #0
 8003734:	68e2      	ldr	r2, [r4, #12]
 8003736:	7853      	ldrb	r3, [r2, #1]
 8003738:	f043 0301 	orr.w	r3, r3, #1
 800373c:	7053      	strb	r3, [r2, #1]
 800373e:	bd10      	pop	{r4, pc}
 8003740:	4620      	mov	r0, r4
 8003742:	4798      	blx	r3
 8003744:	2800      	cmp	r0, #0
 8003746:	d0f4      	beq.n	8003732 <do_device_init+0x8>
 8003748:	2800      	cmp	r0, #0
 800374a:	bfb8      	it	lt
 800374c:	4240      	neglt	r0, r0
 800374e:	28ff      	cmp	r0, #255	; 0xff
 8003750:	bfa8      	it	ge
 8003752:	20ff      	movge	r0, #255	; 0xff
 8003754:	68e3      	ldr	r3, [r4, #12]
 8003756:	7018      	strb	r0, [r3, #0]
 8003758:	e7ec      	b.n	8003734 <do_device_init+0xa>

0800375a <z_early_memset>:
 800375a:	f000 b8b8 	b.w	80038ce <memset>

0800375e <z_early_memcpy>:
 800375e:	f000 b8a9 	b.w	80038b4 <memcpy>

08003762 <z_init_static>:
 8003762:	4770      	bx	lr

08003764 <idle>:
 8003764:	2420      	movs	r4, #32
 8003766:	b508      	push	{r3, lr}
 8003768:	f3ef 8311 	mrs	r3, BASEPRI
 800376c:	f384 8812 	msr	BASEPRI_MAX, r4
 8003770:	f3bf 8f6f 	isb	sy
 8003774:	f7ff fbc3 	bl	8002efe <arch_cpu_idle>
 8003778:	e7f6      	b.n	8003768 <idle+0x4>

0800377a <z_impl_k_thread_start>:
 800377a:	f7fe bdb1 	b.w	80022e0 <z_sched_start>

0800377e <sys_dlist_remove>:
 800377e:	e9d0 3200 	ldrd	r3, r2, [r0]
 8003782:	6013      	str	r3, [r2, #0]
 8003784:	605a      	str	r2, [r3, #4]
 8003786:	2300      	movs	r3, #0
 8003788:	e9c0 3300 	strd	r3, r3, [r0]
 800378c:	4770      	bx	lr

0800378e <unpend_thread_no_timeout>:
 800378e:	b508      	push	{r3, lr}
 8003790:	f7ff fff5 	bl	800377e <sys_dlist_remove>
 8003794:	7b43      	ldrb	r3, [r0, #13]
 8003796:	f023 0302 	bic.w	r3, r3, #2
 800379a:	7343      	strb	r3, [r0, #13]
 800379c:	2300      	movs	r3, #0
 800379e:	6083      	str	r3, [r0, #8]
 80037a0:	bd08      	pop	{r3, pc}

080037a2 <z_ready_thread>:
 80037a2:	b510      	push	{r4, lr}
 80037a4:	f3ef 8411 	mrs	r4, BASEPRI
 80037a8:	2320      	movs	r3, #32
 80037aa:	f383 8812 	msr	BASEPRI_MAX, r3
 80037ae:	f3bf 8f6f 	isb	sy
 80037b2:	f7fe fc6d 	bl	8002090 <ready_thread>
 80037b6:	f384 8811 	msr	BASEPRI, r4
 80037ba:	f3bf 8f6f 	isb	sy
 80037be:	bd10      	pop	{r4, pc}

080037c0 <z_impl_k_thread_suspend>:
 80037c0:	b510      	push	{r4, lr}
 80037c2:	4604      	mov	r4, r0
 80037c4:	3018      	adds	r0, #24
 80037c6:	f000 f85c 	bl	8003882 <z_abort_timeout>
 80037ca:	f3ef 8111 	mrs	r1, BASEPRI
 80037ce:	2320      	movs	r3, #32
 80037d0:	f383 8812 	msr	BASEPRI_MAX, r3
 80037d4:	f3bf 8f6f 	isb	sy
 80037d8:	7b62      	ldrb	r2, [r4, #13]
 80037da:	f012 0210 	ands.w	r2, r2, #16
 80037de:	d004      	beq.n	80037ea <z_impl_k_thread_suspend+0x2a>
 80037e0:	f381 8811 	msr	BASEPRI, r1
 80037e4:	f3bf 8f6f 	isb	sy
 80037e8:	bd10      	pop	{r4, pc}
 80037ea:	4620      	mov	r0, r4
 80037ec:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
 80037f0:	f7fe bc94 	b.w	800211c <z_thread_halt>

080037f4 <z_sched_wake_thread>:
 80037f4:	b538      	push	{r3, r4, r5, lr}
 80037f6:	4604      	mov	r4, r0
 80037f8:	f3ef 8511 	mrs	r5, BASEPRI
 80037fc:	2320      	movs	r3, #32
 80037fe:	f383 8812 	msr	BASEPRI_MAX, r3
 8003802:	f3bf 8f6f 	isb	sy
 8003806:	7b43      	ldrb	r3, [r0, #13]
 8003808:	f013 0f28 	tst.w	r3, #40	; 0x28
 800380c:	d10b      	bne.n	8003826 <z_sched_wake_thread+0x32>
 800380e:	6883      	ldr	r3, [r0, #8]
 8003810:	b10b      	cbz	r3, 8003816 <z_sched_wake_thread+0x22>
 8003812:	f7ff ffbc 	bl	800378e <unpend_thread_no_timeout>
 8003816:	7b63      	ldrb	r3, [r4, #13]
 8003818:	b951      	cbnz	r1, 8003830 <z_sched_wake_thread+0x3c>
 800381a:	f003 03fb 	and.w	r3, r3, #251	; 0xfb
 800381e:	4620      	mov	r0, r4
 8003820:	7363      	strb	r3, [r4, #13]
 8003822:	f7fe fc35 	bl	8002090 <ready_thread>
 8003826:	f385 8811 	msr	BASEPRI, r5
 800382a:	f3bf 8f6f 	isb	sy
 800382e:	bd38      	pop	{r3, r4, r5, pc}
 8003830:	f003 03eb 	and.w	r3, r3, #235	; 0xeb
 8003834:	e7f3      	b.n	800381e <z_sched_wake_thread+0x2a>

08003836 <z_thread_timeout>:
 8003836:	2101      	movs	r1, #1
 8003838:	3818      	subs	r0, #24
 800383a:	f7ff bfdb 	b.w	80037f4 <z_sched_wake_thread>

0800383e <z_thread_abort>:
 800383e:	f3ef 8111 	mrs	r1, BASEPRI
 8003842:	2220      	movs	r2, #32
 8003844:	f382 8812 	msr	BASEPRI_MAX, r2
 8003848:	f3bf 8f6f 	isb	sy
 800384c:	7b02      	ldrb	r2, [r0, #12]
 800384e:	07d2      	lsls	r2, r2, #31
 8003850:	d50c      	bpl.n	800386c <z_thread_abort+0x2e>
 8003852:	f381 8811 	msr	BASEPRI, r1
 8003856:	f3bf 8f6f 	isb	sy
 800385a:	2300      	movs	r3, #0
 800385c:	f383 8811 	msr	BASEPRI, r3
 8003860:	f3bf 8f6f 	isb	sy
 8003864:	2304      	movs	r3, #4
 8003866:	4618      	mov	r0, r3
 8003868:	df02      	svc	2
 800386a:	4770      	bx	lr
 800386c:	7b43      	ldrb	r3, [r0, #13]
 800386e:	071b      	lsls	r3, r3, #28
 8003870:	d504      	bpl.n	800387c <z_thread_abort+0x3e>
 8003872:	f381 8811 	msr	BASEPRI, r1
 8003876:	f3bf 8f6f 	isb	sy
 800387a:	4770      	bx	lr
 800387c:	2201      	movs	r2, #1
 800387e:	f7fe bc4d 	b.w	800211c <z_thread_halt>

08003882 <z_abort_timeout>:
 8003882:	b510      	push	{r4, lr}
 8003884:	f3ef 8411 	mrs	r4, BASEPRI
 8003888:	2220      	movs	r2, #32
 800388a:	f382 8812 	msr	BASEPRI_MAX, r2
 800388e:	f3bf 8f6f 	isb	sy
 8003892:	6803      	ldr	r3, [r0, #0]
 8003894:	b13b      	cbz	r3, 80038a6 <z_abort_timeout+0x24>
 8003896:	f7fe fefd 	bl	8002694 <remove_timeout>
 800389a:	2000      	movs	r0, #0
 800389c:	f384 8811 	msr	BASEPRI, r4
 80038a0:	f3bf 8f6f 	isb	sy
 80038a4:	bd10      	pop	{r4, pc}
 80038a6:	f06f 0015 	mvn.w	r0, #21
 80038aa:	e7f7      	b.n	800389c <z_abort_timeout+0x1a>

080038ac <sys_clock_tick_get_32>:
 80038ac:	b508      	push	{r3, lr}
 80038ae:	f7ff f80f 	bl	80028d0 <sys_clock_tick_get>
 80038b2:	bd08      	pop	{r3, pc}

080038b4 <memcpy>:
 80038b4:	440a      	add	r2, r1
 80038b6:	1e43      	subs	r3, r0, #1
 80038b8:	4291      	cmp	r1, r2
 80038ba:	d100      	bne.n	80038be <memcpy+0xa>
 80038bc:	4770      	bx	lr
 80038be:	b510      	push	{r4, lr}
 80038c0:	f811 4b01 	ldrb.w	r4, [r1], #1
 80038c4:	4291      	cmp	r1, r2
 80038c6:	f803 4f01 	strb.w	r4, [r3, #1]!
 80038ca:	d1f9      	bne.n	80038c0 <memcpy+0xc>
 80038cc:	bd10      	pop	{r4, pc}

080038ce <memset>:
 80038ce:	4402      	add	r2, r0
 80038d0:	4603      	mov	r3, r0
 80038d2:	4293      	cmp	r3, r2
 80038d4:	d100      	bne.n	80038d8 <memset+0xa>
 80038d6:	4770      	bx	lr
 80038d8:	f803 1b01 	strb.w	r1, [r3], #1
 80038dc:	e7f9      	b.n	80038d2 <memset+0x4>

080038de <strnlen>:
 80038de:	4602      	mov	r2, r0
 80038e0:	4401      	add	r1, r0
 80038e2:	b510      	push	{r4, lr}
 80038e4:	428a      	cmp	r2, r1
 80038e6:	4613      	mov	r3, r2
 80038e8:	d003      	beq.n	80038f2 <strnlen+0x14>
 80038ea:	781c      	ldrb	r4, [r3, #0]
 80038ec:	3201      	adds	r2, #1
 80038ee:	2c00      	cmp	r4, #0
 80038f0:	d1f8      	bne.n	80038e4 <strnlen+0x6>
 80038f2:	1a18      	subs	r0, r3, r0
 80038f4:	bd10      	pop	{r4, pc}

080038f6 <__ultoa_invert>:
 80038f6:	b5f0      	push	{r4, r5, r6, r7, lr}
 80038f8:	f1c3 0737 	rsb	r7, r3, #55	; 0x37
 80038fc:	4604      	mov	r4, r0
 80038fe:	f003 031f 	and.w	r3, r3, #31
 8003902:	4610      	mov	r0, r2
 8003904:	b2ff      	uxtb	r7, r7
 8003906:	2b08      	cmp	r3, #8
 8003908:	b2e6      	uxtb	r6, r4
 800390a:	d032      	beq.n	8003972 <__ultoa_invert+0x7c>
 800390c:	2b10      	cmp	r3, #16
 800390e:	d03d      	beq.n	800398c <__ultoa_invert+0x96>
 8003910:	0865      	lsrs	r5, r4, #1
 8003912:	08a4      	lsrs	r4, r4, #2
 8003914:	ea45 75c1 	orr.w	r5, r5, r1, lsl #31
 8003918:	ea44 7481 	orr.w	r4, r4, r1, lsl #30
 800391c:	088a      	lsrs	r2, r1, #2
 800391e:	192d      	adds	r5, r5, r4
 8003920:	eb42 0251 	adc.w	r2, r2, r1, lsr #1
 8003924:	0929      	lsrs	r1, r5, #4
 8003926:	ea41 7102 	orr.w	r1, r1, r2, lsl #28
 800392a:	186d      	adds	r5, r5, r1
 800392c:	eb42 1212 	adc.w	r2, r2, r2, lsr #4
 8003930:	0a29      	lsrs	r1, r5, #8
 8003932:	ea41 6102 	orr.w	r1, r1, r2, lsl #24
 8003936:	186d      	adds	r5, r5, r1
 8003938:	eb42 2212 	adc.w	r2, r2, r2, lsr #8
 800393c:	0c29      	lsrs	r1, r5, #16
 800393e:	ea41 4102 	orr.w	r1, r1, r2, lsl #16
 8003942:	186d      	adds	r5, r5, r1
 8003944:	eb42 4212 	adc.w	r2, r2, r2, lsr #16
 8003948:	18ad      	adds	r5, r5, r2
 800394a:	f142 0200 	adc.w	r2, r2, #0
 800394e:	08ec      	lsrs	r4, r5, #3
 8003950:	ea44 7442 	orr.w	r4, r4, r2, lsl #29
 8003954:	08d1      	lsrs	r1, r2, #3
 8003956:	eb04 0284 	add.w	r2, r4, r4, lsl #2
 800395a:	eba6 0542 	sub.w	r5, r6, r2, lsl #1
 800395e:	b2ed      	uxtb	r5, r5
 8003960:	2d09      	cmp	r5, #9
 8003962:	d90c      	bls.n	800397e <__ultoa_invert+0x88>
 8003964:	3401      	adds	r4, #1
 8003966:	f1a5 050a 	sub.w	r5, r5, #10
 800396a:	f141 0100 	adc.w	r1, r1, #0
 800396e:	b2ed      	uxtb	r5, r5
 8003970:	e012      	b.n	8003998 <__ultoa_invert+0xa2>
 8003972:	08e4      	lsrs	r4, r4, #3
 8003974:	f006 0507 	and.w	r5, r6, #7
 8003978:	ea44 7441 	orr.w	r4, r4, r1, lsl #29
 800397c:	08c9      	lsrs	r1, r1, #3
 800397e:	3530      	adds	r5, #48	; 0x30
 8003980:	ea54 0201 	orrs.w	r2, r4, r1
 8003984:	f800 5b01 	strb.w	r5, [r0], #1
 8003988:	d1bd      	bne.n	8003906 <__ultoa_invert+0x10>
 800398a:	bdf0      	pop	{r4, r5, r6, r7, pc}
 800398c:	0924      	lsrs	r4, r4, #4
 800398e:	f006 050f 	and.w	r5, r6, #15
 8003992:	ea44 7401 	orr.w	r4, r4, r1, lsl #28
 8003996:	0909      	lsrs	r1, r1, #4
 8003998:	2d09      	cmp	r5, #9
 800399a:	bf84      	itt	hi
 800399c:	19ed      	addhi	r5, r5, r7
 800399e:	b2ed      	uxtbhi	r5, r5
 80039a0:	e7ed      	b.n	800397e <__ultoa_invert+0x88>
	...

080039a4 <__aeabi_read_tp>:
 80039a4:	4801      	ldr	r0, [pc, #4]	; (80039ac <__aeabi_read_tp+0x8>)
 80039a6:	6800      	ldr	r0, [r0, #0]
 80039a8:	4770      	bx	lr
 80039aa:	0000      	.short	0x0000
 80039ac:	20000228 	.word	0x20000228
