
zephyr.elf:     file format elf32-littlearm


Disassembly of section rom_start:

10000000 <__Vectors>:
10000000:	98 10 00 30 c1 08 00 10 01 05 00 10 ad 08 00 10     ...0............
10000010:	ad 08 00 10 ad 08 00 10 ad 08 00 10 ad 08 00 10     ................
	...
1000002c:	cd 09 00 10 ad 08 00 10 00 00 00 00 8d 09 00 10     ................
1000003c:	c5 14 00 10                                         ....

10000040 <_irq_vector_table>:
10000040:	21 0b 00 10 21 0b 00 10 21 0b 00 10 21 0b 00 10     !...!...!...!...
10000050:	21 0b 00 10 21 0b 00 10 21 0b 00 10 21 0b 00 10     !...!...!...!...
10000060:	21 0b 00 10 21 0b 00 10 21 0b 00 10 21 0b 00 10     !...!...!...!...
10000070:	21 0b 00 10 21 0b 00 10 21 0b 00 10 21 0b 00 10     !...!...!...!...
10000080:	21 0b 00 10 21 0b 00 10 21 0b 00 10 21 0b 00 10     !...!...!...!...
10000090:	21 0b 00 10 21 0b 00 10 21 0b 00 10 21 0b 00 10     !...!...!...!...
100000a0:	21 0b 00 10 21 0b 00 10 21 0b 00 10 21 0b 00 10     !...!...!...!...
100000b0:	21 0b 00 10 21 0b 00 10 21 0b 00 10 21 0b 00 10     !...!...!...!...
100000c0:	21 0b 00 10 21 0b 00 10 21 0b 00 10 21 0b 00 10     !...!...!...!...
100000d0:	21 0b 00 10 21 0b 00 10 21 0b 00 10 21 0b 00 10     !...!...!...!...
100000e0:	21 0b 00 10 21 0b 00 10 21 0b 00 10 21 0b 00 10     !...!...!...!...
100000f0:	21 0b 00 10 21 0b 00 10 21 0b 00 10 21 0b 00 10     !...!...!...!...
10000100:	21 0b 00 10 21 0b 00 10 21 0b 00 10 21 0b 00 10     !...!...!...!...
10000110:	21 0b 00 10 21 0b 00 10 21 0b 00 10 21 0b 00 10     !...!...!...!...
10000120:	21 0b 00 10 21 0b 00 10 21 0b 00 10 21 0b 00 10     !...!...!...!...

Disassembly of section text:

10000130 <__aeabi_uldivmod>:
10000130:	b953      	cbnz	r3, 10000148 <__aeabi_uldivmod+0x18>
10000132:	b94a      	cbnz	r2, 10000148 <__aeabi_uldivmod+0x18>
10000134:	2900      	cmp	r1, #0
10000136:	bf08      	it	eq
10000138:	2800      	cmpeq	r0, #0
1000013a:	bf1c      	itt	ne
1000013c:	f04f 31ff 	movne.w	r1, #4294967295	; 0xffffffff
10000140:	f04f 30ff 	movne.w	r0, #4294967295	; 0xffffffff
10000144:	f000 b80c 	b.w	10000160 <__aeabi_idiv0>
10000148:	f1ad 0c08 	sub.w	ip, sp, #8
1000014c:	e96d ce04 	strd	ip, lr, [sp, #-16]!
10000150:	f000 f808 	bl	10000164 <__udivmoddi4>
10000154:	f8dd e004 	ldr.w	lr, [sp, #4]
10000158:	e9dd 2302 	ldrd	r2, r3, [sp, #8]
1000015c:	b004      	add	sp, #16
1000015e:	4770      	bx	lr

10000160 <__aeabi_idiv0>:
10000160:	4770      	bx	lr
10000162:	bf00      	nop

10000164 <__udivmoddi4>:
10000164:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
10000168:	4686      	mov	lr, r0
1000016a:	468c      	mov	ip, r1
1000016c:	4608      	mov	r0, r1
1000016e:	9e08      	ldr	r6, [sp, #32]
10000170:	4615      	mov	r5, r2
10000172:	4674      	mov	r4, lr
10000174:	4619      	mov	r1, r3
10000176:	2b00      	cmp	r3, #0
10000178:	f040 80c1 	bne.w	100002fe <__udivmoddi4+0x19a>
1000017c:	4285      	cmp	r5, r0
1000017e:	fab2 f282 	clz	r2, r2
10000182:	d945      	bls.n	10000210 <__udivmoddi4+0xac>
10000184:	b14a      	cbz	r2, 1000019a <__udivmoddi4+0x36>
10000186:	f1c2 0320 	rsb	r3, r2, #32
1000018a:	fa00 fc02 	lsl.w	ip, r0, r2
1000018e:	4095      	lsls	r5, r2
10000190:	4094      	lsls	r4, r2
10000192:	fa2e f303 	lsr.w	r3, lr, r3
10000196:	ea43 0c0c 	orr.w	ip, r3, ip
1000019a:	ea4f 4e15 	mov.w	lr, r5, lsr #16
1000019e:	b2a8      	uxth	r0, r5
100001a0:	0c23      	lsrs	r3, r4, #16
100001a2:	fbbc f8fe 	udiv	r8, ip, lr
100001a6:	fb0e cc18 	mls	ip, lr, r8, ip
100001aa:	fb08 f900 	mul.w	r9, r8, r0
100001ae:	ea43 430c 	orr.w	r3, r3, ip, lsl #16
100001b2:	4599      	cmp	r9, r3
100001b4:	d928      	bls.n	10000208 <__udivmoddi4+0xa4>
100001b6:	18eb      	adds	r3, r5, r3
100001b8:	f108 37ff 	add.w	r7, r8, #4294967295	; 0xffffffff
100001bc:	d204      	bcs.n	100001c8 <__udivmoddi4+0x64>
100001be:	4599      	cmp	r9, r3
100001c0:	d902      	bls.n	100001c8 <__udivmoddi4+0x64>
100001c2:	f1a8 0702 	sub.w	r7, r8, #2
100001c6:	442b      	add	r3, r5
100001c8:	eba3 0309 	sub.w	r3, r3, r9
100001cc:	b2a4      	uxth	r4, r4
100001ce:	fbb3 fcfe 	udiv	ip, r3, lr
100001d2:	fb0e 331c 	mls	r3, lr, ip, r3
100001d6:	fb0c f000 	mul.w	r0, ip, r0
100001da:	ea44 4403 	orr.w	r4, r4, r3, lsl #16
100001de:	42a0      	cmp	r0, r4
100001e0:	d914      	bls.n	1000020c <__udivmoddi4+0xa8>
100001e2:	192c      	adds	r4, r5, r4
100001e4:	f10c 33ff 	add.w	r3, ip, #4294967295	; 0xffffffff
100001e8:	d204      	bcs.n	100001f4 <__udivmoddi4+0x90>
100001ea:	42a0      	cmp	r0, r4
100001ec:	d902      	bls.n	100001f4 <__udivmoddi4+0x90>
100001ee:	f1ac 0302 	sub.w	r3, ip, #2
100001f2:	442c      	add	r4, r5
100001f4:	1a24      	subs	r4, r4, r0
100001f6:	ea43 4007 	orr.w	r0, r3, r7, lsl #16
100001fa:	b11e      	cbz	r6, 10000204 <__udivmoddi4+0xa0>
100001fc:	40d4      	lsrs	r4, r2
100001fe:	2300      	movs	r3, #0
10000200:	6034      	str	r4, [r6, #0]
10000202:	6073      	str	r3, [r6, #4]
10000204:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
10000208:	4647      	mov	r7, r8
1000020a:	e7dd      	b.n	100001c8 <__udivmoddi4+0x64>
1000020c:	4663      	mov	r3, ip
1000020e:	e7f1      	b.n	100001f4 <__udivmoddi4+0x90>
10000210:	bb92      	cbnz	r2, 10000278 <__udivmoddi4+0x114>
10000212:	1b43      	subs	r3, r0, r5
10000214:	2101      	movs	r1, #1
10000216:	ea4f 4e15 	mov.w	lr, r5, lsr #16
1000021a:	b2af      	uxth	r7, r5
1000021c:	0c20      	lsrs	r0, r4, #16
1000021e:	fbb3 fcfe 	udiv	ip, r3, lr
10000222:	fb0e 331c 	mls	r3, lr, ip, r3
10000226:	fb0c f807 	mul.w	r8, ip, r7
1000022a:	ea40 4303 	orr.w	r3, r0, r3, lsl #16
1000022e:	4598      	cmp	r8, r3
10000230:	d961      	bls.n	100002f6 <__udivmoddi4+0x192>
10000232:	18eb      	adds	r3, r5, r3
10000234:	f10c 30ff 	add.w	r0, ip, #4294967295	; 0xffffffff
10000238:	d204      	bcs.n	10000244 <__udivmoddi4+0xe0>
1000023a:	4598      	cmp	r8, r3
1000023c:	d902      	bls.n	10000244 <__udivmoddi4+0xe0>
1000023e:	f1ac 0002 	sub.w	r0, ip, #2
10000242:	442b      	add	r3, r5
10000244:	eba3 0308 	sub.w	r3, r3, r8
10000248:	b2a4      	uxth	r4, r4
1000024a:	fbb3 fcfe 	udiv	ip, r3, lr
1000024e:	fb0e 331c 	mls	r3, lr, ip, r3
10000252:	fb0c f707 	mul.w	r7, ip, r7
10000256:	ea44 4403 	orr.w	r4, r4, r3, lsl #16
1000025a:	42a7      	cmp	r7, r4
1000025c:	d94d      	bls.n	100002fa <__udivmoddi4+0x196>
1000025e:	192c      	adds	r4, r5, r4
10000260:	f10c 33ff 	add.w	r3, ip, #4294967295	; 0xffffffff
10000264:	d204      	bcs.n	10000270 <__udivmoddi4+0x10c>
10000266:	42a7      	cmp	r7, r4
10000268:	d902      	bls.n	10000270 <__udivmoddi4+0x10c>
1000026a:	f1ac 0302 	sub.w	r3, ip, #2
1000026e:	442c      	add	r4, r5
10000270:	1be4      	subs	r4, r4, r7
10000272:	ea43 4000 	orr.w	r0, r3, r0, lsl #16
10000276:	e7c0      	b.n	100001fa <__udivmoddi4+0x96>
10000278:	f1c2 0320 	rsb	r3, r2, #32
1000027c:	4095      	lsls	r5, r2
1000027e:	4094      	lsls	r4, r2
10000280:	fa20 f103 	lsr.w	r1, r0, r3
10000284:	fa2e f303 	lsr.w	r3, lr, r3
10000288:	ea4f 4e15 	mov.w	lr, r5, lsr #16
1000028c:	4090      	lsls	r0, r2
1000028e:	b2af      	uxth	r7, r5
10000290:	4303      	orrs	r3, r0
10000292:	fbb1 fcfe 	udiv	ip, r1, lr
10000296:	fb0e 101c 	mls	r0, lr, ip, r1
1000029a:	0c19      	lsrs	r1, r3, #16
1000029c:	fb0c f807 	mul.w	r8, ip, r7
100002a0:	ea41 4100 	orr.w	r1, r1, r0, lsl #16
100002a4:	4588      	cmp	r8, r1
100002a6:	d922      	bls.n	100002ee <__udivmoddi4+0x18a>
100002a8:	1869      	adds	r1, r5, r1
100002aa:	f10c 30ff 	add.w	r0, ip, #4294967295	; 0xffffffff
100002ae:	d204      	bcs.n	100002ba <__udivmoddi4+0x156>
100002b0:	4588      	cmp	r8, r1
100002b2:	d902      	bls.n	100002ba <__udivmoddi4+0x156>
100002b4:	f1ac 0002 	sub.w	r0, ip, #2
100002b8:	4429      	add	r1, r5
100002ba:	eba1 0108 	sub.w	r1, r1, r8
100002be:	b29b      	uxth	r3, r3
100002c0:	fbb1 fcfe 	udiv	ip, r1, lr
100002c4:	fb0e 111c 	mls	r1, lr, ip, r1
100002c8:	fb0c f707 	mul.w	r7, ip, r7
100002cc:	ea43 4301 	orr.w	r3, r3, r1, lsl #16
100002d0:	429f      	cmp	r7, r3
100002d2:	d90e      	bls.n	100002f2 <__udivmoddi4+0x18e>
100002d4:	18eb      	adds	r3, r5, r3
100002d6:	f10c 31ff 	add.w	r1, ip, #4294967295	; 0xffffffff
100002da:	d204      	bcs.n	100002e6 <__udivmoddi4+0x182>
100002dc:	429f      	cmp	r7, r3
100002de:	d902      	bls.n	100002e6 <__udivmoddi4+0x182>
100002e0:	f1ac 0102 	sub.w	r1, ip, #2
100002e4:	442b      	add	r3, r5
100002e6:	1bdb      	subs	r3, r3, r7
100002e8:	ea41 4100 	orr.w	r1, r1, r0, lsl #16
100002ec:	e793      	b.n	10000216 <__udivmoddi4+0xb2>
100002ee:	4660      	mov	r0, ip
100002f0:	e7e3      	b.n	100002ba <__udivmoddi4+0x156>
100002f2:	4661      	mov	r1, ip
100002f4:	e7f7      	b.n	100002e6 <__udivmoddi4+0x182>
100002f6:	4660      	mov	r0, ip
100002f8:	e7a4      	b.n	10000244 <__udivmoddi4+0xe0>
100002fa:	4663      	mov	r3, ip
100002fc:	e7b8      	b.n	10000270 <__udivmoddi4+0x10c>
100002fe:	4283      	cmp	r3, r0
10000300:	d906      	bls.n	10000310 <__udivmoddi4+0x1ac>
10000302:	b916      	cbnz	r6, 1000030a <__udivmoddi4+0x1a6>
10000304:	2100      	movs	r1, #0
10000306:	4608      	mov	r0, r1
10000308:	e77c      	b.n	10000204 <__udivmoddi4+0xa0>
1000030a:	e9c6 e000 	strd	lr, r0, [r6]
1000030e:	e7f9      	b.n	10000304 <__udivmoddi4+0x1a0>
10000310:	fab3 f783 	clz	r7, r3
10000314:	b98f      	cbnz	r7, 1000033a <__udivmoddi4+0x1d6>
10000316:	4283      	cmp	r3, r0
10000318:	d301      	bcc.n	1000031e <__udivmoddi4+0x1ba>
1000031a:	4572      	cmp	r2, lr
1000031c:	d808      	bhi.n	10000330 <__udivmoddi4+0x1cc>
1000031e:	ebbe 0402 	subs.w	r4, lr, r2
10000322:	eb60 0303 	sbc.w	r3, r0, r3
10000326:	2001      	movs	r0, #1
10000328:	469c      	mov	ip, r3
1000032a:	b91e      	cbnz	r6, 10000334 <__udivmoddi4+0x1d0>
1000032c:	2100      	movs	r1, #0
1000032e:	e769      	b.n	10000204 <__udivmoddi4+0xa0>
10000330:	4638      	mov	r0, r7
10000332:	e7fa      	b.n	1000032a <__udivmoddi4+0x1c6>
10000334:	e9c6 4c00 	strd	r4, ip, [r6]
10000338:	e7f8      	b.n	1000032c <__udivmoddi4+0x1c8>
1000033a:	f1c7 0c20 	rsb	ip, r7, #32
1000033e:	40bb      	lsls	r3, r7
10000340:	fa0e f507 	lsl.w	r5, lr, r7
10000344:	fa22 f40c 	lsr.w	r4, r2, ip
10000348:	fa2e f10c 	lsr.w	r1, lr, ip
1000034c:	40ba      	lsls	r2, r7
1000034e:	431c      	orrs	r4, r3
10000350:	fa20 f30c 	lsr.w	r3, r0, ip
10000354:	40b8      	lsls	r0, r7
10000356:	ea4f 4914 	mov.w	r9, r4, lsr #16
1000035a:	4301      	orrs	r1, r0
1000035c:	fa1f fe84 	uxth.w	lr, r4
10000360:	fbb3 f8f9 	udiv	r8, r3, r9
10000364:	fb09 3018 	mls	r0, r9, r8, r3
10000368:	0c0b      	lsrs	r3, r1, #16
1000036a:	fb08 fa0e 	mul.w	sl, r8, lr
1000036e:	ea43 4300 	orr.w	r3, r3, r0, lsl #16
10000372:	459a      	cmp	sl, r3
10000374:	d940      	bls.n	100003f8 <__udivmoddi4+0x294>
10000376:	18e3      	adds	r3, r4, r3
10000378:	f108 30ff 	add.w	r0, r8, #4294967295	; 0xffffffff
1000037c:	d204      	bcs.n	10000388 <__udivmoddi4+0x224>
1000037e:	459a      	cmp	sl, r3
10000380:	d902      	bls.n	10000388 <__udivmoddi4+0x224>
10000382:	f1a8 0002 	sub.w	r0, r8, #2
10000386:	4423      	add	r3, r4
10000388:	eba3 030a 	sub.w	r3, r3, sl
1000038c:	b289      	uxth	r1, r1
1000038e:	fbb3 f8f9 	udiv	r8, r3, r9
10000392:	fb09 3318 	mls	r3, r9, r8, r3
10000396:	fb08 fe0e 	mul.w	lr, r8, lr
1000039a:	ea41 4103 	orr.w	r1, r1, r3, lsl #16
1000039e:	458e      	cmp	lr, r1
100003a0:	d92c      	bls.n	100003fc <__udivmoddi4+0x298>
100003a2:	1861      	adds	r1, r4, r1
100003a4:	f108 33ff 	add.w	r3, r8, #4294967295	; 0xffffffff
100003a8:	d204      	bcs.n	100003b4 <__udivmoddi4+0x250>
100003aa:	458e      	cmp	lr, r1
100003ac:	d902      	bls.n	100003b4 <__udivmoddi4+0x250>
100003ae:	f1a8 0302 	sub.w	r3, r8, #2
100003b2:	4421      	add	r1, r4
100003b4:	ea43 4000 	orr.w	r0, r3, r0, lsl #16
100003b8:	eba1 010e 	sub.w	r1, r1, lr
100003bc:	fba0 9802 	umull	r9, r8, r0, r2
100003c0:	4541      	cmp	r1, r8
100003c2:	46ce      	mov	lr, r9
100003c4:	4643      	mov	r3, r8
100003c6:	d302      	bcc.n	100003ce <__udivmoddi4+0x26a>
100003c8:	d106      	bne.n	100003d8 <__udivmoddi4+0x274>
100003ca:	454d      	cmp	r5, r9
100003cc:	d204      	bcs.n	100003d8 <__udivmoddi4+0x274>
100003ce:	3801      	subs	r0, #1
100003d0:	ebb9 0e02 	subs.w	lr, r9, r2
100003d4:	eb68 0304 	sbc.w	r3, r8, r4
100003d8:	2e00      	cmp	r6, #0
100003da:	d0a7      	beq.n	1000032c <__udivmoddi4+0x1c8>
100003dc:	ebb5 020e 	subs.w	r2, r5, lr
100003e0:	eb61 0103 	sbc.w	r1, r1, r3
100003e4:	fa01 fc0c 	lsl.w	ip, r1, ip
100003e8:	fa22 f307 	lsr.w	r3, r2, r7
100003ec:	40f9      	lsrs	r1, r7
100003ee:	ea4c 0303 	orr.w	r3, ip, r3
100003f2:	e9c6 3100 	strd	r3, r1, [r6]
100003f6:	e799      	b.n	1000032c <__udivmoddi4+0x1c8>
100003f8:	4640      	mov	r0, r8
100003fa:	e7c5      	b.n	10000388 <__udivmoddi4+0x224>
100003fc:	4643      	mov	r3, r8
100003fe:	e7d9      	b.n	100003b4 <__udivmoddi4+0x250>

10000400 <auxiliary_function>:
10000400:	4a04      	ldr	r2, [pc, #16]	; (10000414 <auxiliary_function+0x14>)
10000402:	e9d2 3100 	ldrd	r3, r1, [r2]
10000406:	3301      	adds	r3, #1
10000408:	f141 0100 	adc.w	r1, r1, #0
1000040c:	e9c2 3100 	strd	r3, r1, [r2]
10000410:	4770      	bx	lr
10000412:	bf00      	nop
10000414:	30000040 	.word	0x30000040

10000418 <main>:
10000418:	b570      	push	{r4, r5, r6, lr}
1000041a:	4c15      	ldr	r4, [pc, #84]	; (10000470 <main+0x58>)
1000041c:	4620      	mov	r0, r4
1000041e:	f003 fb8a 	bl	10003b36 <z_impl_device_is_ready>
10000422:	b318      	cbz	r0, 1000046c <main+0x54>
10000424:	f241 3088 	movw	r0, #5000	; 0x1388
10000428:	f002 fe51 	bl	100030ce <k_msleep.isra.0>
1000042c:	f7ff ffe8 	bl	10000400 <auxiliary_function>
10000430:	6922      	ldr	r2, [r4, #16]
10000432:	68a6      	ldr	r6, [r4, #8]
10000434:	6813      	ldr	r3, [r2, #0]
10000436:	2106      	movs	r1, #6
10000438:	f043 0340 	orr.w	r3, r3, #64	; 0x40
1000043c:	6013      	str	r3, [r2, #0]
1000043e:	4620      	mov	r0, r4
10000440:	6833      	ldr	r3, [r6, #0]
10000442:	4a0c      	ldr	r2, [pc, #48]	; (10000474 <main+0x5c>)
10000444:	4798      	blx	r3
10000446:	2800      	cmp	r0, #0
10000448:	db10      	blt.n	1000046c <main+0x54>
1000044a:	f7ff ffd9 	bl	10000400 <auxiliary_function>
1000044e:	250a      	movs	r5, #10
10000450:	2140      	movs	r1, #64	; 0x40
10000452:	4620      	mov	r0, r4
10000454:	6973      	ldr	r3, [r6, #20]
10000456:	4798      	blx	r3
10000458:	2800      	cmp	r0, #0
1000045a:	db07      	blt.n	1000046c <main+0x54>
1000045c:	f44f 707a 	mov.w	r0, #1000	; 0x3e8
10000460:	f002 fe35 	bl	100030ce <k_msleep.isra.0>
10000464:	3d01      	subs	r5, #1
10000466:	d1f3      	bne.n	10000450 <main+0x38>
10000468:	f7ff ffca 	bl	10000400 <auxiliary_function>
1000046c:	2000      	movs	r0, #0
1000046e:	bd70      	pop	{r4, r5, r6, pc}
10000470:	10003e70 	.word	0x10003e70
10000474:	00060001 	.word	0x00060001

10000478 <char_out>:
10000478:	4b01      	ldr	r3, [pc, #4]	; (10000480 <char_out+0x8>)
1000047a:	681b      	ldr	r3, [r3, #0]
1000047c:	4718      	bx	r3
1000047e:	bf00      	nop
10000480:	30000000 	.word	0x30000000

10000484 <__printk_hook_install>:
10000484:	4b01      	ldr	r3, [pc, #4]	; (1000048c <__printk_hook_install+0x8>)
10000486:	6018      	str	r0, [r3, #0]
10000488:	4770      	bx	lr
1000048a:	bf00      	nop
1000048c:	30000000 	.word	0x30000000

10000490 <vprintk>:
10000490:	b530      	push	{r4, r5, lr}
10000492:	b085      	sub	sp, #20
10000494:	4604      	mov	r4, r0
10000496:	460d      	mov	r5, r1
10000498:	2210      	movs	r2, #16
1000049a:	2100      	movs	r1, #0
1000049c:	4668      	mov	r0, sp
1000049e:	f003 fc32 	bl	10003d06 <memset>
100004a2:	2302      	movs	r3, #2
100004a4:	f88d 3002 	strb.w	r3, [sp, #2]
100004a8:	4b04      	ldr	r3, [pc, #16]	; (100004bc <vprintk+0x2c>)
100004aa:	462a      	mov	r2, r5
100004ac:	4621      	mov	r1, r4
100004ae:	4668      	mov	r0, sp
100004b0:	9301      	str	r3, [sp, #4]
100004b2:	f002 fbb1 	bl	10002c18 <__l_vfprintf>
100004b6:	b005      	add	sp, #20
100004b8:	bd30      	pop	{r4, r5, pc}
100004ba:	bf00      	nop
100004bc:	10000479 	.word	0x10000479

100004c0 <z_thread_entry>:
100004c0:	b580      	push	{r7, lr}
100004c2:	4605      	mov	r5, r0
100004c4:	460e      	mov	r6, r1
100004c6:	4617      	mov	r7, r2
100004c8:	4698      	mov	r8, r3
100004ca:	f002 f9b9 	bl	10002840 <z_impl_k_sched_current_thread_query>
100004ce:	4603      	mov	r3, r0
100004d0:	f003 fc84 	bl	10003ddc <__aeabi_read_tp>
100004d4:	4604      	mov	r4, r0
100004d6:	f8df 9018 	ldr.w	r9, [pc, #24]	; 100004f0 <z_thread_entry+0x30>
100004da:	4642      	mov	r2, r8
100004dc:	f849 3000 	str.w	r3, [r9, r0]
100004e0:	4639      	mov	r1, r7
100004e2:	4630      	mov	r0, r6
100004e4:	47a8      	blx	r5
100004e6:	f854 0009 	ldr.w	r0, [r4, r9]
100004ea:	f000 fa01 	bl	100008f0 <z_impl_k_thread_abort>
100004ee:	bf00      	nop
100004f0:	00000008 	.word	0x00000008

100004f4 <mem_attr_get_regions>:
100004f4:	4b01      	ldr	r3, [pc, #4]	; (100004fc <mem_attr_get_regions+0x8>)
100004f6:	6003      	str	r3, [r0, #0]
100004f8:	2001      	movs	r0, #1
100004fa:	4770      	bx	lr
100004fc:	1000408c 	.word	0x1000408c

10000500 <z_arm_nmi>:
10000500:	b508      	push	{r3, lr}
10000502:	4b03      	ldr	r3, [pc, #12]	; (10000510 <z_arm_nmi+0x10>)
10000504:	681b      	ldr	r3, [r3, #0]
10000506:	4798      	blx	r3
10000508:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
1000050c:	f000 b826 	b.w	1000055c <z_arm_exc_exit>
10000510:	30000004 	.word	0x30000004

10000514 <z_SysNmiOnReset>:
10000514:	bf30      	wfi
10000516:	f7ff bffd 	b.w	10000514 <z_SysNmiOnReset>
1000051a:	bf00      	nop

1000051c <arch_tls_stack_setup>:
1000051c:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
10000520:	4605      	mov	r5, r0
10000522:	4e0b      	ldr	r6, [pc, #44]	; (10000550 <arch_tls_stack_setup+0x34>)
10000524:	f8df 802c 	ldr.w	r8, [pc, #44]	; 10000554 <arch_tls_stack_setup+0x38>
10000528:	4632      	mov	r2, r6
1000052a:	eb06 0708 	add.w	r7, r6, r8
1000052e:	1bcc      	subs	r4, r1, r7
10000530:	4620      	mov	r0, r4
10000532:	4909      	ldr	r1, [pc, #36]	; (10000558 <arch_tls_stack_setup+0x3c>)
10000534:	f003 fbda 	bl	10003cec <memcpy>
10000538:	19a0      	adds	r0, r4, r6
1000053a:	4642      	mov	r2, r8
1000053c:	2100      	movs	r1, #0
1000053e:	3c08      	subs	r4, #8
10000540:	f003 fbe1 	bl	10003d06 <memset>
10000544:	672c      	str	r4, [r5, #112]	; 0x70
10000546:	f107 0008 	add.w	r0, r7, #8
1000054a:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
1000054e:	bf00      	nop
10000550:	00000000 	.word	0x00000000
10000554:	00000004 	.word	0x00000004
10000558:	1000408c 	.word	0x1000408c

1000055c <z_arm_exc_exit>:
1000055c:	4a07      	ldr	r2, [pc, #28]	; (1000057c <z_arm_exc_exit+0x20>)
1000055e:	6893      	ldr	r3, [r2, #8]
10000560:	f993 100e 	ldrsb.w	r1, [r3, #14]
10000564:	2900      	cmp	r1, #0
10000566:	db07      	blt.n	10000578 <z_arm_exc_exit+0x1c>
10000568:	6952      	ldr	r2, [r2, #20]
1000056a:	4293      	cmp	r3, r2
1000056c:	bf1f      	itttt	ne
1000056e:	4a04      	ldrne	r2, [pc, #16]	; (10000580 <z_arm_exc_exit+0x24>)
10000570:	6853      	ldrne	r3, [r2, #4]
10000572:	f043 5380 	orrne.w	r3, r3, #268435456	; 0x10000000
10000576:	6053      	strne	r3, [r2, #4]
10000578:	4770      	bx	lr
1000057a:	bf00      	nop
1000057c:	300002e4 	.word	0x300002e4
10000580:	e000ed00 	.word	0xe000ed00

10000584 <secure_fault.constprop.0>:
10000584:	4b1b      	ldr	r3, [pc, #108]	; (100005f4 <secure_fault.constprop.0+0x70>)
10000586:	f8d3 20e8 	ldr.w	r2, [r3, #232]	; 0xe8
1000058a:	f8d3 20e4 	ldr.w	r2, [r3, #228]	; 0xe4
1000058e:	f8d3 20e4 	ldr.w	r2, [r3, #228]	; 0xe4
10000592:	07d1      	lsls	r1, r2, #31
10000594:	d422      	bmi.n	100005dc <secure_fault.constprop.0+0x58>
10000596:	f8d3 20e4 	ldr.w	r2, [r3, #228]	; 0xe4
1000059a:	0792      	lsls	r2, r2, #30
1000059c:	d420      	bmi.n	100005e0 <secure_fault.constprop.0+0x5c>
1000059e:	f8d3 20e4 	ldr.w	r2, [r3, #228]	; 0xe4
100005a2:	0751      	lsls	r1, r2, #29
100005a4:	d41e      	bmi.n	100005e4 <secure_fault.constprop.0+0x60>
100005a6:	f8d3 20e4 	ldr.w	r2, [r3, #228]	; 0xe4
100005aa:	0712      	lsls	r2, r2, #28
100005ac:	d41c      	bmi.n	100005e8 <secure_fault.constprop.0+0x64>
100005ae:	f8d3 20e4 	ldr.w	r2, [r3, #228]	; 0xe4
100005b2:	06d1      	lsls	r1, r2, #27
100005b4:	d41a      	bmi.n	100005ec <secure_fault.constprop.0+0x68>
100005b6:	f8d3 20e4 	ldr.w	r2, [r3, #228]	; 0xe4
100005ba:	0692      	lsls	r2, r2, #26
100005bc:	d418      	bmi.n	100005f0 <secure_fault.constprop.0+0x6c>
100005be:	f8d3 30e4 	ldr.w	r3, [r3, #228]	; 0xe4
100005c2:	f013 0f80 	tst.w	r3, #128	; 0x80
100005c6:	bf14      	ite	ne
100005c8:	202c      	movne	r0, #44	; 0x2c
100005ca:	2025      	moveq	r0, #37	; 0x25
100005cc:	4a09      	ldr	r2, [pc, #36]	; (100005f4 <secure_fault.constprop.0+0x70>)
100005ce:	f8d2 30e4 	ldr.w	r3, [r2, #228]	; 0xe4
100005d2:	f043 03ff 	orr.w	r3, r3, #255	; 0xff
100005d6:	f8c2 30e4 	str.w	r3, [r2, #228]	; 0xe4
100005da:	4770      	bx	lr
100005dc:	2026      	movs	r0, #38	; 0x26
100005de:	e7f5      	b.n	100005cc <secure_fault.constprop.0+0x48>
100005e0:	2027      	movs	r0, #39	; 0x27
100005e2:	e7f3      	b.n	100005cc <secure_fault.constprop.0+0x48>
100005e4:	2028      	movs	r0, #40	; 0x28
100005e6:	e7f1      	b.n	100005cc <secure_fault.constprop.0+0x48>
100005e8:	2029      	movs	r0, #41	; 0x29
100005ea:	e7ef      	b.n	100005cc <secure_fault.constprop.0+0x48>
100005ec:	202a      	movs	r0, #42	; 0x2a
100005ee:	e7ed      	b.n	100005cc <secure_fault.constprop.0+0x48>
100005f0:	202b      	movs	r0, #43	; 0x2b
100005f2:	e7eb      	b.n	100005cc <secure_fault.constprop.0+0x48>
100005f4:	e000ed00 	.word	0xe000ed00

100005f8 <usage_fault.constprop.0>:
100005f8:	4b15      	ldr	r3, [pc, #84]	; (10000650 <usage_fault.constprop.0+0x58>)
100005fa:	6a9a      	ldr	r2, [r3, #40]	; 0x28
100005fc:	f012 7f00 	tst.w	r2, #33554432	; 0x2000000
10000600:	6a9a      	ldr	r2, [r3, #40]	; 0x28
10000602:	bf14      	ite	ne
10000604:	201e      	movne	r0, #30
10000606:	201d      	moveq	r0, #29
10000608:	f012 7f80 	tst.w	r2, #16777216	; 0x1000000
1000060c:	6a9a      	ldr	r2, [r3, #40]	; 0x28
1000060e:	bf18      	it	ne
10000610:	201f      	movne	r0, #31
10000612:	f412 1f80 	tst.w	r2, #1048576	; 0x100000
10000616:	6a9a      	ldr	r2, [r3, #40]	; 0x28
10000618:	bf18      	it	ne
1000061a:	2002      	movne	r0, #2
1000061c:	f412 2f00 	tst.w	r2, #524288	; 0x80000
10000620:	6a9a      	ldr	r2, [r3, #40]	; 0x28
10000622:	bf18      	it	ne
10000624:	2021      	movne	r0, #33	; 0x21
10000626:	f412 2f80 	tst.w	r2, #262144	; 0x40000
1000062a:	6a9a      	ldr	r2, [r3, #40]	; 0x28
1000062c:	bf18      	it	ne
1000062e:	2022      	movne	r0, #34	; 0x22
10000630:	f412 3f00 	tst.w	r2, #131072	; 0x20000
10000634:	6a9a      	ldr	r2, [r3, #40]	; 0x28
10000636:	bf18      	it	ne
10000638:	2023      	movne	r0, #35	; 0x23
1000063a:	f412 3f80 	tst.w	r2, #65536	; 0x10000
1000063e:	6a9a      	ldr	r2, [r3, #40]	; 0x28
10000640:	bf18      	it	ne
10000642:	2024      	movne	r0, #36	; 0x24
10000644:	ea6f 4202 	mvn.w	r2, r2, lsl #16
10000648:	ea6f 4212 	mvn.w	r2, r2, lsr #16
1000064c:	629a      	str	r2, [r3, #40]	; 0x28
1000064e:	4770      	bx	lr
10000650:	e000ed00 	.word	0xe000ed00

10000654 <bus_fault.constprop.0>:
10000654:	b510      	push	{r4, lr}
10000656:	4b19      	ldr	r3, [pc, #100]	; (100006bc <bus_fault.constprop.0+0x68>)
10000658:	4602      	mov	r2, r0
1000065a:	6a98      	ldr	r0, [r3, #40]	; 0x28
1000065c:	6a9c      	ldr	r4, [r3, #40]	; 0x28
1000065e:	f410 5f80 	tst.w	r0, #4096	; 0x1000
10000662:	bf14      	ite	ne
10000664:	2017      	movne	r0, #23
10000666:	2016      	moveq	r0, #22
10000668:	f414 6f00 	tst.w	r4, #2048	; 0x800
1000066c:	6a9c      	ldr	r4, [r3, #40]	; 0x28
1000066e:	bf18      	it	ne
10000670:	2018      	movne	r0, #24
10000672:	05a4      	lsls	r4, r4, #22
10000674:	d509      	bpl.n	1000068a <bus_fault.constprop.0+0x36>
10000676:	6b98      	ldr	r0, [r3, #56]	; 0x38
10000678:	6a98      	ldr	r0, [r3, #40]	; 0x28
1000067a:	0400      	lsls	r0, r0, #16
1000067c:	d504      	bpl.n	10000688 <bus_fault.constprop.0+0x34>
1000067e:	b11a      	cbz	r2, 10000688 <bus_fault.constprop.0+0x34>
10000680:	6a9a      	ldr	r2, [r3, #40]	; 0x28
10000682:	f422 4200 	bic.w	r2, r2, #32768	; 0x8000
10000686:	629a      	str	r2, [r3, #40]	; 0x28
10000688:	2019      	movs	r0, #25
1000068a:	4b0c      	ldr	r3, [pc, #48]	; (100006bc <bus_fault.constprop.0+0x68>)
1000068c:	6a9a      	ldr	r2, [r3, #40]	; 0x28
1000068e:	f412 6f80 	tst.w	r2, #1024	; 0x400
10000692:	6a9a      	ldr	r2, [r3, #40]	; 0x28
10000694:	bf18      	it	ne
10000696:	201a      	movne	r0, #26
10000698:	05d2      	lsls	r2, r2, #23
1000069a:	d40c      	bmi.n	100006b6 <bus_fault.constprop.0+0x62>
1000069c:	6a9b      	ldr	r3, [r3, #40]	; 0x28
1000069e:	f413 5f00 	tst.w	r3, #8192	; 0x2000
100006a2:	bf18      	it	ne
100006a4:	201c      	movne	r0, #28
100006a6:	4a05      	ldr	r2, [pc, #20]	; (100006bc <bus_fault.constprop.0+0x68>)
100006a8:	6a93      	ldr	r3, [r2, #40]	; 0x28
100006aa:	f443 437f 	orr.w	r3, r3, #65280	; 0xff00
100006ae:	6293      	str	r3, [r2, #40]	; 0x28
100006b0:	2300      	movs	r3, #0
100006b2:	700b      	strb	r3, [r1, #0]
100006b4:	bd10      	pop	{r4, pc}
100006b6:	201b      	movs	r0, #27
100006b8:	e7f5      	b.n	100006a6 <bus_fault.constprop.0+0x52>
100006ba:	bf00      	nop
100006bc:	e000ed00 	.word	0xe000ed00

100006c0 <mem_manage_fault.constprop.0>:
100006c0:	b510      	push	{r4, lr}
100006c2:	4b1c      	ldr	r3, [pc, #112]	; (10000734 <mem_manage_fault.constprop.0+0x74>)
100006c4:	4602      	mov	r2, r0
100006c6:	6a98      	ldr	r0, [r3, #40]	; 0x28
100006c8:	6a9c      	ldr	r4, [r3, #40]	; 0x28
100006ca:	f010 0f10 	tst.w	r0, #16
100006ce:	bf14      	ite	ne
100006d0:	2011      	movne	r0, #17
100006d2:	2010      	moveq	r0, #16
100006d4:	f014 0f08 	tst.w	r4, #8
100006d8:	6a9c      	ldr	r4, [r3, #40]	; 0x28
100006da:	bf18      	it	ne
100006dc:	2012      	movne	r0, #18
100006de:	07a4      	lsls	r4, r4, #30
100006e0:	d509      	bpl.n	100006f6 <mem_manage_fault.constprop.0+0x36>
100006e2:	6b58      	ldr	r0, [r3, #52]	; 0x34
100006e4:	6a98      	ldr	r0, [r3, #40]	; 0x28
100006e6:	0600      	lsls	r0, r0, #24
100006e8:	d504      	bpl.n	100006f4 <mem_manage_fault.constprop.0+0x34>
100006ea:	b11a      	cbz	r2, 100006f4 <mem_manage_fault.constprop.0+0x34>
100006ec:	6a9a      	ldr	r2, [r3, #40]	; 0x28
100006ee:	f022 0280 	bic.w	r2, r2, #128	; 0x80
100006f2:	629a      	str	r2, [r3, #40]	; 0x28
100006f4:	2013      	movs	r0, #19
100006f6:	4b0f      	ldr	r3, [pc, #60]	; (10000734 <mem_manage_fault.constprop.0+0x74>)
100006f8:	6a9a      	ldr	r2, [r3, #40]	; 0x28
100006fa:	f012 0f01 	tst.w	r2, #1
100006fe:	6a9a      	ldr	r2, [r3, #40]	; 0x28
10000700:	bf18      	it	ne
10000702:	2014      	movne	r0, #20
10000704:	f012 0f20 	tst.w	r2, #32
10000708:	6a9a      	ldr	r2, [r3, #40]	; 0x28
1000070a:	bf18      	it	ne
1000070c:	2015      	movne	r0, #21
1000070e:	06d4      	lsls	r4, r2, #27
10000710:	bf58      	it	pl
10000712:	6a9b      	ldrpl	r3, [r3, #40]	; 0x28
10000714:	4b07      	ldr	r3, [pc, #28]	; (10000734 <mem_manage_fault.constprop.0+0x74>)
10000716:	6a9a      	ldr	r2, [r3, #40]	; 0x28
10000718:	0692      	lsls	r2, r2, #26
1000071a:	bf42      	ittt	mi
1000071c:	6a5a      	ldrmi	r2, [r3, #36]	; 0x24
1000071e:	f422 5200 	bicmi.w	r2, r2, #8192	; 0x2000
10000722:	625a      	strmi	r2, [r3, #36]	; 0x24
10000724:	6a9a      	ldr	r2, [r3, #40]	; 0x28
10000726:	f042 02ff 	orr.w	r2, r2, #255	; 0xff
1000072a:	629a      	str	r2, [r3, #40]	; 0x28
1000072c:	2300      	movs	r3, #0
1000072e:	700b      	strb	r3, [r1, #0]
10000730:	bd10      	pop	{r4, pc}
10000732:	bf00      	nop
10000734:	e000ed00 	.word	0xe000ed00

10000738 <z_arm_fault>:
10000738:	b5f0      	push	{r4, r5, r6, r7, lr}
1000073a:	4b53      	ldr	r3, [pc, #332]	; (10000888 <z_arm_fault+0x150>)
1000073c:	4604      	mov	r4, r0
1000073e:	685b      	ldr	r3, [r3, #4]
10000740:	2600      	movs	r6, #0
10000742:	b08b      	sub	sp, #44	; 0x2c
10000744:	f3c3 0308 	ubfx	r3, r3, #0, #9
10000748:	f386 8811 	msr	BASEPRI, r6
1000074c:	f3bf 8f6f 	isb	sy
10000750:	f002 407f 	and.w	r0, r2, #4278190080	; 0xff000000
10000754:	f1b0 4f7f 	cmp.w	r0, #4278190080	; 0xff000000
10000758:	d121      	bne.n	1000079e <z_arm_fault+0x66>
1000075a:	f012 0501 	ands.w	r5, r2, #1
1000075e:	d01f      	beq.n	100007a0 <z_arm_fault+0x68>
10000760:	0655      	lsls	r5, r2, #25
10000762:	f002 0008 	and.w	r0, r2, #8
10000766:	d502      	bpl.n	1000076e <z_arm_fault+0x36>
10000768:	b9b0      	cbnz	r0, 10000798 <z_arm_fault+0x60>
1000076a:	2501      	movs	r5, #1
1000076c:	e006      	b.n	1000077c <z_arm_fault+0x44>
1000076e:	f082 0204 	eor.w	r2, r2, #4
10000772:	f3c2 0580 	ubfx	r5, r2, #2, #1
10000776:	b160      	cbz	r0, 10000792 <z_arm_fault+0x5a>
10000778:	f3ef 8489 	mrs	r4, PSP_NS
1000077c:	2200      	movs	r2, #0
1000077e:	3b03      	subs	r3, #3
10000780:	f88d 2007 	strb.w	r2, [sp, #7]
10000784:	2b04      	cmp	r3, #4
10000786:	d80d      	bhi.n	100007a4 <z_arm_fault+0x6c>
10000788:	e8df f003 	tbb	[pc, r3]
1000078c:	6775712c 	.word	0x6775712c
10000790:	6e          	.byte	0x6e
10000791:	00          	.byte	0x00
10000792:	f3ef 8488 	mrs	r4, MSP_NS
10000796:	e7f1      	b.n	1000077c <z_arm_fault+0x44>
10000798:	460c      	mov	r4, r1
1000079a:	4635      	mov	r5, r6
1000079c:	e7ee      	b.n	1000077c <z_arm_fault+0x44>
1000079e:	4635      	mov	r5, r6
100007a0:	462c      	mov	r4, r5
100007a2:	e7eb      	b.n	1000077c <z_arm_fault+0x44>
100007a4:	2300      	movs	r3, #0
100007a6:	f89d 2007 	ldrb.w	r2, [sp, #7]
100007aa:	b9ca      	cbnz	r2, 100007e0 <z_arm_fault+0xa8>
100007ac:	ae02      	add	r6, sp, #8
100007ae:	f104 0720 	add.w	r7, r4, #32
100007b2:	4632      	mov	r2, r6
100007b4:	6820      	ldr	r0, [r4, #0]
100007b6:	6861      	ldr	r1, [r4, #4]
100007b8:	3408      	adds	r4, #8
100007ba:	c203      	stmia	r2!, {r0, r1}
100007bc:	42bc      	cmp	r4, r7
100007be:	4616      	mov	r6, r2
100007c0:	d1f7      	bne.n	100007b2 <z_arm_fault+0x7a>
100007c2:	9a09      	ldr	r2, [sp, #36]	; 0x24
100007c4:	2d00      	cmp	r5, #0
100007c6:	d05a      	beq.n	1000087e <z_arm_fault+0x146>
100007c8:	f3c2 0108 	ubfx	r1, r2, #0, #9
100007cc:	b921      	cbnz	r1, 100007d8 <z_arm_fault+0xa0>
100007ce:	ea6f 2252 	mvn.w	r2, r2, lsr #9
100007d2:	ea6f 2242 	mvn.w	r2, r2, lsl #9
100007d6:	9209      	str	r2, [sp, #36]	; 0x24
100007d8:	4618      	mov	r0, r3
100007da:	a902      	add	r1, sp, #8
100007dc:	f002 fcf5 	bl	100031ca <z_arm_fatal_error>
100007e0:	b00b      	add	sp, #44	; 0x2c
100007e2:	bdf0      	pop	{r4, r5, r6, r7, pc}
100007e4:	4b28      	ldr	r3, [pc, #160]	; (10000888 <z_arm_fault+0x150>)
100007e6:	6ada      	ldr	r2, [r3, #44]	; 0x2c
100007e8:	0791      	lsls	r1, r2, #30
100007ea:	d4db      	bmi.n	100007a4 <z_arm_fault+0x6c>
100007ec:	6ada      	ldr	r2, [r3, #44]	; 0x2c
100007ee:	2a00      	cmp	r2, #0
100007f0:	dbd8      	blt.n	100007a4 <z_arm_fault+0x6c>
100007f2:	6ada      	ldr	r2, [r3, #44]	; 0x2c
100007f4:	0052      	lsls	r2, r2, #1
100007f6:	d5d5      	bpl.n	100007a4 <z_arm_fault+0x6c>
100007f8:	695a      	ldr	r2, [r3, #20]
100007fa:	69a1      	ldr	r1, [r4, #24]
100007fc:	f442 7280 	orr.w	r2, r2, #256	; 0x100
10000800:	615a      	str	r2, [r3, #20]
10000802:	f3bf 8f4f 	dsb	sy
10000806:	f3bf 8f6f 	isb	sy
1000080a:	695a      	ldr	r2, [r3, #20]
1000080c:	f831 1c02 	ldrh.w	r1, [r1, #-2]
10000810:	f422 7280 	bic.w	r2, r2, #256	; 0x100
10000814:	615a      	str	r2, [r3, #20]
10000816:	f3bf 8f4f 	dsb	sy
1000081a:	f3bf 8f6f 	isb	sy
1000081e:	f64d 7202 	movw	r2, #57090	; 0xdf02
10000822:	4291      	cmp	r1, r2
10000824:	d101      	bne.n	1000082a <z_arm_fault+0xf2>
10000826:	6823      	ldr	r3, [r4, #0]
10000828:	e7bd      	b.n	100007a6 <z_arm_fault+0x6e>
1000082a:	6a9a      	ldr	r2, [r3, #40]	; 0x28
1000082c:	b2d2      	uxtb	r2, r2
1000082e:	b132      	cbz	r2, 1000083e <z_arm_fault+0x106>
10000830:	2001      	movs	r0, #1
10000832:	f10d 0107 	add.w	r1, sp, #7
10000836:	f7ff ff43 	bl	100006c0 <mem_manage_fault.constprop.0>
1000083a:	4603      	mov	r3, r0
1000083c:	e7b3      	b.n	100007a6 <z_arm_fault+0x6e>
1000083e:	6a9a      	ldr	r2, [r3, #40]	; 0x28
10000840:	f412 4f7f 	tst.w	r2, #65280	; 0xff00
10000844:	d005      	beq.n	10000852 <z_arm_fault+0x11a>
10000846:	2001      	movs	r0, #1
10000848:	f10d 0107 	add.w	r1, sp, #7
1000084c:	f7ff ff02 	bl	10000654 <bus_fault.constprop.0>
10000850:	e7f3      	b.n	1000083a <z_arm_fault+0x102>
10000852:	6a9a      	ldr	r2, [r3, #40]	; 0x28
10000854:	f5b2 3f80 	cmp.w	r2, #65536	; 0x10000
10000858:	d302      	bcc.n	10000860 <z_arm_fault+0x128>
1000085a:	f7ff fecd 	bl	100005f8 <usage_fault.constprop.0>
1000085e:	e7ec      	b.n	1000083a <z_arm_fault+0x102>
10000860:	f8d3 30e4 	ldr.w	r3, [r3, #228]	; 0xe4
10000864:	2b00      	cmp	r3, #0
10000866:	d09d      	beq.n	100007a4 <z_arm_fault+0x6c>
10000868:	f7ff fe8c 	bl	10000584 <secure_fault.constprop.0>
1000086c:	e7e5      	b.n	1000083a <z_arm_fault+0x102>
1000086e:	2000      	movs	r0, #0
10000870:	f10d 0107 	add.w	r1, sp, #7
10000874:	e7df      	b.n	10000836 <z_arm_fault+0xfe>
10000876:	2000      	movs	r0, #0
10000878:	f10d 0107 	add.w	r1, sp, #7
1000087c:	e7e6      	b.n	1000084c <z_arm_fault+0x114>
1000087e:	f422 72ff 	bic.w	r2, r2, #510	; 0x1fe
10000882:	f022 0201 	bic.w	r2, r2, #1
10000886:	e7a6      	b.n	100007d6 <z_arm_fault+0x9e>
10000888:	e000ed00 	.word	0xe000ed00

1000088c <z_arm_fault_init>:
1000088c:	4b06      	ldr	r3, [pc, #24]	; (100008a8 <z_arm_fault_init+0x1c>)
1000088e:	695a      	ldr	r2, [r3, #20]
10000890:	f042 0210 	orr.w	r2, r2, #16
10000894:	615a      	str	r2, [r3, #20]
10000896:	695a      	ldr	r2, [r3, #20]
10000898:	f442 6280 	orr.w	r2, r2, #1024	; 0x400
1000089c:	615a      	str	r2, [r3, #20]
1000089e:	695a      	ldr	r2, [r3, #20]
100008a0:	f022 0208 	bic.w	r2, r2, #8
100008a4:	615a      	str	r2, [r3, #20]
100008a6:	4770      	bx	lr
100008a8:	e000ed00 	.word	0xe000ed00

100008ac <z_arm_bus_fault>:
100008ac:	f3ef 8008 	mrs	r0, MSP
100008b0:	f3ef 8109 	mrs	r1, PSP
100008b4:	b501      	push	{r0, lr}
100008b6:	4672      	mov	r2, lr
100008b8:	f7ff ff3e 	bl	10000738 <z_arm_fault>
100008bc:	bd01      	pop	{r0, pc}
100008be:	bf00      	nop

100008c0 <__start>:
100008c0:	f002 fcd0 	bl	10003264 <soc_reset_hook>
100008c4:	2020      	movs	r0, #32
100008c6:	f380 8811 	msr	BASEPRI, r0
100008ca:	4808      	ldr	r0, [pc, #32]	; (100008ec <__start+0x2c>)
100008cc:	f44f 6100 	mov.w	r1, #2048	; 0x800
100008d0:	1840      	adds	r0, r0, r1
100008d2:	f380 8809 	msr	PSP, r0
100008d6:	f3ef 8014 	mrs	r0, CONTROL
100008da:	2102      	movs	r1, #2
100008dc:	4308      	orrs	r0, r1
100008de:	f380 8814 	msr	CONTROL, r0
100008e2:	f3bf 8f6f 	isb	sy
100008e6:	f000 f8a5 	bl	10000a34 <z_prep_c>
100008ea:	0000      	.short	0x0000
100008ec:	30000358 	.word	0x30000358

100008f0 <z_impl_k_thread_abort>:
100008f0:	4b08      	ldr	r3, [pc, #32]	; (10000914 <z_impl_k_thread_abort+0x24>)
100008f2:	689b      	ldr	r3, [r3, #8]
100008f4:	4283      	cmp	r3, r0
100008f6:	d10b      	bne.n	10000910 <z_impl_k_thread_abort+0x20>
100008f8:	f3ef 8305 	mrs	r3, IPSR
100008fc:	b143      	cbz	r3, 10000910 <z_impl_k_thread_abort+0x20>
100008fe:	4b06      	ldr	r3, [pc, #24]	; (10000918 <z_impl_k_thread_abort+0x28>)
10000900:	685a      	ldr	r2, [r3, #4]
10000902:	f042 5280 	orr.w	r2, r2, #268435456	; 0x10000000
10000906:	605a      	str	r2, [r3, #4]
10000908:	6a5a      	ldr	r2, [r3, #36]	; 0x24
1000090a:	f422 4200 	bic.w	r2, r2, #32768	; 0x8000
1000090e:	625a      	str	r2, [r3, #36]	; 0x24
10000910:	f003 b9b1 	b.w	10003c76 <z_thread_abort>
10000914:	300002e4 	.word	0x300002e4
10000918:	e000ed00 	.word	0xe000ed00

1000091c <arch_swap>:
1000091c:	f06f 010a 	mvn.w	r1, #10
10000920:	4a08      	ldr	r2, [pc, #32]	; (10000944 <arch_swap+0x28>)
10000922:	6893      	ldr	r3, [r2, #8]
10000924:	6799      	str	r1, [r3, #120]	; 0x78
10000926:	4908      	ldr	r1, [pc, #32]	; (10000948 <arch_swap+0x2c>)
10000928:	6758      	str	r0, [r3, #116]	; 0x74
1000092a:	684b      	ldr	r3, [r1, #4]
1000092c:	f043 5380 	orr.w	r3, r3, #268435456	; 0x10000000
10000930:	604b      	str	r3, [r1, #4]
10000932:	2300      	movs	r3, #0
10000934:	f383 8811 	msr	BASEPRI, r3
10000938:	f3bf 8f6f 	isb	sy
1000093c:	6893      	ldr	r3, [r2, #8]
1000093e:	6f98      	ldr	r0, [r3, #120]	; 0x78
10000940:	4770      	bx	lr
10000942:	bf00      	nop
10000944:	300002e4 	.word	0x300002e4
10000948:	e000ed00 	.word	0xe000ed00

1000094c <z_arm_pendsv_c>:
1000094c:	f3ef 8311 	mrs	r3, BASEPRI
10000950:	2320      	movs	r3, #32
10000952:	f383 8812 	msr	BASEPRI_MAX, r3
10000956:	f3bf 8f6f 	isb	sy
1000095a:	f04f 6100 	mov.w	r1, #134217728	; 0x8000000
1000095e:	4a08      	ldr	r2, [pc, #32]	; (10000980 <z_arm_pendsv_c+0x34>)
10000960:	6953      	ldr	r3, [r2, #20]
10000962:	6093      	str	r3, [r2, #8]
10000964:	4a07      	ldr	r2, [pc, #28]	; (10000984 <z_arm_pendsv_c+0x38>)
10000966:	6051      	str	r1, [r2, #4]
10000968:	6f19      	ldr	r1, [r3, #112]	; 0x70
1000096a:	4a07      	ldr	r2, [pc, #28]	; (10000988 <z_arm_pendsv_c+0x3c>)
1000096c:	6011      	str	r1, [r2, #0]
1000096e:	2100      	movs	r1, #0
10000970:	6f5a      	ldr	r2, [r3, #116]	; 0x74
10000972:	6759      	str	r1, [r3, #116]	; 0x74
10000974:	f382 8811 	msr	BASEPRI, r2
10000978:	f3bf 8f6f 	isb	sy
1000097c:	4770      	bx	lr
1000097e:	bf00      	nop
10000980:	300002e4 	.word	0x300002e4
10000984:	e000ed00 	.word	0xe000ed00
10000988:	300001f8 	.word	0x300001f8

1000098c <z_arm_pendsv>:
1000098c:	490e      	ldr	r1, [pc, #56]	; (100009c8 <z_arm_pendsv+0x3c>)
1000098e:	688a      	ldr	r2, [r1, #8]
10000990:	f04f 0030 	mov.w	r0, #48	; 0x30
10000994:	4410      	add	r0, r2
10000996:	f3ef 8c09 	mrs	ip, PSP
1000099a:	e880 1ff0 	stmia.w	r0, {r4, r5, r6, r7, r8, r9, sl, fp, ip}
1000099e:	4674      	mov	r4, lr
100009a0:	4670      	mov	r0, lr
100009a2:	f7ff ffd3 	bl	1000094c <z_arm_pendsv_c>
100009a6:	46a6      	mov	lr, r4
100009a8:	4907      	ldr	r1, [pc, #28]	; (100009c8 <z_arm_pendsv+0x3c>)
100009aa:	688a      	ldr	r2, [r1, #8]
100009ac:	f102 0030 	add.w	r0, r2, #48	; 0x30
100009b0:	e890 1ff0 	ldmia.w	r0, {r4, r5, r6, r7, r8, r9, sl, fp, ip}
100009b4:	f38c 8809 	msr	PSP, ip
100009b8:	f102 0000 	add.w	r0, r2, #0
100009bc:	b504      	push	{r2, lr}
100009be:	f002 fc12 	bl	100031e6 <configure_builtin_stack_guard>
100009c2:	e8bd 4004 	ldmia.w	sp!, {r2, lr}
100009c6:	4770      	bx	lr
100009c8:	300002e4 	.word	0x300002e4

100009cc <z_arm_svc>:
100009cc:	f01e 0f04 	tst.w	lr, #4
100009d0:	bf0c      	ite	eq
100009d2:	f3ef 8008 	mrseq	r0, MSP
100009d6:	f3ef 8009 	mrsne	r0, PSP
100009da:	6981      	ldr	r1, [r0, #24]
100009dc:	f811 1c02 	ldrb.w	r1, [r1, #-2]
100009e0:	2902      	cmp	r1, #2
100009e2:	d0ff      	beq.n	100009e4 <_oops>

100009e4 <_oops>:
100009e4:	b501      	push	{r0, lr}
100009e6:	f002 fbf6 	bl	100031d6 <z_do_kernel_oops>
100009ea:	bd01      	pop	{r0, pc}

100009ec <arch_irq_enable>:
100009ec:	b240      	sxtb	r0, r0
100009ee:	2800      	cmp	r0, #0
100009f0:	db07      	blt.n	10000a02 <arch_irq_enable+0x16>
100009f2:	2301      	movs	r3, #1
100009f4:	0941      	lsrs	r1, r0, #5
100009f6:	4a03      	ldr	r2, [pc, #12]	; (10000a04 <arch_irq_enable+0x18>)
100009f8:	f000 001f 	and.w	r0, r0, #31
100009fc:	4083      	lsls	r3, r0
100009fe:	f842 3021 	str.w	r3, [r2, r1, lsl #2]
10000a02:	4770      	bx	lr
10000a04:	e000e100 	.word	0xe000e100

10000a08 <z_arm_irq_priority_set>:
10000a08:	b240      	sxtb	r0, r0
10000a0a:	2800      	cmp	r0, #0
10000a0c:	f101 0101 	add.w	r1, r1, #1
10000a10:	bfac      	ite	ge
10000a12:	f100 4060 	addge.w	r0, r0, #3758096384	; 0xe0000000
10000a16:	4b06      	ldrlt	r3, [pc, #24]	; (10000a30 <z_arm_irq_priority_set+0x28>)
10000a18:	ea4f 1141 	mov.w	r1, r1, lsl #5
10000a1c:	b2c9      	uxtb	r1, r1
10000a1e:	bfab      	itete	ge
10000a20:	f500 4061 	addge.w	r0, r0, #57600	; 0xe100
10000a24:	f000 000f 	andlt.w	r0, r0, #15
10000a28:	f880 1300 	strbge.w	r1, [r0, #768]	; 0x300
10000a2c:	5419      	strblt	r1, [r3, r0]
10000a2e:	4770      	bx	lr
10000a30:	e000ed14 	.word	0xe000ed14

10000a34 <z_prep_c>:
10000a34:	4a0f      	ldr	r2, [pc, #60]	; (10000a74 <z_prep_c+0x40>)
10000a36:	b508      	push	{r3, lr}
10000a38:	4b0f      	ldr	r3, [pc, #60]	; (10000a78 <z_prep_c+0x44>)
10000a3a:	f022 027f 	bic.w	r2, r2, #127	; 0x7f
10000a3e:	609a      	str	r2, [r3, #8]
10000a40:	f3bf 8f4f 	dsb	sy
10000a44:	f3bf 8f6f 	isb	sy
10000a48:	f8d3 2088 	ldr.w	r2, [r3, #136]	; 0x88
10000a4c:	f422 0270 	bic.w	r2, r2, #15728640	; 0xf00000
10000a50:	f8c3 2088 	str.w	r2, [r3, #136]	; 0x88
10000a54:	f3ef 8314 	mrs	r3, CONTROL
10000a58:	f023 0304 	bic.w	r3, r3, #4
10000a5c:	f383 8814 	msr	CONTROL, r3
10000a60:	f3bf 8f6f 	isb	sy
10000a64:	f001 fb7a 	bl	1000215c <z_bss_zero>
10000a68:	f001 ff76 	bl	10002958 <z_data_copy>
10000a6c:	f000 f84c 	bl	10000b08 <z_arm_interrupt_init>
10000a70:	f001 fbb4 	bl	100021dc <z_cstart>
10000a74:	10000000 	.word	0x10000000
10000a78:	e000ed00 	.word	0xe000ed00

10000a7c <arch_new_thread>:
10000a7c:	f842 3c20 	str.w	r3, [r2, #-32]
10000a80:	9b00      	ldr	r3, [sp, #0]
10000a82:	490b      	ldr	r1, [pc, #44]	; (10000ab0 <arch_new_thread+0x34>)
10000a84:	f842 3c1c 	str.w	r3, [r2, #-28]
10000a88:	9b01      	ldr	r3, [sp, #4]
10000a8a:	f021 0101 	bic.w	r1, r1, #1
10000a8e:	f842 3c18 	str.w	r3, [r2, #-24]
10000a92:	9b02      	ldr	r3, [sp, #8]
10000a94:	f842 1c08 	str.w	r1, [r2, #-8]
10000a98:	f842 3c14 	str.w	r3, [r2, #-20]
10000a9c:	f04f 7380 	mov.w	r3, #16777216	; 0x1000000
10000aa0:	f842 3c04 	str.w	r3, [r2, #-4]
10000aa4:	2300      	movs	r3, #0
10000aa6:	3a20      	subs	r2, #32
10000aa8:	6502      	str	r2, [r0, #80]	; 0x50
10000aaa:	6743      	str	r3, [r0, #116]	; 0x74
10000aac:	4770      	bx	lr
10000aae:	bf00      	nop
10000ab0:	100004c1 	.word	0x100004c1

10000ab4 <arch_switch_to_main_thread>:
10000ab4:	b500      	push	{lr}
10000ab6:	4b0d      	ldr	r3, [pc, #52]	; (10000aec <arch_switch_to_main_thread+0x38>)
10000ab8:	4615      	mov	r5, r2
10000aba:	6098      	str	r0, [r3, #8]
10000abc:	6f02      	ldr	r2, [r0, #112]	; 0x70
10000abe:	4b0c      	ldr	r3, [pc, #48]	; (10000af0 <arch_switch_to_main_thread+0x3c>)
10000ac0:	460e      	mov	r6, r1
10000ac2:	601a      	str	r2, [r3, #0]
10000ac4:	6e03      	ldr	r3, [r0, #96]	; 0x60
10000ac6:	f383 880b 	msr	PSPLIM, r3
10000aca:	462c      	mov	r4, r5
10000acc:	f386 8809 	msr	PSP, r6
10000ad0:	f04f 0000 	mov.w	r0, #0
10000ad4:	4b07      	ldr	r3, [pc, #28]	; (10000af4 <arch_switch_to_main_thread+0x40>)
10000ad6:	4798      	blx	r3
10000ad8:	4620      	mov	r0, r4
10000ada:	f04f 0100 	mov.w	r1, #0
10000ade:	f04f 0200 	mov.w	r2, #0
10000ae2:	f04f 0300 	mov.w	r3, #0
10000ae6:	4c04      	ldr	r4, [pc, #16]	; (10000af8 <arch_switch_to_main_thread+0x44>)
10000ae8:	4720      	bx	r4
10000aea:	bf00      	nop
10000aec:	300002e4 	.word	0x300002e4
10000af0:	300001f8 	.word	0x300001f8
10000af4:	100031ef 	.word	0x100031ef
10000af8:	100004c1 	.word	0x100004c1

10000afc <z_arm_cpu_idle_init>:
10000afc:	2210      	movs	r2, #16
10000afe:	4b01      	ldr	r3, [pc, #4]	; (10000b04 <z_arm_cpu_idle_init+0x8>)
10000b00:	611a      	str	r2, [r3, #16]
10000b02:	4770      	bx	lr
10000b04:	e000ed00 	.word	0xe000ed00

10000b08 <z_arm_interrupt_init>:
10000b08:	2300      	movs	r3, #0
10000b0a:	2120      	movs	r1, #32
10000b0c:	4803      	ldr	r0, [pc, #12]	; (10000b1c <z_arm_interrupt_init+0x14>)
10000b0e:	18c2      	adds	r2, r0, r3
10000b10:	3301      	adds	r3, #1
10000b12:	2b3c      	cmp	r3, #60	; 0x3c
10000b14:	f882 1300 	strb.w	r1, [r2, #768]	; 0x300
10000b18:	d1f9      	bne.n	10000b0e <z_arm_interrupt_init+0x6>
10000b1a:	4770      	bx	lr
10000b1c:	e000e100 	.word	0xe000e100

10000b20 <_isr_wrapper>:
10000b20:	b508      	push	{r3, lr}
10000b22:	f3ef 8305 	mrs	r3, IPSR
10000b26:	4a06      	ldr	r2, [pc, #24]	; (10000b40 <_isr_wrapper+0x20>)
10000b28:	3b10      	subs	r3, #16
10000b2a:	eb02 01c3 	add.w	r1, r2, r3, lsl #3
10000b2e:	f852 0033 	ldr.w	r0, [r2, r3, lsl #3]
10000b32:	6849      	ldr	r1, [r1, #4]
10000b34:	4788      	blx	r1
10000b36:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
10000b3a:	f7ff bd0f 	b.w	1000055c <z_arm_exc_exit>
10000b3e:	bf00      	nop
10000b40:	10003eac 	.word	0x10003eac

10000b44 <z_arm_configure_static_mpu_regions>:
10000b44:	b51f      	push	{r0, r1, r2, r3, r4, lr}
10000b46:	4c09      	ldr	r4, [pc, #36]	; (10000b6c <z_arm_configure_static_mpu_regions+0x28>)
10000b48:	4a09      	ldr	r2, [pc, #36]	; (10000b70 <z_arm_configure_static_mpu_regions+0x2c>)
10000b4a:	4623      	mov	r3, r4
10000b4c:	2101      	movs	r1, #1
10000b4e:	4809      	ldr	r0, [pc, #36]	; (10000b74 <z_arm_configure_static_mpu_regions+0x30>)
10000b50:	f000 f8fa 	bl	10000d48 <arm_core_mpu_configure_static_mpu_regions>
10000b54:	2300      	movs	r3, #0
10000b56:	9303      	str	r3, [sp, #12]
10000b58:	4b07      	ldr	r3, [pc, #28]	; (10000b78 <z_arm_configure_static_mpu_regions+0x34>)
10000b5a:	2101      	movs	r1, #1
10000b5c:	1ae4      	subs	r4, r4, r3
10000b5e:	a801      	add	r0, sp, #4
10000b60:	9301      	str	r3, [sp, #4]
10000b62:	9402      	str	r4, [sp, #8]
10000b64:	f000 f8fa 	bl	10000d5c <arm_core_mpu_mark_areas_for_dynamic_regions>
10000b68:	b004      	add	sp, #16
10000b6a:	bd10      	pop	{r4, pc}
10000b6c:	30030000 	.word	0x30030000
10000b70:	30000000 	.word	0x30000000
10000b74:	1000409c 	.word	0x1000409c
10000b78:	3000003a 	.word	0x3000003a

10000b7c <region_init>:
10000b7c:	b510      	push	{r4, lr}
10000b7e:	7a0c      	ldrb	r4, [r1, #8]
10000b80:	680b      	ldr	r3, [r1, #0]
10000b82:	f004 021f 	and.w	r2, r4, #31
10000b86:	f023 031f 	bic.w	r3, r3, #31
10000b8a:	431a      	orrs	r2, r3
10000b8c:	68cb      	ldr	r3, [r1, #12]
10000b8e:	0964      	lsrs	r4, r4, #5
10000b90:	f023 031f 	bic.w	r3, r3, #31
10000b94:	4905      	ldr	r1, [pc, #20]	; (10000bac <region_init+0x30>)
10000b96:	ea43 0344 	orr.w	r3, r3, r4, lsl #1
10000b9a:	f043 0301 	orr.w	r3, r3, #1
10000b9e:	f8c1 0098 	str.w	r0, [r1, #152]	; 0x98
10000ba2:	f8c1 209c 	str.w	r2, [r1, #156]	; 0x9c
10000ba6:	f8c1 30a0 	str.w	r3, [r1, #160]	; 0xa0
10000baa:	bd10      	pop	{r4, pc}
10000bac:	e000ed00 	.word	0xe000ed00

10000bb0 <region_allocate_and_init>:
10000bb0:	b510      	push	{r4, lr}
10000bb2:	4b07      	ldr	r3, [pc, #28]	; (10000bd0 <region_allocate_and_init+0x20>)
10000bb4:	f8d3 3090 	ldr.w	r3, [r3, #144]	; 0x90
10000bb8:	f3c3 2307 	ubfx	r3, r3, #8, #8
10000bbc:	3b01      	subs	r3, #1
10000bbe:	4298      	cmp	r0, r3
10000bc0:	d802      	bhi.n	10000bc8 <region_allocate_and_init+0x18>
10000bc2:	f7ff ffdb 	bl	10000b7c <region_init>
10000bc6:	bd10      	pop	{r4, pc}
10000bc8:	f06f 0015 	mvn.w	r0, #21
10000bcc:	e7fb      	b.n	10000bc6 <region_allocate_and_init+0x16>
10000bce:	bf00      	nop
10000bd0:	e000ed00 	.word	0xe000ed00

10000bd4 <mpu_configure_regions_and_partition.constprop.0>:
10000bd4:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
10000bd8:	460f      	mov	r7, r1
10000bda:	4614      	mov	r4, r2
10000bdc:	4606      	mov	r6, r0
10000bde:	f04f 0800 	mov.w	r8, #0
10000be2:	4d4d      	ldr	r5, [pc, #308]	; (10000d18 <mpu_configure_regions_and_partition.constprop.0+0x144>)
10000be4:	b085      	sub	sp, #20
10000be6:	45b8      	cmp	r8, r7
10000be8:	f280 8092 	bge.w	10000d10 <mpu_configure_regions_and_partition.constprop.0+0x13c>
10000bec:	f8d6 9004 	ldr.w	r9, [r6, #4]
10000bf0:	f1b9 0f00 	cmp.w	r9, #0
10000bf4:	d036      	beq.n	10000c64 <mpu_configure_regions_and_partition.constprop.0+0x90>
10000bf6:	f1b9 0f1f 	cmp.w	r9, #31
10000bfa:	f240 8087 	bls.w	10000d0c <mpu_configure_regions_and_partition.constprop.0+0x138>
10000bfe:	f019 0f1f 	tst.w	r9, #31
10000c02:	f040 8083 	bne.w	10000d0c <mpu_configure_regions_and_partition.constprop.0+0x138>
10000c06:	f8d6 a000 	ldr.w	sl, [r6]
10000c0a:	f01a 0f1f 	tst.w	sl, #31
10000c0e:	d17d      	bne.n	10000d0c <mpu_configure_regions_and_partition.constprop.0+0x138>
10000c10:	4650      	mov	r0, sl
10000c12:	f002 fb00 	bl	10003216 <arm_cmse_mpu_region_get>
10000c16:	4683      	mov	fp, r0
10000c18:	eb09 000a 	add.w	r0, r9, sl
10000c1c:	3801      	subs	r0, #1
10000c1e:	f002 fafa 	bl	10003216 <arm_cmse_mpu_region_get>
10000c22:	4583      	cmp	fp, r0
10000c24:	d172      	bne.n	10000d0c <mpu_configure_regions_and_partition.constprop.0+0x138>
10000c26:	f11b 0f16 	cmn.w	fp, #22
10000c2a:	d06f      	beq.n	10000d0c <mpu_configure_regions_and_partition.constprop.0+0x138>
10000c2c:	455c      	cmp	r4, fp
10000c2e:	dd6d      	ble.n	10000d0c <mpu_configure_regions_and_partition.constprop.0+0x138>
10000c30:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
10000c34:	f8d5 109c 	ldr.w	r1, [r5, #156]	; 0x9c
10000c38:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
10000c3c:	f8d5 30a0 	ldr.w	r3, [r5, #160]	; 0xa0
10000c40:	f021 011f 	bic.w	r1, r1, #31
10000c44:	f043 0a1f 	orr.w	sl, r3, #31
10000c48:	e9d6 3200 	ldrd	r3, r2, [r6]
10000c4c:	441a      	add	r2, r3
10000c4e:	4299      	cmp	r1, r3
10000c50:	f102 39ff 	add.w	r9, r2, #4294967295	; 0xffffffff
10000c54:	d11e      	bne.n	10000c94 <mpu_configure_regions_and_partition.constprop.0+0xc0>
10000c56:	45ca      	cmp	sl, r9
10000c58:	d108      	bne.n	10000c6c <mpu_configure_regions_and_partition.constprop.0+0x98>
10000c5a:	4631      	mov	r1, r6
10000c5c:	fa5f f08b 	uxtb.w	r0, fp
10000c60:	f002 fae2 	bl	10003228 <mpu_configure_region>
10000c64:	f108 0801 	add.w	r8, r8, #1
10000c68:	360c      	adds	r6, #12
10000c6a:	e7bc      	b.n	10000be6 <mpu_configure_regions_and_partition.constprop.0+0x12>
10000c6c:	4631      	mov	r1, r6
10000c6e:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
10000c72:	f8d5 309c 	ldr.w	r3, [r5, #156]	; 0x9c
10000c76:	f022 021f 	bic.w	r2, r2, #31
10000c7a:	f003 031f 	and.w	r3, r3, #31
10000c7e:	4313      	orrs	r3, r2
10000c80:	f8c5 309c 	str.w	r3, [r5, #156]	; 0x9c
10000c84:	b2e0      	uxtb	r0, r4
10000c86:	f002 facf 	bl	10003228 <mpu_configure_region>
10000c8a:	f110 0f16 	cmn.w	r0, #22
10000c8e:	d03d      	beq.n	10000d0c <mpu_configure_regions_and_partition.constprop.0+0x138>
10000c90:	1c44      	adds	r4, r0, #1
10000c92:	e7e7      	b.n	10000c64 <mpu_configure_regions_and_partition.constprop.0+0x90>
10000c94:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
10000c98:	f8d5 20a0 	ldr.w	r2, [r5, #160]	; 0xa0
10000c9c:	3b01      	subs	r3, #1
10000c9e:	f023 031f 	bic.w	r3, r3, #31
10000ca2:	f002 021f 	and.w	r2, r2, #31
10000ca6:	4313      	orrs	r3, r2
10000ca8:	45ca      	cmp	sl, r9
10000caa:	4631      	mov	r1, r6
10000cac:	b2e0      	uxtb	r0, r4
10000cae:	f8c5 30a0 	str.w	r3, [r5, #160]	; 0xa0
10000cb2:	d0e8      	beq.n	10000c86 <mpu_configure_regions_and_partition.constprop.0+0xb2>
10000cb4:	f002 fab8 	bl	10003228 <mpu_configure_region>
10000cb8:	f110 0f16 	cmn.w	r0, #22
10000cbc:	d026      	beq.n	10000d0c <mpu_configure_regions_and_partition.constprop.0+0x138>
10000cbe:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
10000cc2:	f8d5 209c 	ldr.w	r2, [r5, #156]	; 0x9c
10000cc6:	f89d 3008 	ldrb.w	r3, [sp, #8]
10000cca:	f10a 3aff 	add.w	sl, sl, #4294967295	; 0xffffffff
10000cce:	f362 0304 	bfi	r3, r2, #0, #5
10000cd2:	f88d 3008 	strb.w	r3, [sp, #8]
10000cd6:	f8d5 30a0 	ldr.w	r3, [r5, #160]	; 0xa0
10000cda:	f89d 2008 	ldrb.w	r2, [sp, #8]
10000cde:	085b      	lsrs	r3, r3, #1
10000ce0:	f363 1247 	bfi	r2, r3, #5, #3
10000ce4:	f88d 2008 	strb.w	r2, [sp, #8]
10000ce8:	e9d6 3200 	ldrd	r3, r2, [r6]
10000cec:	4413      	add	r3, r2
10000cee:	9300      	str	r3, [sp, #0]
10000cf0:	f023 031f 	bic.w	r3, r3, #31
10000cf4:	4453      	add	r3, sl
10000cf6:	eba3 0309 	sub.w	r3, r3, r9
10000cfa:	3001      	adds	r0, #1
10000cfc:	f023 031f 	bic.w	r3, r3, #31
10000d00:	4669      	mov	r1, sp
10000d02:	b2c0      	uxtb	r0, r0
10000d04:	9303      	str	r3, [sp, #12]
10000d06:	f7ff ff53 	bl	10000bb0 <region_allocate_and_init>
10000d0a:	e7be      	b.n	10000c8a <mpu_configure_regions_and_partition.constprop.0+0xb6>
10000d0c:	f06f 0415 	mvn.w	r4, #21
10000d10:	4620      	mov	r0, r4
10000d12:	b005      	add	sp, #20
10000d14:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
10000d18:	e000ed00 	.word	0xe000ed00

10000d1c <arm_core_mpu_enable>:
10000d1c:	2205      	movs	r2, #5
10000d1e:	4b04      	ldr	r3, [pc, #16]	; (10000d30 <arm_core_mpu_enable+0x14>)
10000d20:	f8c3 2094 	str.w	r2, [r3, #148]	; 0x94
10000d24:	f3bf 8f4f 	dsb	sy
10000d28:	f3bf 8f6f 	isb	sy
10000d2c:	4770      	bx	lr
10000d2e:	bf00      	nop
10000d30:	e000ed00 	.word	0xe000ed00

10000d34 <arm_core_mpu_disable>:
10000d34:	f3bf 8f5f 	dmb	sy
10000d38:	2200      	movs	r2, #0
10000d3a:	4b02      	ldr	r3, [pc, #8]	; (10000d44 <arm_core_mpu_disable+0x10>)
10000d3c:	f8c3 2094 	str.w	r2, [r3, #148]	; 0x94
10000d40:	4770      	bx	lr
10000d42:	bf00      	nop
10000d44:	e000ed00 	.word	0xe000ed00

10000d48 <arm_core_mpu_configure_static_mpu_regions>:
10000d48:	b510      	push	{r4, lr}
10000d4a:	4c03      	ldr	r4, [pc, #12]	; (10000d58 <arm_core_mpu_configure_static_mpu_regions+0x10>)
10000d4c:	7822      	ldrb	r2, [r4, #0]
10000d4e:	f7ff ff41 	bl	10000bd4 <mpu_configure_regions_and_partition.constprop.0>
10000d52:	7020      	strb	r0, [r4, #0]
10000d54:	bd10      	pop	{r4, pc}
10000d56:	bf00      	nop
10000d58:	30000314 	.word	0x30000314

10000d5c <arm_core_mpu_mark_areas_for_dynamic_regions>:
10000d5c:	e92d 4ff7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
10000d60:	4d29      	ldr	r5, [pc, #164]	; (10000e08 <arm_core_mpu_mark_areas_for_dynamic_regions+0xac>)
10000d62:	468a      	mov	sl, r1
10000d64:	4606      	mov	r6, r0
10000d66:	f04f 0800 	mov.w	r8, #0
10000d6a:	46ab      	mov	fp, r5
10000d6c:	4f27      	ldr	r7, [pc, #156]	; (10000e0c <arm_core_mpu_mark_areas_for_dynamic_regions+0xb0>)
10000d6e:	45d0      	cmp	r8, sl
10000d70:	da1b      	bge.n	10000daa <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
10000d72:	f8d6 9004 	ldr.w	r9, [r6, #4]
10000d76:	f1b9 0f00 	cmp.w	r9, #0
10000d7a:	d03f      	beq.n	10000dfc <arm_core_mpu_mark_areas_for_dynamic_regions+0xa0>
10000d7c:	6831      	ldr	r1, [r6, #0]
10000d7e:	4608      	mov	r0, r1
10000d80:	9101      	str	r1, [sp, #4]
10000d82:	f002 fa48 	bl	10003216 <arm_cmse_mpu_region_get>
10000d86:	9901      	ldr	r1, [sp, #4]
10000d88:	4604      	mov	r4, r0
10000d8a:	eb09 0001 	add.w	r0, r9, r1
10000d8e:	3801      	subs	r0, #1
10000d90:	f002 fa41 	bl	10003216 <arm_cmse_mpu_region_get>
10000d94:	4284      	cmp	r4, r0
10000d96:	f04f 0214 	mov.w	r2, #20
10000d9a:	4b1d      	ldr	r3, [pc, #116]	; (10000e10 <arm_core_mpu_mark_areas_for_dynamic_regions+0xb4>)
10000d9c:	d008      	beq.n	10000db0 <arm_core_mpu_mark_areas_for_dynamic_regions+0x54>
10000d9e:	fb02 f308 	mul.w	r3, r2, r8
10000da2:	f06f 0215 	mvn.w	r2, #21
10000da6:	f84b 2003 	str.w	r2, [fp, r3]
10000daa:	b003      	add	sp, #12
10000dac:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
10000db0:	f114 0f16 	cmn.w	r4, #22
10000db4:	602c      	str	r4, [r5, #0]
10000db6:	d0f8      	beq.n	10000daa <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
10000db8:	7819      	ldrb	r1, [r3, #0]
10000dba:	42a1      	cmp	r1, r4
10000dbc:	ddf5      	ble.n	10000daa <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
10000dbe:	fb02 b008 	mla	r0, r2, r8, fp
10000dc2:	f8c7 4098 	str.w	r4, [r7, #152]	; 0x98
10000dc6:	f8c7 4098 	str.w	r4, [r7, #152]	; 0x98
10000dca:	f8d7 409c 	ldr.w	r4, [r7, #156]	; 0x9c
10000dce:	f100 0108 	add.w	r1, r0, #8
10000dd2:	7b00      	ldrb	r0, [r0, #12]
10000dd4:	f364 0004 	bfi	r0, r4, #0, #5
10000dd8:	7108      	strb	r0, [r1, #4]
10000dda:	f8d7 00a0 	ldr.w	r0, [r7, #160]	; 0xa0
10000dde:	790c      	ldrb	r4, [r1, #4]
10000de0:	0840      	lsrs	r0, r0, #1
10000de2:	f360 1447 	bfi	r4, r0, #5, #3
10000de6:	710c      	strb	r4, [r1, #4]
10000de8:	f8d7 109c 	ldr.w	r1, [r7, #156]	; 0x9c
10000dec:	f021 011f 	bic.w	r1, r1, #31
10000df0:	6069      	str	r1, [r5, #4]
10000df2:	f8d7 10a0 	ldr.w	r1, [r7, #160]	; 0xa0
10000df6:	f021 011f 	bic.w	r1, r1, #31
10000dfa:	6129      	str	r1, [r5, #16]
10000dfc:	f108 0801 	add.w	r8, r8, #1
10000e00:	3514      	adds	r5, #20
10000e02:	360c      	adds	r6, #12
10000e04:	e7b3      	b.n	10000d6e <arm_core_mpu_mark_areas_for_dynamic_regions+0x12>
10000e06:	bf00      	nop
10000e08:	300001fc 	.word	0x300001fc
10000e0c:	e000ed00 	.word	0xe000ed00
10000e10:	30000314 	.word	0x30000314

10000e14 <z_arm_mpu_init>:
10000e14:	b5f0      	push	{r4, r5, r6, r7, lr}
10000e16:	4941      	ldr	r1, [pc, #260]	; (10000f1c <z_arm_mpu_init+0x108>)
10000e18:	4c41      	ldr	r4, [pc, #260]	; (10000f20 <z_arm_mpu_init+0x10c>)
10000e1a:	f8d1 3090 	ldr.w	r3, [r1, #144]	; 0x90
10000e1e:	6825      	ldr	r5, [r4, #0]
10000e20:	f3c3 2307 	ubfx	r3, r3, #8, #8
10000e24:	429d      	cmp	r5, r3
10000e26:	b087      	sub	sp, #28
10000e28:	d875      	bhi.n	10000f16 <z_arm_mpu_init+0x102>
10000e2a:	2000      	movs	r0, #0
10000e2c:	f7ff ff82 	bl	10000d34 <arm_core_mpu_disable>
10000e30:	4b3c      	ldr	r3, [pc, #240]	; (10000f24 <z_arm_mpu_init+0x110>)
10000e32:	f8c1 30c0 	str.w	r3, [r1, #192]	; 0xc0
10000e36:	4285      	cmp	r5, r0
10000e38:	d116      	bne.n	10000e68 <z_arm_mpu_init+0x54>
10000e3a:	4c3b      	ldr	r4, [pc, #236]	; (10000f28 <z_arm_mpu_init+0x114>)
10000e3c:	a801      	add	r0, sp, #4
10000e3e:	7025      	strb	r5, [r4, #0]
10000e40:	f7ff fb58 	bl	100004f4 <mem_attr_get_regions>
10000e44:	2500      	movs	r5, #0
10000e46:	4606      	mov	r6, r0
10000e48:	4f38      	ldr	r7, [pc, #224]	; (10000f2c <z_arm_mpu_init+0x118>)
10000e4a:	42ae      	cmp	r6, r5
10000e4c:	d113      	bne.n	10000e76 <z_arm_mpu_init+0x62>
10000e4e:	2000      	movs	r0, #0
10000e50:	7823      	ldrb	r3, [r4, #0]
10000e52:	4932      	ldr	r1, [pc, #200]	; (10000f1c <z_arm_mpu_init+0x108>)
10000e54:	f8d1 2090 	ldr.w	r2, [r1, #144]	; 0x90
10000e58:	f3c2 2207 	ubfx	r2, r2, #8, #8
10000e5c:	4293      	cmp	r3, r2
10000e5e:	db54      	blt.n	10000f0a <z_arm_mpu_init+0xf6>
10000e60:	f7ff ff5c 	bl	10000d1c <arm_core_mpu_enable>
10000e64:	2000      	movs	r0, #0
10000e66:	e02f      	b.n	10000ec8 <z_arm_mpu_init+0xb4>
10000e68:	6861      	ldr	r1, [r4, #4]
10000e6a:	eb01 1100 	add.w	r1, r1, r0, lsl #4
10000e6e:	f7ff fe85 	bl	10000b7c <region_init>
10000e72:	3001      	adds	r0, #1
10000e74:	e7df      	b.n	10000e36 <z_arm_mpu_init+0x22>
10000e76:	9901      	ldr	r1, [sp, #4]
10000e78:	0128      	lsls	r0, r5, #4
10000e7a:	eb01 1305 	add.w	r3, r1, r5, lsl #4
10000e7e:	68da      	ldr	r2, [r3, #12]
10000e80:	403a      	ands	r2, r7
10000e82:	f5b2 1f00 	cmp.w	r2, #2097152	; 0x200000
10000e86:	d021      	beq.n	10000ecc <z_arm_mpu_init+0xb8>
10000e88:	f5b2 0f80 	cmp.w	r2, #4194304	; 0x400000
10000e8c:	d02b      	beq.n	10000ee6 <z_arm_mpu_init+0xd2>
10000e8e:	f5b2 1f80 	cmp.w	r2, #1048576	; 0x100000
10000e92:	d138      	bne.n	10000f06 <z_arm_mpu_init+0xf2>
10000e94:	685a      	ldr	r2, [r3, #4]
10000e96:	689b      	ldr	r3, [r3, #8]
10000e98:	5809      	ldr	r1, [r1, r0]
10000e9a:	3b01      	subs	r3, #1
10000e9c:	f022 001f 	bic.w	r0, r2, #31
10000ea0:	4403      	add	r3, r0
10000ea2:	2001      	movs	r0, #1
10000ea4:	4684      	mov	ip, r0
10000ea6:	f023 031f 	bic.w	r3, r3, #31
10000eaa:	ea40 104c 	orr.w	r0, r0, ip, lsl #5
10000eae:	e9cd 2102 	strd	r2, r1, [sp, #8]
10000eb2:	f88d 0010 	strb.w	r0, [sp, #16]
10000eb6:	a902      	add	r1, sp, #8
10000eb8:	7820      	ldrb	r0, [r4, #0]
10000eba:	9305      	str	r3, [sp, #20]
10000ebc:	f7ff fe78 	bl	10000bb0 <region_allocate_and_init>
10000ec0:	2800      	cmp	r0, #0
10000ec2:	da1d      	bge.n	10000f00 <z_arm_mpu_init+0xec>
10000ec4:	f06f 0015 	mvn.w	r0, #21
10000ec8:	b007      	add	sp, #28
10000eca:	bdf0      	pop	{r4, r5, r6, r7, pc}
10000ecc:	685a      	ldr	r2, [r3, #4]
10000ece:	689b      	ldr	r3, [r3, #8]
10000ed0:	5809      	ldr	r1, [r1, r0]
10000ed2:	3b01      	subs	r3, #1
10000ed4:	f022 001f 	bic.w	r0, r2, #31
10000ed8:	4403      	add	r3, r0
10000eda:	f04f 0c02 	mov.w	ip, #2
10000ede:	2001      	movs	r0, #1
10000ee0:	f023 031f 	bic.w	r3, r3, #31
10000ee4:	e7e1      	b.n	10000eaa <z_arm_mpu_init+0x96>
10000ee6:	685a      	ldr	r2, [r3, #4]
10000ee8:	689b      	ldr	r3, [r3, #8]
10000eea:	5809      	ldr	r1, [r1, r0]
10000eec:	3b01      	subs	r3, #1
10000eee:	f022 001f 	bic.w	r0, r2, #31
10000ef2:	4403      	add	r3, r0
10000ef4:	f04f 0c00 	mov.w	ip, #0
10000ef8:	2006      	movs	r0, #6
10000efa:	f023 031f 	bic.w	r3, r3, #31
10000efe:	e7d4      	b.n	10000eaa <z_arm_mpu_init+0x96>
10000f00:	7823      	ldrb	r3, [r4, #0]
10000f02:	3301      	adds	r3, #1
10000f04:	7023      	strb	r3, [r4, #0]
10000f06:	3501      	adds	r5, #1
10000f08:	e79f      	b.n	10000e4a <z_arm_mpu_init+0x36>
10000f0a:	f8c1 3098 	str.w	r3, [r1, #152]	; 0x98
10000f0e:	f8c1 00a0 	str.w	r0, [r1, #160]	; 0xa0
10000f12:	3301      	adds	r3, #1
10000f14:	e79e      	b.n	10000e54 <z_arm_mpu_init+0x40>
10000f16:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
10000f1a:	e7d5      	b.n	10000ec8 <z_arm_mpu_init+0xb4>
10000f1c:	e000ed00 	.word	0xe000ed00
10000f20:	100040a8 	.word	0x100040a8
10000f24:	0044ffaa 	.word	0x0044ffaa
10000f28:	30000314 	.word	0x30000314
10000f2c:	fff00000 	.word	0xfff00000

10000f30 <z_impl_zephyr_fputc>:
10000f30:	b508      	push	{r3, lr}
10000f32:	4b02      	ldr	r3, [pc, #8]	; (10000f3c <z_impl_zephyr_fputc+0xc>)
10000f34:	681b      	ldr	r3, [r3, #0]
10000f36:	4798      	blx	r3
10000f38:	2000      	movs	r0, #0
10000f3a:	bd08      	pop	{r3, pc}
10000f3c:	30000210 	.word	0x30000210

10000f40 <__stdout_hook_install>:
10000f40:	4b03      	ldr	r3, [pc, #12]	; (10000f50 <__stdout_hook_install+0x10>)
10000f42:	4a04      	ldr	r2, [pc, #16]	; (10000f54 <__stdout_hook_install+0x14>)
10000f44:	6018      	str	r0, [r3, #0]
10000f46:	7893      	ldrb	r3, [r2, #2]
10000f48:	f043 0302 	orr.w	r3, r3, #2
10000f4c:	7093      	strb	r3, [r2, #2]
10000f4e:	4770      	bx	lr
10000f50:	30000210 	.word	0x30000210
10000f54:	30000008 	.word	0x30000008

10000f58 <malloc_prepare>:
10000f58:	b508      	push	{r3, lr}
10000f5a:	4906      	ldr	r1, [pc, #24]	; (10000f74 <malloc_prepare+0x1c>)
10000f5c:	4806      	ldr	r0, [pc, #24]	; (10000f78 <malloc_prepare+0x20>)
10000f5e:	f021 0107 	bic.w	r1, r1, #7
10000f62:	f1c1 5240 	rsb	r2, r1, #805306368	; 0x30000000
10000f66:	f502 3240 	add.w	r2, r2, #196608	; 0x30000
10000f6a:	f002 f8e1 	bl	10003130 <sys_heap_init>
10000f6e:	2000      	movs	r0, #0
10000f70:	bd08      	pop	{r3, pc}
10000f72:	bf00      	nop
10000f74:	3000109f 	.word	0x3000109f
10000f78:	30000214 	.word	0x30000214

10000f7c <nxp_lpc55xxx_init>:
10000f7c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
10000f7e:	f04f 32ff 	mov.w	r2, #4294967295	; 0xffffffff
10000f82:	2620      	movs	r6, #32
10000f84:	f04f 44a0 	mov.w	r4, #1342177280	; 0x50000000
10000f88:	4b3b      	ldr	r3, [pc, #236]	; (10001078 <nxp_lpc55xxx_init+0xfc>)
10000f8a:	4d3c      	ldr	r5, [pc, #240]	; (1000107c <nxp_lpc55xxx_init+0x100>)
10000f8c:	629a      	str	r2, [r3, #40]	; 0x28
10000f8e:	483c      	ldr	r0, [pc, #240]	; (10001080 <nxp_lpc55xxx_init+0x104>)
10000f90:	62da      	str	r2, [r3, #44]	; 0x2c
10000f92:	f8c5 60c8 	str.w	r6, [r5, #200]	; 0xc8
10000f96:	f000 fb9b 	bl	100016d0 <CLOCK_SetupFROClocking>
10000f9a:	483a      	ldr	r0, [pc, #232]	; (10001084 <nxp_lpc55xxx_init+0x108>)
10000f9c:	f000 fb5e 	bl	1000165c <CLOCK_AttachClk>
10000fa0:	f8d4 3a18 	ldr.w	r3, [r4, #2584]	; 0xa18
10000fa4:	4a38      	ldr	r2, [pc, #224]	; (10001088 <nxp_lpc55xxx_init+0x10c>)
10000fa6:	4333      	orrs	r3, r6
10000fa8:	f8c4 3a18 	str.w	r3, [r4, #2584]	; 0xa18
10000fac:	6a13      	ldr	r3, [r2, #32]
10000fae:	4f37      	ldr	r7, [pc, #220]	; (1000108c <nxp_lpc55xxx_init+0x110>)
10000fb0:	f043 7380 	orr.w	r3, r3, #16777216	; 0x1000000
10000fb4:	4836      	ldr	r0, [pc, #216]	; (10001090 <nxp_lpc55xxx_init+0x114>)
10000fb6:	6213      	str	r3, [r2, #32]
10000fb8:	6038      	str	r0, [r7, #0]
10000fba:	f000 feeb 	bl	10001d94 <POWER_SetVoltageForFreq>
10000fbe:	6838      	ldr	r0, [r7, #0]
10000fc0:	f000 fbc0 	bl	10001744 <CLOCK_SetFLASHAccessCyclesForFreq>
10000fc4:	4833      	ldr	r0, [pc, #204]	; (10001094 <nxp_lpc55xxx_init+0x118>)
10000fc6:	f000 fc43 	bl	10001850 <CLOCK_SetupExtClocking>
10000fca:	f240 200d 	movw	r0, #525	; 0x20d
10000fce:	f000 fb45 	bl	1000165c <CLOCK_AttachClk>
10000fd2:	f44f 6380 	mov.w	r3, #1024	; 0x400
10000fd6:	4830      	ldr	r0, [pc, #192]	; (10001098 <nxp_lpc55xxx_init+0x11c>)
10000fd8:	f8c5 30c8 	str.w	r3, [r5, #200]	; 0xc8
10000fdc:	f000 fddc 	bl	10001b98 <CLOCK_SetPLL1Freq>
10000fe0:	482e      	ldr	r0, [pc, #184]	; (1000109c <nxp_lpc55xxx_init+0x120>)
10000fe2:	f000 fb3b 	bl	1000165c <CLOCK_AttachClk>
10000fe6:	2200      	movs	r2, #0
10000fe8:	2101      	movs	r1, #1
10000fea:	4630      	mov	r0, r6
10000fec:	f002 fc0d 	bl	1000380a <CLOCK_SetClkDiv>
10000ff0:	f44f 5300 	mov.w	r3, #8192	; 0x2000
10000ff4:	f44f 7046 	mov.w	r0, #792	; 0x318
10000ff8:	f8c4 3220 	str.w	r3, [r4, #544]	; 0x220
10000ffc:	f000 fb2e 	bl	1000165c <CLOCK_AttachClk>
10001000:	f240 401c 	movw	r0, #1052	; 0x41c
10001004:	f000 fb2a 	bl	1000165c <CLOCK_AttachClk>
10001008:	f8d4 3a18 	ldr.w	r3, [r4, #2584]	; 0xa18
1000100c:	f240 4003 	movw	r0, #1027	; 0x403
10001010:	f043 0340 	orr.w	r3, r3, #64	; 0x40
10001014:	f8c4 3a18 	str.w	r3, [r4, #2584]	; 0xa18
10001018:	f04f 6380 	mov.w	r3, #67108864	; 0x4000000
1000101c:	f8c4 3220 	str.w	r3, [r4, #544]	; 0x220
10001020:	f000 fb1c 	bl	1000165c <CLOCK_AttachClk>
10001024:	f240 4004 	movw	r0, #1028	; 0x404
10001028:	f000 fb18 	bl	1000165c <CLOCK_AttachClk>
1000102c:	f240 4005 	movw	r0, #1029	; 0x405
10001030:	f000 fb14 	bl	1000165c <CLOCK_AttachClk>
10001034:	f240 4006 	movw	r0, #1030	; 0x406
10001038:	f000 fb10 	bl	1000165c <CLOCK_AttachClk>
1000103c:	f240 4007 	movw	r0, #1031	; 0x407
10001040:	f000 fb0c 	bl	1000165c <CLOCK_AttachClk>
10001044:	f240 201a 	movw	r0, #538	; 0x21a
10001048:	f000 fb08 	bl	1000165c <CLOCK_AttachClk>
1000104c:	f240 201b 	movw	r0, #539	; 0x21b
10001050:	f000 fb04 	bl	1000165c <CLOCK_AttachClk>
10001054:	2201      	movs	r2, #1
10001056:	2108      	movs	r1, #8
10001058:	2025      	movs	r0, #37	; 0x25
1000105a:	f002 fbd6 	bl	1000380a <CLOCK_SetClkDiv>
1000105e:	f240 1011 	movw	r0, #273	; 0x111
10001062:	f000 fafb 	bl	1000165c <CLOCK_AttachClk>
10001066:	f44f 2300 	mov.w	r3, #524288	; 0x80000
1000106a:	480d      	ldr	r0, [pc, #52]	; (100010a0 <nxp_lpc55xxx_init+0x124>)
1000106c:	f8c5 30c8 	str.w	r3, [r5, #200]	; 0xc8
10001070:	f000 ff26 	bl	10001ec0 <PINT_Init>
10001074:	2000      	movs	r0, #0
10001076:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
10001078:	e000ed00 	.word	0xe000ed00
1000107c:	50020000 	.word	0x50020000
10001080:	00b71b00 	.word	0x00b71b00
10001084:	00109108 	.word	0x00109108
10001088:	50013000 	.word	0x50013000
1000108c:	3000001c 	.word	0x3000001c
10001090:	08954400 	.word	0x08954400
10001094:	00f42400 	.word	0x00f42400
10001098:	100040d0 	.word	0x100040d0
1000109c:	00309108 	.word	0x00309108
100010a0:	50004000 	.word	0x50004000

100010a4 <intc_nxp_pint_init>:
100010a4:	b510      	push	{r4, lr}
100010a6:	2200      	movs	r2, #0
100010a8:	2102      	movs	r1, #2
100010aa:	2004      	movs	r0, #4
100010ac:	f7ff fcac 	bl	10000a08 <z_arm_irq_priority_set>
100010b0:	2004      	movs	r0, #4
100010b2:	f7ff fc9b 	bl	100009ec <arch_irq_enable>
100010b6:	2304      	movs	r3, #4
100010b8:	4c2b      	ldr	r4, [pc, #172]	; (10001168 <intc_nxp_pint_init+0xc4>)
100010ba:	2200      	movs	r2, #0
100010bc:	2102      	movs	r1, #2
100010be:	2005      	movs	r0, #5
100010c0:	7263      	strb	r3, [r4, #9]
100010c2:	f7ff fca1 	bl	10000a08 <z_arm_irq_priority_set>
100010c6:	2005      	movs	r0, #5
100010c8:	f7ff fc90 	bl	100009ec <arch_irq_enable>
100010cc:	2305      	movs	r3, #5
100010ce:	2200      	movs	r2, #0
100010d0:	2102      	movs	r1, #2
100010d2:	2006      	movs	r0, #6
100010d4:	7563      	strb	r3, [r4, #21]
100010d6:	f7ff fc97 	bl	10000a08 <z_arm_irq_priority_set>
100010da:	2006      	movs	r0, #6
100010dc:	f7ff fc86 	bl	100009ec <arch_irq_enable>
100010e0:	2306      	movs	r3, #6
100010e2:	2200      	movs	r2, #0
100010e4:	2102      	movs	r1, #2
100010e6:	2007      	movs	r0, #7
100010e8:	f884 3021 	strb.w	r3, [r4, #33]	; 0x21
100010ec:	f7ff fc8c 	bl	10000a08 <z_arm_irq_priority_set>
100010f0:	2007      	movs	r0, #7
100010f2:	f7ff fc7b 	bl	100009ec <arch_irq_enable>
100010f6:	2307      	movs	r3, #7
100010f8:	2200      	movs	r2, #0
100010fa:	2102      	movs	r1, #2
100010fc:	2020      	movs	r0, #32
100010fe:	f884 302d 	strb.w	r3, [r4, #45]	; 0x2d
10001102:	f7ff fc81 	bl	10000a08 <z_arm_irq_priority_set>
10001106:	2020      	movs	r0, #32
10001108:	f7ff fc70 	bl	100009ec <arch_irq_enable>
1000110c:	2320      	movs	r3, #32
1000110e:	2200      	movs	r2, #0
10001110:	2102      	movs	r1, #2
10001112:	2021      	movs	r0, #33	; 0x21
10001114:	f884 3039 	strb.w	r3, [r4, #57]	; 0x39
10001118:	f7ff fc76 	bl	10000a08 <z_arm_irq_priority_set>
1000111c:	2021      	movs	r0, #33	; 0x21
1000111e:	f7ff fc65 	bl	100009ec <arch_irq_enable>
10001122:	2321      	movs	r3, #33	; 0x21
10001124:	2200      	movs	r2, #0
10001126:	2102      	movs	r1, #2
10001128:	2022      	movs	r0, #34	; 0x22
1000112a:	f884 3045 	strb.w	r3, [r4, #69]	; 0x45
1000112e:	f7ff fc6b 	bl	10000a08 <z_arm_irq_priority_set>
10001132:	2022      	movs	r0, #34	; 0x22
10001134:	f7ff fc5a 	bl	100009ec <arch_irq_enable>
10001138:	2322      	movs	r3, #34	; 0x22
1000113a:	2200      	movs	r2, #0
1000113c:	2102      	movs	r1, #2
1000113e:	2023      	movs	r0, #35	; 0x23
10001140:	f884 3051 	strb.w	r3, [r4, #81]	; 0x51
10001144:	f7ff fc60 	bl	10000a08 <z_arm_irq_priority_set>
10001148:	2023      	movs	r0, #35	; 0x23
1000114a:	f7ff fc4f 	bl	100009ec <arch_irq_enable>
1000114e:	2323      	movs	r3, #35	; 0x23
10001150:	4806      	ldr	r0, [pc, #24]	; (1000116c <intc_nxp_pint_init+0xc8>)
10001152:	f884 305d 	strb.w	r3, [r4, #93]	; 0x5d
10001156:	f000 feb3 	bl	10001ec0 <PINT_Init>
1000115a:	2240      	movs	r2, #64	; 0x40
1000115c:	21ff      	movs	r1, #255	; 0xff
1000115e:	4804      	ldr	r0, [pc, #16]	; (10001170 <intc_nxp_pint_init+0xcc>)
10001160:	f002 fdd1 	bl	10003d06 <memset>
10001164:	2000      	movs	r0, #0
10001166:	bd10      	pop	{r4, pc}
10001168:	30000220 	.word	0x30000220
1000116c:	50004000 	.word	0x50004000
10001170:	30000316 	.word	0x30000316

10001174 <nxp_pint_isr>:
10001174:	b510      	push	{r4, lr}
10001176:	4604      	mov	r4, r0
10001178:	7801      	ldrb	r1, [r0, #0]
1000117a:	480a      	ldr	r0, [pc, #40]	; (100011a4 <nxp_pint_isr+0x30>)
1000117c:	f002 fb9a 	bl	100038b4 <PINT_PinInterruptClrStatus>
10001180:	220c      	movs	r2, #12
10001182:	7823      	ldrb	r3, [r4, #0]
10001184:	4908      	ldr	r1, [pc, #32]	; (100011a8 <nxp_pint_isr+0x34>)
10001186:	4353      	muls	r3, r2
10001188:	18ca      	adds	r2, r1, r3
1000118a:	7a10      	ldrb	r0, [r2, #8]
1000118c:	0644      	lsls	r4, r0, #25
1000118e:	d507      	bpl.n	100011a0 <nxp_pint_isr+0x2c>
10001190:	58cb      	ldr	r3, [r1, r3]
10001192:	b12b      	cbz	r3, 100011a0 <nxp_pint_isr+0x2c>
10001194:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
10001198:	6851      	ldr	r1, [r2, #4]
1000119a:	f000 003f 	and.w	r0, r0, #63	; 0x3f
1000119e:	4718      	bx	r3
100011a0:	bd10      	pop	{r4, pc}
100011a2:	bf00      	nop
100011a4:	50004000 	.word	0x50004000
100011a8:	30000220 	.word	0x30000220

100011ac <nxp_pint_pin_enable>:
100011ac:	2840      	cmp	r0, #64	; 0x40
100011ae:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
100011b0:	4607      	mov	r7, r0
100011b2:	460e      	mov	r6, r1
100011b4:	d833      	bhi.n	1000121e <nxp_pint_pin_enable+0x72>
100011b6:	4a1b      	ldr	r2, [pc, #108]	; (10001224 <nxp_pint_pin_enable+0x78>)
100011b8:	4b1b      	ldr	r3, [pc, #108]	; (10001228 <nxp_pint_pin_enable+0x7c>)
100011ba:	5c14      	ldrb	r4, [r2, r0]
100011bc:	2cff      	cmp	r4, #255	; 0xff
100011be:	d10e      	bne.n	100011de <nxp_pint_pin_enable+0x32>
100011c0:	2400      	movs	r4, #0
100011c2:	210c      	movs	r1, #12
100011c4:	fb01 3004 	mla	r0, r1, r4, r3
100011c8:	7a00      	ldrb	r0, [r0, #8]
100011ca:	0640      	lsls	r0, r0, #25
100011cc:	d505      	bpl.n	100011da <nxp_pint_pin_enable+0x2e>
100011ce:	3401      	adds	r4, #1
100011d0:	2c08      	cmp	r4, #8
100011d2:	d1f7      	bne.n	100011c4 <nxp_pint_pin_enable+0x18>
100011d4:	f06f 000f 	mvn.w	r0, #15
100011d8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
100011da:	b2e4      	uxtb	r4, r4
100011dc:	55d4      	strb	r4, [r2, r7]
100011de:	220c      	movs	r2, #12
100011e0:	fb02 3304 	mla	r3, r2, r4, r3
100011e4:	7a1a      	ldrb	r2, [r3, #8]
100011e6:	f007 053f 	and.w	r5, r7, #63	; 0x3f
100011ea:	f022 027f 	bic.w	r2, r2, #127	; 0x7f
100011ee:	f045 0540 	orr.w	r5, r5, #64	; 0x40
100011f2:	4315      	orrs	r5, r2
100011f4:	721d      	strb	r5, [r3, #8]
100011f6:	480d      	ldr	r0, [pc, #52]	; (1000122c <nxp_pint_pin_enable+0x80>)
100011f8:	f000 fec2 	bl	10001f80 <INPUTMUX_Init>
100011fc:	4621      	mov	r1, r4
100011fe:	f107 6240 	add.w	r2, r7, #201326592	; 0xc000000
10001202:	480a      	ldr	r0, [pc, #40]	; (1000122c <nxp_pint_pin_enable+0x80>)
10001204:	f002 fb61 	bl	100038ca <INPUTMUX_AttachSignal>
10001208:	4808      	ldr	r0, [pc, #32]	; (1000122c <nxp_pint_pin_enable+0x80>)
1000120a:	f002 fb65 	bl	100038d8 <INPUTMUX_Deinit>
1000120e:	4808      	ldr	r0, [pc, #32]	; (10001230 <nxp_pint_pin_enable+0x84>)
10001210:	2300      	movs	r3, #0
10001212:	4632      	mov	r2, r6
10001214:	4621      	mov	r1, r4
10001216:	f000 fe8b 	bl	10001f30 <PINT_PinInterruptConfig>
1000121a:	2000      	movs	r0, #0
1000121c:	e7dc      	b.n	100011d8 <nxp_pint_pin_enable+0x2c>
1000121e:	f06f 0015 	mvn.w	r0, #21
10001222:	e7d9      	b.n	100011d8 <nxp_pint_pin_enable+0x2c>
10001224:	30000316 	.word	0x30000316
10001228:	30000220 	.word	0x30000220
1000122c:	50006000 	.word	0x50006000
10001230:	50004000 	.word	0x50004000

10001234 <nxp_pint_pin_disable>:
10001234:	2840      	cmp	r0, #64	; 0x40
10001236:	d810      	bhi.n	1000125a <nxp_pint_pin_disable+0x26>
10001238:	4b08      	ldr	r3, [pc, #32]	; (1000125c <nxp_pint_pin_disable+0x28>)
1000123a:	5c19      	ldrb	r1, [r3, r0]
1000123c:	29ff      	cmp	r1, #255	; 0xff
1000123e:	d00c      	beq.n	1000125a <nxp_pint_pin_disable+0x26>
10001240:	220c      	movs	r2, #12
10001242:	4b07      	ldr	r3, [pc, #28]	; (10001260 <nxp_pint_pin_disable+0x2c>)
10001244:	4807      	ldr	r0, [pc, #28]	; (10001264 <nxp_pint_pin_disable+0x30>)
10001246:	fb02 3301 	mla	r3, r2, r1, r3
1000124a:	7a1a      	ldrb	r2, [r3, #8]
1000124c:	f36f 1286 	bfc	r2, #6, #1
10001250:	721a      	strb	r2, [r3, #8]
10001252:	2300      	movs	r3, #0
10001254:	461a      	mov	r2, r3
10001256:	f000 be6b 	b.w	10001f30 <PINT_PinInterruptConfig>
1000125a:	4770      	bx	lr
1000125c:	30000316 	.word	0x30000316
10001260:	30000220 	.word	0x30000220
10001264:	50004000 	.word	0x50004000

10001268 <nxp_pint_pin_set_callback>:
10001268:	2840      	cmp	r0, #64	; 0x40
1000126a:	b510      	push	{r4, lr}
1000126c:	d80b      	bhi.n	10001286 <nxp_pint_pin_set_callback+0x1e>
1000126e:	4b07      	ldr	r3, [pc, #28]	; (1000128c <nxp_pint_pin_set_callback+0x24>)
10001270:	5c1b      	ldrb	r3, [r3, r0]
10001272:	2bff      	cmp	r3, #255	; 0xff
10001274:	d007      	beq.n	10001286 <nxp_pint_pin_set_callback+0x1e>
10001276:	240c      	movs	r4, #12
10001278:	4363      	muls	r3, r4
1000127a:	4805      	ldr	r0, [pc, #20]	; (10001290 <nxp_pint_pin_set_callback+0x28>)
1000127c:	18c4      	adds	r4, r0, r3
1000127e:	50c1      	str	r1, [r0, r3]
10001280:	2000      	movs	r0, #0
10001282:	6062      	str	r2, [r4, #4]
10001284:	bd10      	pop	{r4, pc}
10001286:	f06f 0015 	mvn.w	r0, #21
1000128a:	e7fb      	b.n	10001284 <nxp_pint_pin_set_callback+0x1c>
1000128c:	30000316 	.word	0x30000316
10001290:	30000220 	.word	0x30000220

10001294 <uart_console_init>:
10001294:	b508      	push	{r3, lr}
10001296:	4807      	ldr	r0, [pc, #28]	; (100012b4 <uart_console_init+0x20>)
10001298:	f002 fc4d 	bl	10003b36 <z_impl_device_is_ready>
1000129c:	b138      	cbz	r0, 100012ae <uart_console_init+0x1a>
1000129e:	4806      	ldr	r0, [pc, #24]	; (100012b8 <uart_console_init+0x24>)
100012a0:	f7ff fe4e 	bl	10000f40 <__stdout_hook_install>
100012a4:	4804      	ldr	r0, [pc, #16]	; (100012b8 <uart_console_init+0x24>)
100012a6:	f7ff f8ed 	bl	10000484 <__printk_hook_install>
100012aa:	2000      	movs	r0, #0
100012ac:	bd08      	pop	{r3, pc}
100012ae:	f06f 0012 	mvn.w	r0, #18
100012b2:	e7fb      	b.n	100012ac <uart_console_init+0x18>
100012b4:	10003e98 	.word	0x10003e98
100012b8:	100012bd 	.word	0x100012bd

100012bc <console_out>:
100012bc:	280a      	cmp	r0, #10
100012be:	b538      	push	{r3, r4, r5, lr}
100012c0:	4604      	mov	r4, r0
100012c2:	4d07      	ldr	r5, [pc, #28]	; (100012e0 <console_out+0x24>)
100012c4:	d104      	bne.n	100012d0 <console_out+0x14>
100012c6:	68ab      	ldr	r3, [r5, #8]
100012c8:	210d      	movs	r1, #13
100012ca:	4628      	mov	r0, r5
100012cc:	685b      	ldr	r3, [r3, #4]
100012ce:	4798      	blx	r3
100012d0:	68ab      	ldr	r3, [r5, #8]
100012d2:	4803      	ldr	r0, [pc, #12]	; (100012e0 <console_out+0x24>)
100012d4:	685b      	ldr	r3, [r3, #4]
100012d6:	b2e1      	uxtb	r1, r4
100012d8:	4798      	blx	r3
100012da:	4620      	mov	r0, r4
100012dc:	bd38      	pop	{r3, r4, r5, pc}
100012de:	bf00      	nop
100012e0:	10003e98 	.word	0x10003e98

100012e4 <gpio_mcux_lpc_pin_interrupt_configure>:
100012e4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
100012e6:	460d      	mov	r5, r1
100012e8:	6841      	ldr	r1, [r0, #4]
100012ea:	0257      	lsls	r7, r2, #9
100012ec:	4606      	mov	r6, r0
100012ee:	684c      	ldr	r4, [r1, #4]
100012f0:	6908      	ldr	r0, [r1, #16]
100012f2:	d511      	bpl.n	10001318 <gpio_mcux_lpc_pin_interrupt_configure+0x34>
100012f4:	f500 6700 	add.w	r7, r0, #2048	; 0x800
100012f8:	f854 4027 	ldr.w	r4, [r4, r7, lsl #2]
100012fc:	40ec      	lsrs	r4, r5
100012fe:	07e4      	lsls	r4, r4, #31
10001300:	d407      	bmi.n	10001312 <gpio_mcux_lpc_pin_interrupt_configure+0x2e>
10001302:	7a09      	ldrb	r1, [r1, #8]
10001304:	b929      	cbnz	r1, 10001312 <gpio_mcux_lpc_pin_interrupt_configure+0x2e>
10001306:	f5b2 0f80 	cmp.w	r2, #4194304	; 0x400000
1000130a:	d018      	beq.n	1000133e <gpio_mcux_lpc_pin_interrupt_configure+0x5a>
1000130c:	f1b2 7fa0 	cmp.w	r2, #20971520	; 0x1400000
10001310:	d01d      	beq.n	1000134e <gpio_mcux_lpc_pin_interrupt_configure+0x6a>
10001312:	f06f 0085 	mvn.w	r0, #133	; 0x85
10001316:	e011      	b.n	1000133c <gpio_mcux_lpc_pin_interrupt_configure+0x58>
10001318:	7a0c      	ldrb	r4, [r1, #8]
1000131a:	2c00      	cmp	r4, #0
1000131c:	d1f9      	bne.n	10001312 <gpio_mcux_lpc_pin_interrupt_configure+0x2e>
1000131e:	f5b2 0f80 	cmp.w	r2, #4194304	; 0x400000
10001322:	d00c      	beq.n	1000133e <gpio_mcux_lpc_pin_interrupt_configure+0x5a>
10001324:	f1b2 7fa0 	cmp.w	r2, #20971520	; 0x1400000
10001328:	d011      	beq.n	1000134e <gpio_mcux_lpc_pin_interrupt_configure+0x6a>
1000132a:	f5b2 1f00 	cmp.w	r2, #2097152	; 0x200000
1000132e:	d1f0      	bne.n	10001312 <gpio_mcux_lpc_pin_interrupt_configure+0x2e>
10001330:	eb05 1040 	add.w	r0, r5, r0, lsl #5
10001334:	b2c0      	uxtb	r0, r0
10001336:	f7ff ff7d 	bl	10001234 <nxp_pint_pin_disable>
1000133a:	4620      	mov	r0, r4
1000133c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
1000133e:	f1b3 6f80 	cmp.w	r3, #67108864	; 0x4000000
10001342:	d01d      	beq.n	10001380 <gpio_mcux_lpc_pin_interrupt_configure+0x9c>
10001344:	f1b3 7f00 	cmp.w	r3, #33554432	; 0x2000000
10001348:	d1e3      	bne.n	10001312 <gpio_mcux_lpc_pin_interrupt_configure+0x2e>
1000134a:	2110      	movs	r1, #16
1000134c:	e007      	b.n	1000135e <gpio_mcux_lpc_pin_interrupt_configure+0x7a>
1000134e:	f1b3 6f80 	cmp.w	r3, #67108864	; 0x4000000
10001352:	d017      	beq.n	10001384 <gpio_mcux_lpc_pin_interrupt_configure+0xa0>
10001354:	f1b3 7f00 	cmp.w	r3, #33554432	; 0x2000000
10001358:	bf0c      	ite	eq
1000135a:	2102      	moveq	r1, #2
1000135c:	2103      	movne	r1, #3
1000135e:	eb05 1540 	add.w	r5, r5, r0, lsl #5
10001362:	b2ed      	uxtb	r5, r5
10001364:	4628      	mov	r0, r5
10001366:	f3c3 1280 	ubfx	r2, r3, #6, #1
1000136a:	f7ff ff1f 	bl	100011ac <nxp_pint_pin_enable>
1000136e:	2800      	cmp	r0, #0
10001370:	dbe4      	blt.n	1000133c <gpio_mcux_lpc_pin_interrupt_configure+0x58>
10001372:	4632      	mov	r2, r6
10001374:	4628      	mov	r0, r5
10001376:	e8bd 40f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, lr}
1000137a:	4903      	ldr	r1, [pc, #12]	; (10001388 <gpio_mcux_lpc_pin_interrupt_configure+0xa4>)
1000137c:	f7ff bf74 	b.w	10001268 <nxp_pint_pin_set_callback>
10001380:	2112      	movs	r1, #18
10001382:	e7ec      	b.n	1000135e <gpio_mcux_lpc_pin_interrupt_configure+0x7a>
10001384:	2101      	movs	r1, #1
10001386:	e7ea      	b.n	1000135e <gpio_mcux_lpc_pin_interrupt_configure+0x7a>
10001388:	100034a1 	.word	0x100034a1

1000138c <mcux_flexcomm_uart_configure>:
1000138c:	b5f0      	push	{r4, r5, r6, r7, lr}
1000138e:	460c      	mov	r4, r1
10001390:	b087      	sub	sp, #28
10001392:	6846      	ldr	r6, [r0, #4]
10001394:	6905      	ldr	r5, [r0, #16]
10001396:	a801      	add	r0, sp, #4
10001398:	f002 fab9 	bl	1000390e <USART_GetDefaultConfig>
1000139c:	7923      	ldrb	r3, [r4, #4]
1000139e:	2b01      	cmp	r3, #1
100013a0:	d006      	beq.n	100013b0 <mcux_flexcomm_uart_configure+0x24>
100013a2:	2b02      	cmp	r3, #2
100013a4:	d005      	beq.n	100013b2 <mcux_flexcomm_uart_configure+0x26>
100013a6:	b123      	cbz	r3, 100013b2 <mcux_flexcomm_uart_configure+0x26>
100013a8:	f06f 0085 	mvn.w	r0, #133	; 0x85
100013ac:	b007      	add	sp, #28
100013ae:	bdf0      	pop	{r4, r5, r6, r7, pc}
100013b0:	2303      	movs	r3, #3
100013b2:	f88d 3008 	strb.w	r3, [sp, #8]
100013b6:	6823      	ldr	r3, [r4, #0]
100013b8:	9301      	str	r3, [sp, #4]
100013ba:	7963      	ldrb	r3, [r4, #5]
100013bc:	2b01      	cmp	r3, #1
100013be:	d036      	beq.n	1000142e <mcux_flexcomm_uart_configure+0xa2>
100013c0:	2b03      	cmp	r3, #3
100013c2:	d1f1      	bne.n	100013a8 <mcux_flexcomm_uart_configure+0x1c>
100013c4:	2301      	movs	r3, #1
100013c6:	f88d 3009 	strb.w	r3, [sp, #9]
100013ca:	79a3      	ldrb	r3, [r4, #6]
100013cc:	2b01      	cmp	r3, #1
100013ce:	d9eb      	bls.n	100013a8 <mcux_flexcomm_uart_configure+0x1c>
100013d0:	3b02      	subs	r3, #2
100013d2:	b2db      	uxtb	r3, r3
100013d4:	2b02      	cmp	r3, #2
100013d6:	d82c      	bhi.n	10001432 <mcux_flexcomm_uart_configure+0xa6>
100013d8:	4a17      	ldr	r2, [pc, #92]	; (10001438 <mcux_flexcomm_uart_configure+0xac>)
100013da:	5cd7      	ldrb	r7, [r2, r3]
100013dc:	4a17      	ldr	r2, [pc, #92]	; (1000143c <mcux_flexcomm_uart_configure+0xb0>)
100013de:	5cd3      	ldrb	r3, [r2, r3]
100013e0:	f88d 300a 	strb.w	r3, [sp, #10]
100013e4:	79e3      	ldrb	r3, [r4, #7]
100013e6:	b10b      	cbz	r3, 100013ec <mcux_flexcomm_uart_configure+0x60>
100013e8:	2b01      	cmp	r3, #1
100013ea:	d1dd      	bne.n	100013a8 <mcux_flexcomm_uart_configure+0x1c>
100013ec:	f88d 3010 	strb.w	r3, [sp, #16]
100013f0:	6830      	ldr	r0, [r6, #0]
100013f2:	f002 fa78 	bl	100038e6 <USART_Deinit>
100013f6:	e9d6 0101 	ldrd	r0, r1, [r6, #4]
100013fa:	6883      	ldr	r3, [r0, #8]
100013fc:	68db      	ldr	r3, [r3, #12]
100013fe:	b10b      	cbz	r3, 10001404 <mcux_flexcomm_uart_configure+0x78>
10001400:	466a      	mov	r2, sp
10001402:	4798      	blx	r3
10001404:	4639      	mov	r1, r7
10001406:	6830      	ldr	r0, [r6, #0]
10001408:	f002 fb85 	bl	10003b16 <USART_Enable9bitMode>
1000140c:	9a00      	ldr	r2, [sp, #0]
1000140e:	6830      	ldr	r0, [r6, #0]
10001410:	a901      	add	r1, sp, #4
10001412:	f002 fae4 	bl	100039de <USART_Init>
10001416:	7923      	ldrb	r3, [r4, #4]
10001418:	2000      	movs	r0, #0
1000141a:	732b      	strb	r3, [r5, #12]
1000141c:	6823      	ldr	r3, [r4, #0]
1000141e:	60ab      	str	r3, [r5, #8]
10001420:	7963      	ldrb	r3, [r4, #5]
10001422:	736b      	strb	r3, [r5, #13]
10001424:	79a3      	ldrb	r3, [r4, #6]
10001426:	73ab      	strb	r3, [r5, #14]
10001428:	79e3      	ldrb	r3, [r4, #7]
1000142a:	73eb      	strb	r3, [r5, #15]
1000142c:	e7be      	b.n	100013ac <mcux_flexcomm_uart_configure+0x20>
1000142e:	2300      	movs	r3, #0
10001430:	e7c9      	b.n	100013c6 <mcux_flexcomm_uart_configure+0x3a>
10001432:	f06f 0015 	mvn.w	r0, #21
10001436:	e7b9      	b.n	100013ac <mcux_flexcomm_uart_configure+0x20>
10001438:	100042b8 	.word	0x100042b8
1000143c:	100042bb 	.word	0x100042bb

10001440 <elapsed>:
10001440:	f04f 23e0 	mov.w	r3, #3758153728	; 0xe000e000
10001444:	b510      	push	{r4, lr}
10001446:	490f      	ldr	r1, [pc, #60]	; (10001484 <elapsed+0x44>)
10001448:	699c      	ldr	r4, [r3, #24]
1000144a:	691a      	ldr	r2, [r3, #16]
1000144c:	6808      	ldr	r0, [r1, #0]
1000144e:	699b      	ldr	r3, [r3, #24]
10001450:	490d      	ldr	r1, [pc, #52]	; (10001488 <elapsed+0x48>)
10001452:	f402 3280 	and.w	r2, r2, #65536	; 0x10000
10001456:	b934      	cbnz	r4, 10001466 <elapsed+0x26>
10001458:	b993      	cbnz	r3, 10001480 <elapsed+0x40>
1000145a:	4603      	mov	r3, r0
1000145c:	b94a      	cbnz	r2, 10001472 <elapsed+0x32>
1000145e:	680a      	ldr	r2, [r1, #0]
10001460:	4410      	add	r0, r2
10001462:	1ac0      	subs	r0, r0, r3
10001464:	bd10      	pop	{r4, pc}
10001466:	2b00      	cmp	r3, #0
10001468:	bf08      	it	eq
1000146a:	4603      	moveq	r3, r0
1000146c:	b90a      	cbnz	r2, 10001472 <elapsed+0x32>
1000146e:	42a3      	cmp	r3, r4
10001470:	d9f5      	bls.n	1000145e <elapsed+0x1e>
10001472:	680a      	ldr	r2, [r1, #0]
10001474:	4402      	add	r2, r0
10001476:	600a      	str	r2, [r1, #0]
10001478:	f04f 22e0 	mov.w	r2, #3758153728	; 0xe000e000
1000147c:	6912      	ldr	r2, [r2, #16]
1000147e:	e7ee      	b.n	1000145e <elapsed+0x1e>
10001480:	4604      	mov	r4, r0
10001482:	e7f3      	b.n	1000146c <elapsed+0x2c>
10001484:	300002ac 	.word	0x300002ac
10001488:	300002a8 	.word	0x300002a8

1000148c <sys_clock_driver_init>:
1000148c:	2220      	movs	r2, #32
1000148e:	4b0a      	ldr	r3, [pc, #40]	; (100014b8 <sys_clock_driver_init+0x2c>)
10001490:	2000      	movs	r0, #0
10001492:	f883 2023 	strb.w	r2, [r3, #35]	; 0x23
10001496:	f44f 5261 	mov.w	r2, #14400	; 0x3840
1000149a:	4b08      	ldr	r3, [pc, #32]	; (100014bc <sys_clock_driver_init+0x30>)
1000149c:	601a      	str	r2, [r3, #0]
1000149e:	4b08      	ldr	r3, [pc, #32]	; (100014c0 <sys_clock_driver_init+0x34>)
100014a0:	f643 023f 	movw	r2, #14399	; 0x383f
100014a4:	6018      	str	r0, [r3, #0]
100014a6:	f04f 23e0 	mov.w	r3, #3758153728	; 0xe000e000
100014aa:	615a      	str	r2, [r3, #20]
100014ac:	6198      	str	r0, [r3, #24]
100014ae:	691a      	ldr	r2, [r3, #16]
100014b0:	f042 0207 	orr.w	r2, r2, #7
100014b4:	611a      	str	r2, [r3, #16]
100014b6:	4770      	bx	lr
100014b8:	e000ed00 	.word	0xe000ed00
100014bc:	300002ac 	.word	0x300002ac
100014c0:	300002a8 	.word	0x300002a8

100014c4 <sys_clock_isr>:
100014c4:	4668      	mov	r0, sp
100014c6:	f020 0107 	bic.w	r1, r0, #7
100014ca:	468d      	mov	sp, r1
100014cc:	b519      	push	{r0, r3, r4, lr}
100014ce:	f7ff ffb7 	bl	10001440 <elapsed>
100014d2:	4911      	ldr	r1, [pc, #68]	; (10001518 <sys_clock_isr+0x54>)
100014d4:	4b11      	ldr	r3, [pc, #68]	; (1000151c <sys_clock_isr+0x58>)
100014d6:	6808      	ldr	r0, [r1, #0]
100014d8:	e9d3 4200 	ldrd	r4, r2, [r3]
100014dc:	1900      	adds	r0, r0, r4
100014de:	f142 0200 	adc.w	r2, r2, #0
100014e2:	e9c3 0200 	strd	r0, r2, [r3]
100014e6:	2300      	movs	r3, #0
100014e8:	600b      	str	r3, [r1, #0]
100014ea:	f44f 5361 	mov.w	r3, #14400	; 0x3840
100014ee:	4a0c      	ldr	r2, [pc, #48]	; (10001520 <sys_clock_isr+0x5c>)
100014f0:	e9d2 4100 	ldrd	r4, r1, [r2]
100014f4:	1b00      	subs	r0, r0, r4
100014f6:	fbb0 f0f3 	udiv	r0, r0, r3
100014fa:	4343      	muls	r3, r0
100014fc:	191b      	adds	r3, r3, r4
100014fe:	f141 0100 	adc.w	r1, r1, #0
10001502:	e9c2 3100 	strd	r3, r1, [r2]
10001506:	f001 fb01 	bl	10002b0c <sys_clock_announce>
1000150a:	f7ff f827 	bl	1000055c <z_arm_exc_exit>
1000150e:	e8bd 4019 	ldmia.w	sp!, {r0, r3, r4, lr}
10001512:	4685      	mov	sp, r0
10001514:	4770      	bx	lr
10001516:	bf00      	nop
10001518:	300002a8 	.word	0x300002a8
1000151c:	30000050 	.word	0x30000050
10001520:	30000048 	.word	0x30000048

10001524 <sys_clock_set_timeout>:
10001524:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
10001528:	f8df 80e0 	ldr.w	r8, [pc, #224]	; 1000160c <sys_clock_set_timeout+0xe8>
1000152c:	b199      	cbz	r1, 10001556 <sys_clock_set_timeout+0x32>
1000152e:	1c42      	adds	r2, r0, #1
10001530:	d10b      	bne.n	1000154a <sys_clock_set_timeout+0x26>
10001532:	f04f 22e0 	mov.w	r2, #3758153728	; 0xe000e000
10001536:	6913      	ldr	r3, [r2, #16]
10001538:	f023 0301 	bic.w	r3, r3, #1
1000153c:	6113      	str	r3, [r2, #16]
1000153e:	f04f 437f 	mov.w	r3, #4278190080	; 0xff000000
10001542:	f8c8 3000 	str.w	r3, [r8]
10001546:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
1000154a:	f8d8 6000 	ldr.w	r6, [r8]
1000154e:	2801      	cmp	r0, #1
10001550:	dc07      	bgt.n	10001562 <sys_clock_set_timeout+0x3e>
10001552:	2700      	movs	r7, #0
10001554:	e00b      	b.n	1000156e <sys_clock_set_timeout+0x4a>
10001556:	1c43      	adds	r3, r0, #1
10001558:	f8d8 6000 	ldr.w	r6, [r8]
1000155c:	d1f7      	bne.n	1000154e <sys_clock_set_timeout+0x2a>
1000155e:	f240 408c 	movw	r0, #1164	; 0x48c
10001562:	f240 438d 	movw	r3, #1165	; 0x48d
10001566:	4298      	cmp	r0, r3
10001568:	bfa8      	it	ge
1000156a:	4618      	movge	r0, r3
1000156c:	1e47      	subs	r7, r0, #1
1000156e:	f3ef 8511 	mrs	r5, BASEPRI
10001572:	2320      	movs	r3, #32
10001574:	f383 8812 	msr	BASEPRI_MAX, r3
10001578:	f3bf 8f6f 	isb	sy
1000157c:	f7ff ff60 	bl	10001440 <elapsed>
10001580:	f04f 23e0 	mov.w	r3, #3758153728	; 0xe000e000
10001584:	4c22      	ldr	r4, [pc, #136]	; (10001610 <sys_clock_set_timeout+0xec>)
10001586:	6999      	ldr	r1, [r3, #24]
10001588:	e9d4 2300 	ldrd	r2, r3, [r4]
1000158c:	1880      	adds	r0, r0, r2
1000158e:	f04f 0200 	mov.w	r2, #0
10001592:	f143 0300 	adc.w	r3, r3, #0
10001596:	e9c4 0300 	strd	r0, r3, [r4]
1000159a:	4b1e      	ldr	r3, [pc, #120]	; (10001614 <sys_clock_set_timeout+0xf0>)
1000159c:	601a      	str	r2, [r3, #0]
1000159e:	4b1e      	ldr	r3, [pc, #120]	; (10001618 <sys_clock_set_timeout+0xf4>)
100015a0:	681a      	ldr	r2, [r3, #0]
100015a2:	1a83      	subs	r3, r0, r2
100015a4:	d42e      	bmi.n	10001604 <sys_clock_set_timeout+0xe0>
100015a6:	f44f 5c61 	mov.w	ip, #14400	; 0x3840
100015aa:	fb0c 3307 	mla	r3, ip, r7, r3
100015ae:	f503 5360 	add.w	r3, r3, #14336	; 0x3800
100015b2:	333f      	adds	r3, #63	; 0x3f
100015b4:	fbb3 f7fc 	udiv	r7, r3, ip
100015b8:	1a13      	subs	r3, r2, r0
100015ba:	fb0c 3307 	mla	r3, ip, r7, r3
100015be:	f5b3 6f80 	cmp.w	r3, #1024	; 0x400
100015c2:	bf38      	it	cc
100015c4:	f44f 6380 	movcc.w	r3, #1024	; 0x400
100015c8:	4a14      	ldr	r2, [pc, #80]	; (1000161c <sys_clock_set_timeout+0xf8>)
100015ca:	4293      	cmp	r3, r2
100015cc:	bf28      	it	cs
100015ce:	4613      	movcs	r3, r2
100015d0:	f04f 22e0 	mov.w	r2, #3758153728	; 0xe000e000
100015d4:	f8c8 3000 	str.w	r3, [r8]
100015d8:	3b01      	subs	r3, #1
100015da:	6990      	ldr	r0, [r2, #24]
100015dc:	6153      	str	r3, [r2, #20]
100015de:	2300      	movs	r3, #0
100015e0:	4281      	cmp	r1, r0
100015e2:	6193      	str	r3, [r2, #24]
100015e4:	eba1 0300 	sub.w	r3, r1, r0
100015e8:	bf38      	it	cc
100015ea:	199b      	addcc	r3, r3, r6
100015ec:	e9d4 1200 	ldrd	r1, r2, [r4]
100015f0:	185b      	adds	r3, r3, r1
100015f2:	f142 0200 	adc.w	r2, r2, #0
100015f6:	e9c4 3200 	strd	r3, r2, [r4]
100015fa:	f385 8811 	msr	BASEPRI, r5
100015fe:	f3bf 8f6f 	isb	sy
10001602:	e7a0      	b.n	10001546 <sys_clock_set_timeout+0x22>
10001604:	f44f 6380 	mov.w	r3, #1024	; 0x400
10001608:	e7e2      	b.n	100015d0 <sys_clock_set_timeout+0xac>
1000160a:	bf00      	nop
1000160c:	300002ac 	.word	0x300002ac
10001610:	30000050 	.word	0x30000050
10001614:	300002a8 	.word	0x300002a8
10001618:	30000048 	.word	0x30000048
1000161c:	00ffc300 	.word	0x00ffc300

10001620 <sys_clock_elapsed>:
10001620:	b538      	push	{r3, r4, r5, lr}
10001622:	f3ef 8511 	mrs	r5, BASEPRI
10001626:	2320      	movs	r3, #32
10001628:	f383 8812 	msr	BASEPRI_MAX, r3
1000162c:	f3bf 8f6f 	isb	sy
10001630:	4b08      	ldr	r3, [pc, #32]	; (10001654 <sys_clock_elapsed+0x34>)
10001632:	681c      	ldr	r4, [r3, #0]
10001634:	4b08      	ldr	r3, [pc, #32]	; (10001658 <sys_clock_elapsed+0x38>)
10001636:	681b      	ldr	r3, [r3, #0]
10001638:	1ae4      	subs	r4, r4, r3
1000163a:	f7ff ff01 	bl	10001440 <elapsed>
1000163e:	f385 8811 	msr	BASEPRI, r5
10001642:	f3bf 8f6f 	isb	sy
10001646:	f44f 5361 	mov.w	r3, #14400	; 0x3840
1000164a:	4420      	add	r0, r4
1000164c:	fbb0 f0f3 	udiv	r0, r0, r3
10001650:	bd38      	pop	{r3, r4, r5, pc}
10001652:	bf00      	nop
10001654:	30000050 	.word	0x30000050
10001658:	30000048 	.word	0x30000048

1000165c <CLOCK_AttachClk>:
1000165c:	f030 4300 	bics.w	r3, r0, #2147483648	; 0x80000000
10001660:	d033      	beq.n	100016ca <CLOCK_AttachClk+0x6e>
10001662:	f3c0 030b 	ubfx	r3, r0, #0, #12
10001666:	b153      	cbz	r3, 1000167e <CLOCK_AttachClk+0x22>
10001668:	b2da      	uxtb	r2, r3
1000166a:	0a1b      	lsrs	r3, r3, #8
1000166c:	3b01      	subs	r3, #1
1000166e:	2a3f      	cmp	r2, #63	; 0x3f
10001670:	b2db      	uxtb	r3, r3
10001672:	d01a      	beq.n	100016aa <CLOCK_AttachClk+0x4e>
10001674:	0092      	lsls	r2, r2, #2
10001676:	f102 42a0 	add.w	r2, r2, #1342177280	; 0x50000000
1000167a:	f8c2 3260 	str.w	r3, [r2, #608]	; 0x260
1000167e:	0b00      	lsrs	r0, r0, #12
10001680:	d023      	beq.n	100016ca <CLOCK_AttachClk+0x6e>
10001682:	f3c0 000b 	ubfx	r0, r0, #0, #12
10001686:	b300      	cbz	r0, 100016ca <CLOCK_AttachClk+0x6e>
10001688:	b2c3      	uxtb	r3, r0
1000168a:	0a00      	lsrs	r0, r0, #8
1000168c:	3801      	subs	r0, #1
1000168e:	2b3f      	cmp	r3, #63	; 0x3f
10001690:	b2c0      	uxtb	r0, r0
10001692:	d115      	bne.n	100016c0 <CLOCK_AttachClk+0x64>
10001694:	4a0d      	ldr	r2, [pc, #52]	; (100016cc <CLOCK_AttachClk+0x70>)
10001696:	f000 0001 	and.w	r0, r0, #1
1000169a:	f8d2 3098 	ldr.w	r3, [r2, #152]	; 0x98
1000169e:	f023 0301 	bic.w	r3, r3, #1
100016a2:	4303      	orrs	r3, r0
100016a4:	f8c2 3098 	str.w	r3, [r2, #152]	; 0x98
100016a8:	4770      	bx	lr
100016aa:	4908      	ldr	r1, [pc, #32]	; (100016cc <CLOCK_AttachClk+0x70>)
100016ac:	f003 0301 	and.w	r3, r3, #1
100016b0:	f8d1 2098 	ldr.w	r2, [r1, #152]	; 0x98
100016b4:	f022 0201 	bic.w	r2, r2, #1
100016b8:	4313      	orrs	r3, r2
100016ba:	f8c1 3098 	str.w	r3, [r1, #152]	; 0x98
100016be:	e7de      	b.n	1000167e <CLOCK_AttachClk+0x22>
100016c0:	009b      	lsls	r3, r3, #2
100016c2:	f103 43a0 	add.w	r3, r3, #1342177280	; 0x50000000
100016c6:	f8c3 0260 	str.w	r0, [r3, #608]	; 0x260
100016ca:	4770      	bx	lr
100016cc:	50020000 	.word	0x50020000

100016d0 <CLOCK_SetupFROClocking>:
100016d0:	4b18      	ldr	r3, [pc, #96]	; (10001734 <CLOCK_SetupFROClocking+0x64>)
100016d2:	4298      	cmp	r0, r3
100016d4:	d111      	bne.n	100016fa <CLOCK_SetupFROClocking+0x2a>
100016d6:	f04f 43a0 	mov.w	r3, #1342177280	; 0x50000000
100016da:	f04f 6200 	mov.w	r2, #134217728	; 0x8000000
100016de:	f8c3 2148 	str.w	r2, [r3, #328]	; 0x148
100016e2:	f8c3 2228 	str.w	r2, [r3, #552]	; 0x228
100016e6:	2220      	movs	r2, #32
100016e8:	f503 3300 	add.w	r3, r3, #131072	; 0x20000
100016ec:	f8c3 20c8 	str.w	r2, [r3, #200]	; 0xc8
100016f0:	4a11      	ldr	r2, [pc, #68]	; (10001738 <CLOCK_SetupFROClocking+0x68>)
100016f2:	6913      	ldr	r3, [r2, #16]
100016f4:	f443 4380 	orr.w	r3, r3, #16384	; 0x4000
100016f8:	e016      	b.n	10001728 <CLOCK_SetupFROClocking+0x58>
100016fa:	4b10      	ldr	r3, [pc, #64]	; (1000173c <CLOCK_SetupFROClocking+0x6c>)
100016fc:	4298      	cmp	r0, r3
100016fe:	d0ea      	beq.n	100016d6 <CLOCK_SetupFROClocking+0x6>
10001700:	4b0f      	ldr	r3, [pc, #60]	; (10001740 <CLOCK_SetupFROClocking+0x70>)
10001702:	4298      	cmp	r0, r3
10001704:	d113      	bne.n	1000172e <CLOCK_SetupFROClocking+0x5e>
10001706:	f04f 43a0 	mov.w	r3, #1342177280	; 0x50000000
1000170a:	f04f 6200 	mov.w	r2, #134217728	; 0x8000000
1000170e:	f8c3 2148 	str.w	r2, [r3, #328]	; 0x148
10001712:	f8c3 2228 	str.w	r2, [r3, #552]	; 0x228
10001716:	2220      	movs	r2, #32
10001718:	f503 3300 	add.w	r3, r3, #131072	; 0x20000
1000171c:	f8c3 20c8 	str.w	r2, [r3, #200]	; 0xc8
10001720:	4a05      	ldr	r2, [pc, #20]	; (10001738 <CLOCK_SetupFROClocking+0x68>)
10001722:	6913      	ldr	r3, [r2, #16]
10001724:	f043 4380 	orr.w	r3, r3, #1073741824	; 0x40000000
10001728:	2000      	movs	r0, #0
1000172a:	6113      	str	r3, [r2, #16]
1000172c:	4770      	bx	lr
1000172e:	2001      	movs	r0, #1
10001730:	4770      	bx	lr
10001732:	bf00      	nop
10001734:	00b71b00 	.word	0x00b71b00
10001738:	50013000 	.word	0x50013000
1000173c:	02dc6c00 	.word	0x02dc6c00
10001740:	05b8d800 	.word	0x05b8d800

10001744 <CLOCK_SetFLASHAccessCyclesForFreq>:
10001744:	f04f 43a0 	mov.w	r3, #1342177280	; 0x50000000
10001748:	f8d3 1400 	ldr.w	r1, [r3, #1024]	; 0x400
1000174c:	4b34      	ldr	r3, [pc, #208]	; (10001820 <CLOCK_SetFLASHAccessCyclesForFreq+0xdc>)
1000174e:	f001 0120 	and.w	r1, r1, #32
10001752:	4298      	cmp	r0, r3
10001754:	d94e      	bls.n	100017f4 <CLOCK_SetFLASHAccessCyclesForFreq+0xb0>
10001756:	4b33      	ldr	r3, [pc, #204]	; (10001824 <CLOCK_SetFLASHAccessCyclesForFreq+0xe0>)
10001758:	4298      	cmp	r0, r3
1000175a:	d94d      	bls.n	100017f8 <CLOCK_SetFLASHAccessCyclesForFreq+0xb4>
1000175c:	4b32      	ldr	r3, [pc, #200]	; (10001828 <CLOCK_SetFLASHAccessCyclesForFreq+0xe4>)
1000175e:	4298      	cmp	r0, r3
10001760:	d94c      	bls.n	100017fc <CLOCK_SetFLASHAccessCyclesForFreq+0xb8>
10001762:	4b32      	ldr	r3, [pc, #200]	; (1000182c <CLOCK_SetFLASHAccessCyclesForFreq+0xe8>)
10001764:	4298      	cmp	r0, r3
10001766:	d94b      	bls.n	10001800 <CLOCK_SetFLASHAccessCyclesForFreq+0xbc>
10001768:	4b31      	ldr	r3, [pc, #196]	; (10001830 <CLOCK_SetFLASHAccessCyclesForFreq+0xec>)
1000176a:	4298      	cmp	r0, r3
1000176c:	d94a      	bls.n	10001804 <CLOCK_SetFLASHAccessCyclesForFreq+0xc0>
1000176e:	4b31      	ldr	r3, [pc, #196]	; (10001834 <CLOCK_SetFLASHAccessCyclesForFreq+0xf0>)
10001770:	4298      	cmp	r0, r3
10001772:	d949      	bls.n	10001808 <CLOCK_SetFLASHAccessCyclesForFreq+0xc4>
10001774:	4b30      	ldr	r3, [pc, #192]	; (10001838 <CLOCK_SetFLASHAccessCyclesForFreq+0xf4>)
10001776:	4298      	cmp	r0, r3
10001778:	d948      	bls.n	1000180c <CLOCK_SetFLASHAccessCyclesForFreq+0xc8>
1000177a:	4b30      	ldr	r3, [pc, #192]	; (1000183c <CLOCK_SetFLASHAccessCyclesForFreq+0xf8>)
1000177c:	4298      	cmp	r0, r3
1000177e:	d947      	bls.n	10001810 <CLOCK_SetFLASHAccessCyclesForFreq+0xcc>
10001780:	f503 0337 	add.w	r3, r3, #11993088	; 0xb70000
10001784:	f503 53d8 	add.w	r3, r3, #6912	; 0x1b00
10001788:	4298      	cmp	r0, r3
1000178a:	d943      	bls.n	10001814 <CLOCK_SetFLASHAccessCyclesForFreq+0xd0>
1000178c:	4b2c      	ldr	r3, [pc, #176]	; (10001840 <CLOCK_SetFLASHAccessCyclesForFreq+0xfc>)
1000178e:	4298      	cmp	r0, r3
10001790:	d942      	bls.n	10001818 <CLOCK_SetFLASHAccessCyclesForFreq+0xd4>
10001792:	4b2c      	ldr	r3, [pc, #176]	; (10001844 <CLOCK_SetFLASHAccessCyclesForFreq+0x100>)
10001794:	4298      	cmp	r0, r3
10001796:	d941      	bls.n	1000181c <CLOCK_SetFLASHAccessCyclesForFreq+0xd8>
10001798:	4b2b      	ldr	r3, [pc, #172]	; (10001848 <CLOCK_SetFLASHAccessCyclesForFreq+0x104>)
1000179a:	4298      	cmp	r0, r3
1000179c:	bf8c      	ite	hi
1000179e:	200c      	movhi	r0, #12
100017a0:	200b      	movls	r0, #11
100017a2:	f04f 42a0 	mov.w	r2, #1342177280	; 0x50000000
100017a6:	f8d2 3400 	ldr.w	r3, [r2, #1024]	; 0x400
100017aa:	f023 0320 	bic.w	r3, r3, #32
100017ae:	f8c2 3400 	str.w	r3, [r2, #1024]	; 0x400
100017b2:	221f      	movs	r2, #31
100017b4:	4b25      	ldr	r3, [pc, #148]	; (1000184c <CLOCK_SetFLASHAccessCyclesForFreq+0x108>)
100017b6:	f8c3 2fe8 	str.w	r2, [r3, #4072]	; 0xfe8
100017ba:	f8d3 2080 	ldr.w	r2, [r3, #128]	; 0x80
100017be:	f022 020f 	bic.w	r2, r2, #15
100017c2:	4302      	orrs	r2, r0
100017c4:	f8c3 2080 	str.w	r2, [r3, #128]	; 0x80
100017c8:	2202      	movs	r2, #2
100017ca:	601a      	str	r2, [r3, #0]
100017cc:	f8d3 2fe0 	ldr.w	r2, [r3, #4064]	; 0xfe0
100017d0:	0752      	lsls	r2, r2, #29
100017d2:	d5fb      	bpl.n	100017cc <CLOCK_SetFLASHAccessCyclesForFreq+0x88>
100017d4:	f04f 42a0 	mov.w	r2, #1342177280	; 0x50000000
100017d8:	f8d2 3400 	ldr.w	r3, [r2, #1024]	; 0x400
100017dc:	f423 4370 	bic.w	r3, r3, #61440	; 0xf000
100017e0:	ea43 3300 	orr.w	r3, r3, r0, lsl #12
100017e4:	f8c2 3400 	str.w	r3, [r2, #1024]	; 0x400
100017e8:	f8d2 3400 	ldr.w	r3, [r2, #1024]	; 0x400
100017ec:	430b      	orrs	r3, r1
100017ee:	f8c2 3400 	str.w	r3, [r2, #1024]	; 0x400
100017f2:	4770      	bx	lr
100017f4:	2000      	movs	r0, #0
100017f6:	e7d4      	b.n	100017a2 <CLOCK_SetFLASHAccessCyclesForFreq+0x5e>
100017f8:	2001      	movs	r0, #1
100017fa:	e7d2      	b.n	100017a2 <CLOCK_SetFLASHAccessCyclesForFreq+0x5e>
100017fc:	2002      	movs	r0, #2
100017fe:	e7d0      	b.n	100017a2 <CLOCK_SetFLASHAccessCyclesForFreq+0x5e>
10001800:	2003      	movs	r0, #3
10001802:	e7ce      	b.n	100017a2 <CLOCK_SetFLASHAccessCyclesForFreq+0x5e>
10001804:	2004      	movs	r0, #4
10001806:	e7cc      	b.n	100017a2 <CLOCK_SetFLASHAccessCyclesForFreq+0x5e>
10001808:	2005      	movs	r0, #5
1000180a:	e7ca      	b.n	100017a2 <CLOCK_SetFLASHAccessCyclesForFreq+0x5e>
1000180c:	2006      	movs	r0, #6
1000180e:	e7c8      	b.n	100017a2 <CLOCK_SetFLASHAccessCyclesForFreq+0x5e>
10001810:	2007      	movs	r0, #7
10001812:	e7c6      	b.n	100017a2 <CLOCK_SetFLASHAccessCyclesForFreq+0x5e>
10001814:	2008      	movs	r0, #8
10001816:	e7c4      	b.n	100017a2 <CLOCK_SetFLASHAccessCyclesForFreq+0x5e>
10001818:	2009      	movs	r0, #9
1000181a:	e7c2      	b.n	100017a2 <CLOCK_SetFLASHAccessCyclesForFreq+0x5e>
1000181c:	200a      	movs	r0, #10
1000181e:	e7c0      	b.n	100017a2 <CLOCK_SetFLASHAccessCyclesForFreq+0x5e>
10001820:	00a7d8c0 	.word	0x00a7d8c0
10001824:	014fb180 	.word	0x014fb180
10001828:	01f78a40 	.word	0x01f78a40
1000182c:	029f6300 	.word	0x029f6300
10001830:	03473bc0 	.word	0x03473bc0
10001834:	03ef1480 	.word	0x03ef1480
10001838:	0496ed40 	.word	0x0496ed40
1000183c:	053ec600 	.word	0x053ec600
10001840:	06dac2c0 	.word	0x06dac2c0
10001844:	07bfa480 	.word	0x07bfa480
10001848:	08f0d180 	.word	0x08f0d180
1000184c:	50034000 	.word	0x50034000

10001850 <CLOCK_SetupExtClocking>:
10001850:	4b0f      	ldr	r3, [pc, #60]	; (10001890 <CLOCK_SetupExtClocking+0x40>)
10001852:	4298      	cmp	r0, r3
10001854:	d819      	bhi.n	1000188a <CLOCK_SetupExtClocking+0x3a>
10001856:	f44f 7280 	mov.w	r2, #256	; 0x100
1000185a:	4b0e      	ldr	r3, [pc, #56]	; (10001894 <CLOCK_SetupExtClocking+0x44>)
1000185c:	f8c3 20c8 	str.w	r2, [r3, #200]	; 0xc8
10001860:	f44f 1280 	mov.w	r2, #1048576	; 0x100000
10001864:	f8c3 20c8 	str.w	r2, [r3, #200]	; 0xc8
10001868:	f04f 42a0 	mov.w	r2, #1342177280	; 0x50000000
1000186c:	f8d2 3a18 	ldr.w	r3, [r2, #2584]	; 0xa18
10001870:	f043 0320 	orr.w	r3, r3, #32
10001874:	f8c2 3a18 	str.w	r3, [r2, #2584]	; 0xa18
10001878:	f502 3298 	add.w	r2, r2, #77824	; 0x13000
1000187c:	6a53      	ldr	r3, [r2, #36]	; 0x24
1000187e:	07db      	lsls	r3, r3, #31
10001880:	d5fc      	bpl.n	1000187c <CLOCK_SetupExtClocking+0x2c>
10001882:	4b05      	ldr	r3, [pc, #20]	; (10001898 <CLOCK_SetupExtClocking+0x48>)
10001884:	6018      	str	r0, [r3, #0]
10001886:	2000      	movs	r0, #0
10001888:	4770      	bx	lr
1000188a:	2001      	movs	r0, #1
1000188c:	4770      	bx	lr
1000188e:	bf00      	nop
10001890:	01e84800 	.word	0x01e84800
10001894:	50020000 	.word	0x50020000
10001898:	30000018 	.word	0x30000018

1000189c <CLOCK_GetFro12MFreq>:
1000189c:	4b03      	ldr	r3, [pc, #12]	; (100018ac <CLOCK_GetFro12MFreq+0x10>)
1000189e:	6918      	ldr	r0, [r3, #16]
100018a0:	4b03      	ldr	r3, [pc, #12]	; (100018b0 <CLOCK_GetFro12MFreq+0x14>)
100018a2:	f410 4080 	ands.w	r0, r0, #16384	; 0x4000
100018a6:	bf18      	it	ne
100018a8:	4618      	movne	r0, r3
100018aa:	4770      	bx	lr
100018ac:	50013000 	.word	0x50013000
100018b0:	00b71b00 	.word	0x00b71b00

100018b4 <CLOCK_GetFro1MFreq>:
100018b4:	f04f 43a0 	mov.w	r3, #1342177280	; 0x50000000
100018b8:	f8d3 0a18 	ldr.w	r0, [r3, #2584]	; 0xa18
100018bc:	4b02      	ldr	r3, [pc, #8]	; (100018c8 <CLOCK_GetFro1MFreq+0x14>)
100018be:	f010 0040 	ands.w	r0, r0, #64	; 0x40
100018c2:	bf18      	it	ne
100018c4:	4618      	movne	r0, r3
100018c6:	4770      	bx	lr
100018c8:	000f4240 	.word	0x000f4240

100018cc <CLOCK_GetExtClkFreq>:
100018cc:	4b03      	ldr	r3, [pc, #12]	; (100018dc <CLOCK_GetExtClkFreq+0x10>)
100018ce:	6a18      	ldr	r0, [r3, #32]
100018d0:	f010 7080 	ands.w	r0, r0, #16777216	; 0x1000000
100018d4:	bf1c      	itt	ne
100018d6:	4b02      	ldrne	r3, [pc, #8]	; (100018e0 <CLOCK_GetExtClkFreq+0x14>)
100018d8:	6818      	ldrne	r0, [r3, #0]
100018da:	4770      	bx	lr
100018dc:	50013000 	.word	0x50013000
100018e0:	30000018 	.word	0x30000018

100018e4 <CLOCK_GetFroHfFreq>:
100018e4:	4b03      	ldr	r3, [pc, #12]	; (100018f4 <CLOCK_GetFroHfFreq+0x10>)
100018e6:	6918      	ldr	r0, [r3, #16]
100018e8:	4b03      	ldr	r3, [pc, #12]	; (100018f8 <CLOCK_GetFroHfFreq+0x14>)
100018ea:	f010 4080 	ands.w	r0, r0, #1073741824	; 0x40000000
100018ee:	bf18      	it	ne
100018f0:	4618      	movne	r0, r3
100018f2:	4770      	bx	lr
100018f4:	50013000 	.word	0x50013000
100018f8:	05b8d800 	.word	0x05b8d800

100018fc <CLOCK_GetMclkClkFreq>:
100018fc:	b508      	push	{r3, lr}
100018fe:	f04f 43a0 	mov.w	r3, #1342177280	; 0x50000000
10001902:	f8d3 32e0 	ldr.w	r3, [r3, #736]	; 0x2e0
10001906:	b15b      	cbz	r3, 10001920 <CLOCK_GetMclkClkFreq+0x24>
10001908:	2b01      	cmp	r3, #1
1000190a:	d00c      	beq.n	10001926 <CLOCK_GetMclkClkFreq+0x2a>
1000190c:	2000      	movs	r0, #0
1000190e:	f04f 43a0 	mov.w	r3, #1342177280	; 0x50000000
10001912:	f8d3 33ac 	ldr.w	r3, [r3, #940]	; 0x3ac
10001916:	b2db      	uxtb	r3, r3
10001918:	3301      	adds	r3, #1
1000191a:	fbb0 f0f3 	udiv	r0, r0, r3
1000191e:	bd08      	pop	{r3, pc}
10001920:	f7ff ffe0 	bl	100018e4 <CLOCK_GetFroHfFreq>
10001924:	e7f3      	b.n	1000190e <CLOCK_GetMclkClkFreq+0x12>
10001926:	4b01      	ldr	r3, [pc, #4]	; (1000192c <CLOCK_GetMclkClkFreq+0x30>)
10001928:	6818      	ldr	r0, [r3, #0]
1000192a:	e7f0      	b.n	1000190e <CLOCK_GetMclkClkFreq+0x12>
1000192c:	300002b8 	.word	0x300002b8

10001930 <CLOCK_GetOsc32KFreq>:
10001930:	4b0b      	ldr	r3, [pc, #44]	; (10001960 <CLOCK_GetOsc32KFreq+0x30>)
10001932:	f8d3 20b8 	ldr.w	r2, [r3, #184]	; 0xb8
10001936:	0650      	lsls	r0, r2, #25
10001938:	d403      	bmi.n	10001942 <CLOCK_GetOsc32KFreq+0x12>
1000193a:	f8d3 2098 	ldr.w	r2, [r3, #152]	; 0x98
1000193e:	07d1      	lsls	r1, r2, #31
10001940:	d509      	bpl.n	10001956 <CLOCK_GetOsc32KFreq+0x26>
10001942:	f8d3 20b8 	ldr.w	r2, [r3, #184]	; 0xb8
10001946:	0612      	lsls	r2, r2, #24
10001948:	d408      	bmi.n	1000195c <CLOCK_GetOsc32KFreq+0x2c>
1000194a:	f8d3 0098 	ldr.w	r0, [r3, #152]	; 0x98
1000194e:	f000 0001 	and.w	r0, r0, #1
10001952:	03c0      	lsls	r0, r0, #15
10001954:	4770      	bx	lr
10001956:	f44f 4000 	mov.w	r0, #32768	; 0x8000
1000195a:	4770      	bx	lr
1000195c:	2000      	movs	r0, #0
1000195e:	4770      	bx	lr
10001960:	50020000 	.word	0x50020000

10001964 <CLOCK_GetCoreSysClkFreq>:
10001964:	f04f 43a0 	mov.w	r3, #1342177280	; 0x50000000
10001968:	f8d3 0284 	ldr.w	r0, [r3, #644]	; 0x284
1000196c:	2803      	cmp	r0, #3
1000196e:	d821      	bhi.n	100019b4 <CLOCK_GetCoreSysClkFreq+0x50>
10001970:	e8df f000 	tbb	[pc, r0]
10001974:	1e1c1902 	.word	0x1e1c1902
10001978:	f8d3 2280 	ldr.w	r2, [r3, #640]	; 0x280
1000197c:	b90a      	cbnz	r2, 10001982 <CLOCK_GetCoreSysClkFreq+0x1e>
1000197e:	f7ff bf8d 	b.w	1000189c <CLOCK_GetFro12MFreq>
10001982:	f8d3 2280 	ldr.w	r2, [r3, #640]	; 0x280
10001986:	2a01      	cmp	r2, #1
10001988:	d101      	bne.n	1000198e <CLOCK_GetCoreSysClkFreq+0x2a>
1000198a:	f7ff bf9f 	b.w	100018cc <CLOCK_GetExtClkFreq>
1000198e:	f8d3 2280 	ldr.w	r2, [r3, #640]	; 0x280
10001992:	2a02      	cmp	r2, #2
10001994:	d101      	bne.n	1000199a <CLOCK_GetCoreSysClkFreq+0x36>
10001996:	f7ff bf8d 	b.w	100018b4 <CLOCK_GetFro1MFreq>
1000199a:	f8d3 3280 	ldr.w	r3, [r3, #640]	; 0x280
1000199e:	2b03      	cmp	r3, #3
100019a0:	d109      	bne.n	100019b6 <CLOCK_GetCoreSysClkFreq+0x52>
100019a2:	f7ff bf9f 	b.w	100018e4 <CLOCK_GetFroHfFreq>
100019a6:	4b04      	ldr	r3, [pc, #16]	; (100019b8 <CLOCK_GetCoreSysClkFreq+0x54>)
100019a8:	6818      	ldr	r0, [r3, #0]
100019aa:	4770      	bx	lr
100019ac:	4b03      	ldr	r3, [pc, #12]	; (100019bc <CLOCK_GetCoreSysClkFreq+0x58>)
100019ae:	e7fb      	b.n	100019a8 <CLOCK_GetCoreSysClkFreq+0x44>
100019b0:	f7ff bfbe 	b.w	10001930 <CLOCK_GetOsc32KFreq>
100019b4:	2000      	movs	r0, #0
100019b6:	4770      	bx	lr
100019b8:	300002b8 	.word	0x300002b8
100019bc:	300002b4 	.word	0x300002b4

100019c0 <CLOCK_GetClockOutClkFreq>:
100019c0:	b510      	push	{r4, lr}
100019c2:	f04f 44a0 	mov.w	r4, #1342177280	; 0x50000000
100019c6:	f8d4 3288 	ldr.w	r3, [r4, #648]	; 0x288
100019ca:	2b06      	cmp	r3, #6
100019cc:	d81f      	bhi.n	10001a0e <CLOCK_GetClockOutClkFreq+0x4e>
100019ce:	e8df f003 	tbb	[pc, r3]
100019d2:	0d04      	.short	0x0d04
100019d4:	19161310 	.word	0x19161310
100019d8:	1b          	.byte	0x1b
100019d9:	00          	.byte	0x00
100019da:	f7ff ffc3 	bl	10001964 <CLOCK_GetCoreSysClkFreq>
100019de:	f8d4 3384 	ldr.w	r3, [r4, #900]	; 0x384
100019e2:	b2db      	uxtb	r3, r3
100019e4:	3301      	adds	r3, #1
100019e6:	fbb0 f0f3 	udiv	r0, r0, r3
100019ea:	bd10      	pop	{r4, pc}
100019ec:	4b09      	ldr	r3, [pc, #36]	; (10001a14 <CLOCK_GetClockOutClkFreq+0x54>)
100019ee:	6818      	ldr	r0, [r3, #0]
100019f0:	e7f5      	b.n	100019de <CLOCK_GetClockOutClkFreq+0x1e>
100019f2:	f7ff ff6b 	bl	100018cc <CLOCK_GetExtClkFreq>
100019f6:	e7f2      	b.n	100019de <CLOCK_GetClockOutClkFreq+0x1e>
100019f8:	f7ff ff74 	bl	100018e4 <CLOCK_GetFroHfFreq>
100019fc:	e7ef      	b.n	100019de <CLOCK_GetClockOutClkFreq+0x1e>
100019fe:	f7ff ff59 	bl	100018b4 <CLOCK_GetFro1MFreq>
10001a02:	e7ec      	b.n	100019de <CLOCK_GetClockOutClkFreq+0x1e>
10001a04:	4b04      	ldr	r3, [pc, #16]	; (10001a18 <CLOCK_GetClockOutClkFreq+0x58>)
10001a06:	e7f2      	b.n	100019ee <CLOCK_GetClockOutClkFreq+0x2e>
10001a08:	f7ff ff92 	bl	10001930 <CLOCK_GetOsc32KFreq>
10001a0c:	e7e7      	b.n	100019de <CLOCK_GetClockOutClkFreq+0x1e>
10001a0e:	2000      	movs	r0, #0
10001a10:	e7e5      	b.n	100019de <CLOCK_GetClockOutClkFreq+0x1e>
10001a12:	bf00      	nop
10001a14:	300002b8 	.word	0x300002b8
10001a18:	300002b4 	.word	0x300002b4

10001a1c <CLOCK_GetFlexCommInputClock>:
10001a1c:	f04f 42a0 	mov.w	r2, #1342177280	; 0x50000000
10001a20:	b508      	push	{r3, lr}
10001a22:	30ac      	adds	r0, #172	; 0xac
10001a24:	f852 3020 	ldr.w	r3, [r2, r0, lsl #2]
10001a28:	2b06      	cmp	r3, #6
10001a2a:	d828      	bhi.n	10001a7e <CLOCK_GetFlexCommInputClock+0x62>
10001a2c:	e8df f003 	tbb	[pc, r3]
10001a30:	15110804 	.word	0x15110804
10001a34:	201c      	.short	0x201c
10001a36:	23          	.byte	0x23
10001a37:	00          	.byte	0x00
10001a38:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
10001a3c:	f7ff bf92 	b.w	10001964 <CLOCK_GetCoreSysClkFreq>
10001a40:	f8d2 33c4 	ldr.w	r3, [r2, #964]	; 0x3c4
10001a44:	4a0f      	ldr	r2, [pc, #60]	; (10001a84 <CLOCK_GetFlexCommInputClock+0x68>)
10001a46:	b2db      	uxtb	r3, r3
10001a48:	6810      	ldr	r0, [r2, #0]
10001a4a:	3301      	adds	r3, #1
10001a4c:	fbb0 f0f3 	udiv	r0, r0, r3
10001a50:	bd08      	pop	{r3, pc}
10001a52:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
10001a56:	f7ff bf21 	b.w	1000189c <CLOCK_GetFro12MFreq>
10001a5a:	f7ff ff43 	bl	100018e4 <CLOCK_GetFroHfFreq>
10001a5e:	f8d2 3388 	ldr.w	r3, [r2, #904]	; 0x388
10001a62:	b2db      	uxtb	r3, r3
10001a64:	3301      	adds	r3, #1
10001a66:	e7f1      	b.n	10001a4c <CLOCK_GetFlexCommInputClock+0x30>
10001a68:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
10001a6c:	f7ff bf22 	b.w	100018b4 <CLOCK_GetFro1MFreq>
10001a70:	4b05      	ldr	r3, [pc, #20]	; (10001a88 <CLOCK_GetFlexCommInputClock+0x6c>)
10001a72:	6818      	ldr	r0, [r3, #0]
10001a74:	e7ec      	b.n	10001a50 <CLOCK_GetFlexCommInputClock+0x34>
10001a76:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
10001a7a:	f7ff bf59 	b.w	10001930 <CLOCK_GetOsc32KFreq>
10001a7e:	2000      	movs	r0, #0
10001a80:	e7e6      	b.n	10001a50 <CLOCK_GetFlexCommInputClock+0x34>
10001a82:	bf00      	nop
10001a84:	300002b8 	.word	0x300002b8
10001a88:	300002b0 	.word	0x300002b0

10001a8c <CLOCK_GetHsLspiClkFreq>:
10001a8c:	f04f 42a0 	mov.w	r2, #1342177280	; 0x50000000
10001a90:	b508      	push	{r3, lr}
10001a92:	f8d2 32d0 	ldr.w	r3, [r2, #720]	; 0x2d0
10001a96:	2b06      	cmp	r3, #6
10001a98:	d825      	bhi.n	10001ae6 <CLOCK_GetHsLspiClkFreq+0x5a>
10001a9a:	e8df f003 	tbb	[pc, r3]
10001a9e:	0804      	.short	0x0804
10001aa0:	241c1511 	.word	0x241c1511
10001aa4:	20          	.byte	0x20
10001aa5:	00          	.byte	0x00
10001aa6:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
10001aaa:	f7ff bf5b 	b.w	10001964 <CLOCK_GetCoreSysClkFreq>
10001aae:	f8d2 33c4 	ldr.w	r3, [r2, #964]	; 0x3c4
10001ab2:	4a0e      	ldr	r2, [pc, #56]	; (10001aec <CLOCK_GetHsLspiClkFreq+0x60>)
10001ab4:	b2db      	uxtb	r3, r3
10001ab6:	6810      	ldr	r0, [r2, #0]
10001ab8:	3301      	adds	r3, #1
10001aba:	fbb0 f0f3 	udiv	r0, r0, r3
10001abe:	bd08      	pop	{r3, pc}
10001ac0:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
10001ac4:	f7ff beea 	b.w	1000189c <CLOCK_GetFro12MFreq>
10001ac8:	f7ff ff0c 	bl	100018e4 <CLOCK_GetFroHfFreq>
10001acc:	f8d2 3388 	ldr.w	r3, [r2, #904]	; 0x388
10001ad0:	b2db      	uxtb	r3, r3
10001ad2:	3301      	adds	r3, #1
10001ad4:	e7f1      	b.n	10001aba <CLOCK_GetHsLspiClkFreq+0x2e>
10001ad6:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
10001ada:	f7ff beeb 	b.w	100018b4 <CLOCK_GetFro1MFreq>
10001ade:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
10001ae2:	f7ff bf25 	b.w	10001930 <CLOCK_GetOsc32KFreq>
10001ae6:	2000      	movs	r0, #0
10001ae8:	e7e9      	b.n	10001abe <CLOCK_GetHsLspiClkFreq+0x32>
10001aea:	bf00      	nop
10001aec:	300002b8 	.word	0x300002b8

10001af0 <CLOCK_GetFreq>:
10001af0:	b508      	push	{r3, lr}
10001af2:	2809      	cmp	r0, #9
10001af4:	d830      	bhi.n	10001b58 <CLOCK_GetFreq+0x68>
10001af6:	e8df f000 	tbb	[pc, r0]
10001afa:	0905      	.short	0x0905
10001afc:	1b181f14 	.word	0x1b181f14
10001b00:	2d2b2723 	.word	0x2d2b2723
10001b04:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
10001b08:	f7ff bf2c 	b.w	10001964 <CLOCK_GetCoreSysClkFreq>
10001b0c:	f7ff ff2a 	bl	10001964 <CLOCK_GetCoreSysClkFreq>
10001b10:	f04f 43a0 	mov.w	r3, #1342177280	; 0x50000000
10001b14:	f8d3 3380 	ldr.w	r3, [r3, #896]	; 0x380
10001b18:	b2db      	uxtb	r3, r3
10001b1a:	3301      	adds	r3, #1
10001b1c:	fbb0 f0f3 	udiv	r0, r0, r3
10001b20:	bd08      	pop	{r3, pc}
10001b22:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
10001b26:	f7ff bf4b 	b.w	100019c0 <CLOCK_GetClockOutClkFreq>
10001b2a:	4b0c      	ldr	r3, [pc, #48]	; (10001b5c <CLOCK_GetFreq+0x6c>)
10001b2c:	6818      	ldr	r0, [r3, #0]
10001b2e:	e7f7      	b.n	10001b20 <CLOCK_GetFreq+0x30>
10001b30:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
10001b34:	f7ff bee2 	b.w	100018fc <CLOCK_GetMclkClkFreq>
10001b38:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
10001b3c:	f7ff bed2 	b.w	100018e4 <CLOCK_GetFroHfFreq>
10001b40:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
10001b44:	f7ff beaa 	b.w	1000189c <CLOCK_GetFro12MFreq>
10001b48:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
10001b4c:	f7ff bebe 	b.w	100018cc <CLOCK_GetExtClkFreq>
10001b50:	4b03      	ldr	r3, [pc, #12]	; (10001b60 <CLOCK_GetFreq+0x70>)
10001b52:	e7eb      	b.n	10001b2c <CLOCK_GetFreq+0x3c>
10001b54:	4b03      	ldr	r3, [pc, #12]	; (10001b64 <CLOCK_GetFreq+0x74>)
10001b56:	e7e9      	b.n	10001b2c <CLOCK_GetFreq+0x3c>
10001b58:	2000      	movs	r0, #0
10001b5a:	e7e1      	b.n	10001b20 <CLOCK_GetFreq+0x30>
10001b5c:	300002b4 	.word	0x300002b4
10001b60:	300002b8 	.word	0x300002b8
10001b64:	300002b0 	.word	0x300002b0

10001b68 <CLOCK_GetPLL1InClockRate>:
10001b68:	f04f 43a0 	mov.w	r3, #1342177280	; 0x50000000
10001b6c:	f8d3 3294 	ldr.w	r3, [r3, #660]	; 0x294
10001b70:	f003 0307 	and.w	r3, r3, #7
10001b74:	2b03      	cmp	r3, #3
10001b76:	d80b      	bhi.n	10001b90 <CLOCK_GetPLL1InClockRate+0x28>
10001b78:	e8df f003 	tbb	[pc, r3]
10001b7c:	08060402 	.word	0x08060402
10001b80:	4804      	ldr	r0, [pc, #16]	; (10001b94 <CLOCK_GetPLL1InClockRate+0x2c>)
10001b82:	4770      	bx	lr
10001b84:	f7ff bea2 	b.w	100018cc <CLOCK_GetExtClkFreq>
10001b88:	f7ff be94 	b.w	100018b4 <CLOCK_GetFro1MFreq>
10001b8c:	f7ff bed0 	b.w	10001930 <CLOCK_GetOsc32KFreq>
10001b90:	2000      	movs	r0, #0
10001b92:	4770      	bx	lr
10001b94:	00b71b00 	.word	0x00b71b00

10001b98 <CLOCK_SetPLL1Freq>:
10001b98:	f44f 6180 	mov.w	r1, #1024	; 0x400
10001b9c:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
10001ba0:	f04f 44a0 	mov.w	r4, #1342177280	; 0x50000000
10001ba4:	4a2a      	ldr	r2, [pc, #168]	; (10001c50 <CLOCK_SetPLL1Freq+0xb8>)
10001ba6:	4605      	mov	r5, r0
10001ba8:	f8c2 10c0 	str.w	r1, [r2, #192]	; 0xc0
10001bac:	6803      	ldr	r3, [r0, #0]
10001bae:	f8c4 3560 	str.w	r3, [r4, #1376]	; 0x560
10001bb2:	6843      	ldr	r3, [r0, #4]
10001bb4:	f8c4 3568 	str.w	r3, [r4, #1384]	; 0x568
10001bb8:	f443 7380 	orr.w	r3, r3, #256	; 0x100
10001bbc:	f8c4 3568 	str.w	r3, [r4, #1384]	; 0x568
10001bc0:	6883      	ldr	r3, [r0, #8]
10001bc2:	f8c4 3570 	str.w	r3, [r4, #1392]	; 0x570
10001bc6:	f043 0320 	orr.w	r3, r3, #32
10001bca:	f8c4 3570 	str.w	r3, [r4, #1392]	; 0x570
10001bce:	68c3      	ldr	r3, [r0, #12]
10001bd0:	f8c4 356c 	str.w	r3, [r4, #1388]	; 0x56c
10001bd4:	f443 3380 	orr.w	r3, r3, #65536	; 0x10000
10001bd8:	f8c4 356c 	str.w	r3, [r4, #1388]	; 0x56c
10001bdc:	f8c2 10c8 	str.w	r1, [r2, #200]	; 0xc8
10001be0:	69c3      	ldr	r3, [r0, #28]
10001be2:	0799      	lsls	r1, r3, #30
10001be4:	d527      	bpl.n	10001c36 <CLOCK_SetPLL1Freq+0x9e>
10001be6:	f7ff ffbf 	bl	10001b68 <CLOCK_GetPLL1InClockRate>
10001bea:	f8d4 3560 	ldr.w	r3, [r4, #1376]	; 0x560
10001bee:	031a      	lsls	r2, r3, #12
10001bf0:	d414      	bmi.n	10001c1c <CLOCK_SetPLL1Freq+0x84>
10001bf2:	f8d4 3568 	ldr.w	r3, [r4, #1384]	; 0x568
10001bf6:	b2db      	uxtb	r3, r3
10001bf8:	2b01      	cmp	r3, #1
10001bfa:	bf38      	it	cc
10001bfc:	2301      	movcc	r3, #1
10001bfe:	fbb0 f0f3 	udiv	r0, r0, r3
10001c02:	4c14      	ldr	r4, [pc, #80]	; (10001c54 <CLOCK_SetPLL1Freq+0xbc>)
10001c04:	4b14      	ldr	r3, [pc, #80]	; (10001c58 <CLOCK_SetPLL1Freq+0xc0>)
10001c06:	fbb4 f4f0 	udiv	r4, r4, r0
10001c0a:	4298      	cmp	r0, r3
10001c0c:	f504 74fa 	add.w	r4, r4, #500	; 0x1f4
10001c10:	d917      	bls.n	10001c42 <CLOCK_SetPLL1Freq+0xaa>
10001c12:	4620      	mov	r0, r4
10001c14:	4911      	ldr	r1, [pc, #68]	; (10001c5c <CLOCK_SetPLL1Freq+0xc4>)
10001c16:	f000 f8f5 	bl	10001e04 <SDK_DelayAtLeastUs>
10001c1a:	e00c      	b.n	10001c36 <CLOCK_SetPLL1Freq+0x9e>
10001c1c:	2301      	movs	r3, #1
10001c1e:	e7ee      	b.n	10001bfe <CLOCK_SetPLL1Freq+0x66>
10001c20:	4641      	mov	r1, r8
10001c22:	2064      	movs	r0, #100	; 0x64
10001c24:	3664      	adds	r6, #100	; 0x64
10001c26:	f000 f8ed 	bl	10001e04 <SDK_DelayAtLeastUs>
10001c2a:	f8d7 3564 	ldr.w	r3, [r7, #1380]	; 0x564
10001c2e:	07db      	lsls	r3, r3, #31
10001c30:	d401      	bmi.n	10001c36 <CLOCK_SetPLL1Freq+0x9e>
10001c32:	42a6      	cmp	r6, r4
10001c34:	d3f4      	bcc.n	10001c20 <CLOCK_SetPLL1Freq+0x88>
10001c36:	69aa      	ldr	r2, [r5, #24]
10001c38:	4b09      	ldr	r3, [pc, #36]	; (10001c60 <CLOCK_SetPLL1Freq+0xc8>)
10001c3a:	2000      	movs	r0, #0
10001c3c:	601a      	str	r2, [r3, #0]
10001c3e:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
10001c42:	2600      	movs	r6, #0
10001c44:	f04f 47a0 	mov.w	r7, #1342177280	; 0x50000000
10001c48:	f8df 8010 	ldr.w	r8, [pc, #16]	; 10001c5c <CLOCK_SetPLL1Freq+0xc4>
10001c4c:	e7ed      	b.n	10001c2a <CLOCK_SetPLL1Freq+0x92>
10001c4e:	bf00      	nop
10001c50:	50020000 	.word	0x50020000
10001c54:	17d78400 	.word	0x17d78400
10001c58:	01312cff 	.word	0x01312cff
10001c5c:	08f0d180 	.word	0x08f0d180
10001c60:	300002b4 	.word	0x300002b4

10001c64 <lowpower_set_system_voltage>:
10001c64:	f5b0 7f7a 	cmp.w	r0, #1000	; 0x3e8
10001c68:	b510      	push	{r4, lr}
10001c6a:	d01f      	beq.n	10001cac <lowpower_set_system_voltage+0x48>
10001c6c:	f240 4301 	movw	r3, #1025	; 0x401
10001c70:	4298      	cmp	r0, r3
10001c72:	d92f      	bls.n	10001cd4 <lowpower_set_system_voltage+0x70>
10001c74:	f240 431a 	movw	r3, #1050	; 0x41a
10001c78:	4298      	cmp	r0, r3
10001c7a:	d92f      	bls.n	10001cdc <lowpower_set_system_voltage+0x78>
10001c7c:	f240 4333 	movw	r3, #1075	; 0x433
10001c80:	4298      	cmp	r0, r3
10001c82:	d92f      	bls.n	10001ce4 <lowpower_set_system_voltage+0x80>
10001c84:	f240 434c 	movw	r3, #1100	; 0x44c
10001c88:	4298      	cmp	r0, r3
10001c8a:	d92f      	bls.n	10001cec <lowpower_set_system_voltage+0x88>
10001c8c:	f240 4365 	movw	r3, #1125	; 0x465
10001c90:	4298      	cmp	r0, r3
10001c92:	d92f      	bls.n	10001cf4 <lowpower_set_system_voltage+0x90>
10001c94:	f240 437e 	movw	r3, #1150	; 0x47e
10001c98:	4298      	cmp	r0, r3
10001c9a:	d92f      	bls.n	10001cfc <lowpower_set_system_voltage+0x98>
10001c9c:	f5b0 6f93 	cmp.w	r0, #1176	; 0x498
10001ca0:	bf2c      	ite	cs
10001ca2:	220a      	movcs	r2, #10
10001ca4:	2209      	movcc	r2, #9
10001ca6:	211f      	movs	r1, #31
10001ca8:	201e      	movs	r0, #30
10001caa:	e002      	b.n	10001cb2 <lowpower_set_system_voltage+0x4e>
10001cac:	2202      	movs	r2, #2
10001cae:	2113      	movs	r1, #19
10001cb0:	200e      	movs	r0, #14
10001cb2:	4c13      	ldr	r4, [pc, #76]	; (10001d00 <lowpower_set_system_voltage+0x9c>)
10001cb4:	69e3      	ldr	r3, [r4, #28]
10001cb6:	f423 43f8 	bic.w	r3, r3, #31744	; 0x7c00
10001cba:	f023 031f 	bic.w	r3, r3, #31
10001cbe:	4303      	orrs	r3, r0
10001cc0:	ea43 2381 	orr.w	r3, r3, r1, lsl #10
10001cc4:	61e3      	str	r3, [r4, #28]
10001cc6:	6923      	ldr	r3, [r4, #16]
10001cc8:	f423 13f0 	bic.w	r3, r3, #1966080	; 0x1e0000
10001ccc:	ea43 4342 	orr.w	r3, r3, r2, lsl #17
10001cd0:	6123      	str	r3, [r4, #16]
10001cd2:	bd10      	pop	{r4, pc}
10001cd4:	2203      	movs	r2, #3
10001cd6:	2116      	movs	r1, #22
10001cd8:	2011      	movs	r0, #17
10001cda:	e7ea      	b.n	10001cb2 <lowpower_set_system_voltage+0x4e>
10001cdc:	2204      	movs	r2, #4
10001cde:	2119      	movs	r1, #25
10001ce0:	2014      	movs	r0, #20
10001ce2:	e7e6      	b.n	10001cb2 <lowpower_set_system_voltage+0x4e>
10001ce4:	2205      	movs	r2, #5
10001ce6:	211b      	movs	r1, #27
10001ce8:	2016      	movs	r0, #22
10001cea:	e7e2      	b.n	10001cb2 <lowpower_set_system_voltage+0x4e>
10001cec:	2206      	movs	r2, #6
10001cee:	211d      	movs	r1, #29
10001cf0:	2018      	movs	r0, #24
10001cf2:	e7de      	b.n	10001cb2 <lowpower_set_system_voltage+0x4e>
10001cf4:	2207      	movs	r2, #7
10001cf6:	211e      	movs	r1, #30
10001cf8:	201b      	movs	r0, #27
10001cfa:	e7da      	b.n	10001cb2 <lowpower_set_system_voltage+0x4e>
10001cfc:	2208      	movs	r2, #8
10001cfe:	e7d2      	b.n	10001ca6 <lowpower_set_system_voltage+0x42>
10001d00:	50020000 	.word	0x50020000

10001d04 <lowpower_set_voltage_for_process>:
10001d04:	f44f 231f 	mov.w	r3, #651264	; 0x9f000
10001d08:	b410      	push	{r4}
10001d0a:	f8d3 2d30 	ldr.w	r2, [r3, #3376]	; 0xd30
10001d0e:	f8d3 3d40 	ldr.w	r3, [r3, #3392]	; 0xd40
10001d12:	f012 0f01 	tst.w	r2, #1
10001d16:	f003 0401 	and.w	r4, r3, #1
10001d1a:	d109      	bne.n	10001d30 <lowpower_set_voltage_for_process+0x2c>
10001d1c:	b9a4      	cbnz	r4, 10001d48 <lowpower_set_voltage_for_process+0x44>
10001d1e:	2801      	cmp	r0, #1
10001d20:	d030      	beq.n	10001d84 <lowpower_set_voltage_for_process+0x80>
10001d22:	2802      	cmp	r0, #2
10001d24:	d122      	bne.n	10001d6c <lowpower_set_voltage_for_process+0x68>
10001d26:	f240 407e 	movw	r0, #1150	; 0x47e
10001d2a:	bc10      	pop	{r4}
10001d2c:	f7ff bf9a 	b.w	10001c64 <lowpower_set_system_voltage>
10001d30:	4916      	ldr	r1, [pc, #88]	; (10001d8c <lowpower_set_voltage_for_process+0x88>)
10001d32:	0852      	lsrs	r2, r2, #1
10001d34:	b96c      	cbnz	r4, 10001d52 <lowpower_set_voltage_for_process+0x4e>
10001d36:	428a      	cmp	r2, r1
10001d38:	d8f1      	bhi.n	10001d1e <lowpower_set_voltage_for_process+0x1a>
10001d3a:	2801      	cmp	r0, #1
10001d3c:	d0f3      	beq.n	10001d26 <lowpower_set_voltage_for_process+0x22>
10001d3e:	2802      	cmp	r0, #2
10001d40:	d017      	beq.n	10001d72 <lowpower_set_voltage_for_process+0x6e>
10001d42:	f240 4033 	movw	r0, #1075	; 0x433
10001d46:	e7f0      	b.n	10001d2a <lowpower_set_voltage_for_process+0x26>
10001d48:	4a10      	ldr	r2, [pc, #64]	; (10001d8c <lowpower_set_voltage_for_process+0x88>)
10001d4a:	ebb2 0f53 	cmp.w	r2, r3, lsr #1
10001d4e:	d2f4      	bcs.n	10001d3a <lowpower_set_voltage_for_process+0x36>
10001d50:	e7e5      	b.n	10001d1e <lowpower_set_voltage_for_process+0x1a>
10001d52:	085b      	lsrs	r3, r3, #1
10001d54:	4293      	cmp	r3, r2
10001d56:	bf28      	it	cs
10001d58:	4613      	movcs	r3, r2
10001d5a:	428b      	cmp	r3, r1
10001d5c:	d9ed      	bls.n	10001d3a <lowpower_set_voltage_for_process+0x36>
10001d5e:	4a0c      	ldr	r2, [pc, #48]	; (10001d90 <lowpower_set_voltage_for_process+0x8c>)
10001d60:	4293      	cmp	r3, r2
10001d62:	d9dc      	bls.n	10001d1e <lowpower_set_voltage_for_process+0x1a>
10001d64:	2801      	cmp	r0, #1
10001d66:	d007      	beq.n	10001d78 <lowpower_set_voltage_for_process+0x74>
10001d68:	2802      	cmp	r0, #2
10001d6a:	d008      	beq.n	10001d7e <lowpower_set_voltage_for_process+0x7a>
10001d6c:	f44f 707a 	mov.w	r0, #1000	; 0x3e8
10001d70:	e7db      	b.n	10001d2a <lowpower_set_voltage_for_process+0x26>
10001d72:	f44f 6096 	mov.w	r0, #1200	; 0x4b0
10001d76:	e7d8      	b.n	10001d2a <lowpower_set_voltage_for_process+0x26>
10001d78:	f240 4001 	movw	r0, #1025	; 0x401
10001d7c:	e7d5      	b.n	10001d2a <lowpower_set_voltage_for_process+0x26>
10001d7e:	f240 401a 	movw	r0, #1050	; 0x41a
10001d82:	e7d2      	b.n	10001d2a <lowpower_set_voltage_for_process+0x26>
10001d84:	f240 404c 	movw	r0, #1100	; 0x44c
10001d88:	e7cf      	b.n	10001d2a <lowpower_set_voltage_for_process+0x26>
10001d8a:	bf00      	nop
10001d8c:	0101dfa0 	.word	0x0101dfa0
10001d90:	014b1da0 	.word	0x014b1da0

10001d94 <POWER_SetVoltageForFreq>:
10001d94:	4b18      	ldr	r3, [pc, #96]	; (10001df8 <POWER_SetVoltageForFreq+0x64>)
10001d96:	4298      	cmp	r0, r3
10001d98:	f44f 231f 	mov.w	r3, #651264	; 0x9f000
10001d9c:	d80c      	bhi.n	10001db8 <POWER_SetVoltageForFreq+0x24>
10001d9e:	2000      	movs	r0, #0
10001da0:	f8d3 2ce0 	ldr.w	r2, [r3, #3296]	; 0xce0
10001da4:	f8d3 1ce4 	ldr.w	r1, [r3, #3300]	; 0xce4
10001da8:	07d3      	lsls	r3, r2, #31
10001daa:	bf41      	itttt	mi
10001dac:	4b13      	ldrmi	r3, [pc, #76]	; (10001dfc <POWER_SetVoltageForFreq+0x68>)
10001dae:	0852      	lsrmi	r2, r2, #1
10001db0:	611a      	strmi	r2, [r3, #16]
10001db2:	6159      	strmi	r1, [r3, #20]
10001db4:	f7ff bfa6 	b.w	10001d04 <lowpower_set_voltage_for_process>
10001db8:	4a11      	ldr	r2, [pc, #68]	; (10001e00 <POWER_SetVoltageForFreq+0x6c>)
10001dba:	4290      	cmp	r0, r2
10001dbc:	d80d      	bhi.n	10001dda <POWER_SetVoltageForFreq+0x46>
10001dbe:	f8d3 2ce8 	ldr.w	r2, [r3, #3304]	; 0xce8
10001dc2:	f8d3 1cec 	ldr.w	r1, [r3, #3308]	; 0xcec
10001dc6:	07d0      	lsls	r0, r2, #31
10001dc8:	bf42      	ittt	mi
10001dca:	4b0c      	ldrmi	r3, [pc, #48]	; (10001dfc <POWER_SetVoltageForFreq+0x68>)
10001dcc:	0852      	lsrmi	r2, r2, #1
10001dce:	611a      	strmi	r2, [r3, #16]
10001dd0:	f04f 0001 	mov.w	r0, #1
10001dd4:	bf48      	it	mi
10001dd6:	6159      	strmi	r1, [r3, #20]
10001dd8:	e7ec      	b.n	10001db4 <POWER_SetVoltageForFreq+0x20>
10001dda:	f8d3 2cd8 	ldr.w	r2, [r3, #3288]	; 0xcd8
10001dde:	f8d3 1cdc 	ldr.w	r1, [r3, #3292]	; 0xcdc
10001de2:	07d3      	lsls	r3, r2, #31
10001de4:	bf42      	ittt	mi
10001de6:	4b05      	ldrmi	r3, [pc, #20]	; (10001dfc <POWER_SetVoltageForFreq+0x68>)
10001de8:	0852      	lsrmi	r2, r2, #1
10001dea:	611a      	strmi	r2, [r3, #16]
10001dec:	f04f 0002 	mov.w	r0, #2
10001df0:	bf48      	it	mi
10001df2:	6159      	strmi	r1, [r3, #20]
10001df4:	e7de      	b.n	10001db4 <POWER_SetVoltageForFreq+0x20>
10001df6:	bf00      	nop
10001df8:	05f5e100 	.word	0x05f5e100
10001dfc:	50020000 	.word	0x50020000
10001e00:	07bfa480 	.word	0x07bfa480

10001e04 <SDK_DelayAtLeastUs>:
10001e04:	b508      	push	{r3, lr}
10001e06:	b150      	cbz	r0, 10001e1e <loop97+0x8>
10001e08:	2300      	movs	r3, #0
10001e0a:	4a05      	ldr	r2, [pc, #20]	; (10001e20 <loop97+0xa>)
10001e0c:	fba0 0101 	umull	r0, r1, r0, r1
10001e10:	f7fe f98e 	bl	10000130 <__aeabi_uldivmod>
10001e14:	4600      	mov	r0, r0

10001e16 <loop97>:
10001e16:	f1a0 0001 	sub.w	r0, r0, #1
10001e1a:	2800      	cmp	r0, #0
10001e1c:	d1fb      	bne.n	10001e16 <loop97>
10001e1e:	bd08      	pop	{r3, pc}
10001e20:	003d0900 	.word	0x003d0900

10001e24 <SystemInit>:
10001e24:	b508      	push	{r3, lr}
10001e26:	4b11      	ldr	r3, [pc, #68]	; (10001e6c <SystemInit+0x48>)
10001e28:	4911      	ldr	r1, [pc, #68]	; (10001e70 <SystemInit+0x4c>)
10001e2a:	f8d3 2088 	ldr.w	r2, [r3, #136]	; 0x88
10001e2e:	f042 020f 	orr.w	r2, r2, #15
10001e32:	f8c3 2088 	str.w	r2, [r3, #136]	; 0x88
10001e36:	f8d1 2088 	ldr.w	r2, [r1, #136]	; 0x88
10001e3a:	f042 020f 	orr.w	r2, r2, #15
10001e3e:	f8c1 2088 	str.w	r2, [r1, #136]	; 0x88
10001e42:	f8d3 208c 	ldr.w	r2, [r3, #140]	; 0x8c
10001e46:	f442 6240 	orr.w	r2, r2, #3072	; 0xc00
10001e4a:	f042 0203 	orr.w	r2, r2, #3
10001e4e:	f8c3 208c 	str.w	r2, [r3, #140]	; 0x8c
10001e52:	4a08      	ldr	r2, [pc, #32]	; (10001e74 <SystemInit+0x50>)
10001e54:	609a      	str	r2, [r3, #8]
10001e56:	f04f 43a0 	mov.w	r3, #1342177280	; 0x50000000
10001e5a:	2200      	movs	r2, #0
10001e5c:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
10001e60:	2278      	movs	r2, #120	; 0x78
10001e62:	f8c3 2220 	str.w	r2, [r3, #544]	; 0x220
10001e66:	f001 fd24 	bl	100038b2 <SystemInitHook>
10001e6a:	bd08      	pop	{r3, pc}
10001e6c:	e000ed00 	.word	0xe000ed00
10001e70:	e002ed00 	.word	0xe002ed00
10001e74:	10000000 	.word	0x10000000

10001e78 <GPIO_PortInit>:
10001e78:	2001      	movs	r0, #1
10001e7a:	4b08      	ldr	r3, [pc, #32]	; (10001e9c <GPIO_PortInit+0x24>)
10001e7c:	f833 3011 	ldrh.w	r3, [r3, r1, lsl #1]
10001e80:	0a1a      	lsrs	r2, r3, #8
10001e82:	b2db      	uxtb	r3, r3
10001e84:	4098      	lsls	r0, r3
10001e86:	f102 0388 	add.w	r3, r2, #136	; 0x88
10001e8a:	f04f 42a0 	mov.w	r2, #1342177280	; 0x50000000
10001e8e:	f842 0023 	str.w	r0, [r2, r3, lsl #2]
10001e92:	4b03      	ldr	r3, [pc, #12]	; (10001ea0 <GPIO_PortInit+0x28>)
10001e94:	f853 0021 	ldr.w	r0, [r3, r1, lsl #2]
10001e98:	f001 bd04 	b.w	100038a4 <RESET_PeripheralReset>
10001e9c:	10004260 	.word	0x10004260
10001ea0:	100041d8 	.word	0x100041d8

10001ea4 <PINT_GetInstance>:
10001ea4:	4b05      	ldr	r3, [pc, #20]	; (10001ebc <PINT_GetInstance+0x18>)
10001ea6:	4298      	cmp	r0, r3
10001ea8:	d005      	beq.n	10001eb6 <PINT_GetInstance+0x12>
10001eaa:	f1b0 2f50 	cmp.w	r0, #1342197760	; 0x50005000
10001eae:	bf14      	ite	ne
10001eb0:	2002      	movne	r0, #2
10001eb2:	2001      	moveq	r0, #1
10001eb4:	4770      	bx	lr
10001eb6:	2000      	movs	r0, #0
10001eb8:	4770      	bx	lr
10001eba:	bf00      	nop
10001ebc:	50004000 	.word	0x50004000

10001ec0 <PINT_Init>:
10001ec0:	b570      	push	{r4, r5, r6, lr}
10001ec2:	4605      	mov	r5, r0
10001ec4:	f7ff ffee 	bl	10001ea4 <PINT_GetInstance>
10001ec8:	4604      	mov	r4, r0
10001eca:	b1f8      	cbz	r0, 10001f0c <PINT_Init+0x4c>
10001ecc:	2200      	movs	r2, #0
10001ece:	2102      	movs	r1, #2
10001ed0:	4b14      	ldr	r3, [pc, #80]	; (10001f24 <PINT_Init+0x64>)
10001ed2:	e9c3 2200 	strd	r2, r2, [r3]
10001ed6:	2300      	movs	r3, #0
10001ed8:	2006      	movs	r0, #6
10001eda:	461e      	mov	r6, r3
10001edc:	eb03 0243 	add.w	r2, r3, r3, lsl #1
10001ee0:	3208      	adds	r2, #8
10001ee2:	3301      	adds	r3, #1
10001ee4:	fa00 f202 	lsl.w	r2, r0, r2
10001ee8:	4299      	cmp	r1, r3
10001eea:	ea46 0602 	orr.w	r6, r6, r2
10001eee:	d8f5      	bhi.n	10001edc <PINT_Init+0x1c>
10001ef0:	f04f 43a0 	mov.w	r3, #1342177280	; 0x50000000
10001ef4:	b98c      	cbnz	r4, 10001f1a <PINT_Init+0x5a>
10001ef6:	f44f 2280 	mov.w	r2, #262144	; 0x40000
10001efa:	f8c3 2220 	str.w	r2, [r3, #544]	; 0x220
10001efe:	4b0a      	ldr	r3, [pc, #40]	; (10001f28 <PINT_Init+0x68>)
10001f00:	f853 0024 	ldr.w	r0, [r3, r4, lsl #2]
10001f04:	f001 fcbf 	bl	10003886 <RESET_ClearPeripheralReset>
10001f08:	632e      	str	r6, [r5, #48]	; 0x30
10001f0a:	bd70      	pop	{r4, r5, r6, pc}
10001f0c:	4601      	mov	r1, r0
10001f0e:	2220      	movs	r2, #32
10001f10:	4806      	ldr	r0, [pc, #24]	; (10001f2c <PINT_Init+0x6c>)
10001f12:	f001 fef8 	bl	10003d06 <memset>
10001f16:	2108      	movs	r1, #8
10001f18:	e7dd      	b.n	10001ed6 <PINT_Init+0x16>
10001f1a:	f04f 4280 	mov.w	r2, #1073741824	; 0x40000000
10001f1e:	f8c3 2228 	str.w	r2, [r3, #552]	; 0x228
10001f22:	e7ec      	b.n	10001efe <PINT_Init+0x3e>
10001f24:	300002dc 	.word	0x300002dc
10001f28:	100041f0 	.word	0x100041f0
10001f2c:	300002bc 	.word	0x300002bc

10001f30 <PINT_PinInterruptConfig>:
10001f30:	b570      	push	{r4, r5, r6, lr}
10001f32:	2501      	movs	r5, #1
10001f34:	4604      	mov	r4, r0
10001f36:	461e      	mov	r6, r3
10001f38:	f7ff ffb4 	bl	10001ea4 <PINT_GetInstance>
10001f3c:	408d      	lsls	r5, r1
10001f3e:	61e5      	str	r5, [r4, #28]
10001f40:	6225      	str	r5, [r4, #32]
10001f42:	b9b8      	cbnz	r0, 10001f74 <PINT_PinInterruptConfig+0x44>
10001f44:	4b0c      	ldr	r3, [pc, #48]	; (10001f78 <PINT_PinInterruptConfig+0x48>)
10001f46:	f012 0f10 	tst.w	r2, #16
10001f4a:	f843 6021 	str.w	r6, [r3, r1, lsl #2]
10001f4e:	bf14      	ite	ne
10001f50:	4629      	movne	r1, r5
10001f52:	2100      	moveq	r1, #0
10001f54:	6823      	ldr	r3, [r4, #0]
10001f56:	f012 0f11 	tst.w	r2, #17
10001f5a:	ea23 0305 	bic.w	r3, r3, r5
10001f5e:	ea43 0301 	orr.w	r3, r3, r1
10001f62:	6023      	str	r3, [r4, #0]
10001f64:	bf14      	ite	ne
10001f66:	60a5      	strne	r5, [r4, #8]
10001f68:	60e5      	streq	r5, [r4, #12]
10001f6a:	0793      	lsls	r3, r2, #30
10001f6c:	bf4c      	ite	mi
10001f6e:	6165      	strmi	r5, [r4, #20]
10001f70:	61a5      	strpl	r5, [r4, #24]
10001f72:	bd70      	pop	{r4, r5, r6, pc}
10001f74:	4b01      	ldr	r3, [pc, #4]	; (10001f7c <PINT_PinInterruptConfig+0x4c>)
10001f76:	e7e6      	b.n	10001f46 <PINT_PinInterruptConfig+0x16>
10001f78:	300002bc 	.word	0x300002bc
10001f7c:	300002dc 	.word	0x300002dc

10001f80 <INPUTMUX_Init>:
10001f80:	f04f 43a0 	mov.w	r3, #1342177280	; 0x50000000
10001f84:	f44f 6200 	mov.w	r2, #2048	; 0x800
10001f88:	f8c3 2220 	str.w	r2, [r3, #544]	; 0x220
10001f8c:	f503 43c0 	add.w	r3, r3, #24576	; 0x6000
10001f90:	1ac0      	subs	r0, r0, r3
10001f92:	bf18      	it	ne
10001f94:	2001      	movne	r0, #1
10001f96:	4b02      	ldr	r3, [pc, #8]	; (10001fa0 <INPUTMUX_Init+0x20>)
10001f98:	f853 0020 	ldr.w	r0, [r3, r0, lsl #2]
10001f9c:	f001 bc73 	b.w	10003886 <RESET_ClearPeripheralReset>
10001fa0:	100041f8 	.word	0x100041f8

10001fa4 <FLEXCOMM_GetInstance>:
10001fa4:	4603      	mov	r3, r0
10001fa6:	2000      	movs	r0, #0
10001fa8:	4a04      	ldr	r2, [pc, #16]	; (10001fbc <FLEXCOMM_GetInstance+0x18>)
10001faa:	f852 1b04 	ldr.w	r1, [r2], #4
10001fae:	428b      	cmp	r3, r1
10001fb0:	d002      	beq.n	10001fb8 <FLEXCOMM_GetInstance+0x14>
10001fb2:	3001      	adds	r0, #1
10001fb4:	2809      	cmp	r0, #9
10001fb6:	d1f8      	bne.n	10001faa <FLEXCOMM_GetInstance+0x6>
10001fb8:	4770      	bx	lr
10001fba:	bf00      	nop
10001fbc:	10004224 	.word	0x10004224

10001fc0 <FLEXCOMM_Init>:
10001fc0:	b538      	push	{r3, r4, r5, lr}
10001fc2:	460c      	mov	r4, r1
10001fc4:	4605      	mov	r5, r0
10001fc6:	f7ff ffed 	bl	10001fa4 <FLEXCOMM_GetInstance>
10001fca:	2101      	movs	r1, #1
10001fcc:	4b19      	ldr	r3, [pc, #100]	; (10002034 <FLEXCOMM_Init+0x74>)
10001fce:	f833 3010 	ldrh.w	r3, [r3, r0, lsl #1]
10001fd2:	0a1a      	lsrs	r2, r3, #8
10001fd4:	b2db      	uxtb	r3, r3
10001fd6:	4099      	lsls	r1, r3
10001fd8:	f102 0388 	add.w	r3, r2, #136	; 0x88
10001fdc:	f04f 42a0 	mov.w	r2, #1342177280	; 0x50000000
10001fe0:	f842 1023 	str.w	r1, [r2, r3, lsl #2]
10001fe4:	4b14      	ldr	r3, [pc, #80]	; (10002038 <FLEXCOMM_Init+0x78>)
10001fe6:	f853 0020 	ldr.w	r0, [r3, r0, lsl #2]
10001fea:	f001 fc5b 	bl	100038a4 <RESET_PeripheralReset>
10001fee:	b144      	cbz	r4, 10002002 <FLEXCOMM_Init+0x42>
10001ff0:	2c04      	cmp	r4, #4
10001ff2:	d814      	bhi.n	1000201e <FLEXCOMM_Init+0x5e>
10001ff4:	f8d5 3ff8 	ldr.w	r3, [r5, #4088]	; 0xff8
10001ff8:	1ce2      	adds	r2, r4, #3
10001ffa:	40d3      	lsrs	r3, r2
10001ffc:	f013 0f01 	tst.w	r3, #1
10002000:	d014      	beq.n	1000202c <FLEXCOMM_Init+0x6c>
10002002:	f8d5 3ff8 	ldr.w	r3, [r5, #4088]	; 0xff8
10002006:	071b      	lsls	r3, r3, #28
10002008:	d505      	bpl.n	10002016 <FLEXCOMM_Init+0x56>
1000200a:	f8d5 3ff8 	ldr.w	r3, [r5, #4088]	; 0xff8
1000200e:	f003 0307 	and.w	r3, r3, #7
10002012:	42a3      	cmp	r3, r4
10002014:	d10c      	bne.n	10002030 <FLEXCOMM_Init+0x70>
10002016:	2000      	movs	r0, #0
10002018:	f8c5 4ff8 	str.w	r4, [r5, #4088]	; 0xff8
1000201c:	bd38      	pop	{r3, r4, r5, pc}
1000201e:	2c05      	cmp	r4, #5
10002020:	d104      	bne.n	1000202c <FLEXCOMM_Init+0x6c>
10002022:	f8d5 3ff8 	ldr.w	r3, [r5, #4088]	; 0xff8
10002026:	f013 0f80 	tst.w	r3, #128	; 0x80
1000202a:	e7e9      	b.n	10002000 <FLEXCOMM_Init+0x40>
1000202c:	2003      	movs	r0, #3
1000202e:	e7f5      	b.n	1000201c <FLEXCOMM_Init+0x5c>
10002030:	2001      	movs	r0, #1
10002032:	e7f3      	b.n	1000201c <FLEXCOMM_Init+0x5c>
10002034:	10004268 	.word	0x10004268
10002038:	10004200 	.word	0x10004200

1000203c <z_fatal_error>:
1000203c:	b538      	push	{r3, r4, r5, lr}
1000203e:	f3ef 8511 	mrs	r5, BASEPRI
10002042:	2320      	movs	r3, #32
10002044:	f383 8812 	msr	BASEPRI_MAX, r3
10002048:	f3bf 8f6f 	isb	sy
1000204c:	4b06      	ldr	r3, [pc, #24]	; (10002068 <z_fatal_error+0x2c>)
1000204e:	689c      	ldr	r4, [r3, #8]
10002050:	f001 fd84 	bl	10003b5c <k_sys_fatal_error_handler>
10002054:	f385 8811 	msr	BASEPRI, r5
10002058:	f3bf 8f6f 	isb	sy
1000205c:	4620      	mov	r0, r4
1000205e:	e8bd 4038 	ldmia.w	sp!, {r3, r4, r5, lr}
10002062:	f7fe bc45 	b.w	100008f0 <z_impl_k_thread_abort>
10002066:	bf00      	nop
10002068:	300002e4 	.word	0x300002e4

1000206c <z_sys_init_run_level>:
1000206c:	b538      	push	{r3, r4, r5, lr}
1000206e:	4b09      	ldr	r3, [pc, #36]	; (10002094 <z_sys_init_run_level+0x28>)
10002070:	f853 4020 	ldr.w	r4, [r3, r0, lsl #2]
10002074:	3001      	adds	r0, #1
10002076:	f853 5020 	ldr.w	r5, [r3, r0, lsl #2]
1000207a:	42a5      	cmp	r5, r4
1000207c:	d800      	bhi.n	10002080 <z_sys_init_run_level+0x14>
1000207e:	bd38      	pop	{r3, r4, r5, pc}
10002080:	6863      	ldr	r3, [r4, #4]
10002082:	b123      	cbz	r3, 1000208e <z_sys_init_run_level+0x22>
10002084:	4620      	mov	r0, r4
10002086:	f001 fd6c 	bl	10003b62 <do_device_init>
1000208a:	3408      	adds	r4, #8
1000208c:	e7f5      	b.n	1000207a <z_sys_init_run_level+0xe>
1000208e:	6823      	ldr	r3, [r4, #0]
10002090:	4798      	blx	r3
10002092:	e7fa      	b.n	1000208a <z_sys_init_run_level+0x1e>
10002094:	10004248 	.word	0x10004248

10002098 <bg_thread_main>:
10002098:	2201      	movs	r2, #1
1000209a:	b570      	push	{r4, r5, r6, lr}
1000209c:	4b2a      	ldr	r3, [pc, #168]	; (10002148 <bg_thread_main+0xb0>)
1000209e:	2003      	movs	r0, #3
100020a0:	b086      	sub	sp, #24
100020a2:	701a      	strb	r2, [r3, #0]
100020a4:	f7ff ffe2 	bl	1000206c <z_sys_init_run_level>
100020a8:	f000 fdb0 	bl	10002c0c <boot_banner>
100020ac:	f001 fd75 	bl	10003b9a <z_init_static>
100020b0:	2004      	movs	r0, #4
100020b2:	f7ff ffdb 	bl	1000206c <z_sys_init_run_level>
100020b6:	4c25      	ldr	r4, [pc, #148]	; (1000214c <bg_thread_main+0xb4>)
100020b8:	4d25      	ldr	r5, [pc, #148]	; (10002150 <bg_thread_main+0xb8>)
100020ba:	4626      	mov	r6, r4
100020bc:	42ae      	cmp	r6, r5
100020be:	f104 0430 	add.w	r4, r4, #48	; 0x30
100020c2:	d310      	bcc.n	100020e6 <bg_thread_main+0x4e>
100020c4:	f000 fac4 	bl	10002650 <k_sched_lock>
100020c8:	4c20      	ldr	r4, [pc, #128]	; (1000214c <bg_thread_main+0xb4>)
100020ca:	4e22      	ldr	r6, [pc, #136]	; (10002154 <bg_thread_main+0xbc>)
100020cc:	42ac      	cmp	r4, r5
100020ce:	d326      	bcc.n	1000211e <bg_thread_main+0x86>
100020d0:	f000 fad2 	bl	10002678 <k_sched_unlock>
100020d4:	f7fe f9a0 	bl	10000418 <main>
100020d8:	4a1f      	ldr	r2, [pc, #124]	; (10002158 <bg_thread_main+0xc0>)
100020da:	7b13      	ldrb	r3, [r2, #12]
100020dc:	f023 0301 	bic.w	r3, r3, #1
100020e0:	7313      	strb	r3, [r2, #12]
100020e2:	b006      	add	sp, #24
100020e4:	bd70      	pop	{r4, r5, r6, pc}
100020e6:	f854 3c0c 	ldr.w	r3, [r4, #-12]
100020ea:	9305      	str	r3, [sp, #20]
100020ec:	f854 3c10 	ldr.w	r3, [r4, #-16]
100020f0:	9304      	str	r3, [sp, #16]
100020f2:	f854 3c14 	ldr.w	r3, [r4, #-20]
100020f6:	9303      	str	r3, [sp, #12]
100020f8:	f854 3c18 	ldr.w	r3, [r4, #-24]
100020fc:	9302      	str	r3, [sp, #8]
100020fe:	f854 3c1c 	ldr.w	r3, [r4, #-28]
10002102:	9301      	str	r3, [sp, #4]
10002104:	f854 3c20 	ldr.w	r3, [r4, #-32]
10002108:	9300      	str	r3, [sp, #0]
1000210a:	e954 230a 	ldrd	r2, r3, [r4, #-40]	; 0x28
1000210e:	e954 010c 	ldrd	r0, r1, [r4, #-48]	; 0x30
10002112:	f000 f8db 	bl	100022cc <z_setup_new_thread>
10002116:	f854 3c30 	ldr.w	r3, [r4, #-48]
1000211a:	655e      	str	r6, [r3, #84]	; 0x54
1000211c:	e7cd      	b.n	100020ba <bg_thread_main+0x22>
1000211e:	e9d4 230a 	ldrd	r2, r3, [r4, #40]	; 0x28
10002122:	f1b3 3fff 	cmp.w	r3, #4294967295	; 0xffffffff
10002126:	bf08      	it	eq
10002128:	f1b2 3fff 	cmpeq.w	r2, #4294967295	; 0xffffffff
1000212c:	d005      	beq.n	1000213a <bg_thread_main+0xa2>
1000212e:	ea52 0103 	orrs.w	r1, r2, r3
10002132:	6820      	ldr	r0, [r4, #0]
10002134:	d103      	bne.n	1000213e <bg_thread_main+0xa6>
10002136:	f001 fd3c 	bl	10003bb2 <z_impl_k_thread_start>
1000213a:	3430      	adds	r4, #48	; 0x30
1000213c:	e7c6      	b.n	100020cc <bg_thread_main+0x34>
1000213e:	4631      	mov	r1, r6
10002140:	3018      	adds	r0, #24
10002142:	f000 fc69 	bl	10002a18 <z_add_timeout>
10002146:	e7f8      	b.n	1000213a <bg_thread_main+0xa2>
10002148:	30000356 	.word	0x30000356
1000214c:	1000408c 	.word	0x1000408c
10002150:	1000408c 	.word	0x1000408c
10002154:	10003c6f 	.word	0x10003c6f
10002158:	300000d8 	.word	0x300000d8

1000215c <z_bss_zero>:
1000215c:	b508      	push	{r3, lr}
1000215e:	4803      	ldr	r0, [pc, #12]	; (1000216c <z_bss_zero+0x10>)
10002160:	4a03      	ldr	r2, [pc, #12]	; (10002170 <z_bss_zero+0x14>)
10002162:	2100      	movs	r1, #0
10002164:	1a12      	subs	r2, r2, r0
10002166:	f001 fd14 	bl	10003b92 <z_early_memset>
1000216a:	bd08      	pop	{r3, pc}
1000216c:	30000040 	.word	0x30000040
10002170:	30000358 	.word	0x30000358

10002174 <z_init_cpu>:
10002174:	2300      	movs	r3, #0
10002176:	2201      	movs	r2, #1
10002178:	b570      	push	{r4, r5, r6, lr}
1000217a:	b086      	sub	sp, #24
1000217c:	e9cd 2304 	strd	r2, r3, [sp, #16]
10002180:	220f      	movs	r2, #15
10002182:	9301      	str	r3, [sp, #4]
10002184:	e9cd 3202 	strd	r3, r2, [sp, #8]
10002188:	2314      	movs	r3, #20
1000218a:	f44f 72a0 	mov.w	r2, #320	; 0x140
1000218e:	4d0e      	ldr	r5, [pc, #56]	; (100021c8 <z_init_cpu+0x54>)
10002190:	4e0e      	ldr	r6, [pc, #56]	; (100021cc <z_init_cpu+0x58>)
10002192:	fb03 5500 	mla	r5, r3, r0, r5
10002196:	490e      	ldr	r1, [pc, #56]	; (100021d0 <z_init_cpu+0x5c>)
10002198:	eb06 16c0 	add.w	r6, r6, r0, lsl #7
1000219c:	4604      	mov	r4, r0
1000219e:	fb02 1100 	mla	r1, r2, r0, r1
100021a2:	4b0c      	ldr	r3, [pc, #48]	; (100021d4 <z_init_cpu+0x60>)
100021a4:	4630      	mov	r0, r6
100021a6:	9500      	str	r5, [sp, #0]
100021a8:	f000 f890 	bl	100022cc <z_setup_new_thread>
100021ac:	7b73      	ldrb	r3, [r6, #13]
100021ae:	742c      	strb	r4, [r5, #16]
100021b0:	f023 0304 	bic.w	r3, r3, #4
100021b4:	7373      	strb	r3, [r6, #13]
100021b6:	4b08      	ldr	r3, [pc, #32]	; (100021d8 <z_init_cpu+0x64>)
100021b8:	3401      	adds	r4, #1
100021ba:	eb03 23c4 	add.w	r3, r3, r4, lsl #11
100021be:	60ee      	str	r6, [r5, #12]
100021c0:	606b      	str	r3, [r5, #4]
100021c2:	b006      	add	sp, #24
100021c4:	bd70      	pop	{r4, r5, r6, pc}
100021c6:	bf00      	nop
100021c8:	300002e4 	.word	0x300002e4
100021cc:	30000058 	.word	0x30000058
100021d0:	30000b58 	.word	0x30000b58
100021d4:	10003b9d 	.word	0x10003b9d
100021d8:	30000358 	.word	0x30000358

100021dc <z_cstart>:
100021dc:	b5bf      	push	{r0, r1, r2, r3, r4, r5, r7, lr}
100021de:	2000      	movs	r0, #0
100021e0:	f7ff ff44 	bl	1000206c <z_sys_init_run_level>
100021e4:	4b31      	ldr	r3, [pc, #196]	; (100022ac <z_cstart+0xd0>)
100021e6:	f503 6200 	add.w	r2, r3, #2048	; 0x800
100021ea:	f382 8808 	msr	MSP, r2
100021ee:	f383 880a 	msr	MSPLIM, r3
100021f2:	2500      	movs	r5, #0
100021f4:	23e0      	movs	r3, #224	; 0xe0
100021f6:	4c2e      	ldr	r4, [pc, #184]	; (100022b0 <z_cstart+0xd4>)
100021f8:	4e2e      	ldr	r6, [pc, #184]	; (100022b4 <z_cstart+0xd8>)
100021fa:	f884 3022 	strb.w	r3, [r4, #34]	; 0x22
100021fe:	77e5      	strb	r5, [r4, #31]
10002200:	7625      	strb	r5, [r4, #24]
10002202:	7665      	strb	r5, [r4, #25]
10002204:	76a5      	strb	r5, [r4, #26]
10002206:	f884 5020 	strb.w	r5, [r4, #32]
1000220a:	76e5      	strb	r5, [r4, #27]
1000220c:	6a63      	ldr	r3, [r4, #36]	; 0x24
1000220e:	4f2a      	ldr	r7, [pc, #168]	; (100022b8 <z_cstart+0xdc>)
10002210:	f443 23e0 	orr.w	r3, r3, #458752	; 0x70000
10002214:	6263      	str	r3, [r4, #36]	; 0x24
10002216:	6a63      	ldr	r3, [r4, #36]	; 0x24
10002218:	f443 2300 	orr.w	r3, r3, #524288	; 0x80000
1000221c:	6263      	str	r3, [r4, #36]	; 0x24
1000221e:	63a5      	str	r5, [r4, #56]	; 0x38
10002220:	68e3      	ldr	r3, [r4, #12]
10002222:	b29b      	uxth	r3, r3
10002224:	f043 63bf 	orr.w	r3, r3, #100139008	; 0x5f80000
10002228:	f443 3308 	orr.w	r3, r3, #139264	; 0x22000
1000222c:	60e3      	str	r3, [r4, #12]
1000222e:	f7fe fb2d 	bl	1000088c <z_arm_fault_init>
10002232:	f7fe fc63 	bl	10000afc <z_arm_cpu_idle_init>
10002236:	f04f 33ff 	mov.w	r3, #4294967295	; 0xffffffff
1000223a:	62a3      	str	r3, [r4, #40]	; 0x28
1000223c:	62e3      	str	r3, [r4, #44]	; 0x2c
1000223e:	f7fe fde9 	bl	10000e14 <z_arm_mpu_init>
10002242:	f7fe fc7f 	bl	10000b44 <z_arm_configure_static_mpu_regions>
10002246:	f240 1201 	movw	r2, #257	; 0x101
1000224a:	4b1c      	ldr	r3, [pc, #112]	; (100022bc <z_cstart+0xe0>)
1000224c:	4c1c      	ldr	r4, [pc, #112]	; (100022c0 <z_cstart+0xe4>)
1000224e:	819a      	strh	r2, [r3, #12]
10002250:	60b3      	str	r3, [r6, #8]
10002252:	e9c3 5518 	strd	r5, r5, [r3, #96]	; 0x60
10002256:	66dd      	str	r5, [r3, #108]	; 0x6c
10002258:	f001 fc6c 	bl	10003b34 <z_device_state_init>
1000225c:	2001      	movs	r0, #1
1000225e:	f7ff ff05 	bl	1000206c <z_sys_init_run_level>
10002262:	2002      	movs	r0, #2
10002264:	f7ff ff02 	bl	1000206c <z_sys_init_run_level>
10002268:	f000 fa3a 	bl	100026e0 <z_sched_init>
1000226c:	4b15      	ldr	r3, [pc, #84]	; (100022c4 <z_cstart+0xe8>)
1000226e:	6174      	str	r4, [r6, #20]
10002270:	9305      	str	r3, [sp, #20]
10002272:	2301      	movs	r3, #1
10002274:	4914      	ldr	r1, [pc, #80]	; (100022c8 <z_cstart+0xec>)
10002276:	f44f 6280 	mov.w	r2, #1024	; 0x400
1000227a:	e9cd 5303 	strd	r5, r3, [sp, #12]
1000227e:	4620      	mov	r0, r4
10002280:	463b      	mov	r3, r7
10002282:	e9cd 5501 	strd	r5, r5, [sp, #4]
10002286:	9500      	str	r5, [sp, #0]
10002288:	f000 f820 	bl	100022cc <z_setup_new_thread>
1000228c:	4606      	mov	r6, r0
1000228e:	7b62      	ldrb	r2, [r4, #13]
10002290:	4620      	mov	r0, r4
10002292:	f022 0204 	bic.w	r2, r2, #4
10002296:	7362      	strb	r2, [r4, #13]
10002298:	f001 fc9f 	bl	10003bda <z_ready_thread>
1000229c:	4628      	mov	r0, r5
1000229e:	f7ff ff69 	bl	10002174 <z_init_cpu>
100022a2:	463a      	mov	r2, r7
100022a4:	4631      	mov	r1, r6
100022a6:	4620      	mov	r0, r4
100022a8:	f7fe fc04 	bl	10000ab4 <arch_switch_to_main_thread>
100022ac:	30000358 	.word	0x30000358
100022b0:	e000ed00 	.word	0xe000ed00
100022b4:	300002e4 	.word	0x300002e4
100022b8:	10002099 	.word	0x10002099
100022bc:	30000158 	.word	0x30000158
100022c0:	300000d8 	.word	0x300000d8
100022c4:	100042cd 	.word	0x100042cd
100022c8:	30000c98 	.word	0x30000c98

100022cc <z_setup_new_thread>:
100022cc:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
100022d0:	4698      	mov	r8, r3
100022d2:	b085      	sub	sp, #20
100022d4:	f100 0358 	add.w	r3, r0, #88	; 0x58
100022d8:	e9c0 3316 	strd	r3, r3, [r0, #88]	; 0x58
100022dc:	9b10      	ldr	r3, [sp, #64]	; 0x40
100022de:	2600      	movs	r6, #0
100022e0:	7303      	strb	r3, [r0, #12]
100022e2:	2304      	movs	r3, #4
100022e4:	3207      	adds	r2, #7
100022e6:	f022 0507 	bic.w	r5, r2, #7
100022ea:	7343      	strb	r3, [r0, #13]
100022ec:	9b0f      	ldr	r3, [sp, #60]	; 0x3c
100022ee:	eb01 0905 	add.w	r9, r1, r5
100022f2:	460f      	mov	r7, r1
100022f4:	7383      	strb	r3, [r0, #14]
100022f6:	4649      	mov	r1, r9
100022f8:	e9c0 6606 	strd	r6, r6, [r0, #24]
100022fc:	6086      	str	r6, [r0, #8]
100022fe:	73c6      	strb	r6, [r0, #15]
10002300:	4604      	mov	r4, r0
10002302:	f7fe f90b 	bl	1000051c <arch_tls_stack_setup>
10002306:	9b0e      	ldr	r3, [sp, #56]	; 0x38
10002308:	3007      	adds	r0, #7
1000230a:	f020 0007 	bic.w	r0, r0, #7
1000230e:	66a0      	str	r0, [r4, #104]	; 0x68
10002310:	e9c4 7518 	strd	r7, r5, [r4, #96]	; 0x60
10002314:	9302      	str	r3, [sp, #8]
10002316:	9b0d      	ldr	r3, [sp, #52]	; 0x34
10002318:	eba9 0900 	sub.w	r9, r9, r0
1000231c:	9301      	str	r3, [sp, #4]
1000231e:	9b0c      	ldr	r3, [sp, #48]	; 0x30
10002320:	464a      	mov	r2, r9
10002322:	9300      	str	r3, [sp, #0]
10002324:	4639      	mov	r1, r7
10002326:	4643      	mov	r3, r8
10002328:	4620      	mov	r0, r4
1000232a:	f7fe fba7 	bl	10000a7c <arch_new_thread>
1000232e:	4b05      	ldr	r3, [pc, #20]	; (10002344 <z_setup_new_thread+0x78>)
10002330:	6566      	str	r6, [r4, #84]	; 0x54
10002332:	689b      	ldr	r3, [r3, #8]
10002334:	b103      	cbz	r3, 10002338 <z_setup_new_thread+0x6c>
10002336:	6edb      	ldr	r3, [r3, #108]	; 0x6c
10002338:	4648      	mov	r0, r9
1000233a:	66e3      	str	r3, [r4, #108]	; 0x6c
1000233c:	b005      	add	sp, #20
1000233e:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
10002342:	bf00      	nop
10002344:	300002e4 	.word	0x300002e4

10002348 <unready_thread>:
10002348:	b538      	push	{r3, r4, r5, lr}
1000234a:	f990 200d 	ldrsb.w	r2, [r0, #13]
1000234e:	4601      	mov	r1, r0
10002350:	2a00      	cmp	r2, #0
10002352:	7b43      	ldrb	r3, [r0, #13]
10002354:	da04      	bge.n	10002360 <unready_thread+0x18>
10002356:	f003 037f 	and.w	r3, r3, #127	; 0x7f
1000235a:	7343      	strb	r3, [r0, #13]
1000235c:	f001 fc2b 	bl	10003bb6 <sys_dlist_remove>
10002360:	4d0d      	ldr	r5, [pc, #52]	; (10002398 <unready_thread+0x50>)
10002362:	462a      	mov	r2, r5
10002364:	f852 4f18 	ldr.w	r4, [r2, #24]!
10002368:	68ab      	ldr	r3, [r5, #8]
1000236a:	4294      	cmp	r4, r2
1000236c:	d000      	beq.n	10002370 <unready_thread+0x28>
1000236e:	b904      	cbnz	r4, 10002372 <unready_thread+0x2a>
10002370:	68ec      	ldr	r4, [r5, #12]
10002372:	428b      	cmp	r3, r1
10002374:	d007      	beq.n	10002386 <unready_thread+0x3e>
10002376:	7b5a      	ldrb	r2, [r3, #13]
10002378:	06d2      	lsls	r2, r2, #27
1000237a:	d104      	bne.n	10002386 <unready_thread+0x3e>
1000237c:	89da      	ldrh	r2, [r3, #14]
1000237e:	2a7f      	cmp	r2, #127	; 0x7f
10002380:	d901      	bls.n	10002386 <unready_thread+0x3e>
10002382:	69a2      	ldr	r2, [r4, #24]
10002384:	b12a      	cbz	r2, 10002392 <unready_thread+0x4a>
10002386:	42a3      	cmp	r3, r4
10002388:	d002      	beq.n	10002390 <unready_thread+0x48>
1000238a:	4620      	mov	r0, r4
1000238c:	f000 fa8c 	bl	100028a8 <z_reset_time_slice>
10002390:	4623      	mov	r3, r4
10002392:	616b      	str	r3, [r5, #20]
10002394:	bd38      	pop	{r3, r4, r5, pc}
10002396:	bf00      	nop
10002398:	300002e4 	.word	0x300002e4

1000239c <ready_thread>:
1000239c:	b570      	push	{r4, r5, r6, lr}
1000239e:	f990 300d 	ldrsb.w	r3, [r0, #13]
100023a2:	7b42      	ldrb	r2, [r0, #13]
100023a4:	2b00      	cmp	r3, #0
100023a6:	db36      	blt.n	10002416 <ready_thread+0x7a>
100023a8:	06d1      	lsls	r1, r2, #27
100023aa:	d134      	bne.n	10002416 <ready_thread+0x7a>
100023ac:	6983      	ldr	r3, [r0, #24]
100023ae:	2b00      	cmp	r3, #0
100023b0:	d131      	bne.n	10002416 <ready_thread+0x7a>
100023b2:	4c1c      	ldr	r4, [pc, #112]	; (10002424 <ready_thread+0x88>)
100023b4:	f062 027f 	orn	r2, r2, #127	; 0x7f
100023b8:	7342      	strb	r2, [r0, #13]
100023ba:	4622      	mov	r2, r4
100023bc:	f852 1f18 	ldr.w	r1, [r2, #24]!
100023c0:	4291      	cmp	r1, r2
100023c2:	bf18      	it	ne
100023c4:	460b      	movne	r3, r1
100023c6:	69e1      	ldr	r1, [r4, #28]
100023c8:	b923      	cbnz	r3, 100023d4 <ready_thread+0x38>
100023ca:	e9c0 2100 	strd	r2, r1, [r0]
100023ce:	6008      	str	r0, [r1, #0]
100023d0:	61e0      	str	r0, [r4, #28]
100023d2:	e00c      	b.n	100023ee <ready_thread+0x52>
100023d4:	f990 500e 	ldrsb.w	r5, [r0, #14]
100023d8:	f993 600e 	ldrsb.w	r6, [r3, #14]
100023dc:	42b5      	cmp	r5, r6
100023de:	d01b      	beq.n	10002418 <ready_thread+0x7c>
100023e0:	42ae      	cmp	r6, r5
100023e2:	dd19      	ble.n	10002418 <ready_thread+0x7c>
100023e4:	6859      	ldr	r1, [r3, #4]
100023e6:	e9c0 3100 	strd	r3, r1, [r0]
100023ea:	6008      	str	r0, [r1, #0]
100023ec:	6058      	str	r0, [r3, #4]
100023ee:	69a5      	ldr	r5, [r4, #24]
100023f0:	4295      	cmp	r5, r2
100023f2:	d000      	beq.n	100023f6 <ready_thread+0x5a>
100023f4:	b905      	cbnz	r5, 100023f8 <ready_thread+0x5c>
100023f6:	68e5      	ldr	r5, [r4, #12]
100023f8:	68a3      	ldr	r3, [r4, #8]
100023fa:	7b5a      	ldrb	r2, [r3, #13]
100023fc:	06d2      	lsls	r2, r2, #27
100023fe:	d104      	bne.n	1000240a <ready_thread+0x6e>
10002400:	89da      	ldrh	r2, [r3, #14]
10002402:	2a7f      	cmp	r2, #127	; 0x7f
10002404:	d901      	bls.n	1000240a <ready_thread+0x6e>
10002406:	69aa      	ldr	r2, [r5, #24]
10002408:	b152      	cbz	r2, 10002420 <ready_thread+0x84>
1000240a:	42ab      	cmp	r3, r5
1000240c:	d002      	beq.n	10002414 <ready_thread+0x78>
1000240e:	4628      	mov	r0, r5
10002410:	f000 fa4a 	bl	100028a8 <z_reset_time_slice>
10002414:	6165      	str	r5, [r4, #20]
10002416:	bd70      	pop	{r4, r5, r6, pc}
10002418:	4299      	cmp	r1, r3
1000241a:	d0d6      	beq.n	100023ca <ready_thread+0x2e>
1000241c:	681b      	ldr	r3, [r3, #0]
1000241e:	e7d3      	b.n	100023c8 <ready_thread+0x2c>
10002420:	6163      	str	r3, [r4, #20]
10002422:	e7f8      	b.n	10002416 <ready_thread+0x7a>
10002424:	300002e4 	.word	0x300002e4

10002428 <z_thread_halt>:
10002428:	2a00      	cmp	r2, #0
1000242a:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
1000242e:	bf0c      	ite	eq
10002430:	f04f 0910 	moveq.w	r9, #16
10002434:	f04f 0908 	movne.w	r9, #8
10002438:	7b42      	ldrb	r2, [r0, #13]
1000243a:	4604      	mov	r4, r0
1000243c:	ea19 0f02 	tst.w	r9, r2
10002440:	460f      	mov	r7, r1
10002442:	d121      	bne.n	10002488 <z_thread_halt+0x60>
10002444:	ea49 0302 	orr.w	r3, r9, r2
10002448:	09d2      	lsrs	r2, r2, #7
1000244a:	d12a      	bne.n	100024a2 <z_thread_halt+0x7a>
1000244c:	7343      	strb	r3, [r0, #13]
1000244e:	f1b9 0f08 	cmp.w	r9, #8
10002452:	d02c      	beq.n	100024ae <z_thread_halt+0x86>
10002454:	f04f 0800 	mov.w	r8, #0
10002458:	4e34      	ldr	r6, [pc, #208]	; (1000252c <z_thread_halt+0x104>)
1000245a:	4633      	mov	r3, r6
1000245c:	f853 5f18 	ldr.w	r5, [r3, #24]!
10002460:	429d      	cmp	r5, r3
10002462:	d000      	beq.n	10002466 <z_thread_halt+0x3e>
10002464:	b905      	cbnz	r5, 10002468 <z_thread_halt+0x40>
10002466:	68f5      	ldr	r5, [r6, #12]
10002468:	68b3      	ldr	r3, [r6, #8]
1000246a:	42ab      	cmp	r3, r5
1000246c:	d002      	beq.n	10002474 <z_thread_halt+0x4c>
1000246e:	4628      	mov	r0, r5
10002470:	f000 fa1a 	bl	100028a8 <z_reset_time_slice>
10002474:	f1b9 0f10 	cmp.w	r9, #16
10002478:	6175      	str	r5, [r6, #20]
1000247a:	d144      	bne.n	10002506 <z_thread_halt+0xde>
1000247c:	f3bf 8f5f 	dmb	sy
10002480:	7b63      	ldrb	r3, [r4, #13]
10002482:	f023 0360 	bic.w	r3, r3, #96	; 0x60
10002486:	7363      	strb	r3, [r4, #13]
10002488:	4b28      	ldr	r3, [pc, #160]	; (1000252c <z_thread_halt+0x104>)
1000248a:	689b      	ldr	r3, [r3, #8]
1000248c:	42a3      	cmp	r3, r4
1000248e:	d147      	bne.n	10002520 <z_thread_halt+0xf8>
10002490:	f3ef 8305 	mrs	r3, IPSR
10002494:	2b00      	cmp	r3, #0
10002496:	d143      	bne.n	10002520 <z_thread_halt+0xf8>
10002498:	4638      	mov	r0, r7
1000249a:	e8bd 43f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
1000249e:	f7fe ba3d 	b.w	1000091c <arch_swap>
100024a2:	f003 037f 	and.w	r3, r3, #127	; 0x7f
100024a6:	7343      	strb	r3, [r0, #13]
100024a8:	f001 fb85 	bl	10003bb6 <sys_dlist_remove>
100024ac:	e7cf      	b.n	1000244e <z_thread_halt+0x26>
100024ae:	68a3      	ldr	r3, [r4, #8]
100024b0:	b113      	cbz	r3, 100024b8 <z_thread_halt+0x90>
100024b2:	4620      	mov	r0, r4
100024b4:	f001 fb87 	bl	10003bc6 <unpend_thread_no_timeout>
100024b8:	f104 0018 	add.w	r0, r4, #24
100024bc:	f001 fbfd 	bl	10003cba <z_abort_timeout>
100024c0:	6da5      	ldr	r5, [r4, #88]	; 0x58
100024c2:	f104 0658 	add.w	r6, r4, #88	; 0x58
100024c6:	42ae      	cmp	r6, r5
100024c8:	d011      	beq.n	100024ee <z_thread_halt+0xc6>
100024ca:	f04f 0800 	mov.w	r8, #0
100024ce:	b175      	cbz	r5, 100024ee <z_thread_halt+0xc6>
100024d0:	4628      	mov	r0, r5
100024d2:	f001 fb78 	bl	10003bc6 <unpend_thread_no_timeout>
100024d6:	f105 0018 	add.w	r0, r5, #24
100024da:	f001 fbee 	bl	10003cba <z_abort_timeout>
100024de:	4628      	mov	r0, r5
100024e0:	f8c5 8078 	str.w	r8, [r5, #120]	; 0x78
100024e4:	f7ff ff5a 	bl	1000239c <ready_thread>
100024e8:	6da5      	ldr	r5, [r4, #88]	; 0x58
100024ea:	42ae      	cmp	r6, r5
100024ec:	d1ef      	bne.n	100024ce <z_thread_halt+0xa6>
100024ee:	4b0f      	ldr	r3, [pc, #60]	; (1000252c <z_thread_halt+0x104>)
100024f0:	689b      	ldr	r3, [r3, #8]
100024f2:	429c      	cmp	r4, r3
100024f4:	d1ae      	bne.n	10002454 <z_thread_halt+0x2c>
100024f6:	f3ef 8805 	mrs	r8, IPSR
100024fa:	f1b8 0800 	subs.w	r8, r8, #0
100024fe:	bf18      	it	ne
10002500:	f04f 0801 	movne.w	r8, #1
10002504:	e7a8      	b.n	10002458 <z_thread_halt+0x30>
10002506:	f1b8 0f00 	cmp.w	r8, #0
1000250a:	d0b7      	beq.n	1000247c <z_thread_halt+0x54>
1000250c:	f240 1201 	movw	r2, #257	; 0x101
10002510:	4b07      	ldr	r3, [pc, #28]	; (10002530 <z_thread_halt+0x108>)
10002512:	819a      	strh	r2, [r3, #12]
10002514:	2200      	movs	r2, #0
10002516:	60b3      	str	r3, [r6, #8]
10002518:	e9c3 2218 	strd	r2, r2, [r3, #96]	; 0x60
1000251c:	66da      	str	r2, [r3, #108]	; 0x6c
1000251e:	e7ad      	b.n	1000247c <z_thread_halt+0x54>
10002520:	f387 8811 	msr	BASEPRI, r7
10002524:	f3bf 8f6f 	isb	sy
10002528:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
1000252c:	300002e4 	.word	0x300002e4
10002530:	30000158 	.word	0x30000158

10002534 <move_thread_to_end_of_prio_q>:
10002534:	b570      	push	{r4, r5, r6, lr}
10002536:	f990 200d 	ldrsb.w	r2, [r0, #13]
1000253a:	4601      	mov	r1, r0
1000253c:	2a00      	cmp	r2, #0
1000253e:	7b43      	ldrb	r3, [r0, #13]
10002540:	da04      	bge.n	1000254c <move_thread_to_end_of_prio_q+0x18>
10002542:	f003 037f 	and.w	r3, r3, #127	; 0x7f
10002546:	7343      	strb	r3, [r0, #13]
10002548:	f001 fb35 	bl	10003bb6 <sys_dlist_remove>
1000254c:	4c1d      	ldr	r4, [pc, #116]	; (100025c4 <move_thread_to_end_of_prio_q+0x90>)
1000254e:	7b4b      	ldrb	r3, [r1, #13]
10002550:	4622      	mov	r2, r4
10002552:	f063 037f 	orn	r3, r3, #127	; 0x7f
10002556:	734b      	strb	r3, [r1, #13]
10002558:	f852 3f18 	ldr.w	r3, [r2, #24]!
1000255c:	69e0      	ldr	r0, [r4, #28]
1000255e:	4293      	cmp	r3, r2
10002560:	bf08      	it	eq
10002562:	2300      	moveq	r3, #0
10002564:	b923      	cbnz	r3, 10002570 <move_thread_to_end_of_prio_q+0x3c>
10002566:	e9c1 2000 	strd	r2, r0, [r1]
1000256a:	6001      	str	r1, [r0, #0]
1000256c:	61e1      	str	r1, [r4, #28]
1000256e:	e00c      	b.n	1000258a <move_thread_to_end_of_prio_q+0x56>
10002570:	f991 500e 	ldrsb.w	r5, [r1, #14]
10002574:	f993 600e 	ldrsb.w	r6, [r3, #14]
10002578:	42b5      	cmp	r5, r6
1000257a:	d01e      	beq.n	100025ba <move_thread_to_end_of_prio_q+0x86>
1000257c:	42ae      	cmp	r6, r5
1000257e:	dd1c      	ble.n	100025ba <move_thread_to_end_of_prio_q+0x86>
10002580:	6858      	ldr	r0, [r3, #4]
10002582:	e9c1 3000 	strd	r3, r0, [r1]
10002586:	6001      	str	r1, [r0, #0]
10002588:	6059      	str	r1, [r3, #4]
1000258a:	69a5      	ldr	r5, [r4, #24]
1000258c:	68a3      	ldr	r3, [r4, #8]
1000258e:	4295      	cmp	r5, r2
10002590:	d000      	beq.n	10002594 <move_thread_to_end_of_prio_q+0x60>
10002592:	b905      	cbnz	r5, 10002596 <move_thread_to_end_of_prio_q+0x62>
10002594:	68e5      	ldr	r5, [r4, #12]
10002596:	428b      	cmp	r3, r1
10002598:	d007      	beq.n	100025aa <move_thread_to_end_of_prio_q+0x76>
1000259a:	7b5a      	ldrb	r2, [r3, #13]
1000259c:	06d2      	lsls	r2, r2, #27
1000259e:	d104      	bne.n	100025aa <move_thread_to_end_of_prio_q+0x76>
100025a0:	89da      	ldrh	r2, [r3, #14]
100025a2:	2a7f      	cmp	r2, #127	; 0x7f
100025a4:	d901      	bls.n	100025aa <move_thread_to_end_of_prio_q+0x76>
100025a6:	69aa      	ldr	r2, [r5, #24]
100025a8:	b12a      	cbz	r2, 100025b6 <move_thread_to_end_of_prio_q+0x82>
100025aa:	42ab      	cmp	r3, r5
100025ac:	d002      	beq.n	100025b4 <move_thread_to_end_of_prio_q+0x80>
100025ae:	4628      	mov	r0, r5
100025b0:	f000 f97a 	bl	100028a8 <z_reset_time_slice>
100025b4:	462b      	mov	r3, r5
100025b6:	6163      	str	r3, [r4, #20]
100025b8:	bd70      	pop	{r4, r5, r6, pc}
100025ba:	4298      	cmp	r0, r3
100025bc:	d0d3      	beq.n	10002566 <move_thread_to_end_of_prio_q+0x32>
100025be:	681b      	ldr	r3, [r3, #0]
100025c0:	e7d0      	b.n	10002564 <move_thread_to_end_of_prio_q+0x30>
100025c2:	bf00      	nop
100025c4:	300002e4 	.word	0x300002e4

100025c8 <z_reschedule>:
100025c8:	b949      	cbnz	r1, 100025de <z_reschedule+0x16>
100025ca:	f3ef 8005 	mrs	r0, IPSR
100025ce:	b930      	cbnz	r0, 100025de <z_reschedule+0x16>
100025d0:	4b05      	ldr	r3, [pc, #20]	; (100025e8 <z_reschedule+0x20>)
100025d2:	695a      	ldr	r2, [r3, #20]
100025d4:	689b      	ldr	r3, [r3, #8]
100025d6:	429a      	cmp	r2, r3
100025d8:	d001      	beq.n	100025de <z_reschedule+0x16>
100025da:	f7fe b99f 	b.w	1000091c <arch_swap>
100025de:	f381 8811 	msr	BASEPRI, r1
100025e2:	f3bf 8f6f 	isb	sy
100025e6:	4770      	bx	lr
100025e8:	300002e4 	.word	0x300002e4

100025ec <z_sched_start>:
100025ec:	b510      	push	{r4, lr}
100025ee:	f3ef 8411 	mrs	r4, BASEPRI
100025f2:	2220      	movs	r2, #32
100025f4:	f382 8812 	msr	BASEPRI_MAX, r2
100025f8:	f3bf 8f6f 	isb	sy
100025fc:	7b42      	ldrb	r2, [r0, #13]
100025fe:	0751      	lsls	r1, r2, #29
10002600:	d404      	bmi.n	1000260c <z_sched_start+0x20>
10002602:	f384 8811 	msr	BASEPRI, r4
10002606:	f3bf 8f6f 	isb	sy
1000260a:	bd10      	pop	{r4, pc}
1000260c:	f022 0204 	bic.w	r2, r2, #4
10002610:	7342      	strb	r2, [r0, #13]
10002612:	f7ff fec3 	bl	1000239c <ready_thread>
10002616:	4621      	mov	r1, r4
10002618:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
1000261c:	4801      	ldr	r0, [pc, #4]	; (10002624 <z_sched_start+0x38>)
1000261e:	f7ff bfd3 	b.w	100025c8 <z_reschedule>
10002622:	bf00      	nop
10002624:	30000357 	.word	0x30000357

10002628 <z_reschedule_irqlock>:
10002628:	4603      	mov	r3, r0
1000262a:	b948      	cbnz	r0, 10002640 <z_reschedule_irqlock+0x18>
1000262c:	f3ef 8205 	mrs	r2, IPSR
10002630:	b932      	cbnz	r2, 10002640 <z_reschedule_irqlock+0x18>
10002632:	4a06      	ldr	r2, [pc, #24]	; (1000264c <z_reschedule_irqlock+0x24>)
10002634:	6951      	ldr	r1, [r2, #20]
10002636:	6892      	ldr	r2, [r2, #8]
10002638:	4291      	cmp	r1, r2
1000263a:	d001      	beq.n	10002640 <z_reschedule_irqlock+0x18>
1000263c:	f7fe b96e 	b.w	1000091c <arch_swap>
10002640:	f383 8811 	msr	BASEPRI, r3
10002644:	f3bf 8f6f 	isb	sy
10002648:	4770      	bx	lr
1000264a:	bf00      	nop
1000264c:	300002e4 	.word	0x300002e4

10002650 <k_sched_lock>:
10002650:	f3ef 8111 	mrs	r1, BASEPRI
10002654:	2320      	movs	r3, #32
10002656:	f383 8812 	msr	BASEPRI_MAX, r3
1000265a:	f3bf 8f6f 	isb	sy
1000265e:	4b05      	ldr	r3, [pc, #20]	; (10002674 <k_sched_lock+0x24>)
10002660:	689a      	ldr	r2, [r3, #8]
10002662:	7bd3      	ldrb	r3, [r2, #15]
10002664:	3b01      	subs	r3, #1
10002666:	73d3      	strb	r3, [r2, #15]
10002668:	f381 8811 	msr	BASEPRI, r1
1000266c:	f3bf 8f6f 	isb	sy
10002670:	4770      	bx	lr
10002672:	bf00      	nop
10002674:	300002e4 	.word	0x300002e4

10002678 <k_sched_unlock>:
10002678:	b570      	push	{r4, r5, r6, lr}
1000267a:	f3ef 8611 	mrs	r6, BASEPRI
1000267e:	2320      	movs	r3, #32
10002680:	f383 8812 	msr	BASEPRI_MAX, r3
10002684:	f3bf 8f6f 	isb	sy
10002688:	4d14      	ldr	r5, [pc, #80]	; (100026dc <k_sched_unlock+0x64>)
1000268a:	68ab      	ldr	r3, [r5, #8]
1000268c:	7bda      	ldrb	r2, [r3, #15]
1000268e:	3201      	adds	r2, #1
10002690:	73da      	strb	r2, [r3, #15]
10002692:	462a      	mov	r2, r5
10002694:	f852 4f18 	ldr.w	r4, [r2, #24]!
10002698:	4294      	cmp	r4, r2
1000269a:	d000      	beq.n	1000269e <k_sched_unlock+0x26>
1000269c:	b904      	cbnz	r4, 100026a0 <k_sched_unlock+0x28>
1000269e:	68ec      	ldr	r4, [r5, #12]
100026a0:	7b5a      	ldrb	r2, [r3, #13]
100026a2:	06d2      	lsls	r2, r2, #27
100026a4:	d104      	bne.n	100026b0 <k_sched_unlock+0x38>
100026a6:	89da      	ldrh	r2, [r3, #14]
100026a8:	2a7f      	cmp	r2, #127	; 0x7f
100026aa:	d901      	bls.n	100026b0 <k_sched_unlock+0x38>
100026ac:	69a2      	ldr	r2, [r4, #24]
100026ae:	b12a      	cbz	r2, 100026bc <k_sched_unlock+0x44>
100026b0:	42a3      	cmp	r3, r4
100026b2:	d002      	beq.n	100026ba <k_sched_unlock+0x42>
100026b4:	4620      	mov	r0, r4
100026b6:	f000 f8f7 	bl	100028a8 <z_reset_time_slice>
100026ba:	4623      	mov	r3, r4
100026bc:	616b      	str	r3, [r5, #20]
100026be:	f386 8811 	msr	BASEPRI, r6
100026c2:	f3bf 8f6f 	isb	sy
100026c6:	f3ef 8011 	mrs	r0, BASEPRI
100026ca:	2320      	movs	r3, #32
100026cc:	f383 8812 	msr	BASEPRI_MAX, r3
100026d0:	f3bf 8f6f 	isb	sy
100026d4:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
100026d8:	f7ff bfa6 	b.w	10002628 <z_reschedule_irqlock>
100026dc:	300002e4 	.word	0x300002e4

100026e0 <z_sched_init>:
100026e0:	4b02      	ldr	r3, [pc, #8]	; (100026ec <z_sched_init+0xc>)
100026e2:	f103 0218 	add.w	r2, r3, #24
100026e6:	e9c3 2206 	strd	r2, r2, [r3, #24]
100026ea:	4770      	bx	lr
100026ec:	300002e4 	.word	0x300002e4

100026f0 <z_impl_k_yield>:
100026f0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
100026f2:	f3ef 8611 	mrs	r6, BASEPRI
100026f6:	2320      	movs	r3, #32
100026f8:	f383 8812 	msr	BASEPRI_MAX, r3
100026fc:	f3bf 8f6f 	isb	sy
10002700:	4c1d      	ldr	r4, [pc, #116]	; (10002778 <z_impl_k_yield+0x88>)
10002702:	4621      	mov	r1, r4
10002704:	68a0      	ldr	r0, [r4, #8]
10002706:	7b43      	ldrb	r3, [r0, #13]
10002708:	f003 037f 	and.w	r3, r3, #127	; 0x7f
1000270c:	7343      	strb	r3, [r0, #13]
1000270e:	f001 fa52 	bl	10003bb6 <sys_dlist_remove>
10002712:	68a3      	ldr	r3, [r4, #8]
10002714:	7b5a      	ldrb	r2, [r3, #13]
10002716:	f062 027f 	orn	r2, r2, #127	; 0x7f
1000271a:	735a      	strb	r2, [r3, #13]
1000271c:	f851 2f18 	ldr.w	r2, [r1, #24]!
10002720:	69e0      	ldr	r0, [r4, #28]
10002722:	428a      	cmp	r2, r1
10002724:	bf08      	it	eq
10002726:	2200      	moveq	r2, #0
10002728:	b922      	cbnz	r2, 10002734 <z_impl_k_yield+0x44>
1000272a:	e9c3 1000 	strd	r1, r0, [r3]
1000272e:	6003      	str	r3, [r0, #0]
10002730:	61e3      	str	r3, [r4, #28]
10002732:	e00c      	b.n	1000274e <z_impl_k_yield+0x5e>
10002734:	f993 500e 	ldrsb.w	r5, [r3, #14]
10002738:	f992 700e 	ldrsb.w	r7, [r2, #14]
1000273c:	42bd      	cmp	r5, r7
1000273e:	d017      	beq.n	10002770 <z_impl_k_yield+0x80>
10002740:	42af      	cmp	r7, r5
10002742:	dd15      	ble.n	10002770 <z_impl_k_yield+0x80>
10002744:	6850      	ldr	r0, [r2, #4]
10002746:	e9c3 2000 	strd	r2, r0, [r3]
1000274a:	6003      	str	r3, [r0, #0]
1000274c:	6053      	str	r3, [r2, #4]
1000274e:	69a5      	ldr	r5, [r4, #24]
10002750:	428d      	cmp	r5, r1
10002752:	d000      	beq.n	10002756 <z_impl_k_yield+0x66>
10002754:	b905      	cbnz	r5, 10002758 <z_impl_k_yield+0x68>
10002756:	68e5      	ldr	r5, [r4, #12]
10002758:	68a3      	ldr	r3, [r4, #8]
1000275a:	429d      	cmp	r5, r3
1000275c:	d002      	beq.n	10002764 <z_impl_k_yield+0x74>
1000275e:	4628      	mov	r0, r5
10002760:	f000 f8a2 	bl	100028a8 <z_reset_time_slice>
10002764:	6165      	str	r5, [r4, #20]
10002766:	4630      	mov	r0, r6
10002768:	e8bd 40f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, lr}
1000276c:	f7fe b8d6 	b.w	1000091c <arch_swap>
10002770:	4282      	cmp	r2, r0
10002772:	d0da      	beq.n	1000272a <z_impl_k_yield+0x3a>
10002774:	6812      	ldr	r2, [r2, #0]
10002776:	e7d7      	b.n	10002728 <z_impl_k_yield+0x38>
10002778:	300002e4 	.word	0x300002e4

1000277c <z_tick_sleep>:
1000277c:	ea50 0301 	orrs.w	r3, r0, r1
10002780:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
10002784:	4605      	mov	r5, r0
10002786:	460e      	mov	r6, r1
10002788:	d103      	bne.n	10002792 <z_tick_sleep+0x16>
1000278a:	f7ff ffb1 	bl	100026f0 <z_impl_k_yield>
1000278e:	2000      	movs	r0, #0
10002790:	e02b      	b.n	100027ea <z_tick_sleep+0x6e>
10002792:	1c83      	adds	r3, r0, #2
10002794:	f171 33ff 	sbcs.w	r3, r1, #4294967295	; 0xffffffff
10002798:	db29      	blt.n	100027ee <z_tick_sleep+0x72>
1000279a:	f001 faa3 	bl	10003ce4 <sys_clock_tick_get_32>
1000279e:	182c      	adds	r4, r5, r0
100027a0:	f3ef 8811 	mrs	r8, BASEPRI
100027a4:	2320      	movs	r3, #32
100027a6:	f383 8812 	msr	BASEPRI_MAX, r3
100027aa:	f3bf 8f6f 	isb	sy
100027ae:	4f12      	ldr	r7, [pc, #72]	; (100027f8 <z_tick_sleep+0x7c>)
100027b0:	4b12      	ldr	r3, [pc, #72]	; (100027fc <z_tick_sleep+0x80>)
100027b2:	68b8      	ldr	r0, [r7, #8]
100027b4:	6018      	str	r0, [r3, #0]
100027b6:	f7ff fdc7 	bl	10002348 <unready_thread>
100027ba:	68b8      	ldr	r0, [r7, #8]
100027bc:	4910      	ldr	r1, [pc, #64]	; (10002800 <z_tick_sleep+0x84>)
100027be:	462a      	mov	r2, r5
100027c0:	4633      	mov	r3, r6
100027c2:	3018      	adds	r0, #24
100027c4:	f000 f928 	bl	10002a18 <z_add_timeout>
100027c8:	68ba      	ldr	r2, [r7, #8]
100027ca:	4640      	mov	r0, r8
100027cc:	7b53      	ldrb	r3, [r2, #13]
100027ce:	f043 0310 	orr.w	r3, r3, #16
100027d2:	7353      	strb	r3, [r2, #13]
100027d4:	f7fe f8a2 	bl	1000091c <arch_swap>
100027d8:	f001 fa84 	bl	10003ce4 <sys_clock_tick_get_32>
100027dc:	1a20      	subs	r0, r4, r0
100027de:	eb63 0303 	sbc.w	r3, r3, r3
100027e2:	2801      	cmp	r0, #1
100027e4:	f173 0300 	sbcs.w	r3, r3, #0
100027e8:	dbd1      	blt.n	1000278e <z_tick_sleep+0x12>
100027ea:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
100027ee:	f06f 0401 	mvn.w	r4, #1
100027f2:	1a24      	subs	r4, r4, r0
100027f4:	e7d4      	b.n	100027a0 <z_tick_sleep+0x24>
100027f6:	bf00      	nop
100027f8:	300002e4 	.word	0x300002e4
100027fc:	30000304 	.word	0x30000304
10002800:	10003c6f 	.word	0x10003c6f

10002804 <z_impl_k_sleep>:
10002804:	f1b1 3fff 	cmp.w	r1, #4294967295	; 0xffffffff
10002808:	bf08      	it	eq
1000280a:	f1b0 3fff 	cmpeq.w	r0, #4294967295	; 0xffffffff
1000280e:	b508      	push	{r3, lr}
10002810:	d106      	bne.n	10002820 <z_impl_k_sleep+0x1c>
10002812:	4b0a      	ldr	r3, [pc, #40]	; (1000283c <z_impl_k_sleep+0x38>)
10002814:	6898      	ldr	r0, [r3, #8]
10002816:	f001 f9ef 	bl	10003bf8 <z_impl_k_thread_suspend>
1000281a:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
1000281e:	bd08      	pop	{r3, pc}
10002820:	f7ff ffac 	bl	1000277c <z_tick_sleep>
10002824:	17c1      	asrs	r1, r0, #31
10002826:	3009      	adds	r0, #9
10002828:	f04f 020a 	mov.w	r2, #10
1000282c:	f04f 0300 	mov.w	r3, #0
10002830:	f141 0100 	adc.w	r1, r1, #0
10002834:	f7fd fc7c 	bl	10000130 <__aeabi_uldivmod>
10002838:	e7f1      	b.n	1000281e <z_impl_k_sleep+0x1a>
1000283a:	bf00      	nop
1000283c:	300002e4 	.word	0x300002e4

10002840 <z_impl_k_sched_current_thread_query>:
10002840:	4b01      	ldr	r3, [pc, #4]	; (10002848 <z_impl_k_sched_current_thread_query+0x8>)
10002842:	6898      	ldr	r0, [r3, #8]
10002844:	4770      	bx	lr
10002846:	bf00      	nop
10002848:	300002e4 	.word	0x300002e4

1000284c <slice_timeout>:
1000284c:	2201      	movs	r2, #1
1000284e:	4b04      	ldr	r3, [pc, #16]	; (10002860 <slice_timeout+0x14>)
10002850:	1ac0      	subs	r0, r0, r3
10002852:	4b04      	ldr	r3, [pc, #16]	; (10002864 <slice_timeout+0x18>)
10002854:	10c0      	asrs	r0, r0, #3
10002856:	4358      	muls	r0, r3
10002858:	4b03      	ldr	r3, [pc, #12]	; (10002868 <slice_timeout+0x1c>)
1000285a:	541a      	strb	r2, [r3, r0]
1000285c:	4770      	bx	lr
1000285e:	bf00      	nop
10002860:	300001d8 	.word	0x300001d8
10002864:	aaaaaaab 	.word	0xaaaaaaab
10002868:	30000357 	.word	0x30000357

1000286c <thread_is_sliceable>:
1000286c:	89c3      	ldrh	r3, [r0, #14]
1000286e:	2b7f      	cmp	r3, #127	; 0x7f
10002870:	d812      	bhi.n	10002898 <thread_is_sliceable+0x2c>
10002872:	4b0a      	ldr	r3, [pc, #40]	; (1000289c <thread_is_sliceable+0x30>)
10002874:	681b      	ldr	r3, [r3, #0]
10002876:	b163      	cbz	r3, 10002892 <thread_is_sliceable+0x26>
10002878:	4b09      	ldr	r3, [pc, #36]	; (100028a0 <thread_is_sliceable+0x34>)
1000287a:	f990 200e 	ldrsb.w	r2, [r0, #14]
1000287e:	681b      	ldr	r3, [r3, #0]
10002880:	429a      	cmp	r2, r3
10002882:	db09      	blt.n	10002898 <thread_is_sliceable+0x2c>
10002884:	7b43      	ldrb	r3, [r0, #13]
10002886:	06db      	lsls	r3, r3, #27
10002888:	d106      	bne.n	10002898 <thread_is_sliceable+0x2c>
1000288a:	4b06      	ldr	r3, [pc, #24]	; (100028a4 <thread_is_sliceable+0x38>)
1000288c:	1ac3      	subs	r3, r0, r3
1000288e:	bf18      	it	ne
10002890:	2301      	movne	r3, #1
10002892:	f003 0001 	and.w	r0, r3, #1
10002896:	4770      	bx	lr
10002898:	2300      	movs	r3, #0
1000289a:	e7fa      	b.n	10002892 <thread_is_sliceable+0x26>
1000289c:	3000030c 	.word	0x3000030c
100028a0:	30000308 	.word	0x30000308
100028a4:	30000058 	.word	0x30000058

100028a8 <z_reset_time_slice>:
100028a8:	b570      	push	{r4, r5, r6, lr}
100028aa:	4b0e      	ldr	r3, [pc, #56]	; (100028e4 <z_reset_time_slice+0x3c>)
100028ac:	4c0e      	ldr	r4, [pc, #56]	; (100028e8 <z_reset_time_slice+0x40>)
100028ae:	7c1e      	ldrb	r6, [r3, #16]
100028b0:	4605      	mov	r5, r0
100028b2:	eb06 0346 	add.w	r3, r6, r6, lsl #1
100028b6:	eb04 04c3 	add.w	r4, r4, r3, lsl #3
100028ba:	4620      	mov	r0, r4
100028bc:	f001 f9fd 	bl	10003cba <z_abort_timeout>
100028c0:	2200      	movs	r2, #0
100028c2:	4b0a      	ldr	r3, [pc, #40]	; (100028ec <z_reset_time_slice+0x44>)
100028c4:	4628      	mov	r0, r5
100028c6:	559a      	strb	r2, [r3, r6]
100028c8:	f7ff ffd0 	bl	1000286c <thread_is_sliceable>
100028cc:	b148      	cbz	r0, 100028e2 <z_reset_time_slice+0x3a>
100028ce:	4b08      	ldr	r3, [pc, #32]	; (100028f0 <z_reset_time_slice+0x48>)
100028d0:	4620      	mov	r0, r4
100028d2:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
100028d6:	681a      	ldr	r2, [r3, #0]
100028d8:	4906      	ldr	r1, [pc, #24]	; (100028f4 <z_reset_time_slice+0x4c>)
100028da:	3a01      	subs	r2, #1
100028dc:	17d3      	asrs	r3, r2, #31
100028de:	f000 b89b 	b.w	10002a18 <z_add_timeout>
100028e2:	bd70      	pop	{r4, r5, r6, pc}
100028e4:	300002e4 	.word	0x300002e4
100028e8:	300001d8 	.word	0x300001d8
100028ec:	30000357 	.word	0x30000357
100028f0:	3000030c 	.word	0x3000030c
100028f4:	1000284d 	.word	0x1000284d

100028f8 <z_time_slice>:
100028f8:	b538      	push	{r3, r4, r5, lr}
100028fa:	f3ef 8511 	mrs	r5, BASEPRI
100028fe:	2320      	movs	r3, #32
10002900:	f383 8812 	msr	BASEPRI_MAX, r3
10002904:	f3bf 8f6f 	isb	sy
10002908:	4b10      	ldr	r3, [pc, #64]	; (1000294c <z_time_slice+0x54>)
1000290a:	4a11      	ldr	r2, [pc, #68]	; (10002950 <z_time_slice+0x58>)
1000290c:	689c      	ldr	r4, [r3, #8]
1000290e:	6810      	ldr	r0, [r2, #0]
10002910:	42a0      	cmp	r0, r4
10002912:	d106      	bne.n	10002922 <z_time_slice+0x2a>
10002914:	f7ff ffc8 	bl	100028a8 <z_reset_time_slice>
10002918:	f385 8811 	msr	BASEPRI, r5
1000291c:	f3bf 8f6f 	isb	sy
10002920:	bd38      	pop	{r3, r4, r5, pc}
10002922:	2100      	movs	r1, #0
10002924:	7c1b      	ldrb	r3, [r3, #16]
10002926:	6011      	str	r1, [r2, #0]
10002928:	4a0a      	ldr	r2, [pc, #40]	; (10002954 <z_time_slice+0x5c>)
1000292a:	5cd3      	ldrb	r3, [r2, r3]
1000292c:	2b00      	cmp	r3, #0
1000292e:	d0f3      	beq.n	10002918 <z_time_slice+0x20>
10002930:	4620      	mov	r0, r4
10002932:	f7ff ff9b 	bl	1000286c <thread_is_sliceable>
10002936:	2800      	cmp	r0, #0
10002938:	d0ee      	beq.n	10002918 <z_time_slice+0x20>
1000293a:	7b63      	ldrb	r3, [r4, #13]
1000293c:	06db      	lsls	r3, r3, #27
1000293e:	d102      	bne.n	10002946 <z_time_slice+0x4e>
10002940:	4620      	mov	r0, r4
10002942:	f7ff fdf7 	bl	10002534 <move_thread_to_end_of_prio_q>
10002946:	4620      	mov	r0, r4
10002948:	e7e4      	b.n	10002914 <z_time_slice+0x1c>
1000294a:	bf00      	nop
1000294c:	300002e4 	.word	0x300002e4
10002950:	30000304 	.word	0x30000304
10002954:	30000357 	.word	0x30000357

10002958 <z_data_copy>:
10002958:	b508      	push	{r3, lr}
1000295a:	4806      	ldr	r0, [pc, #24]	; (10002974 <z_data_copy+0x1c>)
1000295c:	4a06      	ldr	r2, [pc, #24]	; (10002978 <z_data_copy+0x20>)
1000295e:	4907      	ldr	r1, [pc, #28]	; (1000297c <z_data_copy+0x24>)
10002960:	1a12      	subs	r2, r2, r0
10002962:	f001 f918 	bl	10003b96 <z_early_memcpy>
10002966:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
1000296a:	4a05      	ldr	r2, [pc, #20]	; (10002980 <z_data_copy+0x28>)
1000296c:	4905      	ldr	r1, [pc, #20]	; (10002984 <z_data_copy+0x2c>)
1000296e:	4806      	ldr	r0, [pc, #24]	; (10002988 <z_data_copy+0x30>)
10002970:	f001 b911 	b.w	10003b96 <z_early_memcpy>
10002974:	30000000 	.word	0x30000000
10002978:	3000003a 	.word	0x3000003a
1000297c:	10004310 	.word	0x10004310
10002980:	00000000 	.word	0x00000000
10002984:	10004310 	.word	0x10004310
10002988:	30000000 	.word	0x30000000

1000298c <elapsed>:
1000298c:	4b03      	ldr	r3, [pc, #12]	; (1000299c <elapsed+0x10>)
1000298e:	681b      	ldr	r3, [r3, #0]
10002990:	b90b      	cbnz	r3, 10002996 <elapsed+0xa>
10002992:	f7fe be45 	b.w	10001620 <sys_clock_elapsed>
10002996:	2000      	movs	r0, #0
10002998:	4770      	bx	lr
1000299a:	bf00      	nop
1000299c:	30000310 	.word	0x30000310

100029a0 <remove_timeout>:
100029a0:	b530      	push	{r4, r5, lr}
100029a2:	b170      	cbz	r0, 100029c2 <remove_timeout+0x22>
100029a4:	4b0b      	ldr	r3, [pc, #44]	; (100029d4 <remove_timeout+0x34>)
100029a6:	685b      	ldr	r3, [r3, #4]
100029a8:	4298      	cmp	r0, r3
100029aa:	d00a      	beq.n	100029c2 <remove_timeout+0x22>
100029ac:	6803      	ldr	r3, [r0, #0]
100029ae:	b143      	cbz	r3, 100029c2 <remove_timeout+0x22>
100029b0:	e9d3 2104 	ldrd	r2, r1, [r3, #16]
100029b4:	e9d0 4504 	ldrd	r4, r5, [r0, #16]
100029b8:	1912      	adds	r2, r2, r4
100029ba:	eb41 0105 	adc.w	r1, r1, r5
100029be:	e9c3 2104 	strd	r2, r1, [r3, #16]
100029c2:	e9d0 3200 	ldrd	r3, r2, [r0]
100029c6:	6013      	str	r3, [r2, #0]
100029c8:	605a      	str	r2, [r3, #4]
100029ca:	2300      	movs	r3, #0
100029cc:	e9c0 3300 	strd	r3, r3, [r0]
100029d0:	bd30      	pop	{r4, r5, pc}
100029d2:	bf00      	nop
100029d4:	30000020 	.word	0x30000020

100029d8 <next_timeout>:
100029d8:	b510      	push	{r4, lr}
100029da:	4b0e      	ldr	r3, [pc, #56]	; (10002a14 <next_timeout+0x3c>)
100029dc:	681c      	ldr	r4, [r3, #0]
100029de:	429c      	cmp	r4, r3
100029e0:	d104      	bne.n	100029ec <next_timeout+0x14>
100029e2:	f7ff ffd3 	bl	1000298c <elapsed>
100029e6:	f06f 4000 	mvn.w	r0, #2147483648	; 0x80000000
100029ea:	bd10      	pop	{r4, pc}
100029ec:	f7ff ffce 	bl	1000298c <elapsed>
100029f0:	2c00      	cmp	r4, #0
100029f2:	d0f8      	beq.n	100029e6 <next_timeout+0xe>
100029f4:	e9d4 3204 	ldrd	r3, r2, [r4, #16]
100029f8:	1a1b      	subs	r3, r3, r0
100029fa:	eb62 72e0 	sbc.w	r2, r2, r0, asr #31
100029fe:	f1b3 4f00 	cmp.w	r3, #2147483648	; 0x80000000
10002a02:	f172 0100 	sbcs.w	r1, r2, #0
10002a06:	daee      	bge.n	100029e6 <next_timeout+0xe>
10002a08:	2a00      	cmp	r2, #0
10002a0a:	bfac      	ite	ge
10002a0c:	4618      	movge	r0, r3
10002a0e:	2000      	movlt	r0, #0
10002a10:	e7eb      	b.n	100029ea <next_timeout+0x12>
10002a12:	bf00      	nop
10002a14:	30000020 	.word	0x30000020

10002a18 <z_add_timeout>:
10002a18:	f1b3 3fff 	cmp.w	r3, #4294967295	; 0xffffffff
10002a1c:	bf08      	it	eq
10002a1e:	f1b2 3fff 	cmpeq.w	r2, #4294967295	; 0xffffffff
10002a22:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
10002a24:	4604      	mov	r4, r0
10002a26:	461d      	mov	r5, r3
10002a28:	4616      	mov	r6, r2
10002a2a:	d05e      	beq.n	10002aea <z_add_timeout+0xd2>
10002a2c:	6081      	str	r1, [r0, #8]
10002a2e:	f3ef 8711 	mrs	r7, BASEPRI
10002a32:	2320      	movs	r3, #32
10002a34:	f383 8812 	msr	BASEPRI_MAX, r3
10002a38:	f3bf 8f6f 	isb	sy
10002a3c:	3201      	adds	r2, #1
10002a3e:	f175 33ff 	sbcs.w	r3, r5, #4294967295	; 0xffffffff
10002a42:	da24      	bge.n	10002a8e <z_add_timeout+0x76>
10002a44:	f06f 0301 	mvn.w	r3, #1
10002a48:	492d      	ldr	r1, [pc, #180]	; (10002b00 <z_add_timeout+0xe8>)
10002a4a:	e9d1 2000 	ldrd	r2, r0, [r1]
10002a4e:	1a9b      	subs	r3, r3, r2
10002a50:	f04f 32ff 	mov.w	r2, #4294967295	; 0xffffffff
10002a54:	eb62 0000 	sbc.w	r0, r2, r0
10002a58:	1b9e      	subs	r6, r3, r6
10002a5a:	eb60 0005 	sbc.w	r0, r0, r5
10002a5e:	2e01      	cmp	r6, #1
10002a60:	f170 0300 	sbcs.w	r3, r0, #0
10002a64:	da01      	bge.n	10002a6a <z_add_timeout+0x52>
10002a66:	2601      	movs	r6, #1
10002a68:	2000      	movs	r0, #0
10002a6a:	e9c4 6004 	strd	r6, r0, [r4, #16]
10002a6e:	4e25      	ldr	r6, [pc, #148]	; (10002b04 <z_add_timeout+0xec>)
10002a70:	f8d6 c000 	ldr.w	ip, [r6]
10002a74:	6875      	ldr	r5, [r6, #4]
10002a76:	45b4      	cmp	ip, r6
10002a78:	bf08      	it	eq
10002a7a:	f04f 0c00 	moveq.w	ip, #0
10002a7e:	f1bc 0f00 	cmp.w	ip, #0
10002a82:	d10d      	bne.n	10002aa0 <z_add_timeout+0x88>
10002a84:	e9c4 6500 	strd	r6, r5, [r4]
10002a88:	602c      	str	r4, [r5, #0]
10002a8a:	6074      	str	r4, [r6, #4]
10002a8c:	e01c      	b.n	10002ac8 <z_add_timeout+0xb0>
10002a8e:	f7ff ff7d 	bl	1000298c <elapsed>
10002a92:	3601      	adds	r6, #1
10002a94:	f145 0500 	adc.w	r5, r5, #0
10002a98:	1836      	adds	r6, r6, r0
10002a9a:	eb45 70e0 	adc.w	r0, r5, r0, asr #31
10002a9e:	e7e4      	b.n	10002a6a <z_add_timeout+0x52>
10002aa0:	e9dc 2004 	ldrd	r2, r0, [ip, #16]
10002aa4:	e9d4 3104 	ldrd	r3, r1, [r4, #16]
10002aa8:	4293      	cmp	r3, r2
10002aaa:	eb71 0e00 	sbcs.w	lr, r1, r0
10002aae:	da1d      	bge.n	10002aec <z_add_timeout+0xd4>
10002ab0:	1ad2      	subs	r2, r2, r3
10002ab2:	f8dc 3004 	ldr.w	r3, [ip, #4]
10002ab6:	eb60 0001 	sbc.w	r0, r0, r1
10002aba:	e9cc 2004 	strd	r2, r0, [ip, #16]
10002abe:	e9c4 c300 	strd	ip, r3, [r4]
10002ac2:	601c      	str	r4, [r3, #0]
10002ac4:	f8cc 4004 	str.w	r4, [ip, #4]
10002ac8:	6833      	ldr	r3, [r6, #0]
10002aca:	42b3      	cmp	r3, r6
10002acc:	d009      	beq.n	10002ae2 <z_add_timeout+0xca>
10002ace:	429c      	cmp	r4, r3
10002ad0:	d107      	bne.n	10002ae2 <z_add_timeout+0xca>
10002ad2:	4b0d      	ldr	r3, [pc, #52]	; (10002b08 <z_add_timeout+0xf0>)
10002ad4:	681c      	ldr	r4, [r3, #0]
10002ad6:	b924      	cbnz	r4, 10002ae2 <z_add_timeout+0xca>
10002ad8:	f7ff ff7e 	bl	100029d8 <next_timeout>
10002adc:	4621      	mov	r1, r4
10002ade:	f7fe fd21 	bl	10001524 <sys_clock_set_timeout>
10002ae2:	f387 8811 	msr	BASEPRI, r7
10002ae6:	f3bf 8f6f 	isb	sy
10002aea:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
10002aec:	1a9b      	subs	r3, r3, r2
10002aee:	eb61 0100 	sbc.w	r1, r1, r0
10002af2:	45ac      	cmp	ip, r5
10002af4:	e9c4 3104 	strd	r3, r1, [r4, #16]
10002af8:	d0c4      	beq.n	10002a84 <z_add_timeout+0x6c>
10002afa:	f8dc c000 	ldr.w	ip, [ip]
10002afe:	e7be      	b.n	10002a7e <z_add_timeout+0x66>
10002b00:	300001f0 	.word	0x300001f0
10002b04:	30000020 	.word	0x30000020
10002b08:	30000310 	.word	0x30000310

10002b0c <sys_clock_announce>:
10002b0c:	e92d 4ff8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
10002b10:	f3ef 8c11 	mrs	ip, BASEPRI
10002b14:	2320      	movs	r3, #32
10002b16:	f383 8812 	msr	BASEPRI_MAX, r3
10002b1a:	f3bf 8f6f 	isb	sy
10002b1e:	f8df a0b0 	ldr.w	sl, [pc, #176]	; 10002bd0 <sys_clock_announce+0xc4>
10002b22:	f8df 90b0 	ldr.w	r9, [pc, #176]	; 10002bd4 <sys_clock_announce+0xc8>
10002b26:	2400      	movs	r4, #0
10002b28:	f8c9 0000 	str.w	r0, [r9]
10002b2c:	f8da 0000 	ldr.w	r0, [sl]
10002b30:	2500      	movs	r5, #0
10002b32:	4550      	cmp	r0, sl
10002b34:	bf08      	it	eq
10002b36:	2000      	moveq	r0, #0
10002b38:	4f27      	ldr	r7, [pc, #156]	; (10002bd8 <sys_clock_announce+0xcc>)
10002b3a:	46e0      	mov	r8, ip
10002b3c:	e9d7 2100 	ldrd	r2, r1, [r7]
10002b40:	f8d9 3000 	ldr.w	r3, [r9]
10002b44:	b378      	cbz	r0, 10002ba6 <sys_clock_announce+0x9a>
10002b46:	e9d0 6c04 	ldrd	r6, ip, [r0, #16]
10002b4a:	ea4f 7ee3 	mov.w	lr, r3, asr #31
10002b4e:	42b3      	cmp	r3, r6
10002b50:	eb7e 0b0c 	sbcs.w	fp, lr, ip
10002b54:	da05      	bge.n	10002b62 <sys_clock_announce+0x56>
10002b56:	1af6      	subs	r6, r6, r3
10002b58:	eb6c 040e 	sbc.w	r4, ip, lr
10002b5c:	e9c0 6404 	strd	r6, r4, [r0, #16]
10002b60:	e021      	b.n	10002ba6 <sys_clock_announce+0x9a>
10002b62:	18b2      	adds	r2, r6, r2
10002b64:	eb41 71e6 	adc.w	r1, r1, r6, asr #31
10002b68:	e9c0 4504 	strd	r4, r5, [r0, #16]
10002b6c:	e9c7 2100 	strd	r2, r1, [r7]
10002b70:	f7ff ff16 	bl	100029a0 <remove_timeout>
10002b74:	f388 8811 	msr	BASEPRI, r8
10002b78:	f3bf 8f6f 	isb	sy
10002b7c:	6883      	ldr	r3, [r0, #8]
10002b7e:	4798      	blx	r3
10002b80:	f3ef 8811 	mrs	r8, BASEPRI
10002b84:	2320      	movs	r3, #32
10002b86:	f383 8812 	msr	BASEPRI_MAX, r3
10002b8a:	f3bf 8f6f 	isb	sy
10002b8e:	f8d9 3000 	ldr.w	r3, [r9]
10002b92:	f8da 0000 	ldr.w	r0, [sl]
10002b96:	1b9b      	subs	r3, r3, r6
10002b98:	4550      	cmp	r0, sl
10002b9a:	46c4      	mov	ip, r8
10002b9c:	f8c9 3000 	str.w	r3, [r9]
10002ba0:	d1cb      	bne.n	10002b3a <sys_clock_announce+0x2e>
10002ba2:	e9d7 2100 	ldrd	r2, r1, [r7]
10002ba6:	2400      	movs	r4, #0
10002ba8:	189a      	adds	r2, r3, r2
10002baa:	eb41 73e3 	adc.w	r3, r1, r3, asr #31
10002bae:	e9c7 2300 	strd	r2, r3, [r7]
10002bb2:	f8c9 4000 	str.w	r4, [r9]
10002bb6:	f7ff ff0f 	bl	100029d8 <next_timeout>
10002bba:	4621      	mov	r1, r4
10002bbc:	f7fe fcb2 	bl	10001524 <sys_clock_set_timeout>
10002bc0:	f388 8811 	msr	BASEPRI, r8
10002bc4:	f3bf 8f6f 	isb	sy
10002bc8:	e8bd 4ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
10002bcc:	f7ff be94 	b.w	100028f8 <z_time_slice>
10002bd0:	30000020 	.word	0x30000020
10002bd4:	30000310 	.word	0x30000310
10002bd8:	300001f0 	.word	0x300001f0

10002bdc <sys_clock_tick_get>:
10002bdc:	b510      	push	{r4, lr}
10002bde:	f3ef 8411 	mrs	r4, BASEPRI
10002be2:	2320      	movs	r3, #32
10002be4:	f383 8812 	msr	BASEPRI_MAX, r3
10002be8:	f3bf 8f6f 	isb	sy
10002bec:	f7ff fece 	bl	1000298c <elapsed>
10002bf0:	4603      	mov	r3, r0
10002bf2:	4a05      	ldr	r2, [pc, #20]	; (10002c08 <sys_clock_tick_get+0x2c>)
10002bf4:	e9d2 0100 	ldrd	r0, r1, [r2]
10002bf8:	1818      	adds	r0, r3, r0
10002bfa:	eb41 71e3 	adc.w	r1, r1, r3, asr #31
10002bfe:	f384 8811 	msr	BASEPRI, r4
10002c02:	f3bf 8f6f 	isb	sy
10002c06:	bd10      	pop	{r4, pc}
10002c08:	300001f0 	.word	0x300001f0

10002c0c <boot_banner>:
10002c0c:	4801      	ldr	r0, [pc, #4]	; (10002c14 <boot_banner+0x8>)
10002c0e:	f000 bace 	b.w	100031ae <printk>
10002c12:	bf00      	nop
10002c14:	100042d2 	.word	0x100042d2

10002c18 <__l_vfprintf>:
10002c18:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
10002c1c:	6843      	ldr	r3, [r0, #4]
10002c1e:	b08d      	sub	sp, #52	; 0x34
10002c20:	4615      	mov	r5, r2
10002c22:	4680      	mov	r8, r0
10002c24:	9302      	str	r3, [sp, #8]
10002c26:	7883      	ldrb	r3, [r0, #2]
10002c28:	079a      	lsls	r2, r3, #30
10002c2a:	f140 810d 	bpl.w	10002e48 <__l_vfprintf+0x230>
10002c2e:	2400      	movs	r4, #0
10002c30:	780e      	ldrb	r6, [r1, #0]
10002c32:	2e00      	cmp	r6, #0
10002c34:	f000 810a 	beq.w	10002e4c <__l_vfprintf+0x234>
10002c38:	2e25      	cmp	r6, #37	; 0x25
10002c3a:	d00b      	beq.n	10002c54 <__l_vfprintf+0x3c>
10002c3c:	1c4b      	adds	r3, r1, #1
10002c3e:	9303      	str	r3, [sp, #12]
10002c40:	3401      	adds	r4, #1
10002c42:	4641      	mov	r1, r8
10002c44:	4630      	mov	r0, r6
10002c46:	9b02      	ldr	r3, [sp, #8]
10002c48:	4798      	blx	r3
10002c4a:	2800      	cmp	r0, #0
10002c4c:	f2c0 80f6 	blt.w	10002e3c <__l_vfprintf+0x224>
10002c50:	9903      	ldr	r1, [sp, #12]
10002c52:	e7ed      	b.n	10002c30 <__l_vfprintf+0x18>
10002c54:	784e      	ldrb	r6, [r1, #1]
10002c56:	1c8b      	adds	r3, r1, #2
10002c58:	2e25      	cmp	r6, #37	; 0x25
10002c5a:	9303      	str	r3, [sp, #12]
10002c5c:	d0f0      	beq.n	10002c40 <__l_vfprintf+0x28>
10002c5e:	2700      	movs	r7, #0
10002c60:	46b9      	mov	r9, r7
10002c62:	46bb      	mov	fp, r7
10002c64:	f1bb 0f1f 	cmp.w	fp, #31
10002c68:	d838      	bhi.n	10002cdc <__l_vfprintf+0xc4>
10002c6a:	f1a6 0320 	sub.w	r3, r6, #32
10002c6e:	2b10      	cmp	r3, #16
10002c70:	d80a      	bhi.n	10002c88 <__l_vfprintf+0x70>
10002c72:	e8df f003 	tbb	[pc, r3]
10002c76:	092a      	.short	0x092a
10002c78:	09093009 	.word	0x09093009
10002c7c:	09092109 	.word	0x09092109
10002c80:	2d092809 	.word	0x2d092809
10002c84:	0909      	.short	0x0909
10002c86:	1f          	.byte	0x1f
10002c87:	00          	.byte	0x00
10002c88:	f1a6 0330 	sub.w	r3, r6, #48	; 0x30
10002c8c:	2b09      	cmp	r3, #9
10002c8e:	d933      	bls.n	10002cf8 <__l_vfprintf+0xe0>
10002c90:	2e2a      	cmp	r6, #42	; 0x2a
10002c92:	d137      	bne.n	10002d04 <__l_vfprintf+0xec>
10002c94:	f01b 0f40 	tst.w	fp, #64	; 0x40
10002c98:	f855 3b04 	ldr.w	r3, [r5], #4
10002c9c:	f040 8082 	bne.w	10002da4 <__l_vfprintf+0x18c>
10002ca0:	2b00      	cmp	r3, #0
10002ca2:	bfa7      	ittee	ge
10002ca4:	f04b 0b20 	orrge.w	fp, fp, #32
10002ca8:	4699      	movge	r9, r3
10002caa:	f1c3 0900 	rsblt	r9, r3, #0
10002cae:	f04b 0b28 	orrlt.w	fp, fp, #40	; 0x28
10002cb2:	e001      	b.n	10002cb8 <__l_vfprintf+0xa0>
10002cb4:	f04b 0b01 	orr.w	fp, fp, #1
10002cb8:	9b03      	ldr	r3, [sp, #12]
10002cba:	f813 6b01 	ldrb.w	r6, [r3], #1
10002cbe:	9303      	str	r3, [sp, #12]
10002cc0:	2e00      	cmp	r6, #0
10002cc2:	d1cf      	bne.n	10002c64 <__l_vfprintf+0x4c>
10002cc4:	e030      	b.n	10002d28 <__l_vfprintf+0x110>
10002cc6:	f04b 0b02 	orr.w	fp, fp, #2
10002cca:	f04b 0b04 	orr.w	fp, fp, #4
10002cce:	e7f3      	b.n	10002cb8 <__l_vfprintf+0xa0>
10002cd0:	f04b 0b08 	orr.w	fp, fp, #8
10002cd4:	e7f0      	b.n	10002cb8 <__l_vfprintf+0xa0>
10002cd6:	f04b 0b10 	orr.w	fp, fp, #16
10002cda:	e7ed      	b.n	10002cb8 <__l_vfprintf+0xa0>
10002cdc:	f1bb 0f7f 	cmp.w	fp, #127	; 0x7f
10002ce0:	d819      	bhi.n	10002d16 <__l_vfprintf+0xfe>
10002ce2:	f1a6 0330 	sub.w	r3, r6, #48	; 0x30
10002ce6:	2b09      	cmp	r3, #9
10002ce8:	d8d2      	bhi.n	10002c90 <__l_vfprintf+0x78>
10002cea:	f01b 0f40 	tst.w	fp, #64	; 0x40
10002cee:	d003      	beq.n	10002cf8 <__l_vfprintf+0xe0>
10002cf0:	210a      	movs	r1, #10
10002cf2:	fb01 3707 	mla	r7, r1, r7, r3
10002cf6:	e7df      	b.n	10002cb8 <__l_vfprintf+0xa0>
10002cf8:	210a      	movs	r1, #10
10002cfa:	f04b 0b20 	orr.w	fp, fp, #32
10002cfe:	fb01 3909 	mla	r9, r1, r9, r3
10002d02:	e7d9      	b.n	10002cb8 <__l_vfprintf+0xa0>
10002d04:	2e2e      	cmp	r6, #46	; 0x2e
10002d06:	d106      	bne.n	10002d16 <__l_vfprintf+0xfe>
10002d08:	f01b 0f40 	tst.w	fp, #64	; 0x40
10002d0c:	f040 809e 	bne.w	10002e4c <__l_vfprintf+0x234>
10002d10:	f04b 0b40 	orr.w	fp, fp, #64	; 0x40
10002d14:	e7d0      	b.n	10002cb8 <__l_vfprintf+0xa0>
10002d16:	2e6c      	cmp	r6, #108	; 0x6c
10002d18:	d031      	beq.n	10002d7e <__l_vfprintf+0x166>
10002d1a:	d82b      	bhi.n	10002d74 <__l_vfprintf+0x15c>
10002d1c:	2e68      	cmp	r6, #104	; 0x68
10002d1e:	d036      	beq.n	10002d8e <__l_vfprintf+0x176>
10002d20:	2e6a      	cmp	r6, #106	; 0x6a
10002d22:	d03c      	beq.n	10002d9e <__l_vfprintf+0x186>
10002d24:	2e4c      	cmp	r6, #76	; 0x4c
10002d26:	d03a      	beq.n	10002d9e <__l_vfprintf+0x186>
10002d28:	2f00      	cmp	r7, #0
10002d2a:	f046 0320 	orr.w	r3, r6, #32
10002d2e:	bfb8      	it	lt
10002d30:	f02b 0240 	biclt.w	r2, fp, #64	; 0x40
10002d34:	f1a3 0165 	sub.w	r1, r3, #101	; 0x65
10002d38:	bfbc      	itt	lt
10002d3a:	2700      	movlt	r7, #0
10002d3c:	fa1f fb82 	uxthlt.w	fp, r2
10002d40:	2902      	cmp	r1, #2
10002d42:	d901      	bls.n	10002d48 <__l_vfprintf+0x130>
10002d44:	2b61      	cmp	r3, #97	; 0x61
10002d46:	d12f      	bne.n	10002da8 <__l_vfprintf+0x190>
10002d48:	3507      	adds	r5, #7
10002d4a:	2707      	movs	r7, #7
10002d4c:	f8df a2ac 	ldr.w	sl, [pc, #684]	; 10002ffc <__l_vfprintf+0x3e4>
10002d50:	f025 0507 	bic.w	r5, r5, #7
10002d54:	3508      	adds	r5, #8
10002d56:	f01b 0f08 	tst.w	fp, #8
10002d5a:	d066      	beq.n	10002e2a <__l_vfprintf+0x212>
10002d5c:	eb0a 0b07 	add.w	fp, sl, r7
10002d60:	4656      	mov	r6, sl
10002d62:	455e      	cmp	r6, fp
10002d64:	d163      	bne.n	10002e2e <__l_vfprintf+0x216>
10002d66:	eba4 0a0a 	sub.w	sl, r4, sl
10002d6a:	eba9 0907 	sub.w	r9, r9, r7
10002d6e:	eb06 020a 	add.w	r2, r6, sl
10002d72:	e16f      	b.n	10003054 <__l_vfprintf+0x43c>
10002d74:	2e74      	cmp	r6, #116	; 0x74
10002d76:	d09f      	beq.n	10002cb8 <__l_vfprintf+0xa0>
10002d78:	2e7a      	cmp	r6, #122	; 0x7a
10002d7a:	d09d      	beq.n	10002cb8 <__l_vfprintf+0xa0>
10002d7c:	e7d4      	b.n	10002d28 <__l_vfprintf+0x110>
10002d7e:	f01b 0f80 	tst.w	fp, #128	; 0x80
10002d82:	bf18      	it	ne
10002d84:	f44b 7b00 	orrne.w	fp, fp, #512	; 0x200
10002d88:	f04b 0b80 	orr.w	fp, fp, #128	; 0x80
10002d8c:	e794      	b.n	10002cb8 <__l_vfprintf+0xa0>
10002d8e:	f41b 7f80 	tst.w	fp, #256	; 0x100
10002d92:	bf18      	it	ne
10002d94:	f44b 7b00 	orrne.w	fp, fp, #512	; 0x200
10002d98:	f44b 7b80 	orr.w	fp, fp, #256	; 0x100
10002d9c:	e78c      	b.n	10002cb8 <__l_vfprintf+0xa0>
10002d9e:	f44b 7b20 	orr.w	fp, fp, #640	; 0x280
10002da2:	e789      	b.n	10002cb8 <__l_vfprintf+0xa0>
10002da4:	461f      	mov	r7, r3
10002da6:	e787      	b.n	10002cb8 <__l_vfprintf+0xa0>
10002da8:	f1a6 0163 	sub.w	r1, r6, #99	; 0x63
10002dac:	2912      	cmp	r1, #18
10002dae:	f200 80f0 	bhi.w	10002f92 <__l_vfprintf+0x37a>
10002db2:	e8df f011 	tbh	[pc, r1, lsl #1]
10002db6:	0013      	.short	0x0013
10002db8:	00ee004f 	.word	0x00ee004f
10002dbc:	00ee00ee 	.word	0x00ee00ee
10002dc0:	004f00ee 	.word	0x004f00ee
10002dc4:	00ee00ee 	.word	0x00ee00ee
10002dc8:	00ee00ee 	.word	0x00ee00ee
10002dcc:	00fe00ee 	.word	0x00fe00ee
10002dd0:	00ee00e9 	.word	0x00ee00e9
10002dd4:	001b00ee 	.word	0x001b00ee
10002dd8:	00af00ee 	.word	0x00af00ee
10002ddc:	f855 3b04 	ldr.w	r3, [r5], #4
10002de0:	2701      	movs	r7, #1
10002de2:	f10d 0a18 	add.w	sl, sp, #24
10002de6:	f88d 3018 	strb.w	r3, [sp, #24]
10002dea:	e7b4      	b.n	10002d56 <__l_vfprintf+0x13e>
10002dec:	f855 ab04 	ldr.w	sl, [r5], #4
10002df0:	4b83      	ldr	r3, [pc, #524]	; (10003000 <__l_vfprintf+0x3e8>)
10002df2:	f1ba 0f00 	cmp.w	sl, #0
10002df6:	bf08      	it	eq
10002df8:	469a      	moveq	sl, r3
10002dfa:	f01b 0f40 	tst.w	fp, #64	; 0x40
10002dfe:	4650      	mov	r0, sl
10002e00:	bf14      	ite	ne
10002e02:	4639      	movne	r1, r7
10002e04:	f04f 31ff 	moveq.w	r1, #4294967295	; 0xffffffff
10002e08:	f000 ff85 	bl	10003d16 <strnlen>
10002e0c:	4607      	mov	r7, r0
10002e0e:	e7a2      	b.n	10002d56 <__l_vfprintf+0x13e>
10002e10:	4641      	mov	r1, r8
10002e12:	2020      	movs	r0, #32
10002e14:	9b02      	ldr	r3, [sp, #8]
10002e16:	4798      	blx	r3
10002e18:	2800      	cmp	r0, #0
10002e1a:	db0f      	blt.n	10002e3c <__l_vfprintf+0x224>
10002e1c:	3e01      	subs	r6, #1
10002e1e:	42b7      	cmp	r7, r6
10002e20:	d3f6      	bcc.n	10002e10 <__l_vfprintf+0x1f8>
10002e22:	444c      	add	r4, r9
10002e24:	46b1      	mov	r9, r6
10002e26:	1ba4      	subs	r4, r4, r6
10002e28:	e798      	b.n	10002d5c <__l_vfprintf+0x144>
10002e2a:	464e      	mov	r6, r9
10002e2c:	e7f7      	b.n	10002e1e <__l_vfprintf+0x206>
10002e2e:	4641      	mov	r1, r8
10002e30:	f816 0b01 	ldrb.w	r0, [r6], #1
10002e34:	9b02      	ldr	r3, [sp, #8]
10002e36:	4798      	blx	r3
10002e38:	2800      	cmp	r0, #0
10002e3a:	da92      	bge.n	10002d62 <__l_vfprintf+0x14a>
10002e3c:	f898 3002 	ldrb.w	r3, [r8, #2]
10002e40:	f043 0304 	orr.w	r3, r3, #4
10002e44:	f888 3002 	strb.w	r3, [r8, #2]
10002e48:	f04f 34ff 	mov.w	r4, #4294967295	; 0xffffffff
10002e4c:	4620      	mov	r0, r4
10002e4e:	b00d      	add	sp, #52	; 0x34
10002e50:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
10002e54:	f01b 0f80 	tst.w	fp, #128	; 0x80
10002e58:	d034      	beq.n	10002ec4 <__l_vfprintf+0x2ac>
10002e5a:	f41b 7f00 	tst.w	fp, #512	; 0x200
10002e5e:	d02c      	beq.n	10002eba <__l_vfprintf+0x2a2>
10002e60:	3507      	adds	r5, #7
10002e62:	f025 0507 	bic.w	r5, r5, #7
10002e66:	46aa      	mov	sl, r5
10002e68:	6869      	ldr	r1, [r5, #4]
10002e6a:	f85a 0b08 	ldr.w	r0, [sl], #8
10002e6e:	f02b 0510 	bic.w	r5, fp, #16
10002e72:	2900      	cmp	r1, #0
10002e74:	b2ad      	uxth	r5, r5
10002e76:	da37      	bge.n	10002ee8 <__l_vfprintf+0x2d0>
10002e78:	4240      	negs	r0, r0
10002e7a:	f445 6580 	orr.w	r5, r5, #1024	; 0x400
10002e7e:	eb61 0141 	sbc.w	r1, r1, r1, lsl #1
10002e82:	f10d 0b18 	add.w	fp, sp, #24
10002e86:	230a      	movs	r3, #10
10002e88:	465a      	mov	r2, fp
10002e8a:	f000 ff50 	bl	10003d2e <__ultoa_invert>
10002e8e:	eba0 030b 	sub.w	r3, r0, fp
10002e92:	9301      	str	r3, [sp, #4]
10002e94:	066b      	lsls	r3, r5, #25
10002e96:	d562      	bpl.n	10002f5e <__l_vfprintf+0x346>
10002e98:	9b01      	ldr	r3, [sp, #4]
10002e9a:	f025 0101 	bic.w	r1, r5, #1
10002e9e:	429f      	cmp	r7, r3
10002ea0:	b289      	uxth	r1, r1
10002ea2:	f340 80a1 	ble.w	10002fe8 <__l_vfprintf+0x3d0>
10002ea6:	2e00      	cmp	r6, #0
10002ea8:	f000 8099 	beq.w	10002fde <__l_vfprintf+0x3c6>
10002eac:	f015 0210 	ands.w	r2, r5, #16
10002eb0:	f040 809c 	bne.w	10002fec <__l_vfprintf+0x3d4>
10002eb4:	46bb      	mov	fp, r7
10002eb6:	460d      	mov	r5, r1
10002eb8:	e023      	b.n	10002f02 <__l_vfprintf+0x2ea>
10002eba:	46aa      	mov	sl, r5
10002ebc:	f85a 0b04 	ldr.w	r0, [sl], #4
10002ec0:	17c1      	asrs	r1, r0, #31
10002ec2:	e7d4      	b.n	10002e6e <__l_vfprintf+0x256>
10002ec4:	46aa      	mov	sl, r5
10002ec6:	f41b 7f80 	tst.w	fp, #256	; 0x100
10002eca:	f85a 1b04 	ldr.w	r1, [sl], #4
10002ece:	d101      	bne.n	10002ed4 <__l_vfprintf+0x2bc>
10002ed0:	4608      	mov	r0, r1
10002ed2:	e7f5      	b.n	10002ec0 <__l_vfprintf+0x2a8>
10002ed4:	f41b 7f00 	tst.w	fp, #512	; 0x200
10002ed8:	bf19      	ittee	ne
10002eda:	b248      	sxtbne	r0, r1
10002edc:	f341 11c0 	sbfxne	r1, r1, #7, #1
10002ee0:	b208      	sxtheq	r0, r1
10002ee2:	f341 31c0 	sbfxeq	r1, r1, #15, #1
10002ee6:	e7c2      	b.n	10002e6e <__l_vfprintf+0x256>
10002ee8:	ea50 0301 	orrs.w	r3, r0, r1
10002eec:	d1c9      	bne.n	10002e82 <__l_vfprintf+0x26a>
10002eee:	f01b 0f40 	tst.w	fp, #64	; 0x40
10002ef2:	d0c6      	beq.n	10002e82 <__l_vfprintf+0x26a>
10002ef4:	2f00      	cmp	r7, #0
10002ef6:	d1c4      	bne.n	10002e82 <__l_vfprintf+0x26a>
10002ef8:	f02b 0211 	bic.w	r2, fp, #17
10002efc:	46bb      	mov	fp, r7
10002efe:	9701      	str	r7, [sp, #4]
10002f00:	b295      	uxth	r5, r2
10002f02:	f240 4106 	movw	r1, #1030	; 0x406
10002f06:	ea15 0201 	ands.w	r2, r5, r1
10002f0a:	bf1c      	itt	ne
10002f0c:	f10b 0b01 	addne.w	fp, fp, #1
10002f10:	2200      	movne	r2, #0
10002f12:	e02c      	b.n	10002f6e <__l_vfprintf+0x356>
10002f14:	f02b 0210 	bic.w	r2, fp, #16
10002f18:	230a      	movs	r3, #10
10002f1a:	fa1f fb82 	uxth.w	fp, r2
10002f1e:	f01b 0c80 	ands.w	ip, fp, #128	; 0x80
10002f22:	d049      	beq.n	10002fb8 <__l_vfprintf+0x3a0>
10002f24:	f41b 7100 	ands.w	r1, fp, #512	; 0x200
10002f28:	bf15      	itete	ne
10002f2a:	3507      	addne	r5, #7
10002f2c:	46aa      	moveq	sl, r5
10002f2e:	f025 0507 	bicne.w	r5, r5, #7
10002f32:	f85a 0b04 	ldreq.w	r0, [sl], #4
10002f36:	bf1e      	ittt	ne
10002f38:	46aa      	movne	sl, r5
10002f3a:	6869      	ldrne	r1, [r5, #4]
10002f3c:	f85a 0b08 	ldrne.w	r0, [sl], #8
10002f40:	ea50 0501 	orrs.w	r5, r0, r1
10002f44:	d145      	bne.n	10002fd2 <__l_vfprintf+0x3ba>
10002f46:	f02b 0516 	bic.w	r5, fp, #22
10002f4a:	f01b 0f40 	tst.w	fp, #64	; 0x40
10002f4e:	b2ad      	uxth	r5, r5
10002f50:	d042      	beq.n	10002fd8 <__l_vfprintf+0x3c0>
10002f52:	2f00      	cmp	r7, #0
10002f54:	d140      	bne.n	10002fd8 <__l_vfprintf+0x3c0>
10002f56:	f02b 0217 	bic.w	r2, fp, #23
10002f5a:	9701      	str	r7, [sp, #4]
10002f5c:	b295      	uxth	r5, r2
10002f5e:	f015 0210 	ands.w	r2, r5, #16
10002f62:	d048      	beq.n	10002ff6 <__l_vfprintf+0x3de>
10002f64:	9b01      	ldr	r3, [sp, #4]
10002f66:	2e00      	cmp	r6, #0
10002f68:	d142      	bne.n	10002ff0 <__l_vfprintf+0x3d8>
10002f6a:	f103 0b01 	add.w	fp, r3, #1
10002f6e:	0729      	lsls	r1, r5, #28
10002f70:	d45a      	bmi.n	10003028 <__l_vfprintf+0x410>
10002f72:	07eb      	lsls	r3, r5, #31
10002f74:	d506      	bpl.n	10002f84 <__l_vfprintf+0x36c>
10002f76:	45d9      	cmp	r9, fp
10002f78:	dd6f      	ble.n	1000305a <__l_vfprintf+0x442>
10002f7a:	eba9 030b 	sub.w	r3, r9, fp
10002f7e:	9901      	ldr	r1, [sp, #4]
10002f80:	46cb      	mov	fp, r9
10002f82:	185f      	adds	r7, r3, r1
10002f84:	465b      	mov	r3, fp
10002f86:	e049      	b.n	1000301c <__l_vfprintf+0x404>
10002f88:	f04b 0b10 	orr.w	fp, fp, #16
10002f8c:	2310      	movs	r3, #16
10002f8e:	2678      	movs	r6, #120	; 0x78
10002f90:	e7c5      	b.n	10002f1e <__l_vfprintf+0x306>
10002f92:	2b78      	cmp	r3, #120	; 0x78
10002f94:	d104      	bne.n	10002fa0 <__l_vfprintf+0x388>
10002f96:	f1c6 0378 	rsb	r3, r6, #120	; 0x78
10002f9a:	f043 0310 	orr.w	r3, r3, #16
10002f9e:	e7be      	b.n	10002f1e <__l_vfprintf+0x306>
10002fa0:	4641      	mov	r1, r8
10002fa2:	2025      	movs	r0, #37	; 0x25
10002fa4:	9b02      	ldr	r3, [sp, #8]
10002fa6:	4798      	blx	r3
10002fa8:	2800      	cmp	r0, #0
10002faa:	f6ff af47 	blt.w	10002e3c <__l_vfprintf+0x224>
10002fae:	3402      	adds	r4, #2
10002fb0:	e647      	b.n	10002c42 <__l_vfprintf+0x2a>
10002fb2:	2308      	movs	r3, #8
10002fb4:	2600      	movs	r6, #0
10002fb6:	e7b2      	b.n	10002f1e <__l_vfprintf+0x306>
10002fb8:	46aa      	mov	sl, r5
10002fba:	f41b 7180 	ands.w	r1, fp, #256	; 0x100
10002fbe:	f85a 0b04 	ldr.w	r0, [sl], #4
10002fc2:	d0bd      	beq.n	10002f40 <__l_vfprintf+0x328>
10002fc4:	f41b 7100 	ands.w	r1, fp, #512	; 0x200
10002fc8:	bf1a      	itte	ne
10002fca:	b2c0      	uxtbne	r0, r0
10002fcc:	4661      	movne	r1, ip
10002fce:	b280      	uxtheq	r0, r0
10002fd0:	e7b6      	b.n	10002f40 <__l_vfprintf+0x328>
10002fd2:	f02b 0206 	bic.w	r2, fp, #6
10002fd6:	b295      	uxth	r5, r2
10002fd8:	f10d 0b18 	add.w	fp, sp, #24
10002fdc:	e754      	b.n	10002e88 <__l_vfprintf+0x270>
10002fde:	f025 0511 	bic.w	r5, r5, #17
10002fe2:	46bb      	mov	fp, r7
10002fe4:	b2ad      	uxth	r5, r5
10002fe6:	e78c      	b.n	10002f02 <__l_vfprintf+0x2ea>
10002fe8:	460d      	mov	r5, r1
10002fea:	e7b8      	b.n	10002f5e <__l_vfprintf+0x346>
10002fec:	463b      	mov	r3, r7
10002fee:	460d      	mov	r5, r1
10002ff0:	f103 0b02 	add.w	fp, r3, #2
10002ff4:	e7bb      	b.n	10002f6e <__l_vfprintf+0x356>
10002ff6:	f8dd b004 	ldr.w	fp, [sp, #4]
10002ffa:	e782      	b.n	10002f02 <__l_vfprintf+0x2ea>
10002ffc:	10004305 	.word	0x10004305
10003000:	100042fe 	.word	0x100042fe
10003004:	e9cd 3204 	strd	r3, r2, [sp, #16]
10003008:	4641      	mov	r1, r8
1000300a:	2020      	movs	r0, #32
1000300c:	9b02      	ldr	r3, [sp, #8]
1000300e:	4798      	blx	r3
10003010:	2800      	cmp	r0, #0
10003012:	f6ff af13 	blt.w	10002e3c <__l_vfprintf+0x224>
10003016:	9b04      	ldr	r3, [sp, #16]
10003018:	9a05      	ldr	r2, [sp, #20]
1000301a:	3301      	adds	r3, #1
1000301c:	4599      	cmp	r9, r3
1000301e:	dcf1      	bgt.n	10003004 <__l_vfprintf+0x3ec>
10003020:	eba4 010b 	sub.w	r1, r4, fp
10003024:	469b      	mov	fp, r3
10003026:	18cc      	adds	r4, r1, r3
10003028:	b30a      	cbz	r2, 1000306e <__l_vfprintf+0x456>
1000302a:	4641      	mov	r1, r8
1000302c:	2030      	movs	r0, #48	; 0x30
1000302e:	9b02      	ldr	r3, [sp, #8]
10003030:	4798      	blx	r3
10003032:	2800      	cmp	r0, #0
10003034:	f6ff af02 	blt.w	10002e3c <__l_vfprintf+0x224>
10003038:	b98e      	cbnz	r6, 1000305e <__l_vfprintf+0x446>
1000303a:	3401      	adds	r4, #1
1000303c:	4427      	add	r7, r4
1000303e:	1b39      	subs	r1, r7, r4
10003040:	9b01      	ldr	r3, [sp, #4]
10003042:	4299      	cmp	r1, r3
10003044:	dc24      	bgt.n	10003090 <__l_vfprintf+0x478>
10003046:	461d      	mov	r5, r3
10003048:	bb55      	cbnz	r5, 100030a0 <__l_vfprintf+0x488>
1000304a:	9a01      	ldr	r2, [sp, #4]
1000304c:	eba9 090b 	sub.w	r9, r9, fp
10003050:	4655      	mov	r5, sl
10003052:	4422      	add	r2, r4
10003054:	4614      	mov	r4, r2
10003056:	4491      	add	r9, r2
10003058:	e033      	b.n	100030c2 <__l_vfprintf+0x4aa>
1000305a:	9f01      	ldr	r7, [sp, #4]
1000305c:	e792      	b.n	10002f84 <__l_vfprintf+0x36c>
1000305e:	3402      	adds	r4, #2
10003060:	4641      	mov	r1, r8
10003062:	4630      	mov	r0, r6
10003064:	9b02      	ldr	r3, [sp, #8]
10003066:	4798      	blx	r3
10003068:	2800      	cmp	r0, #0
1000306a:	dae7      	bge.n	1000303c <__l_vfprintf+0x424>
1000306c:	e6e6      	b.n	10002e3c <__l_vfprintf+0x224>
1000306e:	f240 4106 	movw	r1, #1030	; 0x406
10003072:	420d      	tst	r5, r1
10003074:	d0e2      	beq.n	1000303c <__l_vfprintf+0x424>
10003076:	f015 0f02 	tst.w	r5, #2
1000307a:	f104 0401 	add.w	r4, r4, #1
1000307e:	4641      	mov	r1, r8
10003080:	bf14      	ite	ne
10003082:	202b      	movne	r0, #43	; 0x2b
10003084:	2020      	moveq	r0, #32
10003086:	f415 6f80 	tst.w	r5, #1024	; 0x400
1000308a:	bf18      	it	ne
1000308c:	202d      	movne	r0, #45	; 0x2d
1000308e:	e7e9      	b.n	10003064 <__l_vfprintf+0x44c>
10003090:	4641      	mov	r1, r8
10003092:	2030      	movs	r0, #48	; 0x30
10003094:	9b02      	ldr	r3, [sp, #8]
10003096:	3401      	adds	r4, #1
10003098:	4798      	blx	r3
1000309a:	2800      	cmp	r0, #0
1000309c:	dacf      	bge.n	1000303e <__l_vfprintf+0x426>
1000309e:	e6cd      	b.n	10002e3c <__l_vfprintf+0x224>
100030a0:	ab06      	add	r3, sp, #24
100030a2:	3d01      	subs	r5, #1
100030a4:	4641      	mov	r1, r8
100030a6:	5d58      	ldrb	r0, [r3, r5]
100030a8:	9b02      	ldr	r3, [sp, #8]
100030aa:	4798      	blx	r3
100030ac:	2800      	cmp	r0, #0
100030ae:	dacb      	bge.n	10003048 <__l_vfprintf+0x430>
100030b0:	e6c4      	b.n	10002e3c <__l_vfprintf+0x224>
100030b2:	4641      	mov	r1, r8
100030b4:	2020      	movs	r0, #32
100030b6:	9b02      	ldr	r3, [sp, #8]
100030b8:	3401      	adds	r4, #1
100030ba:	4798      	blx	r3
100030bc:	2800      	cmp	r0, #0
100030be:	f6ff aebd 	blt.w	10002e3c <__l_vfprintf+0x224>
100030c2:	eba9 0304 	sub.w	r3, r9, r4
100030c6:	2b00      	cmp	r3, #0
100030c8:	dcf3      	bgt.n	100030b2 <__l_vfprintf+0x49a>
100030ca:	e5c1      	b.n	10002c50 <__l_vfprintf+0x38>

100030cc <_OffsetAbsSyms>:
100030cc:	4770      	bx	lr

100030ce <k_msleep.isra.0>:
100030ce:	210a      	movs	r1, #10
100030d0:	fb80 0101 	smull	r0, r1, r0, r1
100030d4:	f7ff bb96 	b.w	10002804 <z_impl_k_sleep>

100030d8 <chunk_size>:
100030d8:	eb00 00c1 	add.w	r0, r0, r1, lsl #3
100030dc:	8840      	ldrh	r0, [r0, #2]
100030de:	0840      	lsrs	r0, r0, #1
100030e0:	4770      	bx	lr

100030e2 <free_list_add>:
100030e2:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
100030e4:	4603      	mov	r3, r0
100030e6:	f7ff fff7 	bl	100030d8 <chunk_size>
100030ea:	fab0 f080 	clz	r0, r0
100030ee:	f1c0 001f 	rsb	r0, r0, #31
100030f2:	eb03 0c80 	add.w	ip, r3, r0, lsl #2
100030f6:	f8dc 6010 	ldr.w	r6, [ip, #16]
100030fa:	00ca      	lsls	r2, r1, #3
100030fc:	1d17      	adds	r7, r2, #4
100030fe:	460c      	mov	r4, r1
10003100:	3206      	adds	r2, #6
10003102:	b28d      	uxth	r5, r1
10003104:	b956      	cbnz	r6, 1000311c <free_list_add+0x3a>
10003106:	2101      	movs	r1, #1
10003108:	fa01 f000 	lsl.w	r0, r1, r0
1000310c:	68d9      	ldr	r1, [r3, #12]
1000310e:	4301      	orrs	r1, r0
10003110:	60d9      	str	r1, [r3, #12]
10003112:	f8cc 4010 	str.w	r4, [ip, #16]
10003116:	53dd      	strh	r5, [r3, r7]
10003118:	529d      	strh	r5, [r3, r2]
1000311a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
1000311c:	00f1      	lsls	r1, r6, #3
1000311e:	3104      	adds	r1, #4
10003120:	5a58      	ldrh	r0, [r3, r1]
10003122:	53d8      	strh	r0, [r3, r7]
10003124:	eb03 00c0 	add.w	r0, r3, r0, lsl #3
10003128:	529e      	strh	r6, [r3, r2]
1000312a:	80c5      	strh	r5, [r0, #6]
1000312c:	525d      	strh	r5, [r3, r1]
1000312e:	e7f4      	b.n	1000311a <free_list_add+0x38>

10003130 <sys_heap_init>:
10003130:	3a04      	subs	r2, #4
10003132:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
10003136:	1dcc      	adds	r4, r1, #7
10003138:	4411      	add	r1, r2
1000313a:	f024 0407 	bic.w	r4, r4, #7
1000313e:	f021 0107 	bic.w	r1, r1, #7
10003142:	1b0e      	subs	r6, r1, r4
10003144:	08f7      	lsrs	r7, r6, #3
10003146:	fab7 f287 	clz	r2, r7
1000314a:	f04f 0800 	mov.w	r8, #0
1000314e:	f1c2 0524 	rsb	r5, r2, #36	; 0x24
10003152:	00ad      	lsls	r5, r5, #2
10003154:	3507      	adds	r5, #7
10003156:	f1c2 0220 	rsb	r2, r2, #32
1000315a:	08ed      	lsrs	r5, r5, #3
1000315c:	6004      	str	r4, [r0, #0]
1000315e:	4641      	mov	r1, r8
10003160:	60a7      	str	r7, [r4, #8]
10003162:	f8c4 800c 	str.w	r8, [r4, #12]
10003166:	0092      	lsls	r2, r2, #2
10003168:	f104 0010 	add.w	r0, r4, #16
1000316c:	f000 fdcb 	bl	10003d06 <memset>
10003170:	006b      	lsls	r3, r5, #1
10003172:	f043 0301 	orr.w	r3, r3, #1
10003176:	8063      	strh	r3, [r4, #2]
10003178:	1b7b      	subs	r3, r7, r5
1000317a:	eb04 02c5 	add.w	r2, r4, r5, lsl #3
1000317e:	0059      	lsls	r1, r3, #1
10003180:	f8a4 8000 	strh.w	r8, [r4]
10003184:	8051      	strh	r1, [r2, #2]
10003186:	19a2      	adds	r2, r4, r6
10003188:	f824 5035 	strh.w	r5, [r4, r5, lsl #3]
1000318c:	f8a2 8002 	strh.w	r8, [r2, #2]
10003190:	53a3      	strh	r3, [r4, r6]
10003192:	eb04 03c7 	add.w	r3, r4, r7, lsl #3
10003196:	885a      	ldrh	r2, [r3, #2]
10003198:	4629      	mov	r1, r5
1000319a:	f042 0201 	orr.w	r2, r2, #1
1000319e:	805a      	strh	r2, [r3, #2]
100031a0:	4620      	mov	r0, r4
100031a2:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
100031a6:	f7ff bf9c 	b.w	100030e2 <free_list_add>

100031aa <arch_printk_char_out>:
100031aa:	2000      	movs	r0, #0
100031ac:	4770      	bx	lr

100031ae <printk>:
100031ae:	b40f      	push	{r0, r1, r2, r3}
100031b0:	b507      	push	{r0, r1, r2, lr}
100031b2:	a904      	add	r1, sp, #16
100031b4:	f851 0b04 	ldr.w	r0, [r1], #4
100031b8:	9101      	str	r1, [sp, #4]
100031ba:	f7fd f969 	bl	10000490 <vprintk>
100031be:	b003      	add	sp, #12
100031c0:	f85d eb04 	ldr.w	lr, [sp], #4
100031c4:	b004      	add	sp, #16
100031c6:	4770      	bx	lr

100031c8 <_ConfigAbsSyms>:
100031c8:	4770      	bx	lr

100031ca <z_arm_fatal_error>:
100031ca:	2801      	cmp	r0, #1
100031cc:	d101      	bne.n	100031d2 <z_arm_fatal_error+0x8>
100031ce:	f3ef 8305 	mrs	r3, IPSR
100031d2:	f7fe bf33 	b.w	1000203c <z_fatal_error>

100031d6 <z_do_kernel_oops>:
100031d6:	4601      	mov	r1, r0
100031d8:	6800      	ldr	r0, [r0, #0]
100031da:	f7ff bff6 	b.w	100031ca <z_arm_fatal_error>

100031de <z_irq_spurious>:
100031de:	2100      	movs	r1, #0
100031e0:	2001      	movs	r0, #1
100031e2:	f7ff bff2 	b.w	100031ca <z_arm_fatal_error>

100031e6 <configure_builtin_stack_guard>:
100031e6:	6e03      	ldr	r3, [r0, #96]	; 0x60
100031e8:	f383 880b 	msr	PSPLIM, r3
100031ec:	4770      	bx	lr

100031ee <arch_irq_unlock_outlined>:
100031ee:	b661      	cpsie	f
100031f0:	b662      	cpsie	i
100031f2:	f380 8811 	msr	BASEPRI, r0
100031f6:	f3bf 8f6f 	isb	sy
100031fa:	4770      	bx	lr

100031fc <arch_cpu_idle>:
100031fc:	b672      	cpsid	i
100031fe:	2300      	movs	r3, #0
10003200:	f383 8811 	msr	BASEPRI, r3
10003204:	f3bf 8f6f 	isb	sy
10003208:	f3bf 8f4f 	dsb	sy
1000320c:	bf30      	wfi
1000320e:	b662      	cpsie	i
10003210:	f3bf 8f6f 	isb	sy
10003214:	4770      	bx	lr

10003216 <arm_cmse_mpu_region_get>:
10003216:	e840 f300 	tt	r3, r0
1000321a:	f413 3f80 	tst.w	r3, #65536	; 0x10000
1000321e:	b2d8      	uxtb	r0, r3
10003220:	bf08      	it	eq
10003222:	f06f 0015 	mvneq.w	r0, #21
10003226:	4770      	bx	lr

10003228 <mpu_configure_region>:
10003228:	b530      	push	{r4, r5, lr}
1000322a:	680c      	ldr	r4, [r1, #0]
1000322c:	684b      	ldr	r3, [r1, #4]
1000322e:	b085      	sub	sp, #20
10003230:	890a      	ldrh	r2, [r1, #8]
10003232:	894d      	ldrh	r5, [r1, #10]
10003234:	9400      	str	r4, [sp, #0]
10003236:	3b01      	subs	r3, #1
10003238:	f024 041f 	bic.w	r4, r4, #31
1000323c:	4423      	add	r3, r4
1000323e:	f002 021f 	and.w	r2, r2, #31
10003242:	ea42 1245 	orr.w	r2, r2, r5, lsl #5
10003246:	f023 031f 	bic.w	r3, r3, #31
1000324a:	4669      	mov	r1, sp
1000324c:	f88d 2008 	strb.w	r2, [sp, #8]
10003250:	9303      	str	r3, [sp, #12]
10003252:	f7fd fcad 	bl	10000bb0 <region_allocate_and_init>
10003256:	b005      	add	sp, #20
10003258:	bd30      	pop	{r4, r5, pc}

1000325a <picolibc_put>:
1000325a:	b508      	push	{r3, lr}
1000325c:	f7fd fe68 	bl	10000f30 <z_impl_zephyr_fputc>
10003260:	2000      	movs	r0, #0
10003262:	bd08      	pop	{r3, pc}

10003264 <soc_reset_hook>:
10003264:	b508      	push	{r3, lr}
10003266:	f7fe fddd 	bl	10001e24 <SystemInit>
1000326a:	f04f 43a0 	mov.w	r3, #1342177280	; 0x50000000
1000326e:	f04f 6280 	mov.w	r2, #67108864	; 0x4000000
10003272:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
10003276:	bd08      	pop	{r3, pc}

10003278 <lpcxpresso_55s69_board_init>:
10003278:	2000      	movs	r0, #0
1000327a:	4770      	bx	lr

1000327c <mcux_lpc_syscon_clock_control_on>:
1000327c:	2000      	movs	r0, #0
1000327e:	4770      	bx	lr

10003280 <mcux_lpc_syscon_clock_control_set_subsys_rate>:
10003280:	f06f 0085 	mvn.w	r0, #133	; 0x85
10003284:	4770      	bx	lr

10003286 <mcux_lpc_syscon_clock_control_get_subsys_rate>:
10003286:	f5b1 7f88 	cmp.w	r1, #272	; 0x110
1000328a:	b510      	push	{r4, lr}
1000328c:	4614      	mov	r4, r2
1000328e:	d810      	bhi.n	100032b2 <mcux_lpc_syscon_clock_control_get_subsys_rate+0x2c>
10003290:	29ff      	cmp	r1, #255	; 0xff
10003292:	d911      	bls.n	100032b8 <mcux_lpc_syscon_clock_control_get_subsys_rate+0x32>
10003294:	f46f 7380 	mvn.w	r3, #256	; 0x100
10003298:	4419      	add	r1, r3
1000329a:	290f      	cmp	r1, #15
1000329c:	d80e      	bhi.n	100032bc <mcux_lpc_syscon_clock_control_get_subsys_rate+0x36>
1000329e:	e8df f001 	tbb	[pc, r1]
100032a2:	1311      	.short	0x1311
100032a4:	1b191715 	.word	0x1b191715
100032a8:	23211f1d 	.word	0x23211f1d
100032ac:	2d292725 	.word	0x2d292725
100032b0:	312b      	.short	0x312b
100032b2:	f5b1 6f80 	cmp.w	r1, #1024	; 0x400
100032b6:	d027      	beq.n	10003308 <mcux_lpc_syscon_clock_control_get_subsys_rate+0x82>
100032b8:	2000      	movs	r0, #0
100032ba:	bd10      	pop	{r4, pc}
100032bc:	2000      	movs	r0, #0
100032be:	f000 fabe 	bl	1000383e <CLOCK_GetFlexCommClkFreq>
100032c2:	e01d      	b.n	10003300 <mcux_lpc_syscon_clock_control_get_subsys_rate+0x7a>
100032c4:	2001      	movs	r0, #1
100032c6:	e7fa      	b.n	100032be <mcux_lpc_syscon_clock_control_get_subsys_rate+0x38>
100032c8:	2002      	movs	r0, #2
100032ca:	e7f8      	b.n	100032be <mcux_lpc_syscon_clock_control_get_subsys_rate+0x38>
100032cc:	2003      	movs	r0, #3
100032ce:	e7f6      	b.n	100032be <mcux_lpc_syscon_clock_control_get_subsys_rate+0x38>
100032d0:	2004      	movs	r0, #4
100032d2:	e7f4      	b.n	100032be <mcux_lpc_syscon_clock_control_get_subsys_rate+0x38>
100032d4:	2005      	movs	r0, #5
100032d6:	e7f2      	b.n	100032be <mcux_lpc_syscon_clock_control_get_subsys_rate+0x38>
100032d8:	2006      	movs	r0, #6
100032da:	e7f0      	b.n	100032be <mcux_lpc_syscon_clock_control_get_subsys_rate+0x38>
100032dc:	2007      	movs	r0, #7
100032de:	e7ee      	b.n	100032be <mcux_lpc_syscon_clock_control_get_subsys_rate+0x38>
100032e0:	2008      	movs	r0, #8
100032e2:	e7ec      	b.n	100032be <mcux_lpc_syscon_clock_control_get_subsys_rate+0x38>
100032e4:	2009      	movs	r0, #9
100032e6:	e7ea      	b.n	100032be <mcux_lpc_syscon_clock_control_get_subsys_rate+0x38>
100032e8:	200a      	movs	r0, #10
100032ea:	e7e8      	b.n	100032be <mcux_lpc_syscon_clock_control_get_subsys_rate+0x38>
100032ec:	200b      	movs	r0, #11
100032ee:	e7e6      	b.n	100032be <mcux_lpc_syscon_clock_control_get_subsys_rate+0x38>
100032f0:	200c      	movs	r0, #12
100032f2:	e7e4      	b.n	100032be <mcux_lpc_syscon_clock_control_get_subsys_rate+0x38>
100032f4:	200d      	movs	r0, #13
100032f6:	e7e2      	b.n	100032be <mcux_lpc_syscon_clock_control_get_subsys_rate+0x38>
100032f8:	200f      	movs	r0, #15
100032fa:	e7e0      	b.n	100032be <mcux_lpc_syscon_clock_control_get_subsys_rate+0x38>
100032fc:	f7fe fbc6 	bl	10001a8c <CLOCK_GetHsLspiClkFreq>
10003300:	6020      	str	r0, [r4, #0]
10003302:	e7d9      	b.n	100032b8 <mcux_lpc_syscon_clock_control_get_subsys_rate+0x32>
10003304:	2010      	movs	r0, #16
10003306:	e7da      	b.n	100032be <mcux_lpc_syscon_clock_control_get_subsys_rate+0x38>
10003308:	2001      	movs	r0, #1
1000330a:	f7fe fbf1 	bl	10001af0 <CLOCK_GetFreq>
1000330e:	e7f7      	b.n	10003300 <mcux_lpc_syscon_clock_control_get_subsys_rate+0x7a>

10003310 <mcux_lpc_syscon_clock_control_off>:
10003310:	2000      	movs	r0, #0
10003312:	4770      	bx	lr

10003314 <gpio_mcux_lpc_configure>:
10003314:	b5f0      	push	{r4, r5, r6, r7, lr}
10003316:	6843      	ldr	r3, [r0, #4]
10003318:	f402 3040 	and.w	r0, r2, #196608	; 0x30000
1000331c:	f5b0 3f40 	cmp.w	r0, #196608	; 0x30000
10003320:	685d      	ldr	r5, [r3, #4]
10003322:	691c      	ldr	r4, [r3, #16]
10003324:	d053      	beq.n	100033ce <gpio_mcux_lpc_configure+0xba>
10003326:	68db      	ldr	r3, [r3, #12]
10003328:	f012 0f02 	tst.w	r2, #2
1000332c:	ea4f 1044 	mov.w	r0, r4, lsl #5
10003330:	bf1f      	itttt	ne
10003332:	1847      	addne	r7, r0, r1
10003334:	f853 6027 	ldrne.w	r6, [r3, r7, lsl #2]
10003338:	f446 7600 	orrne.w	r6, r6, #512	; 0x200
1000333c:	f843 6027 	strne.w	r6, [r3, r7, lsl #2]
10003340:	03d6      	lsls	r6, r2, #15
10003342:	bf44      	itt	mi
10003344:	1847      	addmi	r7, r0, r1
10003346:	f853 6027 	ldrmi.w	r6, [r3, r7, lsl #2]
1000334a:	4408      	add	r0, r1
1000334c:	bf44      	itt	mi
1000334e:	f446 7680 	orrmi.w	r6, r6, #256	; 0x100
10003352:	f843 6027 	strmi.w	r6, [r3, r7, lsl #2]
10003356:	f853 6020 	ldr.w	r6, [r3, r0, lsl #2]
1000335a:	f012 0f30 	tst.w	r2, #48	; 0x30
1000335e:	f026 060f 	bic.w	r6, r6, #15
10003362:	f843 6020 	str.w	r6, [r3, r0, lsl #2]
10003366:	f853 6020 	ldr.w	r6, [r3, r0, lsl #2]
1000336a:	f026 0630 	bic.w	r6, r6, #48	; 0x30
1000336e:	f843 6020 	str.w	r6, [r3, r0, lsl #2]
10003372:	d007      	beq.n	10003384 <gpio_mcux_lpc_configure+0x70>
10003374:	06d7      	lsls	r7, r2, #27
10003376:	d523      	bpl.n	100033c0 <gpio_mcux_lpc_configure+0xac>
10003378:	f853 6020 	ldr.w	r6, [r3, r0, lsl #2]
1000337c:	f046 0620 	orr.w	r6, r6, #32
10003380:	f843 6020 	str.w	r6, [r3, r0, lsl #2]
10003384:	2301      	movs	r3, #1
10003386:	0310      	lsls	r0, r2, #12
10003388:	f04f 0000 	mov.w	r0, #0
1000338c:	fa03 f101 	lsl.w	r1, r3, r1
10003390:	bf44      	itt	mi
10003392:	f504 6308 	addmi.w	r3, r4, #2176	; 0x880
10003396:	f845 1023 	strmi.w	r1, [r5, r3, lsl #2]
1000339a:	0353      	lsls	r3, r2, #13
1000339c:	bf44      	itt	mi
1000339e:	f504 630a 	addmi.w	r3, r4, #2208	; 0x8a0
100033a2:	f845 1023 	strmi.w	r1, [r5, r3, lsl #2]
100033a6:	f504 6400 	add.w	r4, r4, #2048	; 0x800
100033aa:	f855 3024 	ldr.w	r3, [r5, r4, lsl #2]
100033ae:	f412 3f00 	tst.w	r2, #131072	; 0x20000
100033b2:	bf14      	ite	ne
100033b4:	4319      	orrne	r1, r3
100033b6:	ea23 0101 	biceq.w	r1, r3, r1
100033ba:	f845 1024 	str.w	r1, [r5, r4, lsl #2]
100033be:	bdf0      	pop	{r4, r5, r6, r7, pc}
100033c0:	0696      	lsls	r6, r2, #26
100033c2:	d5df      	bpl.n	10003384 <gpio_mcux_lpc_configure+0x70>
100033c4:	f853 6020 	ldr.w	r6, [r3, r0, lsl #2]
100033c8:	f046 0610 	orr.w	r6, r6, #16
100033cc:	e7d8      	b.n	10003380 <gpio_mcux_lpc_configure+0x6c>
100033ce:	f06f 0085 	mvn.w	r0, #133	; 0x85
100033d2:	e7f4      	b.n	100033be <gpio_mcux_lpc_configure+0xaa>

100033d4 <gpio_mcux_lpc_port_get_raw>:
100033d4:	6843      	ldr	r3, [r0, #4]
100033d6:	2000      	movs	r0, #0
100033d8:	685a      	ldr	r2, [r3, #4]
100033da:	691b      	ldr	r3, [r3, #16]
100033dc:	f503 6304 	add.w	r3, r3, #2112	; 0x840
100033e0:	f852 3023 	ldr.w	r3, [r2, r3, lsl #2]
100033e4:	600b      	str	r3, [r1, #0]
100033e6:	4770      	bx	lr

100033e8 <gpio_mcux_lpc_port_set_masked_raw>:
100033e8:	6843      	ldr	r3, [r0, #4]
100033ea:	43c9      	mvns	r1, r1
100033ec:	6918      	ldr	r0, [r3, #16]
100033ee:	685b      	ldr	r3, [r3, #4]
100033f0:	eb03 0380 	add.w	r3, r3, r0, lsl #2
100033f4:	2000      	movs	r0, #0
100033f6:	f503 5300 	add.w	r3, r3, #8192	; 0x2000
100033fa:	f8c3 1080 	str.w	r1, [r3, #128]	; 0x80
100033fe:	f8c3 2180 	str.w	r2, [r3, #384]	; 0x180
10003402:	f8c3 0080 	str.w	r0, [r3, #128]	; 0x80
10003406:	4770      	bx	lr

10003408 <gpio_mcux_lpc_port_set_bits_raw>:
10003408:	6843      	ldr	r3, [r0, #4]
1000340a:	2000      	movs	r0, #0
1000340c:	685a      	ldr	r2, [r3, #4]
1000340e:	691b      	ldr	r3, [r3, #16]
10003410:	f503 6308 	add.w	r3, r3, #2176	; 0x880
10003414:	f842 1023 	str.w	r1, [r2, r3, lsl #2]
10003418:	4770      	bx	lr

1000341a <gpio_mcux_lpc_port_clear_bits_raw>:
1000341a:	6843      	ldr	r3, [r0, #4]
1000341c:	2000      	movs	r0, #0
1000341e:	685a      	ldr	r2, [r3, #4]
10003420:	691b      	ldr	r3, [r3, #16]
10003422:	f503 630a 	add.w	r3, r3, #2208	; 0x8a0
10003426:	f842 1023 	str.w	r1, [r2, r3, lsl #2]
1000342a:	4770      	bx	lr

1000342c <gpio_mcux_lpc_port_toggle_bits>:
1000342c:	6843      	ldr	r3, [r0, #4]
1000342e:	2000      	movs	r0, #0
10003430:	685a      	ldr	r2, [r3, #4]
10003432:	691b      	ldr	r3, [r3, #16]
10003434:	f503 630c 	add.w	r3, r3, #2240	; 0x8c0
10003438:	f842 1023 	str.w	r1, [r2, r3, lsl #2]
1000343c:	4770      	bx	lr

1000343e <gpio_mcux_lpc_manage_cb>:
1000343e:	b510      	push	{r4, lr}
10003440:	6903      	ldr	r3, [r0, #16]
10003442:	6858      	ldr	r0, [r3, #4]
10003444:	b1f8      	cbz	r0, 10003486 <gpio_mcux_lpc_manage_cb+0x48>
10003446:	4288      	cmp	r0, r1
10003448:	d119      	bne.n	1000347e <gpio_mcux_lpc_manage_cb+0x40>
1000344a:	689c      	ldr	r4, [r3, #8]
1000344c:	6808      	ldr	r0, [r1, #0]
1000344e:	42a1      	cmp	r1, r4
10003450:	6058      	str	r0, [r3, #4]
10003452:	d100      	bne.n	10003456 <gpio_mcux_lpc_manage_cb+0x18>
10003454:	6098      	str	r0, [r3, #8]
10003456:	2000      	movs	r0, #0
10003458:	6008      	str	r0, [r1, #0]
1000345a:	b12a      	cbz	r2, 10003468 <gpio_mcux_lpc_manage_cb+0x2a>
1000345c:	685a      	ldr	r2, [r3, #4]
1000345e:	600a      	str	r2, [r1, #0]
10003460:	689a      	ldr	r2, [r3, #8]
10003462:	6059      	str	r1, [r3, #4]
10003464:	b902      	cbnz	r2, 10003468 <gpio_mcux_lpc_manage_cb+0x2a>
10003466:	6099      	str	r1, [r3, #8]
10003468:	2000      	movs	r0, #0
1000346a:	e010      	b.n	1000348e <gpio_mcux_lpc_manage_cb+0x50>
1000346c:	4281      	cmp	r1, r0
1000346e:	d106      	bne.n	1000347e <gpio_mcux_lpc_manage_cb+0x40>
10003470:	6808      	ldr	r0, [r1, #0]
10003472:	6020      	str	r0, [r4, #0]
10003474:	6898      	ldr	r0, [r3, #8]
10003476:	4281      	cmp	r1, r0
10003478:	d1ed      	bne.n	10003456 <gpio_mcux_lpc_manage_cb+0x18>
1000347a:	609c      	str	r4, [r3, #8]
1000347c:	e7eb      	b.n	10003456 <gpio_mcux_lpc_manage_cb+0x18>
1000347e:	4604      	mov	r4, r0
10003480:	6800      	ldr	r0, [r0, #0]
10003482:	2800      	cmp	r0, #0
10003484:	d1f2      	bne.n	1000346c <gpio_mcux_lpc_manage_cb+0x2e>
10003486:	2a00      	cmp	r2, #0
10003488:	d1e8      	bne.n	1000345c <gpio_mcux_lpc_manage_cb+0x1e>
1000348a:	f06f 0015 	mvn.w	r0, #21
1000348e:	bd10      	pop	{r4, pc}

10003490 <lpc_gpio_init_0>:
10003490:	b508      	push	{r3, lr}
10003492:	6843      	ldr	r3, [r0, #4]
10003494:	6858      	ldr	r0, [r3, #4]
10003496:	6919      	ldr	r1, [r3, #16]
10003498:	f7fe fcee 	bl	10001e78 <GPIO_PortInit>
1000349c:	2000      	movs	r0, #0
1000349e:	bd08      	pop	{r3, pc}

100034a0 <gpio_mcux_lpc_pint_cb>:
100034a0:	b570      	push	{r4, r5, r6, lr}
100034a2:	690b      	ldr	r3, [r1, #16]
100034a4:	460d      	mov	r5, r1
100034a6:	6859      	ldr	r1, [r3, #4]
100034a8:	b139      	cbz	r1, 100034ba <gpio_mcux_lpc_pint_cb+0x1a>
100034aa:	2601      	movs	r6, #1
100034ac:	686b      	ldr	r3, [r5, #4]
100034ae:	680c      	ldr	r4, [r1, #0]
100034b0:	691b      	ldr	r3, [r3, #16]
100034b2:	eba0 1043 	sub.w	r0, r0, r3, lsl #5
100034b6:	4086      	lsls	r6, r0
100034b8:	b901      	cbnz	r1, 100034bc <gpio_mcux_lpc_pint_cb+0x1c>
100034ba:	bd70      	pop	{r4, r5, r6, pc}
100034bc:	688a      	ldr	r2, [r1, #8]
100034be:	4032      	ands	r2, r6
100034c0:	d002      	beq.n	100034c8 <gpio_mcux_lpc_pint_cb+0x28>
100034c2:	4628      	mov	r0, r5
100034c4:	684b      	ldr	r3, [r1, #4]
100034c6:	4798      	blx	r3
100034c8:	b11c      	cbz	r4, 100034d2 <gpio_mcux_lpc_pint_cb+0x32>
100034ca:	6823      	ldr	r3, [r4, #0]
100034cc:	4621      	mov	r1, r4
100034ce:	461c      	mov	r4, r3
100034d0:	e7f2      	b.n	100034b8 <gpio_mcux_lpc_pint_cb+0x18>
100034d2:	4623      	mov	r3, r4
100034d4:	e7fa      	b.n	100034cc <gpio_mcux_lpc_pint_cb+0x2c>

100034d6 <lpc_gpio_init_1>:
100034d6:	b508      	push	{r3, lr}
100034d8:	6843      	ldr	r3, [r0, #4]
100034da:	6858      	ldr	r0, [r3, #4]
100034dc:	6919      	ldr	r1, [r3, #16]
100034de:	f7fe fccb 	bl	10001e78 <GPIO_PortInit>
100034e2:	2000      	movs	r0, #0
100034e4:	bd08      	pop	{r3, pc}

100034e6 <pinctrl_lookup_state>:
100034e6:	b530      	push	{r4, r5, lr}
100034e8:	6803      	ldr	r3, [r0, #0]
100034ea:	6013      	str	r3, [r2, #0]
100034ec:	7905      	ldrb	r5, [r0, #4]
100034ee:	6804      	ldr	r4, [r0, #0]
100034f0:	eb04 04c5 	add.w	r4, r4, r5, lsl #3
100034f4:	42a3      	cmp	r3, r4
100034f6:	d302      	bcc.n	100034fe <pinctrl_lookup_state+0x18>
100034f8:	f06f 0001 	mvn.w	r0, #1
100034fc:	bd30      	pop	{r4, r5, pc}
100034fe:	795c      	ldrb	r4, [r3, #5]
10003500:	428c      	cmp	r4, r1
10003502:	d001      	beq.n	10003508 <pinctrl_lookup_state+0x22>
10003504:	3308      	adds	r3, #8
10003506:	e7f0      	b.n	100034ea <pinctrl_lookup_state+0x4>
10003508:	2000      	movs	r0, #0
1000350a:	e7f7      	b.n	100034fc <pinctrl_lookup_state+0x16>

1000350c <pinctrl_clock_init>:
1000350c:	f04f 43a0 	mov.w	r3, #1342177280	; 0x50000000
10003510:	f44f 5200 	mov.w	r2, #8192	; 0x2000
10003514:	2000      	movs	r0, #0
10003516:	f8c3 2220 	str.w	r2, [r3, #544]	; 0x220
1000351a:	4770      	bx	lr

1000351c <pinctrl_configure_pins>:
1000351c:	b530      	push	{r4, r5, lr}
1000351e:	f64f 35ff 	movw	r5, #64511	; 0xfbff
10003522:	eb00 0181 	add.w	r1, r0, r1, lsl #2
10003526:	4288      	cmp	r0, r1
10003528:	d101      	bne.n	1000352e <pinctrl_configure_pins+0x12>
1000352a:	2000      	movs	r0, #0
1000352c:	bd30      	pop	{r4, r5, pc}
1000352e:	f850 3b04 	ldr.w	r3, [r0], #4
10003532:	f3c3 4481 	ubfx	r4, r3, #18, #2
10003536:	2c01      	cmp	r4, #1
10003538:	ea4f 5213 	mov.w	r2, r3, lsr #20
1000353c:	d00b      	beq.n	10003556 <pinctrl_configure_pins+0x3a>
1000353e:	2c02      	cmp	r4, #2
10003540:	d00b      	beq.n	1000355a <pinctrl_configure_pins+0x3e>
10003542:	b90c      	cbnz	r4, 10003548 <pinctrl_configure_pins+0x2c>
10003544:	f3c3 0309 	ubfx	r3, r3, #0, #10
10003548:	0092      	lsls	r2, r2, #2
1000354a:	f102 42a0 	add.w	r2, r2, #1342177280	; 0x50000000
1000354e:	f502 5280 	add.w	r2, r2, #4096	; 0x1000
10003552:	6013      	str	r3, [r2, #0]
10003554:	e7e7      	b.n	10003526 <pinctrl_configure_pins+0xa>
10003556:	402b      	ands	r3, r5
10003558:	e7f6      	b.n	10003548 <pinctrl_configure_pins+0x2c>
1000355a:	f3c3 030a 	ubfx	r3, r3, #0, #11
1000355e:	e7f3      	b.n	10003548 <pinctrl_configure_pins+0x2c>

10003560 <USART_GetStatusFlags>:
10003560:	f8d0 3e04 	ldr.w	r3, [r0, #3588]	; 0xe04
10003564:	6882      	ldr	r2, [r0, #8]
10003566:	6881      	ldr	r1, [r0, #8]
10003568:	f423 007f 	bic.w	r0, r3, #16711680	; 0xff0000
1000356c:	f021 437f 	bic.w	r3, r1, #4278190080	; 0xff000000
10003570:	f023 03ff 	bic.w	r3, r3, #255	; 0xff
10003574:	f420 407f 	bic.w	r0, r0, #65280	; 0xff00
10003578:	4318      	orrs	r0, r3
1000357a:	0413      	lsls	r3, r2, #16
1000357c:	f403 037f 	and.w	r3, r3, #16711680	; 0xff0000
10003580:	4318      	orrs	r0, r3
10003582:	4770      	bx	lr

10003584 <mcux_flexcomm_poll_in>:
10003584:	b538      	push	{r3, r4, r5, lr}
10003586:	6843      	ldr	r3, [r0, #4]
10003588:	460c      	mov	r4, r1
1000358a:	681d      	ldr	r5, [r3, #0]
1000358c:	4628      	mov	r0, r5
1000358e:	f7ff ffe7 	bl	10003560 <USART_GetStatusFlags>
10003592:	0643      	lsls	r3, r0, #25
10003594:	bf43      	ittte	mi
10003596:	f8d5 3e30 	ldrmi.w	r3, [r5, #3632]	; 0xe30
1000359a:	2000      	movmi	r0, #0
1000359c:	7023      	strbmi	r3, [r4, #0]
1000359e:	f04f 30ff 	movpl.w	r0, #4294967295	; 0xffffffff
100035a2:	bd38      	pop	{r3, r4, r5, pc}

100035a4 <mcux_flexcomm_poll_out>:
100035a4:	b570      	push	{r4, r5, r6, lr}
100035a6:	460c      	mov	r4, r1
100035a8:	6846      	ldr	r6, [r0, #4]
100035aa:	6835      	ldr	r5, [r6, #0]
100035ac:	4628      	mov	r0, r5
100035ae:	f7ff ffd7 	bl	10003560 <USART_GetStatusFlags>
100035b2:	06c3      	lsls	r3, r0, #27
100035b4:	d5f9      	bpl.n	100035aa <mcux_flexcomm_poll_out+0x6>
100035b6:	f8c5 4e20 	str.w	r4, [r5, #3616]	; 0xe20
100035ba:	bd70      	pop	{r4, r5, r6, pc}

100035bc <mcux_flexcomm_err_check>:
100035bc:	b510      	push	{r4, lr}
100035be:	6843      	ldr	r3, [r0, #4]
100035c0:	681c      	ldr	r4, [r3, #0]
100035c2:	4620      	mov	r0, r4
100035c4:	f7ff ffcc 	bl	10003560 <USART_GetStatusFlags>
100035c8:	4603      	mov	r3, r0
100035ca:	f3c0 0040 	ubfx	r0, r0, #1, #1
100035ce:	045a      	lsls	r2, r3, #17
100035d0:	bf48      	it	mi
100035d2:	f040 0002 	orrmi.w	r0, r0, #2
100035d6:	049b      	lsls	r3, r3, #18
100035d8:	f44f 43c0 	mov.w	r3, #24576	; 0x6000
100035dc:	60a3      	str	r3, [r4, #8]
100035de:	f04f 0302 	mov.w	r3, #2
100035e2:	f8c4 3e04 	str.w	r3, [r4, #3588]	; 0xe04
100035e6:	bf48      	it	mi
100035e8:	f040 0004 	orrmi.w	r0, r0, #4
100035ec:	bd10      	pop	{r4, pc}

100035ee <mcux_flexcomm_fifo_fill>:
100035ee:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
100035f2:	460e      	mov	r6, r1
100035f4:	4617      	mov	r7, r2
100035f6:	2500      	movs	r5, #0
100035f8:	f8d0 9004 	ldr.w	r9, [r0, #4]
100035fc:	b2ec      	uxtb	r4, r5
100035fe:	42a7      	cmp	r7, r4
10003600:	dd07      	ble.n	10003612 <mcux_flexcomm_fifo_fill+0x24>
10003602:	f8d9 8000 	ldr.w	r8, [r9]
10003606:	3501      	adds	r5, #1
10003608:	4640      	mov	r0, r8
1000360a:	f7ff ffa9 	bl	10003560 <USART_GetStatusFlags>
1000360e:	0683      	lsls	r3, r0, #26
10003610:	d402      	bmi.n	10003618 <mcux_flexcomm_fifo_fill+0x2a>
10003612:	4620      	mov	r0, r4
10003614:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
10003618:	5d33      	ldrb	r3, [r6, r4]
1000361a:	f8c8 3e20 	str.w	r3, [r8, #3616]	; 0xe20
1000361e:	e7ed      	b.n	100035fc <mcux_flexcomm_fifo_fill+0xe>

10003620 <mcux_flexcomm_fifo_read>:
10003620:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
10003624:	460e      	mov	r6, r1
10003626:	4617      	mov	r7, r2
10003628:	2500      	movs	r5, #0
1000362a:	f8d0 9004 	ldr.w	r9, [r0, #4]
1000362e:	b2ec      	uxtb	r4, r5
10003630:	42a7      	cmp	r7, r4
10003632:	dd07      	ble.n	10003644 <mcux_flexcomm_fifo_read+0x24>
10003634:	f8d9 8000 	ldr.w	r8, [r9]
10003638:	3501      	adds	r5, #1
1000363a:	4640      	mov	r0, r8
1000363c:	f7ff ff90 	bl	10003560 <USART_GetStatusFlags>
10003640:	0643      	lsls	r3, r0, #25
10003642:	d402      	bmi.n	1000364a <mcux_flexcomm_fifo_read+0x2a>
10003644:	4620      	mov	r0, r4
10003646:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
1000364a:	f8d8 3e30 	ldr.w	r3, [r8, #3632]	; 0xe30
1000364e:	5533      	strb	r3, [r6, r4]
10003650:	e7ed      	b.n	1000362e <mcux_flexcomm_fifo_read+0xe>

10003652 <mcux_flexcomm_irq_tx_complete>:
10003652:	6843      	ldr	r3, [r0, #4]
10003654:	681b      	ldr	r3, [r3, #0]
10003656:	6898      	ldr	r0, [r3, #8]
10003658:	f3c0 00c0 	ubfx	r0, r0, #3, #1
1000365c:	4770      	bx	lr

1000365e <mcux_flexcomm_irq_tx_ready>:
1000365e:	b510      	push	{r4, lr}
10003660:	6843      	ldr	r3, [r0, #4]
10003662:	681c      	ldr	r4, [r3, #0]
10003664:	4620      	mov	r0, r4
10003666:	f7ff ff7b 	bl	10003560 <USART_GetStatusFlags>
1000366a:	4602      	mov	r2, r0
1000366c:	68e3      	ldr	r3, [r4, #12]
1000366e:	68e3      	ldr	r3, [r4, #12]
10003670:	f8d4 0e10 	ldr.w	r0, [r4, #3600]	; 0xe10
10003674:	f010 0004 	ands.w	r0, r0, #4
10003678:	bf18      	it	ne
1000367a:	f3c2 1000 	ubfxne	r0, r2, #4, #1
1000367e:	bd10      	pop	{r4, pc}

10003680 <mcux_flexcomm_irq_rx_disable>:
10003680:	2200      	movs	r2, #0
10003682:	6843      	ldr	r3, [r0, #4]
10003684:	681b      	ldr	r3, [r3, #0]
10003686:	611a      	str	r2, [r3, #16]
10003688:	2208      	movs	r2, #8
1000368a:	f8c3 2e14 	str.w	r2, [r3, #3604]	; 0xe14
1000368e:	4770      	bx	lr

10003690 <mcux_flexcomm_irq_rx_full>:
10003690:	b508      	push	{r3, lr}
10003692:	6843      	ldr	r3, [r0, #4]
10003694:	6818      	ldr	r0, [r3, #0]
10003696:	f7ff ff63 	bl	10003560 <USART_GetStatusFlags>
1000369a:	f3c0 1080 	ubfx	r0, r0, #6, #1
1000369e:	bd08      	pop	{r3, pc}

100036a0 <mcux_flexcomm_irq_err_enable>:
100036a0:	f44f 4260 	mov.w	r2, #57344	; 0xe000
100036a4:	6843      	ldr	r3, [r0, #4]
100036a6:	681b      	ldr	r3, [r3, #0]
100036a8:	60da      	str	r2, [r3, #12]
100036aa:	2200      	movs	r2, #0
100036ac:	f8c3 2e10 	str.w	r2, [r3, #3600]	; 0xe10
100036b0:	4770      	bx	lr

100036b2 <mcux_flexcomm_irq_update>:
100036b2:	2001      	movs	r0, #1
100036b4:	4770      	bx	lr

100036b6 <mcux_flexcomm_irq_callback_set>:
100036b6:	6903      	ldr	r3, [r0, #16]
100036b8:	e9c3 1200 	strd	r1, r2, [r3]
100036bc:	4770      	bx	lr

100036be <mcux_flexcomm_uart_config_get>:
100036be:	460b      	mov	r3, r1
100036c0:	6902      	ldr	r2, [r0, #16]
100036c2:	e9d2 0102 	ldrd	r0, r1, [r2, #8]
100036c6:	e883 0003 	stmia.w	r3, {r0, r1}
100036ca:	2000      	movs	r0, #0
100036cc:	4770      	bx	lr

100036ce <mcux_flexcomm_isr>:
100036ce:	6902      	ldr	r2, [r0, #16]
100036d0:	6813      	ldr	r3, [r2, #0]
100036d2:	b10b      	cbz	r3, 100036d8 <mcux_flexcomm_isr+0xa>
100036d4:	6851      	ldr	r1, [r2, #4]
100036d6:	4718      	bx	r3
100036d8:	4770      	bx	lr

100036da <mcux_flexcomm_irq_config_func_0>:
100036da:	2200      	movs	r2, #0
100036dc:	b508      	push	{r3, lr}
100036de:	200e      	movs	r0, #14
100036e0:	4611      	mov	r1, r2
100036e2:	f7fd f991 	bl	10000a08 <z_arm_irq_priority_set>
100036e6:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
100036ea:	200e      	movs	r0, #14
100036ec:	f7fd b97e 	b.w	100009ec <arch_irq_enable>

100036f0 <mcux_flexcomm_irq_err_disable>:
100036f0:	f44f 4260 	mov.w	r2, #57344	; 0xe000
100036f4:	6843      	ldr	r3, [r0, #4]
100036f6:	681b      	ldr	r3, [r3, #0]
100036f8:	611a      	str	r2, [r3, #16]
100036fa:	2200      	movs	r2, #0
100036fc:	f8c3 2e14 	str.w	r2, [r3, #3604]	; 0xe14
10003700:	4770      	bx	lr

10003702 <mcux_flexcomm_irq_tx_enable>:
10003702:	2200      	movs	r2, #0
10003704:	6843      	ldr	r3, [r0, #4]
10003706:	681b      	ldr	r3, [r3, #0]
10003708:	60da      	str	r2, [r3, #12]
1000370a:	2204      	movs	r2, #4
1000370c:	f8c3 2e10 	str.w	r2, [r3, #3600]	; 0xe10
10003710:	4770      	bx	lr

10003712 <mcux_flexcomm_irq_tx_disable>:
10003712:	2200      	movs	r2, #0
10003714:	6843      	ldr	r3, [r0, #4]
10003716:	681b      	ldr	r3, [r3, #0]
10003718:	611a      	str	r2, [r3, #16]
1000371a:	2204      	movs	r2, #4
1000371c:	f8c3 2e14 	str.w	r2, [r3, #3604]	; 0xe14
10003720:	4770      	bx	lr

10003722 <mcux_flexcomm_irq_rx_enable>:
10003722:	2200      	movs	r2, #0
10003724:	6843      	ldr	r3, [r0, #4]
10003726:	681b      	ldr	r3, [r3, #0]
10003728:	60da      	str	r2, [r3, #12]
1000372a:	2208      	movs	r2, #8
1000372c:	f8c3 2e10 	str.w	r2, [r3, #3600]	; 0xe10
10003730:	4770      	bx	lr

10003732 <mcux_flexcomm_irq_is_pending>:
10003732:	b510      	push	{r4, lr}
10003734:	4604      	mov	r4, r0
10003736:	f7ff ff92 	bl	1000365e <mcux_flexcomm_irq_tx_ready>
1000373a:	b970      	cbnz	r0, 1000375a <mcux_flexcomm_irq_is_pending+0x28>
1000373c:	6863      	ldr	r3, [r4, #4]
1000373e:	681b      	ldr	r3, [r3, #0]
10003740:	68da      	ldr	r2, [r3, #12]
10003742:	68da      	ldr	r2, [r3, #12]
10003744:	f8d3 3e10 	ldr.w	r3, [r3, #3600]	; 0xe10
10003748:	071b      	lsls	r3, r3, #28
1000374a:	d505      	bpl.n	10003758 <mcux_flexcomm_irq_is_pending+0x26>
1000374c:	4620      	mov	r0, r4
1000374e:	f7ff ff9f 	bl	10003690 <mcux_flexcomm_irq_rx_full>
10003752:	3800      	subs	r0, #0
10003754:	bf18      	it	ne
10003756:	2001      	movne	r0, #1
10003758:	bd10      	pop	{r4, pc}
1000375a:	2001      	movs	r0, #1
1000375c:	e7fc      	b.n	10003758 <mcux_flexcomm_irq_is_pending+0x26>

1000375e <mcux_flexcomm_init>:
1000375e:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
10003762:	6845      	ldr	r5, [r0, #4]
10003764:	b086      	sub	sp, #24
10003766:	f8d0 8010 	ldr.w	r8, [r0, #16]
1000376a:	4607      	mov	r7, r0
1000376c:	2100      	movs	r1, #0
1000376e:	69a8      	ldr	r0, [r5, #24]
10003770:	aa01      	add	r2, sp, #4
10003772:	f7ff feb8 	bl	100034e6 <pinctrl_lookup_state>
10003776:	1e04      	subs	r4, r0, #0
10003778:	db13      	blt.n	100037a2 <mcux_flexcomm_init+0x44>
1000377a:	9b01      	ldr	r3, [sp, #4]
1000377c:	2200      	movs	r2, #0
1000377e:	7919      	ldrb	r1, [r3, #4]
10003780:	6818      	ldr	r0, [r3, #0]
10003782:	f7ff fecb 	bl	1000351c <pinctrl_configure_pins>
10003786:	4604      	mov	r4, r0
10003788:	b958      	cbnz	r0, 100037a2 <mcux_flexcomm_init+0x44>
1000378a:	6868      	ldr	r0, [r5, #4]
1000378c:	f000 f9d3 	bl	10003b36 <z_impl_device_is_ready>
10003790:	2800      	cmp	r0, #0
10003792:	d037      	beq.n	10003804 <mcux_flexcomm_init+0xa6>
10003794:	e9d5 0101 	ldrd	r0, r1, [r5, #4]
10003798:	6883      	ldr	r3, [r0, #8]
1000379a:	68db      	ldr	r3, [r3, #12]
1000379c:	b92b      	cbnz	r3, 100037aa <mcux_flexcomm_init+0x4c>
1000379e:	f06f 0415 	mvn.w	r4, #21
100037a2:	4620      	mov	r0, r4
100037a4:	b006      	add	sp, #24
100037a6:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
100037aa:	466a      	mov	r2, sp
100037ac:	4798      	blx	r3
100037ae:	4604      	mov	r4, r0
100037b0:	2800      	cmp	r0, #0
100037b2:	d1f4      	bne.n	1000379e <mcux_flexcomm_init+0x40>
100037b4:	7c2e      	ldrb	r6, [r5, #16]
100037b6:	2e01      	cmp	r6, #1
100037b8:	d022      	beq.n	10003800 <mcux_flexcomm_init+0xa2>
100037ba:	1eb3      	subs	r3, r6, #2
100037bc:	425e      	negs	r6, r3
100037be:	415e      	adcs	r6, r3
100037c0:	0076      	lsls	r6, r6, #1
100037c2:	a801      	add	r0, sp, #4
100037c4:	f000 f8a3 	bl	1000390e <USART_GetDefaultConfig>
100037c8:	f240 1301 	movw	r3, #257	; 0x101
100037cc:	f88d 6008 	strb.w	r6, [sp, #8]
100037d0:	f8ad 300c 	strh.w	r3, [sp, #12]
100037d4:	68eb      	ldr	r3, [r5, #12]
100037d6:	9a00      	ldr	r2, [sp, #0]
100037d8:	9301      	str	r3, [sp, #4]
100037da:	f8c8 3008 	str.w	r3, [r8, #8]
100037de:	7c2b      	ldrb	r3, [r5, #16]
100037e0:	a901      	add	r1, sp, #4
100037e2:	f888 300c 	strb.w	r3, [r8, #12]
100037e6:	2301      	movs	r3, #1
100037e8:	f888 300d 	strb.w	r3, [r8, #13]
100037ec:	2303      	movs	r3, #3
100037ee:	f8a8 300e 	strh.w	r3, [r8, #14]
100037f2:	6828      	ldr	r0, [r5, #0]
100037f4:	f000 f8f3 	bl	100039de <USART_Init>
100037f8:	4638      	mov	r0, r7
100037fa:	696b      	ldr	r3, [r5, #20]
100037fc:	4798      	blx	r3
100037fe:	e7d0      	b.n	100037a2 <mcux_flexcomm_init+0x44>
10003800:	2603      	movs	r6, #3
10003802:	e7de      	b.n	100037c2 <mcux_flexcomm_init+0x64>
10003804:	f06f 0412 	mvn.w	r4, #18
10003808:	e7cb      	b.n	100037a2 <mcux_flexcomm_init+0x44>

1000380a <CLOCK_SetClkDiv>:
1000380a:	0083      	lsls	r3, r0, #2
1000380c:	3808      	subs	r0, #8
1000380e:	2807      	cmp	r0, #7
10003810:	f103 43a0 	add.w	r3, r3, #1342177280	; 0x50000000
10003814:	d806      	bhi.n	10003824 <CLOCK_SetClkDiv+0x1a>
10003816:	0209      	lsls	r1, r1, #8
10003818:	b289      	uxth	r1, r1
1000381a:	f041 01ff 	orr.w	r1, r1, #255	; 0xff
1000381e:	f8c3 1300 	str.w	r1, [r3, #768]	; 0x300
10003822:	4770      	bx	lr
10003824:	b11a      	cbz	r2, 1000382e <CLOCK_SetClkDiv+0x24>
10003826:	f04f 5200 	mov.w	r2, #536870912	; 0x20000000
1000382a:	f8c3 2300 	str.w	r2, [r3, #768]	; 0x300
1000382e:	b921      	cbnz	r1, 1000383a <CLOCK_SetClkDiv+0x30>
10003830:	f04f 4280 	mov.w	r2, #1073741824	; 0x40000000
10003834:	f8c3 2300 	str.w	r2, [r3, #768]	; 0x300
10003838:	4770      	bx	lr
1000383a:	3901      	subs	r1, #1
1000383c:	e7ef      	b.n	1000381e <CLOCK_SetClkDiv+0x14>

1000383e <CLOCK_GetFlexCommClkFreq>:
1000383e:	b510      	push	{r4, lr}
10003840:	4604      	mov	r4, r0
10003842:	f7fe f8eb 	bl	10001a1c <CLOCK_GetFlexCommInputClock>
10003846:	00a3      	lsls	r3, r4, #2
10003848:	f103 43a0 	add.w	r3, r3, #1342177280	; 0x50000000
1000384c:	f8d3 2320 	ldr.w	r2, [r3, #800]	; 0x320
10003850:	f8d3 4320 	ldr.w	r4, [r3, #800]	; 0x320
10003854:	f3c2 2207 	ubfx	r2, r2, #8, #8
10003858:	b2e4      	uxtb	r4, r4
1000385a:	3401      	adds	r4, #1
1000385c:	2300      	movs	r3, #0
1000385e:	fba0 0104 	umull	r0, r1, r0, r4
10003862:	4422      	add	r2, r4
10003864:	f7fc fc64 	bl	10000130 <__aeabi_uldivmod>
10003868:	bd10      	pop	{r4, pc}

1000386a <RESET_SetPeripheralReset>:
1000386a:	2201      	movs	r2, #1
1000386c:	b283      	uxth	r3, r0
1000386e:	409a      	lsls	r2, r3
10003870:	0c03      	lsrs	r3, r0, #16
10003872:	009b      	lsls	r3, r3, #2
10003874:	f103 43a0 	add.w	r3, r3, #1342177280	; 0x50000000
10003878:	f8c3 2120 	str.w	r2, [r3, #288]	; 0x120
1000387c:	f8d3 1100 	ldr.w	r1, [r3, #256]	; 0x100
10003880:	4211      	tst	r1, r2
10003882:	d0fb      	beq.n	1000387c <RESET_SetPeripheralReset+0x12>
10003884:	4770      	bx	lr

10003886 <RESET_ClearPeripheralReset>:
10003886:	2201      	movs	r2, #1
10003888:	b283      	uxth	r3, r0
1000388a:	409a      	lsls	r2, r3
1000388c:	0c03      	lsrs	r3, r0, #16
1000388e:	009b      	lsls	r3, r3, #2
10003890:	f103 43a0 	add.w	r3, r3, #1342177280	; 0x50000000
10003894:	f8c3 2140 	str.w	r2, [r3, #320]	; 0x140
10003898:	f8d3 1100 	ldr.w	r1, [r3, #256]	; 0x100
1000389c:	ea32 0101 	bics.w	r1, r2, r1
100038a0:	d0fa      	beq.n	10003898 <RESET_ClearPeripheralReset+0x12>
100038a2:	4770      	bx	lr

100038a4 <RESET_PeripheralReset>:
100038a4:	b508      	push	{r3, lr}
100038a6:	f7ff ffe0 	bl	1000386a <RESET_SetPeripheralReset>
100038aa:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
100038ae:	f7ff bfea 	b.w	10003886 <RESET_ClearPeripheralReset>

100038b2 <SystemInitHook>:
100038b2:	4770      	bx	lr

100038b4 <PINT_PinInterruptClrStatus>:
100038b4:	2301      	movs	r3, #1
100038b6:	6802      	ldr	r2, [r0, #0]
100038b8:	fa03 f101 	lsl.w	r1, r3, r1
100038bc:	420a      	tst	r2, r1
100038be:	6a43      	ldr	r3, [r0, #36]	; 0x24
100038c0:	d102      	bne.n	100038c8 <PINT_PinInterruptClrStatus+0x14>
100038c2:	4219      	tst	r1, r3
100038c4:	bf18      	it	ne
100038c6:	6241      	strne	r1, [r0, #36]	; 0x24
100038c8:	4770      	bx	lr

100038ca <INPUTMUX_AttachSignal>:
100038ca:	f3c2 0313 	ubfx	r3, r2, #0, #20
100038ce:	eb00 0081 	add.w	r0, r0, r1, lsl #2
100038d2:	0d12      	lsrs	r2, r2, #20
100038d4:	5083      	str	r3, [r0, r2]
100038d6:	4770      	bx	lr

100038d8 <INPUTMUX_Deinit>:
100038d8:	f04f 43a0 	mov.w	r3, #1342177280	; 0x50000000
100038dc:	f44f 6200 	mov.w	r2, #2048	; 0x800
100038e0:	f8c3 2240 	str.w	r2, [r3, #576]	; 0x240
100038e4:	4770      	bx	lr

100038e6 <USART_Deinit>:
100038e6:	6803      	ldr	r3, [r0, #0]
100038e8:	07da      	lsls	r2, r3, #31
100038ea:	d502      	bpl.n	100038f2 <USART_Deinit+0xc>
100038ec:	6883      	ldr	r3, [r0, #8]
100038ee:	071b      	lsls	r3, r3, #28
100038f0:	d5fc      	bpl.n	100038ec <USART_Deinit+0x6>
100038f2:	230f      	movs	r3, #15
100038f4:	f8c0 3e14 	str.w	r3, [r0, #3604]	; 0xe14
100038f8:	f8d0 3e00 	ldr.w	r3, [r0, #3584]	; 0xe00
100038fc:	f423 5340 	bic.w	r3, r3, #12288	; 0x3000
10003900:	f8c0 3e00 	str.w	r3, [r0, #3584]	; 0xe00
10003904:	6803      	ldr	r3, [r0, #0]
10003906:	f023 0301 	bic.w	r3, r3, #1
1000390a:	6003      	str	r3, [r0, #0]
1000390c:	4770      	bx	lr

1000390e <USART_GetDefaultConfig>:
1000390e:	b510      	push	{r4, lr}
10003910:	2210      	movs	r2, #16
10003912:	4604      	mov	r4, r0
10003914:	2100      	movs	r1, #0
10003916:	3004      	adds	r0, #4
10003918:	f000 f9f5 	bl	10003d06 <memset>
1000391c:	f44f 33e1 	mov.w	r3, #115200	; 0x1c200
10003920:	6023      	str	r3, [r4, #0]
10003922:	2301      	movs	r3, #1
10003924:	71a3      	strb	r3, [r4, #6]
10003926:	bd10      	pop	{r4, pc}

10003928 <USART_SetBaudRate>:
10003928:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
1000392c:	2800      	cmp	r0, #0
1000392e:	d051      	beq.n	100039d4 <USART_SetBaudRate+0xac>
10003930:	2900      	cmp	r1, #0
10003932:	d04f      	beq.n	100039d4 <USART_SetBaudRate+0xac>
10003934:	2a00      	cmp	r2, #0
10003936:	d04d      	beq.n	100039d4 <USART_SetBaudRate+0xac>
10003938:	6803      	ldr	r3, [r0, #0]
1000393a:	051c      	lsls	r4, r3, #20
1000393c:	d509      	bpl.n	10003952 <USART_SetBaudRate+0x2a>
1000393e:	6803      	ldr	r3, [r0, #0]
10003940:	045b      	lsls	r3, r3, #17
10003942:	d503      	bpl.n	1000394c <USART_SetBaudRate+0x24>
10003944:	fbb2 f2f1 	udiv	r2, r2, r1
10003948:	3a01      	subs	r2, #1
1000394a:	6202      	str	r2, [r0, #32]
1000394c:	2000      	movs	r0, #0
1000394e:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
10003952:	2464      	movs	r4, #100	; 0x64
10003954:	250f      	movs	r5, #15
10003956:	f04f 37ff 	mov.w	r7, #4294967295	; 0xffffffff
1000395a:	f04f 090a 	mov.w	r9, #10
1000395e:	fbb1 f4f4 	udiv	r4, r1, r4
10003962:	46ac      	mov	ip, r5
10003964:	46b8      	mov	r8, r7
10003966:	fb09 fa02 	mul.w	sl, r9, r2
1000396a:	eb04 0444 	add.w	r4, r4, r4, lsl #1
1000396e:	ea4f 1e01 	mov.w	lr, r1, lsl #4
10003972:	fbba f6fe 	udiv	r6, sl, lr
10003976:	3e05      	subs	r6, #5
10003978:	f5b6 2f20 	cmp.w	r6, #655360	; 0xa0000
1000397c:	d20f      	bcs.n	1000399e <USART_SetBaudRate+0x76>
1000397e:	fbb6 f6f9 	udiv	r6, r6, r9
10003982:	1c73      	adds	r3, r6, #1
10003984:	fb05 3303 	mla	r3, r5, r3, r3
10003988:	fbb2 f3f3 	udiv	r3, r2, r3
1000398c:	4299      	cmp	r1, r3
1000398e:	bf34      	ite	cc
10003990:	1a5b      	subcc	r3, r3, r1
10003992:	1acb      	subcs	r3, r1, r3
10003994:	4598      	cmp	r8, r3
10003996:	bf82      	ittt	hi
10003998:	4637      	movhi	r7, r6
1000399a:	46ac      	movhi	ip, r5
1000399c:	4698      	movhi	r8, r3
1000399e:	3d01      	subs	r5, #1
100039a0:	2d03      	cmp	r5, #3
100039a2:	ebae 0e01 	sub.w	lr, lr, r1
100039a6:	d003      	beq.n	100039b0 <USART_SetBaudRate+0x88>
100039a8:	2d08      	cmp	r5, #8
100039aa:	d8e2      	bhi.n	10003972 <USART_SetBaudRate+0x4a>
100039ac:	4544      	cmp	r4, r8
100039ae:	d3e0      	bcc.n	10003972 <USART_SetBaudRate+0x4a>
100039b0:	1c7b      	adds	r3, r7, #1
100039b2:	fb0c 3303 	mla	r3, ip, r3, r3
100039b6:	fbb2 f2f3 	udiv	r2, r2, r3
100039ba:	4291      	cmp	r1, r2
100039bc:	bf34      	ite	cc
100039be:	1a51      	subcc	r1, r2, r1
100039c0:	1a89      	subcs	r1, r1, r2
100039c2:	428c      	cmp	r4, r1
100039c4:	d308      	bcc.n	100039d8 <USART_SetBaudRate+0xb0>
100039c6:	f5b7 3f80 	cmp.w	r7, #65536	; 0x10000
100039ca:	d205      	bcs.n	100039d8 <USART_SetBaudRate+0xb0>
100039cc:	f8c0 c028 	str.w	ip, [r0, #40]	; 0x28
100039d0:	6207      	str	r7, [r0, #32]
100039d2:	e7bb      	b.n	1000394c <USART_SetBaudRate+0x24>
100039d4:	2004      	movs	r0, #4
100039d6:	e7ba      	b.n	1000394e <USART_SetBaudRate+0x26>
100039d8:	f241 6051 	movw	r0, #5713	; 0x1651
100039dc:	e7b7      	b.n	1000394e <USART_SetBaudRate+0x26>

100039de <USART_Init>:
100039de:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
100039e0:	460d      	mov	r5, r1
100039e2:	4617      	mov	r7, r2
100039e4:	4604      	mov	r4, r0
100039e6:	2800      	cmp	r0, #0
100039e8:	f000 8090 	beq.w	10003b0c <USART_Init+0x12e>
100039ec:	2900      	cmp	r1, #0
100039ee:	f000 808d 	beq.w	10003b0c <USART_Init+0x12e>
100039f2:	2a00      	cmp	r2, #0
100039f4:	f000 808a 	beq.w	10003b0c <USART_Init+0x12e>
100039f8:	2101      	movs	r1, #1
100039fa:	f7fe fae1 	bl	10001fc0 <FLEXCOMM_Init>
100039fe:	4606      	mov	r6, r0
10003a00:	2800      	cmp	r0, #0
10003a02:	d174      	bne.n	10003aee <USART_Init+0x110>
10003a04:	7a6b      	ldrb	r3, [r5, #9]
10003a06:	b1d3      	cbz	r3, 10003a3e <USART_Init+0x60>
10003a08:	f8d4 3e00 	ldr.w	r3, [r4, #3584]	; 0xe00
10003a0c:	f043 1301 	orr.w	r3, r3, #65537	; 0x10001
10003a10:	f8c4 3e00 	str.w	r3, [r4, #3584]	; 0xe00
10003a14:	f8d4 3e08 	ldr.w	r3, [r4, #3592]	; 0xe08
10003a18:	f423 6370 	bic.w	r3, r3, #3840	; 0xf00
10003a1c:	f8c4 3e08 	str.w	r3, [r4, #3592]	; 0xe08
10003a20:	7b6b      	ldrb	r3, [r5, #13]
10003a22:	f8d4 2e08 	ldr.w	r2, [r4, #3592]	; 0xe08
10003a26:	021b      	lsls	r3, r3, #8
10003a28:	f403 6370 	and.w	r3, r3, #3840	; 0xf00
10003a2c:	4313      	orrs	r3, r2
10003a2e:	f8c4 3e08 	str.w	r3, [r4, #3592]	; 0xe08
10003a32:	f8d4 3e08 	ldr.w	r3, [r4, #3592]	; 0xe08
10003a36:	f043 0301 	orr.w	r3, r3, #1
10003a3a:	f8c4 3e08 	str.w	r3, [r4, #3592]	; 0xe08
10003a3e:	7a2b      	ldrb	r3, [r5, #8]
10003a40:	b1d3      	cbz	r3, 10003a78 <USART_Init+0x9a>
10003a42:	f8d4 3e00 	ldr.w	r3, [r4, #3584]	; 0xe00
10003a46:	f043 1302 	orr.w	r3, r3, #131074	; 0x20002
10003a4a:	f8c4 3e00 	str.w	r3, [r4, #3584]	; 0xe00
10003a4e:	f8d4 3e08 	ldr.w	r3, [r4, #3592]	; 0xe08
10003a52:	f423 2370 	bic.w	r3, r3, #983040	; 0xf0000
10003a56:	f8c4 3e08 	str.w	r3, [r4, #3592]	; 0xe08
10003a5a:	7bab      	ldrb	r3, [r5, #14]
10003a5c:	f8d4 2e08 	ldr.w	r2, [r4, #3592]	; 0xe08
10003a60:	041b      	lsls	r3, r3, #16
10003a62:	f403 2370 	and.w	r3, r3, #983040	; 0xf0000
10003a66:	4313      	orrs	r3, r2
10003a68:	f8c4 3e08 	str.w	r3, [r4, #3592]	; 0xe08
10003a6c:	f8d4 3e08 	ldr.w	r3, [r4, #3592]	; 0xe08
10003a70:	f043 0302 	orr.w	r3, r3, #2
10003a74:	f8c4 3e08 	str.w	r3, [r4, #3592]	; 0xe08
10003a78:	7aeb      	ldrb	r3, [r5, #11]
10003a7a:	7bea      	ldrb	r2, [r5, #15]
10003a7c:	79e9      	ldrb	r1, [r5, #7]
10003a7e:	01db      	lsls	r3, r3, #7
10003a80:	ea43 33c1 	orr.w	r3, r3, r1, lsl #15
10003a84:	0291      	lsls	r1, r2, #10
10003a86:	f401 6100 	and.w	r1, r1, #2048	; 0x800
10003a8a:	430b      	orrs	r3, r1
10003a8c:	7b29      	ldrb	r1, [r5, #12]
10003a8e:	0392      	lsls	r2, r2, #14
10003a90:	ea43 2341 	orr.w	r3, r3, r1, lsl #9
10003a94:	7929      	ldrb	r1, [r5, #4]
10003a96:	f402 4280 	and.w	r2, r2, #16384	; 0x4000
10003a9a:	0109      	lsls	r1, r1, #4
10003a9c:	f001 0130 	and.w	r1, r1, #48	; 0x30
10003aa0:	430b      	orrs	r3, r1
10003aa2:	7969      	ldrb	r1, [r5, #5]
10003aa4:	0189      	lsls	r1, r1, #6
10003aa6:	f001 0140 	and.w	r1, r1, #64	; 0x40
10003aaa:	430b      	orrs	r3, r1
10003aac:	79a9      	ldrb	r1, [r5, #6]
10003aae:	0089      	lsls	r1, r1, #2
10003ab0:	f001 010c 	and.w	r1, r1, #12
10003ab4:	430b      	orrs	r3, r1
10003ab6:	4313      	orrs	r3, r2
10003ab8:	7c2a      	ldrb	r2, [r5, #16]
10003aba:	0312      	lsls	r2, r2, #12
10003abc:	f402 5280 	and.w	r2, r2, #4096	; 0x1000
10003ac0:	4313      	orrs	r3, r2
10003ac2:	f043 0301 	orr.w	r3, r3, #1
10003ac6:	6023      	str	r3, [r4, #0]
10003ac8:	7aeb      	ldrb	r3, [r5, #11]
10003aca:	b193      	cbz	r3, 10003af2 <USART_Init+0x114>
10003acc:	f44f 5316 	mov.w	r3, #9600	; 0x2580
10003ad0:	682a      	ldr	r2, [r5, #0]
10003ad2:	fbb3 f3f2 	udiv	r3, r3, r2
10003ad6:	435a      	muls	r2, r3
10003ad8:	f5b2 5f16 	cmp.w	r2, #9600	; 0x2580
10003adc:	d118      	bne.n	10003b10 <USART_Init+0x132>
10003ade:	3b01      	subs	r3, #1
10003ae0:	6223      	str	r3, [r4, #32]
10003ae2:	7aab      	ldrb	r3, [r5, #10]
10003ae4:	b173      	cbz	r3, 10003b04 <USART_Init+0x126>
10003ae6:	6863      	ldr	r3, [r4, #4]
10003ae8:	f443 7380 	orr.w	r3, r3, #256	; 0x100
10003aec:	6063      	str	r3, [r4, #4]
10003aee:	4630      	mov	r0, r6
10003af0:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
10003af2:	463a      	mov	r2, r7
10003af4:	4620      	mov	r0, r4
10003af6:	6829      	ldr	r1, [r5, #0]
10003af8:	f7ff ff16 	bl	10003928 <USART_SetBaudRate>
10003afc:	2800      	cmp	r0, #0
10003afe:	d0f0      	beq.n	10003ae2 <USART_Init+0x104>
10003b00:	4606      	mov	r6, r0
10003b02:	e7f4      	b.n	10003aee <USART_Init+0x110>
10003b04:	6863      	ldr	r3, [r4, #4]
10003b06:	f423 7380 	bic.w	r3, r3, #256	; 0x100
10003b0a:	e7ef      	b.n	10003aec <USART_Init+0x10e>
10003b0c:	2604      	movs	r6, #4
10003b0e:	e7ee      	b.n	10003aee <USART_Init+0x110>
10003b10:	f241 6651 	movw	r6, #5713	; 0x1651
10003b14:	e7eb      	b.n	10003aee <USART_Init+0x110>

10003b16 <USART_Enable9bitMode>:
10003b16:	6803      	ldr	r3, [r0, #0]
10003b18:	b129      	cbz	r1, 10003b26 <USART_Enable9bitMode+0x10>
10003b1a:	f023 033c 	bic.w	r3, r3, #60	; 0x3c
10003b1e:	f043 0308 	orr.w	r3, r3, #8
10003b22:	6003      	str	r3, [r0, #0]
10003b24:	4770      	bx	lr
10003b26:	f023 030c 	bic.w	r3, r3, #12
10003b2a:	6003      	str	r3, [r0, #0]
10003b2c:	6803      	ldr	r3, [r0, #0]
10003b2e:	f043 0304 	orr.w	r3, r3, #4
10003b32:	e7f6      	b.n	10003b22 <USART_Enable9bitMode+0xc>

10003b34 <z_device_state_init>:
10003b34:	4770      	bx	lr

10003b36 <z_impl_device_is_ready>:
10003b36:	b140      	cbz	r0, 10003b4a <z_impl_device_is_ready+0x14>
10003b38:	68c3      	ldr	r3, [r0, #12]
10003b3a:	7858      	ldrb	r0, [r3, #1]
10003b3c:	f010 0001 	ands.w	r0, r0, #1
10003b40:	bf1e      	ittt	ne
10003b42:	7818      	ldrbne	r0, [r3, #0]
10003b44:	fab0 f080 	clzne	r0, r0
10003b48:	0940      	lsrne	r0, r0, #5
10003b4a:	4770      	bx	lr

10003b4c <arch_system_halt>:
10003b4c:	f3ef 8311 	mrs	r3, BASEPRI
10003b50:	2320      	movs	r3, #32
10003b52:	f383 8812 	msr	BASEPRI_MAX, r3
10003b56:	f3bf 8f6f 	isb	sy
10003b5a:	e7fe      	b.n	10003b5a <arch_system_halt+0xe>

10003b5c <k_sys_fatal_error_handler>:
10003b5c:	b508      	push	{r3, lr}
10003b5e:	f7ff fff5 	bl	10003b4c <arch_system_halt>

10003b62 <do_device_init>:
10003b62:	b510      	push	{r4, lr}
10003b64:	e9d0 3400 	ldrd	r3, r4, [r0]
10003b68:	b933      	cbnz	r3, 10003b78 <do_device_init+0x16>
10003b6a:	2000      	movs	r0, #0
10003b6c:	68e2      	ldr	r2, [r4, #12]
10003b6e:	7853      	ldrb	r3, [r2, #1]
10003b70:	f043 0301 	orr.w	r3, r3, #1
10003b74:	7053      	strb	r3, [r2, #1]
10003b76:	bd10      	pop	{r4, pc}
10003b78:	4620      	mov	r0, r4
10003b7a:	4798      	blx	r3
10003b7c:	2800      	cmp	r0, #0
10003b7e:	d0f4      	beq.n	10003b6a <do_device_init+0x8>
10003b80:	2800      	cmp	r0, #0
10003b82:	bfb8      	it	lt
10003b84:	4240      	neglt	r0, r0
10003b86:	28ff      	cmp	r0, #255	; 0xff
10003b88:	bfa8      	it	ge
10003b8a:	20ff      	movge	r0, #255	; 0xff
10003b8c:	68e3      	ldr	r3, [r4, #12]
10003b8e:	7018      	strb	r0, [r3, #0]
10003b90:	e7ec      	b.n	10003b6c <do_device_init+0xa>

10003b92 <z_early_memset>:
10003b92:	f000 b8b8 	b.w	10003d06 <memset>

10003b96 <z_early_memcpy>:
10003b96:	f000 b8a9 	b.w	10003cec <memcpy>

10003b9a <z_init_static>:
10003b9a:	4770      	bx	lr

10003b9c <idle>:
10003b9c:	2420      	movs	r4, #32
10003b9e:	b508      	push	{r3, lr}
10003ba0:	f3ef 8311 	mrs	r3, BASEPRI
10003ba4:	f384 8812 	msr	BASEPRI_MAX, r4
10003ba8:	f3bf 8f6f 	isb	sy
10003bac:	f7ff fb26 	bl	100031fc <arch_cpu_idle>
10003bb0:	e7f6      	b.n	10003ba0 <idle+0x4>

10003bb2 <z_impl_k_thread_start>:
10003bb2:	f7fe bd1b 	b.w	100025ec <z_sched_start>

10003bb6 <sys_dlist_remove>:
10003bb6:	e9d0 3200 	ldrd	r3, r2, [r0]
10003bba:	6013      	str	r3, [r2, #0]
10003bbc:	605a      	str	r2, [r3, #4]
10003bbe:	2300      	movs	r3, #0
10003bc0:	e9c0 3300 	strd	r3, r3, [r0]
10003bc4:	4770      	bx	lr

10003bc6 <unpend_thread_no_timeout>:
10003bc6:	b508      	push	{r3, lr}
10003bc8:	f7ff fff5 	bl	10003bb6 <sys_dlist_remove>
10003bcc:	7b43      	ldrb	r3, [r0, #13]
10003bce:	f023 0302 	bic.w	r3, r3, #2
10003bd2:	7343      	strb	r3, [r0, #13]
10003bd4:	2300      	movs	r3, #0
10003bd6:	6083      	str	r3, [r0, #8]
10003bd8:	bd08      	pop	{r3, pc}

10003bda <z_ready_thread>:
10003bda:	b510      	push	{r4, lr}
10003bdc:	f3ef 8411 	mrs	r4, BASEPRI
10003be0:	2320      	movs	r3, #32
10003be2:	f383 8812 	msr	BASEPRI_MAX, r3
10003be6:	f3bf 8f6f 	isb	sy
10003bea:	f7fe fbd7 	bl	1000239c <ready_thread>
10003bee:	f384 8811 	msr	BASEPRI, r4
10003bf2:	f3bf 8f6f 	isb	sy
10003bf6:	bd10      	pop	{r4, pc}

10003bf8 <z_impl_k_thread_suspend>:
10003bf8:	b510      	push	{r4, lr}
10003bfa:	4604      	mov	r4, r0
10003bfc:	3018      	adds	r0, #24
10003bfe:	f000 f85c 	bl	10003cba <z_abort_timeout>
10003c02:	f3ef 8111 	mrs	r1, BASEPRI
10003c06:	2320      	movs	r3, #32
10003c08:	f383 8812 	msr	BASEPRI_MAX, r3
10003c0c:	f3bf 8f6f 	isb	sy
10003c10:	7b62      	ldrb	r2, [r4, #13]
10003c12:	f012 0210 	ands.w	r2, r2, #16
10003c16:	d004      	beq.n	10003c22 <z_impl_k_thread_suspend+0x2a>
10003c18:	f381 8811 	msr	BASEPRI, r1
10003c1c:	f3bf 8f6f 	isb	sy
10003c20:	bd10      	pop	{r4, pc}
10003c22:	4620      	mov	r0, r4
10003c24:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
10003c28:	f7fe bbfe 	b.w	10002428 <z_thread_halt>

10003c2c <z_sched_wake_thread>:
10003c2c:	b538      	push	{r3, r4, r5, lr}
10003c2e:	4604      	mov	r4, r0
10003c30:	f3ef 8511 	mrs	r5, BASEPRI
10003c34:	2320      	movs	r3, #32
10003c36:	f383 8812 	msr	BASEPRI_MAX, r3
10003c3a:	f3bf 8f6f 	isb	sy
10003c3e:	7b43      	ldrb	r3, [r0, #13]
10003c40:	f013 0f28 	tst.w	r3, #40	; 0x28
10003c44:	d10b      	bne.n	10003c5e <z_sched_wake_thread+0x32>
10003c46:	6883      	ldr	r3, [r0, #8]
10003c48:	b10b      	cbz	r3, 10003c4e <z_sched_wake_thread+0x22>
10003c4a:	f7ff ffbc 	bl	10003bc6 <unpend_thread_no_timeout>
10003c4e:	7b63      	ldrb	r3, [r4, #13]
10003c50:	b951      	cbnz	r1, 10003c68 <z_sched_wake_thread+0x3c>
10003c52:	f003 03fb 	and.w	r3, r3, #251	; 0xfb
10003c56:	4620      	mov	r0, r4
10003c58:	7363      	strb	r3, [r4, #13]
10003c5a:	f7fe fb9f 	bl	1000239c <ready_thread>
10003c5e:	f385 8811 	msr	BASEPRI, r5
10003c62:	f3bf 8f6f 	isb	sy
10003c66:	bd38      	pop	{r3, r4, r5, pc}
10003c68:	f003 03eb 	and.w	r3, r3, #235	; 0xeb
10003c6c:	e7f3      	b.n	10003c56 <z_sched_wake_thread+0x2a>

10003c6e <z_thread_timeout>:
10003c6e:	2101      	movs	r1, #1
10003c70:	3818      	subs	r0, #24
10003c72:	f7ff bfdb 	b.w	10003c2c <z_sched_wake_thread>

10003c76 <z_thread_abort>:
10003c76:	f3ef 8111 	mrs	r1, BASEPRI
10003c7a:	2220      	movs	r2, #32
10003c7c:	f382 8812 	msr	BASEPRI_MAX, r2
10003c80:	f3bf 8f6f 	isb	sy
10003c84:	7b02      	ldrb	r2, [r0, #12]
10003c86:	07d2      	lsls	r2, r2, #31
10003c88:	d50c      	bpl.n	10003ca4 <z_thread_abort+0x2e>
10003c8a:	f381 8811 	msr	BASEPRI, r1
10003c8e:	f3bf 8f6f 	isb	sy
10003c92:	2300      	movs	r3, #0
10003c94:	f383 8811 	msr	BASEPRI, r3
10003c98:	f3bf 8f6f 	isb	sy
10003c9c:	2304      	movs	r3, #4
10003c9e:	4618      	mov	r0, r3
10003ca0:	df02      	svc	2
10003ca2:	4770      	bx	lr
10003ca4:	7b43      	ldrb	r3, [r0, #13]
10003ca6:	071b      	lsls	r3, r3, #28
10003ca8:	d504      	bpl.n	10003cb4 <z_thread_abort+0x3e>
10003caa:	f381 8811 	msr	BASEPRI, r1
10003cae:	f3bf 8f6f 	isb	sy
10003cb2:	4770      	bx	lr
10003cb4:	2201      	movs	r2, #1
10003cb6:	f7fe bbb7 	b.w	10002428 <z_thread_halt>

10003cba <z_abort_timeout>:
10003cba:	b510      	push	{r4, lr}
10003cbc:	f3ef 8411 	mrs	r4, BASEPRI
10003cc0:	2220      	movs	r2, #32
10003cc2:	f382 8812 	msr	BASEPRI_MAX, r2
10003cc6:	f3bf 8f6f 	isb	sy
10003cca:	6803      	ldr	r3, [r0, #0]
10003ccc:	b13b      	cbz	r3, 10003cde <z_abort_timeout+0x24>
10003cce:	f7fe fe67 	bl	100029a0 <remove_timeout>
10003cd2:	2000      	movs	r0, #0
10003cd4:	f384 8811 	msr	BASEPRI, r4
10003cd8:	f3bf 8f6f 	isb	sy
10003cdc:	bd10      	pop	{r4, pc}
10003cde:	f06f 0015 	mvn.w	r0, #21
10003ce2:	e7f7      	b.n	10003cd4 <z_abort_timeout+0x1a>

10003ce4 <sys_clock_tick_get_32>:
10003ce4:	b508      	push	{r3, lr}
10003ce6:	f7fe ff79 	bl	10002bdc <sys_clock_tick_get>
10003cea:	bd08      	pop	{r3, pc}

10003cec <memcpy>:
10003cec:	440a      	add	r2, r1
10003cee:	1e43      	subs	r3, r0, #1
10003cf0:	4291      	cmp	r1, r2
10003cf2:	d100      	bne.n	10003cf6 <memcpy+0xa>
10003cf4:	4770      	bx	lr
10003cf6:	b510      	push	{r4, lr}
10003cf8:	f811 4b01 	ldrb.w	r4, [r1], #1
10003cfc:	4291      	cmp	r1, r2
10003cfe:	f803 4f01 	strb.w	r4, [r3, #1]!
10003d02:	d1f9      	bne.n	10003cf8 <memcpy+0xc>
10003d04:	bd10      	pop	{r4, pc}

10003d06 <memset>:
10003d06:	4402      	add	r2, r0
10003d08:	4603      	mov	r3, r0
10003d0a:	4293      	cmp	r3, r2
10003d0c:	d100      	bne.n	10003d10 <memset+0xa>
10003d0e:	4770      	bx	lr
10003d10:	f803 1b01 	strb.w	r1, [r3], #1
10003d14:	e7f9      	b.n	10003d0a <memset+0x4>

10003d16 <strnlen>:
10003d16:	4602      	mov	r2, r0
10003d18:	4401      	add	r1, r0
10003d1a:	b510      	push	{r4, lr}
10003d1c:	428a      	cmp	r2, r1
10003d1e:	4613      	mov	r3, r2
10003d20:	d003      	beq.n	10003d2a <strnlen+0x14>
10003d22:	781c      	ldrb	r4, [r3, #0]
10003d24:	3201      	adds	r2, #1
10003d26:	2c00      	cmp	r4, #0
10003d28:	d1f8      	bne.n	10003d1c <strnlen+0x6>
10003d2a:	1a18      	subs	r0, r3, r0
10003d2c:	bd10      	pop	{r4, pc}

10003d2e <__ultoa_invert>:
10003d2e:	b5f0      	push	{r4, r5, r6, r7, lr}
10003d30:	f1c3 0737 	rsb	r7, r3, #55	; 0x37
10003d34:	4604      	mov	r4, r0
10003d36:	f003 031f 	and.w	r3, r3, #31
10003d3a:	4610      	mov	r0, r2
10003d3c:	b2ff      	uxtb	r7, r7
10003d3e:	2b08      	cmp	r3, #8
10003d40:	b2e6      	uxtb	r6, r4
10003d42:	d032      	beq.n	10003daa <__ultoa_invert+0x7c>
10003d44:	2b10      	cmp	r3, #16
10003d46:	d03d      	beq.n	10003dc4 <__ultoa_invert+0x96>
10003d48:	0865      	lsrs	r5, r4, #1
10003d4a:	08a4      	lsrs	r4, r4, #2
10003d4c:	ea45 75c1 	orr.w	r5, r5, r1, lsl #31
10003d50:	ea44 7481 	orr.w	r4, r4, r1, lsl #30
10003d54:	088a      	lsrs	r2, r1, #2
10003d56:	192d      	adds	r5, r5, r4
10003d58:	eb42 0251 	adc.w	r2, r2, r1, lsr #1
10003d5c:	0929      	lsrs	r1, r5, #4
10003d5e:	ea41 7102 	orr.w	r1, r1, r2, lsl #28
10003d62:	186d      	adds	r5, r5, r1
10003d64:	eb42 1212 	adc.w	r2, r2, r2, lsr #4
10003d68:	0a29      	lsrs	r1, r5, #8
10003d6a:	ea41 6102 	orr.w	r1, r1, r2, lsl #24
10003d6e:	186d      	adds	r5, r5, r1
10003d70:	eb42 2212 	adc.w	r2, r2, r2, lsr #8
10003d74:	0c29      	lsrs	r1, r5, #16
10003d76:	ea41 4102 	orr.w	r1, r1, r2, lsl #16
10003d7a:	186d      	adds	r5, r5, r1
10003d7c:	eb42 4212 	adc.w	r2, r2, r2, lsr #16
10003d80:	18ad      	adds	r5, r5, r2
10003d82:	f142 0200 	adc.w	r2, r2, #0
10003d86:	08ec      	lsrs	r4, r5, #3
10003d88:	ea44 7442 	orr.w	r4, r4, r2, lsl #29
10003d8c:	08d1      	lsrs	r1, r2, #3
10003d8e:	eb04 0284 	add.w	r2, r4, r4, lsl #2
10003d92:	eba6 0542 	sub.w	r5, r6, r2, lsl #1
10003d96:	b2ed      	uxtb	r5, r5
10003d98:	2d09      	cmp	r5, #9
10003d9a:	d90c      	bls.n	10003db6 <__ultoa_invert+0x88>
10003d9c:	3401      	adds	r4, #1
10003d9e:	f1a5 050a 	sub.w	r5, r5, #10
10003da2:	f141 0100 	adc.w	r1, r1, #0
10003da6:	b2ed      	uxtb	r5, r5
10003da8:	e012      	b.n	10003dd0 <__ultoa_invert+0xa2>
10003daa:	08e4      	lsrs	r4, r4, #3
10003dac:	f006 0507 	and.w	r5, r6, #7
10003db0:	ea44 7441 	orr.w	r4, r4, r1, lsl #29
10003db4:	08c9      	lsrs	r1, r1, #3
10003db6:	3530      	adds	r5, #48	; 0x30
10003db8:	ea54 0201 	orrs.w	r2, r4, r1
10003dbc:	f800 5b01 	strb.w	r5, [r0], #1
10003dc0:	d1bd      	bne.n	10003d3e <__ultoa_invert+0x10>
10003dc2:	bdf0      	pop	{r4, r5, r6, r7, pc}
10003dc4:	0924      	lsrs	r4, r4, #4
10003dc6:	f006 050f 	and.w	r5, r6, #15
10003dca:	ea44 7401 	orr.w	r4, r4, r1, lsl #28
10003dce:	0909      	lsrs	r1, r1, #4
10003dd0:	2d09      	cmp	r5, #9
10003dd2:	bf84      	itt	hi
10003dd4:	19ed      	addhi	r5, r5, r7
10003dd6:	b2ed      	uxtbhi	r5, r5
10003dd8:	e7ed      	b.n	10003db6 <__ultoa_invert+0x88>
	...

10003ddc <__aeabi_read_tp>:
10003ddc:	4801      	ldr	r0, [pc, #4]	; (10003de4 <__aeabi_read_tp+0x8>)
10003dde:	6800      	ldr	r0, [r0, #0]
10003de0:	4770      	bx	lr
10003de2:	0000      	.short	0x0000
10003de4:	300001f8 	.word	0x300001f8
