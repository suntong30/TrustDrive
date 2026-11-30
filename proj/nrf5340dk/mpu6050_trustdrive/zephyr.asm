
zephyr.elf:     file format elf32-littlearm


Disassembly of section rom_start:

00000000 <_vector_table>:
   0:	c0 11 00 20 69 14 00 00 03 66 00 00 55 14 00 00     ... i....f..U...
  10:	55 14 00 00 55 14 00 00 55 14 00 00 55 14 00 00     U...U...U...U...
	...
  2c:	75 15 00 00 55 14 00 00 00 00 00 00 35 15 00 00     u...U.......5...
  3c:	55 14 00 00                                         U...

00000040 <_irq_vector_table>:
  40:	e5 16 00 00 e5 16 00 00 e5 16 00 00 e5 16 00 00     ................
  50:	e5 16 00 00 e5 16 00 00 e5 16 00 00 e5 16 00 00     ................
  60:	e5 16 00 00 e5 16 00 00 e5 16 00 00 e5 16 00 00     ................
  70:	e5 16 00 00 e5 16 00 00 e5 16 00 00 e5 16 00 00     ................
  80:	e5 16 00 00 e5 16 00 00 e5 16 00 00 e5 16 00 00     ................
  90:	e5 16 00 00 e5 16 00 00 e5 16 00 00 e5 16 00 00     ................
  a0:	e5 16 00 00 e5 16 00 00 e5 16 00 00 e5 16 00 00     ................
  b0:	e5 16 00 00 e5 16 00 00 e5 16 00 00 e5 16 00 00     ................
  c0:	e5 16 00 00 e5 16 00 00 e5 16 00 00 e5 16 00 00     ................
  d0:	e5 16 00 00 e5 16 00 00 e5 16 00 00 e5 16 00 00     ................
  e0:	e5 16 00 00 e5 16 00 00 e5 16 00 00 e5 16 00 00     ................
  f0:	e5 16 00 00 e5 16 00 00 e5 16 00 00 e5 16 00 00     ................
 100:	e5 16 00 00 e5 16 00 00 e5 16 00 00 e5 16 00 00     ................
 110:	e5 16 00 00 e5 16 00 00 e5 16 00 00 e5 16 00 00     ................
 120:	e5 16 00 00 e5 16 00 00 e5 16 00 00 e5 16 00 00     ................
 130:	e5 16 00 00 e5 16 00 00 e5 16 00 00 e5 16 00 00     ................
 140:	e5 16 00 00 e5 16 00 00 e5 16 00 00 e5 16 00 00     ................
 150:	e5 16 00 00                                         ....

Disassembly of section text:

00000158 <__aeabi_drsub>:
     158:	f081 4100 	eor.w	r1, r1, #2147483648	; 0x80000000
     15c:	e002      	b.n	164 <__adddf3>
     15e:	bf00      	nop

00000160 <__aeabi_dsub>:
     160:	f083 4300 	eor.w	r3, r3, #2147483648	; 0x80000000

00000164 <__adddf3>:
     164:	b530      	push	{r4, r5, lr}
     166:	ea4f 0441 	mov.w	r4, r1, lsl #1
     16a:	ea4f 0543 	mov.w	r5, r3, lsl #1
     16e:	ea94 0f05 	teq	r4, r5
     172:	bf08      	it	eq
     174:	ea90 0f02 	teqeq	r0, r2
     178:	bf1f      	itttt	ne
     17a:	ea54 0c00 	orrsne.w	ip, r4, r0
     17e:	ea55 0c02 	orrsne.w	ip, r5, r2
     182:	ea7f 5c64 	mvnsne.w	ip, r4, asr #21
     186:	ea7f 5c65 	mvnsne.w	ip, r5, asr #21
     18a:	f000 80e2 	beq.w	352 <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0x15e>
     18e:	ea4f 5454 	mov.w	r4, r4, lsr #21
     192:	ebd4 5555 	rsbs	r5, r4, r5, lsr #21
     196:	bfb8      	it	lt
     198:	426d      	neglt	r5, r5
     19a:	dd0c      	ble.n	1b6 <CONFIG_SYS_CLOCK_MAX_TIMEOUT_DAYS+0x49>
     19c:	442c      	add	r4, r5
     19e:	ea80 0202 	eor.w	r2, r0, r2
     1a2:	ea81 0303 	eor.w	r3, r1, r3
     1a6:	ea82 0000 	eor.w	r0, r2, r0
     1aa:	ea83 0101 	eor.w	r1, r3, r1
     1ae:	ea80 0202 	eor.w	r2, r0, r2
     1b2:	ea81 0303 	eor.w	r3, r1, r3
     1b6:	2d36      	cmp	r5, #54	; 0x36
     1b8:	bf88      	it	hi
     1ba:	bd30      	pophi	{r4, r5, pc}
     1bc:	f011 4f00 	tst.w	r1, #2147483648	; 0x80000000
     1c0:	ea4f 3101 	mov.w	r1, r1, lsl #12
     1c4:	f44f 1c80 	mov.w	ip, #1048576	; 0x100000
     1c8:	ea4c 3111 	orr.w	r1, ip, r1, lsr #12
     1cc:	d002      	beq.n	1d4 <CONFIG_SRAM_SIZE+0x14>
     1ce:	4240      	negs	r0, r0
     1d0:	eb61 0141 	sbc.w	r1, r1, r1, lsl #1
     1d4:	f013 4f00 	tst.w	r3, #2147483648	; 0x80000000
     1d8:	ea4f 3303 	mov.w	r3, r3, lsl #12
     1dc:	ea4c 3313 	orr.w	r3, ip, r3, lsr #12
     1e0:	d002      	beq.n	1e8 <CONFIG_SRAM_SIZE+0x28>
     1e2:	4252      	negs	r2, r2
     1e4:	eb63 0343 	sbc.w	r3, r3, r3, lsl #1
     1e8:	ea94 0f05 	teq	r4, r5
     1ec:	f000 80a7 	beq.w	33e <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0x14a>
     1f0:	f1a4 0401 	sub.w	r4, r4, #1
     1f4:	f1d5 0e20 	rsbs	lr, r5, #32
     1f8:	db0d      	blt.n	216 <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0x22>
     1fa:	fa02 fc0e 	lsl.w	ip, r2, lr
     1fe:	fa22 f205 	lsr.w	r2, r2, r5
     202:	1880      	adds	r0, r0, r2
     204:	f141 0100 	adc.w	r1, r1, #0
     208:	fa03 f20e 	lsl.w	r2, r3, lr
     20c:	1880      	adds	r0, r0, r2
     20e:	fa43 f305 	asr.w	r3, r3, r5
     212:	4159      	adcs	r1, r3
     214:	e00e      	b.n	234 <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0x40>
     216:	f1a5 0520 	sub.w	r5, r5, #32
     21a:	f10e 0e20 	add.w	lr, lr, #32
     21e:	2a01      	cmp	r2, #1
     220:	fa03 fc0e 	lsl.w	ip, r3, lr
     224:	bf28      	it	cs
     226:	f04c 0c02 	orrcs.w	ip, ip, #2
     22a:	fa43 f305 	asr.w	r3, r3, r5
     22e:	18c0      	adds	r0, r0, r3
     230:	eb51 71e3 	adcs.w	r1, r1, r3, asr #31
     234:	f001 4500 	and.w	r5, r1, #2147483648	; 0x80000000
     238:	d507      	bpl.n	24a <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0x56>
     23a:	f04f 0e00 	mov.w	lr, #0
     23e:	f1dc 0c00 	rsbs	ip, ip, #0
     242:	eb7e 0000 	sbcs.w	r0, lr, r0
     246:	eb6e 0101 	sbc.w	r1, lr, r1
     24a:	f5b1 1f80 	cmp.w	r1, #1048576	; 0x100000
     24e:	d31b      	bcc.n	288 <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0x94>
     250:	f5b1 1f00 	cmp.w	r1, #2097152	; 0x200000
     254:	d30c      	bcc.n	270 <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0x7c>
     256:	0849      	lsrs	r1, r1, #1
     258:	ea5f 0030 	movs.w	r0, r0, rrx
     25c:	ea4f 0c3c 	mov.w	ip, ip, rrx
     260:	f104 0401 	add.w	r4, r4, #1
     264:	ea4f 5244 	mov.w	r2, r4, lsl #21
     268:	f512 0f80 	cmn.w	r2, #4194304	; 0x400000
     26c:	f080 809a 	bcs.w	3a4 <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0x1b0>
     270:	f1bc 4f00 	cmp.w	ip, #2147483648	; 0x80000000
     274:	bf08      	it	eq
     276:	ea5f 0c50 	movseq.w	ip, r0, lsr #1
     27a:	f150 0000 	adcs.w	r0, r0, #0
     27e:	eb41 5104 	adc.w	r1, r1, r4, lsl #20
     282:	ea41 0105 	orr.w	r1, r1, r5
     286:	bd30      	pop	{r4, r5, pc}
     288:	ea5f 0c4c 	movs.w	ip, ip, lsl #1
     28c:	4140      	adcs	r0, r0
     28e:	eb41 0101 	adc.w	r1, r1, r1
     292:	3c01      	subs	r4, #1
     294:	bf28      	it	cs
     296:	f5b1 1f80 	cmpcs.w	r1, #1048576	; 0x100000
     29a:	d2e9      	bcs.n	270 <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0x7c>
     29c:	f091 0f00 	teq	r1, #0
     2a0:	bf04      	itt	eq
     2a2:	4601      	moveq	r1, r0
     2a4:	2000      	moveq	r0, #0
     2a6:	fab1 f381 	clz	r3, r1
     2aa:	bf08      	it	eq
     2ac:	3320      	addeq	r3, #32
     2ae:	f1a3 030b 	sub.w	r3, r3, #11
     2b2:	f1b3 0220 	subs.w	r2, r3, #32
     2b6:	da0c      	bge.n	2d2 <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0xde>
     2b8:	320c      	adds	r2, #12
     2ba:	dd08      	ble.n	2ce <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0xda>
     2bc:	f102 0c14 	add.w	ip, r2, #20
     2c0:	f1c2 020c 	rsb	r2, r2, #12
     2c4:	fa01 f00c 	lsl.w	r0, r1, ip
     2c8:	fa21 f102 	lsr.w	r1, r1, r2
     2cc:	e00c      	b.n	2e8 <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0xf4>
     2ce:	f102 0214 	add.w	r2, r2, #20
     2d2:	bfd8      	it	le
     2d4:	f1c2 0c20 	rsble	ip, r2, #32
     2d8:	fa01 f102 	lsl.w	r1, r1, r2
     2dc:	fa20 fc0c 	lsr.w	ip, r0, ip
     2e0:	bfdc      	itt	le
     2e2:	ea41 010c 	orrle.w	r1, r1, ip
     2e6:	4090      	lslle	r0, r2
     2e8:	1ae4      	subs	r4, r4, r3
     2ea:	bfa2      	ittt	ge
     2ec:	eb01 5104 	addge.w	r1, r1, r4, lsl #20
     2f0:	4329      	orrge	r1, r5
     2f2:	bd30      	popge	{r4, r5, pc}
     2f4:	ea6f 0404 	mvn.w	r4, r4
     2f8:	3c1f      	subs	r4, #31
     2fa:	da1c      	bge.n	336 <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0x142>
     2fc:	340c      	adds	r4, #12
     2fe:	dc0e      	bgt.n	31e <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0x12a>
     300:	f104 0414 	add.w	r4, r4, #20
     304:	f1c4 0220 	rsb	r2, r4, #32
     308:	fa20 f004 	lsr.w	r0, r0, r4
     30c:	fa01 f302 	lsl.w	r3, r1, r2
     310:	ea40 0003 	orr.w	r0, r0, r3
     314:	fa21 f304 	lsr.w	r3, r1, r4
     318:	ea45 0103 	orr.w	r1, r5, r3
     31c:	bd30      	pop	{r4, r5, pc}
     31e:	f1c4 040c 	rsb	r4, r4, #12
     322:	f1c4 0220 	rsb	r2, r4, #32
     326:	fa20 f002 	lsr.w	r0, r0, r2
     32a:	fa01 f304 	lsl.w	r3, r1, r4
     32e:	ea40 0003 	orr.w	r0, r0, r3
     332:	4629      	mov	r1, r5
     334:	bd30      	pop	{r4, r5, pc}
     336:	fa21 f004 	lsr.w	r0, r1, r4
     33a:	4629      	mov	r1, r5
     33c:	bd30      	pop	{r4, r5, pc}
     33e:	f094 0f00 	teq	r4, #0
     342:	f483 1380 	eor.w	r3, r3, #1048576	; 0x100000
     346:	bf06      	itte	eq
     348:	f481 1180 	eoreq.w	r1, r1, #1048576	; 0x100000
     34c:	3401      	addeq	r4, #1
     34e:	3d01      	subne	r5, #1
     350:	e74e      	b.n	1f0 <CONFIG_SRAM_SIZE+0x30>
     352:	ea7f 5c64 	mvns.w	ip, r4, asr #21
     356:	bf18      	it	ne
     358:	ea7f 5c65 	mvnsne.w	ip, r5, asr #21
     35c:	d029      	beq.n	3b2 <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0x1be>
     35e:	ea94 0f05 	teq	r4, r5
     362:	bf08      	it	eq
     364:	ea90 0f02 	teqeq	r0, r2
     368:	d005      	beq.n	376 <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0x182>
     36a:	ea54 0c00 	orrs.w	ip, r4, r0
     36e:	bf04      	itt	eq
     370:	4619      	moveq	r1, r3
     372:	4610      	moveq	r0, r2
     374:	bd30      	pop	{r4, r5, pc}
     376:	ea91 0f03 	teq	r1, r3
     37a:	bf1e      	ittt	ne
     37c:	2100      	movne	r1, #0
     37e:	2000      	movne	r0, #0
     380:	bd30      	popne	{r4, r5, pc}
     382:	ea5f 5c54 	movs.w	ip, r4, lsr #21
     386:	d105      	bne.n	394 <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0x1a0>
     388:	0040      	lsls	r0, r0, #1
     38a:	4149      	adcs	r1, r1
     38c:	bf28      	it	cs
     38e:	f041 4100 	orrcs.w	r1, r1, #2147483648	; 0x80000000
     392:	bd30      	pop	{r4, r5, pc}
     394:	f514 0480 	adds.w	r4, r4, #4194304	; 0x400000
     398:	bf3c      	itt	cc
     39a:	f501 1180 	addcc.w	r1, r1, #1048576	; 0x100000
     39e:	bd30      	popcc	{r4, r5, pc}
     3a0:	f001 4500 	and.w	r5, r1, #2147483648	; 0x80000000
     3a4:	f045 41fe 	orr.w	r1, r5, #2130706432	; 0x7f000000
     3a8:	f441 0170 	orr.w	r1, r1, #15728640	; 0xf00000
     3ac:	f04f 0000 	mov.w	r0, #0
     3b0:	bd30      	pop	{r4, r5, pc}
     3b2:	ea7f 5c64 	mvns.w	ip, r4, asr #21
     3b6:	bf1a      	itte	ne
     3b8:	4619      	movne	r1, r3
     3ba:	4610      	movne	r0, r2
     3bc:	ea7f 5c65 	mvnseq.w	ip, r5, asr #21
     3c0:	bf1c      	itt	ne
     3c2:	460b      	movne	r3, r1
     3c4:	4602      	movne	r2, r0
     3c6:	ea50 3401 	orrs.w	r4, r0, r1, lsl #12
     3ca:	bf06      	itte	eq
     3cc:	ea52 3503 	orrseq.w	r5, r2, r3, lsl #12
     3d0:	ea91 0f03 	teqeq	r1, r3
     3d4:	f441 2100 	orrne.w	r1, r1, #524288	; 0x80000
     3d8:	bd30      	pop	{r4, r5, pc}
     3da:	bf00      	nop

000003dc <__aeabi_ui2d>:
     3dc:	f090 0f00 	teq	r0, #0
     3e0:	bf04      	itt	eq
     3e2:	2100      	moveq	r1, #0
     3e4:	4770      	bxeq	lr
     3e6:	b530      	push	{r4, r5, lr}
     3e8:	f44f 6480 	mov.w	r4, #1024	; 0x400
     3ec:	f104 0432 	add.w	r4, r4, #50	; 0x32
     3f0:	f04f 0500 	mov.w	r5, #0
     3f4:	f04f 0100 	mov.w	r1, #0
     3f8:	e750      	b.n	29c <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0xa8>
     3fa:	bf00      	nop

000003fc <__aeabi_i2d>:
     3fc:	f090 0f00 	teq	r0, #0
     400:	bf04      	itt	eq
     402:	2100      	moveq	r1, #0
     404:	4770      	bxeq	lr
     406:	b530      	push	{r4, r5, lr}
     408:	f44f 6480 	mov.w	r4, #1024	; 0x400
     40c:	f104 0432 	add.w	r4, r4, #50	; 0x32
     410:	f010 4500 	ands.w	r5, r0, #2147483648	; 0x80000000
     414:	bf48      	it	mi
     416:	4240      	negmi	r0, r0
     418:	f04f 0100 	mov.w	r1, #0
     41c:	e73e      	b.n	29c <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0xa8>
     41e:	bf00      	nop

00000420 <__aeabi_f2d>:
     420:	0042      	lsls	r2, r0, #1
     422:	ea4f 01e2 	mov.w	r1, r2, asr #3
     426:	ea4f 0131 	mov.w	r1, r1, rrx
     42a:	ea4f 7002 	mov.w	r0, r2, lsl #28
     42e:	bf1f      	itttt	ne
     430:	f012 437f 	andsne.w	r3, r2, #4278190080	; 0xff000000
     434:	f093 4f7f 	teqne	r3, #4278190080	; 0xff000000
     438:	f081 5160 	eorne.w	r1, r1, #939524096	; 0x38000000
     43c:	4770      	bxne	lr
     43e:	f032 427f 	bics.w	r2, r2, #4278190080	; 0xff000000
     442:	bf08      	it	eq
     444:	4770      	bxeq	lr
     446:	f093 4f7f 	teq	r3, #4278190080	; 0xff000000
     44a:	bf04      	itt	eq
     44c:	f441 2100 	orreq.w	r1, r1, #524288	; 0x80000
     450:	4770      	bxeq	lr
     452:	b530      	push	{r4, r5, lr}
     454:	f44f 7460 	mov.w	r4, #896	; 0x380
     458:	f001 4500 	and.w	r5, r1, #2147483648	; 0x80000000
     45c:	f021 4100 	bic.w	r1, r1, #2147483648	; 0x80000000
     460:	e71c      	b.n	29c <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0xa8>
     462:	bf00      	nop

00000464 <__aeabi_ul2d>:
     464:	ea50 0201 	orrs.w	r2, r0, r1
     468:	bf08      	it	eq
     46a:	4770      	bxeq	lr
     46c:	b530      	push	{r4, r5, lr}
     46e:	f04f 0500 	mov.w	r5, #0
     472:	e00a      	b.n	48a <__aeabi_l2d+0x16>

00000474 <__aeabi_l2d>:
     474:	ea50 0201 	orrs.w	r2, r0, r1
     478:	bf08      	it	eq
     47a:	4770      	bxeq	lr
     47c:	b530      	push	{r4, r5, lr}
     47e:	f011 4500 	ands.w	r5, r1, #2147483648	; 0x80000000
     482:	d502      	bpl.n	48a <__aeabi_l2d+0x16>
     484:	4240      	negs	r0, r0
     486:	eb61 0141 	sbc.w	r1, r1, r1, lsl #1
     48a:	f44f 6480 	mov.w	r4, #1024	; 0x400
     48e:	f104 0432 	add.w	r4, r4, #50	; 0x32
     492:	ea5f 5c91 	movs.w	ip, r1, lsr #22
     496:	f43f aed8 	beq.w	24a <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0x56>
     49a:	f04f 0203 	mov.w	r2, #3
     49e:	ea5f 0cdc 	movs.w	ip, ip, lsr #3
     4a2:	bf18      	it	ne
     4a4:	3203      	addne	r2, #3
     4a6:	ea5f 0cdc 	movs.w	ip, ip, lsr #3
     4aa:	bf18      	it	ne
     4ac:	3203      	addne	r2, #3
     4ae:	eb02 02dc 	add.w	r2, r2, ip, lsr #3
     4b2:	f1c2 0320 	rsb	r3, r2, #32
     4b6:	fa00 fc03 	lsl.w	ip, r0, r3
     4ba:	fa20 f002 	lsr.w	r0, r0, r2
     4be:	fa01 fe03 	lsl.w	lr, r1, r3
     4c2:	ea40 000e 	orr.w	r0, r0, lr
     4c6:	fa21 f102 	lsr.w	r1, r1, r2
     4ca:	4414      	add	r4, r2
     4cc:	e6bd      	b.n	24a <CONFIG_I2C_NRFX_TRANSFER_TIMEOUT+0x56>
     4ce:	bf00      	nop

000004d0 <__aeabi_dmul>:
     4d0:	b570      	push	{r4, r5, r6, lr}
     4d2:	f04f 0cff 	mov.w	ip, #255	; 0xff
     4d6:	f44c 6ce0 	orr.w	ip, ip, #1792	; 0x700
     4da:	ea1c 5411 	ands.w	r4, ip, r1, lsr #20
     4de:	bf1d      	ittte	ne
     4e0:	ea1c 5513 	andsne.w	r5, ip, r3, lsr #20
     4e4:	ea94 0f0c 	teqne	r4, ip
     4e8:	ea95 0f0c 	teqne	r5, ip
     4ec:	f000 f8de 	bleq	6ac <__aeabi_dmul+0x1dc>
     4f0:	442c      	add	r4, r5
     4f2:	ea81 0603 	eor.w	r6, r1, r3
     4f6:	ea21 514c 	bic.w	r1, r1, ip, lsl #21
     4fa:	ea23 534c 	bic.w	r3, r3, ip, lsl #21
     4fe:	ea50 3501 	orrs.w	r5, r0, r1, lsl #12
     502:	bf18      	it	ne
     504:	ea52 3503 	orrsne.w	r5, r2, r3, lsl #12
     508:	f441 1180 	orr.w	r1, r1, #1048576	; 0x100000
     50c:	f443 1380 	orr.w	r3, r3, #1048576	; 0x100000
     510:	d038      	beq.n	584 <__aeabi_dmul+0xb4>
     512:	fba0 ce02 	umull	ip, lr, r0, r2
     516:	f04f 0500 	mov.w	r5, #0
     51a:	fbe1 e502 	umlal	lr, r5, r1, r2
     51e:	f006 4200 	and.w	r2, r6, #2147483648	; 0x80000000
     522:	fbe0 e503 	umlal	lr, r5, r0, r3
     526:	f04f 0600 	mov.w	r6, #0
     52a:	fbe1 5603 	umlal	r5, r6, r1, r3
     52e:	f09c 0f00 	teq	ip, #0
     532:	bf18      	it	ne
     534:	f04e 0e01 	orrne.w	lr, lr, #1
     538:	f1a4 04ff 	sub.w	r4, r4, #255	; 0xff
     53c:	f5b6 7f00 	cmp.w	r6, #512	; 0x200
     540:	f564 7440 	sbc.w	r4, r4, #768	; 0x300
     544:	d204      	bcs.n	550 <__aeabi_dmul+0x80>
     546:	ea5f 0e4e 	movs.w	lr, lr, lsl #1
     54a:	416d      	adcs	r5, r5
     54c:	eb46 0606 	adc.w	r6, r6, r6
     550:	ea42 21c6 	orr.w	r1, r2, r6, lsl #11
     554:	ea41 5155 	orr.w	r1, r1, r5, lsr #21
     558:	ea4f 20c5 	mov.w	r0, r5, lsl #11
     55c:	ea40 505e 	orr.w	r0, r0, lr, lsr #21
     560:	ea4f 2ece 	mov.w	lr, lr, lsl #11
     564:	f1b4 0cfd 	subs.w	ip, r4, #253	; 0xfd
     568:	bf88      	it	hi
     56a:	f5bc 6fe0 	cmphi.w	ip, #1792	; 0x700
     56e:	d81e      	bhi.n	5ae <__aeabi_dmul+0xde>
     570:	f1be 4f00 	cmp.w	lr, #2147483648	; 0x80000000
     574:	bf08      	it	eq
     576:	ea5f 0e50 	movseq.w	lr, r0, lsr #1
     57a:	f150 0000 	adcs.w	r0, r0, #0
     57e:	eb41 5104 	adc.w	r1, r1, r4, lsl #20
     582:	bd70      	pop	{r4, r5, r6, pc}
     584:	f006 4600 	and.w	r6, r6, #2147483648	; 0x80000000
     588:	ea46 0101 	orr.w	r1, r6, r1
     58c:	ea40 0002 	orr.w	r0, r0, r2
     590:	ea81 0103 	eor.w	r1, r1, r3
     594:	ebb4 045c 	subs.w	r4, r4, ip, lsr #1
     598:	bfc2      	ittt	gt
     59a:	ebd4 050c 	rsbsgt	r5, r4, ip
     59e:	ea41 5104 	orrgt.w	r1, r1, r4, lsl #20
     5a2:	bd70      	popgt	{r4, r5, r6, pc}
     5a4:	f441 1180 	orr.w	r1, r1, #1048576	; 0x100000
     5a8:	f04f 0e00 	mov.w	lr, #0
     5ac:	3c01      	subs	r4, #1
     5ae:	f300 80ab 	bgt.w	708 <__aeabi_dmul+0x238>
     5b2:	f114 0f36 	cmn.w	r4, #54	; 0x36
     5b6:	bfde      	ittt	le
     5b8:	2000      	movle	r0, #0
     5ba:	f001 4100 	andle.w	r1, r1, #2147483648	; 0x80000000
     5be:	bd70      	pople	{r4, r5, r6, pc}
     5c0:	f1c4 0400 	rsb	r4, r4, #0
     5c4:	3c20      	subs	r4, #32
     5c6:	da35      	bge.n	634 <__aeabi_dmul+0x164>
     5c8:	340c      	adds	r4, #12
     5ca:	dc1b      	bgt.n	604 <__aeabi_dmul+0x134>
     5cc:	f104 0414 	add.w	r4, r4, #20
     5d0:	f1c4 0520 	rsb	r5, r4, #32
     5d4:	fa00 f305 	lsl.w	r3, r0, r5
     5d8:	fa20 f004 	lsr.w	r0, r0, r4
     5dc:	fa01 f205 	lsl.w	r2, r1, r5
     5e0:	ea40 0002 	orr.w	r0, r0, r2
     5e4:	f001 4200 	and.w	r2, r1, #2147483648	; 0x80000000
     5e8:	f021 4100 	bic.w	r1, r1, #2147483648	; 0x80000000
     5ec:	eb10 70d3 	adds.w	r0, r0, r3, lsr #31
     5f0:	fa21 f604 	lsr.w	r6, r1, r4
     5f4:	eb42 0106 	adc.w	r1, r2, r6
     5f8:	ea5e 0e43 	orrs.w	lr, lr, r3, lsl #1
     5fc:	bf08      	it	eq
     5fe:	ea20 70d3 	biceq.w	r0, r0, r3, lsr #31
     602:	bd70      	pop	{r4, r5, r6, pc}
     604:	f1c4 040c 	rsb	r4, r4, #12
     608:	f1c4 0520 	rsb	r5, r4, #32
     60c:	fa00 f304 	lsl.w	r3, r0, r4
     610:	fa20 f005 	lsr.w	r0, r0, r5
     614:	fa01 f204 	lsl.w	r2, r1, r4
     618:	ea40 0002 	orr.w	r0, r0, r2
     61c:	f001 4100 	and.w	r1, r1, #2147483648	; 0x80000000
     620:	eb10 70d3 	adds.w	r0, r0, r3, lsr #31
     624:	f141 0100 	adc.w	r1, r1, #0
     628:	ea5e 0e43 	orrs.w	lr, lr, r3, lsl #1
     62c:	bf08      	it	eq
     62e:	ea20 70d3 	biceq.w	r0, r0, r3, lsr #31
     632:	bd70      	pop	{r4, r5, r6, pc}
     634:	f1c4 0520 	rsb	r5, r4, #32
     638:	fa00 f205 	lsl.w	r2, r0, r5
     63c:	ea4e 0e02 	orr.w	lr, lr, r2
     640:	fa20 f304 	lsr.w	r3, r0, r4
     644:	fa01 f205 	lsl.w	r2, r1, r5
     648:	ea43 0302 	orr.w	r3, r3, r2
     64c:	fa21 f004 	lsr.w	r0, r1, r4
     650:	f001 4100 	and.w	r1, r1, #2147483648	; 0x80000000
     654:	fa21 f204 	lsr.w	r2, r1, r4
     658:	ea20 0002 	bic.w	r0, r0, r2
     65c:	eb00 70d3 	add.w	r0, r0, r3, lsr #31
     660:	ea5e 0e43 	orrs.w	lr, lr, r3, lsl #1
     664:	bf08      	it	eq
     666:	ea20 70d3 	biceq.w	r0, r0, r3, lsr #31
     66a:	bd70      	pop	{r4, r5, r6, pc}
     66c:	f094 0f00 	teq	r4, #0
     670:	d10f      	bne.n	692 <__aeabi_dmul+0x1c2>
     672:	f001 4600 	and.w	r6, r1, #2147483648	; 0x80000000
     676:	0040      	lsls	r0, r0, #1
     678:	eb41 0101 	adc.w	r1, r1, r1
     67c:	f411 1f80 	tst.w	r1, #1048576	; 0x100000
     680:	bf08      	it	eq
     682:	3c01      	subeq	r4, #1
     684:	d0f7      	beq.n	676 <__aeabi_dmul+0x1a6>
     686:	ea41 0106 	orr.w	r1, r1, r6
     68a:	f095 0f00 	teq	r5, #0
     68e:	bf18      	it	ne
     690:	4770      	bxne	lr
     692:	f003 4600 	and.w	r6, r3, #2147483648	; 0x80000000
     696:	0052      	lsls	r2, r2, #1
     698:	eb43 0303 	adc.w	r3, r3, r3
     69c:	f413 1f80 	tst.w	r3, #1048576	; 0x100000
     6a0:	bf08      	it	eq
     6a2:	3d01      	subeq	r5, #1
     6a4:	d0f7      	beq.n	696 <__aeabi_dmul+0x1c6>
     6a6:	ea43 0306 	orr.w	r3, r3, r6
     6aa:	4770      	bx	lr
     6ac:	ea94 0f0c 	teq	r4, ip
     6b0:	ea0c 5513 	and.w	r5, ip, r3, lsr #20
     6b4:	bf18      	it	ne
     6b6:	ea95 0f0c 	teqne	r5, ip
     6ba:	d00c      	beq.n	6d6 <__aeabi_dmul+0x206>
     6bc:	ea50 0641 	orrs.w	r6, r0, r1, lsl #1
     6c0:	bf18      	it	ne
     6c2:	ea52 0643 	orrsne.w	r6, r2, r3, lsl #1
     6c6:	d1d1      	bne.n	66c <__aeabi_dmul+0x19c>
     6c8:	ea81 0103 	eor.w	r1, r1, r3
     6cc:	f001 4100 	and.w	r1, r1, #2147483648	; 0x80000000
     6d0:	f04f 0000 	mov.w	r0, #0
     6d4:	bd70      	pop	{r4, r5, r6, pc}
     6d6:	ea50 0641 	orrs.w	r6, r0, r1, lsl #1
     6da:	bf06      	itte	eq
     6dc:	4610      	moveq	r0, r2
     6de:	4619      	moveq	r1, r3
     6e0:	ea52 0643 	orrsne.w	r6, r2, r3, lsl #1
     6e4:	d019      	beq.n	71a <__aeabi_dmul+0x24a>
     6e6:	ea94 0f0c 	teq	r4, ip
     6ea:	d102      	bne.n	6f2 <__aeabi_dmul+0x222>
     6ec:	ea50 3601 	orrs.w	r6, r0, r1, lsl #12
     6f0:	d113      	bne.n	71a <__aeabi_dmul+0x24a>
     6f2:	ea95 0f0c 	teq	r5, ip
     6f6:	d105      	bne.n	704 <__aeabi_dmul+0x234>
     6f8:	ea52 3603 	orrs.w	r6, r2, r3, lsl #12
     6fc:	bf1c      	itt	ne
     6fe:	4610      	movne	r0, r2
     700:	4619      	movne	r1, r3
     702:	d10a      	bne.n	71a <__aeabi_dmul+0x24a>
     704:	ea81 0103 	eor.w	r1, r1, r3
     708:	f001 4100 	and.w	r1, r1, #2147483648	; 0x80000000
     70c:	f041 41fe 	orr.w	r1, r1, #2130706432	; 0x7f000000
     710:	f441 0170 	orr.w	r1, r1, #15728640	; 0xf00000
     714:	f04f 0000 	mov.w	r0, #0
     718:	bd70      	pop	{r4, r5, r6, pc}
     71a:	f041 41fe 	orr.w	r1, r1, #2130706432	; 0x7f000000
     71e:	f441 0178 	orr.w	r1, r1, #16252928	; 0xf80000
     722:	bd70      	pop	{r4, r5, r6, pc}

00000724 <__aeabi_ddiv>:
     724:	b570      	push	{r4, r5, r6, lr}
     726:	f04f 0cff 	mov.w	ip, #255	; 0xff
     72a:	f44c 6ce0 	orr.w	ip, ip, #1792	; 0x700
     72e:	ea1c 5411 	ands.w	r4, ip, r1, lsr #20
     732:	bf1d      	ittte	ne
     734:	ea1c 5513 	andsne.w	r5, ip, r3, lsr #20
     738:	ea94 0f0c 	teqne	r4, ip
     73c:	ea95 0f0c 	teqne	r5, ip
     740:	f000 f8a7 	bleq	892 <CONFIG_ISR_STACK_SIZE+0x92>
     744:	eba4 0405 	sub.w	r4, r4, r5
     748:	ea81 0e03 	eor.w	lr, r1, r3
     74c:	ea52 3503 	orrs.w	r5, r2, r3, lsl #12
     750:	ea4f 3101 	mov.w	r1, r1, lsl #12
     754:	f000 8088 	beq.w	868 <CONFIG_ISR_STACK_SIZE+0x68>
     758:	ea4f 3303 	mov.w	r3, r3, lsl #12
     75c:	f04f 5580 	mov.w	r5, #268435456	; 0x10000000
     760:	ea45 1313 	orr.w	r3, r5, r3, lsr #4
     764:	ea43 6312 	orr.w	r3, r3, r2, lsr #24
     768:	ea4f 2202 	mov.w	r2, r2, lsl #8
     76c:	ea45 1511 	orr.w	r5, r5, r1, lsr #4
     770:	ea45 6510 	orr.w	r5, r5, r0, lsr #24
     774:	ea4f 2600 	mov.w	r6, r0, lsl #8
     778:	f00e 4100 	and.w	r1, lr, #2147483648	; 0x80000000
     77c:	429d      	cmp	r5, r3
     77e:	bf08      	it	eq
     780:	4296      	cmpeq	r6, r2
     782:	f144 04fd 	adc.w	r4, r4, #253	; 0xfd
     786:	f504 7440 	add.w	r4, r4, #768	; 0x300
     78a:	d202      	bcs.n	792 <__aeabi_ddiv+0x6e>
     78c:	085b      	lsrs	r3, r3, #1
     78e:	ea4f 0232 	mov.w	r2, r2, rrx
     792:	1ab6      	subs	r6, r6, r2
     794:	eb65 0503 	sbc.w	r5, r5, r3
     798:	085b      	lsrs	r3, r3, #1
     79a:	ea4f 0232 	mov.w	r2, r2, rrx
     79e:	f44f 1080 	mov.w	r0, #1048576	; 0x100000
     7a2:	f44f 2c00 	mov.w	ip, #524288	; 0x80000
     7a6:	ebb6 0e02 	subs.w	lr, r6, r2
     7aa:	eb75 0e03 	sbcs.w	lr, r5, r3
     7ae:	bf22      	ittt	cs
     7b0:	1ab6      	subcs	r6, r6, r2
     7b2:	4675      	movcs	r5, lr
     7b4:	ea40 000c 	orrcs.w	r0, r0, ip
     7b8:	085b      	lsrs	r3, r3, #1
     7ba:	ea4f 0232 	mov.w	r2, r2, rrx
     7be:	ebb6 0e02 	subs.w	lr, r6, r2
     7c2:	eb75 0e03 	sbcs.w	lr, r5, r3
     7c6:	bf22      	ittt	cs
     7c8:	1ab6      	subcs	r6, r6, r2
     7ca:	4675      	movcs	r5, lr
     7cc:	ea40 005c 	orrcs.w	r0, r0, ip, lsr #1
     7d0:	085b      	lsrs	r3, r3, #1
     7d2:	ea4f 0232 	mov.w	r2, r2, rrx
     7d6:	ebb6 0e02 	subs.w	lr, r6, r2
     7da:	eb75 0e03 	sbcs.w	lr, r5, r3
     7de:	bf22      	ittt	cs
     7e0:	1ab6      	subcs	r6, r6, r2
     7e2:	4675      	movcs	r5, lr
     7e4:	ea40 009c 	orrcs.w	r0, r0, ip, lsr #2
     7e8:	085b      	lsrs	r3, r3, #1
     7ea:	ea4f 0232 	mov.w	r2, r2, rrx
     7ee:	ebb6 0e02 	subs.w	lr, r6, r2
     7f2:	eb75 0e03 	sbcs.w	lr, r5, r3
     7f6:	bf22      	ittt	cs
     7f8:	1ab6      	subcs	r6, r6, r2
     7fa:	4675      	movcs	r5, lr
     7fc:	ea40 00dc 	orrcs.w	r0, r0, ip, lsr #3
     800:	ea55 0e06 	orrs.w	lr, r5, r6
     804:	d018      	beq.n	838 <CONFIG_ISR_STACK_SIZE+0x38>
     806:	ea4f 1505 	mov.w	r5, r5, lsl #4
     80a:	ea45 7516 	orr.w	r5, r5, r6, lsr #28
     80e:	ea4f 1606 	mov.w	r6, r6, lsl #4
     812:	ea4f 03c3 	mov.w	r3, r3, lsl #3
     816:	ea43 7352 	orr.w	r3, r3, r2, lsr #29
     81a:	ea4f 02c2 	mov.w	r2, r2, lsl #3
     81e:	ea5f 1c1c 	movs.w	ip, ip, lsr #4
     822:	d1c0      	bne.n	7a6 <__aeabi_ddiv+0x82>
     824:	f411 1f80 	tst.w	r1, #1048576	; 0x100000
     828:	d10b      	bne.n	842 <CONFIG_ISR_STACK_SIZE+0x42>
     82a:	ea41 0100 	orr.w	r1, r1, r0
     82e:	f04f 0000 	mov.w	r0, #0
     832:	f04f 4c00 	mov.w	ip, #2147483648	; 0x80000000
     836:	e7b6      	b.n	7a6 <__aeabi_ddiv+0x82>
     838:	f411 1f80 	tst.w	r1, #1048576	; 0x100000
     83c:	bf04      	itt	eq
     83e:	4301      	orreq	r1, r0
     840:	2000      	moveq	r0, #0
     842:	f1b4 0cfd 	subs.w	ip, r4, #253	; 0xfd
     846:	bf88      	it	hi
     848:	f5bc 6fe0 	cmphi.w	ip, #1792	; 0x700
     84c:	f63f aeaf 	bhi.w	5ae <__aeabi_dmul+0xde>
     850:	ebb5 0c03 	subs.w	ip, r5, r3
     854:	bf04      	itt	eq
     856:	ebb6 0c02 	subseq.w	ip, r6, r2
     85a:	ea5f 0c50 	movseq.w	ip, r0, lsr #1
     85e:	f150 0000 	adcs.w	r0, r0, #0
     862:	eb41 5104 	adc.w	r1, r1, r4, lsl #20
     866:	bd70      	pop	{r4, r5, r6, pc}
     868:	f00e 4e00 	and.w	lr, lr, #2147483648	; 0x80000000
     86c:	ea4e 3111 	orr.w	r1, lr, r1, lsr #12
     870:	eb14 045c 	adds.w	r4, r4, ip, lsr #1
     874:	bfc2      	ittt	gt
     876:	ebd4 050c 	rsbsgt	r5, r4, ip
     87a:	ea41 5104 	orrgt.w	r1, r1, r4, lsl #20
     87e:	bd70      	popgt	{r4, r5, r6, pc}
     880:	f441 1180 	orr.w	r1, r1, #1048576	; 0x100000
     884:	f04f 0e00 	mov.w	lr, #0
     888:	3c01      	subs	r4, #1
     88a:	e690      	b.n	5ae <__aeabi_dmul+0xde>
     88c:	ea45 0e06 	orr.w	lr, r5, r6
     890:	e68d      	b.n	5ae <__aeabi_dmul+0xde>
     892:	ea0c 5513 	and.w	r5, ip, r3, lsr #20
     896:	ea94 0f0c 	teq	r4, ip
     89a:	bf08      	it	eq
     89c:	ea95 0f0c 	teqeq	r5, ip
     8a0:	f43f af3b 	beq.w	71a <__aeabi_dmul+0x24a>
     8a4:	ea94 0f0c 	teq	r4, ip
     8a8:	d10a      	bne.n	8c0 <CONFIG_ISR_STACK_SIZE+0xc0>
     8aa:	ea50 3401 	orrs.w	r4, r0, r1, lsl #12
     8ae:	f47f af34 	bne.w	71a <__aeabi_dmul+0x24a>
     8b2:	ea95 0f0c 	teq	r5, ip
     8b6:	f47f af25 	bne.w	704 <__aeabi_dmul+0x234>
     8ba:	4610      	mov	r0, r2
     8bc:	4619      	mov	r1, r3
     8be:	e72c      	b.n	71a <__aeabi_dmul+0x24a>
     8c0:	ea95 0f0c 	teq	r5, ip
     8c4:	d106      	bne.n	8d4 <CONFIG_ISR_STACK_SIZE+0xd4>
     8c6:	ea52 3503 	orrs.w	r5, r2, r3, lsl #12
     8ca:	f43f aefd 	beq.w	6c8 <__aeabi_dmul+0x1f8>
     8ce:	4610      	mov	r0, r2
     8d0:	4619      	mov	r1, r3
     8d2:	e722      	b.n	71a <__aeabi_dmul+0x24a>
     8d4:	ea50 0641 	orrs.w	r6, r0, r1, lsl #1
     8d8:	bf18      	it	ne
     8da:	ea52 0643 	orrsne.w	r6, r2, r3, lsl #1
     8de:	f47f aec5 	bne.w	66c <__aeabi_dmul+0x19c>
     8e2:	ea50 0441 	orrs.w	r4, r0, r1, lsl #1
     8e6:	f47f af0d 	bne.w	704 <__aeabi_dmul+0x234>
     8ea:	ea52 0543 	orrs.w	r5, r2, r3, lsl #1
     8ee:	f47f aeeb 	bne.w	6c8 <__aeabi_dmul+0x1f8>
     8f2:	e712      	b.n	71a <__aeabi_dmul+0x24a>

000008f4 <__aeabi_ldivmod>:
     8f4:	b97b      	cbnz	r3, 916 <__aeabi_ldivmod+0x22>
     8f6:	b972      	cbnz	r2, 916 <__aeabi_ldivmod+0x22>
     8f8:	2900      	cmp	r1, #0
     8fa:	bfbe      	ittt	lt
     8fc:	2000      	movlt	r0, #0
     8fe:	f04f 4100 	movlt.w	r1, #2147483648	; 0x80000000
     902:	e006      	blt.n	912 <__aeabi_ldivmod+0x1e>
     904:	bf08      	it	eq
     906:	2800      	cmpeq	r0, #0
     908:	bf1c      	itt	ne
     90a:	f06f 4100 	mvnne.w	r1, #2147483648	; 0x80000000
     90e:	f04f 30ff 	movne.w	r0, #4294967295	; 0xffffffff
     912:	f000 b857 	b.w	9c4 <__aeabi_idiv0>
     916:	f1ad 0c08 	sub.w	ip, sp, #8
     91a:	e96d ce04 	strd	ip, lr, [sp, #-16]!
     91e:	2900      	cmp	r1, #0
     920:	db09      	blt.n	936 <__aeabi_ldivmod+0x42>
     922:	2b00      	cmp	r3, #0
     924:	db1a      	blt.n	95c <__aeabi_ldivmod+0x68>
     926:	f000 f84f 	bl	9c8 <__udivmoddi4>
     92a:	f8dd e004 	ldr.w	lr, [sp, #4]
     92e:	e9dd 2302 	ldrd	r2, r3, [sp, #8]
     932:	b004      	add	sp, #16
     934:	4770      	bx	lr
     936:	4240      	negs	r0, r0
     938:	eb61 0141 	sbc.w	r1, r1, r1, lsl #1
     93c:	2b00      	cmp	r3, #0
     93e:	db1b      	blt.n	978 <__aeabi_ldivmod+0x84>
     940:	f000 f842 	bl	9c8 <__udivmoddi4>
     944:	f8dd e004 	ldr.w	lr, [sp, #4]
     948:	e9dd 2302 	ldrd	r2, r3, [sp, #8]
     94c:	b004      	add	sp, #16
     94e:	4240      	negs	r0, r0
     950:	eb61 0141 	sbc.w	r1, r1, r1, lsl #1
     954:	4252      	negs	r2, r2
     956:	eb63 0343 	sbc.w	r3, r3, r3, lsl #1
     95a:	4770      	bx	lr
     95c:	4252      	negs	r2, r2
     95e:	eb63 0343 	sbc.w	r3, r3, r3, lsl #1
     962:	f000 f831 	bl	9c8 <__udivmoddi4>
     966:	f8dd e004 	ldr.w	lr, [sp, #4]
     96a:	e9dd 2302 	ldrd	r2, r3, [sp, #8]
     96e:	b004      	add	sp, #16
     970:	4240      	negs	r0, r0
     972:	eb61 0141 	sbc.w	r1, r1, r1, lsl #1
     976:	4770      	bx	lr
     978:	4252      	negs	r2, r2
     97a:	eb63 0343 	sbc.w	r3, r3, r3, lsl #1
     97e:	f000 f823 	bl	9c8 <__udivmoddi4>
     982:	f8dd e004 	ldr.w	lr, [sp, #4]
     986:	e9dd 2302 	ldrd	r2, r3, [sp, #8]
     98a:	b004      	add	sp, #16
     98c:	4252      	negs	r2, r2
     98e:	eb63 0343 	sbc.w	r3, r3, r3, lsl #1
     992:	4770      	bx	lr

00000994 <__aeabi_uldivmod>:
     994:	b953      	cbnz	r3, 9ac <__aeabi_uldivmod+0x18>
     996:	b94a      	cbnz	r2, 9ac <__aeabi_uldivmod+0x18>
     998:	2900      	cmp	r1, #0
     99a:	bf08      	it	eq
     99c:	2800      	cmpeq	r0, #0
     99e:	bf1c      	itt	ne
     9a0:	f04f 31ff 	movne.w	r1, #4294967295	; 0xffffffff
     9a4:	f04f 30ff 	movne.w	r0, #4294967295	; 0xffffffff
     9a8:	f000 b80c 	b.w	9c4 <__aeabi_idiv0>
     9ac:	f1ad 0c08 	sub.w	ip, sp, #8
     9b0:	e96d ce04 	strd	ip, lr, [sp, #-16]!
     9b4:	f000 f808 	bl	9c8 <__udivmoddi4>
     9b8:	f8dd e004 	ldr.w	lr, [sp, #4]
     9bc:	e9dd 2302 	ldrd	r2, r3, [sp, #8]
     9c0:	b004      	add	sp, #16
     9c2:	4770      	bx	lr

000009c4 <__aeabi_idiv0>:
     9c4:	4770      	bx	lr
     9c6:	bf00      	nop

000009c8 <__udivmoddi4>:
     9c8:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
     9cc:	4686      	mov	lr, r0
     9ce:	468c      	mov	ip, r1
     9d0:	4608      	mov	r0, r1
     9d2:	9e08      	ldr	r6, [sp, #32]
     9d4:	4615      	mov	r5, r2
     9d6:	4674      	mov	r4, lr
     9d8:	4619      	mov	r1, r3
     9da:	2b00      	cmp	r3, #0
     9dc:	f040 80c1 	bne.w	b62 <__udivmoddi4+0x19a>
     9e0:	4285      	cmp	r5, r0
     9e2:	fab2 f282 	clz	r2, r2
     9e6:	d945      	bls.n	a74 <__udivmoddi4+0xac>
     9e8:	b14a      	cbz	r2, 9fe <__udivmoddi4+0x36>
     9ea:	f1c2 0320 	rsb	r3, r2, #32
     9ee:	fa00 fc02 	lsl.w	ip, r0, r2
     9f2:	4095      	lsls	r5, r2
     9f4:	4094      	lsls	r4, r2
     9f6:	fa2e f303 	lsr.w	r3, lr, r3
     9fa:	ea43 0c0c 	orr.w	ip, r3, ip
     9fe:	ea4f 4e15 	mov.w	lr, r5, lsr #16
     a02:	b2a8      	uxth	r0, r5
     a04:	0c23      	lsrs	r3, r4, #16
     a06:	fbbc f8fe 	udiv	r8, ip, lr
     a0a:	fb0e cc18 	mls	ip, lr, r8, ip
     a0e:	fb08 f900 	mul.w	r9, r8, r0
     a12:	ea43 430c 	orr.w	r3, r3, ip, lsl #16
     a16:	4599      	cmp	r9, r3
     a18:	d928      	bls.n	a6c <__udivmoddi4+0xa4>
     a1a:	18eb      	adds	r3, r5, r3
     a1c:	f108 37ff 	add.w	r7, r8, #4294967295	; 0xffffffff
     a20:	d204      	bcs.n	a2c <__udivmoddi4+0x64>
     a22:	4599      	cmp	r9, r3
     a24:	d902      	bls.n	a2c <__udivmoddi4+0x64>
     a26:	f1a8 0702 	sub.w	r7, r8, #2
     a2a:	442b      	add	r3, r5
     a2c:	eba3 0309 	sub.w	r3, r3, r9
     a30:	b2a4      	uxth	r4, r4
     a32:	fbb3 fcfe 	udiv	ip, r3, lr
     a36:	fb0e 331c 	mls	r3, lr, ip, r3
     a3a:	fb0c f000 	mul.w	r0, ip, r0
     a3e:	ea44 4403 	orr.w	r4, r4, r3, lsl #16
     a42:	42a0      	cmp	r0, r4
     a44:	d914      	bls.n	a70 <__udivmoddi4+0xa8>
     a46:	192c      	adds	r4, r5, r4
     a48:	f10c 33ff 	add.w	r3, ip, #4294967295	; 0xffffffff
     a4c:	d204      	bcs.n	a58 <__udivmoddi4+0x90>
     a4e:	42a0      	cmp	r0, r4
     a50:	d902      	bls.n	a58 <__udivmoddi4+0x90>
     a52:	f1ac 0302 	sub.w	r3, ip, #2
     a56:	442c      	add	r4, r5
     a58:	1a24      	subs	r4, r4, r0
     a5a:	ea43 4007 	orr.w	r0, r3, r7, lsl #16
     a5e:	b11e      	cbz	r6, a68 <__udivmoddi4+0xa0>
     a60:	40d4      	lsrs	r4, r2
     a62:	2300      	movs	r3, #0
     a64:	6034      	str	r4, [r6, #0]
     a66:	6073      	str	r3, [r6, #4]
     a68:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
     a6c:	4647      	mov	r7, r8
     a6e:	e7dd      	b.n	a2c <__udivmoddi4+0x64>
     a70:	4663      	mov	r3, ip
     a72:	e7f1      	b.n	a58 <__udivmoddi4+0x90>
     a74:	bb92      	cbnz	r2, adc <__udivmoddi4+0x114>
     a76:	1b43      	subs	r3, r0, r5
     a78:	2101      	movs	r1, #1
     a7a:	ea4f 4e15 	mov.w	lr, r5, lsr #16
     a7e:	b2af      	uxth	r7, r5
     a80:	0c20      	lsrs	r0, r4, #16
     a82:	fbb3 fcfe 	udiv	ip, r3, lr
     a86:	fb0e 331c 	mls	r3, lr, ip, r3
     a8a:	fb0c f807 	mul.w	r8, ip, r7
     a8e:	ea40 4303 	orr.w	r3, r0, r3, lsl #16
     a92:	4598      	cmp	r8, r3
     a94:	d961      	bls.n	b5a <__udivmoddi4+0x192>
     a96:	18eb      	adds	r3, r5, r3
     a98:	f10c 30ff 	add.w	r0, ip, #4294967295	; 0xffffffff
     a9c:	d204      	bcs.n	aa8 <__udivmoddi4+0xe0>
     a9e:	4598      	cmp	r8, r3
     aa0:	d902      	bls.n	aa8 <__udivmoddi4+0xe0>
     aa2:	f1ac 0002 	sub.w	r0, ip, #2
     aa6:	442b      	add	r3, r5
     aa8:	eba3 0308 	sub.w	r3, r3, r8
     aac:	b2a4      	uxth	r4, r4
     aae:	fbb3 fcfe 	udiv	ip, r3, lr
     ab2:	fb0e 331c 	mls	r3, lr, ip, r3
     ab6:	fb0c f707 	mul.w	r7, ip, r7
     aba:	ea44 4403 	orr.w	r4, r4, r3, lsl #16
     abe:	42a7      	cmp	r7, r4
     ac0:	d94d      	bls.n	b5e <__udivmoddi4+0x196>
     ac2:	192c      	adds	r4, r5, r4
     ac4:	f10c 33ff 	add.w	r3, ip, #4294967295	; 0xffffffff
     ac8:	d204      	bcs.n	ad4 <__udivmoddi4+0x10c>
     aca:	42a7      	cmp	r7, r4
     acc:	d902      	bls.n	ad4 <__udivmoddi4+0x10c>
     ace:	f1ac 0302 	sub.w	r3, ip, #2
     ad2:	442c      	add	r4, r5
     ad4:	1be4      	subs	r4, r4, r7
     ad6:	ea43 4000 	orr.w	r0, r3, r0, lsl #16
     ada:	e7c0      	b.n	a5e <__udivmoddi4+0x96>
     adc:	f1c2 0320 	rsb	r3, r2, #32
     ae0:	4095      	lsls	r5, r2
     ae2:	4094      	lsls	r4, r2
     ae4:	fa20 f103 	lsr.w	r1, r0, r3
     ae8:	fa2e f303 	lsr.w	r3, lr, r3
     aec:	ea4f 4e15 	mov.w	lr, r5, lsr #16
     af0:	4090      	lsls	r0, r2
     af2:	b2af      	uxth	r7, r5
     af4:	4303      	orrs	r3, r0
     af6:	fbb1 fcfe 	udiv	ip, r1, lr
     afa:	fb0e 101c 	mls	r0, lr, ip, r1
     afe:	0c19      	lsrs	r1, r3, #16
     b00:	fb0c f807 	mul.w	r8, ip, r7
     b04:	ea41 4100 	orr.w	r1, r1, r0, lsl #16
     b08:	4588      	cmp	r8, r1
     b0a:	d922      	bls.n	b52 <__udivmoddi4+0x18a>
     b0c:	1869      	adds	r1, r5, r1
     b0e:	f10c 30ff 	add.w	r0, ip, #4294967295	; 0xffffffff
     b12:	d204      	bcs.n	b1e <__udivmoddi4+0x156>
     b14:	4588      	cmp	r8, r1
     b16:	d902      	bls.n	b1e <__udivmoddi4+0x156>
     b18:	f1ac 0002 	sub.w	r0, ip, #2
     b1c:	4429      	add	r1, r5
     b1e:	eba1 0108 	sub.w	r1, r1, r8
     b22:	b29b      	uxth	r3, r3
     b24:	fbb1 fcfe 	udiv	ip, r1, lr
     b28:	fb0e 111c 	mls	r1, lr, ip, r1
     b2c:	fb0c f707 	mul.w	r7, ip, r7
     b30:	ea43 4301 	orr.w	r3, r3, r1, lsl #16
     b34:	429f      	cmp	r7, r3
     b36:	d90e      	bls.n	b56 <__udivmoddi4+0x18e>
     b38:	18eb      	adds	r3, r5, r3
     b3a:	f10c 31ff 	add.w	r1, ip, #4294967295	; 0xffffffff
     b3e:	d204      	bcs.n	b4a <__udivmoddi4+0x182>
     b40:	429f      	cmp	r7, r3
     b42:	d902      	bls.n	b4a <__udivmoddi4+0x182>
     b44:	f1ac 0102 	sub.w	r1, ip, #2
     b48:	442b      	add	r3, r5
     b4a:	1bdb      	subs	r3, r3, r7
     b4c:	ea41 4100 	orr.w	r1, r1, r0, lsl #16
     b50:	e793      	b.n	a7a <__udivmoddi4+0xb2>
     b52:	4660      	mov	r0, ip
     b54:	e7e3      	b.n	b1e <__udivmoddi4+0x156>
     b56:	4661      	mov	r1, ip
     b58:	e7f7      	b.n	b4a <__udivmoddi4+0x182>
     b5a:	4660      	mov	r0, ip
     b5c:	e7a4      	b.n	aa8 <__udivmoddi4+0xe0>
     b5e:	4663      	mov	r3, ip
     b60:	e7b8      	b.n	ad4 <__udivmoddi4+0x10c>
     b62:	4283      	cmp	r3, r0
     b64:	d906      	bls.n	b74 <__udivmoddi4+0x1ac>
     b66:	b916      	cbnz	r6, b6e <__udivmoddi4+0x1a6>
     b68:	2100      	movs	r1, #0
     b6a:	4608      	mov	r0, r1
     b6c:	e77c      	b.n	a68 <__udivmoddi4+0xa0>
     b6e:	e9c6 e000 	strd	lr, r0, [r6]
     b72:	e7f9      	b.n	b68 <__udivmoddi4+0x1a0>
     b74:	fab3 f783 	clz	r7, r3
     b78:	b98f      	cbnz	r7, b9e <__udivmoddi4+0x1d6>
     b7a:	4283      	cmp	r3, r0
     b7c:	d301      	bcc.n	b82 <__udivmoddi4+0x1ba>
     b7e:	4572      	cmp	r2, lr
     b80:	d808      	bhi.n	b94 <__udivmoddi4+0x1cc>
     b82:	ebbe 0402 	subs.w	r4, lr, r2
     b86:	eb60 0303 	sbc.w	r3, r0, r3
     b8a:	2001      	movs	r0, #1
     b8c:	469c      	mov	ip, r3
     b8e:	b91e      	cbnz	r6, b98 <__udivmoddi4+0x1d0>
     b90:	2100      	movs	r1, #0
     b92:	e769      	b.n	a68 <__udivmoddi4+0xa0>
     b94:	4638      	mov	r0, r7
     b96:	e7fa      	b.n	b8e <__udivmoddi4+0x1c6>
     b98:	e9c6 4c00 	strd	r4, ip, [r6]
     b9c:	e7f8      	b.n	b90 <__udivmoddi4+0x1c8>
     b9e:	f1c7 0c20 	rsb	ip, r7, #32
     ba2:	40bb      	lsls	r3, r7
     ba4:	fa0e f507 	lsl.w	r5, lr, r7
     ba8:	fa22 f40c 	lsr.w	r4, r2, ip
     bac:	fa2e f10c 	lsr.w	r1, lr, ip
     bb0:	40ba      	lsls	r2, r7
     bb2:	431c      	orrs	r4, r3
     bb4:	fa20 f30c 	lsr.w	r3, r0, ip
     bb8:	40b8      	lsls	r0, r7
     bba:	ea4f 4914 	mov.w	r9, r4, lsr #16
     bbe:	4301      	orrs	r1, r0
     bc0:	fa1f fe84 	uxth.w	lr, r4
     bc4:	fbb3 f8f9 	udiv	r8, r3, r9
     bc8:	fb09 3018 	mls	r0, r9, r8, r3
     bcc:	0c0b      	lsrs	r3, r1, #16
     bce:	fb08 fa0e 	mul.w	sl, r8, lr
     bd2:	ea43 4300 	orr.w	r3, r3, r0, lsl #16
     bd6:	459a      	cmp	sl, r3
     bd8:	d940      	bls.n	c5c <__udivmoddi4+0x294>
     bda:	18e3      	adds	r3, r4, r3
     bdc:	f108 30ff 	add.w	r0, r8, #4294967295	; 0xffffffff
     be0:	d204      	bcs.n	bec <__udivmoddi4+0x224>
     be2:	459a      	cmp	sl, r3
     be4:	d902      	bls.n	bec <__udivmoddi4+0x224>
     be6:	f1a8 0002 	sub.w	r0, r8, #2
     bea:	4423      	add	r3, r4
     bec:	eba3 030a 	sub.w	r3, r3, sl
     bf0:	b289      	uxth	r1, r1
     bf2:	fbb3 f8f9 	udiv	r8, r3, r9
     bf6:	fb09 3318 	mls	r3, r9, r8, r3
     bfa:	fb08 fe0e 	mul.w	lr, r8, lr
     bfe:	ea41 4103 	orr.w	r1, r1, r3, lsl #16
     c02:	458e      	cmp	lr, r1
     c04:	d92c      	bls.n	c60 <__udivmoddi4+0x298>
     c06:	1861      	adds	r1, r4, r1
     c08:	f108 33ff 	add.w	r3, r8, #4294967295	; 0xffffffff
     c0c:	d204      	bcs.n	c18 <__udivmoddi4+0x250>
     c0e:	458e      	cmp	lr, r1
     c10:	d902      	bls.n	c18 <__udivmoddi4+0x250>
     c12:	f1a8 0302 	sub.w	r3, r8, #2
     c16:	4421      	add	r1, r4
     c18:	ea43 4000 	orr.w	r0, r3, r0, lsl #16
     c1c:	eba1 010e 	sub.w	r1, r1, lr
     c20:	fba0 9802 	umull	r9, r8, r0, r2
     c24:	4541      	cmp	r1, r8
     c26:	46ce      	mov	lr, r9
     c28:	4643      	mov	r3, r8
     c2a:	d302      	bcc.n	c32 <__udivmoddi4+0x26a>
     c2c:	d106      	bne.n	c3c <__udivmoddi4+0x274>
     c2e:	454d      	cmp	r5, r9
     c30:	d204      	bcs.n	c3c <__udivmoddi4+0x274>
     c32:	3801      	subs	r0, #1
     c34:	ebb9 0e02 	subs.w	lr, r9, r2
     c38:	eb68 0304 	sbc.w	r3, r8, r4
     c3c:	2e00      	cmp	r6, #0
     c3e:	d0a7      	beq.n	b90 <__udivmoddi4+0x1c8>
     c40:	ebb5 020e 	subs.w	r2, r5, lr
     c44:	eb61 0103 	sbc.w	r1, r1, r3
     c48:	fa01 fc0c 	lsl.w	ip, r1, ip
     c4c:	fa22 f307 	lsr.w	r3, r2, r7
     c50:	40f9      	lsrs	r1, r7
     c52:	ea4c 0303 	orr.w	r3, ip, r3
     c56:	e9c6 3100 	strd	r3, r1, [r6]
     c5a:	e799      	b.n	b90 <__udivmoddi4+0x1c8>
     c5c:	4640      	mov	r0, r8
     c5e:	e7c5      	b.n	bec <__udivmoddi4+0x224>
     c60:	4643      	mov	r3, r8
     c62:	e7d9      	b.n	c18 <__udivmoddi4+0x250>
     c64:	0000      	movs	r0, r0
	...

00000c68 <process_mpu6050>:
     c68:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
     c6c:	4605      	mov	r5, r0
     c6e:	b09b      	sub	sp, #108	; 0x6c
     c70:	6883      	ldr	r3, [r0, #8]
     c72:	213c      	movs	r1, #60	; 0x3c
     c74:	68db      	ldr	r3, [r3, #12]
     c76:	4798      	blx	r3
     c78:	4604      	mov	r4, r0
     c7a:	2800      	cmp	r0, #0
     c7c:	f040 80d8 	bne.w	e30 <process_mpu6050+0x1c8>
     c80:	2103      	movs	r1, #3
     c82:	4628      	mov	r0, r5
     c84:	aa0e      	add	r2, sp, #56	; 0x38
     c86:	f005 fae8 	bl	625a <sensor_channel_get>
     c8a:	4604      	mov	r4, r0
     c8c:	2800      	cmp	r0, #0
     c8e:	f040 80cf 	bne.w	e30 <process_mpu6050+0x1c8>
     c92:	2107      	movs	r1, #7
     c94:	4628      	mov	r0, r5
     c96:	aa14      	add	r2, sp, #80	; 0x50
     c98:	f005 fadf 	bl	625a <sensor_channel_get>
     c9c:	4604      	mov	r4, r0
     c9e:	2800      	cmp	r0, #0
     ca0:	f040 80c6 	bne.w	e30 <process_mpu6050+0x1c8>
     ca4:	210c      	movs	r1, #12
     ca6:	4628      	mov	r0, r5
     ca8:	aa0c      	add	r2, sp, #48	; 0x30
     caa:	f005 fad6 	bl	625a <sensor_channel_get>
     cae:	4604      	mov	r4, r0
     cb0:	2800      	cmp	r0, #0
     cb2:	f040 80bd 	bne.w	e30 <process_mpu6050+0x1c8>
     cb6:	f006 faaa 	bl	720e <z_impl_k_uptime_ticks>
     cba:	f44f 757a 	mov.w	r5, #1000	; 0x3e8
     cbe:	fba0 0305 	umull	r0, r3, r0, r5
     cc2:	fb05 3301 	mla	r3, r5, r1, r3
     cc6:	0bc2      	lsrs	r2, r0, #15
     cc8:	ea42 4243 	orr.w	r2, r2, r3, lsl #17
     ccc:	263c      	movs	r6, #60	; 0x3c
     cce:	fbb2 f0f5 	udiv	r0, r2, r5
     cd2:	fbb0 f1f6 	udiv	r1, r0, r6
     cd6:	fbb1 f3f6 	udiv	r3, r1, r6
     cda:	fb05 2210 	mls	r2, r5, r0, r2
     cde:	fb06 0011 	mls	r0, r6, r1, r0
     ce2:	fb06 1113 	mls	r1, r6, r3, r1
     ce6:	9202      	str	r2, [sp, #8]
     ce8:	9001      	str	r0, [sp, #4]
     cea:	4a57      	ldr	r2, [pc, #348]	; (e48 <process_mpu6050+0x1e0>)
     cec:	9100      	str	r1, [sp, #0]
     cee:	4857      	ldr	r0, [pc, #348]	; (e4c <process_mpu6050+0x1e4>)
     cf0:	2110      	movs	r1, #16
     cf2:	f004 f995 	bl	5020 <snprintf>
     cf6:	980d      	ldr	r0, [sp, #52]	; 0x34
     cf8:	f7ff fb80 	bl	3fc <__aeabi_i2d>
     cfc:	a350      	add	r3, pc, #320	; (adr r3, e40 <process_mpu6050+0x1d8>)
     cfe:	e9d3 2300 	ldrd	r2, r3, [r3]
     d02:	f7ff fd0f 	bl	724 <__aeabi_ddiv>
     d06:	4606      	mov	r6, r0
     d08:	980c      	ldr	r0, [sp, #48]	; 0x30
     d0a:	460f      	mov	r7, r1
     d0c:	f7ff fb76 	bl	3fc <__aeabi_i2d>
     d10:	4602      	mov	r2, r0
     d12:	460b      	mov	r3, r1
     d14:	4630      	mov	r0, r6
     d16:	4639      	mov	r1, r7
     d18:	f7ff fa24 	bl	164 <__adddf3>
     d1c:	4606      	mov	r6, r0
     d1e:	9819      	ldr	r0, [sp, #100]	; 0x64
     d20:	460f      	mov	r7, r1
     d22:	f7ff fb6b 	bl	3fc <__aeabi_i2d>
     d26:	a346      	add	r3, pc, #280	; (adr r3, e40 <process_mpu6050+0x1d8>)
     d28:	e9d3 2300 	ldrd	r2, r3, [r3]
     d2c:	f7ff fcfa 	bl	724 <__aeabi_ddiv>
     d30:	4680      	mov	r8, r0
     d32:	9818      	ldr	r0, [sp, #96]	; 0x60
     d34:	4689      	mov	r9, r1
     d36:	f7ff fb61 	bl	3fc <__aeabi_i2d>
     d3a:	4602      	mov	r2, r0
     d3c:	460b      	mov	r3, r1
     d3e:	4640      	mov	r0, r8
     d40:	4649      	mov	r1, r9
     d42:	f7ff fa0f 	bl	164 <__adddf3>
     d46:	e9cd 010a 	strd	r0, r1, [sp, #40]	; 0x28
     d4a:	9817      	ldr	r0, [sp, #92]	; 0x5c
     d4c:	f7ff fb56 	bl	3fc <__aeabi_i2d>
     d50:	a33b      	add	r3, pc, #236	; (adr r3, e40 <process_mpu6050+0x1d8>)
     d52:	e9d3 2300 	ldrd	r2, r3, [r3]
     d56:	f7ff fce5 	bl	724 <__aeabi_ddiv>
     d5a:	4680      	mov	r8, r0
     d5c:	9816      	ldr	r0, [sp, #88]	; 0x58
     d5e:	4689      	mov	r9, r1
     d60:	f7ff fb4c 	bl	3fc <__aeabi_i2d>
     d64:	4602      	mov	r2, r0
     d66:	460b      	mov	r3, r1
     d68:	4640      	mov	r0, r8
     d6a:	4649      	mov	r1, r9
     d6c:	f7ff f9fa 	bl	164 <__adddf3>
     d70:	e9cd 0108 	strd	r0, r1, [sp, #32]
     d74:	9815      	ldr	r0, [sp, #84]	; 0x54
     d76:	f7ff fb41 	bl	3fc <__aeabi_i2d>
     d7a:	a331      	add	r3, pc, #196	; (adr r3, e40 <process_mpu6050+0x1d8>)
     d7c:	e9d3 2300 	ldrd	r2, r3, [r3]
     d80:	f7ff fcd0 	bl	724 <__aeabi_ddiv>
     d84:	4680      	mov	r8, r0
     d86:	9814      	ldr	r0, [sp, #80]	; 0x50
     d88:	4689      	mov	r9, r1
     d8a:	f7ff fb37 	bl	3fc <__aeabi_i2d>
     d8e:	4602      	mov	r2, r0
     d90:	460b      	mov	r3, r1
     d92:	4640      	mov	r0, r8
     d94:	4649      	mov	r1, r9
     d96:	f7ff f9e5 	bl	164 <__adddf3>
     d9a:	e9cd 0106 	strd	r0, r1, [sp, #24]
     d9e:	9813      	ldr	r0, [sp, #76]	; 0x4c
     da0:	f7ff fb2c 	bl	3fc <__aeabi_i2d>
     da4:	a326      	add	r3, pc, #152	; (adr r3, e40 <process_mpu6050+0x1d8>)
     da6:	e9d3 2300 	ldrd	r2, r3, [r3]
     daa:	f7ff fcbb 	bl	724 <__aeabi_ddiv>
     dae:	4680      	mov	r8, r0
     db0:	9812      	ldr	r0, [sp, #72]	; 0x48
     db2:	4689      	mov	r9, r1
     db4:	f7ff fb22 	bl	3fc <__aeabi_i2d>
     db8:	4602      	mov	r2, r0
     dba:	460b      	mov	r3, r1
     dbc:	4640      	mov	r0, r8
     dbe:	4649      	mov	r1, r9
     dc0:	f7ff f9d0 	bl	164 <__adddf3>
     dc4:	e9cd 0104 	strd	r0, r1, [sp, #16]
     dc8:	9811      	ldr	r0, [sp, #68]	; 0x44
     dca:	f7ff fb17 	bl	3fc <__aeabi_i2d>
     dce:	a31c      	add	r3, pc, #112	; (adr r3, e40 <process_mpu6050+0x1d8>)
     dd0:	e9d3 2300 	ldrd	r2, r3, [r3]
     dd4:	f7ff fca6 	bl	724 <__aeabi_ddiv>
     dd8:	4680      	mov	r8, r0
     dda:	9810      	ldr	r0, [sp, #64]	; 0x40
     ddc:	4689      	mov	r9, r1
     dde:	f7ff fb0d 	bl	3fc <__aeabi_i2d>
     de2:	4602      	mov	r2, r0
     de4:	460b      	mov	r3, r1
     de6:	4640      	mov	r0, r8
     de8:	4649      	mov	r1, r9
     dea:	f7ff f9bb 	bl	164 <__adddf3>
     dee:	e9cd 0102 	strd	r0, r1, [sp, #8]
     df2:	980f      	ldr	r0, [sp, #60]	; 0x3c
     df4:	f7ff fb02 	bl	3fc <__aeabi_i2d>
     df8:	a311      	add	r3, pc, #68	; (adr r3, e40 <process_mpu6050+0x1d8>)
     dfa:	e9d3 2300 	ldrd	r2, r3, [r3]
     dfe:	f7ff fc91 	bl	724 <__aeabi_ddiv>
     e02:	4680      	mov	r8, r0
     e04:	980e      	ldr	r0, [sp, #56]	; 0x38
     e06:	4689      	mov	r9, r1
     e08:	f7ff faf8 	bl	3fc <__aeabi_i2d>
     e0c:	4602      	mov	r2, r0
     e0e:	460b      	mov	r3, r1
     e10:	4640      	mov	r0, r8
     e12:	4649      	mov	r1, r9
     e14:	f7ff f9a6 	bl	164 <__adddf3>
     e18:	4632      	mov	r2, r6
     e1a:	e9cd 0100 	strd	r0, r1, [sp]
     e1e:	463b      	mov	r3, r7
     e20:	490a      	ldr	r1, [pc, #40]	; (e4c <process_mpu6050+0x1e4>)
     e22:	480b      	ldr	r0, [pc, #44]	; (e50 <process_mpu6050+0x1e8>)
     e24:	f004 f8ea 	bl	4ffc <printf>
     e28:	4620      	mov	r0, r4
     e2a:	b01b      	add	sp, #108	; 0x6c
     e2c:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
     e30:	4621      	mov	r1, r4
     e32:	4808      	ldr	r0, [pc, #32]	; (e54 <process_mpu6050+0x1ec>)
     e34:	f004 f8e2 	bl	4ffc <printf>
     e38:	e7f6      	b.n	e28 <process_mpu6050+0x1c0>
     e3a:	bf00      	nop
     e3c:	f3af 8000 	nop.w
     e40:	00000000 	.word	0x00000000
     e44:	412e8480 	.word	0x412e8480
     e48:	00007df4 	.word	0x00007df4
     e4c:	20000454 	.word	0x20000454
     e50:	00007e06 	.word	0x00007e06
     e54:	00007e41 	.word	0x00007e41

00000e58 <auxiliary_function>:
     e58:	4a02      	ldr	r2, [pc, #8]	; (e64 <auxiliary_function+0xc>)
     e5a:	6813      	ldr	r3, [r2, #0]
     e5c:	3301      	adds	r3, #1
     e5e:	6013      	str	r3, [r2, #0]
     e60:	4770      	bx	lr
     e62:	bf00      	nop
     e64:	20000278 	.word	0x20000278

00000e68 <main>:
     e68:	b538      	push	{r3, r4, r5, lr}
     e6a:	4d10      	ldr	r5, [pc, #64]	; (eac <main+0x44>)
     e6c:	4628      	mov	r0, r5
     e6e:	f006 f8b9 	bl	6fe4 <z_impl_device_is_ready>
     e72:	4604      	mov	r4, r0
     e74:	b198      	cbz	r0, e9e <main+0x36>
     e76:	480e      	ldr	r0, [pc, #56]	; (eb0 <main+0x48>)
     e78:	f005 fad4 	bl	6424 <printk>
     e7c:	4628      	mov	r0, r5
     e7e:	f7ff ffeb 	bl	e58 <auxiliary_function>
     e82:	f7ff fef1 	bl	c68 <process_mpu6050>
     e86:	4601      	mov	r1, r0
     e88:	480a      	ldr	r0, [pc, #40]	; (eb4 <main+0x4c>)
     e8a:	f7ff ffe5 	bl	e58 <auxiliary_function>
     e8e:	f005 fac9 	bl	6424 <printk>
     e92:	2100      	movs	r1, #0
     e94:	f44f 4000 	mov.w	r0, #32768	; 0x8000
     e98:	f003 fea6 	bl	4be8 <z_impl_k_sleep>
     e9c:	e7f9      	b.n	e92 <main+0x2a>
     e9e:	6829      	ldr	r1, [r5, #0]
     ea0:	4805      	ldr	r0, [pc, #20]	; (eb8 <main+0x50>)
     ea2:	f004 f8ab 	bl	4ffc <printf>
     ea6:	4620      	mov	r0, r4
     ea8:	bd38      	pop	{r3, r4, r5, pc}
     eaa:	bf00      	nop
     eac:	000076a0 	.word	0x000076a0
     eb0:	00007e76 	.word	0x00007e76
     eb4:	00007e9f 	.word	0x00007e9f
     eb8:	00007e5e 	.word	0x00007e5e

00000ebc <char_out>:
     ebc:	4b01      	ldr	r3, [pc, #4]	; (ec4 <char_out+0x8>)
     ebe:	681b      	ldr	r3, [r3, #0]
     ec0:	4718      	bx	r3
     ec2:	bf00      	nop
     ec4:	20000000 	.word	0x20000000

00000ec8 <__printk_hook_install>:
     ec8:	4b01      	ldr	r3, [pc, #4]	; (ed0 <__printk_hook_install+0x8>)
     eca:	6018      	str	r0, [r3, #0]
     ecc:	4770      	bx	lr
     ece:	bf00      	nop
     ed0:	20000000 	.word	0x20000000

00000ed4 <vprintk>:
     ed4:	b530      	push	{r4, r5, lr}
     ed6:	b085      	sub	sp, #20
     ed8:	4604      	mov	r4, r0
     eda:	460d      	mov	r5, r1
     edc:	2210      	movs	r2, #16
     ede:	2100      	movs	r1, #0
     ee0:	4668      	mov	r0, sp
     ee2:	f006 f9a3 	bl	722c <memset>
     ee6:	2302      	movs	r3, #2
     ee8:	f88d 3002 	strb.w	r3, [sp, #2]
     eec:	4b04      	ldr	r3, [pc, #16]	; (f00 <vprintk+0x2c>)
     eee:	462a      	mov	r2, r5
     ef0:	4621      	mov	r1, r4
     ef2:	4668      	mov	r0, sp
     ef4:	9301      	str	r3, [sp, #4]
     ef6:	f004 f959 	bl	51ac <__d_vfprintf>
     efa:	b005      	add	sp, #20
     efc:	bd30      	pop	{r4, r5, pc}
     efe:	bf00      	nop
     f00:	00000ebd 	.word	0x00000ebd

00000f04 <z_thread_entry>:
     f04:	b580      	push	{r7, lr}
     f06:	4605      	mov	r5, r0
     f08:	460e      	mov	r6, r1
     f0a:	4617      	mov	r7, r2
     f0c:	4698      	mov	r8, r3
     f0e:	f003 fe89 	bl	4c24 <z_impl_k_sched_current_thread_query>
     f12:	4603      	mov	r3, r0
     f14:	f006 fb58 	bl	75c8 <__aeabi_read_tp>
     f18:	4604      	mov	r4, r0
     f1a:	f8df 9018 	ldr.w	r9, [pc, #24]	; f34 <z_thread_entry+0x30>
     f1e:	4642      	mov	r2, r8
     f20:	f849 3000 	str.w	r3, [r9, r0]
     f24:	4639      	mov	r1, r7
     f26:	4630      	mov	r0, r6
     f28:	47a8      	blx	r5
     f2a:	f854 0009 	ldr.w	r0, [r4, r9]
     f2e:	f000 fab3 	bl	1498 <z_impl_k_thread_abort>
     f32:	bf00      	nop
     f34:	00000008 	.word	0x00000008

00000f38 <process_event>:
     f38:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
     f3c:	8b05      	ldrh	r5, [r0, #24]
     f3e:	4604      	mov	r4, r0
     f40:	0728      	lsls	r0, r5, #28
     f42:	4690      	mov	r8, r2
     f44:	d411      	bmi.n	f6a <process_event+0x32>
     f46:	2902      	cmp	r1, #2
     f48:	f005 0507 	and.w	r5, r5, #7
     f4c:	f040 80cc 	bne.w	10e8 <process_event+0x1b0>
     f50:	4620      	mov	r0, r4
     f52:	f005 fa74 	bl	643e <process_recheck>
     f56:	b178      	cbz	r0, f78 <process_event+0x40>
     f58:	3801      	subs	r0, #1
     f5a:	8b21      	ldrh	r1, [r4, #24]
     f5c:	2804      	cmp	r0, #4
     f5e:	d811      	bhi.n	f84 <process_event+0x4c>
     f60:	e8df f000 	tbb	[pc, r0]
     f64:	856d10c2 	.word	0x856d10c2
     f68:	95          	.byte	0x95
     f69:	00          	.byte	0x00
     f6a:	2901      	cmp	r1, #1
     f6c:	bf0c      	ite	eq
     f6e:	f045 0510 	orreq.w	r5, r5, #16
     f72:	f045 0520 	orrne.w	r5, r5, #32
     f76:	8325      	strh	r5, [r4, #24]
     f78:	f388 8811 	msr	BASEPRI, r8
     f7c:	f3bf 8f6f 	isb	sy
     f80:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
     f84:	f001 0a07 	and.w	sl, r1, #7
     f88:	45aa      	cmp	sl, r5
     f8a:	f000 80a5 	beq.w	10d8 <process_event+0x1a0>
     f8e:	2700      	movs	r7, #0
     f90:	46b9      	mov	r9, r7
     f92:	463e      	mov	r6, r7
     f94:	68a3      	ldr	r3, [r4, #8]
     f96:	2b00      	cmp	r3, #0
     f98:	f000 80bc 	beq.w	1114 <process_event+0x1dc>
     f9c:	f041 0108 	orr.w	r1, r1, #8
     fa0:	8321      	strh	r1, [r4, #24]
     fa2:	f388 8811 	msr	BASEPRI, r8
     fa6:	f3bf 8f6f 	isb	sy
     faa:	68a1      	ldr	r1, [r4, #8]
     fac:	2900      	cmp	r1, #0
     fae:	f000 80ba 	beq.w	1126 <process_event+0x1ee>
     fb2:	680d      	ldr	r5, [r1, #0]
     fb4:	2900      	cmp	r1, #0
     fb6:	f000 80b6 	beq.w	1126 <process_event+0x1ee>
     fba:	4633      	mov	r3, r6
     fbc:	4652      	mov	r2, sl
     fbe:	4620      	mov	r0, r4
     fc0:	f8d1 8004 	ldr.w	r8, [r1, #4]
     fc4:	47c0      	blx	r8
     fc6:	2d00      	cmp	r5, #0
     fc8:	d076      	beq.n	10b8 <process_event+0x180>
     fca:	682b      	ldr	r3, [r5, #0]
     fcc:	4629      	mov	r1, r5
     fce:	461d      	mov	r5, r3
     fd0:	e7f0      	b.n	fb4 <process_event+0x7c>
     fd2:	f001 0307 	and.w	r3, r1, #7
     fd6:	1f5a      	subs	r2, r3, #5
     fd8:	2a01      	cmp	r2, #1
     fda:	d81b      	bhi.n	1014 <process_event+0xdc>
     fdc:	2200      	movs	r2, #0
     fde:	f021 0107 	bic.w	r1, r1, #7
     fe2:	2b06      	cmp	r3, #6
     fe4:	6827      	ldr	r7, [r4, #0]
     fe6:	b289      	uxth	r1, r1
     fe8:	e9c4 2200 	strd	r2, r2, [r4]
     fec:	d109      	bne.n	1002 <process_event+0xca>
     fee:	463b      	mov	r3, r7
     ff0:	e003      	b.n	ffa <process_event+0xc2>
     ff2:	8b62      	ldrh	r2, [r4, #26]
     ff4:	3201      	adds	r2, #1
     ff6:	8362      	strh	r2, [r4, #26]
     ff8:	681b      	ldr	r3, [r3, #0]
     ffa:	2b00      	cmp	r3, #0
     ffc:	d1f9      	bne.n	ff2 <process_event+0xba>
     ffe:	f041 0102 	orr.w	r1, r1, #2
    1002:	4620      	mov	r0, r4
    1004:	8321      	strh	r1, [r4, #24]
    1006:	f005 fa1a 	bl	643e <process_recheck>
    100a:	2800      	cmp	r0, #0
    100c:	d07a      	beq.n	1104 <process_event+0x1cc>
    100e:	f041 0120 	orr.w	r1, r1, #32
    1012:	e076      	b.n	1102 <process_event+0x1ca>
    1014:	2b04      	cmp	r3, #4
    1016:	d10a      	bne.n	102e <process_event+0xf6>
    1018:	f021 0107 	bic.w	r1, r1, #7
    101c:	b289      	uxth	r1, r1
    101e:	4620      	mov	r0, r4
    1020:	8321      	strh	r1, [r4, #24]
    1022:	f005 fa0c 	bl	643e <process_recheck>
    1026:	b110      	cbz	r0, 102e <process_event+0xf6>
    1028:	f041 0120 	orr.w	r1, r1, #32
    102c:	8321      	strh	r1, [r4, #24]
    102e:	8b21      	ldrh	r1, [r4, #24]
    1030:	f001 0a07 	and.w	sl, r1, #7
    1034:	45aa      	cmp	sl, r5
    1036:	d04f      	beq.n	10d8 <process_event+0x1a0>
    1038:	2700      	movs	r7, #0
    103a:	46b9      	mov	r9, r7
    103c:	e7aa      	b.n	f94 <process_event+0x5c>
    103e:	6923      	ldr	r3, [r4, #16]
    1040:	f021 0107 	bic.w	r1, r1, #7
    1044:	f041 0106 	orr.w	r1, r1, #6
    1048:	2d06      	cmp	r5, #6
    104a:	f8d3 9000 	ldr.w	r9, [r3]
    104e:	8321      	strh	r1, [r4, #24]
    1050:	d12d      	bne.n	10ae <process_event+0x176>
    1052:	f1b9 0f00 	cmp.w	r9, #0
    1056:	d03f      	beq.n	10d8 <process_event+0x1a0>
    1058:	f041 0108 	orr.w	r1, r1, #8
    105c:	8321      	strh	r1, [r4, #24]
    105e:	f388 8811 	msr	BASEPRI, r8
    1062:	f3bf 8f6f 	isb	sy
    1066:	4620      	mov	r0, r4
    1068:	4939      	ldr	r1, [pc, #228]	; (1150 <process_event+0x218>)
    106a:	47c8      	blx	r9
    106c:	e029      	b.n	10c2 <process_event+0x18a>
    106e:	f021 0107 	bic.w	r1, r1, #7
    1072:	6923      	ldr	r3, [r4, #16]
    1074:	f041 0104 	orr.w	r1, r1, #4
    1078:	b289      	uxth	r1, r1
    107a:	2d04      	cmp	r5, #4
    107c:	f8d3 9004 	ldr.w	r9, [r3, #4]
    1080:	8321      	strh	r1, [r4, #24]
    1082:	d0e6      	beq.n	1052 <process_event+0x11a>
    1084:	2700      	movs	r7, #0
    1086:	f04f 0a04 	mov.w	sl, #4
    108a:	463e      	mov	r6, r7
    108c:	e782      	b.n	f94 <process_event+0x5c>
    108e:	f021 0107 	bic.w	r1, r1, #7
    1092:	6923      	ldr	r3, [r4, #16]
    1094:	f041 0105 	orr.w	r1, r1, #5
    1098:	b289      	uxth	r1, r1
    109a:	2d05      	cmp	r5, #5
    109c:	f8d3 9008 	ldr.w	r9, [r3, #8]
    10a0:	8321      	strh	r1, [r4, #24]
    10a2:	d0d6      	beq.n	1052 <process_event+0x11a>
    10a4:	2700      	movs	r7, #0
    10a6:	f04f 0a05 	mov.w	sl, #5
    10aa:	463e      	mov	r6, r7
    10ac:	e772      	b.n	f94 <process_event+0x5c>
    10ae:	2700      	movs	r7, #0
    10b0:	f04f 0a06 	mov.w	sl, #6
    10b4:	463e      	mov	r6, r7
    10b6:	e76d      	b.n	f94 <process_event+0x5c>
    10b8:	462b      	mov	r3, r5
    10ba:	e787      	b.n	fcc <process_event+0x94>
    10bc:	f1b9 0f00 	cmp.w	r9, #0
    10c0:	d1d1      	bne.n	1066 <process_event+0x12e>
    10c2:	f3ef 8811 	mrs	r8, BASEPRI
    10c6:	2320      	movs	r3, #32
    10c8:	f383 8812 	msr	BASEPRI_MAX, r3
    10cc:	f3bf 8f6f 	isb	sy
    10d0:	8b23      	ldrh	r3, [r4, #24]
    10d2:	f023 0308 	bic.w	r3, r3, #8
    10d6:	8323      	strh	r3, [r4, #24]
    10d8:	8b25      	ldrh	r5, [r4, #24]
    10da:	06ea      	lsls	r2, r5, #27
    10dc:	d52e      	bpl.n	113c <process_event+0x204>
    10de:	f025 0310 	bic.w	r3, r5, #16
    10e2:	8323      	strh	r3, [r4, #24]
    10e4:	f005 0507 	and.w	r5, r5, #7
    10e8:	6966      	ldr	r6, [r4, #20]
    10ea:	8b21      	ldrh	r1, [r4, #24]
    10ec:	2e00      	cmp	r6, #0
    10ee:	f6bf af70 	bge.w	fd2 <process_event+0x9a>
    10f2:	2300      	movs	r3, #0
    10f4:	6827      	ldr	r7, [r4, #0]
    10f6:	e9c4 3300 	strd	r3, r3, [r4]
    10fa:	f021 0107 	bic.w	r1, r1, #7
    10fe:	f041 0101 	orr.w	r1, r1, #1
    1102:	8321      	strh	r1, [r4, #24]
    1104:	8b21      	ldrh	r1, [r4, #24]
    1106:	f04f 0900 	mov.w	r9, #0
    110a:	f001 0a07 	and.w	sl, r1, #7
    110e:	45aa      	cmp	sl, r5
    1110:	f47f af40 	bne.w	f94 <process_event+0x5c>
    1114:	2f00      	cmp	r7, #0
    1116:	d09c      	beq.n	1052 <process_event+0x11a>
    1118:	f041 0108 	orr.w	r1, r1, #8
    111c:	8321      	strh	r1, [r4, #24]
    111e:	f388 8811 	msr	BASEPRI, r8
    1122:	f3bf 8f6f 	isb	sy
    1126:	2f00      	cmp	r7, #0
    1128:	d0c8      	beq.n	10bc <process_event+0x184>
    112a:	683d      	ldr	r5, [r7, #0]
    112c:	4639      	mov	r1, r7
    112e:	4633      	mov	r3, r6
    1130:	4652      	mov	r2, sl
    1132:	4620      	mov	r0, r4
    1134:	f005 f9af 	bl	6496 <notify_one>
    1138:	462f      	mov	r7, r5
    113a:	e7f4      	b.n	1126 <process_event+0x1ee>
    113c:	06ab      	lsls	r3, r5, #26
    113e:	f57f af1b 	bpl.w	f78 <process_event+0x40>
    1142:	f025 0320 	bic.w	r3, r5, #32
    1146:	8323      	strh	r3, [r4, #24]
    1148:	f005 0507 	and.w	r5, r5, #7
    114c:	e700      	b.n	f50 <process_event+0x18>
    114e:	bf00      	nop
    1150:	000064c3 	.word	0x000064c3

00001154 <mem_attr_get_regions>:
    1154:	4b01      	ldr	r3, [pc, #4]	; (115c <mem_attr_get_regions+0x8>)
    1156:	6003      	str	r3, [r0, #0]
    1158:	2000      	movs	r0, #0
    115a:	4770      	bx	lr
    115c:	00007b78 	.word	0x00007b78

00001160 <z_SysNmiOnReset>:
    1160:	bf30      	wfi
    1162:	f7ff bffd 	b.w	1160 <z_SysNmiOnReset>
    1166:	bf00      	nop

00001168 <arch_tls_stack_setup>:
    1168:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    116c:	4605      	mov	r5, r0
    116e:	4e0b      	ldr	r6, [pc, #44]	; (119c <arch_tls_stack_setup+0x34>)
    1170:	f8df 802c 	ldr.w	r8, [pc, #44]	; 11a0 <arch_tls_stack_setup+0x38>
    1174:	4632      	mov	r2, r6
    1176:	eb06 0708 	add.w	r7, r6, r8
    117a:	1bcc      	subs	r4, r1, r7
    117c:	4620      	mov	r0, r4
    117e:	4909      	ldr	r1, [pc, #36]	; (11a4 <arch_tls_stack_setup+0x3c>)
    1180:	f006 f847 	bl	7212 <memcpy>
    1184:	19a0      	adds	r0, r4, r6
    1186:	4642      	mov	r2, r8
    1188:	2100      	movs	r1, #0
    118a:	3c08      	subs	r4, #8
    118c:	f006 f84e 	bl	722c <memset>
    1190:	672c      	str	r4, [r5, #112]	; 0x70
    1192:	f107 0008 	add.w	r0, r7, #8
    1196:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    119a:	bf00      	nop
    119c:	00000000 	.word	0x00000000
    11a0:	00000004 	.word	0x00000004
    11a4:	000078dc 	.word	0x000078dc

000011a8 <z_arm_exc_exit>:
    11a8:	4a07      	ldr	r2, [pc, #28]	; (11c8 <_image_ram_size+0x8>)
    11aa:	6893      	ldr	r3, [r2, #8]
    11ac:	f993 100e 	ldrsb.w	r1, [r3, #14]
    11b0:	2900      	cmp	r1, #0
    11b2:	db07      	blt.n	11c4 <_image_ram_size+0x4>
    11b4:	6952      	ldr	r2, [r2, #20]
    11b6:	4293      	cmp	r3, r2
    11b8:	bf1f      	itttt	ne
    11ba:	4a04      	ldrne	r2, [pc, #16]	; (11cc <_image_ram_size+0xc>)
    11bc:	6853      	ldrne	r3, [r2, #4]
    11be:	f043 5380 	orrne.w	r3, r3, #268435456	; 0x10000000
    11c2:	6053      	strne	r3, [r2, #4]
    11c4:	4770      	bx	lr
    11c6:	bf00      	nop
    11c8:	20000410 	.word	0x20000410
    11cc:	e000ed00 	.word	0xe000ed00

000011d0 <usage_fault.constprop.0>:
    11d0:	4b15      	ldr	r3, [pc, #84]	; (1228 <usage_fault.constprop.0+0x58>)
    11d2:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    11d4:	f012 7f00 	tst.w	r2, #33554432	; 0x2000000
    11d8:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    11da:	bf14      	ite	ne
    11dc:	201e      	movne	r0, #30
    11de:	201d      	moveq	r0, #29
    11e0:	f012 7f80 	tst.w	r2, #16777216	; 0x1000000
    11e4:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    11e6:	bf18      	it	ne
    11e8:	201f      	movne	r0, #31
    11ea:	f412 1f80 	tst.w	r2, #1048576	; 0x100000
    11ee:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    11f0:	bf18      	it	ne
    11f2:	2002      	movne	r0, #2
    11f4:	f412 2f00 	tst.w	r2, #524288	; 0x80000
    11f8:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    11fa:	bf18      	it	ne
    11fc:	2021      	movne	r0, #33	; 0x21
    11fe:	f412 2f80 	tst.w	r2, #262144	; 0x40000
    1202:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    1204:	bf18      	it	ne
    1206:	2022      	movne	r0, #34	; 0x22
    1208:	f412 3f00 	tst.w	r2, #131072	; 0x20000
    120c:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    120e:	bf18      	it	ne
    1210:	2023      	movne	r0, #35	; 0x23
    1212:	f412 3f80 	tst.w	r2, #65536	; 0x10000
    1216:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    1218:	bf18      	it	ne
    121a:	2024      	movne	r0, #36	; 0x24
    121c:	ea6f 4202 	mvn.w	r2, r2, lsl #16
    1220:	ea6f 4212 	mvn.w	r2, r2, lsr #16
    1224:	629a      	str	r2, [r3, #40]	; 0x28
    1226:	4770      	bx	lr
    1228:	e000ed00 	.word	0xe000ed00

0000122c <bus_fault.constprop.0>:
    122c:	b510      	push	{r4, lr}
    122e:	4b19      	ldr	r3, [pc, #100]	; (1294 <bus_fault.constprop.0+0x68>)
    1230:	4602      	mov	r2, r0
    1232:	6a98      	ldr	r0, [r3, #40]	; 0x28
    1234:	6a9c      	ldr	r4, [r3, #40]	; 0x28
    1236:	f410 5f80 	tst.w	r0, #4096	; 0x1000
    123a:	bf14      	ite	ne
    123c:	2017      	movne	r0, #23
    123e:	2016      	moveq	r0, #22
    1240:	f414 6f00 	tst.w	r4, #2048	; 0x800
    1244:	6a9c      	ldr	r4, [r3, #40]	; 0x28
    1246:	bf18      	it	ne
    1248:	2018      	movne	r0, #24
    124a:	05a4      	lsls	r4, r4, #22
    124c:	d509      	bpl.n	1262 <bus_fault.constprop.0+0x36>
    124e:	6b98      	ldr	r0, [r3, #56]	; 0x38
    1250:	6a98      	ldr	r0, [r3, #40]	; 0x28
    1252:	0400      	lsls	r0, r0, #16
    1254:	d504      	bpl.n	1260 <bus_fault.constprop.0+0x34>
    1256:	b11a      	cbz	r2, 1260 <bus_fault.constprop.0+0x34>
    1258:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    125a:	f422 4200 	bic.w	r2, r2, #32768	; 0x8000
    125e:	629a      	str	r2, [r3, #40]	; 0x28
    1260:	2019      	movs	r0, #25
    1262:	4b0c      	ldr	r3, [pc, #48]	; (1294 <bus_fault.constprop.0+0x68>)
    1264:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    1266:	f412 6f80 	tst.w	r2, #1024	; 0x400
    126a:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    126c:	bf18      	it	ne
    126e:	201a      	movne	r0, #26
    1270:	05d2      	lsls	r2, r2, #23
    1272:	d40c      	bmi.n	128e <bus_fault.constprop.0+0x62>
    1274:	6a9b      	ldr	r3, [r3, #40]	; 0x28
    1276:	f413 5f00 	tst.w	r3, #8192	; 0x2000
    127a:	bf18      	it	ne
    127c:	201c      	movne	r0, #28
    127e:	4a05      	ldr	r2, [pc, #20]	; (1294 <bus_fault.constprop.0+0x68>)
    1280:	6a93      	ldr	r3, [r2, #40]	; 0x28
    1282:	f443 437f 	orr.w	r3, r3, #65280	; 0xff00
    1286:	6293      	str	r3, [r2, #40]	; 0x28
    1288:	2300      	movs	r3, #0
    128a:	700b      	strb	r3, [r1, #0]
    128c:	bd10      	pop	{r4, pc}
    128e:	201b      	movs	r0, #27
    1290:	e7f5      	b.n	127e <bus_fault.constprop.0+0x52>
    1292:	bf00      	nop
    1294:	e000ed00 	.word	0xe000ed00

00001298 <mem_manage_fault.constprop.0>:
    1298:	b510      	push	{r4, lr}
    129a:	4b1c      	ldr	r3, [pc, #112]	; (130c <mem_manage_fault.constprop.0+0x74>)
    129c:	4602      	mov	r2, r0
    129e:	6a98      	ldr	r0, [r3, #40]	; 0x28
    12a0:	6a9c      	ldr	r4, [r3, #40]	; 0x28
    12a2:	f010 0f10 	tst.w	r0, #16
    12a6:	bf14      	ite	ne
    12a8:	2011      	movne	r0, #17
    12aa:	2010      	moveq	r0, #16
    12ac:	f014 0f08 	tst.w	r4, #8
    12b0:	6a9c      	ldr	r4, [r3, #40]	; 0x28
    12b2:	bf18      	it	ne
    12b4:	2012      	movne	r0, #18
    12b6:	07a4      	lsls	r4, r4, #30
    12b8:	d509      	bpl.n	12ce <mem_manage_fault.constprop.0+0x36>
    12ba:	6b58      	ldr	r0, [r3, #52]	; 0x34
    12bc:	6a98      	ldr	r0, [r3, #40]	; 0x28
    12be:	0600      	lsls	r0, r0, #24
    12c0:	d504      	bpl.n	12cc <mem_manage_fault.constprop.0+0x34>
    12c2:	b11a      	cbz	r2, 12cc <mem_manage_fault.constprop.0+0x34>
    12c4:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    12c6:	f022 0280 	bic.w	r2, r2, #128	; 0x80
    12ca:	629a      	str	r2, [r3, #40]	; 0x28
    12cc:	2013      	movs	r0, #19
    12ce:	4b0f      	ldr	r3, [pc, #60]	; (130c <mem_manage_fault.constprop.0+0x74>)
    12d0:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    12d2:	f012 0f01 	tst.w	r2, #1
    12d6:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    12d8:	bf18      	it	ne
    12da:	2014      	movne	r0, #20
    12dc:	f012 0f20 	tst.w	r2, #32
    12e0:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    12e2:	bf18      	it	ne
    12e4:	2015      	movne	r0, #21
    12e6:	06d4      	lsls	r4, r2, #27
    12e8:	bf58      	it	pl
    12ea:	6a9b      	ldrpl	r3, [r3, #40]	; 0x28
    12ec:	4b07      	ldr	r3, [pc, #28]	; (130c <mem_manage_fault.constprop.0+0x74>)
    12ee:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    12f0:	0692      	lsls	r2, r2, #26
    12f2:	bf42      	ittt	mi
    12f4:	6a5a      	ldrmi	r2, [r3, #36]	; 0x24
    12f6:	f422 5200 	bicmi.w	r2, r2, #8192	; 0x2000
    12fa:	625a      	strmi	r2, [r3, #36]	; 0x24
    12fc:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    12fe:	f042 02ff 	orr.w	r2, r2, #255	; 0xff
    1302:	629a      	str	r2, [r3, #40]	; 0x28
    1304:	2300      	movs	r3, #0
    1306:	700b      	strb	r3, [r1, #0]
    1308:	bd10      	pop	{r4, pc}
    130a:	bf00      	nop
    130c:	e000ed00 	.word	0xe000ed00

00001310 <z_arm_fault>:
    1310:	b5f0      	push	{r4, r5, r6, r7, lr}
    1312:	4b47      	ldr	r3, [pc, #284]	; (1430 <z_arm_fault+0x120>)
    1314:	4604      	mov	r4, r0
    1316:	685b      	ldr	r3, [r3, #4]
    1318:	2500      	movs	r5, #0
    131a:	b08b      	sub	sp, #44	; 0x2c
    131c:	f3c3 0308 	ubfx	r3, r3, #0, #9
    1320:	f385 8811 	msr	BASEPRI, r5
    1324:	f3bf 8f6f 	isb	sy
    1328:	f002 407f 	and.w	r0, r2, #4278190080	; 0xff000000
    132c:	f1b0 4f7f 	cmp.w	r0, #4278190080	; 0xff000000
    1330:	d111      	bne.n	1356 <z_arm_fault+0x46>
    1332:	f002 000c 	and.w	r0, r2, #12
    1336:	2808      	cmp	r0, #8
    1338:	d00d      	beq.n	1356 <z_arm_fault+0x46>
    133a:	0710      	lsls	r0, r2, #28
    133c:	bf4c      	ite	mi
    133e:	460c      	movmi	r4, r1
    1340:	2501      	movpl	r5, #1
    1342:	2200      	movs	r2, #0
    1344:	3b03      	subs	r3, #3
    1346:	f88d 2007 	strb.w	r2, [sp, #7]
    134a:	2b03      	cmp	r3, #3
    134c:	d805      	bhi.n	135a <z_arm_fault+0x4a>
    134e:	e8df f003 	tbb	[pc, r3]
    1352:	6224      	.short	0x6224
    1354:	5f66      	.short	0x5f66
    1356:	462c      	mov	r4, r5
    1358:	e7f3      	b.n	1342 <z_arm_fault+0x32>
    135a:	2300      	movs	r3, #0
    135c:	f89d 2007 	ldrb.w	r2, [sp, #7]
    1360:	b9ca      	cbnz	r2, 1396 <z_arm_fault+0x86>
    1362:	ae02      	add	r6, sp, #8
    1364:	f104 0720 	add.w	r7, r4, #32
    1368:	4632      	mov	r2, r6
    136a:	6820      	ldr	r0, [r4, #0]
    136c:	6861      	ldr	r1, [r4, #4]
    136e:	3408      	adds	r4, #8
    1370:	c203      	stmia	r2!, {r0, r1}
    1372:	42bc      	cmp	r4, r7
    1374:	4616      	mov	r6, r2
    1376:	d1f7      	bne.n	1368 <z_arm_fault+0x58>
    1378:	9a09      	ldr	r2, [sp, #36]	; 0x24
    137a:	2d00      	cmp	r5, #0
    137c:	d053      	beq.n	1426 <z_arm_fault+0x116>
    137e:	f3c2 0108 	ubfx	r1, r2, #0, #9
    1382:	b921      	cbnz	r1, 138e <z_arm_fault+0x7e>
    1384:	ea6f 2252 	mvn.w	r2, r2, lsr #9
    1388:	ea6f 2242 	mvn.w	r2, r2, lsl #9
    138c:	9209      	str	r2, [sp, #36]	; 0x24
    138e:	4618      	mov	r0, r3
    1390:	a902      	add	r1, sp, #8
    1392:	f005 f92c 	bl	65ee <z_arm_fatal_error>
    1396:	b00b      	add	sp, #44	; 0x2c
    1398:	bdf0      	pop	{r4, r5, r6, r7, pc}
    139a:	4b25      	ldr	r3, [pc, #148]	; (1430 <z_arm_fault+0x120>)
    139c:	6ada      	ldr	r2, [r3, #44]	; 0x2c
    139e:	0791      	lsls	r1, r2, #30
    13a0:	d4db      	bmi.n	135a <z_arm_fault+0x4a>
    13a2:	6ada      	ldr	r2, [r3, #44]	; 0x2c
    13a4:	2a00      	cmp	r2, #0
    13a6:	dbd8      	blt.n	135a <z_arm_fault+0x4a>
    13a8:	6ada      	ldr	r2, [r3, #44]	; 0x2c
    13aa:	0052      	lsls	r2, r2, #1
    13ac:	d5d5      	bpl.n	135a <z_arm_fault+0x4a>
    13ae:	695a      	ldr	r2, [r3, #20]
    13b0:	69a1      	ldr	r1, [r4, #24]
    13b2:	f442 7280 	orr.w	r2, r2, #256	; 0x100
    13b6:	615a      	str	r2, [r3, #20]
    13b8:	f3bf 8f4f 	dsb	sy
    13bc:	f3bf 8f6f 	isb	sy
    13c0:	695a      	ldr	r2, [r3, #20]
    13c2:	f831 1c02 	ldrh.w	r1, [r1, #-2]
    13c6:	f422 7280 	bic.w	r2, r2, #256	; 0x100
    13ca:	615a      	str	r2, [r3, #20]
    13cc:	f3bf 8f4f 	dsb	sy
    13d0:	f3bf 8f6f 	isb	sy
    13d4:	f64d 7202 	movw	r2, #57090	; 0xdf02
    13d8:	4291      	cmp	r1, r2
    13da:	d009      	beq.n	13f0 <z_arm_fault+0xe0>
    13dc:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    13de:	b2d2      	uxtb	r2, r2
    13e0:	b142      	cbz	r2, 13f4 <z_arm_fault+0xe4>
    13e2:	2001      	movs	r0, #1
    13e4:	f10d 0107 	add.w	r1, sp, #7
    13e8:	f7ff ff56 	bl	1298 <mem_manage_fault.constprop.0>
    13ec:	4603      	mov	r3, r0
    13ee:	e7b5      	b.n	135c <z_arm_fault+0x4c>
    13f0:	6823      	ldr	r3, [r4, #0]
    13f2:	e7b3      	b.n	135c <z_arm_fault+0x4c>
    13f4:	6a9a      	ldr	r2, [r3, #40]	; 0x28
    13f6:	f412 4f7f 	tst.w	r2, #65280	; 0xff00
    13fa:	d005      	beq.n	1408 <z_arm_fault+0xf8>
    13fc:	2001      	movs	r0, #1
    13fe:	f10d 0107 	add.w	r1, sp, #7
    1402:	f7ff ff13 	bl	122c <bus_fault.constprop.0>
    1406:	e7f1      	b.n	13ec <z_arm_fault+0xdc>
    1408:	6a9b      	ldr	r3, [r3, #40]	; 0x28
    140a:	f5b3 3f80 	cmp.w	r3, #65536	; 0x10000
    140e:	d3a4      	bcc.n	135a <z_arm_fault+0x4a>
    1410:	f7ff fede 	bl	11d0 <usage_fault.constprop.0>
    1414:	e7ea      	b.n	13ec <z_arm_fault+0xdc>
    1416:	2000      	movs	r0, #0
    1418:	f10d 0107 	add.w	r1, sp, #7
    141c:	e7e4      	b.n	13e8 <z_arm_fault+0xd8>
    141e:	2000      	movs	r0, #0
    1420:	f10d 0107 	add.w	r1, sp, #7
    1424:	e7ed      	b.n	1402 <z_arm_fault+0xf2>
    1426:	f422 72ff 	bic.w	r2, r2, #510	; 0x1fe
    142a:	f022 0201 	bic.w	r2, r2, #1
    142e:	e7ad      	b.n	138c <z_arm_fault+0x7c>
    1430:	e000ed00 	.word	0xe000ed00

00001434 <z_arm_fault_init>:
    1434:	4b06      	ldr	r3, [pc, #24]	; (1450 <z_arm_fault_init+0x1c>)
    1436:	695a      	ldr	r2, [r3, #20]
    1438:	f042 0210 	orr.w	r2, r2, #16
    143c:	615a      	str	r2, [r3, #20]
    143e:	695a      	ldr	r2, [r3, #20]
    1440:	f442 6280 	orr.w	r2, r2, #1024	; 0x400
    1444:	615a      	str	r2, [r3, #20]
    1446:	695a      	ldr	r2, [r3, #20]
    1448:	f022 0208 	bic.w	r2, r2, #8
    144c:	615a      	str	r2, [r3, #20]
    144e:	4770      	bx	lr
    1450:	e000ed00 	.word	0xe000ed00

00001454 <z_arm_bus_fault>:
    1454:	f3ef 8008 	mrs	r0, MSP
    1458:	f3ef 8109 	mrs	r1, PSP
    145c:	b501      	push	{r0, lr}
    145e:	4672      	mov	r2, lr
    1460:	f7ff ff56 	bl	1310 <z_arm_fault>
    1464:	bd01      	pop	{r0, pc}
    1466:	bf00      	nop

00001468 <__start>:
    1468:	f001 fdc8 	bl	2ffc <SystemInit>
    146c:	2020      	movs	r0, #32
    146e:	f380 8811 	msr	BASEPRI, r0
    1472:	4808      	ldr	r0, [pc, #32]	; (1494 <__start+0x2c>)
    1474:	f44f 6100 	mov.w	r1, #2048	; 0x800
    1478:	1840      	adds	r0, r0, r1
    147a:	f380 8809 	msr	PSP, r0
    147e:	f3ef 8014 	mrs	r0, CONTROL
    1482:	2102      	movs	r1, #2
    1484:	4308      	orrs	r0, r1
    1486:	f380 8814 	msr	CONTROL, r0
    148a:	f3bf 8f6f 	isb	sy
    148e:	f000 f8b3 	bl	15f8 <z_prep_c>
    1492:	0000      	.short	0x0000
    1494:	20000480 	.word	0x20000480

00001498 <z_impl_k_thread_abort>:
    1498:	4b08      	ldr	r3, [pc, #32]	; (14bc <z_impl_k_thread_abort+0x24>)
    149a:	689b      	ldr	r3, [r3, #8]
    149c:	4283      	cmp	r3, r0
    149e:	d10b      	bne.n	14b8 <z_impl_k_thread_abort+0x20>
    14a0:	f3ef 8305 	mrs	r3, IPSR
    14a4:	b143      	cbz	r3, 14b8 <z_impl_k_thread_abort+0x20>
    14a6:	4b06      	ldr	r3, [pc, #24]	; (14c0 <z_impl_k_thread_abort+0x28>)
    14a8:	685a      	ldr	r2, [r3, #4]
    14aa:	f042 5280 	orr.w	r2, r2, #268435456	; 0x10000000
    14ae:	605a      	str	r2, [r3, #4]
    14b0:	6a5a      	ldr	r2, [r3, #36]	; 0x24
    14b2:	f422 4200 	bic.w	r2, r2, #32768	; 0x8000
    14b6:	625a      	str	r2, [r3, #36]	; 0x24
    14b8:	f005 be6e 	b.w	7198 <z_thread_abort>
    14bc:	20000410 	.word	0x20000410
    14c0:	e000ed00 	.word	0xe000ed00

000014c4 <arch_swap>:
    14c4:	f06f 010a 	mvn.w	r1, #10
    14c8:	4a08      	ldr	r2, [pc, #32]	; (14ec <arch_swap+0x28>)
    14ca:	6893      	ldr	r3, [r2, #8]
    14cc:	6799      	str	r1, [r3, #120]	; 0x78
    14ce:	4908      	ldr	r1, [pc, #32]	; (14f0 <arch_swap+0x2c>)
    14d0:	6758      	str	r0, [r3, #116]	; 0x74
    14d2:	684b      	ldr	r3, [r1, #4]
    14d4:	f043 5380 	orr.w	r3, r3, #268435456	; 0x10000000
    14d8:	604b      	str	r3, [r1, #4]
    14da:	2300      	movs	r3, #0
    14dc:	f383 8811 	msr	BASEPRI, r3
    14e0:	f3bf 8f6f 	isb	sy
    14e4:	6893      	ldr	r3, [r2, #8]
    14e6:	6f98      	ldr	r0, [r3, #120]	; 0x78
    14e8:	4770      	bx	lr
    14ea:	bf00      	nop
    14ec:	20000410 	.word	0x20000410
    14f0:	e000ed00 	.word	0xe000ed00

000014f4 <z_arm_pendsv_c>:
    14f4:	f3ef 8311 	mrs	r3, BASEPRI
    14f8:	2320      	movs	r3, #32
    14fa:	f383 8812 	msr	BASEPRI_MAX, r3
    14fe:	f3bf 8f6f 	isb	sy
    1502:	f04f 6100 	mov.w	r1, #134217728	; 0x8000000
    1506:	4a08      	ldr	r2, [pc, #32]	; (1528 <z_arm_pendsv_c+0x34>)
    1508:	6953      	ldr	r3, [r2, #20]
    150a:	6093      	str	r3, [r2, #8]
    150c:	4a07      	ldr	r2, [pc, #28]	; (152c <z_arm_pendsv_c+0x38>)
    150e:	6051      	str	r1, [r2, #4]
    1510:	6f19      	ldr	r1, [r3, #112]	; 0x70
    1512:	4a07      	ldr	r2, [pc, #28]	; (1530 <z_arm_pendsv_c+0x3c>)
    1514:	6011      	str	r1, [r2, #0]
    1516:	2100      	movs	r1, #0
    1518:	6f5a      	ldr	r2, [r3, #116]	; 0x74
    151a:	6759      	str	r1, [r3, #116]	; 0x74
    151c:	f382 8811 	msr	BASEPRI, r2
    1520:	f3bf 8f6f 	isb	sy
    1524:	4770      	bx	lr
    1526:	bf00      	nop
    1528:	20000410 	.word	0x20000410
    152c:	e000ed00 	.word	0xe000ed00
    1530:	2000027c 	.word	0x2000027c

00001534 <z_arm_pendsv>:
    1534:	490e      	ldr	r1, [pc, #56]	; (1570 <z_arm_pendsv+0x3c>)
    1536:	688a      	ldr	r2, [r1, #8]
    1538:	f04f 0030 	mov.w	r0, #48	; 0x30
    153c:	4410      	add	r0, r2
    153e:	f3ef 8c09 	mrs	ip, PSP
    1542:	e880 1ff0 	stmia.w	r0, {r4, r5, r6, r7, r8, r9, sl, fp, ip}
    1546:	4674      	mov	r4, lr
    1548:	4670      	mov	r0, lr
    154a:	f7ff ffd3 	bl	14f4 <z_arm_pendsv_c>
    154e:	46a6      	mov	lr, r4
    1550:	4907      	ldr	r1, [pc, #28]	; (1570 <z_arm_pendsv+0x3c>)
    1552:	688a      	ldr	r2, [r1, #8]
    1554:	f102 0030 	add.w	r0, r2, #48	; 0x30
    1558:	e890 1ff0 	ldmia.w	r0, {r4, r5, r6, r7, r8, r9, sl, fp, ip}
    155c:	f38c 8809 	msr	PSP, ip
    1560:	f102 0000 	add.w	r0, r2, #0
    1564:	b504      	push	{r2, lr}
    1566:	f005 f857 	bl	6618 <configure_builtin_stack_guard>
    156a:	e8bd 4004 	ldmia.w	sp!, {r2, lr}
    156e:	4770      	bx	lr
    1570:	20000410 	.word	0x20000410

00001574 <z_arm_svc>:
    1574:	f01e 0f04 	tst.w	lr, #4
    1578:	bf0c      	ite	eq
    157a:	f3ef 8008 	mrseq	r0, MSP
    157e:	f3ef 8009 	mrsne	r0, PSP
    1582:	6981      	ldr	r1, [r0, #24]
    1584:	f811 1c02 	ldrb.w	r1, [r1, #-2]
    1588:	2902      	cmp	r1, #2
    158a:	d0ff      	beq.n	158c <_oops>

0000158c <_oops>:
    158c:	b501      	push	{r0, lr}
    158e:	f005 f834 	bl	65fa <z_do_kernel_oops>
    1592:	bd01      	pop	{r0, pc}

00001594 <arch_irq_enable>:
    1594:	b240      	sxtb	r0, r0
    1596:	2800      	cmp	r0, #0
    1598:	db07      	blt.n	15aa <arch_irq_enable+0x16>
    159a:	2301      	movs	r3, #1
    159c:	0941      	lsrs	r1, r0, #5
    159e:	4a03      	ldr	r2, [pc, #12]	; (15ac <arch_irq_enable+0x18>)
    15a0:	f000 001f 	and.w	r0, r0, #31
    15a4:	4083      	lsls	r3, r0
    15a6:	f842 3021 	str.w	r3, [r2, r1, lsl #2]
    15aa:	4770      	bx	lr
    15ac:	e000e100 	.word	0xe000e100

000015b0 <arch_irq_is_enabled>:
    15b0:	4b05      	ldr	r3, [pc, #20]	; (15c8 <arch_irq_is_enabled+0x18>)
    15b2:	0942      	lsrs	r2, r0, #5
    15b4:	f853 2022 	ldr.w	r2, [r3, r2, lsl #2]
    15b8:	2301      	movs	r3, #1
    15ba:	f000 001f 	and.w	r0, r0, #31
    15be:	fa03 f000 	lsl.w	r0, r3, r0
    15c2:	4010      	ands	r0, r2
    15c4:	4770      	bx	lr
    15c6:	bf00      	nop
    15c8:	e000e100 	.word	0xe000e100

000015cc <z_arm_irq_priority_set>:
    15cc:	b240      	sxtb	r0, r0
    15ce:	2800      	cmp	r0, #0
    15d0:	f101 0101 	add.w	r1, r1, #1
    15d4:	bfac      	ite	ge
    15d6:	f100 4060 	addge.w	r0, r0, #3758096384	; 0xe0000000
    15da:	4b06      	ldrlt	r3, [pc, #24]	; (15f4 <z_arm_irq_priority_set+0x28>)
    15dc:	ea4f 1141 	mov.w	r1, r1, lsl #5
    15e0:	b2c9      	uxtb	r1, r1
    15e2:	bfab      	itete	ge
    15e4:	f500 4061 	addge.w	r0, r0, #57600	; 0xe100
    15e8:	f000 000f 	andlt.w	r0, r0, #15
    15ec:	f880 1300 	strbge.w	r1, [r0, #768]	; 0x300
    15f0:	5419      	strblt	r1, [r3, r0]
    15f2:	4770      	bx	lr
    15f4:	e000ed14 	.word	0xe000ed14

000015f8 <z_prep_c>:
    15f8:	4a0f      	ldr	r2, [pc, #60]	; (1638 <z_prep_c+0x40>)
    15fa:	b508      	push	{r3, lr}
    15fc:	4b0f      	ldr	r3, [pc, #60]	; (163c <z_prep_c+0x44>)
    15fe:	f022 027f 	bic.w	r2, r2, #127	; 0x7f
    1602:	609a      	str	r2, [r3, #8]
    1604:	f3bf 8f4f 	dsb	sy
    1608:	f3bf 8f6f 	isb	sy
    160c:	f8d3 2088 	ldr.w	r2, [r3, #136]	; 0x88
    1610:	f422 0270 	bic.w	r2, r2, #15728640	; 0xf00000
    1614:	f8c3 2088 	str.w	r2, [r3, #136]	; 0x88
    1618:	f3ef 8314 	mrs	r3, CONTROL
    161c:	f023 0304 	bic.w	r3, r3, #4
    1620:	f383 8814 	msr	CONTROL, r3
    1624:	f3bf 8f6f 	isb	sy
    1628:	f002 ff0e 	bl	4448 <z_bss_zero>
    162c:	f003 fb86 	bl	4d3c <z_data_copy>
    1630:	f000 f84c 	bl	16cc <z_arm_interrupt_init>
    1634:	f002 ff48 	bl	44c8 <z_cstart>
    1638:	00000000 	.word	0x00000000
    163c:	e000ed00 	.word	0xe000ed00

00001640 <arch_new_thread>:
    1640:	f842 3c20 	str.w	r3, [r2, #-32]
    1644:	9b00      	ldr	r3, [sp, #0]
    1646:	490b      	ldr	r1, [pc, #44]	; (1674 <arch_new_thread+0x34>)
    1648:	f842 3c1c 	str.w	r3, [r2, #-28]
    164c:	9b01      	ldr	r3, [sp, #4]
    164e:	f021 0101 	bic.w	r1, r1, #1
    1652:	f842 3c18 	str.w	r3, [r2, #-24]
    1656:	9b02      	ldr	r3, [sp, #8]
    1658:	f842 1c08 	str.w	r1, [r2, #-8]
    165c:	f842 3c14 	str.w	r3, [r2, #-20]
    1660:	f04f 7380 	mov.w	r3, #16777216	; 0x1000000
    1664:	f842 3c04 	str.w	r3, [r2, #-4]
    1668:	2300      	movs	r3, #0
    166a:	3a20      	subs	r2, #32
    166c:	6502      	str	r2, [r0, #80]	; 0x50
    166e:	6743      	str	r3, [r0, #116]	; 0x74
    1670:	4770      	bx	lr
    1672:	bf00      	nop
    1674:	00000f05 	.word	0x00000f05

00001678 <arch_switch_to_main_thread>:
    1678:	b500      	push	{lr}
    167a:	4b0d      	ldr	r3, [pc, #52]	; (16b0 <arch_switch_to_main_thread+0x38>)
    167c:	4615      	mov	r5, r2
    167e:	6098      	str	r0, [r3, #8]
    1680:	6f02      	ldr	r2, [r0, #112]	; 0x70
    1682:	4b0c      	ldr	r3, [pc, #48]	; (16b4 <arch_switch_to_main_thread+0x3c>)
    1684:	460e      	mov	r6, r1
    1686:	601a      	str	r2, [r3, #0]
    1688:	6e03      	ldr	r3, [r0, #96]	; 0x60
    168a:	f383 880b 	msr	PSPLIM, r3
    168e:	462c      	mov	r4, r5
    1690:	f386 8809 	msr	PSP, r6
    1694:	f04f 0000 	mov.w	r0, #0
    1698:	4b07      	ldr	r3, [pc, #28]	; (16b8 <arch_switch_to_main_thread+0x40>)
    169a:	4798      	blx	r3
    169c:	4620      	mov	r0, r4
    169e:	f04f 0100 	mov.w	r1, #0
    16a2:	f04f 0200 	mov.w	r2, #0
    16a6:	f04f 0300 	mov.w	r3, #0
    16aa:	4c04      	ldr	r4, [pc, #16]	; (16bc <arch_switch_to_main_thread+0x44>)
    16ac:	4720      	bx	r4
    16ae:	bf00      	nop
    16b0:	20000410 	.word	0x20000410
    16b4:	2000027c 	.word	0x2000027c
    16b8:	00006621 	.word	0x00006621
    16bc:	00000f05 	.word	0x00000f05

000016c0 <z_arm_cpu_idle_init>:
    16c0:	2210      	movs	r2, #16
    16c2:	4b01      	ldr	r3, [pc, #4]	; (16c8 <z_arm_cpu_idle_init+0x8>)
    16c4:	611a      	str	r2, [r3, #16]
    16c6:	4770      	bx	lr
    16c8:	e000ed00 	.word	0xe000ed00

000016cc <z_arm_interrupt_init>:
    16cc:	2300      	movs	r3, #0
    16ce:	2120      	movs	r1, #32
    16d0:	4803      	ldr	r0, [pc, #12]	; (16e0 <z_arm_interrupt_init+0x14>)
    16d2:	18c2      	adds	r2, r0, r3
    16d4:	3301      	adds	r3, #1
    16d6:	2b45      	cmp	r3, #69	; 0x45
    16d8:	f882 1300 	strb.w	r1, [r2, #768]	; 0x300
    16dc:	d1f9      	bne.n	16d2 <z_arm_interrupt_init+0x6>
    16de:	4770      	bx	lr
    16e0:	e000e100 	.word	0xe000e100

000016e4 <_isr_wrapper>:
    16e4:	b508      	push	{r3, lr}
    16e6:	f3ef 8305 	mrs	r3, IPSR
    16ea:	4a06      	ldr	r2, [pc, #24]	; (1704 <_isr_wrapper+0x20>)
    16ec:	3b10      	subs	r3, #16
    16ee:	eb02 01c3 	add.w	r1, r2, r3, lsl #3
    16f2:	f852 0033 	ldr.w	r0, [r2, r3, lsl #3]
    16f6:	6849      	ldr	r1, [r1, #4]
    16f8:	4788      	blx	r1
    16fa:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
    16fe:	f7ff bd53 	b.w	11a8 <z_arm_exc_exit>
    1702:	bf00      	nop
    1704:	000076b4 	.word	0x000076b4

00001708 <z_arm_configure_static_mpu_regions>:
    1708:	b51f      	push	{r0, r1, r2, r3, r4, lr}
    170a:	4c09      	ldr	r4, [pc, #36]	; (1730 <z_arm_configure_static_mpu_regions+0x28>)
    170c:	4a09      	ldr	r2, [pc, #36]	; (1734 <z_arm_configure_static_mpu_regions+0x2c>)
    170e:	4623      	mov	r3, r4
    1710:	2101      	movs	r1, #1
    1712:	4809      	ldr	r0, [pc, #36]	; (1738 <z_arm_configure_static_mpu_regions+0x30>)
    1714:	f000 f8fa 	bl	190c <arm_core_mpu_configure_static_mpu_regions>
    1718:	2300      	movs	r3, #0
    171a:	9303      	str	r3, [sp, #12]
    171c:	4b07      	ldr	r3, [pc, #28]	; (173c <z_arm_configure_static_mpu_regions+0x34>)
    171e:	2101      	movs	r1, #1
    1720:	1ae4      	subs	r4, r4, r3
    1722:	a801      	add	r0, sp, #4
    1724:	9301      	str	r3, [sp, #4]
    1726:	9402      	str	r4, [sp, #8]
    1728:	f000 f8fa 	bl	1920 <arm_core_mpu_mark_areas_for_dynamic_regions>
    172c:	b004      	add	sp, #16
    172e:	bd10      	pop	{r4, pc}
    1730:	20070000 	.word	0x20070000
    1734:	20000000 	.word	0x20000000
    1738:	00007b78 	.word	0x00007b78
    173c:	200000b4 	.word	0x200000b4

00001740 <region_init>:
    1740:	b510      	push	{r4, lr}
    1742:	7a0c      	ldrb	r4, [r1, #8]
    1744:	680b      	ldr	r3, [r1, #0]
    1746:	f004 021f 	and.w	r2, r4, #31
    174a:	f023 031f 	bic.w	r3, r3, #31
    174e:	431a      	orrs	r2, r3
    1750:	68cb      	ldr	r3, [r1, #12]
    1752:	0964      	lsrs	r4, r4, #5
    1754:	f023 031f 	bic.w	r3, r3, #31
    1758:	4905      	ldr	r1, [pc, #20]	; (1770 <region_init+0x30>)
    175a:	ea43 0344 	orr.w	r3, r3, r4, lsl #1
    175e:	f043 0301 	orr.w	r3, r3, #1
    1762:	f8c1 0098 	str.w	r0, [r1, #152]	; 0x98
    1766:	f8c1 209c 	str.w	r2, [r1, #156]	; 0x9c
    176a:	f8c1 30a0 	str.w	r3, [r1, #160]	; 0xa0
    176e:	bd10      	pop	{r4, pc}
    1770:	e000ed00 	.word	0xe000ed00

00001774 <region_allocate_and_init>:
    1774:	b510      	push	{r4, lr}
    1776:	4b07      	ldr	r3, [pc, #28]	; (1794 <region_allocate_and_init+0x20>)
    1778:	f8d3 3090 	ldr.w	r3, [r3, #144]	; 0x90
    177c:	f3c3 2307 	ubfx	r3, r3, #8, #8
    1780:	3b01      	subs	r3, #1
    1782:	4298      	cmp	r0, r3
    1784:	d802      	bhi.n	178c <region_allocate_and_init+0x18>
    1786:	f7ff ffdb 	bl	1740 <region_init>
    178a:	bd10      	pop	{r4, pc}
    178c:	f06f 0015 	mvn.w	r0, #21
    1790:	e7fb      	b.n	178a <region_allocate_and_init+0x16>
    1792:	bf00      	nop
    1794:	e000ed00 	.word	0xe000ed00

00001798 <mpu_configure_regions_and_partition.constprop.0>:
    1798:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    179c:	460f      	mov	r7, r1
    179e:	4614      	mov	r4, r2
    17a0:	4606      	mov	r6, r0
    17a2:	f04f 0800 	mov.w	r8, #0
    17a6:	4d4d      	ldr	r5, [pc, #308]	; (18dc <mpu_configure_regions_and_partition.constprop.0+0x144>)
    17a8:	b085      	sub	sp, #20
    17aa:	45b8      	cmp	r8, r7
    17ac:	f280 8092 	bge.w	18d4 <mpu_configure_regions_and_partition.constprop.0+0x13c>
    17b0:	f8d6 9004 	ldr.w	r9, [r6, #4]
    17b4:	f1b9 0f00 	cmp.w	r9, #0
    17b8:	d036      	beq.n	1828 <mpu_configure_regions_and_partition.constprop.0+0x90>
    17ba:	f1b9 0f1f 	cmp.w	r9, #31
    17be:	f240 8087 	bls.w	18d0 <mpu_configure_regions_and_partition.constprop.0+0x138>
    17c2:	f019 0f1f 	tst.w	r9, #31
    17c6:	f040 8083 	bne.w	18d0 <mpu_configure_regions_and_partition.constprop.0+0x138>
    17ca:	f8d6 a000 	ldr.w	sl, [r6]
    17ce:	f01a 0f1f 	tst.w	sl, #31
    17d2:	d17d      	bne.n	18d0 <mpu_configure_regions_and_partition.constprop.0+0x138>
    17d4:	4650      	mov	r0, sl
    17d6:	f004 ff5f 	bl	6698 <arm_cmse_mpu_region_get>
    17da:	4683      	mov	fp, r0
    17dc:	eb09 000a 	add.w	r0, r9, sl
    17e0:	3801      	subs	r0, #1
    17e2:	f004 ff59 	bl	6698 <arm_cmse_mpu_region_get>
    17e6:	4583      	cmp	fp, r0
    17e8:	d172      	bne.n	18d0 <mpu_configure_regions_and_partition.constprop.0+0x138>
    17ea:	f11b 0f16 	cmn.w	fp, #22
    17ee:	d06f      	beq.n	18d0 <mpu_configure_regions_and_partition.constprop.0+0x138>
    17f0:	455c      	cmp	r4, fp
    17f2:	dd6d      	ble.n	18d0 <mpu_configure_regions_and_partition.constprop.0+0x138>
    17f4:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
    17f8:	f8d5 109c 	ldr.w	r1, [r5, #156]	; 0x9c
    17fc:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
    1800:	f8d5 30a0 	ldr.w	r3, [r5, #160]	; 0xa0
    1804:	f021 011f 	bic.w	r1, r1, #31
    1808:	f043 0a1f 	orr.w	sl, r3, #31
    180c:	e9d6 3200 	ldrd	r3, r2, [r6]
    1810:	441a      	add	r2, r3
    1812:	4299      	cmp	r1, r3
    1814:	f102 39ff 	add.w	r9, r2, #4294967295	; 0xffffffff
    1818:	d11e      	bne.n	1858 <mpu_configure_regions_and_partition.constprop.0+0xc0>
    181a:	45ca      	cmp	sl, r9
    181c:	d108      	bne.n	1830 <mpu_configure_regions_and_partition.constprop.0+0x98>
    181e:	4631      	mov	r1, r6
    1820:	fa5f f08b 	uxtb.w	r0, fp
    1824:	f004 ff41 	bl	66aa <mpu_configure_region>
    1828:	f108 0801 	add.w	r8, r8, #1
    182c:	360c      	adds	r6, #12
    182e:	e7bc      	b.n	17aa <mpu_configure_regions_and_partition.constprop.0+0x12>
    1830:	4631      	mov	r1, r6
    1832:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
    1836:	f8d5 309c 	ldr.w	r3, [r5, #156]	; 0x9c
    183a:	f022 021f 	bic.w	r2, r2, #31
    183e:	f003 031f 	and.w	r3, r3, #31
    1842:	4313      	orrs	r3, r2
    1844:	f8c5 309c 	str.w	r3, [r5, #156]	; 0x9c
    1848:	b2e0      	uxtb	r0, r4
    184a:	f004 ff2e 	bl	66aa <mpu_configure_region>
    184e:	f110 0f16 	cmn.w	r0, #22
    1852:	d03d      	beq.n	18d0 <mpu_configure_regions_and_partition.constprop.0+0x138>
    1854:	1c44      	adds	r4, r0, #1
    1856:	e7e7      	b.n	1828 <mpu_configure_regions_and_partition.constprop.0+0x90>
    1858:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
    185c:	f8d5 20a0 	ldr.w	r2, [r5, #160]	; 0xa0
    1860:	3b01      	subs	r3, #1
    1862:	f023 031f 	bic.w	r3, r3, #31
    1866:	f002 021f 	and.w	r2, r2, #31
    186a:	4313      	orrs	r3, r2
    186c:	45ca      	cmp	sl, r9
    186e:	4631      	mov	r1, r6
    1870:	b2e0      	uxtb	r0, r4
    1872:	f8c5 30a0 	str.w	r3, [r5, #160]	; 0xa0
    1876:	d0e8      	beq.n	184a <mpu_configure_regions_and_partition.constprop.0+0xb2>
    1878:	f004 ff17 	bl	66aa <mpu_configure_region>
    187c:	f110 0f16 	cmn.w	r0, #22
    1880:	d026      	beq.n	18d0 <mpu_configure_regions_and_partition.constprop.0+0x138>
    1882:	f8c5 b098 	str.w	fp, [r5, #152]	; 0x98
    1886:	f8d5 209c 	ldr.w	r2, [r5, #156]	; 0x9c
    188a:	f89d 3008 	ldrb.w	r3, [sp, #8]
    188e:	f10a 3aff 	add.w	sl, sl, #4294967295	; 0xffffffff
    1892:	f362 0304 	bfi	r3, r2, #0, #5
    1896:	f88d 3008 	strb.w	r3, [sp, #8]
    189a:	f8d5 30a0 	ldr.w	r3, [r5, #160]	; 0xa0
    189e:	f89d 2008 	ldrb.w	r2, [sp, #8]
    18a2:	085b      	lsrs	r3, r3, #1
    18a4:	f363 1247 	bfi	r2, r3, #5, #3
    18a8:	f88d 2008 	strb.w	r2, [sp, #8]
    18ac:	e9d6 3200 	ldrd	r3, r2, [r6]
    18b0:	4413      	add	r3, r2
    18b2:	9300      	str	r3, [sp, #0]
    18b4:	f023 031f 	bic.w	r3, r3, #31
    18b8:	4453      	add	r3, sl
    18ba:	eba3 0309 	sub.w	r3, r3, r9
    18be:	3001      	adds	r0, #1
    18c0:	f023 031f 	bic.w	r3, r3, #31
    18c4:	4669      	mov	r1, sp
    18c6:	b2c0      	uxtb	r0, r0
    18c8:	9303      	str	r3, [sp, #12]
    18ca:	f7ff ff53 	bl	1774 <region_allocate_and_init>
    18ce:	e7be      	b.n	184e <mpu_configure_regions_and_partition.constprop.0+0xb6>
    18d0:	f06f 0415 	mvn.w	r4, #21
    18d4:	4620      	mov	r0, r4
    18d6:	b005      	add	sp, #20
    18d8:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    18dc:	e000ed00 	.word	0xe000ed00

000018e0 <arm_core_mpu_enable>:
    18e0:	2205      	movs	r2, #5
    18e2:	4b04      	ldr	r3, [pc, #16]	; (18f4 <arm_core_mpu_enable+0x14>)
    18e4:	f8c3 2094 	str.w	r2, [r3, #148]	; 0x94
    18e8:	f3bf 8f4f 	dsb	sy
    18ec:	f3bf 8f6f 	isb	sy
    18f0:	4770      	bx	lr
    18f2:	bf00      	nop
    18f4:	e000ed00 	.word	0xe000ed00

000018f8 <arm_core_mpu_disable>:
    18f8:	f3bf 8f5f 	dmb	sy
    18fc:	2200      	movs	r2, #0
    18fe:	4b02      	ldr	r3, [pc, #8]	; (1908 <arm_core_mpu_disable+0x10>)
    1900:	f8c3 2094 	str.w	r2, [r3, #148]	; 0x94
    1904:	4770      	bx	lr
    1906:	bf00      	nop
    1908:	e000ed00 	.word	0xe000ed00

0000190c <arm_core_mpu_configure_static_mpu_regions>:
    190c:	b510      	push	{r4, lr}
    190e:	4c03      	ldr	r4, [pc, #12]	; (191c <arm_core_mpu_configure_static_mpu_regions+0x10>)
    1910:	7822      	ldrb	r2, [r4, #0]
    1912:	f7ff ff41 	bl	1798 <mpu_configure_regions_and_partition.constprop.0>
    1916:	7020      	strb	r0, [r4, #0]
    1918:	bd10      	pop	{r4, pc}
    191a:	bf00      	nop
    191c:	20000464 	.word	0x20000464

00001920 <arm_core_mpu_mark_areas_for_dynamic_regions>:
    1920:	e92d 4ff7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
    1924:	4d29      	ldr	r5, [pc, #164]	; (19cc <arm_core_mpu_mark_areas_for_dynamic_regions+0xac>)
    1926:	468a      	mov	sl, r1
    1928:	4606      	mov	r6, r0
    192a:	f04f 0800 	mov.w	r8, #0
    192e:	46ab      	mov	fp, r5
    1930:	4f27      	ldr	r7, [pc, #156]	; (19d0 <arm_core_mpu_mark_areas_for_dynamic_regions+0xb0>)
    1932:	45d0      	cmp	r8, sl
    1934:	da1b      	bge.n	196e <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
    1936:	f8d6 9004 	ldr.w	r9, [r6, #4]
    193a:	f1b9 0f00 	cmp.w	r9, #0
    193e:	d03f      	beq.n	19c0 <arm_core_mpu_mark_areas_for_dynamic_regions+0xa0>
    1940:	6831      	ldr	r1, [r6, #0]
    1942:	4608      	mov	r0, r1
    1944:	9101      	str	r1, [sp, #4]
    1946:	f004 fea7 	bl	6698 <arm_cmse_mpu_region_get>
    194a:	9901      	ldr	r1, [sp, #4]
    194c:	4604      	mov	r4, r0
    194e:	eb09 0001 	add.w	r0, r9, r1
    1952:	3801      	subs	r0, #1
    1954:	f004 fea0 	bl	6698 <arm_cmse_mpu_region_get>
    1958:	4284      	cmp	r4, r0
    195a:	f04f 0214 	mov.w	r2, #20
    195e:	4b1d      	ldr	r3, [pc, #116]	; (19d4 <arm_core_mpu_mark_areas_for_dynamic_regions+0xb4>)
    1960:	d008      	beq.n	1974 <arm_core_mpu_mark_areas_for_dynamic_regions+0x54>
    1962:	fb02 f308 	mul.w	r3, r2, r8
    1966:	f06f 0215 	mvn.w	r2, #21
    196a:	f84b 2003 	str.w	r2, [fp, r3]
    196e:	b003      	add	sp, #12
    1970:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    1974:	f114 0f16 	cmn.w	r4, #22
    1978:	602c      	str	r4, [r5, #0]
    197a:	d0f8      	beq.n	196e <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
    197c:	7819      	ldrb	r1, [r3, #0]
    197e:	42a1      	cmp	r1, r4
    1980:	ddf5      	ble.n	196e <arm_core_mpu_mark_areas_for_dynamic_regions+0x4e>
    1982:	fb02 b008 	mla	r0, r2, r8, fp
    1986:	f8c7 4098 	str.w	r4, [r7, #152]	; 0x98
    198a:	f8c7 4098 	str.w	r4, [r7, #152]	; 0x98
    198e:	f8d7 409c 	ldr.w	r4, [r7, #156]	; 0x9c
    1992:	f100 0108 	add.w	r1, r0, #8
    1996:	7b00      	ldrb	r0, [r0, #12]
    1998:	f364 0004 	bfi	r0, r4, #0, #5
    199c:	7108      	strb	r0, [r1, #4]
    199e:	f8d7 00a0 	ldr.w	r0, [r7, #160]	; 0xa0
    19a2:	790c      	ldrb	r4, [r1, #4]
    19a4:	0840      	lsrs	r0, r0, #1
    19a6:	f360 1447 	bfi	r4, r0, #5, #3
    19aa:	710c      	strb	r4, [r1, #4]
    19ac:	f8d7 109c 	ldr.w	r1, [r7, #156]	; 0x9c
    19b0:	f021 011f 	bic.w	r1, r1, #31
    19b4:	6069      	str	r1, [r5, #4]
    19b6:	f8d7 10a0 	ldr.w	r1, [r7, #160]	; 0xa0
    19ba:	f021 011f 	bic.w	r1, r1, #31
    19be:	6129      	str	r1, [r5, #16]
    19c0:	f108 0801 	add.w	r8, r8, #1
    19c4:	3514      	adds	r5, #20
    19c6:	360c      	adds	r6, #12
    19c8:	e7b3      	b.n	1932 <arm_core_mpu_mark_areas_for_dynamic_regions+0x12>
    19ca:	bf00      	nop
    19cc:	20000280 	.word	0x20000280
    19d0:	e000ed00 	.word	0xe000ed00
    19d4:	20000464 	.word	0x20000464

000019d8 <z_arm_mpu_init>:
    19d8:	b5f0      	push	{r4, r5, r6, r7, lr}
    19da:	4941      	ldr	r1, [pc, #260]	; (1ae0 <z_arm_mpu_init+0x108>)
    19dc:	4c41      	ldr	r4, [pc, #260]	; (1ae4 <z_arm_mpu_init+0x10c>)
    19de:	f8d1 3090 	ldr.w	r3, [r1, #144]	; 0x90
    19e2:	6825      	ldr	r5, [r4, #0]
    19e4:	f3c3 2307 	ubfx	r3, r3, #8, #8
    19e8:	429d      	cmp	r5, r3
    19ea:	b087      	sub	sp, #28
    19ec:	d875      	bhi.n	1ada <z_arm_mpu_init+0x102>
    19ee:	2000      	movs	r0, #0
    19f0:	f7ff ff82 	bl	18f8 <arm_core_mpu_disable>
    19f4:	4b3c      	ldr	r3, [pc, #240]	; (1ae8 <z_arm_mpu_init+0x110>)
    19f6:	f8c1 30c0 	str.w	r3, [r1, #192]	; 0xc0
    19fa:	4285      	cmp	r5, r0
    19fc:	d116      	bne.n	1a2c <z_arm_mpu_init+0x54>
    19fe:	4c3b      	ldr	r4, [pc, #236]	; (1aec <z_arm_mpu_init+0x114>)
    1a00:	a801      	add	r0, sp, #4
    1a02:	7025      	strb	r5, [r4, #0]
    1a04:	f7ff fba6 	bl	1154 <mem_attr_get_regions>
    1a08:	2500      	movs	r5, #0
    1a0a:	4606      	mov	r6, r0
    1a0c:	4f38      	ldr	r7, [pc, #224]	; (1af0 <z_arm_mpu_init+0x118>)
    1a0e:	42ae      	cmp	r6, r5
    1a10:	d113      	bne.n	1a3a <z_arm_mpu_init+0x62>
    1a12:	2000      	movs	r0, #0
    1a14:	7823      	ldrb	r3, [r4, #0]
    1a16:	4932      	ldr	r1, [pc, #200]	; (1ae0 <z_arm_mpu_init+0x108>)
    1a18:	f8d1 2090 	ldr.w	r2, [r1, #144]	; 0x90
    1a1c:	f3c2 2207 	ubfx	r2, r2, #8, #8
    1a20:	4293      	cmp	r3, r2
    1a22:	db54      	blt.n	1ace <z_arm_mpu_init+0xf6>
    1a24:	f7ff ff5c 	bl	18e0 <arm_core_mpu_enable>
    1a28:	2000      	movs	r0, #0
    1a2a:	e02f      	b.n	1a8c <z_arm_mpu_init+0xb4>
    1a2c:	6861      	ldr	r1, [r4, #4]
    1a2e:	eb01 1100 	add.w	r1, r1, r0, lsl #4
    1a32:	f7ff fe85 	bl	1740 <region_init>
    1a36:	3001      	adds	r0, #1
    1a38:	e7df      	b.n	19fa <z_arm_mpu_init+0x22>
    1a3a:	9901      	ldr	r1, [sp, #4]
    1a3c:	0128      	lsls	r0, r5, #4
    1a3e:	eb01 1305 	add.w	r3, r1, r5, lsl #4
    1a42:	68da      	ldr	r2, [r3, #12]
    1a44:	403a      	ands	r2, r7
    1a46:	f5b2 1f00 	cmp.w	r2, #2097152	; 0x200000
    1a4a:	d021      	beq.n	1a90 <z_arm_mpu_init+0xb8>
    1a4c:	f5b2 0f80 	cmp.w	r2, #4194304	; 0x400000
    1a50:	d02b      	beq.n	1aaa <z_arm_mpu_init+0xd2>
    1a52:	f5b2 1f80 	cmp.w	r2, #1048576	; 0x100000
    1a56:	d138      	bne.n	1aca <z_arm_mpu_init+0xf2>
    1a58:	685a      	ldr	r2, [r3, #4]
    1a5a:	689b      	ldr	r3, [r3, #8]
    1a5c:	5809      	ldr	r1, [r1, r0]
    1a5e:	3b01      	subs	r3, #1
    1a60:	f022 001f 	bic.w	r0, r2, #31
    1a64:	4403      	add	r3, r0
    1a66:	2001      	movs	r0, #1
    1a68:	4684      	mov	ip, r0
    1a6a:	f023 031f 	bic.w	r3, r3, #31
    1a6e:	ea40 104c 	orr.w	r0, r0, ip, lsl #5
    1a72:	e9cd 2102 	strd	r2, r1, [sp, #8]
    1a76:	f88d 0010 	strb.w	r0, [sp, #16]
    1a7a:	a902      	add	r1, sp, #8
    1a7c:	7820      	ldrb	r0, [r4, #0]
    1a7e:	9305      	str	r3, [sp, #20]
    1a80:	f7ff fe78 	bl	1774 <region_allocate_and_init>
    1a84:	2800      	cmp	r0, #0
    1a86:	da1d      	bge.n	1ac4 <z_arm_mpu_init+0xec>
    1a88:	f06f 0015 	mvn.w	r0, #21
    1a8c:	b007      	add	sp, #28
    1a8e:	bdf0      	pop	{r4, r5, r6, r7, pc}
    1a90:	685a      	ldr	r2, [r3, #4]
    1a92:	689b      	ldr	r3, [r3, #8]
    1a94:	5809      	ldr	r1, [r1, r0]
    1a96:	3b01      	subs	r3, #1
    1a98:	f022 001f 	bic.w	r0, r2, #31
    1a9c:	4403      	add	r3, r0
    1a9e:	f04f 0c02 	mov.w	ip, #2
    1aa2:	2001      	movs	r0, #1
    1aa4:	f023 031f 	bic.w	r3, r3, #31
    1aa8:	e7e1      	b.n	1a6e <z_arm_mpu_init+0x96>
    1aaa:	685a      	ldr	r2, [r3, #4]
    1aac:	689b      	ldr	r3, [r3, #8]
    1aae:	5809      	ldr	r1, [r1, r0]
    1ab0:	3b01      	subs	r3, #1
    1ab2:	f022 001f 	bic.w	r0, r2, #31
    1ab6:	4403      	add	r3, r0
    1ab8:	f04f 0c00 	mov.w	ip, #0
    1abc:	2006      	movs	r0, #6
    1abe:	f023 031f 	bic.w	r3, r3, #31
    1ac2:	e7d4      	b.n	1a6e <z_arm_mpu_init+0x96>
    1ac4:	7823      	ldrb	r3, [r4, #0]
    1ac6:	3301      	adds	r3, #1
    1ac8:	7023      	strb	r3, [r4, #0]
    1aca:	3501      	adds	r5, #1
    1acc:	e79f      	b.n	1a0e <z_arm_mpu_init+0x36>
    1ace:	f8c1 3098 	str.w	r3, [r1, #152]	; 0x98
    1ad2:	f8c1 00a0 	str.w	r0, [r1, #160]	; 0xa0
    1ad6:	3301      	adds	r3, #1
    1ad8:	e79e      	b.n	1a18 <z_arm_mpu_init+0x40>
    1ada:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    1ade:	e7d5      	b.n	1a8c <z_arm_mpu_init+0xb4>
    1ae0:	e000ed00 	.word	0xe000ed00
    1ae4:	00007b84 	.word	0x00007b84
    1ae8:	0044ffaa 	.word	0x0044ffaa
    1aec:	20000464 	.word	0x20000464
    1af0:	fff00000 	.word	0xfff00000

00001af4 <z_impl_zephyr_fputc>:
    1af4:	b508      	push	{r3, lr}
    1af6:	4b02      	ldr	r3, [pc, #8]	; (1b00 <z_impl_zephyr_fputc+0xc>)
    1af8:	681b      	ldr	r3, [r3, #0]
    1afa:	4798      	blx	r3
    1afc:	2000      	movs	r0, #0
    1afe:	bd08      	pop	{r3, pc}
    1b00:	20000294 	.word	0x20000294

00001b04 <__stdout_hook_install>:
    1b04:	4b03      	ldr	r3, [pc, #12]	; (1b14 <__stdout_hook_install+0x10>)
    1b06:	4a04      	ldr	r2, [pc, #16]	; (1b18 <__stdout_hook_install+0x14>)
    1b08:	6018      	str	r0, [r3, #0]
    1b0a:	7893      	ldrb	r3, [r2, #2]
    1b0c:	f043 0302 	orr.w	r3, r3, #2
    1b10:	7093      	strb	r3, [r2, #2]
    1b12:	4770      	bx	lr
    1b14:	20000294 	.word	0x20000294
    1b18:	20000004 	.word	0x20000004

00001b1c <malloc_prepare>:
    1b1c:	b508      	push	{r3, lr}
    1b1e:	4906      	ldr	r1, [pc, #24]	; (1b38 <malloc_prepare+0x1c>)
    1b20:	4806      	ldr	r0, [pc, #24]	; (1b3c <malloc_prepare+0x20>)
    1b22:	f021 0107 	bic.w	r1, r1, #7
    1b26:	f1c1 5200 	rsb	r2, r1, #536870912	; 0x20000000
    1b2a:	f502 22e0 	add.w	r2, r2, #458752	; 0x70000
    1b2e:	f004 fc1f 	bl	6370 <sys_heap_init>
    1b32:	2000      	movs	r0, #0
    1b34:	bd08      	pop	{r3, pc}
    1b36:	bf00      	nop
    1b38:	200011c7 	.word	0x200011c7
    1b3c:	20000298 	.word	0x20000298

00001b40 <nrf_gpio_pin_control_select>:
    1b40:	f000 021f 	and.w	r2, r0, #31
    1b44:	0940      	lsrs	r0, r0, #5
    1b46:	d00d      	beq.n	1b64 <nrf_gpio_pin_control_select+0x24>
    1b48:	2801      	cmp	r0, #1
    1b4a:	d10d      	bne.n	1b68 <nrf_gpio_pin_control_select+0x28>
    1b4c:	4b09      	ldr	r3, [pc, #36]	; (1b74 <nrf_gpio_pin_control_select+0x34>)
    1b4e:	eb03 0382 	add.w	r3, r3, r2, lsl #2
    1b52:	f8d3 2200 	ldr.w	r2, [r3, #512]	; 0x200
    1b56:	f022 42e0 	bic.w	r2, r2, #1879048192	; 0x70000000
    1b5a:	ea42 7101 	orr.w	r1, r2, r1, lsl #28
    1b5e:	f8c3 1200 	str.w	r1, [r3, #512]	; 0x200
    1b62:	4770      	bx	lr
    1b64:	4b04      	ldr	r3, [pc, #16]	; (1b78 <nrf_gpio_pin_control_select+0x38>)
    1b66:	e7f2      	b.n	1b4e <nrf_gpio_pin_control_select+0xe>
    1b68:	2300      	movs	r3, #0
    1b6a:	3280      	adds	r2, #128	; 0x80
    1b6c:	f853 3022 	ldr.w	r3, [r3, r2, lsl #2]
    1b70:	deff      	udf	#255	; 0xff
    1b72:	bf00      	nop
    1b74:	50842800 	.word	0x50842800
    1b78:	50842500 	.word	0x50842500

00001b7c <nordicsemi_nrf53_init>:
    1b7c:	b538      	push	{r3, r4, r5, lr}
    1b7e:	2401      	movs	r4, #1
    1b80:	4b13      	ldr	r3, [pc, #76]	; (1bd0 <nordicsemi_nrf53_init+0x54>)
    1b82:	4d14      	ldr	r5, [pc, #80]	; (1bd4 <nordicsemi_nrf53_init+0x58>)
    1b84:	f8c3 4500 	str.w	r4, [r3, #1280]	; 0x500
    1b88:	2302      	movs	r3, #2
    1b8a:	2103      	movs	r1, #3
    1b8c:	f8c5 36d0 	str.w	r3, [r5, #1744]	; 0x6d0
    1b90:	2000      	movs	r0, #0
    1b92:	f7ff ffd5 	bl	1b40 <nrf_gpio_pin_control_select>
    1b96:	4620      	mov	r0, r4
    1b98:	2103      	movs	r1, #3
    1b9a:	f7ff ffd1 	bl	1b40 <nrf_gpio_pin_control_select>
    1b9e:	f8c5 4704 	str.w	r4, [r5, #1796]	; 0x704
    1ba2:	4621      	mov	r1, r4
    1ba4:	f8c5 4904 	str.w	r4, [r5, #2308]	; 0x904
    1ba8:	2021      	movs	r0, #33	; 0x21
    1baa:	f8c5 4b00 	str.w	r4, [r5, #2816]	; 0xb00
    1bae:	f7ff ffc7 	bl	1b40 <nrf_gpio_pin_control_select>
    1bb2:	4621      	mov	r1, r4
    1bb4:	2020      	movs	r0, #32
    1bb6:	f7ff ffc3 	bl	1b40 <nrf_gpio_pin_control_select>
    1bba:	4621      	mov	r1, r4
    1bbc:	200b      	movs	r0, #11
    1bbe:	f7ff ffbf 	bl	1b40 <nrf_gpio_pin_control_select>
    1bc2:	4621      	mov	r1, r4
    1bc4:	200a      	movs	r0, #10
    1bc6:	f7ff ffbb 	bl	1b40 <nrf_gpio_pin_control_select>
    1bca:	2000      	movs	r0, #0
    1bcc:	bd38      	pop	{r3, r4, r5, pc}
    1bce:	bf00      	nop
    1bd0:	50001000 	.word	0x50001000
    1bd4:	50004000 	.word	0x50004000

00001bd8 <rtc_pretick_init>:
    1bd8:	b507      	push	{r0, r1, r2, lr}
    1bda:	f10d 0007 	add.w	r0, sp, #7
    1bde:	f005 f825 	bl	6c2c <nrfx_gppi_channel_alloc>
    1be2:	4b11      	ldr	r3, [pc, #68]	; (1c28 <rtc_pretick_init+0x50>)
    1be4:	4298      	cmp	r0, r3
    1be6:	d11c      	bne.n	1c22 <rtc_pretick_init+0x4a>
    1be8:	f44f 6280 	mov.w	r2, #1024	; 0x400
    1bec:	4b0f      	ldr	r3, [pc, #60]	; (1c2c <rtc_pretick_init+0x54>)
    1bee:	4910      	ldr	r1, [pc, #64]	; (1c30 <rtc_pretick_init+0x58>)
    1bf0:	f8c3 25b8 	str.w	r2, [r3, #1464]	; 0x5b8
    1bf4:	f44f 6200 	mov.w	r2, #2048	; 0x800
    1bf8:	f8c3 253c 	str.w	r2, [r3, #1340]	; 0x53c
    1bfc:	f89d 0007 	ldrb.w	r0, [sp, #7]
    1c00:	f005 f808 	bl	6c14 <nrfx_gppi_task_endpoint_setup>
    1c04:	490b      	ldr	r1, [pc, #44]	; (1c34 <rtc_pretick_init+0x5c>)
    1c06:	f89d 0007 	ldrb.w	r0, [sp, #7]
    1c0a:	f004 fffe 	bl	6c0a <nrfx_gppi_event_endpoint_setup>
    1c0e:	2001      	movs	r0, #1
    1c10:	f89d 3007 	ldrb.w	r3, [sp, #7]
    1c14:	4098      	lsls	r0, r3
    1c16:	f001 fb0f 	bl	3238 <nrfx_gppi_channels_enable>
    1c1a:	2000      	movs	r0, #0
    1c1c:	b003      	add	sp, #12
    1c1e:	f85d fb04 	ldr.w	pc, [sp], #4
    1c22:	f06f 000b 	mvn.w	r0, #11
    1c26:	e7f9      	b.n	1c1c <rtc_pretick_init+0x44>
    1c28:	0bad0000 	.word	0x0bad0000
    1c2c:	5002a000 	.word	0x5002a000
    1c30:	5002a02c 	.word	0x5002a02c
    1c34:	5002a128 	.word	0x5002a128

00001c38 <z_arm_on_enter_cpu_idle>:
    1c38:	2305      	movs	r3, #5
    1c3a:	b570      	push	{r4, r5, r6, lr}
    1c3c:	4d14      	ldr	r5, [pc, #80]	; (1c90 <z_arm_on_enter_cpu_idle+0x58>)
    1c3e:	4e15      	ldr	r6, [pc, #84]	; (1c94 <z_arm_on_enter_cpu_idle+0x5c>)
    1c40:	782c      	ldrb	r4, [r5, #0]
    1c42:	3401      	adds	r4, #1
    1c44:	fbb4 f3f3 	udiv	r3, r4, r3
    1c48:	eb03 0383 	add.w	r3, r3, r3, lsl #2
    1c4c:	1ae4      	subs	r4, r4, r3
    1c4e:	f004 ffd5 	bl	6bfc <sys_clock_cycle_get_32>
    1c52:	4a11      	ldr	r2, [pc, #68]	; (1c98 <z_arm_on_enter_cpu_idle+0x60>)
    1c54:	7813      	ldrb	r3, [r2, #0]
    1c56:	b123      	cbz	r3, 1c62 <z_arm_on_enter_cpu_idle+0x2a>
    1c58:	f856 3024 	ldr.w	r3, [r6, r4, lsl #2]
    1c5c:	1ac0      	subs	r0, r0, r3
    1c5e:	2807      	cmp	r0, #7
    1c60:	d914      	bls.n	1c8c <z_arm_on_enter_cpu_idle+0x54>
    1c62:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    1c66:	f8d3 1114 	ldr.w	r1, [r3, #276]	; 0x114
    1c6a:	b141      	cbz	r1, 1c7e <z_arm_on_enter_cpu_idle+0x46>
    1c6c:	2100      	movs	r1, #0
    1c6e:	f8c3 1114 	str.w	r1, [r3, #276]	; 0x114
    1c72:	f8d3 3114 	ldr.w	r3, [r3, #276]	; 0x114
    1c76:	702c      	strb	r4, [r5, #0]
    1c78:	b90c      	cbnz	r4, 1c7e <z_arm_on_enter_cpu_idle+0x46>
    1c7a:	2301      	movs	r3, #1
    1c7c:	7013      	strb	r3, [r2, #0]
    1c7e:	782c      	ldrb	r4, [r5, #0]
    1c80:	f004 ffbc 	bl	6bfc <sys_clock_cycle_get_32>
    1c84:	f846 0024 	str.w	r0, [r6, r4, lsl #2]
    1c88:	2001      	movs	r0, #1
    1c8a:	bd70      	pop	{r4, r5, r6, pc}
    1c8c:	2000      	movs	r0, #0
    1c8e:	e7fc      	b.n	1c8a <z_arm_on_enter_cpu_idle+0x52>
    1c90:	20000466 	.word	0x20000466
    1c94:	200002a4 	.word	0x200002a4
    1c98:	20000465 	.word	0x20000465

00001c9c <arch_busy_wait>:
    1c9c:	b148      	cbz	r0, 1cb2 <arch_busy_wait+0x16>
    1c9e:	4b05      	ldr	r3, [pc, #20]	; (1cb4 <arch_busy_wait+0x18>)
    1ca0:	4a05      	ldr	r2, [pc, #20]	; (1cb8 <arch_busy_wait+0x1c>)
    1ca2:	681b      	ldr	r3, [r3, #0]
    1ca4:	fbb3 f3f2 	udiv	r3, r3, r2
    1ca8:	4358      	muls	r0, r3
    1caa:	4b04      	ldr	r3, [pc, #16]	; (1cbc <arch_busy_wait+0x20>)
    1cac:	f043 0301 	orr.w	r3, r3, #1
    1cb0:	4718      	bx	r3
    1cb2:	4770      	bx	lr
    1cb4:	20000014 	.word	0x20000014
    1cb8:	000f4240 	.word	0x000f4240
    1cbc:	000078e0 	.word	0x000078e0

00001cc0 <nrf53_cpunet_mgmt_init>:
    1cc0:	4901      	ldr	r1, [pc, #4]	; (1cc8 <nrf53_cpunet_mgmt_init+0x8>)
    1cc2:	4802      	ldr	r0, [pc, #8]	; (1ccc <nrf53_cpunet_mgmt_init+0xc>)
    1cc4:	f004 bc0a 	b.w	64dc <onoff_manager_init>
    1cc8:	00007bb0 	.word	0x00007bb0
    1ccc:	200002b8 	.word	0x200002b8

00001cd0 <onoff_start>:
    1cd0:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    1cd4:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    1cd8:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    1cdc:	4606      	mov	r6, r0
    1cde:	2a07      	cmp	r2, #7
    1ce0:	460d      	mov	r5, r1
    1ce2:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    1ce6:	d120      	bne.n	1d2a <onoff_start+0x5a>
    1ce8:	3b02      	subs	r3, #2
    1cea:	2b03      	cmp	r3, #3
    1cec:	d802      	bhi.n	1cf4 <onoff_start+0x24>
    1cee:	4a12      	ldr	r2, [pc, #72]	; (1d38 <onoff_start+0x68>)
    1cf0:	5cd3      	ldrb	r3, [r2, r3]
    1cf2:	b1d3      	cbz	r3, 1d2a <onoff_start+0x5a>
    1cf4:	f04f 2450 	mov.w	r4, #1342197760	; 0x50005000
    1cf8:	f04f 0801 	mov.w	r8, #1
    1cfc:	2700      	movs	r7, #0
    1cfe:	2005      	movs	r0, #5
    1d00:	f8c4 8618 	str.w	r8, [r4, #1560]	; 0x618
    1d04:	f8c4 7614 	str.w	r7, [r4, #1556]	; 0x614
    1d08:	f004 ff7d 	bl	6c06 <nrfx_busy_wait>
    1d0c:	4640      	mov	r0, r8
    1d0e:	f8c4 8614 	str.w	r8, [r4, #1556]	; 0x614
    1d12:	f004 ff78 	bl	6c06 <nrfx_busy_wait>
    1d16:	f8c4 7614 	str.w	r7, [r4, #1556]	; 0x614
    1d1a:	f8c4 7618 	str.w	r7, [r4, #1560]	; 0x618
    1d1e:	4630      	mov	r0, r6
    1d20:	462b      	mov	r3, r5
    1d22:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    1d26:	2100      	movs	r1, #0
    1d28:	4718      	bx	r3
    1d2a:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    1d2e:	2200      	movs	r2, #0
    1d30:	f8c3 2614 	str.w	r2, [r3, #1556]	; 0x614
    1d34:	e7f3      	b.n	1d1e <onoff_start+0x4e>
    1d36:	bf00      	nop
    1d38:	00007ec9 	.word	0x00007ec9

00001d3c <onoff_stop>:
    1d3c:	4b08      	ldr	r3, [pc, #32]	; (1d60 <onoff_stop+0x24>)
    1d3e:	b570      	push	{r4, r5, r6, lr}
    1d40:	1ac3      	subs	r3, r0, r3
    1d42:	460d      	mov	r5, r1
    1d44:	4907      	ldr	r1, [pc, #28]	; (1d64 <onoff_stop+0x28>)
    1d46:	109b      	asrs	r3, r3, #2
    1d48:	4604      	mov	r4, r0
    1d4a:	4359      	muls	r1, r3
    1d4c:	2240      	movs	r2, #64	; 0x40
    1d4e:	4806      	ldr	r0, [pc, #24]	; (1d68 <onoff_stop+0x2c>)
    1d50:	f004 fcda 	bl	6708 <stop>
    1d54:	462b      	mov	r3, r5
    1d56:	4601      	mov	r1, r0
    1d58:	4620      	mov	r0, r4
    1d5a:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    1d5e:	4718      	bx	r3
    1d60:	200002e8 	.word	0x200002e8
    1d64:	b6db6db7 	.word	0xb6db6db7
    1d68:	0000763c 	.word	0x0000763c

00001d6c <onoff_start>:
    1d6c:	2340      	movs	r3, #64	; 0x40
    1d6e:	b573      	push	{r0, r1, r4, r5, r6, lr}
    1d70:	4c0b      	ldr	r4, [pc, #44]	; (1da0 <onoff_start+0x34>)
    1d72:	9300      	str	r3, [sp, #0]
    1d74:	1b04      	subs	r4, r0, r4
    1d76:	460b      	mov	r3, r1
    1d78:	460d      	mov	r5, r1
    1d7a:	490a      	ldr	r1, [pc, #40]	; (1da4 <onoff_start+0x38>)
    1d7c:	10a4      	asrs	r4, r4, #2
    1d7e:	4361      	muls	r1, r4
    1d80:	4606      	mov	r6, r0
    1d82:	4a09      	ldr	r2, [pc, #36]	; (1da8 <onoff_start+0x3c>)
    1d84:	4809      	ldr	r0, [pc, #36]	; (1dac <onoff_start+0x40>)
    1d86:	f004 fceb 	bl	6760 <async_start>
    1d8a:	1e01      	subs	r1, r0, #0
    1d8c:	da05      	bge.n	1d9a <onoff_start+0x2e>
    1d8e:	4630      	mov	r0, r6
    1d90:	462b      	mov	r3, r5
    1d92:	b002      	add	sp, #8
    1d94:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    1d98:	4718      	bx	r3
    1d9a:	b002      	add	sp, #8
    1d9c:	bd70      	pop	{r4, r5, r6, pc}
    1d9e:	bf00      	nop
    1da0:	200002e8 	.word	0x200002e8
    1da4:	b6db6db7 	.word	0xb6db6db7
    1da8:	000067cb 	.word	0x000067cb
    1dac:	0000763c 	.word	0x0000763c

00001db0 <generic_hfclk_stop>:
    1db0:	b510      	push	{r4, lr}
    1db2:	f3ef 8411 	mrs	r4, BASEPRI
    1db6:	2320      	movs	r3, #32
    1db8:	f383 8812 	msr	BASEPRI_MAX, r3
    1dbc:	f3bf 8f6f 	isb	sy
    1dc0:	4a07      	ldr	r2, [pc, #28]	; (1de0 <generic_hfclk_stop+0x30>)
    1dc2:	6813      	ldr	r3, [r2, #0]
    1dc4:	f023 0102 	bic.w	r1, r3, #2
    1dc8:	07db      	lsls	r3, r3, #31
    1dca:	6011      	str	r1, [r2, #0]
    1dcc:	d402      	bmi.n	1dd4 <generic_hfclk_stop+0x24>
    1dce:	2001      	movs	r0, #1
    1dd0:	f004 ffdf 	bl	6d92 <nrfx_clock_stop>
    1dd4:	f384 8811 	msr	BASEPRI, r4
    1dd8:	f3bf 8f6f 	isb	sy
    1ddc:	bd10      	pop	{r4, pc}
    1dde:	bf00      	nop
    1de0:	20000388 	.word	0x20000388

00001de4 <clk_init>:
    1de4:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    1de8:	2200      	movs	r2, #0
    1dea:	2101      	movs	r1, #1
    1dec:	4606      	mov	r6, r0
    1dee:	2005      	movs	r0, #5
    1df0:	f7ff fbec 	bl	15cc <z_arm_irq_priority_set>
    1df4:	4811      	ldr	r0, [pc, #68]	; (1e3c <clk_init+0x58>)
    1df6:	f001 fa25 	bl	3244 <nrfx_clock_init>
    1dfa:	4b11      	ldr	r3, [pc, #68]	; (1e40 <clk_init+0x5c>)
    1dfc:	4298      	cmp	r0, r3
    1dfe:	d119      	bne.n	1e34 <clk_init+0x50>
    1e00:	f001 fa30 	bl	3264 <nrfx_clock_enable>
    1e04:	2400      	movs	r4, #0
    1e06:	f04f 091c 	mov.w	r9, #28
    1e0a:	270c      	movs	r7, #12
    1e0c:	f8df 8034 	ldr.w	r8, [pc, #52]	; 1e44 <clk_init+0x60>
    1e10:	6935      	ldr	r5, [r6, #16]
    1e12:	4641      	mov	r1, r8
    1e14:	fb09 5004 	mla	r0, r9, r4, r5
    1e18:	f004 fb60 	bl	64dc <onoff_manager_init>
    1e1c:	2800      	cmp	r0, #0
    1e1e:	db07      	blt.n	1e30 <clk_init+0x4c>
    1e20:	2301      	movs	r3, #1
    1e22:	fb07 5504 	mla	r5, r7, r4, r5
    1e26:	441c      	add	r4, r3
    1e28:	2c04      	cmp	r4, #4
    1e2a:	67ab      	str	r3, [r5, #120]	; 0x78
    1e2c:	d1f0      	bne.n	1e10 <clk_init+0x2c>
    1e2e:	2000      	movs	r0, #0
    1e30:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
    1e34:	f06f 0004 	mvn.w	r0, #4
    1e38:	e7fa      	b.n	1e30 <clk_init+0x4c>
    1e3a:	bf00      	nop
    1e3c:	00001f41 	.word	0x00001f41
    1e40:	0bad0000 	.word	0x0bad0000
    1e44:	00007bbc 	.word	0x00007bbc

00001e48 <api_blocking_start>:
    1e48:	b51f      	push	{r0, r1, r2, r3, r4, lr}
    1e4a:	2200      	movs	r2, #0
    1e4c:	2301      	movs	r3, #1
    1e4e:	e9cd 2302 	strd	r2, r3, [sp, #8]
    1e52:	466b      	mov	r3, sp
    1e54:	4a08      	ldr	r2, [pc, #32]	; (1e78 <api_blocking_start+0x30>)
    1e56:	f8cd d000 	str.w	sp, [sp]
    1e5a:	f8cd d004 	str.w	sp, [sp, #4]
    1e5e:	f004 fcad 	bl	67bc <api_start>
    1e62:	2800      	cmp	r0, #0
    1e64:	db05      	blt.n	1e72 <api_blocking_start+0x2a>
    1e66:	f44f 4280 	mov.w	r2, #16384	; 0x4000
    1e6a:	2300      	movs	r3, #0
    1e6c:	4668      	mov	r0, sp
    1e6e:	f002 fbcd 	bl	460c <z_impl_k_sem_take>
    1e72:	b005      	add	sp, #20
    1e74:	f85d fb04 	ldr.w	pc, [sp], #4
    1e78:	00006801 	.word	0x00006801

00001e7c <clkstarted_handle.constprop.0>:
    1e7c:	220c      	movs	r2, #12
    1e7e:	4b10      	ldr	r3, [pc, #64]	; (1ec0 <clkstarted_handle.constprop.0+0x44>)
    1e80:	4601      	mov	r1, r0
    1e82:	fb02 3300 	mla	r3, r2, r0, r3
    1e86:	2000      	movs	r0, #0
    1e88:	b430      	push	{r4, r5}
    1e8a:	e9d3 521c 	ldrd	r5, r2, [r3, #112]	; 0x70
    1e8e:	6718      	str	r0, [r3, #112]	; 0x70
    1e90:	f3ef 8011 	mrs	r0, BASEPRI
    1e94:	2420      	movs	r4, #32
    1e96:	f384 8812 	msr	BASEPRI_MAX, r4
    1e9a:	f3bf 8f6f 	isb	sy
    1e9e:	6f9c      	ldr	r4, [r3, #120]	; 0x78
    1ea0:	f004 04c0 	and.w	r4, r4, #192	; 0xc0
    1ea4:	f044 0402 	orr.w	r4, r4, #2
    1ea8:	679c      	str	r4, [r3, #120]	; 0x78
    1eaa:	f380 8811 	msr	BASEPRI, r0
    1eae:	f3bf 8f6f 	isb	sy
    1eb2:	b11d      	cbz	r5, 1ebc <clkstarted_handle.constprop.0+0x40>
    1eb4:	462b      	mov	r3, r5
    1eb6:	bc30      	pop	{r4, r5}
    1eb8:	4802      	ldr	r0, [pc, #8]	; (1ec4 <clkstarted_handle.constprop.0+0x48>)
    1eba:	4718      	bx	r3
    1ebc:	bc30      	pop	{r4, r5}
    1ebe:	4770      	bx	lr
    1ec0:	200002e8 	.word	0x200002e8
    1ec4:	0000763c 	.word	0x0000763c

00001ec8 <generic_hfclk_start>:
    1ec8:	b410      	push	{r4}
    1eca:	f3ef 8211 	mrs	r2, BASEPRI
    1ece:	2320      	movs	r3, #32
    1ed0:	f383 8812 	msr	BASEPRI_MAX, r3
    1ed4:	f3bf 8f6f 	isb	sy
    1ed8:	4817      	ldr	r0, [pc, #92]	; (1f38 <generic_hfclk_start+0x70>)
    1eda:	6801      	ldr	r1, [r0, #0]
    1edc:	f041 0402 	orr.w	r4, r1, #2
    1ee0:	6004      	str	r4, [r0, #0]
    1ee2:	07c8      	lsls	r0, r1, #31
    1ee4:	d407      	bmi.n	1ef6 <generic_hfclk_start+0x2e>
    1ee6:	f382 8811 	msr	BASEPRI, r2
    1eea:	f3bf 8f6f 	isb	sy
    1eee:	2001      	movs	r0, #1
    1ef0:	bc10      	pop	{r4}
    1ef2:	f001 b9cf 	b.w	3294 <nrfx_clock_start>
    1ef6:	f04f 2150 	mov.w	r1, #1342197760	; 0x50005000
    1efa:	f8d1 040c 	ldr.w	r0, [r1, #1036]	; 0x40c
    1efe:	f8d1 140c 	ldr.w	r1, [r1, #1036]	; 0x40c
    1f02:	07c9      	lsls	r1, r1, #31
    1f04:	d5ef      	bpl.n	1ee6 <generic_hfclk_start+0x1e>
    1f06:	f3ef 8011 	mrs	r0, BASEPRI
    1f0a:	f383 8812 	msr	BASEPRI_MAX, r3
    1f0e:	f3bf 8f6f 	isb	sy
    1f12:	490a      	ldr	r1, [pc, #40]	; (1f3c <generic_hfclk_start+0x74>)
    1f14:	6f8b      	ldr	r3, [r1, #120]	; 0x78
    1f16:	f003 03c0 	and.w	r3, r3, #192	; 0xc0
    1f1a:	f043 0302 	orr.w	r3, r3, #2
    1f1e:	678b      	str	r3, [r1, #120]	; 0x78
    1f20:	f380 8811 	msr	BASEPRI, r0
    1f24:	f3bf 8f6f 	isb	sy
    1f28:	f382 8811 	msr	BASEPRI, r2
    1f2c:	f3bf 8f6f 	isb	sy
    1f30:	2000      	movs	r0, #0
    1f32:	bc10      	pop	{r4}
    1f34:	f7ff bfa2 	b.w	1e7c <clkstarted_handle.constprop.0>
    1f38:	20000388 	.word	0x20000388
    1f3c:	200002e8 	.word	0x200002e8

00001f40 <clock_event_handler>:
    1f40:	2806      	cmp	r0, #6
    1f42:	d812      	bhi.n	1f6a <clock_event_handler+0x2a>
    1f44:	e8df f000 	tbb	[pc, r0]
    1f48:	11110f04 	.word	0x11110f04
    1f4c:	0d11      	.short	0x0d11
    1f4e:	0b          	.byte	0x0b
    1f4f:	00          	.byte	0x00
    1f50:	4b06      	ldr	r3, [pc, #24]	; (1f6c <clock_event_handler+0x2c>)
    1f52:	6f98      	ldr	r0, [r3, #120]	; 0x78
    1f54:	f010 0007 	ands.w	r0, r0, #7
    1f58:	d107      	bne.n	1f6a <clock_event_handler+0x2a>
    1f5a:	f7ff bf8f 	b.w	1e7c <clkstarted_handle.constprop.0>
    1f5e:	2002      	movs	r0, #2
    1f60:	e7fb      	b.n	1f5a <clock_event_handler+0x1a>
    1f62:	2003      	movs	r0, #3
    1f64:	e7f9      	b.n	1f5a <clock_event_handler+0x1a>
    1f66:	2001      	movs	r0, #1
    1f68:	e7f7      	b.n	1f5a <clock_event_handler+0x1a>
    1f6a:	4770      	bx	lr
    1f6c:	200002e8 	.word	0x200002e8

00001f70 <z_nrf_clock_control_lf_on>:
    1f70:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    1f74:	2201      	movs	r2, #1
    1f76:	4607      	mov	r7, r0
    1f78:	4936      	ldr	r1, [pc, #216]	; (2054 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x54>)
    1f7a:	e8d1 3fef 	ldaex	r3, [r1]
    1f7e:	e8c1 2fe0 	stlex	r0, r2, [r1]
    1f82:	2800      	cmp	r0, #0
    1f84:	d1f9      	bne.n	1f7a <z_nrf_clock_control_lf_on+0xa>
    1f86:	b933      	cbnz	r3, 1f96 <z_nrf_clock_control_lf_on+0x26>
    1f88:	4933      	ldr	r1, [pc, #204]	; (2058 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x58>)
    1f8a:	4834      	ldr	r0, [pc, #208]	; (205c <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x5c>)
    1f8c:	604b      	str	r3, [r1, #4]
    1f8e:	60cb      	str	r3, [r1, #12]
    1f90:	608a      	str	r2, [r1, #8]
    1f92:	f004 fab6 	bl	6502 <onoff_request>
    1f96:	1e7b      	subs	r3, r7, #1
    1f98:	2b01      	cmp	r3, #1
    1f9a:	d82b      	bhi.n	1ff4 <z_nrf_clock_control_lf_on+0x84>
    1f9c:	2f01      	cmp	r7, #1
    1f9e:	d107      	bne.n	1fb0 <z_nrf_clock_control_lf_on+0x40>
    1fa0:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    1fa4:	f8d3 341c 	ldr.w	r3, [r3, #1052]	; 0x41c
    1fa8:	f003 0303 	and.w	r3, r3, #3
    1fac:	2b02      	cmp	r3, #2
    1fae:	d021      	beq.n	1ff4 <z_nrf_clock_control_lf_on+0x84>
    1fb0:	f005 f862 	bl	7078 <k_is_in_isr>
    1fb4:	4605      	mov	r5, r0
    1fb6:	b9f8      	cbnz	r0, 1ff8 <z_nrf_clock_control_lf_on+0x88>
    1fb8:	4b29      	ldr	r3, [pc, #164]	; (2060 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x60>)
    1fba:	781b      	ldrb	r3, [r3, #0]
    1fbc:	b1e3      	cbz	r3, 1ff8 <z_nrf_clock_control_lf_on+0x88>
    1fbe:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    1fc2:	2202      	movs	r2, #2
    1fc4:	4606      	mov	r6, r0
    1fc6:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    1fca:	f04f 2450 	mov.w	r4, #1342197760	; 0x50005000
    1fce:	f8df 8094 	ldr.w	r8, [pc, #148]	; 2064 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x64>
    1fd2:	f8d4 2418 	ldr.w	r2, [r4, #1048]	; 0x418
    1fd6:	f8d4 3418 	ldr.w	r3, [r4, #1048]	; 0x418
    1fda:	03d2      	lsls	r2, r2, #15
    1fdc:	d515      	bpl.n	200a <CONFIG_NRF_SPU_RAM_REGION_SIZE+0xa>
    1fde:	f003 0303 	and.w	r3, r3, #3
    1fe2:	2b02      	cmp	r3, #2
    1fe4:	d001      	beq.n	1fea <z_nrf_clock_control_lf_on+0x7a>
    1fe6:	2f01      	cmp	r7, #1
    1fe8:	d10f      	bne.n	200a <CONFIG_NRF_SPU_RAM_REGION_SIZE+0xa>
    1fea:	b36d      	cbz	r5, 2048 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x48>
    1fec:	f386 8811 	msr	BASEPRI, r6
    1ff0:	f3bf 8f6f 	isb	sy
    1ff4:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    1ff8:	f3ef 8611 	mrs	r6, BASEPRI
    1ffc:	2320      	movs	r3, #32
    1ffe:	f383 8812 	msr	BASEPRI_MAX, r3
    2002:	f3bf 8f6f 	isb	sy
    2006:	2501      	movs	r5, #1
    2008:	e7df      	b.n	1fca <z_nrf_clock_control_lf_on+0x5a>
    200a:	b1c5      	cbz	r5, 203e <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x3e>
    200c:	4630      	mov	r0, r6
    200e:	f004 fb27 	bl	6660 <arch_cpu_atomic_idle>
    2012:	f8d4 3518 	ldr.w	r3, [r4, #1304]	; 0x518
    2016:	b2db      	uxtb	r3, r3
    2018:	2b01      	cmp	r3, #1
    201a:	d1da      	bne.n	1fd2 <z_nrf_clock_control_lf_on+0x62>
    201c:	f8d4 2104 	ldr.w	r2, [r4, #260]	; 0x104
    2020:	2a00      	cmp	r2, #0
    2022:	d0d6      	beq.n	1fd2 <z_nrf_clock_control_lf_on+0x62>
    2024:	2200      	movs	r2, #0
    2026:	f8c4 2104 	str.w	r2, [r4, #260]	; 0x104
    202a:	f8d4 2104 	ldr.w	r2, [r4, #260]	; 0x104
    202e:	2202      	movs	r2, #2
    2030:	f8c4 2518 	str.w	r2, [r4, #1304]	; 0x518
    2034:	2220      	movs	r2, #32
    2036:	f8c8 2180 	str.w	r2, [r8, #384]	; 0x180
    203a:	60a3      	str	r3, [r4, #8]
    203c:	e7c9      	b.n	1fd2 <z_nrf_clock_control_lf_on+0x62>
    203e:	2100      	movs	r1, #0
    2040:	2021      	movs	r0, #33	; 0x21
    2042:	f002 fdd1 	bl	4be8 <z_impl_k_sleep>
    2046:	e7e4      	b.n	2012 <CONFIG_NRF_SPU_RAM_REGION_SIZE+0x12>
    2048:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    204c:	2202      	movs	r2, #2
    204e:	f8c3 2304 	str.w	r2, [r3, #772]	; 0x304
    2052:	e7cf      	b.n	1ff4 <z_nrf_clock_control_lf_on+0x84>
    2054:	200002e4 	.word	0x200002e4
    2058:	200002d4 	.word	0x200002d4
    205c:	20000304 	.word	0x20000304
    2060:	20000479 	.word	0x20000479
    2064:	e000e100 	.word	0xe000e100

00002068 <uart_console_init>:
    2068:	b508      	push	{r3, lr}
    206a:	4807      	ldr	r0, [pc, #28]	; (2088 <uart_console_init+0x20>)
    206c:	f004 ffba 	bl	6fe4 <z_impl_device_is_ready>
    2070:	b138      	cbz	r0, 2082 <uart_console_init+0x1a>
    2072:	4806      	ldr	r0, [pc, #24]	; (208c <uart_console_init+0x24>)
    2074:	f7ff fd46 	bl	1b04 <__stdout_hook_install>
    2078:	4804      	ldr	r0, [pc, #16]	; (208c <uart_console_init+0x24>)
    207a:	f7fe ff25 	bl	ec8 <__printk_hook_install>
    207e:	2000      	movs	r0, #0
    2080:	bd08      	pop	{r3, pc}
    2082:	f06f 0012 	mvn.w	r0, #18
    2086:	e7fb      	b.n	2080 <uart_console_init+0x18>
    2088:	00007678 	.word	0x00007678
    208c:	00002091 	.word	0x00002091

00002090 <console_out>:
    2090:	280a      	cmp	r0, #10
    2092:	b538      	push	{r3, r4, r5, lr}
    2094:	4604      	mov	r4, r0
    2096:	4d07      	ldr	r5, [pc, #28]	; (20b4 <console_out+0x24>)
    2098:	d104      	bne.n	20a4 <console_out+0x14>
    209a:	68ab      	ldr	r3, [r5, #8]
    209c:	210d      	movs	r1, #13
    209e:	4628      	mov	r0, r5
    20a0:	685b      	ldr	r3, [r3, #4]
    20a2:	4798      	blx	r3
    20a4:	68ab      	ldr	r3, [r5, #8]
    20a6:	4803      	ldr	r0, [pc, #12]	; (20b4 <console_out+0x24>)
    20a8:	685b      	ldr	r3, [r3, #4]
    20aa:	b2e1      	uxtb	r1, r4
    20ac:	4798      	blx	r3
    20ae:	4620      	mov	r0, r4
    20b0:	bd38      	pop	{r3, r4, r5, pc}
    20b2:	bf00      	nop
    20b4:	00007678 	.word	0x00007678

000020b8 <gpio_nrfx_pin_interrupt_configure>:
    20b8:	b5f0      	push	{r4, r5, r6, r7, lr}
    20ba:	6840      	ldr	r0, [r0, #4]
    20bc:	f001 041f 	and.w	r4, r1, #31
    20c0:	7b05      	ldrb	r5, [r0, #12]
    20c2:	b087      	sub	sp, #28
    20c4:	ea44 1445 	orr.w	r4, r4, r5, lsl #5
    20c8:	6905      	ldr	r5, [r0, #16]
    20ca:	2d00      	cmp	r5, #0
    20cc:	d063      	beq.n	2196 <gpio_nrfx_pin_interrupt_configure+0xde>
    20ce:	f5b2 1f00 	cmp.w	r2, #2097152	; 0x200000
    20d2:	f100 0510 	add.w	r5, r0, #16
    20d6:	d106      	bne.n	20e6 <gpio_nrfx_pin_interrupt_configure+0x2e>
    20d8:	4621      	mov	r1, r4
    20da:	4628      	mov	r0, r5
    20dc:	f004 fed9 	bl	6e92 <nrfx_gpiote_trigger_disable>
    20e0:	2000      	movs	r0, #0
    20e2:	b007      	add	sp, #28
    20e4:	bdf0      	pop	{r4, r5, r6, r7, pc}
    20e6:	2700      	movs	r7, #0
    20e8:	f5b2 0f80 	cmp.w	r2, #4194304	; 0x400000
    20ec:	ae01      	add	r6, sp, #4
    20ee:	9701      	str	r7, [sp, #4]
    20f0:	6077      	str	r7, [r6, #4]
    20f2:	d139      	bne.n	2168 <gpio_nrfx_pin_interrupt_configure+0xb0>
    20f4:	f1b3 7f00 	cmp.w	r3, #33554432	; 0x2000000
    20f8:	bf14      	ite	ne
    20fa:	2305      	movne	r3, #5
    20fc:	2304      	moveq	r3, #4
    20fe:	f88d 3004 	strb.w	r3, [sp, #4]
    2102:	2300      	movs	r3, #0
    2104:	e9cd 6304 	strd	r6, r3, [sp, #16]
    2108:	9303      	str	r3, [sp, #12]
    210a:	6883      	ldr	r3, [r0, #8]
    210c:	fa23 f101 	lsr.w	r1, r3, r1
    2110:	f011 0101 	ands.w	r1, r1, #1
    2114:	d11a      	bne.n	214c <gpio_nrfx_pin_interrupt_configure+0x94>
    2116:	f1b2 7fa0 	cmp.w	r2, #20971520	; 0x1400000
    211a:	d117      	bne.n	214c <gpio_nrfx_pin_interrupt_configure+0x94>
    211c:	f004 031f 	and.w	r3, r4, #31
    2120:	0962      	lsrs	r2, r4, #5
    2122:	f103 0380 	add.w	r3, r3, #128	; 0x80
    2126:	d02a      	beq.n	217e <gpio_nrfx_pin_interrupt_configure+0xc6>
    2128:	2a01      	cmp	r2, #1
    212a:	d13a      	bne.n	21a2 <gpio_nrfx_pin_interrupt_configure+0xea>
    212c:	4a1e      	ldr	r2, [pc, #120]	; (21a8 <gpio_nrfx_pin_interrupt_configure+0xf0>)
    212e:	f852 3023 	ldr.w	r3, [r2, r3, lsl #2]
    2132:	07db      	lsls	r3, r3, #31
    2134:	d40a      	bmi.n	214c <gpio_nrfx_pin_interrupt_configure+0x94>
    2136:	f10d 0603 	add.w	r6, sp, #3
    213a:	4632      	mov	r2, r6
    213c:	4621      	mov	r1, r4
    213e:	4628      	mov	r0, r5
    2140:	f001 fbcc 	bl	38dc <nrfx_gpiote_channel_get>
    2144:	4b19      	ldr	r3, [pc, #100]	; (21ac <gpio_nrfx_pin_interrupt_configure+0xf4>)
    2146:	4298      	cmp	r0, r3
    2148:	d01b      	beq.n	2182 <gpio_nrfx_pin_interrupt_configure+0xca>
    214a:	9602      	str	r6, [sp, #8]
    214c:	4621      	mov	r1, r4
    214e:	4628      	mov	r0, r5
    2150:	aa03      	add	r2, sp, #12
    2152:	f001 fa7f 	bl	3654 <nrfx_gpiote_input_configure>
    2156:	4b16      	ldr	r3, [pc, #88]	; (21b0 <gpio_nrfx_pin_interrupt_configure+0xf8>)
    2158:	4298      	cmp	r0, r3
    215a:	d11f      	bne.n	219c <gpio_nrfx_pin_interrupt_configure+0xe4>
    215c:	2201      	movs	r2, #1
    215e:	4621      	mov	r1, r4
    2160:	4628      	mov	r0, r5
    2162:	f001 fc1d 	bl	39a0 <nrfx_gpiote_trigger_enable>
    2166:	e7bb      	b.n	20e0 <gpio_nrfx_pin_interrupt_configure+0x28>
    2168:	f1b3 6fc0 	cmp.w	r3, #100663296	; 0x6000000
    216c:	d005      	beq.n	217a <gpio_nrfx_pin_interrupt_configure+0xc2>
    216e:	f1b3 7f00 	cmp.w	r3, #33554432	; 0x2000000
    2172:	bf14      	ite	ne
    2174:	2301      	movne	r3, #1
    2176:	2302      	moveq	r3, #2
    2178:	e7c1      	b.n	20fe <gpio_nrfx_pin_interrupt_configure+0x46>
    217a:	2303      	movs	r3, #3
    217c:	e7bf      	b.n	20fe <gpio_nrfx_pin_interrupt_configure+0x46>
    217e:	4a0d      	ldr	r2, [pc, #52]	; (21b4 <gpio_nrfx_pin_interrupt_configure+0xfc>)
    2180:	e7d5      	b.n	212e <gpio_nrfx_pin_interrupt_configure+0x76>
    2182:	4631      	mov	r1, r6
    2184:	4628      	mov	r0, r5
    2186:	f001 fc05 	bl	3994 <nrfx_gpiote_channel_alloc>
    218a:	4b09      	ldr	r3, [pc, #36]	; (21b0 <gpio_nrfx_pin_interrupt_configure+0xf8>)
    218c:	4298      	cmp	r0, r3
    218e:	d0dc      	beq.n	214a <gpio_nrfx_pin_interrupt_configure+0x92>
    2190:	f06f 000b 	mvn.w	r0, #11
    2194:	e7a5      	b.n	20e2 <gpio_nrfx_pin_interrupt_configure+0x2a>
    2196:	f06f 0085 	mvn.w	r0, #133	; 0x85
    219a:	e7a2      	b.n	20e2 <gpio_nrfx_pin_interrupt_configure+0x2a>
    219c:	f06f 0015 	mvn.w	r0, #21
    21a0:	e79f      	b.n	20e2 <gpio_nrfx_pin_interrupt_configure+0x2a>
    21a2:	f851 3023 	ldr.w	r3, [r1, r3, lsl #2]
    21a6:	deff      	udf	#255	; 0xff
    21a8:	50842800 	.word	0x50842800
    21ac:	0bad0004 	.word	0x0bad0004
    21b0:	0bad0000 	.word	0x0bad0000
    21b4:	50842500 	.word	0x50842500

000021b8 <gpio_nrfx_init>:
    21b8:	b538      	push	{r3, r4, r5, lr}
    21ba:	6845      	ldr	r5, [r0, #4]
    21bc:	692b      	ldr	r3, [r5, #16]
    21be:	b1b3      	cbz	r3, 21ee <gpio_nrfx_init+0x36>
    21c0:	3510      	adds	r5, #16
    21c2:	4628      	mov	r0, r5
    21c4:	f001 fbd6 	bl	3974 <nrfx_gpiote_init_check>
    21c8:	4604      	mov	r4, r0
    21ca:	b980      	cbnz	r0, 21ee <gpio_nrfx_init+0x36>
    21cc:	4601      	mov	r1, r0
    21ce:	4628      	mov	r0, r5
    21d0:	f001 fb9e 	bl	3910 <nrfx_gpiote_init>
    21d4:	4b08      	ldr	r3, [pc, #32]	; (21f8 <gpio_nrfx_init+0x40>)
    21d6:	4298      	cmp	r0, r3
    21d8:	d10b      	bne.n	21f2 <gpio_nrfx_init+0x3a>
    21da:	4622      	mov	r2, r4
    21dc:	4628      	mov	r0, r5
    21de:	4907      	ldr	r1, [pc, #28]	; (21fc <gpio_nrfx_init+0x44>)
    21e0:	f001 fb76 	bl	38d0 <nrfx_gpiote_global_callback_set>
    21e4:	4622      	mov	r2, r4
    21e6:	2105      	movs	r1, #5
    21e8:	200d      	movs	r0, #13
    21ea:	f7ff f9ef 	bl	15cc <z_arm_irq_priority_set>
    21ee:	2000      	movs	r0, #0
    21f0:	bd38      	pop	{r3, r4, r5, pc}
    21f2:	f06f 0004 	mvn.w	r0, #4
    21f6:	e7fb      	b.n	21f0 <gpio_nrfx_init+0x38>
    21f8:	0bad0000 	.word	0x0bad0000
    21fc:	00002201 	.word	0x00002201

00002200 <nrfx_gpio_handler>:
    2200:	0942      	lsrs	r2, r0, #5
    2202:	4603      	mov	r3, r0
    2204:	b570      	push	{r4, r5, r6, lr}
    2206:	d002      	beq.n	220e <nrfx_gpio_handler+0xe>
    2208:	2a01      	cmp	r2, #1
    220a:	d017      	beq.n	223c <nrfx_gpio_handler+0x3c>
    220c:	bd70      	pop	{r4, r5, r6, pc}
    220e:	4e0d      	ldr	r6, [pc, #52]	; (2244 <nrfx_gpio_handler+0x44>)
    2210:	6932      	ldr	r2, [r6, #16]
    2212:	6851      	ldr	r1, [r2, #4]
    2214:	2900      	cmp	r1, #0
    2216:	d0f9      	beq.n	220c <nrfx_gpio_handler+0xc>
    2218:	2501      	movs	r5, #1
    221a:	f003 031f 	and.w	r3, r3, #31
    221e:	680c      	ldr	r4, [r1, #0]
    2220:	409d      	lsls	r5, r3
    2222:	2900      	cmp	r1, #0
    2224:	d0f2      	beq.n	220c <nrfx_gpio_handler+0xc>
    2226:	688a      	ldr	r2, [r1, #8]
    2228:	402a      	ands	r2, r5
    222a:	d002      	beq.n	2232 <nrfx_gpio_handler+0x32>
    222c:	4630      	mov	r0, r6
    222e:	684b      	ldr	r3, [r1, #4]
    2230:	4798      	blx	r3
    2232:	b12c      	cbz	r4, 2240 <nrfx_gpio_handler+0x40>
    2234:	6823      	ldr	r3, [r4, #0]
    2236:	4621      	mov	r1, r4
    2238:	461c      	mov	r4, r3
    223a:	e7f2      	b.n	2222 <nrfx_gpio_handler+0x22>
    223c:	4e02      	ldr	r6, [pc, #8]	; (2248 <nrfx_gpio_handler+0x48>)
    223e:	e7e7      	b.n	2210 <nrfx_gpio_handler+0x10>
    2240:	4623      	mov	r3, r4
    2242:	e7f8      	b.n	2236 <nrfx_gpio_handler+0x36>
    2244:	00007664 	.word	0x00007664
    2248:	00007650 	.word	0x00007650

0000224c <gpio_nrfx_pin_configure>:
    224c:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    2250:	f240 3506 	movw	r5, #774	; 0x306
    2254:	6846      	ldr	r6, [r0, #4]
    2256:	06d0      	lsls	r0, r2, #27
    2258:	bf48      	it	mi
    225a:	2003      	movmi	r0, #3
    225c:	7b33      	ldrb	r3, [r6, #12]
    225e:	ea02 0505 	and.w	r5, r2, r5
    2262:	bf58      	it	pl
    2264:	f3c2 1040 	ubfxpl	r0, r2, #5, #1
    2268:	b087      	sub	sp, #28
    226a:	f001 071f 	and.w	r7, r1, #31
    226e:	f5b5 7f83 	cmp.w	r5, #262	; 0x106
    2272:	4614      	mov	r4, r2
    2274:	ea47 1743 	orr.w	r7, r7, r3, lsl #5
    2278:	f88d 0003 	strb.w	r0, [sp, #3]
    227c:	d043      	beq.n	2306 <gpio_nrfx_pin_configure+0xba>
    227e:	d80f      	bhi.n	22a0 <gpio_nrfx_pin_configure+0x54>
    2280:	2d06      	cmp	r5, #6
    2282:	d018      	beq.n	22b6 <gpio_nrfx_pin_configure+0x6a>
    2284:	d807      	bhi.n	2296 <gpio_nrfx_pin_configure+0x4a>
    2286:	b1b5      	cbz	r5, 22b6 <gpio_nrfx_pin_configure+0x6a>
    2288:	2d02      	cmp	r5, #2
    228a:	d03e      	beq.n	230a <gpio_nrfx_pin_configure+0xbe>
    228c:	f06f 0015 	mvn.w	r0, #21
    2290:	b007      	add	sp, #28
    2292:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    2296:	f5b5 7f80 	cmp.w	r5, #256	; 0x100
    229a:	d1f7      	bne.n	228c <gpio_nrfx_pin_configure+0x40>
    229c:	2501      	movs	r5, #1
    229e:	e00a      	b.n	22b6 <gpio_nrfx_pin_configure+0x6a>
    22a0:	f240 2202 	movw	r2, #514	; 0x202
    22a4:	4295      	cmp	r5, r2
    22a6:	d032      	beq.n	230e <gpio_nrfx_pin_configure+0xc2>
    22a8:	f5b5 7f40 	cmp.w	r5, #768	; 0x300
    22ac:	d031      	beq.n	2312 <gpio_nrfx_pin_configure+0xc6>
    22ae:	f5b5 7f00 	cmp.w	r5, #512	; 0x200
    22b2:	d1eb      	bne.n	228c <gpio_nrfx_pin_configure+0x40>
    22b4:	2502      	movs	r5, #2
    22b6:	0322      	lsls	r2, r4, #12
    22b8:	d52d      	bpl.n	2316 <gpio_nrfx_pin_configure+0xca>
    22ba:	2301      	movs	r3, #1
    22bc:	6872      	ldr	r2, [r6, #4]
    22be:	408b      	lsls	r3, r1
    22c0:	6093      	str	r3, [r2, #8]
    22c2:	6932      	ldr	r2, [r6, #16]
    22c4:	bb82      	cbnz	r2, 2328 <gpio_nrfx_pin_configure+0xdc>
    22c6:	f007 031f 	and.w	r3, r7, #31
    22ca:	097f      	lsrs	r7, r7, #5
    22cc:	d02a      	beq.n	2324 <gpio_nrfx_pin_configure+0xd8>
    22ce:	2f01      	cmp	r7, #1
    22d0:	d177      	bne.n	23c2 <gpio_nrfx_pin_configure+0x176>
    22d2:	4a3e      	ldr	r2, [pc, #248]	; (23cc <gpio_nrfx_pin_configure+0x180>)
    22d4:	eb02 0283 	add.w	r2, r2, r3, lsl #2
    22d8:	f484 3380 	eor.w	r3, r4, #65536	; 0x10000
    22dc:	f8d2 1200 	ldr.w	r1, [r2, #512]	; 0x200
    22e0:	f3c3 4300 	ubfx	r3, r3, #16, #1
    22e4:	f3c4 4440 	ubfx	r4, r4, #17, #1
    22e8:	ea44 0443 	orr.w	r4, r4, r3, lsl #1
    22ec:	f421 6170 	bic.w	r1, r1, #3840	; 0xf00
    22f0:	ea44 0480 	orr.w	r4, r4, r0, lsl #2
    22f4:	f021 010f 	bic.w	r1, r1, #15
    22f8:	ea44 2305 	orr.w	r3, r4, r5, lsl #8
    22fc:	430b      	orrs	r3, r1
    22fe:	f8c2 3200 	str.w	r3, [r2, #512]	; 0x200
    2302:	2000      	movs	r0, #0
    2304:	e7c4      	b.n	2290 <gpio_nrfx_pin_configure+0x44>
    2306:	2507      	movs	r5, #7
    2308:	e7d5      	b.n	22b6 <gpio_nrfx_pin_configure+0x6a>
    230a:	2504      	movs	r5, #4
    230c:	e7d3      	b.n	22b6 <gpio_nrfx_pin_configure+0x6a>
    230e:	2505      	movs	r5, #5
    2310:	e7d1      	b.n	22b6 <gpio_nrfx_pin_configure+0x6a>
    2312:	2503      	movs	r5, #3
    2314:	e7cf      	b.n	22b6 <gpio_nrfx_pin_configure+0x6a>
    2316:	0363      	lsls	r3, r4, #13
    2318:	bf41      	itttt	mi
    231a:	2301      	movmi	r3, #1
    231c:	6872      	ldrmi	r2, [r6, #4]
    231e:	408b      	lslmi	r3, r1
    2320:	60d3      	strmi	r3, [r2, #12]
    2322:	e7ce      	b.n	22c2 <gpio_nrfx_pin_configure+0x76>
    2324:	4a2a      	ldr	r2, [pc, #168]	; (23d0 <gpio_nrfx_pin_configure+0x184>)
    2326:	e7d5      	b.n	22d4 <gpio_nrfx_pin_configure+0x88>
    2328:	3610      	adds	r6, #16
    232a:	4639      	mov	r1, r7
    232c:	4630      	mov	r0, r6
    232e:	f10d 0202 	add.w	r2, sp, #2
    2332:	f001 fad3 	bl	38dc <nrfx_gpiote_channel_get>
    2336:	f414 3f40 	tst.w	r4, #196608	; 0x30000
    233a:	4680      	mov	r8, r0
    233c:	d10c      	bne.n	2358 <gpio_nrfx_pin_configure+0x10c>
    233e:	4639      	mov	r1, r7
    2340:	4630      	mov	r0, r6
    2342:	f004 fda4 	bl	6e8e <nrfx_gpiote_pin_uninit>
    2346:	4b23      	ldr	r3, [pc, #140]	; (23d4 <gpio_nrfx_pin_configure+0x188>)
    2348:	4598      	cmp	r8, r3
    234a:	d1da      	bne.n	2302 <gpio_nrfx_pin_configure+0xb6>
    234c:	4630      	mov	r0, r6
    234e:	f89d 1002 	ldrb.w	r1, [sp, #2]
    2352:	f001 fb19 	bl	3988 <nrfx_gpiote_channel_free>
    2356:	e7d4      	b.n	2302 <gpio_nrfx_pin_configure+0xb6>
    2358:	f04f 0900 	mov.w	r9, #0
    235c:	ab01      	add	r3, sp, #4
    235e:	4639      	mov	r1, r7
    2360:	4630      	mov	r0, r6
    2362:	aa03      	add	r2, sp, #12
    2364:	e9cd 3904 	strd	r3, r9, [sp, #16]
    2368:	e9cd 9901 	strd	r9, r9, [sp, #4]
    236c:	f8cd 900c 	str.w	r9, [sp, #12]
    2370:	f001 f970 	bl	3654 <nrfx_gpiote_input_configure>
    2374:	4b17      	ldr	r3, [pc, #92]	; (23d4 <gpio_nrfx_pin_configure+0x188>)
    2376:	4298      	cmp	r0, r3
    2378:	d188      	bne.n	228c <gpio_nrfx_pin_configure+0x40>
    237a:	f414 3300 	ands.w	r3, r4, #131072	; 0x20000
    237e:	d015      	beq.n	23ac <gpio_nrfx_pin_configure+0x160>
    2380:	f89d 3003 	ldrb.w	r3, [sp, #3]
    2384:	f484 3480 	eor.w	r4, r4, #65536	; 0x10000
    2388:	f3c4 4400 	ubfx	r4, r4, #16, #1
    238c:	f88d 300e 	strb.w	r3, [sp, #14]
    2390:	4639      	mov	r1, r7
    2392:	464b      	mov	r3, r9
    2394:	4630      	mov	r0, r6
    2396:	aa03      	add	r2, sp, #12
    2398:	f88d 500c 	strb.w	r5, [sp, #12]
    239c:	f88d 400d 	strb.w	r4, [sp, #13]
    23a0:	f001 fa14 	bl	37cc <nrfx_gpiote_output_configure>
    23a4:	4b0b      	ldr	r3, [pc, #44]	; (23d4 <gpio_nrfx_pin_configure+0x188>)
    23a6:	4298      	cmp	r0, r3
    23a8:	d0cd      	beq.n	2346 <gpio_nrfx_pin_configure+0xfa>
    23aa:	e76f      	b.n	228c <gpio_nrfx_pin_configure+0x40>
    23ac:	e9cd 3304 	strd	r3, r3, [sp, #16]
    23b0:	4639      	mov	r1, r7
    23b2:	f10d 0303 	add.w	r3, sp, #3
    23b6:	4630      	mov	r0, r6
    23b8:	aa03      	add	r2, sp, #12
    23ba:	9303      	str	r3, [sp, #12]
    23bc:	f001 f94a 	bl	3654 <nrfx_gpiote_input_configure>
    23c0:	e7f0      	b.n	23a4 <gpio_nrfx_pin_configure+0x158>
    23c2:	3380      	adds	r3, #128	; 0x80
    23c4:	f852 3023 	ldr.w	r3, [r2, r3, lsl #2]
    23c8:	deff      	udf	#255	; 0xff
    23ca:	bf00      	nop
    23cc:	50842800 	.word	0x50842800
    23d0:	50842500 	.word	0x50842500
    23d4:	0bad0000 	.word	0x0bad0000

000023d8 <event_handler>:
    23d8:	7802      	ldrb	r2, [r0, #0]
    23da:	690b      	ldr	r3, [r1, #16]
    23dc:	2a01      	cmp	r2, #1
    23de:	d008      	beq.n	23f2 <event_handler+0x1a>
    23e0:	2a02      	cmp	r2, #2
    23e2:	d008      	beq.n	23f6 <event_handler+0x1e>
    23e4:	b94a      	cbnz	r2, 23fa <event_handler+0x22>
    23e6:	4a06      	ldr	r2, [pc, #24]	; (2400 <event_handler+0x28>)
    23e8:	621a      	str	r2, [r3, #32]
    23ea:	f103 0010 	add.w	r0, r3, #16
    23ee:	f002 b8d9 	b.w	45a4 <z_impl_k_sem_give>
    23f2:	4a04      	ldr	r2, [pc, #16]	; (2404 <event_handler+0x2c>)
    23f4:	e7f8      	b.n	23e8 <event_handler+0x10>
    23f6:	4a04      	ldr	r2, [pc, #16]	; (2408 <event_handler+0x30>)
    23f8:	e7f6      	b.n	23e8 <event_handler+0x10>
    23fa:	4a04      	ldr	r2, [pc, #16]	; (240c <event_handler+0x34>)
    23fc:	e7f4      	b.n	23e8 <event_handler+0x10>
    23fe:	bf00      	nop
    2400:	0bad0000 	.word	0x0bad0000
    2404:	0bae0001 	.word	0x0bae0001
    2408:	0bae0002 	.word	0x0bae0002
    240c:	0bad0001 	.word	0x0bad0001

00002410 <i2c_nrfx_twim_transfer>:
    2410:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    2414:	b087      	sub	sp, #28
    2416:	9304      	str	r3, [sp, #16]
    2418:	6843      	ldr	r3, [r0, #4]
    241a:	4605      	mov	r5, r0
    241c:	f8d3 9028 	ldr.w	r9, [r3, #40]	; 0x28
    2420:	8b9b      	ldrh	r3, [r3, #28]
    2422:	460c      	mov	r4, r1
    2424:	4690      	mov	r8, r2
    2426:	6907      	ldr	r7, [r0, #16]
    2428:	9303      	str	r3, [sp, #12]
    242a:	f04f 32ff 	mov.w	r2, #4294967295	; 0xffffffff
    242e:	f04f 33ff 	mov.w	r3, #4294967295	; 0xffffffff
    2432:	4638      	mov	r0, r7
    2434:	f002 f8ea 	bl	460c <z_impl_k_sem_take>
    2438:	f107 0310 	add.w	r3, r7, #16
    243c:	9302      	str	r3, [sp, #8]
    243e:	2600      	movs	r6, #0
    2440:	2300      	movs	r3, #0
    2442:	2200      	movs	r2, #0
    2444:	f107 0010 	add.w	r0, r7, #16
    2448:	f002 f8e0 	bl	460c <z_impl_k_sem_take>
    244c:	4633      	mov	r3, r6
    244e:	4546      	cmp	r6, r8
    2450:	d301      	bcc.n	2456 <i2c_nrfx_twim_transfer+0x46>
    2452:	2300      	movs	r3, #0
    2454:	e04d      	b.n	24f2 <i2c_nrfx_twim_transfer+0xe2>
    2456:	7a20      	ldrb	r0, [r4, #8]
    2458:	0701      	lsls	r1, r0, #28
    245a:	d475      	bmi.n	2548 <i2c_nrfx_twim_transfer+0x138>
    245c:	3601      	adds	r6, #1
    245e:	4546      	cmp	r6, r8
    2460:	6821      	ldr	r1, [r4, #0]
    2462:	d20b      	bcs.n	247c <i2c_nrfx_twim_transfer+0x6c>
    2464:	0782      	lsls	r2, r0, #30
    2466:	d409      	bmi.n	247c <i2c_nrfx_twim_transfer+0x6c>
    2468:	7d22      	ldrb	r2, [r4, #20]
    246a:	ea80 0c02 	eor.w	ip, r0, r2
    246e:	f00c 0c01 	and.w	ip, ip, #1
    2472:	f002 0204 	and.w	r2, r2, #4
    2476:	ea5c 0c02 	orrs.w	ip, ip, r2
    247a:	d008      	beq.n	248e <i2c_nrfx_twim_transfer+0x7e>
    247c:	b923      	cbnz	r3, 2488 <i2c_nrfx_twim_transfer+0x78>
    247e:	f001 4260 	and.w	r2, r1, #3758096384	; 0xe0000000
    2482:	f1b2 5f00 	cmp.w	r2, #536870912	; 0x20000000
    2486:	d01a      	beq.n	24be <i2c_nrfx_twim_transfer+0xae>
    2488:	f04f 0a00 	mov.w	sl, #0
    248c:	e001      	b.n	2492 <i2c_nrfx_twim_transfer+0x82>
    248e:	f04f 0a01 	mov.w	sl, #1
    2492:	6862      	ldr	r2, [r4, #4]
    2494:	f8dd e00c 	ldr.w	lr, [sp, #12]
    2498:	eb03 0c02 	add.w	ip, r3, r2
    249c:	45f4      	cmp	ip, lr
    249e:	d856      	bhi.n	254e <i2c_nrfx_twim_transfer+0x13e>
    24a0:	07c0      	lsls	r0, r0, #31
    24a2:	d405      	bmi.n	24b0 <i2c_nrfx_twim_transfer+0xa0>
    24a4:	eb09 0003 	add.w	r0, r9, r3
    24a8:	9305      	str	r3, [sp, #20]
    24aa:	f004 feb2 	bl	7212 <memcpy>
    24ae:	9b05      	ldr	r3, [sp, #20]
    24b0:	6862      	ldr	r2, [r4, #4]
    24b2:	441a      	add	r2, r3
    24b4:	b293      	uxth	r3, r2
    24b6:	f1ba 0f00 	cmp.w	sl, #0
    24ba:	d12e      	bne.n	251a <i2c_nrfx_twim_transfer+0x10a>
    24bc:	bb13      	cbnz	r3, 2504 <i2c_nrfx_twim_transfer+0xf4>
    24be:	f04f 0a00 	mov.w	sl, #0
    24c2:	f8d4 b000 	ldr.w	fp, [r4]
    24c6:	88a3      	ldrh	r3, [r4, #4]
    24c8:	9a04      	ldr	r2, [sp, #16]
    24ca:	7a21      	ldrb	r1, [r4, #8]
    24cc:	4628      	mov	r0, r5
    24ce:	9200      	str	r2, [sp, #0]
    24d0:	465a      	mov	r2, fp
    24d2:	f000 f861 	bl	2598 <i2c_nrfx_twim_msg_transfer>
    24d6:	1e03      	subs	r3, r0, #0
    24d8:	db0b      	blt.n	24f2 <i2c_nrfx_twim_transfer+0xe2>
    24da:	f44f 4280 	mov.w	r2, #16384	; 0x4000
    24de:	2300      	movs	r3, #0
    24e0:	9802      	ldr	r0, [sp, #8]
    24e2:	f002 f893 	bl	460c <z_impl_k_sem_take>
    24e6:	b180      	cbz	r0, 250a <i2c_nrfx_twim_transfer+0xfa>
    24e8:	4628      	mov	r0, r5
    24ea:	f000 f835 	bl	2558 <i2c_nrfx_twim_recover_bus>
    24ee:	f06f 0304 	mvn.w	r3, #4
    24f2:	9302      	str	r3, [sp, #8]
    24f4:	4638      	mov	r0, r7
    24f6:	f002 f855 	bl	45a4 <z_impl_k_sem_give>
    24fa:	9b02      	ldr	r3, [sp, #8]
    24fc:	4618      	mov	r0, r3
    24fe:	b007      	add	sp, #28
    2500:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    2504:	469a      	mov	sl, r3
    2506:	46cb      	mov	fp, r9
    2508:	e7de      	b.n	24c8 <i2c_nrfx_twim_transfer+0xb8>
    250a:	6a3b      	ldr	r3, [r7, #32]
    250c:	4a11      	ldr	r2, [pc, #68]	; (2554 <i2c_nrfx_twim_transfer+0x144>)
    250e:	4293      	cmp	r3, r2
    2510:	d1ed      	bne.n	24ee <i2c_nrfx_twim_transfer+0xde>
    2512:	7a23      	ldrb	r3, [r4, #8]
    2514:	07db      	lsls	r3, r3, #31
    2516:	d402      	bmi.n	251e <i2c_nrfx_twim_transfer+0x10e>
    2518:	2300      	movs	r3, #0
    251a:	340c      	adds	r4, #12
    251c:	e797      	b.n	244e <i2c_nrfx_twim_transfer+0x3e>
    251e:	45cb      	cmp	fp, r9
    2520:	d1fa      	bne.n	2518 <i2c_nrfx_twim_transfer+0x108>
    2522:	46a3      	mov	fp, r4
    2524:	e009      	b.n	253a <i2c_nrfx_twim_transfer+0x12a>
    2526:	ebaa 0102 	sub.w	r1, sl, r2
    252a:	fa1f fa81 	uxth.w	sl, r1
    252e:	f8db 000c 	ldr.w	r0, [fp, #12]
    2532:	fa19 f181 	uxtah	r1, r9, r1
    2536:	f004 fe6c 	bl	7212 <memcpy>
    253a:	f8db 2004 	ldr.w	r2, [fp, #4]
    253e:	f1ab 0b0c 	sub.w	fp, fp, #12
    2542:	4592      	cmp	sl, r2
    2544:	d2ef      	bcs.n	2526 <i2c_nrfx_twim_transfer+0x116>
    2546:	e7e7      	b.n	2518 <i2c_nrfx_twim_transfer+0x108>
    2548:	f06f 0385 	mvn.w	r3, #133	; 0x85
    254c:	e7d1      	b.n	24f2 <i2c_nrfx_twim_transfer+0xe2>
    254e:	f06f 031b 	mvn.w	r3, #27
    2552:	e7ce      	b.n	24f2 <i2c_nrfx_twim_transfer+0xe2>
    2554:	0bad0000 	.word	0x0bad0000

00002558 <i2c_nrfx_twim_recover_bus>:
    2558:	b570      	push	{r4, r5, r6, lr}
    255a:	6844      	ldr	r4, [r0, #4]
    255c:	6823      	ldr	r3, [r4, #0]
    255e:	4620      	mov	r0, r4
    2560:	f8d3 5508 	ldr.w	r5, [r3, #1288]	; 0x508
    2564:	f8d3 650c 	ldr.w	r6, [r3, #1292]	; 0x50c
    2568:	f001 fbd8 	bl	3d1c <nrfx_twim_disable>
    256c:	4631      	mov	r1, r6
    256e:	4628      	mov	r0, r5
    2570:	f001 fe70 	bl	4254 <nrfx_twi_twim_bus_recover>
    2574:	4605      	mov	r5, r0
    2576:	2100      	movs	r1, #0
    2578:	6a60      	ldr	r0, [r4, #36]	; 0x24
    257a:	f004 f9a9 	bl	68d0 <pinctrl_apply_state.isra.0>
    257e:	4620      	mov	r0, r4
    2580:	f001 fbbc 	bl	3cfc <nrfx_twim_enable>
    2584:	4b03      	ldr	r3, [pc, #12]	; (2594 <i2c_nrfx_twim_recover_bus+0x3c>)
    2586:	429d      	cmp	r5, r3
    2588:	bf14      	ite	ne
    258a:	f06f 000f 	mvnne.w	r0, #15
    258e:	2000      	moveq	r0, #0
    2590:	bd70      	pop	{r4, r5, r6, pc}
    2592:	bf00      	nop
    2594:	0bad0000 	.word	0x0bad0000

00002598 <i2c_nrfx_twim_msg_transfer>:
    2598:	b5f0      	push	{r4, r5, r6, r7, lr}
    259a:	460c      	mov	r4, r1
    259c:	461d      	mov	r5, r3
    259e:	4616      	mov	r6, r2
    25a0:	b087      	sub	sp, #28
    25a2:	6847      	ldr	r7, [r0, #4]
    25a4:	2212      	movs	r2, #18
    25a6:	2100      	movs	r1, #0
    25a8:	f10d 0006 	add.w	r0, sp, #6
    25ac:	f004 fe3e 	bl	722c <memset>
    25b0:	f004 0301 	and.w	r3, r4, #1
    25b4:	f88d 3004 	strb.w	r3, [sp, #4]
    25b8:	f8bd 3030 	ldrh.w	r3, [sp, #48]	; 0x30
    25bc:	9502      	str	r5, [sp, #8]
    25be:	f88d 3005 	strb.w	r3, [sp, #5]
    25c2:	8dbb      	ldrh	r3, [r7, #44]	; 0x2c
    25c4:	9604      	str	r6, [sp, #16]
    25c6:	42ab      	cmp	r3, r5
    25c8:	d314      	bcc.n	25f4 <i2c_nrfx_twim_msg_transfer+0x5c>
    25ca:	f084 0202 	eor.w	r2, r4, #2
    25ce:	f3c2 0240 	ubfx	r2, r2, #1, #1
    25d2:	4638      	mov	r0, r7
    25d4:	0152      	lsls	r2, r2, #5
    25d6:	a901      	add	r1, sp, #4
    25d8:	f001 fbbe 	bl	3d58 <nrfx_twim_xfer>
    25dc:	4b08      	ldr	r3, [pc, #32]	; (2600 <i2c_nrfx_twim_msg_transfer+0x68>)
    25de:	4298      	cmp	r0, r3
    25e0:	d00b      	beq.n	25fa <i2c_nrfx_twim_msg_transfer+0x62>
    25e2:	330b      	adds	r3, #11
    25e4:	4298      	cmp	r0, r3
    25e6:	bf14      	ite	ne
    25e8:	f06f 0004 	mvnne.w	r0, #4
    25ec:	f06f 000f 	mvneq.w	r0, #15
    25f0:	b007      	add	sp, #28
    25f2:	bdf0      	pop	{r4, r5, r6, r7, pc}
    25f4:	f06f 001b 	mvn.w	r0, #27
    25f8:	e7fa      	b.n	25f0 <i2c_nrfx_twim_msg_transfer+0x58>
    25fa:	2000      	movs	r0, #0
    25fc:	e7f8      	b.n	25f0 <i2c_nrfx_twim_msg_transfer+0x58>
    25fe:	bf00      	nop
    2600:	0bad0000 	.word	0x0bad0000

00002604 <i2c_nrfx_twim_common_init>:
    2604:	b538      	push	{r3, r4, r5, lr}
    2606:	4604      	mov	r4, r0
    2608:	6845      	ldr	r5, [r0, #4]
    260a:	6a2b      	ldr	r3, [r5, #32]
    260c:	4798      	blx	r3
    260e:	2101      	movs	r1, #1
    2610:	6a68      	ldr	r0, [r5, #36]	; 0x24
    2612:	f004 f95d 	bl	68d0 <pinctrl_apply_state.isra.0>
    2616:	4623      	mov	r3, r4
    2618:	4628      	mov	r0, r5
    261a:	69aa      	ldr	r2, [r5, #24]
    261c:	f105 0108 	add.w	r1, r5, #8
    2620:	f001 fb32 	bl	3c88 <nrfx_twim_init>
    2624:	4b06      	ldr	r3, [pc, #24]	; (2640 <i2c_nrfx_twim_common_init+0x3c>)
    2626:	4298      	cmp	r0, r3
    2628:	d106      	bne.n	2638 <i2c_nrfx_twim_common_init+0x34>
    262a:	2101      	movs	r1, #1
    262c:	4620      	mov	r0, r4
    262e:	f004 f97b 	bl	6928 <twim_nrfx_pm_action>
    2632:	ea00 70e0 	and.w	r0, r0, r0, asr #31
    2636:	bd38      	pop	{r3, r4, r5, pc}
    2638:	f06f 0004 	mvn.w	r0, #4
    263c:	e7fb      	b.n	2636 <i2c_nrfx_twim_common_init+0x32>
    263e:	bf00      	nop
    2640:	0bad0000 	.word	0x0bad0000

00002644 <nrf_gpio_pin_port_decode>:
    2644:	6803      	ldr	r3, [r0, #0]
    2646:	f003 021f 	and.w	r2, r3, #31
    264a:	095b      	lsrs	r3, r3, #5
    264c:	6002      	str	r2, [r0, #0]
    264e:	d004      	beq.n	265a <nrf_gpio_pin_port_decode+0x16>
    2650:	2b01      	cmp	r3, #1
    2652:	4803      	ldr	r0, [pc, #12]	; (2660 <nrf_gpio_pin_port_decode+0x1c>)
    2654:	bf18      	it	ne
    2656:	2000      	movne	r0, #0
    2658:	4770      	bx	lr
    265a:	4802      	ldr	r0, [pc, #8]	; (2664 <nrf_gpio_pin_port_decode+0x20>)
    265c:	4770      	bx	lr
    265e:	bf00      	nop
    2660:	50842800 	.word	0x50842800
    2664:	50842500 	.word	0x50842500

00002668 <pinctrl_configure_pins>:
    2668:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    266c:	4615      	mov	r5, r2
    266e:	4683      	mov	fp, r0
    2670:	f240 18ff 	movw	r8, #511	; 0x1ff
    2674:	f8df 9188 	ldr.w	r9, [pc, #392]	; 2800 <pinctrl_configure_pins+0x198>
    2678:	f8df a188 	ldr.w	sl, [pc, #392]	; 2804 <pinctrl_configure_pins+0x19c>
    267c:	b085      	sub	sp, #20
    267e:	eb00 0181 	add.w	r1, r0, r1, lsl #2
    2682:	4559      	cmp	r1, fp
    2684:	d103      	bne.n	268e <pinctrl_configure_pins+0x26>
    2686:	2000      	movs	r0, #0
    2688:	b005      	add	sp, #20
    268a:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    268e:	f8db 3000 	ldr.w	r3, [fp]
    2692:	f3c3 22c3 	ubfx	r2, r3, #11, #4
    2696:	2a08      	cmp	r2, #8
    2698:	f3c3 0408 	ubfx	r4, r3, #0, #9
    269c:	f200 80aa 	bhi.w	27f4 <pinctrl_configure_pins+0x18c>
    26a0:	0c9b      	lsrs	r3, r3, #18
    26a2:	4544      	cmp	r4, r8
    26a4:	bf08      	it	eq
    26a6:	f04f 34ff 	moveq.w	r4, #4294967295	; 0xffffffff
    26aa:	f819 7002 	ldrb.w	r7, [r9, r2]
    26ae:	2b22      	cmp	r3, #34	; 0x22
    26b0:	f200 80a3 	bhi.w	27fa <pinctrl_configure_pins+0x192>
    26b4:	e8df f003 	tbb	[pc, r3]
    26b8:	221f1912 	.word	0x221f1912
    26bc:	a1222b25 	.word	0xa1222b25
    26c0:	3aa1a1a1 	.word	0x3aa1a1a1
    26c4:	a1a1a167 	.word	0xa1a1a167
    26c8:	a1a1a1a1 	.word	0xa1a1a1a1
    26cc:	7f6aa1a1 	.word	0x7f6aa1a1
    26d0:	a1a18582 	.word	0xa1a18582
    26d4:	928f88a1 	.word	0x928f88a1
    26d8:	9895      	.short	0x9895
    26da:	9b          	.byte	0x9b
    26db:	00          	.byte	0x00
    26dc:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    26e0:	1c60      	adds	r0, r4, #1
    26e2:	d15d      	bne.n	27a0 <pinctrl_configure_pins+0x138>
    26e4:	f10b 0b04 	add.w	fp, fp, #4
    26e8:	e7cb      	b.n	2682 <pinctrl_configure_pins+0x1a>
    26ea:	f8c5 4514 	str.w	r4, [r5, #1300]	; 0x514
    26ee:	1c62      	adds	r2, r4, #1
    26f0:	d0f8      	beq.n	26e4 <pinctrl_configure_pins+0x7c>
    26f2:	2600      	movs	r6, #0
    26f4:	e05d      	b.n	27b2 <pinctrl_configure_pins+0x14a>
    26f6:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    26fa:	e7f1      	b.n	26e0 <pinctrl_configure_pins+0x78>
    26fc:	f8c5 4510 	str.w	r4, [r5, #1296]	; 0x510
    2700:	e7f5      	b.n	26ee <pinctrl_configure_pins+0x86>
    2702:	1c63      	adds	r3, r4, #1
    2704:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    2708:	d0ec      	beq.n	26e4 <pinctrl_configure_pins+0x7c>
    270a:	2600      	movs	r6, #0
    270c:	e004      	b.n	2718 <pinctrl_configure_pins+0xb0>
    270e:	1c66      	adds	r6, r4, #1
    2710:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    2714:	d0e6      	beq.n	26e4 <pinctrl_configure_pins+0x7c>
    2716:	2601      	movs	r6, #1
    2718:	a803      	add	r0, sp, #12
    271a:	9403      	str	r4, [sp, #12]
    271c:	f7ff ff92 	bl	2644 <nrf_gpio_pin_port_decode>
    2720:	2201      	movs	r2, #1
    2722:	9b03      	ldr	r3, [sp, #12]
    2724:	fa02 f303 	lsl.w	r3, r2, r3
    2728:	60c3      	str	r3, [r0, #12]
    272a:	e008      	b.n	273e <pinctrl_configure_pins+0xd6>
    272c:	f8c5 4508 	str.w	r4, [r5, #1288]	; 0x508
    2730:	2f00      	cmp	r7, #0
    2732:	d1dc      	bne.n	26ee <pinctrl_configure_pins+0x86>
    2734:	1c63      	adds	r3, r4, #1
    2736:	d0d5      	beq.n	26e4 <pinctrl_configure_pins+0x7c>
    2738:	2600      	movs	r6, #0
    273a:	2706      	movs	r7, #6
    273c:	4632      	mov	r2, r6
    273e:	f8db 3000 	ldr.w	r3, [fp]
    2742:	9403      	str	r4, [sp, #12]
    2744:	f403 4000 	and.w	r0, r3, #32768	; 0x8000
    2748:	2800      	cmp	r0, #0
    274a:	bf18      	it	ne
    274c:	2200      	movne	r2, #0
    274e:	a803      	add	r0, sp, #12
    2750:	bf18      	it	ne
    2752:	2601      	movne	r6, #1
    2754:	9301      	str	r3, [sp, #4]
    2756:	9200      	str	r2, [sp, #0]
    2758:	f7ff ff74 	bl	2644 <nrf_gpio_pin_port_decode>
    275c:	9c03      	ldr	r4, [sp, #12]
    275e:	9b01      	ldr	r3, [sp, #4]
    2760:	eb00 0084 	add.w	r0, r0, r4, lsl #2
    2764:	f8d0 4200 	ldr.w	r4, [r0, #512]	; 0x200
    2768:	f3c3 2c41 	ubfx	ip, r3, #9, #2
    276c:	9a00      	ldr	r2, [sp, #0]
    276e:	023b      	lsls	r3, r7, #8
    2770:	ea43 038c 	orr.w	r3, r3, ip, lsl #2
    2774:	4313      	orrs	r3, r2
    2776:	ea04 040a 	and.w	r4, r4, sl
    277a:	4323      	orrs	r3, r4
    277c:	ea43 0346 	orr.w	r3, r3, r6, lsl #1
    2780:	f8c0 3200 	str.w	r3, [r0, #512]	; 0x200
    2784:	e7ae      	b.n	26e4 <pinctrl_configure_pins+0x7c>
    2786:	f8c5 450c 	str.w	r4, [r5, #1292]	; 0x50c
    278a:	e7d1      	b.n	2730 <pinctrl_configure_pins+0xc8>
    278c:	f8c5 4560 	str.w	r4, [r5, #1376]	; 0x560
    2790:	1c60      	adds	r0, r4, #1
    2792:	f8db 3000 	ldr.w	r3, [fp]
    2796:	d0a5      	beq.n	26e4 <pinctrl_configure_pins+0x7c>
    2798:	f3c3 4300 	ubfx	r3, r3, #16, #1
    279c:	2b00      	cmp	r3, #0
    279e:	d0ba      	beq.n	2716 <pinctrl_configure_pins+0xae>
    27a0:	2601      	movs	r6, #1
    27a2:	a803      	add	r0, sp, #12
    27a4:	9403      	str	r4, [sp, #12]
    27a6:	f7ff ff4d 	bl	2644 <nrf_gpio_pin_port_decode>
    27aa:	9b03      	ldr	r3, [sp, #12]
    27ac:	fa06 f303 	lsl.w	r3, r6, r3
    27b0:	6083      	str	r3, [r0, #8]
    27b2:	4632      	mov	r2, r6
    27b4:	e7c3      	b.n	273e <pinctrl_configure_pins+0xd6>
    27b6:	f8c5 4564 	str.w	r4, [r5, #1380]	; 0x564
    27ba:	e7e9      	b.n	2790 <pinctrl_configure_pins+0x128>
    27bc:	f8c5 4568 	str.w	r4, [r5, #1384]	; 0x568
    27c0:	e7e6      	b.n	2790 <pinctrl_configure_pins+0x128>
    27c2:	f8c5 456c 	str.w	r4, [r5, #1388]	; 0x56c
    27c6:	e7e3      	b.n	2790 <pinctrl_configure_pins+0x128>
    27c8:	f8c5 4524 	str.w	r4, [r5, #1316]	; 0x524
    27cc:	1c62      	adds	r2, r4, #1
    27ce:	d089      	beq.n	26e4 <pinctrl_configure_pins+0x7c>
    27d0:	2601      	movs	r6, #1
    27d2:	2200      	movs	r2, #0
    27d4:	e7b3      	b.n	273e <pinctrl_configure_pins+0xd6>
    27d6:	f8c5 4528 	str.w	r4, [r5, #1320]	; 0x528
    27da:	e781      	b.n	26e0 <pinctrl_configure_pins+0x78>
    27dc:	f8c5 4530 	str.w	r4, [r5, #1328]	; 0x530
    27e0:	e7f4      	b.n	27cc <pinctrl_configure_pins+0x164>
    27e2:	f8c5 4534 	str.w	r4, [r5, #1332]	; 0x534
    27e6:	e7f1      	b.n	27cc <pinctrl_configure_pins+0x164>
    27e8:	f8c5 4538 	str.w	r4, [r5, #1336]	; 0x538
    27ec:	e7ee      	b.n	27cc <pinctrl_configure_pins+0x164>
    27ee:	f8c5 453c 	str.w	r4, [r5, #1340]	; 0x53c
    27f2:	e775      	b.n	26e0 <pinctrl_configure_pins+0x78>
    27f4:	f06f 0015 	mvn.w	r0, #21
    27f8:	e746      	b.n	2688 <pinctrl_configure_pins+0x20>
    27fa:	f06f 0085 	mvn.w	r0, #133	; 0x85
    27fe:	e743      	b.n	2688 <pinctrl_configure_pins+0x20>
    2800:	00007ef9 	.word	0x00007ef9
    2804:	fffcf0f0 	.word	0xfffcf0f0

00002808 <mpu6050_convert_gyro>:
    2808:	23b4      	movs	r3, #180	; 0xb4
    280a:	b570      	push	{r4, r5, r6, lr}
    280c:	4d08      	ldr	r5, [pc, #32]	; (2830 <mpu6050_convert_gyro+0x28>)
    280e:	4604      	mov	r4, r0
    2810:	17ce      	asrs	r6, r1, #31
    2812:	fba1 0105 	umull	r0, r1, r1, r5
    2816:	435a      	muls	r2, r3
    2818:	fb05 1106 	mla	r1, r5, r6, r1
    281c:	2300      	movs	r3, #0
    281e:	f7fe f869 	bl	8f4 <__aeabi_ldivmod>
    2822:	2300      	movs	r3, #0
    2824:	4a03      	ldr	r2, [pc, #12]	; (2834 <mpu6050_convert_gyro+0x2c>)
    2826:	f7fe f865 	bl	8f4 <__aeabi_ldivmod>
    282a:	e9c4 0200 	strd	r0, r2, [r4]
    282e:	bd70      	pop	{r4, r5, r6, pc}
    2830:	01df5e70 	.word	0x01df5e70
    2834:	000f4240 	.word	0x000f4240

00002838 <mpu6050_channel_get>:
    2838:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    283a:	4615      	mov	r5, r2
    283c:	6904      	ldr	r4, [r0, #16]
    283e:	290c      	cmp	r1, #12
    2840:	f200 80d4 	bhi.w	29ec <mpu6050_channel_get+0x1b4>
    2844:	e8df f001 	tbb	[pc, r1]
    2848:	07888566 	.word	0x07888566
    284c:	8ba9a5a0 	.word	0x8ba9a5a0
    2850:	d2d2d2d2 	.word	0xd2d2d2d2
    2854:	ad          	.byte	0xad
    2855:	00          	.byte	0x00
    2856:	4e67      	ldr	r6, [pc, #412]	; (29f4 <mpu6050_channel_get+0x1bc>)
    2858:	f9b4 0000 	ldrsh.w	r0, [r4]
    285c:	88e1      	ldrh	r1, [r4, #6]
    285e:	17c3      	asrs	r3, r0, #31
    2860:	fba0 0c06 	umull	r0, ip, r0, r6
    2864:	fb06 cc03 	mla	ip, r6, r3, ip
    2868:	f1c1 0220 	rsb	r2, r1, #32
    286c:	f1b1 0320 	subs.w	r3, r1, #32
    2870:	fa0c f202 	lsl.w	r2, ip, r2
    2874:	fa20 f001 	lsr.w	r0, r0, r1
    2878:	bf58      	it	pl
    287a:	fa4c f303 	asrpl.w	r3, ip, r3
    287e:	ea40 0002 	orr.w	r0, r0, r2
    2882:	bf58      	it	pl
    2884:	4318      	orrpl	r0, r3
    2886:	fa4c f101 	asr.w	r1, ip, r1
    288a:	2300      	movs	r3, #0
    288c:	4a5a      	ldr	r2, [pc, #360]	; (29f8 <mpu6050_channel_get+0x1c0>)
    288e:	f7fe f831 	bl	8f4 <__aeabi_ldivmod>
    2892:	e9c5 0200 	strd	r0, r2, [r5]
    2896:	f9b4 0002 	ldrsh.w	r0, [r4, #2]
    289a:	88e1      	ldrh	r1, [r4, #6]
    289c:	17c3      	asrs	r3, r0, #31
    289e:	fba0 0c06 	umull	r0, ip, r0, r6
    28a2:	fb06 cc03 	mla	ip, r6, r3, ip
    28a6:	f1c1 0220 	rsb	r2, r1, #32
    28aa:	f1b1 0320 	subs.w	r3, r1, #32
    28ae:	fa0c f202 	lsl.w	r2, ip, r2
    28b2:	fa20 f001 	lsr.w	r0, r0, r1
    28b6:	bf58      	it	pl
    28b8:	fa4c f303 	asrpl.w	r3, ip, r3
    28bc:	ea40 0002 	orr.w	r0, r0, r2
    28c0:	bf58      	it	pl
    28c2:	4318      	orrpl	r0, r3
    28c4:	fa4c f101 	asr.w	r1, ip, r1
    28c8:	2300      	movs	r3, #0
    28ca:	4a4b      	ldr	r2, [pc, #300]	; (29f8 <mpu6050_channel_get+0x1c0>)
    28cc:	f7fe f812 	bl	8f4 <__aeabi_ldivmod>
    28d0:	e9c5 0202 	strd	r0, r2, [r5, #8]
    28d4:	f9b4 0004 	ldrsh.w	r0, [r4, #4]
    28d8:	88e1      	ldrh	r1, [r4, #6]
    28da:	17c3      	asrs	r3, r0, #31
    28dc:	fba0 0706 	umull	r0, r7, r0, r6
    28e0:	fb06 7703 	mla	r7, r6, r3, r7
    28e4:	f1c1 0220 	rsb	r2, r1, #32
    28e8:	f1b1 0320 	subs.w	r3, r1, #32
    28ec:	fa20 f001 	lsr.w	r0, r0, r1
    28f0:	fa07 f202 	lsl.w	r2, r7, r2
    28f4:	ea40 0002 	orr.w	r0, r0, r2
    28f8:	bf5c      	itt	pl
    28fa:	fa47 f303 	asrpl.w	r3, r7, r3
    28fe:	4318      	orrpl	r0, r3
    2900:	4a3d      	ldr	r2, [pc, #244]	; (29f8 <mpu6050_channel_get+0x1c0>)
    2902:	2300      	movs	r3, #0
    2904:	fa47 f101 	asr.w	r1, r7, r1
    2908:	f7fd fff4 	bl	8f4 <__aeabi_ldivmod>
    290c:	e9c5 0204 	strd	r0, r2, [r5, #16]
    2910:	2000      	movs	r0, #0
    2912:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    2914:	f9b4 0000 	ldrsh.w	r0, [r4]
    2918:	4b36      	ldr	r3, [pc, #216]	; (29f4 <mpu6050_channel_get+0x1bc>)
    291a:	17c2      	asrs	r2, r0, #31
    291c:	fba0 0603 	umull	r0, r6, r0, r3
    2920:	fb03 6602 	mla	r6, r3, r2, r6
    2924:	88e1      	ldrh	r1, [r4, #6]
    2926:	f1c1 0220 	rsb	r2, r1, #32
    292a:	40c8      	lsrs	r0, r1
    292c:	fa06 f202 	lsl.w	r2, r6, r2
    2930:	f1b1 0320 	subs.w	r3, r1, #32
    2934:	ea40 0002 	orr.w	r0, r0, r2
    2938:	d402      	bmi.n	2940 <mpu6050_channel_get+0x108>
    293a:	fa46 f303 	asr.w	r3, r6, r3
    293e:	4318      	orrs	r0, r3
    2940:	2300      	movs	r3, #0
    2942:	4a2d      	ldr	r2, [pc, #180]	; (29f8 <mpu6050_channel_get+0x1c0>)
    2944:	fa46 f101 	asr.w	r1, r6, r1
    2948:	f7fd ffd4 	bl	8f4 <__aeabi_ldivmod>
    294c:	e9c5 0200 	strd	r0, r2, [r5]
    2950:	e7de      	b.n	2910 <mpu6050_channel_get+0xd8>
    2952:	f9b4 0002 	ldrsh.w	r0, [r4, #2]
    2956:	e7df      	b.n	2918 <mpu6050_channel_get+0xe0>
    2958:	f9b4 0004 	ldrsh.w	r0, [r4, #4]
    295c:	e7dc      	b.n	2918 <mpu6050_channel_get+0xe0>
    295e:	4628      	mov	r0, r5
    2960:	8a22      	ldrh	r2, [r4, #16]
    2962:	f9b4 100a 	ldrsh.w	r1, [r4, #10]
    2966:	f7ff ff4f 	bl	2808 <mpu6050_convert_gyro>
    296a:	8a22      	ldrh	r2, [r4, #16]
    296c:	f9b4 100c 	ldrsh.w	r1, [r4, #12]
    2970:	f105 0008 	add.w	r0, r5, #8
    2974:	f7ff ff48 	bl	2808 <mpu6050_convert_gyro>
    2978:	8a22      	ldrh	r2, [r4, #16]
    297a:	f9b4 100e 	ldrsh.w	r1, [r4, #14]
    297e:	f105 0010 	add.w	r0, r5, #16
    2982:	f7ff ff41 	bl	2808 <mpu6050_convert_gyro>
    2986:	e7c3      	b.n	2910 <mpu6050_channel_get+0xd8>
    2988:	8a22      	ldrh	r2, [r4, #16]
    298a:	f9b4 100a 	ldrsh.w	r1, [r4, #10]
    298e:	4628      	mov	r0, r5
    2990:	e7f7      	b.n	2982 <mpu6050_channel_get+0x14a>
    2992:	8a22      	ldrh	r2, [r4, #16]
    2994:	f9b4 100c 	ldrsh.w	r1, [r4, #12]
    2998:	e7f9      	b.n	298e <mpu6050_channel_get+0x156>
    299a:	8a22      	ldrh	r2, [r4, #16]
    299c:	f9b4 100e 	ldrsh.w	r1, [r4, #14]
    29a0:	e7f5      	b.n	298e <mpu6050_channel_get+0x156>
    29a2:	7ca3      	ldrb	r3, [r4, #18]
    29a4:	f9b4 0008 	ldrsh.w	r0, [r4, #8]
    29a8:	2b01      	cmp	r3, #1
    29aa:	ea4f 71e0 	mov.w	r1, r0, asr #31
    29ae:	d110      	bne.n	29d2 <mpu6050_channel_get+0x19a>
    29b0:	4c12      	ldr	r4, [pc, #72]	; (29fc <mpu6050_channel_get+0x1c4>)
    29b2:	2300      	movs	r3, #0
    29b4:	fba0 0604 	umull	r0, r6, r0, r4
    29b8:	4a11      	ldr	r2, [pc, #68]	; (2a00 <mpu6050_channel_get+0x1c8>)
    29ba:	fb04 6101 	mla	r1, r4, r1, r6
    29be:	f7fd ff99 	bl	8f4 <__aeabi_ldivmod>
    29c2:	4b10      	ldr	r3, [pc, #64]	; (2a04 <mpu6050_channel_get+0x1cc>)
    29c4:	18c0      	adds	r0, r0, r3
    29c6:	f04f 0300 	mov.w	r3, #0
    29ca:	4a0b      	ldr	r2, [pc, #44]	; (29f8 <mpu6050_channel_get+0x1c0>)
    29cc:	f141 0100 	adc.w	r1, r1, #0
    29d0:	e7ba      	b.n	2948 <mpu6050_channel_get+0x110>
    29d2:	4c09      	ldr	r4, [pc, #36]	; (29f8 <mpu6050_channel_get+0x1c0>)
    29d4:	2300      	movs	r3, #0
    29d6:	fba0 0604 	umull	r0, r6, r0, r4
    29da:	f44f 72aa 	mov.w	r2, #340	; 0x154
    29de:	fb04 6101 	mla	r1, r4, r1, r6
    29e2:	f7fd ff87 	bl	8f4 <__aeabi_ldivmod>
    29e6:	4b08      	ldr	r3, [pc, #32]	; (2a08 <mpu6050_channel_get+0x1d0>)
    29e8:	1818      	adds	r0, r3, r0
    29ea:	e7ec      	b.n	29c6 <mpu6050_channel_get+0x18e>
    29ec:	f06f 0085 	mvn.w	r0, #133	; 0x85
    29f0:	e78f      	b.n	2912 <mpu6050_channel_get+0xda>
    29f2:	bf00      	nop
    29f4:	0095a33a 	.word	0x0095a33a
    29f8:	000f4240 	.word	0x000f4240
    29fc:	3b9aca00 	.word	0x3b9aca00
    2a00:	0005182e 	.word	0x0005182e
    2a04:	01406f40 	.word	0x01406f40
    2a08:	02255100 	.word	0x02255100

00002a0c <uarte_nrfx_poll_out>:
    2a0c:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    2a10:	4604      	mov	r4, r0
    2a12:	460d      	mov	r5, r1
    2a14:	6847      	ldr	r7, [r0, #4]
    2a16:	f004 fb2f 	bl	7078 <k_is_in_isr>
    2a1a:	f04f 0820 	mov.w	r8, #32
    2a1e:	b988      	cbnz	r0, 2a44 <uarte_nrfx_poll_out+0x38>
    2a20:	4b26      	ldr	r3, [pc, #152]	; (2abc <uarte_nrfx_poll_out+0xb0>)
    2a22:	781b      	ldrb	r3, [r3, #0]
    2a24:	b173      	cbz	r3, 2a44 <uarte_nrfx_poll_out+0x38>
    2a26:	2664      	movs	r6, #100	; 0x64
    2a28:	6860      	ldr	r0, [r4, #4]
    2a2a:	f004 f8aa 	bl	6b82 <is_tx_ready.isra.0>
    2a2e:	b9f0      	cbnz	r0, 2a6e <uarte_nrfx_poll_out+0x62>
    2a30:	2001      	movs	r0, #1
    2a32:	f004 f8e8 	bl	6c06 <nrfx_busy_wait>
    2a36:	3e01      	subs	r6, #1
    2a38:	d1f6      	bne.n	2a28 <uarte_nrfx_poll_out+0x1c>
    2a3a:	2100      	movs	r1, #0
    2a3c:	2021      	movs	r0, #33	; 0x21
    2a3e:	f002 f8d3 	bl	4be8 <z_impl_k_sleep>
    2a42:	e7f0      	b.n	2a26 <uarte_nrfx_poll_out+0x1a>
    2a44:	f3ef 8611 	mrs	r6, BASEPRI
    2a48:	4631      	mov	r1, r6
    2a4a:	f388 8812 	msr	BASEPRI_MAX, r8
    2a4e:	f3bf 8f6f 	isb	sy
    2a52:	6860      	ldr	r0, [r4, #4]
    2a54:	f004 f895 	bl	6b82 <is_tx_ready.isra.0>
    2a58:	b9a8      	cbnz	r0, 2a86 <uarte_nrfx_poll_out+0x7a>
    2a5a:	f386 8811 	msr	BASEPRI, r6
    2a5e:	f3bf 8f6f 	isb	sy
    2a62:	e7ef      	b.n	2a44 <uarte_nrfx_poll_out+0x38>
    2a64:	f386 8811 	msr	BASEPRI, r6
    2a68:	f3bf 8f6f 	isb	sy
    2a6c:	e7e5      	b.n	2a3a <uarte_nrfx_poll_out+0x2e>
    2a6e:	f3ef 8611 	mrs	r6, BASEPRI
    2a72:	4631      	mov	r1, r6
    2a74:	f388 8812 	msr	BASEPRI_MAX, r8
    2a78:	f3bf 8f6f 	isb	sy
    2a7c:	6860      	ldr	r0, [r4, #4]
    2a7e:	f004 f880 	bl	6b82 <is_tx_ready.isra.0>
    2a82:	2800      	cmp	r0, #0
    2a84:	d0ee      	beq.n	2a64 <uarte_nrfx_poll_out+0x58>
    2a86:	69fb      	ldr	r3, [r7, #28]
    2a88:	2000      	movs	r0, #0
    2a8a:	701d      	strb	r5, [r3, #0]
    2a8c:	6863      	ldr	r3, [r4, #4]
    2a8e:	69fa      	ldr	r2, [r7, #28]
    2a90:	681b      	ldr	r3, [r3, #0]
    2a92:	f8c3 2544 	str.w	r2, [r3, #1348]	; 0x544
    2a96:	2201      	movs	r2, #1
    2a98:	f8c3 2548 	str.w	r2, [r3, #1352]	; 0x548
    2a9c:	f8c3 0120 	str.w	r0, [r3, #288]	; 0x120
    2aa0:	f8d3 4120 	ldr.w	r4, [r3, #288]	; 0x120
    2aa4:	f8c3 0158 	str.w	r0, [r3, #344]	; 0x158
    2aa8:	f8d3 0158 	ldr.w	r0, [r3, #344]	; 0x158
    2aac:	609a      	str	r2, [r3, #8]
    2aae:	f381 8811 	msr	BASEPRI, r1
    2ab2:	f3bf 8f6f 	isb	sy
    2ab6:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    2aba:	bf00      	nop
    2abc:	20000479 	.word	0x20000479

00002ac0 <uarte_0_init>:
    2ac0:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    2ac2:	4605      	mov	r5, r0
    2ac4:	2200      	movs	r2, #0
    2ac6:	2101      	movs	r1, #1
    2ac8:	2008      	movs	r0, #8
    2aca:	f7fe fd7f 	bl	15cc <z_arm_irq_priority_set>
    2ace:	2008      	movs	r0, #8
    2ad0:	f7fe fd60 	bl	1594 <arch_irq_enable>
    2ad4:	686b      	ldr	r3, [r5, #4]
    2ad6:	691a      	ldr	r2, [r3, #16]
    2ad8:	6818      	ldr	r0, [r3, #0]
    2ada:	f8c0 2524 	str.w	r2, [r0, #1316]	; 0x524
    2ade:	7d99      	ldrb	r1, [r3, #22]
    2ae0:	7d5a      	ldrb	r2, [r3, #21]
    2ae2:	430a      	orrs	r2, r1
    2ae4:	8b19      	ldrh	r1, [r3, #24]
    2ae6:	7d1b      	ldrb	r3, [r3, #20]
    2ae8:	430b      	orrs	r3, r1
    2aea:	4313      	orrs	r3, r2
    2aec:	f8c0 356c 	str.w	r3, [r0, #1388]	; 0x56c
    2af0:	686e      	ldr	r6, [r5, #4]
    2af2:	e9d6 4300 	ldrd	r4, r3, [r6]
    2af6:	f013 0301 	ands.w	r3, r3, #1
    2afa:	d048      	beq.n	2b8e <uarte_0_init+0xce>
    2afc:	692f      	ldr	r7, [r5, #16]
    2afe:	f107 0008 	add.w	r0, r7, #8
    2b02:	f004 f893 	bl	6c2c <nrfx_gppi_channel_alloc>
    2b06:	4b30      	ldr	r3, [pc, #192]	; (2bc8 <uarte_0_init+0x108>)
    2b08:	4298      	cmp	r0, r3
    2b0a:	d15a      	bne.n	2bc2 <uarte_0_init+0x102>
    2b0c:	7a38      	ldrb	r0, [r7, #8]
    2b0e:	f104 020c 	add.w	r2, r4, #12
    2b12:	f504 7190 	add.w	r1, r4, #288	; 0x120
    2b16:	f004 f882 	bl	6c1e <nrfx_gppi_channel_endpoints_setup>
    2b1a:	7a38      	ldrb	r0, [r7, #8]
    2b1c:	2701      	movs	r7, #1
    2b1e:	fa07 f000 	lsl.w	r0, r7, r0
    2b22:	f000 fb89 	bl	3238 <nrfx_gppi_channels_enable>
    2b26:	2308      	movs	r3, #8
    2b28:	f8c4 3500 	str.w	r3, [r4, #1280]	; 0x500
    2b2c:	69f3      	ldr	r3, [r6, #28]
    2b2e:	f8c4 3544 	str.w	r3, [r4, #1348]	; 0x544
    2b32:	2300      	movs	r3, #0
    2b34:	f8c4 3548 	str.w	r3, [r4, #1352]	; 0x548
    2b38:	60a7      	str	r7, [r4, #8]
    2b3a:	f8d4 3158 	ldr.w	r3, [r4, #344]	; 0x158
    2b3e:	2b00      	cmp	r3, #0
    2b40:	d0fb      	beq.n	2b3a <uarte_0_init+0x7a>
    2b42:	2100      	movs	r1, #0
    2b44:	f8c4 1500 	str.w	r1, [r4, #1280]	; 0x500
    2b48:	686b      	ldr	r3, [r5, #4]
    2b4a:	aa01      	add	r2, sp, #4
    2b4c:	68dc      	ldr	r4, [r3, #12]
    2b4e:	4620      	mov	r0, r4
    2b50:	f003 ff03 	bl	695a <pinctrl_lookup_state>
    2b54:	2800      	cmp	r0, #0
    2b56:	db05      	blt.n	2b64 <uarte_0_init+0xa4>
    2b58:	9b01      	ldr	r3, [sp, #4]
    2b5a:	6822      	ldr	r2, [r4, #0]
    2b5c:	7919      	ldrb	r1, [r3, #4]
    2b5e:	6818      	ldr	r0, [r3, #0]
    2b60:	f7ff fd82 	bl	2668 <pinctrl_configure_pins>
    2b64:	2108      	movs	r1, #8
    2b66:	686a      	ldr	r2, [r5, #4]
    2b68:	6813      	ldr	r3, [r2, #0]
    2b6a:	f8c3 1500 	str.w	r1, [r3, #1280]	; 0x500
    2b6e:	7a11      	ldrb	r1, [r2, #8]
    2b70:	b951      	cbnz	r1, 2b88 <uarte_0_init+0xc8>
    2b72:	6a12      	ldr	r2, [r2, #32]
    2b74:	f8c3 2534 	str.w	r2, [r3, #1332]	; 0x534
    2b78:	2201      	movs	r2, #1
    2b7a:	f8c3 2538 	str.w	r2, [r3, #1336]	; 0x538
    2b7e:	f8c3 1110 	str.w	r1, [r3, #272]	; 0x110
    2b82:	f8d3 1110 	ldr.w	r1, [r3, #272]	; 0x110
    2b86:	601a      	str	r2, [r3, #0]
    2b88:	2000      	movs	r0, #0
    2b8a:	b003      	add	sp, #12
    2b8c:	bdf0      	pop	{r4, r5, r6, r7, pc}
    2b8e:	2208      	movs	r2, #8
    2b90:	f8c4 2500 	str.w	r2, [r4, #1280]	; 0x500
    2b94:	69f2      	ldr	r2, [r6, #28]
    2b96:	f8c4 2544 	str.w	r2, [r4, #1348]	; 0x544
    2b9a:	f8c4 3548 	str.w	r3, [r4, #1352]	; 0x548
    2b9e:	2301      	movs	r3, #1
    2ba0:	60a3      	str	r3, [r4, #8]
    2ba2:	f8d4 3120 	ldr.w	r3, [r4, #288]	; 0x120
    2ba6:	2b00      	cmp	r3, #0
    2ba8:	d0fb      	beq.n	2ba2 <uarte_0_init+0xe2>
    2baa:	2300      	movs	r3, #0
    2bac:	f8c4 3120 	str.w	r3, [r4, #288]	; 0x120
    2bb0:	f8d4 3120 	ldr.w	r3, [r4, #288]	; 0x120
    2bb4:	2301      	movs	r3, #1
    2bb6:	60e3      	str	r3, [r4, #12]
    2bb8:	f44f 7380 	mov.w	r3, #256	; 0x100
    2bbc:	f8c4 3304 	str.w	r3, [r4, #772]	; 0x304
    2bc0:	e7bb      	b.n	2b3a <uarte_0_init+0x7a>
    2bc2:	f06f 0004 	mvn.w	r0, #4
    2bc6:	e7e0      	b.n	2b8a <uarte_0_init+0xca>
    2bc8:	0bad0000 	.word	0x0bad0000

00002bcc <compare_int_lock>:
    2bcc:	2301      	movs	r3, #1
    2bce:	4083      	lsls	r3, r0
    2bd0:	b570      	push	{r4, r5, r6, lr}
    2bd2:	43dc      	mvns	r4, r3
    2bd4:	4a0b      	ldr	r2, [pc, #44]	; (2c04 <compare_int_lock+0x38>)
    2bd6:	e8d2 1fef 	ldaex	r1, [r2]
    2bda:	ea01 0504 	and.w	r5, r1, r4
    2bde:	e8c2 5fe6 	stlex	r6, r5, [r2]
    2be2:	2e00      	cmp	r6, #0
    2be4:	d1f7      	bne.n	2bd6 <compare_int_lock+0xa>
    2be6:	f44f 3280 	mov.w	r2, #65536	; 0x10000
    2bea:	4082      	lsls	r2, r0
    2bec:	4806      	ldr	r0, [pc, #24]	; (2c08 <compare_int_lock+0x3c>)
    2bee:	f8c0 2308 	str.w	r2, [r0, #776]	; 0x308
    2bf2:	f3bf 8f5f 	dmb	sy
    2bf6:	f3bf 8f6f 	isb	sy
    2bfa:	420b      	tst	r3, r1
    2bfc:	bf14      	ite	ne
    2bfe:	2001      	movne	r0, #1
    2c00:	2000      	moveq	r0, #0
    2c02:	bd70      	pop	{r4, r5, r6, pc}
    2c04:	200003d8 	.word	0x200003d8
    2c08:	50015000 	.word	0x50015000

00002c0c <sys_clock_timeout_handler>:
    2c0c:	b470      	push	{r4, r5, r6}
    2c0e:	490e      	ldr	r1, [pc, #56]	; (2c48 <sys_clock_timeout_handler+0x3c>)
    2c10:	f022 467f 	bic.w	r6, r2, #4278190080	; 0xff000000
    2c14:	e9d1 3400 	ldrd	r3, r4, [r1]
    2c18:	1ad0      	subs	r0, r2, r3
    2c1a:	18c3      	adds	r3, r0, r3
    2c1c:	f144 0400 	adc.w	r4, r4, #0
    2c20:	e9c1 3400 	strd	r3, r4, [r1]
    2c24:	f5a6 1300 	sub.w	r3, r6, #2097152	; 0x200000
    2c28:	f5b3 0f40 	cmp.w	r3, #12582912	; 0xc00000
    2c2c:	d209      	bcs.n	2c42 <sys_clock_timeout_handler+0x36>
    2c2e:	4b07      	ldr	r3, [pc, #28]	; (2c4c <sys_clock_timeout_handler+0x40>)
    2c30:	681b      	ldr	r3, [r3, #0]
    2c32:	0a1a      	lsrs	r2, r3, #8
    2c34:	061b      	lsls	r3, r3, #24
    2c36:	199c      	adds	r4, r3, r6
    2c38:	4b05      	ldr	r3, [pc, #20]	; (2c50 <sys_clock_timeout_handler+0x44>)
    2c3a:	f142 0500 	adc.w	r5, r2, #0
    2c3e:	e9c3 4500 	strd	r4, r5, [r3]
    2c42:	bc70      	pop	{r4, r5, r6}
    2c44:	f002 b954 	b.w	4ef0 <sys_clock_announce>
    2c48:	200000c8 	.word	0x200000c8
    2c4c:	200003dc 	.word	0x200003dc
    2c50:	200000d0 	.word	0x200000d0

00002c54 <compare_int_unlock>:
    2c54:	b1d9      	cbz	r1, 2c8e <compare_int_unlock+0x3a>
    2c56:	2301      	movs	r3, #1
    2c58:	4a0d      	ldr	r2, [pc, #52]	; (2c90 <compare_int_unlock+0x3c>)
    2c5a:	4083      	lsls	r3, r0
    2c5c:	e8d2 cfef 	ldaex	ip, [r2]
    2c60:	ea4c 0c03 	orr.w	ip, ip, r3
    2c64:	e8c2 cfe1 	stlex	r1, ip, [r2]
    2c68:	2900      	cmp	r1, #0
    2c6a:	d1f7      	bne.n	2c5c <compare_int_unlock+0x8>
    2c6c:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    2c70:	4a08      	ldr	r2, [pc, #32]	; (2c94 <compare_int_unlock+0x40>)
    2c72:	4083      	lsls	r3, r0
    2c74:	f8c2 3304 	str.w	r3, [r2, #772]	; 0x304
    2c78:	4b07      	ldr	r3, [pc, #28]	; (2c98 <compare_int_unlock+0x44>)
    2c7a:	e8d3 3faf 	lda	r3, [r3]
    2c7e:	40c3      	lsrs	r3, r0
    2c80:	07db      	lsls	r3, r3, #31
    2c82:	bf42      	ittt	mi
    2c84:	f44f 1200 	movmi.w	r2, #2097152	; 0x200000
    2c88:	4b04      	ldrmi	r3, [pc, #16]	; (2c9c <compare_int_unlock+0x48>)
    2c8a:	f8c3 2100 	strmi.w	r2, [r3, #256]	; 0x100
    2c8e:	4770      	bx	lr
    2c90:	200003d8 	.word	0x200003d8
    2c94:	50015000 	.word	0x50015000
    2c98:	200003d4 	.word	0x200003d4
    2c9c:	e000e100 	.word	0xe000e100

00002ca0 <z_nrf_rtc_timer_read>:
    2ca0:	4b0d      	ldr	r3, [pc, #52]	; (2cd8 <z_nrf_rtc_timer_read+0x38>)
    2ca2:	6818      	ldr	r0, [r3, #0]
    2ca4:	0a01      	lsrs	r1, r0, #8
    2ca6:	0600      	lsls	r0, r0, #24
    2ca8:	f3bf 8f5f 	dmb	sy
    2cac:	4b0b      	ldr	r3, [pc, #44]	; (2cdc <z_nrf_rtc_timer_read+0x3c>)
    2cae:	f8d3 3504 	ldr.w	r3, [r3, #1284]	; 0x504
    2cb2:	1818      	adds	r0, r3, r0
    2cb4:	f141 0100 	adc.w	r1, r1, #0
    2cb8:	f5b3 1f80 	cmp.w	r3, #1048576	; 0x100000
    2cbc:	d20a      	bcs.n	2cd4 <z_nrf_rtc_timer_read+0x34>
    2cbe:	4b08      	ldr	r3, [pc, #32]	; (2ce0 <z_nrf_rtc_timer_read+0x40>)
    2cc0:	e9d3 2300 	ldrd	r2, r3, [r3]
    2cc4:	4290      	cmp	r0, r2
    2cc6:	eb71 0303 	sbcs.w	r3, r1, r3
    2cca:	d203      	bcs.n	2cd4 <z_nrf_rtc_timer_read+0x34>
    2ccc:	f110 7080 	adds.w	r0, r0, #16777216	; 0x1000000
    2cd0:	f141 0100 	adc.w	r1, r1, #0
    2cd4:	4770      	bx	lr
    2cd6:	bf00      	nop
    2cd8:	200003dc 	.word	0x200003dc
    2cdc:	50015000 	.word	0x50015000
    2ce0:	200000d0 	.word	0x200000d0

00002ce4 <compare_set>:
    2ce4:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    2ce8:	b085      	sub	sp, #20
    2cea:	4616      	mov	r6, r2
    2cec:	461f      	mov	r7, r3
    2cee:	4604      	mov	r4, r0
    2cf0:	f89d a040 	ldrb.w	sl, [sp, #64]	; 0x40
    2cf4:	f7ff ff6a 	bl	2bcc <compare_int_lock>
    2cf8:	9001      	str	r0, [sp, #4]
    2cfa:	f7ff ffd1 	bl	2ca0 <z_nrf_rtc_timer_read>
    2cfe:	42b0      	cmp	r0, r6
    2d00:	eb71 0307 	sbcs.w	r3, r1, r7
    2d04:	d252      	bcs.n	2dac <compare_set+0xc8>
    2d06:	4b3b      	ldr	r3, [pc, #236]	; (2df4 <compare_set+0x110>)
    2d08:	1a30      	subs	r0, r6, r0
    2d0a:	eb67 0101 	sbc.w	r1, r7, r1
    2d0e:	4298      	cmp	r0, r3
    2d10:	f171 0100 	sbcs.w	r1, r1, #0
    2d14:	d24d      	bcs.n	2db2 <compare_set+0xce>
    2d16:	4b38      	ldr	r3, [pc, #224]	; (2df8 <compare_set+0x114>)
    2d18:	eb03 1304 	add.w	r3, r3, r4, lsl #4
    2d1c:	e9d3 2302 	ldrd	r2, r3, [r3, #8]
    2d20:	429f      	cmp	r7, r3
    2d22:	bf08      	it	eq
    2d24:	4296      	cmpeq	r6, r2
    2d26:	d058      	beq.n	2dda <compare_set+0xf6>
    2d28:	f44f 3880 	mov.w	r8, #65536	; 0x10000
    2d2c:	4933      	ldr	r1, [pc, #204]	; (2dfc <compare_set+0x118>)
    2d2e:	fa08 f804 	lsl.w	r8, r8, r4
    2d32:	4620      	mov	r0, r4
    2d34:	f026 4b7f 	bic.w	fp, r6, #4278190080	; 0xff000000
    2d38:	f8c1 8348 	str.w	r8, [r1, #840]	; 0x348
    2d3c:	f003 ff52 	bl	6be4 <event_clear>
    2d40:	f04f 0903 	mov.w	r9, #3
    2d44:	4658      	mov	r0, fp
    2d46:	f104 0550 	add.w	r5, r4, #80	; 0x50
    2d4a:	00ad      	lsls	r5, r5, #2
    2d4c:	b2ad      	uxth	r5, r5
    2d4e:	f105 2550 	add.w	r5, r5, #1342197760	; 0x50005000
    2d52:	f504 73a8 	add.w	r3, r4, #336	; 0x150
    2d56:	f505 3580 	add.w	r5, r5, #65536	; 0x10000
    2d5a:	9302      	str	r3, [sp, #8]
    2d5c:	9a02      	ldr	r2, [sp, #8]
    2d5e:	f020 437f 	bic.w	r3, r0, #4278190080	; 0xff000000
    2d62:	f841 3022 	str.w	r3, [r1, r2, lsl #2]
    2d66:	f8c1 8344 	str.w	r8, [r1, #836]	; 0x344
    2d6a:	f8d1 3504 	ldr.w	r3, [r1, #1284]	; 0x504
    2d6e:	4a24      	ldr	r2, [pc, #144]	; (2e00 <compare_set+0x11c>)
    2d70:	1ac0      	subs	r0, r0, r3
    2d72:	3803      	subs	r0, #3
    2d74:	f020 407f 	bic.w	r0, r0, #4278190080	; 0xff000000
    2d78:	4290      	cmp	r0, r2
    2d7a:	d92e      	bls.n	2dda <compare_set+0xf6>
    2d7c:	6828      	ldr	r0, [r5, #0]
    2d7e:	b168      	cbz	r0, 2d9c <compare_set+0xb8>
    2d80:	f8d1 3504 	ldr.w	r3, [r1, #1284]	; 0x504
    2d84:	eba3 000b 	sub.w	r0, r3, fp
    2d88:	f020 407f 	bic.w	r0, r0, #4278190080	; 0xff000000
    2d8c:	f5b0 0f00 	cmp.w	r0, #8388608	; 0x800000
    2d90:	9303      	str	r3, [sp, #12]
    2d92:	d922      	bls.n	2dda <compare_set+0xf6>
    2d94:	4620      	mov	r0, r4
    2d96:	f003 ff25 	bl	6be4 <event_clear>
    2d9a:	9b03      	ldr	r3, [sp, #12]
    2d9c:	f1ba 0f00 	cmp.w	sl, #0
    2da0:	d107      	bne.n	2db2 <compare_set+0xce>
    2da2:	eb09 0003 	add.w	r0, r9, r3
    2da6:	f109 0901 	add.w	r9, r9, #1
    2daa:	e7d7      	b.n	2d5c <compare_set+0x78>
    2dac:	f1ba 0f00 	cmp.w	sl, #0
    2db0:	d009      	beq.n	2dc6 <compare_set+0xe2>
    2db2:	f06f 0515 	mvn.w	r5, #21
    2db6:	4620      	mov	r0, r4
    2db8:	9901      	ldr	r1, [sp, #4]
    2dba:	f7ff ff4b 	bl	2c54 <compare_int_unlock>
    2dbe:	4628      	mov	r0, r5
    2dc0:	b005      	add	sp, #20
    2dc2:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    2dc6:	2301      	movs	r3, #1
    2dc8:	4a0e      	ldr	r2, [pc, #56]	; (2e04 <compare_set+0x120>)
    2dca:	40a3      	lsls	r3, r4
    2dcc:	e8d2 0fef 	ldaex	r0, [r2]
    2dd0:	4318      	orrs	r0, r3
    2dd2:	e8c2 0fe1 	stlex	r1, r0, [r2]
    2dd6:	2900      	cmp	r1, #0
    2dd8:	d1f8      	bne.n	2dcc <compare_set+0xe8>
    2dda:	4907      	ldr	r1, [pc, #28]	; (2df8 <compare_set+0x114>)
    2ddc:	980e      	ldr	r0, [sp, #56]	; 0x38
    2dde:	0123      	lsls	r3, r4, #4
    2de0:	50c8      	str	r0, [r1, r3]
    2de2:	9b0f      	ldr	r3, [sp, #60]	; 0x3c
    2de4:	eb01 1204 	add.w	r2, r1, r4, lsl #4
    2de8:	2500      	movs	r5, #0
    2dea:	e9c2 6702 	strd	r6, r7, [r2, #8]
    2dee:	6053      	str	r3, [r2, #4]
    2df0:	e7e1      	b.n	2db6 <compare_set+0xd2>
    2df2:	bf00      	nop
    2df4:	00800001 	.word	0x00800001
    2df8:	200000b8 	.word	0x200000b8
    2dfc:	50015000 	.word	0x50015000
    2e00:	007ffffd 	.word	0x007ffffd
    2e04:	200003d4 	.word	0x200003d4

00002e08 <sys_clock_driver_init>:
    2e08:	b57f      	push	{r0, r1, r2, r3, r4, r5, r6, lr}
    2e0a:	2500      	movs	r5, #0
    2e0c:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    2e10:	f04f 31ff 	mov.w	r1, #4294967295	; 0xffffffff
    2e14:	4c19      	ldr	r4, [pc, #100]	; (2e7c <sys_clock_driver_init+0x74>)
    2e16:	4b1a      	ldr	r3, [pc, #104]	; (2e80 <sys_clock_driver_init+0x78>)
    2e18:	2602      	movs	r6, #2
    2e1a:	f8c4 3308 	str.w	r3, [r4, #776]	; 0x308
    2e1e:	f8c4 3348 	str.w	r3, [r4, #840]	; 0x348
    2e22:	4b18      	ldr	r3, [pc, #96]	; (2e84 <sys_clock_driver_init+0x7c>)
    2e24:	f8c4 5508 	str.w	r5, [r4, #1288]	; 0x508
    2e28:	e9c3 0102 	strd	r0, r1, [r3, #8]
    2e2c:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    2e30:	f44f 1200 	mov.w	r2, #2097152	; 0x200000
    2e34:	f8c4 3304 	str.w	r3, [r4, #772]	; 0x304
    2e38:	4b13      	ldr	r3, [pc, #76]	; (2e88 <sys_clock_driver_init+0x80>)
    2e3a:	2101      	movs	r1, #1
    2e3c:	f8c4 6304 	str.w	r6, [r4, #772]	; 0x304
    2e40:	2015      	movs	r0, #21
    2e42:	f8c3 2180 	str.w	r2, [r3, #384]	; 0x180
    2e46:	462a      	mov	r2, r5
    2e48:	f7fe fbc0 	bl	15cc <z_arm_irq_priority_set>
    2e4c:	2015      	movs	r0, #21
    2e4e:	f7fe fba1 	bl	1594 <arch_irq_enable>
    2e52:	2301      	movs	r3, #1
    2e54:	4a0d      	ldr	r2, [pc, #52]	; (2e8c <sys_clock_driver_init+0x84>)
    2e56:	60a3      	str	r3, [r4, #8]
    2e58:	6023      	str	r3, [r4, #0]
    2e5a:	6013      	str	r3, [r2, #0]
    2e5c:	4b0c      	ldr	r3, [pc, #48]	; (2e90 <sys_clock_driver_init+0x88>)
    2e5e:	4a0d      	ldr	r2, [pc, #52]	; (2e94 <sys_clock_driver_init+0x8c>)
    2e60:	9300      	str	r3, [sp, #0]
    2e62:	4628      	mov	r0, r5
    2e64:	2300      	movs	r3, #0
    2e66:	e9cd 5501 	strd	r5, r5, [sp, #4]
    2e6a:	f7ff ff3b 	bl	2ce4 <compare_set>
    2e6e:	4630      	mov	r0, r6
    2e70:	f7ff f87e 	bl	1f70 <z_nrf_clock_control_lf_on>
    2e74:	4628      	mov	r0, r5
    2e76:	b004      	add	sp, #16
    2e78:	bd70      	pop	{r4, r5, r6, pc}
    2e7a:	bf00      	nop
    2e7c:	50015000 	.word	0x50015000
    2e80:	000f0003 	.word	0x000f0003
    2e84:	200000b8 	.word	0x200000b8
    2e88:	e000e100 	.word	0xe000e100
    2e8c:	200003d8 	.word	0x200003d8
    2e90:	00002c0d 	.word	0x00002c0d
    2e94:	007fffff 	.word	0x007fffff

00002e98 <rtc_nrf_isr>:
    2e98:	e92d 43f7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
    2e9c:	4b2e      	ldr	r3, [pc, #184]	; (2f58 <rtc_nrf_isr+0xc0>)
    2e9e:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    2ea2:	0790      	lsls	r0, r2, #30
    2ea4:	d50b      	bpl.n	2ebe <rtc_nrf_isr+0x26>
    2ea6:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    2eaa:	b142      	cbz	r2, 2ebe <rtc_nrf_isr+0x26>
    2eac:	2200      	movs	r2, #0
    2eae:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    2eb2:	4a2a      	ldr	r2, [pc, #168]	; (2f5c <rtc_nrf_isr+0xc4>)
    2eb4:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    2eb8:	6813      	ldr	r3, [r2, #0]
    2eba:	3301      	adds	r3, #1
    2ebc:	6013      	str	r3, [r2, #0]
    2ebe:	4a26      	ldr	r2, [pc, #152]	; (2f58 <rtc_nrf_isr+0xc0>)
    2ec0:	f8d2 3304 	ldr.w	r3, [r2, #772]	; 0x304
    2ec4:	03d9      	lsls	r1, r3, #15
    2ec6:	d526      	bpl.n	2f16 <rtc_nrf_isr+0x7e>
    2ec8:	4b25      	ldr	r3, [pc, #148]	; (2f60 <rtc_nrf_isr+0xc8>)
    2eca:	e8d3 1fef 	ldaex	r1, [r3]
    2ece:	f021 0001 	bic.w	r0, r1, #1
    2ed2:	e8c3 0fe4 	stlex	r4, r0, [r3]
    2ed6:	2c00      	cmp	r4, #0
    2ed8:	d1f7      	bne.n	2eca <rtc_nrf_isr+0x32>
    2eda:	07cb      	lsls	r3, r1, #31
    2edc:	d402      	bmi.n	2ee4 <rtc_nrf_isr+0x4c>
    2ede:	f8d2 3140 	ldr.w	r3, [r2, #320]	; 0x140
    2ee2:	b1c3      	cbz	r3, 2f16 <rtc_nrf_isr+0x7e>
    2ee4:	2500      	movs	r5, #0
    2ee6:	4c1c      	ldr	r4, [pc, #112]	; (2f58 <rtc_nrf_isr+0xc0>)
    2ee8:	f8c4 5140 	str.w	r5, [r4, #320]	; 0x140
    2eec:	f8d4 3140 	ldr.w	r3, [r4, #320]	; 0x140
    2ef0:	f7ff fed6 	bl	2ca0 <z_nrf_rtc_timer_read>
    2ef4:	f3ef 8211 	mrs	r2, BASEPRI
    2ef8:	2320      	movs	r3, #32
    2efa:	f383 8812 	msr	BASEPRI_MAX, r3
    2efe:	f3bf 8f6f 	isb	sy
    2f02:	4b18      	ldr	r3, [pc, #96]	; (2f64 <rtc_nrf_isr+0xcc>)
    2f04:	e9d3 6702 	ldrd	r6, r7, [r3, #8]
    2f08:	42b0      	cmp	r0, r6
    2f0a:	41b9      	sbcs	r1, r7
    2f0c:	d206      	bcs.n	2f1c <rtc_nrf_isr+0x84>
    2f0e:	f382 8811 	msr	BASEPRI, r2
    2f12:	f3bf 8f6f 	isb	sy
    2f16:	b003      	add	sp, #12
    2f18:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    2f1c:	f04f 38ff 	mov.w	r8, #4294967295	; 0xffffffff
    2f20:	e9d3 1000 	ldrd	r1, r0, [r3]
    2f24:	f04f 39ff 	mov.w	r9, #4294967295	; 0xffffffff
    2f28:	601d      	str	r5, [r3, #0]
    2f2a:	e9c3 8902 	strd	r8, r9, [r3, #8]
    2f2e:	f44f 3380 	mov.w	r3, #65536	; 0x10000
    2f32:	f8c4 3348 	str.w	r3, [r4, #840]	; 0x348
    2f36:	f8c4 5140 	str.w	r5, [r4, #320]	; 0x140
    2f3a:	f8d4 3140 	ldr.w	r3, [r4, #320]	; 0x140
    2f3e:	f382 8811 	msr	BASEPRI, r2
    2f42:	f3bf 8f6f 	isb	sy
    2f46:	2900      	cmp	r1, #0
    2f48:	d0e5      	beq.n	2f16 <rtc_nrf_isr+0x7e>
    2f4a:	9000      	str	r0, [sp, #0]
    2f4c:	4632      	mov	r2, r6
    2f4e:	463b      	mov	r3, r7
    2f50:	4628      	mov	r0, r5
    2f52:	4788      	blx	r1
    2f54:	e7df      	b.n	2f16 <rtc_nrf_isr+0x7e>
    2f56:	bf00      	nop
    2f58:	50015000 	.word	0x50015000
    2f5c:	200003dc 	.word	0x200003dc
    2f60:	200003d4 	.word	0x200003d4
    2f64:	200000b8 	.word	0x200000b8

00002f68 <sys_clock_set_timeout>:
    2f68:	b530      	push	{r4, r5, lr}
    2f6a:	1c43      	adds	r3, r0, #1
    2f6c:	4c12      	ldr	r4, [pc, #72]	; (2fb8 <sys_clock_set_timeout+0x50>)
    2f6e:	b085      	sub	sp, #20
    2f70:	d005      	beq.n	2f7e <sys_clock_set_timeout+0x16>
    2f72:	4284      	cmp	r4, r0
    2f74:	bfa8      	it	ge
    2f76:	4604      	movge	r4, r0
    2f78:	2c01      	cmp	r4, #1
    2f7a:	bfb8      	it	lt
    2f7c:	2401      	movlt	r4, #1
    2f7e:	f7ff fe8f 	bl	2ca0 <z_nrf_rtc_timer_read>
    2f82:	4b0e      	ldr	r3, [pc, #56]	; (2fbc <sys_clock_set_timeout+0x54>)
    2f84:	4d0c      	ldr	r5, [pc, #48]	; (2fb8 <sys_clock_set_timeout+0x50>)
    2f86:	e9d3 1300 	ldrd	r1, r3, [r3]
    2f8a:	1a40      	subs	r0, r0, r1
    2f8c:	f5b0 0f00 	cmp.w	r0, #8388608	; 0x800000
    2f90:	d20f      	bcs.n	2fb2 <sys_clock_set_timeout+0x4a>
    2f92:	1822      	adds	r2, r4, r0
    2f94:	42aa      	cmp	r2, r5
    2f96:	bf28      	it	cs
    2f98:	462a      	movcs	r2, r5
    2f9a:	2000      	movs	r0, #0
    2f9c:	1852      	adds	r2, r2, r1
    2f9e:	4908      	ldr	r1, [pc, #32]	; (2fc0 <sys_clock_set_timeout+0x58>)
    2fa0:	e9cd 0001 	strd	r0, r0, [sp, #4]
    2fa4:	9100      	str	r1, [sp, #0]
    2fa6:	f143 0300 	adc.w	r3, r3, #0
    2faa:	f7ff fe9b 	bl	2ce4 <compare_set>
    2fae:	b005      	add	sp, #20
    2fb0:	bd30      	pop	{r4, r5, pc}
    2fb2:	462a      	mov	r2, r5
    2fb4:	e7f1      	b.n	2f9a <sys_clock_set_timeout+0x32>
    2fb6:	bf00      	nop
    2fb8:	007fffff 	.word	0x007fffff
    2fbc:	200000c8 	.word	0x200000c8
    2fc0:	00002c0d 	.word	0x00002c0d

00002fc4 <sys_clock_elapsed>:
    2fc4:	b508      	push	{r3, lr}
    2fc6:	f7ff fe6b 	bl	2ca0 <z_nrf_rtc_timer_read>
    2fca:	4b02      	ldr	r3, [pc, #8]	; (2fd4 <sys_clock_elapsed+0x10>)
    2fcc:	681b      	ldr	r3, [r3, #0]
    2fce:	1ac0      	subs	r0, r0, r3
    2fd0:	bd08      	pop	{r3, pc}
    2fd2:	bf00      	nop
    2fd4:	200000c8 	.word	0x200000c8

00002fd8 <nrf53_errata_42>:
    2fd8:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    2fdc:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    2fe0:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    2fe4:	2a07      	cmp	r2, #7
    2fe6:	d105      	bne.n	2ff4 <nrf53_errata_42+0x1c>
    2fe8:	3b02      	subs	r3, #2
    2fea:	2b03      	cmp	r3, #3
    2fec:	d802      	bhi.n	2ff4 <nrf53_errata_42+0x1c>
    2fee:	4a02      	ldr	r2, [pc, #8]	; (2ff8 <nrf53_errata_42+0x20>)
    2ff0:	5cd0      	ldrb	r0, [r2, r3]
    2ff2:	4770      	bx	lr
    2ff4:	2000      	movs	r0, #0
    2ff6:	4770      	bx	lr
    2ff8:	00007f1f 	.word	0x00007f1f

00002ffc <SystemInit>:
    2ffc:	b508      	push	{r3, lr}
    2ffe:	f7ff ffeb 	bl	2fd8 <nrf53_errata_42>
    3002:	b158      	cbz	r0, 301c <SystemInit+0x20>
    3004:	4b64      	ldr	r3, [pc, #400]	; (3198 <SystemInit+0x19c>)
    3006:	f8d3 2a20 	ldr.w	r2, [r3, #2592]	; 0xa20
    300a:	b93a      	cbnz	r2, 301c <SystemInit+0x20>
    300c:	210d      	movs	r1, #13
    300e:	f8c3 1a20 	str.w	r1, [r3, #2592]	; 0xa20
    3012:	2101      	movs	r1, #1
    3014:	f8c3 191c 	str.w	r1, [r3, #2332]	; 0x91c
    3018:	f8c3 291c 	str.w	r2, [r3, #2332]	; 0x91c
    301c:	2200      	movs	r2, #0
    301e:	00d3      	lsls	r3, r2, #3
    3020:	f503 037f 	add.w	r3, r3, #16711680	; 0xff0000
    3024:	f8d3 1300 	ldr.w	r1, [r3, #768]	; 0x300
    3028:	3101      	adds	r1, #1
    302a:	d007      	beq.n	303c <SystemInit+0x40>
    302c:	f8d3 1300 	ldr.w	r1, [r3, #768]	; 0x300
    3030:	3201      	adds	r2, #1
    3032:	f8d3 3304 	ldr.w	r3, [r3, #772]	; 0x304
    3036:	2a20      	cmp	r2, #32
    3038:	600b      	str	r3, [r1, #0]
    303a:	d1f0      	bne.n	301e <SystemInit+0x22>
    303c:	f7ff ffcc 	bl	2fd8 <nrf53_errata_42>
    3040:	2800      	cmp	r0, #0
    3042:	f040 80a0 	bne.w	3186 <SystemInit+0x18a>
    3046:	f7ff ffc7 	bl	2fd8 <nrf53_errata_42>
    304a:	b140      	cbz	r0, 305e <SystemInit+0x62>
    304c:	4b53      	ldr	r3, [pc, #332]	; (319c <SystemInit+0x1a0>)
    304e:	4a54      	ldr	r2, [pc, #336]	; (31a0 <SystemInit+0x1a4>)
    3050:	f8c3 2530 	str.w	r2, [r3, #1328]	; 0x530
    3054:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    3058:	2201      	movs	r2, #1
    305a:	f8c3 2558 	str.w	r2, [r3, #1368]	; 0x558
    305e:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    3062:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    3066:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    306a:	2a07      	cmp	r2, #7
    306c:	d109      	bne.n	3082 <SystemInit+0x86>
    306e:	3b02      	subs	r3, #2
    3070:	2b03      	cmp	r3, #3
    3072:	d806      	bhi.n	3082 <SystemInit+0x86>
    3074:	4a4b      	ldr	r2, [pc, #300]	; (31a4 <SystemInit+0x1a8>)
    3076:	5cd3      	ldrb	r3, [r2, r3]
    3078:	b11b      	cbz	r3, 3082 <SystemInit+0x86>
    307a:	2200      	movs	r2, #0
    307c:	4b4a      	ldr	r3, [pc, #296]	; (31a8 <SystemInit+0x1ac>)
    307e:	f8c3 254c 	str.w	r2, [r3, #1356]	; 0x54c
    3082:	f7ff ffa9 	bl	2fd8 <nrf53_errata_42>
    3086:	b150      	cbz	r0, 309e <SystemInit+0xa2>
    3088:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    308c:	f8d3 2400 	ldr.w	r2, [r3, #1024]	; 0x400
    3090:	07d1      	lsls	r1, r2, #31
    3092:	bf42      	ittt	mi
    3094:	2200      	movmi	r2, #0
    3096:	f8c3 2114 	strmi.w	r2, [r3, #276]	; 0x114
    309a:	f8c3 2118 	strmi.w	r2, [r3, #280]	; 0x118
    309e:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    30a2:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    30a6:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    30aa:	2a07      	cmp	r2, #7
    30ac:	d109      	bne.n	30c2 <SystemInit+0xc6>
    30ae:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    30b2:	f8d3 2400 	ldr.w	r2, [r3, #1024]	; 0x400
    30b6:	07d2      	lsls	r2, r2, #31
    30b8:	bf44      	itt	mi
    30ba:	f06f 0201 	mvnmi.w	r2, #1
    30be:	f8c3 2400 	strmi.w	r2, [r3, #1024]	; 0x400
    30c2:	f7ff ff89 	bl	2fd8 <nrf53_errata_42>
    30c6:	b118      	cbz	r0, 30d0 <SystemInit+0xd4>
    30c8:	2265      	movs	r2, #101	; 0x65
    30ca:	4b33      	ldr	r3, [pc, #204]	; (3198 <SystemInit+0x19c>)
    30cc:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    30d0:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    30d4:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    30d8:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    30dc:	2a07      	cmp	r2, #7
    30de:	d116      	bne.n	310e <SystemInit+0x112>
    30e0:	4b31      	ldr	r3, [pc, #196]	; (31a8 <SystemInit+0x1ac>)
    30e2:	f8d3 3420 	ldr.w	r3, [r3, #1056]	; 0x420
    30e6:	2b00      	cmp	r3, #0
    30e8:	da11      	bge.n	310e <SystemInit+0x112>
    30ea:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    30ee:	2203      	movs	r2, #3
    30f0:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    30f4:	2201      	movs	r2, #1
    30f6:	609a      	str	r2, [r3, #8]
    30f8:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    30fc:	2a00      	cmp	r2, #0
    30fe:	d0fb      	beq.n	30f8 <SystemInit+0xfc>
    3100:	2200      	movs	r2, #0
    3102:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    3106:	2201      	movs	r2, #1
    3108:	60da      	str	r2, [r3, #12]
    310a:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    310e:	f44f 037f 	mov.w	r3, #16711680	; 0xff0000
    3112:	f8d3 2130 	ldr.w	r2, [r3, #304]	; 0x130
    3116:	f8d3 3134 	ldr.w	r3, [r3, #308]	; 0x134
    311a:	2a07      	cmp	r2, #7
    311c:	d123      	bne.n	3166 <SystemInit+0x16a>
    311e:	3b02      	subs	r3, #2
    3120:	2b03      	cmp	r3, #3
    3122:	d802      	bhi.n	312a <SystemInit+0x12e>
    3124:	4a21      	ldr	r2, [pc, #132]	; (31ac <SystemInit+0x1b0>)
    3126:	5cd3      	ldrb	r3, [r2, r3]
    3128:	b1eb      	cbz	r3, 3166 <SystemInit+0x16a>
    312a:	227e      	movs	r2, #126	; 0x7e
    312c:	4b1a      	ldr	r3, [pc, #104]	; (3198 <SystemInit+0x19c>)
    312e:	491b      	ldr	r1, [pc, #108]	; (319c <SystemInit+0x1a0>)
    3130:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    3134:	f8c3 293c 	str.w	r2, [r3, #2364]	; 0x93c
    3138:	237f      	movs	r3, #127	; 0x7f
    313a:	4a1d      	ldr	r2, [pc, #116]	; (31b0 <SystemInit+0x1b4>)
    313c:	f8c2 3118 	str.w	r3, [r2, #280]	; 0x118
    3140:	2300      	movs	r3, #0
    3142:	f8c1 3e04 	str.w	r3, [r1, #3588]	; 0xe04
    3146:	f8c1 3e08 	str.w	r3, [r1, #3592]	; 0xe08
    314a:	f501 2148 	add.w	r1, r1, #819200	; 0xc8000
    314e:	f8c1 3110 	str.w	r3, [r1, #272]	; 0x110
    3152:	f8c2 3124 	str.w	r3, [r2, #292]	; 0x124
    3156:	f8c2 312c 	str.w	r3, [r2, #300]	; 0x12c
    315a:	f502 12ff 	add.w	r2, r2, #2088960	; 0x1fe000
    315e:	f502 5280 	add.w	r2, r2, #4096	; 0x1000
    3162:	f8c2 32a0 	str.w	r3, [r2, #672]	; 0x2a0
    3166:	4a13      	ldr	r2, [pc, #76]	; (31b4 <SystemInit+0x1b8>)
    3168:	f8d2 308c 	ldr.w	r3, [r2, #140]	; 0x8c
    316c:	f443 6340 	orr.w	r3, r3, #3072	; 0xc00
    3170:	f8c2 308c 	str.w	r3, [r2, #140]	; 0x8c
    3174:	4a10      	ldr	r2, [pc, #64]	; (31b8 <SystemInit+0x1bc>)
    3176:	4b11      	ldr	r3, [pc, #68]	; (31bc <SystemInit+0x1c0>)
    3178:	6811      	ldr	r1, [r2, #0]
    317a:	f8c3 1544 	str.w	r1, [r3, #1348]	; 0x544
    317e:	69d2      	ldr	r2, [r2, #28]
    3180:	f8c3 254c 	str.w	r2, [r3, #1356]	; 0x54c
    3184:	bd08      	pop	{r3, pc}
    3186:	2229      	movs	r2, #41	; 0x29
    3188:	4b03      	ldr	r3, [pc, #12]	; (3198 <SystemInit+0x19c>)
    318a:	f8c3 270c 	str.w	r2, [r3, #1804]	; 0x70c
    318e:	2203      	movs	r2, #3
    3190:	f8c3 273c 	str.w	r2, [r3, #1852]	; 0x73c
    3194:	e757      	b.n	3046 <SystemInit+0x4a>
    3196:	bf00      	nop
    3198:	50004000 	.word	0x50004000
    319c:	50039000 	.word	0x50039000
    31a0:	beef0044 	.word	0xbeef0044
    31a4:	00007f1b 	.word	0x00007f1b
    31a8:	50032000 	.word	0x50032000
    31ac:	00007f17 	.word	0x00007f17
    31b0:	50002000 	.word	0x50002000
    31b4:	e000ed00 	.word	0xe000ed00
    31b8:	00ff8000 	.word	0x00ff8000
    31bc:	50006000 	.word	0x50006000

000031c0 <nrfx_flag32_alloc>:
    31c0:	b530      	push	{r4, r5, lr}
    31c2:	6804      	ldr	r4, [r0, #0]
    31c4:	b1ac      	cbz	r4, 31f2 <nrfx_flag32_alloc+0x32>
    31c6:	fab4 f384 	clz	r3, r4
    31ca:	2201      	movs	r2, #1
    31cc:	f1c3 031f 	rsb	r3, r3, #31
    31d0:	b2db      	uxtb	r3, r3
    31d2:	409a      	lsls	r2, r3
    31d4:	ea24 0202 	bic.w	r2, r4, r2
    31d8:	e8d0 5fef 	ldaex	r5, [r0]
    31dc:	42a5      	cmp	r5, r4
    31de:	d104      	bne.n	31ea <nrfx_flag32_alloc+0x2a>
    31e0:	e8c0 2fec 	stlex	ip, r2, [r0]
    31e4:	f1bc 0f00 	cmp.w	ip, #0
    31e8:	d1f6      	bne.n	31d8 <nrfx_flag32_alloc+0x18>
    31ea:	d1ea      	bne.n	31c2 <nrfx_flag32_alloc+0x2>
    31ec:	4802      	ldr	r0, [pc, #8]	; (31f8 <nrfx_flag32_alloc+0x38>)
    31ee:	700b      	strb	r3, [r1, #0]
    31f0:	bd30      	pop	{r4, r5, pc}
    31f2:	4802      	ldr	r0, [pc, #8]	; (31fc <nrfx_flag32_alloc+0x3c>)
    31f4:	e7fc      	b.n	31f0 <nrfx_flag32_alloc+0x30>
    31f6:	bf00      	nop
    31f8:	0bad0000 	.word	0x0bad0000
    31fc:	0bad0002 	.word	0x0bad0002

00003200 <nrfx_flag32_free>:
    3200:	b510      	push	{r4, lr}
    3202:	6803      	ldr	r3, [r0, #0]
    3204:	40cb      	lsrs	r3, r1
    3206:	07db      	lsls	r3, r3, #31
    3208:	d410      	bmi.n	322c <nrfx_flag32_free+0x2c>
    320a:	2301      	movs	r3, #1
    320c:	408b      	lsls	r3, r1
    320e:	6802      	ldr	r2, [r0, #0]
    3210:	ea43 0102 	orr.w	r1, r3, r2
    3214:	e8d0 4fef 	ldaex	r4, [r0]
    3218:	4294      	cmp	r4, r2
    321a:	d104      	bne.n	3226 <nrfx_flag32_free+0x26>
    321c:	e8c0 1fec 	stlex	ip, r1, [r0]
    3220:	f1bc 0f00 	cmp.w	ip, #0
    3224:	d1f6      	bne.n	3214 <nrfx_flag32_free+0x14>
    3226:	d1f2      	bne.n	320e <nrfx_flag32_free+0xe>
    3228:	4801      	ldr	r0, [pc, #4]	; (3230 <nrfx_flag32_free+0x30>)
    322a:	bd10      	pop	{r4, pc}
    322c:	4801      	ldr	r0, [pc, #4]	; (3234 <nrfx_flag32_free+0x34>)
    322e:	e7fc      	b.n	322a <nrfx_flag32_free+0x2a>
    3230:	0bad0000 	.word	0x0bad0000
    3234:	0bad0004 	.word	0x0bad0004

00003238 <nrfx_gppi_channels_enable>:
    3238:	4b01      	ldr	r3, [pc, #4]	; (3240 <nrfx_gppi_channels_enable+0x8>)
    323a:	f8c3 0504 	str.w	r0, [r3, #1284]	; 0x504
    323e:	4770      	bx	lr
    3240:	50017000 	.word	0x50017000

00003244 <nrfx_clock_init>:
    3244:	4b04      	ldr	r3, [pc, #16]	; (3258 <nrfx_clock_init+0x14>)
    3246:	791a      	ldrb	r2, [r3, #4]
    3248:	b922      	cbnz	r2, 3254 <nrfx_clock_init+0x10>
    324a:	2201      	movs	r2, #1
    324c:	6018      	str	r0, [r3, #0]
    324e:	711a      	strb	r2, [r3, #4]
    3250:	4802      	ldr	r0, [pc, #8]	; (325c <nrfx_clock_init+0x18>)
    3252:	4770      	bx	lr
    3254:	4802      	ldr	r0, [pc, #8]	; (3260 <nrfx_clock_init+0x1c>)
    3256:	4770      	bx	lr
    3258:	200003e0 	.word	0x200003e0
    325c:	0bad0000 	.word	0x0bad0000
    3260:	0bad000c 	.word	0x0bad000c

00003264 <nrfx_clock_enable>:
    3264:	b508      	push	{r3, lr}
    3266:	4b0a      	ldr	r3, [pc, #40]	; (3290 <nrfx_clock_enable+0x2c>)
    3268:	681b      	ldr	r3, [r3, #0]
    326a:	b133      	cbz	r3, 327a <nrfx_clock_enable+0x16>
    326c:	2005      	movs	r0, #5
    326e:	f7fe f99f 	bl	15b0 <arch_irq_is_enabled>
    3272:	b910      	cbnz	r0, 327a <nrfx_clock_enable+0x16>
    3274:	2005      	movs	r0, #5
    3276:	f7fe f98d 	bl	1594 <arch_irq_enable>
    327a:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    327e:	2201      	movs	r2, #1
    3280:	f8c3 2518 	str.w	r2, [r3, #1304]	; 0x518
    3284:	f8c3 2514 	str.w	r2, [r3, #1300]	; 0x514
    3288:	f8c3 2580 	str.w	r2, [r3, #1408]	; 0x580
    328c:	bd08      	pop	{r3, pc}
    328e:	bf00      	nop
    3290:	200003e0 	.word	0x200003e0

00003294 <nrfx_clock_start>:
    3294:	b510      	push	{r4, lr}
    3296:	2803      	cmp	r0, #3
    3298:	d845      	bhi.n	3326 <nrfx_clock_start+0x92>
    329a:	e8df f000 	tbb	[pc, r0]
    329e:	0218      	.short	0x0218
    32a0:	4f55      	.short	0x4f55
    32a2:	2200      	movs	r2, #0
    32a4:	f44f 7380 	mov.w	r3, #256	; 0x100
    32a8:	2101      	movs	r1, #1
    32aa:	2000      	movs	r0, #0
    32ac:	f103 2350 	add.w	r3, r3, #1342197760	; 0x50005000
    32b0:	6018      	str	r0, [r3, #0]
    32b2:	681c      	ldr	r4, [r3, #0]
    32b4:	2401      	movs	r4, #1
    32b6:	f102 2250 	add.w	r2, r2, #1342197760	; 0x50005000
    32ba:	6014      	str	r4, [r2, #0]
    32bc:	4a28      	ldr	r2, [pc, #160]	; (3360 <nrfx_clock_start+0xcc>)
    32be:	6812      	ldr	r2, [r2, #0]
    32c0:	2a00      	cmp	r2, #0
    32c2:	d047      	beq.n	3354 <nrfx_clock_start+0xc0>
    32c4:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    32c8:	f8c3 1304 	str.w	r1, [r3, #772]	; 0x304
    32cc:	e02b      	b.n	3326 <nrfx_clock_start+0x92>
    32ce:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    32d2:	f8d3 1418 	ldr.w	r1, [r3, #1048]	; 0x418
    32d6:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    32da:	03c9      	lsls	r1, r1, #15
    32dc:	d512      	bpl.n	3304 <nrfx_clock_start+0x70>
    32de:	f002 0303 	and.w	r3, r2, #3
    32e2:	2b02      	cmp	r3, #2
    32e4:	d005      	beq.n	32f2 <nrfx_clock_start+0x5e>
    32e6:	2b01      	cmp	r3, #1
    32e8:	d002      	beq.n	32f0 <nrfx_clock_start+0x5c>
    32ea:	2000      	movs	r0, #0
    32ec:	f003 fca0 	bl	6c30 <clock_stop>
    32f0:	2301      	movs	r3, #1
    32f2:	f04f 2250 	mov.w	r2, #1342197760	; 0x50005000
    32f6:	2102      	movs	r1, #2
    32f8:	f8c2 3518 	str.w	r3, [r2, #1304]	; 0x518
    32fc:	2208      	movs	r2, #8
    32fe:	f44f 7382 	mov.w	r3, #260	; 0x104
    3302:	e7d2      	b.n	32aa <nrfx_clock_start+0x16>
    3304:	f8d3 2414 	ldr.w	r2, [r3, #1044]	; 0x414
    3308:	07d2      	lsls	r2, r2, #31
    330a:	d5f1      	bpl.n	32f0 <nrfx_clock_start+0x5c>
    330c:	f8d3 241c 	ldr.w	r2, [r3, #1052]	; 0x41c
    3310:	f002 0203 	and.w	r2, r2, #3
    3314:	3a01      	subs	r2, #1
    3316:	2a01      	cmp	r2, #1
    3318:	d8e7      	bhi.n	32ea <nrfx_clock_start+0x56>
    331a:	4a11      	ldr	r2, [pc, #68]	; (3360 <nrfx_clock_start+0xcc>)
    331c:	6812      	ldr	r2, [r2, #0]
    331e:	b11a      	cbz	r2, 3328 <nrfx_clock_start+0x94>
    3320:	2202      	movs	r2, #2
    3322:	f8c3 2304 	str.w	r2, [r3, #772]	; 0x304
    3326:	bd10      	pop	{r4, pc}
    3328:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    332c:	2a00      	cmp	r2, #0
    332e:	d0fb      	beq.n	3328 <nrfx_clock_start+0x94>
    3330:	2200      	movs	r2, #0
    3332:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    3336:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    333a:	e7f4      	b.n	3326 <nrfx_clock_start+0x92>
    333c:	2218      	movs	r2, #24
    333e:	f44f 7390 	mov.w	r3, #288	; 0x120
    3342:	f44f 7180 	mov.w	r1, #256	; 0x100
    3346:	e7b0      	b.n	32aa <nrfx_clock_start+0x16>
    3348:	2220      	movs	r2, #32
    334a:	f44f 7392 	mov.w	r3, #292	; 0x124
    334e:	f44f 7100 	mov.w	r1, #512	; 0x200
    3352:	e7aa      	b.n	32aa <nrfx_clock_start+0x16>
    3354:	681a      	ldr	r2, [r3, #0]
    3356:	2a00      	cmp	r2, #0
    3358:	d0fc      	beq.n	3354 <nrfx_clock_start+0xc0>
    335a:	6018      	str	r0, [r3, #0]
    335c:	681b      	ldr	r3, [r3, #0]
    335e:	e7e2      	b.n	3326 <nrfx_clock_start+0x92>
    3360:	200003e0 	.word	0x200003e0

00003364 <nrfx_power_clock_irq_handler>:
    3364:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    3368:	b510      	push	{r4, lr}
    336a:	f8d3 2100 	ldr.w	r2, [r3, #256]	; 0x100
    336e:	b152      	cbz	r2, 3386 <nrfx_power_clock_irq_handler+0x22>
    3370:	2000      	movs	r0, #0
    3372:	f8c3 0100 	str.w	r0, [r3, #256]	; 0x100
    3376:	f8d3 2100 	ldr.w	r2, [r3, #256]	; 0x100
    337a:	2201      	movs	r2, #1
    337c:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    3380:	4b23      	ldr	r3, [pc, #140]	; (3410 <nrfx_power_clock_irq_handler+0xac>)
    3382:	681b      	ldr	r3, [r3, #0]
    3384:	4798      	blx	r3
    3386:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    338a:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    338e:	b182      	cbz	r2, 33b2 <nrfx_power_clock_irq_handler+0x4e>
    3390:	2200      	movs	r2, #0
    3392:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    3396:	f8d3 2104 	ldr.w	r2, [r3, #260]	; 0x104
    339a:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    339e:	f8d3 2418 	ldr.w	r2, [r3, #1048]	; 0x418
    33a2:	2102      	movs	r1, #2
    33a4:	f002 0203 	and.w	r2, r2, #3
    33a8:	2a01      	cmp	r2, #1
    33aa:	d128      	bne.n	33fe <nrfx_power_clock_irq_handler+0x9a>
    33ac:	f8c3 1518 	str.w	r1, [r3, #1304]	; 0x518
    33b0:	609a      	str	r2, [r3, #8]
    33b2:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    33b6:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    33ba:	b162      	cbz	r2, 33d6 <nrfx_power_clock_irq_handler+0x72>
    33bc:	2200      	movs	r2, #0
    33be:	f8c3 2120 	str.w	r2, [r3, #288]	; 0x120
    33c2:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    33c6:	f44f 7280 	mov.w	r2, #256	; 0x100
    33ca:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    33ce:	4b10      	ldr	r3, [pc, #64]	; (3410 <nrfx_power_clock_irq_handler+0xac>)
    33d0:	2005      	movs	r0, #5
    33d2:	681b      	ldr	r3, [r3, #0]
    33d4:	4798      	blx	r3
    33d6:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    33da:	f8d3 2124 	ldr.w	r2, [r3, #292]	; 0x124
    33de:	b1aa      	cbz	r2, 340c <nrfx_power_clock_irq_handler+0xa8>
    33e0:	2200      	movs	r2, #0
    33e2:	f8c3 2124 	str.w	r2, [r3, #292]	; 0x124
    33e6:	f8d3 2124 	ldr.w	r2, [r3, #292]	; 0x124
    33ea:	f44f 7200 	mov.w	r2, #512	; 0x200
    33ee:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    33f2:	4b07      	ldr	r3, [pc, #28]	; (3410 <nrfx_power_clock_irq_handler+0xac>)
    33f4:	2006      	movs	r0, #6
    33f6:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    33fa:	681b      	ldr	r3, [r3, #0]
    33fc:	4718      	bx	r3
    33fe:	f8c3 1308 	str.w	r1, [r3, #776]	; 0x308
    3402:	4b03      	ldr	r3, [pc, #12]	; (3410 <nrfx_power_clock_irq_handler+0xac>)
    3404:	2001      	movs	r0, #1
    3406:	681b      	ldr	r3, [r3, #0]
    3408:	4798      	blx	r3
    340a:	e7d2      	b.n	33b2 <nrfx_power_clock_irq_handler+0x4e>
    340c:	bd10      	pop	{r4, pc}
    340e:	bf00      	nop
    3410:	200003e0 	.word	0x200003e0

00003414 <nrfx_dppi_channel_alloc>:
    3414:	4601      	mov	r1, r0
    3416:	4801      	ldr	r0, [pc, #4]	; (341c <nrfx_dppi_channel_alloc+0x8>)
    3418:	f7ff bed2 	b.w	31c0 <nrfx_flag32_alloc>
    341c:	20000018 	.word	0x20000018

00003420 <nrf_gpio_pin_port_decode>:
    3420:	6803      	ldr	r3, [r0, #0]
    3422:	f003 021f 	and.w	r2, r3, #31
    3426:	095b      	lsrs	r3, r3, #5
    3428:	6002      	str	r2, [r0, #0]
    342a:	d004      	beq.n	3436 <nrf_gpio_pin_port_decode+0x16>
    342c:	2b01      	cmp	r3, #1
    342e:	4803      	ldr	r0, [pc, #12]	; (343c <nrf_gpio_pin_port_decode+0x1c>)
    3430:	bf18      	it	ne
    3432:	2000      	movne	r0, #0
    3434:	4770      	bx	lr
    3436:	4802      	ldr	r0, [pc, #8]	; (3440 <nrf_gpio_pin_port_decode+0x20>)
    3438:	4770      	bx	lr
    343a:	bf00      	nop
    343c:	50842800 	.word	0x50842800
    3440:	50842500 	.word	0x50842500

00003444 <get_pin_idx>:
    3444:	4a03      	ldr	r2, [pc, #12]	; (3454 <get_pin_idx+0x10>)
    3446:	0943      	lsrs	r3, r0, #5
    3448:	5cd3      	ldrb	r3, [r2, r3]
    344a:	f000 001f 	and.w	r0, r0, #31
    344e:	4418      	add	r0, r3
    3450:	b2c0      	uxtb	r0, r0
    3452:	4770      	bx	lr
    3454:	00007f23 	.word	0x00007f23

00003458 <call_handler.constprop.0>:
    3458:	b570      	push	{r4, r5, r6, lr}
    345a:	4605      	mov	r5, r0
    345c:	f7ff fff2 	bl	3444 <get_pin_idx>
    3460:	4c0c      	ldr	r4, [pc, #48]	; (3494 <call_handler.constprop.0+0x3c>)
    3462:	3008      	adds	r0, #8
    3464:	f834 3010 	ldrh.w	r3, [r4, r0, lsl #1]
    3468:	460e      	mov	r6, r1
    346a:	05da      	lsls	r2, r3, #23
    346c:	d508      	bpl.n	3480 <call_handler.constprop.0+0x28>
    346e:	f3c3 2343 	ubfx	r3, r3, #9, #4
    3472:	eb04 02c3 	add.w	r2, r4, r3, lsl #3
    3476:	4628      	mov	r0, r5
    3478:	f854 3033 	ldr.w	r3, [r4, r3, lsl #3]
    347c:	6852      	ldr	r2, [r2, #4]
    347e:	4798      	blx	r3
    3480:	68a3      	ldr	r3, [r4, #8]
    3482:	b12b      	cbz	r3, 3490 <call_handler.constprop.0+0x38>
    3484:	4631      	mov	r1, r6
    3486:	4628      	mov	r0, r5
    3488:	68e2      	ldr	r2, [r4, #12]
    348a:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    348e:	4718      	bx	r3
    3490:	bd70      	pop	{r4, r5, r6, pc}
    3492:	bf00      	nop
    3494:	2000001c 	.word	0x2000001c

00003498 <pin_te_get.constprop.0>:
    3498:	b508      	push	{r3, lr}
    349a:	f7ff ffd3 	bl	3444 <get_pin_idx>
    349e:	4b03      	ldr	r3, [pc, #12]	; (34ac <pin_te_get.constprop.0+0x14>)
    34a0:	3008      	adds	r0, #8
    34a2:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    34a6:	0b40      	lsrs	r0, r0, #13
    34a8:	bd08      	pop	{r3, pc}
    34aa:	bf00      	nop
    34ac:	2000001c 	.word	0x2000001c

000034b0 <pin_is_output.constprop.0>:
    34b0:	b508      	push	{r3, lr}
    34b2:	f7ff ffc7 	bl	3444 <get_pin_idx>
    34b6:	4b03      	ldr	r3, [pc, #12]	; (34c4 <pin_is_output.constprop.0+0x14>)
    34b8:	3008      	adds	r0, #8
    34ba:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    34be:	f3c0 0040 	ubfx	r0, r0, #1, #1
    34c2:	bd08      	pop	{r3, pc}
    34c4:	2000001c 	.word	0x2000001c

000034c8 <pin_in_use_by_te.constprop.0>:
    34c8:	b508      	push	{r3, lr}
    34ca:	f7ff ffbb 	bl	3444 <get_pin_idx>
    34ce:	4b03      	ldr	r3, [pc, #12]	; (34dc <pin_in_use_by_te.constprop.0+0x14>)
    34d0:	3008      	adds	r0, #8
    34d2:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
    34d6:	f3c0 1040 	ubfx	r0, r0, #5, #1
    34da:	bd08      	pop	{r3, pc}
    34dc:	2000001c 	.word	0x2000001c

000034e0 <latch_pending_read_and_check>:
    34e0:	4603      	mov	r3, r0
    34e2:	f011 0001 	ands.w	r0, r1, #1
    34e6:	b510      	push	{r4, lr}
    34e8:	b2cc      	uxtb	r4, r1
    34ea:	d10b      	bne.n	3504 <latch_pending_read_and_check+0x24>
    34ec:	07a2      	lsls	r2, r4, #30
    34ee:	f3c4 0040 	ubfx	r0, r4, #1, #1
    34f2:	d50d      	bpl.n	3510 <latch_pending_read_and_check+0x30>
    34f4:	4a07      	ldr	r2, [pc, #28]	; (3514 <latch_pending_read_and_check+0x34>)
    34f6:	6a10      	ldr	r0, [r2, #32]
    34f8:	6058      	str	r0, [r3, #4]
    34fa:	6210      	str	r0, [r2, #32]
    34fc:	3800      	subs	r0, #0
    34fe:	bf18      	it	ne
    3500:	2001      	movne	r0, #1
    3502:	e005      	b.n	3510 <latch_pending_read_and_check+0x30>
    3504:	4904      	ldr	r1, [pc, #16]	; (3518 <latch_pending_read_and_check+0x38>)
    3506:	6a0a      	ldr	r2, [r1, #32]
    3508:	601a      	str	r2, [r3, #0]
    350a:	620a      	str	r2, [r1, #32]
    350c:	2a00      	cmp	r2, #0
    350e:	d0ed      	beq.n	34ec <latch_pending_read_and_check+0xc>
    3510:	bd10      	pop	{r4, pc}
    3512:	bf00      	nop
    3514:	50842800 	.word	0x50842800
    3518:	50842500 	.word	0x50842500

0000351c <release_handler.isra.0>:
    351c:	b510      	push	{r4, lr}
    351e:	f7ff ff91 	bl	3444 <get_pin_idx>
    3522:	4a12      	ldr	r2, [pc, #72]	; (356c <release_handler.isra.0+0x50>)
    3524:	3008      	adds	r0, #8
    3526:	f832 3010 	ldrh.w	r3, [r2, r0, lsl #1]
    352a:	05d9      	lsls	r1, r3, #23
    352c:	d51c      	bpl.n	3568 <release_handler.isra.0+0x4c>
    352e:	f3c3 2143 	ubfx	r1, r3, #9, #4
    3532:	f423 53f8 	bic.w	r3, r3, #7936	; 0x1f00
    3536:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    353a:	2000      	movs	r0, #0
    353c:	f102 040e 	add.w	r4, r2, #14
    3540:	f834 3f02 	ldrh.w	r3, [r4, #2]!
    3544:	f413 7f80 	tst.w	r3, #256	; 0x100
    3548:	d003      	beq.n	3552 <release_handler.isra.0+0x36>
    354a:	f3c3 2343 	ubfx	r3, r3, #9, #4
    354e:	4299      	cmp	r1, r3
    3550:	d00a      	beq.n	3568 <release_handler.isra.0+0x4c>
    3552:	3001      	adds	r0, #1
    3554:	2830      	cmp	r0, #48	; 0x30
    3556:	d1f3      	bne.n	3540 <release_handler.isra.0+0x24>
    3558:	2300      	movs	r3, #0
    355a:	f842 3031 	str.w	r3, [r2, r1, lsl #3]
    355e:	4804      	ldr	r0, [pc, #16]	; (3570 <release_handler.isra.0+0x54>)
    3560:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    3564:	f7ff be4c 	b.w	3200 <nrfx_flag32_free>
    3568:	bd10      	pop	{r4, pc}
    356a:	bf00      	nop
    356c:	2000001c 	.word	0x2000001c
    3570:	20000094 	.word	0x20000094

00003574 <__nrfy_internal_gpiote_events_process.constprop.0>:
    3574:	b5f0      	push	{r4, r5, r6, r7, lr}
    3576:	4605      	mov	r5, r0
    3578:	2000      	movs	r0, #0
    357a:	2601      	movs	r6, #1
    357c:	4604      	mov	r4, r0
    357e:	4607      	mov	r7, r0
    3580:	428c      	cmp	r4, r1
    3582:	d10b      	bne.n	359c <__nrfy_internal_gpiote_events_process.constprop.0+0x28>
    3584:	4b11      	ldr	r3, [pc, #68]	; (35cc <__nrfy_internal_gpiote_events_process.constprop.0+0x58>)
    3586:	f8d3 217c 	ldr.w	r2, [r3, #380]	; 0x17c
    358a:	b132      	cbz	r2, 359a <__nrfy_internal_gpiote_events_process.constprop.0+0x26>
    358c:	2200      	movs	r2, #0
    358e:	f8c3 217c 	str.w	r2, [r3, #380]	; 0x17c
    3592:	f8d3 317c 	ldr.w	r3, [r3, #380]	; 0x17c
    3596:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    359a:	bdf0      	pop	{r4, r5, r6, r7, pc}
    359c:	b2e3      	uxtb	r3, r4
    359e:	009b      	lsls	r3, r3, #2
    35a0:	f503 7280 	add.w	r2, r3, #256	; 0x100
    35a4:	089b      	lsrs	r3, r3, #2
    35a6:	fa06 f303 	lsl.w	r3, r6, r3
    35aa:	421d      	tst	r5, r3
    35ac:	d00b      	beq.n	35c6 <__nrfy_internal_gpiote_events_process.constprop.0+0x52>
    35ae:	f102 42a0 	add.w	r2, r2, #1342177280	; 0x50000000
    35b2:	f502 4250 	add.w	r2, r2, #53248	; 0xd000
    35b6:	f8d2 c000 	ldr.w	ip, [r2]
    35ba:	f1bc 0f00 	cmp.w	ip, #0
    35be:	d002      	beq.n	35c6 <__nrfy_internal_gpiote_events_process.constprop.0+0x52>
    35c0:	6017      	str	r7, [r2, #0]
    35c2:	6812      	ldr	r2, [r2, #0]
    35c4:	4318      	orrs	r0, r3
    35c6:	3401      	adds	r4, #1
    35c8:	e7da      	b.n	3580 <__nrfy_internal_gpiote_events_process.constprop.0+0xc>
    35ca:	bf00      	nop
    35cc:	5000d000 	.word	0x5000d000

000035d0 <pin_uninit>:
    35d0:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    35d2:	4606      	mov	r6, r0
    35d4:	4608      	mov	r0, r1
    35d6:	f7ff ff35 	bl	3444 <get_pin_idx>
    35da:	4f1a      	ldr	r7, [pc, #104]	; (3644 <pin_uninit+0x74>)
    35dc:	f100 0508 	add.w	r5, r0, #8
    35e0:	f837 3015 	ldrh.w	r3, [r7, r5, lsl #1]
    35e4:	460c      	mov	r4, r1
    35e6:	07db      	lsls	r3, r3, #31
    35e8:	d52a      	bpl.n	3640 <pin_uninit+0x70>
    35ea:	4630      	mov	r0, r6
    35ec:	f003 fc2b 	bl	6e46 <pin_trigger_disable>
    35f0:	4620      	mov	r0, r4
    35f2:	f7ff ff69 	bl	34c8 <pin_in_use_by_te.constprop.0>
    35f6:	b158      	cbz	r0, 3610 <pin_uninit+0x40>
    35f8:	4620      	mov	r0, r4
    35fa:	f7ff ff4d 	bl	3498 <pin_te_get.constprop.0>
    35fe:	2200      	movs	r2, #0
    3600:	6831      	ldr	r1, [r6, #0]
    3602:	b200      	sxth	r0, r0
    3604:	eb01 0380 	add.w	r3, r1, r0, lsl #2
    3608:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    360c:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    3610:	4620      	mov	r0, r4
    3612:	f7ff ff83 	bl	351c <release_handler.isra.0>
    3616:	2300      	movs	r3, #0
    3618:	a801      	add	r0, sp, #4
    361a:	f827 3015 	strh.w	r3, [r7, r5, lsl #1]
    361e:	9401      	str	r4, [sp, #4]
    3620:	f7ff fefe 	bl	3420 <nrf_gpio_pin_port_decode>
    3624:	9b01      	ldr	r3, [sp, #4]
    3626:	eb00 0083 	add.w	r0, r0, r3, lsl #2
    362a:	f8d0 2200 	ldr.w	r2, [r0, #512]	; 0x200
    362e:	4b06      	ldr	r3, [pc, #24]	; (3648 <pin_uninit+0x78>)
    3630:	4013      	ands	r3, r2
    3632:	f043 0302 	orr.w	r3, r3, #2
    3636:	f8c0 3200 	str.w	r3, [r0, #512]	; 0x200
    363a:	4804      	ldr	r0, [pc, #16]	; (364c <pin_uninit+0x7c>)
    363c:	b003      	add	sp, #12
    363e:	bdf0      	pop	{r4, r5, r6, r7, pc}
    3640:	4803      	ldr	r0, [pc, #12]	; (3650 <pin_uninit+0x80>)
    3642:	e7fb      	b.n	363c <pin_uninit+0x6c>
    3644:	2000001c 	.word	0x2000001c
    3648:	fffcf0f0 	.word	0xfffcf0f0
    364c:	0bad0000 	.word	0x0bad0000
    3650:	0bad0004 	.word	0x0bad0004

00003654 <nrfx_gpiote_input_configure>:
    3654:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    3658:	4616      	mov	r6, r2
    365a:	4680      	mov	r8, r0
    365c:	b085      	sub	sp, #20
    365e:	4608      	mov	r0, r1
    3660:	f7ff fef0 	bl	3444 <get_pin_idx>
    3664:	460d      	mov	r5, r1
    3666:	6831      	ldr	r1, [r6, #0]
    3668:	4604      	mov	r4, r0
    366a:	b309      	cbz	r1, 36b0 <nrfx_gpiote_input_configure+0x5c>
    366c:	4628      	mov	r0, r5
    366e:	f7ff ff1f 	bl	34b0 <pin_is_output.constprop.0>
    3672:	b118      	cbz	r0, 367c <nrfx_gpiote_input_configure+0x28>
    3674:	4628      	mov	r0, r5
    3676:	f7ff ff27 	bl	34c8 <pin_in_use_by_te.constprop.0>
    367a:	bb10      	cbnz	r0, 36c2 <nrfx_gpiote_input_configure+0x6e>
    367c:	2300      	movs	r3, #0
    367e:	f10d 020f 	add.w	r2, sp, #15
    3682:	e9cd 3300 	strd	r3, r3, [sp]
    3686:	f88d 300e 	strb.w	r3, [sp, #14]
    368a:	f88d 300f 	strb.w	r3, [sp, #15]
    368e:	4628      	mov	r0, r5
    3690:	460b      	mov	r3, r1
    3692:	f10d 010e 	add.w	r1, sp, #14
    3696:	f003 fb7e 	bl	6d96 <nrf_gpio_reconfigure>
    369a:	4a48      	ldr	r2, [pc, #288]	; (37bc <nrfx_gpiote_input_configure+0x168>)
    369c:	f104 0108 	add.w	r1, r4, #8
    36a0:	f832 3011 	ldrh.w	r3, [r2, r1, lsl #1]
    36a4:	f023 0302 	bic.w	r3, r3, #2
    36a8:	f043 0301 	orr.w	r3, r3, #1
    36ac:	f822 3011 	strh.w	r3, [r2, r1, lsl #1]
    36b0:	6873      	ldr	r3, [r6, #4]
    36b2:	b37b      	cbz	r3, 3714 <nrfx_gpiote_input_configure+0xc0>
    36b4:	4628      	mov	r0, r5
    36b6:	781f      	ldrb	r7, [r3, #0]
    36b8:	6859      	ldr	r1, [r3, #4]
    36ba:	f7ff fef9 	bl	34b0 <pin_is_output.constprop.0>
    36be:	b110      	cbz	r0, 36c6 <nrfx_gpiote_input_configure+0x72>
    36c0:	b1e9      	cbz	r1, 36fe <nrfx_gpiote_input_configure+0xaa>
    36c2:	483f      	ldr	r0, [pc, #252]	; (37c0 <nrfx_gpiote_input_configure+0x16c>)
    36c4:	e029      	b.n	371a <nrfx_gpiote_input_configure+0xc6>
    36c6:	4a3d      	ldr	r2, [pc, #244]	; (37bc <nrfx_gpiote_input_configure+0x168>)
    36c8:	f104 0008 	add.w	r0, r4, #8
    36cc:	f832 3010 	ldrh.w	r3, [r2, r0, lsl #1]
    36d0:	f023 0320 	bic.w	r3, r3, #32
    36d4:	04db      	lsls	r3, r3, #19
    36d6:	0cdb      	lsrs	r3, r3, #19
    36d8:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    36dc:	b179      	cbz	r1, 36fe <nrfx_gpiote_input_configure+0xaa>
    36de:	2f03      	cmp	r7, #3
    36e0:	d8ef      	bhi.n	36c2 <nrfx_gpiote_input_configure+0x6e>
    36e2:	6871      	ldr	r1, [r6, #4]
    36e4:	f8d1 e004 	ldr.w	lr, [r1, #4]
    36e8:	f8d8 1000 	ldr.w	r1, [r8]
    36ec:	f89e c000 	ldrb.w	ip, [lr]
    36f0:	eb01 018c 	add.w	r1, r1, ip, lsl #2
    36f4:	b9a7      	cbnz	r7, 3720 <nrfx_gpiote_input_configure+0xcc>
    36f6:	f8c1 7510 	str.w	r7, [r1, #1296]	; 0x510
    36fa:	f8c1 7510 	str.w	r7, [r1, #1296]	; 0x510
    36fe:	4a2f      	ldr	r2, [pc, #188]	; (37bc <nrfx_gpiote_input_configure+0x168>)
    3700:	f104 0108 	add.w	r1, r4, #8
    3704:	f832 3011 	ldrh.w	r3, [r2, r1, lsl #1]
    3708:	f023 031c 	bic.w	r3, r3, #28
    370c:	ea43 0387 	orr.w	r3, r3, r7, lsl #2
    3710:	f822 3011 	strh.w	r3, [r2, r1, lsl #1]
    3714:	68b3      	ldr	r3, [r6, #8]
    3716:	bb3b      	cbnz	r3, 3768 <nrfx_gpiote_input_configure+0x114>
    3718:	482a      	ldr	r0, [pc, #168]	; (37c4 <nrfx_gpiote_input_configure+0x170>)
    371a:	b005      	add	sp, #20
    371c:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    3720:	f8d1 e510 	ldr.w	lr, [r1, #1296]	; 0x510
    3724:	ea43 334c 	orr.w	r3, r3, ip, lsl #13
    3728:	f02e 0e03 	bic.w	lr, lr, #3
    372c:	f8c1 e510 	str.w	lr, [r1, #1296]	; 0x510
    3730:	f8d8 1000 	ldr.w	r1, [r8]
    3734:	f043 0320 	orr.w	r3, r3, #32
    3738:	eb01 0e8c 	add.w	lr, r1, ip, lsl #2
    373c:	f8de 1510 	ldr.w	r1, [lr, #1296]	; 0x510
    3740:	f822 3010 	strh.w	r3, [r2, r0, lsl #1]
    3744:	f421 314f 	bic.w	r1, r1, #211968	; 0x33c00
    3748:	f421 7140 	bic.w	r1, r1, #768	; 0x300
    374c:	f8ce 1510 	str.w	r1, [lr, #1296]	; 0x510
    3750:	0229      	lsls	r1, r5, #8
    3752:	f8de 8510 	ldr.w	r8, [lr, #1296]	; 0x510
    3756:	f401 517c 	and.w	r1, r1, #16128	; 0x3f00
    375a:	ea41 4107 	orr.w	r1, r1, r7, lsl #16
    375e:	ea41 0108 	orr.w	r1, r1, r8
    3762:	f8ce 1510 	str.w	r1, [lr, #1296]	; 0x510
    3766:	e7ca      	b.n	36fe <nrfx_gpiote_input_configure+0xaa>
    3768:	4628      	mov	r0, r5
    376a:	e9d3 6700 	ldrd	r6, r7, [r3]
    376e:	f7ff fed5 	bl	351c <release_handler.isra.0>
    3772:	2e00      	cmp	r6, #0
    3774:	d0d0      	beq.n	3718 <nrfx_gpiote_input_configure+0xc4>
    3776:	4d11      	ldr	r5, [pc, #68]	; (37bc <nrfx_gpiote_input_configure+0x168>)
    3778:	e9d5 2300 	ldrd	r2, r3, [r5]
    377c:	4296      	cmp	r6, r2
    377e:	d103      	bne.n	3788 <nrfx_gpiote_input_configure+0x134>
    3780:	429f      	cmp	r7, r3
    3782:	d101      	bne.n	3788 <nrfx_gpiote_input_configure+0x134>
    3784:	2200      	movs	r2, #0
    3786:	e009      	b.n	379c <nrfx_gpiote_input_configure+0x148>
    3788:	480f      	ldr	r0, [pc, #60]	; (37c8 <nrfx_gpiote_input_configure+0x174>)
    378a:	f10d 010f 	add.w	r1, sp, #15
    378e:	f7ff fd17 	bl	31c0 <nrfx_flag32_alloc>
    3792:	4b0c      	ldr	r3, [pc, #48]	; (37c4 <nrfx_gpiote_input_configure+0x170>)
    3794:	4298      	cmp	r0, r3
    3796:	d1c0      	bne.n	371a <nrfx_gpiote_input_configure+0xc6>
    3798:	f89d 200f 	ldrb.w	r2, [sp, #15]
    379c:	eb05 03c2 	add.w	r3, r5, r2, lsl #3
    37a0:	3408      	adds	r4, #8
    37a2:	605f      	str	r7, [r3, #4]
    37a4:	f835 3014 	ldrh.w	r3, [r5, r4, lsl #1]
    37a8:	f845 6032 	str.w	r6, [r5, r2, lsl #3]
    37ac:	ea43 2342 	orr.w	r3, r3, r2, lsl #9
    37b0:	f443 7380 	orr.w	r3, r3, #256	; 0x100
    37b4:	f825 3014 	strh.w	r3, [r5, r4, lsl #1]
    37b8:	e7ae      	b.n	3718 <nrfx_gpiote_input_configure+0xc4>
    37ba:	bf00      	nop
    37bc:	2000001c 	.word	0x2000001c
    37c0:	0bad0004 	.word	0x0bad0004
    37c4:	0bad0000 	.word	0x0bad0000
    37c8:	20000094 	.word	0x20000094

000037cc <nrfx_gpiote_output_configure>:
    37cc:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    37d0:	460c      	mov	r4, r1
    37d2:	4680      	mov	r8, r0
    37d4:	b085      	sub	sp, #20
    37d6:	4620      	mov	r0, r4
    37d8:	4611      	mov	r1, r2
    37da:	461d      	mov	r5, r3
    37dc:	f7ff fe32 	bl	3444 <get_pin_idx>
    37e0:	4606      	mov	r6, r0
    37e2:	b329      	cbz	r1, 3830 <nrfx_gpiote_output_configure+0x64>
    37e4:	4620      	mov	r0, r4
    37e6:	f7ff fe63 	bl	34b0 <pin_is_output.constprop.0>
    37ea:	b918      	cbnz	r0, 37f4 <nrfx_gpiote_output_configure+0x28>
    37ec:	4620      	mov	r0, r4
    37ee:	f7ff fe6b 	bl	34c8 <pin_in_use_by_te.constprop.0>
    37f2:	bb18      	cbnz	r0, 383c <nrfx_gpiote_output_configure+0x70>
    37f4:	4f33      	ldr	r7, [pc, #204]	; (38c4 <nrfx_gpiote_output_configure+0xf8>)
    37f6:	f106 0908 	add.w	r9, r6, #8
    37fa:	f837 3019 	ldrh.w	r3, [r7, r9, lsl #1]
    37fe:	f013 0f1c 	tst.w	r3, #28
    3802:	d002      	beq.n	380a <nrfx_gpiote_output_configure+0x3e>
    3804:	784b      	ldrb	r3, [r1, #1]
    3806:	2b01      	cmp	r3, #1
    3808:	d018      	beq.n	383c <nrfx_gpiote_output_configure+0x70>
    380a:	2301      	movs	r3, #1
    380c:	f88d 300f 	strb.w	r3, [sp, #15]
    3810:	2300      	movs	r3, #0
    3812:	1c4a      	adds	r2, r1, #1
    3814:	e9cd 1300 	strd	r1, r3, [sp]
    3818:	4620      	mov	r0, r4
    381a:	1c8b      	adds	r3, r1, #2
    381c:	f10d 010f 	add.w	r1, sp, #15
    3820:	f003 fab9 	bl	6d96 <nrf_gpio_reconfigure>
    3824:	f837 3019 	ldrh.w	r3, [r7, r9, lsl #1]
    3828:	f043 0303 	orr.w	r3, r3, #3
    382c:	f827 3019 	strh.w	r3, [r7, r9, lsl #1]
    3830:	2d00      	cmp	r5, #0
    3832:	d044      	beq.n	38be <nrfx_gpiote_output_configure+0xf2>
    3834:	4620      	mov	r0, r4
    3836:	f7ff fe3b 	bl	34b0 <pin_is_output.constprop.0>
    383a:	b918      	cbnz	r0, 3844 <nrfx_gpiote_output_configure+0x78>
    383c:	4822      	ldr	r0, [pc, #136]	; (38c8 <nrfx_gpiote_output_configure+0xfc>)
    383e:	b005      	add	sp, #20
    3840:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    3844:	2200      	movs	r2, #0
    3846:	f895 c000 	ldrb.w	ip, [r5]
    384a:	f8d8 3000 	ldr.w	r3, [r8]
    384e:	4f1d      	ldr	r7, [pc, #116]	; (38c4 <nrfx_gpiote_output_configure+0xf8>)
    3850:	eb03 038c 	add.w	r3, r3, ip, lsl #2
    3854:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    3858:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    385c:	f106 0208 	add.w	r2, r6, #8
    3860:	f837 1012 	ldrh.w	r1, [r7, r2, lsl #1]
    3864:	ea4f 0e8c 	mov.w	lr, ip, lsl #2
    3868:	f021 0120 	bic.w	r1, r1, #32
    386c:	04c9      	lsls	r1, r1, #19
    386e:	0cc9      	lsrs	r1, r1, #19
    3870:	f827 1012 	strh.w	r1, [r7, r2, lsl #1]
    3874:	786e      	ldrb	r6, [r5, #1]
    3876:	b316      	cbz	r6, 38be <nrfx_gpiote_output_configure+0xf2>
    3878:	f8d8 0000 	ldr.w	r0, [r8]
    387c:	78ad      	ldrb	r5, [r5, #2]
    387e:	4470      	add	r0, lr
    3880:	f8d0 3510 	ldr.w	r3, [r0, #1296]	; 0x510
    3884:	0436      	lsls	r6, r6, #16
    3886:	f423 1399 	bic.w	r3, r3, #1253376	; 0x132000
    388a:	f423 53f8 	bic.w	r3, r3, #7936	; 0x1f00
    388e:	f8c0 3510 	str.w	r3, [r0, #1296]	; 0x510
    3892:	0223      	lsls	r3, r4, #8
    3894:	f403 537c 	and.w	r3, r3, #16128	; 0x3f00
    3898:	f406 3640 	and.w	r6, r6, #196608	; 0x30000
    389c:	052d      	lsls	r5, r5, #20
    389e:	f8d0 e510 	ldr.w	lr, [r0, #1296]	; 0x510
    38a2:	4333      	orrs	r3, r6
    38a4:	f405 1580 	and.w	r5, r5, #1048576	; 0x100000
    38a8:	432b      	orrs	r3, r5
    38aa:	ea41 314c 	orr.w	r1, r1, ip, lsl #13
    38ae:	ea43 030e 	orr.w	r3, r3, lr
    38b2:	f041 0120 	orr.w	r1, r1, #32
    38b6:	f8c0 3510 	str.w	r3, [r0, #1296]	; 0x510
    38ba:	f827 1012 	strh.w	r1, [r7, r2, lsl #1]
    38be:	4803      	ldr	r0, [pc, #12]	; (38cc <nrfx_gpiote_output_configure+0x100>)
    38c0:	e7bd      	b.n	383e <nrfx_gpiote_output_configure+0x72>
    38c2:	bf00      	nop
    38c4:	2000001c 	.word	0x2000001c
    38c8:	0bad0004 	.word	0x0bad0004
    38cc:	0bad0000 	.word	0x0bad0000

000038d0 <nrfx_gpiote_global_callback_set>:
    38d0:	4b01      	ldr	r3, [pc, #4]	; (38d8 <nrfx_gpiote_global_callback_set+0x8>)
    38d2:	e9c3 1202 	strd	r1, r2, [r3, #8]
    38d6:	4770      	bx	lr
    38d8:	2000001c 	.word	0x2000001c

000038dc <nrfx_gpiote_channel_get>:
    38dc:	b510      	push	{r4, lr}
    38de:	4608      	mov	r0, r1
    38e0:	4614      	mov	r4, r2
    38e2:	f7ff fdf1 	bl	34c8 <pin_in_use_by_te.constprop.0>
    38e6:	b150      	cbz	r0, 38fe <nrfx_gpiote_channel_get+0x22>
    38e8:	4608      	mov	r0, r1
    38ea:	f7ff fdab 	bl	3444 <get_pin_idx>
    38ee:	4b05      	ldr	r3, [pc, #20]	; (3904 <nrfx_gpiote_channel_get+0x28>)
    38f0:	3008      	adds	r0, #8
    38f2:	f833 3010 	ldrh.w	r3, [r3, r0, lsl #1]
    38f6:	4804      	ldr	r0, [pc, #16]	; (3908 <nrfx_gpiote_channel_get+0x2c>)
    38f8:	0b5b      	lsrs	r3, r3, #13
    38fa:	7023      	strb	r3, [r4, #0]
    38fc:	bd10      	pop	{r4, pc}
    38fe:	4803      	ldr	r0, [pc, #12]	; (390c <nrfx_gpiote_channel_get+0x30>)
    3900:	e7fc      	b.n	38fc <nrfx_gpiote_channel_get+0x20>
    3902:	bf00      	nop
    3904:	2000001c 	.word	0x2000001c
    3908:	0bad0000 	.word	0x0bad0000
    390c:	0bad0004 	.word	0x0bad0004

00003910 <nrfx_gpiote_init>:
    3910:	b570      	push	{r4, r5, r6, lr}
    3912:	4d15      	ldr	r5, [pc, #84]	; (3968 <nrfx_gpiote_init+0x58>)
    3914:	4606      	mov	r6, r0
    3916:	f895 4080 	ldrb.w	r4, [r5, #128]	; 0x80
    391a:	bb1c      	cbnz	r4, 3964 <nrfx_gpiote_init+0x54>
    391c:	4621      	mov	r1, r4
    391e:	2260      	movs	r2, #96	; 0x60
    3920:	f105 0010 	add.w	r0, r5, #16
    3924:	f003 fc82 	bl	722c <memset>
    3928:	4621      	mov	r1, r4
    392a:	6830      	ldr	r0, [r6, #0]
    392c:	6f2e      	ldr	r6, [r5, #112]	; 0x70
    392e:	428e      	cmp	r6, r1
    3930:	d10e      	bne.n	3950 <nrfx_gpiote_init+0x40>
    3932:	2300      	movs	r3, #0
    3934:	f8c0 317c 	str.w	r3, [r0, #380]	; 0x17c
    3938:	f8d0 317c 	ldr.w	r3, [r0, #380]	; 0x17c
    393c:	f340 3007 	sbfx	r0, r0, #12, #8
    3940:	f7fd fe28 	bl	1594 <arch_irq_enable>
    3944:	2301      	movs	r3, #1
    3946:	4809      	ldr	r0, [pc, #36]	; (396c <nrfx_gpiote_init+0x5c>)
    3948:	f885 3080 	strb.w	r3, [r5, #128]	; 0x80
    394c:	67ab      	str	r3, [r5, #120]	; 0x78
    394e:	bd70      	pop	{r4, r5, r6, pc}
    3950:	b2cb      	uxtb	r3, r1
    3952:	009b      	lsls	r3, r3, #2
    3954:	f503 7280 	add.w	r2, r3, #256	; 0x100
    3958:	2b7c      	cmp	r3, #124	; 0x7c
    395a:	bf04      	itt	eq
    395c:	5084      	streq	r4, [r0, r2]
    395e:	5883      	ldreq	r3, [r0, r2]
    3960:	3101      	adds	r1, #1
    3962:	e7e4      	b.n	392e <nrfx_gpiote_init+0x1e>
    3964:	4802      	ldr	r0, [pc, #8]	; (3970 <nrfx_gpiote_init+0x60>)
    3966:	e7f2      	b.n	394e <nrfx_gpiote_init+0x3e>
    3968:	2000001c 	.word	0x2000001c
    396c:	0bad0000 	.word	0x0bad0000
    3970:	0bad000c 	.word	0x0bad000c

00003974 <nrfx_gpiote_init_check>:
    3974:	4b03      	ldr	r3, [pc, #12]	; (3984 <nrfx_gpiote_init_check+0x10>)
    3976:	f893 0080 	ldrb.w	r0, [r3, #128]	; 0x80
    397a:	3800      	subs	r0, #0
    397c:	bf18      	it	ne
    397e:	2001      	movne	r0, #1
    3980:	4770      	bx	lr
    3982:	bf00      	nop
    3984:	2000001c 	.word	0x2000001c

00003988 <nrfx_gpiote_channel_free>:
    3988:	4801      	ldr	r0, [pc, #4]	; (3990 <nrfx_gpiote_channel_free+0x8>)
    398a:	f7ff bc39 	b.w	3200 <nrfx_flag32_free>
    398e:	bf00      	nop
    3990:	20000090 	.word	0x20000090

00003994 <nrfx_gpiote_channel_alloc>:
    3994:	4801      	ldr	r0, [pc, #4]	; (399c <nrfx_gpiote_channel_alloc+0x8>)
    3996:	f7ff bc13 	b.w	31c0 <nrfx_flag32_alloc>
    399a:	bf00      	nop
    399c:	20000090 	.word	0x20000090

000039a0 <nrfx_gpiote_trigger_enable>:
    39a0:	b573      	push	{r0, r1, r4, r5, r6, lr}
    39a2:	6803      	ldr	r3, [r0, #0]
    39a4:	4616      	mov	r6, r2
    39a6:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    39aa:	4605      	mov	r5, r0
    39ac:	2a00      	cmp	r2, #0
    39ae:	bfa8      	it	ge
    39b0:	f04f 4200 	movge.w	r2, #2147483648	; 0x80000000
    39b4:	4608      	mov	r0, r1
    39b6:	bfa8      	it	ge
    39b8:	f8c3 2304 	strge.w	r2, [r3, #772]	; 0x304
    39bc:	460c      	mov	r4, r1
    39be:	f7ff fd83 	bl	34c8 <pin_in_use_by_te.constprop.0>
    39c2:	b300      	cbz	r0, 3a06 <nrfx_gpiote_trigger_enable+0x66>
    39c4:	4608      	mov	r0, r1
    39c6:	f7ff fd73 	bl	34b0 <pin_is_output.constprop.0>
    39ca:	4601      	mov	r1, r0
    39cc:	b9d8      	cbnz	r0, 3a06 <nrfx_gpiote_trigger_enable+0x66>
    39ce:	4620      	mov	r0, r4
    39d0:	f7ff fd62 	bl	3498 <pin_te_get.constprop.0>
    39d4:	b204      	sxth	r4, r0
    39d6:	00a4      	lsls	r4, r4, #2
    39d8:	4603      	mov	r3, r0
    39da:	6828      	ldr	r0, [r5, #0]
    39dc:	f504 7280 	add.w	r2, r4, #256	; 0x100
    39e0:	5081      	str	r1, [r0, r2]
    39e2:	6829      	ldr	r1, [r5, #0]
    39e4:	5882      	ldr	r2, [r0, r2]
    39e6:	4421      	add	r1, r4
    39e8:	f8d1 2510 	ldr.w	r2, [r1, #1296]	; 0x510
    39ec:	f042 0201 	orr.w	r2, r2, #1
    39f0:	f8c1 2510 	str.w	r2, [r1, #1296]	; 0x510
    39f4:	b12e      	cbz	r6, 3a02 <nrfx_gpiote_trigger_enable+0x62>
    39f6:	2201      	movs	r2, #1
    39f8:	6829      	ldr	r1, [r5, #0]
    39fa:	fa02 f303 	lsl.w	r3, r2, r3
    39fe:	f8c1 3304 	str.w	r3, [r1, #772]	; 0x304
    3a02:	b002      	add	sp, #8
    3a04:	bd70      	pop	{r4, r5, r6, pc}
    3a06:	4620      	mov	r0, r4
    3a08:	f7ff fd1c 	bl	3444 <get_pin_idx>
    3a0c:	4b0e      	ldr	r3, [pc, #56]	; (3a48 <nrfx_gpiote_trigger_enable+0xa8>)
    3a0e:	3008      	adds	r0, #8
    3a10:	f833 3010 	ldrh.w	r3, [r3, r0, lsl #1]
    3a14:	f3c3 0382 	ubfx	r3, r3, #2, #3
    3a18:	2b04      	cmp	r3, #4
    3a1a:	d011      	beq.n	3a40 <nrfx_gpiote_trigger_enable+0xa0>
    3a1c:	2b05      	cmp	r3, #5
    3a1e:	d011      	beq.n	3a44 <nrfx_gpiote_trigger_enable+0xa4>
    3a20:	a801      	add	r0, sp, #4
    3a22:	9401      	str	r4, [sp, #4]
    3a24:	f7ff fcfc 	bl	3420 <nrf_gpio_pin_port_decode>
    3a28:	9a01      	ldr	r2, [sp, #4]
    3a2a:	6903      	ldr	r3, [r0, #16]
    3a2c:	40d3      	lsrs	r3, r2
    3a2e:	f003 0301 	and.w	r3, r3, #1
    3a32:	1c99      	adds	r1, r3, #2
    3a34:	4620      	mov	r0, r4
    3a36:	b002      	add	sp, #8
    3a38:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    3a3c:	f003 b9f4 	b.w	6e28 <nrf_gpio_cfg_sense_set>
    3a40:	2103      	movs	r1, #3
    3a42:	e7f7      	b.n	3a34 <nrfx_gpiote_trigger_enable+0x94>
    3a44:	2102      	movs	r1, #2
    3a46:	e7f5      	b.n	3a34 <nrfx_gpiote_trigger_enable+0x94>
    3a48:	2000001c 	.word	0x2000001c

00003a4c <nrfx_gpiote_0_irq_handler>:
    3a4c:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    3a50:	4b68      	ldr	r3, [pc, #416]	; (3bf4 <nrfx_gpiote_0_irq_handler+0x1a8>)
    3a52:	f8df 81a4 	ldr.w	r8, [pc, #420]	; 3bf8 <nrfx_gpiote_0_irq_handler+0x1ac>
    3a56:	f8d3 0304 	ldr.w	r0, [r3, #772]	; 0x304
    3a5a:	f8d8 1070 	ldr.w	r1, [r8, #112]	; 0x70
    3a5e:	b2c0      	uxtb	r0, r0
    3a60:	b089      	sub	sp, #36	; 0x24
    3a62:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    3a66:	f7ff fd85 	bl	3574 <__nrfy_internal_gpiote_events_process.constprop.0>
    3a6a:	1e05      	subs	r5, r0, #0
    3a6c:	da2f      	bge.n	3ace <nrfx_gpiote_0_irq_handler+0x82>
    3a6e:	46c2      	mov	sl, r8
    3a70:	2300      	movs	r3, #0
    3a72:	f85a 1f7c 	ldr.w	r1, [sl, #124]!
    3a76:	a806      	add	r0, sp, #24
    3a78:	e9cd 3306 	strd	r3, r3, [sp, #24]
    3a7c:	f7ff fd30 	bl	34e0 <latch_pending_read_and_check>
    3a80:	f04f 0b00 	mov.w	fp, #0
    3a84:	4b5d      	ldr	r3, [pc, #372]	; (3bfc <nrfx_gpiote_0_irq_handler+0x1b0>)
    3a86:	f10d 0918 	add.w	r9, sp, #24
    3a8a:	9301      	str	r3, [sp, #4]
    3a8c:	9a01      	ldr	r2, [sp, #4]
    3a8e:	f812 3b01 	ldrb.w	r3, [r2], #1
    3a92:	9201      	str	r2, [sp, #4]
    3a94:	08da      	lsrs	r2, r3, #3
    3a96:	f81a 2002 	ldrb.w	r2, [sl, r2]
    3a9a:	f003 0307 	and.w	r3, r3, #7
    3a9e:	fa22 f303 	lsr.w	r3, r2, r3
    3aa2:	07da      	lsls	r2, r3, #31
    3aa4:	d41c      	bmi.n	3ae0 <nrfx_gpiote_0_irq_handler+0x94>
    3aa6:	f109 0904 	add.w	r9, r9, #4
    3aaa:	f1bb 0f00 	cmp.w	fp, #0
    3aae:	d014      	beq.n	3ada <nrfx_gpiote_0_irq_handler+0x8e>
    3ab0:	f8d8 1070 	ldr.w	r1, [r8, #112]	; 0x70
    3ab4:	f04f 4000 	mov.w	r0, #2147483648	; 0x80000000
    3ab8:	f7ff fd5c 	bl	3574 <__nrfy_internal_gpiote_events_process.constprop.0>
    3abc:	f8d8 107c 	ldr.w	r1, [r8, #124]	; 0x7c
    3ac0:	a806      	add	r0, sp, #24
    3ac2:	f7ff fd0d 	bl	34e0 <latch_pending_read_and_check>
    3ac6:	2800      	cmp	r0, #0
    3ac8:	d1da      	bne.n	3a80 <nrfx_gpiote_0_irq_handler+0x34>
    3aca:	f025 4500 	bic.w	r5, r5, #2147483648	; 0x80000000
    3ace:	2401      	movs	r4, #1
    3ad0:	2d00      	cmp	r5, #0
    3ad2:	d176      	bne.n	3bc2 <nrfx_gpiote_0_irq_handler+0x176>
    3ad4:	b009      	add	sp, #36	; 0x24
    3ad6:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    3ada:	f04f 0b01 	mov.w	fp, #1
    3ade:	e7d5      	b.n	3a8c <nrfx_gpiote_0_irq_handler+0x40>
    3ae0:	4b47      	ldr	r3, [pc, #284]	; (3c00 <nrfx_gpiote_0_irq_handler+0x1b4>)
    3ae2:	445b      	add	r3, fp
    3ae4:	9302      	str	r3, [sp, #8]
    3ae6:	f8d9 1000 	ldr.w	r1, [r9]
    3aea:	2900      	cmp	r1, #0
    3aec:	d0db      	beq.n	3aa6 <nrfx_gpiote_0_irq_handler+0x5a>
    3aee:	fa91 f1a1 	rbit	r1, r1
    3af2:	fab1 f181 	clz	r1, r1
    3af6:	9b02      	ldr	r3, [sp, #8]
    3af8:	781c      	ldrb	r4, [r3, #0]
    3afa:	ea41 1444 	orr.w	r4, r1, r4, lsl #5
    3afe:	4620      	mov	r0, r4
    3b00:	f7ff fca0 	bl	3444 <get_pin_idx>
    3b04:	3008      	adds	r0, #8
    3b06:	f838 7010 	ldrh.w	r7, [r8, r0, lsl #1]
    3b0a:	08c8      	lsrs	r0, r1, #3
    3b0c:	08bb      	lsrs	r3, r7, #2
    3b0e:	9303      	str	r3, [sp, #12]
    3b10:	2301      	movs	r3, #1
    3b12:	f819 2000 	ldrb.w	r2, [r9, r0]
    3b16:	f001 0107 	and.w	r1, r1, #7
    3b1a:	fa03 f101 	lsl.w	r1, r3, r1
    3b1e:	ea22 0201 	bic.w	r2, r2, r1
    3b22:	f809 2000 	strb.w	r2, [r9, r0]
    3b26:	a805      	add	r0, sp, #20
    3b28:	9405      	str	r4, [sp, #20]
    3b2a:	f7ff fc79 	bl	3420 <nrf_gpio_pin_port_decode>
    3b2e:	9a05      	ldr	r2, [sp, #20]
    3b30:	9b03      	ldr	r3, [sp, #12]
    3b32:	3280      	adds	r2, #128	; 0x80
    3b34:	f850 2022 	ldr.w	r2, [r0, r2, lsl #2]
    3b38:	f3c7 0682 	ubfx	r6, r7, #2, #3
    3b3c:	075b      	lsls	r3, r3, #29
    3b3e:	4637      	mov	r7, r6
    3b40:	f3c2 4201 	ubfx	r2, r2, #16, #2
    3b44:	d522      	bpl.n	3b8c <nrfx_gpiote_0_irq_handler+0x140>
    3b46:	4620      	mov	r0, r4
    3b48:	4639      	mov	r1, r7
    3b4a:	b2d6      	uxtb	r6, r2
    3b4c:	f7ff fc84 	bl	3458 <call_handler.constprop.0>
    3b50:	a805      	add	r0, sp, #20
    3b52:	9405      	str	r4, [sp, #20]
    3b54:	f7ff fc64 	bl	3420 <nrf_gpio_pin_port_decode>
    3b58:	9b05      	ldr	r3, [sp, #20]
    3b5a:	3380      	adds	r3, #128	; 0x80
    3b5c:	f850 3023 	ldr.w	r3, [r0, r3, lsl #2]
    3b60:	f3c3 4301 	ubfx	r3, r3, #16, #2
    3b64:	429e      	cmp	r6, r3
    3b66:	d107      	bne.n	3b78 <nrfx_gpiote_0_irq_handler+0x12c>
    3b68:	2100      	movs	r1, #0
    3b6a:	4620      	mov	r0, r4
    3b6c:	f003 f95c 	bl	6e28 <nrf_gpio_cfg_sense_set>
    3b70:	4631      	mov	r1, r6
    3b72:	4620      	mov	r0, r4
    3b74:	f003 f958 	bl	6e28 <nrf_gpio_cfg_sense_set>
    3b78:	a805      	add	r0, sp, #20
    3b7a:	9405      	str	r4, [sp, #20]
    3b7c:	f7ff fc50 	bl	3420 <nrf_gpio_pin_port_decode>
    3b80:	2201      	movs	r2, #1
    3b82:	9b05      	ldr	r3, [sp, #20]
    3b84:	fa02 f303 	lsl.w	r3, r2, r3
    3b88:	6203      	str	r3, [r0, #32]
    3b8a:	e7ac      	b.n	3ae6 <nrfx_gpiote_0_irq_handler+0x9a>
    3b8c:	2a02      	cmp	r2, #2
    3b8e:	d10c      	bne.n	3baa <nrfx_gpiote_0_irq_handler+0x15e>
    3b90:	2103      	movs	r1, #3
    3b92:	4620      	mov	r0, r4
    3b94:	f003 f948 	bl	6e28 <nrf_gpio_cfg_sense_set>
    3b98:	f006 0305 	and.w	r3, r6, #5
    3b9c:	2b01      	cmp	r3, #1
    3b9e:	d1eb      	bne.n	3b78 <nrfx_gpiote_0_irq_handler+0x12c>
    3ba0:	4639      	mov	r1, r7
    3ba2:	4620      	mov	r0, r4
    3ba4:	f7ff fc58 	bl	3458 <call_handler.constprop.0>
    3ba8:	e7e6      	b.n	3b78 <nrfx_gpiote_0_irq_handler+0x12c>
    3baa:	2102      	movs	r1, #2
    3bac:	4620      	mov	r0, r4
    3bae:	9203      	str	r2, [sp, #12]
    3bb0:	f003 f93a 	bl	6e28 <nrf_gpio_cfg_sense_set>
    3bb4:	2e03      	cmp	r6, #3
    3bb6:	d0f3      	beq.n	3ba0 <nrfx_gpiote_0_irq_handler+0x154>
    3bb8:	9a03      	ldr	r2, [sp, #12]
    3bba:	2a03      	cmp	r2, #3
    3bbc:	d1dc      	bne.n	3b78 <nrfx_gpiote_0_irq_handler+0x12c>
    3bbe:	2e02      	cmp	r6, #2
    3bc0:	e7ed      	b.n	3b9e <nrfx_gpiote_0_irq_handler+0x152>
    3bc2:	fa95 f3a5 	rbit	r3, r5
    3bc6:	fab3 f383 	clz	r3, r3
    3bca:	fa04 f203 	lsl.w	r2, r4, r3
    3bce:	009b      	lsls	r3, r3, #2
    3bd0:	f103 43a0 	add.w	r3, r3, #1342177280	; 0x50000000
    3bd4:	f503 4350 	add.w	r3, r3, #53248	; 0xd000
    3bd8:	f8d3 0510 	ldr.w	r0, [r3, #1296]	; 0x510
    3bdc:	f8d3 1510 	ldr.w	r1, [r3, #1296]	; 0x510
    3be0:	f3c0 2005 	ubfx	r0, r0, #8, #6
    3be4:	f3c1 4101 	ubfx	r1, r1, #16, #2
    3be8:	ea25 0502 	bic.w	r5, r5, r2
    3bec:	f7ff fc34 	bl	3458 <call_handler.constprop.0>
    3bf0:	e76e      	b.n	3ad0 <nrfx_gpiote_0_irq_handler+0x84>
    3bf2:	bf00      	nop
    3bf4:	5000d000 	.word	0x5000d000
    3bf8:	2000001c 	.word	0x2000001c
    3bfc:	00007f33 	.word	0x00007f33
    3c00:	00007f33 	.word	0x00007f33

00003c04 <nrf_gpio_cfg.constprop.0>:
    3c04:	b530      	push	{r4, r5, lr}
    3c06:	f000 041f 	and.w	r4, r0, #31
    3c0a:	0940      	lsrs	r0, r0, #5
    3c0c:	d011      	beq.n	3c32 <nrf_gpio_cfg.constprop.0+0x2e>
    3c0e:	2801      	cmp	r0, #1
    3c10:	d111      	bne.n	3c36 <nrf_gpio_cfg.constprop.0+0x32>
    3c12:	480b      	ldr	r0, [pc, #44]	; (3c40 <nrf_gpio_cfg.constprop.0+0x3c>)
    3c14:	eb00 0084 	add.w	r0, r0, r4, lsl #2
    3c18:	f8d0 5200 	ldr.w	r5, [r0, #512]	; 0x200
    3c1c:	4c09      	ldr	r4, [pc, #36]	; (3c44 <nrf_gpio_cfg.constprop.0+0x40>)
    3c1e:	021b      	lsls	r3, r3, #8
    3c20:	ea43 0282 	orr.w	r2, r3, r2, lsl #2
    3c24:	402c      	ands	r4, r5
    3c26:	ea42 0141 	orr.w	r1, r2, r1, lsl #1
    3c2a:	4321      	orrs	r1, r4
    3c2c:	f8c0 1200 	str.w	r1, [r0, #512]	; 0x200
    3c30:	bd30      	pop	{r4, r5, pc}
    3c32:	4805      	ldr	r0, [pc, #20]	; (3c48 <nrf_gpio_cfg.constprop.0+0x44>)
    3c34:	e7ee      	b.n	3c14 <nrf_gpio_cfg.constprop.0+0x10>
    3c36:	2300      	movs	r3, #0
    3c38:	3480      	adds	r4, #128	; 0x80
    3c3a:	f853 3024 	ldr.w	r3, [r3, r4, lsl #2]
    3c3e:	deff      	udf	#255	; 0xff
    3c40:	50842800 	.word	0x50842800
    3c44:	fffcf0f0 	.word	0xfffcf0f0
    3c48:	50842500 	.word	0x50842500

00003c4c <twim_configure>:
    3c4c:	b410      	push	{r4}
    3c4e:	7bcc      	ldrb	r4, [r1, #15]
    3c50:	688a      	ldr	r2, [r1, #8]
    3c52:	6803      	ldr	r3, [r0, #0]
    3c54:	b92c      	cbnz	r4, 3c62 <twim_configure+0x16>
    3c56:	e9d1 4100 	ldrd	r4, r1, [r1]
    3c5a:	f8c3 4508 	str.w	r4, [r3, #1288]	; 0x508
    3c5e:	f8c3 150c 	str.w	r1, [r3, #1292]	; 0x50c
    3c62:	f8c3 2524 	str.w	r2, [r3, #1316]	; 0x524
    3c66:	2228      	movs	r2, #40	; 0x28
    3c68:	7903      	ldrb	r3, [r0, #4]
    3c6a:	4353      	muls	r3, r2
    3c6c:	4a05      	ldr	r2, [pc, #20]	; (3c84 <twim_configure+0x38>)
    3c6e:	58d3      	ldr	r3, [r2, r3]
    3c70:	b12b      	cbz	r3, 3c7e <twim_configure+0x32>
    3c72:	6800      	ldr	r0, [r0, #0]
    3c74:	bc10      	pop	{r4}
    3c76:	f340 3007 	sbfx	r0, r0, #12, #8
    3c7a:	f7fd bc8b 	b.w	1594 <arch_irq_enable>
    3c7e:	bc10      	pop	{r4}
    3c80:	4770      	bx	lr
    3c82:	bf00      	nop
    3c84:	200003e8 	.word	0x200003e8

00003c88 <nrfx_twim_init>:
    3c88:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    3c8c:	4607      	mov	r7, r0
    3c8e:	f890 8004 	ldrb.w	r8, [r0, #4]
    3c92:	2028      	movs	r0, #40	; 0x28
    3c94:	fb00 f008 	mul.w	r0, r0, r8
    3c98:	4e14      	ldr	r6, [pc, #80]	; (3cec <nrfx_twim_init+0x64>)
    3c9a:	460c      	mov	r4, r1
    3c9c:	1835      	adds	r5, r6, r0
    3c9e:	f895 1022 	ldrb.w	r1, [r5, #34]	; 0x22
    3ca2:	b9f1      	cbnz	r1, 3ce2 <nrfx_twim_init+0x5a>
    3ca4:	60a9      	str	r1, [r5, #8]
    3ca6:	5032      	str	r2, [r6, r0]
    3ca8:	606b      	str	r3, [r5, #4]
    3caa:	f885 1025 	strb.w	r1, [r5, #37]	; 0x25
    3cae:	f885 1024 	strb.w	r1, [r5, #36]	; 0x24
    3cb2:	b16c      	cbz	r4, 3cd0 <nrfx_twim_init+0x48>
    3cb4:	7ba3      	ldrb	r3, [r4, #14]
    3cb6:	4620      	mov	r0, r4
    3cb8:	f885 3027 	strb.w	r3, [r5, #39]	; 0x27
    3cbc:	f003 f91c 	bl	6ef8 <pins_configure>
    3cc0:	b188      	cbz	r0, 3ce6 <nrfx_twim_init+0x5e>
    3cc2:	7b63      	ldrb	r3, [r4, #13]
    3cc4:	4621      	mov	r1, r4
    3cc6:	4638      	mov	r0, r7
    3cc8:	f885 3026 	strb.w	r3, [r5, #38]	; 0x26
    3ccc:	f7ff ffbe 	bl	3c4c <twim_configure>
    3cd0:	2328      	movs	r3, #40	; 0x28
    3cd2:	fb03 6608 	mla	r6, r3, r8, r6
    3cd6:	2301      	movs	r3, #1
    3cd8:	4805      	ldr	r0, [pc, #20]	; (3cf0 <nrfx_twim_init+0x68>)
    3cda:	f886 3022 	strb.w	r3, [r6, #34]	; 0x22
    3cde:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    3ce2:	4804      	ldr	r0, [pc, #16]	; (3cf4 <nrfx_twim_init+0x6c>)
    3ce4:	e7fb      	b.n	3cde <nrfx_twim_init+0x56>
    3ce6:	4804      	ldr	r0, [pc, #16]	; (3cf8 <nrfx_twim_init+0x70>)
    3ce8:	e7f9      	b.n	3cde <nrfx_twim_init+0x56>
    3cea:	bf00      	nop
    3cec:	200003e8 	.word	0x200003e8
    3cf0:	0bad0000 	.word	0x0bad0000
    3cf4:	0bad000c 	.word	0x0bad000c
    3cf8:	0bad0004 	.word	0x0bad0004

00003cfc <nrfx_twim_enable>:
    3cfc:	2106      	movs	r1, #6
    3cfe:	6803      	ldr	r3, [r0, #0]
    3d00:	7902      	ldrb	r2, [r0, #4]
    3d02:	f8c3 1500 	str.w	r1, [r3, #1280]	; 0x500
    3d06:	2128      	movs	r1, #40	; 0x28
    3d08:	4b03      	ldr	r3, [pc, #12]	; (3d18 <nrfx_twim_enable+0x1c>)
    3d0a:	fb01 3302 	mla	r3, r1, r2, r3
    3d0e:	2202      	movs	r2, #2
    3d10:	f883 2022 	strb.w	r2, [r3, #34]	; 0x22
    3d14:	4770      	bx	lr
    3d16:	bf00      	nop
    3d18:	200003e8 	.word	0x200003e8

00003d1c <nrfx_twim_disable>:
    3d1c:	2128      	movs	r1, #40	; 0x28
    3d1e:	7902      	ldrb	r2, [r0, #4]
    3d20:	4b0b      	ldr	r3, [pc, #44]	; (3d50 <nrfx_twim_disable+0x34>)
    3d22:	fb01 3302 	mla	r3, r1, r2, r3
    3d26:	2100      	movs	r1, #0
    3d28:	6099      	str	r1, [r3, #8]
    3d2a:	6802      	ldr	r2, [r0, #0]
    3d2c:	4809      	ldr	r0, [pc, #36]	; (3d54 <nrfx_twim_disable+0x38>)
    3d2e:	f8c2 0308 	str.w	r0, [r2, #776]	; 0x308
    3d32:	f8d2 0200 	ldr.w	r0, [r2, #512]	; 0x200
    3d36:	f420 50bc 	bic.w	r0, r0, #6016	; 0x1780
    3d3a:	f8c2 0200 	str.w	r0, [r2, #512]	; 0x200
    3d3e:	f8c2 1500 	str.w	r1, [r2, #1280]	; 0x500
    3d42:	2201      	movs	r2, #1
    3d44:	f883 1024 	strb.w	r1, [r3, #36]	; 0x24
    3d48:	f883 2022 	strb.w	r2, [r3, #34]	; 0x22
    3d4c:	4770      	bx	lr
    3d4e:	bf00      	nop
    3d50:	200003e8 	.word	0x200003e8
    3d54:	019c0202 	.word	0x019c0202

00003d58 <nrfx_twim_xfer>:
    3d58:	e92d 4ff8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
    3d5c:	2328      	movs	r3, #40	; 0x28
    3d5e:	4690      	mov	r8, r2
    3d60:	2200      	movs	r2, #0
    3d62:	f890 9004 	ldrb.w	r9, [r0, #4]
    3d66:	4dae      	ldr	r5, [pc, #696]	; (4020 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x20>)
    3d68:	6804      	ldr	r4, [r0, #0]
    3d6a:	fb03 5309 	mla	r3, r3, r9, r5
    3d6e:	f883 2023 	strb.w	r2, [r3, #35]	; 0x23
    3d72:	684b      	ldr	r3, [r1, #4]
    3d74:	460e      	mov	r6, r1
    3d76:	b133      	cbz	r3, 3d86 <nrfx_twim_xfer+0x2e>
    3d78:	68cb      	ldr	r3, [r1, #12]
    3d7a:	f003 4360 	and.w	r3, r3, #3758096384	; 0xe0000000
    3d7e:	f1b3 5f00 	cmp.w	r3, #536870912	; 0x20000000
    3d82:	f040 8185 	bne.w	4090 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x90>
    3d86:	7833      	ldrb	r3, [r6, #0]
    3d88:	3b02      	subs	r3, #2
    3d8a:	2b01      	cmp	r3, #1
    3d8c:	d806      	bhi.n	3d9c <nrfx_twim_xfer+0x44>
    3d8e:	6933      	ldr	r3, [r6, #16]
    3d90:	f003 4360 	and.w	r3, r3, #3758096384	; 0xe0000000
    3d94:	f1b3 5f00 	cmp.w	r3, #536870912	; 0x20000000
    3d98:	f040 817a 	bne.w	4090 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x90>
    3d9c:	4ba1      	ldr	r3, [pc, #644]	; (4024 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x24>)
    3d9e:	f8c4 3308 	str.w	r3, [r4, #776]	; 0x308
    3da2:	2328      	movs	r3, #40	; 0x28
    3da4:	fb03 5309 	mla	r3, r3, r9, r5
    3da8:	f893 1024 	ldrb.w	r1, [r3, #36]	; 0x24
    3dac:	f001 02ff 	and.w	r2, r1, #255	; 0xff
    3db0:	b139      	cbz	r1, 3dc2 <nrfx_twim_xfer+0x6a>
    3db2:	689b      	ldr	r3, [r3, #8]
    3db4:	f8df b270 	ldr.w	fp, [pc, #624]	; 4028 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x28>
    3db8:	f8c4 3304 	str.w	r3, [r4, #772]	; 0x304
    3dbc:	4658      	mov	r0, fp
    3dbe:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
    3dc2:	f018 0f14 	tst.w	r8, #20
    3dc6:	bf0c      	ite	eq
    3dc8:	2101      	moveq	r1, #1
    3dca:	2100      	movne	r1, #0
    3dcc:	f883 1024 	strb.w	r1, [r3, #36]	; 0x24
    3dd0:	7831      	ldrb	r1, [r6, #0]
    3dd2:	eb09 0789 	add.w	r7, r9, r9, lsl #2
    3dd6:	f883 1020 	strb.w	r1, [r3, #32]
    3dda:	7871      	ldrb	r1, [r6, #1]
    3ddc:	eb05 07c7 	add.w	r7, r5, r7, lsl #3
    3de0:	f883 1021 	strb.w	r1, [r3, #33]	; 0x21
    3de4:	68f1      	ldr	r1, [r6, #12]
    3de6:	60d9      	str	r1, [r3, #12]
    3de8:	6871      	ldr	r1, [r6, #4]
    3dea:	6119      	str	r1, [r3, #16]
    3dec:	6931      	ldr	r1, [r6, #16]
    3dee:	6159      	str	r1, [r3, #20]
    3df0:	68b1      	ldr	r1, [r6, #8]
    3df2:	f8c3 801c 	str.w	r8, [r3, #28]
    3df6:	6199      	str	r1, [r3, #24]
    3df8:	f3c8 1100 	ubfx	r1, r8, #4, #1
    3dfc:	f883 1025 	strb.w	r1, [r3, #37]	; 0x25
    3e00:	7873      	ldrb	r3, [r6, #1]
    3e02:	f8c4 3588 	str.w	r3, [r4, #1416]	; 0x588
    3e06:	f8c4 2160 	str.w	r2, [r4, #352]	; 0x160
    3e0a:	f8d4 3160 	ldr.w	r3, [r4, #352]	; 0x160
    3e0e:	f8c4 2148 	str.w	r2, [r4, #328]	; 0x148
    3e12:	f8d4 3148 	ldr.w	r3, [r4, #328]	; 0x148
    3e16:	f8c4 2124 	str.w	r2, [r4, #292]	; 0x124
    3e1a:	f8d4 3124 	ldr.w	r3, [r4, #292]	; 0x124
    3e1e:	f8c4 2104 	str.w	r2, [r4, #260]	; 0x104
    3e22:	f8d4 3104 	ldr.w	r3, [r4, #260]	; 0x104
    3e26:	f018 0301 	ands.w	r3, r8, #1
    3e2a:	bf18      	it	ne
    3e2c:	2301      	movne	r3, #1
    3e2e:	f8c4 3550 	str.w	r3, [r4, #1360]	; 0x550
    3e32:	f018 0302 	ands.w	r3, r8, #2
    3e36:	bf18      	it	ne
    3e38:	2301      	movne	r3, #1
    3e3a:	f8c4 3540 	str.w	r3, [r4, #1344]	; 0x540
    3e3e:	7833      	ldrb	r3, [r6, #0]
    3e40:	2b03      	cmp	r3, #3
    3e42:	f200 80a4 	bhi.w	3f8e <nrfx_twim_xfer+0x236>
    3e46:	e8df f003 	tbb	[pc, r3]
    3e4a:	9979      	.short	0x9979
    3e4c:	0262      	.short	0x0262
    3e4e:	f44f 7380 	mov.w	r3, #256	; 0x100
    3e52:	f8c4 3200 	str.w	r3, [r4, #512]	; 0x200
    3e56:	e9d7 2303 	ldrd	r2, r3, [r7, #12]
    3e5a:	f8c4 2544 	str.w	r2, [r4, #1348]	; 0x544
    3e5e:	f8c4 3548 	str.w	r3, [r4, #1352]	; 0x548
    3e62:	2301      	movs	r3, #1
    3e64:	60a3      	str	r3, [r4, #8]
    3e66:	f44f 1180 	mov.w	r1, #1048576	; 0x100000
    3e6a:	4620      	mov	r0, r4
    3e6c:	f003 f87f 	bl	6f6e <__nrfy_internal_twim_events_process.constprop.0>
    3e70:	2800      	cmp	r0, #0
    3e72:	d1f8      	bne.n	3e66 <nrfx_twim_xfer+0x10e>
    3e74:	e9d7 2305 	ldrd	r2, r3, [r7, #20]
    3e78:	f8c4 2544 	str.w	r2, [r4, #1348]	; 0x544
    3e7c:	f8c4 3548 	str.w	r3, [r4, #1352]	; 0x548
    3e80:	2328      	movs	r3, #40	; 0x28
    3e82:	f44f 2280 	mov.w	r2, #262144	; 0x40000
    3e86:	fb03 5309 	mla	r3, r3, r9, r5
    3e8a:	609a      	str	r2, [r3, #8]
    3e8c:	f8df b19c 	ldr.w	fp, [pc, #412]	; 402c <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x2c>
    3e90:	2228      	movs	r2, #40	; 0x28
    3e92:	fb02 f209 	mul.w	r2, r2, r9
    3e96:	f018 0a08 	ands.w	sl, r8, #8
    3e9a:	58ab      	ldr	r3, [r5, r2]
    3e9c:	eb05 0002 	add.w	r0, r5, r2
    3ea0:	d113      	bne.n	3eca <nrfx_twim_xfer+0x172>
    3ea2:	7831      	ldrb	r1, [r6, #0]
    3ea4:	2903      	cmp	r1, #3
    3ea6:	d010      	beq.n	3eca <nrfx_twim_xfer+0x172>
    3ea8:	2901      	cmp	r1, #1
    3eaa:	f040 8086 	bne.w	3fba <nrfx_twim_xfer+0x262>
    3eae:	6021      	str	r1, [r4, #0]
    3eb0:	2b00      	cmp	r3, #0
    3eb2:	d06f      	beq.n	3f94 <nrfx_twim_xfer+0x23c>
    3eb4:	2228      	movs	r2, #40	; 0x28
    3eb6:	fb02 f209 	mul.w	r2, r2, r9
    3eba:	6871      	ldr	r1, [r6, #4]
    3ebc:	58aa      	ldr	r2, [r5, r2]
    3ebe:	b921      	cbnz	r1, 3eca <nrfx_twim_xfer+0x172>
    3ec0:	2a00      	cmp	r2, #0
    3ec2:	f000 80bb 	beq.w	403c <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x3c>
    3ec6:	2201      	movs	r2, #1
    3ec8:	6162      	str	r2, [r4, #20]
    3eca:	2228      	movs	r2, #40	; 0x28
    3ecc:	fb02 f209 	mul.w	r2, r2, r9
    3ed0:	18a9      	adds	r1, r5, r2
    3ed2:	58aa      	ldr	r2, [r5, r2]
    3ed4:	2a00      	cmp	r2, #0
    3ed6:	f000 80b1 	beq.w	403c <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x3c>
    3eda:	f018 0f04 	tst.w	r8, #4
    3ede:	bf1c      	itt	ne
    3ee0:	2200      	movne	r2, #0
    3ee2:	608a      	strne	r2, [r1, #8]
    3ee4:	f018 0f40 	tst.w	r8, #64	; 0x40
    3ee8:	d106      	bne.n	3ef8 <nrfx_twim_xfer+0x1a0>
    3eea:	2228      	movs	r2, #40	; 0x28
    3eec:	fb02 5209 	mla	r2, r2, r9, r5
    3ef0:	6891      	ldr	r1, [r2, #8]
    3ef2:	f041 0102 	orr.w	r1, r1, #2
    3ef6:	6091      	str	r1, [r2, #8]
    3ef8:	2228      	movs	r2, #40	; 0x28
    3efa:	fb02 5209 	mla	r2, r2, r9, r5
    3efe:	6891      	ldr	r1, [r2, #8]
    3f00:	f441 7100 	orr.w	r1, r1, #512	; 0x200
    3f04:	6091      	str	r1, [r2, #8]
    3f06:	6892      	ldr	r2, [r2, #8]
    3f08:	f8c4 2304 	str.w	r2, [r4, #772]	; 0x304
    3f0c:	e756      	b.n	3dbc <nrfx_twim_xfer+0x64>
    3f0e:	e9d7 2303 	ldrd	r2, r3, [r7, #12]
    3f12:	f8c4 2544 	str.w	r2, [r4, #1348]	; 0x544
    3f16:	f8c4 3548 	str.w	r3, [r4, #1352]	; 0x548
    3f1a:	e9d7 2305 	ldrd	r2, r3, [r7, #20]
    3f1e:	f8c4 2534 	str.w	r2, [r4, #1332]	; 0x534
    3f22:	f8c4 3538 	str.w	r3, [r4, #1336]	; 0x538
    3f26:	f44f 5384 	mov.w	r3, #4224	; 0x1080
    3f2a:	f8c4 3200 	str.w	r3, [r4, #512]	; 0x200
    3f2e:	2301      	movs	r3, #1
    3f30:	6223      	str	r3, [r4, #32]
    3f32:	2328      	movs	r3, #40	; 0x28
    3f34:	2202      	movs	r2, #2
    3f36:	fb03 5309 	mla	r3, r3, r9, r5
    3f3a:	e7a6      	b.n	3e8a <nrfx_twim_xfer+0x132>
    3f3c:	f018 0f20 	tst.w	r8, #32
    3f40:	e9d7 2303 	ldrd	r2, r3, [r7, #12]
    3f44:	f8c4 2544 	str.w	r2, [r4, #1348]	; 0x544
    3f48:	bf14      	ite	ne
    3f4a:	f44f 7280 	movne.w	r2, #256	; 0x100
    3f4e:	f44f 7200 	moveq.w	r2, #512	; 0x200
    3f52:	f8c4 3548 	str.w	r3, [r4, #1352]	; 0x548
    3f56:	f04f 0328 	mov.w	r3, #40	; 0x28
    3f5a:	bf15      	itete	ne
    3f5c:	f8c4 2200 	strne.w	r2, [r4, #512]	; 0x200
    3f60:	f8c4 2200 	streq.w	r2, [r4, #512]	; 0x200
    3f64:	f44f 2280 	movne.w	r2, #262144	; 0x40000
    3f68:	2202      	moveq	r2, #2
    3f6a:	bf14      	ite	ne
    3f6c:	fb03 5309 	mlane	r3, r3, r9, r5
    3f70:	fb03 5309 	mlaeq	r3, r3, r9, r5
    3f74:	609a      	str	r2, [r3, #8]
    3f76:	2301      	movs	r3, #1
    3f78:	6223      	str	r3, [r4, #32]
    3f7a:	e787      	b.n	3e8c <nrfx_twim_xfer+0x134>
    3f7c:	e9d7 2303 	ldrd	r2, r3, [r7, #12]
    3f80:	f8c4 2534 	str.w	r2, [r4, #1332]	; 0x534
    3f84:	f8c4 3538 	str.w	r3, [r4, #1336]	; 0x538
    3f88:	f44f 5380 	mov.w	r3, #4096	; 0x1000
    3f8c:	e7cd      	b.n	3f2a <nrfx_twim_xfer+0x1d2>
    3f8e:	f8df b0a0 	ldr.w	fp, [pc, #160]	; 4030 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x30>
    3f92:	e77d      	b.n	3e90 <nrfx_twim_xfer+0x138>
    3f94:	6902      	ldr	r2, [r0, #16]
    3f96:	b902      	cbnz	r2, 3f9a <nrfx_twim_xfer+0x242>
    3f98:	6161      	str	r1, [r4, #20]
    3f9a:	4926      	ldr	r1, [pc, #152]	; (4034 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x34>)
    3f9c:	f8df a098 	ldr.w	sl, [pc, #152]	; 4038 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x38>
    3fa0:	4620      	mov	r0, r4
    3fa2:	f002 ffe4 	bl	6f6e <__nrfy_internal_twim_events_process.constprop.0>
    3fa6:	2201      	movs	r2, #1
    3fa8:	f410 7f00 	tst.w	r0, #512	; 0x200
    3fac:	bf18      	it	ne
    3fae:	6162      	strne	r2, [r4, #20]
    3fb0:	ea10 0f0a 	tst.w	r0, sl
    3fb4:	491f      	ldr	r1, [pc, #124]	; (4034 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x34>)
    3fb6:	d0f3      	beq.n	3fa0 <nrfx_twim_xfer+0x248>
    3fb8:	e77c      	b.n	3eb4 <nrfx_twim_xfer+0x15c>
    3fba:	2101      	movs	r1, #1
    3fbc:	60a1      	str	r1, [r4, #8]
    3fbe:	2b00      	cmp	r3, #0
    3fc0:	f47f af78 	bne.w	3eb4 <nrfx_twim_xfer+0x15c>
    3fc4:	6900      	ldr	r0, [r0, #16]
    3fc6:	b318      	cbz	r0, 4010 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x10>
    3fc8:	4b1b      	ldr	r3, [pc, #108]	; (4038 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x38>)
    3fca:	ea1a 0f03 	tst.w	sl, r3
    3fce:	f47f af71 	bne.w	3eb4 <nrfx_twim_xfer+0x15c>
    3fd2:	4620      	mov	r0, r4
    3fd4:	4917      	ldr	r1, [pc, #92]	; (4034 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x34>)
    3fd6:	f002 ffca 	bl	6f6e <__nrfy_internal_twim_events_process.constprop.0>
    3fda:	f410 7f00 	tst.w	r0, #512	; 0x200
    3fde:	4682      	mov	sl, r0
    3fe0:	d0f2      	beq.n	3fc8 <nrfx_twim_xfer+0x270>
    3fe2:	f04f 7180 	mov.w	r1, #16777216	; 0x1000000
    3fe6:	4620      	mov	r0, r4
    3fe8:	f002 ffc1 	bl	6f6e <__nrfy_internal_twim_events_process.constprop.0>
    3fec:	f8d4 1200 	ldr.w	r1, [r4, #512]	; 0x200
    3ff0:	b180      	cbz	r0, 4014 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x14>
    3ff2:	f411 7000 	ands.w	r0, r1, #512	; 0x200
    3ff6:	d103      	bne.n	4000 <CONFIG_NRF_SPU_FLASH_REGION_SIZE>
    3ff8:	2201      	movs	r2, #1
    3ffa:	4682      	mov	sl, r0
    3ffc:	6222      	str	r2, [r4, #32]
    3ffe:	6162      	str	r2, [r4, #20]
    4000:	05cb      	lsls	r3, r1, #23
    4002:	d5e1      	bpl.n	3fc8 <nrfx_twim_xfer+0x270>
    4004:	f44f 2180 	mov.w	r1, #262144	; 0x40000
    4008:	4620      	mov	r0, r4
    400a:	f002 ffb0 	bl	6f6e <__nrfy_internal_twim_events_process.constprop.0>
    400e:	e004      	b.n	401a <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x1a>
    4010:	6161      	str	r1, [r4, #20]
    4012:	e7d9      	b.n	3fc8 <nrfx_twim_xfer+0x270>
    4014:	2201      	movs	r2, #1
    4016:	6222      	str	r2, [r4, #32]
    4018:	6162      	str	r2, [r4, #20]
    401a:	f04f 0a00 	mov.w	sl, #0
    401e:	e7d3      	b.n	3fc8 <nrfx_twim_xfer+0x270>
    4020:	200003e8 	.word	0x200003e8
    4024:	019c0202 	.word	0x019c0202
    4028:	0bad000b 	.word	0x0bad000b
    402c:	0bad0000 	.word	0x0bad0000
    4030:	0bad0004 	.word	0x0bad0004
    4034:	00040202 	.word	0x00040202
    4038:	00040002 	.word	0x00040002
    403c:	2128      	movs	r1, #40	; 0x28
    403e:	fb01 5509 	mla	r5, r1, r9, r5
    4042:	2100      	movs	r1, #0
    4044:	f8d4 24c4 	ldr.w	r2, [r4, #1220]	; 0x4c4
    4048:	f8c4 24c4 	str.w	r2, [r4, #1220]	; 0x4c4
    404c:	f885 1024 	strb.w	r1, [r5, #36]	; 0x24
    4050:	b18a      	cbz	r2, 4076 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x76>
    4052:	4911      	ldr	r1, [pc, #68]	; (4098 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x98>)
    4054:	4b11      	ldr	r3, [pc, #68]	; (409c <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x9c>)
    4056:	f012 0f01 	tst.w	r2, #1
    405a:	bf14      	ite	ne
    405c:	468b      	movne	fp, r1
    405e:	469b      	moveq	fp, r3
    4060:	3101      	adds	r1, #1
    4062:	f012 0f02 	tst.w	r2, #2
    4066:	bf18      	it	ne
    4068:	468b      	movne	fp, r1
    406a:	f012 0f04 	tst.w	r2, #4
    406e:	4a0c      	ldr	r2, [pc, #48]	; (40a0 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0xa0>)
    4070:	bf18      	it	ne
    4072:	4693      	movne	fp, r2
    4074:	e6a2      	b.n	3dbc <nrfx_twim_xfer+0x64>
    4076:	f018 0f40 	tst.w	r8, #64	; 0x40
    407a:	f47f ae9f 	bne.w	3dbc <nrfx_twim_xfer+0x64>
    407e:	4639      	mov	r1, r7
    4080:	4620      	mov	r0, r4
    4082:	f002 ff08 	bl	6e96 <xfer_completeness_check>
    4086:	4a05      	ldr	r2, [pc, #20]	; (409c <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0x9c>)
    4088:	2800      	cmp	r0, #0
    408a:	bf08      	it	eq
    408c:	4693      	moveq	fp, r2
    408e:	e695      	b.n	3dbc <nrfx_twim_xfer+0x64>
    4090:	f8df b010 	ldr.w	fp, [pc, #16]	; 40a4 <CONFIG_NRF_SPU_FLASH_REGION_SIZE+0xa4>
    4094:	e692      	b.n	3dbc <nrfx_twim_xfer+0x64>
    4096:	bf00      	nop
    4098:	0bae0000 	.word	0x0bae0000
    409c:	0bad0001 	.word	0x0bad0001
    40a0:	0bae0002 	.word	0x0bae0002
    40a4:	0bad000a 	.word	0x0bad000a

000040a8 <nrfx_twim_1_irq_handler>:
    40a8:	b570      	push	{r4, r5, r6, lr}
    40aa:	4d5d      	ldr	r5, [pc, #372]	; (4220 <nrfx_twim_1_irq_handler+0x178>)
    40ac:	2102      	movs	r1, #2
    40ae:	b086      	sub	sp, #24
    40b0:	4628      	mov	r0, r5
    40b2:	f002 ff5c 	bl	6f6e <__nrfy_internal_twim_events_process.constprop.0>
    40b6:	f44f 7100 	mov.w	r1, #512	; 0x200
    40ba:	4606      	mov	r6, r0
    40bc:	4628      	mov	r0, r5
    40be:	f002 ff56 	bl	6f6e <__nrfy_internal_twim_events_process.constprop.0>
    40c2:	4c58      	ldr	r4, [pc, #352]	; (4224 <nrfx_twim_1_irq_handler+0x17c>)
    40c4:	b1d8      	cbz	r0, 40fe <nrfx_twim_1_irq_handler+0x56>
    40c6:	b9e6      	cbnz	r6, 4102 <nrfx_twim_1_irq_handler+0x5a>
    40c8:	68a3      	ldr	r3, [r4, #8]
    40ca:	f04f 7180 	mov.w	r1, #16777216	; 0x1000000
    40ce:	f8c5 3308 	str.w	r3, [r5, #776]	; 0x308
    40d2:	2302      	movs	r3, #2
    40d4:	60a3      	str	r3, [r4, #8]
    40d6:	68a3      	ldr	r3, [r4, #8]
    40d8:	4628      	mov	r0, r5
    40da:	f8c5 3304 	str.w	r3, [r5, #772]	; 0x304
    40de:	f002 ff46 	bl	6f6e <__nrfy_internal_twim_events_process.constprop.0>
    40e2:	b118      	cbz	r0, 40ec <nrfx_twim_1_irq_handler+0x44>
    40e4:	f8d5 3200 	ldr.w	r3, [r5, #512]	; 0x200
    40e8:	059b      	lsls	r3, r3, #22
    40ea:	d403      	bmi.n	40f4 <nrfx_twim_1_irq_handler+0x4c>
    40ec:	2201      	movs	r2, #1
    40ee:	4b4c      	ldr	r3, [pc, #304]	; (4220 <nrfx_twim_1_irq_handler+0x178>)
    40f0:	621a      	str	r2, [r3, #32]
    40f2:	615a      	str	r2, [r3, #20]
    40f4:	2301      	movs	r3, #1
    40f6:	f884 3023 	strb.w	r3, [r4, #35]	; 0x23
    40fa:	b006      	add	sp, #24
    40fc:	bd70      	pop	{r4, r5, r6, pc}
    40fe:	2e00      	cmp	r6, #0
    4100:	d058      	beq.n	41b4 <nrfx_twim_1_irq_handler+0x10c>
    4102:	69e5      	ldr	r5, [r4, #28]
    4104:	066e      	lsls	r6, r5, #25
    4106:	d40a      	bmi.n	411e <nrfx_twim_1_irq_handler+0x76>
    4108:	f894 3023 	ldrb.w	r3, [r4, #35]	; 0x23
    410c:	b93b      	cbnz	r3, 411e <nrfx_twim_1_irq_handler+0x76>
    410e:	4945      	ldr	r1, [pc, #276]	; (4224 <nrfx_twim_1_irq_handler+0x17c>)
    4110:	4843      	ldr	r0, [pc, #268]	; (4220 <nrfx_twim_1_irq_handler+0x178>)
    4112:	f002 fec0 	bl	6e96 <xfer_completeness_check>
    4116:	f080 0001 	eor.w	r0, r0, #1
    411a:	f884 0023 	strb.w	r0, [r4, #35]	; 0x23
    411e:	f015 0504 	ands.w	r5, r5, #4
    4122:	d125      	bne.n	4170 <nrfx_twim_1_irq_handler+0xc8>
    4124:	4b3e      	ldr	r3, [pc, #248]	; (4220 <nrfx_twim_1_irq_handler+0x178>)
    4126:	f894 2025 	ldrb.w	r2, [r4, #37]	; 0x25
    412a:	f8c3 5160 	str.w	r5, [r3, #352]	; 0x160
    412e:	f8d3 1160 	ldr.w	r1, [r3, #352]	; 0x160
    4132:	f8c3 515c 	str.w	r5, [r3, #348]	; 0x15c
    4136:	f8d3 115c 	ldr.w	r1, [r3, #348]	; 0x15c
    413a:	b112      	cbz	r2, 4142 <nrfx_twim_1_irq_handler+0x9a>
    413c:	f894 2023 	ldrb.w	r2, [r4, #35]	; 0x23
    4140:	b15a      	cbz	r2, 415a <nrfx_twim_1_irq_handler+0xb2>
    4142:	2200      	movs	r2, #0
    4144:	f8c3 2200 	str.w	r2, [r3, #512]	; 0x200
    4148:	60a2      	str	r2, [r4, #8]
    414a:	4a37      	ldr	r2, [pc, #220]	; (4228 <nrfx_twim_1_irq_handler+0x180>)
    414c:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    4150:	f44f 7200 	mov.w	r2, #512	; 0x200
    4154:	4b35      	ldr	r3, [pc, #212]	; (422c <nrfx_twim_1_irq_handler+0x184>)
    4156:	f8c3 2180 	str.w	r2, [r3, #384]	; 0x180
    415a:	8c23      	ldrh	r3, [r4, #32]
    415c:	f8ad 3004 	strh.w	r3, [sp, #4]
    4160:	68e3      	ldr	r3, [r4, #12]
    4162:	9304      	str	r3, [sp, #16]
    4164:	6923      	ldr	r3, [r4, #16]
    4166:	9302      	str	r3, [sp, #8]
    4168:	6963      	ldr	r3, [r4, #20]
    416a:	9305      	str	r3, [sp, #20]
    416c:	69a3      	ldr	r3, [r4, #24]
    416e:	9303      	str	r3, [sp, #12]
    4170:	4a2b      	ldr	r2, [pc, #172]	; (4220 <nrfx_twim_1_irq_handler+0x178>)
    4172:	f8d2 34c4 	ldr.w	r3, [r2, #1220]	; 0x4c4
    4176:	0798      	lsls	r0, r3, #30
    4178:	f8c2 34c4 	str.w	r3, [r2, #1220]	; 0x4c4
    417c:	d44a      	bmi.n	4214 <nrfx_twim_1_irq_handler+0x16c>
    417e:	0759      	lsls	r1, r3, #29
    4180:	d44a      	bmi.n	4218 <nrfx_twim_1_irq_handler+0x170>
    4182:	07da      	lsls	r2, r3, #31
    4184:	d44a      	bmi.n	421c <nrfx_twim_1_irq_handler+0x174>
    4186:	f894 3023 	ldrb.w	r3, [r4, #35]	; 0x23
    418a:	009b      	lsls	r3, r3, #2
    418c:	b2db      	uxtb	r3, r3
    418e:	f88d 3000 	strb.w	r3, [sp]
    4192:	f894 3025 	ldrb.w	r3, [r4, #37]	; 0x25
    4196:	b90b      	cbnz	r3, 419c <nrfx_twim_1_irq_handler+0xf4>
    4198:	f884 3024 	strb.w	r3, [r4, #36]	; 0x24
    419c:	69e3      	ldr	r3, [r4, #28]
    419e:	075b      	lsls	r3, r3, #29
    41a0:	d503      	bpl.n	41aa <nrfx_twim_1_irq_handler+0x102>
    41a2:	f894 3023 	ldrb.w	r3, [r4, #35]	; 0x23
    41a6:	2b00      	cmp	r3, #0
    41a8:	d0a7      	beq.n	40fa <nrfx_twim_1_irq_handler+0x52>
    41aa:	e9d4 3100 	ldrd	r3, r1, [r4]
    41ae:	4668      	mov	r0, sp
    41b0:	4798      	blx	r3
    41b2:	e7a2      	b.n	40fa <nrfx_twim_1_irq_handler+0x52>
    41b4:	f44f 2180 	mov.w	r1, #262144	; 0x40000
    41b8:	4628      	mov	r0, r5
    41ba:	f002 fed8 	bl	6f6e <__nrfy_internal_twim_events_process.constprop.0>
    41be:	f894 3020 	ldrb.w	r3, [r4, #32]
    41c2:	b9ab      	cbnz	r3, 41f0 <nrfx_twim_1_irq_handler+0x148>
    41c4:	f894 3025 	ldrb.w	r3, [r4, #37]	; 0x25
    41c8:	b953      	cbnz	r3, 41e0 <nrfx_twim_1_irq_handler+0x138>
    41ca:	f44f 7200 	mov.w	r2, #512	; 0x200
    41ce:	f8c5 3200 	str.w	r3, [r5, #512]	; 0x200
    41d2:	60a3      	str	r3, [r4, #8]
    41d4:	4b14      	ldr	r3, [pc, #80]	; (4228 <nrfx_twim_1_irq_handler+0x180>)
    41d6:	f8c5 3308 	str.w	r3, [r5, #776]	; 0x308
    41da:	4b14      	ldr	r3, [pc, #80]	; (422c <nrfx_twim_1_irq_handler+0x184>)
    41dc:	f8c3 2180 	str.w	r2, [r3, #384]	; 0x180
    41e0:	2300      	movs	r3, #0
    41e2:	f88d 3004 	strb.w	r3, [sp, #4]
    41e6:	f894 3021 	ldrb.w	r3, [r4, #33]	; 0x21
    41ea:	f88d 3005 	strb.w	r3, [sp, #5]
    41ee:	e7b7      	b.n	4160 <nrfx_twim_1_irq_handler+0xb8>
    41f0:	f44f 7300 	mov.w	r3, #512	; 0x200
    41f4:	f8c5 3200 	str.w	r3, [r5, #512]	; 0x200
    41f8:	f240 2302 	movw	r3, #514	; 0x202
    41fc:	60a3      	str	r3, [r4, #8]
    41fe:	f103 73ce 	add.w	r3, r3, #27000832	; 0x19c0000
    4202:	f8c5 3308 	str.w	r3, [r5, #776]	; 0x308
    4206:	68a3      	ldr	r3, [r4, #8]
    4208:	f8c5 3304 	str.w	r3, [r5, #772]	; 0x304
    420c:	2301      	movs	r3, #1
    420e:	60ab      	str	r3, [r5, #8]
    4210:	622b      	str	r3, [r5, #32]
    4212:	e772      	b.n	40fa <nrfx_twim_1_irq_handler+0x52>
    4214:	2301      	movs	r3, #1
    4216:	e7ba      	b.n	418e <nrfx_twim_1_irq_handler+0xe6>
    4218:	2302      	movs	r3, #2
    421a:	e7b8      	b.n	418e <nrfx_twim_1_irq_handler+0xe6>
    421c:	2303      	movs	r3, #3
    421e:	e7b6      	b.n	418e <nrfx_twim_1_irq_handler+0xe6>
    4220:	50009000 	.word	0x50009000
    4224:	200003e8 	.word	0x200003e8
    4228:	019c0202 	.word	0x019c0202
    422c:	e000e100 	.word	0xe000e100

00004230 <nrf_gpio_pin_port_decode>:
    4230:	6803      	ldr	r3, [r0, #0]
    4232:	f003 021f 	and.w	r2, r3, #31
    4236:	095b      	lsrs	r3, r3, #5
    4238:	6002      	str	r2, [r0, #0]
    423a:	d004      	beq.n	4246 <nrf_gpio_pin_port_decode+0x16>
    423c:	2b01      	cmp	r3, #1
    423e:	4803      	ldr	r0, [pc, #12]	; (424c <nrf_gpio_pin_port_decode+0x1c>)
    4240:	bf18      	it	ne
    4242:	2000      	movne	r0, #0
    4244:	4770      	bx	lr
    4246:	4802      	ldr	r0, [pc, #8]	; (4250 <nrf_gpio_pin_port_decode+0x20>)
    4248:	4770      	bx	lr
    424a:	bf00      	nop
    424c:	50842800 	.word	0x50842800
    4250:	50842500 	.word	0x50842500

00004254 <nrfx_twi_twim_bus_recover>:
    4254:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    4256:	4606      	mov	r6, r0
    4258:	f002 feb3 	bl	6fc2 <nrf_gpio_pin_set>
    425c:	4608      	mov	r0, r1
    425e:	f002 feb0 	bl	6fc2 <nrf_gpio_pin_set>
    4262:	a801      	add	r0, sp, #4
    4264:	9601      	str	r6, [sp, #4]
    4266:	f7ff ffe3 	bl	4230 <nrf_gpio_pin_port_decode>
    426a:	460c      	mov	r4, r1
    426c:	f240 610d 	movw	r1, #1549	; 0x60d
    4270:	9b01      	ldr	r3, [sp, #4]
    4272:	4d2b      	ldr	r5, [pc, #172]	; (4320 <nrfx_twi_twim_bus_recover+0xcc>)
    4274:	eb00 0083 	add.w	r0, r0, r3, lsl #2
    4278:	f8d0 3200 	ldr.w	r3, [r0, #512]	; 0x200
    427c:	9401      	str	r4, [sp, #4]
    427e:	402b      	ands	r3, r5
    4280:	430b      	orrs	r3, r1
    4282:	f8c0 3200 	str.w	r3, [r0, #512]	; 0x200
    4286:	a801      	add	r0, sp, #4
    4288:	f7ff ffd2 	bl	4230 <nrf_gpio_pin_port_decode>
    428c:	9b01      	ldr	r3, [sp, #4]
    428e:	2701      	movs	r7, #1
    4290:	eb00 0083 	add.w	r0, r0, r3, lsl #2
    4294:	f8d0 3200 	ldr.w	r3, [r0, #512]	; 0x200
    4298:	402b      	ands	r3, r5
    429a:	430b      	orrs	r3, r1
    429c:	f8c0 3200 	str.w	r3, [r0, #512]	; 0x200
    42a0:	2004      	movs	r0, #4
    42a2:	f002 fcb0 	bl	6c06 <nrfx_busy_wait>
    42a6:	2509      	movs	r5, #9
    42a8:	a801      	add	r0, sp, #4
    42aa:	9401      	str	r4, [sp, #4]
    42ac:	f7ff ffc0 	bl	4230 <nrf_gpio_pin_port_decode>
    42b0:	9a01      	ldr	r2, [sp, #4]
    42b2:	6903      	ldr	r3, [r0, #16]
    42b4:	40d3      	lsrs	r3, r2
    42b6:	07db      	lsls	r3, r3, #31
    42b8:	d414      	bmi.n	42e4 <nrfx_twi_twim_bus_recover+0x90>
    42ba:	a801      	add	r0, sp, #4
    42bc:	9601      	str	r6, [sp, #4]
    42be:	f7ff ffb7 	bl	4230 <nrf_gpio_pin_port_decode>
    42c2:	9b01      	ldr	r3, [sp, #4]
    42c4:	3d01      	subs	r5, #1
    42c6:	fa07 f303 	lsl.w	r3, r7, r3
    42ca:	60c3      	str	r3, [r0, #12]
    42cc:	2004      	movs	r0, #4
    42ce:	f002 fc9a 	bl	6c06 <nrfx_busy_wait>
    42d2:	4630      	mov	r0, r6
    42d4:	f002 fe75 	bl	6fc2 <nrf_gpio_pin_set>
    42d8:	2004      	movs	r0, #4
    42da:	f002 fc94 	bl	6c06 <nrfx_busy_wait>
    42de:	f015 05ff 	ands.w	r5, r5, #255	; 0xff
    42e2:	d1e1      	bne.n	42a8 <nrfx_twi_twim_bus_recover+0x54>
    42e4:	a801      	add	r0, sp, #4
    42e6:	9401      	str	r4, [sp, #4]
    42e8:	f7ff ffa2 	bl	4230 <nrf_gpio_pin_port_decode>
    42ec:	2301      	movs	r3, #1
    42ee:	9a01      	ldr	r2, [sp, #4]
    42f0:	4093      	lsls	r3, r2
    42f2:	60c3      	str	r3, [r0, #12]
    42f4:	2004      	movs	r0, #4
    42f6:	f002 fc86 	bl	6c06 <nrfx_busy_wait>
    42fa:	4620      	mov	r0, r4
    42fc:	f002 fe61 	bl	6fc2 <nrf_gpio_pin_set>
    4300:	2004      	movs	r0, #4
    4302:	f002 fc80 	bl	6c06 <nrfx_busy_wait>
    4306:	a801      	add	r0, sp, #4
    4308:	9401      	str	r4, [sp, #4]
    430a:	f7ff ff91 	bl	4230 <nrf_gpio_pin_port_decode>
    430e:	9a01      	ldr	r2, [sp, #4]
    4310:	6903      	ldr	r3, [r0, #16]
    4312:	4804      	ldr	r0, [pc, #16]	; (4324 <nrfx_twi_twim_bus_recover+0xd0>)
    4314:	40d3      	lsrs	r3, r2
    4316:	f003 0301 	and.w	r3, r3, #1
    431a:	1ac0      	subs	r0, r0, r3
    431c:	b003      	add	sp, #12
    431e:	bdf0      	pop	{r4, r5, r6, r7, pc}
    4320:	fffcf0f0 	.word	0xfffcf0f0
    4324:	0bad0001 	.word	0x0bad0001

00004328 <z_fatal_error>:
    4328:	b538      	push	{r3, r4, r5, lr}
    432a:	f3ef 8511 	mrs	r5, BASEPRI
    432e:	2320      	movs	r3, #32
    4330:	f383 8812 	msr	BASEPRI_MAX, r3
    4334:	f3bf 8f6f 	isb	sy
    4338:	4b06      	ldr	r3, [pc, #24]	; (4354 <z_fatal_error+0x2c>)
    433a:	689c      	ldr	r4, [r3, #8]
    433c:	f002 fe65 	bl	700a <k_sys_fatal_error_handler>
    4340:	f385 8811 	msr	BASEPRI, r5
    4344:	f3bf 8f6f 	isb	sy
    4348:	4620      	mov	r0, r4
    434a:	e8bd 4038 	ldmia.w	sp!, {r3, r4, r5, lr}
    434e:	f7fd b8a3 	b.w	1498 <z_impl_k_thread_abort>
    4352:	bf00      	nop
    4354:	20000410 	.word	0x20000410

00004358 <z_sys_init_run_level>:
    4358:	b538      	push	{r3, r4, r5, lr}
    435a:	4b09      	ldr	r3, [pc, #36]	; (4380 <z_sys_init_run_level+0x28>)
    435c:	f853 4020 	ldr.w	r4, [r3, r0, lsl #2]
    4360:	3001      	adds	r0, #1
    4362:	f853 5020 	ldr.w	r5, [r3, r0, lsl #2]
    4366:	42a5      	cmp	r5, r4
    4368:	d800      	bhi.n	436c <z_sys_init_run_level+0x14>
    436a:	bd38      	pop	{r3, r4, r5, pc}
    436c:	6863      	ldr	r3, [r4, #4]
    436e:	b123      	cbz	r3, 437a <z_sys_init_run_level+0x22>
    4370:	4620      	mov	r0, r4
    4372:	f002 fe4d 	bl	7010 <do_device_init>
    4376:	3408      	adds	r4, #8
    4378:	e7f5      	b.n	4366 <z_sys_init_run_level+0xe>
    437a:	6823      	ldr	r3, [r4, #0]
    437c:	4798      	blx	r3
    437e:	e7fa      	b.n	4376 <z_sys_init_run_level+0x1e>
    4380:	00007d34 	.word	0x00007d34

00004384 <bg_thread_main>:
    4384:	2201      	movs	r2, #1
    4386:	b570      	push	{r4, r5, r6, lr}
    4388:	4b2a      	ldr	r3, [pc, #168]	; (4434 <bg_thread_main+0xb0>)
    438a:	2003      	movs	r0, #3
    438c:	b086      	sub	sp, #24
    438e:	701a      	strb	r2, [r3, #0]
    4390:	f7ff ffe2 	bl	4358 <z_sys_init_run_level>
    4394:	f000 fe2c 	bl	4ff0 <boot_banner>
    4398:	f002 fe56 	bl	7048 <z_init_static>
    439c:	2004      	movs	r0, #4
    439e:	f7ff ffdb 	bl	4358 <z_sys_init_run_level>
    43a2:	4c25      	ldr	r4, [pc, #148]	; (4438 <bg_thread_main+0xb4>)
    43a4:	4d25      	ldr	r5, [pc, #148]	; (443c <bg_thread_main+0xb8>)
    43a6:	4626      	mov	r6, r4
    43a8:	42ae      	cmp	r6, r5
    43aa:	f104 0430 	add.w	r4, r4, #48	; 0x30
    43ae:	d310      	bcc.n	43d2 <bg_thread_main+0x4e>
    43b0:	f000 fb40 	bl	4a34 <k_sched_lock>
    43b4:	4c20      	ldr	r4, [pc, #128]	; (4438 <bg_thread_main+0xb4>)
    43b6:	4e22      	ldr	r6, [pc, #136]	; (4440 <bg_thread_main+0xbc>)
    43b8:	42ac      	cmp	r4, r5
    43ba:	d326      	bcc.n	440a <bg_thread_main+0x86>
    43bc:	f000 fb4e 	bl	4a5c <k_sched_unlock>
    43c0:	f7fc fd52 	bl	e68 <main>
    43c4:	4a1f      	ldr	r2, [pc, #124]	; (4444 <bg_thread_main+0xc0>)
    43c6:	7b13      	ldrb	r3, [r2, #12]
    43c8:	f023 0301 	bic.w	r3, r3, #1
    43cc:	7313      	strb	r3, [r2, #12]
    43ce:	b006      	add	sp, #24
    43d0:	bd70      	pop	{r4, r5, r6, pc}
    43d2:	f854 3c0c 	ldr.w	r3, [r4, #-12]
    43d6:	9305      	str	r3, [sp, #20]
    43d8:	f854 3c10 	ldr.w	r3, [r4, #-16]
    43dc:	9304      	str	r3, [sp, #16]
    43de:	f854 3c14 	ldr.w	r3, [r4, #-20]
    43e2:	9303      	str	r3, [sp, #12]
    43e4:	f854 3c18 	ldr.w	r3, [r4, #-24]
    43e8:	9302      	str	r3, [sp, #8]
    43ea:	f854 3c1c 	ldr.w	r3, [r4, #-28]
    43ee:	9301      	str	r3, [sp, #4]
    43f0:	f854 3c20 	ldr.w	r3, [r4, #-32]
    43f4:	9300      	str	r3, [sp, #0]
    43f6:	e954 230a 	ldrd	r2, r3, [r4, #-40]	; 0x28
    43fa:	e954 010c 	ldrd	r0, r1, [r4, #-48]	; 0x30
    43fe:	f000 f92b 	bl	4658 <z_setup_new_thread>
    4402:	f854 3c30 	ldr.w	r3, [r4, #-48]
    4406:	655e      	str	r6, [r3, #84]	; 0x54
    4408:	e7cd      	b.n	43a6 <bg_thread_main+0x22>
    440a:	e9d4 230a 	ldrd	r2, r3, [r4, #40]	; 0x28
    440e:	f1b3 3fff 	cmp.w	r3, #4294967295	; 0xffffffff
    4412:	bf08      	it	eq
    4414:	f1b2 3fff 	cmpeq.w	r2, #4294967295	; 0xffffffff
    4418:	d005      	beq.n	4426 <bg_thread_main+0xa2>
    441a:	ea52 0103 	orrs.w	r1, r2, r3
    441e:	6820      	ldr	r0, [r4, #0]
    4420:	d103      	bne.n	442a <bg_thread_main+0xa6>
    4422:	f002 fe2f 	bl	7084 <z_impl_k_thread_start>
    4426:	3430      	adds	r4, #48	; 0x30
    4428:	e7c6      	b.n	43b8 <bg_thread_main+0x34>
    442a:	4631      	mov	r1, r6
    442c:	3018      	adds	r0, #24
    442e:	f000 fce5 	bl	4dfc <z_add_timeout>
    4432:	e7f8      	b.n	4426 <bg_thread_main+0xa2>
    4434:	20000479 	.word	0x20000479
    4438:	000078dc 	.word	0x000078dc
    443c:	000078dc 	.word	0x000078dc
    4440:	00007191 	.word	0x00007191
    4444:	20000158 	.word	0x20000158

00004448 <z_bss_zero>:
    4448:	b508      	push	{r3, lr}
    444a:	4803      	ldr	r0, [pc, #12]	; (4458 <z_bss_zero+0x10>)
    444c:	4a03      	ldr	r2, [pc, #12]	; (445c <z_bss_zero+0x14>)
    444e:	2100      	movs	r1, #0
    4450:	1a12      	subs	r2, r2, r0
    4452:	f002 fdf5 	bl	7040 <z_early_memset>
    4456:	bd08      	pop	{r3, pc}
    4458:	200000b8 	.word	0x200000b8
    445c:	2000047c 	.word	0x2000047c

00004460 <z_init_cpu>:
    4460:	2300      	movs	r3, #0
    4462:	2201      	movs	r2, #1
    4464:	b570      	push	{r4, r5, r6, lr}
    4466:	b086      	sub	sp, #24
    4468:	e9cd 2304 	strd	r2, r3, [sp, #16]
    446c:	220f      	movs	r2, #15
    446e:	9301      	str	r3, [sp, #4]
    4470:	e9cd 3202 	strd	r3, r2, [sp, #8]
    4474:	2314      	movs	r3, #20
    4476:	f44f 72a0 	mov.w	r2, #320	; 0x140
    447a:	4d0e      	ldr	r5, [pc, #56]	; (44b4 <z_init_cpu+0x54>)
    447c:	4e0e      	ldr	r6, [pc, #56]	; (44b8 <z_init_cpu+0x58>)
    447e:	fb03 5500 	mla	r5, r3, r0, r5
    4482:	490e      	ldr	r1, [pc, #56]	; (44bc <z_init_cpu+0x5c>)
    4484:	eb06 16c0 	add.w	r6, r6, r0, lsl #7
    4488:	4604      	mov	r4, r0
    448a:	fb02 1100 	mla	r1, r2, r0, r1
    448e:	4b0c      	ldr	r3, [pc, #48]	; (44c0 <z_init_cpu+0x60>)
    4490:	4630      	mov	r0, r6
    4492:	9500      	str	r5, [sp, #0]
    4494:	f000 f8e0 	bl	4658 <z_setup_new_thread>
    4498:	7b73      	ldrb	r3, [r6, #13]
    449a:	742c      	strb	r4, [r5, #16]
    449c:	f023 0304 	bic.w	r3, r3, #4
    44a0:	7373      	strb	r3, [r6, #13]
    44a2:	4b08      	ldr	r3, [pc, #32]	; (44c4 <z_init_cpu+0x64>)
    44a4:	3401      	adds	r4, #1
    44a6:	eb03 23c4 	add.w	r3, r3, r4, lsl #11
    44aa:	60ee      	str	r6, [r5, #12]
    44ac:	606b      	str	r3, [r5, #4]
    44ae:	b006      	add	sp, #24
    44b0:	bd70      	pop	{r4, r5, r6, pc}
    44b2:	bf00      	nop
    44b4:	20000410 	.word	0x20000410
    44b8:	200000d8 	.word	0x200000d8
    44bc:	20000c80 	.word	0x20000c80
    44c0:	0000704b 	.word	0x0000704b
    44c4:	20000480 	.word	0x20000480

000044c8 <z_cstart>:
    44c8:	b5bf      	push	{r0, r1, r2, r3, r4, r5, r7, lr}
    44ca:	2000      	movs	r0, #0
    44cc:	f7ff ff44 	bl	4358 <z_sys_init_run_level>
    44d0:	4b2c      	ldr	r3, [pc, #176]	; (4584 <z_cstart+0xbc>)
    44d2:	f503 6200 	add.w	r2, r3, #2048	; 0x800
    44d6:	f382 8808 	msr	MSP, r2
    44da:	f383 880a 	msr	MSPLIM, r3
    44de:	2400      	movs	r4, #0
    44e0:	23e0      	movs	r3, #224	; 0xe0
    44e2:	4d29      	ldr	r5, [pc, #164]	; (4588 <z_cstart+0xc0>)
    44e4:	4e29      	ldr	r6, [pc, #164]	; (458c <z_cstart+0xc4>)
    44e6:	f885 3022 	strb.w	r3, [r5, #34]	; 0x22
    44ea:	77ec      	strb	r4, [r5, #31]
    44ec:	762c      	strb	r4, [r5, #24]
    44ee:	766c      	strb	r4, [r5, #25]
    44f0:	76ac      	strb	r4, [r5, #26]
    44f2:	f885 4020 	strb.w	r4, [r5, #32]
    44f6:	6a6b      	ldr	r3, [r5, #36]	; 0x24
    44f8:	4f25      	ldr	r7, [pc, #148]	; (4590 <z_cstart+0xc8>)
    44fa:	f443 23e0 	orr.w	r3, r3, #458752	; 0x70000
    44fe:	626b      	str	r3, [r5, #36]	; 0x24
    4500:	f885 4023 	strb.w	r4, [r5, #35]	; 0x23
    4504:	f7fc ff96 	bl	1434 <z_arm_fault_init>
    4508:	f7fd f8da 	bl	16c0 <z_arm_cpu_idle_init>
    450c:	f04f 33ff 	mov.w	r3, #4294967295	; 0xffffffff
    4510:	62ab      	str	r3, [r5, #40]	; 0x28
    4512:	62eb      	str	r3, [r5, #44]	; 0x2c
    4514:	f7fd fa60 	bl	19d8 <z_arm_mpu_init>
    4518:	f7fd f8f6 	bl	1708 <z_arm_configure_static_mpu_regions>
    451c:	f240 1201 	movw	r2, #257	; 0x101
    4520:	4b1c      	ldr	r3, [pc, #112]	; (4594 <z_cstart+0xcc>)
    4522:	4d1d      	ldr	r5, [pc, #116]	; (4598 <z_cstart+0xd0>)
    4524:	819a      	strh	r2, [r3, #12]
    4526:	60b3      	str	r3, [r6, #8]
    4528:	e9c3 4418 	strd	r4, r4, [r3, #96]	; 0x60
    452c:	66dc      	str	r4, [r3, #108]	; 0x6c
    452e:	f002 fd58 	bl	6fe2 <z_device_state_init>
    4532:	2001      	movs	r0, #1
    4534:	f7ff ff10 	bl	4358 <z_sys_init_run_level>
    4538:	2002      	movs	r0, #2
    453a:	f7ff ff0d 	bl	4358 <z_sys_init_run_level>
    453e:	f000 fac1 	bl	4ac4 <z_sched_init>
    4542:	4b16      	ldr	r3, [pc, #88]	; (459c <z_cstart+0xd4>)
    4544:	6175      	str	r5, [r6, #20]
    4546:	9305      	str	r3, [sp, #20]
    4548:	2301      	movs	r3, #1
    454a:	4915      	ldr	r1, [pc, #84]	; (45a0 <z_cstart+0xd8>)
    454c:	f44f 6280 	mov.w	r2, #1024	; 0x400
    4550:	e9cd 4303 	strd	r4, r3, [sp, #12]
    4554:	4628      	mov	r0, r5
    4556:	463b      	mov	r3, r7
    4558:	e9cd 4401 	strd	r4, r4, [sp, #4]
    455c:	9400      	str	r4, [sp, #0]
    455e:	f000 f87b 	bl	4658 <z_setup_new_thread>
    4562:	4606      	mov	r6, r0
    4564:	7b6a      	ldrb	r2, [r5, #13]
    4566:	4628      	mov	r0, r5
    4568:	f022 0204 	bic.w	r2, r2, #4
    456c:	736a      	strb	r2, [r5, #13]
    456e:	f002 fdc5 	bl	70fc <z_ready_thread>
    4572:	4620      	mov	r0, r4
    4574:	f7ff ff74 	bl	4460 <z_init_cpu>
    4578:	463a      	mov	r2, r7
    457a:	4631      	mov	r1, r6
    457c:	4628      	mov	r0, r5
    457e:	f7fd f87b 	bl	1678 <arch_switch_to_main_thread>
    4582:	bf00      	nop
    4584:	20000480 	.word	0x20000480
    4588:	e000ed00 	.word	0xe000ed00
    458c:	20000410 	.word	0x20000410
    4590:	00004385 	.word	0x00004385
    4594:	200001d8 	.word	0x200001d8
    4598:	20000158 	.word	0x20000158
    459c:	00007f35 	.word	0x00007f35
    45a0:	20000dc0 	.word	0x20000dc0

000045a4 <z_impl_k_sem_give>:
    45a4:	b570      	push	{r4, r5, r6, lr}
    45a6:	f3ef 8611 	mrs	r6, BASEPRI
    45aa:	2320      	movs	r3, #32
    45ac:	f383 8812 	msr	BASEPRI_MAX, r3
    45b0:	f3bf 8f6f 	isb	sy
    45b4:	6804      	ldr	r4, [r0, #0]
    45b6:	42a0      	cmp	r0, r4
    45b8:	d01a      	beq.n	45f0 <z_impl_k_sem_give+0x4c>
    45ba:	b1cc      	cbz	r4, 45f0 <z_impl_k_sem_give+0x4c>
    45bc:	e9d4 3200 	ldrd	r3, r2, [r4]
    45c0:	2500      	movs	r5, #0
    45c2:	6013      	str	r3, [r2, #0]
    45c4:	605a      	str	r2, [r3, #4]
    45c6:	7b63      	ldrb	r3, [r4, #13]
    45c8:	e9c4 5500 	strd	r5, r5, [r4]
    45cc:	f023 0302 	bic.w	r3, r3, #2
    45d0:	7363      	strb	r3, [r4, #13]
    45d2:	60a5      	str	r5, [r4, #8]
    45d4:	f104 0018 	add.w	r0, r4, #24
    45d8:	f002 fe00 	bl	71dc <z_abort_timeout>
    45dc:	4620      	mov	r0, r4
    45de:	67a5      	str	r5, [r4, #120]	; 0x78
    45e0:	f002 fd8c 	bl	70fc <z_ready_thread>
    45e4:	4631      	mov	r1, r6
    45e6:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    45ea:	4807      	ldr	r0, [pc, #28]	; (4608 <z_impl_k_sem_give+0x64>)
    45ec:	f000 b9de 	b.w	49ac <z_reschedule>
    45f0:	e9d0 3202 	ldrd	r3, r2, [r0, #8]
    45f4:	429a      	cmp	r2, r3
    45f6:	bf18      	it	ne
    45f8:	3301      	addne	r3, #1
    45fa:	6083      	str	r3, [r0, #8]
    45fc:	f386 8811 	msr	BASEPRI, r6
    4600:	f3bf 8f6f 	isb	sy
    4604:	bd70      	pop	{r4, r5, r6, pc}
    4606:	bf00      	nop
    4608:	2000047a 	.word	0x2000047a

0000460c <z_impl_k_sem_take>:
    460c:	b513      	push	{r0, r1, r4, lr}
    460e:	f3ef 8111 	mrs	r1, BASEPRI
    4612:	2420      	movs	r4, #32
    4614:	f384 8812 	msr	BASEPRI_MAX, r4
    4618:	f3bf 8f6f 	isb	sy
    461c:	6884      	ldr	r4, [r0, #8]
    461e:	b144      	cbz	r4, 4632 <z_impl_k_sem_take+0x26>
    4620:	3c01      	subs	r4, #1
    4622:	6084      	str	r4, [r0, #8]
    4624:	f381 8811 	msr	BASEPRI, r1
    4628:	f3bf 8f6f 	isb	sy
    462c:	2000      	movs	r0, #0
    462e:	b002      	add	sp, #8
    4630:	bd10      	pop	{r4, pc}
    4632:	ea52 0403 	orrs.w	r4, r2, r3
    4636:	d106      	bne.n	4646 <z_impl_k_sem_take+0x3a>
    4638:	f381 8811 	msr	BASEPRI, r1
    463c:	f3bf 8f6f 	isb	sy
    4640:	f06f 000f 	mvn.w	r0, #15
    4644:	e7f3      	b.n	462e <z_impl_k_sem_take+0x22>
    4646:	e9cd 2300 	strd	r2, r3, [sp]
    464a:	4602      	mov	r2, r0
    464c:	4801      	ldr	r0, [pc, #4]	; (4654 <z_impl_k_sem_take+0x48>)
    464e:	f000 f981 	bl	4954 <z_pend_curr>
    4652:	e7ec      	b.n	462e <z_impl_k_sem_take+0x22>
    4654:	2000047a 	.word	0x2000047a

00004658 <z_setup_new_thread>:
    4658:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    465c:	4698      	mov	r8, r3
    465e:	b085      	sub	sp, #20
    4660:	f100 0358 	add.w	r3, r0, #88	; 0x58
    4664:	e9c0 3316 	strd	r3, r3, [r0, #88]	; 0x58
    4668:	9b10      	ldr	r3, [sp, #64]	; 0x40
    466a:	2600      	movs	r6, #0
    466c:	7303      	strb	r3, [r0, #12]
    466e:	2304      	movs	r3, #4
    4670:	3207      	adds	r2, #7
    4672:	f022 0507 	bic.w	r5, r2, #7
    4676:	7343      	strb	r3, [r0, #13]
    4678:	9b0f      	ldr	r3, [sp, #60]	; 0x3c
    467a:	eb01 0905 	add.w	r9, r1, r5
    467e:	460f      	mov	r7, r1
    4680:	7383      	strb	r3, [r0, #14]
    4682:	4649      	mov	r1, r9
    4684:	e9c0 6606 	strd	r6, r6, [r0, #24]
    4688:	6086      	str	r6, [r0, #8]
    468a:	73c6      	strb	r6, [r0, #15]
    468c:	4604      	mov	r4, r0
    468e:	f7fc fd6b 	bl	1168 <arch_tls_stack_setup>
    4692:	9b0e      	ldr	r3, [sp, #56]	; 0x38
    4694:	3007      	adds	r0, #7
    4696:	f020 0007 	bic.w	r0, r0, #7
    469a:	66a0      	str	r0, [r4, #104]	; 0x68
    469c:	e9c4 7518 	strd	r7, r5, [r4, #96]	; 0x60
    46a0:	9302      	str	r3, [sp, #8]
    46a2:	9b0d      	ldr	r3, [sp, #52]	; 0x34
    46a4:	eba9 0900 	sub.w	r9, r9, r0
    46a8:	9301      	str	r3, [sp, #4]
    46aa:	9b0c      	ldr	r3, [sp, #48]	; 0x30
    46ac:	464a      	mov	r2, r9
    46ae:	9300      	str	r3, [sp, #0]
    46b0:	4639      	mov	r1, r7
    46b2:	4643      	mov	r3, r8
    46b4:	4620      	mov	r0, r4
    46b6:	f7fc ffc3 	bl	1640 <arch_new_thread>
    46ba:	4b05      	ldr	r3, [pc, #20]	; (46d0 <z_setup_new_thread+0x78>)
    46bc:	6566      	str	r6, [r4, #84]	; 0x54
    46be:	689b      	ldr	r3, [r3, #8]
    46c0:	b103      	cbz	r3, 46c4 <z_setup_new_thread+0x6c>
    46c2:	6edb      	ldr	r3, [r3, #108]	; 0x6c
    46c4:	4648      	mov	r0, r9
    46c6:	66e3      	str	r3, [r4, #108]	; 0x6c
    46c8:	b005      	add	sp, #20
    46ca:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    46ce:	bf00      	nop
    46d0:	20000410 	.word	0x20000410

000046d4 <unready_thread>:
    46d4:	b538      	push	{r3, r4, r5, lr}
    46d6:	f990 200d 	ldrsb.w	r2, [r0, #13]
    46da:	4601      	mov	r1, r0
    46dc:	2a00      	cmp	r2, #0
    46de:	7b43      	ldrb	r3, [r0, #13]
    46e0:	da04      	bge.n	46ec <unready_thread+0x18>
    46e2:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    46e6:	7343      	strb	r3, [r0, #13]
    46e8:	f002 fcce 	bl	7088 <sys_dlist_remove>
    46ec:	4d0d      	ldr	r5, [pc, #52]	; (4724 <unready_thread+0x50>)
    46ee:	462a      	mov	r2, r5
    46f0:	f852 4f18 	ldr.w	r4, [r2, #24]!
    46f4:	68ab      	ldr	r3, [r5, #8]
    46f6:	4294      	cmp	r4, r2
    46f8:	d000      	beq.n	46fc <unready_thread+0x28>
    46fa:	b904      	cbnz	r4, 46fe <unready_thread+0x2a>
    46fc:	68ec      	ldr	r4, [r5, #12]
    46fe:	428b      	cmp	r3, r1
    4700:	d007      	beq.n	4712 <unready_thread+0x3e>
    4702:	7b5a      	ldrb	r2, [r3, #13]
    4704:	06d2      	lsls	r2, r2, #27
    4706:	d104      	bne.n	4712 <unready_thread+0x3e>
    4708:	89da      	ldrh	r2, [r3, #14]
    470a:	2a7f      	cmp	r2, #127	; 0x7f
    470c:	d901      	bls.n	4712 <unready_thread+0x3e>
    470e:	69a2      	ldr	r2, [r4, #24]
    4710:	b12a      	cbz	r2, 471e <unready_thread+0x4a>
    4712:	42a3      	cmp	r3, r4
    4714:	d002      	beq.n	471c <unready_thread+0x48>
    4716:	4620      	mov	r0, r4
    4718:	f000 fab8 	bl	4c8c <z_reset_time_slice>
    471c:	4623      	mov	r3, r4
    471e:	616b      	str	r3, [r5, #20]
    4720:	bd38      	pop	{r3, r4, r5, pc}
    4722:	bf00      	nop
    4724:	20000410 	.word	0x20000410

00004728 <ready_thread>:
    4728:	b570      	push	{r4, r5, r6, lr}
    472a:	f990 300d 	ldrsb.w	r3, [r0, #13]
    472e:	7b42      	ldrb	r2, [r0, #13]
    4730:	2b00      	cmp	r3, #0
    4732:	db36      	blt.n	47a2 <ready_thread+0x7a>
    4734:	06d1      	lsls	r1, r2, #27
    4736:	d134      	bne.n	47a2 <ready_thread+0x7a>
    4738:	6983      	ldr	r3, [r0, #24]
    473a:	2b00      	cmp	r3, #0
    473c:	d131      	bne.n	47a2 <ready_thread+0x7a>
    473e:	4c1c      	ldr	r4, [pc, #112]	; (47b0 <ready_thread+0x88>)
    4740:	f062 027f 	orn	r2, r2, #127	; 0x7f
    4744:	7342      	strb	r2, [r0, #13]
    4746:	4622      	mov	r2, r4
    4748:	f852 1f18 	ldr.w	r1, [r2, #24]!
    474c:	4291      	cmp	r1, r2
    474e:	bf18      	it	ne
    4750:	460b      	movne	r3, r1
    4752:	69e1      	ldr	r1, [r4, #28]
    4754:	b923      	cbnz	r3, 4760 <ready_thread+0x38>
    4756:	e9c0 2100 	strd	r2, r1, [r0]
    475a:	6008      	str	r0, [r1, #0]
    475c:	61e0      	str	r0, [r4, #28]
    475e:	e00c      	b.n	477a <ready_thread+0x52>
    4760:	f990 500e 	ldrsb.w	r5, [r0, #14]
    4764:	f993 600e 	ldrsb.w	r6, [r3, #14]
    4768:	42b5      	cmp	r5, r6
    476a:	d01b      	beq.n	47a4 <ready_thread+0x7c>
    476c:	42ae      	cmp	r6, r5
    476e:	dd19      	ble.n	47a4 <ready_thread+0x7c>
    4770:	6859      	ldr	r1, [r3, #4]
    4772:	e9c0 3100 	strd	r3, r1, [r0]
    4776:	6008      	str	r0, [r1, #0]
    4778:	6058      	str	r0, [r3, #4]
    477a:	69a5      	ldr	r5, [r4, #24]
    477c:	4295      	cmp	r5, r2
    477e:	d000      	beq.n	4782 <ready_thread+0x5a>
    4780:	b905      	cbnz	r5, 4784 <ready_thread+0x5c>
    4782:	68e5      	ldr	r5, [r4, #12]
    4784:	68a3      	ldr	r3, [r4, #8]
    4786:	7b5a      	ldrb	r2, [r3, #13]
    4788:	06d2      	lsls	r2, r2, #27
    478a:	d104      	bne.n	4796 <ready_thread+0x6e>
    478c:	89da      	ldrh	r2, [r3, #14]
    478e:	2a7f      	cmp	r2, #127	; 0x7f
    4790:	d901      	bls.n	4796 <ready_thread+0x6e>
    4792:	69aa      	ldr	r2, [r5, #24]
    4794:	b152      	cbz	r2, 47ac <ready_thread+0x84>
    4796:	42ab      	cmp	r3, r5
    4798:	d002      	beq.n	47a0 <ready_thread+0x78>
    479a:	4628      	mov	r0, r5
    479c:	f000 fa76 	bl	4c8c <z_reset_time_slice>
    47a0:	6165      	str	r5, [r4, #20]
    47a2:	bd70      	pop	{r4, r5, r6, pc}
    47a4:	4299      	cmp	r1, r3
    47a6:	d0d6      	beq.n	4756 <ready_thread+0x2e>
    47a8:	681b      	ldr	r3, [r3, #0]
    47aa:	e7d3      	b.n	4754 <ready_thread+0x2c>
    47ac:	6163      	str	r3, [r4, #20]
    47ae:	e7f8      	b.n	47a2 <ready_thread+0x7a>
    47b0:	20000410 	.word	0x20000410

000047b4 <z_thread_halt>:
    47b4:	2a00      	cmp	r2, #0
    47b6:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    47ba:	bf0c      	ite	eq
    47bc:	f04f 0910 	moveq.w	r9, #16
    47c0:	f04f 0908 	movne.w	r9, #8
    47c4:	7b42      	ldrb	r2, [r0, #13]
    47c6:	4604      	mov	r4, r0
    47c8:	ea19 0f02 	tst.w	r9, r2
    47cc:	460f      	mov	r7, r1
    47ce:	d121      	bne.n	4814 <z_thread_halt+0x60>
    47d0:	ea49 0302 	orr.w	r3, r9, r2
    47d4:	09d2      	lsrs	r2, r2, #7
    47d6:	d12a      	bne.n	482e <z_thread_halt+0x7a>
    47d8:	7343      	strb	r3, [r0, #13]
    47da:	f1b9 0f08 	cmp.w	r9, #8
    47de:	d02c      	beq.n	483a <z_thread_halt+0x86>
    47e0:	f04f 0800 	mov.w	r8, #0
    47e4:	4e34      	ldr	r6, [pc, #208]	; (48b8 <z_thread_halt+0x104>)
    47e6:	4633      	mov	r3, r6
    47e8:	f853 5f18 	ldr.w	r5, [r3, #24]!
    47ec:	429d      	cmp	r5, r3
    47ee:	d000      	beq.n	47f2 <z_thread_halt+0x3e>
    47f0:	b905      	cbnz	r5, 47f4 <z_thread_halt+0x40>
    47f2:	68f5      	ldr	r5, [r6, #12]
    47f4:	68b3      	ldr	r3, [r6, #8]
    47f6:	42ab      	cmp	r3, r5
    47f8:	d002      	beq.n	4800 <z_thread_halt+0x4c>
    47fa:	4628      	mov	r0, r5
    47fc:	f000 fa46 	bl	4c8c <z_reset_time_slice>
    4800:	f1b9 0f10 	cmp.w	r9, #16
    4804:	6175      	str	r5, [r6, #20]
    4806:	d144      	bne.n	4892 <z_thread_halt+0xde>
    4808:	f3bf 8f5f 	dmb	sy
    480c:	7b63      	ldrb	r3, [r4, #13]
    480e:	f023 0360 	bic.w	r3, r3, #96	; 0x60
    4812:	7363      	strb	r3, [r4, #13]
    4814:	4b28      	ldr	r3, [pc, #160]	; (48b8 <z_thread_halt+0x104>)
    4816:	689b      	ldr	r3, [r3, #8]
    4818:	42a3      	cmp	r3, r4
    481a:	d147      	bne.n	48ac <z_thread_halt+0xf8>
    481c:	f3ef 8305 	mrs	r3, IPSR
    4820:	2b00      	cmp	r3, #0
    4822:	d143      	bne.n	48ac <z_thread_halt+0xf8>
    4824:	4638      	mov	r0, r7
    4826:	e8bd 43f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
    482a:	f7fc be4b 	b.w	14c4 <arch_swap>
    482e:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    4832:	7343      	strb	r3, [r0, #13]
    4834:	f002 fc28 	bl	7088 <sys_dlist_remove>
    4838:	e7cf      	b.n	47da <z_thread_halt+0x26>
    483a:	68a3      	ldr	r3, [r4, #8]
    483c:	b113      	cbz	r3, 4844 <z_thread_halt+0x90>
    483e:	4620      	mov	r0, r4
    4840:	f002 fc2a 	bl	7098 <unpend_thread_no_timeout>
    4844:	f104 0018 	add.w	r0, r4, #24
    4848:	f002 fcc8 	bl	71dc <z_abort_timeout>
    484c:	6da5      	ldr	r5, [r4, #88]	; 0x58
    484e:	f104 0658 	add.w	r6, r4, #88	; 0x58
    4852:	42ae      	cmp	r6, r5
    4854:	d011      	beq.n	487a <z_thread_halt+0xc6>
    4856:	f04f 0800 	mov.w	r8, #0
    485a:	b175      	cbz	r5, 487a <z_thread_halt+0xc6>
    485c:	4628      	mov	r0, r5
    485e:	f002 fc1b 	bl	7098 <unpend_thread_no_timeout>
    4862:	f105 0018 	add.w	r0, r5, #24
    4866:	f002 fcb9 	bl	71dc <z_abort_timeout>
    486a:	4628      	mov	r0, r5
    486c:	f8c5 8078 	str.w	r8, [r5, #120]	; 0x78
    4870:	f7ff ff5a 	bl	4728 <ready_thread>
    4874:	6da5      	ldr	r5, [r4, #88]	; 0x58
    4876:	42ae      	cmp	r6, r5
    4878:	d1ef      	bne.n	485a <z_thread_halt+0xa6>
    487a:	4b0f      	ldr	r3, [pc, #60]	; (48b8 <z_thread_halt+0x104>)
    487c:	689b      	ldr	r3, [r3, #8]
    487e:	429c      	cmp	r4, r3
    4880:	d1ae      	bne.n	47e0 <z_thread_halt+0x2c>
    4882:	f3ef 8805 	mrs	r8, IPSR
    4886:	f1b8 0800 	subs.w	r8, r8, #0
    488a:	bf18      	it	ne
    488c:	f04f 0801 	movne.w	r8, #1
    4890:	e7a8      	b.n	47e4 <z_thread_halt+0x30>
    4892:	f1b8 0f00 	cmp.w	r8, #0
    4896:	d0b7      	beq.n	4808 <z_thread_halt+0x54>
    4898:	f240 1201 	movw	r2, #257	; 0x101
    489c:	4b07      	ldr	r3, [pc, #28]	; (48bc <z_thread_halt+0x108>)
    489e:	819a      	strh	r2, [r3, #12]
    48a0:	2200      	movs	r2, #0
    48a2:	60b3      	str	r3, [r6, #8]
    48a4:	e9c3 2218 	strd	r2, r2, [r3, #96]	; 0x60
    48a8:	66da      	str	r2, [r3, #108]	; 0x6c
    48aa:	e7ad      	b.n	4808 <z_thread_halt+0x54>
    48ac:	f387 8811 	msr	BASEPRI, r7
    48b0:	f3bf 8f6f 	isb	sy
    48b4:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
    48b8:	20000410 	.word	0x20000410
    48bc:	200001d8 	.word	0x200001d8

000048c0 <move_thread_to_end_of_prio_q>:
    48c0:	b570      	push	{r4, r5, r6, lr}
    48c2:	f990 200d 	ldrsb.w	r2, [r0, #13]
    48c6:	4601      	mov	r1, r0
    48c8:	2a00      	cmp	r2, #0
    48ca:	7b43      	ldrb	r3, [r0, #13]
    48cc:	da04      	bge.n	48d8 <move_thread_to_end_of_prio_q+0x18>
    48ce:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    48d2:	7343      	strb	r3, [r0, #13]
    48d4:	f002 fbd8 	bl	7088 <sys_dlist_remove>
    48d8:	4c1d      	ldr	r4, [pc, #116]	; (4950 <move_thread_to_end_of_prio_q+0x90>)
    48da:	7b4b      	ldrb	r3, [r1, #13]
    48dc:	4622      	mov	r2, r4
    48de:	f063 037f 	orn	r3, r3, #127	; 0x7f
    48e2:	734b      	strb	r3, [r1, #13]
    48e4:	f852 3f18 	ldr.w	r3, [r2, #24]!
    48e8:	69e0      	ldr	r0, [r4, #28]
    48ea:	4293      	cmp	r3, r2
    48ec:	bf08      	it	eq
    48ee:	2300      	moveq	r3, #0
    48f0:	b923      	cbnz	r3, 48fc <move_thread_to_end_of_prio_q+0x3c>
    48f2:	e9c1 2000 	strd	r2, r0, [r1]
    48f6:	6001      	str	r1, [r0, #0]
    48f8:	61e1      	str	r1, [r4, #28]
    48fa:	e00c      	b.n	4916 <move_thread_to_end_of_prio_q+0x56>
    48fc:	f991 500e 	ldrsb.w	r5, [r1, #14]
    4900:	f993 600e 	ldrsb.w	r6, [r3, #14]
    4904:	42b5      	cmp	r5, r6
    4906:	d01e      	beq.n	4946 <move_thread_to_end_of_prio_q+0x86>
    4908:	42ae      	cmp	r6, r5
    490a:	dd1c      	ble.n	4946 <move_thread_to_end_of_prio_q+0x86>
    490c:	6858      	ldr	r0, [r3, #4]
    490e:	e9c1 3000 	strd	r3, r0, [r1]
    4912:	6001      	str	r1, [r0, #0]
    4914:	6059      	str	r1, [r3, #4]
    4916:	69a5      	ldr	r5, [r4, #24]
    4918:	68a3      	ldr	r3, [r4, #8]
    491a:	4295      	cmp	r5, r2
    491c:	d000      	beq.n	4920 <move_thread_to_end_of_prio_q+0x60>
    491e:	b905      	cbnz	r5, 4922 <move_thread_to_end_of_prio_q+0x62>
    4920:	68e5      	ldr	r5, [r4, #12]
    4922:	428b      	cmp	r3, r1
    4924:	d007      	beq.n	4936 <move_thread_to_end_of_prio_q+0x76>
    4926:	7b5a      	ldrb	r2, [r3, #13]
    4928:	06d2      	lsls	r2, r2, #27
    492a:	d104      	bne.n	4936 <move_thread_to_end_of_prio_q+0x76>
    492c:	89da      	ldrh	r2, [r3, #14]
    492e:	2a7f      	cmp	r2, #127	; 0x7f
    4930:	d901      	bls.n	4936 <move_thread_to_end_of_prio_q+0x76>
    4932:	69aa      	ldr	r2, [r5, #24]
    4934:	b12a      	cbz	r2, 4942 <move_thread_to_end_of_prio_q+0x82>
    4936:	42ab      	cmp	r3, r5
    4938:	d002      	beq.n	4940 <move_thread_to_end_of_prio_q+0x80>
    493a:	4628      	mov	r0, r5
    493c:	f000 f9a6 	bl	4c8c <z_reset_time_slice>
    4940:	462b      	mov	r3, r5
    4942:	6163      	str	r3, [r4, #20]
    4944:	bd70      	pop	{r4, r5, r6, pc}
    4946:	4298      	cmp	r0, r3
    4948:	d0d3      	beq.n	48f2 <move_thread_to_end_of_prio_q+0x32>
    494a:	681b      	ldr	r3, [r3, #0]
    494c:	e7d0      	b.n	48f0 <move_thread_to_end_of_prio_q+0x30>
    494e:	bf00      	nop
    4950:	20000410 	.word	0x20000410

00004954 <z_pend_curr>:
    4954:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    4956:	4b12      	ldr	r3, [pc, #72]	; (49a0 <z_pend_curr+0x4c>)
    4958:	460c      	mov	r4, r1
    495a:	e9dd 7606 	ldrd	r7, r6, [sp, #24]
    495e:	4611      	mov	r1, r2
    4960:	6898      	ldr	r0, [r3, #8]
    4962:	4a10      	ldr	r2, [pc, #64]	; (49a4 <z_pend_curr+0x50>)
    4964:	6010      	str	r0, [r2, #0]
    4966:	f3ef 8211 	mrs	r2, BASEPRI
    496a:	2220      	movs	r2, #32
    496c:	f382 8812 	msr	BASEPRI_MAX, r2
    4970:	f3bf 8f6f 	isb	sy
    4974:	689d      	ldr	r5, [r3, #8]
    4976:	4628      	mov	r0, r5
    4978:	f002 fb98 	bl	70ac <add_to_waitq_locked>
    497c:	f1b6 3fff 	cmp.w	r6, #4294967295	; 0xffffffff
    4980:	bf08      	it	eq
    4982:	f1b7 3fff 	cmpeq.w	r7, #4294967295	; 0xffffffff
    4986:	d006      	beq.n	4996 <z_pend_curr+0x42>
    4988:	463a      	mov	r2, r7
    498a:	4633      	mov	r3, r6
    498c:	4906      	ldr	r1, [pc, #24]	; (49a8 <z_pend_curr+0x54>)
    498e:	f105 0018 	add.w	r0, r5, #24
    4992:	f000 fa33 	bl	4dfc <z_add_timeout>
    4996:	4620      	mov	r0, r4
    4998:	e8bd 40f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, lr}
    499c:	f7fc bd92 	b.w	14c4 <arch_swap>
    49a0:	20000410 	.word	0x20000410
    49a4:	20000430 	.word	0x20000430
    49a8:	00007191 	.word	0x00007191

000049ac <z_reschedule>:
    49ac:	b949      	cbnz	r1, 49c2 <z_reschedule+0x16>
    49ae:	f3ef 8005 	mrs	r0, IPSR
    49b2:	b930      	cbnz	r0, 49c2 <z_reschedule+0x16>
    49b4:	4b05      	ldr	r3, [pc, #20]	; (49cc <z_reschedule+0x20>)
    49b6:	695a      	ldr	r2, [r3, #20]
    49b8:	689b      	ldr	r3, [r3, #8]
    49ba:	429a      	cmp	r2, r3
    49bc:	d001      	beq.n	49c2 <z_reschedule+0x16>
    49be:	f7fc bd81 	b.w	14c4 <arch_swap>
    49c2:	f381 8811 	msr	BASEPRI, r1
    49c6:	f3bf 8f6f 	isb	sy
    49ca:	4770      	bx	lr
    49cc:	20000410 	.word	0x20000410

000049d0 <z_sched_start>:
    49d0:	b510      	push	{r4, lr}
    49d2:	f3ef 8411 	mrs	r4, BASEPRI
    49d6:	2220      	movs	r2, #32
    49d8:	f382 8812 	msr	BASEPRI_MAX, r2
    49dc:	f3bf 8f6f 	isb	sy
    49e0:	7b42      	ldrb	r2, [r0, #13]
    49e2:	0751      	lsls	r1, r2, #29
    49e4:	d404      	bmi.n	49f0 <z_sched_start+0x20>
    49e6:	f384 8811 	msr	BASEPRI, r4
    49ea:	f3bf 8f6f 	isb	sy
    49ee:	bd10      	pop	{r4, pc}
    49f0:	f022 0204 	bic.w	r2, r2, #4
    49f4:	7342      	strb	r2, [r0, #13]
    49f6:	f7ff fe97 	bl	4728 <ready_thread>
    49fa:	4621      	mov	r1, r4
    49fc:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    4a00:	4801      	ldr	r0, [pc, #4]	; (4a08 <z_sched_start+0x38>)
    4a02:	f7ff bfd3 	b.w	49ac <z_reschedule>
    4a06:	bf00      	nop
    4a08:	2000047a 	.word	0x2000047a

00004a0c <z_reschedule_irqlock>:
    4a0c:	4603      	mov	r3, r0
    4a0e:	b948      	cbnz	r0, 4a24 <z_reschedule_irqlock+0x18>
    4a10:	f3ef 8205 	mrs	r2, IPSR
    4a14:	b932      	cbnz	r2, 4a24 <z_reschedule_irqlock+0x18>
    4a16:	4a06      	ldr	r2, [pc, #24]	; (4a30 <z_reschedule_irqlock+0x24>)
    4a18:	6951      	ldr	r1, [r2, #20]
    4a1a:	6892      	ldr	r2, [r2, #8]
    4a1c:	4291      	cmp	r1, r2
    4a1e:	d001      	beq.n	4a24 <z_reschedule_irqlock+0x18>
    4a20:	f7fc bd50 	b.w	14c4 <arch_swap>
    4a24:	f383 8811 	msr	BASEPRI, r3
    4a28:	f3bf 8f6f 	isb	sy
    4a2c:	4770      	bx	lr
    4a2e:	bf00      	nop
    4a30:	20000410 	.word	0x20000410

00004a34 <k_sched_lock>:
    4a34:	f3ef 8111 	mrs	r1, BASEPRI
    4a38:	2320      	movs	r3, #32
    4a3a:	f383 8812 	msr	BASEPRI_MAX, r3
    4a3e:	f3bf 8f6f 	isb	sy
    4a42:	4b05      	ldr	r3, [pc, #20]	; (4a58 <k_sched_lock+0x24>)
    4a44:	689a      	ldr	r2, [r3, #8]
    4a46:	7bd3      	ldrb	r3, [r2, #15]
    4a48:	3b01      	subs	r3, #1
    4a4a:	73d3      	strb	r3, [r2, #15]
    4a4c:	f381 8811 	msr	BASEPRI, r1
    4a50:	f3bf 8f6f 	isb	sy
    4a54:	4770      	bx	lr
    4a56:	bf00      	nop
    4a58:	20000410 	.word	0x20000410

00004a5c <k_sched_unlock>:
    4a5c:	b570      	push	{r4, r5, r6, lr}
    4a5e:	f3ef 8611 	mrs	r6, BASEPRI
    4a62:	2320      	movs	r3, #32
    4a64:	f383 8812 	msr	BASEPRI_MAX, r3
    4a68:	f3bf 8f6f 	isb	sy
    4a6c:	4d14      	ldr	r5, [pc, #80]	; (4ac0 <k_sched_unlock+0x64>)
    4a6e:	68ab      	ldr	r3, [r5, #8]
    4a70:	7bda      	ldrb	r2, [r3, #15]
    4a72:	3201      	adds	r2, #1
    4a74:	73da      	strb	r2, [r3, #15]
    4a76:	462a      	mov	r2, r5
    4a78:	f852 4f18 	ldr.w	r4, [r2, #24]!
    4a7c:	4294      	cmp	r4, r2
    4a7e:	d000      	beq.n	4a82 <k_sched_unlock+0x26>
    4a80:	b904      	cbnz	r4, 4a84 <k_sched_unlock+0x28>
    4a82:	68ec      	ldr	r4, [r5, #12]
    4a84:	7b5a      	ldrb	r2, [r3, #13]
    4a86:	06d2      	lsls	r2, r2, #27
    4a88:	d104      	bne.n	4a94 <k_sched_unlock+0x38>
    4a8a:	89da      	ldrh	r2, [r3, #14]
    4a8c:	2a7f      	cmp	r2, #127	; 0x7f
    4a8e:	d901      	bls.n	4a94 <k_sched_unlock+0x38>
    4a90:	69a2      	ldr	r2, [r4, #24]
    4a92:	b12a      	cbz	r2, 4aa0 <k_sched_unlock+0x44>
    4a94:	42a3      	cmp	r3, r4
    4a96:	d002      	beq.n	4a9e <k_sched_unlock+0x42>
    4a98:	4620      	mov	r0, r4
    4a9a:	f000 f8f7 	bl	4c8c <z_reset_time_slice>
    4a9e:	4623      	mov	r3, r4
    4aa0:	616b      	str	r3, [r5, #20]
    4aa2:	f386 8811 	msr	BASEPRI, r6
    4aa6:	f3bf 8f6f 	isb	sy
    4aaa:	f3ef 8011 	mrs	r0, BASEPRI
    4aae:	2320      	movs	r3, #32
    4ab0:	f383 8812 	msr	BASEPRI_MAX, r3
    4ab4:	f3bf 8f6f 	isb	sy
    4ab8:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    4abc:	f7ff bfa6 	b.w	4a0c <z_reschedule_irqlock>
    4ac0:	20000410 	.word	0x20000410

00004ac4 <z_sched_init>:
    4ac4:	4b02      	ldr	r3, [pc, #8]	; (4ad0 <z_sched_init+0xc>)
    4ac6:	f103 0218 	add.w	r2, r3, #24
    4aca:	e9c3 2206 	strd	r2, r2, [r3, #24]
    4ace:	4770      	bx	lr
    4ad0:	20000410 	.word	0x20000410

00004ad4 <z_impl_k_yield>:
    4ad4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    4ad6:	f3ef 8611 	mrs	r6, BASEPRI
    4ada:	2320      	movs	r3, #32
    4adc:	f383 8812 	msr	BASEPRI_MAX, r3
    4ae0:	f3bf 8f6f 	isb	sy
    4ae4:	4c1d      	ldr	r4, [pc, #116]	; (4b5c <z_impl_k_yield+0x88>)
    4ae6:	4621      	mov	r1, r4
    4ae8:	68a0      	ldr	r0, [r4, #8]
    4aea:	7b43      	ldrb	r3, [r0, #13]
    4aec:	f003 037f 	and.w	r3, r3, #127	; 0x7f
    4af0:	7343      	strb	r3, [r0, #13]
    4af2:	f002 fac9 	bl	7088 <sys_dlist_remove>
    4af6:	68a3      	ldr	r3, [r4, #8]
    4af8:	7b5a      	ldrb	r2, [r3, #13]
    4afa:	f062 027f 	orn	r2, r2, #127	; 0x7f
    4afe:	735a      	strb	r2, [r3, #13]
    4b00:	f851 2f18 	ldr.w	r2, [r1, #24]!
    4b04:	69e0      	ldr	r0, [r4, #28]
    4b06:	428a      	cmp	r2, r1
    4b08:	bf08      	it	eq
    4b0a:	2200      	moveq	r2, #0
    4b0c:	b922      	cbnz	r2, 4b18 <z_impl_k_yield+0x44>
    4b0e:	e9c3 1000 	strd	r1, r0, [r3]
    4b12:	6003      	str	r3, [r0, #0]
    4b14:	61e3      	str	r3, [r4, #28]
    4b16:	e00c      	b.n	4b32 <z_impl_k_yield+0x5e>
    4b18:	f993 500e 	ldrsb.w	r5, [r3, #14]
    4b1c:	f992 700e 	ldrsb.w	r7, [r2, #14]
    4b20:	42bd      	cmp	r5, r7
    4b22:	d017      	beq.n	4b54 <z_impl_k_yield+0x80>
    4b24:	42af      	cmp	r7, r5
    4b26:	dd15      	ble.n	4b54 <z_impl_k_yield+0x80>
    4b28:	6850      	ldr	r0, [r2, #4]
    4b2a:	e9c3 2000 	strd	r2, r0, [r3]
    4b2e:	6003      	str	r3, [r0, #0]
    4b30:	6053      	str	r3, [r2, #4]
    4b32:	69a5      	ldr	r5, [r4, #24]
    4b34:	428d      	cmp	r5, r1
    4b36:	d000      	beq.n	4b3a <z_impl_k_yield+0x66>
    4b38:	b905      	cbnz	r5, 4b3c <z_impl_k_yield+0x68>
    4b3a:	68e5      	ldr	r5, [r4, #12]
    4b3c:	68a3      	ldr	r3, [r4, #8]
    4b3e:	429d      	cmp	r5, r3
    4b40:	d002      	beq.n	4b48 <z_impl_k_yield+0x74>
    4b42:	4628      	mov	r0, r5
    4b44:	f000 f8a2 	bl	4c8c <z_reset_time_slice>
    4b48:	6165      	str	r5, [r4, #20]
    4b4a:	4630      	mov	r0, r6
    4b4c:	e8bd 40f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, lr}
    4b50:	f7fc bcb8 	b.w	14c4 <arch_swap>
    4b54:	4282      	cmp	r2, r0
    4b56:	d0da      	beq.n	4b0e <z_impl_k_yield+0x3a>
    4b58:	6812      	ldr	r2, [r2, #0]
    4b5a:	e7d7      	b.n	4b0c <z_impl_k_yield+0x38>
    4b5c:	20000410 	.word	0x20000410

00004b60 <z_tick_sleep>:
    4b60:	ea50 0301 	orrs.w	r3, r0, r1
    4b64:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    4b68:	4605      	mov	r5, r0
    4b6a:	460e      	mov	r6, r1
    4b6c:	d103      	bne.n	4b76 <z_tick_sleep+0x16>
    4b6e:	f7ff ffb1 	bl	4ad4 <z_impl_k_yield>
    4b72:	2000      	movs	r0, #0
    4b74:	e02b      	b.n	4bce <z_tick_sleep+0x6e>
    4b76:	1c83      	adds	r3, r0, #2
    4b78:	f171 33ff 	sbcs.w	r3, r1, #4294967295	; 0xffffffff
    4b7c:	db29      	blt.n	4bd2 <z_tick_sleep+0x72>
    4b7e:	f002 fb42 	bl	7206 <sys_clock_tick_get_32>
    4b82:	182c      	adds	r4, r5, r0
    4b84:	f3ef 8811 	mrs	r8, BASEPRI
    4b88:	2320      	movs	r3, #32
    4b8a:	f383 8812 	msr	BASEPRI_MAX, r3
    4b8e:	f3bf 8f6f 	isb	sy
    4b92:	4f12      	ldr	r7, [pc, #72]	; (4bdc <z_tick_sleep+0x7c>)
    4b94:	4b12      	ldr	r3, [pc, #72]	; (4be0 <z_tick_sleep+0x80>)
    4b96:	68b8      	ldr	r0, [r7, #8]
    4b98:	6018      	str	r0, [r3, #0]
    4b9a:	f7ff fd9b 	bl	46d4 <unready_thread>
    4b9e:	68b8      	ldr	r0, [r7, #8]
    4ba0:	4910      	ldr	r1, [pc, #64]	; (4be4 <z_tick_sleep+0x84>)
    4ba2:	462a      	mov	r2, r5
    4ba4:	4633      	mov	r3, r6
    4ba6:	3018      	adds	r0, #24
    4ba8:	f000 f928 	bl	4dfc <z_add_timeout>
    4bac:	68ba      	ldr	r2, [r7, #8]
    4bae:	4640      	mov	r0, r8
    4bb0:	7b53      	ldrb	r3, [r2, #13]
    4bb2:	f043 0310 	orr.w	r3, r3, #16
    4bb6:	7353      	strb	r3, [r2, #13]
    4bb8:	f7fc fc84 	bl	14c4 <arch_swap>
    4bbc:	f002 fb23 	bl	7206 <sys_clock_tick_get_32>
    4bc0:	1a20      	subs	r0, r4, r0
    4bc2:	eb63 0303 	sbc.w	r3, r3, r3
    4bc6:	2801      	cmp	r0, #1
    4bc8:	f173 0300 	sbcs.w	r3, r3, #0
    4bcc:	dbd1      	blt.n	4b72 <z_tick_sleep+0x12>
    4bce:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    4bd2:	f06f 0401 	mvn.w	r4, #1
    4bd6:	1a24      	subs	r4, r4, r0
    4bd8:	e7d4      	b.n	4b84 <z_tick_sleep+0x24>
    4bda:	bf00      	nop
    4bdc:	20000410 	.word	0x20000410
    4be0:	20000430 	.word	0x20000430
    4be4:	00007191 	.word	0x00007191

00004be8 <z_impl_k_sleep>:
    4be8:	f1b1 3fff 	cmp.w	r1, #4294967295	; 0xffffffff
    4bec:	bf08      	it	eq
    4bee:	f1b0 3fff 	cmpeq.w	r0, #4294967295	; 0xffffffff
    4bf2:	b508      	push	{r3, lr}
    4bf4:	d106      	bne.n	4c04 <z_impl_k_sleep+0x1c>
    4bf6:	4b0a      	ldr	r3, [pc, #40]	; (4c20 <z_impl_k_sleep+0x38>)
    4bf8:	6898      	ldr	r0, [r3, #8]
    4bfa:	f002 fa8e 	bl	711a <z_impl_k_thread_suspend>
    4bfe:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    4c02:	bd08      	pop	{r3, pc}
    4c04:	f7ff ffac 	bl	4b60 <z_tick_sleep>
    4c08:	f44f 717a 	mov.w	r1, #1000	; 0x3e8
    4c0c:	f647 73ff 	movw	r3, #32767	; 0x7fff
    4c10:	2200      	movs	r2, #0
    4c12:	fbc0 3201 	smlal	r3, r2, r0, r1
    4c16:	0bd8      	lsrs	r0, r3, #15
    4c18:	ea40 4042 	orr.w	r0, r0, r2, lsl #17
    4c1c:	e7f1      	b.n	4c02 <z_impl_k_sleep+0x1a>
    4c1e:	bf00      	nop
    4c20:	20000410 	.word	0x20000410

00004c24 <z_impl_k_sched_current_thread_query>:
    4c24:	4b01      	ldr	r3, [pc, #4]	; (4c2c <z_impl_k_sched_current_thread_query+0x8>)
    4c26:	6898      	ldr	r0, [r3, #8]
    4c28:	4770      	bx	lr
    4c2a:	bf00      	nop
    4c2c:	20000410 	.word	0x20000410

00004c30 <slice_timeout>:
    4c30:	2201      	movs	r2, #1
    4c32:	4b04      	ldr	r3, [pc, #16]	; (4c44 <slice_timeout+0x14>)
    4c34:	1ac0      	subs	r0, r0, r3
    4c36:	4b04      	ldr	r3, [pc, #16]	; (4c48 <slice_timeout+0x18>)
    4c38:	10c0      	asrs	r0, r0, #3
    4c3a:	4358      	muls	r0, r3
    4c3c:	4b03      	ldr	r3, [pc, #12]	; (4c4c <slice_timeout+0x1c>)
    4c3e:	541a      	strb	r2, [r3, r0]
    4c40:	4770      	bx	lr
    4c42:	bf00      	nop
    4c44:	20000258 	.word	0x20000258
    4c48:	aaaaaaab 	.word	0xaaaaaaab
    4c4c:	2000047a 	.word	0x2000047a

00004c50 <thread_is_sliceable>:
    4c50:	89c3      	ldrh	r3, [r0, #14]
    4c52:	2b7f      	cmp	r3, #127	; 0x7f
    4c54:	d812      	bhi.n	4c7c <thread_is_sliceable+0x2c>
    4c56:	4b0a      	ldr	r3, [pc, #40]	; (4c80 <thread_is_sliceable+0x30>)
    4c58:	681b      	ldr	r3, [r3, #0]
    4c5a:	b163      	cbz	r3, 4c76 <thread_is_sliceable+0x26>
    4c5c:	4b09      	ldr	r3, [pc, #36]	; (4c84 <thread_is_sliceable+0x34>)
    4c5e:	f990 200e 	ldrsb.w	r2, [r0, #14]
    4c62:	681b      	ldr	r3, [r3, #0]
    4c64:	429a      	cmp	r2, r3
    4c66:	db09      	blt.n	4c7c <thread_is_sliceable+0x2c>
    4c68:	7b43      	ldrb	r3, [r0, #13]
    4c6a:	06db      	lsls	r3, r3, #27
    4c6c:	d106      	bne.n	4c7c <thread_is_sliceable+0x2c>
    4c6e:	4b06      	ldr	r3, [pc, #24]	; (4c88 <thread_is_sliceable+0x38>)
    4c70:	1ac3      	subs	r3, r0, r3
    4c72:	bf18      	it	ne
    4c74:	2301      	movne	r3, #1
    4c76:	f003 0001 	and.w	r0, r3, #1
    4c7a:	4770      	bx	lr
    4c7c:	2300      	movs	r3, #0
    4c7e:	e7fa      	b.n	4c76 <thread_is_sliceable+0x26>
    4c80:	20000438 	.word	0x20000438
    4c84:	20000434 	.word	0x20000434
    4c88:	200000d8 	.word	0x200000d8

00004c8c <z_reset_time_slice>:
    4c8c:	b570      	push	{r4, r5, r6, lr}
    4c8e:	4b0e      	ldr	r3, [pc, #56]	; (4cc8 <z_reset_time_slice+0x3c>)
    4c90:	4c0e      	ldr	r4, [pc, #56]	; (4ccc <z_reset_time_slice+0x40>)
    4c92:	7c1e      	ldrb	r6, [r3, #16]
    4c94:	4605      	mov	r5, r0
    4c96:	eb06 0346 	add.w	r3, r6, r6, lsl #1
    4c9a:	eb04 04c3 	add.w	r4, r4, r3, lsl #3
    4c9e:	4620      	mov	r0, r4
    4ca0:	f002 fa9c 	bl	71dc <z_abort_timeout>
    4ca4:	2200      	movs	r2, #0
    4ca6:	4b0a      	ldr	r3, [pc, #40]	; (4cd0 <z_reset_time_slice+0x44>)
    4ca8:	4628      	mov	r0, r5
    4caa:	559a      	strb	r2, [r3, r6]
    4cac:	f7ff ffd0 	bl	4c50 <thread_is_sliceable>
    4cb0:	b148      	cbz	r0, 4cc6 <z_reset_time_slice+0x3a>
    4cb2:	4b08      	ldr	r3, [pc, #32]	; (4cd4 <z_reset_time_slice+0x48>)
    4cb4:	4620      	mov	r0, r4
    4cb6:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
    4cba:	681a      	ldr	r2, [r3, #0]
    4cbc:	4906      	ldr	r1, [pc, #24]	; (4cd8 <z_reset_time_slice+0x4c>)
    4cbe:	3a01      	subs	r2, #1
    4cc0:	17d3      	asrs	r3, r2, #31
    4cc2:	f000 b89b 	b.w	4dfc <z_add_timeout>
    4cc6:	bd70      	pop	{r4, r5, r6, pc}
    4cc8:	20000410 	.word	0x20000410
    4ccc:	20000258 	.word	0x20000258
    4cd0:	2000047a 	.word	0x2000047a
    4cd4:	20000438 	.word	0x20000438
    4cd8:	00004c31 	.word	0x00004c31

00004cdc <z_time_slice>:
    4cdc:	b538      	push	{r3, r4, r5, lr}
    4cde:	f3ef 8511 	mrs	r5, BASEPRI
    4ce2:	2320      	movs	r3, #32
    4ce4:	f383 8812 	msr	BASEPRI_MAX, r3
    4ce8:	f3bf 8f6f 	isb	sy
    4cec:	4b10      	ldr	r3, [pc, #64]	; (4d30 <z_time_slice+0x54>)
    4cee:	4a11      	ldr	r2, [pc, #68]	; (4d34 <z_time_slice+0x58>)
    4cf0:	689c      	ldr	r4, [r3, #8]
    4cf2:	6810      	ldr	r0, [r2, #0]
    4cf4:	42a0      	cmp	r0, r4
    4cf6:	d106      	bne.n	4d06 <z_time_slice+0x2a>
    4cf8:	f7ff ffc8 	bl	4c8c <z_reset_time_slice>
    4cfc:	f385 8811 	msr	BASEPRI, r5
    4d00:	f3bf 8f6f 	isb	sy
    4d04:	bd38      	pop	{r3, r4, r5, pc}
    4d06:	2100      	movs	r1, #0
    4d08:	7c1b      	ldrb	r3, [r3, #16]
    4d0a:	6011      	str	r1, [r2, #0]
    4d0c:	4a0a      	ldr	r2, [pc, #40]	; (4d38 <z_time_slice+0x5c>)
    4d0e:	5cd3      	ldrb	r3, [r2, r3]
    4d10:	2b00      	cmp	r3, #0
    4d12:	d0f3      	beq.n	4cfc <z_time_slice+0x20>
    4d14:	4620      	mov	r0, r4
    4d16:	f7ff ff9b 	bl	4c50 <thread_is_sliceable>
    4d1a:	2800      	cmp	r0, #0
    4d1c:	d0ee      	beq.n	4cfc <z_time_slice+0x20>
    4d1e:	7b63      	ldrb	r3, [r4, #13]
    4d20:	06db      	lsls	r3, r3, #27
    4d22:	d102      	bne.n	4d2a <z_time_slice+0x4e>
    4d24:	4620      	mov	r0, r4
    4d26:	f7ff fdcb 	bl	48c0 <move_thread_to_end_of_prio_q>
    4d2a:	4620      	mov	r0, r4
    4d2c:	e7e4      	b.n	4cf8 <z_time_slice+0x1c>
    4d2e:	bf00      	nop
    4d30:	20000410 	.word	0x20000410
    4d34:	20000430 	.word	0x20000430
    4d38:	2000047a 	.word	0x2000047a

00004d3c <z_data_copy>:
    4d3c:	b508      	push	{r3, lr}
    4d3e:	4806      	ldr	r0, [pc, #24]	; (4d58 <z_data_copy+0x1c>)
    4d40:	4a06      	ldr	r2, [pc, #24]	; (4d5c <z_data_copy+0x20>)
    4d42:	4907      	ldr	r1, [pc, #28]	; (4d60 <z_data_copy+0x24>)
    4d44:	1a12      	subs	r2, r2, r0
    4d46:	f002 f97d 	bl	7044 <z_early_memcpy>
    4d4a:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
    4d4e:	4a05      	ldr	r2, [pc, #20]	; (4d64 <z_data_copy+0x28>)
    4d50:	4905      	ldr	r1, [pc, #20]	; (4d68 <z_data_copy+0x2c>)
    4d52:	4806      	ldr	r0, [pc, #24]	; (4d6c <z_data_copy+0x30>)
    4d54:	f002 b976 	b.w	7044 <z_early_memcpy>
    4d58:	20000000 	.word	0x20000000
    4d5c:	200000b4 	.word	0x200000b4
    4d60:	00007f78 	.word	0x00007f78
    4d64:	00000000 	.word	0x00000000
    4d68:	00007f78 	.word	0x00007f78
    4d6c:	20000000 	.word	0x20000000

00004d70 <elapsed>:
    4d70:	4b03      	ldr	r3, [pc, #12]	; (4d80 <elapsed+0x10>)
    4d72:	681b      	ldr	r3, [r3, #0]
    4d74:	b90b      	cbnz	r3, 4d7a <elapsed+0xa>
    4d76:	f7fe b925 	b.w	2fc4 <sys_clock_elapsed>
    4d7a:	2000      	movs	r0, #0
    4d7c:	4770      	bx	lr
    4d7e:	bf00      	nop
    4d80:	2000043c 	.word	0x2000043c

00004d84 <remove_timeout>:
    4d84:	b530      	push	{r4, r5, lr}
    4d86:	b170      	cbz	r0, 4da6 <remove_timeout+0x22>
    4d88:	4b0b      	ldr	r3, [pc, #44]	; (4db8 <remove_timeout+0x34>)
    4d8a:	685b      	ldr	r3, [r3, #4]
    4d8c:	4298      	cmp	r0, r3
    4d8e:	d00a      	beq.n	4da6 <remove_timeout+0x22>
    4d90:	6803      	ldr	r3, [r0, #0]
    4d92:	b143      	cbz	r3, 4da6 <remove_timeout+0x22>
    4d94:	e9d3 2104 	ldrd	r2, r1, [r3, #16]
    4d98:	e9d0 4504 	ldrd	r4, r5, [r0, #16]
    4d9c:	1912      	adds	r2, r2, r4
    4d9e:	eb41 0105 	adc.w	r1, r1, r5
    4da2:	e9c3 2104 	strd	r2, r1, [r3, #16]
    4da6:	e9d0 3200 	ldrd	r3, r2, [r0]
    4daa:	6013      	str	r3, [r2, #0]
    4dac:	605a      	str	r2, [r3, #4]
    4dae:	2300      	movs	r3, #0
    4db0:	e9c0 3300 	strd	r3, r3, [r0]
    4db4:	bd30      	pop	{r4, r5, pc}
    4db6:	bf00      	nop
    4db8:	200000a0 	.word	0x200000a0

00004dbc <next_timeout>:
    4dbc:	b510      	push	{r4, lr}
    4dbe:	4b0e      	ldr	r3, [pc, #56]	; (4df8 <next_timeout+0x3c>)
    4dc0:	681c      	ldr	r4, [r3, #0]
    4dc2:	429c      	cmp	r4, r3
    4dc4:	d104      	bne.n	4dd0 <next_timeout+0x14>
    4dc6:	f7ff ffd3 	bl	4d70 <elapsed>
    4dca:	f06f 4000 	mvn.w	r0, #2147483648	; 0x80000000
    4dce:	bd10      	pop	{r4, pc}
    4dd0:	f7ff ffce 	bl	4d70 <elapsed>
    4dd4:	2c00      	cmp	r4, #0
    4dd6:	d0f8      	beq.n	4dca <next_timeout+0xe>
    4dd8:	e9d4 3204 	ldrd	r3, r2, [r4, #16]
    4ddc:	1a1b      	subs	r3, r3, r0
    4dde:	eb62 72e0 	sbc.w	r2, r2, r0, asr #31
    4de2:	f1b3 4f00 	cmp.w	r3, #2147483648	; 0x80000000
    4de6:	f172 0100 	sbcs.w	r1, r2, #0
    4dea:	daee      	bge.n	4dca <next_timeout+0xe>
    4dec:	2a00      	cmp	r2, #0
    4dee:	bfac      	ite	ge
    4df0:	4618      	movge	r0, r3
    4df2:	2000      	movlt	r0, #0
    4df4:	e7eb      	b.n	4dce <next_timeout+0x12>
    4df6:	bf00      	nop
    4df8:	200000a0 	.word	0x200000a0

00004dfc <z_add_timeout>:
    4dfc:	f1b3 3fff 	cmp.w	r3, #4294967295	; 0xffffffff
    4e00:	bf08      	it	eq
    4e02:	f1b2 3fff 	cmpeq.w	r2, #4294967295	; 0xffffffff
    4e06:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    4e08:	4604      	mov	r4, r0
    4e0a:	461d      	mov	r5, r3
    4e0c:	4616      	mov	r6, r2
    4e0e:	d05e      	beq.n	4ece <z_add_timeout+0xd2>
    4e10:	6081      	str	r1, [r0, #8]
    4e12:	f3ef 8711 	mrs	r7, BASEPRI
    4e16:	2320      	movs	r3, #32
    4e18:	f383 8812 	msr	BASEPRI_MAX, r3
    4e1c:	f3bf 8f6f 	isb	sy
    4e20:	3201      	adds	r2, #1
    4e22:	f175 33ff 	sbcs.w	r3, r5, #4294967295	; 0xffffffff
    4e26:	da24      	bge.n	4e72 <z_add_timeout+0x76>
    4e28:	f06f 0301 	mvn.w	r3, #1
    4e2c:	492d      	ldr	r1, [pc, #180]	; (4ee4 <z_add_timeout+0xe8>)
    4e2e:	e9d1 2000 	ldrd	r2, r0, [r1]
    4e32:	1a9b      	subs	r3, r3, r2
    4e34:	f04f 32ff 	mov.w	r2, #4294967295	; 0xffffffff
    4e38:	eb62 0000 	sbc.w	r0, r2, r0
    4e3c:	1b9e      	subs	r6, r3, r6
    4e3e:	eb60 0005 	sbc.w	r0, r0, r5
    4e42:	2e01      	cmp	r6, #1
    4e44:	f170 0300 	sbcs.w	r3, r0, #0
    4e48:	da01      	bge.n	4e4e <z_add_timeout+0x52>
    4e4a:	2601      	movs	r6, #1
    4e4c:	2000      	movs	r0, #0
    4e4e:	e9c4 6004 	strd	r6, r0, [r4, #16]
    4e52:	4e25      	ldr	r6, [pc, #148]	; (4ee8 <z_add_timeout+0xec>)
    4e54:	f8d6 c000 	ldr.w	ip, [r6]
    4e58:	6875      	ldr	r5, [r6, #4]
    4e5a:	45b4      	cmp	ip, r6
    4e5c:	bf08      	it	eq
    4e5e:	f04f 0c00 	moveq.w	ip, #0
    4e62:	f1bc 0f00 	cmp.w	ip, #0
    4e66:	d10d      	bne.n	4e84 <z_add_timeout+0x88>
    4e68:	e9c4 6500 	strd	r6, r5, [r4]
    4e6c:	602c      	str	r4, [r5, #0]
    4e6e:	6074      	str	r4, [r6, #4]
    4e70:	e01c      	b.n	4eac <z_add_timeout+0xb0>
    4e72:	f7ff ff7d 	bl	4d70 <elapsed>
    4e76:	3601      	adds	r6, #1
    4e78:	f145 0500 	adc.w	r5, r5, #0
    4e7c:	1836      	adds	r6, r6, r0
    4e7e:	eb45 70e0 	adc.w	r0, r5, r0, asr #31
    4e82:	e7e4      	b.n	4e4e <z_add_timeout+0x52>
    4e84:	e9dc 2004 	ldrd	r2, r0, [ip, #16]
    4e88:	e9d4 3104 	ldrd	r3, r1, [r4, #16]
    4e8c:	4293      	cmp	r3, r2
    4e8e:	eb71 0e00 	sbcs.w	lr, r1, r0
    4e92:	da1d      	bge.n	4ed0 <z_add_timeout+0xd4>
    4e94:	1ad2      	subs	r2, r2, r3
    4e96:	f8dc 3004 	ldr.w	r3, [ip, #4]
    4e9a:	eb60 0001 	sbc.w	r0, r0, r1
    4e9e:	e9cc 2004 	strd	r2, r0, [ip, #16]
    4ea2:	e9c4 c300 	strd	ip, r3, [r4]
    4ea6:	601c      	str	r4, [r3, #0]
    4ea8:	f8cc 4004 	str.w	r4, [ip, #4]
    4eac:	6833      	ldr	r3, [r6, #0]
    4eae:	42b3      	cmp	r3, r6
    4eb0:	d009      	beq.n	4ec6 <z_add_timeout+0xca>
    4eb2:	429c      	cmp	r4, r3
    4eb4:	d107      	bne.n	4ec6 <z_add_timeout+0xca>
    4eb6:	4b0d      	ldr	r3, [pc, #52]	; (4eec <z_add_timeout+0xf0>)
    4eb8:	681c      	ldr	r4, [r3, #0]
    4eba:	b924      	cbnz	r4, 4ec6 <z_add_timeout+0xca>
    4ebc:	f7ff ff7e 	bl	4dbc <next_timeout>
    4ec0:	4621      	mov	r1, r4
    4ec2:	f7fe f851 	bl	2f68 <sys_clock_set_timeout>
    4ec6:	f387 8811 	msr	BASEPRI, r7
    4eca:	f3bf 8f6f 	isb	sy
    4ece:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    4ed0:	1a9b      	subs	r3, r3, r2
    4ed2:	eb61 0100 	sbc.w	r1, r1, r0
    4ed6:	45ac      	cmp	ip, r5
    4ed8:	e9c4 3104 	strd	r3, r1, [r4, #16]
    4edc:	d0c4      	beq.n	4e68 <z_add_timeout+0x6c>
    4ede:	f8dc c000 	ldr.w	ip, [ip]
    4ee2:	e7be      	b.n	4e62 <z_add_timeout+0x66>
    4ee4:	20000270 	.word	0x20000270
    4ee8:	200000a0 	.word	0x200000a0
    4eec:	2000043c 	.word	0x2000043c

00004ef0 <sys_clock_announce>:
    4ef0:	e92d 4ff8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
    4ef4:	f3ef 8c11 	mrs	ip, BASEPRI
    4ef8:	2320      	movs	r3, #32
    4efa:	f383 8812 	msr	BASEPRI_MAX, r3
    4efe:	f3bf 8f6f 	isb	sy
    4f02:	f8df a0b0 	ldr.w	sl, [pc, #176]	; 4fb4 <sys_clock_announce+0xc4>
    4f06:	f8df 90b0 	ldr.w	r9, [pc, #176]	; 4fb8 <sys_clock_announce+0xc8>
    4f0a:	2400      	movs	r4, #0
    4f0c:	f8c9 0000 	str.w	r0, [r9]
    4f10:	f8da 0000 	ldr.w	r0, [sl]
    4f14:	2500      	movs	r5, #0
    4f16:	4550      	cmp	r0, sl
    4f18:	bf08      	it	eq
    4f1a:	2000      	moveq	r0, #0
    4f1c:	4f27      	ldr	r7, [pc, #156]	; (4fbc <sys_clock_announce+0xcc>)
    4f1e:	46e0      	mov	r8, ip
    4f20:	e9d7 2100 	ldrd	r2, r1, [r7]
    4f24:	f8d9 3000 	ldr.w	r3, [r9]
    4f28:	b378      	cbz	r0, 4f8a <sys_clock_announce+0x9a>
    4f2a:	e9d0 6c04 	ldrd	r6, ip, [r0, #16]
    4f2e:	ea4f 7ee3 	mov.w	lr, r3, asr #31
    4f32:	42b3      	cmp	r3, r6
    4f34:	eb7e 0b0c 	sbcs.w	fp, lr, ip
    4f38:	da05      	bge.n	4f46 <sys_clock_announce+0x56>
    4f3a:	1af6      	subs	r6, r6, r3
    4f3c:	eb6c 040e 	sbc.w	r4, ip, lr
    4f40:	e9c0 6404 	strd	r6, r4, [r0, #16]
    4f44:	e021      	b.n	4f8a <sys_clock_announce+0x9a>
    4f46:	18b2      	adds	r2, r6, r2
    4f48:	eb41 71e6 	adc.w	r1, r1, r6, asr #31
    4f4c:	e9c0 4504 	strd	r4, r5, [r0, #16]
    4f50:	e9c7 2100 	strd	r2, r1, [r7]
    4f54:	f7ff ff16 	bl	4d84 <remove_timeout>
    4f58:	f388 8811 	msr	BASEPRI, r8
    4f5c:	f3bf 8f6f 	isb	sy
    4f60:	6883      	ldr	r3, [r0, #8]
    4f62:	4798      	blx	r3
    4f64:	f3ef 8811 	mrs	r8, BASEPRI
    4f68:	2320      	movs	r3, #32
    4f6a:	f383 8812 	msr	BASEPRI_MAX, r3
    4f6e:	f3bf 8f6f 	isb	sy
    4f72:	f8d9 3000 	ldr.w	r3, [r9]
    4f76:	f8da 0000 	ldr.w	r0, [sl]
    4f7a:	1b9b      	subs	r3, r3, r6
    4f7c:	4550      	cmp	r0, sl
    4f7e:	46c4      	mov	ip, r8
    4f80:	f8c9 3000 	str.w	r3, [r9]
    4f84:	d1cb      	bne.n	4f1e <sys_clock_announce+0x2e>
    4f86:	e9d7 2100 	ldrd	r2, r1, [r7]
    4f8a:	2400      	movs	r4, #0
    4f8c:	189a      	adds	r2, r3, r2
    4f8e:	eb41 73e3 	adc.w	r3, r1, r3, asr #31
    4f92:	e9c7 2300 	strd	r2, r3, [r7]
    4f96:	f8c9 4000 	str.w	r4, [r9]
    4f9a:	f7ff ff0f 	bl	4dbc <next_timeout>
    4f9e:	4621      	mov	r1, r4
    4fa0:	f7fd ffe2 	bl	2f68 <sys_clock_set_timeout>
    4fa4:	f388 8811 	msr	BASEPRI, r8
    4fa8:	f3bf 8f6f 	isb	sy
    4fac:	e8bd 4ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
    4fb0:	f7ff be94 	b.w	4cdc <z_time_slice>
    4fb4:	200000a0 	.word	0x200000a0
    4fb8:	2000043c 	.word	0x2000043c
    4fbc:	20000270 	.word	0x20000270

00004fc0 <sys_clock_tick_get>:
    4fc0:	b510      	push	{r4, lr}
    4fc2:	f3ef 8411 	mrs	r4, BASEPRI
    4fc6:	2320      	movs	r3, #32
    4fc8:	f383 8812 	msr	BASEPRI_MAX, r3
    4fcc:	f3bf 8f6f 	isb	sy
    4fd0:	f7ff fece 	bl	4d70 <elapsed>
    4fd4:	4603      	mov	r3, r0
    4fd6:	4a05      	ldr	r2, [pc, #20]	; (4fec <sys_clock_tick_get+0x2c>)
    4fd8:	e9d2 0100 	ldrd	r0, r1, [r2]
    4fdc:	1818      	adds	r0, r3, r0
    4fde:	eb41 71e3 	adc.w	r1, r1, r3, asr #31
    4fe2:	f384 8811 	msr	BASEPRI, r4
    4fe6:	f3bf 8f6f 	isb	sy
    4fea:	bd10      	pop	{r4, pc}
    4fec:	20000270 	.word	0x20000270

00004ff0 <boot_banner>:
    4ff0:	4801      	ldr	r0, [pc, #4]	; (4ff8 <boot_banner+0x8>)
    4ff2:	f001 ba17 	b.w	6424 <printk>
    4ff6:	bf00      	nop
    4ff8:	00007f3a 	.word	0x00007f3a

00004ffc <printf>:
    4ffc:	b40f      	push	{r0, r1, r2, r3}
    4ffe:	b507      	push	{r0, r1, r2, lr}
    5000:	aa04      	add	r2, sp, #16
    5002:	4b06      	ldr	r3, [pc, #24]	; (501c <printf+0x20>)
    5004:	f852 1b04 	ldr.w	r1, [r2], #4
    5008:	6818      	ldr	r0, [r3, #0]
    500a:	9201      	str	r2, [sp, #4]
    500c:	f000 f8ce 	bl	51ac <__d_vfprintf>
    5010:	b003      	add	sp, #12
    5012:	f85d eb04 	ldr.w	lr, [sp], #4
    5016:	b004      	add	sp, #16
    5018:	4770      	bx	lr
    501a:	bf00      	nop
    501c:	00007bac 	.word	0x00007bac

00005020 <snprintf>:
    5020:	b40c      	push	{r2, r3}
    5022:	b530      	push	{r4, r5, lr}
    5024:	b089      	sub	sp, #36	; 0x24
    5026:	4605      	mov	r5, r0
    5028:	460c      	mov	r4, r1
    502a:	221c      	movs	r2, #28
    502c:	2100      	movs	r1, #0
    502e:	a801      	add	r0, sp, #4
    5030:	f002 f8fc 	bl	722c <memset>
    5034:	2302      	movs	r3, #2
    5036:	9505      	str	r5, [sp, #20]
    5038:	f88d 3006 	strb.w	r3, [sp, #6]
    503c:	4b0d      	ldr	r3, [pc, #52]	; (5074 <snprintf+0x54>)
    503e:	9302      	str	r3, [sp, #8]
    5040:	4623      	mov	r3, r4
    5042:	b12c      	cbz	r4, 5050 <snprintf+0x30>
    5044:	f1b4 4f00 	cmp.w	r4, #2147483648	; 0x80000000
    5048:	bf28      	it	cs
    504a:	f04f 4300 	movcs.w	r3, #2147483648	; 0x80000000
    504e:	3b01      	subs	r3, #1
    5050:	441d      	add	r5, r3
    5052:	aa0d      	add	r2, sp, #52	; 0x34
    5054:	990c      	ldr	r1, [sp, #48]	; 0x30
    5056:	a801      	add	r0, sp, #4
    5058:	9506      	str	r5, [sp, #24]
    505a:	9200      	str	r2, [sp, #0]
    505c:	f000 f8a6 	bl	51ac <__d_vfprintf>
    5060:	b114      	cbz	r4, 5068 <snprintf+0x48>
    5062:	9b05      	ldr	r3, [sp, #20]
    5064:	2200      	movs	r2, #0
    5066:	701a      	strb	r2, [r3, #0]
    5068:	b009      	add	sp, #36	; 0x24
    506a:	e8bd 4030 	ldmia.w	sp!, {r4, r5, lr}
    506e:	b002      	add	sp, #8
    5070:	4770      	bx	lr
    5072:	bf00      	nop
    5074:	000075b7 	.word	0x000075b7

00005078 <skip_to_arg>:
    5078:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    507c:	2601      	movs	r6, #1
    507e:	4607      	mov	r7, r0
    5080:	42b2      	cmp	r2, r6
    5082:	dc01      	bgt.n	5088 <skip_to_arg+0x10>
    5084:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    5088:	463b      	mov	r3, r7
    508a:	461f      	mov	r7, r3
    508c:	f813 4b01 	ldrb.w	r4, [r3], #1
    5090:	2c00      	cmp	r4, #0
    5092:	d0f7      	beq.n	5084 <skip_to_arg+0xc>
    5094:	2c25      	cmp	r4, #37	; 0x25
    5096:	d1f8      	bne.n	508a <skip_to_arg+0x12>
    5098:	781c      	ldrb	r4, [r3, #0]
    509a:	3702      	adds	r7, #2
    509c:	2c25      	cmp	r4, #37	; 0x25
    509e:	d0f3      	beq.n	5088 <skip_to_arg+0x10>
    50a0:	2300      	movs	r3, #0
    50a2:	f8df 8104 	ldr.w	r8, [pc, #260]	; 51a8 <skip_to_arg+0x130>
    50a6:	469c      	mov	ip, r3
    50a8:	461d      	mov	r5, r3
    50aa:	2d1f      	cmp	r5, #31
    50ac:	d818      	bhi.n	50e0 <skip_to_arg+0x68>
    50ae:	f1a4 0e20 	sub.w	lr, r4, #32
    50b2:	f1be 0f10 	cmp.w	lr, #16
    50b6:	d909      	bls.n	50cc <skip_to_arg+0x54>
    50b8:	f1a4 0e30 	sub.w	lr, r4, #48	; 0x30
    50bc:	f1be 0f09 	cmp.w	lr, #9
    50c0:	d81e      	bhi.n	5100 <skip_to_arg+0x88>
    50c2:	240a      	movs	r4, #10
    50c4:	2520      	movs	r5, #32
    50c6:	fb04 e303 	mla	r3, r4, r3, lr
    50ca:	e004      	b.n	50d6 <skip_to_arg+0x5e>
    50cc:	fa28 fe0e 	lsr.w	lr, r8, lr
    50d0:	f01e 0f01 	tst.w	lr, #1
    50d4:	d006      	beq.n	50e4 <skip_to_arg+0x6c>
    50d6:	f817 4b01 	ldrb.w	r4, [r7], #1
    50da:	2c00      	cmp	r4, #0
    50dc:	d1e5      	bne.n	50aa <skip_to_arg+0x32>
    50de:	e028      	b.n	5132 <skip_to_arg+0xba>
    50e0:	2d7f      	cmp	r5, #127	; 0x7f
    50e2:	d81c      	bhi.n	511e <skip_to_arg+0xa6>
    50e4:	f1a4 0e30 	sub.w	lr, r4, #48	; 0x30
    50e8:	f1be 0f09 	cmp.w	lr, #9
    50ec:	d9e9      	bls.n	50c2 <skip_to_arg+0x4a>
    50ee:	2c24      	cmp	r4, #36	; 0x24
    50f0:	d110      	bne.n	5114 <skip_to_arg+0x9c>
    50f2:	f1bc 0f00 	cmp.w	ip, #0
    50f6:	d046      	beq.n	5186 <skip_to_arg+0x10e>
    50f8:	42b3      	cmp	r3, r6
    50fa:	d046      	beq.n	518a <skip_to_arg+0x112>
    50fc:	2300      	movs	r3, #0
    50fe:	e7ea      	b.n	50d6 <skip_to_arg+0x5e>
    5100:	f024 0e04 	bic.w	lr, r4, #4
    5104:	f1be 0f2a 	cmp.w	lr, #42	; 0x2a
    5108:	d0f8      	beq.n	50fc <skip_to_arg+0x84>
    510a:	2c6c      	cmp	r4, #108	; 0x6c
    510c:	d109      	bne.n	5122 <skip_to_arg+0xaa>
    510e:	f045 0580 	orr.w	r5, r5, #128	; 0x80
    5112:	e7e0      	b.n	50d6 <skip_to_arg+0x5e>
    5114:	f024 0e04 	bic.w	lr, r4, #4
    5118:	f1be 0f2a 	cmp.w	lr, #42	; 0x2a
    511c:	d0ee      	beq.n	50fc <skip_to_arg+0x84>
    511e:	2c6c      	cmp	r4, #108	; 0x6c
    5120:	d022      	beq.n	5168 <skip_to_arg+0xf0>
    5122:	2c6c      	cmp	r4, #108	; 0x6c
    5124:	d81b      	bhi.n	515e <skip_to_arg+0xe6>
    5126:	2c68      	cmp	r4, #104	; 0x68
    5128:	d023      	beq.n	5172 <skip_to_arg+0xfa>
    512a:	2c6a      	cmp	r4, #106	; 0x6a
    512c:	d028      	beq.n	5180 <skip_to_arg+0x108>
    512e:	2c4c      	cmp	r4, #76	; 0x4c
    5130:	d026      	beq.n	5180 <skip_to_arg+0x108>
    5132:	f1bc 0f00 	cmp.w	ip, #0
    5136:	d0a5      	beq.n	5084 <skip_to_arg+0xc>
    5138:	45b4      	cmp	ip, r6
    513a:	d1a1      	bne.n	5080 <skip_to_arg+0x8>
    513c:	f044 0720 	orr.w	r7, r4, #32
    5140:	680b      	ldr	r3, [r1, #0]
    5142:	f1a7 0c65 	sub.w	ip, r7, #101	; 0x65
    5146:	f1bc 0f02 	cmp.w	ip, #2
    514a:	d901      	bls.n	5150 <skip_to_arg+0xd8>
    514c:	2f61      	cmp	r7, #97	; 0x61
    514e:	d11e      	bne.n	518e <skip_to_arg+0x116>
    5150:	3307      	adds	r3, #7
    5152:	f023 0307 	bic.w	r3, r3, #7
    5156:	3308      	adds	r3, #8
    5158:	3601      	adds	r6, #1
    515a:	600b      	str	r3, [r1, #0]
    515c:	e78f      	b.n	507e <skip_to_arg+0x6>
    515e:	2c74      	cmp	r4, #116	; 0x74
    5160:	d0b9      	beq.n	50d6 <skip_to_arg+0x5e>
    5162:	2c7a      	cmp	r4, #122	; 0x7a
    5164:	d0b7      	beq.n	50d6 <skip_to_arg+0x5e>
    5166:	e7e4      	b.n	5132 <skip_to_arg+0xba>
    5168:	062c      	lsls	r4, r5, #24
    516a:	bf48      	it	mi
    516c:	f445 7500 	orrmi.w	r5, r5, #512	; 0x200
    5170:	e7cd      	b.n	510e <skip_to_arg+0x96>
    5172:	05ec      	lsls	r4, r5, #23
    5174:	bf48      	it	mi
    5176:	f445 7500 	orrmi.w	r5, r5, #512	; 0x200
    517a:	f445 7580 	orr.w	r5, r5, #256	; 0x100
    517e:	e7aa      	b.n	50d6 <skip_to_arg+0x5e>
    5180:	f445 7520 	orr.w	r5, r5, #640	; 0x280
    5184:	e7a7      	b.n	50d6 <skip_to_arg+0x5e>
    5186:	469c      	mov	ip, r3
    5188:	e7b8      	b.n	50fc <skip_to_arg+0x84>
    518a:	2463      	movs	r4, #99	; 0x63
    518c:	e7d6      	b.n	513c <skip_to_arg+0xc4>
    518e:	2c69      	cmp	r4, #105	; 0x69
    5190:	d002      	beq.n	5198 <skip_to_arg+0x120>
    5192:	d807      	bhi.n	51a4 <skip_to_arg+0x12c>
    5194:	2c63      	cmp	r4, #99	; 0x63
    5196:	d003      	beq.n	51a0 <skip_to_arg+0x128>
    5198:	062f      	lsls	r7, r5, #24
    519a:	d501      	bpl.n	51a0 <skip_to_arg+0x128>
    519c:	05ac      	lsls	r4, r5, #22
    519e:	d4d7      	bmi.n	5150 <skip_to_arg+0xd8>
    51a0:	3304      	adds	r3, #4
    51a2:	e7d9      	b.n	5158 <skip_to_arg+0xe0>
    51a4:	2c73      	cmp	r4, #115	; 0x73
    51a6:	e7f6      	b.n	5196 <skip_to_arg+0x11e>
    51a8:	00012889 	.word	0x00012889

000051ac <__d_vfprintf>:
    51ac:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    51b0:	6843      	ldr	r3, [r0, #4]
    51b2:	b095      	sub	sp, #84	; 0x54
    51b4:	4680      	mov	r8, r0
    51b6:	9303      	str	r3, [sp, #12]
    51b8:	7883      	ldrb	r3, [r0, #2]
    51ba:	0798      	lsls	r0, r3, #30
    51bc:	e9cd 1208 	strd	r1, r2, [sp, #32]
    51c0:	d516      	bpl.n	51f0 <__d_vfprintf+0x44>
    51c2:	460b      	mov	r3, r1
    51c4:	2500      	movs	r5, #0
    51c6:	920d      	str	r2, [sp, #52]	; 0x34
    51c8:	781f      	ldrb	r7, [r3, #0]
    51ca:	b19f      	cbz	r7, 51f4 <__d_vfprintf+0x48>
    51cc:	2f25      	cmp	r7, #37	; 0x25
    51ce:	d015      	beq.n	51fc <__d_vfprintf+0x50>
    51d0:	3301      	adds	r3, #1
    51d2:	9307      	str	r3, [sp, #28]
    51d4:	4641      	mov	r1, r8
    51d6:	4638      	mov	r0, r7
    51d8:	9b03      	ldr	r3, [sp, #12]
    51da:	3501      	adds	r5, #1
    51dc:	4798      	blx	r3
    51de:	2800      	cmp	r0, #0
    51e0:	f280 842c 	bge.w	5a3c <__d_vfprintf+0x890>
    51e4:	f898 3002 	ldrb.w	r3, [r8, #2]
    51e8:	f043 0304 	orr.w	r3, r3, #4
    51ec:	f888 3002 	strb.w	r3, [r8, #2]
    51f0:	f04f 35ff 	mov.w	r5, #4294967295	; 0xffffffff
    51f4:	4628      	mov	r0, r5
    51f6:	b015      	add	sp, #84	; 0x54
    51f8:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    51fc:	785f      	ldrb	r7, [r3, #1]
    51fe:	1c9a      	adds	r2, r3, #2
    5200:	2f25      	cmp	r7, #37	; 0x25
    5202:	9207      	str	r2, [sp, #28]
    5204:	d0e6      	beq.n	51d4 <__d_vfprintf+0x28>
    5206:	2400      	movs	r4, #0
    5208:	4626      	mov	r6, r4
    520a:	46a2      	mov	sl, r4
    520c:	46a3      	mov	fp, r4
    520e:	f1bb 0f1f 	cmp.w	fp, #31
    5212:	d832      	bhi.n	527a <__d_vfprintf+0xce>
    5214:	f1a7 0320 	sub.w	r3, r7, #32
    5218:	2b10      	cmp	r3, #16
    521a:	d80a      	bhi.n	5232 <__d_vfprintf+0x86>
    521c:	e8df f003 	tbb	[pc, r3]
    5220:	2a090924 	.word	0x2a090924
    5224:	1b090909 	.word	0x1b090909
    5228:	22090909 	.word	0x22090909
    522c:	09092709 	.word	0x09092709
    5230:	19          	.byte	0x19
    5231:	00          	.byte	0x00
    5232:	f1a7 0330 	sub.w	r3, r7, #48	; 0x30
    5236:	2b09      	cmp	r3, #9
    5238:	d92d      	bls.n	5296 <__d_vfprintf+0xea>
    523a:	2f2a      	cmp	r7, #42	; 0x2a
    523c:	d139      	bne.n	52b2 <__d_vfprintf+0x106>
    523e:	b954      	cbnz	r4, 5256 <__d_vfprintf+0xaa>
    5240:	9b0d      	ldr	r3, [sp, #52]	; 0x34
    5242:	f01b 0f40 	tst.w	fp, #64	; 0x40
    5246:	f853 2b04 	ldr.w	r2, [r3], #4
    524a:	930d      	str	r3, [sp, #52]	; 0x34
    524c:	d029      	beq.n	52a2 <__d_vfprintf+0xf6>
    524e:	4616      	mov	r6, r2
    5250:	e001      	b.n	5256 <__d_vfprintf+0xaa>
    5252:	f04b 0b01 	orr.w	fp, fp, #1
    5256:	9b07      	ldr	r3, [sp, #28]
    5258:	f813 7b01 	ldrb.w	r7, [r3], #1
    525c:	9307      	str	r3, [sp, #28]
    525e:	2f00      	cmp	r7, #0
    5260:	d1d5      	bne.n	520e <__d_vfprintf+0x62>
    5262:	e05b      	b.n	531c <__d_vfprintf+0x170>
    5264:	f04b 0b02 	orr.w	fp, fp, #2
    5268:	f04b 0b04 	orr.w	fp, fp, #4
    526c:	e7f3      	b.n	5256 <__d_vfprintf+0xaa>
    526e:	f04b 0b08 	orr.w	fp, fp, #8
    5272:	e7f0      	b.n	5256 <__d_vfprintf+0xaa>
    5274:	f04b 0b10 	orr.w	fp, fp, #16
    5278:	e7ed      	b.n	5256 <__d_vfprintf+0xaa>
    527a:	f1bb 0f7f 	cmp.w	fp, #127	; 0x7f
    527e:	d83f      	bhi.n	5300 <__d_vfprintf+0x154>
    5280:	f1a7 0330 	sub.w	r3, r7, #48	; 0x30
    5284:	2b09      	cmp	r3, #9
    5286:	d8d8      	bhi.n	523a <__d_vfprintf+0x8e>
    5288:	f01b 0f40 	tst.w	fp, #64	; 0x40
    528c:	d003      	beq.n	5296 <__d_vfprintf+0xea>
    528e:	220a      	movs	r2, #10
    5290:	fb02 3606 	mla	r6, r2, r6, r3
    5294:	e7df      	b.n	5256 <__d_vfprintf+0xaa>
    5296:	220a      	movs	r2, #10
    5298:	fb02 3a0a 	mla	sl, r2, sl, r3
    529c:	f04b 0b20 	orr.w	fp, fp, #32
    52a0:	e7d9      	b.n	5256 <__d_vfprintf+0xaa>
    52a2:	f1b2 0a00 	subs.w	sl, r2, #0
    52a6:	daf9      	bge.n	529c <__d_vfprintf+0xf0>
    52a8:	f1ca 0a00 	rsb	sl, sl, #0
    52ac:	f04b 0b28 	orr.w	fp, fp, #40	; 0x28
    52b0:	e7d1      	b.n	5256 <__d_vfprintf+0xaa>
    52b2:	2f2e      	cmp	r7, #46	; 0x2e
    52b4:	d105      	bne.n	52c2 <__d_vfprintf+0x116>
    52b6:	f01b 0f40 	tst.w	fp, #64	; 0x40
    52ba:	d19b      	bne.n	51f4 <__d_vfprintf+0x48>
    52bc:	f04b 0b40 	orr.w	fp, fp, #64	; 0x40
    52c0:	e7c9      	b.n	5256 <__d_vfprintf+0xaa>
    52c2:	2f24      	cmp	r7, #36	; 0x24
    52c4:	d11c      	bne.n	5300 <__d_vfprintf+0x154>
    52c6:	2c00      	cmp	r4, #0
    52c8:	f000 813f 	beq.w	554a <__d_vfprintf+0x39e>
    52cc:	9b09      	ldr	r3, [sp, #36]	; 0x24
    52ce:	f01b 0f40 	tst.w	fp, #64	; 0x40
    52d2:	930d      	str	r3, [sp, #52]	; 0x34
    52d4:	d10a      	bne.n	52ec <__d_vfprintf+0x140>
    52d6:	4652      	mov	r2, sl
    52d8:	a90d      	add	r1, sp, #52	; 0x34
    52da:	9808      	ldr	r0, [sp, #32]
    52dc:	f7ff fecc 	bl	5078 <skip_to_arg>
    52e0:	9b0d      	ldr	r3, [sp, #52]	; 0x34
    52e2:	1d1a      	adds	r2, r3, #4
    52e4:	f8d3 a000 	ldr.w	sl, [r3]
    52e8:	920d      	str	r2, [sp, #52]	; 0x34
    52ea:	e7b4      	b.n	5256 <__d_vfprintf+0xaa>
    52ec:	4632      	mov	r2, r6
    52ee:	a90d      	add	r1, sp, #52	; 0x34
    52f0:	9808      	ldr	r0, [sp, #32]
    52f2:	f7ff fec1 	bl	5078 <skip_to_arg>
    52f6:	9b0d      	ldr	r3, [sp, #52]	; 0x34
    52f8:	1d1a      	adds	r2, r3, #4
    52fa:	681e      	ldr	r6, [r3, #0]
    52fc:	920d      	str	r2, [sp, #52]	; 0x34
    52fe:	e7aa      	b.n	5256 <__d_vfprintf+0xaa>
    5300:	2f6c      	cmp	r7, #108	; 0x6c
    5302:	f000 810f 	beq.w	5524 <__d_vfprintf+0x378>
    5306:	f200 8106 	bhi.w	5516 <__d_vfprintf+0x36a>
    530a:	2f68      	cmp	r7, #104	; 0x68
    530c:	f000 8112 	beq.w	5534 <__d_vfprintf+0x388>
    5310:	2f6a      	cmp	r7, #106	; 0x6a
    5312:	f000 8117 	beq.w	5544 <__d_vfprintf+0x398>
    5316:	2f4c      	cmp	r7, #76	; 0x4c
    5318:	f000 8114 	beq.w	5544 <__d_vfprintf+0x398>
    531c:	b134      	cbz	r4, 532c <__d_vfprintf+0x180>
    531e:	9b09      	ldr	r3, [sp, #36]	; 0x24
    5320:	4622      	mov	r2, r4
    5322:	a90d      	add	r1, sp, #52	; 0x34
    5324:	9808      	ldr	r0, [sp, #32]
    5326:	930d      	str	r3, [sp, #52]	; 0x34
    5328:	f7ff fea6 	bl	5078 <skip_to_arg>
    532c:	2e00      	cmp	r6, #0
    532e:	f047 0920 	orr.w	r9, r7, #32
    5332:	bfb8      	it	lt
    5334:	f02b 0b40 	biclt.w	fp, fp, #64	; 0x40
    5338:	f1a9 0365 	sub.w	r3, r9, #101	; 0x65
    533c:	bfbc      	itt	lt
    533e:	2600      	movlt	r6, #0
    5340:	fa1f fb8b 	uxthlt.w	fp, fp
    5344:	2b02      	cmp	r3, #2
    5346:	f240 8105 	bls.w	5554 <__d_vfprintf+0x3a8>
    534a:	f1b9 0f61 	cmp.w	r9, #97	; 0x61
    534e:	f040 825b 	bne.w	5808 <__d_vfprintf+0x65c>
    5352:	43ff      	mvns	r7, r7
    5354:	f01b 0f40 	tst.w	fp, #64	; 0x40
    5358:	f44b 54c0 	orr.w	r4, fp, #6144	; 0x1800
    535c:	f007 0320 	and.w	r3, r7, #32
    5360:	bf08      	it	eq
    5362:	f04f 36ff 	moveq.w	r6, #4294967295	; 0xffffffff
    5366:	9306      	str	r3, [sp, #24]
    5368:	9b0d      	ldr	r3, [sp, #52]	; 0x34
    536a:	3307      	adds	r3, #7
    536c:	f023 0307 	bic.w	r3, r3, #7
    5370:	f103 0208 	add.w	r2, r3, #8
    5374:	e9d3 0100 	ldrd	r0, r1, [r3]
    5378:	9b06      	ldr	r3, [sp, #24]
    537a:	920d      	str	r2, [sp, #52]	; 0x34
    537c:	aa0e      	add	r2, sp, #56	; 0x38
    537e:	9300      	str	r3, [sp, #0]
    5380:	4633      	mov	r3, r6
    5382:	f002 f882 	bl	748a <__dtox_engine>
    5386:	3001      	adds	r0, #1
    5388:	b2c3      	uxtb	r3, r0
    538a:	42b3      	cmp	r3, r6
    538c:	9304      	str	r3, [sp, #16]
    538e:	db01      	blt.n	5394 <__d_vfprintf+0x1e8>
    5390:	9b04      	ldr	r3, [sp, #16]
    5392:	1e5e      	subs	r6, r3, #1
    5394:	2301      	movs	r3, #1
    5396:	9f0e      	ldr	r7, [sp, #56]	; 0x38
    5398:	46a3      	mov	fp, r4
    539a:	f04f 0970 	mov.w	r9, #112	; 0x70
    539e:	9305      	str	r3, [sp, #20]
    53a0:	f107 0309 	add.w	r3, r7, #9
    53a4:	2b12      	cmp	r3, #18
    53a6:	d90d      	bls.n	53c4 <__d_vfprintf+0x218>
    53a8:	f107 0363 	add.w	r3, r7, #99	; 0x63
    53ac:	2bc6      	cmp	r3, #198	; 0xc6
    53ae:	f240 810c 	bls.w	55ca <__d_vfprintf+0x41e>
    53b2:	f207 33e7 	addw	r3, r7, #999	; 0x3e7
    53b6:	f240 72ce 	movw	r2, #1998	; 0x7ce
    53ba:	4293      	cmp	r3, r2
    53bc:	bf94      	ite	ls
    53be:	2303      	movls	r3, #3
    53c0:	2304      	movhi	r3, #4
    53c2:	9305      	str	r3, [sp, #20]
    53c4:	f89d 203c 	ldrb.w	r2, [sp, #60]	; 0x3c
    53c8:	f002 030c 	and.w	r3, r2, #12
    53cc:	f012 0201 	ands.w	r2, r2, #1
    53d0:	f040 8116 	bne.w	5600 <__d_vfprintf+0x454>
    53d4:	f01b 0f02 	tst.w	fp, #2
    53d8:	f040 810f 	bne.w	55fa <__d_vfprintf+0x44e>
    53dc:	f01b 0404 	ands.w	r4, fp, #4
    53e0:	f000 80f5 	beq.w	55ce <__d_vfprintf+0x422>
    53e4:	2b00      	cmp	r3, #0
    53e6:	f040 810e 	bne.w	5606 <__d_vfprintf+0x45a>
    53ea:	2320      	movs	r3, #32
    53ec:	f41b 5f40 	tst.w	fp, #12288	; 0x3000
    53f0:	d120      	bne.n	5434 <__d_vfprintf+0x288>
    53f2:	9a04      	ldr	r2, [sp, #16]
    53f4:	2e00      	cmp	r6, #0
    53f6:	f102 0250 	add.w	r2, r2, #80	; 0x50
    53fa:	bf08      	it	eq
    53fc:	2601      	moveq	r6, #1
    53fe:	446a      	add	r2, sp
    5400:	3a13      	subs	r2, #19
    5402:	9904      	ldr	r1, [sp, #16]
    5404:	b121      	cbz	r1, 5410 <__d_vfprintf+0x264>
    5406:	f812 1d01 	ldrb.w	r1, [r2, #-1]!
    540a:	2930      	cmp	r1, #48	; 0x30
    540c:	f000 8130 	beq.w	5670 <__d_vfprintf+0x4c4>
    5410:	f01b 0f10 	tst.w	fp, #16
    5414:	9a04      	ldr	r2, [sp, #16]
    5416:	bf18      	it	ne
    5418:	4632      	movne	r2, r6
    541a:	1d39      	adds	r1, r7, #4
    541c:	f2c0 812d 	blt.w	567a <__d_vfprintf+0x4ce>
    5420:	42b7      	cmp	r7, r6
    5422:	f280 812a 	bge.w	567a <__d_vfprintf+0x4ce>
    5426:	42ba      	cmp	r2, r7
    5428:	f44b 5b00 	orr.w	fp, fp, #8192	; 0x2000
    542c:	f340 8127 	ble.w	567e <__d_vfprintf+0x4d2>
    5430:	1c7e      	adds	r6, r7, #1
    5432:	1b96      	subs	r6, r2, r6
    5434:	f41b 5200 	ands.w	r2, fp, #8192	; 0x2000
    5438:	920a      	str	r2, [sp, #40]	; 0x28
    543a:	f000 8122 	beq.w	5682 <__d_vfprintf+0x4d6>
    543e:	ea27 74e7 	bic.w	r4, r7, r7, asr #31
    5442:	3401      	adds	r4, #1
    5444:	b103      	cbz	r3, 5448 <__d_vfprintf+0x29c>
    5446:	3401      	adds	r4, #1
    5448:	2e00      	cmp	r6, #0
    544a:	f000 8122 	beq.w	5692 <__d_vfprintf+0x4e6>
    544e:	1c72      	adds	r2, r6, #1
    5450:	4414      	add	r4, r2
    5452:	45a2      	cmp	sl, r4
    5454:	bfcc      	ite	gt
    5456:	ebaa 0404 	subgt.w	r4, sl, r4
    545a:	2400      	movle	r4, #0
    545c:	f01b 0f09 	tst.w	fp, #9
    5460:	d104      	bne.n	546c <__d_vfprintf+0x2c0>
    5462:	442c      	add	r4, r5
    5464:	42a5      	cmp	r5, r4
    5466:	f040 8119 	bne.w	569c <__d_vfprintf+0x4f0>
    546a:	2400      	movs	r4, #0
    546c:	b13b      	cbz	r3, 547e <__d_vfprintf+0x2d2>
    546e:	4618      	mov	r0, r3
    5470:	4641      	mov	r1, r8
    5472:	9b03      	ldr	r3, [sp, #12]
    5474:	3501      	adds	r5, #1
    5476:	4798      	blx	r3
    5478:	2800      	cmp	r0, #0
    547a:	f6ff aeb3 	blt.w	51e4 <__d_vfprintf+0x38>
    547e:	f41b 6f00 	tst.w	fp, #2048	; 0x800
    5482:	d012      	beq.n	54aa <__d_vfprintf+0x2fe>
    5484:	4641      	mov	r1, r8
    5486:	2030      	movs	r0, #48	; 0x30
    5488:	9b03      	ldr	r3, [sp, #12]
    548a:	4798      	blx	r3
    548c:	2800      	cmp	r0, #0
    548e:	f6ff aea9 	blt.w	51e4 <__d_vfprintf+0x38>
    5492:	9b06      	ldr	r3, [sp, #24]
    5494:	4641      	mov	r1, r8
    5496:	3502      	adds	r5, #2
    5498:	f1c3 0078 	rsb	r0, r3, #120	; 0x78
    549c:	9b03      	ldr	r3, [sp, #12]
    549e:	f000 00f8 	and.w	r0, r0, #248	; 0xf8
    54a2:	4798      	blx	r3
    54a4:	2800      	cmp	r0, #0
    54a6:	f6ff ae9d 	blt.w	51e4 <__d_vfprintf+0x38>
    54aa:	f01b 0f08 	tst.w	fp, #8
    54ae:	d105      	bne.n	54bc <__d_vfprintf+0x310>
    54b0:	442c      	add	r4, r5
    54b2:	42ac      	cmp	r4, r5
    54b4:	f040 80fe 	bne.w	56b4 <__d_vfprintf+0x508>
    54b8:	4625      	mov	r5, r4
    54ba:	2400      	movs	r4, #0
    54bc:	9b0a      	ldr	r3, [sp, #40]	; 0x28
    54be:	2b00      	cmp	r3, #0
    54c0:	f000 8117 	beq.w	56f2 <__d_vfprintf+0x546>
    54c4:	ea27 7ae7 	bic.w	sl, r7, r7, asr #31
    54c8:	4276      	negs	r6, r6
    54ca:	eba7 070a 	sub.w	r7, r7, sl
    54ce:	9b04      	ldr	r3, [sp, #16]
    54d0:	f10a 3aff 	add.w	sl, sl, #4294967295	; 0xffffffff
    54d4:	f105 0901 	add.w	r9, r5, #1
    54d8:	4641      	mov	r1, r8
    54da:	42bb      	cmp	r3, r7
    54dc:	bf89      	itett	hi
    54de:	ab0e      	addhi	r3, sp, #56	; 0x38
    54e0:	2030      	movls	r0, #48	; 0x30
    54e2:	18fb      	addhi	r3, r7, r3
    54e4:	7958      	ldrbhi	r0, [r3, #5]
    54e6:	4556      	cmp	r6, sl
    54e8:	9b03      	ldr	r3, [sp, #12]
    54ea:	f300 80ec 	bgt.w	56c6 <__d_vfprintf+0x51a>
    54ee:	4798      	blx	r3
    54f0:	2800      	cmp	r0, #0
    54f2:	f107 0701 	add.w	r7, r7, #1
    54f6:	f6ff ae75 	blt.w	51e4 <__d_vfprintf+0x38>
    54fa:	f1ba 3fff 	cmp.w	sl, #4294967295	; 0xffffffff
    54fe:	d108      	bne.n	5512 <__d_vfprintf+0x366>
    5500:	4641      	mov	r1, r8
    5502:	202e      	movs	r0, #46	; 0x2e
    5504:	9b03      	ldr	r3, [sp, #12]
    5506:	4798      	blx	r3
    5508:	2800      	cmp	r0, #0
    550a:	f6ff ae6b 	blt.w	51e4 <__d_vfprintf+0x38>
    550e:	f105 0902 	add.w	r9, r5, #2
    5512:	464d      	mov	r5, r9
    5514:	e7db      	b.n	54ce <__d_vfprintf+0x322>
    5516:	2f74      	cmp	r7, #116	; 0x74
    5518:	f43f ae9d 	beq.w	5256 <__d_vfprintf+0xaa>
    551c:	2f7a      	cmp	r7, #122	; 0x7a
    551e:	f43f ae9a 	beq.w	5256 <__d_vfprintf+0xaa>
    5522:	e6fb      	b.n	531c <__d_vfprintf+0x170>
    5524:	f01b 0f80 	tst.w	fp, #128	; 0x80
    5528:	bf18      	it	ne
    552a:	f44b 7b00 	orrne.w	fp, fp, #512	; 0x200
    552e:	f04b 0b80 	orr.w	fp, fp, #128	; 0x80
    5532:	e690      	b.n	5256 <__d_vfprintf+0xaa>
    5534:	f41b 7f80 	tst.w	fp, #256	; 0x100
    5538:	bf18      	it	ne
    553a:	f44b 7b00 	orrne.w	fp, fp, #512	; 0x200
    553e:	f44b 7b80 	orr.w	fp, fp, #256	; 0x100
    5542:	e688      	b.n	5256 <__d_vfprintf+0xaa>
    5544:	f44b 7b20 	orr.w	fp, fp, #640	; 0x280
    5548:	e685      	b.n	5256 <__d_vfprintf+0xaa>
    554a:	4626      	mov	r6, r4
    554c:	4654      	mov	r4, sl
    554e:	46b3      	mov	fp, r6
    5550:	46b2      	mov	sl, r6
    5552:	e680      	b.n	5256 <__d_vfprintf+0xaa>
    5554:	43ff      	mvns	r7, r7
    5556:	f01b 0f40 	tst.w	fp, #64	; 0x40
    555a:	f007 0320 	and.w	r3, r7, #32
    555e:	bf08      	it	eq
    5560:	2606      	moveq	r6, #6
    5562:	f1b9 0f65 	cmp.w	r9, #101	; 0x65
    5566:	9306      	str	r3, [sp, #24]
    5568:	9b0d      	ldr	r3, [sp, #52]	; 0x34
    556a:	f103 0307 	add.w	r3, r3, #7
    556e:	f023 0307 	bic.w	r3, r3, #7
    5572:	f103 0208 	add.w	r2, r3, #8
    5576:	e9d3 0100 	ldrd	r0, r1, [r3]
    557a:	920d      	str	r2, [sp, #52]	; 0x34
    557c:	d113      	bne.n	55a6 <__d_vfprintf+0x3fa>
    557e:	1c73      	adds	r3, r6, #1
    5580:	2200      	movs	r2, #0
    5582:	f44b 5b80 	orr.w	fp, fp, #4096	; 0x1000
    5586:	b2db      	uxtb	r3, r3
    5588:	4614      	mov	r4, r2
    558a:	2b11      	cmp	r3, #17
    558c:	e9cd 2400 	strd	r2, r4, [sp]
    5590:	bf28      	it	cs
    5592:	2311      	movcs	r3, #17
    5594:	aa0e      	add	r2, sp, #56	; 0x38
    5596:	f000 faf1 	bl	5b7c <__dtoa_engine>
    559a:	9f0e      	ldr	r7, [sp, #56]	; 0x38
    559c:	b2c3      	uxtb	r3, r0
    559e:	9304      	str	r3, [sp, #16]
    55a0:	2302      	movs	r3, #2
    55a2:	9305      	str	r3, [sp, #20]
    55a4:	e6fc      	b.n	53a0 <__d_vfprintf+0x1f4>
    55a6:	f1b9 0f66 	cmp.w	r9, #102	; 0x66
    55aa:	d105      	bne.n	55b8 <__d_vfprintf+0x40c>
    55ac:	f44b 5b00 	orr.w	fp, fp, #8192	; 0x2000
    55b0:	4634      	mov	r4, r6
    55b2:	2201      	movs	r2, #1
    55b4:	2311      	movs	r3, #17
    55b6:	e7e8      	b.n	558a <__d_vfprintf+0x3de>
    55b8:	b2f3      	uxtb	r3, r6
    55ba:	2200      	movs	r2, #0
    55bc:	f04f 0965 	mov.w	r9, #101	; 0x65
    55c0:	2b01      	cmp	r3, #1
    55c2:	4614      	mov	r4, r2
    55c4:	bf38      	it	cc
    55c6:	2301      	movcc	r3, #1
    55c8:	e7df      	b.n	558a <__d_vfprintf+0x3de>
    55ca:	2302      	movs	r3, #2
    55cc:	e6f9      	b.n	53c2 <__d_vfprintf+0x216>
    55ce:	2b00      	cmp	r3, #0
    55d0:	f43f af0c 	beq.w	53ec <__d_vfprintf+0x240>
    55d4:	f1ba 0f03 	cmp.w	sl, #3
    55d8:	dc39      	bgt.n	564e <__d_vfprintf+0x4a2>
    55da:	f89d 303c 	ldrb.w	r3, [sp, #60]	; 0x3c
    55de:	4ea1      	ldr	r6, [pc, #644]	; (5864 <__d_vfprintf+0x6b8>)
    55e0:	f013 0f08 	tst.w	r3, #8
    55e4:	4ba0      	ldr	r3, [pc, #640]	; (5868 <__d_vfprintf+0x6bc>)
    55e6:	bf08      	it	eq
    55e8:	461e      	moveq	r6, r3
    55ea:	4637      	mov	r7, r6
    55ec:	46b9      	mov	r9, r7
    55ee:	f817 0b01 	ldrb.w	r0, [r7], #1
    55f2:	bba0      	cbnz	r0, 565e <__d_vfprintf+0x4b2>
    55f4:	1bae      	subs	r6, r5, r6
    55f6:	44b1      	add	r9, r6
    55f8:	e078      	b.n	56ec <__d_vfprintf+0x540>
    55fa:	bb23      	cbnz	r3, 5646 <__d_vfprintf+0x49a>
    55fc:	232b      	movs	r3, #43	; 0x2b
    55fe:	e6f5      	b.n	53ec <__d_vfprintf+0x240>
    5600:	bb1b      	cbnz	r3, 564a <__d_vfprintf+0x49e>
    5602:	232d      	movs	r3, #45	; 0x2d
    5604:	e6f2      	b.n	53ec <__d_vfprintf+0x240>
    5606:	2220      	movs	r2, #32
    5608:	f1ba 0f04 	cmp.w	sl, #4
    560c:	dd12      	ble.n	5634 <__d_vfprintf+0x488>
    560e:	f01b 0f08 	tst.w	fp, #8
    5612:	f1aa 0404 	sub.w	r4, sl, #4
    5616:	d10e      	bne.n	5636 <__d_vfprintf+0x48a>
    5618:	442c      	add	r4, r5
    561a:	4641      	mov	r1, r8
    561c:	2020      	movs	r0, #32
    561e:	9b03      	ldr	r3, [sp, #12]
    5620:	3501      	adds	r5, #1
    5622:	9204      	str	r2, [sp, #16]
    5624:	4798      	blx	r3
    5626:	2800      	cmp	r0, #0
    5628:	f6ff addc 	blt.w	51e4 <__d_vfprintf+0x38>
    562c:	42a5      	cmp	r5, r4
    562e:	9a04      	ldr	r2, [sp, #16]
    5630:	d1f3      	bne.n	561a <__d_vfprintf+0x46e>
    5632:	b192      	cbz	r2, 565a <__d_vfprintf+0x4ae>
    5634:	2400      	movs	r4, #0
    5636:	4641      	mov	r1, r8
    5638:	4610      	mov	r0, r2
    563a:	9b03      	ldr	r3, [sp, #12]
    563c:	3501      	adds	r5, #1
    563e:	4798      	blx	r3
    5640:	2800      	cmp	r0, #0
    5642:	daca      	bge.n	55da <__d_vfprintf+0x42e>
    5644:	e5ce      	b.n	51e4 <__d_vfprintf+0x38>
    5646:	222b      	movs	r2, #43	; 0x2b
    5648:	e7de      	b.n	5608 <__d_vfprintf+0x45c>
    564a:	222d      	movs	r2, #45	; 0x2d
    564c:	e7dc      	b.n	5608 <__d_vfprintf+0x45c>
    564e:	f01b 0f08 	tst.w	fp, #8
    5652:	f1aa 0403 	sub.w	r4, sl, #3
    5656:	d1c0      	bne.n	55da <__d_vfprintf+0x42e>
    5658:	e7de      	b.n	5618 <__d_vfprintf+0x46c>
    565a:	4614      	mov	r4, r2
    565c:	e7bd      	b.n	55da <__d_vfprintf+0x42e>
    565e:	9b06      	ldr	r3, [sp, #24]
    5660:	4641      	mov	r1, r8
    5662:	1ac0      	subs	r0, r0, r3
    5664:	9b03      	ldr	r3, [sp, #12]
    5666:	b2c0      	uxtb	r0, r0
    5668:	4798      	blx	r3
    566a:	2800      	cmp	r0, #0
    566c:	dabe      	bge.n	55ec <__d_vfprintf+0x440>
    566e:	e5b9      	b.n	51e4 <__d_vfprintf+0x38>
    5670:	9904      	ldr	r1, [sp, #16]
    5672:	3901      	subs	r1, #1
    5674:	b2c9      	uxtb	r1, r1
    5676:	9104      	str	r1, [sp, #16]
    5678:	e6c3      	b.n	5402 <__d_vfprintf+0x256>
    567a:	1e56      	subs	r6, r2, #1
    567c:	e6da      	b.n	5434 <__d_vfprintf+0x288>
    567e:	2600      	movs	r6, #0
    5680:	e6d8      	b.n	5434 <__d_vfprintf+0x288>
    5682:	f41b 6f00 	tst.w	fp, #2048	; 0x800
    5686:	9a05      	ldr	r2, [sp, #20]
    5688:	bf0c      	ite	eq
    568a:	2403      	moveq	r4, #3
    568c:	2405      	movne	r4, #5
    568e:	4414      	add	r4, r2
    5690:	e6d8      	b.n	5444 <__d_vfprintf+0x298>
    5692:	f01b 0f10 	tst.w	fp, #16
    5696:	bf18      	it	ne
    5698:	3401      	addne	r4, #1
    569a:	e6da      	b.n	5452 <__d_vfprintf+0x2a6>
    569c:	930b      	str	r3, [sp, #44]	; 0x2c
    569e:	4641      	mov	r1, r8
    56a0:	9b03      	ldr	r3, [sp, #12]
    56a2:	2020      	movs	r0, #32
    56a4:	4798      	blx	r3
    56a6:	2800      	cmp	r0, #0
    56a8:	f105 0501 	add.w	r5, r5, #1
    56ac:	9b0b      	ldr	r3, [sp, #44]	; 0x2c
    56ae:	f6bf aed9 	bge.w	5464 <__d_vfprintf+0x2b8>
    56b2:	e597      	b.n	51e4 <__d_vfprintf+0x38>
    56b4:	4641      	mov	r1, r8
    56b6:	2030      	movs	r0, #48	; 0x30
    56b8:	9b03      	ldr	r3, [sp, #12]
    56ba:	3501      	adds	r5, #1
    56bc:	4798      	blx	r3
    56be:	2800      	cmp	r0, #0
    56c0:	f6bf aef7 	bge.w	54b2 <__d_vfprintf+0x306>
    56c4:	e58e      	b.n	51e4 <__d_vfprintf+0x38>
    56c6:	4798      	blx	r3
    56c8:	2800      	cmp	r0, #0
    56ca:	f6ff ad8b 	blt.w	51e4 <__d_vfprintf+0x38>
    56ce:	f01b 0f10 	tst.w	fp, #16
    56d2:	d00b      	beq.n	56ec <__d_vfprintf+0x540>
    56d4:	f1ba 3fff 	cmp.w	sl, #4294967295	; 0xffffffff
    56d8:	d108      	bne.n	56ec <__d_vfprintf+0x540>
    56da:	f105 0902 	add.w	r9, r5, #2
    56de:	4641      	mov	r1, r8
    56e0:	202e      	movs	r0, #46	; 0x2e
    56e2:	9b03      	ldr	r3, [sp, #12]
    56e4:	4798      	blx	r3
    56e6:	2800      	cmp	r0, #0
    56e8:	f6ff ad7c 	blt.w	51e4 <__d_vfprintf+0x38>
    56ec:	464d      	mov	r5, r9
    56ee:	444c      	add	r4, r9
    56f0:	e22b      	b.n	5b4a <__d_vfprintf+0x99e>
    56f2:	4641      	mov	r1, r8
    56f4:	f89d 003d 	ldrb.w	r0, [sp, #61]	; 0x3d
    56f8:	9b03      	ldr	r3, [sp, #12]
    56fa:	4798      	blx	r3
    56fc:	2800      	cmp	r0, #0
    56fe:	f6ff ad71 	blt.w	51e4 <__d_vfprintf+0x38>
    5702:	2e00      	cmp	r6, #0
    5704:	dd65      	ble.n	57d2 <__d_vfprintf+0x626>
    5706:	4641      	mov	r1, r8
    5708:	202e      	movs	r0, #46	; 0x2e
    570a:	9b03      	ldr	r3, [sp, #12]
    570c:	4798      	blx	r3
    570e:	2800      	cmp	r0, #0
    5710:	f6ff ad68 	blt.w	51e4 <__d_vfprintf+0x38>
    5714:	f04f 0a01 	mov.w	sl, #1
    5718:	9b04      	ldr	r3, [sp, #16]
    571a:	4641      	mov	r1, r8
    571c:	46d3      	mov	fp, sl
    571e:	459a      	cmp	sl, r3
    5720:	bfb7      	itett	lt
    5722:	ab0e      	addlt	r3, sp, #56	; 0x38
    5724:	2030      	movge	r0, #48	; 0x30
    5726:	4453      	addlt	r3, sl
    5728:	7958      	ldrblt	r0, [r3, #5]
    572a:	9b03      	ldr	r3, [sp, #12]
    572c:	4798      	blx	r3
    572e:	2800      	cmp	r0, #0
    5730:	f6ff ad58 	blt.w	51e4 <__d_vfprintf+0x38>
    5734:	f10a 0a01 	add.w	sl, sl, #1
    5738:	4556      	cmp	r6, sl
    573a:	daed      	bge.n	5718 <__d_vfprintf+0x56c>
    573c:	3502      	adds	r5, #2
    573e:	445d      	add	r5, fp
    5740:	9b06      	ldr	r3, [sp, #24]
    5742:	4641      	mov	r1, r8
    5744:	eba9 0003 	sub.w	r0, r9, r3
    5748:	9b03      	ldr	r3, [sp, #12]
    574a:	b2c0      	uxtb	r0, r0
    574c:	4798      	blx	r3
    574e:	2800      	cmp	r0, #0
    5750:	f6ff ad48 	blt.w	51e4 <__d_vfprintf+0x38>
    5754:	2f00      	cmp	r7, #0
    5756:	4641      	mov	r1, r8
    5758:	9b03      	ldr	r3, [sp, #12]
    575a:	bfb6      	itet	lt
    575c:	202d      	movlt	r0, #45	; 0x2d
    575e:	202b      	movge	r0, #43	; 0x2b
    5760:	427f      	neglt	r7, r7
    5762:	4798      	blx	r3
    5764:	2800      	cmp	r0, #0
    5766:	f6ff ad3d 	blt.w	51e4 <__d_vfprintf+0x38>
    576a:	9b05      	ldr	r3, [sp, #20]
    576c:	2b04      	cmp	r3, #4
    576e:	d13d      	bne.n	57ec <__d_vfprintf+0x640>
    5770:	f44f 797a 	mov.w	r9, #1000	; 0x3e8
    5774:	4641      	mov	r1, r8
    5776:	9b03      	ldr	r3, [sp, #12]
    5778:	3503      	adds	r5, #3
    577a:	fbb7 f6f9 	udiv	r6, r7, r9
    577e:	f106 0030 	add.w	r0, r6, #48	; 0x30
    5782:	b2c0      	uxtb	r0, r0
    5784:	4798      	blx	r3
    5786:	2800      	cmp	r0, #0
    5788:	f6ff ad2c 	blt.w	51e4 <__d_vfprintf+0x38>
    578c:	fb09 7716 	mls	r7, r9, r6, r7
    5790:	f04f 0964 	mov.w	r9, #100	; 0x64
    5794:	4641      	mov	r1, r8
    5796:	9b03      	ldr	r3, [sp, #12]
    5798:	3501      	adds	r5, #1
    579a:	fbb7 f6f9 	udiv	r6, r7, r9
    579e:	f106 0030 	add.w	r0, r6, #48	; 0x30
    57a2:	b2c0      	uxtb	r0, r0
    57a4:	4798      	blx	r3
    57a6:	2800      	cmp	r0, #0
    57a8:	f6ff ad1c 	blt.w	51e4 <__d_vfprintf+0x38>
    57ac:	fb09 7716 	mls	r7, r9, r6, r7
    57b0:	f04f 090a 	mov.w	r9, #10
    57b4:	4641      	mov	r1, r8
    57b6:	9b03      	ldr	r3, [sp, #12]
    57b8:	3501      	adds	r5, #1
    57ba:	fbb7 f6f9 	udiv	r6, r7, r9
    57be:	f106 0030 	add.w	r0, r6, #48	; 0x30
    57c2:	b2c0      	uxtb	r0, r0
    57c4:	4798      	blx	r3
    57c6:	2800      	cmp	r0, #0
    57c8:	f6ff ad0c 	blt.w	51e4 <__d_vfprintf+0x38>
    57cc:	fb09 7716 	mls	r7, r9, r6, r7
    57d0:	e013      	b.n	57fa <__d_vfprintf+0x64e>
    57d2:	f01b 0f10 	tst.w	fp, #16
    57d6:	d101      	bne.n	57dc <__d_vfprintf+0x630>
    57d8:	3501      	adds	r5, #1
    57da:	e7b1      	b.n	5740 <__d_vfprintf+0x594>
    57dc:	4641      	mov	r1, r8
    57de:	202e      	movs	r0, #46	; 0x2e
    57e0:	9b03      	ldr	r3, [sp, #12]
    57e2:	3502      	adds	r5, #2
    57e4:	4798      	blx	r3
    57e6:	2800      	cmp	r0, #0
    57e8:	daaa      	bge.n	5740 <__d_vfprintf+0x594>
    57ea:	e4fb      	b.n	51e4 <__d_vfprintf+0x38>
    57ec:	9b05      	ldr	r3, [sp, #20]
    57ee:	3502      	adds	r5, #2
    57f0:	2b03      	cmp	r3, #3
    57f2:	d0cd      	beq.n	5790 <__d_vfprintf+0x5e4>
    57f4:	9b05      	ldr	r3, [sp, #20]
    57f6:	2b01      	cmp	r3, #1
    57f8:	d1da      	bne.n	57b0 <__d_vfprintf+0x604>
    57fa:	f107 0030 	add.w	r0, r7, #48	; 0x30
    57fe:	f105 0901 	add.w	r9, r5, #1
    5802:	4641      	mov	r1, r8
    5804:	b2c0      	uxtb	r0, r0
    5806:	e76c      	b.n	56e2 <__d_vfprintf+0x536>
    5808:	f1a7 0363 	sub.w	r3, r7, #99	; 0x63
    580c:	2b12      	cmp	r3, #18
    580e:	f200 80fe 	bhi.w	5a0e <__d_vfprintf+0x862>
    5812:	e8df f013 	tbh	[pc, r3, lsl #1]
    5816:	0013      	.short	0x0013
    5818:	00fc0056 	.word	0x00fc0056
    581c:	00fc00fc 	.word	0x00fc00fc
    5820:	005600fc 	.word	0x005600fc
    5824:	00fc00fc 	.word	0x00fc00fc
    5828:	00fc00fc 	.word	0x00fc00fc
    582c:	011600fc 	.word	0x011600fc
    5830:	00fc00f7 	.word	0x00fc00f7
    5834:	002b00fc 	.word	0x002b00fc
    5838:	00b800fc 	.word	0x00b800fc
    583c:	9b0d      	ldr	r3, [sp, #52]	; 0x34
    583e:	2401      	movs	r4, #1
    5840:	af0e      	add	r7, sp, #56	; 0x38
    5842:	1d1a      	adds	r2, r3, #4
    5844:	681b      	ldr	r3, [r3, #0]
    5846:	920d      	str	r2, [sp, #52]	; 0x34
    5848:	f88d 3038 	strb.w	r3, [sp, #56]	; 0x38
    584c:	f01b 0f08 	tst.w	fp, #8
    5850:	d02d      	beq.n	58ae <__d_vfprintf+0x702>
    5852:	193e      	adds	r6, r7, r4
    5854:	46b9      	mov	r9, r7
    5856:	45b1      	cmp	r9, r6
    5858:	d12b      	bne.n	58b2 <__d_vfprintf+0x706>
    585a:	1bef      	subs	r7, r5, r7
    585c:	44b9      	add	r9, r7
    585e:	ebaa 0404 	sub.w	r4, sl, r4
    5862:	e743      	b.n	56ec <__d_vfprintf+0x540>
    5864:	00007f6a 	.word	0x00007f6a
    5868:	00007f66 	.word	0x00007f66
    586c:	9b0d      	ldr	r3, [sp, #52]	; 0x34
    586e:	1d1a      	adds	r2, r3, #4
    5870:	920d      	str	r2, [sp, #52]	; 0x34
    5872:	681f      	ldr	r7, [r3, #0]
    5874:	4bab      	ldr	r3, [pc, #684]	; (5b24 <__d_vfprintf+0x978>)
    5876:	2f00      	cmp	r7, #0
    5878:	bf08      	it	eq
    587a:	461f      	moveq	r7, r3
    587c:	f01b 0f40 	tst.w	fp, #64	; 0x40
    5880:	4638      	mov	r0, r7
    5882:	bf14      	ite	ne
    5884:	4631      	movne	r1, r6
    5886:	f04f 31ff 	moveq.w	r1, #4294967295	; 0xffffffff
    588a:	f001 fcd7 	bl	723c <strnlen>
    588e:	4604      	mov	r4, r0
    5890:	e7dc      	b.n	584c <__d_vfprintf+0x6a0>
    5892:	4641      	mov	r1, r8
    5894:	2020      	movs	r0, #32
    5896:	9b03      	ldr	r3, [sp, #12]
    5898:	4798      	blx	r3
    589a:	2800      	cmp	r0, #0
    589c:	f6ff aca2 	blt.w	51e4 <__d_vfprintf+0x38>
    58a0:	3e01      	subs	r6, #1
    58a2:	42b4      	cmp	r4, r6
    58a4:	d3f5      	bcc.n	5892 <__d_vfprintf+0x6e6>
    58a6:	4455      	add	r5, sl
    58a8:	46b2      	mov	sl, r6
    58aa:	1bad      	subs	r5, r5, r6
    58ac:	e7d1      	b.n	5852 <__d_vfprintf+0x6a6>
    58ae:	4656      	mov	r6, sl
    58b0:	e7f7      	b.n	58a2 <__d_vfprintf+0x6f6>
    58b2:	4641      	mov	r1, r8
    58b4:	f819 0b01 	ldrb.w	r0, [r9], #1
    58b8:	9b03      	ldr	r3, [sp, #12]
    58ba:	4798      	blx	r3
    58bc:	2800      	cmp	r0, #0
    58be:	daca      	bge.n	5856 <__d_vfprintf+0x6aa>
    58c0:	e490      	b.n	51e4 <__d_vfprintf+0x38>
    58c2:	f01b 0f80 	tst.w	fp, #128	; 0x80
    58c6:	9b0d      	ldr	r3, [sp, #52]	; 0x34
    58c8:	d035      	beq.n	5936 <__d_vfprintf+0x78a>
    58ca:	f41b 7f00 	tst.w	fp, #512	; 0x200
    58ce:	d02d      	beq.n	592c <__d_vfprintf+0x780>
    58d0:	3307      	adds	r3, #7
    58d2:	f023 0307 	bic.w	r3, r3, #7
    58d6:	f103 0208 	add.w	r2, r3, #8
    58da:	e9d3 0100 	ldrd	r0, r1, [r3]
    58de:	920d      	str	r2, [sp, #52]	; 0x34
    58e0:	f02b 0910 	bic.w	r9, fp, #16
    58e4:	2900      	cmp	r1, #0
    58e6:	fa1f f989 	uxth.w	r9, r9
    58ea:	da36      	bge.n	595a <__d_vfprintf+0x7ae>
    58ec:	4240      	negs	r0, r0
    58ee:	f449 6980 	orr.w	r9, r9, #1024	; 0x400
    58f2:	eb61 0141 	sbc.w	r1, r1, r1, lsl #1
    58f6:	f10d 0b38 	add.w	fp, sp, #56	; 0x38
    58fa:	230a      	movs	r3, #10
    58fc:	465a      	mov	r2, fp
    58fe:	f001 fca9 	bl	7254 <__ultoa_invert>
    5902:	f019 0f40 	tst.w	r9, #64	; 0x40
    5906:	eba0 0b0b 	sub.w	fp, r0, fp
    590a:	d065      	beq.n	59d8 <__d_vfprintf+0x82c>
    590c:	f029 0201 	bic.w	r2, r9, #1
    5910:	455e      	cmp	r6, fp
    5912:	b292      	uxth	r2, r2
    5914:	f340 80b2 	ble.w	5a7c <__d_vfprintf+0x8d0>
    5918:	2f00      	cmp	r7, #0
    591a:	f000 80a9 	beq.w	5a70 <__d_vfprintf+0x8c4>
    591e:	f019 0310 	ands.w	r3, r9, #16
    5922:	4634      	mov	r4, r6
    5924:	4691      	mov	r9, r2
    5926:	d026      	beq.n	5976 <__d_vfprintf+0x7ca>
    5928:	3402      	adds	r4, #2
    592a:	e05c      	b.n	59e6 <__d_vfprintf+0x83a>
    592c:	1d1a      	adds	r2, r3, #4
    592e:	6818      	ldr	r0, [r3, #0]
    5930:	920d      	str	r2, [sp, #52]	; 0x34
    5932:	17c1      	asrs	r1, r0, #31
    5934:	e7d4      	b.n	58e0 <__d_vfprintf+0x734>
    5936:	1d1a      	adds	r2, r3, #4
    5938:	f41b 7f80 	tst.w	fp, #256	; 0x100
    593c:	6819      	ldr	r1, [r3, #0]
    593e:	920d      	str	r2, [sp, #52]	; 0x34
    5940:	d101      	bne.n	5946 <__d_vfprintf+0x79a>
    5942:	4608      	mov	r0, r1
    5944:	e7f5      	b.n	5932 <__d_vfprintf+0x786>
    5946:	f41b 7f00 	tst.w	fp, #512	; 0x200
    594a:	bf19      	ittee	ne
    594c:	b248      	sxtbne	r0, r1
    594e:	f341 11c0 	sbfxne	r1, r1, #7, #1
    5952:	b208      	sxtheq	r0, r1
    5954:	f341 31c0 	sbfxeq	r1, r1, #15, #1
    5958:	e7c2      	b.n	58e0 <__d_vfprintf+0x734>
    595a:	ea50 0301 	orrs.w	r3, r0, r1
    595e:	d1ca      	bne.n	58f6 <__d_vfprintf+0x74a>
    5960:	f01b 0f40 	tst.w	fp, #64	; 0x40
    5964:	d0c7      	beq.n	58f6 <__d_vfprintf+0x74a>
    5966:	2e00      	cmp	r6, #0
    5968:	d1c5      	bne.n	58f6 <__d_vfprintf+0x74a>
    596a:	f02b 0b11 	bic.w	fp, fp, #17
    596e:	4634      	mov	r4, r6
    5970:	fa1f f98b 	uxth.w	r9, fp
    5974:	46b3      	mov	fp, r6
    5976:	f240 4306 	movw	r3, #1030	; 0x406
    597a:	ea19 0303 	ands.w	r3, r9, r3
    597e:	bf1c      	itt	ne
    5980:	3401      	addne	r4, #1
    5982:	2300      	movne	r3, #0
    5984:	e02f      	b.n	59e6 <__d_vfprintf+0x83a>
    5986:	f02b 0b10 	bic.w	fp, fp, #16
    598a:	230a      	movs	r3, #10
    598c:	fa1f fb8b 	uxth.w	fp, fp
    5990:	f01b 0480 	ands.w	r4, fp, #128	; 0x80
    5994:	9a0d      	ldr	r2, [sp, #52]	; 0x34
    5996:	d057      	beq.n	5a48 <__d_vfprintf+0x89c>
    5998:	f41b 7100 	ands.w	r1, fp, #512	; 0x200
    599c:	bf15      	itete	ne
    599e:	3207      	addne	r2, #7
    59a0:	1d10      	addeq	r0, r2, #4
    59a2:	f022 0207 	bicne.w	r2, r2, #7
    59a6:	900d      	streq	r0, [sp, #52]	; 0x34
    59a8:	bf0f      	iteee	eq
    59aa:	6810      	ldreq	r0, [r2, #0]
    59ac:	f102 0108 	addne.w	r1, r2, #8
    59b0:	910d      	strne	r1, [sp, #52]	; 0x34
    59b2:	e9d2 0100 	ldrdne	r0, r1, [r2]
    59b6:	ea50 0201 	orrs.w	r2, r0, r1
    59ba:	d152      	bne.n	5a62 <__d_vfprintf+0x8b6>
    59bc:	f02b 0916 	bic.w	r9, fp, #22
    59c0:	f01b 0f40 	tst.w	fp, #64	; 0x40
    59c4:	fa1f f989 	uxth.w	r9, r9
    59c8:	d04f      	beq.n	5a6a <__d_vfprintf+0x8be>
    59ca:	2e00      	cmp	r6, #0
    59cc:	d14d      	bne.n	5a6a <__d_vfprintf+0x8be>
    59ce:	f02b 0b17 	bic.w	fp, fp, #23
    59d2:	fa1f f98b 	uxth.w	r9, fp
    59d6:	46b3      	mov	fp, r6
    59d8:	f019 0310 	ands.w	r3, r9, #16
    59dc:	d052      	beq.n	5a84 <__d_vfprintf+0x8d8>
    59de:	2f00      	cmp	r7, #0
    59e0:	d14e      	bne.n	5a80 <__d_vfprintf+0x8d4>
    59e2:	f10b 0401 	add.w	r4, fp, #1
    59e6:	f019 0f08 	tst.w	r9, #8
    59ea:	d15e      	bne.n	5aaa <__d_vfprintf+0x8fe>
    59ec:	f019 0f01 	tst.w	r9, #1
    59f0:	d006      	beq.n	5a00 <__d_vfprintf+0x854>
    59f2:	45a2      	cmp	sl, r4
    59f4:	dd6e      	ble.n	5ad4 <__d_vfprintf+0x928>
    59f6:	ebaa 0404 	sub.w	r4, sl, r4
    59fa:	eb04 060b 	add.w	r6, r4, fp
    59fe:	4654      	mov	r4, sl
    5a00:	4622      	mov	r2, r4
    5a02:	e04d      	b.n	5aa0 <__d_vfprintf+0x8f4>
    5a04:	f04b 0b10 	orr.w	fp, fp, #16
    5a08:	2310      	movs	r3, #16
    5a0a:	2778      	movs	r7, #120	; 0x78
    5a0c:	e7c0      	b.n	5990 <__d_vfprintf+0x7e4>
    5a0e:	f1b9 0f78 	cmp.w	r9, #120	; 0x78
    5a12:	d104      	bne.n	5a1e <__d_vfprintf+0x872>
    5a14:	f1c7 0378 	rsb	r3, r7, #120	; 0x78
    5a18:	f043 0310 	orr.w	r3, r3, #16
    5a1c:	e7b8      	b.n	5990 <__d_vfprintf+0x7e4>
    5a1e:	4641      	mov	r1, r8
    5a20:	2025      	movs	r0, #37	; 0x25
    5a22:	9b03      	ldr	r3, [sp, #12]
    5a24:	4798      	blx	r3
    5a26:	2800      	cmp	r0, #0
    5a28:	f6ff abdc 	blt.w	51e4 <__d_vfprintf+0x38>
    5a2c:	4641      	mov	r1, r8
    5a2e:	4638      	mov	r0, r7
    5a30:	9b03      	ldr	r3, [sp, #12]
    5a32:	4798      	blx	r3
    5a34:	2800      	cmp	r0, #0
    5a36:	f6ff abd5 	blt.w	51e4 <__d_vfprintf+0x38>
    5a3a:	3502      	adds	r5, #2
    5a3c:	9b07      	ldr	r3, [sp, #28]
    5a3e:	f7ff bbc3 	b.w	51c8 <__d_vfprintf+0x1c>
    5a42:	2308      	movs	r3, #8
    5a44:	2700      	movs	r7, #0
    5a46:	e7a3      	b.n	5990 <__d_vfprintf+0x7e4>
    5a48:	1d11      	adds	r1, r2, #4
    5a4a:	6810      	ldr	r0, [r2, #0]
    5a4c:	910d      	str	r1, [sp, #52]	; 0x34
    5a4e:	f41b 7180 	ands.w	r1, fp, #256	; 0x100
    5a52:	d0b0      	beq.n	59b6 <__d_vfprintf+0x80a>
    5a54:	f41b 7100 	ands.w	r1, fp, #512	; 0x200
    5a58:	bf1a      	itte	ne
    5a5a:	b2c0      	uxtbne	r0, r0
    5a5c:	4621      	movne	r1, r4
    5a5e:	b280      	uxtheq	r0, r0
    5a60:	e7a9      	b.n	59b6 <__d_vfprintf+0x80a>
    5a62:	f02b 0b06 	bic.w	fp, fp, #6
    5a66:	fa1f f98b 	uxth.w	r9, fp
    5a6a:	f10d 0b38 	add.w	fp, sp, #56	; 0x38
    5a6e:	e745      	b.n	58fc <__d_vfprintf+0x750>
    5a70:	f029 0911 	bic.w	r9, r9, #17
    5a74:	4634      	mov	r4, r6
    5a76:	fa1f f989 	uxth.w	r9, r9
    5a7a:	e77c      	b.n	5976 <__d_vfprintf+0x7ca>
    5a7c:	4691      	mov	r9, r2
    5a7e:	e7ab      	b.n	59d8 <__d_vfprintf+0x82c>
    5a80:	465c      	mov	r4, fp
    5a82:	e751      	b.n	5928 <__d_vfprintf+0x77c>
    5a84:	465c      	mov	r4, fp
    5a86:	e776      	b.n	5976 <__d_vfprintf+0x7ca>
    5a88:	e9cd 2304 	strd	r2, r3, [sp, #16]
    5a8c:	4641      	mov	r1, r8
    5a8e:	2020      	movs	r0, #32
    5a90:	9b03      	ldr	r3, [sp, #12]
    5a92:	4798      	blx	r3
    5a94:	2800      	cmp	r0, #0
    5a96:	f6ff aba5 	blt.w	51e4 <__d_vfprintf+0x38>
    5a9a:	9a04      	ldr	r2, [sp, #16]
    5a9c:	9b05      	ldr	r3, [sp, #20]
    5a9e:	3201      	adds	r2, #1
    5aa0:	4592      	cmp	sl, r2
    5aa2:	dcf1      	bgt.n	5a88 <__d_vfprintf+0x8dc>
    5aa4:	1b2c      	subs	r4, r5, r4
    5aa6:	18a5      	adds	r5, r4, r2
    5aa8:	4614      	mov	r4, r2
    5aaa:	b1f3      	cbz	r3, 5aea <__d_vfprintf+0x93e>
    5aac:	4641      	mov	r1, r8
    5aae:	2030      	movs	r0, #48	; 0x30
    5ab0:	9b03      	ldr	r3, [sp, #12]
    5ab2:	4798      	blx	r3
    5ab4:	2800      	cmp	r0, #0
    5ab6:	f6ff ab95 	blt.w	51e4 <__d_vfprintf+0x38>
    5aba:	b96f      	cbnz	r7, 5ad8 <__d_vfprintf+0x92c>
    5abc:	3501      	adds	r5, #1
    5abe:	46a9      	mov	r9, r5
    5ac0:	442e      	add	r6, r5
    5ac2:	eba6 0309 	sub.w	r3, r6, r9
    5ac6:	455b      	cmp	r3, fp
    5ac8:	dc21      	bgt.n	5b0e <__d_vfprintf+0x962>
    5aca:	465d      	mov	r5, fp
    5acc:	ae0e      	add	r6, sp, #56	; 0x38
    5ace:	bb5d      	cbnz	r5, 5b28 <__d_vfprintf+0x97c>
    5ad0:	44d9      	add	r9, fp
    5ad2:	e6c4      	b.n	585e <__d_vfprintf+0x6b2>
    5ad4:	465e      	mov	r6, fp
    5ad6:	e793      	b.n	5a00 <__d_vfprintf+0x854>
    5ad8:	3502      	adds	r5, #2
    5ada:	4641      	mov	r1, r8
    5adc:	4638      	mov	r0, r7
    5ade:	9b03      	ldr	r3, [sp, #12]
    5ae0:	4798      	blx	r3
    5ae2:	2800      	cmp	r0, #0
    5ae4:	daeb      	bge.n	5abe <__d_vfprintf+0x912>
    5ae6:	f7ff bb7d 	b.w	51e4 <__d_vfprintf+0x38>
    5aea:	f240 4306 	movw	r3, #1030	; 0x406
    5aee:	ea19 0f03 	tst.w	r9, r3
    5af2:	d0e4      	beq.n	5abe <__d_vfprintf+0x912>
    5af4:	f019 0f02 	tst.w	r9, #2
    5af8:	f105 0501 	add.w	r5, r5, #1
    5afc:	4641      	mov	r1, r8
    5afe:	bf14      	ite	ne
    5b00:	202b      	movne	r0, #43	; 0x2b
    5b02:	2020      	moveq	r0, #32
    5b04:	f419 6f80 	tst.w	r9, #1024	; 0x400
    5b08:	bf18      	it	ne
    5b0a:	202d      	movne	r0, #45	; 0x2d
    5b0c:	e7e7      	b.n	5ade <__d_vfprintf+0x932>
    5b0e:	4641      	mov	r1, r8
    5b10:	2030      	movs	r0, #48	; 0x30
    5b12:	9b03      	ldr	r3, [sp, #12]
    5b14:	f109 0901 	add.w	r9, r9, #1
    5b18:	4798      	blx	r3
    5b1a:	2800      	cmp	r0, #0
    5b1c:	dad1      	bge.n	5ac2 <__d_vfprintf+0x916>
    5b1e:	f7ff bb61 	b.w	51e4 <__d_vfprintf+0x38>
    5b22:	bf00      	nop
    5b24:	00007f6e 	.word	0x00007f6e
    5b28:	3d01      	subs	r5, #1
    5b2a:	4641      	mov	r1, r8
    5b2c:	9b03      	ldr	r3, [sp, #12]
    5b2e:	5d70      	ldrb	r0, [r6, r5]
    5b30:	4798      	blx	r3
    5b32:	2800      	cmp	r0, #0
    5b34:	dacb      	bge.n	5ace <__d_vfprintf+0x922>
    5b36:	f7ff bb55 	b.w	51e4 <__d_vfprintf+0x38>
    5b3a:	4641      	mov	r1, r8
    5b3c:	2020      	movs	r0, #32
    5b3e:	9b03      	ldr	r3, [sp, #12]
    5b40:	3501      	adds	r5, #1
    5b42:	4798      	blx	r3
    5b44:	2800      	cmp	r0, #0
    5b46:	f6ff ab4d 	blt.w	51e4 <__d_vfprintf+0x38>
    5b4a:	1b63      	subs	r3, r4, r5
    5b4c:	2b00      	cmp	r3, #0
    5b4e:	dcf4      	bgt.n	5b3a <__d_vfprintf+0x98e>
    5b50:	e774      	b.n	5a3c <__d_vfprintf+0x890>
    5b52:	bf00      	nop

00005b54 <div10>:
    5b54:	b51f      	push	{r0, r1, r2, r3, r4, lr}
    5b56:	ab02      	add	r3, sp, #8
    5b58:	4a07      	ldr	r2, [pc, #28]	; (5b78 <div10+0x24>)
    5b5a:	9300      	str	r3, [sp, #0]
    5b5c:	f04f 33cc 	mov.w	r3, #3435973836	; 0xcccccccc
    5b60:	f001 fc59 	bl	7416 <__umul128>
    5b64:	e9dd 0102 	ldrd	r0, r1, [sp, #8]
    5b68:	08c0      	lsrs	r0, r0, #3
    5b6a:	ea40 7041 	orr.w	r0, r0, r1, lsl #29
    5b6e:	08c9      	lsrs	r1, r1, #3
    5b70:	b005      	add	sp, #20
    5b72:	f85d fb04 	ldr.w	pc, [sp], #4
    5b76:	bf00      	nop
    5b78:	cccccccd 	.word	0xcccccccd

00005b7c <__dtoa_engine>:
    5b7c:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    5b80:	b09b      	sub	sp, #108	; 0x6c
    5b82:	4604      	mov	r4, r0
    5b84:	9205      	str	r2, [sp, #20]
    5b86:	460a      	mov	r2, r1
    5b88:	930a      	str	r3, [sp, #40]	; 0x28
    5b8a:	f3c2 550a 	ubfx	r5, r2, #20, #11
    5b8e:	f89d 3090 	ldrb.w	r3, [sp, #144]	; 0x90
    5b92:	0fd2      	lsrs	r2, r2, #31
    5b94:	930b      	str	r3, [sp, #44]	; 0x2c
    5b96:	f3c1 0313 	ubfx	r3, r1, #0, #20
    5b9a:	9209      	str	r2, [sp, #36]	; 0x24
    5b9c:	0d09      	lsrs	r1, r1, #20
    5b9e:	b97d      	cbnz	r5, 5bc0 <__dtoa_engine+0x44>
    5ba0:	ea50 0203 	orrs.w	r2, r0, r3
    5ba4:	d11c      	bne.n	5be0 <__dtoa_engine+0x64>
    5ba6:	9a05      	ldr	r2, [sp, #20]
    5ba8:	2330      	movs	r3, #48	; 0x30
    5baa:	2601      	movs	r6, #1
    5bac:	7153      	strb	r3, [r2, #5]
    5bae:	9b09      	ldr	r3, [sp, #36]	; 0x24
    5bb0:	6015      	str	r5, [r2, #0]
    5bb2:	f043 0302 	orr.w	r3, r3, #2
    5bb6:	7113      	strb	r3, [r2, #4]
    5bb8:	4630      	mov	r0, r6
    5bba:	b01b      	add	sp, #108	; 0x6c
    5bbc:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    5bc0:	f240 72ff 	movw	r2, #2047	; 0x7ff
    5bc4:	4295      	cmp	r5, r2
    5bc6:	d14b      	bne.n	5c60 <__dtoa_engine+0xe4>
    5bc8:	4303      	orrs	r3, r0
    5bca:	9b09      	ldr	r3, [sp, #36]	; 0x24
    5bcc:	9a05      	ldr	r2, [sp, #20]
    5bce:	f04f 0600 	mov.w	r6, #0
    5bd2:	bf14      	ite	ne
    5bd4:	f043 0308 	orrne.w	r3, r3, #8
    5bd8:	f043 0304 	orreq.w	r3, r3, #4
    5bdc:	7113      	strb	r3, [r2, #4]
    5bde:	e7eb      	b.n	5bb8 <__dtoa_engine+0x3c>
    5be0:	f000 0201 	and.w	r2, r0, #1
    5be4:	ea4f 0883 	mov.w	r8, r3, lsl #2
    5be8:	0087      	lsls	r7, r0, #2
    5bea:	469a      	mov	sl, r3
    5bec:	9208      	str	r2, [sp, #32]
    5bee:	2201      	movs	r2, #1
    5bf0:	ea48 7890 	orr.w	r8, r8, r0, lsr #30
    5bf4:	4daa      	ldr	r5, [pc, #680]	; (5ea0 <__dtoa_engine+0x324>)
    5bf6:	4616      	mov	r6, r2
    5bf8:	f1c5 0b00 	rsb	fp, r5, #0
    5bfc:	9206      	str	r2, [sp, #24]
    5bfe:	4658      	mov	r0, fp
    5c00:	f000 fa16 	bl	6030 <__log10Pow5>
    5c04:	f1b5 3fff 	cmp.w	r5, #4294967295	; 0xffffffff
    5c08:	bfac      	ite	ge
    5c0a:	4681      	movge	r9, r0
    5c0c:	f1a0 0901 	sublt.w	r9, r0, #1
    5c10:	ebab 0b09 	sub.w	fp, fp, r9
    5c14:	eb09 0305 	add.w	r3, r9, r5
    5c18:	4658      	mov	r0, fp
    5c1a:	9304      	str	r3, [sp, #16]
    5c1c:	f000 fa0e 	bl	603c <__pow5bits>
    5c20:	a916      	add	r1, sp, #88	; 0x58
    5c22:	f1a0 057d 	sub.w	r5, r0, #125	; 0x7d
    5c26:	4658      	mov	r0, fp
    5c28:	f000 fa28 	bl	607c <__double_computePow5>
    5c2c:	ab12      	add	r3, sp, #72	; 0x48
    5c2e:	9a06      	ldr	r2, [sp, #24]
    5c30:	eba9 0505 	sub.w	r5, r9, r5
    5c34:	9301      	str	r3, [sp, #4]
    5c36:	ab10      	add	r3, sp, #64	; 0x40
    5c38:	4620      	mov	r0, r4
    5c3a:	9202      	str	r2, [sp, #8]
    5c3c:	9300      	str	r3, [sp, #0]
    5c3e:	aa16      	add	r2, sp, #88	; 0x58
    5c40:	462b      	mov	r3, r5
    5c42:	4651      	mov	r1, sl
    5c44:	f001 fb2d 	bl	72a2 <mulShiftAll64>
    5c48:	f1b9 0f01 	cmp.w	r9, #1
    5c4c:	4604      	mov	r4, r0
    5c4e:	460d      	mov	r5, r1
    5c50:	f200 80d2 	bhi.w	5df8 <__dtoa_engine+0x27c>
    5c54:	9b08      	ldr	r3, [sp, #32]
    5c56:	2b00      	cmp	r3, #0
    5c58:	f040 80c5 	bne.w	5de6 <__dtoa_engine+0x26a>
    5c5c:	2701      	movs	r7, #1
    5c5e:	e06b      	b.n	5d38 <__dtoa_engine+0x1bc>
    5c60:	f443 1a80 	orr.w	sl, r3, #1048576	; 0x100000
    5c64:	f000 0201 	and.w	r2, r0, #1
    5c68:	4303      	orrs	r3, r0
    5c6a:	f2a5 4535 	subw	r5, r5, #1077	; 0x435
    5c6e:	ea4f 088a 	mov.w	r8, sl, lsl #2
    5c72:	9208      	str	r2, [sp, #32]
    5c74:	ea4f 0780 	mov.w	r7, r0, lsl #2
    5c78:	ea48 7890 	orr.w	r8, r8, r0, lsr #30
    5c7c:	d149      	bne.n	5d12 <__dtoa_engine+0x196>
    5c7e:	f240 73fe 	movw	r3, #2046	; 0x7fe
    5c82:	4219      	tst	r1, r3
    5c84:	bf0c      	ite	eq
    5c86:	2601      	moveq	r6, #1
    5c88:	2600      	movne	r6, #0
    5c8a:	2d00      	cmp	r5, #0
    5c8c:	4632      	mov	r2, r6
    5c8e:	dbb3      	blt.n	5bf8 <__dtoa_engine+0x7c>
    5c90:	4628      	mov	r0, r5
    5c92:	f000 f9c7 	bl	6024 <__log10Pow2>
    5c96:	2d03      	cmp	r5, #3
    5c98:	bfc8      	it	gt
    5c9a:	3801      	subgt	r0, #1
    5c9c:	9004      	str	r0, [sp, #16]
    5c9e:	f000 f9cd 	bl	603c <__pow5bits>
    5ca2:	9b04      	ldr	r3, [sp, #16]
    5ca4:	307c      	adds	r0, #124	; 0x7c
    5ca6:	a916      	add	r1, sp, #88	; 0x58
    5ca8:	1b5d      	subs	r5, r3, r5
    5caa:	4405      	add	r5, r0
    5cac:	4618      	mov	r0, r3
    5cae:	f000 fa57 	bl	6160 <__double_computeInvPow5>
    5cb2:	ab12      	add	r3, sp, #72	; 0x48
    5cb4:	4620      	mov	r0, r4
    5cb6:	aa16      	add	r2, sp, #88	; 0x58
    5cb8:	9301      	str	r3, [sp, #4]
    5cba:	ab10      	add	r3, sp, #64	; 0x40
    5cbc:	4651      	mov	r1, sl
    5cbe:	9602      	str	r6, [sp, #8]
    5cc0:	9300      	str	r3, [sp, #0]
    5cc2:	462b      	mov	r3, r5
    5cc4:	f001 faed 	bl	72a2 <mulShiftAll64>
    5cc8:	9b04      	ldr	r3, [sp, #16]
    5cca:	4604      	mov	r4, r0
    5ccc:	460d      	mov	r5, r1
    5cce:	2b15      	cmp	r3, #21
    5cd0:	f200 8086 	bhi.w	5de0 <__dtoa_engine+0x264>
    5cd4:	ab14      	add	r3, sp, #80	; 0x50
    5cd6:	4a73      	ldr	r2, [pc, #460]	; (5ea4 <__dtoa_engine+0x328>)
    5cd8:	4638      	mov	r0, r7
    5cda:	4641      	mov	r1, r8
    5cdc:	9300      	str	r3, [sp, #0]
    5cde:	f04f 33cc 	mov.w	r3, #3435973836	; 0xcccccccc
    5ce2:	f001 fb98 	bl	7416 <__umul128>
    5ce6:	9b14      	ldr	r3, [sp, #80]	; 0x50
    5ce8:	9a15      	ldr	r2, [sp, #84]	; 0x54
    5cea:	089b      	lsrs	r3, r3, #2
    5cec:	ea43 7382 	orr.w	r3, r3, r2, lsl #30
    5cf0:	eb03 0383 	add.w	r3, r3, r3, lsl #2
    5cf4:	42bb      	cmp	r3, r7
    5cf6:	e9dd 9a10 	ldrd	r9, sl, [sp, #64]	; 0x40
    5cfa:	d10c      	bne.n	5d16 <__dtoa_engine+0x19a>
    5cfc:	4638      	mov	r0, r7
    5cfe:	4641      	mov	r1, r8
    5d00:	f000 f9a4 	bl	604c <__pow5Factor>
    5d04:	9b04      	ldr	r3, [sp, #16]
    5d06:	4283      	cmp	r3, r0
    5d08:	bf8c      	ite	hi
    5d0a:	2700      	movhi	r7, #0
    5d0c:	2701      	movls	r7, #1
    5d0e:	2600      	movs	r6, #0
    5d10:	e012      	b.n	5d38 <__dtoa_engine+0x1bc>
    5d12:	2601      	movs	r6, #1
    5d14:	e7b9      	b.n	5c8a <__dtoa_engine+0x10e>
    5d16:	9b08      	ldr	r3, [sp, #32]
    5d18:	2b00      	cmp	r3, #0
    5d1a:	d151      	bne.n	5dc0 <__dtoa_engine+0x244>
    5d1c:	3f01      	subs	r7, #1
    5d1e:	f148 31ff 	adc.w	r1, r8, #4294967295	; 0xffffffff
    5d22:	1bb8      	subs	r0, r7, r6
    5d24:	f161 0100 	sbc.w	r1, r1, #0
    5d28:	f000 f990 	bl	604c <__pow5Factor>
    5d2c:	9b04      	ldr	r3, [sp, #16]
    5d2e:	9f08      	ldr	r7, [sp, #32]
    5d30:	4283      	cmp	r3, r0
    5d32:	bf8c      	ite	hi
    5d34:	2600      	movhi	r6, #0
    5d36:	2601      	movls	r6, #1
    5d38:	9b0b      	ldr	r3, [sp, #44]	; 0x2c
    5d3a:	2b00      	cmp	r3, #0
    5d3c:	f040 8091 	bne.w	5e62 <__dtoa_engine+0x2e6>
    5d40:	f8dd b028 	ldr.w	fp, [sp, #40]	; 0x28
    5d44:	f04f 0800 	mov.w	r8, #0
    5d48:	f04f 0a0a 	mov.w	sl, #10
    5d4c:	e9cd 8806 	strd	r8, r8, [sp, #24]
    5d50:	e9dd 0110 	ldrd	r0, r1, [sp, #64]	; 0x40
    5d54:	f7ff fefe 	bl	5b54 <div10>
    5d58:	9b12      	ldr	r3, [sp, #72]	; 0x48
    5d5a:	e9cd 010c 	strd	r0, r1, [sp, #48]	; 0x30
    5d5e:	4618      	mov	r0, r3
    5d60:	9913      	ldr	r1, [sp, #76]	; 0x4c
    5d62:	930e      	str	r3, [sp, #56]	; 0x38
    5d64:	f7ff fef6 	bl	5b54 <div10>
    5d68:	9b0c      	ldr	r3, [sp, #48]	; 0x30
    5d6a:	4681      	mov	r9, r0
    5d6c:	9a0d      	ldr	r2, [sp, #52]	; 0x34
    5d6e:	4298      	cmp	r0, r3
    5d70:	460b      	mov	r3, r1
    5d72:	910f      	str	r1, [sp, #60]	; 0x3c
    5d74:	4193      	sbcs	r3, r2
    5d76:	f080 808e 	bcs.w	5e96 <__dtoa_engine+0x31a>
    5d7a:	4620      	mov	r0, r4
    5d7c:	4629      	mov	r1, r5
    5d7e:	f7ff fee9 	bl	5b54 <div10>
    5d82:	fb0a f309 	mul.w	r3, sl, r9
    5d86:	9a0e      	ldr	r2, [sp, #56]	; 0x38
    5d88:	f1b8 0f00 	cmp.w	r8, #0
    5d8c:	bf14      	ite	ne
    5d8e:	2700      	movne	r7, #0
    5d90:	f007 0701 	andeq.w	r7, r7, #1
    5d94:	fb0a 4810 	mls	r8, sl, r0, r4
    5d98:	460d      	mov	r5, r1
    5d9a:	4293      	cmp	r3, r2
    5d9c:	bf14      	ite	ne
    5d9e:	2600      	movne	r6, #0
    5da0:	f006 0601 	andeq.w	r6, r6, #1
    5da4:	9b0c      	ldr	r3, [sp, #48]	; 0x30
    5da6:	fa5f f888 	uxtb.w	r8, r8
    5daa:	4604      	mov	r4, r0
    5dac:	9310      	str	r3, [sp, #64]	; 0x40
    5dae:	9b0d      	ldr	r3, [sp, #52]	; 0x34
    5db0:	e9cd 3911 	strd	r3, r9, [sp, #68]	; 0x44
    5db4:	9b0f      	ldr	r3, [sp, #60]	; 0x3c
    5db6:	9313      	str	r3, [sp, #76]	; 0x4c
    5db8:	9b07      	ldr	r3, [sp, #28]
    5dba:	3301      	adds	r3, #1
    5dbc:	9307      	str	r3, [sp, #28]
    5dbe:	e7c7      	b.n	5d50 <__dtoa_engine+0x1d4>
    5dc0:	1cb8      	adds	r0, r7, #2
    5dc2:	f148 0100 	adc.w	r1, r8, #0
    5dc6:	f000 f941 	bl	604c <__pow5Factor>
    5dca:	9b04      	ldr	r3, [sp, #16]
    5dcc:	4283      	cmp	r3, r0
    5dce:	bf8c      	ite	hi
    5dd0:	2000      	movhi	r0, #0
    5dd2:	2001      	movls	r0, #1
    5dd4:	ebb9 0000 	subs.w	r0, r9, r0
    5dd8:	f16a 0200 	sbc.w	r2, sl, #0
    5ddc:	e9cd 0210 	strd	r0, r2, [sp, #64]	; 0x40
    5de0:	2700      	movs	r7, #0
    5de2:	463e      	mov	r6, r7
    5de4:	e7a8      	b.n	5d38 <__dtoa_engine+0x1bc>
    5de6:	9b10      	ldr	r3, [sp, #64]	; 0x40
    5de8:	2701      	movs	r7, #1
    5dea:	9a11      	ldr	r2, [sp, #68]	; 0x44
    5dec:	3b01      	subs	r3, #1
    5dee:	f142 32ff 	adc.w	r2, r2, #4294967295	; 0xffffffff
    5df2:	e9cd 3210 	strd	r3, r2, [sp, #64]	; 0x40
    5df6:	e78a      	b.n	5d0e <__dtoa_engine+0x192>
    5df8:	f1b9 0f3e 	cmp.w	r9, #62	; 0x3e
    5dfc:	d8f0      	bhi.n	5de0 <__dtoa_engine+0x264>
    5dfe:	f04f 33ff 	mov.w	r3, #4294967295	; 0xffffffff
    5e02:	f1a9 0020 	sub.w	r0, r9, #32
    5e06:	f1c9 0120 	rsb	r1, r9, #32
    5e0a:	fa03 f209 	lsl.w	r2, r3, r9
    5e0e:	fa03 f000 	lsl.w	r0, r3, r0
    5e12:	fa23 f101 	lsr.w	r1, r3, r1
    5e16:	fa03 f309 	lsl.w	r3, r3, r9
    5e1a:	4302      	orrs	r2, r0
    5e1c:	ea27 0703 	bic.w	r7, r7, r3
    5e20:	430a      	orrs	r2, r1
    5e22:	ea28 0802 	bic.w	r8, r8, r2
    5e26:	ea57 0708 	orrs.w	r7, r7, r8
    5e2a:	bf0c      	ite	eq
    5e2c:	2701      	moveq	r7, #1
    5e2e:	2700      	movne	r7, #0
    5e30:	e76d      	b.n	5d0e <__dtoa_engine+0x192>
    5e32:	fb00 fc02 	mul.w	ip, r0, r2
    5e36:	3301      	adds	r3, #1
    5e38:	fba1 1200 	umull	r1, r2, r1, r0
    5e3c:	4462      	add	r2, ip
    5e3e:	428c      	cmp	r4, r1
    5e40:	eb75 0c02 	sbcs.w	ip, r5, r2
    5e44:	d2f5      	bcs.n	5e32 <__dtoa_engine+0x2b6>
    5e46:	9a04      	ldr	r2, [sp, #16]
    5e48:	f8dd b028 	ldr.w	fp, [sp, #40]	; 0x28
    5e4c:	4413      	add	r3, r2
    5e4e:	9a25      	ldr	r2, [sp, #148]	; 0x94
    5e50:	4413      	add	r3, r2
    5e52:	0fd2      	lsrs	r2, r2, #31
    5e54:	4293      	cmp	r3, r2
    5e56:	bfb8      	it	lt
    5e58:	4613      	movlt	r3, r2
    5e5a:	459b      	cmp	fp, r3
    5e5c:	bfa8      	it	ge
    5e5e:	469b      	movge	fp, r3
    5e60:	e770      	b.n	5d44 <__dtoa_engine+0x1c8>
    5e62:	210a      	movs	r1, #10
    5e64:	2200      	movs	r2, #0
    5e66:	2301      	movs	r3, #1
    5e68:	4608      	mov	r0, r1
    5e6a:	e7e8      	b.n	5e3e <__dtoa_engine+0x2c2>
    5e6c:	fb0a f003 	mul.w	r0, sl, r3
    5e70:	3101      	adds	r1, #1
    5e72:	fba2 230a 	umull	r2, r3, r2, sl
    5e76:	4403      	add	r3, r0
    5e78:	4294      	cmp	r4, r2
    5e7a:	eb75 0003 	sbcs.w	r0, r5, r3
    5e7e:	d2f5      	bcs.n	5e6c <__dtoa_engine+0x2f0>
    5e80:	4559      	cmp	r1, fp
    5e82:	dd11      	ble.n	5ea8 <__dtoa_engine+0x32c>
    5e84:	f1bb 0f00 	cmp.w	fp, #0
    5e88:	d102      	bne.n	5e90 <__dtoa_engine+0x314>
    5e8a:	ea54 0305 	orrs.w	r3, r4, r5
    5e8e:	d00b      	beq.n	5ea8 <__dtoa_engine+0x32c>
    5e90:	2301      	movs	r3, #1
    5e92:	9306      	str	r3, [sp, #24]
    5e94:	e771      	b.n	5d7a <__dtoa_engine+0x1fe>
    5e96:	220a      	movs	r2, #10
    5e98:	2300      	movs	r3, #0
    5e9a:	2101      	movs	r1, #1
    5e9c:	e7ec      	b.n	5e78 <__dtoa_engine+0x2fc>
    5e9e:	bf00      	nop
    5ea0:	fffffbcc 	.word	0xfffffbcc
    5ea4:	cccccccd 	.word	0xcccccccd
    5ea8:	2e00      	cmp	r6, #0
    5eaa:	d02f      	beq.n	5f0c <__dtoa_engine+0x390>
    5eac:	f04f 0a0a 	mov.w	sl, #10
    5eb0:	9b12      	ldr	r3, [sp, #72]	; 0x48
    5eb2:	9913      	ldr	r1, [sp, #76]	; 0x4c
    5eb4:	4618      	mov	r0, r3
    5eb6:	930d      	str	r3, [sp, #52]	; 0x34
    5eb8:	f7ff fe4c 	bl	5b54 <div10>
    5ebc:	9b0d      	ldr	r3, [sp, #52]	; 0x34
    5ebe:	fb0a f200 	mul.w	r2, sl, r0
    5ec2:	4681      	mov	r9, r0
    5ec4:	910c      	str	r1, [sp, #48]	; 0x30
    5ec6:	429a      	cmp	r2, r3
    5ec8:	d120      	bne.n	5f0c <__dtoa_engine+0x390>
    5eca:	f1b8 0f00 	cmp.w	r8, #0
    5ece:	bf14      	ite	ne
    5ed0:	2700      	movne	r7, #0
    5ed2:	f007 0701 	andeq.w	r7, r7, #1
    5ed6:	e9dd 0110 	ldrd	r0, r1, [sp, #64]	; 0x40
    5eda:	f7ff fe3b 	bl	5b54 <div10>
    5ede:	900e      	str	r0, [sp, #56]	; 0x38
    5ee0:	910d      	str	r1, [sp, #52]	; 0x34
    5ee2:	4620      	mov	r0, r4
    5ee4:	4629      	mov	r1, r5
    5ee6:	f7ff fe35 	bl	5b54 <div10>
    5eea:	9b0d      	ldr	r3, [sp, #52]	; 0x34
    5eec:	fb0a 4810 	mls	r8, sl, r0, r4
    5ef0:	9a0e      	ldr	r2, [sp, #56]	; 0x38
    5ef2:	4604      	mov	r4, r0
    5ef4:	460d      	mov	r5, r1
    5ef6:	fa5f f888 	uxtb.w	r8, r8
    5efa:	9210      	str	r2, [sp, #64]	; 0x40
    5efc:	e9cd 3911 	strd	r3, r9, [sp, #68]	; 0x44
    5f00:	9b0c      	ldr	r3, [sp, #48]	; 0x30
    5f02:	9313      	str	r3, [sp, #76]	; 0x4c
    5f04:	9b07      	ldr	r3, [sp, #28]
    5f06:	3301      	adds	r3, #1
    5f08:	9307      	str	r3, [sp, #28]
    5f0a:	e7d1      	b.n	5eb0 <__dtoa_engine+0x334>
    5f0c:	f8dd 9010 	ldr.w	r9, [sp, #16]
    5f10:	9b07      	ldr	r3, [sp, #28]
    5f12:	4499      	add	r9, r3
    5f14:	2f00      	cmp	r7, #0
    5f16:	d05d      	beq.n	5fd4 <__dtoa_engine+0x458>
    5f18:	f1b8 0f05 	cmp.w	r8, #5
    5f1c:	d15a      	bne.n	5fd4 <__dtoa_engine+0x458>
    5f1e:	f014 0301 	ands.w	r3, r4, #1
    5f22:	d14d      	bne.n	5fc0 <__dtoa_engine+0x444>
    5f24:	9a06      	ldr	r2, [sp, #24]
    5f26:	b932      	cbnz	r2, 5f36 <__dtoa_engine+0x3ba>
    5f28:	e9dd 2312 	ldrd	r2, r3, [sp, #72]	; 0x48
    5f2c:	429d      	cmp	r5, r3
    5f2e:	bf08      	it	eq
    5f30:	4294      	cmpeq	r4, r2
    5f32:	d062      	beq.n	5ffa <__dtoa_engine+0x47e>
    5f34:	9b06      	ldr	r3, [sp, #24]
    5f36:	1918      	adds	r0, r3, r4
    5f38:	f04f 040a 	mov.w	r4, #10
    5f3c:	f04f 0200 	mov.w	r2, #0
    5f40:	f04f 0601 	mov.w	r6, #1
    5f44:	f145 0100 	adc.w	r1, r5, #0
    5f48:	4625      	mov	r5, r4
    5f4a:	42a0      	cmp	r0, r4
    5f4c:	eb71 0702 	sbcs.w	r7, r1, r2
    5f50:	d256      	bcs.n	6000 <__dtoa_engine+0x484>
    5f52:	b1f3      	cbz	r3, 5f92 <__dtoa_engine+0x416>
    5f54:	45b3      	cmp	fp, r6
    5f56:	da1c      	bge.n	5f92 <__dtoa_engine+0x416>
    5f58:	9b0b      	ldr	r3, [sp, #44]	; 0x2c
    5f5a:	b16b      	cbz	r3, 5f78 <__dtoa_engine+0x3fc>
    5f5c:	eb06 0309 	add.w	r3, r6, r9
    5f60:	9a25      	ldr	r2, [sp, #148]	; 0x94
    5f62:	f8dd b028 	ldr.w	fp, [sp, #40]	; 0x28
    5f66:	4413      	add	r3, r2
    5f68:	2b01      	cmp	r3, #1
    5f6a:	bfb8      	it	lt
    5f6c:	2301      	movlt	r3, #1
    5f6e:	459b      	cmp	fp, r3
    5f70:	bfa8      	it	ge
    5f72:	469b      	movge	fp, r3
    5f74:	455e      	cmp	r6, fp
    5f76:	dd0c      	ble.n	5f92 <__dtoa_engine+0x416>
    5f78:	3005      	adds	r0, #5
    5f7a:	f109 0901 	add.w	r9, r9, #1
    5f7e:	f106 36ff 	add.w	r6, r6, #4294967295	; 0xffffffff
    5f82:	f04f 020a 	mov.w	r2, #10
    5f86:	f04f 0300 	mov.w	r3, #0
    5f8a:	f141 0100 	adc.w	r1, r1, #0
    5f8e:	f7fa fd01 	bl	994 <__aeabi_uldivmod>
    5f92:	455e      	cmp	r6, fp
    5f94:	fa0f f989 	sxth.w	r9, r9
    5f98:	9b05      	ldr	r3, [sp, #20]
    5f9a:	bfa8      	it	ge
    5f9c:	465e      	movge	r6, fp
    5f9e:	b236      	sxth	r6, r6
    5fa0:	44b1      	add	r9, r6
    5fa2:	f106 0805 	add.w	r8, r6, #5
    5fa6:	f109 37ff 	add.w	r7, r9, #4294967295	; 0xffffffff
    5faa:	4498      	add	r8, r3
    5fac:	f04f 0900 	mov.w	r9, #0
    5fb0:	45b1      	cmp	r9, r6
    5fb2:	db2c      	blt.n	600e <__dtoa_engine+0x492>
    5fb4:	9b05      	ldr	r3, [sp, #20]
    5fb6:	461a      	mov	r2, r3
    5fb8:	601f      	str	r7, [r3, #0]
    5fba:	9b09      	ldr	r3, [sp, #36]	; 0x24
    5fbc:	7113      	strb	r3, [r2, #4]
    5fbe:	e5fb      	b.n	5bb8 <__dtoa_engine+0x3c>
    5fc0:	9b06      	ldr	r3, [sp, #24]
    5fc2:	b92b      	cbnz	r3, 5fd0 <__dtoa_engine+0x454>
    5fc4:	e9dd 2312 	ldrd	r2, r3, [sp, #72]	; 0x48
    5fc8:	429d      	cmp	r5, r3
    5fca:	bf08      	it	eq
    5fcc:	4294      	cmpeq	r4, r2
    5fce:	d009      	beq.n	5fe4 <__dtoa_engine+0x468>
    5fd0:	2301      	movs	r3, #1
    5fd2:	e7b0      	b.n	5f36 <__dtoa_engine+0x3ba>
    5fd4:	9b06      	ldr	r3, [sp, #24]
    5fd6:	b953      	cbnz	r3, 5fee <__dtoa_engine+0x472>
    5fd8:	e9dd 2312 	ldrd	r2, r3, [sp, #72]	; 0x48
    5fdc:	429d      	cmp	r5, r3
    5fde:	bf08      	it	eq
    5fe0:	4294      	cmpeq	r4, r2
    5fe2:	d104      	bne.n	5fee <__dtoa_engine+0x472>
    5fe4:	9b08      	ldr	r3, [sp, #32]
    5fe6:	2b00      	cmp	r3, #0
    5fe8:	d1f2      	bne.n	5fd0 <__dtoa_engine+0x454>
    5fea:	2e00      	cmp	r6, #0
    5fec:	d0f0      	beq.n	5fd0 <__dtoa_engine+0x454>
    5fee:	f1b8 0f04 	cmp.w	r8, #4
    5ff2:	bf94      	ite	ls
    5ff4:	2300      	movls	r3, #0
    5ff6:	2301      	movhi	r3, #1
    5ff8:	e79d      	b.n	5f36 <__dtoa_engine+0x3ba>
    5ffa:	f04f 0804 	mov.w	r8, #4
    5ffe:	e7f1      	b.n	5fe4 <__dtoa_engine+0x468>
    6000:	fb05 f702 	mul.w	r7, r5, r2
    6004:	3601      	adds	r6, #1
    6006:	fba4 4205 	umull	r4, r2, r4, r5
    600a:	443a      	add	r2, r7
    600c:	e79d      	b.n	5f4a <__dtoa_engine+0x3ce>
    600e:	220a      	movs	r2, #10
    6010:	2300      	movs	r3, #0
    6012:	f7fa fcbf 	bl	994 <__aeabi_uldivmod>
    6016:	3230      	adds	r2, #48	; 0x30
    6018:	f109 0901 	add.w	r9, r9, #1
    601c:	f808 2d01 	strb.w	r2, [r8, #-1]!
    6020:	e7c6      	b.n	5fb0 <__dtoa_engine+0x434>
    6022:	bf00      	nop

00006024 <__log10Pow2>:
    6024:	4b01      	ldr	r3, [pc, #4]	; (602c <__log10Pow2+0x8>)
    6026:	4358      	muls	r0, r3
    6028:	0c80      	lsrs	r0, r0, #18
    602a:	4770      	bx	lr
    602c:	00013441 	.word	0x00013441

00006030 <__log10Pow5>:
    6030:	4b01      	ldr	r3, [pc, #4]	; (6038 <__log10Pow5+0x8>)
    6032:	4358      	muls	r0, r3
    6034:	0d00      	lsrs	r0, r0, #20
    6036:	4770      	bx	lr
    6038:	000b2efb 	.word	0x000b2efb

0000603c <__pow5bits>:
    603c:	4b02      	ldr	r3, [pc, #8]	; (6048 <__pow5bits+0xc>)
    603e:	4358      	muls	r0, r3
    6040:	0cc0      	lsrs	r0, r0, #19
    6042:	3001      	adds	r0, #1
    6044:	4770      	bx	lr
    6046:	bf00      	nop
    6048:	0012934f 	.word	0x0012934f

0000604c <__pow5Factor>:
    604c:	b570      	push	{r4, r5, r6, lr}
    604e:	4603      	mov	r3, r0
    6050:	4a09      	ldr	r2, [pc, #36]	; (6078 <__pow5Factor+0x2c>)
    6052:	2000      	movs	r0, #0
    6054:	f04f 36cc 	mov.w	r6, #3435973836	; 0xcccccccc
    6058:	f04f 3533 	mov.w	r5, #858993459	; 0x33333333
    605c:	fb06 f403 	mul.w	r4, r6, r3
    6060:	fb02 4401 	mla	r4, r2, r1, r4
    6064:	fba3 3102 	umull	r3, r1, r3, r2
    6068:	4421      	add	r1, r4
    606a:	429d      	cmp	r5, r3
    606c:	eb75 0401 	sbcs.w	r4, r5, r1
    6070:	d301      	bcc.n	6076 <__pow5Factor+0x2a>
    6072:	3001      	adds	r0, #1
    6074:	e7f2      	b.n	605c <__pow5Factor+0x10>
    6076:	bd70      	pop	{r4, r5, r6, pc}
    6078:	cccccccd 	.word	0xcccccccd

0000607c <__double_computePow5>:
    607c:	231a      	movs	r3, #26
    607e:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    6082:	fbb0 faf3 	udiv	sl, r0, r3
    6086:	4e33      	ldr	r6, [pc, #204]	; (6154 <__double_computePow5+0xd8>)
    6088:	fb03 031a 	mls	r3, r3, sl, r0
    608c:	b089      	sub	sp, #36	; 0x24
    608e:	4604      	mov	r4, r0
    6090:	460d      	mov	r5, r1
    6092:	eb06 160a 	add.w	r6, r6, sl, lsl #4
    6096:	b953      	cbnz	r3, 60ae <__double_computePow5+0x32>
    6098:	e9d6 2300 	ldrd	r2, r3, [r6]
    609c:	e9c1 2300 	strd	r2, r3, [r1]
    60a0:	e9d6 0102 	ldrd	r0, r1, [r6, #8]
    60a4:	e9c5 0102 	strd	r0, r1, [r5, #8]
    60a8:	b009      	add	sp, #36	; 0x24
    60aa:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    60ae:	4a2a      	ldr	r2, [pc, #168]	; (6158 <__double_computePow5+0xdc>)
    60b0:	eb02 03c3 	add.w	r3, r2, r3, lsl #3
    60b4:	e9d3 8900 	ldrd	r8, r9, [r3]
    60b8:	ab04      	add	r3, sp, #16
    60ba:	4640      	mov	r0, r8
    60bc:	4649      	mov	r1, r9
    60be:	9300      	str	r3, [sp, #0]
    60c0:	e9d6 2302 	ldrd	r2, r3, [r6, #8]
    60c4:	f001 f9a7 	bl	7416 <__umul128>
    60c8:	ab06      	add	r3, sp, #24
    60ca:	4683      	mov	fp, r0
    60cc:	460f      	mov	r7, r1
    60ce:	4640      	mov	r0, r8
    60d0:	4649      	mov	r1, r9
    60d2:	9300      	str	r3, [sp, #0]
    60d4:	e9d6 2300 	ldrd	r2, r3, [r6]
    60d8:	f001 f99d 	bl	7416 <__umul128>
    60dc:	2300      	movs	r3, #0
    60de:	4681      	mov	r9, r0
    60e0:	e9dd 6206 	ldrd	r6, r2, [sp, #24]
    60e4:	eb16 060b 	adds.w	r6, r6, fp
    60e8:	eb52 0807 	adcs.w	r8, r2, r7
    60ec:	bf28      	it	cs
    60ee:	2301      	movcs	r3, #1
    60f0:	b133      	cbz	r3, 6100 <__double_computePow5+0x84>
    60f2:	9b04      	ldr	r3, [sp, #16]
    60f4:	9a05      	ldr	r2, [sp, #20]
    60f6:	3301      	adds	r3, #1
    60f8:	f142 0200 	adc.w	r2, r2, #0
    60fc:	e9cd 3204 	strd	r3, r2, [sp, #16]
    6100:	4620      	mov	r0, r4
    6102:	9103      	str	r1, [sp, #12]
    6104:	f7ff ff9a 	bl	603c <__pow5bits>
    6108:	4607      	mov	r7, r0
    610a:	201a      	movs	r0, #26
    610c:	fb00 f00a 	mul.w	r0, r0, sl
    6110:	f7ff ff94 	bl	603c <__pow5bits>
    6114:	1a3f      	subs	r7, r7, r0
    6116:	4632      	mov	r2, r6
    6118:	4643      	mov	r3, r8
    611a:	4648      	mov	r0, r9
    611c:	9903      	ldr	r1, [sp, #12]
    611e:	9700      	str	r7, [sp, #0]
    6120:	f001 f994 	bl	744c <__shiftright128>
    6124:	4a0d      	ldr	r2, [pc, #52]	; (615c <__double_computePow5+0xe0>)
    6126:	ea4f 1c14 	mov.w	ip, r4, lsr #4
    612a:	0064      	lsls	r4, r4, #1
    612c:	f004 031e 	and.w	r3, r4, #30
    6130:	f852 402c 	ldr.w	r4, [r2, ip, lsl #2]
    6134:	40dc      	lsrs	r4, r3
    6136:	f004 0403 	and.w	r4, r4, #3
    613a:	1824      	adds	r4, r4, r0
    613c:	4630      	mov	r0, r6
    613e:	f141 0100 	adc.w	r1, r1, #0
    6142:	e9dd 2304 	ldrd	r2, r3, [sp, #16]
    6146:	e9c5 4100 	strd	r4, r1, [r5]
    614a:	4641      	mov	r1, r8
    614c:	9700      	str	r7, [sp, #0]
    614e:	f001 f97d 	bl	744c <__shiftright128>
    6152:	e7a7      	b.n	60a4 <__double_computePow5+0x28>
    6154:	000079b8 	.word	0x000079b8
    6158:	000078e8 	.word	0x000078e8
    615c:	00007d4c 	.word	0x00007d4c

00006160 <__double_computeInvPow5>:
    6160:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    6164:	271a      	movs	r7, #26
    6166:	f100 0519 	add.w	r5, r0, #25
    616a:	f8df a0e0 	ldr.w	sl, [pc, #224]	; 624c <__double_computeInvPow5+0xec>
    616e:	b089      	sub	sp, #36	; 0x24
    6170:	4604      	mov	r4, r0
    6172:	460e      	mov	r6, r1
    6174:	fbb5 f5f7 	udiv	r5, r5, r7
    6178:	436f      	muls	r7, r5
    617a:	ea4f 1b05 	mov.w	fp, r5, lsl #4
    617e:	eb0a 1505 	add.w	r5, sl, r5, lsl #4
    6182:	1a3a      	subs	r2, r7, r0
    6184:	d10a      	bne.n	619c <__double_computeInvPow5+0x3c>
    6186:	e9d5 2300 	ldrd	r2, r3, [r5]
    618a:	e9c1 2300 	strd	r2, r3, [r1]
    618e:	e9d5 0102 	ldrd	r0, r1, [r5, #8]
    6192:	e9c6 0102 	strd	r0, r1, [r6, #8]
    6196:	b009      	add	sp, #36	; 0x24
    6198:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    619c:	4b2c      	ldr	r3, [pc, #176]	; (6250 <__double_computeInvPow5+0xf0>)
    619e:	eb03 03c2 	add.w	r3, r3, r2, lsl #3
    61a2:	e9d3 8900 	ldrd	r8, r9, [r3]
    61a6:	ab04      	add	r3, sp, #16
    61a8:	4640      	mov	r0, r8
    61aa:	4649      	mov	r1, r9
    61ac:	9300      	str	r3, [sp, #0]
    61ae:	e9d5 2302 	ldrd	r2, r3, [r5, #8]
    61b2:	f001 f930 	bl	7416 <__umul128>
    61b6:	f85a 200b 	ldr.w	r2, [sl, fp]
    61ba:	686b      	ldr	r3, [r5, #4]
    61bc:	3a01      	subs	r2, #1
    61be:	e9cd 0102 	strd	r0, r1, [sp, #8]
    61c2:	a906      	add	r1, sp, #24
    61c4:	f163 0300 	sbc.w	r3, r3, #0
    61c8:	4640      	mov	r0, r8
    61ca:	9100      	str	r1, [sp, #0]
    61cc:	4649      	mov	r1, r9
    61ce:	f001 f922 	bl	7416 <__umul128>
    61d2:	468a      	mov	sl, r1
    61d4:	9902      	ldr	r1, [sp, #8]
    61d6:	2300      	movs	r3, #0
    61d8:	4681      	mov	r9, r0
    61da:	e9dd 5206 	ldrd	r5, r2, [sp, #24]
    61de:	186d      	adds	r5, r5, r1
    61e0:	9903      	ldr	r1, [sp, #12]
    61e2:	eb52 0801 	adcs.w	r8, r2, r1
    61e6:	bf28      	it	cs
    61e8:	2301      	movcs	r3, #1
    61ea:	b133      	cbz	r3, 61fa <__double_computeInvPow5+0x9a>
    61ec:	9b04      	ldr	r3, [sp, #16]
    61ee:	9a05      	ldr	r2, [sp, #20]
    61f0:	3301      	adds	r3, #1
    61f2:	f142 0200 	adc.w	r2, r2, #0
    61f6:	e9cd 3204 	strd	r3, r2, [sp, #16]
    61fa:	4638      	mov	r0, r7
    61fc:	f7ff ff1e 	bl	603c <__pow5bits>
    6200:	4607      	mov	r7, r0
    6202:	4620      	mov	r0, r4
    6204:	f7ff ff1a 	bl	603c <__pow5bits>
    6208:	1a3f      	subs	r7, r7, r0
    620a:	462a      	mov	r2, r5
    620c:	4643      	mov	r3, r8
    620e:	4648      	mov	r0, r9
    6210:	4651      	mov	r1, sl
    6212:	9700      	str	r7, [sp, #0]
    6214:	f001 f91a 	bl	744c <__shiftright128>
    6218:	4a0e      	ldr	r2, [pc, #56]	; (6254 <__double_computeInvPow5+0xf4>)
    621a:	ea4f 1c14 	mov.w	ip, r4, lsr #4
    621e:	0064      	lsls	r4, r4, #1
    6220:	f004 031e 	and.w	r3, r4, #30
    6224:	f852 402c 	ldr.w	r4, [r2, ip, lsl #2]
    6228:	40dc      	lsrs	r4, r3
    622a:	f004 0403 	and.w	r4, r4, #3
    622e:	3401      	adds	r4, #1
    6230:	1824      	adds	r4, r4, r0
    6232:	4628      	mov	r0, r5
    6234:	f141 0100 	adc.w	r1, r1, #0
    6238:	e9dd 2304 	ldrd	r2, r3, [sp, #16]
    623c:	e9c6 4100 	strd	r4, r1, [r6]
    6240:	4641      	mov	r1, r8
    6242:	9700      	str	r7, [sp, #0]
    6244:	f001 f902 	bl	744c <__shiftright128>
    6248:	e7a3      	b.n	6192 <__double_computeInvPow5+0x32>
    624a:	bf00      	nop
    624c:	00007a88 	.word	0x00007a88
    6250:	000078e8 	.word	0x000078e8
    6254:	00007da0 	.word	0x00007da0

00006258 <_OffsetAbsSyms>:
    6258:	4770      	bx	lr

0000625a <sensor_channel_get>:
    625a:	6883      	ldr	r3, [r0, #8]
    625c:	691b      	ldr	r3, [r3, #16]
    625e:	4718      	bx	r3

00006260 <chunk_field>:
    6260:	6883      	ldr	r3, [r0, #8]
    6262:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    6266:	f5b3 4f00 	cmp.w	r3, #32768	; 0x8000
    626a:	bf2c      	ite	cs
    626c:	f851 0022 	ldrcs.w	r0, [r1, r2, lsl #2]
    6270:	f831 0012 	ldrhcc.w	r0, [r1, r2, lsl #1]
    6274:	4770      	bx	lr

00006276 <chunk_set>:
    6276:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    627a:	6880      	ldr	r0, [r0, #8]
    627c:	f5b0 4f00 	cmp.w	r0, #32768	; 0x8000
    6280:	bf2c      	ite	cs
    6282:	f841 3022 	strcs.w	r3, [r1, r2, lsl #2]
    6286:	f821 3012 	strhcc.w	r3, [r1, r2, lsl #1]
    628a:	4770      	bx	lr

0000628c <chunk_size>:
    628c:	2201      	movs	r2, #1
    628e:	b508      	push	{r3, lr}
    6290:	f7ff ffe6 	bl	6260 <chunk_field>
    6294:	40d0      	lsrs	r0, r2
    6296:	bd08      	pop	{r3, pc}

00006298 <set_chunk_used>:
    6298:	6883      	ldr	r3, [r0, #8]
    629a:	eb00 01c1 	add.w	r1, r0, r1, lsl #3
    629e:	f5b3 4f00 	cmp.w	r3, #32768	; 0x8000
    62a2:	d308      	bcc.n	62b6 <set_chunk_used+0x1e>
    62a4:	684b      	ldr	r3, [r1, #4]
    62a6:	b11a      	cbz	r2, 62b0 <set_chunk_used+0x18>
    62a8:	f043 0301 	orr.w	r3, r3, #1
    62ac:	604b      	str	r3, [r1, #4]
    62ae:	4770      	bx	lr
    62b0:	f023 0301 	bic.w	r3, r3, #1
    62b4:	e7fa      	b.n	62ac <set_chunk_used+0x14>
    62b6:	884b      	ldrh	r3, [r1, #2]
    62b8:	b11a      	cbz	r2, 62c2 <set_chunk_used+0x2a>
    62ba:	f043 0301 	orr.w	r3, r3, #1
    62be:	804b      	strh	r3, [r1, #2]
    62c0:	4770      	bx	lr
    62c2:	f023 0301 	bic.w	r3, r3, #1
    62c6:	e7fa      	b.n	62be <set_chunk_used+0x26>

000062c8 <set_chunk_size>:
    62c8:	0053      	lsls	r3, r2, #1
    62ca:	2201      	movs	r2, #1
    62cc:	f7ff bfd3 	b.w	6276 <chunk_set>

000062d0 <bucket_idx.isra.0>:
    62d0:	f5b0 4f00 	cmp.w	r0, #32768	; 0x8000
    62d4:	bf34      	ite	cc
    62d6:	2304      	movcc	r3, #4
    62d8:	2308      	movcs	r3, #8
    62da:	1c48      	adds	r0, r1, #1
    62dc:	3308      	adds	r3, #8
    62de:	eba0 00d3 	sub.w	r0, r0, r3, lsr #3
    62e2:	fab0 f080 	clz	r0, r0
    62e6:	f1c0 001f 	rsb	r0, r0, #31
    62ea:	4770      	bx	lr

000062ec <free_list_add>:
    62ec:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    62f0:	460d      	mov	r5, r1
    62f2:	6886      	ldr	r6, [r0, #8]
    62f4:	4604      	mov	r4, r0
    62f6:	f7ff ffc9 	bl	628c <chunk_size>
    62fa:	f5b6 4f00 	cmp.w	r6, #32768	; 0x8000
    62fe:	4601      	mov	r1, r0
    6300:	d301      	bcc.n	6306 <free_list_add+0x1a>
    6302:	2801      	cmp	r0, #1
    6304:	d032      	beq.n	636c <free_list_add+0x80>
    6306:	4630      	mov	r0, r6
    6308:	f7ff ffe2 	bl	62d0 <bucket_idx.isra.0>
    630c:	eb04 0180 	add.w	r1, r4, r0, lsl #2
    6310:	690e      	ldr	r6, [r1, #16]
    6312:	b996      	cbnz	r6, 633a <free_list_add+0x4e>
    6314:	2201      	movs	r2, #1
    6316:	68e3      	ldr	r3, [r4, #12]
    6318:	4082      	lsls	r2, r0
    631a:	4313      	orrs	r3, r2
    631c:	60e3      	str	r3, [r4, #12]
    631e:	2202      	movs	r2, #2
    6320:	610d      	str	r5, [r1, #16]
    6322:	462b      	mov	r3, r5
    6324:	4629      	mov	r1, r5
    6326:	4620      	mov	r0, r4
    6328:	f7ff ffa5 	bl	6276 <chunk_set>
    632c:	2203      	movs	r2, #3
    632e:	4629      	mov	r1, r5
    6330:	4620      	mov	r0, r4
    6332:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    6336:	f7ff bf9e 	b.w	6276 <chunk_set>
    633a:	2202      	movs	r2, #2
    633c:	4631      	mov	r1, r6
    633e:	4620      	mov	r0, r4
    6340:	f7ff ff8e 	bl	6260 <chunk_field>
    6344:	4607      	mov	r7, r0
    6346:	4603      	mov	r3, r0
    6348:	4629      	mov	r1, r5
    634a:	4620      	mov	r0, r4
    634c:	f7ff ff93 	bl	6276 <chunk_set>
    6350:	2203      	movs	r2, #3
    6352:	4633      	mov	r3, r6
    6354:	4629      	mov	r1, r5
    6356:	4620      	mov	r0, r4
    6358:	f7ff ff8d 	bl	6276 <chunk_set>
    635c:	4639      	mov	r1, r7
    635e:	462b      	mov	r3, r5
    6360:	4620      	mov	r0, r4
    6362:	f7ff ff88 	bl	6276 <chunk_set>
    6366:	2202      	movs	r2, #2
    6368:	4631      	mov	r1, r6
    636a:	e7e1      	b.n	6330 <free_list_add+0x44>
    636c:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

00006370 <sys_heap_init>:
    6370:	f5b2 2f80 	cmp.w	r2, #262144	; 0x40000
    6374:	bf2c      	ite	cs
    6376:	2308      	movcs	r3, #8
    6378:	2304      	movcc	r3, #4
    637a:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    637e:	2600      	movs	r6, #0
    6380:	1ad2      	subs	r2, r2, r3
    6382:	188c      	adds	r4, r1, r2
    6384:	1dcd      	adds	r5, r1, #7
    6386:	f025 0507 	bic.w	r5, r5, #7
    638a:	f024 0407 	bic.w	r4, r4, #7
    638e:	1b64      	subs	r4, r4, r5
    6390:	08e4      	lsrs	r4, r4, #3
    6392:	6005      	str	r5, [r0, #0]
    6394:	4621      	mov	r1, r4
    6396:	4620      	mov	r0, r4
    6398:	60ac      	str	r4, [r5, #8]
    639a:	60ee      	str	r6, [r5, #12]
    639c:	f7ff ff98 	bl	62d0 <bucket_idx.isra.0>
    63a0:	1d42      	adds	r2, r0, #5
    63a2:	0092      	lsls	r2, r2, #2
    63a4:	3001      	adds	r0, #1
    63a6:	f102 0707 	add.w	r7, r2, #7
    63aa:	ea4f 07d7 	mov.w	r7, r7, lsr #3
    63ae:	4631      	mov	r1, r6
    63b0:	f1a2 0210 	sub.w	r2, r2, #16
    63b4:	f105 0010 	add.w	r0, r5, #16
    63b8:	bfb8      	it	lt
    63ba:	4632      	movlt	r2, r6
    63bc:	f000 ff36 	bl	722c <memset>
    63c0:	463a      	mov	r2, r7
    63c2:	4631      	mov	r1, r6
    63c4:	4628      	mov	r0, r5
    63c6:	f7ff ff7f 	bl	62c8 <set_chunk_size>
    63ca:	4633      	mov	r3, r6
    63cc:	4632      	mov	r2, r6
    63ce:	4631      	mov	r1, r6
    63d0:	4628      	mov	r0, r5
    63d2:	f7ff ff50 	bl	6276 <chunk_set>
    63d6:	eba4 0807 	sub.w	r8, r4, r7
    63da:	4628      	mov	r0, r5
    63dc:	4631      	mov	r1, r6
    63de:	2201      	movs	r2, #1
    63e0:	f7ff ff5a 	bl	6298 <set_chunk_used>
    63e4:	4642      	mov	r2, r8
    63e6:	4639      	mov	r1, r7
    63e8:	f7ff ff6e 	bl	62c8 <set_chunk_size>
    63ec:	463b      	mov	r3, r7
    63ee:	4632      	mov	r2, r6
    63f0:	4639      	mov	r1, r7
    63f2:	4628      	mov	r0, r5
    63f4:	f7ff ff3f 	bl	6276 <chunk_set>
    63f8:	4621      	mov	r1, r4
    63fa:	4628      	mov	r0, r5
    63fc:	f7ff ff64 	bl	62c8 <set_chunk_size>
    6400:	4643      	mov	r3, r8
    6402:	4632      	mov	r2, r6
    6404:	4621      	mov	r1, r4
    6406:	4628      	mov	r0, r5
    6408:	f7ff ff35 	bl	6276 <chunk_set>
    640c:	4621      	mov	r1, r4
    640e:	4628      	mov	r0, r5
    6410:	2201      	movs	r2, #1
    6412:	f7ff ff41 	bl	6298 <set_chunk_used>
    6416:	4639      	mov	r1, r7
    6418:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    641c:	f7ff bf66 	b.w	62ec <free_list_add>

00006420 <arch_printk_char_out>:
    6420:	2000      	movs	r0, #0
    6422:	4770      	bx	lr

00006424 <printk>:
    6424:	b40f      	push	{r0, r1, r2, r3}
    6426:	b507      	push	{r0, r1, r2, lr}
    6428:	a904      	add	r1, sp, #16
    642a:	f851 0b04 	ldr.w	r0, [r1], #4
    642e:	9101      	str	r1, [sp, #4]
    6430:	f7fa fd50 	bl	ed4 <vprintk>
    6434:	b003      	add	sp, #12
    6436:	f85d eb04 	ldr.w	lr, [sp], #4
    643a:	b004      	add	sp, #16
    643c:	4770      	bx	lr

0000643e <process_recheck>:
    643e:	8b03      	ldrh	r3, [r0, #24]
    6440:	f013 0307 	ands.w	r3, r3, #7
    6444:	d105      	bne.n	6452 <process_recheck+0x14>
    6446:	6803      	ldr	r3, [r0, #0]
    6448:	2b00      	cmp	r3, #0
    644a:	bf0c      	ite	eq
    644c:	2000      	moveq	r0, #0
    644e:	2003      	movne	r0, #3
    6450:	4770      	bx	lr
    6452:	2b02      	cmp	r3, #2
    6454:	d105      	bne.n	6462 <process_recheck+0x24>
    6456:	8b40      	ldrh	r0, [r0, #26]
    6458:	fab0 f080 	clz	r0, r0
    645c:	0940      	lsrs	r0, r0, #5
    645e:	0080      	lsls	r0, r0, #2
    6460:	4770      	bx	lr
    6462:	2b01      	cmp	r3, #1
    6464:	d105      	bne.n	6472 <process_recheck+0x34>
    6466:	6803      	ldr	r3, [r0, #0]
    6468:	2b00      	cmp	r3, #0
    646a:	bf0c      	ite	eq
    646c:	2000      	moveq	r0, #0
    646e:	2005      	movne	r0, #5
    6470:	4770      	bx	lr
    6472:	2000      	movs	r0, #0
    6474:	4770      	bx	lr

00006476 <validate_args>:
    6476:	b510      	push	{r4, lr}
    6478:	460c      	mov	r4, r1
    647a:	b100      	cbz	r0, 647e <validate_args+0x8>
    647c:	b911      	cbnz	r1, 6484 <validate_args+0xe>
    647e:	f06f 0015 	mvn.w	r0, #21
    6482:	bd10      	pop	{r4, pc}
    6484:	1d08      	adds	r0, r1, #4
    6486:	f000 f893 	bl	65b0 <sys_notify_validate>
    648a:	2800      	cmp	r0, #0
    648c:	d1f9      	bne.n	6482 <validate_args+0xc>
    648e:	68a3      	ldr	r3, [r4, #8]
    6490:	2b03      	cmp	r3, #3
    6492:	d9f6      	bls.n	6482 <validate_args+0xc>
    6494:	e7f3      	b.n	647e <validate_args+0x8>

00006496 <notify_one>:
    6496:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    649a:	460d      	mov	r5, r1
    649c:	4607      	mov	r7, r0
    649e:	4619      	mov	r1, r3
    64a0:	1d28      	adds	r0, r5, #4
    64a2:	4690      	mov	r8, r2
    64a4:	461e      	mov	r6, r3
    64a6:	f000 f894 	bl	65d2 <sys_notify_finalize>
    64aa:	4604      	mov	r4, r0
    64ac:	b138      	cbz	r0, 64be <notify_one+0x28>
    64ae:	4633      	mov	r3, r6
    64b0:	4642      	mov	r2, r8
    64b2:	4629      	mov	r1, r5
    64b4:	4638      	mov	r0, r7
    64b6:	46a4      	mov	ip, r4
    64b8:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
    64bc:	4760      	bx	ip
    64be:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

000064c2 <transition_complete>:
    64c2:	b410      	push	{r4}
    64c4:	f3ef 8211 	mrs	r2, BASEPRI
    64c8:	2420      	movs	r4, #32
    64ca:	f384 8812 	msr	BASEPRI_MAX, r4
    64ce:	f3bf 8f6f 	isb	sy
    64d2:	6141      	str	r1, [r0, #20]
    64d4:	bc10      	pop	{r4}
    64d6:	2101      	movs	r1, #1
    64d8:	f7fa bd2e 	b.w	f38 <process_event>

000064dc <onoff_manager_init>:
    64dc:	b538      	push	{r3, r4, r5, lr}
    64de:	460c      	mov	r4, r1
    64e0:	4605      	mov	r5, r0
    64e2:	b158      	cbz	r0, 64fc <onoff_manager_init+0x20>
    64e4:	b151      	cbz	r1, 64fc <onoff_manager_init+0x20>
    64e6:	680b      	ldr	r3, [r1, #0]
    64e8:	b143      	cbz	r3, 64fc <onoff_manager_init+0x20>
    64ea:	684b      	ldr	r3, [r1, #4]
    64ec:	b133      	cbz	r3, 64fc <onoff_manager_init+0x20>
    64ee:	221c      	movs	r2, #28
    64f0:	2100      	movs	r1, #0
    64f2:	f000 fe9b 	bl	722c <memset>
    64f6:	2000      	movs	r0, #0
    64f8:	612c      	str	r4, [r5, #16]
    64fa:	bd38      	pop	{r3, r4, r5, pc}
    64fc:	f06f 0015 	mvn.w	r0, #21
    6500:	e7fb      	b.n	64fa <onoff_manager_init+0x1e>

00006502 <onoff_request>:
    6502:	b570      	push	{r4, r5, r6, lr}
    6504:	4605      	mov	r5, r0
    6506:	460e      	mov	r6, r1
    6508:	f7ff ffb5 	bl	6476 <validate_args>
    650c:	1e04      	subs	r4, r0, #0
    650e:	db14      	blt.n	653a <onoff_request+0x38>
    6510:	f3ef 8211 	mrs	r2, BASEPRI
    6514:	2320      	movs	r3, #32
    6516:	f383 8812 	msr	BASEPRI_MAX, r3
    651a:	f3bf 8f6f 	isb	sy
    651e:	f64f 71ff 	movw	r1, #65535	; 0xffff
    6522:	8b6b      	ldrh	r3, [r5, #26]
    6524:	8b2c      	ldrh	r4, [r5, #24]
    6526:	428b      	cmp	r3, r1
    6528:	f004 0407 	and.w	r4, r4, #7
    652c:	d107      	bne.n	653e <onoff_request+0x3c>
    652e:	f382 8811 	msr	BASEPRI, r2
    6532:	f3bf 8f6f 	isb	sy
    6536:	f06f 040a 	mvn.w	r4, #10
    653a:	4620      	mov	r0, r4
    653c:	bd70      	pop	{r4, r5, r6, pc}
    653e:	2c02      	cmp	r4, #2
    6540:	d10c      	bne.n	655c <onoff_request+0x5a>
    6542:	3301      	adds	r3, #1
    6544:	836b      	strh	r3, [r5, #26]
    6546:	f382 8811 	msr	BASEPRI, r2
    654a:	f3bf 8f6f 	isb	sy
    654e:	2300      	movs	r3, #0
    6550:	4622      	mov	r2, r4
    6552:	4631      	mov	r1, r6
    6554:	4628      	mov	r0, r5
    6556:	f7ff ff9e 	bl	6496 <notify_one>
    655a:	e7ee      	b.n	653a <onoff_request+0x38>
    655c:	2c06      	cmp	r4, #6
    655e:	d814      	bhi.n	658a <onoff_request+0x88>
    6560:	e8df f004 	tbb	[pc, r4]
    6564:	13131304 	.word	0x13131304
    6568:	1a04      	.short	0x1a04
    656a:	04          	.byte	0x04
    656b:	00          	.byte	0x00
    656c:	2300      	movs	r3, #0
    656e:	6033      	str	r3, [r6, #0]
    6570:	686b      	ldr	r3, [r5, #4]
    6572:	b93b      	cbnz	r3, 6584 <onoff_request+0x82>
    6574:	e9c5 6600 	strd	r6, r6, [r5]
    6578:	b9ac      	cbnz	r4, 65a6 <onoff_request+0xa4>
    657a:	2102      	movs	r1, #2
    657c:	4628      	mov	r0, r5
    657e:	f7fa fcdb 	bl	f38 <process_event>
    6582:	e7da      	b.n	653a <onoff_request+0x38>
    6584:	601e      	str	r6, [r3, #0]
    6586:	606e      	str	r6, [r5, #4]
    6588:	e7f6      	b.n	6578 <onoff_request+0x76>
    658a:	f382 8811 	msr	BASEPRI, r2
    658e:	f3bf 8f6f 	isb	sy
    6592:	f06f 0404 	mvn.w	r4, #4
    6596:	e7d0      	b.n	653a <onoff_request+0x38>
    6598:	f382 8811 	msr	BASEPRI, r2
    659c:	f3bf 8f6f 	isb	sy
    65a0:	f06f 0485 	mvn.w	r4, #133	; 0x85
    65a4:	e7c9      	b.n	653a <onoff_request+0x38>
    65a6:	f382 8811 	msr	BASEPRI, r2
    65aa:	f3bf 8f6f 	isb	sy
    65ae:	e7c4      	b.n	653a <onoff_request+0x38>

000065b0 <sys_notify_validate>:
    65b0:	4603      	mov	r3, r0
    65b2:	b158      	cbz	r0, 65cc <sys_notify_validate+0x1c>
    65b4:	6842      	ldr	r2, [r0, #4]
    65b6:	f002 0203 	and.w	r2, r2, #3
    65ba:	2a01      	cmp	r2, #1
    65bc:	d003      	beq.n	65c6 <sys_notify_validate+0x16>
    65be:	2a03      	cmp	r2, #3
    65c0:	d104      	bne.n	65cc <sys_notify_validate+0x1c>
    65c2:	6802      	ldr	r2, [r0, #0]
    65c4:	b112      	cbz	r2, 65cc <sys_notify_validate+0x1c>
    65c6:	2000      	movs	r0, #0
    65c8:	6098      	str	r0, [r3, #8]
    65ca:	4770      	bx	lr
    65cc:	f06f 0015 	mvn.w	r0, #21
    65d0:	4770      	bx	lr

000065d2 <sys_notify_finalize>:
    65d2:	6842      	ldr	r2, [r0, #4]
    65d4:	4603      	mov	r3, r0
    65d6:	f002 0203 	and.w	r2, r2, #3
    65da:	2a03      	cmp	r2, #3
    65dc:	f04f 0200 	mov.w	r2, #0
    65e0:	6081      	str	r1, [r0, #8]
    65e2:	bf14      	ite	ne
    65e4:	4610      	movne	r0, r2
    65e6:	6800      	ldreq	r0, [r0, #0]
    65e8:	605a      	str	r2, [r3, #4]
    65ea:	4770      	bx	lr

000065ec <_ConfigAbsSyms>:
    65ec:	4770      	bx	lr

000065ee <z_arm_fatal_error>:
    65ee:	2801      	cmp	r0, #1
    65f0:	d101      	bne.n	65f6 <z_arm_fatal_error+0x8>
    65f2:	f3ef 8305 	mrs	r3, IPSR
    65f6:	f7fd be97 	b.w	4328 <z_fatal_error>

000065fa <z_do_kernel_oops>:
    65fa:	4601      	mov	r1, r0
    65fc:	6800      	ldr	r0, [r0, #0]
    65fe:	f7ff bff6 	b.w	65ee <z_arm_fatal_error>

00006602 <z_arm_nmi>:
    6602:	b508      	push	{r3, lr}
    6604:	f7fa fdac 	bl	1160 <z_SysNmiOnReset>
    6608:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
    660c:	f7fa bdcc 	b.w	11a8 <z_arm_exc_exit>

00006610 <z_irq_spurious>:
    6610:	2100      	movs	r1, #0
    6612:	2001      	movs	r0, #1
    6614:	f7ff bfeb 	b.w	65ee <z_arm_fatal_error>

00006618 <configure_builtin_stack_guard>:
    6618:	6e03      	ldr	r3, [r0, #96]	; 0x60
    661a:	f383 880b 	msr	PSPLIM, r3
    661e:	4770      	bx	lr

00006620 <arch_irq_unlock_outlined>:
    6620:	b661      	cpsie	f
    6622:	b662      	cpsie	i
    6624:	f380 8811 	msr	BASEPRI, r0
    6628:	f3bf 8f6f 	isb	sy
    662c:	4770      	bx	lr

0000662e <arch_cpu_idle>:
    662e:	b508      	push	{r3, lr}
    6630:	b672      	cpsid	i
    6632:	2300      	movs	r3, #0
    6634:	f383 8811 	msr	BASEPRI, r3
    6638:	f3bf 8f6f 	isb	sy
    663c:	f7fb fafc 	bl	1c38 <z_arm_on_enter_cpu_idle>
    6640:	b150      	cbz	r0, 6658 <arch_cpu_idle+0x2a>
    6642:	f3bf 8f4f 	dsb	sy
    6646:	bf30      	wfi
    6648:	bf00      	nop
    664a:	bf00      	nop
    664c:	bf00      	nop
    664e:	bf00      	nop
    6650:	bf00      	nop
    6652:	bf00      	nop
    6654:	bf00      	nop
    6656:	bf00      	nop
    6658:	b662      	cpsie	i
    665a:	f3bf 8f6f 	isb	sy
    665e:	bd08      	pop	{r3, pc}

00006660 <arch_cpu_atomic_idle>:
    6660:	b510      	push	{r4, lr}
    6662:	4604      	mov	r4, r0
    6664:	b672      	cpsid	i
    6666:	2300      	movs	r3, #0
    6668:	f383 8811 	msr	BASEPRI, r3
    666c:	f3bf 8f6f 	isb	sy
    6670:	f7fb fae2 	bl	1c38 <z_arm_on_enter_cpu_idle>
    6674:	b150      	cbz	r0, 668c <arch_cpu_atomic_idle+0x2c>
    6676:	f3bf 8f4f 	dsb	sy
    667a:	bf20      	wfe
    667c:	bf00      	nop
    667e:	bf00      	nop
    6680:	bf00      	nop
    6682:	bf00      	nop
    6684:	bf00      	nop
    6686:	bf00      	nop
    6688:	bf00      	nop
    668a:	bf00      	nop
    668c:	f384 8811 	msr	BASEPRI, r4
    6690:	f3bf 8f6f 	isb	sy
    6694:	b662      	cpsie	i
    6696:	bd10      	pop	{r4, pc}

00006698 <arm_cmse_mpu_region_get>:
    6698:	e840 f300 	tt	r3, r0
    669c:	f413 3f80 	tst.w	r3, #65536	; 0x10000
    66a0:	b2d8      	uxtb	r0, r3
    66a2:	bf08      	it	eq
    66a4:	f06f 0015 	mvneq.w	r0, #21
    66a8:	4770      	bx	lr

000066aa <mpu_configure_region>:
    66aa:	b530      	push	{r4, r5, lr}
    66ac:	680c      	ldr	r4, [r1, #0]
    66ae:	684b      	ldr	r3, [r1, #4]
    66b0:	b085      	sub	sp, #20
    66b2:	890a      	ldrh	r2, [r1, #8]
    66b4:	894d      	ldrh	r5, [r1, #10]
    66b6:	9400      	str	r4, [sp, #0]
    66b8:	3b01      	subs	r3, #1
    66ba:	f024 041f 	bic.w	r4, r4, #31
    66be:	4423      	add	r3, r4
    66c0:	f002 021f 	and.w	r2, r2, #31
    66c4:	ea42 1245 	orr.w	r2, r2, r5, lsl #5
    66c8:	f023 031f 	bic.w	r3, r3, #31
    66cc:	4669      	mov	r1, sp
    66ce:	f88d 2008 	strb.w	r2, [sp, #8]
    66d2:	9303      	str	r3, [sp, #12]
    66d4:	f7fb f84e 	bl	1774 <region_allocate_and_init>
    66d8:	b005      	add	sp, #20
    66da:	bd30      	pop	{r4, r5, pc}

000066dc <picolibc_put>:
    66dc:	b508      	push	{r3, lr}
    66de:	f7fb fa09 	bl	1af4 <z_impl_zephyr_fputc>
    66e2:	2000      	movs	r0, #0
    66e4:	bd08      	pop	{r3, pc}

000066e6 <onoff_stop>:
    66e6:	460b      	mov	r3, r1
    66e8:	f04f 2250 	mov.w	r2, #1342197760	; 0x50005000
    66ec:	2101      	movs	r1, #1
    66ee:	f8c2 1614 	str.w	r1, [r2, #1556]	; 0x614
    66f2:	2100      	movs	r1, #0
    66f4:	4718      	bx	r3

000066f6 <get_status>:
    66f6:	220c      	movs	r2, #12
    66f8:	6903      	ldr	r3, [r0, #16]
    66fa:	b2c9      	uxtb	r1, r1
    66fc:	fb01 3302 	mla	r3, r1, r2, r3
    6700:	6f98      	ldr	r0, [r3, #120]	; 0x78
    6702:	f000 0007 	and.w	r0, r0, #7
    6706:	4770      	bx	lr

00006708 <stop>:
    6708:	b570      	push	{r4, r5, r6, lr}
    670a:	b2c9      	uxtb	r1, r1
    670c:	6903      	ldr	r3, [r0, #16]
    670e:	f3ef 8511 	mrs	r5, BASEPRI
    6712:	2420      	movs	r4, #32
    6714:	f384 8812 	msr	BASEPRI_MAX, r4
    6718:	f3bf 8f6f 	isb	sy
    671c:	260c      	movs	r6, #12
    671e:	fb06 3401 	mla	r4, r6, r1, r3
    6722:	6fa4      	ldr	r4, [r4, #120]	; 0x78
    6724:	f014 04c0 	ands.w	r4, r4, #192	; 0xc0
    6728:	d008      	beq.n	673c <stop+0x34>
    672a:	42a2      	cmp	r2, r4
    672c:	d006      	beq.n	673c <stop+0x34>
    672e:	f385 8811 	msr	BASEPRI, r5
    6732:	f3bf 8f6f 	isb	sy
    6736:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    673a:	bd70      	pop	{r4, r5, r6, pc}
    673c:	2201      	movs	r2, #1
    673e:	fb06 3301 	mla	r3, r6, r1, r3
    6742:	679a      	str	r2, [r3, #120]	; 0x78
    6744:	f385 8811 	msr	BASEPRI, r5
    6748:	f3bf 8f6f 	isb	sy
    674c:	6843      	ldr	r3, [r0, #4]
    674e:	eb03 03c1 	add.w	r3, r3, r1, lsl #3
    6752:	685b      	ldr	r3, [r3, #4]
    6754:	4798      	blx	r3
    6756:	2000      	movs	r0, #0
    6758:	e7ef      	b.n	673a <stop+0x32>

0000675a <api_stop>:
    675a:	2280      	movs	r2, #128	; 0x80
    675c:	f7ff bfd4 	b.w	6708 <stop>

00006760 <async_start>:
    6760:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    6762:	9f06      	ldr	r7, [sp, #24]
    6764:	6904      	ldr	r4, [r0, #16]
    6766:	b2c9      	uxtb	r1, r1
    6768:	f3ef 8611 	mrs	r6, BASEPRI
    676c:	2520      	movs	r5, #32
    676e:	f385 8812 	msr	BASEPRI_MAX, r5
    6772:	f3bf 8f6f 	isb	sy
    6776:	250c      	movs	r5, #12
    6778:	fb05 4401 	mla	r4, r5, r1, r4
    677c:	6fa5      	ldr	r5, [r4, #120]	; 0x78
    677e:	f005 0c07 	and.w	ip, r5, #7
    6782:	f1bc 0f01 	cmp.w	ip, #1
    6786:	d10c      	bne.n	67a2 <async_start+0x42>
    6788:	67a7      	str	r7, [r4, #120]	; 0x78
    678a:	f386 8811 	msr	BASEPRI, r6
    678e:	f3bf 8f6f 	isb	sy
    6792:	e9c4 231c 	strd	r2, r3, [r4, #112]	; 0x70
    6796:	6843      	ldr	r3, [r0, #4]
    6798:	f853 3031 	ldr.w	r3, [r3, r1, lsl #3]
    679c:	4798      	blx	r3
    679e:	2000      	movs	r0, #0
    67a0:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
    67a2:	f005 05c0 	and.w	r5, r5, #192	; 0xc0
    67a6:	42af      	cmp	r7, r5
    67a8:	f386 8811 	msr	BASEPRI, r6
    67ac:	f3bf 8f6f 	isb	sy
    67b0:	bf0c      	ite	eq
    67b2:	f06f 0077 	mvneq.w	r0, #119	; 0x77
    67b6:	f04f 30ff 	movne.w	r0, #4294967295	; 0xffffffff
    67ba:	e7f1      	b.n	67a0 <async_start+0x40>

000067bc <api_start>:
    67bc:	b513      	push	{r0, r1, r4, lr}
    67be:	2480      	movs	r4, #128	; 0x80
    67c0:	9400      	str	r4, [sp, #0]
    67c2:	f7ff ffcd 	bl	6760 <async_start>
    67c6:	b002      	add	sp, #8
    67c8:	bd10      	pop	{r4, pc}

000067ca <onoff_started_callback>:
    67ca:	b410      	push	{r4}
    67cc:	241c      	movs	r4, #28
    67ce:	6900      	ldr	r0, [r0, #16]
    67d0:	b2cb      	uxtb	r3, r1
    67d2:	fb03 0004 	mla	r0, r3, r4, r0
    67d6:	2100      	movs	r1, #0
    67d8:	bc10      	pop	{r4}
    67da:	4710      	bx	r2

000067dc <hfclkaudio_start>:
    67dc:	2003      	movs	r0, #3
    67de:	f7fc bd59 	b.w	3294 <nrfx_clock_start>

000067e2 <hfclk192m_start>:
    67e2:	2002      	movs	r0, #2
    67e4:	f7fc bd56 	b.w	3294 <nrfx_clock_start>

000067e8 <lfclk_start>:
    67e8:	2000      	movs	r0, #0
    67ea:	f7fc bd53 	b.w	3294 <nrfx_clock_start>

000067ee <hfclkaudio_stop>:
    67ee:	2003      	movs	r0, #3
    67f0:	f000 bacf 	b.w	6d92 <nrfx_clock_stop>

000067f4 <hfclk192m_stop>:
    67f4:	2002      	movs	r0, #2
    67f6:	f000 bacc 	b.w	6d92 <nrfx_clock_stop>

000067fa <lfclk_stop>:
    67fa:	2000      	movs	r0, #0
    67fc:	f000 bac9 	b.w	6d92 <nrfx_clock_stop>

00006800 <blocking_start_callback>:
    6800:	4610      	mov	r0, r2
    6802:	f7fd becf 	b.w	45a4 <z_impl_k_sem_give>

00006806 <gpio_nrfx_port_get_raw>:
    6806:	6843      	ldr	r3, [r0, #4]
    6808:	2000      	movs	r0, #0
    680a:	685b      	ldr	r3, [r3, #4]
    680c:	691b      	ldr	r3, [r3, #16]
    680e:	600b      	str	r3, [r1, #0]
    6810:	4770      	bx	lr

00006812 <gpio_nrfx_port_set_masked_raw>:
    6812:	6843      	ldr	r3, [r0, #4]
    6814:	ea02 0001 	and.w	r0, r2, r1
    6818:	685b      	ldr	r3, [r3, #4]
    681a:	ea21 0102 	bic.w	r1, r1, r2
    681e:	6098      	str	r0, [r3, #8]
    6820:	2000      	movs	r0, #0
    6822:	60d9      	str	r1, [r3, #12]
    6824:	4770      	bx	lr

00006826 <gpio_nrfx_port_set_bits_raw>:
    6826:	6843      	ldr	r3, [r0, #4]
    6828:	2000      	movs	r0, #0
    682a:	685b      	ldr	r3, [r3, #4]
    682c:	6099      	str	r1, [r3, #8]
    682e:	4770      	bx	lr

00006830 <gpio_nrfx_port_clear_bits_raw>:
    6830:	6843      	ldr	r3, [r0, #4]
    6832:	2000      	movs	r0, #0
    6834:	685b      	ldr	r3, [r3, #4]
    6836:	60d9      	str	r1, [r3, #12]
    6838:	4770      	bx	lr

0000683a <gpio_nrfx_port_toggle_bits>:
    683a:	6843      	ldr	r3, [r0, #4]
    683c:	685a      	ldr	r2, [r3, #4]
    683e:	6853      	ldr	r3, [r2, #4]
    6840:	ea21 0003 	bic.w	r0, r1, r3
    6844:	400b      	ands	r3, r1
    6846:	6090      	str	r0, [r2, #8]
    6848:	2000      	movs	r0, #0
    684a:	60d3      	str	r3, [r2, #12]
    684c:	4770      	bx	lr

0000684e <gpio_nrfx_manage_callback>:
    684e:	b510      	push	{r4, lr}
    6850:	6903      	ldr	r3, [r0, #16]
    6852:	6858      	ldr	r0, [r3, #4]
    6854:	b1f8      	cbz	r0, 6896 <gpio_nrfx_manage_callback+0x48>
    6856:	4288      	cmp	r0, r1
    6858:	d119      	bne.n	688e <gpio_nrfx_manage_callback+0x40>
    685a:	689c      	ldr	r4, [r3, #8]
    685c:	6808      	ldr	r0, [r1, #0]
    685e:	42a1      	cmp	r1, r4
    6860:	6058      	str	r0, [r3, #4]
    6862:	d100      	bne.n	6866 <gpio_nrfx_manage_callback+0x18>
    6864:	6098      	str	r0, [r3, #8]
    6866:	2000      	movs	r0, #0
    6868:	6008      	str	r0, [r1, #0]
    686a:	b12a      	cbz	r2, 6878 <gpio_nrfx_manage_callback+0x2a>
    686c:	685a      	ldr	r2, [r3, #4]
    686e:	600a      	str	r2, [r1, #0]
    6870:	689a      	ldr	r2, [r3, #8]
    6872:	6059      	str	r1, [r3, #4]
    6874:	b902      	cbnz	r2, 6878 <gpio_nrfx_manage_callback+0x2a>
    6876:	6099      	str	r1, [r3, #8]
    6878:	2000      	movs	r0, #0
    687a:	e010      	b.n	689e <gpio_nrfx_manage_callback+0x50>
    687c:	4281      	cmp	r1, r0
    687e:	d106      	bne.n	688e <gpio_nrfx_manage_callback+0x40>
    6880:	6808      	ldr	r0, [r1, #0]
    6882:	6020      	str	r0, [r4, #0]
    6884:	6898      	ldr	r0, [r3, #8]
    6886:	4281      	cmp	r1, r0
    6888:	d1ed      	bne.n	6866 <gpio_nrfx_manage_callback+0x18>
    688a:	609c      	str	r4, [r3, #8]
    688c:	e7eb      	b.n	6866 <gpio_nrfx_manage_callback+0x18>
    688e:	4604      	mov	r4, r0
    6890:	6800      	ldr	r0, [r0, #0]
    6892:	2800      	cmp	r0, #0
    6894:	d1f2      	bne.n	687c <gpio_nrfx_manage_callback+0x2e>
    6896:	2a00      	cmp	r2, #0
    6898:	d1e8      	bne.n	686c <gpio_nrfx_manage_callback+0x1e>
    689a:	f06f 0015 	mvn.w	r0, #21
    689e:	bd10      	pop	{r4, pc}

000068a0 <irq_connect1>:
    68a0:	2200      	movs	r2, #0
    68a2:	2101      	movs	r1, #1
    68a4:	2009      	movs	r0, #9
    68a6:	f7fa be91 	b.w	15cc <z_arm_irq_priority_set>

000068aa <i2c_nrfx_twim_init>:
    68aa:	b538      	push	{r3, r4, r5, lr}
    68ac:	4604      	mov	r4, r0
    68ae:	6905      	ldr	r5, [r0, #16]
    68b0:	2201      	movs	r2, #1
    68b2:	4628      	mov	r0, r5
    68b4:	4611      	mov	r1, r2
    68b6:	f000 fbd3 	bl	7060 <z_impl_k_sem_init>
    68ba:	2201      	movs	r2, #1
    68bc:	f105 0010 	add.w	r0, r5, #16
    68c0:	2100      	movs	r1, #0
    68c2:	f000 fbcd 	bl	7060 <z_impl_k_sem_init>
    68c6:	4620      	mov	r0, r4
    68c8:	e8bd 4038 	ldmia.w	sp!, {r3, r4, r5, lr}
    68cc:	f7fb be9a 	b.w	2604 <i2c_nrfx_twim_common_init>

000068d0 <pinctrl_apply_state.isra.0>:
    68d0:	b513      	push	{r0, r1, r4, lr}
    68d2:	aa01      	add	r2, sp, #4
    68d4:	4604      	mov	r4, r0
    68d6:	f000 f840 	bl	695a <pinctrl_lookup_state>
    68da:	2800      	cmp	r0, #0
    68dc:	db05      	blt.n	68ea <pinctrl_apply_state.isra.0+0x1a>
    68de:	9b01      	ldr	r3, [sp, #4]
    68e0:	6822      	ldr	r2, [r4, #0]
    68e2:	7919      	ldrb	r1, [r3, #4]
    68e4:	6818      	ldr	r0, [r3, #0]
    68e6:	f7fb febf 	bl	2668 <pinctrl_configure_pins>
    68ea:	b002      	add	sp, #8
    68ec:	bd10      	pop	{r4, pc}

000068ee <i2c_nrfx_twim_configure>:
    68ee:	07ca      	lsls	r2, r1, #31
    68f0:	6843      	ldr	r3, [r0, #4]
    68f2:	d416      	bmi.n	6922 <i2c_nrfx_twim_configure+0x34>
    68f4:	f3c1 0142 	ubfx	r1, r1, #1, #3
    68f8:	2902      	cmp	r1, #2
    68fa:	d00a      	beq.n	6912 <i2c_nrfx_twim_configure+0x24>
    68fc:	2903      	cmp	r1, #3
    68fe:	d00c      	beq.n	691a <i2c_nrfx_twim_configure+0x2c>
    6900:	2901      	cmp	r1, #1
    6902:	d10e      	bne.n	6922 <i2c_nrfx_twim_configure+0x34>
    6904:	f04f 72cc 	mov.w	r2, #26738688	; 0x1980000
    6908:	681b      	ldr	r3, [r3, #0]
    690a:	2000      	movs	r0, #0
    690c:	f8c3 2524 	str.w	r2, [r3, #1316]	; 0x524
    6910:	4770      	bx	lr
    6912:	f04f 62c8 	mov.w	r2, #104857600	; 0x6400000
    6916:	681b      	ldr	r3, [r3, #0]
    6918:	e7f7      	b.n	690a <i2c_nrfx_twim_configure+0x1c>
    691a:	f04f 627f 	mov.w	r2, #267386880	; 0xff00000
    691e:	681b      	ldr	r3, [r3, #0]
    6920:	e7f3      	b.n	690a <i2c_nrfx_twim_configure+0x1c>
    6922:	f06f 0015 	mvn.w	r0, #21
    6926:	4770      	bx	lr

00006928 <twim_nrfx_pm_action>:
    6928:	b510      	push	{r4, lr}
    692a:	6844      	ldr	r4, [r0, #4]
    692c:	b151      	cbz	r1, 6944 <twim_nrfx_pm_action+0x1c>
    692e:	2901      	cmp	r1, #1
    6930:	d110      	bne.n	6954 <twim_nrfx_pm_action+0x2c>
    6932:	6a60      	ldr	r0, [r4, #36]	; 0x24
    6934:	2100      	movs	r1, #0
    6936:	f7ff ffcb 	bl	68d0 <pinctrl_apply_state.isra.0>
    693a:	4620      	mov	r0, r4
    693c:	f7fd f9de 	bl	3cfc <nrfx_twim_enable>
    6940:	2000      	movs	r0, #0
    6942:	bd10      	pop	{r4, pc}
    6944:	4620      	mov	r0, r4
    6946:	f7fd f9e9 	bl	3d1c <nrfx_twim_disable>
    694a:	2101      	movs	r1, #1
    694c:	6a60      	ldr	r0, [r4, #36]	; 0x24
    694e:	f7ff ffbf 	bl	68d0 <pinctrl_apply_state.isra.0>
    6952:	e7f5      	b.n	6940 <twim_nrfx_pm_action+0x18>
    6954:	f06f 0085 	mvn.w	r0, #133	; 0x85
    6958:	e7f3      	b.n	6942 <twim_nrfx_pm_action+0x1a>

0000695a <pinctrl_lookup_state>:
    695a:	b530      	push	{r4, r5, lr}
    695c:	6843      	ldr	r3, [r0, #4]
    695e:	6013      	str	r3, [r2, #0]
    6960:	7a05      	ldrb	r5, [r0, #8]
    6962:	6844      	ldr	r4, [r0, #4]
    6964:	eb04 04c5 	add.w	r4, r4, r5, lsl #3
    6968:	42a3      	cmp	r3, r4
    696a:	d302      	bcc.n	6972 <pinctrl_lookup_state+0x18>
    696c:	f06f 0001 	mvn.w	r0, #1
    6970:	bd30      	pop	{r4, r5, pc}
    6972:	795c      	ldrb	r4, [r3, #5]
    6974:	428c      	cmp	r4, r1
    6976:	d001      	beq.n	697c <pinctrl_lookup_state+0x22>
    6978:	3308      	adds	r3, #8
    697a:	e7f0      	b.n	695e <pinctrl_lookup_state+0x4>
    697c:	2000      	movs	r0, #0
    697e:	e7f7      	b.n	6970 <pinctrl_lookup_state+0x16>

00006980 <i2c_write_read.constprop.0>:
    6980:	b510      	push	{r4, lr}
    6982:	b086      	sub	sp, #24
    6984:	9200      	str	r2, [sp, #0]
    6986:	2201      	movs	r2, #1
    6988:	9303      	str	r3, [sp, #12]
    698a:	9b08      	ldr	r3, [sp, #32]
    698c:	9201      	str	r2, [sp, #4]
    698e:	9304      	str	r3, [sp, #16]
    6990:	2200      	movs	r2, #0
    6992:	2307      	movs	r3, #7
    6994:	f88d 2008 	strb.w	r2, [sp, #8]
    6998:	f88d 3014 	strb.w	r3, [sp, #20]
    699c:	f89d 3014 	ldrb.w	r3, [sp, #20]
    69a0:	6882      	ldr	r2, [r0, #8]
    69a2:	f043 0302 	orr.w	r3, r3, #2
    69a6:	f88d 3014 	strb.w	r3, [sp, #20]
    69aa:	6894      	ldr	r4, [r2, #8]
    69ac:	460b      	mov	r3, r1
    69ae:	2202      	movs	r2, #2
    69b0:	4669      	mov	r1, sp
    69b2:	47a0      	blx	r4
    69b4:	b006      	add	sp, #24
    69b6:	bd10      	pop	{r4, pc}

000069b8 <mpu6050_sample_fetch>:
    69b8:	b510      	push	{r4, lr}
    69ba:	6843      	ldr	r3, [r0, #4]
    69bc:	6904      	ldr	r4, [r0, #16]
    69be:	8899      	ldrh	r1, [r3, #4]
    69c0:	6818      	ldr	r0, [r3, #0]
    69c2:	233b      	movs	r3, #59	; 0x3b
    69c4:	b088      	sub	sp, #32
    69c6:	f88d 300f 	strb.w	r3, [sp, #15]
    69ca:	230e      	movs	r3, #14
    69cc:	f10d 020f 	add.w	r2, sp, #15
    69d0:	9300      	str	r3, [sp, #0]
    69d2:	ab04      	add	r3, sp, #16
    69d4:	f7ff ffd4 	bl	6980 <i2c_write_read.constprop.0>
    69d8:	2800      	cmp	r0, #0
    69da:	db1e      	blt.n	6a1a <mpu6050_sample_fetch+0x62>
    69dc:	2000      	movs	r0, #0
    69de:	f8bd 3010 	ldrh.w	r3, [sp, #16]
    69e2:	ba5b      	rev16	r3, r3
    69e4:	8023      	strh	r3, [r4, #0]
    69e6:	f8bd 3012 	ldrh.w	r3, [sp, #18]
    69ea:	ba5b      	rev16	r3, r3
    69ec:	8063      	strh	r3, [r4, #2]
    69ee:	f8bd 3014 	ldrh.w	r3, [sp, #20]
    69f2:	ba5b      	rev16	r3, r3
    69f4:	80a3      	strh	r3, [r4, #4]
    69f6:	f8bd 3016 	ldrh.w	r3, [sp, #22]
    69fa:	ba5b      	rev16	r3, r3
    69fc:	8123      	strh	r3, [r4, #8]
    69fe:	f8bd 3018 	ldrh.w	r3, [sp, #24]
    6a02:	ba5b      	rev16	r3, r3
    6a04:	8163      	strh	r3, [r4, #10]
    6a06:	f8bd 301a 	ldrh.w	r3, [sp, #26]
    6a0a:	ba5b      	rev16	r3, r3
    6a0c:	81a3      	strh	r3, [r4, #12]
    6a0e:	f8bd 301c 	ldrh.w	r3, [sp, #28]
    6a12:	ba5b      	rev16	r3, r3
    6a14:	81e3      	strh	r3, [r4, #14]
    6a16:	b008      	add	sp, #32
    6a18:	bd10      	pop	{r4, pc}
    6a1a:	f06f 0004 	mvn.w	r0, #4
    6a1e:	e7fa      	b.n	6a16 <mpu6050_sample_fetch+0x5e>

00006a20 <mpu6050_init>:
    6a20:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    6a24:	6844      	ldr	r4, [r0, #4]
    6a26:	6906      	ldr	r6, [r0, #16]
    6a28:	b089      	sub	sp, #36	; 0x24
    6a2a:	6820      	ldr	r0, [r4, #0]
    6a2c:	f000 fada 	bl	6fe4 <z_impl_device_is_ready>
    6a30:	2800      	cmp	r0, #0
    6a32:	f000 8086 	beq.w	6b42 <mpu6050_init+0x122>
    6a36:	2375      	movs	r3, #117	; 0x75
    6a38:	2501      	movs	r5, #1
    6a3a:	6820      	ldr	r0, [r4, #0]
    6a3c:	88a1      	ldrh	r1, [r4, #4]
    6a3e:	aa05      	add	r2, sp, #20
    6a40:	f88d 3014 	strb.w	r3, [sp, #20]
    6a44:	9500      	str	r5, [sp, #0]
    6a46:	f10d 030e 	add.w	r3, sp, #14
    6a4a:	f7ff ff99 	bl	6980 <i2c_write_read.constprop.0>
    6a4e:	2800      	cmp	r0, #0
    6a50:	da04      	bge.n	6a5c <mpu6050_init+0x3c>
    6a52:	f06f 0004 	mvn.w	r0, #4
    6a56:	b009      	add	sp, #36	; 0x24
    6a58:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    6a5c:	f89d 300e 	ldrb.w	r3, [sp, #14]
    6a60:	2b68      	cmp	r3, #104	; 0x68
    6a62:	d06c      	beq.n	6b3e <mpu6050_init+0x11e>
    6a64:	2b71      	cmp	r3, #113	; 0x71
    6a66:	d06a      	beq.n	6b3e <mpu6050_init+0x11e>
    6a68:	2b19      	cmp	r3, #25
    6a6a:	d068      	beq.n	6b3e <mpu6050_init+0x11e>
    6a6c:	2b70      	cmp	r3, #112	; 0x70
    6a6e:	d16b      	bne.n	6b48 <mpu6050_init+0x128>
    6a70:	462b      	mov	r3, r5
    6a72:	2701      	movs	r7, #1
    6a74:	f04f 086b 	mov.w	r8, #107	; 0x6b
    6a78:	74b3      	strb	r3, [r6, #18]
    6a7a:	6825      	ldr	r5, [r4, #0]
    6a7c:	f894 9004 	ldrb.w	r9, [r4, #4]
    6a80:	4628      	mov	r0, r5
    6a82:	4649      	mov	r1, r9
    6a84:	9700      	str	r7, [sp, #0]
    6a86:	f10d 030f 	add.w	r3, sp, #15
    6a8a:	aa05      	add	r2, sp, #20
    6a8c:	f88d 8014 	strb.w	r8, [sp, #20]
    6a90:	f7ff ff76 	bl	6980 <i2c_write_read.constprop.0>
    6a94:	b9e8      	cbnz	r0, 6ad2 <mpu6050_init+0xb2>
    6a96:	f89d 300f 	ldrb.w	r3, [sp, #15]
    6a9a:	065a      	lsls	r2, r3, #25
    6a9c:	d51b      	bpl.n	6ad6 <mpu6050_init+0xb6>
    6a9e:	f023 0340 	bic.w	r3, r3, #64	; 0x40
    6aa2:	f88d 3011 	strb.w	r3, [sp, #17]
    6aa6:	ab04      	add	r3, sp, #16
    6aa8:	9305      	str	r3, [sp, #20]
    6aaa:	2302      	movs	r3, #2
    6aac:	f88d 8010 	strb.w	r8, [sp, #16]
    6ab0:	9306      	str	r3, [sp, #24]
    6ab2:	f88d 301c 	strb.w	r3, [sp, #28]
    6ab6:	f89d 301c 	ldrb.w	r3, [sp, #28]
    6aba:	68aa      	ldr	r2, [r5, #8]
    6abc:	f043 0302 	orr.w	r3, r3, #2
    6ac0:	f88d 301c 	strb.w	r3, [sp, #28]
    6ac4:	f8d2 8008 	ldr.w	r8, [r2, #8]
    6ac8:	464b      	mov	r3, r9
    6aca:	463a      	mov	r2, r7
    6acc:	4628      	mov	r0, r5
    6ace:	a905      	add	r1, sp, #20
    6ad0:	47c0      	blx	r8
    6ad2:	2800      	cmp	r0, #0
    6ad4:	dbbd      	blt.n	6a52 <mpu6050_init+0x32>
    6ad6:	2502      	movs	r5, #2
    6ad8:	221c      	movs	r2, #28
    6ada:	af04      	add	r7, sp, #16
    6adc:	6820      	ldr	r0, [r4, #0]
    6ade:	88a3      	ldrh	r3, [r4, #4]
    6ae0:	f8ad 2010 	strh.w	r2, [sp, #16]
    6ae4:	9705      	str	r7, [sp, #20]
    6ae6:	9506      	str	r5, [sp, #24]
    6ae8:	f88d 501c 	strb.w	r5, [sp, #28]
    6aec:	f89d 201c 	ldrb.w	r2, [sp, #28]
    6af0:	6881      	ldr	r1, [r0, #8]
    6af2:	432a      	orrs	r2, r5
    6af4:	f88d 201c 	strb.w	r2, [sp, #28]
    6af8:	f8d1 8008 	ldr.w	r8, [r1, #8]
    6afc:	2201      	movs	r2, #1
    6afe:	a905      	add	r1, sp, #20
    6b00:	47c0      	blx	r8
    6b02:	2800      	cmp	r0, #0
    6b04:	dba5      	blt.n	6a52 <mpu6050_init+0x32>
    6b06:	230e      	movs	r3, #14
    6b08:	221b      	movs	r2, #27
    6b0a:	80f3      	strh	r3, [r6, #6]
    6b0c:	6820      	ldr	r0, [r4, #0]
    6b0e:	88a3      	ldrh	r3, [r4, #4]
    6b10:	e9cd 7505 	strd	r7, r5, [sp, #20]
    6b14:	f8ad 2010 	strh.w	r2, [sp, #16]
    6b18:	f88d 501c 	strb.w	r5, [sp, #28]
    6b1c:	f89d 201c 	ldrb.w	r2, [sp, #28]
    6b20:	6881      	ldr	r1, [r0, #8]
    6b22:	432a      	orrs	r2, r5
    6b24:	f88d 201c 	strb.w	r2, [sp, #28]
    6b28:	688c      	ldr	r4, [r1, #8]
    6b2a:	2201      	movs	r2, #1
    6b2c:	a905      	add	r1, sp, #20
    6b2e:	47a0      	blx	r4
    6b30:	2800      	cmp	r0, #0
    6b32:	db8e      	blt.n	6a52 <mpu6050_init+0x32>
    6b34:	f240 531e 	movw	r3, #1310	; 0x51e
    6b38:	2000      	movs	r0, #0
    6b3a:	8233      	strh	r3, [r6, #16]
    6b3c:	e78b      	b.n	6a56 <mpu6050_init+0x36>
    6b3e:	2300      	movs	r3, #0
    6b40:	e797      	b.n	6a72 <mpu6050_init+0x52>
    6b42:	f06f 0012 	mvn.w	r0, #18
    6b46:	e786      	b.n	6a56 <mpu6050_init+0x36>
    6b48:	f06f 0015 	mvn.w	r0, #21
    6b4c:	e783      	b.n	6a56 <mpu6050_init+0x36>

00006b4e <uarte_nrfx_err_check>:
    6b4e:	6843      	ldr	r3, [r0, #4]
    6b50:	681b      	ldr	r3, [r3, #0]
    6b52:	f8d3 0480 	ldr.w	r0, [r3, #1152]	; 0x480
    6b56:	f8c3 0480 	str.w	r0, [r3, #1152]	; 0x480
    6b5a:	4770      	bx	lr

00006b5c <uarte_nrfx_poll_in>:
    6b5c:	6842      	ldr	r2, [r0, #4]
    6b5e:	6813      	ldr	r3, [r2, #0]
    6b60:	f8d3 0110 	ldr.w	r0, [r3, #272]	; 0x110
    6b64:	b150      	cbz	r0, 6b7c <uarte_nrfx_poll_in+0x20>
    6b66:	2000      	movs	r0, #0
    6b68:	6a12      	ldr	r2, [r2, #32]
    6b6a:	7812      	ldrb	r2, [r2, #0]
    6b6c:	700a      	strb	r2, [r1, #0]
    6b6e:	f8c3 0110 	str.w	r0, [r3, #272]	; 0x110
    6b72:	f8d3 2110 	ldr.w	r2, [r3, #272]	; 0x110
    6b76:	2201      	movs	r2, #1
    6b78:	601a      	str	r2, [r3, #0]
    6b7a:	4770      	bx	lr
    6b7c:	f04f 30ff 	mov.w	r0, #4294967295	; 0xffffffff
    6b80:	4770      	bx	lr

00006b82 <is_tx_ready.isra.0>:
    6b82:	6802      	ldr	r2, [r0, #0]
    6b84:	4603      	mov	r3, r0
    6b86:	f8d2 0158 	ldr.w	r0, [r2, #344]	; 0x158
    6b8a:	b940      	cbnz	r0, 6b9e <is_tx_ready.isra.0+0x1c>
    6b8c:	685b      	ldr	r3, [r3, #4]
    6b8e:	07db      	lsls	r3, r3, #31
    6b90:	d406      	bmi.n	6ba0 <is_tx_ready.isra.0+0x1e>
    6b92:	f8d2 0120 	ldr.w	r0, [r2, #288]	; 0x120
    6b96:	3800      	subs	r0, #0
    6b98:	bf18      	it	ne
    6b9a:	2001      	movne	r0, #1
    6b9c:	4770      	bx	lr
    6b9e:	2001      	movs	r0, #1
    6ba0:	4770      	bx	lr

00006ba2 <uarte_nrfx_isr_int>:
    6ba2:	6843      	ldr	r3, [r0, #4]
    6ba4:	681b      	ldr	r3, [r3, #0]
    6ba6:	f8d3 2304 	ldr.w	r2, [r3, #772]	; 0x304
    6baa:	05d2      	lsls	r2, r2, #23
    6bac:	d517      	bpl.n	6bde <uarte_nrfx_isr_int+0x3c>
    6bae:	f8d3 2120 	ldr.w	r2, [r3, #288]	; 0x120
    6bb2:	b1a2      	cbz	r2, 6bde <uarte_nrfx_isr_int+0x3c>
    6bb4:	f3ef 8211 	mrs	r2, BASEPRI
    6bb8:	2120      	movs	r1, #32
    6bba:	f381 8812 	msr	BASEPRI_MAX, r1
    6bbe:	f3bf 8f6f 	isb	sy
    6bc2:	f8d3 1120 	ldr.w	r1, [r3, #288]	; 0x120
    6bc6:	b131      	cbz	r1, 6bd6 <uarte_nrfx_isr_int+0x34>
    6bc8:	2100      	movs	r1, #0
    6bca:	f8c3 1120 	str.w	r1, [r3, #288]	; 0x120
    6bce:	f8d3 1120 	ldr.w	r1, [r3, #288]	; 0x120
    6bd2:	2101      	movs	r1, #1
    6bd4:	60d9      	str	r1, [r3, #12]
    6bd6:	f382 8811 	msr	BASEPRI, r2
    6bda:	f3bf 8f6f 	isb	sy
    6bde:	f8d3 3158 	ldr.w	r3, [r3, #344]	; 0x158
    6be2:	4770      	bx	lr

00006be4 <event_clear>:
    6be4:	2200      	movs	r2, #0
    6be6:	f100 0350 	add.w	r3, r0, #80	; 0x50
    6bea:	009b      	lsls	r3, r3, #2
    6bec:	b29b      	uxth	r3, r3
    6bee:	f103 2350 	add.w	r3, r3, #1342197760	; 0x50005000
    6bf2:	f503 3380 	add.w	r3, r3, #65536	; 0x10000
    6bf6:	601a      	str	r2, [r3, #0]
    6bf8:	681b      	ldr	r3, [r3, #0]
    6bfa:	4770      	bx	lr

00006bfc <sys_clock_cycle_get_32>:
    6bfc:	b508      	push	{r3, lr}
    6bfe:	f7fc f84f 	bl	2ca0 <z_nrf_rtc_timer_read>
    6c02:	bd08      	pop	{r3, pc}

00006c04 <nrfx_isr>:
    6c04:	4700      	bx	r0

00006c06 <nrfx_busy_wait>:
    6c06:	f000 b9e8 	b.w	6fda <z_impl_k_busy_wait>

00006c0a <nrfx_gppi_event_endpoint_setup>:
    6c0a:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    6c0e:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    6c12:	4770      	bx	lr

00006c14 <nrfx_gppi_task_endpoint_setup>:
    6c14:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    6c18:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    6c1c:	4770      	bx	lr

00006c1e <nrfx_gppi_channel_endpoints_setup>:
    6c1e:	f040 4000 	orr.w	r0, r0, #2147483648	; 0x80000000
    6c22:	f8c1 0080 	str.w	r0, [r1, #128]	; 0x80
    6c26:	f8c2 0080 	str.w	r0, [r2, #128]	; 0x80
    6c2a:	4770      	bx	lr

00006c2c <nrfx_gppi_channel_alloc>:
    6c2c:	f7fc bbf2 	b.w	3414 <nrfx_dppi_channel_alloc>

00006c30 <clock_stop>:
    6c30:	b573      	push	{r0, r1, r4, r5, r6, lr}
    6c32:	2803      	cmp	r0, #3
    6c34:	d85d      	bhi.n	6cf2 <clock_stop+0xc2>
    6c36:	e8df f000 	tbb	[pc, r0]
    6c3a:	1802      	.short	0x1802
    6c3c:	3426      	.short	0x3426
    6c3e:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    6c42:	2202      	movs	r2, #2
    6c44:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    6c48:	2201      	movs	r2, #1
    6c4a:	60da      	str	r2, [r3, #12]
    6c4c:	2200      	movs	r2, #0
    6c4e:	f8c3 2104 	str.w	r2, [r3, #260]	; 0x104
    6c52:	f8d3 3104 	ldr.w	r3, [r3, #260]	; 0x104
    6c56:	2400      	movs	r4, #0
    6c58:	2301      	movs	r3, #1
    6c5a:	f88d 3007 	strb.w	r3, [sp, #7]
    6c5e:	2803      	cmp	r0, #3
    6c60:	d847      	bhi.n	6cf2 <clock_stop+0xc2>
    6c62:	e8df f000 	tbb	[pc, r0]
    6c66:	482c      	.short	0x482c
    6c68:	8265      	.short	0x8265
    6c6a:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    6c6e:	2201      	movs	r2, #1
    6c70:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    6c74:	605a      	str	r2, [r3, #4]
    6c76:	2200      	movs	r2, #0
    6c78:	f8c3 2100 	str.w	r2, [r3, #256]	; 0x100
    6c7c:	f8d3 3100 	ldr.w	r3, [r3, #256]	; 0x100
    6c80:	f10d 0407 	add.w	r4, sp, #7
    6c84:	e7e8      	b.n	6c58 <clock_stop+0x28>
    6c86:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    6c8a:	f44f 7200 	mov.w	r2, #512	; 0x200
    6c8e:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    6c92:	2201      	movs	r2, #1
    6c94:	625a      	str	r2, [r3, #36]	; 0x24
    6c96:	2200      	movs	r2, #0
    6c98:	f8c3 2124 	str.w	r2, [r3, #292]	; 0x124
    6c9c:	f8d3 3124 	ldr.w	r3, [r3, #292]	; 0x124
    6ca0:	e7d9      	b.n	6c56 <clock_stop+0x26>
    6ca2:	f04f 2350 	mov.w	r3, #1342197760	; 0x50005000
    6ca6:	f44f 7280 	mov.w	r2, #256	; 0x100
    6caa:	f8c3 2308 	str.w	r2, [r3, #776]	; 0x308
    6cae:	2201      	movs	r2, #1
    6cb0:	61da      	str	r2, [r3, #28]
    6cb2:	2200      	movs	r2, #0
    6cb4:	f8c3 2120 	str.w	r2, [r3, #288]	; 0x120
    6cb8:	f8d3 3120 	ldr.w	r3, [r3, #288]	; 0x120
    6cbc:	e7cb      	b.n	6c56 <clock_stop+0x26>
    6cbe:	f242 7510 	movw	r5, #10000	; 0x2710
    6cc2:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    6cc6:	f8d6 3418 	ldr.w	r3, [r6, #1048]	; 0x418
    6cca:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    6cce:	b934      	cbnz	r4, 6cde <clock_stop+0xae>
    6cd0:	b17b      	cbz	r3, 6cf2 <clock_stop+0xc2>
    6cd2:	2001      	movs	r0, #1
    6cd4:	f7ff ff97 	bl	6c06 <nrfx_busy_wait>
    6cd8:	3d01      	subs	r5, #1
    6cda:	d1f4      	bne.n	6cc6 <clock_stop+0x96>
    6cdc:	e009      	b.n	6cf2 <clock_stop+0xc2>
    6cde:	f8d6 2418 	ldr.w	r2, [r6, #1048]	; 0x418
    6ce2:	f002 0203 	and.w	r2, r2, #3
    6ce6:	7022      	strb	r2, [r4, #0]
    6ce8:	b11b      	cbz	r3, 6cf2 <clock_stop+0xc2>
    6cea:	f89d 0007 	ldrb.w	r0, [sp, #7]
    6cee:	2801      	cmp	r0, #1
    6cf0:	d0f0      	beq.n	6cd4 <clock_stop+0xa4>
    6cf2:	b002      	add	sp, #8
    6cf4:	bd70      	pop	{r4, r5, r6, pc}
    6cf6:	f242 7510 	movw	r5, #10000	; 0x2710
    6cfa:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    6cfe:	f8d6 340c 	ldr.w	r3, [r6, #1036]	; 0x40c
    6d02:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    6d06:	b93c      	cbnz	r4, 6d18 <clock_stop+0xe8>
    6d08:	2b00      	cmp	r3, #0
    6d0a:	d0f2      	beq.n	6cf2 <clock_stop+0xc2>
    6d0c:	2001      	movs	r0, #1
    6d0e:	f7ff ff7a 	bl	6c06 <nrfx_busy_wait>
    6d12:	3d01      	subs	r5, #1
    6d14:	d1f3      	bne.n	6cfe <clock_stop+0xce>
    6d16:	e7ec      	b.n	6cf2 <clock_stop+0xc2>
    6d18:	f8d6 240c 	ldr.w	r2, [r6, #1036]	; 0x40c
    6d1c:	f002 0201 	and.w	r2, r2, #1
    6d20:	7022      	strb	r2, [r4, #0]
    6d22:	2b00      	cmp	r3, #0
    6d24:	d0e5      	beq.n	6cf2 <clock_stop+0xc2>
    6d26:	f89d 0007 	ldrb.w	r0, [sp, #7]
    6d2a:	2801      	cmp	r0, #1
    6d2c:	d0ef      	beq.n	6d0e <clock_stop+0xde>
    6d2e:	e7e0      	b.n	6cf2 <clock_stop+0xc2>
    6d30:	f242 7510 	movw	r5, #10000	; 0x2710
    6d34:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    6d38:	f8d6 345c 	ldr.w	r3, [r6, #1116]	; 0x45c
    6d3c:	f403 3380 	and.w	r3, r3, #65536	; 0x10000
    6d40:	b93c      	cbnz	r4, 6d52 <clock_stop+0x122>
    6d42:	2b00      	cmp	r3, #0
    6d44:	d0d5      	beq.n	6cf2 <clock_stop+0xc2>
    6d46:	2001      	movs	r0, #1
    6d48:	f7ff ff5d 	bl	6c06 <nrfx_busy_wait>
    6d4c:	3d01      	subs	r5, #1
    6d4e:	d1f3      	bne.n	6d38 <clock_stop+0x108>
    6d50:	e7cf      	b.n	6cf2 <clock_stop+0xc2>
    6d52:	f8d6 245c 	ldr.w	r2, [r6, #1116]	; 0x45c
    6d56:	f002 0201 	and.w	r2, r2, #1
    6d5a:	7022      	strb	r2, [r4, #0]
    6d5c:	2b00      	cmp	r3, #0
    6d5e:	d0c8      	beq.n	6cf2 <clock_stop+0xc2>
    6d60:	f89d 0007 	ldrb.w	r0, [sp, #7]
    6d64:	2801      	cmp	r0, #1
    6d66:	d0ef      	beq.n	6d48 <clock_stop+0x118>
    6d68:	e7c3      	b.n	6cf2 <clock_stop+0xc2>
    6d6a:	f242 7510 	movw	r5, #10000	; 0x2710
    6d6e:	f04f 2650 	mov.w	r6, #1342197760	; 0x50005000
    6d72:	f8d6 3454 	ldr.w	r3, [r6, #1108]	; 0x454
    6d76:	03db      	lsls	r3, r3, #15
    6d78:	d5bb      	bpl.n	6cf2 <clock_stop+0xc2>
    6d7a:	b92c      	cbnz	r4, 6d88 <clock_stop+0x158>
    6d7c:	2001      	movs	r0, #1
    6d7e:	f7ff ff42 	bl	6c06 <nrfx_busy_wait>
    6d82:	3d01      	subs	r5, #1
    6d84:	d1f5      	bne.n	6d72 <clock_stop+0x142>
    6d86:	e7b4      	b.n	6cf2 <clock_stop+0xc2>
    6d88:	f89d 0007 	ldrb.w	r0, [sp, #7]
    6d8c:	2801      	cmp	r0, #1
    6d8e:	d0f6      	beq.n	6d7e <clock_stop+0x14e>
    6d90:	e7af      	b.n	6cf2 <clock_stop+0xc2>

00006d92 <nrfx_clock_stop>:
    6d92:	f7ff bf4d 	b.w	6c30 <clock_stop>

00006d96 <nrf_gpio_reconfigure>:
    6d96:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
    6d98:	4616      	mov	r6, r2
    6d9a:	e9dd 4708 	ldrd	r4, r7, [sp, #32]
    6d9e:	9001      	str	r0, [sp, #4]
    6da0:	a801      	add	r0, sp, #4
    6da2:	461d      	mov	r5, r3
    6da4:	f7fc fb3c 	bl	3420 <nrf_gpio_pin_port_decode>
    6da8:	9b01      	ldr	r3, [sp, #4]
    6daa:	f1b6 0c00 	subs.w	ip, r6, #0
    6dae:	bf18      	it	ne
    6db0:	f04f 0c01 	movne.w	ip, #1
    6db4:	eb00 0083 	add.w	r0, r0, r3, lsl #2
    6db8:	1e0b      	subs	r3, r1, #0
    6dba:	bf18      	it	ne
    6dbc:	2301      	movne	r3, #1
    6dbe:	2d00      	cmp	r5, #0
    6dc0:	ea43 034c 	orr.w	r3, r3, ip, lsl #1
    6dc4:	bf14      	ite	ne
    6dc6:	f04f 0c0c 	movne.w	ip, #12
    6dca:	f04f 0c00 	moveq.w	ip, #0
    6dce:	2c00      	cmp	r4, #0
    6dd0:	ea43 030c 	orr.w	r3, r3, ip
    6dd4:	bf14      	ite	ne
    6dd6:	f44f 6c70 	movne.w	ip, #3840	; 0xf00
    6dda:	f04f 0c00 	moveq.w	ip, #0
    6dde:	2f00      	cmp	r7, #0
    6de0:	ea43 030c 	orr.w	r3, r3, ip
    6de4:	bf14      	ite	ne
    6de6:	f44f 3c40 	movne.w	ip, #196608	; 0x30000
    6dea:	f04f 0c00 	moveq.w	ip, #0
    6dee:	f8d0 2200 	ldr.w	r2, [r0, #512]	; 0x200
    6df2:	ea43 030c 	orr.w	r3, r3, ip
    6df6:	ea22 0303 	bic.w	r3, r2, r3
    6dfa:	b101      	cbz	r1, 6dfe <nrf_gpio_reconfigure+0x68>
    6dfc:	7809      	ldrb	r1, [r1, #0]
    6dfe:	b10e      	cbz	r6, 6e04 <nrf_gpio_reconfigure+0x6e>
    6e00:	7836      	ldrb	r6, [r6, #0]
    6e02:	0076      	lsls	r6, r6, #1
    6e04:	4319      	orrs	r1, r3
    6e06:	b10d      	cbz	r5, 6e0c <nrf_gpio_reconfigure+0x76>
    6e08:	782d      	ldrb	r5, [r5, #0]
    6e0a:	00ad      	lsls	r5, r5, #2
    6e0c:	4331      	orrs	r1, r6
    6e0e:	b10c      	cbz	r4, 6e14 <nrf_gpio_reconfigure+0x7e>
    6e10:	7824      	ldrb	r4, [r4, #0]
    6e12:	0224      	lsls	r4, r4, #8
    6e14:	4329      	orrs	r1, r5
    6e16:	b10f      	cbz	r7, 6e1c <nrf_gpio_reconfigure+0x86>
    6e18:	783f      	ldrb	r7, [r7, #0]
    6e1a:	043f      	lsls	r7, r7, #16
    6e1c:	430c      	orrs	r4, r1
    6e1e:	433c      	orrs	r4, r7
    6e20:	f8c0 4200 	str.w	r4, [r0, #512]	; 0x200
    6e24:	b003      	add	sp, #12
    6e26:	bdf0      	pop	{r4, r5, r6, r7, pc}

00006e28 <nrf_gpio_cfg_sense_set>:
    6e28:	b51f      	push	{r0, r1, r2, r3, r4, lr}
    6e2a:	f10d 030f 	add.w	r3, sp, #15
    6e2e:	9301      	str	r3, [sp, #4]
    6e30:	2300      	movs	r3, #0
    6e32:	f88d 100f 	strb.w	r1, [sp, #15]
    6e36:	461a      	mov	r2, r3
    6e38:	4619      	mov	r1, r3
    6e3a:	9300      	str	r3, [sp, #0]
    6e3c:	f7ff ffab 	bl	6d96 <nrf_gpio_reconfigure>
    6e40:	b005      	add	sp, #20
    6e42:	f85d fb04 	ldr.w	pc, [sp], #4

00006e46 <pin_trigger_disable>:
    6e46:	b538      	push	{r3, r4, r5, lr}
    6e48:	4605      	mov	r5, r0
    6e4a:	4608      	mov	r0, r1
    6e4c:	460c      	mov	r4, r1
    6e4e:	f7fc fb3b 	bl	34c8 <pin_in_use_by_te.constprop.0>
    6e52:	b1b0      	cbz	r0, 6e82 <pin_trigger_disable+0x3c>
    6e54:	4608      	mov	r0, r1
    6e56:	f7fc fb2b 	bl	34b0 <pin_is_output.constprop.0>
    6e5a:	b990      	cbnz	r0, 6e82 <pin_trigger_disable+0x3c>
    6e5c:	4608      	mov	r0, r1
    6e5e:	f7fc fb1b 	bl	3498 <pin_te_get.constprop.0>
    6e62:	2301      	movs	r3, #1
    6e64:	682a      	ldr	r2, [r5, #0]
    6e66:	4083      	lsls	r3, r0
    6e68:	f8c2 3308 	str.w	r3, [r2, #776]	; 0x308
    6e6c:	682a      	ldr	r2, [r5, #0]
    6e6e:	b203      	sxth	r3, r0
    6e70:	eb02 0383 	add.w	r3, r2, r3, lsl #2
    6e74:	f8d3 2510 	ldr.w	r2, [r3, #1296]	; 0x510
    6e78:	f022 0203 	bic.w	r2, r2, #3
    6e7c:	f8c3 2510 	str.w	r2, [r3, #1296]	; 0x510
    6e80:	bd38      	pop	{r3, r4, r5, pc}
    6e82:	4620      	mov	r0, r4
    6e84:	e8bd 4038 	ldmia.w	sp!, {r3, r4, r5, lr}
    6e88:	2100      	movs	r1, #0
    6e8a:	f7ff bfcd 	b.w	6e28 <nrf_gpio_cfg_sense_set>

00006e8e <nrfx_gpiote_pin_uninit>:
    6e8e:	f7fc bb9f 	b.w	35d0 <pin_uninit>

00006e92 <nrfx_gpiote_trigger_disable>:
    6e92:	f7ff bfd8 	b.w	6e46 <pin_trigger_disable>

00006e96 <xfer_completeness_check>:
    6e96:	f891 2020 	ldrb.w	r2, [r1, #32]
    6e9a:	4603      	mov	r3, r0
    6e9c:	2a03      	cmp	r2, #3
    6e9e:	d829      	bhi.n	6ef4 <xfer_completeness_check+0x5e>
    6ea0:	e8df f002 	tbb	[pc, r2]
    6ea4:	02192521 	.word	0x02192521
    6ea8:	688a      	ldr	r2, [r1, #8]
    6eaa:	0350      	lsls	r0, r2, #13
    6eac:	d504      	bpl.n	6eb8 <xfer_completeness_check+0x22>
    6eae:	f8d3 254c 	ldr.w	r2, [r3, #1356]	; 0x54c
    6eb2:	6908      	ldr	r0, [r1, #16]
    6eb4:	4290      	cmp	r0, r2
    6eb6:	d107      	bne.n	6ec8 <xfer_completeness_check+0x32>
    6eb8:	688a      	ldr	r2, [r1, #8]
    6eba:	0352      	lsls	r2, r2, #13
    6ebc:	d41a      	bmi.n	6ef4 <xfer_completeness_check+0x5e>
    6ebe:	f8d3 254c 	ldr.w	r2, [r3, #1356]	; 0x54c
    6ec2:	6989      	ldr	r1, [r1, #24]
    6ec4:	4291      	cmp	r1, r2
    6ec6:	d015      	beq.n	6ef4 <xfer_completeness_check+0x5e>
    6ec8:	2000      	movs	r0, #0
    6eca:	2206      	movs	r2, #6
    6ecc:	f8c3 0500 	str.w	r0, [r3, #1280]	; 0x500
    6ed0:	f8c3 2500 	str.w	r2, [r3, #1280]	; 0x500
    6ed4:	4770      	bx	lr
    6ed6:	f8d3 254c 	ldr.w	r2, [r3, #1356]	; 0x54c
    6eda:	6908      	ldr	r0, [r1, #16]
    6edc:	4290      	cmp	r0, r2
    6ede:	d1f3      	bne.n	6ec8 <xfer_completeness_check+0x32>
    6ee0:	f8d3 253c 	ldr.w	r2, [r3, #1340]	; 0x53c
    6ee4:	e7ed      	b.n	6ec2 <xfer_completeness_check+0x2c>
    6ee6:	f8d3 254c 	ldr.w	r2, [r3, #1356]	; 0x54c
    6eea:	6909      	ldr	r1, [r1, #16]
    6eec:	e7ea      	b.n	6ec4 <xfer_completeness_check+0x2e>
    6eee:	f8d3 253c 	ldr.w	r2, [r3, #1340]	; 0x53c
    6ef2:	e7fa      	b.n	6eea <xfer_completeness_check+0x54>
    6ef4:	2001      	movs	r0, #1
    6ef6:	4770      	bx	lr

00006ef8 <pins_configure>:
    6ef8:	b570      	push	{r4, r5, r6, lr}
    6efa:	7bc3      	ldrb	r3, [r0, #15]
    6efc:	4604      	mov	r4, r0
    6efe:	b10b      	cbz	r3, 6f04 <pins_configure+0xc>
    6f00:	7b83      	ldrb	r3, [r0, #14]
    6f02:	b9c3      	cbnz	r3, 6f36 <pins_configure+0x3e>
    6f04:	68a3      	ldr	r3, [r4, #8]
    6f06:	f1b3 6f7f 	cmp.w	r3, #267386880	; 0xff00000
    6f0a:	d31b      	bcc.n	6f44 <pins_configure+0x4c>
    6f0c:	6823      	ldr	r3, [r4, #0]
    6f0e:	2b22      	cmp	r3, #34	; 0x22
    6f10:	d113      	bne.n	6f3a <pins_configure+0x42>
    6f12:	6863      	ldr	r3, [r4, #4]
    6f14:	2b23      	cmp	r3, #35	; 0x23
    6f16:	d117      	bne.n	6f48 <pins_configure+0x50>
    6f18:	250b      	movs	r5, #11
    6f1a:	7ba6      	ldrb	r6, [r4, #14]
    6f1c:	b95e      	cbnz	r6, 6f36 <pins_configure+0x3e>
    6f1e:	462b      	mov	r3, r5
    6f20:	2203      	movs	r2, #3
    6f22:	4631      	mov	r1, r6
    6f24:	6820      	ldr	r0, [r4, #0]
    6f26:	f7fc fe6d 	bl	3c04 <nrf_gpio_cfg.constprop.0>
    6f2a:	462b      	mov	r3, r5
    6f2c:	2203      	movs	r2, #3
    6f2e:	4631      	mov	r1, r6
    6f30:	6860      	ldr	r0, [r4, #4]
    6f32:	f7fc fe67 	bl	3c04 <nrf_gpio_cfg.constprop.0>
    6f36:	2001      	movs	r0, #1
    6f38:	bd70      	pop	{r4, r5, r6, pc}
    6f3a:	2b23      	cmp	r3, #35	; 0x23
    6f3c:	d104      	bne.n	6f48 <pins_configure+0x50>
    6f3e:	6863      	ldr	r3, [r4, #4]
    6f40:	2b22      	cmp	r3, #34	; 0x22
    6f42:	e7e8      	b.n	6f16 <pins_configure+0x1e>
    6f44:	2506      	movs	r5, #6
    6f46:	e7e8      	b.n	6f1a <pins_configure+0x22>
    6f48:	2000      	movs	r0, #0
    6f4a:	e7f5      	b.n	6f38 <pins_configure+0x40>

00006f4c <__nrfy_internal_twim_event_handle.isra.0>:
    6f4c:	b530      	push	{r4, r5, lr}
    6f4e:	2401      	movs	r4, #1
    6f50:	f5a2 7580 	sub.w	r5, r2, #256	; 0x100
    6f54:	08ad      	lsrs	r5, r5, #2
    6f56:	40ac      	lsls	r4, r5
    6f58:	420c      	tst	r4, r1
    6f5a:	d007      	beq.n	6f6c <__nrfy_internal_twim_event_handle.isra.0+0x20>
    6f5c:	5881      	ldr	r1, [r0, r2]
    6f5e:	b129      	cbz	r1, 6f6c <__nrfy_internal_twim_event_handle.isra.0+0x20>
    6f60:	2100      	movs	r1, #0
    6f62:	5081      	str	r1, [r0, r2]
    6f64:	5882      	ldr	r2, [r0, r2]
    6f66:	681a      	ldr	r2, [r3, #0]
    6f68:	4322      	orrs	r2, r4
    6f6a:	601a      	str	r2, [r3, #0]
    6f6c:	bd30      	pop	{r4, r5, pc}

00006f6e <__nrfy_internal_twim_events_process.constprop.0>:
    6f6e:	2300      	movs	r3, #0
    6f70:	b513      	push	{r0, r1, r4, lr}
    6f72:	460c      	mov	r4, r1
    6f74:	9301      	str	r3, [sp, #4]
    6f76:	f44f 72a4 	mov.w	r2, #328	; 0x148
    6f7a:	ab01      	add	r3, sp, #4
    6f7c:	f7ff ffe6 	bl	6f4c <__nrfy_internal_twim_event_handle.isra.0>
    6f80:	4621      	mov	r1, r4
    6f82:	f44f 7282 	mov.w	r2, #260	; 0x104
    6f86:	f7ff ffe1 	bl	6f4c <__nrfy_internal_twim_event_handle.isra.0>
    6f8a:	4621      	mov	r1, r4
    6f8c:	f44f 7292 	mov.w	r2, #292	; 0x124
    6f90:	f7ff ffdc 	bl	6f4c <__nrfy_internal_twim_event_handle.isra.0>
    6f94:	4621      	mov	r1, r4
    6f96:	f44f 72a8 	mov.w	r2, #336	; 0x150
    6f9a:	f7ff ffd7 	bl	6f4c <__nrfy_internal_twim_event_handle.isra.0>
    6f9e:	4621      	mov	r1, r4
    6fa0:	f44f 72a6 	mov.w	r2, #332	; 0x14c
    6fa4:	f7ff ffd2 	bl	6f4c <__nrfy_internal_twim_event_handle.isra.0>
    6fa8:	4621      	mov	r1, r4
    6faa:	f44f 72b0 	mov.w	r2, #352	; 0x160
    6fae:	f7ff ffcd 	bl	6f4c <__nrfy_internal_twim_event_handle.isra.0>
    6fb2:	f44f 72ae 	mov.w	r2, #348	; 0x15c
    6fb6:	4621      	mov	r1, r4
    6fb8:	f7ff ffc8 	bl	6f4c <__nrfy_internal_twim_event_handle.isra.0>
    6fbc:	9801      	ldr	r0, [sp, #4]
    6fbe:	b002      	add	sp, #8
    6fc0:	bd10      	pop	{r4, pc}

00006fc2 <nrf_gpio_pin_set>:
    6fc2:	b507      	push	{r0, r1, r2, lr}
    6fc4:	9001      	str	r0, [sp, #4]
    6fc6:	a801      	add	r0, sp, #4
    6fc8:	f7fd f932 	bl	4230 <nrf_gpio_pin_port_decode>
    6fcc:	2301      	movs	r3, #1
    6fce:	9a01      	ldr	r2, [sp, #4]
    6fd0:	4093      	lsls	r3, r2
    6fd2:	6083      	str	r3, [r0, #8]
    6fd4:	b003      	add	sp, #12
    6fd6:	f85d fb04 	ldr.w	pc, [sp], #4

00006fda <z_impl_k_busy_wait>:
    6fda:	b108      	cbz	r0, 6fe0 <z_impl_k_busy_wait+0x6>
    6fdc:	f7fa be5e 	b.w	1c9c <arch_busy_wait>
    6fe0:	4770      	bx	lr

00006fe2 <z_device_state_init>:
    6fe2:	4770      	bx	lr

00006fe4 <z_impl_device_is_ready>:
    6fe4:	b140      	cbz	r0, 6ff8 <z_impl_device_is_ready+0x14>
    6fe6:	68c3      	ldr	r3, [r0, #12]
    6fe8:	7858      	ldrb	r0, [r3, #1]
    6fea:	f010 0001 	ands.w	r0, r0, #1
    6fee:	bf1e      	ittt	ne
    6ff0:	7818      	ldrbne	r0, [r3, #0]
    6ff2:	fab0 f080 	clzne	r0, r0
    6ff6:	0940      	lsrne	r0, r0, #5
    6ff8:	4770      	bx	lr

00006ffa <arch_system_halt>:
    6ffa:	f3ef 8311 	mrs	r3, BASEPRI
    6ffe:	2320      	movs	r3, #32
    7000:	f383 8812 	msr	BASEPRI_MAX, r3
    7004:	f3bf 8f6f 	isb	sy
    7008:	e7fe      	b.n	7008 <arch_system_halt+0xe>

0000700a <k_sys_fatal_error_handler>:
    700a:	b508      	push	{r3, lr}
    700c:	f7ff fff5 	bl	6ffa <arch_system_halt>

00007010 <do_device_init>:
    7010:	b510      	push	{r4, lr}
    7012:	e9d0 3400 	ldrd	r3, r4, [r0]
    7016:	b933      	cbnz	r3, 7026 <do_device_init+0x16>
    7018:	2000      	movs	r0, #0
    701a:	68e2      	ldr	r2, [r4, #12]
    701c:	7853      	ldrb	r3, [r2, #1]
    701e:	f043 0301 	orr.w	r3, r3, #1
    7022:	7053      	strb	r3, [r2, #1]
    7024:	bd10      	pop	{r4, pc}
    7026:	4620      	mov	r0, r4
    7028:	4798      	blx	r3
    702a:	2800      	cmp	r0, #0
    702c:	d0f4      	beq.n	7018 <do_device_init+0x8>
    702e:	2800      	cmp	r0, #0
    7030:	bfb8      	it	lt
    7032:	4240      	neglt	r0, r0
    7034:	28ff      	cmp	r0, #255	; 0xff
    7036:	bfa8      	it	ge
    7038:	20ff      	movge	r0, #255	; 0xff
    703a:	68e3      	ldr	r3, [r4, #12]
    703c:	7018      	strb	r0, [r3, #0]
    703e:	e7ec      	b.n	701a <do_device_init+0xa>

00007040 <z_early_memset>:
    7040:	f000 b8f4 	b.w	722c <memset>

00007044 <z_early_memcpy>:
    7044:	f000 b8e5 	b.w	7212 <memcpy>

00007048 <z_init_static>:
    7048:	4770      	bx	lr

0000704a <idle>:
    704a:	2420      	movs	r4, #32
    704c:	b508      	push	{r3, lr}
    704e:	f3ef 8311 	mrs	r3, BASEPRI
    7052:	f384 8812 	msr	BASEPRI_MAX, r4
    7056:	f3bf 8f6f 	isb	sy
    705a:	f7ff fae8 	bl	662e <arch_cpu_idle>
    705e:	e7f6      	b.n	704e <idle+0x4>

00007060 <z_impl_k_sem_init>:
    7060:	b13a      	cbz	r2, 7072 <z_impl_k_sem_init+0x12>
    7062:	428a      	cmp	r2, r1
    7064:	d305      	bcc.n	7072 <z_impl_k_sem_init+0x12>
    7066:	e9c0 1202 	strd	r1, r2, [r0, #8]
    706a:	e9c0 0000 	strd	r0, r0, [r0]
    706e:	2000      	movs	r0, #0
    7070:	4770      	bx	lr
    7072:	f06f 0015 	mvn.w	r0, #21
    7076:	4770      	bx	lr

00007078 <k_is_in_isr>:
    7078:	f3ef 8005 	mrs	r0, IPSR
    707c:	3800      	subs	r0, #0
    707e:	bf18      	it	ne
    7080:	2001      	movne	r0, #1
    7082:	4770      	bx	lr

00007084 <z_impl_k_thread_start>:
    7084:	f7fd bca4 	b.w	49d0 <z_sched_start>

00007088 <sys_dlist_remove>:
    7088:	e9d0 3200 	ldrd	r3, r2, [r0]
    708c:	6013      	str	r3, [r2, #0]
    708e:	605a      	str	r2, [r3, #4]
    7090:	2300      	movs	r3, #0
    7092:	e9c0 3300 	strd	r3, r3, [r0]
    7096:	4770      	bx	lr

00007098 <unpend_thread_no_timeout>:
    7098:	b508      	push	{r3, lr}
    709a:	f7ff fff5 	bl	7088 <sys_dlist_remove>
    709e:	7b43      	ldrb	r3, [r0, #13]
    70a0:	f023 0302 	bic.w	r3, r3, #2
    70a4:	7343      	strb	r3, [r0, #13]
    70a6:	2300      	movs	r3, #0
    70a8:	6083      	str	r3, [r0, #8]
    70aa:	bd08      	pop	{r3, pc}

000070ac <add_to_waitq_locked>:
    70ac:	b538      	push	{r3, r4, r5, lr}
    70ae:	4604      	mov	r4, r0
    70b0:	460d      	mov	r5, r1
    70b2:	f7fd fb0f 	bl	46d4 <unready_thread>
    70b6:	7b63      	ldrb	r3, [r4, #13]
    70b8:	f043 0302 	orr.w	r3, r3, #2
    70bc:	7363      	strb	r3, [r4, #13]
    70be:	b1e5      	cbz	r5, 70fa <add_to_waitq_locked+0x4e>
    70c0:	60a5      	str	r5, [r4, #8]
    70c2:	682b      	ldr	r3, [r5, #0]
    70c4:	429d      	cmp	r5, r3
    70c6:	d109      	bne.n	70dc <add_to_waitq_locked+0x30>
    70c8:	686b      	ldr	r3, [r5, #4]
    70ca:	e9c4 5300 	strd	r5, r3, [r4]
    70ce:	601c      	str	r4, [r3, #0]
    70d0:	606c      	str	r4, [r5, #4]
    70d2:	e012      	b.n	70fa <add_to_waitq_locked+0x4e>
    70d4:	686a      	ldr	r2, [r5, #4]
    70d6:	429a      	cmp	r2, r3
    70d8:	d0f6      	beq.n	70c8 <add_to_waitq_locked+0x1c>
    70da:	681b      	ldr	r3, [r3, #0]
    70dc:	2b00      	cmp	r3, #0
    70de:	d0f3      	beq.n	70c8 <add_to_waitq_locked+0x1c>
    70e0:	f994 200e 	ldrsb.w	r2, [r4, #14]
    70e4:	f993 100e 	ldrsb.w	r1, [r3, #14]
    70e8:	428a      	cmp	r2, r1
    70ea:	d0f3      	beq.n	70d4 <add_to_waitq_locked+0x28>
    70ec:	4291      	cmp	r1, r2
    70ee:	ddf1      	ble.n	70d4 <add_to_waitq_locked+0x28>
    70f0:	685a      	ldr	r2, [r3, #4]
    70f2:	e9c4 3200 	strd	r3, r2, [r4]
    70f6:	6014      	str	r4, [r2, #0]
    70f8:	605c      	str	r4, [r3, #4]
    70fa:	bd38      	pop	{r3, r4, r5, pc}

000070fc <z_ready_thread>:
    70fc:	b510      	push	{r4, lr}
    70fe:	f3ef 8411 	mrs	r4, BASEPRI
    7102:	2320      	movs	r3, #32
    7104:	f383 8812 	msr	BASEPRI_MAX, r3
    7108:	f3bf 8f6f 	isb	sy
    710c:	f7fd fb0c 	bl	4728 <ready_thread>
    7110:	f384 8811 	msr	BASEPRI, r4
    7114:	f3bf 8f6f 	isb	sy
    7118:	bd10      	pop	{r4, pc}

0000711a <z_impl_k_thread_suspend>:
    711a:	b510      	push	{r4, lr}
    711c:	4604      	mov	r4, r0
    711e:	3018      	adds	r0, #24
    7120:	f000 f85c 	bl	71dc <z_abort_timeout>
    7124:	f3ef 8111 	mrs	r1, BASEPRI
    7128:	2320      	movs	r3, #32
    712a:	f383 8812 	msr	BASEPRI_MAX, r3
    712e:	f3bf 8f6f 	isb	sy
    7132:	7b62      	ldrb	r2, [r4, #13]
    7134:	f012 0210 	ands.w	r2, r2, #16
    7138:	d004      	beq.n	7144 <z_impl_k_thread_suspend+0x2a>
    713a:	f381 8811 	msr	BASEPRI, r1
    713e:	f3bf 8f6f 	isb	sy
    7142:	bd10      	pop	{r4, pc}
    7144:	4620      	mov	r0, r4
    7146:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
    714a:	f7fd bb33 	b.w	47b4 <z_thread_halt>

0000714e <z_sched_wake_thread>:
    714e:	b538      	push	{r3, r4, r5, lr}
    7150:	4604      	mov	r4, r0
    7152:	f3ef 8511 	mrs	r5, BASEPRI
    7156:	2320      	movs	r3, #32
    7158:	f383 8812 	msr	BASEPRI_MAX, r3
    715c:	f3bf 8f6f 	isb	sy
    7160:	7b43      	ldrb	r3, [r0, #13]
    7162:	f013 0f28 	tst.w	r3, #40	; 0x28
    7166:	d10b      	bne.n	7180 <z_sched_wake_thread+0x32>
    7168:	6883      	ldr	r3, [r0, #8]
    716a:	b10b      	cbz	r3, 7170 <z_sched_wake_thread+0x22>
    716c:	f7ff ff94 	bl	7098 <unpend_thread_no_timeout>
    7170:	7b63      	ldrb	r3, [r4, #13]
    7172:	b951      	cbnz	r1, 718a <z_sched_wake_thread+0x3c>
    7174:	f003 03fb 	and.w	r3, r3, #251	; 0xfb
    7178:	4620      	mov	r0, r4
    717a:	7363      	strb	r3, [r4, #13]
    717c:	f7fd fad4 	bl	4728 <ready_thread>
    7180:	f385 8811 	msr	BASEPRI, r5
    7184:	f3bf 8f6f 	isb	sy
    7188:	bd38      	pop	{r3, r4, r5, pc}
    718a:	f003 03eb 	and.w	r3, r3, #235	; 0xeb
    718e:	e7f3      	b.n	7178 <z_sched_wake_thread+0x2a>

00007190 <z_thread_timeout>:
    7190:	2101      	movs	r1, #1
    7192:	3818      	subs	r0, #24
    7194:	f7ff bfdb 	b.w	714e <z_sched_wake_thread>

00007198 <z_thread_abort>:
    7198:	f3ef 8111 	mrs	r1, BASEPRI
    719c:	2220      	movs	r2, #32
    719e:	f382 8812 	msr	BASEPRI_MAX, r2
    71a2:	f3bf 8f6f 	isb	sy
    71a6:	7b02      	ldrb	r2, [r0, #12]
    71a8:	07d2      	lsls	r2, r2, #31
    71aa:	d50c      	bpl.n	71c6 <z_thread_abort+0x2e>
    71ac:	f381 8811 	msr	BASEPRI, r1
    71b0:	f3bf 8f6f 	isb	sy
    71b4:	2300      	movs	r3, #0
    71b6:	f383 8811 	msr	BASEPRI, r3
    71ba:	f3bf 8f6f 	isb	sy
    71be:	2304      	movs	r3, #4
    71c0:	4618      	mov	r0, r3
    71c2:	df02      	svc	2
    71c4:	4770      	bx	lr
    71c6:	7b43      	ldrb	r3, [r0, #13]
    71c8:	071b      	lsls	r3, r3, #28
    71ca:	d504      	bpl.n	71d6 <z_thread_abort+0x3e>
    71cc:	f381 8811 	msr	BASEPRI, r1
    71d0:	f3bf 8f6f 	isb	sy
    71d4:	4770      	bx	lr
    71d6:	2201      	movs	r2, #1
    71d8:	f7fd baec 	b.w	47b4 <z_thread_halt>

000071dc <z_abort_timeout>:
    71dc:	b510      	push	{r4, lr}
    71de:	f3ef 8411 	mrs	r4, BASEPRI
    71e2:	2220      	movs	r2, #32
    71e4:	f382 8812 	msr	BASEPRI_MAX, r2
    71e8:	f3bf 8f6f 	isb	sy
    71ec:	6803      	ldr	r3, [r0, #0]
    71ee:	b13b      	cbz	r3, 7200 <z_abort_timeout+0x24>
    71f0:	f7fd fdc8 	bl	4d84 <remove_timeout>
    71f4:	2000      	movs	r0, #0
    71f6:	f384 8811 	msr	BASEPRI, r4
    71fa:	f3bf 8f6f 	isb	sy
    71fe:	bd10      	pop	{r4, pc}
    7200:	f06f 0015 	mvn.w	r0, #21
    7204:	e7f7      	b.n	71f6 <z_abort_timeout+0x1a>

00007206 <sys_clock_tick_get_32>:
    7206:	b508      	push	{r3, lr}
    7208:	f7fd feda 	bl	4fc0 <sys_clock_tick_get>
    720c:	bd08      	pop	{r3, pc}

0000720e <z_impl_k_uptime_ticks>:
    720e:	f7fd bed7 	b.w	4fc0 <sys_clock_tick_get>

00007212 <memcpy>:
    7212:	440a      	add	r2, r1
    7214:	1e43      	subs	r3, r0, #1
    7216:	4291      	cmp	r1, r2
    7218:	d100      	bne.n	721c <memcpy+0xa>
    721a:	4770      	bx	lr
    721c:	b510      	push	{r4, lr}
    721e:	f811 4b01 	ldrb.w	r4, [r1], #1
    7222:	4291      	cmp	r1, r2
    7224:	f803 4f01 	strb.w	r4, [r3, #1]!
    7228:	d1f9      	bne.n	721e <memcpy+0xc>
    722a:	bd10      	pop	{r4, pc}

0000722c <memset>:
    722c:	4402      	add	r2, r0
    722e:	4603      	mov	r3, r0
    7230:	4293      	cmp	r3, r2
    7232:	d100      	bne.n	7236 <memset+0xa>
    7234:	4770      	bx	lr
    7236:	f803 1b01 	strb.w	r1, [r3], #1
    723a:	e7f9      	b.n	7230 <memset+0x4>

0000723c <strnlen>:
    723c:	4602      	mov	r2, r0
    723e:	4401      	add	r1, r0
    7240:	b510      	push	{r4, lr}
    7242:	428a      	cmp	r2, r1
    7244:	4613      	mov	r3, r2
    7246:	d003      	beq.n	7250 <strnlen+0x14>
    7248:	781c      	ldrb	r4, [r3, #0]
    724a:	3201      	adds	r2, #1
    724c:	2c00      	cmp	r4, #0
    724e:	d1f8      	bne.n	7242 <strnlen+0x6>
    7250:	1a18      	subs	r0, r3, r0
    7252:	bd10      	pop	{r4, pc}

00007254 <__ultoa_invert>:
    7254:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
    7258:	f1c3 0937 	rsb	r9, r3, #55	; 0x37
    725c:	4607      	mov	r7, r0
    725e:	4688      	mov	r8, r1
    7260:	f003 051f 	and.w	r5, r3, #31
    7264:	fa5f f989 	uxtb.w	r9, r9
    7268:	4616      	mov	r6, r2
    726a:	f04f 0a00 	mov.w	sl, #0
    726e:	4638      	mov	r0, r7
    7270:	4641      	mov	r1, r8
    7272:	462a      	mov	r2, r5
    7274:	4653      	mov	r3, sl
    7276:	f7f9 fb8d 	bl	994 <__aeabi_uldivmod>
    727a:	4643      	mov	r3, r8
    727c:	b2d4      	uxtb	r4, r2
    727e:	463a      	mov	r2, r7
    7280:	4688      	mov	r8, r1
    7282:	4607      	mov	r7, r0
    7284:	2c09      	cmp	r4, #9
    7286:	bf84      	itt	hi
    7288:	444c      	addhi	r4, r9
    728a:	b2e4      	uxtbhi	r4, r4
    728c:	42aa      	cmp	r2, r5
    728e:	f104 0430 	add.w	r4, r4, #48	; 0x30
    7292:	eb73 030a 	sbcs.w	r3, r3, sl
    7296:	f806 4b01 	strb.w	r4, [r6], #1
    729a:	d2e8      	bcs.n	726e <__ultoa_invert+0x1a>
    729c:	4630      	mov	r0, r6
    729e:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}

000072a2 <mulShiftAll64>:
    72a2:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    72a6:	1806      	adds	r6, r0, r0
    72a8:	b087      	sub	sp, #28
    72aa:	4699      	mov	r9, r3
    72ac:	4615      	mov	r5, r2
    72ae:	eb41 0401 	adc.w	r4, r1, r1
    72b2:	ab02      	add	r3, sp, #8
    72b4:	4630      	mov	r0, r6
    72b6:	f8dd b044 	ldr.w	fp, [sp, #68]	; 0x44
    72ba:	4621      	mov	r1, r4
    72bc:	9300      	str	r3, [sp, #0]
    72be:	f1a9 0a41 	sub.w	sl, r9, #65	; 0x41
    72c2:	e9d2 2300 	ldrd	r2, r3, [r2]
    72c6:	f000 f8a6 	bl	7416 <__umul128>
    72ca:	ab04      	add	r3, sp, #16
    72cc:	4607      	mov	r7, r0
    72ce:	4688      	mov	r8, r1
    72d0:	4630      	mov	r0, r6
    72d2:	4621      	mov	r1, r4
    72d4:	9300      	str	r3, [sp, #0]
    72d6:	e9d5 2302 	ldrd	r2, r3, [r5, #8]
    72da:	f000 f89c 	bl	7416 <__umul128>
    72de:	2200      	movs	r2, #0
    72e0:	e9dd 6302 	ldrd	r6, r3, [sp, #8]
    72e4:	1984      	adds	r4, r0, r6
    72e6:	eb51 0603 	adcs.w	r6, r1, r3
    72ea:	9b04      	ldr	r3, [sp, #16]
    72ec:	bf28      	it	cs
    72ee:	2201      	movcs	r2, #1
    72f0:	e9d5 0100 	ldrd	r0, r1, [r5]
    72f4:	18d2      	adds	r2, r2, r3
    72f6:	9b05      	ldr	r3, [sp, #20]
    72f8:	f143 0300 	adc.w	r3, r3, #0
    72fc:	1838      	adds	r0, r7, r0
    72fe:	eb48 0101 	adc.w	r1, r8, r1
    7302:	42b8      	cmp	r0, r7
    7304:	eb71 0108 	sbcs.w	r1, r1, r8
    7308:	e9d5 c102 	ldrd	ip, r1, [r5, #8]
    730c:	bf34      	ite	cc
    730e:	2001      	movcc	r0, #1
    7310:	2000      	movcs	r0, #0
    7312:	eb14 0c0c 	adds.w	ip, r4, ip
    7316:	f8cd a000 	str.w	sl, [sp]
    731a:	eb46 0101 	adc.w	r1, r6, r1
    731e:	eb10 000c 	adds.w	r0, r0, ip
    7322:	f141 0100 	adc.w	r1, r1, #0
    7326:	42a0      	cmp	r0, r4
    7328:	eb71 0c06 	sbcs.w	ip, r1, r6
    732c:	bf34      	ite	cc
    732e:	f04f 0c01 	movcc.w	ip, #1
    7332:	f04f 0c00 	movcs.w	ip, #0
    7336:	e9cd 2304 	strd	r2, r3, [sp, #16]
    733a:	eb1c 0202 	adds.w	r2, ip, r2
    733e:	f143 0300 	adc.w	r3, r3, #0
    7342:	f000 f883 	bl	744c <__shiftright128>
    7346:	9b10      	ldr	r3, [sp, #64]	; 0x40
    7348:	e9c3 0100 	strd	r0, r1, [r3]
    734c:	9b12      	ldr	r3, [sp, #72]	; 0x48
    734e:	2b01      	cmp	r3, #1
    7350:	e9dd 2304 	ldrd	r2, r3, [sp, #16]
    7354:	d129      	bne.n	73aa <mulShiftAll64+0x108>
    7356:	e9d5 0102 	ldrd	r0, r1, [r5, #8]
    735a:	e9d5 c500 	ldrd	ip, r5, [r5]
    735e:	1a20      	subs	r0, r4, r0
    7360:	f8cd a000 	str.w	sl, [sp]
    7364:	eb66 0101 	sbc.w	r1, r6, r1
    7368:	4567      	cmp	r7, ip
    736a:	eb78 0505 	sbcs.w	r5, r8, r5
    736e:	bf34      	ite	cc
    7370:	2501      	movcc	r5, #1
    7372:	2500      	movcs	r5, #0
    7374:	1b40      	subs	r0, r0, r5
    7376:	f161 0100 	sbc.w	r1, r1, #0
    737a:	4284      	cmp	r4, r0
    737c:	eb76 0501 	sbcs.w	r5, r6, r1
    7380:	bf34      	ite	cc
    7382:	2501      	movcc	r5, #1
    7384:	2500      	movcs	r5, #0
    7386:	1b52      	subs	r2, r2, r5
    7388:	f163 0300 	sbc.w	r3, r3, #0
    738c:	f000 f85e 	bl	744c <__shiftright128>
    7390:	e9dd 2304 	ldrd	r2, r3, [sp, #16]
    7394:	e9cb 0100 	strd	r0, r1, [fp]
    7398:	4620      	mov	r0, r4
    739a:	4631      	mov	r1, r6
    739c:	f8cd a000 	str.w	sl, [sp]
    73a0:	f000 f854 	bl	744c <__shiftright128>
    73a4:	b007      	add	sp, #28
    73a6:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    73aa:	eb17 0e07 	adds.w	lr, r7, r7
    73ae:	eb48 0c08 	adc.w	ip, r8, r8
    73b2:	1920      	adds	r0, r4, r4
    73b4:	eb46 0106 	adc.w	r1, r6, r6
    73b8:	45be      	cmp	lr, r7
    73ba:	eb7c 0808 	sbcs.w	r8, ip, r8
    73be:	bf34      	ite	cc
    73c0:	2701      	movcc	r7, #1
    73c2:	2700      	movcs	r7, #0
    73c4:	19c7      	adds	r7, r0, r7
    73c6:	f141 0800 	adc.w	r8, r1, #0
    73ca:	e9d5 0100 	ldrd	r0, r1, [r5]
    73ce:	4586      	cmp	lr, r0
    73d0:	eb7c 0c01 	sbcs.w	ip, ip, r1
    73d4:	bf34      	ite	cc
    73d6:	2001      	movcc	r0, #1
    73d8:	2000      	movcs	r0, #0
    73da:	e9d5 1502 	ldrd	r1, r5, [r5, #8]
    73de:	1a38      	subs	r0, r7, r0
    73e0:	f168 0c00 	sbc.w	ip, r8, #0
    73e4:	1a40      	subs	r0, r0, r1
    73e6:	eb6c 0105 	sbc.w	r1, ip, r5
    73ea:	1892      	adds	r2, r2, r2
    73ec:	415b      	adcs	r3, r3
    73ee:	42a7      	cmp	r7, r4
    73f0:	eb78 0506 	sbcs.w	r5, r8, r6
    73f4:	bf34      	ite	cc
    73f6:	2501      	movcc	r5, #1
    73f8:	2500      	movcs	r5, #0
    73fa:	1952      	adds	r2, r2, r5
    73fc:	f143 0300 	adc.w	r3, r3, #0
    7400:	4287      	cmp	r7, r0
    7402:	eb78 0801 	sbcs.w	r8, r8, r1
    7406:	bf34      	ite	cc
    7408:	2501      	movcc	r5, #1
    740a:	2500      	movcs	r5, #0
    740c:	1b52      	subs	r2, r2, r5
    740e:	f1a9 0540 	sub.w	r5, r9, #64	; 0x40
    7412:	9500      	str	r5, [sp, #0]
    7414:	e7b8      	b.n	7388 <mulShiftAll64+0xe6>

00007416 <__umul128>:
    7416:	b5f0      	push	{r4, r5, r6, r7, lr}
    7418:	460f      	mov	r7, r1
    741a:	4604      	mov	r4, r0
    741c:	fba0 0102 	umull	r0, r1, r0, r2
    7420:	9e05      	ldr	r6, [sp, #20]
    7422:	fba7 5202 	umull	r5, r2, r7, r2
    7426:	1949      	adds	r1, r1, r5
    7428:	fba3 4504 	umull	r4, r5, r3, r4
    742c:	fba7 7303 	umull	r7, r3, r7, r3
    7430:	f142 0200 	adc.w	r2, r2, #0
    7434:	1861      	adds	r1, r4, r1
    7436:	f145 0400 	adc.w	r4, r5, #0
    743a:	19d2      	adds	r2, r2, r7
    743c:	f143 0300 	adc.w	r3, r3, #0
    7440:	1912      	adds	r2, r2, r4
    7442:	f143 0300 	adc.w	r3, r3, #0
    7446:	e9c6 2300 	strd	r2, r3, [r6]
    744a:	bdf0      	pop	{r4, r5, r6, r7, pc}

0000744c <__shiftright128>:
    744c:	b5f0      	push	{r4, r5, r6, r7, lr}
    744e:	9c05      	ldr	r4, [sp, #20]
    7450:	f1c4 0740 	rsb	r7, r4, #64	; 0x40
    7454:	f1c4 0620 	rsb	r6, r4, #32
    7458:	f1a4 0520 	sub.w	r5, r4, #32
    745c:	40e0      	lsrs	r0, r4
    745e:	fa02 f606 	lsl.w	r6, r2, r6
    7462:	40bb      	lsls	r3, r7
    7464:	fa22 f505 	lsr.w	r5, r2, r5
    7468:	40ba      	lsls	r2, r7
    746a:	4333      	orrs	r3, r6
    746c:	f1c4 0620 	rsb	r6, r4, #32
    7470:	432b      	orrs	r3, r5
    7472:	fa01 f606 	lsl.w	r6, r1, r6
    7476:	f1a4 0520 	sub.w	r5, r4, #32
    747a:	4330      	orrs	r0, r6
    747c:	fa21 f505 	lsr.w	r5, r1, r5
    7480:	40e1      	lsrs	r1, r4
    7482:	4328      	orrs	r0, r5
    7484:	4319      	orrs	r1, r3
    7486:	4310      	orrs	r0, r2
    7488:	bdf0      	pop	{r4, r5, r6, r7, pc}

0000748a <__dtox_engine>:
    748a:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
    748e:	4604      	mov	r4, r0
    7490:	0fcd      	lsrs	r5, r1, #31
    7492:	f3c1 500a 	ubfx	r0, r1, #20, #11
    7496:	f3c1 0113 	ubfx	r1, r1, #0, #20
    749a:	f240 76ff 	movw	r6, #2047	; 0x7ff
    749e:	7115      	strb	r5, [r2, #4]
    74a0:	ea54 0701 	orrs.w	r7, r4, r1
    74a4:	d007      	beq.n	74b6 <__dtox_engine+0x2c>
    74a6:	42b0      	cmp	r0, r6
    74a8:	d10c      	bne.n	74c4 <__dtox_engine+0x3a>
    74aa:	f045 0508 	orr.w	r5, r5, #8
    74ae:	2000      	movs	r0, #0
    74b0:	7115      	strb	r5, [r2, #4]
    74b2:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
    74b6:	2800      	cmp	r0, #0
    74b8:	d064      	beq.n	7584 <__dtox_engine+0xfa>
    74ba:	42b0      	cmp	r0, r6
    74bc:	d15f      	bne.n	757e <__dtox_engine+0xf4>
    74be:	f045 0504 	orr.w	r5, r5, #4
    74c2:	e7f4      	b.n	74ae <__dtox_engine+0x24>
    74c4:	2800      	cmp	r0, #0
    74c6:	d15a      	bne.n	757e <__dtox_engine+0xf4>
    74c8:	2001      	movs	r0, #1
    74ca:	f2a0 30ff 	subw	r0, r0, #1023	; 0x3ff
    74ce:	2b00      	cmp	r3, #0
    74d0:	6010      	str	r0, [r2, #0]
    74d2:	db5a      	blt.n	758a <__dtox_engine+0x100>
    74d4:	2b0c      	cmp	r3, #12
    74d6:	dc5a      	bgt.n	758e <__dtox_engine+0x104>
    74d8:	f1c3 050d 	rsb	r5, r3, #13
    74dc:	2001      	movs	r0, #1
    74de:	00ad      	lsls	r5, r5, #2
    74e0:	f105 3cff 	add.w	ip, r5, #4294967295	; 0xffffffff
    74e4:	f1a5 0721 	sub.w	r7, r5, #33	; 0x21
    74e8:	f1c5 0621 	rsb	r6, r5, #33	; 0x21
    74ec:	fa00 f707 	lsl.w	r7, r0, r7
    74f0:	fa20 f606 	lsr.w	r6, r0, r6
    74f4:	fa00 f00c 	lsl.w	r0, r0, ip
    74f8:	4337      	orrs	r7, r6
    74fa:	1806      	adds	r6, r0, r0
    74fc:	eb47 0807 	adc.w	r8, r7, r7
    7500:	f1d6 0e00 	rsbs	lr, r6, #0
    7504:	eb68 0c48 	sbc.w	ip, r8, r8, lsl #1
    7508:	3e01      	subs	r6, #1
    750a:	f148 38ff 	adc.w	r8, r8, #4294967295	; 0xffffffff
    750e:	4026      	ands	r6, r4
    7510:	ea08 0801 	and.w	r8, r8, r1
    7514:	42b0      	cmp	r0, r6
    7516:	eb77 0808 	sbcs.w	r8, r7, r8
    751a:	db10      	blt.n	753e <__dtox_engine+0xb4>
    751c:	f1c5 0820 	rsb	r8, r5, #32
    7520:	f1b5 0620 	subs.w	r6, r5, #32
    7524:	fa24 f505 	lsr.w	r5, r4, r5
    7528:	fa01 f808 	lsl.w	r8, r1, r8
    752c:	bf58      	it	pl
    752e:	fa41 f606 	asrpl.w	r6, r1, r6
    7532:	ea45 0508 	orr.w	r5, r5, r8
    7536:	bf58      	it	pl
    7538:	4335      	orrpl	r5, r6
    753a:	07ed      	lsls	r5, r5, #31
    753c:	d503      	bpl.n	7546 <__dtox_engine+0xbc>
    753e:	1820      	adds	r0, r4, r0
    7540:	4604      	mov	r4, r0
    7542:	eb41 0107 	adc.w	r1, r1, r7
    7546:	ea04 040e 	and.w	r4, r4, lr
    754a:	ea01 010c 	and.w	r1, r1, ip
    754e:	f89d 6018 	ldrb.w	r6, [sp, #24]
    7552:	3212      	adds	r2, #18
    7554:	4618      	mov	r0, r3
    7556:	250d      	movs	r5, #13
    7558:	f1c6 0627 	rsb	r6, r6, #39	; 0x27
    755c:	f04f 0e30 	mov.w	lr, #48	; 0x30
    7560:	f004 030f 	and.w	r3, r4, #15
    7564:	0924      	lsrs	r4, r4, #4
    7566:	f105 3cff 	add.w	ip, r5, #4294967295	; 0xffffffff
    756a:	1e57      	subs	r7, r2, #1
    756c:	ea44 7401 	orr.w	r4, r4, r1, lsl #28
    7570:	1109      	asrs	r1, r1, #4
    7572:	b9b3      	cbnz	r3, 75a2 <__dtox_engine+0x118>
    7574:	42a8      	cmp	r0, r5
    7576:	da0c      	bge.n	7592 <__dtox_engine+0x108>
    7578:	4665      	mov	r5, ip
    757a:	463a      	mov	r2, r7
    757c:	e7f0      	b.n	7560 <__dtox_engine+0xd6>
    757e:	f441 1180 	orr.w	r1, r1, #1048576	; 0x100000
    7582:	e7a2      	b.n	74ca <__dtox_engine+0x40>
    7584:	4604      	mov	r4, r0
    7586:	4601      	mov	r1, r0
    7588:	e7a1      	b.n	74ce <__dtox_engine+0x44>
    758a:	2300      	movs	r3, #0
    758c:	e7df      	b.n	754e <__dtox_engine+0xc4>
    758e:	230d      	movs	r3, #13
    7590:	e7dd      	b.n	754e <__dtox_engine+0xc4>
    7592:	f882 e000 	strb.w	lr, [r2]
    7596:	f11c 0301 	adds.w	r3, ip, #1
    759a:	4665      	mov	r5, ip
    759c:	463a      	mov	r2, r7
    759e:	d1df      	bne.n	7560 <__dtox_engine+0xd6>
    75a0:	e787      	b.n	74b2 <__dtox_engine+0x28>
    75a2:	2b09      	cmp	r3, #9
    75a4:	bfc8      	it	gt
    75a6:	199b      	addgt	r3, r3, r6
    75a8:	42a8      	cmp	r0, r5
    75aa:	f103 0330 	add.w	r3, r3, #48	; 0x30
    75ae:	bfb8      	it	lt
    75b0:	4628      	movlt	r0, r5
    75b2:	7013      	strb	r3, [r2, #0]
    75b4:	e7ef      	b.n	7596 <__dtox_engine+0x10c>

000075b6 <__file_str_put>:
    75b6:	e9d1 3204 	ldrd	r3, r2, [r1, #16]
    75ba:	4293      	cmp	r3, r2
    75bc:	bf1e      	ittt	ne
    75be:	1c5a      	addne	r2, r3, #1
    75c0:	610a      	strne	r2, [r1, #16]
    75c2:	7018      	strbne	r0, [r3, #0]
    75c4:	4770      	bx	lr
	...

000075c8 <__aeabi_read_tp>:
    75c8:	4801      	ldr	r0, [pc, #4]	; (75d0 <__aeabi_read_tp+0x8>)
    75ca:	6800      	ldr	r0, [r0, #0]
    75cc:	4770      	bx	lr
    75ce:	0000      	.short	0x0000
    75d0:	2000027c 	.word	0x2000027c
