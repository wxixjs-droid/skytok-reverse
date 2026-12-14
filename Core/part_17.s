// @function 170158   
sub_170158:
	stp	d15, d14, [sp, #-160]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	sub	sp, sp, #4, lsl #12
	sub	sp, sp, #128
	adrp	x8, #2473984
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #5009408
	add	x8, x8, #3432
	ldarb	w8, [x8]
	tbz	w8, #0, L1702cc
	adrp	x8, #2895872
	add	x8, x8, #2152
	ldar	x21, [x8]
	adrp	x8, #2895872
	ldr	w23, [x8, #2160]
	cbz	w23, L1702cc
	adrp	x19, #5001216
	ldr	w8, [x19, #2408]
	adrp	x22, #5001216
	cmp	w23, w8
	b.ne	L170294
	ldr	x8, [x22, #2416]
	subs	x9, x21, x8
	b.lo	L170294
	cmp	x9, #64, lsl #12
	b.hi	L170294
	cmp	x21, x8
	b.ls	L17025c
	mov	w24, #4096
	adrp	x19, #4993024
	add	x19, x19, #2200
	adrp	x25, #2895872
	add	x25, x25, #2164
L170208:
	sub	x9, x21, x8
	cmp	x9, #1, lsl #12
	csel	x20, x9, x24, lo
	cbz	x20, L170238
	add	x9, sp, #112
	mov	x10, x20
L170220:
	and	x11, x8, #0x7ffff
	ldr	w11, [x25, x11, lsl #2]
	str	w11, [x9], #4
	add	x8, x8, #1
	subs	x10, x10, #1
	b.ne	L170220
L170238:
	add	x1, sp, #112
	mov	x0, x19
	mov	x2, x20
	bl	sub_171d08
	ldr	x8, [x22, #2416]
	add	x8, x8, x20
	str	x8, [x22, #2416]
	cmp	x21, x8
	b.hi	L170208
L17025c:
	adrp	x8, #5001216
	ldr	x8, [x8, #2392]
	cmp	x8, #1201
	b.lo	L170318
	adrp	x19, #5001216
	add	x19, x19, #2384
	ldr	x0, [x19]
	add	x8, x0, x8, lsl #2
	sub	x1, x8, #2400
	mov	w2, #2400
	bl	imp_memmove
	mov	w8, #600
	str	x8, [x19, #8]
	b	L170320
L170294:
	ucvtf	d8, w23
	adrp	x20, #4993024
	add	x20, x20, #2200
	ldr	x0, [x20, #8376]
	bl	imp_free
	add	x0, x20, #8
	mov	w1, #8392
	bl	imp_bzero
	adrp	x8, #1363968
	ldr	d0, [x8, #1392]
	fdiv	d0, d8, d0
	str	d0, [x20]
	str	w23, [x19, #2408]
	str	x21, [x22, #2416]
L1702cc:
	ldur	x8, [x29, #-160]
	adrp	x9, #2473984
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L17071c
	add	sp, sp, #4, lsl #12
	add	sp, sp, #128
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #160
	ret
L170318:
	cmp	x8, #160
	b.lo	L1702cc
L170320:
	bl	imp_CFAbsoluteTimeGetCurrent
	adrp	x8, #5001216
	ldr	d1, [x8, #2424]
	fcmp	d0, d1
	b.mi	L1702cc
	adrp	x8, #5001216
	add	x8, x8, #2384
	ldp	x9, x8, [x8]
	add	x8, x9, x8, lsl #2
	sub	x25, x8, #640
	bl	imp_CFAbsoluteTimeGetCurrent
	mov	v8.16b, v0.16b
	mov	x27, #0
	adrp	x8, #2830336
	ldr	x21, [x8, #568]  // sel stringWithUTF8String:
	adrp	x8, #2826240
	ldr	x8, [x8, #2712]  // sel log:
	str	x8, [sp, #48]
	mov	w28, #48
	adrp	x26, #2871296
	add	x26, x26, #3320
	nop
	ldr	d11, #985296
	nop
	ldr	d12, #985208
	fmov	d10, #1.50000000
	nop
	ldr	d13, #984012
	adrp	x8, #1363968
	ldr	d0, [x8, #1400]
	str	d0, [sp, #40]
	nop
	ldr	d15, #985560
	adrp	x8, #1363968
	ldr	d9, [x8, #1392]
L1703ac:
	madd	x22, x27, x28, x26
	ldr	x8, [x22, #32]!
	cmp	x8, #160
	b.lo	L1705e0
	adrp	x8, #2850816
	ldr	x0, [x8, #2632]
	madd	x19, x27, x28, x26
	ldr	x2, [x19]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4993024
	ldr	x0, [x8, #2184]
	cbz	x0, L1703fc
	ldr	x8, [x0, #16]
	mov	x1, x20
	blr	x8
	cbz	w0, L1705d8
L1703fc:
	ldr	x8, [x22]
	cmp	x8, #160
	b.hs	L170414
	mov	x22, #0
	mov	w11, #2147483647
	b	L1704a0
L170414:
	mov	x0, #0
	mov	x10, #0
	madd	x9, x27, x28, x26
	add	x9, x9, #24
	mov	w12, #2147483647
L170428:
	cmp	w12, #1
	b.lt	L170480
	mov	x13, #0
	mov	w11, #0
	ldr	x14, [x9]
	add	x14, x14, x10, lsl #2
L170440:
	ldr	w15, [x25, x13, lsl #2]
	ldr	w16, [x14, x13, lsl #2]
	eor	w15, w16, w15
	fmov	d0, x15
	cnt	v0.8b, v0.8b
	uaddlv	h0, v0.8b
	fmov	w15, s0
	add	w11, w15, w11
	cmp	x13, #158
	b.hi	L170474
	add	x13, x13, #1
	cmp	w11, w12
	b.lt	L170440
L170474:
	mov	x22, x10
	cmp	w11, w12
	b.lt	L170488
L170480:
	mov	x22, x0
	mov	x11, x12
L170488:
	add	x13, x10, #161
	add	x10, x10, #1
	mov	x12, x11
	mov	x0, x22
	cmp	x13, x8
	b.ls	L170428
L1704a0:
	scvtf	d0, w11
	mov	x8, #4662351514235305984
	fmov	d1, x8
	fdiv	d14, d0, d1
	fcmp	d14, d11
	cset	w24, mi
	fcmp	d14, d12
	b.pl	L170558
	fcmp	d14, d11
	b.mi	L170558
	adrp	x8, #5009408
	ldr	d0, [x8, #3448]
	fsub	d0, d8, d0
	adrp	x8, #2871296
	ldr	w8, [x8, #3464]
	fcmp	d0, d10
	b.hi	L17052c
	fcmp	d0, d13
	ccmp	x27, x8, #0, ge
	b.ne	L17052c
	ldr	d1, [sp, #40]
	fmul	d1, d0, d1
	mov	x9, #4575657221408423936
	fmov	d2, x9
	fmul	d1, d1, d2
	ucvtf	d2, x22
	adrp	x9, #5009408
	ldr	d3, [x9, #3440]
	ucvtf	d3, d3
	fsub	d2, d2, d3
	fadd	d1, d2, d1
	fabs	d1, d1
	fmov	d2, #12.00000000
	fcmp	d1, d2
	b.ls	L170554
L17052c:
	fcmp	d0, d10
	ccmp	x27, x8, #0, le
	b.eq	L170558
	adrp	x8, #2871296
	str	w27, [x8, #3464]
	adrp	x8, #5009408
	str	x22, [x8, #3440]
	nop
	str	d8, [x8, #3448]
	b	L170558
L170554:
	mov	w24, #1
L170558:
	fcmp	d14, d15
	b.pl	L1705d4
	adrp	x8, #5009408
	ldr	d0, [x8, #3456]
	fsub	d0, d8, d0
	fmov	d1, #5.00000000
	fcmp	d0, d1
	b.le	L1705d4
	adrp	x8, #5009408
	str	d8, [x8, #3456]
	adrp	x8, #2850816
	ldr	x0, [x8, #2560]
	ucvtf	d0, x22
	ldr	x8, [x19]
	mov	x9, #4638707616191610880
	fmov	d1, x9
	fmul	d0, d0, d1
	fdiv	d0, d0, d9
	cmp	w24, #0
	adrp	x9, #2568192  // str ""
	add	x9, x9, #2368
	adrp	x10, #2662400  // str " \u2192 match"
	add	x10, x10, #3712
	csel	x9, x10, x9, ne
	str	x9, [sp, #24]
	stp	d14, d0, [sp, #8]
	str	x8, [sp]
	ldr	x1, [sp, #48]
	adrp	x2, #2662400  // str "sponsor sound: closest %s BER %.2f at %.1f s%@"
	add	x2, x2, #3680
	bl	imp_objc_msgSend
L1705d4:
	cbnz	w24, L1705f0
L1705d8:
	mov	x0, x20
	bl	imp_objc_release
L1705e0:
	add	x27, x27, #1
	cmp	x27, #3
	b.ne	L1703ac
	b	L1702cc
L1705f0:
	and	x8, x27, #0xffffffff
	mov	w9, #-1
	adrp	x10, #2871296
	str	w9, [x10, #3464]
	add	x9, x22, #160
	ucvtf	d0, x9
	mov	x9, #4638707616191610880
	fmov	d1, x9
	fmul	d0, d0, d1
	fdiv	d0, d0, d9
	nop
	ldr	d1, #983124
	fadd	d8, d0, d1
	mov	w9, #48
	madd	x8, x8, x9, x26
	ldr	d0, [x8, #40]
	fsub	d11, d0, d8
	adrp	x8, #2850816
	ldr	x0, [x8, #2560]
	ldr	x8, [x19]
	stp	d8, d11, [sp, #16]
	str	d14, [sp, #8]
	str	x8, [sp]
	adrp	x2, #2662400  // str "sponsor sound: %s matched (BER %.2f) %.1f s in, %.1f s left"
	add	x2, x2, #3744
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	bl	imp_CFAbsoluteTimeGetCurrent
	fadd	d1, d11, d10
	fmov	d2, #2.00000000
	fmaxnm	d1, d1, d2
	fadd	d0, d1, d0
	adrp	x8, #5001216
	str	d0, [x8, #2424]
	ucvtf	d10, w23
	adrp	x19, #4993024
	add	x19, x19, #2200
	ldr	x0, [x19, #8376]
	bl	imp_free
	add	x0, x19, #8
	mov	w1, #8392
	bl	imp_bzero
	fdiv	d0, d10, d9
	str	d0, [x19]
	adrp	x8, #4993024
	ldr	x8, [x8, #2176]
	nop
	ldr	d0, #982908
	fcmp	d11, d0
	ccmp	x8, #0, #4, gt
	b.eq	L170710
	adrp	x8, #2473984
	ldr	x8, [x8, #768]
	str	x8, [sp, #56]
	nop
	ldr	d0, #982900
	str	d0, [sp, #64]
	adr	x8, #6668
	nop
	adrp	x9, #2555904
	add	x9, x9, #816
	stp	x8, x9, [sp, #72]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #88]
	stp	d11, d8, [sp, #96]
	adrp	x0, #2473984
	ldr	x0, [x0, #808]
	add	x1, sp, #56
	bl	imp_dispatch_async
	ldr	x0, [sp, #88]
	bl	imp_objc_release
L170710:
	mov	x0, x20
	bl	imp_objc_release
	b	L1702cc
L17071c:
	bl	imp___stack_chk_fail

// @function 170720   
sub_170720:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	add	x0, x0, #32
	ldr	x1, [x1, #32]
	mov	w2, #7
	bl	imp__Block_object_assign
	add	x0, x20, #40
	ldr	x1, [x19, #40]
	mov	w2, #7
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function 17075c   
sub_17075c:
	adrp	x8, #4993024
	ldr	x0, [x8, #2168]
	cbz	x0, L170774
	adrp	x1, #2555904
	add	x1, x1, #656
	b	imp_dispatch_async
L170774:
	ret

// @function 170778   
sub_170778:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2895872
	add	x8, x8, #2152
	ldar	x8, [x8]
	adrp	x9, #5001216
	str	x8, [x9, #2416]
	adrp	x8, #5001216
	ldr	w8, [x8, #2408]
	cmp	w8, #0
	mov	w9, #44100
	csel	w8, w9, w8, eq
	ucvtf	d8, w8
	adrp	x19, #4993024
	add	x19, x19, #2200
	ldr	x0, [x19, #8376]
	bl	imp_free
	add	x0, x19, #8
	mov	w1, #8392
	bl	imp_bzero
	adrp	x8, #1363968
	ldr	d0, [x8, #1392]
	fdiv	d0, d8, d0
	str	d0, [x19]
	adrp	x8, #5001216
	str	xzr, [x8, #2424]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 1707f8   
sub_1707f8:
	sub	sp, sp, #144
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #5001216
	ldr	x8, [x8, #2496]
	cmn	x8, #1
	b.ne	L170904
L17082c:
	adrp	x21, #5001216
	ldr	x8, [x21, #2432]
	cbnz	x8, L170858
	adrp	x0, #2301952
	add	x0, x0, #1395
	mov	x1, #0
	bl	imp_dispatch_queue_create
	ldr	x8, [x21, #2432]
	str	x0, [x21, #2432]
	mov	x0, x8
	bl	imp_objc_release
L170858:
	adrp	x8, #4993024
	adrp	x22, #2473984
	ldr	x22, [x22, #768]
	ldr	x0, [x8, #2168]
	str	x22, [sp, #56]
	nop
	ldr	d0, #982688
	adr	x8, #168
	nop
	str	d0, [sp, #64]
	adrp	x9, #2539520
	add	x9, x9, #936
	stp	x8, x9, [sp, #72]
	strb	w19, [sp, #88]
	add	x1, sp, #56
	bl	imp_dispatch_async
	ldr	x21, [x21, #2432]
	str	x22, [sp, #8]
	nop
	ldr	d0, #982428
	str	d0, [sp, #16]
	adr	x8, #184
	nop
	adrp	x9, #2543616
	add	x9, x9, #848
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	strb	w19, [sp, #48]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	add	x1, sp, #8
	mov	x0, x21
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	add	sp, sp, #144
	ret
L170904:
	adrp	x0, #5001216
	add	x0, x0, #2496
	adrp	x1, #2555904
	add	x1, x1, #720
	bl	imp_dispatch_once
	b	L17082c

// @function 17091c   
sub_17091c:
	ldrb	w8, [x0, #32]
	adrp	x9, #4993024
	strb	w8, [x9, #2166]
	nop
	ldrb	w9, [x9, #2165]
	orr	w8, w9, w8
	tst	w8, #0xff
	b.eq	L170944
	mov	w8, #1
	b	L170954
L170944:
	adrp	x8, #4993024
	add	x8, x8, #2164
	ldarb	w8, [x8]
	and	w8, w8, #0x1
L170954:
	adrp	x9, #2895872
	add	x9, x9, #2144
	stlrb	w8, [x9]
	ret

// @function 170964   
sub_170964:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2826240
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	adrp	x9, #5001216
	ldr	x8, [x9, #2440]
	str	x0, [x9, #2440]
	mov	x0, x8
	bl	imp_objc_release
	ldrb	w8, [x19, #40]
	adrp	x20, #5001216
	ldr	x0, [x20, #2448]
	cmp	w8, #0
	ccmp	x0, #0, #0, ne
	b.eq	L1709c8
	cmp	w8, #0
	ccmp	x0, #0, #4, eq
	b.ne	L170a54
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L1709c8:
	adrp	x8, #2895872
	add	x8, x8, #2152
	ldar	x8, [x8]
	adrp	x9, #5001216
	str	x8, [x9, #2456]
	adrp	x8, #5001216
	ldr	x3, [x8, #2432]
	adrp	x0, #2473984
	ldr	x0, [x0, #816]
	mov	x1, #0
	mov	x2, #0
	bl	imp_dispatch_source_create
	ldr	x8, [x20, #2448]
	str	x0, [x20, #2448]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x19, [x20, #2448]
	mov	x0, #0
	mov	x1, #0
	bl	imp_dispatch_time
	mov	x1, x0
	mov	x0, x19
	mov	w2, #38528
	movk	w2, #152, lsl #16
	mov	w3, #33920
	movk	w3, #30, lsl #16
	bl	imp_dispatch_source_set_timer
	ldr	x0, [x20, #2448]
	adrp	x1, #2555904
	add	x1, x1, #688
	bl	imp_dispatch_source_set_event_handler
	ldr	x0, [x20, #2448]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_dispatch_resume
L170a54:
	bl	imp_dispatch_source_cancel
	ldr	x0, [x20, #2448]
	str	xzr, [x20, #2448]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 170a6c   
sub_170a6c:
	sub	sp, sp, #272
	stp	d15, d14, [sp, #112]
	stp	d13, d12, [sp, #128]
	stp	d11, d10, [sp, #144]
	stp	d9, d8, [sp, #160]
	stp	x28, x27, [sp, #176]
	stp	x26, x25, [sp, #192]
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	adrp	x8, #2895872
	add	x8, x8, #2152
	ldar	x21, [x8]
	adrp	x8, #2895872
	ldr	w19, [x8, #2160]
	cbz	w19, L170afc
	adrp	x8, #5009408
	ldr	w9, [x8, #3464]
	adrp	x22, #5001216
	cmp	w19, w9
	b.ne	L170adc
	ldr	x9, [x22, #2456]
	subs	x9, x21, x9
	b.lo	L170adc
	cmp	x9, x19
	b.ls	L170b2c
L170adc:
	str	w19, [x8, #3464]
	str	x21, [x22, #2456]
	adrp	x8, #5009408
	str	wzr, [x8, #3468]
	nop
	str	xzr, [x8, #3472]
	nop
	str	wzr, [x8, #3480]
L170afc:
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	ldp	x26, x25, [sp, #192]
	ldp	x28, x27, [sp, #176]
	ldp	d9, d8, [sp, #160]
	ldp	d11, d10, [sp, #144]
	ldp	d13, d12, [sp, #128]
	ldp	d15, d14, [sp, #112]
	add	sp, sp, #272
	ret
L170b2c:
	ucvtf	d0, w19
	adrp	x8, #1363968
	ldr	d1, [x8, #1408]
	fdiv	d0, d1, d0
	bl	imp_exp
	mov	v8.16b, v0.16b
	bl	imp_CFAbsoluteTimeGetCurrent
	str	d0, [sp, #40]
	ldr	x20, [x22, #2456]
	cmp	x20, x21
	b.hs	L170afc
	mov	w8, #34079
	movk	w8, #20971, lsl #16
	umull	x8, w19, w8
	lsr	x23, x8, #37
	fmov	d0, #1.00000000
	fsub	d11, d0, d8
	scvtf	d12, w23
	adrp	x25, #5009408
	adrp	x26, #5009408
	adrp	x27, #5009408
	adrp	x8, #1363968
	ldr	d15, [x8, #1416]
	adrp	x28, #5009408
	add	x28, x28, #3496
	adrp	x19, #5013504
	adrp	x11, #5009408
	nop
	ldr	d9, #981756
	nop
	ldr	d0, #984140
	str	d0, [sp, #48]
	nop
	ldr	d0, #981888
	str	d0, [sp, #32]
	adrp	x8, #1359872
	ldr	d0, [x8, #1728]
	str	d0, [sp, #24]
	nop
	ldr	d0, #981656
	str	d0, [sp, #16]
	nop
	ldr	d0, #981612
	str	d0, [sp, #8]
L170bdc:
	and	x8, x20, #0x7ffff
	adrp	x9, #2895872
	add	x9, x9, #2164
	ldr	s0, [x9, x8, lsl #2]
	add	x20, x20, #1
	str	x20, [x22, #2456]
	fcvt	d0, s0
	fmul	d1, d11, d0
	ldr	d2, [x25, #3488]
	fmul	d2, d8, d2
	fadd	d1, d1, d2
	str	d1, [x25, #3488]
	fmov	d2, #0.75000000
	fmul	d2, d1, d2
	fmul	d1, d1, d2
	fmov	d2, #0.25000000
	fmul	d2, d0, d2
	fmul	d0, d2, d0
	fadd	d0, d0, d1
	ldr	d1, [x26, #3472]
	fadd	d0, d1, d0
	str	d0, [x26, #3472]
	ldr	w8, [x27, #3468]
	add	w8, w8, #1
	str	w8, [x27, #3468]
	cmp	w8, w23
	b.lt	L170e50
	fdiv	d0, d0, d12
	fadd	d0, d0, d15
	mov	x24, x11
	bl	imp_log10
	mov	x11, x24
	ldp	d1, d2, [x28]
	fadd	d1, d1, d2
	ldp	d2, d3, [x28, #16]
	fadd	d1, d1, d2
	fmov	d2, #10.00000000
	fmul	d0, d0, d2
	str	wzr, [x27, #3468]
	str	xzr, [x26, #3472]
	fadd	d1, d1, d3
	fmov	d2, #-0.25000000
	fmul	d1, d1, d2
	fadd	d10, d0, d1
	ldur	q1, [x28, #8]
	str	q1, [x28]
	ldr	x8, [x28, #24]
	str	x8, [x28, #16]
	str	d0, [x28, #24]
	fmov	d1, xzr
	fmaxnm	d1, d10, d1
	ldrsw	x8, [x19, #712]
	adrp	x9, #5009408
	add	x9, x9, #3528
	str	d1, [x9, x8, lsl #3]
	add	w8, w8, #1
	mov	w9, #26215
	movk	w9, #26214, lsl #16
	smull	x9, w8, w9
	lsr	x10, x9, #63
	asr	x9, x9, #38
	add	w9, w9, w10
	mov	w10, #160
	msub	w8, w9, w10, w8
	str	w8, [x19, #712]
	ldr	w8, [x24, #3480]
	cmp	w8, #159
	b.gt	L170cfc
	add	w9, w8, #1
	str	w9, [x11, #3480]
	tbnz	w8, #31, L170e5c
	mov	x8, x9
L170cfc:
	mov	w9, w8
	fmov	d1, xzr
	adrp	x10, #5009408
	add	x10, x10, #3528
	fmov	d2, xzr
L170d10:
	ldr	d3, [x10], #8
	fadd	d1, d1, d3
	fmul	d3, d3, d3
	fadd	d2, d2, d3
	subs	x9, x9, #1
	b.ne	L170d10
	mov	x9, x8
L170d2c:
	cmp	w9, #1
	csinc	w8, w9, wzr, gt
	fcmp	d10, d9
	b.le	L170e50
	mov	x10, #-4591419820104220672
	fmov	d3, x10
	fcmp	d0, d3
	b.le	L170e50
	cmp	w9, #39
	b.le	L170e50
	scvtf	d0, w8
	fdiv	d13, d1, d0
	fdiv	d0, d2, d0
	fmul	d1, d13, d13
	fsub	d0, d0, d1
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	fsqrt	d14, d0
	ldr	d0, [sp, #48]
	fmul	d0, d14, d0
	fadd	d0, d13, d0
	fcmp	d10, d0
	b.le	L170e50
	adrp	x8, #5013504
	ldr	d0, [x8, #720]
	ldr	d1, [sp, #40]
	fsub	d0, d1, d0
	ldr	d1, [sp, #32]
	fcmp	d0, d1
	b.le	L170e50
	ldr	d0, [sp, #40]
	adrp	x8, #5013504
	str	d0, [x8, #720]
	adrp	x8, #5001216
	ldr	x0, [x8, #2440]
	bl	imp_objc_retainBlock
	mov	x20, x0
	cbz	x0, L170e40
	fsub	d0, d10, d13
	fmov	d1, #4.00000000
	fmul	d1, d14, d1
	fadd	d1, d13, d1
	ldr	d2, [sp, #24]
	fadd	d1, d1, d2
	fdiv	d0, d0, d1
	ldr	d1, [sp, #16]
	fmaxnm	d0, d0, d1
	adrp	x8, #2473984
	ldr	x8, [x8, #768]
	str	x8, [sp, #56]
	ldr	d1, [sp, #8]
	str	d1, [sp, #64]
	fmov	d1, #1.00000000
	fmin	d10, d0, d1
	adr	x9, #4856
	nop
	adrp	x8, #2539520
	add	x8, x8, #2016
	stp	x9, x8, [sp, #72]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #88]
	str	d10, [sp, #96]
	add	x1, sp, #56
	adrp	x0, #2473984
	ldr	x0, [x0, #808]
	bl	imp_dispatch_async
	ldr	x0, [sp, #88]
	bl	imp_objc_release
L170e40:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [x22, #2456]
	mov	x11, x24
L170e50:
	cmp	x20, x21
	b.lo	L170bdc
	b	L170afc
L170e5c:
	fmov	d2, xzr
	fmov	d1, xzr
	b	L170d2c

// @function 170e68   
sub_170e68:
	sub	sp, sp, #144
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	adrp	x8, #2473984
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
	adrp	x8, #5001216
	ldr	x8, [x8, #2504]
	cmn	x8, #1
	b.ne	L170fe0
L170e9c:
	adrp	x0, #2301952
	add	x0, x0, #1413
	mov	x1, #0
	bl	imp_dispatch_queue_create
	adrp	x22, #4993024
	ldr	x8, [x22, #2168]
	str	x0, [x22, #2168]
	mov	x0, x8
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	str	q0, [sp, #64]
	adrp	x8, #2301952
	add	x8, x8, #1434
	adr	x9, #296
	nop
	stp	x8, x9, [sp, #16]
	adrp	x8, #2301952
	add	x8, x8, #1455
	adr	x9, #664
	nop
	stp	x8, x9, [sp, #40]
	adrp	x8, #2301952
	add	x8, x8, #1475
	adr	x9, #772
	nop
	str	x8, [sp, #64]
	stp	x9, xzr, [sp, #72]
	adrp	x8, #2850816
	ldr	x0, [x8, #2624]
	adrp	x8, #2826240
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2842624
	ldr	x1, [x8, #152]  // sel bundlePath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #2830336
	ldr	x1, [x8, #432]  // sel fileSystemRepresentation
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x3, #2281472
	add	x3, x3, #3865
	add	x0, sp, #16
	mov	w1, #3
	mov	x2, x21
	bl	sub_3c67c
	adrp	x8, #2850816
	ldr	x8, [x8, #2560]
	adrp	x9, #2826240
	ldr	x1, [x9, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2662400  // str "sponsor sound: %d audio call sites watched"
	add	x2, x2, #3552
	mov	x0, x8
	bl	imp_objc_msgSend
	ldr	x0, [x22, #2168]
	adrp	x1, #2555904
	add	x1, x1, #752
	bl	imp_dispatch_async
	ldur	x8, [x29, #-40]
	adrp	x9, #2473984
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L170ff8
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	add	sp, sp, #144
	ret
L170fe0:
	adrp	x0, #5001216
	add	x0, x0, #2504
	adrp	x1, #2555904
	add	x1, x1, #784
	bl	imp_dispatch_once
	b	L170e9c
L170ff8:
	bl	imp___stack_chk_fail

// @function 170ffc   
sub_170ffc:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x5
	mov	x20, x4
	mov	x21, x3
	mov	x22, x2
	mov	x23, x1
	mov	x24, x0
	cmp	w1, #8
	b.ne	L1710cc
	cmp	w22, #1
	b.ne	L1710cc
	cbnz	w21, L1710cc
	cbz	x20, L1710cc
	cmp	w19, #40
	b.lo	L1710cc
	mov	x10, #0
	mov	w8, #-1
	adrp	x9, #5005312
	add	x9, x9, #2664
L171064:
	ldur	x11, [x9, #-8]
	cmp	x11, x24
	b.eq	L1710bc
	cmp	x11, #0
	ccmp	w8, #0, #0, eq
	csel	w8, w10, w8, lt
	add	x10, x10, #1
	add	x9, x9, #48
	cmp	x10, #8
	b.ne	L171064
	tbnz	w8, #31, L1710cc
	adrp	x9, #5005312
	add	x9, x9, #2656
	mov	w10, #48
	umaddl	x8, w8, w10, x9
	ldp	q0, q1, [x20]
	ldr	x9, [x20, #32]
	str	x9, [x8, #40]
	stur	q1, [x8, #24]
	stur	q0, [x8, #8]
	str	x24, [x8]
	b	L1710cc
L1710bc:
	ldp	q0, q1, [x20]
	ldr	x8, [x20, #32]
	str	x8, [x9, #32]
	stp	q0, q1, [x9]
L1710cc:
	cmp	w23, #23
	b.ne	L171144
	cbz	x20, L171144
	cmp	w19, #16
	b.lo	L171144
	ldr	x26, [x20]
	cbz	x26, L171144
	adr	x27, #2124
	nop
	cmp	x26, x27
	b.eq	L171144
	mov	w0, #1
	mov	w1, #24
	bl	imp_calloc
	cbz	x0, L171144
	mov	x25, x0
	ldr	x8, [x20, #8]
	stp	x26, x8, [x0]
	str	x24, [x0, #16]
	stp	x27, x0, [sp]
	mov	x4, sp
	mov	x0, x24
	mov	w1, #23
	mov	x2, x22
	mov	x3, x21
	mov	w5, #16
	bl	imp_AudioUnitSetProperty
	cbz	w0, L171160
	mov	x0, x25
	bl	imp_free
L171144:
	mov	x0, x24
	mov	x1, x23
	mov	x2, x22
	mov	x3, x21
	mov	x4, x20
	mov	x5, x19
	bl	imp_AudioUnitSetProperty
L171160:
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	ret

// @function 171180   
sub_171180:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x6
	mov	x19, x0
	bl	imp_AudioQueueNewOutput
	cbz	x20, L1711f4
	cbnz	w0, L1711f4
	cbz	x19, L1711f4
	ldr	x8, [x20]
	cbz	x8, L1711f4
	mov	x9, #0
	adrp	x10, #5005312
	add	x10, x10, #3048
L1711b8:
	ldr	x11, [x10, x9]
	cmp	x11, #0
	ccmp	x11, x8, #4, ne
	b.eq	L1711d8
	add	x9, x9, #48
	cmp	x9, #384
	b.ne	L1711b8
	b	L1711f4
L1711d8:
	add	x9, x10, x9
	str	x8, [x9]
	ldp	q0, q1, [x19]
	ldr	x8, [x19, #32]
	str	x8, [x9, #40]
	stur	q1, [x9, #24]
	stur	q0, [x9, #8]
L1711f4:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 171200   
sub_171200:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x3
	mov	x20, x2
	mov	x21, x1
	mov	x22, x0
	cbz	x1, L1712b4
	ldr	w8, [x21, #16]
	cbz	w8, L1712b4
	adrp	x9, #2891776
	ldrb	w9, [x9, #2144]
	tbz	w9, #0, L1712b4
	mov	x9, #0
	adrp	x10, #5005312
	add	x10, x10, #3048
L171248:
	ldr	x11, [x10, x9]
	cmp	x11, x22
	b.eq	L171264
	add	x9, x9, #48
	cmp	x9, #384
	b.ne	L171248
	b	L1712b4
L171264:
	add	x12, x10, x9
	ldr	w11, [x12, #16]
	mov	w13, #25453
	movk	w13, #27760, lsl #16
	cmp	w11, w13
	b.ne	L1712b4
	ldr	w11, [x12, #32]
	cbz	w11, L1712b4
	add	x1, x12, #8
	mov	w12, #1
	add	x9, x10, x9
	ldr	w9, [x9, #36]
	str	w12, [sp, #8]
	stp	w9, w8, [sp, #16]
	ldr	x9, [x21, #8]
	str	x9, [sp, #24]
	udiv	w3, w8, w11
	add	x2, sp, #8
	mov	x0, x22
	bl	sub_171a28
L1712b4:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	mov	x3, x19
	bl	imp_AudioQueueEnqueueBuffer
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret

// @function 1712dc   
sub_1712dc:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #2, lsl #12
	sub	sp, sp, #464
	bl	imp_NSTemporaryDirectory
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, #0
	adrp	x8, #2826240
	ldr	x24, [x8, #352]  // sel stringWithFormat:
	adrp	x8, #2822144
	ldr	x8, [x8, #3856]  // sel stringByAppendingPathComponent:
	stp	x8, x0, [sp, #208]
	adrp	x8, #2830336
	ldr	x11, [x8, #3352]  // sel dataWithBytesNoCopy:length:freeWhenDone:
	adrp	x8, #2822144
	adrp	x9, #2834432
	adrp	x10, #2838528
	ldr	x8, [x8, #3848]
	stp	x8, x11, [sp, #192]
	adrp	x8, #2822144
	ldr	x13, [x9, #2184]
	adrp	x9, #2838528
	adrp	x11, #2838528
	adrp	x12, #2838528
	ldr	x10, [x10, #3784]
	stp	x10, x13, [sp, #176]
	adrp	x10, #2838528
	ldr	x15, [x8, #2944]
	adrp	x8, #2838528
	adrp	x13, #2838528
	adrp	x14, #2838528
	ldr	x9, [x9, #3792]
	str	x9, [sp, #168]
	adrp	x9, #2838528
	ldr	x11, [x11, #3800]
	stp	x11, x15, [sp, #144]
	mov	w11, #8376
	add	x15, sp, #232
	add	x11, x15, x11
	str	x11, [sp, #80]
	ldr	x11, [x12, #3808]
	str	x11, [sp, #136]
	adrp	x11, #2822144
	ldr	x28, [x10, #3816]
	adrp	x10, #2822144
	adrp	x12, #2826240
	adrp	x16, #2826240
	ldr	x8, [x8, #3824]
	str	x8, [sp, #96]
	add	x8, x15, #8
	str	x8, [sp, #72]
	ldr	x15, [x13, #3832]
	ldr	x8, [x14, #3840]
	stp	x8, x15, [sp, #56]
	ldr	x8, [x9, #3848]
	str	x8, [sp, #48]
	ldr	x8, [x11, #2712]
	str	x8, [sp, #128]
	adrp	x8, #1359872
	ldr	d9, [x8, #1392]
	ldr	x9, [x10, #3864]
	ldr	x8, [x12, #440]
	stp	x8, x9, [sp, #32]
	ldr	x8, [x16, #808]
	str	x8, [sp, #120]
	str	x24, [sp, #88]
L171404:
	bl	imp_objc_autoreleasePoolPush
	mov	x22, x0
	adrp	x8, #2846720
	ldr	x0, [x8, #2632]
	mov	w8, #48
	adrp	x9, #2867200
	add	x9, x9, #3320
	madd	x23, x26, x8, x9
	ldr	x8, [x23]
	str	x8, [sp]
	mov	x1, x24
	adrp	x2, #2658304  // str "cld-sponsor-%s.mp3"
	add	x2, x2, #3584
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldp	x1, x0, [sp, #208]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2846720
	ldr	x0, [x8, #2888]
	ldp	x2, x3, [x23, #8]
	ldr	x1, [sp, #200]
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #192]
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2850816
	ldr	x0, [x8, #320]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x8, #2846720
	ldr	x0, [x8, #2792]
	ldr	x1, [sp, #184]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stur	xzr, [x29, #-128]
	sub	x5, x29, #128
	mov	x0, x19
	ldr	x1, [sp, #176]
	mov	x2, x21
	mov	w3, #1
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x20, x0
	ldur	x0, [x29, #-128]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, L1717bc
	str	x23, [sp, #160]
	str	x22, [sp, #224]
	mov	x0, x20
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2850816
	ldr	x0, [x8, #328]
	bl	imp_objc_alloc
	mov	x22, x0
	mov	x0, x20
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	ldr	x1, [sp, #144]
	mov	x2, x23
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	stur	x19, [x29, #-136]
	sub	x3, x29, #136
	mov	x0, x20
	ldr	x1, [sp, #136]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	ldur	x0, [x29, #-136]
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w23, L1717b4
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L1717b4
	mov	x0, x21
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	w19, w0
	lsl	x0, x19, #2
	bl	imp_malloc
	cbz	x0, L1717b4
	mov	x23, x0
	stp	x27, x25, [sp, #104]
	mov	x0, x21
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	w19, L171674
	mov	x25, #0
	cmp	w24, #2
	mov	w8, #2
	csel	w8, w24, w8, lo
	ucvtf	s8, w8
	cmp	w24, #1
	mov	w8, #1
	cinc	x22, x8, ne
L171628:
	cbz	w24, L17165c
	mov	x27, #0
	fmov	s10, wzr
L171634:
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	ldr	x8, [x0, x27, lsl #3]
	ldr	s0, [x8, x25, lsl #2]
	fadd	s10, s10, s0
	add	x27, x27, #1
	cmp	x22, x27
	b.ne	L171634
	b	L171660
L17165c:
	fmov	s10, wzr
L171660:
	fdiv	s0, s10, s8
	str	s0, [x23, x25, lsl #2]
	add	x25, x25, #1
	cmp	x25, x19
	b.ne	L171628
L171674:
	add	x0, sp, #232
	mov	w1, #8400
	bl	imp_bzero
	mov	x0, x20
	ldr	x25, [sp, #168]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x27, [sp, #48]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	ldr	x0, [sp, #8608]
	bl	imp_free
	ldr	x0, [sp, #72]
	mov	w1, #8392
	bl	imp_bzero
	fdiv	d0, d8, d9
	str	d0, [sp, #232]
	mov	x0, x24
	bl	imp_objc_release
	add	x0, sp, #232
	mov	x1, x23
	mov	x2, x19
	bl	sub_171d08
	mov	x0, x23
	bl	imp_free
	mov	w8, #48
	adrp	x9, #2867200
	add	x9, x9, #3320
	madd	x22, x26, x8, x9
	ldr	x8, [sp, #80]
	ldr	q0, [x8]
	stur	q0, [x22, #24]
	ucvtf	d8, w19
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	fdiv	d0, d8, d0
	str	d0, [x22, #40]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2846720
	ldr	x0, [x8, #2560]
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	ldr	d0, [x22, #40]
	ldr	x9, [x22, #32]
	str	x9, [sp, #16]
	str	d0, [sp, #8]
	str	x8, [sp]
	ldr	x1, [sp, #128]
	adrp	x2, #2658304  // str "sponsor sound: %s %.1f s, %zu frames"
	add	x2, x2, #3648
	bl	imp_objc_msgSend
	adrp	x8, #2846720
	ldr	x0, [x8, #2776]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #32]
	ldr	x25, [sp, #112]
	mov	x2, x25
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x24, [sp, #88]
	ldr	x22, [sp, #224]
	ldr	x27, [sp, #104]
	b	L171814
L1717b4:
	ldr	x22, [sp, #224]
	b	L171814
L1717bc:
	adrp	x8, #2846720
	mov	x27, x24
	mov	x24, x25
	mov	x25, x22
	ldr	x22, [x8, #2560]
	ldr	x23, [x23]
	mov	x0, x19
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stp	x23, x0, [sp]
	mov	x0, x22
	mov	x22, x25
	mov	x25, x24
	mov	x24, x27
	ldr	x1, [sp, #128]
	adrp	x2, #2658304  // str "sponsor sound: %s unreadable (%@)"
	add	x2, x2, #3616
	bl	imp_objc_msgSend
	mov	x27, x19
L171814:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_autoreleasePoolPop
	add	x26, x26, #1
	cmp	x26, #3
	b.ne	L171404
	adrp	x8, #5005312
	add	x8, x8, #3432
	mov	w9, #1
	stlrb	w9, [x8]
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	add	sp, sp, #2, lsl #12
	add	sp, sp, #464
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret

// @function 17188c   
sub_17188c:
	stp	d11, d10, [sp, #-64]!
	stp	d9, d8, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	w0, #11
	mov	w1, #0
	bl	imp_vDSP_create_fftsetup
	adrp	x8, #4997120
	str	x0, [x8, #2512]
	adrp	x0, #4997120
	add	x0, x0, #2520
	mov	w1, #2048
	mov	w2, #2
	bl	imp_vDSP_hann_window
	mov	x19, #0
	nop
	ldr	d9, #980312
	adrp	x8, #1359872
	ldr	d8, [x8, #1424]
	nop
	ldr	d10, #978504
	adrp	x8, #1359872
	ldr	d11, [x8, #1432]
	adrp	x20, #5005312
	add	x20, x20, #2520
L1718f4:
	scvtf	d0, w19
	fdiv	d1, d0, d9
	mov	v0.16b, v8.16b
	bl	imp_pow
	fmul	d0, d0, d10
	fdiv	d0, d0, d11
	fcvtas	x8, d0
	str	w8, [x20, x19, lsl #2]
	add	x19, x19, #1
	cmp	x19, #34
	b.ne	L1718f4
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #64
	ret

// @function 171934   
sub_171934:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x5
	mov	x19, x4
	mov	x22, x1
	mov	x21, x0
	ldr	x8, [x0]
	cbz	x8, L171978
	ldr	x0, [x21, #8]
	mov	x1, x22
	mov	x4, x19
	mov	x5, x20
	blr	x8
	cbnz	w0, L171a14
L171978:
	cbz	x22, L171984
	ldrb	w8, [x22]
	tbnz	w8, #4, L171a10
L171984:
	mov	x8, #0
	ldr	x0, [x21, #16]
	adrp	x9, #5005312
	add	x9, x9, #2656
L171994:
	ldr	x10, [x9, x8]
	cmp	x10, x0
	b.eq	L1719e0
	add	x8, x8, #48
	cmp	x8, #384
	b.ne	L171994
	movi	v0.16b, #0
	str	xzr, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #1359872
	ldr	d0, [x8, #1440]
	str	d0, [sp, #8]
	mov	w8, #32
	str	w8, [sp, #32]
	cbz	x20, L1719ec
	ldr	w8, [x20]
	cmp	w8, #0
	csinc	w8, w8, wzr, ne
	b	L1719f0
L1719e0:
	add	x8, x9, x8
	add	x1, x8, #8
	b	L171a04
L1719ec:
	mov	w8, #1
L1719f0:
	mov	x1, sp
	str	w8, [sp, #28]
	mov	x8, #150083337191424
	movk	x8, #16613, lsl #48
	str	x8, [sp]
L171a04:
	mov	x2, x20
	mov	x3, x19
	bl	sub_171a28
L171a10:
	mov	w0, #0
L171a14:
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 171a28   
sub_171a28:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2891776
	ldrb	w8, [x8, #2144]
	cbz	w3, L171cf0
	mov	x20, x2
	cbz	x2, L171cf0
	mov	x21, x1
	cbz	x1, L171cf0
	tbz	w8, #0, L171cf0
	ldr	w8, [x21, #8]
	mov	w9, #25453
	movk	w9, #27760, lsl #16
	cmp	w8, w9
	b.ne	L171cf0
	mov	x19, x3
	mov	x22, x0
	bl	imp_mach_absolute_time
	mov	x23, x0
	adrp	x8, #4997120
	ldr	x26, [x8, #2464]
	adrp	x25, #4997120
	cmp	x26, x22
	b.eq	L171b00
	adrp	x8, #5005312
	ldr	w8, [x8, #3044]
	cbnz	w8, L171ab8
	adrp	x24, #5005312
	add	x24, x24, #3040
	mov	x0, x24
	bl	imp_mach_timebase_info
	ldr	w8, [x24, #4]
L171ab8:
	ldr	x9, [x25, #2480]
	cbz	x26, L171ae8
	sub	x9, x23, x9
	adrp	x10, #5005312
	ldr	w10, [x10, #3040]
	mul	x9, x9, x10
	mov	w8, w8
	udiv	x8, x9, x8
	mov	w9, #25856
	movk	w9, #7629, lsl #16
	cmp	x8, x9
	b.lo	L171cf0
L171ae8:
	adrp	x8, #4997120
	add	x8, x8, #2464
	stlr	x22, [x8]
	adrp	x8, #4997120
	add	x8, x8, #2488
	stlrb	wzr, [x8]
L171b00:
	mov	w8, #0
	mov	x9, #0
	str	x23, [x25, #2480]
	ldr	d0, [x21]
	fcvtzu	w10, d0
	adrp	x11, #2891776
	str	w10, [x11, #2160]
	ldr	w10, [x21, #12]
	ands	w14, w10, #0x1
	cset	w15, eq
	ldp	w11, w12, [x21, #28]
	cmp	w12, #32
	cset	w16, eq
	cmp	w12, #16
	cset	w17, eq
	cmp	w11, #1
	csinc	w12, w11, wzr, hi
	adrp	x13, #2891776
	ldr	x13, [x13, #2152]
	and	w14, w14, w16
	and	w15, w17, w15
	lsl	w16, w12, #1
	lsl	w17, w12, #2
	mov	w0, #1
	cinc	x0, x0, hi
	cmp	w12, #2
	mov	w1, #2
	csel	w2, w12, w1, lo
	ucvtf	s0, w2
	cmp	w19, #1
	csinc	w2, w19, wzr, hi
	add	x3, x20, #16
	adrp	x4, #2891776
	add	x4, x4, #2164
	fmov	s1, #0.50000000
	mov	w5, #939524096
L171b90:
	cbz	w14, L171be4
	tbnz	w10, #5, L171c34
	ldr	x6, [x20, #16]
	fmov	s2, wzr
	cbz	x6, L171cc4
	ldr	w7, [x20, #12]
	add	w21, w9, #1
	mul	w21, w17, w21
	cmp	w7, w21
	b.lo	L171cc4
	mov	w7, w8
	lsl	x7, x7, #2
	add	x6, x6, x7
	fmov	s2, wzr
	mov	x7, x0
L171bcc:
	ldr	s3, [x6], #4
	fadd	s2, s2, s3
	subs	x7, x7, #1
	b.ne	L171bcc
	fdiv	s2, s2, s0
	b	L171cc4
L171be4:
	cbz	w15, L171cf0
	ldr	x6, [x20, #16]
	fmov	s2, wzr
	tbnz	w10, #5, L171c84
	cbz	x6, L171cc4
	ldr	w7, [x20, #12]
	add	w21, w9, #1
	mul	w21, w16, w21
	cmp	w7, w21
	b.lo	L171cc4
	mul	w7, w12, w9
	add	x7, x6, w7, uxtw #1
	ldrsh	w6, [x7]
	cmp	w11, #2
	b.lo	L171ca0
	ldrsh	w7, [x7, #2]
	add	w6, w7, w6
	scvtf	s2, w6
	fmul	s2, s2, s1
	b	L171ca4
L171c34:
	ldr	w6, [x20]
	cmp	w6, #2
	csel	w6, w6, w1, lo
	cbz	w6, L171cb0
	lsl	w7, w9, #2
	add	w7, w7, #4
	mov	w21, w6
	fmov	s2, wzr
	mov	x22, x3
L171c58:
	ldr	x23, [x22]
	cbz	x23, L171c74
	ldur	w24, [x22, #-4]
	cmp	w24, w7
	b.lo	L171c74
	ldr	s3, [x23, x9, lsl #2]
	fadd	s2, s2, s3
L171c74:
	add	x22, x22, #16
	subs	x21, x21, #1
	b.ne	L171c58
	b	L171cb4
L171c84:
	cbz	x6, L171cc4
	ldr	w7, [x20, #12]
	lsl	w21, w9, #1
	add	w21, w21, #2
	cmp	w7, w21
	b.lo	L171cc4
	ldrsh	w6, [x6, x9, lsl #1]
L171ca0:
	scvtf	s2, w6
L171ca4:
	fmov	s3, w5
	fmul	s2, s2, s3
	b	L171cc4
L171cb0:
	fmov	s2, wzr
L171cb4:
	cmp	w6, #1
	csinc	w6, w6, wzr, hi
	ucvtf	s3, w6
	fdiv	s2, s2, s3
L171cc4:
	add	w6, w13, w9
	and	x6, x6, #0x7ffff
	str	s2, [x4, x6, lsl #2]
	add	x9, x9, #1
	add	w8, w8, w12
	cmp	x9, x2
	b.ne	L171b90
	add	x8, x13, w19, uxtw
	adrp	x9, #2891776
	add	x9, x9, #2152
	stlr	x8, [x9]
L171cf0:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function 171d08   
sub_171d08:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #4, lsl #12
	sub	sp, sp, #240
	adrp	x8, #2469888
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	cbz	x2, L17209c
	mov	x21, x0
	mov	x25, #0
	add	x8, x0, #28
	str	x8, [sp, #32]
	mov	w8, #8368
	add	x8, x0, x8
	str	x8, [sp, #64]
	mov	w8, #8236
	add	x8, x0, x8
	str	x8, [sp, #56]
	mov	w8, #8240
	add	x28, x0, x8
	add	x22, sp, #92
	add	x23, x22, #4
	fmov	d8, #1.00000000
	adrp	x11, #4997120
	add	x11, x11, #2520
	add	x26, sp, #3, lsl #12
	add	x26, x26, #224
	add	x20, sp, #2, lsl #12
	add	x20, x20, #224
	adrp	x8, #1359872
	ldr	q0, [x8, #1456]
	str	q0, [sp, #16]
	adrp	x19, #5005312
	add	x19, x19, #2520
	stp	x1, x2, [sp, #40]
L171db0:
	ldr	s0, [x1, x25, lsl #2]
	fcvt	d0, s0
	ldp	d2, d1, [x21, #8]
	fadd	d0, d1, d0
	ldr	w8, [x21, #24]
	add	w9, w8, #1
	str	w9, [x21, #24]
	ldr	d1, [x21]
	fadd	d2, d2, d8
	stp	d2, d0, [x21, #8]
	fcmp	d2, d1
	b.mi	L172090
	fsub	d1, d2, d1
	str	d1, [x21, #8]
	cmp	w8, #1
	csinc	w8, w9, wzr, ge
	scvtf	d1, w8
	fdiv	d0, d0, d1
	fcvt	s0, d0
	str	xzr, [x21, #16]
	str	wzr, [x21, #24]
	ldrsw	x8, [x21, #8220]
	add	x9, x21, x8, lsl #2
	str	s0, [x9, #28]
	add	w8, w8, #1
	and	w8, w8, #0x7ff
	str	w8, [x21, #8220]
	ldr	x10, [x21, #8224]
	add	x9, x10, #1
	str	x9, [x21, #8224]
	cmp	x10, #2047
	b.lt	L172090
	cmp	x9, #2048
	b.eq	L171e4c
	ldr	w9, [x21, #8232]
	add	w10, w9, #1
	str	w10, [x21, #8232]
	cmp	w9, #127
	b.lt	L172090
L171e4c:
	str	wzr, [x21, #8232]
	mov	w9, #2048
	sub	w24, w9, w8
	add	x8, x21, w8, uxtw #2
	add	x0, x8, #28
	add	x4, sp, #224
	mov	w1, #1
	mov	x2, x11
	mov	w3, #1
	mov	w5, #1
	mov	x6, x24
	mov	x27, x11
	bl	imp_vDSP_vmul
	ldrsw	x6, [x21, #8220]
	cbz	w6, L171ea8
	add	x2, x27, x24, lsl #2
	add	x8, sp, #224
	add	x4, x8, x24, lsl #2
	ldr	x0, [sp, #32]
	mov	w1, #1
	mov	w3, #1
	mov	w5, #1
	bl	imp_vDSP_vmul
L171ea8:
	stp	x26, x20, [sp, #72]
	add	x0, sp, #224
	add	x2, sp, #72
	mov	w1, #2
	mov	w3, #1
	mov	w4, #1024
	bl	imp_vDSP_ctoz
	adrp	x8, #4997120
	ldr	x0, [x8, #2512]
	add	x1, sp, #72
	mov	w2, #1
	mov	w3, #11
	mov	w4, #1
	bl	imp_vDSP_fft_zrip
	mov	x8, #0
	adrp	x9, #5005312
	ldr	w12, [x9, #2520]
	movi	v5.4s, #1
	movi	v6.4s, #4
L171ef4:
	add	x9, x8, #1
	ldr	w10, [x19, x9, lsl #2]
	fmov	s0, wzr
	cmp	w12, #1023
	b.gt	L171f48
	cmp	w12, w10
	b.ge	L171f48
	sxtw	x11, w10
	sxtw	x12, w12
	fmov	s0, wzr
L171f1c:
	ldr	s1, [x26, x12, lsl #2]
	fmul	s1, s1, s1
	ldr	s2, [x20, x12, lsl #2]
	fmul	s2, s2, s2
	fadd	s1, s1, s2
	fadd	s0, s0, s1
	cmp	x12, #1022
	b.gt	L171f48
	add	x12, x12, #1
	cmp	x12, x11
	b.lt	L171f1c
L171f48:
	str	s0, [x22, x8, lsl #2]
	mov	x12, x10
	mov	x8, x9
	cmp	x9, #33
	b.ne	L171ef4
	ldr	x8, [sp, #64]
	ldrb	w8, [x8]
	adrp	x11, #4997120
	add	x11, x11, #2520
	cbz	w8, L172040
	mov	x8, #0
	ldr	x9, [sp, #56]
	ld1r	{ v1.4s }, [x9]
	ld1r	{ v2.4s }, [x22]
	movi	v7.16b, #0
	ldr	q0, [sp, #16]
L171f88:
	ldr	q3, [x23, x8]
	ext	v2.16b, v2.16b, v3.16b, #12
	fsub	v2.4s, v2.4s, v3.4s
	ldr	q4, [x28, x8]
	ext	v1.16b, v1.16b, v4.16b, #12
	fsub	v1.4s, v1.4s, v4.4s
	fsub	v1.4s, v2.4s, v1.4s
	fcmgt	v1.4s, v1.4s, #0.0
	ushl	v2.4s, v5.4s, v0.4s
	and	v1.16b, v2.16b, v1.16b
	orr	v7.16b, v1.16b, v7.16b
	add	v0.4s, v0.4s, v6.4s
	add	x8, x8, #16
	mov	v1.16b, v4.16b
	mov	v2.16b, v3.16b
	cmp	x8, #128
	b.ne	L171f88
	ldr	x8, [x21, #8384]
	ldr	x9, [x21, #8392]
	cmp	x8, x9
	b.ne	L17201c
	str	q7, [sp]
	lsl	x9, x8, #1
	cmp	x8, #0
	mov	w8, #512
	csel	x24, x8, x9, eq
	ldr	x0, [x21, #8376]
	lsl	x1, x24, #2
	bl	imp_realloc
	adrp	x11, #4997120
	add	x11, x11, #2520
	cbz	x0, L17208c
	str	x0, [x21, #8376]
	str	x24, [x21, #8392]
	ldr	x8, [x21, #8384]
	ldr	q7, [sp]
	b	L172020
L17201c:
	ldr	x0, [x21, #8376]
L172020:
	ext	v0.16b, v7.16b, v0.16b, #8
	orr	v0.16b, v7.16b, v0.16b
	dup	v1.4s, v0.s[1]
	orr	v0.16b, v0.16b, v1.16b
	fmov	w9, s0
	add	x10, x8, #1
	str	x10, [x21, #8384]
	str	w9, [x0, x8, lsl #2]
L172040:
	ldur	q4, [sp, #92]
	ldr	x9, [sp, #56]
	ldur	q0, [sp, #108]
	ldur	q1, [sp, #124]
	ldur	q2, [sp, #140]
	ldur	q3, [sp, #156]
	stp	q2, q3, [x9, #48]
	str	q1, [x9, #32]
	stp	q4, q0, [x9]
	ldur	q0, [sp, #172]
	ldur	q1, [sp, #188]
	ldur	q2, [sp, #204]
	ldr	w8, [sp, #220]
	str	w8, [x9, #128]
	stp	q1, q2, [x9, #96]
	str	q0, [x9, #80]
	ldr	x8, [sp, #64]
	mov	w9, #1
	strb	w9, [x8]
L17208c:
	ldp	x1, x2, [sp, #40]
L172090:
	add	x25, x25, #1
	cmp	x25, x2
	b.ne	L171db0
L17209c:
	ldur	x8, [x29, #-112]
	adrp	x9, #2465792
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1720dc
	add	sp, sp, #4, lsl #12
	add	sp, sp, #240
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L1720dc:
	bl	imp___stack_chk_fail

// @function 1720e0   
sub_1720e0:
	adrp	x8, #4984832
	ldr	x8, [x8, #2176]
	ldr	x1, [x0, #32]
	ldp	d0, d1, [x0, #40]
	ldr	x2, [x8, #16]
	mov	x0, x8
	br	x2

// @function 1720fc   
sub_1720fc:
	ldr	x8, [x0, #32]
	ldr	d0, [x0, #40]
	ldr	x1, [x8, #16]
	mov	x0, x8
	br	x1

// @function 172110   
sub_172110:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	adrp	x8, #2465792
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x8, #2818048
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	stp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L17222c
	mov	x21, x0
	mov	w26, #0
	ldr	x8, [sp, #32]
	ldr	x27, [x8]
	adrp	x28, #2842624
	mov	x20, #9223372036854775807
L172188:
	mov	x19, #0
	adrp	x8, #2834432
	ldr	x22, [x8, #3856]  // sel characterSetWithRange:
	adrp	x8, #2826240
	ldr	x23, [x8, #592]  // sel rangeOfCharacterFromSet:
L17219c:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L1721b4
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
L1721b4:
	ldr	x8, [sp, #24]
	ldr	x24, [x8, x19, lsl #3]
	ldr	x0, [x28, #2736]
	mov	x1, x22
	mov	w2, #1024
	mov	w3, #256
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	cmp	x0, x20
	cset	w24, ne
	mov	x0, x25
	bl	imp_objc_release
	orr	w26, w26, w24
	add	x19, x19, #1
	cmp	x19, x21
	b.lo	L17219c
	add	x2, sp, #16
	add	x3, sp, #80
	ldp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L172188
	b	L172230
L17222c:
	mov	w26, #0
L172230:
	adrp	x8, #2846720
	ldr	x0, [x8, #336]
	bl	imp_objc_alloc
	mov	x20, x0
	adrp	x8, #2842624
	ldr	x22, [x8, #3392]
	adrp	x21, #2654208  // str "ru-RU"
	add	x21, x21, #3776
	tbnz	w26, #0, L172274
	adrp	x8, #2818048
	ldr	x1, [x8, #3520]  // sel count
	ldr	x0, [sp, #8]
	bl	imp_objc_msgSend
	adrp	x8, #2654208  // str "en-US"
	add	x8, x8, #3808
	cmp	x0, #0
	csel	x21, x21, x8, eq
L172274:
	adrp	x8, #2826240
	ldr	x1, [x8, #120]  // sel localeWithLocaleIdentifier:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2834432
	ldr	x1, [x8, #3864]  // sel initWithLocale:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, L1722d0
	adrp	x8, #2834432
	ldr	x1, [x8, #3872]  // sel supportsOnDeviceRecognition
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	b	L1722d4
L1722d0:
	mov	w21, #0
L1722d4:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2465792
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L172320
	mov	x0, x21
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	ret
L172320:
	bl	imp___stack_chk_fail

// @function 172324   
sub_172324:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #496
	mov	x19, x2
	str	w0, [sp, #12]
	adrp	x8, #2465792
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #16]
	adrp	x8, #2842624
	ldr	x0, [x8, #2784]
	adrp	x8, #2818048
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
	mov	x0, x20
	bl	imp_objc_retain
	adrp	x8, #2818048
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #160
	sub	x3, x29, #224
	str	x0, [sp, #40]
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L172474
	mov	x25, x0
	ldr	x8, [sp, #176]
	ldr	x19, [x8]
	adrp	x20, #2818048
	adrp	x23, #2818048
L1723e4:
	mov	x22, #0
	ldr	x26, [x20, #2944]
	ldr	x27, [x23, #3936]
L1723f0:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L172408
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L172408:
	ldr	x8, [sp, #168]
	ldr	x0, [x8, x22, lsl #3]
	bl	sub_1728ec
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.lo	L172440
	mov	x0, x21
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
L172440:
	mov	x0, x28
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x22, x25
	b.lo	L1723f0
	add	x2, sp, #160
	sub	x3, x29, #224
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L1723e4
L172474:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	adrp	x0, #5005312
	add	x0, x0, #728
	mov	x1, x24
	bl	imp_objc_storeStrong
	adrp	x8, #2818048
	ldr	x1, [x8, #3992]  // sel copy
	ldr	x23, [sp, #16]
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x9, #5005312
	ldr	x8, [x9, #736]
	str	x0, [x9, #736]
	mov	x0, x8
	bl	imp_objc_release
	ldr	w8, [sp, #12]
	cbz	w8, L1726a0
	adrp	x8, #2818048
	ldr	x1, [x8, #3520]  // sel count
	mov	x24, x21
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L1726e8
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	mov	x0, x24
	bl	imp_objc_retain
	add	x2, sp, #96
	add	x3, sp, #224
	str	x0, [sp, #32]
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x25, #2654208  // str "en-US"
	add	x25, x25, #3808
	cbz	x0, L1725e0
	mov	x26, x0
	mov	w24, #0
	ldr	x8, [sp, #112]
	ldr	x23, [x8]
	mov	x20, #9223372036854775807
L172520:
	mov	x25, #0
	adrp	x8, #2834432
	ldr	x27, [x8, #3856]  // sel characterSetWithRange:
	adrp	x8, #2826240
	ldr	x28, [x8, #592]  // sel rangeOfCharacterFromSet:
L172534:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L17254c
	ldr	x0, [sp, #32]
	bl	imp_objc_enumerationMutation
L17254c:
	ldr	x8, [sp, #104]
	ldr	x19, [x8, x25, lsl #3]
	adrp	x8, #2842624
	ldr	x0, [x8, #2736]
	mov	x1, x27
	mov	w2, #1024
	mov	w3, #256
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x28
	mov	x2, x22
	bl	imp_objc_msgSend
	cmp	x0, x20
	cset	w19, ne
	mov	x0, x22
	bl	imp_objc_release
	orr	w24, w24, w19
	add	x25, x25, #1
	cmp	x25, x26
	b.lo	L172534
	add	x2, sp, #96
	add	x3, sp, #224
	ldp	x1, x0, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L172520
	adrp	x8, #2654208  // str "ru-RU"
	add	x8, x8, #3776
	tst	w24, #0x1
	adrp	x25, #2654208  // str "en-US"
	add	x25, x25, #3808
	csel	x25, x8, x25, ne
	mov	x24, x21
L1725e0:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	adrp	x20, #2846720
	ldr	x0, [x20, #336]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x8, #2842624
	ldr	x0, [x8, #3392]
	adrp	x8, #2826240
	ldr	x1, [x8, #120]  // sel localeWithLocaleIdentifier:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2834432
	ldr	x1, [x8, #3864]  // sel initWithLocale:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x23, L1726ac
	adrp	x8, #2834432
	ldr	x1, [x8, #3872]  // sel supportsOnDeviceRecognition
	mov	x0, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, L1726ac
	adrp	x0, #5005312
	add	x0, x0, #744
	mov	x1, x23
	bl	imp_objc_storeStrong
	ldr	x0, [x20, #336]
	adrp	x8, #2834432
	ldr	x1, [x8, #3288]  // sel authorizationStatus
	bl	imp_objc_msgSend
	cbz	x0, L17286c
	cmp	x0, #3
	ldr	w19, [sp, #12]
	b.eq	L1726d0
	adrp	x8, #2842624
	ldr	x0, [x8, #2560]
	adrp	x8, #2818048
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2654208  // str "sponsor phrase: speech recognition not allowed"
	add	x2, x2, #3872
	b	L1726c8
L1726a0:
	mov	w22, #0
	mov	x24, x21
	b	L1726ec
L1726ac:
	adrp	x8, #2842624
	ldr	x0, [x8, #2560]
	adrp	x8, #2818048
	ldr	x1, [x8, #2712]  // sel log:
	str	x25, [sp]
	adrp	x2, #2654208  // str "sponsor phrase: no on-device recogniser for %@ on this phone, listener off"
	add	x2, x2, #3840
L1726c8:
	bl	imp_objc_msgSend
	mov	w19, #0
L1726d0:
	mov	x0, x23
	bl	imp_objc_release
	cmp	w19, #0
	cset	w22, ne
	ldr	x23, [sp, #16]
	b	L1726ec
L1726e8:
	mov	w22, #0
L1726ec:
	adrp	x8, #5005312
	strb	w22, [x8, #752]
	mov	x0, x22
	bl	sub_16fe90
	eor	w8, w22, #0x1
	adrp	x20, #5005312
	ldr	x0, [x20, #760]
	cbnz	x0, L1727b8
	tbnz	w8, #0, L1727b8
	adrp	x0, #2465792
	ldr	x0, [x0, #816]
	adrp	x3, #2465792
	ldr	x3, [x3, #808]
	mov	x1, #0
	mov	x2, #0
	bl	imp_dispatch_source_create
	ldr	x8, [x20, #760]
	str	x0, [x20, #760]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x19, [x20, #760]
	mov	x0, #0
	mov	x1, #0
	bl	imp_dispatch_time
	mov	x1, x0
	mov	x0, x19
	mov	w2, #3584
	movk	w2, #1831, lsl #16
	mov	w3, #50048
	movk	w3, #457, lsl #16
	bl	imp_dispatch_source_set_timer
	ldr	x0, [x20, #760]
	adrp	x1, #2547712
	add	x1, x1, #960
	bl	imp_dispatch_source_set_event_handler
	ldr	x0, [x20, #760]
	bl	imp_dispatch_resume
	adrp	x8, #2842624
	ldr	x19, [x8, #2560]
	adrp	x8, #2818048
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #2818048
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2654208  // str "sponsor phrase: listening for %lu phrase(s) on the phone"
	add	x2, x2, #3904
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L17281c
L1727b8:
	cmp	x0, #0
	cset	w9, eq
	eor	w8, w8, #0x1
	orr	w8, w9, w8
	tbnz	w8, #0, L17281c
	bl	imp_dispatch_source_cancel
	ldr	x0, [x20, #760]
	str	xzr, [x20, #760]
	bl	imp_objc_release
	adrp	x19, #5005312
	ldr	x0, [x19, #776]
	adrp	x8, #2834432
	ldr	x1, [x8, #2976]  // sel cancel
	bl	imp_objc_msgSend
	ldr	x0, [x19, #776]
	str	xzr, [x19, #776]
	bl	imp_objc_release
	nop
	ldr	x0, [x19, #768]
	adrp	x8, #2834432
	ldr	x1, [x8, #3912]  // sel endAudio
	bl	imp_objc_msgSend
	ldr	x0, [x19, #768]
	str	xzr, [x19, #768]
L172818:
	bl	imp_objc_release
L17281c:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2465792
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1728e8
	add	sp, sp, #496
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L17286c:
	ldr	x19, [x20, #336]
	adrp	x8, #2465792
	ldr	x8, [x8, #768]
	str	x8, [sp, #48]
	nop
	ldr	d0, #974272
	str	d0, [sp, #56]
	adr	x8, #520
	nop
	adrp	x9, #2547712
	add	x9, x9, #912
	stp	x8, x9, [sp, #64]
	ldr	x0, [sp, #40]
	bl	imp_objc_retain
	str	x0, [sp, #80]
	ldr	x20, [sp, #16]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #88]
	adrp	x8, #2834432
	ldr	x1, [x8, #3880]  // sel requestAuthorization:
	add	x2, sp, #48
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x23
	mov	x23, x20
	b	L172818
L1728e8:
	bl	imp___stack_chk_fail

// @function 1728ec   
sub_1728ec:
	sub	sp, sp, #128
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	adrp	x8, #2822144
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2826240
	ldr	x1, [x8, #496]  // sel stringByReplacingOccurrencesOfString:withString:
	adrp	x2, #2617344  // str "\u0451"
	add	x2, x2, #3648
	adrp	x3, #2617344  // str "\u0435"
	add	x3, x3, #3680
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2842624
	ldr	x0, [x8, #2880]
	adrp	x8, #2822144
	ldr	x1, [x8, #384]  // sel string
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x22, sp, #48
	stp	xzr, x22, [sp, #48]
	nop
	ldr	d0, #974708
	str	d0, [sp, #64]
	strb	wzr, [sp, #72]
	adrp	x8, #2818048
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2465792
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #973980
	str	d0, [sp, #8]
	adr	x8, #1388
	nop
	adrp	x9, #2547712
	add	x9, x9, #1024
	stp	x8, x9, [sp, #16]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	stp	x0, x22, [sp, #32]
	adrp	x8, #2834432
	ldr	x1, [x8, #2416]  // sel enumerateSubstringsInRange:options:usingBlock:
	mov	x5, sp
	mov	x0, x19
	mov	x2, #0
	mov	x3, x21
	mov	w4, #2
	bl	imp_objc_msgSend
	adrp	x8, #2842624
	ldr	x0, [x8, #2736]
	adrp	x8, #2822144
	ldr	x1, [x8, #2472]  // sel whitespaceCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	add	x0, sp, #48
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue
	mov	x19, x0
	add	x0, sp, #48
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 172a90   
sub_172a90:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #2465792
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #973708
	str	d0, [sp, #16]
	adr	x8, #96
	nop
	adrp	x9, #2547712
	add	x9, x9, #864
	stp	x8, x9, [sp, #24]
	str	x1, [sp, #56]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	adrp	x0, #2465792
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret

// @function 172b1c   
sub_172b1c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	ldr	x8, [x0, #48]
	cmp	x8, #3
	b.ne	L172b40
	ldp	x1, x2, [x0, #32]
	mov	w0, #1
	ldp	x29, x30, [sp], #16
	b	sub_172324
L172b40:
	adrp	x8, #2842624
	ldr	x0, [x8, #2560]
	adrp	x8, #2818048
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2654208  // str "sponsor phrase: speech recognition not allowed"
	add	x2, x2, #3872
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp], #16
	ret

// @function 172b64   
sub_172b64:
	sub	sp, sp, #80
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #5005312
	ldrb	w8, [x8, #752]
	cbz	w8, L172cd4
	str	wzr, [sp, #12]
	adrp	x0, #5070848
	add	x0, x0, #792
	adrp	x1, #5005312
	add	x1, x1, #792
	add	x3, sp, #12
	mov	w2, #16384
	bl	sub_16fdf8
	ldr	w8, [sp, #12]
	cbz	w8, L172cd4
	mov	x19, x0
	bl	imp_CFAbsoluteTimeGetCurrent
	mov	v8.16b, v0.16b
	ldr	w8, [sp, #12]
	adrp	x9, #5070848
	ldr	w10, [x9, #800]
	adrp	x22, #5005312
	adrp	x20, #5070848
	cmp	w8, w10
	b.ne	L172c08
	ldr	x10, [x22, #768]
	ldr	d0, [x20, #808]
	fsub	d0, d8, d0
	cbz	x10, L172bfc
	mov	x11, #4632233691727265792
	fmov	d1, x11
	fcmp	d0, d1
	b.gt	L172c08
	b	L172c18
L172bfc:
	fmov	d1, #1.00000000
	fcmp	d0, d1
	b.le	L172cd4
L172c08:
	str	w8, [x9, #800]
	bl	sub_172d14
	str	d8, [x20, #808]
	ldr	x10, [x22, #768]
L172c18:
	cbz	x19, L172cd4
	cbz	x10, L172cd4
	adrp	x8, #2846720
	ldr	x0, [x8, #344]
	bl	imp_objc_alloc
	ldr	s0, [sp, #12]
	ucvtf	d0, d0
	adrp	x8, #2834432
	ldr	x1, [x8, #3888]  // sel initWithCommonFormat:sampleRate:channels:interleaved:
	mov	w2, #1
	mov	w3, #1
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2846720
	ldr	x0, [x8, #328]
	bl	imp_objc_alloc
	adrp	x8, #2834432
	ldr	x1, [x8, #3800]  // sel initWithPCMFormat:frameCapacity:
	mov	x2, x20
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	cbz	x0, L172cc4
	adrp	x8, #2834432
	ldr	x1, [x8, #3816]  // sel floatChannelData
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x0, [x0]
	lsl	x2, x19, #2
	adrp	x1, #5005312
	add	x1, x1, #792
	bl	imp_memcpy
	adrp	x8, #2834432
	ldr	x1, [x8, #3896]  // sel setFrameLength:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x0, [x22, #768]
	adrp	x8, #2834432
	ldr	x1, [x8, #3904]  // sel appendAudioPCMBuffer:
	mov	x2, x21
	bl	imp_objc_msgSend
L172cc4:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L172cd4:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #80
	ret

// @function 172cec   
sub_172cec:
	adrp	x8, #5005312
	ldrb	w8, [x8, #752]
	cbz	w8, L172d0c
	adrp	x0, #2465792
	ldr	x0, [x0, #808]
	adrp	x1, #2547712
	add	x1, x1, #992
	b	imp_dispatch_async
L172d0c:
	ret

// @function 172d10   
sub_172d10:
	b	sub_172d14

// @function 172d14   
sub_172d14:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x22, #5005312
	ldr	x0, [x22, #776]
	adrp	x8, #2834432
	ldr	x1, [x8, #2976]  // sel cancel
	bl	imp_objc_msgSend
	ldr	x0, [x22, #776]
	str	xzr, [x22, #776]
	bl	imp_objc_release
	adrp	x19, #5005312
	ldr	x0, [x19, #768]
	adrp	x8, #2834432
	ldr	x1, [x8, #3912]  // sel endAudio
	bl	imp_objc_msgSend
	ldr	x0, [x19, #768]
	str	xzr, [x19, #768]
	bl	imp_objc_release
	adrp	x8, #5005312
	ldrb	w8, [x8, #752]
	cbz	w8, L172f04
	adrp	x21, #5005312
	ldr	x0, [x21, #744]
	adrp	x8, #2834432
	ldr	x1, [x8, #3920]  // sel isAvailable
	bl	imp_objc_msgSend
	cbz	w0, L172f04
	adrp	x8, #2846720
	ldr	x0, [x8, #352]
	adrp	x8, #2818048
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2834432
	ldr	x1, [x8, #3928]  // sel setShouldReportPartialResults:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2834432
	ldr	x1, [x8, #3936]  // sel setRequiresOnDeviceRecognition:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x0, #2654208  // str "setAddsPunctuation:"
	add	x0, x0, #3936
	bl	imp_NSSelectorFromString
	mov	x2, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L172e34
	adrp	x8, #2842624
	ldr	x0, [x8, #2576]
	adrp	x8, #2818048
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2826240
	ldr	x1, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #2654208  // str "addsPunctuation"
	add	x3, x3, #3968
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L172e34:
	adrp	x0, #5005312
	add	x0, x0, #768
	mov	x1, x19
	bl	imp_objc_storeStrong
	bl	imp_CFAbsoluteTimeGetCurrent
	adrp	x8, #5070848
	str	d0, [x8, #808]
	adrp	x8, #2842624
	ldr	x0, [x8, #2912]
	adrp	x8, #2822144
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #5005312
	ldr	x8, [x9, #784]
	str	x0, [x9, #784]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x20, [x21, #744]
	adrp	x8, #2465792
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #972716
	adr	x8, #368
	nop
	adrp	x9, #2547712
	add	x9, x9, #1072
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #2834432
	ldr	x21, [x8, #3968]  // sel recognitionTaskWithRequest:resultHandler:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	add	x3, sp, #8
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x22, #776]
	str	x0, [x22, #776]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L172f04:
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 172f18   
sub_172f18:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2842624
	ldr	x0, [x8, #2736]
	adrp	x8, #2818048
	ldr	x1, [x8, #3880]  // sel alphanumericCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2826240
	ldr	x1, [x8, #592]  // sel rangeOfCharacterFromSet:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x8, #9223372036854775807
	cmp	x22, x8
	b.ne	L172fd4
	ldr	x8, [x20, #40]
	ldr	x8, [x8, #8]
	ldrb	w8, [x8, #24]
	cbnz	w8, L172ff4
	ldr	x0, [x20, #32]
	adrp	x8, #2818048
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L172ff4
	ldr	x0, [x20, #32]
	adrp	x8, #2822144
	ldr	x1, [x8, #1424]  // sel appendString:
	adrp	x2, #2621440  // str " "
	add	x2, x2, #1280
	bl	imp_objc_msgSend
	ldr	x8, [x20, #40]
	ldr	x8, [x8, #8]
	mov	w9, #1
	strb	w9, [x8, #24]
	b	L172ff4
L172fd4:
	ldr	x0, [x20, #32]
	adrp	x8, #2822144
	ldr	x1, [x8, #1424]  // sel appendString:
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x8, [x20, #40]
	ldr	x8, [x8, #8]
	strb	wzr, [x8, #24]
L172ff4:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 173008   
sub_173008:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #400
	mov	x19, x2
	mov	x23, x0
	adrp	x8, #2461696
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x24, #970752
	cbz	x21, L17339c
	stp	x23, x22, [sp, #8]
	adrp	x8, #2830336
	ldr	x1, [x8, #3944]  // sel bestTranscription
	str	x21, [sp, #24]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2830336
	ldr	x1, [x8, #3952]  // sel formattedString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2555904  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	sub_1728ec
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #192]
	adrp	x8, #5001216
	ldr	x0, [x8, #728]
	bl	imp_objc_retain
	adrp	x8, #2813952
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #192
	sub	x3, x29, #240
	str	x0, [sp, #64]
	str	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #96]
	cbz	x0, L173380
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	mov	x25, #9223372036854775807
	nop
	ldr	d8, #972060
L173128:
	mov	x20, #0
	adrp	x8, #2813952
	ldr	x28, [x8, #2944]  // sel length
	adrp	x8, #2830336
	ldr	x21, [x8, #3976]  // sel rangeOfString:options:range:
	adrp	x8, #2818048
	ldr	x8, [x8, #456]  // sel objectForKeyedSubscript:
	str	x8, [sp, #88]
	adrp	x8, #2822144
	ldr	x19, [x8, #2016]  // sel unsignedIntegerValue
	adrp	x8, #2818048
	ldr	x9, [x8, #3160]  // sel numberWithUnsignedInteger:
	nop
	ldr	x8, [x8, #656]
	stp	x8, x9, [sp, #48]
	adrp	x8, #2813952
	ldr	x8, [x8, #2712]  // sel log:
	str	x8, [sp, #40]
L173170:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	ldr	x9, [sp, #72]
	cmp	x8, x9
	b.eq	L17318c
	ldr	x0, [sp, #64]
	bl	imp_objc_enumerationMutation
L17318c:
	ldr	x8, [sp, #200]
	ldr	x22, [x8, x20, lsl #3]
	ldr	x0, [sp, #80]
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x27
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x23, #0
	cbz	x26, L17322c
	cbz	x0, L17322c
	mov	x23, #0
	mov	x22, #0
L1731dc:
	mov	x0, x24
	mov	x1, x21
	mov	x2, x27
	mov	x3, #0
	mov	x4, x22
	mov	x5, x26
	bl	imp_objc_msgSend
	cmp	x0, x25
	b.eq	L17322c
	add	x23, x23, #1
	add	x22, x0, x1
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	sub	x26, x0, x22
	mov	x0, x27
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x26, L17322c
	cbnz	x0, L1731dc
L17322c:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #5001216
	ldr	x0, [x8, #784]
	ldr	x1, [sp, #88]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, x24
	b.ls	L173350
	adrp	x8, #2838528
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #56]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #5001216
	ldr	x0, [x8, #784]
	ldr	x1, [sp, #48]
	mov	x2, x22
	mov	x3, x27
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x10, #5066752
	ldr	w8, [x10, #816]
	add	w9, w8, #1
	str	w9, [x10, #816]
	cmp	w8, #9
	b.gt	L1732ec
	adrp	x8, #2838528
	ldr	x0, [x8, #2560]
	str	x27, [sp]
	ldr	x1, [sp, #40]
	adrp	x2, #2650112  // str "sponsor phrase: heard \u00ab%@\u00bb"
	add	x2, x2, #4000
	bl	imp_objc_msgSend
L1732ec:
	adrp	x8, #5001216
	ldr	x0, [x8, #736]
	bl	imp_objc_retainBlock
	mov	x22, x0
	cbz	x0, L173348
	adrp	x8, #2461696
	ldr	x8, [x8, #768]
	str	x8, [sp, #144]
	str	d8, [sp, #152]
	adr	x9, #420
	nop
	adrp	x8, #2461696
	add	x8, x8, #2560
	stp	x9, x8, [sp, #160]
	mov	x0, x22
	bl	imp_objc_retain
	stp	x0, x27, [sp, #176]
	add	x1, sp, #144
	adrp	x0, #2461696
	ldr	x0, [x0, #808]
	bl	imp_dispatch_async
	ldr	x0, [sp, #176]
	bl	imp_objc_release
L173348:
	mov	x0, x22
	bl	imp_objc_release
L173350:
	add	x20, x20, #1
	ldr	x8, [sp, #96]
	cmp	x20, x8
	b.lo	L173170
	add	x2, sp, #192
	sub	x3, x29, #240
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #96]
	cbnz	x0, L173128
L173380:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldp	x22, x21, [sp, #16]
	ldr	x23, [sp, #8]
	adrp	x24, #970752
L17339c:
	cbz	x22, L173404
	adrp	x8, #5066752
	ldr	w9, [x8, #820]
	add	w10, w9, #1
	str	w10, [x8, #820]
	cmp	w9, #2
	b.gt	L173418
	adrp	x8, #2838528
	ldr	x19, [x8, #2560]
	adrp	x8, #2818048
	ldr	x1, [x8, #808]  // sel localizedDescription
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2813952
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2650112  // str "sponsor phrase: recogniser stopped (%@)"
	add	x2, x2, #4032
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	L173418
L173404:
	adrp	x8, #2830336
	ldr	x1, [x8, #3960]  // sel isFinal
	mov	x0, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L173464
L173418:
	adrp	x8, #2461696
	ldr	x8, [x8, #768]
	str	x8, [sp, #104]
	ldr	d0, [x24, #1600]
	adr	x8, #156
	nop
	str	d0, [sp, #112]
	adrp	x9, #2461696
	add	x9, x9, #2368
	stp	x8, x9, [sp, #120]
	ldr	x0, [x23, #32]
	bl	imp_objc_retain
	str	x0, [sp, #136]
	adrp	x0, #2461696
	ldr	x0, [x0, #808]
	add	x1, sp, #104
	bl	imp_dispatch_async
	ldr	x0, [sp, #136]
	bl	imp_objc_release
L173464:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2461696
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1734b0
	add	sp, sp, #400
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L1734b0:
	bl	imp___stack_chk_fail

// @function 1734b4   
sub_1734b4:
	ldp	x8, x1, [x0, #32]
	ldr	x2, [x8, #16]
	mov	x0, x8
	br	x2

// @function 1734c4   
sub_1734c4:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	mov	x8, x0
	adrp	x9, #5001216
	ldr	x0, [x9, #768]
	ldr	x8, [x8, #32]
	cmp	x0, x8
	b.eq	L1734ec
	ldp	x29, x30, [sp], #16
	ret
L1734ec:
	str	xzr, [x9, #768]
	bl	imp_objc_release
	adrp	x8, #5001216
	ldr	x0, [x8, #776]
	str	xzr, [x8, #776]
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 173b38   
sub_173b38:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2838528
	ldr	x0, [x8, #2568]
	adrp	x8, #2813952
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2813952
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2654208  // str "flags.overrides"
	add	x2, x2, #384
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2838528
	ldr	x0, [x8, #2584]
	adrp	x8, #2813952
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2813952
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2461696
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x20, x8, ne
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 173be8   
sub_173be8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x2
	mov	x22, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [x22, #32]
	adrp	x8, #2818048
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	cset	w24, ne
	bl	imp_objc_release
	ldr	x0, [x22, #32]
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w22, eq
	bl	imp_objc_release
	eor	w8, w24, w22
	tbz	w8, #0, L173c94
	adrp	x8, #2818048
	ldr	x1, [x8, #504]  // sel compare:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	b	L173ca0
L173c94:
	cmp	x21, #0
	mov	x8, #-1
	cneg	x21, x8, eq
L173ca0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 17417c   
sub_17417c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #2650112  // str "\u043a\u043b\u044e\u0447"
	add	x0, x0, #192
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2813952
	ldr	x1, [x8, #2424]  // sel setPlaceholder:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2813952
	ldr	x1, [x8, #3032]  // sel setAutocapitalizationType:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2813952
	ldr	x1, [x8, #3040]  // sel setAutocorrectionType:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 17420c   
sub_17420c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #2650112  // str "\u0437\u043d\u0430\u0447\u0435\u043d\u0438\u0435"
	add	x0, x0, #224
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2813952
	ldr	x1, [x8, #2424]  // sel setPlaceholder:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2813952
	ldr	x1, [x8, #3032]  // sel setAutocapitalizationType:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2813952
	ldr	x1, [x8, #3040]  // sel setAutocorrectionType:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 17429c   
sub_17429c:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2826240
	ldr	x21, [x8, #4048]  // sel textFields
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2809856
	ldr	x22, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x1, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2809856
	ldr	x23, [x8, #3600]  // sel text
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2834432
	ldr	x0, [x8, #2736]
	adrp	x8, #2809856
	ldr	x24, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2809856
	ldr	x25, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x28
	mov	x1, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x20, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2834432
	ldr	x0, [x8, #2736]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	ldr	x23, [sp, #8]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2809856
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L174494
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L174494
	add	x0, x20, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	mov	x0, x21
	bl	sub_1744c0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2826240
	ldr	x1, [x8, #4056]  // sel setOverride:forKey:
	mov	x0, x19
	mov	x2, x22
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L174494:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	b	imp_objc_release

// @function 1744c0   
sub_1744c0:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2834432
	ldr	x0, [x8, #3448]
	adrp	x8, #2818048
	ldr	x1, [x8, #576]  // sel scannerWithString:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	xzr, [sp, #8]
	adrp	x8, #2826240
	ldr	x1, [x8, #4080]  // sel scanDouble:
	add	x2, sp, #8
	bl	imp_objc_msgSend
	cbz	w0, L174550
	adrp	x8, #2826240
	ldr	x1, [x8, #4088]  // sel isAtEnd
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L174550
	adrp	x8, #2834432
	ldr	x0, [x8, #2576]
	ldr	d0, [sp, #8]
	adrp	x8, #2809856
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L17460c
L174550:
	adrp	x8, #2813952
	ldr	x21, [x8, #608]  // sel lowercaseString
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2809856
	ldr	x22, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2650112  // str "true"
	add	x2, x2, #576
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w24, L1745b8
	adrp	x8, #2834432
	ldr	x0, [x8, #2576]
	adrp	x8, #2809856
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L17460c
L1745b8:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #2650112  // str "false"
	add	x2, x2, #608
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L174640
	adrp	x8, #2834432
	ldr	x0, [x8, #2576]
	adrp	x8, #2809856
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
L17460c:
	bl	imp_objc_retainAutoreleasedReturnValue
L174610:
	mov	x21, x0
L174614:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue
L174640:
	adrp	x8, #2813952
	ldr	x21, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2650112  // str "{"
	add	x2, x2, #640
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L174678
	adrp	x2, #2650112  // str "["
	add	x2, x2, #672
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1746d4
L174678:
	adrp	x8, #2834432
	ldr	x21, [x8, #2960]
	adrp	x8, #2822144
	ldr	x1, [x8, #2440]  // sel dataUsingEncoding:
	mov	x0, x19
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x0, x21
	mov	x2, x22
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	cbnz	x21, L174614
L1746d4:
	mov	x0, x19
	bl	imp_objc_retain
	b	L174610

// @function 174c80   
sub_174c80:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L174d0c
	adrp	x8, #2834432
	ldr	x0, [x8, #3320]
	adrp	x8, #2813952
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cmp	x20, x19
	b.eq	L174d0c
	adrp	x22, #2834432
	ldr	x0, [x22, #2632]
	adrp	x8, #2809856
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2809856
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L174d18
	mov	x0, x19
	bl	imp_objc_retain
	b	L174d54
L174d0c:
	adrp	x22, #2560000  // str "\u2014"
	add	x22, x22, #3296
	b	L174e60
L174d18:
	adrp	x8, #2834432
	ldr	x0, [x8, #2576]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L174d5c
	adrp	x8, #2813952
	ldr	x1, [x8, #936]  // sel stringValue
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L174d54:
	mov	x22, x0
	b	L174e60
L174d5c:
	adrp	x20, #2834432
	ldr	x0, [x20, #2960]
	adrp	x8, #2826240
	ldr	x1, [x8, #4064]  // sel isValidJSONObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L174dc4
	ldr	x0, [x20, #2960]
	adrp	x8, #2813952
	ldr	x1, [x8, #792]  // sel dataWithJSONObject:options:error:
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L174dc8
	ldr	x0, [x22, #2632]
	bl	imp_objc_alloc
	adrp	x8, #2813952
	ldr	x1, [x8, #408]  // sel initWithData:encoding:
	mov	x2, x20
	mov	w3, #4
	bl	imp_objc_msgSend
	b	L174de0
L174dc4:
	mov	x20, #0
L174dc8:
	adrp	x8, #2813952
	ldr	x1, [x8, #1904]  // sel description
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L174de0:
	mov	x21, x0
	adrp	x8, #2809856
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cmp	x0, #80
	b.ls	L174e44
	adrp	x8, #2813952
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x21
	mov	w2, #80
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2809856
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x2, #2633728  // str "\u2026"
	add	x2, x2, #2688
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	b	L174e50
L174e44:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x22, x0
L174e50:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L174e60:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 1755d8   
sub_1755d8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2830336
	ldr	x0, [x8, #2576]
	adrp	x8, #2805760
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x3, [x19, #32]
	adrp	x8, #2822144
	ldr	x1, [x8, #4056]  // sel setOverride:forKey:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 175650   
sub_175650:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2830336
	ldr	x0, [x8, #2576]
	adrp	x8, #2805760
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x3, [x19, #32]
	adrp	x8, #2822144
	ldr	x1, [x8, #4056]  // sel setOverride:forKey:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1756c8   
sub_1756c8:
	sub	sp, sp, #224
	stp	d9, d8, [sp, #112]
	stp	x28, x27, [sp, #128]
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #2834432
	ldr	x21, [x8, #24]
	ldr	x22, [x20, #32]
	adrp	x0, #2646016  // str "\u0447\u0438\u0441\u043b\u043e, \u0442\u0435\u043a\u0441\u0442 \u0438\u043b\u0438 JSON"
	add	x0, x0, #544
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2822144
	ldr	x1, [x8, #888]  // sel alertControllerWithTitle:message:preferredStyle:
	mov	x0, x21
	mov	x2, x22
	mov	x3, x23
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	bl	sub_173b38
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x2, [x20, #32]
	adrp	x8, #2809856
	ldr	x21, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L175794
	mov	x0, x24
	bl	imp_objc_retain
	mov	x21, x0
	b	L1757c4
L175794:
	bl	sub_235c48
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x2, [x20, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
L1757c4:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x19, #2830336
	ldr	x0, [x19, #2632]
	adrp	x8, #2805760
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2805760
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	str	x26, [sp, #8]
	cbz	w0, L175818
	mov	x0, x21
	bl	imp_objc_retain
	b	L175854
L175818:
	adrp	x8, #2830336
	ldr	x0, [x8, #2576]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L17585c
	adrp	x8, #2809856
	ldr	x1, [x8, #936]  // sel stringValue
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L175854:
	mov	x23, x0
	b	L175918
L17585c:
	cbz	x21, L175914
	adrp	x8, #2830336
	ldr	x0, [x8, #3320]
	adrp	x8, #2809856
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x21, x0
	b.eq	L17590c
	mov	x23, x0
	adrp	x25, #2830336
	ldr	x0, [x25, #2960]
	adrp	x8, #2822144
	ldr	x1, [x8, #4064]  // sel isValidJSONObject:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w24, L175914
	ldr	x0, [x19, #2632]
	bl	imp_objc_alloc
	mov	x23, x0
	ldr	x0, [x25, #2960]
	adrp	x8, #2809856
	ldr	x1, [x8, #792]  // sel dataWithJSONObject:options:error:
	mov	x2, x21
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2809856
	ldr	x1, [x8, #408]  // sel initWithData:encoding:
	mov	x0, x23
	mov	x2, x24
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	b	L175918
L17590c:
	mov	x0, x21
	bl	imp_objc_release
L175914:
	mov	x23, #0
L175918:
	adrp	x28, #2453504
	ldr	x28, [x28, #768]
	str	x28, [sp, #72]
	nop
	ldr	d8, #961816
	str	d8, [sp, #80]
	adr	x8, #520
	nop
	adrp	x9, #2535424
	add	x9, x9, #1264
	stp	x8, x9, [sp, #88]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #104]
	adrp	x8, #2822144
	ldr	x1, [x8, #4040]  // sel addTextFieldWithConfigurationHandler:
	add	x2, sp, #72
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x19, #2834432
	ldr	x24, [x19, #32]
	adrp	x0, #2560000  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2822144
	ldr	x25, [x8, #896]  // sel actionWithTitle:style:handler:
	mov	x0, x24
	mov	x1, x25
	mov	x2, x27
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2822144
	ldr	x26, [x8, #904]  // sel addAction:
	mov	x0, x22
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x19, [x19, #32]
	adrp	x0, #2646016  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c"
	add	x0, x0, #256
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x28, [sp, #16]
	str	d8, [sp, #24]
	adr	x8, #432
	nop
	adrp	x9, #2535424
	add	x9, x9, #1312
	stp	x8, x9, [sp, #32]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #48]
	add	x8, sp, #16
	add	x24, x8, #48
	add	x28, x20, #40
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_copyWeak
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	add	x4, sp, #16
	mov	x0, x19
	mov	x1, x25
	mov	x2, x27
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2805760
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x2, x22
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	x28, x27, [sp, #128]
	ldp	d9, d8, [sp, #112]
	add	sp, sp, #224
	ret
	b	L175b20
L175b20:
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 175b38   
sub_175b38:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	ldr	x20, [x0, #32]
	adrp	x8, #2805760
	ldr	x21, [x8, #3192]  // sel setText:
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #2809856
	ldr	x1, [x8, #3032]  // sel setAutocapitalizationType:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2809856
	ldr	x1, [x8, #3040]  // sel setAutocorrectionType:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 175bb0   
sub_175bb0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2822144
	ldr	x1, [x8, #4048]  // sel textFields
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2805760
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2805760
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2830336
	ldr	x0, [x8, #2736]
	adrp	x8, #2809856
	ldr	x1, [x8, #2472]  // sel whitespaceCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2805760
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2805760
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L175cd0
	add	x0, x19, #48
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	mov	x0, x21
	bl	sub_1744c0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x3, [x19, #40]
	adrp	x8, #2822144
	ldr	x1, [x8, #4056]  // sel setOverride:forKey:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L175cd0:
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 175ce8   
sub_175ce8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x3, [x19, #32]
	adrp	x8, #2822144
	ldr	x1, [x8, #4056]  // sel setOverride:forKey:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 175e40   
sub_175e40:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #2834432
	ldr	x20, [x8, #360]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_alloc
	adrp	x8, #2809856
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2830336
	ldr	x0, [x8, #3008]
	bl	imp_objc_alloc
	adrp	x8, #2822144
	ldr	x1, [x8, #4072]  // sel initWithRootViewController:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2805760
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x19
	mov	x2, x22
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 175ee0   
sub_175ee0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbnz	w0, #0, L175f8c
	adrp	x0, #1871872
	add	x0, x0, #2308
	bl	imp_objc_getClass
	adrp	x20, #2809856
	cbz	x0, L175f50
	adrp	x0, #1871872
	add	x0, x0, #2308
	bl	imp_objc_getClass
	mov	x19, x0
	ldr	x1, [x20, #136]
	adr	x2, #124
	nop
	adrp	x3, #5058560
	add	x3, x3, #824
	bl	imp_MSHookMessageEx
	adrp	x8, #2809856
	ldr	x1, [x8, #2112]  // sel viewDidAppear:
	adr	x2, #140
	nop
	adrp	x3, #5058560
	add	x3, x3, #832
	mov	x0, x19
	bl	imp_MSHookMessageEx
L175f50:
	adrp	x0, #2281472
	add	x0, x0, #2127
	bl	imp_objc_getClass
	cbz	x0, L175f8c
	adrp	x0, #2281472
	add	x0, x0, #2127
	bl	imp_objc_getClass
	ldr	x1, [x20, #136]
	adr	x2, #748
	nop
	adrp	x3, #5058560
	add	x3, x3, #840
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_MSHookMessageEx
L175f8c:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 175f98   
sub_175f98:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #5058560
	ldr	x8, [x8, #824]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_176288

// @function 175fc4   
sub_175fc4:
	sub	sp, sp, #416
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x19, x0
	adrp	x8, #2453504
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #5058560
	ldr	x8, [x8, #832]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x1, x0
	add	x0, sp, #128
	str	x1, [sp]
	bl	imp_objc_initWeak
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	adrp	x19, #2826240
	ldr	x0, [x19, #2576]
	adrp	x8, #2801664
	ldr	x20, [x8, #2744]  // sel numberWithDouble:
	nop
	ldr	d0, #960048
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #136]
	ldr	x0, [x19, #2576]
	nop
	ldr	d0, #959988
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #144]
	ldr	x0, [x19, #2576]
	nop
	ldr	d0, #962412
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #152]
	adrp	x8, #2826240
	ldr	x0, [x8, #2592]
	adrp	x8, #2801664
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #136
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2801664
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #160
	stp	x1, x19, [sp, #8]
	mov	x0, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1761e4
	ldr	x8, [sp, #80]
	ldr	x26, [x8]
	add	x8, sp, #24
	add	x22, x8, #32
	nop
	ldr	d8, #960612
	adrp	x28, #2449408
	ldr	x28, [x28, #768]
	nop
	ldr	d9, #959772
	adr	x19, #13936
	nop
	adrp	x27, #2449408
	add	x27, x27, #2176
	adrp	x23, #2449408
	ldr	x23, [x23, #808]
L176140:
	mov	x21, #0
	adrp	x8, #2805760
	ldr	x24, [x8, #648]  // sel doubleValue
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L176154:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L17616c
	ldr	x0, [sp, #16]
	bl	imp_objc_enumerationMutation
L17616c:
	ldr	x8, [sp, #72]
	ldr	x0, [x8, x21, lsl #3]
	mov	x1, x24
	bl	imp_objc_msgSend
	fmul	d0, d0, d8
	fcvtzs	x1, d0
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x25, x0
	str	x28, [sp, #24]
	str	d9, [sp, #32]
	stp	x19, x27, [sp, #40]
	add	x1, sp, #128
	mov	x0, x22
	bl	imp_objc_copyWeak
	add	x2, sp, #24
	mov	x0, x25
	mov	x1, x23
	bl	imp_dispatch_after
	mov	x0, x22
	bl	imp_objc_destroyWeak
	add	x21, x21, #1
	cmp	x20, x21
	b.ne	L176154
	add	x2, sp, #64
	add	x3, sp, #160
	ldp	x1, x0, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L176140
L1761e4:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	add	x0, sp, #128
	bl	imp_objc_destroyWeak
	ldr	x0, [sp]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2449408
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L176238
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	add	sp, sp, #416
	ret
L176238:
	bl	imp___stack_chk_fail
	b	L176244
	b	L176244
L176244:
	mov	x19, x0
	add	x0, sp, #128
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 17625c   
sub_17625c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #5054464
	ldr	x8, [x8, #840]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_176288

// @function 176288   
sub_176288:
	stp	d15, d14, [sp, #-160]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	sub	sp, sp, #1408
	adrp	x8, #2449408
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-168]
	bl	imp_objc_retain
	bl	imp_objc_retain
	bl	imp_objc_retain
	adrp	x8, #2805760
	ldr	x19, [x8, #1600]  // sel parentViewController
	str	x0, [sp, #280]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L1763ec
	adrp	x8, #2801664
	ldr	x22, [x8, #2928]  // sel class
	nop
	ldr	x23, [x8, #2936]
	adrp	x28, #2826240
	ldr	x20, [sp, #280]
	mov	x21, x20
L176314:
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x28, #3008]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbnz	w0, L1763f8
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2826240
	ldr	x0, [x8, #3016]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w27, #0, L176408
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x21, x20
	cbnz	x0, L176314
	mov	x21, x20
	b	L176400
L1763ec:
	ldr	x21, [sp, #280]
	mov	x20, x21
	b	L176400
L1763f8:
	mov	x0, x25
	bl	imp_objc_release
L176400:
	mov	x0, x24
	bl	imp_objc_release
L176408:
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_autorelease
	mov	x0, x20
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #2801664
	ldr	x20, [x8, #3176]  // sel view
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2805760
	ldr	x21, [x8, #1280]  // sel window
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x22, L1785f0
	mov	x0, x28
	mov	w1, #0
	bl	sub_1786b0
	cbz	w0, L1785f0
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	adrp	x22, #5054464
	ldr	d0, [x22, #848]
	fsub	d0, d8, d0
	fmov	d9, #0.50000000
	fcmp	d0, d9
	b.pl	L1764b8
	adrp	x0, #5054464
	add	x0, x0, #856
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	bl	imp_objc_release
	cmp	x28, x19
	b.eq	L17814c
L1764b8:
	str	d8, [x22, #848]
	adrp	x0, #5054464
	add	x0, x0, #856
	mov	x1, x28
	bl	imp_objc_storeWeak
	adrp	x8, #2846720
	ldr	x22, [x8, #3472]
	adrp	x8, #2826240
	ldr	x0, [x8, #2576]
	adrp	x8, #2801664
	ldr	x19, [x8, #2728]  // sel numberWithBool:
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	mov	x1, x22
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #112]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1785e0
	adrp	x8, #2826240
	ldr	x0, [x8, #2640]
	adrp	x8, #2801664
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	adrp	x8, #2809856
	ldr	x1, [x8, #560]  // sel traitCollection
	ldr	x0, [sp, #272]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2809856
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	str	x0, [sp, #128]
	mov	x0, x20
	bl	imp_objc_release
	str	xzr, [sp, #832]
	str	xzr, [sp, #824]
	str	xzr, [sp, #816]
	mov	x8, #4607182418800017408
	str	x8, [sp, #808]
	adrp	x8, #2801664
	ldr	x1, [x8, #3096]  // sel accentBright
	ldr	x0, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2805760
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	add	x2, sp, #832
	add	x3, sp, #824
	add	x4, sp, #816
	add	x5, sp, #808
	bl	imp_objc_msgSend
	ldr	x8, [sp, #128]
	cmp	x8, #2
	cset	w21, eq
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1634304
	add	x8, x8, #3040
	ldr	d2, [x8, w21, uxtw #3]
	adrp	x8, #1634304
	add	x8, x8, #3056
	ldr	d3, [x8, w21, uxtw #3]
	adrp	x8, #2826240
	ldr	x0, [x8, #2696]
	ldr	d0, [sp, #832]
	fsub	d0, d0, d2
	fmul	d0, d3, d0
	fadd	d0, d2, d0
	ldr	d1, [sp, #824]
	fsub	d1, d1, d2
	fmul	d1, d3, d1
	fadd	d1, d2, d1
	ldr	d4, [sp, #816]
	fsub	d4, d4, d2
	fmul	d3, d3, d4
	fadd	d2, d2, d3
	adrp	x8, #2805760
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	nop
	ldr	d8, #959808
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	adrp	x8, #2826240
	ldr	x0, [x8, #2696]
	adrp	x8, #2805760
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x26, #958464
	ldr	x8, [sp, #128]
	cmp	x8, #2
	b.ne	L1766b4
	ldr	d0, [x26, #3152]
	nop
	ldr	d1, #960928
	bl	imp_objc_msgSend
	b	L1766c4
L1766b4:
	nop
	ldr	d0, #960816
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
L1766c4:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	str	x0, [sp, #416]
	bl	imp_objc_release
	adrp	x8, #2805760
	ldr	x1, [x8, #4032]  // sel design
	ldr	x0, [sp, #120]
	bl	imp_objc_msgSend
	str	x0, [sp, #432]
	adrp	x8, #2801664
	ldr	x1, [x8, #3008]  // sel bounds
	ldr	x0, [sp, #272]
	str	x1, [sp, #448]
	bl	imp_objc_msgSend
	str	d3, [sp, #80]
	ldr	x0, [sp, #272]
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	str	d2, [sp, #96]
	adrp	x0, #2641920  // str "AWEIMMessageListCollectionView"
	add	x0, x0, #736
	bl	imp_NSClassFromString
	str	x0, [sp, #296]
	adrp	x8, #2826240
	ldr	x0, [x8, #2784]
	adrp	x8, #2801664
	ldr	x21, [x8, #3920]  // sel array
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]
	adrp	x8, #2826240
	ldr	x0, [x8, #2784]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	adrp	x8, #2826240
	ldr	x0, [x8, #2784]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	adrp	x8, #2826240
	ldr	x0, [x8, #2784]
	mov	x1, x21
	bl	imp_objc_msgSend
	add	x20, sp, #560
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #440]
	movi	v0.16b, #0
	stp	q0, q0, [x20, #176]
	stp	q0, q0, [x20, #208]
	adrp	x8, #2805760
	ldr	x1, [x8, #1304]  // sel subviews
	ldr	x0, [sp, #272]
	str	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2801664
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #736
	add	x3, sp, #1256
	str	x1, [sp, #384]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x28, [sp, #64]
	cbz	x0, L1768c8
	ldr	x8, [sp, #752]
	ldr	x27, [x8]
L1767f8:
	mov	x28, #0
	adrp	x8, #2801664
	ldr	x22, [x8, #2768]  // sel arrayWithObjects:count:
	nop
	ldr	x23, [x8, #3936]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L176814:
	ldr	x8, [sp, #752]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L17682c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L17682c:
	ldr	x8, [sp, #744]
	ldr	x8, [x8, x28, lsl #3]
	str	x8, [sp, #1240]
	adrp	x8, #2826240
	ldr	x0, [x8, #2576]
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #1248]
	adrp	x8, #2826240
	ldr	x0, [x8, #2592]
	add	x2, sp, #1240
	mov	x1, x22
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #440]
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x25, x28
	b.ne	L176814
	add	x2, sp, #736
	add	x3, sp, #1256
	mov	x0, x21
	ldr	x1, [sp, #384]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1767f8
L1768c8:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2801664
	ldr	x1, [x8, #3520]  // sel count
	ldr	x0, [sp, #440]
	str	x1, [sp, #376]
	bl	imp_objc_msgSend
	adrp	x4, #2801664
	adrp	x14, #2805760
	adrp	x2, #2801664
	adrp	x12, #2801664
	adrp	x3, #2809856
	adrp	x1, #2801664
	adrp	x17, #2805760
	adrp	x10, #2805760
	adrp	x9, #2805760
	adrp	x16, #2805760
	adrp	x11, #958464
	adrp	x13, #958464
	adrp	x15, #2805760
	cbz	x0, L177388
	mov	x28, #0
	str	xzr, [sp, #200]
	str	wzr, [sp, #392]
	ldr	x8, [sp, #128]
	cmp	x8, #2
	cset	w8, ne
	str	w8, [sp, #248]
	ldr	x8, [x1, #3560]
	str	x8, [sp, #368]
	ldr	x8, [x17, #1032]
	str	x8, [sp, #360]
	ldr	x8, [x4, #3632]
	str	x8, [sp, #400]
	adrp	x8, #2805760
	ldr	x8, [x8, #856]  // sel boolValue
	str	x8, [sp, #352]
	adrp	x8, #2801664
	ldr	x8, [x8, #2936]  // sel isKindOfClass:
	str	x8, [sp, #336]
	ldr	x8, [x10, #1464]
	str	x8, [sp, #344]
	ldr	x8, [x9, #1472]
	str	x8, [sp, #288]
	adrp	x8, #2801664
	nop
	ldr	d0, #957656
	ldr	d1, [sp, #80]
	fmul	d13, d1, d0
	ldr	d0, [x26, #3152]
	fmul	d0, d1, d0
	str	d0, [sp, #176]
	fmov	d0, #0.25000000
	ldr	d2, [sp, #96]
	fmul	d0, d2, d0
	str	d0, [sp, #160]
	fmul	d0, d2, d9
	str	d0, [sp, #48]
	nop
	ldr	d0, #960164
	fmul	d0, d1, d0
	str	d0, [sp, #152]
	nop
	ldr	d0, #957532
	fmul	d0, d2, d0
	str	d0, [sp, #184]
	adrp	x9, #2822144
	adrp	x10, #2822144
	fmov	d0, #-20.00000000
	fadd	d15, d2, d0
	ldr	d0, [x11, #1672]
	fmul	d0, d2, d0
	str	d0, [sp, #232]
	adrp	x11, #2801664
	ldr	x14, [x14, #1544]
	ldr	x8, [x8, #2928]
	stp	x14, x8, [sp, #304]
	ldr	x14, [x12, #3280]
	adrp	x8, #2801664
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x14, [sp, #216]
	ldr	x8, [x15, #1408]
	str	x8, [sp, #328]
	ldr	x8, [x9]
	str	x8, [sp, #40]
	ldr	x8, [x10, #8]
	str	x8, [sp, #56]
	ldr	x8, [x16, #616]
	str	x8, [sp, #256]
	adrp	x8, #1634304
	ldr	d10, [x8, #3032]
	ldr	x8, [x11, #2784]
	str	x8, [sp, #168]
	ldr	d14, [x13, #1856]
	ldr	x9, [x2, #2984]
	ldr	x8, [x3, #1752]
	stp	x8, x9, [sp, #136]
	ldr	x26, [sp, #272]
	ldr	x27, [sp, #208]
L176a54:
	ldr	x0, [sp, #440]
	ldr	x1, [sp, #368]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #408]
	ldr	x0, [sp, #440]
	ldr	x1, [sp, #360]
	mov	x2, #0
	bl	imp_objc_msgSend
	ldp	x1, x0, [sp, #400]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #424]
	ldp	x1, x0, [sp, #400]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #352]
	bl	imp_objc_msgSend
	mov	x24, x0
	ldr	x8, [sp, #296]
	cmp	x8, #0
	cset	w8, eq
	orr	w8, w8, w0
	tbnz	w8, #0, L176ae0
	ldr	x0, [sp, #424]
	ldr	x1, [sp, #336]
	ldr	x2, [sp, #296]
	bl	imp_objc_msgSend
	mov	x24, x0
L176ae0:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #424]
	ldr	x1, [sp, #344]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L177240
	ldr	x0, [sp, #424]
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	fcmp	d0, d14
	b.mi	L177240
	ldr	x0, [sp, #424]
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #424]
	ldr	x1, [sp, #304]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v8.16b, v1.16b
	mov	v12.16b, v2.16b
	mov	v11.16b, v3.16b
	ldr	x0, [sp, #424]
	ldr	x1, [sp, #312]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]
	tbz	w24, #0, L176c10
L176b58:
	ldr	x0, [sp, #320]
	ldr	x1, [sp, #256]
	adrp	x2, #2641920  // str "Bubble"
	add	x2, x2, #768
	bl	imp_objc_msgSend
	cbz	w0, L17710c
	ldr	x0, [sp, #320]
	ldr	x1, [sp, #256]
	adrp	x2, #2621440  // str "Background"
	add	x2, x2, #832
	bl	imp_objc_msgSend
	tbnz	w0, #0, L17710c
	ldr	x0, [sp, #320]
	ldr	x1, [sp, #256]
	adrp	x2, #2641920  // str "Wallpaper"
	add	x2, x2, #800
	bl	imp_objc_msgSend
	fcmp	d11, d13
	b.pl	L17710c
	ldr	d0, [sp, #232]
	fcmp	d12, d0
	b.pl	L17710c
	fmov	d0, #24.00000000
	fcmp	d11, d0
	b.le	L17710c
	mov	x8, #4630826316843712512
	fmov	d0, x8
	fcmp	d12, d0
	b.le	L17710c
	eor	w8, w0, #0x1
	cbz	w8, L17710c
	adrp	x8, #2826240
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #168]
	adrp	x2, #2543616  // str "stickers.round"
	add	x2, x2, #2656
	bl	imp_objc_msgSend
	cbz	w0, L1770a8
	mov	x0, x21
	bl	imp_objc_release
	b	L1770c4
L176c10:
	adrp	x8, #2826240
	ldr	x0, [x8, #3080]
	ldr	x1, [sp, #312]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #424]
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L176c58
	adrp	x8, #2826240
	ldr	x0, [x8, #3088]
	ldr	x1, [sp, #312]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #424]
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	cbz	w0, L176de4
L176c58:
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinY
	fcmp	d0, d13
	b.le	L176de4
	ldr	x0, [sp, #424]
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2805760
	ldr	x21, [x8, #1408]  // sel superview
	mov	w25, #3
L176c8c:
	mov	x0, x22
	ldr	x1, [sp, #328]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L176d84
	mov	x23, x0
	mov	x0, x22
	ldr	x1, [sp, #328]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cmp	x20, x26
	b.eq	L176d84
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #304]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	fcmp	d8, d15
	b.pl	L176d84
	mov	x8, #4634204016564240384
	fmov	d0, x8
	fcmp	d9, d0
	b.hi	L176d84
	fcmp	d8, d10
	b.le	L176d84
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x20
	subs	w25, w25, #1
	b.ne	L176c8c
	mov	x22, x20
L176d84:
	mov	x0, x22
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	fmov	d0, #0.50000000
	fmul	d0, d3, d0
	fmov	d1, #26.00000000
	fminnm	d8, d0, d1
	ldr	x8, [sp, #432]
	cmp	x8, #1
	b.ne	L177048
	adrp	x8, #2826240
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	sub_17889c
	mov	x0, x20
	bl	imp_objc_release
	b	L177058
L176de4:
	adrp	x8, #2826240
	ldr	x0, [x8, #2848]
	ldr	x1, [sp, #312]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #424]
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	cbz	w0, L176ea4
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMaxY
	mov	x8, #4633078116657397760
	fmov	d1, x8
	fcmp	d11, d1
	b.hi	L176ea4
	fmov	d1, #24.00000000
	fcmp	d11, d1
	b.lt	L176ea4
	mov	x8, #4633078116657397760
	fmov	d1, x8
	fcmp	d12, d1
	b.hi	L176ea4
	fmov	d1, #24.00000000
	fcmp	d12, d1
	b.lt	L176ea4
	ldr	d1, [sp, #176]
	fcmp	d0, d1
	b.pl	L176ea4
	ldr	x0, [sp, #424]
	bl	sub_178e74
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidX
	ldr	d1, [sp, #160]
	fcmp	d0, d1
	b.pl	L177278
	ldr	x0, [sp, #424]
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	str	x20, [sp, #200]
	b	L177238
L176ea4:
	adrp	x8, #2826240
	ldr	x0, [x8, #2848]
	ldr	x1, [sp, #312]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #424]
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	cbz	w0, L176f34
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinY
	mov	x8, #4632515166703976448
	fmov	d1, x8
	fcmp	d11, d1
	b.hi	L176f34
	fmov	d1, #30.00000000
	fcmp	d11, d1
	b.lt	L176f34
	mov	x8, #4632515166703976448
	fmov	d1, x8
	fcmp	d12, d1
	b.hi	L176f34
	fmov	d1, #30.00000000
	fcmp	d12, d1
	b.lt	L176f34
	ldr	d1, [sp, #152]
	fcmp	d0, d1
	b.le	L176f34
	ldr	x0, [sp, #88]
	ldr	x1, [sp, #216]
	ldr	x2, [sp, #424]
	bl	imp_objc_msgSend
	b	L177238
L176f34:
	adrp	x8, #2826240
	ldr	x0, [x8, #3072]
	ldr	x1, [sp, #312]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #424]
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	cbz	w0, L176b58
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinY
	ldr	d1, [sp, #184]
	fcmp	d12, d1
	b.pl	L176b58
	mov	x8, #4633641066610819072
	fmov	d1, x8
	fcmp	d12, d1
	b.lt	L176b58
	mov	x8, #4631952216750555136
	fmov	d1, x8
	fcmp	d11, d1
	b.hi	L176b58
	fmov	d1, #28.00000000
	fcmp	d11, d1
	b.lt	L176b58
	fcmp	d0, d13
	b.le	L176b58
	ldr	x0, [sp, #424]
	ldr	x1, [sp, #328]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2826240
	ldr	x0, [x8, #2688]
	ldr	x1, [sp, #312]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	cbz	w0, L1772ac
	mov	x0, x21
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2822144
	ldr	x0, [x8, #2680]
	ldr	x1, [sp, #312]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	cbz	w0, L1772f8
	mov	x0, x21
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x25, x0
	bl	imp_objc_release
	b	L1772fc
L177048:
	mov	x0, x22
	ldr	x1, [sp, #416]
	mov	v0.16b, v8.16b
	bl	sub_17889c
L177058:
	mov	x0, x22
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	ldr	x8, [sp, #432]
	cmp	x8, #1
	cset	w1, eq
	mov	x0, x22
	mov	x2, #0
	mov	v4.16b, v8.16b
	ldr	w3, [sp, #248]
	bl	sub_178bd8
	mov	x0, x22
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x28, x20
	b	L177238
L1770a8:
	ldr	x0, [sp, #424]
	mov	w1, #4
	bl	sub_1791a4
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w20, #0, L17710c
L1770c4:
	fmov	d0, #0.50000000
	fmul	d0, d11, d0
	fmov	d1, #22.00000000
	fmin	d0, d0, d1
	ldr	x0, [sp, #424]
	mov	x1, #0
	bl	sub_17889c
	ldr	x0, [sp, #424]
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #136]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L17710c:
	add	x8, sp, #560
	movi	v0.16b, #0
	stp	q0, q0, [x8, #144]
	stp	q0, q0, [x8, #112]
	ldr	x0, [sp, #424]
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #672
	add	x3, sp, #1112
	ldr	x1, [sp, #384]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x28, [sp, #264]
	cbz	x0, L177228
	ldr	x8, [sp, #688]
	ldr	x27, [x8]
L177158:
	mov	x28, #0
	adrp	x8, #2797568
	ldr	x22, [x8, #2768]  // sel arrayWithObjects:count:
	nop
	ldr	x25, [x8, #3936]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L177174:
	ldr	x8, [sp, #688]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L17718c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L17718c:
	ldr	x8, [sp, #680]
	ldr	x8, [x8, x28, lsl #3]
	str	x8, [sp, #1096]
	adrp	x8, #2822144
	ldr	x0, [x8, #2576]
	mov	x1, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #1104]
	adrp	x8, #2822144
	ldr	x0, [x8, #2592]
	add	x2, sp, #1096
	mov	x1, x22
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #440]
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x26, x28
	b.ne	L177174
	add	x2, sp, #672
	add	x3, sp, #1112
	mov	x0, x21
	ldr	x1, [sp, #384]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L177158
L177228:
	mov	x0, x21
	bl	imp_objc_release
	ldp	x28, x26, [sp, #264]
	ldr	x27, [sp, #208]
L177238:
	ldr	x0, [sp, #320]
	bl	imp_objc_release
L177240:
	ldr	x0, [sp, #424]
	bl	imp_objc_release
	ldr	x0, [sp, #408]
	bl	imp_objc_release
	ldr	x0, [sp, #440]
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	ldr	w8, [sp, #392]
	cmp	w8, #898
	b.hi	L177398
	add	w8, w8, #1
	str	w8, [sp, #392]
	cbnz	x0, L176a54
	b	L177398
L177278:
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidX
	ldr	d1, [sp, #48]
	fcmp	d0, d1
	b.le	L1772b4
	mov	x0, x27
	ldr	x1, [sp, #216]
	ldr	x2, [sp, #424]
	bl	imp_objc_msgSend
	b	L177238
L1772ac:
	mov	x25, #0
	b	L177304
L1772b4:
	ldr	x8, [sp, #432]
	cmp	x8, #1
	b.ne	L177350
	adrp	x8, #2822144
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #424]
	mov	x1, x20
	fmov	d0, #14.00000000
	bl	sub_17889c
	mov	x0, x20
	bl	imp_objc_release
	b	L17735c
L1772f8:
	mov	x25, #0
L1772fc:
	mov	x0, x22
	bl	imp_objc_release
L177304:
	mov	x0, x25
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L17733c
	ldr	x0, [sp, #72]
	ldr	x1, [sp, #216]
	ldr	x2, [sp, #424]
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L177238
L17733c:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L176b58
L177350:
	ldp	x1, x0, [sp, #416]
	fmov	d0, #14.00000000
	bl	sub_17889c
L17735c:
	ldr	x0, [sp, #424]
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	ldp	x0, x8, [sp, #424]
	cmp	x8, #1
	cset	w1, eq
	mov	x2, #0
	fmov	d4, #14.00000000
	ldr	w3, [sp, #248]
	bl	sub_178bd8
	b	L177238
L177388:
	str	xzr, [sp, #200]
	mov	x28, #0
	ldr	x26, [sp, #272]
	ldr	x27, [sp, #208]
L177398:
	str	x28, [sp, #264]
	adrp	x8, #2445312
	ldr	x8, [x8, #760]
	str	x8, [sp, #632]
	nop
	ldr	d0, #955204
	str	d0, [sp, #640]
	adr	x8, #8108
	nop
	adrp	x9, #2527232
	add	x9, x9, #1360
	str	x8, [sp, #648]
	str	x9, [sp, #656]
	mov	x0, x26
	bl	imp_objc_retain
	str	x0, [sp, #368]
	str	x0, [sp, #664]
	adrp	x8, #2801664
	ldr	x1, [x8, #560]  // sel sortUsingComparator:
	add	x2, sp, #632
	mov	x0, x27
	bl	imp_objc_msgSend
	ldr	x0, [sp, #208]
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	ldr	x27, [sp, #104]
	ldr	x28, [sp, #208]
	cbz	x0, L177b3c
	mov	x23, #0
	adrp	x8, #2797568
	ldr	x8, [x8, #3632]  // sel objectAtIndexedSubscript:
	str	x8, [sp, #408]
	ldr	x8, [sp, #128]
	cmp	x8, #2
	cset	w8, ne
	str	w8, [sp, #216]
	adrp	x8, #2801664
	ldr	x8, [x8, #1544]  // sel convertRect:toView:
	str	x8, [sp, #344]
	adrp	x8, #2445312
	ldr	x8, [x8, #160]
	ldr	d1, [x8]
	ldr	d0, [x8, #8]
	stp	d0, d1, [sp, #328]
	ldr	d1, [x8, #16]
	ldr	d0, [x8, #24]
	stp	d0, d1, [sp, #312]
	adrp	x8, #2445312
	ldr	x8, [x8, #168]
	ldr	d1, [x8]
	ldr	d0, [x8, #8]
	stp	d0, d1, [sp, #248]
	ldr	d1, [x8, #16]
	ldr	d0, [x8, #24]
	stp	d0, d1, [sp, #232]
	adrp	x8, #2797568
	ldr	x8, [x8, #2984]  // sel layer
	str	x8, [sp, #304]
	adrp	x8, #2801664
	ldr	x8, [x8, #4040]  // sel mask
	str	x8, [sp, #288]
	adrp	x8, #2801664
	ldr	x9, [x8, #216]  // sel begin
	nop
	ldr	x8, [x8, #224]
	stp	x8, x9, [sp, #168]
	adrp	x8, #2797568
	ldr	x9, [x8, #3120]  // sel setFrame:
	adrp	x8, #2801664
	ldr	x8, [x8, #4048]  // sel CGPath
	stp	x8, x9, [sp, #152]
	adrp	x8, #2801664
	adrp	x9, #2801664
	adrp	x10, #2801664
	ldr	x11, [x8, #4056]
	ldr	x8, [x9, #4064]
	str	x8, [sp, #184]
	ldr	x8, [x10, #248]
	stp	x8, x11, [sp, #136]
	adrp	x8, #2797568
	ldr	x8, [x8, #3280]  // sel clearColor
	str	x8, [sp, #224]
L1774e0:
	mov	x0, x28
	ldr	x1, [sp, #408]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #344]
	ldr	x2, [sp, #368]
	bl	imp_objc_msgSend
	stp	d1, d0, [sp, #392]
	stp	d3, d2, [sp, #352]
	ldp	d0, d15, [sp, #312]
	str	d0, [sp, #424]
	ldp	d12, d13, [sp, #328]
	cbz	x23, L1775a0
	sub	x22, x23, #1
	mov	x0, x28
	ldr	x1, [sp, #408]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x28
	ldr	x1, [sp, #408]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #344]
	ldr	x2, [sp, #368]
	bl	imp_objc_msgSend
	str	d3, [sp, #424]
	mov	v13.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	v15.16b, v2.16b
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1775a0:
	mov	x0, x28
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	add	x23, x23, #1
	ldp	d8, d9, [sp, #312]
	ldp	d10, d11, [sp, #328]
	cmp	x23, x0
	b.hs	L177630
	mov	x0, x28
	ldr	x1, [sp, #408]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x28
	ldr	x1, [sp, #408]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #344]
	ldr	x2, [sp, #368]
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v8.16b, v3.16b
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L177630:
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v15.16b
	ldr	d3, [sp, #424]
	bl	imp_CGRectIsNull
	tbnz	w0, #0, L17767c
	ldp	d1, d0, [sp, #392]
	ldp	d3, d2, [sp, #352]
	bl	imp_CGRectGetMinX
	mov	v14.16b, v0.16b
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v15.16b
	ldr	d3, [sp, #424]
	bl	imp_CGRectGetMaxX
	fsub	d0, d14, d0
	fmov	d1, #12.00000000
	fcmp	d0, d1
	b.ls	L177684
L17767c:
	mov	w20, #0
	b	L1776b8
L177684:
	ldp	d1, d0, [sp, #392]
	ldp	d3, d2, [sp, #352]
	bl	imp_CGRectGetMidY
	mov	v14.16b, v0.16b
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v15.16b
	ldr	d3, [sp, #424]
	bl	imp_CGRectGetMidY
	fabd	d0, d14, d0
	fmov	d1, #6.00000000
	fcmp	d0, d1
	cset	w20, mi
L1776b8:
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectIsNull
	tbnz	w0, #0, L177704
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMinX
	mov	v12.16b, v0.16b
	ldp	d1, d0, [sp, #392]
	ldp	d3, d2, [sp, #352]
	bl	imp_CGRectGetMaxX
	fsub	d0, d12, d0
	fmov	d1, #12.00000000
	fcmp	d0, d1
	b.ls	L17770c
L177704:
	mov	w21, #0
	b	L177740
L17770c:
	ldp	d1, d0, [sp, #392]
	ldp	d3, d2, [sp, #352]
	bl	imp_CGRectGetMidY
	mov	v12.16b, v0.16b
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMidY
	fabd	d0, d12, d0
	fmov	d1, #6.00000000
	fcmp	d0, d1
	cset	w21, mi
L177740:
	mov	x0, x19
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x19
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	mov	x8, #-4592827194987773952
	fmov	d4, x8
	fadd	d4, d8, d4
	fmov	d5, #0.50000000
	fmul	d4, d4, d5
	fmov	d5, xzr
	fmaxnm	d5, d4, d5
	fmov	d4, #2.50000000
	fmin	d4, d5, d4
	bl	imp_CGRectInset
	mov	v9.16b, v0.16b
	mov	v8.16b, v1.16b
	mov	v15.16b, v2.16b
	mov	v14.16b, v3.16b
	fcmp	d2, d3
	fcsel	d0, d2, d3, mi
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	cmp	w20, #0
	fmov	d1, #5.00000000
	fcsel	d10, d1, d0, ne
	cmp	w21, #0
	fcsel	d11, d1, d0, ne
	ldr	x8, [sp, #432]
	cmp	x8, #1
	b.ne	L1778e0
	adrp	x8, #2822144
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, xzr
	mov	x0, x19
	mov	x1, x20
	bl	sub_17889c
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2842624
	ldr	x1, [x8, #3480]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L177884
	mov	x0, x19
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cmp	x20, x22
	b.ne	L177884
	mov	x0, x19
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #184]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L177884:
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v15.16b
	mov	v3.16b, v14.16b
	mov	v4.16b, v10.16b
	mov	v5.16b, v11.16b
	mov	v6.16b, v11.16b
	mov	v7.16b, v10.16b
	bl	sub_179428
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	fmov	d4, xzr
	mov	x0, x19
	mov	w1, #1
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v15.16b
	mov	v3.16b, v14.16b
	mov	x2, x26
	ldr	w3, [sp, #216]
	bl	sub_178bd8
	b	L177b10
L1778e0:
	fmov	d4, xzr
	mov	x0, x19
	mov	w1, #0
	ldp	d1, d0, [sp, #248]
	ldp	d3, d2, [sp, #232]
	mov	x2, #0
	mov	w3, #0
	bl	sub_178bd8
	fmov	d0, xzr
	mov	x0, x19
	mov	x1, x27
	bl	sub_17889c
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2842624
	ldr	x1, [x8, #3480]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L1779bc
	mov	x0, x22
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cmp	x20, x26
	b.ne	L177b10
	cbnz	x26, L177a04
	b	L1779d0
L1779bc:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbnz	x26, L177a04
L1779d0:
	adrp	x8, #2822144
	ldr	x0, [x8, #3376]
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2842624
	ldr	x1, [x8, #3480]
	mov	x0, x22
	mov	x2, x26
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L177a04:
	adrp	x8, #2822144
	ldr	x0, [x8, #2856]
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	adrp	x8, #2822144
	ldr	x0, [x8, #2856]
	ldr	x1, [sp, #168]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	mov	x0, x26
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v15.16b
	mov	v3.16b, v14.16b
	mov	v4.16b, v10.16b
	mov	v5.16b, v11.16b
	mov	v6.16b, v11.16b
	mov	v7.16b, v10.16b
	bl	sub_179428
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cmp	x20, x26
	b.eq	L177b00
	mov	x0, x22
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #184]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L177b00:
	adrp	x8, #2822144
	ldr	x0, [x8, #2856]
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
L177b10:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.lo	L1774e0
L177b3c:
	ldr	x8, [sp, #200]
	fmov	d13, #0.50000000
	cbz	x8, L177c28
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	fcmp	d8, d3
	fcsel	d8, d8, d3, mi
	adrp	x20, #2842624
	ldr	x1, [x20, #3488]
	ldr	x0, [sp, #200]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L177bb0
	adrp	x8, #2805760
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x1, [x20, #3488]
	ldr	x0, [sp, #200]
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L177bb0:
	adrp	x8, #2822144
	ldr	x0, [x8, #2696]
	adrp	x8, #2797568
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmul	d8, d8, d13
	ldr	x0, [sp, #200]
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	sub_17889c
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	ldr	x8, [sp, #128]
	cmp	x8, #2
	cset	w3, ne
	ldr	x0, [sp, #200]
	mov	w1, #0
	mov	x2, #0
	mov	v4.16b, v8.16b
	bl	sub_178bd8
	ldr	x0, [sp, #200]
	bl	sub_178e74
	mov	x0, x19
	bl	imp_objc_release
L177c28:
	movi	v0.16b, #0
	add	x8, sp, #560
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [sp, #560]
	ldr	x0, [sp, #88]
	bl	imp_objc_retain
	add	x2, sp, #560
	add	x3, sp, #968
	str	x0, [sp, #408]
	ldr	x1, [sp, #384]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x28, [sp, #264]
	cbz	x0, L177da0
	ldr	x8, [sp, #128]
	cmp	x8, #2
	cset	w19, ne
	ldr	x8, [sp, #576]
	ldr	x24, [x8]
	adrp	x25, #2801664
L177c78:
	mov	x26, #0
	ldr	x21, [x25, #1552]
	adrp	x8, #2797568
	ldr	x22, [x8, #3280]  // sel clearColor
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L177c90:
	ldr	x8, [sp, #576]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L177ca8
	ldr	x0, [sp, #408]
	bl	imp_objc_enumerationMutation
L177ca8:
	ldr	x8, [sp, #568]
	ldr	x23, [x8, x26, lsl #3]
	cbz	x28, L177cc8
	mov	x0, x23
	mov	x1, x21
	mov	x2, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, L177d78
L177cc8:
	mov	x0, x23
	bl	sub_178e74
	mov	x0, x23
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x23
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	fcmp	d8, d3
	fcsel	d0, d8, d3, mi
	fmul	d8, d0, d13
	ldr	x8, [sp, #432]
	cmp	x8, #1
	b.ne	L177d3c
	adrp	x8, #2822144
	ldr	x0, [x8, #2696]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	sub_17889c
	mov	x0, x20
	bl	imp_objc_release
	b	L177d4c
L177d3c:
	mov	x0, x23
	ldr	x1, [sp, #416]
	mov	v0.16b, v8.16b
	bl	sub_17889c
L177d4c:
	mov	x0, x23
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	ldr	x8, [sp, #432]
	cmp	x8, #1
	cset	w1, eq
	mov	x0, x23
	mov	x2, #0
	mov	v4.16b, v8.16b
	mov	x3, x19
	bl	sub_178bd8
L177d78:
	add	x26, x26, #1
	cmp	x27, x26
	b.ne	L177c90
	add	x2, sp, #560
	add	x3, sp, #968
	ldr	x0, [sp, #408]
	ldr	x1, [sp, #384]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L177c78
L177da0:
	ldr	x0, [sp, #408]
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #528]
	stp	q0, q0, [sp, #496]
	ldr	x0, [sp, #72]
	bl	imp_objc_retain
	add	x2, sp, #496
	add	x3, sp, #840
	str	x0, [sp, #400]
	ldr	x1, [sp, #384]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L177f7c
	fmov	d12, #14.00000000
	ldr	x8, [sp, #128]
	cmp	x8, #2
	cset	w22, ne
	ldr	x8, [sp, #512]
	ldr	x8, [x8]
	str	x8, [sp, #424]
L177df4:
	mov	x28, #0
	adrp	x8, #2797568
	ldr	x26, [x8, #2968]  // sel contentView
	nop
	ldr	x8, [x8, #3280]
	str	x8, [sp, #392]
	adrp	x8, #2797568
	ldr	x21, [x8, #2984]  // sel layer
	adrp	x8, #2805760
	ldr	x23, [x8, #1752]  // sel setMasksToBounds:
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L177e24:
	ldr	x8, [sp, #512]
	ldr	x8, [x8]
	ldr	x9, [sp, #424]
	cmp	x8, x9
	b.eq	L177e40
	ldr	x0, [sp, #400]
	bl	imp_objc_enumerationMutation
L177e40:
	ldr	x8, [sp, #504]
	ldr	x0, [x8, x28, lsl #3]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [sp, #432]
	cmp	x8, #1
	b.ne	L177e90
	adrp	x8, #2822144
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #392]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w27, #1
	mov	x24, x0
	b	L177e98
L177e90:
	mov	w27, #0
	ldr	x24, [sp, #416]
L177e98:
	mov	x0, x19
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	fmul	d0, d3, d13
	fmin	d0, d0, d12
	mov	x0, x19
	mov	x1, x24
	bl	sub_17889c
	cbz	w27, L177ec4
	mov	x0, x20
	bl	imp_objc_release
L177ec4:
	mov	x0, x19
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x19
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	ldr	x8, [sp, #432]
	cmp	x8, #1
	cset	w1, eq
	fmul	d0, d3, d13
	fmin	d4, d0, d12
	mov	x0, x19
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	mov	x2, #0
	mov	x3, x22
	bl	sub_178bd8
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x25, x28
	b.ne	L177e24
	add	x2, sp, #496
	add	x3, sp, #840
	ldr	x0, [sp, #400]
	ldr	x1, [sp, #384]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L177df4
L177f7c:
	ldr	x0, [sp, #400]
	bl	imp_objc_release
	adrp	x8, #2822144
	ldr	x0, [x8, #2784]
	adrp	x8, #2801664
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	ldr	x2, [sp, #368]
	bl	imp_objc_msgSend
	ldr	x28, [sp, #64]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	cbz	x0, L178208
	mov	w27, #0
	adrp	x8, #2797568
	ldr	x22, [x8, #3560]  // sel firstObject
	adrp	x8, #2801664
	ldr	x24, [x8, #1032]  // sel removeObjectAtIndex:
	nop
	ldr	x26, [x8, #1464]
	nop
	ldr	x9, [x8, #1472]
	adrp	x8, #2797568
	ldr	x8, [x8, #2928]  // sel class
	str	x8, [sp, #392]
	adrp	x8, #2801664
	ldr	x8, [x8, #616]  // sel containsString:
	stp	x8, x9, [sp, #424]
	nop
	ldr	d0, #951952
	ldr	d1, [sp, #96]
	fmul	d8, d1, d0
	adrp	x8, #2793472
	ldr	x8, [x8, #2936]  // sel isKindOfClass:
	str	x8, [sp, #360]
	adrp	x8, #2797568
	ldr	x8, [x8, #1504]  // sel addObjectsFromArray:
	str	x8, [sp, #384]
	nop
	ldr	d9, #952096
L178024:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x24
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L178120
	mov	x0, x21
	ldr	x1, [sp, #432]
	bl	imp_objc_msgSend
	fcmp	d0, d9
	b.mi	L178120
	mov	x0, x21
	ldr	x1, [sp, #392]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #424]
	adrp	x2, #2633728  // str "Wallpaper"
	add	x2, x2, #800
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1780b8
	mov	x0, x19
	ldr	x1, [sp, #424]
	adrp	x2, #2633728  // str "ChatBackground"
	add	x2, x2, #832
	bl	imp_objc_msgSend
	cbz	w0, L1780cc
L1780b8:
	mov	x0, x21
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	fcmp	d2, d8
	b.ge	L178210
L1780cc:
	ldr	x8, [sp, #296]
	cbz	x8, L1780e8
	mov	x0, x21
	ldr	x1, [sp, #360]
	ldr	x2, [sp, #296]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L178118
L1780e8:
	mov	x0, x21
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	ldr	x1, [sp, #384]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L178118:
	mov	x0, x19
	bl	imp_objc_release
L178120:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	mov	w25, #0
	cmp	w27, #398
	b.hi	L178224
	add	w27, w27, #1
	cbnz	x0, L178024
	b	L178224
L17814c:
	adrp	x8, #5046272
	ldrb	w9, [x8, #864]
	tbnz	w9, #0, L1785f0
	mov	w9, #1
	strb	w9, [x8, #864]
	add	x0, sp, #1256
	mov	x1, x28
	bl	imp_objc_initWeak
	ldr	d0, [x22, #848]
	fsub	d0, d0, d8
	fadd	d0, d0, d9
	adrp	x8, #1245184
	ldr	d1, [x8, #1840]
	fadd	d0, d0, d1
	nop
	ldr	d1, #952304
	fmul	d0, d0, d1
	fcvtzs	x1, d0
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x19, x0
	adrp	x8, #2441216
	ldr	x8, [x8, #768]
	str	x8, [sp, #456]
	nop
	ldr	d0, #951440
	str	d0, [sp, #464]
	adr	x8, #1676
	nop
	adrp	x9, #2441216
	add	x9, x9, #2176
	stp	x8, x9, [sp, #472]
	add	x8, sp, #456
	add	x20, x8, #32
	add	x1, sp, #1256
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x1, #2441216
	ldr	x1, [x1, #808]
	add	x2, sp, #456
	mov	x0, x19
	bl	imp_dispatch_after
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #1256
	bl	imp_objc_destroyWeak
	b	L1785f0
L178208:
	mov	w25, #0
	b	L178224
L178210:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	w25, #1
L178224:
	adrp	x8, #2797568
	ldr	x22, [x8, #1408]  // sel superview
	ldr	x0, [sp, #264]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L1784b4
	ldr	x8, [sp, #368]
	cmp	x24, x8
	b.eq	L1784b4
	adrp	x8, #2797568
	ldr	x27, [x8, #1544]  // sel convertRect:toView:
	nop
	ldr	d0, #951528
	ldr	d1, [sp, #96]
	fmul	d9, d1, d0
	nop
	ldr	d0, #951264
	ldr	d1, [sp, #80]
	fmul	d10, d1, d0
	adrp	x8, #2797568
	ldr	x9, [x8, #3832]  // sel null
	adrp	x8, #2793472
	ldr	x10, [x8, #2976]  // sel setBackgroundColor:
	adrp	x8, #2797568
	ldr	x8, [x8, #1536]  // sel backgroundColor
	stp	x10, x8, [sp, #424]
	adrp	x8, #2793472
	ldr	x8, [x8, #3136]  // sel CGColor
	stp	x8, x9, [sp, #384]
	adrp	x8, #2793472
	ldr	x8, [x8, #3280]  // sel clearColor
	str	x8, [sp, #360]
	nop
	ldr	d11, #951436
L1782b8:
	mov	x0, x24
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x27
	ldr	x2, [sp, #368]
	bl	imp_objc_msgSend
	fcmp	d2, d9
	b.mi	L17847c
	bl	imp_CGRectGetMinY
	fcmp	d0, d10
	b.mi	L17847c
	adrp	x8, #2838528
	ldr	x1, [x8, #3496]
	mov	x0, x24
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	w25, L178348
	cbnz	x26, L1783e0
	adrp	x8, #2838528
	ldr	x21, [x8, #3496]
	mov	x0, x24
	ldr	x1, [sp, #432]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1783a0
	mov	x0, x24
	mov	x1, x21
	mov	x2, x19
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L1783d8
L178348:
	cbz	x26, L178474
	adrp	x8, #2818048
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #392]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cmp	x26, x0
	csel	x2, xzr, x26, eq
	mov	x0, x24
	ldr	x1, [sp, #424]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2838528
	ldr	x1, [x8, #3496]
	mov	x0, x24
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L178474
L1783a0:
	adrp	x8, #2818048
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #392]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	mov	x1, x21
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
L1783d8:
	mov	x0, x19
	bl	imp_objc_release
L1783e0:
	mov	x0, x24
	ldr	x1, [sp, #432]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L17846c
	mov	x0, x24
	ldr	x1, [sp, #432]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	ldr	x1, [sp, #384]
	bl	imp_objc_msgSend
	bl	imp_CGColorGetAlpha
	mov	v8.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	fcmp	d8, d11
	b.le	L178474
	adrp	x8, #2818048
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #360]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	ldr	x1, [sp, #424]
	mov	x2, x19
	bl	imp_objc_msgSend
L17846c:
	mov	x0, x19
	bl	imp_objc_release
L178474:
	mov	x0, x26
	bl	imp_objc_release
L17847c:
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x19, L1784b0
	mov	x24, x19
	ldr	x8, [sp, #368]
	cmp	x19, x8
	b.ne	L1782b8
L1784b0:
	mov	x24, x19
L1784b4:
	mov	x0, x24
	bl	imp_objc_release
	tbz	w25, #0, L1784f4
	adrp	x8, #5046272
	ldr	w9, [x8, #880]
	add	w10, w9, #1
	str	w10, [x8, #880]
	cmp	w9, #1
	b.gt	L1784f4
	adrp	x8, #2818048
	ldr	x0, [x8, #2560]
	adrp	x8, #2793472
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2633728  // str "chat look: wallpaper chat, strip under the input kept clear"
	add	x2, x2, #864
	bl	imp_objc_msgSend
L1784f4:
	mov	x0, x20
	bl	imp_objc_release
	bl	imp_CACurrentMediaTime
	adrp	x8, #5046272
	ldr	d1, [x8, #888]
	fsub	d1, d0, d1
	mov	x9, #4633641066610819072
	fmov	d2, x9
	fcmp	d1, d2
	b.le	L178590
	str	d0, [x8, #888]
	adrp	x8, #2818048
	ldr	x19, [x8, #2560]
	adrp	x8, #2600960  // str "yes"
	add	x8, x8, #1184
	adrp	x9, #2621440  // str "no"
	add	x9, x9, #1792
	ldr	x10, [sp, #264]
	cmp	x10, #0
	csel	x22, x9, x8, eq
	ldr	x0, [sp, #208]
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [sp, #408]
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	mov	x21, x0
	ldr	x0, [sp, #400]
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	adrp	x8, #2793472
	ldr	x1, [x8, #2712]  // sel log:
	stp	x21, x0, [sp, #16]
	stp	x22, x20, [sp]
	adrp	x2, #2633728  // str "chat look: input %@, header right %lu, round %lu, chips %lu"
	add	x2, x2, #896
	mov	x0, x19
	bl	imp_objc_msgSend
L178590:
	ldr	x0, [sp, #664]
	bl	imp_objc_release
	ldr	x0, [sp, #440]
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	ldr	x0, [sp, #400]
	bl	imp_objc_release
	ldr	x0, [sp, #408]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x0, [sp, #416]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
L1785e0:
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
L1785f0:
	mov	x0, x28
	bl	imp_objc_release
L1785f8:
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	ldur	x8, [x29, #-168]
	adrp	x9, #2441216
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L178648
	add	sp, sp, #1408
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #160
	ret
L178648:
	bl	imp___stack_chk_fail
	b	L178688
	b	L178688
	b	L178688
	b	L178688
	b	L178688
	b	L178688
	b	L178688
	b	L178688
	b	L178688
	b	L178688
	b	L178688
	b	L178688
	b	L178688
	b	L178688
	b	L178688
L178688:
	cmp	w1, #1
	b.ne	L1786a8
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L1785f8
L1786a8:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1786b0   
sub_1786b0:
	sub	sp, sp, #288
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x20, x1
	adrp	x8, #2441216
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x21, #5046272
	ldr	x2, [x21, #872]
	cbnz	x2, L178708
	adrp	x0, #2633728  // str "AWEIMMessageListViewController"
	add	x0, x0, #704
	bl	imp_NSClassFromString
	mov	x2, x0
	str	x0, [x21, #872]
L178708:
	mov	w21, #0
	cbz	x19, L178800
	cmp	w20, #4
	b.gt	L178800
	cbz	x2, L178800
	adrp	x8, #2793472
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1787fc
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #2809856
	ldr	x1, [x8, #1800]  // sel childViewControllers
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2793472
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1787e4
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
	add	w20, w20, #1
L178784:
	mov	x24, #0
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L178790:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1787a8
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1787a8:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x24, lsl #3]
	mov	x1, x20
	bl	sub_1786b0
	tbnz	w0, #0, L1787f4
	add	x24, x24, #1
	cmp	x25, x24
	b.ne	L178790
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L178784
L1787e4:
	mov	x0, x21
	bl	imp_objc_release
	mov	w21, #0
	b	L178800
L1787f4:
	mov	x0, x21
	bl	imp_objc_release
L1787fc:
	mov	w21, #1
L178800:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #2441216
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L178840
	mov	x0, x21
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	add	sp, sp, #288
	ret
L178840:
	bl	imp___stack_chk_fail

// @function 178844   
sub_178844:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #5046272
	strb	wzr, [x8, #864]
	add	x19, x0, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L178890
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	bl	sub_176288
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
L178890:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 17889c   
sub_17889c:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	v8.16b, v0.16b
	mov	x20, x1
	adrp	x8, #2441216
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x22, #2838528
	ldr	x1, [x22, #3472]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	adrp	x8, #2797568
	adrp	x24, #2793472
	adrp	x28, #2801664
	cbnz	x21, L178a90
	ldr	x9, [x22, #3472]
	str	x9, [sp, #8]
	ldr	x1, [x8, #1536]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L17894c
	mov	w22, #0
	mov	x23, x21
	b	L178970
L17894c:
	adrp	x8, #2818048
	ldr	x0, [x8, #3320]
	adrp	x8, #2797568
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w22, #1
L178970:
	str	x23, [sp, #16]
	adrp	x27, #2818048
	ldr	x25, [x27, #2576]
	ldr	x26, [x24, #2984]
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [x28, #1080]
	bl	imp_objc_msgSend
	adrp	x8, #2793472
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #24]
	ldr	x27, [x27, #2576]
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2805760
	ldr	x1, [x8, #2480]  // sel masksToBounds
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2793472
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #32]
	adrp	x8, #2818048
	ldr	x0, [x8, #2592]
	adrp	x8, #2793472
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #16
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x19
	ldr	x1, [sp, #8]
	mov	x2, x28
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cbz	w22, L178a7c
	mov	x0, x23
	bl	imp_objc_release
L178a7c:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x28, #2801664
	adrp	x24, #2793472
	adrp	x8, #2797568
L178a90:
	cbz	x20, L178ae0
	ldr	x1, [x8, #1536]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2797568
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w22, #0, L178ae0
	adrp	x8, #2793472
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L178ae0:
	ldr	x21, [x24, #2984]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [x28, #1080]
	bl	imp_objc_msgSend
	fabd	d9, d0, d8
	mov	x0, x22
	bl	imp_objc_release
	fmov	d0, #0.50000000
	fcmp	d9, d0
	b.le	L178b88
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2793472
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2441216
	ldr	x8, [x8, #840]
	ldr	x22, [x8]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2793472
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L178b88:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #2441216
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L178bd4
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #160
	ret
L178bd4:
	bl	imp___stack_chk_fail

// @function 178bd8   
sub_178bd8:
	sub	sp, sp, #160
	stp	d13, d12, [sp, #48]
	stp	d11, d10, [sp, #64]
	stp	d9, d8, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x22, x3
	mov	v8.16b, v4.16b
	mov	x20, x2
	mov	v11.16b, v3.16b
	mov	v12.16b, v2.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v0.16b
	mov	x23, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x24, #2838528
	ldr	x1, [x24, #3504]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	tbz	w23, #0, L178cd0
	cbnz	x21, L178c8c
	adrp	x8, #2818048
	ldr	x0, [x8, #3512]
	bl	imp_objc_alloc
	adrp	x8, #2801664
	ldr	x1, [x8, #1008]  // sel initWithGroup:
	adrp	x2, #2633728  // str "cld.chat.glass"
	add	x2, x2, #928
	bl	imp_objc_msgSend
	mov	x21, x0
	ldr	x1, [x24, #3504]
	mov	x0, x19
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L178c8c:
	adrp	x8, #2797568
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cmp	x23, x19
	b.eq	L178cfc
	adrp	x8, #2801664
	ldr	x1, [x8, #1016]  // sel insertSubview:atIndex:
	mov	x0, x19
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	b	L178d58
L178cd0:
	cbz	x21, L178e38
	adrp	x8, #2797568
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x1, [x24, #3504]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L178e38
L178cfc:
	adrp	x8, #2797568
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2793472
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cmp	x24, x21
	b.eq	L178d58
	adrp	x8, #2801664
	ldr	x1, [x8, #1112]  // sel sendSubviewToBack:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
L178d58:
	adrp	x8, #2797568
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	v4.16b, v10.16b
	mov	v5.16b, v9.16b
	mov	v6.16b, v12.16b
	mov	v7.16b, v11.16b
	bl	imp_CGRectEqualToRect
	tbnz	w0, #0, L178da0
	adrp	x8, #2793472
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x21
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
L178da0:
	adrp	x8, #2801664
	ldr	x1, [x8, #1024]  // sel setLightUI:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	x20, L178e10
	adrp	x8, #2793472
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	fneg	d0, d10
	fneg	d1, d9
	mov	x8, sp
	bl	imp_CGAffineTransformMakeTranslation
	adrp	x8, #2813952
	ldr	x1, [x8, #16]  // sel applyTransform:
	mov	x2, sp
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2813952
	ldr	x1, [x8, #24]  // sel setShape:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	b	L178e38
L178e10:
	adrp	x8, #2813952
	ldr	x1, [x8, #24]  // sel setShape:
	mov	x0, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2801664
	ldr	x1, [x8, #1040]  // sel setRadius:
	mov	x0, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
L178e38:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	ldp	d13, d12, [sp, #48]
	add	sp, sp, #160
	ret

// @function 178e74   
sub_178e74:
	sub	sp, sp, #432
	stp	d13, d12, [sp, #288]
	stp	d11, d10, [sp, #304]
	stp	d9, d8, [sp, #320]
	stp	x28, x27, [sp, #336]
	stp	x26, x25, [sp, #352]
	stp	x24, x23, [sp, #368]
	stp	x22, x21, [sp, #384]
	stp	x20, x19, [sp, #400]
	stp	x29, x30, [sp, #416]
	add	x29, sp, #416
	adrp	x8, #2441216
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2793472
	ldr	x1, [x8, #3008]  // sel bounds
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	adrp	x8, #2797568
	ldr	x1, [x8, #1304]  // sel subviews
	str	x19, [sp, #8]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2793472
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #144
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L17914c
	mov	x23, x0
	ldr	x8, [sp, #96]
	ldr	x28, [x8]
	adrp	x27, #2818048
	adrp	x20, #2818048
	nop
	ldr	d11, #948028
	fmov	d12, #6.00000000
L178f3c:
	mov	x26, #0
	adrp	x8, #2793472
	ldr	x24, [x8, #2928]  // sel class
	nop
	ldr	x25, [x8, #2936]
	adrp	x8, #2797568
	ldr	x19, [x8, #1464]  // sel isHidden
	nop
	ldr	x9, [x8, #1536]
	adrp	x8, #2793472
	ldr	x8, [x8, #3136]  // sel CGColor
	stp	x8, x9, [sp, #56]
	adrp	x8, #2793472
	ldr	x9, [x8, #3280]  // sel clearColor
	nop
	ldr	x8, [x8, #2984]
	stp	x8, x9, [sp, #32]
	adrp	x8, #2801664
	ldr	x8, [x8, #1080]  // sel cornerRadius
	str	x8, [sp, #24]
	str	x19, [sp, #72]
L178f90:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L178fa8
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L178fa8:
	ldr	x8, [sp, #88]
	ldr	x22, [x8, x26, lsl #3]
	ldr	x0, [x27, #2648]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L179120
	ldr	x0, [x20, #2656]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L179120
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L179120
	mov	x27, x21
	mov	x0, x22
	ldr	x21, [sp, #64]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L17910c
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	bl	imp_CGColorGetAlpha
	mov	v10.16b, v0.16b
	mov	x0, x20
	adrp	x20, #2813952
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	fcmp	d10, d11
	ldr	x19, [sp, #72]
	mov	x21, x27
	adrp	x27, #2813952
	b.mi	L179120
	mov	x0, x22
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	fabd	d0, d2, d8
	fcmp	d0, d12
	b.gt	L179120
	mov	x0, x22
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	fabd	d0, d3, d9
	fcmp	d0, d12
	b.gt	L179120
	adrp	x8, #2813952
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x19
	bl	sub_17889c
	mov	x0, x20
	adrp	x20, #2813952
	bl	imp_objc_release
	mov	x0, x19
	ldr	x19, [sp, #72]
	bl	imp_objc_release
	b	L179120
L17910c:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [sp, #72]
	mov	x21, x27
	adrp	x27, #2813952
L179120:
	add	x26, x26, #1
	cmp	x26, x23
	b.lo	L178f90
	add	x2, sp, #80
	add	x3, sp, #144
	mov	x0, x21
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L178f3c
L17914c:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #2437120
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1791a0
	ldp	x29, x30, [sp, #416]
	ldp	x20, x19, [sp, #400]
	ldp	x22, x21, [sp, #384]
	ldp	x24, x23, [sp, #368]
	ldp	x26, x25, [sp, #352]
	ldp	x28, x27, [sp, #336]
	ldp	d9, d8, [sp, #320]
	ldp	d11, d10, [sp, #304]
	ldp	d13, d12, [sp, #288]
	add	sp, sp, #432
	ret
L1791a0:
	bl	imp___stack_chk_fail

// @function 1791a4   
sub_1791a4:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x20, x1
	adrp	x8, #2437120
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x8, #2793472
	ldr	x1, [x8, #1304]  // sel subviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2789376
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	stp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L17930c
	ldr	x8, [sp, #32]
	sub	w22, w20, #1
	adrp	x9, #2789376
	ldr	x28, [x8]
	adrp	x8, #2789376
	adrp	x10, #2789376
	adrp	x27, #2813952
L179234:
	mov	x21, #0
	ldr	x23, [x9, #2928]
	ldr	x24, [x8, #2936]
	ldr	x25, [x10, #3008]
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L17924c:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L179264
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
L179264:
	ldr	x8, [sp, #24]
	ldr	x26, [x8, x21, lsl #3]
	ldr	x0, [x27, #2648]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L1792c4
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x8, #4633641066610819072
	fmov	d0, x8
	fcmp	d2, d0
	b.lt	L1792c4
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x8, #4633641066610819072
	fmov	d0, x8
	fcmp	d3, d0
	b.ge	L179314
L1792c4:
	cmp	w20, #1
	b.lt	L1792dc
	mov	x0, x26
	mov	x1, x22
	bl	sub_1791a4
	tbnz	w0, #0, L179314
L1792dc:
	add	x21, x21, #1
	cmp	x19, x21
	b.ne	L17924c
	add	x2, sp, #16
	add	x3, sp, #80
	ldp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2789376
	adrp	x8, #2789376
	adrp	x10, #2789376
	cbnz	x0, L179234
L17930c:
	mov	w20, #0
	b	L179318
L179314:
	mov	w20, #1
L179318:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2437120
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L17935c
	mov	x0, x20
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	ret
L17935c:
	bl	imp___stack_chk_fail

// @function 179360   
sub_179360:
	stp	d9, d8, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #2789376
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x2, [x21, #32]
	adrp	x8, #2793472
	ldr	x25, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x2, [x21, #32]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x23
	bl	imp_objc_release
	fcmp	d8, d9
	cset	w8, gt
	csinv	x0, x8, xzr, pl
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	d9, d8, [sp], #96
	ret

// @function 179428   
sub_179428:
	sub	sp, sp, #128
	stp	d15, d14, [sp, #16]
	stp	d13, d12, [sp, #32]
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	v9.16b, v3.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v1.16b
	mov	v12.16b, v0.16b
	fcmp	d2, d3
	fcsel	d0, d2, d3, mi
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	fcmp	d0, d4
	fcsel	d13, d4, d0, gt
	fcmp	d0, d5
	fcsel	d14, d5, d0, gt
	fcmp	d0, d6
	fcsel	d15, d6, d0, gt
	fcmp	d0, d7
	fcsel	d0, d7, d0, gt
	str	d0, [sp, #8]
	adrp	x8, #2813952
	ldr	x0, [x8, #3200]
	adrp	x8, #2793472
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMinX
	fadd	d8, d13, d0
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMinY
	mov	v1.16b, v0.16b
	adrp	x8, #2793472
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	mov	x0, x19
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMaxX
	fsub	d8, d0, d14
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMinY
	mov	v1.16b, v0.16b
	adrp	x8, #2793472
	ldr	x20, [x8, #2280]  // sel addLineToPoint:
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMaxX
	fsub	d8, d0, d14
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMinY
	fadd	d1, d14, d0
	adrp	x8, #2797568
	ldr	x21, [x8, #80]  // sel addArcWithCenter:radius:startAngle:endAngle:clockwise:
	nop
	ldr	d3, #946480
	str	d3, [sp]
	fmov	d4, xzr
	mov	x0, x19
	mov	x1, x21
	mov	v0.16b, v8.16b
	mov	v2.16b, v14.16b
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMaxX
	mov	v8.16b, v0.16b
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMaxY
	fsub	d1, d0, d15
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMaxX
	fsub	d8, d0, d15
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMaxY
	fsub	d1, d0, d15
	nop
	ldr	d14, #946936
	fmov	d3, xzr
	mov	x0, x19
	mov	x1, x21
	mov	v0.16b, v8.16b
	mov	v2.16b, v15.16b
	mov	v4.16b, v14.16b
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMinX
	ldr	d15, [sp, #8]
	fadd	d8, d15, d0
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMaxY
	mov	v1.16b, v0.16b
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMinX
	fadd	d8, d15, d0
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMaxY
	mov	v2.16b, v15.16b
	fsub	d1, d0, d15
	nop
	ldr	d15, #946496
	mov	x0, x19
	mov	x1, x21
	mov	v0.16b, v8.16b
	mov	v3.16b, v14.16b
	mov	v4.16b, v15.16b
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMinX
	mov	v8.16b, v0.16b
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMinY
	fadd	d1, d13, d0
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMinX
	fadd	d8, d13, d0
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMinY
	fadd	d1, d13, d0
	mov	x0, x19
	mov	x1, x21
	mov	v0.16b, v8.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v15.16b
	ldr	d4, [sp]
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2797568
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	ldp	d13, d12, [sp, #32]
	ldp	d15, d14, [sp, #16]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue

// @function 179798   
sub_179798:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1797dc
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	bl	sub_176288
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
L1797dc:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 179818   
sub_179818:
	mov	x1, x0
	mov	x0, #0
	mov	x2, #0
	mov	x3, #0
	b	sub_17982c

// @function 17982c   
sub_17982c:
	sub	sp, sp, #160
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x3
	mov	x22, x2
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2818048
	ldr	x21, [x8, #368]
	adrp	x0, #2629632  // str "\u041d\u043e\u0432\u0430\u044f \u043f\u0430\u043f\u043a\u0430"
	add	x0, x0, #1280
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2809856
	ldr	x1, [x8, #80]  // sel withTitle:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x0, #2629632  // str "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435 \u043f\u0430\u043f\u043a\u0438"
	add	x0, x0, #1312
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2809856
	ldr	x1, [x8, #88]  // sel field:text:
	mov	x0, x21
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	add	x0, sp, #72
	mov	x1, x21
	bl	imp_objc_initWeak
	adrp	x0, #2605056  // str "\u0421\u043e\u0437\u0434\u0430\u0442\u044c"
	add	x0, x0, #2880
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2437120
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #945408
	str	d0, [sp, #16]
	adr	x8, #18708
	nop
	adrp	x9, #2519040
	add	x9, x9, #1392
	stp	x8, x9, [sp, #24]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #40]
	add	x8, sp, #8
	add	x24, x8, #56
	add	x1, sp, #72
	mov	x0, x24
	bl	imp_objc_copyWeak
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #48]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #56]
	adrp	x8, #2809856
	ldr	x1, [x8, #104]  // sel primary:keepOpen:tap:
	add	x4, sp, #8
	mov	x0, x21
	mov	x2, x26
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x26
	bl	imp_objc_release
	adrp	x0, #2543616  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2809856
	ldr	x1, [x8, #112]  // sel quiet:tap:
	mov	x0, x21
	mov	x2, x26
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2809856
	ldr	x1, [x8, #120]  // sel show
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	add	x0, sp, #72
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	add	sp, sp, #160
	ret
	b	L179a9c
	mov	x19, x0
	b	L179aa8
L179a9c:
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
L179aa8:
	add	x0, sp, #72
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 179c90   
sub_179c90:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	adrp	x0, #5042176
	add	x0, x0, #1008
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #2629632  // str "reloadAnimated:completion:"
	add	x0, x0, #1568
	bl	imp_NSSelectorFromString
	cbz	x19, L179d00
	mov	x20, x0
	adrp	x8, #2789376
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L179d00
	mov	x0, x19
	mov	x1, x20
	mov	w2, #1
	mov	x3, #0
	bl	imp_objc_msgSend
L179d00:
	adrp	x0, #5042176
	add	x0, x0, #904
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2793472
	ldr	x22, [x8, #1408]  // sel superview
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L179e3c
	mov	x21, x0
	adrp	x8, #2789376
	ldr	x23, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	adrp	x26, #2813952
L179d44:
	ldr	x0, [x26, #2688]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbnz	w0, L179d90
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x25
	cbnz	x25, L179d44
	b	L179e3c
L179d90:
	adrp	x8, #2813952
	ldr	x22, [x8, #2744]
	adrp	x8, #2437120
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	nop
	ldr	d0, #944456
	adr	x8, #19192
	nop
	adrp	x9, #2510848
	add	x9, x9, #3560
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x21, [sp, #40]
	adrp	x8, #2801664
	ldr	x23, [x8, #336]  // sel performWithoutAnimation:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x24, x0
	add	x2, sp, #8
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2793472
	ldr	x1, [x8, #232]  // sel contentOffset
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #2793472
	ldr	x1, [x8, #3360]  // sel adjustedContentInset
	mov	x0, x21
	bl	imp_objc_msgSend
	fneg	d1, d0
	adrp	x8, #2793472
	ldr	x1, [x8, #264]  // sel setContentOffset:animated:
	mov	x0, x21
	mov	v0.16b, v8.16b
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L179e3c:
	adrp	x8, #2797568
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #144
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L179e8c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L179d00
L179e8c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 179e94   
sub_179e94:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_17e8dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2793472
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2629632  // str "members"
	add	x2, x2, #1408
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2813952
	ldr	x0, [x8, #2592]
	adrp	x8, #2789376
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2789376
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2437120
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x20, x8, ne
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 17a348   
sub_17a348:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	sub_3df60
	tbnz	w0, #0, L17a65c
	adrp	x0, #2625536  // str "AWEIMInboxDMSectionController"
	add	x0, x0, #992
	bl	imp_NSClassFromString
	mov	x20, x0
	cbz	x0, L17a3a0
	adrp	x0, #2625536  // str "sizeForItemAtIndex:model:collectionViewSize:"
	add	x0, x0, #1024
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x20
	bl	imp_class_getInstanceMethod
	cbz	x0, L17a3a0
	bl	imp_method_getTypeEncoding
	mov	x22, x0
	b	L17a3a4
L17a3a0:
	mov	x22, #0
L17a3a4:
	adrp	x0, #2625536  // str "AWEIMInboxChatCollectionViewCell"
	add	x0, x0, #1056
	bl	imp_NSClassFromString
	mov	x21, x0
	adrp	x0, #2625536  // str "_TtC17TikTokIMImplSwift20DMInboxFilterBarCell"
	add	x0, x0, #1088
	bl	imp_NSClassFromString
	mov	x19, x0
	cbz	x22, L17a624
	adrp	x1, #2260992
	add	x1, x1, #2478
	mov	x0, x22
	mov	w2, #7
	bl	imp_strncmp
	cmp	w0, #0
	cset	w8, eq
	cmp	x21, #0
	cset	w9, ne
	cmp	x19, #0
	cset	w10, ne
	cbz	x19, L17a638
	cbz	x21, L17a638
	cbnz	w0, L17a638
	adrp	x0, #2260992
	add	x0, x0, #2553
	bl	imp_objc_getClass
	mov	x21, x0
	adrp	x8, #2805760
	ldr	x1, [x8, #40]  // sel numberOfItems
	adr	x2, #600
	nop
	adrp	x3, #5038080
	add	x3, x3, #912
	bl	imp_MSHookMessageEx
	adrp	x8, #2805760
	ldr	x1, [x8, #48]  // sel modelAtIndex:
	adr	x2, #1576
	nop
	adrp	x3, #5038080
	add	x3, x3, #920
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #2805760
	ldr	x1, [x8, #56]  // sel sizeForItemAtIndex:model:collectionViewSize:
	adr	x2, #1908
	nop
	adrp	x3, #5038080
	add	x3, x3, #928
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #1851392
	add	x0, x0, #1704
	bl	imp_objc_getClass
	adrp	x8, #2789376
	ldr	x21, [x8, #1192]  // sel layoutSubviews
	adr	x2, #2228
	nop
	adrp	x3, #5038080
	add	x3, x3, #936
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #2625536  // str "menuActionsFor:"
	add	x0, x0, #1152
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x20
	bl	imp_class_getInstanceMethod
	str	wzr, [sp, #28]
	cbz	x0, L17a58c
	mov	x20, x0
	add	x1, sp, #28
	mov	w2, #4
	bl	imp_method_getReturnType
	ldrb	w8, [sp, #28]
	cmp	w8, #64
	b.ne	L17a58c
	mov	x0, x20
	bl	imp_method_getNumberOfArguments
	cmp	w0, #3
	b.ne	L17a58c
	adrp	x0, #2260992
	add	x0, x0, #2553
	bl	imp_objc_getClass
	adrp	x8, #2805760
	ldr	x1, [x8, #64]  // sel menuActionsFor:
	adr	x2, #2432
	nop
	adrp	x3, #5038080
	add	x3, x3, #944
	bl	imp_MSHookMessageEx
	adrp	x0, #2625536  // str "_TtC8TUXSwift7TUXMenu"
	add	x0, x0, #1184
	bl	imp_NSClassFromString
	cbz	x0, L17a58c
	mov	x20, x0
	adrp	x8, #2809856
	ldr	x0, [x8, #3104]
	adrp	x8, #2785280
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2801664
	ldr	x1, [x8, #3416]  // sel isSubclassOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L17a58c
	adrp	x8, #2785280
	ldr	x1, [x8, #3168]  // sel viewDidLoad
	adr	x2, #5208
	nop
	adrp	x3, #5038080
	add	x3, x3, #952
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2789376
	ldr	x1, [x8, #3112]  // sel viewWillAppear:
	adr	x2, #5244
	nop
	adrp	x3, #5038080
	add	x3, x3, #960
	mov	x0, x20
	bl	imp_MSHookMessageEx
L17a58c:
	adr	x2, #5304
	nop
	adrp	x3, #5038080
	add	x3, x3, #968
	mov	x0, x19
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #2625536  // str "_TtC17TikTokIMImplSwift20DMInboxFilterTabCell"
	add	x0, x0, #1216
	bl	imp_NSClassFromString
	cbz	x0, L17a5d4
	adrp	x8, #2801664
	ldr	x1, [x8, #864]  // sel setSelected:
	adr	x2, #15336
	nop
	adrp	x3, #5038080
	add	x3, x3, #976
	bl	imp_MSHookMessageEx
L17a5d4:
	adrp	x8, #2805760
	ldr	x20, [x8, #72]  // sel collectionView:didSelectItemAtIndexPath:
	mov	x0, x19
	mov	x1, x20
	bl	imp_class_getInstanceMethod
	cbz	x0, L17a608
	adr	x2, #15324
	nop
	adrp	x3, #5038080
	add	x3, x3, #984
	mov	x0, x19
	mov	x1, x20
	bl	imp_MSHookMessageEx
L17a608:
	adrp	x8, #2809856
	ldr	x0, [x8, #2560]
	adrp	x8, #2785280
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2625536  // str "chat folders: on"
	add	x2, x2, #1248
	b	L17a658
L17a624:
	mov	w8, #0
	cmp	x21, #0
	cset	w9, ne
	cmp	x19, #0
	cset	w10, ne
L17a638:
	adrp	x11, #2809856
	ldr	x0, [x11, #2560]
	adrp	x11, #2785280
	ldr	x1, [x11, #2712]  // sel log:
	stp	x9, x10, [sp, #8]
	str	x8, [sp]
	adrp	x2, #2625536  // str "chat folders: off (TikTok's inbox differs: size %d cell %d bar %d)"
	add	x2, x2, #1120
L17a658:
	bl	imp_objc_msgSend
L17a65c:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret

// @function 17a670   
sub_17a670:
	sub	sp, sp, #256
	stp	x28, x27, [sp, #160]
	stp	x26, x25, [sp, #176]
	stp	x24, x23, [sp, #192]
	stp	x22, x21, [sp, #208]
	stp	x20, x19, [sp, #224]
	stp	x29, x30, [sp, #240]
	add	x29, sp, #240
	mov	x21, x0
	adrp	x8, #5038080
	ldr	x8, [x8, #912]
	blr	x8
	mov	x26, x0
	adrp	x0, #5038080
	add	x0, x0, #1008
	mov	x1, x21
	bl	imp_objc_storeWeak
	adrp	x8, #5038080
	ldr	x8, [x8, #896]
	cbz	x8, L17a99c
	adrp	x8, #2809856
	ldr	x0, [x8, #2784]
	adrp	x8, #2785280
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x10, #2834432
	add	x10, x10, #512
	ldr	x9, [x10]
	mov	x0, x10
	blr	x9
	mov	w8, #1
	strb	w8, [x0]
	cmp	x26, #0
	b.le	L17a9b8
	str	x9, [sp, #40]
	mov	x24, #0
	adrp	x8, #2785280
	ldr	x8, [x8, #3560]  // sel firstObject
	stp	x20, x8, [x29, #-112]
	adrp	x8, #2785280
	ldr	x8, [x8, #3520]  // sel count
	stur	x8, [x29, #-96]
	adrp	x8, #2789376
	ldr	x9, [x8, #928]  // sel numberWithInteger:
	adrp	x8, #2785280
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x9, [sp, #112]
	adrp	x8, #2785280
	adrp	x9, #2785280
	adrp	x10, #2789376
	adrp	x11, #2785280
	ldr	x12, [x8, #2928]
	ldr	x8, [x9, #3904]
	stp	x8, x12, [sp, #64]
	ldr	x9, [x10, #456]
	ldr	x8, [x11, #2712]
	stp	x8, x9, [sp, #48]
L17a760:
	adrp	x0, #2625536  // str "modelAtIndex:"
	add	x0, x0, #1920
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	bl	sub_1808fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldur	x1, [x29, #-104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x28
	mov	x1, x19
	bl	sub_180f18
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	sub_1814e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	ldur	x1, [x29, #-96]
	bl	imp_objc_msgSend
	cbnz	x20, L17a7e8
	cbz	x0, L17a800
L17a7e8:
	adrp	x8, #5038080
	ldr	x0, [x8, #896]
	mov	x1, x22
	mov	x2, x20
	bl	sub_181840
	cbz	w0, L17a838
L17a800:
	adrp	x8, #2809856
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #120]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldur	x0, [x29, #-112]
	ldr	x1, [sp, #112]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L17a838:
	cbnz	x24, L17a960
	adrp	x10, #5038080
	ldr	w8, [x10, #1040]
	add	w9, w8, #1
	str	w9, [x10, #1040]
	cmp	w8, #2
	b.gt	L17a960
	adrp	x8, #2809856
	ldr	x8, [x8, #2560]
	str	x8, [sp, #88]
	mov	x0, x28
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	mov	x0, x22
	ldr	x1, [sp, #64]
	adrp	x2, #2588672  // str ","
	add	x2, x2, #352
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	cmp	x20, #0
	adrp	x8, #2527232  // str ""
	add	x8, x8, #2368
	csel	x8, x20, x8, ne
	str	x8, [sp, #80]
	adrp	x8, #5038080
	ldr	x0, [x8, #896]
	bl	sub_179e94
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldur	x1, [x29, #-96]
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #5038080
	ldr	x0, [x8, #896]
	bl	sub_17e8dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #56]
	adrp	x2, #2625536  // str "names"
	add	x2, x2, #1440
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldur	x1, [x29, #-96]
	bl	imp_objc_msgSend
	stp	x19, x0, [sp, #24]
	ldp	x9, x0, [sp, #80]
	ldr	x8, [sp, #96]
	stp	x8, x9, [sp, #8]
	ldr	x8, [sp, #104]
	str	x8, [sp]
	ldr	x1, [sp, #48]
	adrp	x2, #2625536  // str "chat folders: first row %@ keys %@ name \u00ab%@\u00bb; folder has %lu ids, %lu names"
	add	x2, x2, #1952
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
L17a960:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x26, x24
	b.ne	L17a760
	ldur	x20, [x29, #-112]
	ldr	x9, [sp, #40]
	adrp	x10, #2834432
	add	x10, x10, #512
	ldur	x19, [x29, #-96]
	b	L17a9c0
L17a99c:
	adrp	x8, #2830336
	ldr	x1, [x8, #3512]
	mov	x0, x21
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L17a9fc
L17a9b8:
	adrp	x8, #2785280
	ldr	x19, [x8, #3520]  // sel count
L17a9c0:
	mov	x0, x10
	blr	x9
	strb	wzr, [x0]
	adrp	x8, #2830336
	ldr	x1, [x8, #3512]
	mov	x0, x21
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x26, x0
L17a9f4:
	mov	x0, x20
	bl	imp_objc_release
L17a9fc:
	mov	x0, x26
	ldp	x29, x30, [sp, #240]
	ldp	x20, x19, [sp, #224]
	ldp	x22, x21, [sp, #208]
	ldp	x24, x23, [sp, #192]
	ldp	x26, x25, [sp, #176]
	ldp	x28, x27, [sp, #160]
	add	sp, sp, #256
	ret
	b	L17aa28
	b	L17aa28
L17aa28:
	cmp	w1, #1
	ldur	x20, [x29, #-112]
	b.ne	L17aa54
	bl	imp_objc_begin_catch
	adrp	x0, #2834432
	add	x0, x0, #512
	ldr	x8, [sp, #40]
	blr	x8
	strb	wzr, [x0]
	bl	imp_objc_end_catch
	b	L17a9f4
L17aa54:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 17aa5c   
sub_17aa5c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x22, x2
	mov	x20, x1
	mov	x21, x0
	adrp	x0, #2834432
	add	x0, x0, #512
	ldr	x8, [x0]
	blr	x8
	ldrb	w8, [x0]
	adrp	x9, #5038080
	ldr	x9, [x9, #896]
	cmp	x9, #0
	ccmp	w8, #0, #0, ne
	b.eq	L17aacc
	adrp	x8, #5038080
	ldr	x8, [x8, #920]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L17abb0
L17aacc:
	adrp	x8, #2830336
	ldr	x1, [x8, #3512]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L17ab84
	tbnz	x22, #63, L17ab64
	adrp	x8, #2785280
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, x22
	b.le	L17ab64
	adrp	x8, #5038080
	ldr	x23, [x8, #920]
	adrp	x8, #2785280
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2785280
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x20
	blr	x23
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	b	L17aba8
L17ab64:
	adrp	x8, #5038080
	ldr	x8, [x8, #920]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	blr	x8
	mov	x29, x29
	b	L17aba0
L17ab84:
	adrp	x8, #5038080
	ldr	x8, [x8, #920]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	blr	x8
	mov	x29, x29
L17aba0:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L17aba8:
	mov	x0, x19
	bl	imp_objc_release
L17abb0:
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 17abc8   
sub_17abc8:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	mov	x20, x2
	mov	x22, x1
	mov	x21, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #5038080
	ldr	x8, [x8, #928]
	mov	x0, x21
	mov	x1, x22
	mov	x2, x20
	mov	x3, x19
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	blr	x8
	mov	v9.16b, v0.16b
	mov	v8.16b, v1.16b
	adrp	x0, #5038080
	add	x0, x0, #1008
	mov	x1, x21
	bl	imp_objc_storeWeak
	mov	x0, x19
	bl	sub_1808fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2785280
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x22
	bl	sub_180f18
	mov	x0, x22
	bl	imp_objc_release
	adrp	x22, #5038080
	ldr	x8, [x22, #896]
	cbz	x8, L17acec
	adrp	x8, #2830336
	ldr	x1, [x8, #3512]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L17aca8
	bl	imp_objc_release
	b	L17acec
L17aca8:
	ldr	x21, [x22, #896]
	mov	x0, x19
	bl	sub_1814e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	bl	sub_181840
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	w21, #0
	nop
	ldr	d0, #940636
	fcsel	d8, d8, d0, ne
L17acec:
	mov	x0, x20
	bl	imp_objc_release
L17acf4:
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret
	cmp	w1, #1
	b.ne	L17ad2c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L17acf4
L17ad2c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 17ad34   
sub_17ad34:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #5038080
	ldr	x8, [x8, #936]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2785280
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	fmov	d9, #2.00000000
	fcmp	d3, d9
	cset	w23, mi
	adrp	x22, #2830336
	ldr	x1, [x22, #3520]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2789376
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	w23, w21
	b.eq	L17ae5c
	ldr	x20, [x22, #3520]
	fcmp	d8, d9
	b.pl	L17ae10
	adrp	x8, #2809856
	ldr	x0, [x8, #2576]
	adrp	x8, #2785280
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	bl	imp_objc_release
	b	L17ae24
L17ae10:
	mov	x0, x19
	mov	x1, x20
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L17ae24:
	fcmp	d8, d9
	cset	w20, pl
	fmov	d0, xzr
	fmov	d1, #1.00000000
	fcsel	d0, d1, d0, pl
	adrp	x8, #2789376
	ldr	x1, [x8, #32]  // sel setAlpha:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2789376
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L17ae5c:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release

// @function 17ae78   
sub_17ae78:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #448
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2433024
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x2, x0
	adrp	x8, #5038080
	ldr	x8, [x8, #944]
	mov	x0, x20
	mov	x1, x19
	mov	x19, x2
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	mov	x0, x19
	bl	sub_1808fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2785280
	ldr	x20, [x8, #3520]  // sel count
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L17af34
	adrp	x8, #2785280
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2531328  // str "\n"
	add	x2, x2, #1024
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	b	L17af38
L17af34:
	mov	x24, #0
L17af38:
	adrp	x23, #2809856
	ldr	x0, [x23, #2592]
	adrp	x8, #2785280
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2785280
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	ldr	x0, [sp, #112]
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L17aff0
	ldr	x0, [sp, #112]
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x24, L17aff0
	cbz	x0, L17aff0
	str	x20, [sp, #24]
	str	x21, [sp, #72]
	adrp	x1, #2609152  // str "peerUser"
	add	x1, x1, #3936
	str	x19, [sp, #56]
	mov	x0, x19
	bl	sub_181aa4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x1, #2560000  // str "nickname"
	add	x1, x1, #3136
	str	x0, [sp, #120]
	bl	sub_181aa4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2789376
	ldr	x1, [x8, #1904]  // sel description
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x9, #2785280
	cbz	x0, L17b060
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #104]
	b	L17b0d0
L17aff0:
	ldr	x23, [sp, #112]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L17b010:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2428928
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L17b92c
	mov	x0, x20
	add	sp, sp, #448
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	b	imp_objc_autoreleaseReturnValue
L17b060:
	adrp	x8, #5033984
	ldr	x21, [x8, #992]
	ldr	x1, [x9, #3560]
	ldr	x0, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2785280
	ldr	x27, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x21
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x2, #2535424  // str "name"
	add	x2, x2, #1792
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L17b0d0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	adrp	x8, #2600960  // str "uniqueID"
	add	x8, x8, #4032
	adrp	x9, #2596864  // str "customID"
	add	x9, x9, #416
	stp	x8, x9, [sp, #280]
	adrp	x8, #2600960  // str "uniqueId"
	add	x8, x8, #4000
	str	x8, [sp, #296]
	ldr	x0, [x23, #2592]
	adrp	x8, #2781184
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #280
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2781184
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #128
	sub	x3, x29, #240
	str	x1, [sp, #96]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L17b208
	ldr	x8, [sp, #144]
	ldr	x23, [x8]
	adrp	x8, #2781184
	adrp	x28, #2805760
L17b160:
	mov	x21, #0
	ldr	x22, [x8, #2944]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L17b170:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L17b188
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L17b188:
	ldr	x8, [sp, #136]
	ldr	x1, [x8, x21, lsl #3]
	ldr	x0, [sp, #120]
	bl	sub_181aa4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x28, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L17b1d4
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	cbnz	x0, L17b210
L17b1d4:
	mov	x0, x27
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x20, x21
	b.ne	L17b170
	add	x2, sp, #128
	sub	x3, x29, #240
	mov	x0, x19
	ldr	x1, [sp, #96]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2781184
	cbnz	x0, L17b160
L17b208:
	mov	x22, #0
	b	L17b234
L17b210:
	adrp	x8, #2785280
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x27
	bl	imp_objc_release
L17b234:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #5033984
	ldr	x0, [x8, #1016]
	str	x24, [x8, #1016]
	bl	imp_objc_release
	adrp	x0, #5033984
	add	x0, x0, #1024
	ldr	x1, [sp, #104]
	bl	imp_objc_storeStrong
	adrp	x0, #5033984
	add	x0, x0, #1032
	mov	x1, x22
	bl	imp_objc_storeStrong
	bl	imp_CACurrentMediaTime
	adrp	x8, #5033984
	str	d0, [x8, #1048]
	adrp	x8, #2781184
	ldr	x1, [x8, #3560]  // sel firstObject
	ldr	x0, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [sp, #104]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2428928
	ldr	x8, [x8, #768]
	str	x8, [sp, #232]
	nop
	ldr	d8, #938868
	str	d8, [sp, #240]
	adr	x8, #28456
	nop
	adrp	x9, #2428928
	add	x9, x9, #2944
	stp	x8, x9, [sp, #248]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #48]
	str	x24, [sp, #264]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #40]
	str	x0, [sp, #272]
	adrp	x19, #2805760
	ldr	x0, [x19, #3144]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	str	x23, [sp, #32]
	cbz	w0, L17b3ec
	ldr	x19, [x19, #3144]
	adrp	x0, #2621440  // str "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0432 \u043f\u0430\u043f\u043a\u0443"
	add	x0, x0, #2336
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2805760
	ldr	x0, [x8, #2664]
	adrp	x8, #2781184
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	adrp	x2, #2564096  // str "folder.badge.plus"
	add	x2, x2, #2240
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2428928
	ldr	x8, [x8, #768]
	str	x8, [sp, #192]
	str	d8, [sp, #200]
	adr	x8, #29568
	nop
	adrp	x9, #2510848
	add	x9, x9, #1648
	stp	x8, x9, [sp, #208]
	add	x0, sp, #232
	bl	imp_objc_retain
	str	x0, [sp, #224]
	adrp	x8, #2785280
	ldr	x1, [x8, #3168]  // sel actionWithTitle:image:identifier:handler:
	add	x5, sp, #192
	mov	x0, x19
	mov	x2, x20
	mov	x3, x21
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	L17b7b4
L17b3ec:
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x19, x0
	cbz	x0, L17b7b4
	adrp	x8, #2805760
	ldr	x0, [x8, #3864]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2797568
	ldr	x1, [x8, #3416]  // sel isSubclassOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L17b7b0
	stp	x19, x22, [sp, #8]
	stp	xzr, xzr, [sp, #96]
	str	xzr, [sp, #88]
	adrp	x23, #2805760
	mov	x22, x19
L17b43c:
	adrp	x8, #2805760
	ldr	x0, [x8, #3864]
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.eq	L17b670
	str	wzr, [sp, #192]
	add	x1, sp, #192
	mov	x0, x22
	bl	imp_class_copyPropertyList
	mov	x21, x0
	ldr	w8, [sp, #192]
	cbz	w8, L17b658
	mov	x28, #0
	adrp	x8, #2785280
	ldr	x19, [x8, #568]  // sel stringWithUTF8String:
	nop
	ldr	x20, [x8, #608]
	nop
	ldr	x8, [x8, #616]
	str	x8, [sp, #80]
	adrp	x8, #2781184
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	str	x8, [sp, #64]
L17b49c:
	ldr	x24, [x23, #2632]
	ldr	x0, [x21, x28, lsl #3]
	bl	imp_property_getName
	mov	x2, x0
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x21, x28, lsl #3]
	bl	imp_property_getAttributes
	mov	x24, x0
	cbz	x0, L17b638
	mov	x0, x24
	adrp	x1, #2256896
	add	x1, x1, #2919
	bl	imp_strstr
	cbnz	x0, L17b638
	ldr	x8, [sp, #104]
	cbnz	x8, L17b51c
	mov	x0, x24
	adrp	x1, #2256896
	add	x1, x1, #2922
	mov	w2, #12
	bl	imp_strncmp
	cbz	w0, L17b564
L17b51c:
	ldr	x8, [sp, #88]
	cbnz	x8, L17b53c
	mov	x0, x24
	adrp	x1, #2256896
	add	x1, x1, #2935
	mov	w2, #3
	bl	imp_strncmp
	cbz	w0, L17b5a4
L17b53c:
	ldr	x8, [sp, #96]
	cbnz	x8, L17b638
	mov	x0, x24
	adrp	x1, #2256896
	add	x1, x1, #2970
	mov	w2, #11
	bl	imp_strncmp
	cbz	w0, L17b62c
	str	xzr, [sp, #96]
	b	L17b638
L17b564:
	mov	x0, x27
	ldr	x1, [sp, #80]
	adrp	x2, #2547712  // str "title"
	add	x2, x2, #4000
	bl	imp_objc_msgSend
	tbnz	w0, #0, L17b594
	mov	x0, x27
	ldr	x1, [sp, #64]
	adrp	x2, #2527232  // str "text"
	add	x2, x2, #1984
	bl	imp_objc_msgSend
	cbz	w0, L17b51c
L17b594:
	mov	x0, x26
	bl	imp_objc_retain
	str	x0, [sp, #104]
	b	L17b638
L17b5a4:
	mov	x0, x27
	ldr	x1, [sp, #80]
	adrp	x2, #2621440  // str "action"
	add	x2, x2, #2368
	bl	imp_objc_msgSend
	tbnz	w0, #0, L17b61c
	mov	x0, x27
	ldr	x1, [sp, #80]
	adrp	x2, #2621440  // str "handler"
	add	x2, x2, #2400
	bl	imp_objc_msgSend
	tbnz	w0, #0, L17b61c
	mov	x0, x27
	ldr	x1, [sp, #80]
	adrp	x2, #2621440  // str "block"
	add	x2, x2, #2432
	bl	imp_objc_msgSend
	tbnz	w0, #0, L17b61c
	mov	x0, x27
	ldr	x1, [sp, #80]
	adrp	x2, #2621440  // str "click"
	add	x2, x2, #2464
	bl	imp_objc_msgSend
	tbnz	w0, #0, L17b61c
	mov	x0, x27
	ldr	x1, [sp, #80]
	adrp	x2, #2621440  // str "tap"
	add	x2, x2, #2496
	bl	imp_objc_msgSend
	cbz	w0, L17b53c
L17b61c:
	mov	x0, x26
	bl	imp_objc_retain
	str	x0, [sp, #88]
	b	L17b638
L17b62c:
	mov	x0, x26
	bl	imp_objc_retain
	str	x0, [sp, #96]
L17b638:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	add	x28, x28, #1
	ldr	w8, [sp, #192]
	cmp	x28, x8
	b.lo	L17b49c
L17b658:
	mov	x0, x21
	bl	imp_free
	mov	x0, x22
	bl	imp_class_getSuperclass
	mov	x22, x0
	cbnz	x0, L17b43c
L17b670:
	ldr	x8, [sp, #88]
	cbz	x8, L17b89c
	ldr	x8, [sp, #104]
	cbz	x8, L17b89c
	adrp	x8, #2781184
	ldr	x1, [x8, #3184]  // sel new
	mov	x21, #0
	ldr	x0, [sp, #8]
	ldr	x23, [sp, #112]
	ldp	x25, x24, [sp, #40]
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x0, #2621440  // str "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0432 \u043f\u0430\u043f\u043a\u0443"
	add	x0, x0, #2336
	mov	x21, x19
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2789376
	ldr	x20, [x8, #760]  // sel setValue:forKey:
	mov	x21, x19
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	ldr	x3, [sp, #104]
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2428928
	ldr	x8, [x8, #768]
	str	x8, [sp, #192]
	str	d8, [sp, #200]
	adr	x8, #28700
	nop
	adrp	x9, #2494464
	add	x9, x9, #2752
	stp	x8, x9, [sp, #208]
	add	x0, sp, #232
	bl	imp_objc_retain
	str	x0, [sp, #224]
	adrp	x8, #2781184
	ldr	x1, [x8, #3992]  // sel copy
	add	x0, sp, #192
	mov	x21, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x21, x19
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	ldr	x3, [sp, #88]
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x8, [sp, #96]
	cbz	x8, L17b7a0
	adrp	x8, #2805760
	ldr	x0, [x8, #2664]
	adrp	x8, #2781184
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	adrp	x2, #2564096  // str "folder.badge.plus"
	add	x2, x2, #2240
	mov	x21, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x21, x19
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	ldr	x3, [sp, #96]
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L17b7a0:
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x22, [sp, #16]
	b	L17b910
L17b7b0:
	mov	x19, #0
L17b7b4:
	ldr	x23, [sp, #112]
	ldp	x25, x24, [sp, #40]
L17b7bc:
	add	x0, sp, #232
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x20, [sp, #32]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L17b850
	adrp	x8, #5033984
	ldr	x0, [x8, #1016]
	str	xzr, [x8, #1016]
	bl	imp_objc_release
	adrp	x8, #2785280
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	cmp	x0, #3
	mov	w8, #3
	csel	x3, x0, x8, lo
	adrp	x8, #2789376
	ldr	x1, [x8, #72]  // sel insertObject:atIndex:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	w21, #0
	b	L17b854
L17b850:
	mov	w21, #1
L17b854:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x19, [sp, #56]
	cbz	w21, L17b010
L17b88c:
	mov	x0, x23
	bl	imp_objc_retain
	mov	x20, x0
	b	L17b010
L17b89c:
	adrp	x8, #5033984
	ldrb	w9, [x8, #1056]
	tbz	w9, #0, L17b8b8
L17b8a8:
	mov	x19, #0
	ldr	x23, [sp, #112]
	ldr	x22, [sp, #16]
	b	L17b90c
L17b8b8:
	mov	w9, #1
	strb	w9, [x8, #1056]
	adrp	x8, #2805760
	ldr	x19, [x8, #2560]
	ldr	x0, [sp, #8]
	bl	imp_NSStringFromClass
	ldr	x22, [sp, #16]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2781184
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2621440  // str "chat folders: menu entry %@ not understood"
	add	x2, x2, #2528
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x19, #0
	ldr	x23, [sp, #112]
L17b90c:
	ldp	x25, x24, [sp, #40]
L17b910:
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	b	L17b7bc
L17b92c:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L17b988
	bl	imp_objc_begin_catch
	mov	x0, x21
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L17b8a8
	b	L17b988
	b	L17b988
	b	L17b988
	b	L17b988
	b	L17b988
	b	L17b988
	b	L17b988
	b	L17b988
	b	L17b978
	b	L17b988
	b	L17b988
L17b978:
	str	x19, [sp, #56]
	b	L17b988
	b	L17b988
	b	L17b988
L17b988:
	cmp	w1, #1
	b.ne	L17b9a4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	ldr	x19, [sp, #56]
	ldr	x23, [sp, #112]
	b	L17b88c
L17b9a4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 17b9ac   
sub_17b9ac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	mov	w1, #0
	bl	sub_182cb4
L17b9c8:
	adrp	x8, #5033984
	ldr	x2, [x8, #952]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L17b9c8

// @function 17b9f0   
sub_17b9f0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	mov	w1, #1
	bl	sub_182cb4
L17ba14:
	adrp	x8, #5033984
	ldr	x3, [x8, #960]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x3
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L17ba14

// @function 17ba44   
sub_17ba44:
	stp	d15, d14, [sp, #-160]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	sub	sp, sp, #2672
	mov	x19, x0
	adrp	x8, #2428928
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #5033984
	ldr	x8, [x8, #968]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #2785280
	ldr	x1, [x8, #1280]  // sel window
	str	x0, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L17e064
	adrp	x0, #5033984
	add	x0, x0, #904
	ldr	x1, [sp, #96]
	bl	imp_objc_storeWeak
	adrp	x8, #2805760
	ldr	x0, [x8, #3072]
	adrp	x8, #2781184
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2781184
	ldr	x19, [x8, #2936]  // sel isKindOfClass:
	ldr	x0, [sp, #96]
	mov	x1, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L17bb2c
	adrp	x8, #2781184
	ldr	x1, [x8, #2968]  // sel contentView
	ldr	x0, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	bl	imp_objc_release
	b	L17bb38
L17bb2c:
	ldr	x0, [sp, #96]
	bl	imp_objc_retain
	mov	x20, x0
L17bb38:
	movi	v0.16b, #0
	str	q0, [sp, #1088]
	str	q0, [sp, #1072]
	str	q0, [sp, #1056]
	str	q0, [sp, #1040]
	adrp	x8, #2785280
	ldr	x1, [x8, #1304]  // sel subviews
	stp	x1, x20, [sp, #72]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2781184
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #1040
	add	x3, sp, #2272
	str	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x22, #2805760
	cbz	x0, L17bc0c
	ldr	x8, [sp, #1056]
	ldr	x23, [x8]
L17bb98:
	mov	x24, #0
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L17bba4:
	ldr	x8, [sp, #1056]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L17bbbc
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L17bbbc:
	ldr	x8, [sp, #1048]
	ldr	x21, [x8, x24, lsl #3]
	ldr	x0, [x22, #2688]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L17bc18
	add	x24, x24, #1
	cmp	x25, x24
	b.ne	L17bba4
	add	x2, sp, #1040
	add	x3, sp, #2272
	mov	x0, x20
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L17bb98
L17bc0c:
	mov	x0, x20
	bl	imp_objc_release
	b	L17bc34
L17bc18:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	str	x21, [sp, #264]
	cbnz	x21, L17bd14
L17bc34:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #1008]
	stp	q0, q0, [sp, #976]
	ldr	x0, [sp, #96]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #976
	add	x3, sp, #2144
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L17bcec
	ldr	x8, [sp, #992]
	ldr	x23, [x8]
L17bc78:
	mov	x24, #0
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L17bc84:
	ldr	x8, [sp, #992]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L17bc9c
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L17bc9c:
	ldr	x8, [sp, #984]
	ldr	x21, [x8, x24, lsl #3]
	ldr	x0, [x22, #2688]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L17bcf8
	add	x24, x24, #1
	cmp	x25, x24
	b.ne	L17bc84
	add	x2, sp, #976
	add	x3, sp, #2144
	mov	x0, x20
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L17bc78
L17bcec:
	mov	x0, x20
	bl	imp_objc_release
	b	L17c188
L17bcf8:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	str	x21, [sp, #264]
	cbz	x21, L17c188
L17bd14:
	adrp	x8, #2781184
	ldr	x1, [x8, #3008]  // sel bounds
	ldr	x0, [sp, #264]
	str	x1, [sp, #88]
	bl	imp_objc_msgSend
	fmov	d0, #20.00000000
	fcmp	d3, d0
	b.mi	L17e054
	bl	sub_17e7f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	adrp	x8, #5033984
	ldr	x0, [x8, #896]
	cbz	x0, L17bd78
	bl	sub_17e8dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbnz	x20, L17bd78
	adrp	x8, #5033984
	ldr	x0, [x8, #896]
	str	xzr, [x8, #896]
	bl	imp_objc_release
L17bd78:
	adrp	x0, #2621440  // str "_TtC17TikTokIMImplSwift20DMInboxFilterTabCell"
	add	x0, x0, #1216
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x8, #2805760
	ldr	x0, [x8, #2784]
	adrp	x8, #2781184
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #912]
	stp	q0, q0, [sp, #944]
	adrp	x8, #2785280
	ldr	x1, [x8, #1872]  // sel visibleCells
	ldr	x0, [sp, #264]
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #912
	add	x3, sp, #2016
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L17be7c
	ldr	x8, [sp, #928]
	ldr	x24, [x8]
L17bdf8:
	mov	x25, #0
	adrp	x8, #2781184
	ldr	x22, [x8, #3936]  // sel addObject:
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L17be0c:
	ldr	x8, [sp, #928]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L17be24
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L17be24:
	ldr	x8, [sp, #920]
	ldr	x23, [x8, x25, lsl #3]
	cbz	x20, L17be44
	mov	x0, x23
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L17be54
L17be44:
	ldr	x0, [sp, #272]
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
L17be54:
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L17be0c
	add	x2, sp, #912
	add	x3, sp, #2016
	mov	x0, x21
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L17bdf8
L17be7c:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2428928
	ldr	x8, [x8, #760]
	str	x8, [sp, #872]
	nop
	ldr	d0, #936028
	str	d0, [sp, #880]
	adr	x8, #29904
	nop
	adrp	x9, #2510848
	add	x9, x9, #1792
	str	x8, [sp, #888]
	str	x9, [sp, #896]
	ldr	x0, [sp, #264]
	bl	imp_objc_retain
	str	x0, [sp, #264]
	str	x0, [sp, #904]
	adrp	x8, #2785280
	ldr	x1, [x8, #560]  // sel sortUsingComparator:
	add	x2, sp, #872
	ldr	x0, [sp, #272]
	bl	imp_objc_msgSend
	adrp	x8, #2781184
	ldr	x1, [x8, #3520]  // sel count
	ldr	x0, [sp, #272]
	str	x1, [sp, #128]
	bl	imp_objc_msgSend
	cbz	x0, L17e03c
	adrp	x8, #2781184
	ldr	x1, [x8, #3560]  // sel firstObject
	ldr	x0, [sp, #272]
	str	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #2801664
	ldr	x1, [x8, #168]  // sel indexPathForCell:
	ldr	x0, [sp, #264]
	str	x1, [sp, #256]
	str	x2, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2781184
	ldr	x1, [x8, #3584]  // sel item
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2805760
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #800]
	stp	q0, q0, [sp, #832]
	ldr	x0, [sp, #272]
	bl	imp_objc_retain
	add	x2, sp, #800
	add	x3, sp, #1888
	str	x0, [sp, #240]
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L17c190
	str	xzr, [sp, #280]
	ldr	x8, [sp, #816]
	ldr	x26, [x8]
	fmov	d8, xzr
L17bfa4:
	mov	x27, #0
	adrp	x8, #2781184
	ldr	x22, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2785280
	ldr	x9, [x8, #1648]  // sel textColor
	adrp	x8, #2781184
	ldr	x24, [x8, #3936]  // sel addObject:
	nop
	ldr	x8, [x8, #3280]
	stp	x8, x9, [sp, #200]
	adrp	x8, #2785280
	ldr	x9, [x8, #1608]  // sel font
	adrp	x8, #2781184
	ldr	x8, [x8, #2984]  // sel layer
	stp	x8, x9, [sp, #224]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
	adrp	x8, #2789376
	ldr	x8, [x8, #1080]  // sel cornerRadius
	str	x8, [sp, #216]
L17bff4:
	ldr	x8, [sp, #816]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L17c00c
	ldr	x0, [sp, #240]
	bl	imp_objc_enumerationMutation
L17c00c:
	ldr	x8, [sp, #808]
	ldr	x23, [x8, x27, lsl #3]
	str	xzr, [sp, #792]
	add	x1, sp, #792
	mov	x0, x23
	bl	sub_183434
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #792]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2822144
	ldr	x1, [x8, #3536]
	mov	x0, x23
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L17c074
	mov	x0, x23
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L17c084
L17c074:
	mov	x0, x19
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
L17c084:
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x25, x0
	bl	imp_objc_release
	cbz	x25, L17c0ac
	ldr	x0, [sp, #248]
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	b	L17c0e0
L17c0ac:
	adrp	x8, #2801664
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #248]
	mov	x1, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L17c0e0:
	ldr	x8, [sp, #280]
	cbnz	x8, L17c104
	cbz	x19, L17c104
	mov	x0, x19
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]
L17c104:
	fcmp	d8, #0.0
	b.ne	L17c13c
	cbz	x20, L17c13c
	mov	x0, x20
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
L17c13c:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L17bff4
	add	x2, sp, #800
	add	x3, sp, #1888
	ldr	x0, [sp, #240]
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L17bfa4
	b	L17c198
L17c188:
	str	xzr, [sp, #264]
	b	L17e054
L17c190:
	str	xzr, [sp, #280]
	fmov	d8, xzr
L17c198:
	ldr	x19, [sp, #240]
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #752]
	stp	q0, q0, [sp, #720]
	mov	x0, x19
	bl	imp_objc_retain
	add	x2, sp, #720
	add	x3, sp, #1760
	str	x0, [sp, #192]
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L17c248
	ldr	x8, [sp, #736]
	ldr	x21, [x8]
L17c1dc:
	mov	x22, #0
	adrp	x8, #2793472
	ldr	x19, [x8, #848]  // sel isSelected
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L17c1f0:
	ldr	x8, [sp, #736]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L17c208
	ldr	x0, [sp, #192]
	bl	imp_objc_enumerationMutation
L17c208:
	ldr	x8, [sp, #728]
	ldr	x20, [x8, x22, lsl #3]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L17c254
	add	x22, x22, #1
	cmp	x23, x22
	b.ne	L17c1f0
	add	x2, sp, #720
	add	x3, sp, #1760
	ldr	x0, [sp, #192]
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L17c1dc
L17c248:
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	b	L17c26c
L17c254:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	cbnz	x19, L17c318
L17c26c:
	adrp	x8, #2797568
	ldr	x1, [x8, #176]  // sel indexPathsForSelectedItems
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L17c2d4
	adrp	x8, #2797568
	ldr	x1, [x8, #184]  // sel cellForItemAtIndexPath:
	ldr	x0, [sp, #264]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	bl	imp_objc_release
	b	L17c2d8
L17c2d4:
	mov	x20, #0
L17c2d8:
	adrp	x8, #2777088
	ldr	x1, [x8, #3928]  // sel containsObject:
	ldr	x0, [sp, #192]
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L17c300
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x20
	b	L17c304
L17c300:
	mov	x21, #0
L17c304:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x21
L17c318:
	adrp	x8, #5029888
	ldr	x8, [x8, #896]
	str	x19, [sp, #152]
	cmp	x19, #0
	ccmp	x8, #0, #0, ne
	b.ne	L17c608
	ldr	x0, [sp, #192]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	L17c600
	movi	v0.16b, #0
	stp	q0, q0, [sp, #688]
	stp	q0, q0, [sp, #656]
	ldr	x0, [sp, #192]
	bl	imp_objc_retain
	add	x2, sp, #656
	add	x3, sp, #1632
	str	x0, [sp, #216]
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L17c5f4
	ldr	x8, [sp, #672]
	ldr	x8, [x8]
	str	x8, [sp, #224]
L17c380:
	mov	x22, #0
	adrp	x8, #2777088
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2781184
	ldr	x9, [x8, #3832]  // sel null
	nop
	ldr	x10, [x8, #1536]
	nop
	ldr	x8, [x8, #1648]
	stp	x8, x10, [sp, #200]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x8, x9, [sp, #232]
L17c3b4:
	ldr	x8, [sp, #672]
	ldr	x8, [x8]
	ldr	x9, [sp, #224]
	cmp	x8, x9
	b.eq	L17c3d0
	ldr	x0, [sp, #216]
	bl	imp_objc_enumerationMutation
L17c3d0:
	ldr	x8, [sp, #664]
	ldr	x28, [x8, x22, lsl #3]
	str	xzr, [sp, #648]
	add	x1, sp, #648
	mov	x0, x28
	bl	sub_183434
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [sp, #648]
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #2822144
	ldr	x1, [x8, #3536]
	mov	x0, x28
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L17c488
	mov	x0, x23
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2801664
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x24, x0
	b.eq	L17c4cc
	mov	x0, x23
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	b	L17c4d0
L17c488:
	mov	x0, x26
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x25, x0
	mov	x24, x0
	b	L17c554
L17c4cc:
	mov	x19, #0
L17c4d0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2801664
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x25, x0
	b.eq	L17c548
	mov	x0, x23
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x24, x0
	bl	imp_objc_release
	b	L17c54c
L17c548:
	mov	x24, #0
L17c54c:
	mov	x0, x20
	bl	imp_objc_release
L17c554:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x8, [sp, #152]
	cmp	x8, x28
	adrp	x8, #5029888
	add	x8, x8, #1080
	adrp	x9, #5029888
	add	x9, x9, #1064
	csel	x0, x9, x8, eq
	adrp	x8, #5029888
	add	x8, x8, #1088
	adrp	x9, #5029888
	add	x9, x9, #1072
	csel	x20, x9, x8, eq
	mov	x1, x19
	bl	imp_objc_storeStrong
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_storeStrong
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	add	x22, x22, #1
	ldr	x8, [sp, #232]
	cmp	x8, x22
	b.ne	L17c3b4
	add	x2, sp, #656
	add	x3, sp, #1632
	ldr	x0, [sp, #216]
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L17c380
L17c5f4:
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	b	L17c8b4
L17c600:
	adrp	x8, #5029888
	ldr	x8, [x8, #896]
L17c608:
	cbnz	x8, L17c8b4
	ldr	x0, [sp, #192]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	L17c8b4
	ldr	x0, [sp, #248]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x21, #0
	cbz	x0, L17c750
	mov	x19, #0
	mov	x22, #-1
L17c63c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #688]
	stp	q0, q0, [sp, #656]
	ldr	x0, [sp, #248]
	bl	imp_objc_retain
	mov	x20, x0
	add	x2, sp, #656
	add	x3, sp, #1632
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	stp	x22, x21, [sp, #232]
	mov	x25, #0
	cbz	x0, L17c71c
	ldr	x8, [sp, #672]
	ldr	x28, [x8]
L17c67c:
	mov	x26, #0
	adrp	x8, #2777088
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2781184
	ldr	x22, [x8, #904]  // sel isEqual:
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L17c698:
	ldr	x8, [sp, #672]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L17c6b0
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L17c6b0:
	ldr	x8, [sp, #664]
	ldr	x23, [x8, x26, lsl #3]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	add	x25, x25, x23
	add	x26, x26, #1
	cmp	x27, x26
	b.ne	L17c698
	add	x2, sp, #656
	add	x3, sp, #1632
	mov	x0, x20
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L17c67c
L17c71c:
	mov	x0, x20
	bl	imp_objc_release
	cmp	x25, #1
	ldp	x22, x21, [sp, #232]
	cinc	x21, x21, eq
	csel	x22, x19, x22, eq
	mov	x0, x20
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	add	x19, x19, #1
	cmp	x19, x0
	b.lo	L17c63c
	b	L17c754
L17c750:
	mov	x22, #-1
L17c754:
	ldr	x0, [sp, #192]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	cbz	x0, L17c8b4
	mov	x26, x21
	mov	x27, x22
	mov	x19, #0
	adrp	x8, #2777088
	ldr	x20, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2781184
	ldr	x21, [x8, #1536]  // sel backgroundColor
	nop
	ldr	x22, [x8, #1648]
	adrp	x28, #5029888
L17c78c:
	ldr	x0, [sp, #192]
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	xzr, [sp, #648]
	add	x1, sp, #648
	bl	sub_183434
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [sp, #648]
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	cmp	x26, #1
	b.ne	L17c824
	cmp	x27, x19
	b.ne	L17c824
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x28, #1064]
	str	x0, [x28, #1064]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	adrp	x25, #5029888
	add	x25, x25, #1072
	b	L17c878
L17c824:
	cmp	x27, x19
	b.ne	L17c838
	adrp	x8, #5029888
	ldr	x8, [x8, #1088]
	cbnz	x8, L17c88c
L17c838:
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #5029888
	ldr	x8, [x9, #1080]
	str	x0, [x9, #1080]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	adrp	x25, #5029888
	add	x25, x25, #1088
L17c878:
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x25]
	str	x0, [x25]
	mov	x0, x8
	bl	imp_objc_release
L17c88c:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	add	x19, x19, #1
	cmp	x19, x0
	b.lo	L17c78c
L17c8b4:
	adrp	x8, #2797568
	ldr	x1, [x8, #176]  // sel indexPathsForSelectedItems
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2424832
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	str	x0, [sp, #232]
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #608]
	stp	q0, q0, [sp, #576]
	ldr	x0, [sp, #192]
	bl	imp_objc_retain
	add	x2, sp, #576
	add	x3, sp, #1504
	str	x0, [sp, #224]
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	fmov	d15, #1.00000000
	cbz	x0, L17cae8
	ldr	x8, [sp, #592]
	ldr	x24, [x8]
	nop
	ldr	d10, #933188
	nop
	ldr	d11, #933380
L17c940:
	mov	x27, #0
	adrp	x8, #2777088
	ldr	x8, [x8, #3928]  // sel containsObject:
	str	x8, [sp, #240]
	adrp	x8, #2793472
	ldr	x23, [x8, #848]  // sel isSelected
	nop
	ldr	x9, [x8, #864]
	adrp	x8, #2777088
	ldr	x25, [x8, #2968]  // sel contentView
	adrp	x8, #2781184
	ldr	x26, [x8, #1472]  // sel alpha
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
	nop
	ldr	x8, [x8, #32]
	stp	x9, x8, [sp, #208]
L17c984:
	ldr	x8, [sp, #592]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L17c99c
	ldr	x0, [sp, #224]
	bl	imp_objc_enumerationMutation
L17c99c:
	ldr	x8, [sp, #584]
	ldr	x28, [x8, x27, lsl #3]
	ldp	x1, x0, [sp, #256]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L17c9d4
	ldp	x0, x1, [sp, #232]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	b	L17c9d8
L17c9d4:
	mov	w21, #0
L17c9d8:
	adrp	x8, #5029888
	ldr	x8, [x8, #896]
	cbz	x8, L17ca04
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L17ca04
	mov	x0, x28
	ldr	x1, [sp, #208]
	mov	w2, #0
	bl	imp_objc_msgSend
L17ca04:
	adrp	x8, #5029888
	ldr	x8, [x8, #896]
	adrp	x9, #5029888
	ldr	x9, [x9, #1088]
	cmp	x9, #0
	ccmp	x8, #0, #4, eq
	fcsel	d9, d10, d15, ne
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	fabd	d12, d0, d9
	mov	x0, x20
	bl	imp_objc_release
	fcmp	d12, d11
	b.le	L17ca84
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #216]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	L17cab8
L17ca84:
	adrp	x8, #5029888
	ldr	x8, [x8, #896]
	cbnz	x8, L17cab8
	eor	w8, w21, #0x1
	tbnz	w8, #0, L17cab8
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L17cab8
	mov	x0, x28
	ldr	x1, [sp, #208]
	mov	w2, #1
	bl	imp_objc_msgSend
L17cab8:
	mov	x0, x19
	bl	imp_objc_release
	add	x27, x27, #1
	cmp	x22, x27
	b.ne	L17c984
	add	x2, sp, #576
	add	x3, sp, #1504
	ldr	x0, [sp, #224]
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L17c940
L17cae8:
	ldr	x19, [sp, #224]
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #544]
	stp	q0, q0, [sp, #512]
	mov	x0, x19
	bl	imp_objc_retain
	add	x2, sp, #512
	add	x3, sp, #1376
	str	x0, [sp, #216]
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L17cfac
	ldr	x8, [sp, #528]
	ldr	x8, [x8]
	str	x8, [sp, #232]
L17cb38:
	mov	x21, #0
	adrp	x8, #2777088
	ldr	x8, [x8, #3632]  // sel objectAtIndexedSubscript:
	str	x8, [sp, #240]
	adrp	x8, #2781184
	ldr	x8, [x8, #904]  // sel isEqual:
	str	x8, [sp, #224]
	adrp	x8, #2781184
	ldr	x9, [x8, #1648]  // sel textColor
	nop
	ldr	x10, [x8, #1536]
	nop
	ldr	x8, [x8, #3832]
	stp	x9, x8, [sp, #184]
	adrp	x8, #2777088
	ldr	x8, [x8, #2768]  // sel arrayWithObjects:count:
	stp	x8, x10, [sp, #136]
	adrp	x8, #2777088
	ldr	x9, [x8, #2976]  // sel setBackgroundColor:
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #256]
	adrp	x8, #2777088
	ldr	x8, [x8, #3072]  // sel setTextColor:
	stp	x8, x9, [sp, #200]
L17cb9c:
	ldr	x8, [sp, #528]
	ldr	x8, [x8]
	ldr	x9, [sp, #232]
	cmp	x8, x9
	b.eq	L17cbb8
	ldr	x0, [sp, #216]
	bl	imp_objc_enumerationMutation
L17cbb8:
	ldr	x8, [sp, #520]
	ldr	x20, [x8, x21, lsl #3]
	str	xzr, [sp, #504]
	add	x1, sp, #504
	mov	x0, x20
	bl	sub_183434
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [sp, #504]
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #2822144
	ldr	x1, [x8, #3536]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #5029888
	ldr	x8, [x8, #1072]
	cbz	x8, L17cc50
	cbz	x26, L17ccfc
	mov	x0, x26
	ldr	x1, [sp, #240]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #5029888
	ldr	x2, [x8, #1072]
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	b	L17cc54
L17cc50:
	mov	w19, #0
L17cc54:
	adrp	x8, #5029888
	ldr	x8, [x8, #896]
	cbz	x8, L17cc80
	adrp	x8, #5029888
	ldr	x8, [x8, #1088]
	cmp	x8, #0
	cset	w8, ne
	and	w8, w19, w8
	tbz	w8, #0, L17cf68
	cbnz	x26, L17cf40
	b	L17cd54
L17cc80:
	cbz	x26, L17cf68
	mov	x0, x26
	ldr	x1, [sp, #240]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2801664
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x19, x0
	b.eq	L17cd84
	mov	x0, x26
	ldr	x1, [sp, #240]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x28
	ldr	x1, [sp, #208]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	b	L17cd94
L17ccfc:
	mov	x0, x23
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #5029888
	ldr	x2, [x8, #1072]
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #5029888
	ldr	x8, [x8, #896]
	cbz	x8, L17cf68
	adrp	x8, #5029888
	ldr	x8, [x8, #1088]
	cmp	x8, #0
	cset	w8, ne
	and	w8, w22, w8
	tbz	w8, #0, L17cf68
L17cd54:
	adrp	x8, #2822144
	ldr	x22, [x8, #3536]
	mov	x0, x28
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L17ce58
	str	wzr, [sp, #168]
	mov	x8, x19
	b	L17ce80
L17cd84:
	mov	x0, x28
	ldr	x1, [sp, #208]
	mov	x2, #0
	bl	imp_objc_msgSend
L17cd94:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	ldr	x1, [sp, #240]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2801664
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x19, x0
	b.eq	L17ce1c
	mov	x0, x26
	ldr	x1, [sp, #240]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	ldr	x1, [sp, #200]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	b	L17ce2c
L17ce1c:
	mov	x0, x23
	ldr	x1, [sp, #200]
	mov	x2, #0
	bl	imp_objc_msgSend
L17ce2c:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2822144
	ldr	x1, [x8, #3536]
	mov	x0, x20
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L17cf68
L17ce58:
	adrp	x8, #2801664
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	w8, #1
	str	w8, [sp, #168]
	str	x0, [sp, #112]
	mov	x8, x0
L17ce80:
	str	x8, [sp, #1360]
	mov	x0, x23
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L17ceac
	mov	w25, #0
	mov	x8, x27
	b	L17ced0
L17ceac:
	adrp	x8, #2801664
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	w25, #1
	str	x0, [sp, #104]
	mov	x8, x0
L17ced0:
	str	x8, [sp, #1368]
	adrp	x8, #2801664
	ldr	x0, [x8, #2592]
	add	x2, sp, #1360
	ldr	x1, [sp, #136]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x24
	bl	imp_objc_release
	cbz	w25, L17cf20
	ldr	x0, [sp, #104]
	bl	imp_objc_release
L17cf20:
	mov	x0, x27
	bl	imp_objc_release
	ldr	w8, [sp, #168]
	cbz	w8, L17cf38
	ldr	x0, [sp, #112]
	bl	imp_objc_release
L17cf38:
	mov	x0, x19
	bl	imp_objc_release
L17cf40:
	adrp	x8, #5029888
	ldr	x2, [x8, #1080]
	mov	x0, x28
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	adrp	x8, #5029888
	ldr	x2, [x8, #1088]
	mov	x0, x23
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
L17cf68:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	add	x21, x21, #1
	ldr	x8, [sp, #256]
	cmp	x8, x21
	b.ne	L17cb9c
	add	x2, sp, #512
	add	x3, sp, #1376
	ldr	x0, [sp, #216]
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L17cb38
L17cfac:
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	adrp	x20, #2822144
	ldr	x1, [x20, #3544]
	ldr	x0, [sp, #264]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbnz	x0, L17d004
	adrp	x8, #2801664
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x20, #3544]
	ldr	x0, [sp, #264]
	mov	x2, x19
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L17d004:
	mov	x0, x19
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x20, x0
	ldp	x0, x1, [sp, #120]
	bl	imp_objc_msgSend
	cmp	x20, x0
	b.ls	L17d090
	adrp	x8, #2777088
	ldr	x20, [x8, #1448]  // sel lastObject
	nop
	ldr	x21, [x8, #1248]
	nop
	ldr	x22, [x8, #1456]
L17d03c:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x23, x0
	ldp	x0, x1, [sp, #120]
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.hi	L17d03c
L17d090:
	mov	x0, x19
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x20, x0
	ldp	x0, x1, [sp, #120]
	bl	imp_objc_msgSend
	cmp	x20, x0
	b.hs	L17d228
	adrp	x8, #2777088
	ldr	x8, [x8, #48]  // sel buttonWithType:
	str	x8, [sp, #256]
	adrp	x8, #2420736
	ldr	x8, [x8, #840]
	ldr	x9, [x8]
	adrp	x8, #2772992
	ldr	x8, [x8, #2984]  // sel layer
	stp	x9, x8, [sp, #232]
	adrp	x8, #2772992
	ldr	x9, [x8, #3000]  // sel setCornerCurve:
	adrp	x8, #2777088
	ldr	x8, [x8, #1704]  // sel setContentEdgeInsets:
	stp	x8, x9, [sp, #216]
	adrp	x8, #2793472
	ldr	x25, [x8, #192]  // sel tap:
	adrp	x8, #2777088
	ldr	x26, [x8, #80]  // sel addTarget:action:forControlEvents:
	adrp	x8, #2793472
	ldr	x27, [x8, #200]  // sel hold:
	adrp	x8, #2777088
	ldr	x28, [x8, #3880]  // sel initWithTarget:action:
	nop
	ldr	x20, [x8, #3896]
	adrp	x8, #2772992
	ldr	x21, [x8, #3936]  // sel addObject:
	fmov	d9, #14.00000000
	adrp	x24, #2801664
L17d120:
	adrp	x8, #2801664
	ldr	x0, [x8, #376]
	ldr	x1, [sp, #256]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldp	x1, x2, [sp, #224]
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	fmov	d0, xzr
	fmov	d2, xzr
	mov	x0, x22
	ldr	x1, [sp, #216]
	mov	v1.16b, v9.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	ldr	x0, [x24, #384]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x26
	mov	x3, x25
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x8, #2797568
	ldr	x0, [x8, #3344]
	bl	imp_objc_alloc
	mov	x23, x0
	ldr	x0, [x24, #384]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x28
	mov	x3, x27
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x22, x0
	ldp	x0, x1, [sp, #120]
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.lo	L17d120
L17d228:
	adrp	x8, #2781184
	ldr	x21, [x8, #56]  // sel center
	ldr	x0, [sp, #64]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	v12.16b, v2.16b
	adrp	x8, #2772992
	ldr	x20, [x8, #3720]  // sel transform
	ldr	x0, [sp, #64]
	cbz	x0, L17d278
	add	x8, sp, #448
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	d10, [sp, #480]
	ldr	x0, [sp, #64]
	b	L17d288
L17d278:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #464]
	str	q0, [sp, #448]
	fmov	d10, xzr
L17d288:
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v13.16b, v1.16b
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	v14.16b, v3.16b
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	str	d2, [sp, #256]
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	v11.16b, v3.16b
	fmov	d0, #-0.50000000
	fmul	d1, d12, d0
	fadd	d1, d9, d1
	fsub	d1, d1, d10
	str	d1, [sp, #24]
	fmul	d0, d14, d0
	fadd	d0, d13, d0
	str	d0, [sp, #240]
	adrp	x25, #2801664
	ldr	x0, [x25, #392]
	adrp	x8, #2793472
	ldr	x21, [x8, #208]  // sel indexPathForItem:inSection:
	mov	x1, x21
	mov	x2, #0
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2793472
	ldr	x1, [x8, #216]  // sel numberOfSections
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	L17d3cc
	adrp	x8, #2793472
	ldr	x1, [x8, #224]  // sel numberOfItemsInSection:
	ldr	x0, [sp, #264]
	mov	x2, #0
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	L17d3cc
	adrp	x8, #2793472
	ldr	x1, [x8]  // sel collectionViewLayout
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2793472
	ldr	x1, [x8, #232]  // sel layoutAttributesForItemAtIndexPath:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cbz	x23, L17d3d0
	adrp	x8, #2777088
	ldr	x24, [x8, #160]  // sel frame
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d2, d15
	b.le	L17d3d0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	str	d0, [sp, #24]
	str	d1, [sp, #240]
	str	d2, [sp, #256]
	mov	v11.16b, v3.16b
	b	L17d3d0
L17d3cc:
	mov	x23, #0
L17d3d0:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L17d3e0:
	adrp	x8, #2793472
	ldr	x1, [x8, #224]  // sel numberOfItemsInSection:
	ldr	x0, [sp, #264]
	mov	x2, #0
	bl	imp_objc_msgSend
	fmov	d9, #-1.00000000
	cmp	x0, #2
	b.lt	L17d4ac
	adrp	x8, #2793472
	ldr	x1, [x8]  // sel collectionViewLayout
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x25, #392]
	mov	x1, x21
	mov	w2, #1
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2793472
	ldr	x1, [x8, #232]  // sel layoutAttributesForItemAtIndexPath:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x21, L17d4b0
	adrp	x8, #2777088
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x21
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinX
	mov	v12.16b, v0.16b
	ldr	d0, [sp, #24]
	ldr	d1, [sp, #240]
	ldr	d2, [sp, #256]
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMaxX
	fsub	d9, d12, d0
	b	L17d4b0
L17d4ac:
	mov	x21, #0
L17d4b0:
	fmov	d0, #24.00000000
	fcmp	d9, d0
	fmov	d0, xzr
	fccmp	d9, d0, #8, ls
	fmov	d0, #8.00000000
	fcsel	d9, d9, d0, ge
	mov	x0, x21
	bl	imp_objc_release
L17d4d0:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #384]
	ldr	x0, [sp, #264]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #384
	add	x3, sp, #1232
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L17d5c8
	ldr	x8, [sp, #400]
	ldr	x24, [x8]
	adrp	x25, #2772992
	adrp	x26, #2420736
	ldr	x26, [x26, #144]
L17d520:
	mov	x27, #0
	ldr	x22, [x25, #3712]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L17d530:
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L17d548
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L17d548:
	ldr	x8, [sp, #392]
	ldr	x23, [x8, x27, lsl #3]
	cbz	x23, L17d568
	add	x8, sp, #336
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	b	L17d574
L17d568:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #352]
	str	q0, [sp, #336]
L17d574:
	add	x0, sp, #336
	bl	imp_CGAffineTransformIsIdentity
	tbnz	w0, #0, L17d5a0
	ldp	q0, q1, [x26]
	stp	q0, q1, [sp, #288]
	ldr	q0, [x26, #32]
	str	q0, [sp, #320]
	add	x2, sp, #288
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
L17d5a0:
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L17d530
	add	x2, sp, #384
	add	x3, sp, #1232
	mov	x0, x21
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L17d520
L17d5c8:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2797568
	ldr	x0, [x8, #2640]
	adrp	x8, #2772992
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2772992
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x8, x0
	mov	x0, x20
	mov	x20, x8
	bl	imp_objc_release
	fcmp	d11, #0.0
	mov	x8, #4629700416936869888
	fmov	d0, x8
	fcsel	d12, d11, d0, ne
	ldr	x8, [sp, #280]
	cbnz	x8, L17d65c
	adrp	x8, #2797568
	ldr	x0, [x8, #3112]
	adrp	x8, #2420736
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2777088
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #15.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]
L17d65c:
	adrp	x8, #2797568
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]
	mov	x0, x19
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	fmov	d0, #0.50000000
	adrp	x10, #2772992
	cbz	x0, L17db04
	mov	x21, #0
	adrp	x8, #2772992
	ldr	x23, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2777088
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #2793472
	ldr	x9, [x8, #240]  // sel setFolderID:
	nop
	ldr	x8, [x8, #32]
	stp	x8, x9, [sp, #224]
	adrp	x8, #2777088
	ldr	x9, [x8, #904]  // sel isEqual:
	nop
	ldr	x8, [x8, #1688]
	stp	x8, x9, [sp, #208]
	adrp	x8, #2777088
	ldr	x9, [x8, #56]  // sel setTitle:forState:
	adrp	x8, #2772992
	ldr	x8, [x8, #3624]  // sel setAccessibilityLabel:
	stp	x8, x9, [sp, #192]
	adrp	x8, #2777088
	ldr	x8, [x8, #64]  // sel titleLabel
	str	x8, [sp, #184]
	adrp	x8, #2772992
	ldr	x9, [x8, #3056]  // sel setFont:
	adrp	x8, #2789376
	ldr	x11, [x8, #856]  // sel labelColor
	adrp	x8, #2777088
	ldr	x8, [x8, #24]  // sel colorWithWhite:alpha:
	str	x8, [sp, #16]
	adrp	x8, #2772992
	ldr	x8, [x8, #4024]  // sel colorWithAlphaComponent:
	stp	x8, x11, [sp, #40]
	adrp	x8, #2777088
	ldr	x8, [x8, #112]  // sel setTitleColor:forState:
	stp	x8, x9, [sp, #160]
	adrp	x8, #2772992
	ldr	x9, [x8, #2976]  // sel setBackgroundColor:
	fmul	d0, d12, d0
	fcmp	d8, #0.0
	fcsel	d13, d8, d0, gt
	nop
	ldr	x8, [x8, #2984]
	stp	x8, x9, [sp, #136]
	adrp	x8, #2772992
	adrp	x9, #2777088
	ldr	x11, [x8, #2992]
	mov	x8, #4645744490609377280
	fmov	d14, x8
	ldr	x8, [x9, #1824]
	stp	x8, x11, [sp, #104]
	ldr	x8, [x10, #2744]
	str	x8, [sp, #88]
	fmov	d8, xzr
	nop
	ldr	d0, #929684
	str	d0, [sp, #32]
	nop
	ldr	d10, #931216
	nop
	ldr	d0, #930848
	str	d0, [sp, #8]
	adrp	x8, #2772992
	ldr	x28, [x8, #3936]  // sel addObject:
L17d790:
	mov	x0, x19
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [sp, #120]
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x22
	adrp	x2, #2600960  // str "id"
	add	x2, x2, #3264
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x27
	ldr	x1, [sp, #232]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #5025792
	ldr	x24, [x8, #896]
	mov	x0, x27
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	ldr	x1, [sp, #216]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #208]
	mov	x2, #0
	mov	x3, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #120]
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	adrp	x2, #2527232  // str "name"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x27
	ldr	x1, [sp, #200]
	mov	x2, x26
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	adrp	x2, #2527232  // str "name"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x27
	ldr	x1, [sp, #192]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #168]
	ldr	x2, [sp, #280]
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	tbz	w24, #0, L17d960
	adrp	x8, #5025792
	ldr	x24, [x8, #1072]
	cmp	x24, #0
	csel	x0, x20, x24, eq
	bl	imp_objc_retain
	mov	x25, x0
	cbz	x24, L17d97c
	adrp	x8, #5025792
	add	x8, x8, #1064
	b	L17d9e4
L17d960:
	adrp	x8, #5025792
	ldr	x0, [x8, #1088]
	cbz	x0, L17d9a8
	bl	imp_objc_retain
	mov	x24, x0
	mov	x25, x0
	b	L17d9dc
L17d97c:
	mov	x0, x20
	ldr	x1, [sp, #40]
	ldr	d0, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x26, x0
	bl	imp_objc_release
	mov	x24, x20
	b	L17d9f0
L17d9a8:
	adrp	x8, #2797568
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x25, x0
	bl	imp_objc_release
	adrp	x8, #5025792
	ldr	x8, [x8, #1088]
	cbz	x8, L17dad0
	mov	x24, x25
L17d9dc:
	adrp	x8, #5025792
	add	x8, x8, #1080
L17d9e4:
	ldr	x0, [x8]
	bl	imp_objc_retain
	mov	x26, x0
L17d9f0:
	mov	x0, x27
	ldr	x1, [sp, #160]
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #144]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #112]
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #104]
	mov	v0.16b, v14.16b
	mov	v1.16b, v12.16b
	bl	imp_objc_msgSend
	frintp	d0, d0
	fmin	d11, d0, d10
	adrp	x8, #2797568
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #88]
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [sp, #256]
	mov	x1, x28
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	fadd	d0, d9, d11
	fadd	d8, d8, d0
	add	x21, x21, #1
	cmp	x21, x0
	b.lo	L17d790
	b	L17db08
L17dad0:
	adrp	x8, #2797568
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #16]
	fmov	d0, #0.50000000
	ldr	d1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x26, x0
	bl	imp_objc_release
	mov	x24, x25
	b	L17d9f0
L17db04:
	fmov	d8, xzr
L17db08:
	mov	x0, x19
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	adrp	x10, #2777088
	adrp	x9, #2777088
	cbz	x0, L17dc3c
	mov	x21, #0
	ldr	d0, [sp, #24]
	fsub	d10, d0, d8
	adrp	x8, #2772992
	ldr	x22, [x8, #3632]  // sel objectAtIndexedSubscript:
	ldr	x23, [x10, #1408]
	nop
	ldr	x24, [x8, #3032]
	ldr	x25, [x9, #648]
	nop
	ldr	x26, [x8, #3120]
L17db4c:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	bl	imp_objc_release
	ldr	x8, [sp, #264]
	cmp	x28, x8
	b.eq	L17db9c
	ldr	x0, [sp, #264]
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
L17db9c:
	ldr	x0, [sp, #256]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v2.16b, v0.16b
	mov	x0, x27
	mov	x1, x26
	mov	v0.16b, v10.16b
	ldr	d1, [sp, #240]
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #256]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	add	x21, x21, #1
	fadd	d0, d9, d11
	fadd	d10, d10, d0
	cmp	x21, x0
	b.lo	L17db4c
L17dc3c:
	ldr	x0, [sp, #264]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2797568
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	adrp	x26, #2777088
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	movi	v0.16b, #0
	str	q0, [sp, #1168]
	str	q0, [sp, #1184]
	str	q0, [sp, #1200]
	str	q0, [sp, #1216]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #1168
	add	x3, sp, #2528
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x20, [sp, #240]
	adrp	x9, #2777088
	cbz	x0, L17dd58
	ldr	x8, [sp, #1184]
	ldr	x27, [x8]
L17dcbc:
	mov	x28, #0
	ldr	x23, [x9, #1408]
	adrp	x8, #2772992
	ldr	x24, [x8, #3936]  // sel addObject:
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L17dcd4:
	ldr	x8, [sp, #1184]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L17dcec
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L17dcec:
	ldr	x8, [sp, #1176]
	ldr	x25, [x8, x28, lsl #3]
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	cmp	x26, x21
	b.ne	L17dd28
	mov	x0, x22
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
L17dd28:
	add	x28, x28, #1
	cmp	x20, x28
	adrp	x26, #2777088
	b.ne	L17dcd4
	add	x2, sp, #1168
	add	x3, sp, #2528
	mov	x0, x19
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2777088
	cbnz	x0, L17dcbc
L17dd58:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	ldr	x20, [sp, #240]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	cmp	x24, x0
	b.hi	L17dec8
	mov	x0, x23
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x22
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x22
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x3, x0
	sub	x2, x24, x25
	adrp	x8, #2777088
	ldr	x1, [x8, #872]  // sel subarrayWithRange:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2789376
	ldr	x1, [x8, #1840]  // sel isEqualToArray:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w25, #0, L17dec8
	movi	v0.16b, #0
	str	q0, [sp, #1152]
	str	q0, [sp, #1136]
	str	q0, [sp, #1120]
	str	q0, [sp, #1104]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x24, x0
	add	x2, sp, #1104
	add	x3, sp, #2400
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L17deb8
	ldr	x8, [sp, #1120]
	ldr	x26, [x8]
	adrp	x27, #2777088
L17de54:
	mov	x20, #0
	ldr	x25, [x27, #1848]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L17de64:
	ldr	x8, [sp, #1120]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L17de7c
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L17de7c:
	ldr	x8, [sp, #1112]
	ldr	x2, [x8, x20, lsl #3]
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	add	x20, x20, #1
	cmp	x28, x20
	b.ne	L17de64
	add	x2, sp, #1104
	add	x3, sp, #2400
	mov	x0, x24
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L17de54
L17deb8:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x20, [sp, #240]
	adrp	x26, #2777088
L17dec8:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x22, #2818048
	ldr	x1, [x22, #3552]
	ldr	x0, [sp, #264]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [x26, #648]
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	fabd	d0, d9, d8
	fmov	d1, #0.50000000
	fcmp	d0, d1
	b.le	L17e004
	adrp	x8, #2781184
	ldr	x1, [x8, #3048]  // sel contentInset
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	mov	v13.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v14.16b, v2.16b
	mov	v12.16b, v3.16b
	adrp	x8, #2777088
	ldr	x21, [x8, #232]  // sel contentOffset
	ldr	x0, [sp, #264]
	mov	x1, x21
	bl	imp_objc_msgSend
	str	d0, [sp, #240]
	fsub	d0, d8, d9
	fadd	d11, d0, d10
	adrp	x8, #2781184
	ldr	x1, [x8, #1520]  // sel setContentInset:
	ldr	x0, [sp, #264]
	mov	v0.16b, v13.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	ldr	x22, [x22, #3552]
	adrp	x8, #2797568
	ldr	x0, [x8, #2576]
	adrp	x8, #2772992
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [sp, #264]
	mov	x1, x22
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
	fcmp	d8, d9
	b.gt	L17dfe4
	fsub	d0, d15, d10
	ldr	d1, [sp, #240]
	fcmp	d1, d0
	b.hi	L17e004
L17dfe4:
	ldr	x0, [sp, #264]
	mov	x1, x21
	bl	imp_objc_msgSend
	fneg	d0, d11
	adrp	x8, #2777088
	ldr	x1, [x8, #3352]  // sel setContentOffset:
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
L17e004:
	ldr	x0, [sp, #256]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
L17e03c:
	ldr	x0, [sp, #904]
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
L17e054:
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
L17e064:
	ldr	x0, [sp, #96]
	bl	imp_objc_release
L17e06c:
	ldur	x8, [x29, #-160]
	adrp	x9, #2416640
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L17e0b4
	add	sp, sp, #2672
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #160
	ret
L17e0b4:
	bl	imp___stack_chk_fail
	b	L17e0f0
	b	L17e180
	b	L17e0cc
	b	L17e0f0
	b	L17e180
L17e0cc:
	cmp	w1, #1
	b.ne	L17e180
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	fmov	d9, #8.00000000
	b	L17d4d0
L17e0f0:
	cmp	w1, #1
	b.ne	L17e180
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L17d3e0
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
	b	L17e180
L17e180:
	cmp	w1, #1
	b.ne	L17e1a0
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L17e06c
L17e1a0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 17e1a8   
sub_17e1a8:
	adrp	x8, #5021696
	ldr	x3, [x8, #976]
	nop
	ldr	x8, [x8, #896]
	cmp	x8, #0
	cset	w8, eq
	and	w2, w8, w2
	br	x3

// @function 17e1c8   
sub_17e1c8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x22, x3
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #5021696
	ldr	x0, [x8, #896]
	cbz	x0, L17e224
	str	xzr, [x8, #896]
	bl	imp_objc_release
	adrp	x0, #2416640
	ldr	x0, [x0, #808]
	adrp	x1, #2498560
	add	x1, x1, #1824
	bl	imp_dispatch_async
L17e224:
	adrp	x8, #5021696
	ldr	x8, [x8, #984]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	mov	x3, x22
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 17e25c   
sub_17e25c:
	sub	sp, sp, #240
	stp	x28, x27, [sp, #144]
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x20, x0
	adrp	x8, #2416640
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	ldr	x0, [x0, #32]
	adrp	x8, #2768896
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2793472
	ldr	x0, [x8, #2736]
	adrp	x8, #2768896
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2768896
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2768896
	ldr	x21, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L17e364
	bl	sub_17e7f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2768896
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #12
	b.lo	L17e3ac
	add	x0, x20, #56
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x0, #2609152  // str "\u041f\u0430\u043f\u043e\u043a \u043c\u043e\u0436\u0435\u0442 \u0431\u044b\u0442\u044c \u043d\u0435 \u0431\u043e\u043b\u044c\u0448\u0435 12"
	add	x0, x0, #1376
	bl	sub_38ac0
	mov	x29, x29
	b	L17e380
L17e364:
	add	x0, x20, #56
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x0, #2609152  // str "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u043d\u0430\u0437\u0432\u0430\u043d\u0438\u0435"
	add	x0, x0, #1344
	bl	sub_38ac0
	mov	x29, x29
L17e380:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2789376
	ldr	x1, [x8, #96]  // sel setError:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	b	L17e7ac
L17e3ac:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #25
	b.lo	L17e3ec
	adrp	x8, #2772992
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x19
	mov	w2, #24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x21
L17e3ec:
	bl	sub_17e7f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2772992
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	str	x0, [sp, #48]
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2596864  // str "id"
	add	x8, x8, #3264
	str	x8, [sp, #72]
	adrp	x8, #2793472
	ldr	x0, [x8, #3024]
	adrp	x8, #2772992
	ldr	x1, [x8, #1000]  // sel UUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2772992
	ldr	x1, [x8, #1008]  // sel UUIDString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2523136  // str "name"
	add	x8, x8, #1792
	stp	x0, x19, [sp, #104]
	adrp	x9, #2609152  // str "members"
	add	x9, x9, #1408
	stp	x8, x9, [sp, #80]
	ldr	x0, [x20, #40]
	adrp	x24, #2793472
	cbz	x0, L17e548
	adrp	x8, #2768896
	ldr	x25, [x8, #3552]  // sel componentsSeparatedByString:
	adrp	x2, #2514944  // str "\n"
	add	x2, x2, #1024
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x8, x0
	ldr	x0, [x20, #40]
	str	x8, [sp, #40]
	str	x8, [sp, #120]
	adrp	x8, #2609152  // str "names"
	add	x8, x8, #1440
	str	x8, [sp, #96]
	add	x8, sp, #104
	add	x21, x8, #24
	cbz	x0, L17e574
	adrp	x2, #2514944  // str "\n"
	add	x2, x2, #1024
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2768896
	ldr	x1, [x8, #3560]  // sel firstObject
	str	x0, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	ldr	x8, [x20, #48]
	adrp	x9, #2510848  // str ""
	add	x9, x9, #2368
	cmp	x8, #0
	csel	x8, x9, x8, eq
	stp	x0, x8, [sp, #56]
	ldr	x0, [x24, #2584]
	adrp	x8, #2768896
	ldr	x28, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	mov	w26, #1
	add	x2, sp, #64
	add	x3, sp, #56
	mov	x1, x28
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	w25, #1
	b	L17e590
L17e548:
	mov	w26, #0
	adrp	x8, #2416640
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	str	x8, [sp, #120]
	adrp	x8, #2609152  // str "names"
	add	x8, x8, #1440
	str	x8, [sp, #96]
	add	x8, sp, #104
	add	x21, x8, #24
	b	L17e578
L17e574:
	mov	w26, #1
L17e578:
	mov	w25, #0
	adrp	x8, #2416640
	ldr	x8, [x8, #784]
	ldr	x27, [x8]
	adrp	x8, #2768896
	ldr	x28, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
L17e590:
	str	x27, [x21]
	ldr	x0, [x24, #2584]
	add	x2, sp, #104
	add	x3, sp, #72
	mov	x1, x28
	mov	w4, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2768896
	ldr	x1, [x8, #3936]  // sel addObject:
	ldr	x21, [sp, #48]
	mov	x0, x21
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	cbz	w25, L17e5f4
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
L17e5f4:
	cbz	w26, L17e600
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L17e600:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2793472
	ldr	x22, [x8, #2568]
	adrp	x8, #2768896
	ldr	x23, [x8, #2720]  // sel shared
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2768896
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2609152  // str "chat.folders"
	add	x3, x3, #960
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	add	x0, x20, #56
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #2777088
	ldr	x1, [x8, #448]  // sel close
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	bl	sub_179c90
	ldr	x8, [x20, #40]
	cbz	x8, L17e6ec
	adrp	x8, #2793472
	ldr	x22, [x8, #2632]
	adrp	x0, #2609152  // str "\u0414\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u043e \u0432 \u043f\u0430\u043f\u043a\u0443 \u00ab"
	add	x0, x0, #1504
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2772992
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x0, x19, [sp]
	adrp	x2, #2609152  // str "%@%@\u00bb"
	add	x2, x2, #1472
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w28, #0
	mov	w27, #1
	b	L17e728
L17e6ec:
	adrp	x0, #2609152  // str "\u041f\u0430\u043f\u043a\u0430 \u0441\u043e\u0437\u0434\u0430\u043d\u0430: "
	add	x0, x0, #1536
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2768896
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w27, #0
	mov	w28, #1
L17e728:
	adrp	x8, #2793472
	ldr	x24, [x8, #3872]
	adrp	x8, #2781184
	ldr	x25, [x8, #1456]  // sel showInKeyWindow
	mov	x0, x22
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2781184
	ldr	x1, [x8, #1464]  // sel finishWithTitle:subtitle:
	mov	x2, x26
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cbz	w28, L17e794
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L17e794:
	cbz	w27, L17e7a8
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L17e7a8:
	mov	x0, x21
L17e7ac:
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2416640
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L17e7f0
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	add	sp, sp, #240
	ret
L17e7f0:
	bl	imp___stack_chk_fail

// @function 17e7f4   
sub_17e7f4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2793472
	ldr	x0, [x8, #2568]
	adrp	x8, #2768896
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2768896
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2609152  // str "chat.folders"
	add	x2, x2, #960
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2793472
	ldr	x0, [x8, #2592]
	adrp	x8, #2768896
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2768896
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2416640
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x20, x8, ne
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 17e8a4   
sub_17e8a4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2768896
	ldr	x1, [x8, #3464]  // sel reloadData
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #2772992
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 17e8dc   
sub_17e8dc:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	adrp	x8, #2416640
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	bl	sub_17e7f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2768896
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	stp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L17e9fc
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	adrp	x8, #2772992
	adrp	x9, #2772992
	adrp	x22, #2596864  // str "id"
	add	x22, x22, #3264
L17e964:
	mov	x21, #0
	ldr	x23, [x8, #456]
	ldr	x24, [x9, #904]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L17e978:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L17e990
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
L17e990:
	ldr	x8, [sp, #24]
	ldr	x25, [x8, x21, lsl #3]
	mov	x0, x25
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	tbnz	w27, #0, L17ea04
	add	x21, x21, #1
	cmp	x20, x21
	b.ne	L17e978
	add	x2, sp, #16
	add	x3, sp, #80
	ldp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2772992
	adrp	x9, #2772992
	cbnz	x0, L17e964
L17e9fc:
	mov	x21, #0
	b	L17ea10
L17ea04:
	mov	x0, x25
	bl	imp_objc_retain
	mov	x21, x0
L17ea10:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2416640
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L17ea5c
	mov	x0, x21
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	b	imp_objc_autoreleaseReturnValue
L17ea5c:
	bl	imp___stack_chk_fail

// @function 17ea60   
sub_17ea60:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_17e8dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L17ec7c
	adrp	x8, #2797568
	ldr	x21, [x8, #368]
	adrp	x22, #2609152  // str "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435 \u043f\u0430\u043f\u043a\u0438"
	add	x22, x22, #1312
	mov	x0, x22
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2789376
	ldr	x1, [x8, #80]  // sel withTitle:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2772992
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2523136  // str "name"
	add	x2, x2, #1792
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2789376
	ldr	x1, [x8, #88]  // sel field:text:
	mov	x0, x21
	mov	x2, x23
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	add	x0, sp, #56
	mov	x1, x21
	bl	imp_objc_initWeak
	adrp	x0, #2609152  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c"
	add	x0, x0, #256
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2416640
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #924348
	str	d0, [sp, #8]
	adr	x8, #2192
	nop
	adrp	x9, #2486272
	add	x9, x9, #512
	stp	x8, x9, [sp, #16]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #32]
	mov	x8, sp
	add	x23, x8, #48
	add	x1, sp, #56
	mov	x0, x23
	bl	imp_objc_copyWeak
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #2789376
	ldr	x1, [x8, #104]  // sel primary:keepOpen:tap:
	mov	x4, sp
	mov	x0, x21
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x24
	bl	imp_objc_release
	adrp	x0, #2523136  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2789376
	ldr	x1, [x8, #112]  // sel quiet:tap:
	mov	x0, x21
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2789376
	ldr	x1, [x8, #120]  // sel show
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L17ec7c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	ret
	b	L17ecb0
	mov	x19, x0
	b	L17ecbc
L17ecb0:
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_destroyWeak
L17ecbc:
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 17ecd0   
sub_17ecd0:
	ldr	x0, [x0, #32]
	b	sub_17ecd8

// @function 17ecd8   
sub_17ecd8:
	sub	sp, sp, #464
	stp	d9, d8, [sp, #352]
	stp	x28, x27, [sp, #368]
	stp	x26, x25, [sp, #384]
	stp	x24, x23, [sp, #400]
	stp	x22, x21, [sp, #416]
	stp	x20, x19, [sp, #432]
	stp	x29, x30, [sp, #448]
	add	x29, sp, #448
	adrp	x8, #2416640
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x24, x0
	bl	sub_17e8dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L17f154
	str	x24, [sp, #40]
	mov	x0, x24
	bl	sub_179e94
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2772992
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2609152  // str "names"
	add	x2, x2, #1440
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2793472
	ldr	x0, [x8, #2584]
	adrp	x8, #2768896
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2768896
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L17edb4
	adrp	x2, #2609152  // str "names"
	add	x2, x2, #1440
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L17edc4
L17edb4:
	adrp	x8, #2416640
	ldr	x8, [x8, #784]
	ldr	x0, [x8]
	bl	imp_objc_retain
L17edc4:
	str	x0, [sp, #24]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2797568
	ldr	x19, [x8, #368]
	adrp	x2, #2523136  // str "name"
	add	x2, x2, #1792
	str	x21, [sp, #8]
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2789376
	ldr	x1, [x8, #80]  // sel withTitle:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2768896
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x24
	bl	imp_objc_msgSend
	cbnz	x0, L17ee74
	adrp	x0, #2609152  // str "\u0412 \u043f\u0430\u043f\u043a\u0435 \u043d\u0435\u0442 \u0447\u0430\u0442\u043e\u0432. \u0423\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0439\u0442\u0435 \u0434\u0438\u0430\u043b\u043e\u0433 \u0432 \u0441\u043f\u0438\u0441\u043a\u0435 \u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u00ab\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0432 \u043f\u0430\u043f\u043a\u0443\u00bb."
	add	x0, x0, #1760
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2789376
	ldr	x1, [x8, #152]  // sel text:
	ldr	x0, [sp, #48]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x19
	bl	imp_objc_release
L17ee74:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	mov	x0, x24
	bl	imp_objc_retain
	adrp	x8, #2768896
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #144
	add	x3, sp, #208
	str	x0, [sp, #32]
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x24, [sp, #40]
	cbz	x0, L17f02c
	mov	x26, x0
	ldr	x8, [sp, #160]
	ldr	x27, [x8]
	nop
	ldr	d8, #923520
L17eec4:
	mov	x22, #0
	adrp	x8, #2768896
	ldr	x28, [x8, #2944]  // sel length
	adrp	x8, #2789376
	ldr	x20, [x8, #160]  // sel option:chosen:stay:tap:
L17eed8:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L17eef0
	ldr	x0, [sp, #32]
	bl	imp_objc_enumerationMutation
L17eef0:
	ldr	x8, [sp, #152]
	ldr	x25, [x8, x22, lsl #3]
	adrp	x8, #5021696
	ldr	x0, [x8, #992]
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	adrp	x2, #2523136  // str "name"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L17ef44
	mov	x0, x19
	bl	imp_objc_retain
	b	L17ef5c
L17ef44:
	ldr	x0, [sp, #24]
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L17ef5c:
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	cbnz	x0, L17ef98
	mov	x0, x25
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x19
L17ef98:
	ldr	x24, [sp, #40]
	adrp	x8, #2416640
	ldr	x8, [x8, #768]
	str	x8, [sp, #96]
	str	d8, [sp, #104]
	adr	x9, #1688
	nop
	adrp	x8, #2416640
	add	x8, x8, #2944
	stp	x9, x8, [sp, #112]
	mov	x0, x24
	bl	imp_objc_retain
	stp	x0, x25, [sp, #128]
	add	x5, sp, #96
	ldr	x0, [sp, #48]
	mov	x1, x20
	mov	x2, x21
	mov	w3, #1
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x22, x26
	b.lo	L17eed8
	add	x2, sp, #144
	add	x3, sp, #208
	ldr	x0, [sp, #32]
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L17eec4
L17f02c:
	ldr	x22, [sp, #32]
	mov	x0, x22
	bl	imp_objc_release
	adrp	x0, #2605056  // str "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0447\u0430\u0442\u044b"
	add	x0, x0, #1792
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #2605056  // str "\u0438\u0437 \u0442\u0435\u0445, \u0447\u0442\u043e \u0443\u0436\u0435 \u0432\u0438\u0434\u043d\u044b \u0432\u043e \u00ab\u0412\u0445\u043e\u0434\u044f\u0449\u0438\u0445\u00bb"
	add	x0, x0, #1824
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2412544
	ldr	x8, [x8, #768]
	str	x8, [sp, #56]
	nop
	ldr	d0, #923080
	str	d0, [sp, #64]
	adr	x8, #2244
	nop
	adrp	x9, #2412544
	add	x9, x9, #2368
	stp	x8, x9, [sp, #72]
	mov	x0, x24
	bl	imp_objc_retain
	str	x0, [sp, #88]
	adrp	x8, #2785280
	ldr	x1, [x8, #136]  // sel item:title:detail:tap:
	adrp	x2, #2547712  // str "person.badge.plus"
	add	x2, x2, #1824
	add	x5, sp, #56
	ldr	x21, [sp, #48]
	mov	x0, x21
	mov	x3, x19
	mov	x4, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x0, #2527232  // str "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"
	add	x0, x0, #2816
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2785280
	ldr	x1, [x8, #112]  // sel quiet:tap:
	mov	x0, x21
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2785280
	ldr	x1, [x8, #120]  // sel show
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x21, [sp, #8]
L17f154:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2412544
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L17f1a0
	ldp	x29, x30, [sp, #448]
	ldp	x20, x19, [sp, #432]
	ldp	x22, x21, [sp, #416]
	ldp	x24, x23, [sp, #400]
	ldp	x26, x25, [sp, #384]
	ldp	x28, x27, [sp, #368]
	ldp	d9, d8, [sp, #352]
	add	sp, sp, #464
	ret
L17f1a0:
	bl	imp___stack_chk_fail

// @function 17f1a4   
sub_17f1a4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x1, #2494464
	add	x1, x1, #1472
	bl	sub_17f1f8
	adrp	x20, #5017600
	ldr	x0, [x20, #896]
	ldr	x2, [x19, #32]
	adrp	x8, #2768896
	ldr	x1, [x8, #904]  // sel isEqual:
	bl	imp_objc_msgSend
	cbz	w0, L17f1ec
	ldr	x0, [x20, #896]
	str	xzr, [x20, #896]
	bl	imp_objc_release
L17f1ec:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_179c90

// @function 17f1f8   
sub_17f1f8:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x1
	bl	imp_objc_retain
	str	x0, [sp, #8]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp]
	bl	sub_17e7f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2768896
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x19, #2764800
	ldr	x1, [x19, #3520]  // sel count
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L17f384
	mov	x22, #0
	adrp	x8, #2764800
	ldr	x23, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2768896
	ldr	x24, [x8, #456]  // sel objectForKeyedSubscript:
	nop
	ldr	x25, [x8, #904]
	ldr	x26, [x19, #3520]
	adrp	x27, #2592768  // str "id"
	add	x27, x27, #3264
L17f294:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x25
	ldr	x2, [sp, #8]
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	cbnz	w19, L17f308
	add	x22, x22, #1
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.lo	L17f294
	b	L17f384
L17f308:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp]
	ldr	x8, [x0, #16]
	mov	x1, x19
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x23, L17f368
	adrp	x8, #2768896
	ldr	x1, [x8, #3848]  // sel setObject:atIndexedSubscript:
	mov	x0, x21
	mov	x2, x23
	mov	x3, x22
	bl	imp_objc_msgSend
	b	L17f37c
L17f368:
	adrp	x8, #2768896
	ldr	x1, [x8, #1032]  // sel removeObjectAtIndex:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
L17f37c:
	mov	x0, x23
	bl	imp_objc_release
L17f384:
	adrp	x8, #2789376
	ldr	x19, [x8, #2568]
	adrp	x8, #2764800
	ldr	x20, [x8, #2720]  // sel shared
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2764800
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2605056  // str "chat.folders"
	add	x3, x3, #960
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	b	imp_objc_release

// @function 17f414   
sub_17f414:
	mov	x0, #0
	ret

// @function 17f41c   
sub_17f41c:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2764800
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2789376
	ldr	x0, [x8, #2736]
	adrp	x8, #2764800
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2764800
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2764800
	ldr	x21, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L17f590
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #25
	b.lo	L17f4f8
	adrp	x8, #2768896
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x19
	mov	w2, #24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x21
L17f4f8:
	ldr	x21, [x20, #40]
	adrp	x8, #2412544
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #921908
	str	d0, [sp, #16]
	adr	x8, #224
	nop
	adrp	x9, #2494464
	add	x9, x9, #1504
	stp	x8, x9, [sp, #24]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	str	x0, [sp, #40]
	add	x1, sp, #8
	mov	x0, x21
	bl	sub_17f1f8
	add	x0, x20, #48
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2772992
	ldr	x1, [x8, #448]  // sel close
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #5017600
	add	x0, x0, #904
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2772992
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	b	L17f5d4
L17f590:
	add	x0, x20, #48
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x0, #2605056  // str "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u043d\u0430\u0437\u0432\u0430\u043d\u0438\u0435"
	add	x0, x0, #1344
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2785280
	ldr	x1, [x8, #96]  // sel setError:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
L17f5d4:
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 17f5f4   
sub_17f5f4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x8, x1
	mov	x19, x0
	adrp	x9, #2768896
	ldr	x1, [x9, #680]  // sel mutableCopy
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x2, [x19, #32]
	adrp	x8, #2768896
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #2519040  // str "name"
	add	x3, x3, #1792
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 17f644   
sub_17f644:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x21, #2412544
	ldr	x21, [x21, #768]
	str	x21, [sp, #40]
	nop
	ldr	d8, #921548
	str	d8, [sp, #48]
	adr	x8, #152
	nop
	adrp	x9, #2494464
	add	x9, x9, #1504
	stp	x8, x9, [sp, #56]
	ldr	x8, [x19, #40]
	str	x8, [sp, #72]
	add	x1, sp, #40
	bl	sub_17f1f8
	bl	sub_179c90
	mov	x0, #0
	mov	w1, #45696
	movk	w1, #3814, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	str	x21, [sp]
	adr	x8, #640
	nop
	str	d8, [sp, #8]
	adrp	x9, #2412544
	add	x9, x9, #2368
	stp	x8, x9, [sp, #16]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x1, #2412544
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x20
	bl	imp_dispatch_after
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #144
	ret

// @function 17f714   
sub_17f714:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2768896
	ldr	x22, [x8, #680]  // sel mutableCopy
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2768896
	ldr	x24, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2605056  // str "members"
	add	x2, x2, #1408
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2789376
	ldr	x0, [x8, #2592]
	adrp	x8, #2764800
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2764800
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L17f7e8
	adrp	x2, #2605056  // str "members"
	add	x2, x2, #1408
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x28
	bl	imp_objc_release
	b	L17f800
L17f7e8:
	adrp	x8, #2412544
	ldr	x8, [x8, #776]
	ldr	x0, [x8]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
L17f800:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x2, #2605056  // str "names"
	add	x2, x2, #1440
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2789376
	ldr	x0, [x8, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L17f884
	adrp	x2, #2605056  // str "names"
	add	x2, x2, #1440
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	b	L17f89c
L17f884:
	adrp	x8, #2412544
	ldr	x8, [x8, #784]
	ldr	x0, [x8]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x0
L17f89c:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x2, [x21, #32]
	adrp	x8, #2768896
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x0, x23
	bl	imp_objc_msgSend
	ldr	x2, [x21, #32]
	adrp	x8, #2768896
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2768896
	ldr	x21, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #2605056  // str "members"
	add	x3, x3, #1408
	mov	x0, x20
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x3, #2605056  // str "names"
	add	x3, x3, #1440
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue

// @function 17f93c   
sub_17f93c:
	ldr	x0, [x0, #32]
	b	sub_17ecd8

// @function 17f944   
sub_17f944:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #704
	adrp	x8, #2412544
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	ldr	x19, [x0, #32]
	adrp	x0, #5017600
	add	x0, x0, #904
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	str	x21, [sp, #40]
	mov	x0, x21
	bl	sub_17e8dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	mov	x0, x19
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x9, #2764800
	adrp	x8, #2764800
	str	x0, [sp, #24]
	cbz	x0, L17fa48
	ldr	x19, [x9, #2928]
	ldr	x20, [x8, #2936]
	adrp	x8, #2768896
	ldr	x22, [x8, #1592]  // sel nextResponder
	adrp	x24, #2789376
	mov	x21, x25
L17f9f8:
	ldr	x0, [x24, #3104]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L17fc70
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x23
	cbnz	x23, L17f9f8
	mov	x0, #0
	b	L17fa4c
L17fa48:
	mov	x0, x25
L17fa4c:
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	str	xzr, [sp, #152]
L17fa5c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #368]
	stp	q0, q0, [sp, #400]
	adrp	x8, #2789376
	ldr	x0, [x8, #2992]
	adrp	x8, #2768896
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2768896
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2764800
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #368
	sub	x3, x29, #256
	str	x20, [sp, #200]
	mov	x0, x20
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L17fca4
	mov	x24, x0
	mov	x20, #0
	ldr	x8, [sp, #384]
	ldr	x21, [x8]
	adrp	x23, #2789376
	str	x21, [sp, #160]
L17fae8:
	mov	x25, #0
	adrp	x8, #2764800
	ldr	x26, [x8, #2928]  // sel class
	nop
	ldr	x27, [x8, #2936]
	adrp	x8, #2768896
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x27, [sp, #168]
	stp	x26, x24, [sp, #184]
L17fb0c:
	ldr	x8, [sp, #384]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L17fb24
	ldr	x0, [sp, #200]
	bl	imp_objc_enumerationMutation
L17fb24:
	ldr	x8, [sp, #376]
	ldr	x19, [x8, x25, lsl #3]
	ldr	x0, [x23, #3000]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L17fc40
	movi	v0.16b, #0
	stp	q0, q0, [sp, #336]
	stp	q0, q0, [sp, #304]
	mov	x0, x19
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	add	x2, sp, #304
	add	x3, sp, #432
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L17fc28
	mov	x28, x0
	ldr	x8, [sp, #320]
	ldr	x23, [x8]
L17fb94:
	mov	x24, #0
	adrp	x8, #2768896
	ldr	x19, [x8, #968]  // sel isKeyWindow
	nop
	ldr	x21, [x8, #976]
L17fba8:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L17fbc0
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L17fbc0:
	ldr	x8, [sp, #312]
	ldr	x26, [x8, x24, lsl #3]
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L17fbfc
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x26
L17fbfc:
	add	x24, x24, #1
	cmp	x24, x28
	b.lo	L17fba8
	add	x2, sp, #304
	add	x3, sp, #432
	mov	x0, x27
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, L17fb94
L17fc28:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x21, [sp, #160]
	adrp	x23, #2789376
	ldp	x26, x24, [sp, #184]
	ldr	x27, [sp, #176]
L17fc40:
	add	x25, x25, #1
	cmp	x25, x24
	b.lo	L17fb0c
	add	x2, sp, #368
	sub	x3, x29, #256
	ldr	x0, [sp, #200]
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L17fae8
	b	L17fca8
L17fc70:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	cbz	x19, L1804fc
	mov	x0, x19
	bl	imp_objc_retain
	mov	x27, x0
	ldr	x22, [sp, #32]
	b	L17fd40
L17fca4:
	mov	x20, #0
L17fca8:
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	adrp	x8, #2764800
	ldr	x19, [x8, #3816]  // sel presentedViewController
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L17fd28
	ldr	x22, [sp, #32]
L17fcdc:
	mov	x21, x20
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbnz	x21, L17fcdc
	ldr	x25, [sp, #24]
	b	L17fd2c
L17fd28:
	ldp	x25, x22, [sp, #24]
L17fd2c:
	mov	x0, x20
	bl	imp_objc_autorelease
	bl	imp_objc_retain
	mov	x27, x0
	ldr	x0, [sp, #152]
L17fd40:
	bl	imp_objc_release
	cbz	x22, L180494
	cbz	x27, L180494
	adrp	x26, #2789376
	ldr	x0, [x26, #2784]
	adrp	x8, #5017600
	adrp	x9, #2412544
	ldr	x9, [x9, #776]
	ldr	x8, [x8, #1000]
	ldr	x9, [x9]
	cmp	x8, #0
	csel	x2, x9, x8, eq
	adrp	x8, #2777088
	ldr	x1, [x8, #2152]  // sel arrayWithArray:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2768896
	ldr	x24, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2605056  // str "names"
	add	x2, x2, #1440
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2789376
	ldr	x0, [x8, #2584]
	adrp	x8, #2764800
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2764800
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	str	x27, [sp, #16]
	tbz	w0, #0, L17fe00
	adrp	x2, #2605056  // str "names"
	add	x2, x2, #1440
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L17fe10
L17fe00:
	adrp	x8, #2412544
	ldr	x8, [x8, #784]
	ldr	x0, [x8]
	bl	imp_objc_retain
L17fe10:
	str	x0, [sp, #56]
	mov	x0, x20
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #400]
	stp	q0, q0, [sp, #368]
	ldr	x0, [sp, #40]
	bl	sub_179e94
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2764800
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #368
	sub	x3, x29, #256
	str	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L17feec
	mov	x21, x0
	ldr	x8, [sp, #384]
	ldr	x27, [x8]
L17fe68:
	mov	x28, #0
	adrp	x8, #2764800
	ldr	x22, [x8, #3928]  // sel containsObject:
	nop
	ldr	x23, [x8, #3936]
L17fe7c:
	ldr	x8, [sp, #384]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L17fe94
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L17fe94:
	ldr	x8, [sp, #376]
	ldr	x25, [x8, x28, lsl #3]
	mov	x0, x19
	mov	x1, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L17fec0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
L17fec0:
	add	x28, x28, #1
	cmp	x28, x21
	b.lo	L17fe7c
	add	x2, sp, #368
	sub	x3, x29, #256
	mov	x0, x20
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L17fe68
L17feec:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x26, #2784]
	adrp	x8, #2764800
	ldr	x20, [x8, #3920]  // sel array
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	ldr	x0, [x26, #2784]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x26, #2784]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	ldr	x0, [sp, #40]
	bl	sub_179e94
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #336]
	mov	x0, x19
	bl	imp_objc_retain
	add	x2, sp, #304
	add	x3, sp, #432
	str	x0, [sp, #64]
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x20, [sp, #88]
	cbz	x0, L18032c
	add	x8, sp, #264
	add	x26, x8, #32
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	fmov	d8, #16.00000000
	fmov	d9, #0.50000000
	fmov	d10, #0.25000000
	nop
	ldr	d11, #919184
	str	x26, [sp, #80]
L17ffb8:
	mov	x22, #0
	adrp	x8, #2764800
	ldr	x19, [x8, #3936]  // sel addObject:
	nop
	ldr	x9, [x8, #3928]
	nop
	ldr	x8, [x8, #2728]
	stp	x8, x9, [sp, #184]
	adrp	x8, #2764800
	ldr	x9, [x8, #2952]  // sel initWithFrame:
	nop
	ldr	x8, [x8, #2984]
	stp	x8, x9, [sp, #168]
	adrp	x8, #2764800
	ldr	x9, [x8, #2992]  // sel setCornerRadius:
	nop
	ldr	x8, [x8, #4016]
	stp	x8, x9, [sp, #152]
	adrp	x8, #2760704
	ldr	x9, [x8, #3016]  // sel setContentMode:
	adrp	x8, #2764800
	ldr	x8, [x8, #24]  // sel colorWithWhite:alpha:
	stp	x8, x9, [sp, #136]
	adrp	x8, #2760704
	ldr	x9, [x8, #2976]  // sel setBackgroundColor:
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #112]
	adrp	x8, #2760704
	ldr	x8, [x8, #2944]  // sel length
	stp	x8, x9, [sp, #120]
	str	x19, [sp, #200]
L180038:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	ldr	x9, [sp, #72]
	cmp	x8, x9
	b.eq	L180054
	ldr	x0, [sp, #64]
	bl	imp_objc_enumerationMutation
L180054:
	ldr	x8, [sp, #312]
	ldr	x27, [x8, x22, lsl #3]
	adrp	x8, #5013504
	ldr	x0, [x8, #992]
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x24
	adrp	x2, #2514944  // str "name"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L1800b0
	ldr	x0, [sp, #104]
	mov	x1, x19
	mov	x2, x28
	bl	imp_objc_msgSend
	b	L180130
L1800b0:
	mov	x1, x24
	mov	x23, x20
	mov	x20, x21
	ldr	x0, [sp, #56]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1800ec
	ldr	x0, [sp, #104]
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	b	L180120
L1800ec:
	adrp	x0, #2600960  // str "\u0427\u0430\u0442"
	add	x0, x0, #1856
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #200]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x19, [sp, #200]
	bl	imp_objc_release
L180120:
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x20
	mov	x20, x23
L180130:
	mov	x26, x19
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2785280
	ldr	x19, [x8, #2576]
	mov	x0, x20
	ldr	x1, [sp, #192]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x20, x21
	mov	x0, x21
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2785280
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x8, #4629700416936869888
	fmov	d2, x8
	fmov	d0, xzr
	fmov	d1, xzr
	ldr	x1, [sp, #176]
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x27, x0
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #160]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #152]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #144]
	mov	w2, #2
	bl	imp_objc_msgSend
	adrp	x8, #2785280
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #136]
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x27
	ldr	x1, [sp, #128]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	mov	x23, x24
	mov	x1, x24
	adrp	x2, #2572288  // str "avatar"
	add	x2, x2, #832
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	ldr	x26, [sp, #80]
	cbz	x0, L1802c8
	add	x0, sp, #208
	mov	x1, x27
	bl	imp_objc_initWeak
	adrp	x8, #2408448
	ldr	x8, [x8, #768]
	str	x8, [sp, #264]
	str	d11, [sp, #272]
	adr	x9, #668
	nop
	adrp	x8, #2478080
	add	x8, x8, #1488
	stp	x9, x8, [sp, #280]
	add	x1, sp, #208
	mov	x0, x26
	bl	imp_objc_copyWeak
	add	x1, sp, #264
	mov	x0, x28
	bl	sub_13ca54
	mov	x0, x26
	bl	imp_objc_destroyWeak
	add	x0, sp, #208
	bl	imp_objc_destroyWeak
L1802c8:
	ldr	x0, [sp, #96]
	ldr	x19, [sp, #200]
	mov	x1, x19
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	add	x22, x22, #1
	ldr	x8, [sp, #112]
	cmp	x8, x22
	mov	x21, x20
	ldr	x20, [sp, #88]
	mov	x24, x23
	b.ne	L180038
	add	x2, sp, #304
	add	x3, sp, #432
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L17ffb8
L18032c:
	ldr	x28, [sp, #64]
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2785280
	ldr	x20, [sp, #96]
	ldr	x27, [x8, #2728]
	adrp	x0, #2600960  // str "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0447\u0430\u0442\u044b"
	add	x0, x0, #1792
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x2, #2514944  // str "name"
	add	x2, x2, #1792
	ldr	x26, [sp, #32]
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #2600960  // str "\u041e\u0442\u043a\u0440\u043e\u0439 \u00ab\u0412\u0445\u043e\u0434\u044f\u0449\u0438\u0435\u00bb \u0438 \u043f\u0440\u043e\u043b\u0438\u0441\u0442\u0430\u0439 \u0447\u0430\u0442\u044b, \u043e\u043d\u0438 \u043f\u043e\u044f\u0432\u044f\u0442\u0441\u044f \u0437\u0434\u0435\u0441\u044c."
	add	x0, x0, #1888
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2408448
	ldr	x8, [x8, #768]
	str	x8, [sp, #208]
	nop
	ldr	d0, #918168
	str	d0, [sp, #216]
	adr	x8, #456
	nop
	adrp	x9, #2490368
	add	x9, x9, #1600
	stp	x8, x9, [sp, #224]
	ldr	x25, [sp, #104]
	stp	x28, x25, [sp, #240]
	ldr	x0, [sp, #40]
	bl	imp_objc_retain
	str	x0, [sp, #256]
	adrp	x8, #2772992
	ldr	x24, [x8, #1728]  // sel showSwitchListFrom:title:subtitle:items:leads:states:emptyText:onToggle:
	mov	x0, x28
	bl	imp_objc_retain
	mov	x28, x21
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	add	x8, sp, #208
	stp	x23, x8, [sp]
	mov	x0, x27
	mov	x1, x24
	ldr	x27, [sp, #16]
	mov	x2, x27
	mov	x3, x19
	mov	x4, x22
	mov	x5, x25
	mov	x6, x20
	mov	x7, x28
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	mov	x22, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #256]
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x25, [sp, #24]
L180494:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2408448
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L180504
	add	sp, sp, #704
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L1804fc:
	str	x19, [sp, #152]
	b	L17fa5c
L180504:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_destroyWeak
	add	x0, sp, #208
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1
