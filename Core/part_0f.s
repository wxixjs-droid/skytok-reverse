// @function f002c   
sub_f002c:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, Lf006c
	adrp	x1, #3158016  // str "avatarImageView"
	add	x1, x1, #2400
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	Lf0070
Lf006c:
	mov	x20, #0
Lf0070:
	adrp	x8, #3375104
	ldr	x0, [x8, #2744]
	adrp	x8, #3350528
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3350528
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, Lf0134
	adrp	x0, #3399680
	add	x0, x0, #392
	ldr	x8, [x0]
	blr	x8
	mov	x21, x0
	str	xzr, [x0]
	mov	x0, x20
	mov	x1, #0
	mov	w2, #0
	bl	sub_e9d90
	str	xzr, [x21]
	add	x0, sp, #40
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #2998272
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1507328
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #108
	nop
	adrp	x9, #2998272
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x21, x8, #32
	add	x1, sp, #40
	mov	x0, x21
	bl	imp_objc_copyWeak
	adrp	x0, #2998272
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	mov	x0, x21
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
Lf0134:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function f0158   
sub_f0158:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, Lf01a0
	adrp	x0, #3399680
	add	x0, x0, #392
	ldr	x8, [x0]
	blr	x8
	mov	x20, x0
	str	xzr, [x0]
	mov	x0, x19
	mov	x1, #0
	mov	w2, #0
	bl	sub_e9d90
	str	xzr, [x20]
Lf01a0:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function f01b0   
sub_f01b0:
	sub	sp, sp, #448
	stp	d9, d8, [sp, #336]
	stp	x28, x27, [sp, #352]
	stp	x26, x25, [sp, #368]
	stp	x24, x23, [sp, #384]
	stp	x22, x21, [sp, #400]
	stp	x20, x19, [sp, #416]
	stp	x29, x30, [sp, #432]
	add	x29, sp, #432
	adrp	x8, #2998272
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, Lf0430
	adrp	x1, #3162112  // str "avatar"
	add	x1, x1, #832
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Lf0430
	mov	x20, x0
	str	x19, [sp, #16]
	bl	sub_f002c
	add	x0, sp, #152
	str	x20, [sp, #8]
	mov	x1, x20
	bl	imp_objc_initWeak
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	adrp	x19, #3375104
	ldr	x0, [x19, #2576]
	adrp	x8, #3350528
	ldr	x21, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1507328
	ldr	d0, [x8, #1712]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #160]
	ldr	x0, [x19, #2576]
	adrp	x8, #1507328
	ldr	d0, [x8, #1792]
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #168]
	ldr	x0, [x19, #2576]
	adrp	x8, #1507328
	ldr	d0, [x8, #1576]
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #176]
	ldr	x0, [x19, #2576]
	adrp	x8, #1507328
	ldr	d0, [x8, #2008]
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #184]
	adrp	x8, #3375104
	ldr	x0, [x8, #2592]
	adrp	x8, #3350528
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #160
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3350528
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #192
	stp	x1, x19, [sp, #24]
	mov	x0, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf0414
	ldr	x8, [sp, #96]
	ldr	x27, [x8]
	add	x8, sp, #40
	add	x23, x8, #32
	adrp	x8, #1507328
	ldr	d8, [x8, #2424]
	adrp	x20, #2998272
	ldr	x20, [x20, #768]
	nop
	ldr	d9, [x8, #1600]
	adr	x19, #320
	nop
	adrp	x28, #2998272
	add	x28, x28, #2176
	adrp	x24, #2998272
	ldr	x24, [x24, #808]
Lf0370:
	mov	x22, #0
	adrp	x8, #3354624
	ldr	x25, [x8, #648]  // sel doubleValue
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
Lf0384:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	Lf039c
	ldr	x0, [sp, #32]
	bl	imp_objc_enumerationMutation
Lf039c:
	ldr	x8, [sp, #88]
	ldr	x0, [x8, x22, lsl #3]
	mov	x1, x25
	bl	imp_objc_msgSend
	fmul	d0, d0, d8
	fcvtzs	x1, d0
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x26, x0
	str	x20, [sp, #40]
	str	d9, [sp, #48]
	stp	x19, x28, [sp, #56]
	add	x1, sp, #152
	mov	x0, x23
	bl	imp_objc_copyWeak
	add	x2, sp, #40
	mov	x0, x26
	mov	x1, x24
	bl	imp_dispatch_after
	mov	x0, x23
	bl	imp_objc_destroyWeak
	add	x22, x22, #1
	cmp	x21, x22
	b.ne	Lf0384
	add	x2, sp, #80
	add	x3, sp, #192
	ldp	x1, x0, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lf0370
Lf0414:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	add	x0, sp, #152
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x19, [sp, #16]
Lf0430:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2998272
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf0474
	ldp	x29, x30, [sp, #432]
	ldp	x20, x19, [sp, #416]
	ldp	x22, x21, [sp, #400]
	ldp	x24, x23, [sp, #384]
	ldp	x26, x25, [sp, #368]
	ldp	x28, x27, [sp, #352]
	ldp	d9, d8, [sp, #336]
	add	sp, sp, #448
	ret
Lf0474:
	bl	imp___stack_chk_fail
	b	Lf0480
	b	Lf0480
Lf0480:
	mov	x19, x0
	add	x0, sp, #152
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function f0498   
sub_f0498:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, Lf04bc
	mov	x0, x19
	bl	sub_f002c
Lf04bc:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function f04cc   
sub_f04cc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3416064
	ldrb	w8, [x8, #2136]
	adrp	x9, #3416064
	ldr	x9, [x9, #2144]
	cmp	w8, #0
	ccmp	x9, #0, #4, ne
	b.eq	Lf0584
	adrp	x8, #3354624
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, Lf0584
	adrp	x8, #3350528
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	fmov	d0, #24.00000000
	fcmp	d2, d0
	b.mi	Lf0584
	adrp	x8, #1507328
	ldr	d0, [x8, #1936]
	fcmp	d2, d0
	fabd	d0, d2, d3
	fmov	d1, #3.00000000
	fccmp	d0, d1, #0, le
	b.gt	Lf0584
	adrp	x8, #3350528
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w1, #3
	bl	sub_f0594
	mov	x0, x20
	bl	imp_objc_release
Lf0584:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function f0594   
sub_f0594:
	sub	sp, sp, #400
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	mov	x20, x1
	adrp	x8, #2998272
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	adrp	x8, #3354624
	ldr	x1, [x8, #184]  // sel sublayers
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3350528
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	add	x3, sp, #160
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf0858
	mov	x21, x0
	ldr	x8, [sp, #112]
	sub	w28, w20, #1
	ldr	x23, [x8]
	adrp	x27, #3375104
	str	x22, [sp, #40]
	stp	w20, w28, [sp, #32]
Lf0628:
	mov	x19, #0
	adrp	x8, #3350528
	ldr	x25, [x8, #2928]  // sel class
	nop
	ldr	x26, [x8, #2936]
	adrp	x8, #3354624
	ldr	x8, [x8, #2000]  // sel path
	stp	x25, x8, [sp, #80]
	adrp	x8, #3354624
	ldr	x9, [x8, #192]  // sel name
	adrp	x8, #3350528
	ldr	x8, [x8, #2944]  // sel length
	stp	x8, x9, [sp, #64]
	adrp	x8, #3350528
	ldr	x9, [x8, #4088]  // sel setName:
	nop
	ldr	x8, [x8, #3512]
	stp	x8, x9, [sp, #48]
	adrp	x8, #3354624
	ldr	x9, [x8, #4048]  // sel CGPath
	nop
	ldr	x8, [x8, #4056]
	stp	x8, x9, [sp, #16]
Lf0684:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	Lf069c
	mov	x0, x22
	bl	imp_objc_enumerationMutation
Lf069c:
	ldr	x8, [sp, #104]
	ldr	x24, [x8, x19, lsl #3]
	ldr	x0, [x27, #3376]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, Lf07f8
	mov	x25, x21
	mov	x0, x24
	bl	imp_objc_retain
	mov	x21, x0
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	bl	sub_f089c
	cbz	w0, Lf07e8
	mov	x0, x21
	ldr	x28, [sp, #72]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	cbz	x0, Lf0748
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	ldr	x1, [sp, #56]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x22, #3162112  // str "cld.uploadRing"
	add	x22, x22, #864
	b	Lf0760
Lf0748:
	mov	x0, x21
	ldr	x1, [sp, #56]
	adrp	x22, #3162112  // str "cld.uploadRing"
	add	x22, x22, #864
	mov	x2, x22
	bl	imp_objc_msgSend
Lf0760:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #48]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w22, Lf081c
	mov	x0, x21
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	bl	imp_CGPathGetBoundingBox
	bl	sub_e7ef8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldp	w20, w28, [sp, #32]
	ldr	x22, [sp, #40]
Lf07e8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x25
	ldr	x25, [sp, #80]
Lf07f8:
	cmp	w20, #1
	b.lt	Lf080c
	mov	x0, x24
	mov	x1, x28
	bl	sub_f0594
Lf080c:
	add	x19, x19, #1
	cmp	x19, x21
	b.lo	Lf0684
	b	Lf0838
Lf081c:
	mov	x0, x21
	bl	imp_objc_release
	ldp	w20, w28, [sp, #32]
	ldr	x22, [sp, #40]
	mov	x21, x25
	ldr	x25, [sp, #80]
	b	Lf080c
Lf0838:
	add	x2, sp, #96
	add	x3, sp, #160
	mov	x0, x22
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, Lf0628
Lf0858:
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2998272
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf0898
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	add	sp, sp, #400
	ret
Lf0898:
	bl	imp___stack_chk_fail

// @function f089c   
sub_f089c:
	cbz	x0, Lf08d0
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_CGPathGetBoundingBox
	fmov	d0, #12.00000000
	fcmp	d2, d0
	cset	w8, gt
	fabd	d0, d2, d3
	fmov	d1, #1.50000000
	fcmp	d0, d1
	cset	w9, mi
	and	w0, w8, w9
	ldp	x29, x30, [sp], #16
Lf08d0:
	ret

// @function f08d4   
sub_f08d4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3375104
	ldr	x0, [x8, #2744]
	adrp	x8, #3350528
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3350528
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Lf0980
	mov	x0, x19
	bl	sub_ef820
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3350528
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, Lf0948
	mov	x0, x19
	bl	imp_objc_retain
	b	Lf0960
Lf0948:
	adrp	x8, #3354624
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
Lf0960:
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x21, Lf0978
	mov	x0, x21
	bl	sub_e03f8
Lf0978:
	mov	x0, x21
	bl	imp_objc_release
Lf0980:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function f0994   
sub_f0994:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x23, #3416064
	ldr	x8, [x23, #2944]
	cbnz	x8, Lf09cc
	adrp	x0, #3158016  // str "TTKStoryBorderView"
	add	x0, x0, #4032
	bl	imp_NSClassFromString
	str	x0, [x23, #2944]
Lf09cc:
	adrp	x22, #3416064
	ldr	x8, [x22, #2952]
	cbnz	x8, Lf09e8
	adrp	x0, #3162112  // str "TTKAvatarRingView"
	add	x0, x0, #1024
	bl	imp_NSClassFromString
	str	x0, [x22, #2952]
Lf09e8:
	adrp	x8, #3354624
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3395584
	ldr	x1, [x8, #2448]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, Lf0a54
Lf0a20:
	mov	w22, #1
Lf0a24:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
Lf0a54:
	ldr	x2, [x23, #2944]
	adrp	x23, #3350528
	cbz	x2, Lf0a70
	ldr	x1, [x23, #2936]
	mov	x0, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lf0a20
Lf0a70:
	ldr	x2, [x22, #2952]
	cbz	x2, Lf0a8c
	ldr	x1, [x23, #2936]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	b	Lf0a24
Lf0a8c:
	mov	w22, #0
	b	Lf0a24

// @function f0a94   
sub_f0a94:
	sub	sp, sp, #416
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	adrp	x8, #2998272
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x9, x0
	cbz	x0, Lf0ca0
	adrp	x8, #3416064
	ldrb	w8, [x8, #2136]
	cbz	w8, Lf0ca0
	add	x0, sp, #136
	str	x9, [sp]
	mov	x1, x9
	bl	imp_objc_initWeak
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	adrp	x19, #3375104
	ldr	x0, [x19, #2576]
	adrp	x8, #3350528
	ldr	x20, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1507328
	ldr	d0, [x8, #1648]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #144]
	ldr	x0, [x19, #2576]
	adrp	x8, #1507328
	ldr	d0, [x8, #1656]
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #152]
	adrp	x8, #3375104
	ldr	x0, [x8, #2592]
	adrp	x8, #3350528
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #144
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3350528
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #160
	stp	x1, x19, [sp, #8]
	mov	x0, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf0c8c
	ldr	x8, [sp, #80]
	ldr	x26, [x8]
	add	x8, sp, #24
	add	x22, x8, #32
	adrp	x8, #1507328
	ldr	d8, [x8, #2424]
	adrp	x28, #2998272
	ldr	x28, [x28, #768]
	nop
	ldr	d9, [x8, #1600]
	adr	x19, #312
	nop
	adrp	x27, #2998272
	add	x27, x27, #2176
	adrp	x23, #2998272
	ldr	x23, [x23, #808]
Lf0be8:
	mov	x21, #0
	adrp	x8, #3354624
	ldr	x24, [x8, #648]  // sel doubleValue
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
Lf0bfc:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	Lf0c14
	ldr	x0, [sp, #16]
	bl	imp_objc_enumerationMutation
Lf0c14:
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
	add	x1, sp, #136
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
	b.ne	Lf0bfc
	add	x2, sp, #64
	add	x3, sp, #160
	ldp	x1, x0, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lf0be8
Lf0c8c:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	add	x0, sp, #136
	bl	imp_objc_destroyWeak
	ldr	x9, [sp]
Lf0ca0:
	mov	x0, x9
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2998272
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf0ce4
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	add	sp, sp, #416
	ret
Lf0ce4:
	bl	imp___stack_chk_fail
	b	Lf0cf0
	b	Lf0cf0
Lf0cf0:
	mov	x19, x0
	add	x0, sp, #136
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function f0d08   
sub_f0d08:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	add	x19, x0, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3354624
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x21, Lf0d74
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	bl	sub_debcc
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
Lf0d74:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function f0d84   
sub_f0d84:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3375104
	ldr	x0, [x8, #2744]
	adrp	x8, #3350528
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3350528
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Lf0e40
	adrp	x8, #3416064
	ldrb	w9, [x8, #2136]
	nop
	ldr	x10, [x8, #2144]
	cmp	x10, #0
	cset	w8, ne
	cmp	x10, #0
	ccmp	w9, #0, #4, ne
	b.eq	Lf0e40
	adrp	x9, #3416064
	ldrb	w9, [x9, #2137]
	eor	w9, w9, #0x1
	orr	w8, w8, w9
	tbz	w8, #0, Lf0e40
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3350528
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	fmov	d0, #12.00000000
	fcmp	d2, d0
	fabd	d0, d2, d3
	fmov	d1, #3.00000000
	fccmp	d0, d1, #0, pl
	b.gt	Lf0e38
	mov	x0, x20
	mov	w1, #1
	bl	sub_de3cc
Lf0e38:
	mov	x0, x20
	bl	imp_objc_release
Lf0e40:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function f0e50   
sub_f0e50:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3375104
	ldr	x0, [x8, #2744]
	adrp	x8, #3350528
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3350528
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Lf0ff4
	adrp	x8, #3416064
	ldrb	w9, [x8, #2136]
	nop
	ldr	x10, [x8, #2144]
	cmp	x10, #0
	cset	w8, ne
	cmp	x10, #0
	ccmp	w9, #0, #4, ne
	b.eq	Lf0ff4
	adrp	x9, #3416064
	ldrb	w9, [x9, #2137]
	eor	w9, w9, #0x1
	orr	w8, w8, w9
	tbz	w8, #0, Lf0ff4
	adrp	x8, #3375104
	ldr	x0, [x8, #2784]
	adrp	x8, #3354624
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	str	x19, [sp, #8]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x25, #3350528
	ldr	x1, [x25, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, Lf0fe8
	mov	w28, #0
	adrp	x8, #3350528
	ldr	x21, [x8, #3560]  // sel firstObject
	adrp	x8, #3354624
	ldr	x22, [x8, #1032]  // sel removeObjectAtIndex:
	nop
	ldr	x23, [x8, #1304]
	nop
	ldr	x24, [x8, #1504]
	adrp	x19, #3395584
	ldr	x25, [x25, #3520]
Lf0f40:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x1, [x19, #2280]
	mov	x0, x26
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	imp_objc_release
	cbz	x27, Lf0f94
	mov	x0, x26
	mov	w1, #1
	bl	sub_de3cc
Lf0f94:
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x20
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	w28, #198
	b.hi	Lf0fe8
	add	w28, w28, #1
	cbnz	x0, Lf0f40
Lf0fe8:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x19, [sp, #8]
Lf0ff4:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	b	imp_objc_release

// @function f1018   
sub_f1018:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbz	w0, #0, Lf1038
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
Lf1038:
	adrp	x0, #2805760
	add	x0, x0, #2403
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #3362816
	ldr	x1, [x8, #584]  // sel p_effectivePlayerScalingMode
	adr	x2, #100
	nop
	adrp	x3, #3411968
	add	x3, x3, #2960
	bl	imp_MSHookMessageEx
	adrp	x8, #3362816
	ldr	x1, [x8, #592]  // sel p_updateCoverImageFrameForDynamicLayout
	adr	x2, #460
	nop
	adrp	x3, #3411968
	add	x3, x3, #2968
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2805760
	add	x0, x0, #2444
	bl	imp_objc_getClass
	adrp	x8, #3350528
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	adr	x2, #512
	nop
	adrp	x3, #3411968
	add	x3, x3, #2976
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_MSHookMessageEx

// @function f10b4   
sub_f10b4:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #3411968
	ldr	x8, [x8, #2960]
	blr	x8
	mov	x20, x0
	cmp	x0, #1
	b.ne	Lf120c
	adrp	x8, #3371008
	ldr	x0, [x8, #2568]
	adrp	x8, #3346432
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3346432
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3088384  // str "feature.fillVideo"
	add	x2, x2, #992
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, Lf120c
	adrp	x8, #3350528
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3158016  // str "videoSize"
	add	x2, x2, #1184
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3371008
	ldr	x0, [x8, #3360]
	adrp	x8, #3346432
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3346432
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, Lf118c
	adrp	x8, #3362816
	ldr	x1, [x8, #168]  // sel CGSizeValue
	mov	x0, x21
	bl	imp_objc_msgSend
	b	Lf1198
Lf118c:
	adrp	x8, #2994176
	ldr	x8, [x8, #176]
	ldp	d0, d1, [x8]
Lf1198:
	fmov	d2, #1.00000000
	fcmp	d0, d2
	b.le	Lf11dc
	fdiv	d8, d1, d0
	adrp	x8, #1503232
	ldr	d9, [x8, #4080]
	fcmp	d8, d9
	cset	w20, ge
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	sub_f1470
	fcmp	d8, d9
	b.lt	Lf11f0
	mov	w20, #2
	b	Lf1218
Lf11dc:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	w1, #0
	bl	sub_f1470
Lf11f0:
	mov	w20, #1
	b	Lf1218
	b	Lf11fc
Lf11fc:
	cmp	w1, #1
	b.ne	Lf1230
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
Lf120c:
	mov	x0, x19
	mov	w1, #0
	bl	sub_f1470
Lf1218:
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret
Lf1230:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function f1238   
sub_f1238:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3411968
	ldr	x8, [x8, #2968]
	blr	x8
	adrp	x8, #3391488
	ldr	x1, [x8, #2528]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, Lf128c
	mov	x0, x19
	mov	w1, #1
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_f1470
Lf128c:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function f1298   
sub_f1298:
	sub	sp, sp, #352
	stp	d9, d8, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x19, x0
	adrp	x8, #3411968
	ldr	x8, [x8, #2976]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3350528
	ldr	x21, [x8, #1280]  // sel window
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, Lf12f8
	mov	x0, x19
	mov	x1, x21
	b	Lf1308
Lf12f8:
	adrp	x8, #3371008
	ldr	x0, [x8, #3368]
	adrp	x8, #3350528
	ldr	x1, [x8, #3960]  // sel mainScreen
Lf1308:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3346432
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1880064
	ldr	d0, [x8, #1416]
	fcmp	d8, d0
	b.ge	Lf1364
	adrp	x8, #2994176
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [x29, #-96]
	ldr	q0, [x8, #32]
	stur	q0, [x29, #-64]
	b	Lf1374
Lf1364:
	fmov	d0, #-8.00000000
	sub	x8, x29, #96
	fmov	d1, xzr
	bl	imp_CGAffineTransformMakeTranslation
Lf1374:
	adrp	x8, #3346432
	ldr	x20, [x8, #3720]  // sel transform
	cbz	x19, Lf1394
	sub	x8, x29, #144
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	b	Lf13a0
Lf1394:
	movi	v0.16b, #0
	stp	q0, q0, [x29, #-128]
	stur	q0, [x29, #-144]
Lf13a0:
	ldp	q0, q1, [x29, #-96]
	stp	q0, q1, [sp, #144]
	ldur	q0, [x29, #-64]
	str	q0, [sp, #176]
	sub	x0, x29, #144
	add	x1, sp, #144
	bl	imp_CGAffineTransformEqualToTransform
	tbnz	w0, #0, Lf1450
	cbz	x19, Lf1404
	add	x8, sp, #96
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	add	x0, sp, #96
	bl	imp_CGAffineTransformIsIdentity
	tbnz	w0, #0, Lf141c
	add	x8, sp, #48
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	d0, [sp, #80]
	fmov	d1, #-8.00000000
	fcmp	d0, d1
	b.eq	Lf141c
	b	Lf1450
Lf1404:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	str	q0, [sp, #96]
	add	x0, sp, #96
	bl	imp_CGAffineTransformIsIdentity
	tbz	w0, #0, Lf1444
Lf141c:
	ldp	q0, q1, [x29, #-96]
	stp	q0, q1, [sp]
	ldur	q0, [x29, #-64]
	str	q0, [sp, #32]
	adrp	x8, #3346432
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	mov	x0, x19
	bl	imp_objc_msgSend
	b	Lf1450
Lf1444:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	str	q0, [sp, #48]
Lf1450:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	d9, d8, [sp, #288]
	add	sp, sp, #352
	ret

// @function f1470   
sub_f1470:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #576
	str	w1, [sp, #52]
	adrp	x8, #2994176
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	str	x0, [sp, #80]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	adrp	x8, #3158016  // str "topImageGaussianBlurView"
	add	x8, x8, #1216
	adrp	x9, #3158016  // str "bottomImageGaussianBlurView"
	add	x9, x9, #1248
	stp	x8, x9, [sp, #240]
	adrp	x8, #3371008
	ldr	x0, [x8, #2592]
	adrp	x8, #3346432
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #240
	str	x1, [sp]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3346432
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	add	x3, sp, #256
	str	x0, [sp, #56]
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf199c
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	str	x8, [sp, #72]
Lf1524:
	mov	x25, #0
	adrp	x8, #3346432
	ldr	x8, [x8, #2944]  // sel length
	str	x8, [sp, #64]
	adrp	x8, #3346432
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #96]
	adrp	x8, #3350528
	ldr	x9, [x8, #1664]  // sel valueForKey:
	adrp	x8, #3346432
	ldr	x8, [x8, #3912]  // sel stringByAppendingString:
	stp	x9, x8, [sp, #8]
	adrp	x8, #3346432
	ldr	x9, [x8, #2800]  // sel objectForKey:
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #88]
	adrp	x8, #3346432
	ldr	x8, [x8, #3160]  // sel setHidden:
	stp	x9, x8, [sp, #32]
Lf157c:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	ldr	x9, [sp, #72]
	cmp	x8, x9
	b.eq	Lf1598
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
Lf1598:
	ldr	x8, [sp, #120]
	ldr	x20, [x8, x25, lsl #3]
	ldr	x19, [sp, #80]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	cbz	x19, Lf17c0
	mov	x0, x23
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	cbz	x0, Lf17c0
	adrp	x8, #3371008
	ldr	x0, [x8, #2584]
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	cbz	w0, Lf160c
	mov	x0, x24
	ldr	x1, [sp, #32]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	b	Lf1858
Lf160c:
	mov	x0, x23
	bl	imp_NSSelectorFromString
	mov	x20, x0
	mov	x0, x24
	bl	imp_object_getClass
	mov	x21, x0
	bl	imp_class_isMetaClass
	cbz	w0, Lf163c
	mov	x0, x24
	mov	x1, x20
	bl	imp_class_getClassMethod
	b	Lf1648
Lf163c:
	mov	x0, x21
	mov	x1, x20
	bl	imp_class_getInstanceMethod
Lf1648:
	mov	x28, x0
	cbz	x0, Lf16b0
	mov	x0, x28
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	Lf17c0
	movi	v0.16b, #0
	stp	q0, q0, [x29, #-128]
	sub	x1, x29, #128
	mov	x0, x28
	mov	w2, #32
	bl	imp_method_getReturnType
	sub	x8, x29, #128
Lf167c:
	ldrb	w9, [x8]
	sub	w10, w9, #64
	cmp	w10, #50
	b.hi	Lf17cc
	mov	w11, #1
	lsl	x11, x11, x10
	mov	x12, #-4611474908973580288
	movk	x12, #68, lsl #16
	movk	x12, #4, lsl #48
	tst	x11, x12
	b.eq	Lf17c8
	add	x8, x8, #1
	b	Lf167c
Lf16b0:
	mov	x0, x21
	bl	imp_class_isMetaClass
	tbnz	w0, #0, Lf17c0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #176]
	adrp	x0, #3092480  // str "_"
	add	x0, x0, #416
	ldr	x1, [sp, #16]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stp	x0, x23, [sp, #384]
	adrp	x8, #3371008
	ldr	x0, [x8, #2592]
	add	x2, sp, #384
	ldr	x1, [sp]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	add	x2, sp, #176
	sub	x3, x29, #256
	mov	x0, x20
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf17b8
	ldr	x8, [sp, #192]
	ldr	x26, [x8]
Lf173c:
	mov	x27, #0
	adrp	x8, #3350528
	ldr	x28, [x8, #360]  // sel UTF8String
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
Lf1750:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	Lf1768
	mov	x0, x20
	bl	imp_objc_enumerationMutation
Lf1768:
	ldr	x8, [sp, #184]
	ldr	x0, [x8, x27, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x21
	bl	imp_class_getInstanceVariable
	mov	x22, x0
	cbnz	x0, Lf17e4
	add	x27, x27, #1
	cmp	x19, x27
	b.ne	Lf1750
	add	x2, sp, #176
	sub	x3, x29, #256
	mov	x0, x20
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lf173c
Lf17b8:
	mov	x0, x20
	bl	imp_objc_release
Lf17c0:
	mov	x21, #0
	b	Lf1860
Lf17c8:
	cbz	x10, Lf17d4
Lf17cc:
	cmp	w9, #35
	b.ne	Lf1818
Lf17d4:
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	b	Lf1854
Lf17e4:
	mov	x0, x22
	bl	imp_ivar_getTypeEncoding
	cbz	x0, Lf18fc
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	Lf18fc
	mov	x0, x24
	mov	x1, x22
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	Lf1900
Lf1818:
	sxtb	w8, w9
	sub	w8, w8, #66
	cmp	w8, #49
	mov	w9, #1
	lsl	x8, x9, x8
	mov	x9, #562958543486978
	movk	x9, #33923
	movk	x9, #33942, lsl #32
	and	x8, x8, x9
	ccmp	x8, #0, #4, ls
	b.eq	Lf17c0
	mov	x0, x24
	ldr	x1, [sp, #8]
	mov	x2, x23
	bl	imp_objc_msgSend
Lf1854:
	mov	x29, x29
Lf1858:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lf1860:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
Lf1870:
	adrp	x8, #3371008
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	tbz	w0, #0, Lf18e0
	ldr	w8, [sp, #52]
	cbz	w8, Lf18ac
	mov	x0, x21
	ldr	x1, [sp, #40]
	mov	w2, #1
	b	Lf18dc
Lf18ac:
	adrp	x8, #3391488
	ldr	x1, [x8, #2528]
	mov	x0, x24
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, Lf18e0
	mov	x0, x21
	ldr	x1, [sp, #40]
	mov	w2, #0
Lf18dc:
	bl	imp_objc_msgSend
Lf18e0:
	mov	x0, x21
	bl	imp_objc_release
	add	x25, x25, #1
	ldr	x8, [sp, #88]
	cmp	x25, x8
	b.ne	Lf157c
	b	Lf1980
Lf18fc:
	mov	x21, #0
Lf1900:
	mov	x0, x20
	bl	imp_objc_release
	b	Lf1860
	b	Lf1940
	b	Lf1940
	b	Lf1940
	b	Lf1940
	b	Lf1940
	b	Lf1940
	b	Lf1940
	b	Lf1940
	b	Lf1940
	mov	x8, x1
	mov	x2, x0
	b	Lf1960
	b	Lf1940
Lf1940:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	Lf1960
	mov	x0, x2
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lf17c0
Lf1960:
	mov	w9, #1
	mov	x0, x2
	cmp	w8, w9
	b.ne	Lf1a58
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x21, #0
	b	Lf1870
Lf1980:
	add	x2, sp, #112
	add	x3, sp, #256
	ldr	x0, [sp, #56]
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lf1524
Lf199c:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	adrp	x8, #3391488
	ldr	x20, [x8, #2528]
	ldr	w8, [sp, #52]
	tbz	w8, #0, Lf19fc
	adrp	x8, #3371008
	ldr	x0, [x8, #2576]
	adrp	x8, #3346432
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x19, [sp, #80]
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	bl	imp_objc_release
	b	Lf1a14
Lf19fc:
	ldr	x19, [sp, #80]
	mov	x0, x19
	mov	x1, x20
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
Lf1a14:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2994176
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf1a54
	add	sp, sp, #576
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
Lf1a54:
	bl	imp___stack_chk_fail
Lf1a58:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function f2840   
sub_f2840:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbz	w0, #0, Lf2860
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
Lf2860:
	adrp	x0, #2801664
	add	x0, x0, #2549
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #3346432
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	adr	x2, #124
	nop
	adrp	x3, #3407872
	add	x3, x3, #2984
	bl	imp_MSHookMessageEx
	adrp	x8, #3350528
	ldr	x1, [x8, #2160]  // sel setValue:
	adr	x2, #1420
	nop
	adrp	x3, #3407872
	add	x3, x3, #2992
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3358720
	ldr	x1, [x8, #624]  // sel setValue:animated:
	adr	x2, #1432
	nop
	adrp	x3, #3407872
	add	x3, x3, #3000
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3358720
	ldr	x1, [x8, #632]  // sel setThumbImage:forState:
	adr	x2, #1444
	nop
	adrp	x3, #3407872
	add	x3, x3, #3008
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_MSHookMessageEx

// @function f28f4   
sub_f28f4:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	mov	x19, x0
	adrp	x8, #2990080
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3407872
	ldr	x8, [x8, #2984]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x20, #3387392
	ldr	x1, [x20, #2536]
	str	x0, [sp, #24]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x19, #3366912
	ldr	x0, [x19, #2568]
	adrp	x8, #3342336
	ldr	x22, [x8, #2720]  // sel shared
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3342336
	ldr	x23, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3084288  // str "feature.accentTint"
	add	x2, x2, #1056
	mov	x1, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, Lf2d54
	ldr	x0, [x19, #2568]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #3084288  // str "feature.seekWave"
	add	x2, x2, #1088
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	tbz	w23, #0, Lf2d5c
	cbnz	x27, Lf2a68
	adrp	x8, #3371008
	ldr	x0, [x8]
	adrp	x8, #3342336
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x27, x0
	bl	imp_CACurrentMediaTime
	adrp	x8, #3358720
	ldr	x1, [x8, #640]  // sel setValueAt:
	mov	x0, x27
	bl	imp_objc_msgSend
	ldr	x1, [x20, #2536]
	ldr	x0, [sp, #24]
	mov	x2, x27
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x19, #3407872
	ldr	x0, [x19, #3016]
	cbnz	x0, Lf2a58
	adrp	x8, #3366912
	ldr	x0, [x8, #3640]
	adrp	x8, #3350528
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #3016]
	str	x0, [x19, #3016]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #3016]
Lf2a58:
	adrp	x8, #3342336
	ldr	x1, [x8, #3936]  // sel addObject:
	ldr	x2, [sp, #24]
	bl	imp_objc_msgSend
Lf2a68:
	adrp	x8, #3346432
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	cmp	x21, x8
	b.eq	Lf2aac
	adrp	x8, #3350528
	ldr	x1, [x8, #1016]  // sel insertSubview:atIndex:
	ldr	x0, [sp, #24]
	mov	x2, x27
	mov	x3, #0
	bl	imp_objc_msgSend
Lf2aac:
	adrp	x8, #3387392
	ldr	x1, [x8, #2544]
	ldr	x0, [sp, #24]
	mov	x2, x27
	mov	x3, #0
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3342336
	ldr	x1, [x8, #3008]  // sel bounds
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	fmov	d0, #9.00000000
	fadd	d0, d3, d0
	fmov	d1, #13.00000000
	fmaxnm	d4, d0, d1
	fsub	d0, d3, d4
	fmov	d1, #0.50000000
	fmul	d1, d0, d1
	adrp	x8, #3342336
	ldr	x1, [x8, #3120]  // sel setFrame:
	fmov	d0, xzr
	mov	x0, x27
	mov	v3.16b, v4.16b
	bl	imp_objc_msgSend
	ldr	x0, [sp, #24]
	bl	sub_f3648
	adrp	x8, #3358720
	ldr	x1, [x8, #648]  // sel setFraction:
	mov	x0, x27
	bl	imp_objc_msgSend
	ldr	x0, [sp, #24]
	mov	w1, #1
	bl	sub_f2f58
	adrp	x8, #3358720
	ldr	x1, [x8, #656]  // sel thumbImageForState:
	ldr	x0, [sp, #24]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x20, #3407872
	ldr	x8, [x20, #3032]
	cmn	x8, #1
	b.ne	Lf2df0
Lf2b5c:
	adrp	x25, #3407872
	ldr	x19, [x25, #3024]
	mov	x0, x21
	bl	imp_objc_release
	cmp	x21, x19
	b.eq	Lf2da8
	adrp	x0, #3391488
	add	x0, x0, #416
	ldr	x8, [x0]
	str	x8, [sp, #8]
	blr	x8
	mov	w8, #1
	strb	w8, [x0]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	adrp	x19, #3366912
	ldr	x0, [x19, #2576]
	adrp	x8, #3346432
	ldr	x22, [x8, #3160]  // sel numberWithUnsignedInteger:
	mov	x1, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #104]
	ldr	x0, [x19, #2576]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #112]
	ldr	x0, [x19, #2576]
	mov	x1, x22
	mov	w2, #4
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x26, x0
	str	x0, [sp, #120]
	adrp	x8, #3366912
	ldr	x0, [x8, #2592]
	adrp	x8, #3342336
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #104
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3342336
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #128
	mov	x0, x22
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x27, [sp]
	cbz	x0, Lf2d30
	ldr	x8, [sp, #48]
	ldr	x21, [x8]
Lf2c70:
	mov	x23, #0
	adrp	x8, #3350528
	ldr	x26, [x8, #2016]  // sel unsignedIntegerValue
	adrp	x8, #3358720
	ldr	x27, [x8, #632]  // sel setThumbImage:forState:
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
Lf2c8c:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	Lf2ca4
	mov	x0, x22
	bl	imp_objc_enumerationMutation
Lf2ca4:
	ldr	x8, [sp, #40]
	ldr	x24, [x8, x23, lsl #3]
	ldr	x8, [x20, #3032]
	cmn	x8, #1
	b.ne	Lf2cfc
Lf2cb8:
	ldr	x0, [x25, #3024]
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x3, x0
	ldr	x0, [sp, #24]
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x19, x23
	b.ne	Lf2c8c
	b	Lf2d14
Lf2cfc:
	adrp	x0, #3407872
	add	x0, x0, #3032
	adrp	x1, #3063808
	add	x1, x1, #2008
	bl	imp_dispatch_once
	b	Lf2cb8
Lf2d14:
	add	x2, sp, #32
	add	x3, sp, #128
	mov	x0, x22
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lf2c70
Lf2d30:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x0, #3391488
	add	x0, x0, #416
	ldr	x8, [sp, #8]
	blr	x8
	strb	wzr, [x0]
	ldr	x27, [sp]
	b	Lf2da8
Lf2d54:
	mov	x0, x21
	bl	imp_objc_release
Lf2d5c:
	cbz	x27, Lf2da8
	adrp	x8, #3346432
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x27
	bl	imp_objc_msgSend
	ldr	x1, [x20, #2536]
	ldr	x0, [sp, #24]
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3387392
	ldr	x1, [x8, #2544]
	ldr	x0, [sp, #24]
	mov	x2, #0
	mov	x3, #0
	bl	imp_objc_setAssociatedObject
	ldr	x0, [sp, #24]
	mov	w1, #0
	bl	sub_f2f58
Lf2da8:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
Lf2db8:
	ldur	x8, [x29, #-96]
	adrp	x9, #2990080
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf2e08
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	ret
Lf2df0:
	adrp	x0, #3407872
	add	x0, x0, #3032
	adrp	x1, #3063808
	add	x1, x1, #2008
	bl	imp_dispatch_once
	b	Lf2b5c
Lf2e08:
	bl	imp___stack_chk_fail
	b	Lf2e14
	b	Lf2e14
Lf2e14:
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lf2db8

// @function f2e20   
sub_f2e20:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3407872
	ldr	x8, [x8, #2992]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_f3750

// @function f2e4c   
sub_f2e4c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3407872
	ldr	x8, [x8, #3000]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_f3750

// @function f2e78   
sub_f2e78:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x3
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x0, #3391488
	add	x0, x0, #416
	ldr	x8, [x0]
	blr	x8
	ldrb	w8, [x0]
	tbnz	w8, #0, Lf2f0c
	adrp	x8, #3387392
	ldr	x1, [x8, #2536]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbz	x23, Lf2f0c
	adrp	x8, #3407872
	ldr	x8, [x8, #3032]
	cmn	x8, #1
	b.ne	Lf2f40
Lf2ef0:
	adrp	x8, #3407872
	ldr	x0, [x8, #3024]
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x23
Lf2f0c:
	adrp	x8, #3407872
	ldr	x8, [x8, #3008]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	mov	x3, x19
	blr	x8
	mov	x0, x22
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
Lf2f40:
	adrp	x0, #3407872
	add	x0, x0, #3032
	adrp	x1, #3063808
	add	x1, x1, #2008
	bl	imp_dispatch_once
	b	Lf2ef0

// @function f2f58   
sub_f2f58:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #480
	mov	x20, x1
	adrp	x8, #2990080
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3387392
	ldr	x1, [x8, #2544]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x28, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	adrp	x8, #3346432
	ldr	x1, [x8, #1304]  // sel subviews
	stp	x19, x1, [sp, #8]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3342336
	ldr	x24, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #128
	sub	x3, x29, #240
	str	x0, [sp, #48]
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #3342336
	str	w20, [sp, #4]
	cbz	x0, Lf31ac
	mov	x25, x0
	ldr	x8, [sp, #144]
	ldr	x21, [x8]
	eor	w8, w20, #0x1
	ucvtf	d8, w8
	adrp	x23, #3342336
Lf301c:
	mov	x26, #0
	ldr	x20, [x9, #2928]
	adrp	x8, #3342336
	ldr	x8, [x8, #616]  // sel containsString:
	str	x8, [sp, #56]
	ldr	x8, [x23, #32]
	stp	x8, x20, [sp, #24]
	str	x25, [sp, #40]
Lf303c:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	Lf3054
	ldr	x0, [sp, #48]
	bl	imp_objc_enumerationMutation
Lf3054:
	ldr	x8, [sp, #136]
	ldr	x19, [x8, x26, lsl #3]
	cmp	x19, x28
	b.eq	Lf3178
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #56]
	adrp	x2, #3149824  // str "VisualElement"
	add	x2, x2, #1312
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w27, Lf3168
	mov	x25, x21
	mov	x21, x28
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	mov	x0, x19
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x2, sp, #64
	add	x3, sp, #208
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf3150
	mov	x22, x0
	ldr	x8, [sp, #80]
	ldr	x28, [x8]
Lf30f0:
	mov	x20, #0
	ldr	x27, [x23, #32]
Lf30f8:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	Lf3110
	mov	x0, x19
	bl	imp_objc_enumerationMutation
Lf3110:
	ldr	x8, [sp, #72]
	ldr	x0, [x8, x20, lsl #3]
	mov	x1, x27
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	add	x20, x20, #1
	cmp	x20, x22
	b.lo	Lf30f8
	add	x2, sp, #64
	add	x3, sp, #208
	mov	x0, x19
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, Lf30f0
Lf3150:
	mov	x0, x19
	bl	imp_objc_release
	mov	x28, x21
	mov	x21, x25
	ldp	x20, x25, [sp, #32]
	b	Lf3178
Lf3168:
	mov	x0, x19
	ldr	x1, [sp, #24]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
Lf3178:
	add	x26, x26, #1
	cmp	x26, x25
	b.lo	Lf303c
	add	x2, sp, #128
	sub	x3, x29, #240
	ldr	x0, [sp, #48]
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x9, #3338240
	cbnz	x0, Lf301c
	b	Lf31b0
Lf31ac:
	ldr	x20, [x9, #2928]
Lf31b0:
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	adrp	x8, #3362816
	ldr	x0, [x8, #3592]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3338240
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	ldr	x19, [sp, #8]
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Lf3600
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x26, #3383296
	ldr	x1, [x26, #2552]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	w8, [sp, #4]
	cbz	w8, Lf322c
	mov	x0, x22
	bl	imp_objc_release
	adrp	x27, #3354624
	cbz	x22, Lf32d0
	adrp	x8, #3354624
	ldr	x21, [x8, #664]  // sel minimumTrackTintColor
	b	Lf34c8
Lf322c:
	adrp	x8, #3338240
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	Lf35f0
	adrp	x8, #3338240
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x22
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x27, #3362816
	ldr	x0, [x27, #3320]
	adrp	x8, #3342336
	ldr	x23, [x8, #3832]  // sel null
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cmp	x19, x0
	b.eq	Lf3304
	mov	x0, x22
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3346432
	ldr	x1, [x8, #2168]  // sel setMinimumTrackTintColor:
	mov	x0, x20
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	b	Lf3318
Lf32d0:
	ldr	x23, [x26, #2552]
	adrp	x8, #3354624
	ldr	x21, [x8, #664]  // sel minimumTrackTintColor
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, Lf33e0
	mov	w28, #0
	mov	x24, x22
	b	Lf3404
Lf3304:
	adrp	x8, #3346432
	ldr	x1, [x8, #2168]  // sel setMinimumTrackTintColor:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
Lf3318:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x27, #3320]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x19, x0
	b.eq	Lf33a0
	mov	x0, x22
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3346432
	ldr	x1, [x8, #2176]  // sel setMaximumTrackTintColor:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	Lf33b4
Lf33a0:
	adrp	x8, #3346432
	ldr	x1, [x8, #2176]  // sel setMaximumTrackTintColor:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
Lf33b4:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x1, [x26, #2552]
	mov	x0, x20
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	ldr	x19, [sp, #8]
	b	Lf35f0
Lf33e0:
	adrp	x8, #3362816
	ldr	x0, [x8, #3320]
	adrp	x8, #3342336
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w28, #1
Lf3404:
	str	x24, [sp, #192]
	ldr	x1, [x27, #672]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, Lf3430
	mov	w27, #0
	mov	x19, x25
	b	Lf3454
Lf3430:
	adrp	x8, #3362816
	ldr	x0, [x8, #3320]
	adrp	x8, #3342336
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w27, #1
Lf3454:
	str	x19, [sp, #200]
	adrp	x8, #3362816
	ldr	x0, [x8, #2592]
	adrp	x8, #3338240
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #192
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, x26
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x26
	bl	imp_objc_release
	cbz	w27, Lf34a8
	mov	x0, x19
	bl	imp_objc_release
Lf34a8:
	mov	x0, x25
	bl	imp_objc_release
	cbz	w28, Lf34bc
	mov	x0, x24
	bl	imp_objc_release
Lf34bc:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x27, #3354624
Lf34c8:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x25, #3362816
	ldr	x0, [x25, #2696]
	adrp	x8, #3338240
	ldr	x21, [x8, #3280]  // sel clearColor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3342336
	ldr	x22, [x8, #904]  // sel isEqual:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w24, #0, Lf3568
	ldr	x0, [x25, #2696]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3346432
	ldr	x1, [x8, #2168]  // sel setMinimumTrackTintColor:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
Lf3568:
	ldr	x1, [x27, #672]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x25, #2696]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [sp, #8]
	tbnz	w22, #0, Lf35f8
	ldr	x0, [x25, #2696]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3346432
	ldr	x1, [x8, #2176]  // sel setMaximumTrackTintColor:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
Lf35f0:
	mov	x0, x22
	bl	imp_objc_release
Lf35f8:
	mov	x0, x20
	bl	imp_objc_release
Lf3600:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2985984
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf3644
	add	sp, sp, #480
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
Lf3644:
	bl	imp___stack_chk_fail

// @function f3648   
sub_f3648:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3354624
	ldr	x1, [x8, #680]  // sel maximumValue
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #3354624
	ldr	x20, [x8, #688]  // sel minimumValue
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fsub	s9, s8, s0
	fmov	d8, xzr
	fcmp	s9, #0.0
	b.le	Lf36c0
	adrp	x8, #3346432
	ldr	x1, [x8, #2208]  // sel value
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fsub	s0, s8, s0
	fdiv	s0, s0, s9
	fcvt	d8, s0
Lf36c0:
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function f36dc   
sub_f36dc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3362816
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #3342336
	ldr	x1, [x8, #3672]  // sel initWithSize:
	fmov	d0, #1.00000000
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #3342336
	ldr	x1, [x8, #744]  // sel imageWithActions:
	adrp	x2, #3059712
	add	x2, x2, #2040
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #3403776
	ldr	x8, [x9, #3024]
	str	x0, [x9, #3024]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function f374c   
sub_f374c:
	ret

// @function f3750   
sub_f3750:
	sub	sp, sp, #480
	stp	d15, d14, [sp, #320]
	stp	d13, d12, [sp, #336]
	stp	d11, d10, [sp, #352]
	stp	d9, d8, [sp, #368]
	stp	x28, x27, [sp, #384]
	stp	x26, x25, [sp, #400]
	stp	x24, x23, [sp, #416]
	stp	x22, x21, [sp, #432]
	stp	x20, x19, [sp, #448]
	stp	x29, x30, [sp, #464]
	add	x29, sp, #464
	adrp	x8, #2985984
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3383296
	ldr	x1, [x8, #2536]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, Lf3b04
	bl	imp_CACurrentMediaTime
	adrp	x8, #3354624
	ldr	x1, [x8, #640]  // sel setValueAt:
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #3354624
	ldr	x1, [x8, #696]  // sel ghosted
	mov	x0, x24
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	cbz	w0, Lf3808
	adrp	x8, #3354624
	ldr	x1, [x8, #704]  // sel setGhosted:
	mov	x0, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3342336
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	mov	x0, x24
	bl	imp_objc_msgSend
Lf3808:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x21, x0
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	adrp	x20, #3403776
	ldr	d0, [x20, #3040]
	fsub	d0, d8, d0
	fmov	d1, #0.50000000
	fcmp	d0, d1
	b.mi	Lf3ac4
	adrp	x8, #3342336
	ldr	x23, [x8, #1280]  // sel window
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, Lf3ac4
	stp	x24, x22, [sp, #8]
	str	d8, [x20, #3040]
	adrp	x8, #3338240
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x21
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	adrp	x8, #3342336
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x21
	str	x1, [sp, #32]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	adrp	x8, #3403776
	ldr	x0, [x8, #3016]
	adrp	x8, #3342336
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3338240
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	add	x3, sp, #176
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf3ab8
	mov	x28, x0
	ldr	x8, [sp, #128]
	ldr	x24, [x8]
	fmov	d15, #1.50000000
	adrp	x8, #1495040
	ldr	d13, [x8, #1600]
	nop
	ldr	d14, [x8, #1792]
Lf390c:
	mov	x22, #0
	adrp	x8, #3354624
	ldr	x19, [x8, #720]  // sel valueAt
	nop
	ldr	x9, [x8, #704]
	adrp	x8, #3342336
	ldr	x8, [x8, #1216]  // sel animateWithDuration:animations:
	stp	x8, x9, [sp, #48]
Lf392c:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Lf3944
	mov	x0, x26
	bl	imp_objc_enumerationMutation
Lf3944:
	ldr	x8, [sp, #120]
	ldr	x25, [x8, x22, lsl #3]
	cmp	x25, x21
	b.eq	Lf3a8c
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	cmp	x27, x20
	b.ne	Lf3a8c
	adrp	x8, #3383296
	ldr	x1, [x8, #2536]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, Lf3a84
	mov	x0, x27
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lf3a84
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	fsub	d0, d8, d0
	fcmp	d0, d15
	b.mi	Lf3a84
	mov	x0, x25
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #32]
	mov	x2, #0
	bl	imp_objc_msgSend
	fmov	d4, xzr
	fmov	d5, #-12.00000000
	bl	imp_CGRectInset
	mov	v4.16b, v9.16b
	mov	v5.16b, v10.16b
	mov	v6.16b, v11.16b
	mov	v7.16b, v12.16b
	bl	imp_CGRectIntersectsRect
	cbz	w0, Lf3a84
	mov	x0, x27
	ldr	x1, [sp, #56]
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3362816
	ldr	x20, [x8, #2744]
	adrp	x8, #2985984
	ldr	x8, [x8, #768]
	str	x8, [sp, #72]
	str	d13, [sp, #80]
	adr	x9, #280
	nop
	adrp	x8, #2985984
	add	x8, x8, #2368
	stp	x9, x8, [sp, #88]
	mov	x0, x27
	bl	imp_objc_retain
	str	x0, [sp, #104]
	add	x2, sp, #72
	mov	x0, x20
	ldr	x1, [sp, #48]
	mov	v0.16b, v14.16b
	bl	imp_objc_msgSend
	ldr	x0, [sp, #104]
	bl	imp_objc_release
Lf3a84:
	mov	x0, x27
	bl	imp_objc_release
Lf3a8c:
	add	x22, x22, #1
	cmp	x22, x28
	b.lo	Lf392c
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x26
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, Lf390c
Lf3ab8:
	mov	x0, x26
	bl	imp_objc_release
	ldp	x24, x22, [sp, #8]
Lf3ac4:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x21
	bl	sub_f3648
	adrp	x8, #3354624
	ldr	x1, [x8, #648]  // sel setFraction:
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #3354624
	ldr	x1, [x8, #712]  // sel isTracking
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, Lf3b04
	mov	x0, x21
	mov	w1, #1
	bl	sub_f2f58
Lf3b04:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2985984
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf3b5c
	ldp	x29, x30, [sp, #464]
	ldp	x20, x19, [sp, #448]
	ldp	x22, x21, [sp, #432]
	ldp	x24, x23, [sp, #416]
	ldp	x26, x25, [sp, #400]
	ldp	x28, x27, [sp, #384]
	ldp	d9, d8, [sp, #368]
	ldp	d11, d10, [sp, #352]
	ldp	d13, d12, [sp, #336]
	ldp	d15, d14, [sp, #320]
	add	sp, sp, #480
	ret
Lf3b5c:
	bl	imp___stack_chk_fail

// @function f3b60   
sub_f3b60:
	ldr	x0, [x0, #32]
	adrp	x8, #3342336
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	b	imp_objc_msgSend

// @function f3b74   
sub_f3b74:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #448
	adrp	x8, #2985984
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	sub_3df60
	tbnz	w0, #0, Lf4080
	adrp	x8, #3362816
	ldr	x0, [x8, #2912]
	adrp	x8, #3342336
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #3403776
	ldr	x8, [x9, #3048]
	str	x0, [x9, #3048]
	mov	x0, x8
	bl	imp_objc_release
	bl	sub_f40bc
	bl	sub_f4128
	adrp	x23, #3362816
	ldr	x0, [x23, #2696]
	adrp	x8, #3338240
	ldr	x24, [x8, #2928]  // sel class
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_object_getClass
	str	x0, [sp, #24]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	adrp	x8, #3149824  // str "tux_colorName:theme:"
	add	x8, x8, #1376
	adrp	x9, #3149824  // str "tux_colorName:theme:p3:"
	add	x9, x9, #1408
	stp	x8, x9, [sp, #128]
	adrp	x8, #3149824  // str "colorWithHex:"
	add	x8, x8, #1440
	adrp	x9, #3149824  // str "colorWithHex:andAlpha:"
	add	x9, x9, #1472
	stp	x8, x9, [sp, #144]
	adrp	x8, #3149824  // str "tux_experiment_acc_colorWithColorName:"
	add	x8, x8, #1504
	adrp	x9, #3149824  // str "tux_experiment_acc_dynamicColorWithColorName:"
	add	x9, x9, #1536
	stp	x8, x9, [sp, #160]
	adrp	x8, #3362816
	ldr	x0, [x8, #2592]
	adrp	x8, #3338240
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #128
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3338240
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #176
	str	x0, [sp, #56]
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf3f04
	mov	x27, x0
	ldr	x8, [sp, #80]
	mov	w22, #1
	mov	x20, #275
	movk	x20, #19, lsl #32
	ldr	x28, [x8]
	stp	x28, x24, [sp, #32]
Lf3cb0:
	mov	x21, #0
	str	x27, [sp, #48]
Lf3cb8:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	Lf3cd0
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
Lf3cd0:
	ldr	x8, [sp, #72]
	ldr	x25, [x8, x21, lsl #3]
	ldr	x0, [x23, #2696]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x26
	bl	imp_class_getClassMethod
	cbz	x0, Lf3ed8
	mov	x25, x0
	movi	v0.16b, #0
	stp	q0, q0, [x29, #-128]
	stp	q0, q0, [x29, #-160]
	sub	x1, x29, #160
	mov	w2, #64
	bl	imp_method_getReturnType
	ldurb	w8, [x29, #-160]
	cmp	w8, #64
	b.ne	Lf3ed8
	mov	x24, x23
	mov	x0, x25
	bl	imp_method_getNumberOfArguments
	cmp	w0, #3
	b.lo	Lf3e08
	mov	x26, x0
	mov	w19, #0
	mov	w28, #0
	mov	w27, #2
Lf3d4c:
	sub	x23, x29, #224
	movi	v0.16b, #0
	stp	q0, q0, [x29, #-192]
	stp	q0, q0, [x29, #-224]
	sub	x2, x29, #224
	mov	x0, x25
	mov	x1, x27
	mov	w3, #64
	bl	imp_method_getArgumentType
Lf3d70:
	ldrb	w8, [x23]
	sub	w9, w8, #78
	cmp	w9, #36
	lsl	x9, x22, x9
	and	x9, x9, x20
	ccmp	x9, #0, #4, ls
	b.eq	Lf3d94
	add	x23, x23, #1
	b	Lf3d70
Lf3d94:
	sxtb	w8, w8
	sub	w9, w8, #35
	cmp	w9, #59
	lsl	x9, x22, x9
	mov	x10, #129
	movk	x10, #41088, lsl #16
	movk	x10, #16961, lsl #32
	movk	x10, #2049, lsl #48
	and	x9, x9, x10
	ccmp	x9, #0, #4, ls
	b.ne	Lf3de0
	sub	w8, w8, #99
	cmp	w8, #16
	b.hi	Lf3e78
	lsl	w8, w22, w8
	mov	w9, #16961
	movk	w9, #1, lsl #16
	tst	w8, w9
	b.eq	Lf3df4
Lf3de0:
	add	w28, w28, #1
Lf3de4:
	add	w27, w27, #1
	cmp	w27, w26
	b.ne	Lf3d4c
	b	Lf3e10
Lf3df4:
	mov	w9, #10
	tst	w8, w9
	b.eq	Lf3e78
	add	w19, w19, #1
	b	Lf3de4
Lf3e08:
	mov	w28, #0
	mov	w19, #0
Lf3e10:
	cmp	w28, #6
	mov	x23, x24
	ldp	x24, x27, [sp, #40]
	ldr	x28, [sp, #32]
	b.hi	Lf3ed8
	cmp	w19, #8
	b.hi	Lf3ed8
	adrp	x8, #3403776
	ldr	w8, [x8, #3248]
	cmp	w8, #15
	b.hi	Lf3ed8
	stur	wzr, [x29, #-160]
	sub	x1, x29, #160
	ldr	x0, [sp, #24]
	bl	imp_class_copyMethodList
	ldur	w8, [x29, #-160]
	mov	x9, x0
	cbz	w8, Lf3e70
Lf3e58:
	ldr	x10, [x9]
	cmp	x10, x25
	b.eq	Lf3e88
	add	x9, x9, #8
	subs	x8, x8, #1
	b.ne	Lf3e58
Lf3e70:
	bl	imp_free
	b	Lf3ed8
Lf3e78:
	mov	x23, x24
	ldp	x24, x27, [sp, #40]
	ldr	x28, [sp, #32]
	b	Lf3ed8
Lf3e88:
	bl	imp_free
	mov	x0, x25
	bl	imp_method_getName
	adrp	x19, #3403776
	ldr	w8, [x19, #3248]
	adrp	x9, #3403776
	add	x9, x9, #3256
	str	x0, [x9, x8, lsl #3]
	mov	x0, x25
	bl	imp_method_getImplementation
	ldr	w8, [x19, #3248]
	adrp	x9, #3403776
	add	x9, x9, #3384
	str	x0, [x9, x8, lsl #3]
	add	w8, w8, #1
	str	w8, [x19, #3248]
	mov	x0, x25
	adr	x1, #11840
	nop
	bl	imp_method_setImplementation
Lf3ed8:
	add	x21, x21, #1
	cmp	x21, x27
	b.lo	Lf3cb8
	add	x2, sp, #64
	add	x3, sp, #176
	ldr	x0, [sp, #56]
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, Lf3cb0
Lf3f04:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	adrp	x8, #3362816
	ldr	x0, [x8, #2560]
	adrp	x8, #3338240
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x8, #3403776
	ldr	w8, [x8, #3248]
	str	x8, [sp]
	adrp	x2, #3149824  // str "Accent tint: wrapped %u TikTok colour factories"
	add	x2, x2, #1568
	bl	imp_objc_msgSend
	adrp	x24, #3362816
	ldr	x0, [x24, #2616]
	adrp	x8, #3338240
	ldr	x20, [x8, #2888]  // sel defaultCenter
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3051520
	nop
	ldr	x2, [x8, #160]
	adrp	x8, #3338240
	ldr	x19, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #3059712
	add	x5, x5, #2072
	mov	x1, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x24, #2616]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x25, #3362816
	ldr	x0, [x25, #2984]
	adrp	x8, #3342336
	ldr	x22, [x8, #848]  // sel mainQueue
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #3096576  // str "CLDAdaptiveDidChangeNotification"
	add	x2, x2, #3520
	adrp	x5, #3059712
	add	x5, x5, #2104
	mov	x0, x21
	mov	x1, x19
	mov	x3, #0
	mov	x4, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x24, #2616]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2981888
	ldr	x8, [x8, #384]
	ldr	x21, [x8]
	ldr	x0, [x25, #2984]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x5, #3055616
	add	x5, x5, #2136
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	mov	x3, #0
	mov	x4, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
Lf4080:
	ldur	x8, [x29, #-96]
	adrp	x9, #2981888
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf40b8
	add	sp, sp, #448
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
Lf40b8:
	bl	imp___stack_chk_fail

// @function f40bc   
sub_f40bc:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adr	x0, #-12
	nop
	add	x1, sp, #16
	bl	imp_dladdr
	cbz	w0, Lf411c
	ldr	x0, [sp, #24]
	cbz	x0, Lf411c
	str	xzr, [sp, #8]
	adrp	x1, #2781184
	add	x1, x1, #602
	add	x2, sp, #8
	bl	imp_getsegmentdata
	ldr	x8, [sp, #8]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
	b.eq	Lf411c
	adrp	x9, #3399680
	str	x0, [x9, #3576]
	add	x8, x8, x0
	nop
	str	x8, [x9, #3584]
Lf411c:
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function f4128   
sub_f4128:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x24, #3358720
	ldr	x0, [x24, #2568]
	adrp	x8, #3334144
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3334144
	ldr	x22, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3076096  // str "feature.accentTint"
	add	x2, x2, #1056
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x25, #3338240
	cbz	x19, Lf41ac
	ldr	x1, [x25, #856]
	mov	x0, x19
	bl	imp_objc_msgSend
	b	Lf41b0
Lf41ac:
	mov	w0, #1
Lf41b0:
	adrp	x26, #3399680
	strb	w0, [x26, #3240]
	ldr	x0, [x24, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #3076096  // str "feature.accentSurfaces"
	add	x2, x2, #1600
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	ldrb	w8, [x26, #3240]
	cbz	w8, Lf4210
	cbz	x20, Lf4218
	ldr	x1, [x25, #856]
	mov	x0, x20
	bl	imp_objc_msgSend
	b	Lf421c
Lf4210:
	mov	w0, #0
	b	Lf421c
Lf4218:
	mov	w0, #1
Lf421c:
	adrp	x8, #3399680
	strb	w0, [x8, #3241]
	ldr	x0, [x24, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #3076096  // str "feature.accentText"
	add	x2, x2, #1632
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	ldrb	w8, [x26, #3240]
	cbz	w8, Lf427c
	cbz	x22, Lf4284
	ldr	x1, [x25, #856]
	mov	x0, x22
	bl	imp_objc_msgSend
	b	Lf4288
Lf427c:
	mov	w0, #0
	b	Lf4288
Lf4284:
	mov	w0, #1
Lf4288:
	adrp	x8, #3399680
	strb	w0, [x8, #3242]
	stp	xzr, xzr, [sp, #16]
	stp	xzr, xzr, [sp]
	adrp	x0, #3383296
	add	x0, x0, #440
	ldr	x8, [x0]
	blr	x8
	mov	x23, x0
	mov	w8, #1
	strb	w8, [x0]
	adrp	x8, #3358720
	ldr	x0, [x8, #2640]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3334144
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3334144
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #24
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x5, sp
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	strb	wzr, [x23]
	ldr	x8, [sp, #24]
	adrp	x9, #3379200
	str	x8, [x9, #2560]
	fmov	d0, x8
	adrp	x8, #1867776
	ldr	d1, [x8, #1432]
	fadd	d0, d0, d1
	fmov	d1, #1.00000000
	bl	imp_fmod
	adrp	x8, #3379200
	str	d0, [x8, #2568]
	ldr	d0, [sp, #16]
	fmov	d1, #0.50000000
	fmaxnm	d1, d0, d1
	adrp	x8, #1490944
	ldr	d2, [x8, #1712]
	fcmp	d0, d2
	fmov	d0, xzr
	fcsel	d0, d0, d1, mi
	adrp	x8, #3379200
	str	d0, [x8, #2576]
	adrp	x21, #3399680
	add	x21, x21, #3244
	mov	x0, x21
	bl	imp_os_unfair_lock_lock
	adrp	x8, #3399680
	ldr	x0, [x8, #3048]
	adrp	x8, #3338240
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_os_unfair_lock_unlock
	adrp	x8, #3399680
	ldr	x0, [x8, #3232]
	str	xzr, [x8, #3232]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	ret

// @function f43dc   
sub_f43dc:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	adrp	x26, #3379200
	ldr	d9, [x26, #2560]
	adrp	x25, #3379200
	ldr	d8, [x25, #2576]
	adrp	x23, #3399680
	ldrb	w24, [x23, #3240]
	adrp	x21, #3399680
	ldrb	w22, [x21, #3241]
	adrp	x19, #3399680
	ldrb	w20, [x19, #3242]
	bl	sub_f4128
	cbz	w24, Lf443c
	ldrb	w8, [x23, #3240]
	cmp	w8, #0
	cset	w8, eq
	b	Lf4440
Lf443c:
	mov	w8, #0
Lf4440:
	ldr	d0, [x26, #2560]
	fabd	d1, d9, d0
	adrp	x9, #1490944
	ldr	d0, [x9, #1696]
	fcmp	d1, d0
	b.gt	Lf448c
	ldr	d1, [x25, #2576]
	fabd	d1, d8, d1
	fcmp	d1, d0
	b.gt	Lf448c
	ldrb	w9, [x23, #3240]
	cmp	w24, w9
	b.ne	Lf448c
	ldrb	w9, [x21, #3241]
	cmp	w22, w9
	b.ne	Lf448c
	ldrb	w9, [x19, #3242]
	cmp	w20, w9
	b.eq	Lf44cc
Lf448c:
	adrp	x9, #2981888
	ldr	x9, [x9, #768]
	str	x9, [sp, #8]
	adrp	x9, #1490944
	ldr	d0, [x9, #1808]
	adr	x9, #13328
	nop
	str	d0, [sp, #16]
	adrp	x10, #3047424
	add	x10, x10, #936
	stp	x9, x10, [sp, #24]
	strb	w8, [sp, #40]
	adrp	x0, #2981888
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
Lf44cc:
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #144
	ret

// @function f44ec   
sub_f44ec:
	b	sub_f4128

// @function f44f0   
sub_f44f0:
	adrp	x0, #3145728  // str "back in the app"
	add	x0, x0, #1344
	b	sub_f44fc

// @function f44fc   
sub_f44fc:
	sub	sp, sp, #144
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3399680
	ldrb	w9, [x8, #3568]
	adrp	x22, #2981888
	ldr	x22, [x22, #768]
	adrp	x23, #1490944
	adrp	x21, #2981888
	add	x21, x21, #2368
	tbnz	w9, #0, Lf4598
	mov	w9, #1
	strb	w9, [x8, #3568]
	mov	x0, #0
	mov	w1, #45696
	movk	w1, #3814, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	str	x22, [sp, #40]
	ldr	d0, [x23, #1600]
	str	d0, [sp, #48]
	adr	x8, #22032
	nop
	stp	x8, x21, [sp, #56]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #72]
	adrp	x1, #2981888
	ldr	x1, [x1, #808]
	add	x2, sp, #40
	mov	x0, x20
	bl	imp_dispatch_after
	ldr	x0, [sp, #72]
	bl	imp_objc_release
Lf4598:
	adrp	x8, #3399680
	ldrb	w9, [x8, #3569]
	tbnz	w9, #0, Lf4600
	mov	w9, #1
	strb	w9, [x8, #3569]
	mov	x0, #0
	mov	w1, #35840
	movk	w1, #18310, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	str	x22, [sp]
	ldr	d0, [x23, #1600]
	str	d0, [sp, #8]
	adr	x8, #21948
	nop
	stp	x8, x21, [sp, #16]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x1, #2981888
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x20
	bl	imp_dispatch_after
	ldr	x0, [sp, #32]
	bl	imp_objc_release
Lf4600:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	add	sp, sp, #144
	ret

// @function f4620   
sub_f4620:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x0, #2793472
	add	x0, x0, #2610
	bl	imp_objc_getClass
	adrp	x8, #3338240
	ldr	x1, [x8, #2112]  // sel viewDidAppear:
	adr	x2, #840
	nop
	adrp	x3, #3399680
	add	x3, x3, #3056
	bl	imp_MSHookMessageEx
	adrp	x0, #2400256
	add	x0, x0, #1115
	bl	imp_objc_getClass
	adrp	x8, #3342336
	ldr	x1, [x8, #904]  // sel traitCollectionDidChange:
	adr	x2, #1132
	nop
	adrp	x3, #3399680
	add	x3, x3, #3064
	bl	imp_MSHookMessageEx
	adrp	x0, #2793472
	add	x0, x0, #2627
	bl	imp_objc_getClass
	bl	imp_object_getClass
	adrp	x8, #3338240
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	adr	x2, #1388
	nop
	adrp	x3, #3399680
	add	x3, x3, #3072
	bl	imp_MSHookMessageEx
	adrp	x0, #2793472
	add	x0, x0, #831
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #3342336
	ldr	x1, [x8, #824]  // sel setFillColor:
	adr	x2, #1464
	nop
	adrp	x3, #3399680
	add	x3, x3, #3080
	bl	imp_MSHookMessageEx
	adrp	x8, #3342336
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	adr	x2, #1644
	nop
	adrp	x3, #3399680
	add	x3, x3, #3088
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2793472
	add	x0, x0, #2635
	bl	imp_objc_getClass
	adrp	x8, #3334144
	ldr	x19, [x8, #4064]  // sel setColors:
	adr	x2, #1808
	nop
	adrp	x3, #3399680
	add	x3, x3, #3096
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2793472
	add	x0, x0, #2651
	bl	imp_objc_getClass
	adrp	x8, #3334144
	ldr	x20, [x8, #2976]  // sel setBackgroundColor:
	adr	x2, #2696
	nop
	adrp	x3, #3399680
	add	x3, x3, #3104
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #2793472
	add	x0, x0, #844
	bl	imp_objc_getClass
	mov	x21, x0
	adr	x2, #2792
	nop
	adrp	x3, #3399680
	add	x3, x3, #3112
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #3342336
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adr	x2, #3844
	nop
	adrp	x3, #3399680
	add	x3, x3, #3120
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #2793472
	add	x0, x0, #600
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #3334144
	ldr	x1, [x8, #3536]  // sel setImage:
	adr	x2, #5004
	nop
	adrp	x3, #3399680
	add	x3, x3, #3128
	bl	imp_MSHookMessageEx
	adrp	x8, #3338240
	ldr	x1, [x8, #1272]  // sel didMoveToWindow
	adr	x2, #6360
	nop
	adrp	x3, #3399680
	add	x3, x3, #3136
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #3334144
	ldr	x1, [x8, #3104]  // sel setTintColor:
	adr	x2, #6588
	nop
	adrp	x3, #3399680
	add	x3, x3, #3144
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #2793472
	add	x0, x0, #852
	bl	imp_objc_getClass
	adrp	x8, #3350528
	ldr	x1, [x8, #728]  // sel setBorderColors:forBorderView:
	adr	x2, #6632
	nop
	adrp	x3, #3399680
	add	x3, x3, #3152
	bl	imp_MSHookMessageEx
	adrp	x0, #2793472
	add	x0, x0, #911
	bl	imp_objc_getClass
	adr	x2, #6852
	nop
	adrp	x3, #3399680
	add	x3, x3, #3160
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2793472
	add	x0, x0, #1446
	bl	imp_objc_getClass
	adrp	x8, #3338240
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	adr	x2, #6996
	nop
	adrp	x3, #3399680
	add	x3, x3, #3168
	bl	imp_MSHookMessageEx
	adrp	x0, #2793472
	add	x0, x0, #2658
	bl	imp_objc_getClass
	adrp	x8, #3350528
	ldr	x1, [x8, #736]  // sel updateLayer
	adr	x2, #7608
	nop
	adrp	x3, #3399680
	add	x3, x3, #3176
	bl	imp_MSHookMessageEx
	adrp	x0, #2793472
	add	x0, x0, #2695
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #3342336
	ldr	x1, [x8, #1072]  // sel setEffect:
	adr	x2, #7956
	nop
	adrp	x3, #3399680
	add	x3, x3, #3184
	bl	imp_MSHookMessageEx
	adrp	x8, #3338240
	ldr	x1, [x8, #32]  // sel setAlpha:
	adr	x2, #8104
	nop
	adrp	x3, #3399680
	add	x3, x3, #3192
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3334144
	ldr	x1, [x8, #3160]  // sel setHidden:
	adr	x2, #8268
	nop
	adrp	x3, #3399680
	add	x3, x3, #3200
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2789376
	add	x0, x0, #3237
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #3334144
	ldr	x1, [x8, #3072]  // sel setTextColor:
	adr	x2, #8404
	nop
	adrp	x3, #3399680
	add	x3, x3, #3208
	bl	imp_MSHookMessageEx
	adrp	x8, #3342336
	ldr	x1, [x8, #3328]  // sel setAttributedText:
	adr	x2, #8540
	nop
	adrp	x3, #3399680
	add	x3, x3, #3216
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2793472
	add	x0, x0, #2714
	bl	imp_objc_getClass
	adrp	x8, #3338240
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	adr	x2, #8944
	nop
	adrp	x3, #3399680
	add	x3, x3, #3224
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_MSHookMessageEx

// @function f498c   
sub_f498c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #3399680
	ldr	x8, [x8, #3056]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3399680
	ldrb	w8, [x8, #3240]
	cbz	w8, Lf4a98
	adrp	x8, #3342336
	ldr	x1, [x8, #2416]  // sel isViewLoaded
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Lf4a98
	adrp	x8, #3334144
	ldr	x22, [x8, #3176]  // sel view
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3338240
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Lf4a90
	mov	x21, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3342336
	ldr	x1, [x8, #560]  // sel traitCollection
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3342336
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cmp	x23, #2
	b.ne	Lf4a98
	adrp	x0, #3080192  // str "screen"
	add	x0, x0, #3136
	bl	sub_f44fc
	b	Lf4a98
Lf4a90:
	mov	x0, x20
	bl	imp_objc_release
Lf4a98:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	cmp	w1, #1
	b.ne	Lf4ad0
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_end_catch
Lf4ad0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function f4ad8   
sub_f4ad8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3399680
	ldr	x8, [x8, #3064]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, Lf4bc8
	adrp	x8, #3342336
	ldr	x23, [x8, #568]  // sel userInterfaceStyle
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #3342336
	ldr	x1, [x8, #560]  // sel traitCollection
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.ne	Lf4b78
	mov	x0, x21
	bl	imp_objc_release
	b	Lf4bc8
Lf4b78:
	adrp	x8, #3358720
	ldr	x0, [x8, #2992]
	adrp	x8, #3338240
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3338240
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbnz	x23, Lf4bc8
	adrp	x0, #3145728  // str "theme switch"
	add	x0, x0, #2592
	bl	sub_f44fc
Lf4bc8:
	mov	x0, x20
	bl	imp_objc_release
Lf4bd0:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	cmp	w1, #1
	b.ne	Lf4bfc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lf4bd0
Lf4bfc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function f4c04   
sub_f4c04:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x30
	adrp	x8, #3399680
	ldr	x8, [x8, #3072]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	and	x8, x20, #0xfffffffff
	adrp	x9, #3399680
	ldr	x9, [x9, #3584]
	adrp	x10, #3399680
	ldr	x10, [x10, #3576]
	cmp	x8, x9
	ccmp	x8, x10, #0, lo
	b.hs	Lf4c5c
	bl	sub_f72f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	Lf4c60
Lf4c5c:
	bl	imp_objc_retain
Lf4c60:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function f4c7c   
sub_f4c7c:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x2
	mov	x19, x1
	mov	x21, x0
	adrp	x8, #3399680
	ldr	x3, [x8, #3080]
	and	x8, x30, #0xfffffffff
	adrp	x9, #3399680
	ldr	x9, [x9, #3584]
	adrp	x10, #3399680
	ldr	x10, [x10, #3576]
	cmp	x8, x9
	ccmp	x8, x10, #0, lo
	b.hs	Lf4d28
	str	x3, [sp, #8]
	adrp	x8, #3338240
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3338240
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3096576  // str "cld."
	add	x2, x2, #32
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w23, #0, Lf4d24
	mov	x0, x21
	bl	sub_f9b9c
	tbnz	w0, #0, Lf4d24
	mov	x0, x20
	bl	sub_f9c38
	mov	x20, x0
Lf4d24:
	ldr	x3, [sp, #8]
Lf4d28:
	mov	x0, x21
	mov	x1, x19
	mov	x2, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	br	x3

// @function f4d4c   
sub_f4d4c:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x2
	mov	x19, x1
	mov	x21, x0
	adrp	x8, #3399680
	ldr	x3, [x8, #3088]
	and	x8, x30, #0xfffffffff
	adrp	x9, #3399680
	ldr	x9, [x9, #3584]
	adrp	x10, #3399680
	ldr	x10, [x10, #3576]
	cmp	x8, x9
	ccmp	x8, x10, #0, lo
	b.hs	Lf4df8
	str	x3, [sp, #8]
	adrp	x8, #3338240
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3338240
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3096576  // str "cld."
	add	x2, x2, #32
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w23, #0, Lf4df4
	mov	x0, x21
	bl	sub_f9b9c
	tbnz	w0, #0, Lf4df4
	mov	x0, x20
	bl	sub_f9c38
	mov	x20, x0
Lf4df4:
	ldr	x3, [sp, #8]
Lf4df8:
	mov	x0, x21
	mov	x1, x19
	mov	x2, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	br	x3

// @function f4e1c   
sub_f4e1c:
	sub	sp, sp, #192
	stp	d11, d10, [sp, #64]
	stp	d9, d8, [sp, #80]
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x22, x30
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	and	x8, x22, #0xfffffffff
	adrp	x9, #3399680
	ldr	x9, [x9, #3584]
	adrp	x10, #3399680
	ldr	x10, [x10, #3576]
	cmp	x8, x9
	ccmp	x8, x10, #0, lo
	b.hs	Lf4ebc
	adrp	x8, #3338240
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3338240
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3096576  // str "cld."
	add	x2, x2, #32
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, Lf4ed8
Lf4ebc:
	adrp	x8, #3399680
	ldr	x8, [x8, #3096]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	b	Lf5168
Lf4ed8:
	mov	x0, x19
	mov	x1, x21
	bl	sub_f8aac
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3399680
	ldr	x27, [x8, #3096]
	cbz	x0, Lf4f2c
	mov	x22, x0
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	blr	x27
	mov	x0, x22
	b	Lf5164
	cmp	w1, #1
	b.ne	Lf51b8
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	adrp	x8, #3399680
	ldr	x27, [x8, #3096]
Lf4f2c:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3399680
	ldrb	w8, [x8, #3241]
	cbz	w8, Lf513c
	adrp	x8, #3379200
	ldr	d0, [x8, #2576]
	fcmp	d0, #0.0
	b.eq	Lf513c
	adrp	x0, #3383296
	add	x0, x0, #440
	ldr	x23, [x0]
	blr	x23
	ldrb	w8, [x0]
	tbnz	w8, #0, Lf513c
	adrp	x8, #3358720
	ldr	x0, [x8, #2592]
	adrp	x8, #3334144
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3334144
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, Lf513c
	adrp	x8, #3334144
	ldr	x24, [x8, #3520]  // sel count
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, Lf5194
	stp	x23, xzr, [sp, #48]
	mov	x26, #0
	adrp	x8, #3334144
	ldr	x23, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #3338240
	ldr	x8, [x8, #680]  // sel mutableCopy
	str	x8, [sp, #16]
	adrp	x8, #3334144
	ldr	x9, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	nop
	ldr	x8, [x8, #3136]
	stp	x8, x9, [sp, #32]
	adrp	x8, #3338240
	adrp	x9, #1867776
	ldr	d10, [x9, #1440]
	adrp	x9, #1490944
	ldr	d8, [x9, #3160]
	fmov	d9, #1.00000000
	ldr	x8, [x8, #3848]
	str	x8, [sp, #24]
Lf5000:
	mov	x0, x22
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	bl	imp_CFGetTypeID
	mov	x25, x0
	bl	imp_CGColorGetTypeID
	cmp	x25, x0
	b.ne	Lf5118
	mov	x0, x28
	bl	imp_CGColorGetColorSpace
	bl	imp_CGColorSpaceGetModel
	cmp	w0, #1
	b.ne	Lf5118
	mov	x0, x28
	bl	imp_CGColorGetNumberOfComponents
	cmp	x0, #4
	b.lo	Lf5118
	mov	x0, x28
	bl	imp_CGColorGetComponents
	ldr	d0, [x0]
	fcmp	d0, d10
	b.le	Lf5118
	mov	x25, x0
	ldr	d0, [x0, #8]
	fcmp	d0, d10
	b.le	Lf5118
	ldr	d0, [x25, #16]
	fcmp	d0, d10
	b.le	Lf5118
	ldr	x0, [sp, #56]
	cbnz	x0, Lf5098
	mov	x0, x22
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
Lf5098:
	str	x0, [sp, #56]
	adrp	x0, #3379200
	add	x0, x0, #440
	ldr	x8, [sp, #48]
	blr	x8
	str	x0, [sp, #8]
	mov	w8, #1
	strb	w8, [x0]
	adrp	x8, #3354624
	ldr	x0, [x8, #2696]
	adrp	x8, #3375104
	ldr	d0, [x8, #2560]
	ldr	d3, [x25, #24]
	ldr	x1, [sp, #40]
	mov	v1.16b, v8.16b
	mov	v2.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #56]
	ldr	x1, [sp, #24]
	mov	x3, x26
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x8, [sp, #8]
	strb	wzr, [x8]
Lf5118:
	mov	x0, x28
	bl	imp_objc_release
	add	x26, x26, #1
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x26, x0
	b.lo	Lf5000
	b	Lf5198
Lf513c:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x23, x0
Lf5148:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x20
	mov	x2, x23
	blr	x27
	mov	x0, x23
Lf5164:
	bl	imp_objc_release
Lf5168:
	mov	x0, x19
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	add	sp, sp, #192
	b	imp_objc_release
Lf5194:
	str	xzr, [sp, #56]
Lf5198:
	ldr	x24, [sp, #56]
	cmp	x24, #0
	csel	x0, x22, x24, eq
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	b	Lf5148
Lf51b8:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function f51c0   
sub_f51c0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x8, x0
	and	x9, x30, #0xfffffffff
	adrp	x10, #3395584
	ldr	x10, [x10, #3584]
	adrp	x11, #3395584
	ldr	x11, [x11, #3576]
	cmp	x9, x10
	ccmp	x9, x11, #0, lo
	b.hs	Lf5208
	adrp	x9, #3395584
	ldr	x3, [x9, #3104]
	mov	x0, x8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x3
Lf5208:
	adrp	x0, #3379200
	add	x0, x0, #464
	ldr	x9, [x0]
	blr	x9
	mov	x19, x0
	ldrb	w20, [x0]
	mov	w9, #1
	strb	w9, [x0]
	adrp	x9, #3395584
	ldr	x9, [x9, #3104]
	mov	x0, x8
	blr	x9
	strb	w20, [x19]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function f5248   
sub_f5248:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x8, x30
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	adrp	x9, #2977792
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	str	x9, [sp, #40]
	adrp	x0, #3379200
	add	x0, x0, #464
	ldr	x9, [x0]
	blr	x9
	ldrb	w9, [x0]
	tbnz	w9, #0, Lf5300
	and	x8, x8, #0xfffffffff
	adrp	x9, #3395584
	ldr	x9, [x9, #3584]
	adrp	x10, #3395584
	ldr	x10, [x10, #3576]
	cmp	x8, x9
	ccmp	x8, x10, #0, lo
	b.hs	Lf5300
	adrp	x8, #3334144
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3334144
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3092480  // str "cld."
	add	x2, x2, #32
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, Lf534c
Lf5300:
	adrp	x8, #3395584
	ldr	x3, [x8, #3112]
	ldr	x8, [sp, #40]
	adrp	x9, #2977792
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf5680
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
Lf532c:
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #144
	br	x3
Lf534c:
	adrp	x26, #3395584
	ldrb	w8, [x26, #3241]
	cbz	x21, Lf5520
	cbz	w8, Lf5520
	adrp	x8, #3342336
	ldr	x1, [x8, #2496]  // sel delegate
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	add	x1, sp, #8
	mov	x0, x21
	bl	sub_f9108
	cbz	w0, Lf5518
	ldr	d8, [sp, #8]
	adrp	x8, #1486848
	ldr	d0, [x8, #2960]
	fcmp	d8, d0
	b.mi	Lf53b4
	adrp	x8, #1486848
	ldr	d0, [x8, #1864]
	fcmp	d8, d0
	b.gt	Lf53b4
	mov	x23, #0
	b	Lf5444
Lf53b4:
	mov	x0, x21
	mov	x1, x22
	bl	sub_f91b8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, Lf5444
	mov	x0, x23
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3330048
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3395584
	ldr	x8, [x8, #3112]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x0, x21
Lf5404:
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #2977792
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf5680
	mov	x0, x22
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #144
	b	imp_objc_release
Lf5444:
	adrp	x8, #1863680
	ldr	d0, [x8, #1440]
	fcmp	d8, d0
	b.le	Lf5510
	ldr	d1, [sp, #32]
	adrp	x8, #1863680
	ldr	d2, [x8, #1448]
	fcmp	d1, d2
	b.le	Lf5510
	ldr	d1, [sp, #16]
	fcmp	d1, d0
	b.le	Lf5510
	ldr	d1, [sp, #24]
	fcmp	d1, d0
	b.le	Lf5510
	adrp	x8, #3354624
	ldr	x0, [x8, #2744]
	adrp	x8, #3330048
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3330048
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, Lf5510
	adrp	x8, #3338240
	ldr	x1, [x8, #560]  // sel traitCollection
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3338240
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	cmp	x25, #2
	b.ne	Lf5510
	adrp	x8, #3395584
	ldr	x24, [x8, #3112]
	mov	x0, x21
	bl	sub_f9c38
	mov	x2, x0
	mov	x0, x20
	mov	x1, x19
	blr	x24
	mov	x0, x23
	b	Lf5404
Lf5510:
	mov	x0, x23
	bl	imp_objc_release
Lf5518:
	mov	x0, x22
	bl	imp_objc_release
Lf5520:
	adrp	x8, #3395584
	ldr	x0, [x8, #3112]
	str	x0, [sp]
	ldrb	w8, [x26, #3241]
	cbz	w8, Lf5544
	adrp	x8, #3375104
	ldr	d0, [x8, #2576]
	fcmp	d0, #0.0
	b.ne	Lf5578
Lf5544:
	mov	x0, x21
	bl	sub_f9c38
Lf554c:
	mov	x2, x0
	ldr	x8, [sp, #40]
	adrp	x9, #2977792
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf5680
	mov	x0, x20
	mov	x1, x19
	ldr	x3, [sp]
	b	Lf532c
Lf5578:
	adrp	x22, #3379200
	add	x22, x22, #440
	ldr	x23, [x22]
	mov	x0, x22
	blr	x23
	cbz	x21, Lf5544
	ldrb	w8, [x0]
	cbnz	w8, Lf5544
	mov	x0, x21
	bl	imp_CGColorGetColorSpace
	bl	imp_CGColorSpaceGetModel
	cmp	w0, #1
	b.ne	Lf5544
	mov	x0, x21
	bl	imp_CGColorGetNumberOfComponents
	cmp	x0, #4
	b.lo	Lf5544
	mov	x0, x21
	bl	imp_CGColorGetComponents
	ldr	d1, [x0]
	adrp	x8, #1863680
	ldr	d0, [x8, #1440]
	fcmp	d1, d0
	b.le	Lf5544
	ldr	d1, [x0, #8]
	fcmp	d1, d0
	b.le	Lf5544
	ldr	d1, [x0, #16]
	fcmp	d1, d0
	b.le	Lf5544
	ldr	d0, [x0, #24]
	adrp	x8, #1863680
	ldr	d1, [x8, #1448]
	fcmp	d0, d1
	b.le	Lf5544
	adrp	x24, #3395584
	ldr	x0, [x24, #3232]
	cbnz	x0, Lf5670
	mov	x0, x22
	blr	x23
	mov	x21, x0
	mov	w8, #1
	strb	w8, [x0]
	adrp	x8, #3354624
	ldr	x0, [x8, #2696]
	adrp	x8, #3375104
	ldr	d0, [x8, #2560]
	adrp	x8, #3330048
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	adrp	x8, #1486848
	ldr	d1, [x8, #3160]
	fmov	d2, #1.00000000
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x24, #3232]
	str	x0, [x24, #3232]
	mov	x0, x8
	bl	imp_objc_release
	strb	wzr, [x21]
	ldr	x0, [x24, #3232]
Lf5670:
	adrp	x8, #3330048
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	b	Lf554c
Lf5680:
	bl	imp___stack_chk_fail

// @function f5684   
sub_f5684:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x22, x3
	mov	x19, x1
	mov	x21, x0
	adrp	x8, #2977792
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3395584
	ldrb	w8, [x8, #3240]
	cbz	w8, Lf5a94
	adrp	x8, #3358720
	ldr	x0, [x8, #8]
	adrp	x8, #3330048
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3330048
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Lf5a94
	adrp	x8, #3346432
	ldr	x1, [x8, #760]  // sel keyPath
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #3330048
	ldr	x26, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3096576  // str "fillColor"
	add	x2, x2, #1696
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lf576c
	adrp	x2, #3141632  // str "strokeColor"
	add	x2, x2, #2912
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, Lf5934
Lf576c:
	mov	x0, x23
	bl	imp_objc_release
Lf5774:
	adrp	x8, #3334144
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3334144
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3092480  // str "cld."
	add	x2, x2, #32
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	cbnz	w27, Lf5958
	mov	x0, x21
	bl	sub_f9b9c
	mov	x26, x0
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w26, #0, Lf5a94
	adrp	x8, #3330048
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #3354624
	ldr	x0, [x8, #3384]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Lf5964
	adrp	x8, #3354624
	ldr	x0, [x8, #2784]
	adrp	x8, #3330048
	ldr	x1, [x8, #3920]  // sel array
	stp	x21, x19, [sp, #16]
	str	x22, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	adrp	x8, #3346432
	ldr	x1, [x8, #768]  // sel values
	str	x23, [sp]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3330048
	ldr	x26, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf590c
	ldr	x8, [sp, #48]
	ldr	x19, [x8]
Lf5880:
	mov	x21, #0
	adrp	x8, #3330048
	ldr	x27, [x8, #3936]  // sel addObject:
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
Lf5894:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	Lf58ac
	mov	x0, x25
	bl	imp_objc_enumerationMutation
Lf58ac:
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x21, lsl #3]
	mov	x0, x28
	bl	sub_fa264
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, #0
	csel	x2, x28, x0, eq
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x22, x21
	b.ne	Lf5894
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x25
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lf5880
Lf590c:
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3338240
	ldr	x1, [x8]  // sel setValues:
	ldp	x23, x22, [sp]
	mov	x0, x23
	mov	x2, x24
	ldp	x21, x19, [sp, #16]
	bl	imp_objc_msgSend
	b	Lf5a80
Lf5934:
	adrp	x2, #3141632  // str "backgroundColor"
	add	x2, x2, #2944
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x23
	bl	imp_objc_release
	cbnz	w26, Lf5774
Lf5958:
	mov	x0, x23
	bl	imp_objc_release
	b	Lf5a94
Lf5964:
	adrp	x8, #3354624
	ldr	x0, [x8, #3480]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Lf5a88
	mov	x0, x23
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #3346432
	ldr	x1, [x8, #776]  // sel fromValue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_fa264
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3338240
	ldr	x1, [x8, #728]  // sel setFromValue:
	mov	x0, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3346432
	ldr	x1, [x8, #784]  // sel toValue
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_fa264
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3338240
	ldr	x1, [x8, #736]  // sel setToValue:
	mov	x0, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3346432
	ldr	x1, [x8, #792]  // sel byValue
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_fa264
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3346432
	ldr	x1, [x8, #800]  // sel setByValue:
	mov	x0, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
Lf5a80:
	mov	x0, x24
	bl	imp_objc_release
Lf5a88:
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x23
Lf5a94:
	adrp	x8, #3395584
	ldr	x8, [x8, #3120]
	mov	x0, x21
	mov	x1, x19
	mov	x2, x20
	mov	x3, x22
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2977792
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf5af8
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
Lf5af8:
	bl	imp___stack_chk_fail
	b	Lf5b18
	b	Lf5b18
	b	Lf5b08
Lf5b08:
	stp	x22, x21, [sp, #8]
	str	x19, [sp, #24]
	b	Lf5b18
	b	Lf5b18
Lf5b18:
	cmp	w1, #1
	b.ne	Lf5b34
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	ldp	x21, x19, [sp, #16]
	ldr	x22, [sp, #8]
	b	Lf5a94
Lf5b34:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function f5b3c   
sub_f5b3c:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #624
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #2977792
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3395584
	ldrb	w8, [x8, #3240]
	cbz	w8, Lf5bb4
	adrp	x28, #3375104
	ldr	x1, [x28, #2592]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Lf5d34
	bl	imp_objc_release
Lf5bb4:
	mov	x0, x19
	bl	imp_objc_retain
Lf5bbc:
	mov	w25, #0
Lf5bc0:
	adrp	x8, #3375104
	ldr	x1, [x8, #2600]
	cmp	w25, #0
	csel	x2, xzr, x19, eq
	mov	x0, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	cbz	w25, Lf5cc8
	adrp	x8, #3354624
	ldr	x0, [x8, #2696]
	adrp	x8, #3375104
	add	x8, x8, #2560
	adrp	x9, #3375104
	add	x9, x9, #2568
	cmp	w25, #2
	csel	x8, x9, x8, eq
	ldr	d0, [x8]
	adrp	x8, #3375104
	ldr	d2, [x8, #2576]
	fmov	d1, xzr
	fcmp	d2, #0.0
	b.eq	Lf5c44
	ldr	d1, [x8, #2576]
	str	d1, [sp, #32]
	ldr	d2, [sp, #32]
	adrp	x9, #1486848
	ldr	d1, [x9, #1616]
	fcmp	d2, d1
	b.le	Lf5c38
	ldr	d1, [sp, #32]
Lf5c38:
	adrp	x9, #1486848
	ldr	d2, [x9, #1672]
	fmin	d1, d1, d2
Lf5c44:
	ldr	d2, [x8, #2576]
	fcmp	d2, #0.0
	ccmp	w25, #1, #0, eq
	adrp	x8, #1486848
	ldr	d2, [x8, #1864]
	nop
	ldr	d3, [x8, #3448]
	fcsel	d2, d3, d2, eq
	adrp	x8, #3330048
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3330048
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3342336
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	x0, x19
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	b	Lf5ccc
Lf5cc8:
	mov	x22, x19
Lf5ccc:
	adrp	x8, #3395584
	ldr	x8, [x8, #3128]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2977792
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf60a0
	add	sp, sp, #624
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
Lf5d34:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	cbz	x0, Lf5d94
	adrp	x8, #3346432
	ldr	x1, [x8, #552]  // sel renderingMode
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.eq	Lf5d94
	adrp	x8, #3346432
	ldr	x1, [x8, #808]  // sel images
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3330048
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x24, Lf5e2c
Lf5d94:
	mov	w25, #0
Lf5d98:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_retain
	cbz	w25, Lf5bc0
	adrp	x8, #3334144
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Lf5bc0
	mov	x22, x0
	mov	x0, x21
	bl	sub_f9f7c
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, Lf5bc0
	ldr	x22, [x28, #2592]
	adrp	x8, #3354624
	ldr	x0, [x8, #2576]
	adrp	x8, #3330048
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
	b	Lf5bbc
Lf5e2c:
	adrp	x8, #3346432
	ldr	x1, [x8, #816]  // sel imageAsset
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, Lf5ea4
	adrp	x8, #3346432
	ldr	x1, [x8, #560]  // sel isSymbolImage
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w24, #0, Lf5d94
	adrp	x24, #3375104
	ldr	x1, [x24, #2608]
	mov	x0, x22
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, Lf5eb0
	adrp	x8, #3346432
	ldr	x1, [x8, #824]  // sel intValue
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x25, x0
	b	Lf6094
Lf5ea4:
	mov	x0, x23
	bl	imp_objc_release
	b	Lf5d94
Lf5eb0:
	mov	x0, x22
	bl	imp_objc_retainAutorelease
	adrp	x8, #3334144
	ldr	x1, [x8, #2136]  // sel CGImage
	str	x0, [sp]
	bl	imp_objc_msgSend
	mov	x26, x0
	cbz	x0, Lf5ee8
	mov	x0, x26
	bl	imp_CGImageGetWidth
	mov	x27, x0
	mov	x0, x26
	bl	imp_CGImageGetHeight
	b	Lf5eec
Lf5ee8:
	mov	x27, #0
Lf5eec:
	mov	w25, #0
	cmp	x0, #320
	b.hi	Lf6050
	cmp	x27, #320
	b.hi	Lf6050
	cbz	x26, Lf6050
	cbz	x27, Lf6050
	cbz	x0, Lf6050
	add	x0, sp, #32
	mov	w1, #576
	bl	imp_bzero
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x27, x0
	add	x0, sp, #32
	mov	w1, #12
	mov	w2, #12
	mov	w3, #8
	mov	w4, #48
	mov	x5, x27
	mov	w6, #16385
	bl	imp_CGBitmapContextCreate
	mov	x25, x0
	mov	x0, x27
	bl	imp_CGColorSpaceRelease
	cbz	x25, Lf6050
	fmov	d2, #12.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x25
	mov	v3.16b, v2.16b
	mov	x1, x26
	bl	imp_CGContextDrawImage
	mov	x0, x25
	bl	imp_CGContextRelease
	mov	x24, #0
	mov	w26, #0
	mov	w25, #0
	mov	w27, #0
	adrp	x8, #1486848
	ldr	d8, [x8, #3168]
	nop
	ldr	d9, [x8, #1624]
	fmov	d10, #1.00000000
Lf5f98:
	add	x8, sp, #32
	add	x8, x8, x24
	ldr	b0, [x8, #3]
	ucvtf	d0, d0
	fdiv	d2, d0, d8
	fcmp	d2, d9
	b.mi	Lf602c
	ldr	b0, [x8]
	ucvtf	d0, d0
	fdiv	d0, d0, d8
	fdiv	d0, d0, d2
	fminnm	d0, d0, d10
	ldr	b1, [x8, #1]
	ucvtf	d1, d1
	fdiv	d1, d1, d8
	fdiv	d1, d1, d2
	fminnm	d1, d1, d10
	ldr	b3, [x8, #2]
	ucvtf	d3, d3
	fdiv	d3, d3, d8
	fdiv	d2, d3, d2
	fminnm	d2, d2, d10
	add	x0, sp, #24
	add	x1, sp, #16
	add	x2, sp, #8
	bl	sub_f7448
	ldp	d1, d0, [sp, #16]
	ldr	d2, [sp, #8]
	bl	sub_f7504
	cbz	w0, Lf601c
	cbz	w26, Lf6024
	cmp	w0, w26
	b.eq	Lf6024
Lf601c:
	add	w27, w27, #1
	b	Lf6028
Lf6024:
	mov	x26, x0
Lf6028:
	add	w25, w25, #1
Lf602c:
	add	x24, x24, #4
	cmp	x24, #576
	b.ne	Lf5f98
	add	w8, w27, w27, lsl #2
	lsl	w8, w8, #1
	cmp	w8, w25
	ccmp	w25, #0, #4, le
	csel	w25, wzr, w26, eq
	adrp	x24, #3371008
Lf6050:
	ldr	x26, [x24, #2608]
	adrp	x8, #3350528
	ldr	x0, [x8, #2576]
	adrp	x8, #3338240
	ldr	x1, [x8, #448]  // sel numberWithUnsignedInt:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [sp]
	mov	x1, x26
	mov	x2, x27
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x27
	bl	imp_objc_release
Lf6094:
	mov	x0, x23
	bl	imp_objc_release
	b	Lf5d98
Lf60a0:
	bl	imp___stack_chk_fail

// @function f60a4   
sub_f60a4:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #3391488
	ldr	x8, [x8, #3136]
	blr	x8
	adrp	x23, #3371008
	ldr	x1, [x23, #2600]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, Lf6190
	adrp	x8, #3330048
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Lf6190
	mov	x21, x0
	mov	x0, x19
	bl	sub_f9f7c
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, Lf6190
	adrp	x8, #3371008
	ldr	x21, [x8, #2592]
	adrp	x8, #3350528
	ldr	x0, [x8, #2576]
	adrp	x8, #3325952
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	ldr	x1, [x23, #2600]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3325952
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
Lf6190:
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function f61a8   
sub_f61a8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3391488
	ldr	x22, [x8, #3144]
	mov	x0, x2
	bl	sub_fa2cc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x22
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function f6200   
sub_f6200:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x3
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x1, x22
	bl	sub_e002c
Lf6240:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	bl	sub_fa59c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
Lf6264:
	adrp	x8, #3391488
	ldr	x8, [x8, #3152]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x23
	mov	x3, x19
	blr	x8
	mov	x0, x19
	mov	x1, x23
	bl	sub_e02f8
Lf628c:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	cmp	w1, #1
	b.ne	Lf62f4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lf628c
	cmp	w1, #1
	b.ne	Lf62f4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x23, x22
	b	Lf6264
	cmp	w1, #1
	b.ne	Lf62f4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lf6240
Lf62f4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function f62fc   
sub_f62fc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	sub_e002c
Lf632c:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	bl	sub_fa59c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
Lf6350:
	adrp	x8, #3391488
	ldr	x8, [x8, #3160]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x22
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	Lf63b0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x22, x21
	b	Lf6350
	cmp	w1, #1
	b.ne	Lf63b0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lf632c
Lf63b0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function f63b8   
sub_f63b8:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x19, x0
	adrp	x8, #2973696
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3391488
	ldr	x8, [x8, #3168]
	blr	x8
	mov	x0, x19
	bl	sub_faa6c
Lf6400:
	adrp	x8, #3391488
	ldrb	w8, [x8, #3241]
	cbz	w8, Lf65d0
	adrp	x8, #3371008
	ldr	d0, [x8, #2576]
	fcmp	d0, #0.0
	b.eq	Lf65d0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	adrp	x8, #3330048
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3325952
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	str	x0, [sp, #40]
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf65c8
	ldr	x8, [sp, #64]
	ldr	x19, [x8]
Lf646c:
	mov	x23, #0
	adrp	x8, #3325952
	ldr	x21, [x8, #2928]  // sel class
	nop
	ldr	x22, [x8, #2936]
	nop
	ldr	x9, [x8, #2728]
	adrp	x8, #3334144
	ldr	x8, [x8, #1064]  // sel effect
	stp	x8, x9, [sp, #24]
	adrp	x8, #3334144
	ldr	x8, [x8, #1072]  // sel setEffect:
	str	x8, [sp, #16]
	adrp	x8, #3330048
	ldr	x26, [x8, #32]  // sel setAlpha:
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
	adrp	x8, #3325952
	ldr	x27, [x8, #3160]  // sel setHidden:
Lf64b8:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	Lf64d0
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
Lf64d0:
	ldr	x8, [sp, #56]
	ldr	x28, [x8, x23, lsl #3]
	adrp	x8, #3350528
	ldr	x0, [x8, #3520]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, Lf65a0
	adrp	x8, #3371008
	ldr	x20, [x8, #2616]
	adrp	x8, #3350528
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #32]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x28
	mov	x1, x20
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_retain
	mov	x28, x0
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, Lf6578
	mov	x0, x28
	ldr	x1, [sp, #16]
	mov	x2, #0
	bl	imp_objc_msgSend
Lf6578:
	fmov	d0, xzr
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x27
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
Lf65a0:
	add	x23, x23, #1
	cmp	x24, x23
	b.ne	Lf64b8
	add	x2, sp, #48
	add	x3, sp, #112
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lf646c
Lf65c8:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
Lf65d0:
	ldur	x8, [x29, #-96]
	adrp	x9, #2973696
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf6608
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	ret
Lf6608:
	bl	imp___stack_chk_fail
	b	Lf6628
	cmp	w1, #1
	b.ne	Lf663c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lf6400
	b	Lf6628
Lf6628:
	cmp	w1, #1
	b.ne	Lf663c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lf65d0
Lf663c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function f6644   
sub_f6644:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #3391488
	ldr	x8, [x8, #3176]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3330048
	ldr	x20, [x8, #1408]  // sel superview
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, Lf6770
	adrp	x8, #3325952
	ldr	x22, [x8, #2928]  // sel class
	adrp	x8, #3330048
	ldr	x23, [x8, #616]  // sel containsString:
	nop
	ldr	x24, [x8, #1280]
	adrp	x25, #3137536  // str "ProfileBackgroundView"
	add	x25, x25, #3008
Lf66bc:
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	cmp	x26, x21
	b.eq	Lf6770
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	cbnz	w27, Lf6768
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	cmp	x21, x26
	b.eq	Lf6770
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x26
	cbnz	x26, Lf66bc
	b	Lf6770
Lf6768:
	mov	x0, x21
	bl	sub_faa6c
Lf6770:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_release
	b	Lf679c
Lf679c:
	cmp	w1, #1
	b.ne	Lf67c4
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_end_catch
Lf67c4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function f67cc   
sub_f67cc:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3391488
	ldr	x23, [x8, #3184]
	nop
	ldrb	w8, [x8, #3241]
	cbz	w8, Lf6854
	adrp	x8, #3371008
	ldr	d0, [x8, #2576]
	fcmp	d0, #0.0
	b.eq	Lf6854
	adrp	x8, #3371008
	ldr	x1, [x8, #2616]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x0, #0
	csel	x2, x19, xzr, eq
	mov	x0, x21
	mov	x1, x20
	blr	x23
	mov	x0, x22
	bl	imp_objc_release
	b	Lf6864
Lf6854:
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x23
Lf6864:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function f687c   
sub_f687c:
	sub	sp, sp, #80
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	v8.16b, v0.16b
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3391488
	ldr	x2, [x8, #3192]
	nop
	ldrb	w8, [x8, #3241]
	cbz	w8, Lf691c
	adrp	x8, #3371008
	ldr	d0, [x8, #2576]
	fcmp	d0, #0.0
	b.eq	Lf691c
	adrp	x8, #3371008
	ldr	x1, [x8, #2616]
	mov	x0, x20
	str	x2, [sp, #8]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	fmov	d0, xzr
	fcsel	d0, d8, d0, eq
	mov	x0, x20
	mov	x1, x19
	ldr	x2, [sp, #8]
	blr	x2
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release
Lf691c:
	mov	x0, x20
	mov	x1, x19
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #80
	br	x2

// @function f6940   
sub_f6940:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x2
	mov	x19, x1
	mov	x21, x0
	adrp	x8, #3391488
	ldr	x3, [x8, #3200]
	nop
	ldrb	w8, [x8, #3241]
	cbz	w8, Lf69d8
	adrp	x8, #3371008
	ldr	d0, [x8, #2576]
	fcmp	d0, #0.0
	b.eq	Lf69d8
	adrp	x8, #3371008
	ldr	x1, [x8, #2616]
	mov	x0, x21
	str	x3, [sp, #8]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x0, #0
	cset	w8, ne
	orr	w2, w8, w20
	mov	x0, x21
	mov	x1, x19
	ldr	x3, [sp, #8]
	blr	x3
	mov	x0, x22
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release
Lf69d8:
	mov	x0, x21
	mov	x1, x19
	mov	x2, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	br	x3

// @function f69f8   
sub_f69f8:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3391488
	ldr	x3, [x8, #3208]
	and	x8, x30, #0xfffffffff
	adrp	x9, #3391488
	ldr	x9, [x9, #3584]
	adrp	x10, #3391488
	ldr	x10, [x10, #3576]
	cmp	x8, x9
	ccmp	x8, x10, #0, lo
	b.hs	Lf6a80
	mov	x0, x2
	str	x3, [sp, #8]
	bl	sub_fa2cc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	ldr	x3, [sp, #8]
	blr	x3
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release
Lf6a80:
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	br	x3

// @function f6a9c   
sub_f6a9c:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x22, x30
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3391488
	ldr	x27, [x8, #3216]
	and	x8, x22, #0xfffffffff
	adrp	x9, #3391488
	ldr	x9, [x9, #3584]
	adrp	x10, #3391488
	ldr	x10, [x10, #3576]
	cmp	x8, x9
	ccmp	x8, x10, #0, lo
	b.hs	Lf6c24
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3391488
	ldrb	w8, [x8, #3242]
	cbz	w8, Lf6c08
	adrp	x8, #3350528
	ldr	x0, [x8, #3120]
	adrp	x8, #3325952
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3325952
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, Lf6c08
	adrp	x8, #3325952
	ldr	x23, [x8, #2944]  // sel length
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, Lf6c08
	str	xzr, [sp, #56]
	adrp	x8, #2973696
	ldr	x8, [x8, #216]
	ldr	x24, [x8]
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2973696
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	adrp	x8, #1482752
	ldr	d0, [x8, #1776]
	str	d0, [sp, #16]
	adr	x8, #21224
	nop
	adrp	x9, #3047424
	add	x9, x9, #1000
	stp	x8, x9, [sp, #24]
	add	x8, sp, #56
	stp	x22, x8, [sp, #40]
	adrp	x8, #3342336
	ldr	x25, [x8, #160]  // sel enumerateAttribute:inRange:options:usingBlock:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x26, x0
	add	x6, sp, #8
	mov	x1, x25
	mov	x2, x24
	mov	x3, #0
	mov	x4, x23
	mov	x5, #0
	bl	imp_objc_msgSend
	ldr	x8, [sp, #56]
	cmp	x8, #0
	csel	x0, x26, x8, eq
	bl	imp_objc_retain
	mov	x22, x0
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
Lf6c08:
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	blr	x27
	mov	x0, x22
	bl	imp_objc_release
	b	Lf6c34
Lf6c24:
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x27
Lf6c34:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret

// @function f6c5c   
sub_f6c5c:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x3
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #3391488
	ldr	x4, [x8, #3224]
	and	x8, x30, #0xfffffffff
	adrp	x9, #3391488
	ldr	x9, [x9, #3584]
	adrp	x10, #3391488
	ldr	x10, [x10, #3576]
	cmp	x8, x9
	ccmp	x8, x10, #0, lo
	b.hs	Lf6cec
	mov	x0, x2
	str	x4, [sp, #8]
	bl	sub_fa2cc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	mov	x3, x19
	ldr	x4, [sp, #8]
	blr	x4
	mov	x0, x22
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release
Lf6cec:
	mov	x0, x21
	mov	x1, x20
	mov	x3, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	br	x4

// @function f6d0c   
sub_f6d0c:
	sub	sp, sp, #224
	stp	d15, d14, [sp, #80]
	stp	d13, d12, [sp, #96]
	stp	d11, d10, [sp, #112]
	stp	d9, d8, [sp, #128]
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	v8.16b, v7.16b
	mov	v9.16b, v6.16b
	mov	v10.16b, v5.16b
	mov	v11.16b, v4.16b
	mov	v12.16b, v3.16b
	mov	v13.16b, v2.16b
	mov	v14.16b, v1.16b
	mov	v15.16b, v0.16b
	mov	x22, x7
	mov	x23, x6
	mov	x24, x5
	mov	x25, x4
	mov	x26, x3
	mov	x20, x2
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3391488
	ldr	w8, [x8, #3248]
	cbz	w8, Lf6ef8
	adrp	x9, #3391488
	add	x9, x9, #3384
	adrp	x10, #3391488
	add	x10, x10, #3256
Lf6d98:
	ldr	x11, [x10]
	cmp	x11, x21
	b.eq	Lf6db8
	add	x9, x9, #8
	add	x10, x10, #8
	subs	x8, x8, #1
	b.ne	Lf6d98
	b	Lf6ef8
Lf6db8:
	ldr	x8, [x9]
	cbz	x8, Lf6ef8
	mov	v0.16b, v15.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v12.16b
	mov	v4.16b, v11.16b
	mov	v5.16b, v10.16b
	mov	v6.16b, v9.16b
	mov	v7.16b, v8.16b
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	mov	x3, x26
	mov	x4, x25
	mov	x5, x24
	mov	x6, x23
	mov	x7, x22
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #3391488
	ldrb	w8, [x8, #3240]
	cbz	w8, Lf6f34
	adrp	x25, #3350528
	ldr	x0, [x25, #2696]
	adrp	x8, #3325952
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3325952
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, Lf6f34
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3330048
	ldr	x1, [x8, #616]  // sel containsString:
	adrp	x2, #3137536  // str "Dynamic"
	add	x2, x2, #1664
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w24, Lf70ac
	ldr	x22, [x25, #2696]
	adrp	x8, #2973696
	ldr	x8, [x8, #768]
	str	x8, [sp, #40]
	adrp	x8, #1482752
	ldr	d0, [x8, #1600]
	str	d0, [sp, #48]
	adr	x8, #1008
	nop
	adrp	x9, #3047424
	add	x9, x9, #2168
	stp	x8, x9, [sp, #56]
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #72]
	adrp	x8, #3342336
	ldr	x1, [x8, #744]  // sel colorWithDynamicProvider:
	add	x2, sp, #40
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	b	Lf6f40
Lf6ef8:
	mov	x22, #0
Lf6efc:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	d9, d8, [sp, #128]
	ldp	d11, d10, [sp, #112]
	ldp	d13, d12, [sp, #96]
	ldp	d15, d14, [sp, #80]
	add	sp, sp, #224
	b	imp_objc_autoreleaseReturnValue
Lf6f34:
	mov	x0, x23
	bl	imp_objc_retain
Lf6f3c:
	mov	x22, x0
Lf6f40:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3391488
	ldrb	w8, [x8, #3241]
	cbz	w8, Lf6efc
	adrp	x8, #3371008
	ldr	d0, [x8, #2576]
	fcmp	d0, #0.0
	b.eq	Lf6efc
	mov	x0, x21
	bl	imp_NSStringFromSelector
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3330048
	ldr	x1, [x8, #616]  // sel containsString:
	adrp	x2, #3137536  // str "olorName"
	add	x2, x2, #1600
	bl	imp_objc_msgSend
	tbz	w0, #0, Lf70a0
	adrp	x26, #3350528
	ldr	x0, [x26, #2696]
	adrp	x8, #3325952
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3325952
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w25, Lf6efc
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3350528
	ldr	x0, [x8, #2632]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Lf7098
	adrp	x8, #3325952
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3133440  // str "BG"
	add	x2, x2, #1632
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, Lf7098
	ldr	x21, [x26, #2696]
	adrp	x8, #2969600
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1478656
	ldr	d0, [x8, #1600]
	adr	x8, #132
	nop
	adrp	x9, #3043328
	add	x9, x9, #2168
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	str	x22, [sp, #32]
	adrp	x8, #3338240
	ldr	x23, [x8, #744]  // sel colorWithDynamicProvider:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x24, x0
	mov	x2, sp
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
Lf7098:
	mov	x0, x20
	b	Lf70a4
Lf70a0:
	mov	x0, x21
Lf70a4:
	bl	imp_objc_release
	b	Lf6efc
Lf70ac:
	mov	x0, x23
	bl	sub_f72f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	Lf6f3c

// @function f70c0   
sub_f70c0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	ldr	x19, [x0, #32]
	adrp	x8, #3330048
	ldr	x21, [x8, #912]  // sel resolvedColorWithTraitCollection:
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3330048
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	cmp	x20, #2
	b.ne	Lf7140
	bl	sub_f7164
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	Lf7144
Lf7140:
	bl	imp_objc_retain
Lf7144:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function f7164   
sub_f7164:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x20, #3371008
	add	x20, x20, #440
	ldr	x21, [x20]
	mov	x0, x20
	blr	x21
	ldrb	w8, [x0]
	tbnz	w8, #0, Lf7270
	adrp	x8, #3325952
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	sub	x2, x29, #40
	add	x3, sp, #48
	add	x4, sp, #40
	add	x5, sp, #32
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	d0, [sp, #32]
	fmov	d1, #0.50000000
	fcmp	d0, d1
	ccmp	w0, #0, #4, pl
	b.eq	Lf7270
	ldur	d0, [x29, #-40]
	ldp	d2, d1, [sp, #40]
	add	x0, sp, #24
	add	x1, sp, #16
	add	x2, sp, #8
	bl	sub_f7448
	ldr	d1, [sp, #16]
	adrp	x8, #1478656
	ldr	d0, [x8, #1880]
	fcmp	d1, d0
	b.gt	Lf7270
	ldr	d1, [sp, #8]
	fcmp	d1, d0
	b.gt	Lf7270
	mov	x0, x20
	blr	x21
	mov	x21, x0
	mov	w8, #1
	strb	w8, [x0]
	adrp	x8, #3346432
	ldr	x0, [x8, #2696]
	adrp	x8, #3366912
	ldr	d0, [x8, #2560]
	adrp	x8, #1478656
	ldr	d2, [x8, #1648]
	fadd	d1, d1, d2
	nop
	ldr	d2, [x8, #2976]
	fmaxnm	d2, d1, d2
	ldr	d3, [sp, #32]
	adrp	x8, #3321856
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	adrp	x8, #1478656
	ldr	d1, [x8, #3064]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	strb	wzr, [x21]
	b	Lf727c
Lf7270:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
Lf727c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	b	imp_objc_autoreleaseReturnValue

// @function f729c   
sub_f729c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x2, x1
	ldr	x0, [x0, #32]
	adrp	x8, #3330048
	ldr	x1, [x8, #912]  // sel resolvedColorWithTraitCollection:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_f72f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function f72f0   
sub_f72f0:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3387392
	ldrb	w8, [x8, #3240]
	cbz	w8, Lf73c0
	adrp	x20, #3371008
	add	x20, x20, #440
	ldr	x22, [x20]
	mov	x0, x20
	blr	x22
	cbz	x19, Lf73c0
	ldrb	w8, [x0]
	cbnz	w8, Lf73c0
	adrp	x8, #3325952
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	add	x2, sp, #56
	add	x3, sp, #48
	add	x4, sp, #40
	add	x5, sp, #32
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, Lf73c0
	ldp	d1, d0, [sp, #48]
	ldr	d2, [sp, #40]
	add	x0, sp, #24
	add	x1, sp, #16
	add	x2, sp, #8
	bl	sub_f7448
	ldp	d8, d0, [sp, #16]
	ldr	d9, [sp, #8]
	mov	v1.16b, v8.16b
	mov	v2.16b, v9.16b
	bl	sub_f7504
	mov	x3, x0
	mov	x0, x20
	blr	x22
	mov	w8, #1
	strb	w8, [x0]
	add	x0, sp, #56
	add	x1, sp, #48
	add	x2, sp, #40
	cbz	w3, Lf73f8
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	sub_f75ac
	b	Lf7404
Lf73c0:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
Lf73cc:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_autorelease
	mov	x0, x21
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	d9, d8, [sp, #64]
	add	sp, sp, #128
	ret
Lf73f8:
	add	x3, sp, #32
	bl	sub_f76c4
	tbz	w0, #0, Lf743c
Lf7404:
	adrp	x8, #3346432
	ldr	x0, [x8, #2696]
	ldp	d1, d0, [sp, #48]
	ldp	d3, d2, [sp, #32]
	adrp	x8, #3325952
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
Lf7428:
	mov	x21, x0
	mov	x0, x20
	blr	x22
	strb	wzr, [x0]
	b	Lf73cc
Lf743c:
	mov	x0, x19
	bl	imp_objc_retain
	b	Lf7428

// @function f7448   
sub_f7448:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	fcmp	d1, d2
	fcsel	d3, d2, d1, mi
	fcsel	d5, d1, d2, mi
	fcmp	d3, d0
	fcsel	d4, d3, d0, gt
	fcmp	d5, d0
	fcsel	d3, d0, d5, gt
	fsub	d3, d4, d3
	str	d4, [x2]
	fdiv	d6, d3, d4
	fcmp	d4, #0.0
	fmov	d5, xzr
	fcsel	d6, d6, d5, gt
	str	d6, [x1]
	fcmp	d3, #0.0
	b.ls	Lf74f4
	fcmp	d4, d0
	b.ne	Lf74b4
	fsub	d0, d1, d2
	fdiv	d0, d0, d3
	fmov	d1, #6.00000000
	bl	imp_fmod
	b	Lf74dc
Lf74b4:
	fcmp	d4, d1
	fsub	d1, d0, d1
	fdiv	d1, d1, d3
	fmov	d4, #4.00000000
	fadd	d1, d1, d4
	fsub	d0, d2, d0
	fdiv	d0, d0, d3
	fmov	d2, #2.00000000
	fadd	d0, d0, d2
	fcsel	d0, d1, d0, ne
Lf74dc:
	fmov	d1, #6.00000000
	fdiv	d0, d0, d1
	fmov	d1, #1.00000000
	fadd	d1, d0, d1
	fcmp	d0, #0.0
	fcsel	d5, d1, d0, mi
Lf74f4:
	str	d5, [x19]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function f7504   
sub_f7504:
	adrp	x8, #1478656
	ldr	d3, [x8, #1616]
	fcmp	d1, d3
	nop
	b.lt	Lf7548
	ldr	d4, [x8, #1656]
	fcmp	d2, d4
	b.lt	Lf7548
	mov	w0, #1
	adrp	x9, #1855488
	ldr	d4, [x9, #1456]
	fcmp	d0, d4
	b.ge	Lf75a8
	adrp	x9, #1482752
	ldr	d4, [x9, #592]
	fcmp	d0, d4
	b.ls	Lf75a8
Lf7548:
	fcmp	d0, d3
	b.hi	Lf7574
	adrp	x9, #1855488
	ldr	d3, [x9, #1464]
	fcmp	d0, d3
	fmov	d3, #0.50000000
	fccmp	d1, d3, #8, ge
	fccmp	d2, d3, #8, ge
	b.lt	Lf7574
	mov	w0, #2
	ret
Lf7574:
	adrp	x9, #1478656
	ldr	d3, [x9, #1632]
	fcmp	d2, d3
	ldr	d2, [x8, #1656]
	fccmp	d1, d2, #8, ge
	adrp	x8, #1482752
	ldr	d1, [x8, #80]
	fccmp	d0, d1, #8, ge
	adrp	x8, #1478656
	ldr	d1, [x8, #1568]
	fccmp	d0, d1, #2, ge
	mov	w8, #3
	csel	w0, w8, wzr, ls
Lf75a8:
	ret

// @function f75ac   
sub_f75ac:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v3.16b, v0.16b
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #3366912
	add	x8, x8, #2560
	adrp	x9, #3366912
	add	x9, x9, #2568
	cmp	w3, #2
	csel	x8, x9, x8, eq
	ldr	d0, [x8]
	adrp	x8, #3366912
	ldr	d2, [x8, #2576]
	fmov	d4, xzr
	fcmp	d2, #0.0
	b.eq	Lf7638
	adrp	x9, #1478656
	ldr	d2, [x9, #1624]
	fmul	d2, d3, d2
	ldr	d3, [x8, #2576]
	nop
	ldr	d4, [x9, #1576]
	fmul	d3, d3, d4
	fadd	d2, d2, d3
	nop
	ldr	d3, [x9, #1656]
	fmaxnm	d2, d2, d3
	nop
	ldr	d3, [x9, #1672]
	fmin	d4, d2, d3
Lf7638:
	ldr	d2, [x8, #2576]
	fcmp	d2, #0.0
	ccmp	w3, #1, #0, eq
	adrp	x8, #1478656
	ldr	d2, [x8, #3448]
	fminnm	d2, d1, d2
	fmov	d3, #0.50000000
	fmaxnm	d1, d1, d3
	fcsel	d2, d2, d1, eq
	adrp	x8, #3346432
	ldr	x0, [x8, #2696]
	adrp	x8, #3321856
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	fmov	d3, #1.00000000
	mov	v1.16b, v4.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x8, #4607182418800017408
	str	x8, [sp, #8]
	adrp	x8, #3325952
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	add	x5, sp, #8
	mov	x2, x21
	mov	x3, x20
	mov	x4, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function f76c4   
sub_f76c4:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #3387392
	ldrb	w8, [x8, #3241]
	cbz	w8, Lf774c
	adrp	x23, #3366912
	ldr	d0, [x23, #2576]
	fcmp	d0, #0.0
	b.eq	Lf774c
	mov	x22, x3
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	ldr	d0, [x0]
	ldr	d1, [x1]
	ldr	d2, [x2]
	add	x0, sp, #24
	add	x1, sp, #16
	add	x2, sp, #8
	bl	sub_f7448
	ldp	d2, d1, [sp, #8]
	adrp	x8, #1478656
	ldr	d0, [x8, #1880]
	fcmp	d2, d0
	cset	w8, ls
	adrp	x9, #1855488
	add	x9, x9, #1488
	ldr	d3, [x9, w8, uxtw #3]
	fcmp	d1, d3
	b.le	Lf7768
Lf774c:
	mov	w0, #0
Lf7750:
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	ret
Lf7768:
	adrp	x8, #1478656
	ldr	d1, [x8, #1992]
	fcmp	d2, d1
	b.lt	Lf77a0
	adrp	x8, #1855488
	ldr	d1, [x8, #1440]
	fcmp	d2, d1
	b.hi	Lf77a0
	ldr	d1, [x22]
	fcmp	d1, d0
	b.le	Lf77a0
	adrp	x8, #1478656
	ldr	d1, [x8, #3136]
	b	Lf7850
Lf77a0:
	adrp	x8, #1478656
	ldr	d1, [x8, #4064]
	fcmp	d2, d1
	b.hi	Lf781c
	ldr	d3, [x22]
	fcmp	d3, d1
	b.lt	Lf781c
	adrp	x8, #1478656
	ldr	d1, [x8, #2976]
	fcmp	d3, d1
	b.hi	Lf781c
	ldr	d0, [x23, #2576]
	str	d0, [sp]
	ldr	d1, [sp]
	fmov	d0, #0.50000000
	fcmp	d1, d0
	b.le	Lf77e8
	ldr	d0, [sp]
Lf77e8:
	adrp	x8, #1478656
	ldr	d1, [x8, #1608]
	fmin	d1, d0, d1
	nop
	ldr	d0, [x8, #1688]
	fmul	d0, d3, d0
	nop
	ldr	d2, [x8, #1792]
	fmin	d0, d0, d2
	str	d0, [x22]
	nop
	ldr	d2, [x8, #1624]
	b	Lf7850
Lf781c:
	mov	w0, #0
	adrp	x8, #1478656
	ldr	d1, [x8, #3048]
	fcmp	d2, d1
	b.lt	Lf7750
	fcmp	d2, d0
	b.hi	Lf7750
	ldr	d0, [x22]
	fmov	d1, #0.50000000
	fcmp	d0, d1
	b.le	Lf774c
	adrp	x8, #1478656
	ldr	d1, [x8, #2352]
Lf7850:
	adrp	x8, #3346432
	ldr	x0, [x8, #2696]
	adrp	x8, #3366912
	ldr	d0, [x8, #2560]
	adrp	x8, #3321856
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x8, #4607182418800017408
	str	x8, [sp]
	adrp	x8, #3325952
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	mov	x5, sp
	mov	x2, x21
	mov	x3, x20
	mov	x4, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	w0, #1
	b	Lf7750

// @function f78b0   
sub_f78b0:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #496
	str	x0, [sp]
	adrp	x8, #2969600
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
	adrp	x8, #3346432
	ldr	x0, [x8, #2992]
	adrp	x8, #3325952
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3325952
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3321856
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #160
	sub	x3, x29, #224
	str	x20, [sp, #48]
	mov	x0, x20
	str	x1, [sp, #64]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf7b54
	mov	x21, x0
	ldr	x8, [sp, #176]
	ldr	x20, [x8]
	adrp	x22, #3346432
	str	x20, [sp, #8]
Lf796c:
	mov	x23, #0
	adrp	x8, #3321856
	ldr	x24, [x8, #2928]  // sel class
	nop
	ldr	x25, [x8, #2936]
	adrp	x8, #3325952
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x25, [sp, #16]
	stp	x24, x21, [sp, #32]
Lf7990:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	Lf79a8
	ldr	x0, [sp, #48]
	bl	imp_objc_enumerationMutation
Lf79a8:
	ldr	x8, [sp, #168]
	ldr	x19, [x8, x23, lsl #3]
	ldr	x0, [x22, #3000]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, Lf7b28
	str	x23, [sp, #56]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	mov	x0, x19
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #96
	add	x3, sp, #224
	str	x0, [sp, #72]
	ldr	x1, [sp, #64]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #88]
	cbz	x0, Lf7b0c
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	str	x8, [sp, #80]
Lf7a20:
	mov	x27, #0
	adrp	x8, #3338240
	ldr	x28, [x8, #752]  // sel overrideUserInterfaceStyle
	adrp	x8, #3330048
	ldr	x19, [x8, #560]  // sel traitCollection
	nop
	ldr	x20, [x8, #568]
	adrp	x8, #3334144
	ldr	x25, [x8, #1560]  // sel setOverrideUserInterfaceStyle:
	adrp	x8, #3325952
	ldr	x22, [x8, #1232]  // sel layoutIfNeeded
Lf7a4c:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	ldr	x9, [sp, #80]
	cmp	x8, x9
	b.eq	Lf7a68
	ldr	x0, [sp, #72]
	bl	imp_objc_enumerationMutation
Lf7a68:
	ldr	x8, [sp, #104]
	ldr	x23, [x8, x27, lsl #3]
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	x26, #2
	mov	w8, #1
	cinc	x2, x8, ne
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	add	x27, x27, #1
	ldr	x8, [sp, #88]
	cmp	x27, x8
	b.lo	Lf7a4c
	add	x2, sp, #96
	add	x3, sp, #224
	ldp	x1, x0, [sp, #64]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #88]
	cbnz	x0, Lf7a20
Lf7b0c:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x20, [sp, #8]
	ldp	x24, x21, [sp, #32]
	adrp	x22, #3346432
	ldr	x23, [sp, #56]
	ldr	x25, [sp, #24]
Lf7b28:
	add	x23, x23, #1
	cmp	x23, x21
	b.lo	Lf7990
	add	x2, sp, #160
	sub	x3, x29, #224
	ldr	x0, [sp, #48]
	ldr	x1, [sp, #64]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, Lf796c
Lf7b54:
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x8, [sp]
	ldrb	w8, [x8, #32]
	cbz	w8, Lf7b7c
	adrp	x0, #3133440  // str "tint off"
	add	x0, x0, #1696
	mov	w1, #1
	bl	sub_f7bc4
	b	Lf7b88
Lf7b7c:
	adrp	x0, #3112960  // str "settings"
	add	x0, x0, #1568
	bl	sub_f44fc
Lf7b88:
	ldur	x8, [x29, #-96]
	adrp	x9, #2969600
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf7bc0
	add	sp, sp, #496
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
Lf7bc0:
	bl	imp___stack_chk_fail

// @function f7bc4   
sub_f7bc4:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #512
	mov	x19, x1
	adrp	x8, #2969600
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x23, x0
	bl	sub_246678
	tbnz	w0, #0, Lf7f74
	adrp	x8, #3387392
	ldrb	w8, [x8, #3240]
	cmp	w8, #0
	ccmp	w19, #0, #0, eq
	b.eq	Lf7f74
	adrp	x22, #3346432
	ldr	x0, [x22, #2992]
	adrp	x8, #3325952
	ldr	x19, [x8, #944]  // sel sharedApplication
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3325952
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #2
	b.eq	Lf7f74
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #176]
	ldr	x0, [x22, #2992]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3325952
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3321856
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #176
	sub	x3, x29, #224
	mov	x0, x20
	str	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf7f6c
	str	xzr, [sp, #88]
	ldr	x8, [sp, #192]
	ldr	x21, [x8]
	adrp	x22, #3346432
	adrp	x25, #3072000  // str "Keyboard"
	add	x25, x25, #128
	str	x20, [sp, #40]
	stp	x23, x21, [sp, #24]
Lf7ce8:
	mov	x23, #0
	adrp	x8, #3321856
	ldr	x8, [x8, #2928]  // sel class
	str	x8, [sp, #96]
	adrp	x8, #3321856
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	adrp	x8, #3325952
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x24, [sp, #56]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
	str	x26, [sp, #48]
Lf7d18:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	Lf7d30
	mov	x0, x20
	bl	imp_objc_enumerationMutation
Lf7d30:
	ldr	x8, [sp, #184]
	ldr	x19, [x8, x23, lsl #3]
	ldr	x0, [x22, #3000]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Lf7ef4
	str	x23, [sp, #72]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	mov	x0, x19
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #112
	add	x3, sp, #240
	str	x0, [sp, #104]
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf7edc
	ldr	x8, [sp, #128]
	ldr	x23, [x8]
	ldr	x21, [sp, #96]
Lf7da4:
	mov	x22, #0
	adrp	x8, #3325952
	ldr	x28, [x8, #1464]  // sel isHidden
	nop
	ldr	x19, [x8, #616]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
Lf7dc0:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	Lf7dd8
	ldr	x0, [sp, #104]
	bl	imp_objc_enumerationMutation
Lf7dd8:
	ldr	x8, [sp, #120]
	ldr	x20, [x8, x22, lsl #3]
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lf7e98
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, Lf7e28
	mov	x0, x26
	bl	imp_objc_release
	b	Lf7e98
Lf7e28:
	mov	x24, x25
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x19
	adrp	x2, #3072000  // str "TextEffects"
	add	x2, x2, #160
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	tbz	w21, #0, Lf7e78
	mov	x25, x24
	b	Lf7e94
Lf7e78:
	mov	x0, x20
	mov	w1, #60
	mov	x25, x24
	bl	sub_f7fc0
	ldr	x8, [sp, #88]
	add	x8, x0, x8
	str	x8, [sp, #88]
Lf7e94:
	ldr	x21, [sp, #96]
Lf7e98:
	add	x22, x22, #1
	cmp	x27, x22
	b.ne	Lf7dc0
	b	Lf7ec0
	cmp	w1, #1
	ldr	x21, [sp, #96]
	b.ne	Lf7fb8
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lf7e98
Lf7ec0:
	add	x2, sp, #112
	add	x3, sp, #240
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lf7da4
Lf7edc:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldp	x21, x20, [sp, #32]
	adrp	x22, #3346432
	ldp	x24, x23, [sp, #64]
	ldr	x26, [sp, #48]
Lf7ef4:
	add	x23, x23, #1
	cmp	x23, x26
	b.ne	Lf7d18
	add	x2, sp, #176
	sub	x3, x29, #224
	mov	x0, x20
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lf7ce8
	mov	x0, x20
	bl	imp_objc_release
	ldr	x23, [sp, #24]
	ldr	x11, [sp, #88]
	cbz	x11, Lf7f74
	adrp	x8, #3387392
	ldr	w9, [x8, #3512]
	add	w10, w9, #1
	str	w10, [x8, #3512]
	cmp	w9, #5
	b.gt	Lf7f74
	adrp	x8, #3346432
	ldr	x0, [x8, #2560]
	adrp	x8, #3321856
	ldr	x1, [x8, #2712]  // sel log:
	stp	x11, x23, [sp]
	adrp	x2, #3133440  // str "accent: re-synced %lu backgrounds (%@)"
	add	x2, x2, #1728
	bl	imp_objc_msgSend
	b	Lf7f74
Lf7f6c:
	mov	x0, x20
	bl	imp_objc_release
Lf7f74:
	mov	x0, x23
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2969600
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf7fb4
	add	sp, sp, #512
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
Lf7fb4:
	bl	imp___stack_chk_fail
Lf7fb8:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function f7fc0   
sub_f7fc0:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #544
	mov	x25, x1
	adrp	x8, #2969600
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #3321856
	ldr	x23, [x8, #1536]  // sel backgroundColor
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x21, #3325952
	adrp	x24, #3317760
	str	x23, [sp, #40]
	cbz	x0, Lf81a0
	adrp	x8, #3317760
	ldr	x1, [x8, #2928]  // sel class
	mov	x0, x27
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3321856
	ldr	x20, [x8, #616]  // sel containsString:
	adrp	x2, #3129344  // str "Dynamic"
	add	x2, x2, #1664
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, Lf8074
	mov	x0, x19
	bl	imp_objc_release
	b	Lf8098
Lf8074:
	adrp	x2, #3129344  // str "Provider"
	add	x2, x2, #1760
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w20, Lf81a0
Lf8098:
	ldr	x1, [x21, #560]
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3325952
	ldr	x1, [x8, #912]  // sel resolvedColorWithTraitCollection:
	mov	x0, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x20, [x24, #2984]
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #3317760
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3317760
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	ldr	x23, [sp, #40]
	bl	imp_objc_release
	cbz	x21, Lf81a8
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x21
	bl	imp_CGColorEqualToColor
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	tbz	w21, #0, Lf81a8
	mov	x22, #0
	b	Lf81ac
Lf81a0:
	mov	x22, #0
	b	Lf81b8
Lf81a8:
	mov	w22, #1
Lf81ac:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x21, #3325952
Lf81b8:
	adrp	x8, #3321856
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x26
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x20, #3325952
	str	w25, [sp, #28]
	cbz	x0, Lf84cc
	ldr	x1, [x21, #560]
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x8, x20
	mov	x20, x0
	ldr	x1, [x8, #568]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cmp	x21, #2
	b.ne	Lf84c0
	str	x27, [sp, #8]
	adrp	x8, #3342336
	ldr	x19, [x8, #2784]
	ldr	x20, [x24, #2984]
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3321856
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3321856
	ldr	x21, [x8, #184]  // sel sublayers
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3317760
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	x25, Lf831c
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3321856
	ldr	x1, [x8, #1504]  // sel addObjectsFromArray:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
Lf831c:
	str	x26, [sp, #16]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #176]
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #3317760
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #176
	sub	x3, x29, #240
	str	x0, [sp, #88]
	str	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf849c
	mov	x27, x0
	ldr	x8, [sp, #192]
	ldr	x25, [x8]
	adrp	x24, #3342336
Lf8368:
	mov	x23, #0
	adrp	x8, #3317760
	ldr	x21, [x8, #2928]  // sel class
	nop
	ldr	x20, [x8, #2936]
	adrp	x8, #3321856
	ldr	x9, [x8, #192]  // sel name
	nop
	ldr	x8, [x8, #520]
	stp	x8, x9, [sp, #72]
	adrp	x8, #3330048
	ldr	x9, [x8, #2560]  // sel colors
	adrp	x8, #3317760
	ldr	x8, [x8, #4064]  // sel setColors:
	stp	x8, x9, [sp, #56]
Lf83a4:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	Lf83bc
	ldr	x0, [sp, #88]
	bl	imp_objc_enumerationMutation
Lf83bc:
	ldr	x8, [sp, #184]
	ldr	x26, [x8, x23, lsl #3]
	ldr	x0, [x24, #2832]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, Lf8470
	mov	x0, x26
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #72]
	adrp	x2, #3080192  // str "cld."
	add	x2, x2, #32
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w28, #0, Lf8470
	mov	x0, x26
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x26
	bl	sub_f8aac
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, Lf8460
	mov	x0, x26
	ldr	x1, [sp, #56]
	mov	x2, x19
	bl	imp_objc_msgSend
	add	x22, x22, #1
Lf8460:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
Lf8470:
	add	x23, x23, #1
	cmp	x23, x27
	b.lo	Lf83a4
	add	x2, sp, #176
	sub	x3, x29, #240
	ldr	x0, [sp, #88]
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, Lf8368
Lf849c:
	ldr	x19, [sp, #88]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x27, x26, [sp, #8]
	ldr	w25, [sp, #28]
	ldr	x23, [sp, #40]
	adrp	x24, #3317760
Lf84c0:
	adrp	x21, #3325952
	adrp	x20, #3325952
	b	Lf84d4
Lf84cc:
	mov	x0, x19
	bl	imp_objc_release
Lf84d4:
	mov	x0, x26
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, Lf85e4
	mov	x25, x20
	mov	x28, x24
	ldr	x24, [x24, #2984]
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, Lf85f0
	ldr	x1, [x21, #560]
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [x25, #568]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cmp	x23, #2
	b.ne	Lf8608
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x23, [sp, #40]
	mov	x1, x23
	bl	imp_objc_msgSend
	add	x1, sp, #368
	bl	sub_f9108
	cbz	w0, Lf8620
	ldr	d1, [sp, #392]
	ldr	d0, [sp, #368]
	adrp	x8, #1851392
	ldr	d2, [x8, #1472]
	fcmp	d1, d2
	mov	x20, x25
	b.le	Lf894c
	adrp	x8, #1474560
	ldr	d2, [x8, #2960]
	fcmp	d0, d2
	b.pl	Lf894c
	ldr	d3, [sp, #376]
	fcmp	d3, d2
	b.pl	Lf894c
	ldr	d3, [sp, #384]
	fcmp	d3, d2
	b.pl	Lf894c
	mov	x0, x21
	bl	imp_objc_release
	b	Lf899c
Lf85e4:
	mov	x0, x19
	bl	imp_objc_release
	b	Lf8638
Lf85f0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x24, x28
	b	Lf8614
Lf8608:
	ldr	x23, [sp, #40]
	mov	x24, x28
	adrp	x21, #3325952
Lf8614:
	mov	x20, x25
	ldr	w25, [sp, #28]
	b	Lf8638
Lf8620:
	mov	x20, x25
Lf8624:
	mov	x0, x21
	bl	imp_objc_release
Lf862c:
	mov	x24, x28
	ldr	w25, [sp, #28]
	adrp	x21, #3325952
Lf8638:
	ldr	x1, [x21, #560]  // sel traitCollection
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x20, #568]
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	Lf86ec
	ldr	x24, [x24, #2984]
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, Lf86e4
	adrp	x8, #3317760
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	adrp	x8, #3342336
	ldr	x0, [x8, #3368]
	adrp	x8, #3321856
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #1474560
	ldr	d9, [x8, #1608]
	fmul	d0, d2, d9
	fcmp	d8, d0
	b.ge	Lf8804
	mov	x0, x23
	bl	imp_objc_release
Lf86e4:
	mov	x0, x20
	bl	imp_objc_release
Lf86ec:
	mov	x0, x19
	bl	imp_objc_release
Lf86f4:
	subs	w19, w25, #1
	b.lt	Lf87b4
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	adrp	x8, #3321856
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3317760
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	add	x3, sp, #240
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf87ac
	mov	x23, x0
	ldr	x8, [sp, #112]
	ldr	x24, [x8]
Lf8750:
	mov	x25, #0
Lf8754:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Lf876c
	mov	x0, x20
	bl	imp_objc_enumerationMutation
Lf876c:
	ldr	x8, [sp, #104]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x19
	bl	sub_f7fc0
	add	x22, x0, x22
	add	x25, x25, #1
	cmp	x25, x23
	b.lo	Lf8754
	add	x2, sp, #96
	add	x3, sp, #240
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, Lf8750
Lf87ac:
	mov	x0, x20
	bl	imp_objc_release
Lf87b4:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2965504
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf8aa8
	mov	x0, x22
	add	sp, sp, #544
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
Lf8804:
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x8, #4633641066610819072
	fmov	d0, x8
	fcmp	d8, d0
	b.lt	Lf86f4
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_CGColorGetColorSpace
	bl	imp_CGColorSpaceGetModel
	cmp	w0, #1
	b.ne	Lf86f4
	mov	x0, x19
	bl	imp_CGColorGetNumberOfComponents
	cmp	x0, #4
	b.lo	Lf86f4
	mov	x0, x19
	bl	imp_CGColorGetComponents
	mov	x19, x0
	ldp	d0, d1, [x0]
	ldr	d2, [x0, #16]
	add	x0, sp, #368
	add	x1, sp, #168
	add	x2, sp, #160
	bl	sub_f7448
	ldr	d0, [sp, #160]
	fcmp	d0, d9
	b.lt	Lf86f4
	ldr	d0, [sp, #168]
	adrp	x8, #1474560
	ldr	d1, [x8, #1792]
	fcmp	d0, d1
	b.hi	Lf86f4
	ldr	d0, [x19, #24]
	adrp	x8, #1474560
	ldr	d1, [x8, #1672]
	fcmp	d0, d1
	b.le	Lf86f4
	adrp	x8, #3383296
	ldrb	w8, [x8, #3241]
	cbz	w8, Lf8a34
	adrp	x8, #3362816
	ldr	d0, [x8, #2576]
	fcmp	d0, #0.0
	b.eq	Lf8a34
	adrp	x8, #3342336
	ldr	x0, [x8, #2696]
	adrp	x8, #3321856
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	fmov	d3, #1.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	fmov	d2, xzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_f7164
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	b	Lf8a54
Lf894c:
	adrp	x8, #1474560
	ldr	d2, [x8, #1648]
	fcmp	d1, d2
	b.lt	Lf8624
	adrp	x8, #1474560
	ldr	d2, [x8, #1880]
	fcmp	d1, d2
	b.hi	Lf8624
	adrp	x8, #1474560
	ldr	d8, [x8, #1864]
	fcmp	d0, d8
	b.le	Lf8624
	ldr	d0, [sp, #376]
	fcmp	d0, d8
	b.le	Lf8624
	ldr	d9, [sp, #384]
	mov	x0, x21
	bl	imp_objc_release
	fcmp	d9, d8
	b.le	Lf862c
Lf899c:
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x1, x26
	bl	sub_f91b8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x21, Lf8624
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3317760
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3317760
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x20, x25
	bl	imp_objc_release
	add	x22, x22, #1
	b	Lf8624
Lf8a34:
	adrp	x8, #3342336
	ldr	x0, [x8, #2696]
	adrp	x8, #3317760
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lf8a54:
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #3317760
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3317760
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x22, x22, #1
	b	Lf86ec
Lf8aa8:
	bl	imp___stack_chk_fail

// @function f8aac   
sub_f8aac:
	stp	d13, d12, [sp, #-144]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	sub	sp, sp, #480
	mov	x20, x1
	adrp	x8, #2965504
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3383296
	ldrb	w8, [x8, #3241]
	cbz	w8, Lf8b34
	adrp	x8, #3362816
	ldr	d0, [x8, #2576]
	fcmp	d0, #0.0
	b.eq	Lf8b34
	adrp	x0, #3366912
	add	x0, x0, #440
	ldr	x21, [x0]
	blr	x21
	ldrb	w8, [x0]
	tbz	w8, #0, Lf8b90
Lf8b34:
	mov	x23, #0
Lf8b38:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #2965504
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf9104
	mov	x0, x23
	add	sp, sp, #480
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #144
	b	imp_objc_autoreleaseReturnValue
Lf8b90:
	adrp	x8, #3342336
	ldr	x0, [x8, #2592]
	adrp	x8, #3317760
	ldr	x26, [x8, #2928]  // sel class
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3317760
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, #0
	cbz	x20, Lf8b38
	cbz	w0, Lf8b38
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #3317760
	ldr	x24, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	add	x3, sp, #336
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf8cec
	stp	x22, x21, [sp, #32]
	ldr	x8, [sp, #128]
	ldr	x28, [x8]
	adrp	x8, #1474560
	ldr	d10, [x8, #3160]
	nop
	ldr	d11, [x8, #1648]
	nop
	ldr	d8, [x8, #1856]
Lf8c28:
	mov	x21, #0
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
Lf8c34:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	Lf8c4c
	mov	x0, x23
	bl	imp_objc_enumerationMutation
Lf8c4c:
	ldr	x8, [sp, #120]
	ldr	x22, [x8, x21, lsl #3]
	mov	x0, x22
	bl	imp_CFGetTypeID
	mov	x27, x0
	bl	imp_CGColorGetTypeID
	cmp	x27, x0
	b.ne	Lf8cc4
	add	x1, sp, #304
	mov	x0, x22
	bl	sub_f9108
	cbz	w0, Lf8cc4
	ldp	d0, d1, [sp, #304]
	ldr	d2, [sp, #320]
	fcmp	d1, d2
	fcsel	d3, d2, d1, mi
	fcmp	d0, d3
	fcsel	d3, d3, d0, mi
	fcmp	d3, d10
	b.hi	Lf8cc4
	fcmp	d1, d2
	fcsel	d1, d1, d2, mi
	fcmp	d0, d1
	fcsel	d0, d0, d1, mi
	fsub	d0, d3, d0
	fcmp	d0, d11
	b.hi	Lf8cc4
	ldr	d0, [sp, #328]
	fcmp	d0, d8
	b.gt	Lf8cf8
Lf8cc4:
	add	x21, x21, #1
	cmp	x25, x21
	b.ne	Lf8c34
	add	x2, sp, #112
	add	x3, sp, #336
	mov	x0, x23
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lf8c28
Lf8cec:
	mov	x0, x23
	bl	imp_objc_release
	b	Lf8b34
Lf8cf8:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	sub_f9470
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, Lf8e34
	adrp	x8, #3325952
	ldr	x1, [x8, #560]  // sel traitCollection
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3325952
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	Lf8e2c
	mov	x0, x21
	bl	sub_f958c
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	cbz	w28, Lf8e34
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3321856
	ldr	x1, [x8, #616]  // sel containsString:
	adrp	x2, #3129344  // str "DarkLayer"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	fmov	d12, #1.00000000
	str	x21, [sp, #24]
	cbz	w0, Lf8e44
	mov	x0, x21
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #3383296
	ldr	x8, [x8, #3560]
	cmn	x8, #1
	str	x22, [sp, #16]
	b.ne	Lf90ec
Lf8dbc:
	ldr	x25, [sp, #32]
	mov	w21, #0
	adrp	x8, #3321856
	ldr	x28, [x8, #1408]  // sel superview
	adrp	x22, #3383296
Lf8dd0:
	ldr	x2, [x22, #3552]
	cbz	x2, Lf8de8
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lf8fe8
Lf8de8:
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	cmp	w21, #4
	b.hi	Lf8e1c
	add	w21, w21, #1
	mov	x26, x27
	cbnz	x27, Lf8dd0
Lf8e1c:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	b	Lf8e48
Lf8e2c:
	mov	x0, x27
	bl	imp_objc_release
Lf8e34:
	mov	x23, #0
Lf8e38:
	mov	x0, x21
	bl	imp_objc_release
	b	Lf8b38
Lf8e44:
	mov	x0, x22
Lf8e48:
	bl	imp_objc_release
Lf8e4c:
	adrp	x22, #3366912
	add	x22, x22, #440
	ldr	x21, [sp, #40]
	adrp	x8, #3321856
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	blr	x21
	mov	w8, #1
	strb	w8, [x0]
	adrp	x21, #3317760
	ldr	x1, [x21, #3520]  // sel count
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	x0, Lf8fd0
	mov	x24, #0
	adrp	x8, #3317760
	ldr	x25, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x8, [x8, #4056]
	str	x8, [sp, #32]
	adrp	x8, #3317760
	ldr	x9, [x8, #3136]  // sel CGColor
	adrp	x8, #3321856
	ldr	x8, [x8, #3848]  // sel setObject:atIndexedSubscript:
	stp	x8, x9, [sp, #8]
	adrp	x8, #1474560
	ldr	d8, [x8, #3064]
	nop
	ldr	d9, [x8, #3136]
	fmov	d13, #1.00000000
	ldr	x26, [x21, #3520]
Lf8ed4:
	mov	x0, x23
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	imp_CFGetTypeID
	mov	x28, x0
	bl	imp_CGColorGetTypeID
	cmp	x28, x0
	b.ne	Lf8fb0
	add	x1, sp, #304
	mov	x0, x27
	bl	sub_f9108
	cbz	w0, Lf8fb0
	ldp	d0, d1, [sp, #304]
	ldr	d2, [sp, #320]
	fcmp	d1, d2
	fcsel	d3, d2, d1, mi
	fcmp	d0, d3
	fcsel	d3, d3, d0, mi
	fcmp	d3, d10
	b.hi	Lf8fb0
	fcmp	d1, d2
	fcsel	d1, d1, d2, mi
	fcmp	d0, d1
	fcsel	d0, d0, d1, mi
	fsub	d0, d3, d0
	fcmp	d0, d11
	b.hi	Lf8fb0
	adrp	x8, #3342336
	ldr	x0, [x8, #2696]
	adrp	x8, #3362816
	ldr	d0, [x8, #2560]
	ldr	d1, [sp, #328]
	fmul	d1, d12, d1
	fmin	d3, d1, d13
	ldr	x1, [sp, #32]
	mov	v1.16b, v8.16b
	mov	v2.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x28, x0
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #8]
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
Lf8fb0:
	mov	x0, x27
	bl	imp_objc_release
	add	x24, x24, #1
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x24, x0
	b.lo	Lf8ed4
Lf8fd0:
	mov	x0, x22
	ldr	x8, [sp, #40]
	blr	x8
	strb	wzr, [x0]
	ldr	x21, [sp, #24]
	b	Lf8e38
Lf8fe8:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x25, x0
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf90c0
	mov	x26, x0
	ldr	x8, [sp, #64]
	ldr	x22, [x8]
	fmov	d8, xzr
Lf9038:
	mov	x21, #0
Lf903c:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	Lf9054
	mov	x0, x25
	bl	imp_objc_enumerationMutation
Lf9054:
	ldr	x8, [sp, #56]
	ldr	x27, [x8, x21, lsl #3]
	mov	x0, x27
	bl	imp_CFGetTypeID
	mov	x28, x0
	bl	imp_CGColorGetTypeID
	cmp	x28, x0
	b.ne	Lf9090
	add	x1, sp, #304
	mov	x0, x27
	bl	sub_f9108
	cbz	w0, Lf9090
	ldr	d0, [sp, #328]
	fcmp	d8, d0
	fcsel	d8, d0, d8, mi
Lf9090:
	add	x21, x21, #1
	cmp	x21, x26
	b.lo	Lf903c
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x0, x25
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, Lf9038
	b	Lf90c4
Lf90c0:
	fmov	d8, xzr
Lf90c4:
	mov	x0, x25
	bl	imp_objc_release
	fmov	d0, #1.00000000
	fcmp	d8, d0
	adrp	x8, #1765376
	ldr	d1, [x8, #1840]
	fccmp	d8, d1, #4, mi
	fdiv	d1, d0, d8
	fcsel	d12, d1, d0, gt
	b	Lf8e4c
Lf90ec:
	adrp	x0, #3379200
	add	x0, x0, #3560
	adrp	x1, #3035136
	add	x1, x1, #2280
	bl	imp_dispatch_once
	b	Lf8dbc
Lf9104:
	bl	imp___stack_chk_fail

// @function f9108   
sub_f9108:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	cbz	x0, Lf9174
	mov	x19, x1
	mov	x22, x0
	bl	imp_CGColorGetColorSpace
	bl	imp_CGColorSpaceGetModel
	mov	x20, x0
	mov	x0, x22
	bl	imp_CGColorGetNumberOfComponents
	mov	x21, x0
	mov	x0, x22
	bl	imp_CGColorGetComponents
	cmp	w20, #1
	b.ne	Lf917c
	cmp	x21, #4
	b.lo	Lf917c
	ldr	x8, [x0]
	str	x8, [x19]
	ldr	x8, [x0, #8]
	str	x8, [x19, #8]
	ldr	x8, [x0, #16]
	str	x8, [x19, #16]
	ldr	x8, [x0, #24]
	b	Lf919c
Lf9174:
	mov	w8, #0
	b	Lf91a4
Lf917c:
	mov	w8, #0
	cbnz	w20, Lf91a4
	cmp	x21, #2
	b.lo	Lf91a4
	ldr	x8, [x0]
	stp	x8, x8, [x19, #8]
	str	x8, [x19]
	ldr	x8, [x0, #8]
Lf919c:
	str	x8, [x19, #24]
	mov	w8, #1
Lf91a4:
	mov	x0, x8
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function f91b8   
sub_f91b8:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x0
	adrp	x8, #2961408
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3379200
	ldrb	w8, [x8, #3241]
	cbz	w8, Lf939c
	adrp	x23, #3358720
	ldr	d0, [x23, #2576]
	fcmp	d0, #0.0
	b.eq	Lf939c
	adrp	x8, #3338240
	ldr	x0, [x8, #2744]
	adrp	x8, #3313664
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3313664
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Lf939c
	add	x1, sp, #8
	mov	x0, x20
	bl	sub_f9108
	cbz	w0, Lf939c
	mov	w24, #0
	ldr	d8, [sp, #32]
	ldr	d0, [sp, #8]
	adrp	x8, #1847296
	ldr	d1, [x8, #1472]
	fcmp	d8, d1
	b.le	Lf929c
	adrp	x8, #1470464
	ldr	d1, [x8, #2960]
	fcmp	d0, d1
	b.pl	Lf929c
	ldr	d2, [sp, #16]
	fcmp	d2, d1
	b.pl	Lf9298
	ldr	d2, [sp, #24]
	fcmp	d2, d1
	cset	w24, mi
	b	Lf929c
Lf9298:
	mov	w24, #0
Lf929c:
	mov	w8, #0
	adrp	x9, #1470464
	ldr	d1, [x9, #1648]
	fcmp	d8, d1
	b.lt	Lf92f0
	adrp	x9, #1470464
	ldr	d1, [x9, #1880]
	fcmp	d8, d1
	b.hi	Lf92f0
	adrp	x9, #1470464
	ldr	d1, [x9, #1864]
	fcmp	d0, d1
	b.le	Lf92f0
	ldr	d0, [sp, #16]
	fcmp	d0, d1
	b.le	Lf92ec
	ldr	d0, [sp, #24]
	fcmp	d0, d1
	cset	w8, gt
	b	Lf92f0
Lf92ec:
	mov	w8, #0
Lf92f0:
	orr	w8, w24, w8
	cmp	w8, #1
	b.ne	Lf939c
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3321856
	ldr	x1, [x8, #560]  // sel traitCollection
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3321856
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	Lf93e4
	mov	x0, x20
	bl	sub_f958c
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, Lf93ec
	adrp	x21, #3362816
	add	x21, x21, #440
	ldr	x25, [x21]
	mov	x0, x21
	blr	x25
	mov	w8, #1
	strb	w8, [x0]
	adrp	x8, #3338240
	ldr	x0, [x8, #2696]
	adrp	x8, #3358720
	ldr	d0, [x8, #2560]
	tbz	w24, #0, Lf93f4
	adrp	x8, #3313664
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	adrp	x8, #1470464
	ldr	d1, [x8, #3064]
	nop
	ldr	d2, [x8, #3136]
	fmov	d3, #1.00000000
	b	Lf9444
Lf939c:
	mov	x22, #0
Lf93a0:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #2961408
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf946c
	mov	x0, x22
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #144
	b	imp_objc_autoreleaseReturnValue
Lf93e4:
	mov	x0, x21
	bl	imp_objc_release
Lf93ec:
	mov	x22, #0
	b	Lf9460
Lf93f4:
	ldr	d1, [x23, #2576]
	str	d1, [sp]
	ldr	d2, [sp]
	adrp	x8, #1470464
	ldr	d1, [x8, #1632]
	fcmp	d2, d1
	b.le	Lf9414
	ldr	d1, [sp]
Lf9414:
	adrp	x8, #1470464
	ldr	d2, [x8, #1624]
	fmin	d1, d1, d2
	fmov	d2, #1.50000000
	fmul	d2, d8, d2
	nop
	ldr	d3, [x8, #1664]
	fmin	d3, d2, d3
	adrp	x8, #3313664
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	adrp	x8, #1470464
	ldr	d2, [x8, #1864]
Lf9444:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	blr	x25
	strb	wzr, [x0]
Lf9460:
	mov	x0, x20
	bl	imp_objc_release
	b	Lf93a0
Lf946c:
	bl	imp___stack_chk_fail

// @function f9470   
sub_f9470:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	cbz	x0, Lf9544
	mov	x19, x0
	mov	w26, #0
	adrp	x8, #3325952
	ldr	x20, [x8, #2496]  // sel delegate
	adrp	x8, #3313664
	ldr	x21, [x8, #2928]  // sel class
	nop
	ldr	x22, [x8, #2936]
	adrp	x8, #3321856
	ldr	x23, [x8, #208]  // sel superlayer
	adrp	x27, #3338240
Lf94c0:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x27, #2744]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	tbnz	w25, #0, Lf954c
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x24, #0
	cbz	x25, Lf9564
	add	w8, w26, #1
	mov	x19, x25
	cmp	w26, #7
	mov	x26, x8
	b.lo	Lf94c0
	b	Lf9564
Lf9544:
	mov	x24, #0
	b	Lf956c
Lf954c:
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x25, x19
Lf9564:
	mov	x0, x25
	bl	imp_objc_release
Lf956c:
	mov	x0, x24
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue

// @function f958c   
sub_f958c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #448
	adrp	x8, #2961408
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #3358720
	ldr	x1, [x24, #2584]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, Lf95f8
	adrp	x8, #3317760
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	b	Lf98c8
Lf95f8:
	adrp	x8, #3379200
	ldr	x8, [x8, #3528]
	cmn	x8, #1
	b.ne	Lf9914
Lf9608:
	adrp	x8, #3379200
	ldr	x8, [x8, #3544]
	cmn	x8, #1
	b.ne	Lf992c
Lf9618:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x25, x0
	cbz	x0, Lf9850
	stp	x21, x19, [sp, #16]
	mov	w20, #0
	str	wzr, [sp, #36]
	adrp	x8, #3313664
	ldr	x8, [x8, #2928]  // sel class
	str	x8, [sp, #40]
	adrp	x8, #3313664
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	adrp	x8, #3317760
	ldr	x24, [x8, #1408]  // sel superview
	str	x25, [sp, #8]
Lf9654:
	mov	x0, x25
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	adrp	x8, #3379200
	ldr	x0, [x8, #3536]
	bl	imp_objc_retain
	mov	x27, x0
	add	x2, sp, #112
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf9718
	ldr	x8, [sp, #128]
	ldr	x19, [x8]
Lf96ac:
	mov	x21, #0
	adrp	x8, #3317760
	ldr	x28, [x8, #616]  // sel containsString:
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
Lf96c0:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	Lf96d8
	mov	x0, x27
	bl	imp_objc_enumerationMutation
Lf96d8:
	ldr	x8, [sp, #120]
	ldr	x2, [x8, x21, lsl #3]
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lf97e0
	add	x21, x21, #1
	cmp	x22, x21
	b.ne	Lf96c0
	add	x2, sp, #112
	sub	x3, x29, #224
	mov	x0, x27
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lf96ac
Lf9718:
	mov	x0, x27
	bl	imp_objc_release
	ldr	w8, [sp, #36]
	orr	w8, w8, w20
	tbnz	w8, #0, Lf97ec
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	adrp	x8, #3379200
	ldr	x0, [x8, #3520]
	bl	imp_objc_retain
	mov	x27, x0
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf97d4
	ldr	x8, [sp, #64]
	ldr	x20, [x8]
Lf9768:
	mov	x19, #0
	adrp	x8, #3317760
	ldr	x28, [x8, #616]  // sel containsString:
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
Lf977c:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	Lf9794
	mov	x0, x27
	bl	imp_objc_enumerationMutation
Lf9794:
	ldr	x8, [sp, #56]
	ldr	x2, [x8, x19, lsl #3]
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lf9824
	add	x19, x19, #1
	cmp	x21, x19
	b.ne	Lf977c
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x0, x27
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lf9768
Lf97d4:
	mov	w20, #0
	str	wzr, [sp, #36]
	b	Lf97e4
Lf97e0:
	mov	w20, #1
Lf97e4:
	mov	x0, x27
	bl	imp_objc_release
Lf97ec:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	x26, Lf9834
	mov	x25, x26
	tbz	w20, #0, Lf9654
	b	Lf9834
Lf9824:
	mov	w20, #0
	mov	w8, #1
	str	w8, [sp, #36]
	b	Lf97e4
Lf9834:
	mov	x0, x26
	bl	imp_objc_release
	ldp	x21, x19, [sp, #16]
	adrp	x24, #3358720
	ldr	x25, [sp, #8]
	ldr	w8, [sp, #36]
	b	Lf9858
Lf9850:
	mov	w8, #0
	mov	w20, #0
Lf9858:
	eor	w8, w8, #0x1
	orr	w22, w20, w8
	adrp	x8, #3317760
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbz	x23, Lf98c8
	ldr	x23, [x24, #2584]
	adrp	x8, #3338240
	ldr	x0, [x8, #2576]
	adrp	x8, #3313664
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	and	w2, w22, #0x1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	mov	x1, x23
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x24
	bl	imp_objc_release
Lf98c8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2961408
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf9944
	and	w0, w22, #0x1
	add	sp, sp, #448
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
Lf9914:
	adrp	x0, #3379200
	add	x0, x0, #3528
	adrp	x1, #3035136
	add	x1, x1, #2216
	bl	imp_dispatch_once
	b	Lf9608
Lf992c:
	adrp	x0, #3379200
	add	x0, x0, #3544
	adrp	x1, #3035136
	add	x1, x1, #2248
	bl	imp_dispatch_once
	b	Lf9618
Lf9944:
	bl	imp___stack_chk_fail

// @function f9948   
sub_f9948:
	sub	sp, sp, #176
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	adrp	x8, #2961408
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	adrp	x9, #3125248  // str "Feed"
	add	x9, x9, #1824
	stur	x8, [x29, #-8]
	adrp	x8, #3125248  // str "Aweme"
	add	x8, x8, #1856
	adrp	x10, #3125248  // str "Play"
	add	x10, x10, #1888
	stp	x9, x8, [sp]
	adrp	x8, #3125248  // str "Video"
	add	x8, x8, #1920
	adrp	x9, #3125248  // str "Live"
	add	x9, x9, #1952
	stp	x10, x8, [sp, #16]
	adrp	x8, #3125248  // str "Camera"
	add	x8, x8, #1984
	adrp	x10, #3125248  // str "Story"
	add	x10, x10, #2016
	stp	x9, x8, [sp, #32]
	adrp	x8, #3125248  // str "Photo"
	add	x8, x8, #2048
	adrp	x9, #3125248  // str "Media"
	add	x9, x9, #2080
	stp	x10, x8, [sp, #48]
	adrp	x8, #3125248  // str "Preview"
	add	x8, x8, #2112
	adrp	x10, #3125248  // str "Record"
	add	x10, x10, #2144
	stp	x9, x8, [sp, #64]
	adrp	x8, #3117056  // str "Studio"
	add	x8, x8, #2624
	adrp	x9, #3125248  // str "Player"
	add	x9, x9, #2176
	stp	x10, x8, [sp, #80]
	adrp	x8, #3125248  // str "Splash"
	add	x8, x8, #2208
	adrp	x10, #3063808  // str "Keyboard"
	add	x10, x10, #128
	stp	x9, x8, [sp, #96]
	adrp	x8, #3063808  // str "CLD"
	add	x8, x8, #768
	adrp	x9, #3125248  // str "Konata"
	add	x9, x9, #2240
	stp	x10, x8, [sp, #112]
	adrp	x8, #3125248  // str "Effect"
	add	x8, x8, #2272
	adrp	x10, #3125248  // str "Album"
	add	x10, x10, #2304
	stp	x9, x8, [sp, #128]
	str	x10, [sp, #144]
	adrp	x8, #3338240
	ldr	x0, [x8, #2592]
	adrp	x8, #3313664
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #3379200
	ldr	x8, [x9, #3520]
	str	x0, [x9, #3520]
	mov	x0, x8
	bl	imp_objc_release
	ldur	x8, [x29, #-8]
	adrp	x9, #2961408
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf9a80
	ldp	x29, x30, [sp, #160]
	add	sp, sp, #176
	ret
Lf9a80:
	bl	imp___stack_chk_fail

// @function f9a84   
sub_f9a84:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #2961408
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-8]
	adrp	x8, #3125248  // str "Inbox"
	add	x8, x8, #2336
	adrp	x9, #3125248  // str "Skylight"
	add	x9, x9, #2368
	stp	x8, x9, [sp, #8]
	adrp	x8, #3125248  // str "Profile"
	add	x8, x8, #2400
	adrp	x9, #3125248  // str "Notice"
	add	x9, x9, #2432
	stp	x8, x9, [sp, #24]
	adrp	x8, #3125248  // str "Notification"
	add	x8, x8, #2464
	adrp	x9, #3125248  // str "Setting"
	add	x9, x9, #2496
	stp	x8, x9, [sp, #40]
	adrp	x8, #3125248  // str "IMImpl"
	add	x8, x8, #2528
	adrp	x9, #3125248  // str "AWEIM"
	add	x9, x9, #2560
	stp	x8, x9, [sp, #56]
	adrp	x8, #3338240
	ldr	x0, [x8, #2592]
	adrp	x8, #3313664
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #3379200
	ldr	x8, [x9, #3536]
	str	x0, [x9, #3536]
	mov	x0, x8
	bl	imp_objc_release
	ldur	x8, [x29, #-8]
	adrp	x9, #2961408
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf9b4c
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret
Lf9b4c:
	bl	imp___stack_chk_fail

// @function f9b50   
sub_f9b50:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x0, #2772992
	add	x0, x0, #1446
	bl	imp_objc_getClass
	adrp	x8, #3379200
	str	x0, [x8, #3552]
	ldp	x29, x30, [sp], #16
	ret

// @function f9b74   
sub_f9b74:
	adrp	x8, #3379200
	strb	wzr, [x8, #3568]
	ldr	x0, [x0, #32]
	mov	w1, #0
	b	sub_f7bc4

// @function f9b88   
sub_f9b88:
	adrp	x8, #3379200
	strb	wzr, [x8, #3569]
	ldr	x0, [x0, #32]
	mov	w1, #0
	b	sub_f7bc4

// @function f9b9c   
sub_f9b9c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3321856
	ldr	x1, [x8, #208]  // sel superlayer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, Lf9c00
	mov	x0, x19
	bl	sub_f9470
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, Lf9c10
	mov	x0, x20
	bl	sub_f9f7c
	mov	x21, x0
	b	Lf9c14
Lf9c00:
	mov	x0, x21
	bl	imp_objc_release
	mov	x20, #0
	b	Lf9c14
Lf9c10:
	mov	w21, #0
Lf9c14:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function f9c38   
sub_f9c38:
	sub	sp, sp, #192
	stp	d11, d10, [sp, #64]
	stp	d9, d8, [sp, #80]
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x20, x0
	adrp	x8, #3379200
	ldrb	w8, [x8, #3240]
	cbz	w8, Lf9f50
	adrp	x19, #3362816
	add	x19, x19, #440
	ldr	x27, [x19]
	mov	x0, x19
	blr	x27
	cbz	x20, Lf9f50
	ldrb	w8, [x0]
	cbnz	w8, Lf9f50
	mov	x0, x20
	bl	imp_CGColorGetColorSpace
	bl	imp_CGColorSpaceGetModel
	cmp	w0, #1
	b.ne	Lf9f50
	mov	x0, x20
	bl	imp_CGColorGetNumberOfComponents
	cmp	x0, #4
	b.lo	Lf9f50
	mov	x0, x20
	bl	imp_CGColorGetComponents
	ldp	x8, x9, [x0]
	stp	x9, x8, [sp, #48]
	ldp	x10, x21, [x0, #16]
	stp	x21, x10, [sp, #32]
	fmov	d0, x8
	fmov	d1, x9
	fmov	d2, x10
	add	x0, sp, #24
	add	x1, sp, #16
	add	x2, sp, #8
	bl	sub_f7448
	ldp	d8, d0, [sp, #16]
	ldr	d9, [sp, #8]
	mov	v1.16b, v8.16b
	mov	v2.16b, v9.16b
	bl	sub_f7504
	mov	x23, x0
	cbz	w0, Lf9e10
Lf9d04:
	ldr	d0, [sp, #56]
	adrp	x8, #1470464
	ldr	d1, [x8, #3168]
	fmul	d0, d0, d1
	fcvtzu	w8, d0
	ldr	d0, [sp, #48]
	fmul	d0, d0, d1
	fcvtzu	w9, d0
	fmov	d10, x21
	lsl	w9, w9, #16
	ldr	d0, [sp, #40]
	fmul	d0, d0, d1
	fcvtzu	w10, d0
	orr	w8, w9, w8, lsl #24
	orr	w8, w8, w10, lsl #8
	fmul	d0, d10, d1
	fcvtzu	w9, d0
	orr	w22, w8, w9
	adrp	x21, #3379200
	add	x21, x21, #3244
	mov	x0, x21
	bl	imp_os_unfair_lock_lock
	adrp	x8, #3379200
	ldr	x24, [x8, #3048]
	adrp	x28, #3338240
	ldr	x0, [x28, #2576]
	adrp	x8, #3325952
	ldr	x25, [x8, #448]  // sel numberWithUnsignedInt:
	mov	x1, x25
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3317760
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_os_unfair_lock_unlock
	cbnz	x24, Lf9f2c
	mov	x24, x25
	adrp	x21, #3379200
	mov	x0, x19
	blr	x27
	mov	w8, #1
	strb	w8, [x0]
	add	x0, sp, #56
	add	x1, sp, #48
	add	x2, sp, #40
	cbz	w23, Lf9e44
	mov	x3, x23
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	sub_f75ac
	adrp	x8, #3338240
	ldr	x0, [x8, #2696]
	mov	x25, x21
	mov	x21, x22
	mov	x22, x24
	b	Lf9e6c
Lf9e10:
	adrp	x8, #3379200
	ldrb	w8, [x8, #3241]
	cbz	w8, Lf9f50
	adrp	x8, #1470464
	ldr	d0, [x8, #1880]
	fcmp	d9, d0
	cset	w8, ls
	adrp	x9, #1847296
	add	x9, x9, #1488
	ldr	d0, [x9, w8, uxtw #3]
	fcmp	d8, d0
	b.le	Lf9d04
	b	Lf9f50
Lf9e44:
	add	x3, sp, #32
	bl	sub_f76c4
	mov	x8, x0
	adrp	x9, #3338240
	ldr	x0, [x9, #2696]
	mov	x25, x21
	mov	x21, x22
	mov	x22, x24
	cbz	w8, Lf9e88
	ldr	d10, [sp, #32]
Lf9e6c:
	ldp	d1, d0, [sp, #48]
	ldr	d2, [sp, #40]
	adrp	x8, #3317760
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	b	Lf9e98
Lf9e88:
	adrp	x8, #3325952
	ldr	x1, [x8, #2568]  // sel colorWithCGColor:
	mov	x2, x20
	bl	imp_objc_msgSend
Lf9e98:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	blr	x27
	strb	wzr, [x0]
	adrp	x0, #3379200
	add	x0, x0, #3244
	bl	imp_os_unfair_lock_lock
	ldr	x0, [x25, #3048]
	adrp	x8, #3313664
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, #513
	b.lo	Lf9ee0
	ldr	x0, [x25, #3048]
	adrp	x8, #3317760
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
Lf9ee0:
	ldr	x19, [x25, #3048]
	ldr	x0, [x28, #2576]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3317760
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x19
	mov	x2, x24
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #3379200
	add	x0, x0, #3244
	bl	imp_os_unfair_lock_unlock
Lf9f2c:
	mov	x0, x24
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #3313664
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
Lf9f50:
	mov	x0, x20
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	add	sp, sp, #192
	ret

// @function f9f7c   
sub_f9f7c:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	adrp	x8, #2961408
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3379200
	ldr	x8, [x8, #3600]
	cmn	x8, #1
	b.ne	Lfa128
	cbz	x19, Lfa140
Lf9fc8:
	mov	w26, #0
	adrp	x8, #3313664
	ldr	x1, [x8, #2928]  // sel class
	nop
	ldr	x21, [x8, #2776]
	adrp	x8, #3317760
	ldr	x8, [x8, #1408]  // sel superview
	stp	x1, x8, [sp]
	adrp	x20, #3379200
	adrp	x25, #3317760
Lf9ff0:
	mov	x0, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	ldr	x0, [x20, #3592]
	bl	imp_objc_retain
	mov	x24, x0
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfa0b0
	ldr	x8, [sp, #32]
	ldr	x27, [x8]
Lfa040:
	mov	x28, #0
	mov	x20, x25
	ldr	x25, [x25, #616]
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
Lfa054:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	Lfa06c
	mov	x0, x24
	bl	imp_objc_enumerationMutation
Lfa06c:
	ldr	x8, [sp, #24]
	ldr	x2, [x8, x28, lsl #3]
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lfa104
	add	x28, x28, #1
	cmp	x22, x28
	b.ne	Lfa054
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x24
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x20
	cbnz	x0, Lfa040
Lfa0b0:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	w23, #0
	cmp	w26, #12
	b.hi	Lfa11c
	add	w26, w26, #1
	mov	x19, x24
	adrp	x20, #3375104
	ldr	x1, [sp]
	cbnz	x24, Lf9ff0
	b	Lfa11c
Lfa104:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	w23, #1
	mov	x24, x19
Lfa11c:
	mov	x0, x24
	bl	imp_objc_release
	b	Lfa144
Lfa128:
	adrp	x0, #3375104
	add	x0, x0, #3600
	adrp	x1, #3031040
	add	x1, x1, #2312
	bl	imp_dispatch_once
	cbnz	x19, Lf9fc8
Lfa140:
	mov	w23, #0
Lfa144:
	ldur	x8, [x29, #-96]
	adrp	x9, #2957312
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lfa180
	mov	x0, x23
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	ret
Lfa180:
	bl	imp___stack_chk_fail

// @function fa184   
sub_fa184:
	sub	sp, sp, #112
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x8, #2957312
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-8]
	adrp	x8, #3121152  // str "Emoji"
	add	x8, x8, #2624
	adrp	x9, #3121152  // str "Emoticon"
	add	x9, x9, #2656
	stp	x8, x9, [sp, #8]
	adrp	x8, #3121152  // str "Reaction"
	add	x8, x8, #2688
	adrp	x9, #3121152  // str "Sticker"
	add	x9, x9, #2720
	stp	x8, x9, [sp, #24]
	adrp	x8, #3121152  // str "AWEIM"
	add	x8, x8, #2560
	adrp	x9, #3121152  // str "TTKIM"
	add	x9, x9, #2752
	stp	x8, x9, [sp, #40]
	adrp	x8, #3121152  // str "TikTokIMImpl"
	add	x8, x8, #2784
	adrp	x9, #3121152  // str "IESIM"
	add	x9, x9, #2816
	stp	x8, x9, [sp, #56]
	adrp	x8, #3121152  // str "ChatRoom"
	add	x8, x8, #2848
	adrp	x9, #3121152  // str "Message"
	add	x9, x9, #2880
	stp	x8, x9, [sp, #72]
	adrp	x8, #3334144
	ldr	x0, [x8, #2592]
	adrp	x8, #3309568
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #3375104
	ldr	x8, [x9, #3592]
	str	x0, [x9, #3592]
	mov	x0, x8
	bl	imp_objc_release
	ldur	x8, [x29, #-8]
	adrp	x9, #2957312
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lfa260
	ldp	x29, x30, [sp, #96]
	add	sp, sp, #112
	ret
Lfa260:
	bl	imp___stack_chk_fail

// @function fa264   
sub_fa264:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, Lfa2a8
	mov	x0, x19
	bl	imp_CFGetTypeID
	mov	x20, x0
	bl	imp_CGColorGetTypeID
	cmp	x20, x0
	b.ne	Lfa2a8
	mov	x0, x19
	bl	sub_f9c38
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	Lfa2b0
Lfa2a8:
	mov	x0, x19
	bl	imp_objc_retain
Lfa2b0:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function fa2cc   
sub_fa2cc:
	sub	sp, sp, #176
	stp	d9, d8, [sp, #64]
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x26, #3375104
	ldrb	w8, [x26, #3242]
	cbz	w8, Lfa398
	adrp	x25, #3334144
	ldr	x0, [x25, #2696]
	adrp	x8, #3309568
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3309568
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x8, x0
	mov	x0, x19
	mov	x22, x19
	cbz	w8, Lfa4e8
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3313664
	ldr	x1, [x8, #616]  // sel containsString:
	adrp	x2, #3121152  // str "Dynamic"
	add	x2, x2, #1664
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	tbz	w21, #0, Lfa3a4
	mov	x22, x20
	b	Lfa4f0
Lfa398:
	mov	x0, x19
	mov	x22, x19
	b	Lfa4e8
Lfa3a4:
	ldrb	w8, [x26, #3242]
	cbz	w8, Lfa4cc
	adrp	x27, #3354624
	ldr	d0, [x27, #2576]
	fcmp	d0, #0.0
	b.eq	Lfa4cc
	adrp	x21, #3358720
	add	x21, x21, #440
	ldr	x26, [x21]
	mov	x0, x21
	blr	x26
	ldrb	w8, [x0]
	tbnz	w8, #0, Lfa4cc
	ldr	x0, [x25, #2696]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, Lfa4cc
	adrp	x8, #3313664
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	add	x2, sp, #56
	add	x3, sp, #48
	add	x4, sp, #40
	add	x5, sp, #32
	mov	x0, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, Lfa4cc
	ldp	d1, d0, [sp, #48]
	ldr	d2, [sp, #40]
	add	x0, sp, #24
	add	x1, sp, #16
	add	x2, sp, #8
	bl	sub_f7448
	ldr	d0, [sp, #16]
	adrp	x8, #1466368
	ldr	d1, [x8, #2976]
	fcmp	d0, d1
	b.gt	Lfa4cc
	ldr	d8, [sp, #32]
	adrp	x8, #1466368
	ldr	d0, [x8, #1648]
	fcmp	d8, d0
	b.mi	Lfa4cc
	mov	x0, x21
	blr	x26
	mov	w8, #1
	strb	w8, [x0]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	ldr	d2, [sp, #8]
	adrp	x8, #1466368
	ldr	d0, [x8, #3040]
	fcmp	d2, d0
	b.ls	Lfa528
	adrp	x8, #1761280
	ldr	d0, [x8, #1672]
	fcmp	d2, d0
	b.lt	Lfa58c
	adrp	x8, #1466368
	ldr	d0, [x8, #2304]
	fcmp	d2, d0
	b.hi	Lfa58c
	ldr	x0, [x25, #2696]
	adrp	x8, #3354624
	ldr	d0, [x8, #2560]
	adrp	x8, #3309568
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	adrp	x8, #1466368
	ldr	d1, [x8, #3144]
	b	Lfa570
Lfa4cc:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
Lfa4d8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_autorelease
Lfa4e8:
	bl	imp_objc_retain
	mov	x20, x0
Lfa4f0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_autorelease
	mov	x0, x22
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	ldp	d9, d8, [sp, #64]
	add	sp, sp, #176
	ret
Lfa528:
	ldr	x0, [x25, #2696]
	adrp	x8, #3354624
	ldr	d0, [x8, #2560]
	ldr	d1, [x27, #2576]
	adrp	x8, #1466368
	ldr	d3, [x8, #2008]
	fmul	d1, d1, d3
	nop
	ldr	d3, [x8, #1632]
	fmaxnm	d1, d1, d3
	nop
	ldr	d3, [x8, #1624]
	fmin	d1, d1, d3
	nop
	ldr	d3, [x8, #3072]
	fmax	d2, d2, d3
	adrp	x8, #3309568
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
Lfa570:
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x23
Lfa58c:
	mov	x0, x21
	blr	x26
	strb	wzr, [x0]
	b	Lfa4d8

// @function fa59c   
sub_fa59c:
	sub	sp, sp, #432
	stp	d15, d14, [sp, #272]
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
	adrp	x8, #2957312
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3334144
	ldr	x0, [x8, #2592]
	adrp	x8, #3309568
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3309568
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	tbz	w0, #0, Lfa650
	adrp	x8, #3309568
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	cset	w28, hi
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	adrp	x8, #2957312
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	csel	x0, x19, x8, hi
	b	Lfa66c
Lfa650:
	mov	w28, #0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	adrp	x8, #2957312
	ldr	x8, [x8, #776]
	ldr	x0, [x8]
Lfa66c:
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3309568
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #128
	str	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfa7d4
	ldr	x8, [sp, #64]
	ldr	x23, [x8]
	adrp	x9, #3321856
	adrp	x10, #3309568
	fmov	d8, #0.25000000
	adrp	x8, #1466368
	ldr	d9, [x8, #1648]
Lfa6b0:
	mov	x21, #0
	ldr	x24, [x9, #2568]
	ldr	x25, [x10, #4048]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
Lfa6c4:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	Lfa6dc
	mov	x0, x22
	bl	imp_objc_enumerationMutation
Lfa6dc:
	ldr	x8, [sp, #56]
	ldr	x26, [x8, x21, lsl #3]
	mov	x0, x26
	bl	imp_CFGetTypeID
	mov	x27, x0
	bl	imp_CGColorGetTypeID
	mov	x8, x0
	adrp	x9, #3334144
	ldr	x0, [x9, #2696]
	cmp	x27, x8
	b.ne	Lfa720
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	Lfa744
Lfa720:
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x26, xzr, ne
	bl	imp_objc_retain
Lfa744:
	mov	x26, x0
	str	xzr, [sp, #120]
	stp	xzr, xzr, [sp, #32]
	str	xzr, [sp, #24]
	add	x2, sp, #120
	add	x3, sp, #40
	add	x4, sp, #32
	add	x5, sp, #24
	mov	x1, x25
	bl	imp_objc_msgSend
	eor	w8, w0, #0x1
	ldr	d0, [sp, #40]
	fcmp	d0, d8
	cset	w9, mi
	orr	w8, w9, w8
	ldr	d0, [sp, #24]
	fcmp	d0, d9
	cset	w9, mi
	orr	w27, w8, w9
	eor	w8, w27, #0x1
	and	w28, w28, w8
	mov	x0, x26
	bl	imp_objc_release
	tbnz	w27, #0, Lfa7d4
	add	x21, x21, #1
	cmp	x20, x21
	b.ne	Lfa6c4
	add	x2, sp, #48
	add	x3, sp, #128
	mov	x0, x22
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #3321856
	adrp	x10, #3309568
	cbnz	x0, Lfa6b0
Lfa7d4:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3375104
	ldrb	w8, [x8, #3240]
	cbz	w8, Lfaa08
	cbz	w28, Lfaa08
	adrp	x8, #3334144
	ldr	x21, [x8, #2784]
	adrp	x8, #3309568
	ldr	x20, [x8, #3520]  // sel count
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3313664
	ldr	x1, [x8, #288]  // sel arrayWithCapacity:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, Lfaa14
	mov	x22, #0
	adrp	x8, #3309568
	ldr	x23, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x9, [x8, #4056]
	adrp	x8, #3313664
	ldr	x8, [x8, #24]  // sel colorWithWhite:alpha:
	stp	x9, x8, [sp, #8]
	adrp	x8, #3309568
	ldr	x8, [x8, #3136]  // sel CGColor
	str	x8, [sp]
	adrp	x8, #3309568
	adrp	x9, #1466368
	ldr	d11, [x9, #1680]
	fmov	d8, #1.00000000
	adrp	x25, #3354624
	adrp	x9, #1470464
	ldr	d12, [x9, #376]
	adrp	x9, #1466368
	ldr	d13, [x9, #2984]
	nop
	ldr	d14, [x9, #1608]
	nop
	ldr	d9, [x9, #1864]
	ldr	x27, [x8, #3936]
Lfa89c:
	ucvtf	d10, x22
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	sub	x8, x0, #1
	ucvtf	d0, x8
	fdiv	d15, d10, d0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3354624
	ldr	d0, [x8, #2560]
	mov	x8, #4630826316843712512
	fmov	d1, x8
	fmul	d1, d15, d1
	fdiv	d1, d1, d11
	fadd	d0, d0, d1
	mov	v1.16b, v8.16b
	bl	imp_fmod
	mov	v10.16b, v0.16b
	mov	x0, x24
	bl	imp_objc_retain
	mov	x28, x0
	ldr	d0, [x25, #2576]
	adrp	x8, #3334144
	ldr	x0, [x8, #2696]
	fcmp	d0, #0.0
	b.ne	Lfa934
	fmul	d0, d15, d12
	fadd	d0, d0, d13
	ldr	x1, [sp, #16]
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	b	Lfa96c
Lfa934:
	ldr	d0, [x25, #2576]
	str	d0, [sp, #120]
	ldr	d0, [sp, #120]
	fmov	d1, #0.50000000
	fcmp	d0, d1
	mov	v0.16b, v1.16b
	b.le	Lfa954
	ldr	d0, [sp, #120]
Lfa954:
	fmin	d1, d0, d14
	ldr	x1, [sp, #8]
	mov	v0.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
Lfa96c:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x28, Lfa9b0
	mov	x0, x28
	bl	imp_CFGetTypeID
	mov	x24, x0
	bl	imp_CGColorGetTypeID
	cmp	x24, x0
	b.ne	Lfa9b0
	mov	x0, x26
	bl	imp_objc_retainAutorelease
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	Lfa9b8
Lfa9b0:
	mov	x0, x26
	bl	imp_objc_retain
Lfa9b8:
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	add	x22, x22, #1
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.lo	Lfa89c
	b	Lfaa14
Lfaa08:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
Lfaa14:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2957312
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lfaa68
	mov	x0, x21
	ldp	x29, x30, [sp, #416]
	ldp	x20, x19, [sp, #400]
	ldp	x22, x21, [sp, #384]
	ldp	x24, x23, [sp, #368]
	ldp	x26, x25, [sp, #352]
	ldp	x28, x27, [sp, #336]
	ldp	d9, d8, [sp, #320]
	ldp	d11, d10, [sp, #304]
	ldp	d13, d12, [sp, #288]
	ldp	d15, d14, [sp, #272]
	add	sp, sp, #432
	b	imp_objc_autoreleaseReturnValue
Lfaa68:
	bl	imp___stack_chk_fail

// @function faa6c   
sub_faa6c:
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
	sub	sp, sp, #1680
	adrp	x8, #2957312
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	mov	x21, x0
	bl	sub_121158
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x0, #0
	cset	w27, eq
	adrp	x8, #3313664
	ldr	x20, [x8, #1408]  // sel superview
	str	x21, [sp, #64]
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cmp	x0, #0
	ccmp	x22, #0, #0, ne
	adrp	x8, #3317760
	b.eq	Lfab0c
	ldr	x21, [x8, #560]
	mov	x19, x22
	b	Lfabf8
Lfab0c:
	str	x22, [sp, #248]
	adrp	x9, #3313664
	ldr	x22, [x9, #1536]  // sel backgroundColor
	adrp	x9, #3309568
	ldr	x23, [x9, #3136]  // sel CGColor
	ldr	x21, [x8, #560]
	adrp	x8, #3317760
	ldr	x24, [x8, #912]  // sel resolvedColorWithTraitCollection:
	adrp	x8, #1843200
	mov	x25, x26
	ldr	d8, [x8, #1472]
Lfab38:
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, Lfabb4
	mov	x0, x26
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	imp_CGColorGetAlpha
	fcmp	d0, d8
	b.le	Lfabb4
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	mov	x1, x24
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x28
	bl	imp_objc_release
	b	Lfabb8
Lfabb4:
	mov	x19, #0
Lfabb8:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	cmp	x19, #0
	cset	w27, eq
	cbz	x26, Lfabf4
	mov	x25, x26
	cbz	x19, Lfab38
Lfabf4:
	ldr	x22, [sp, #248]
Lfabf8:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3317760
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbnz	x22, Lfad28
	cmp	x20, #2
	mov	x0, x19
	b.ne	Lfad2c
	adrp	x8, #3375104
	ldrb	w8, [x8, #3240]
	cbz	w8, Lfad2c
	adrp	x8, #3375104
	ldrb	w8, [x8, #3241]
	cbz	w8, Lfad2c
	adrp	x8, #3354624
	ldr	d0, [x8, #2576]
	fcmp	d0, #0.0
	b.eq	Lfad2c
	str	xzr, [sp, #1120]
	str	xzr, [sp, #728]
	str	xzr, [sp, #720]
	mov	x8, #4607182418800017408
	str	x8, [sp, #712]
	cbnz	w27, Lfaccc
	adrp	x8, #3309568
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #1120
	add	x3, sp, #728
	add	x4, sp, #720
	add	x5, sp, #712
	bl	imp_objc_msgSend
	cbz	w0, Lfad28
	ldr	d0, [sp, #720]
	adrp	x8, #1466368
	ldr	d1, [x8, #1792]
	fcmp	d0, d1
	b.pl	Lfad28
	ldr	d0, [sp, #728]
	adrp	x8, #1466368
	ldr	d1, [x8, #1880]
	fcmp	d0, d1
	mov	x0, x19
	b.pl	Lfad2c
Lfaccc:
	adrp	x8, #3334144
	mov	x21, x0
	ldr	x0, [x8, #2696]
	adrp	x8, #3313664
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	fmov	d3, #1.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	fmov	d2, xzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_f7164
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	b	Lfad2c
Lfad28:
	mov	x0, x19
Lfad2c:
	cbz	x0, Lfbe20
	str	xzr, [sp, #728]
	str	xzr, [sp, #720]
	str	xzr, [sp, #712]
	mov	x8, #4607182418800017408
	str	x8, [sp, #704]
	adrp	x8, #3313664
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	add	x2, sp, #728
	add	x3, sp, #720
	add	x4, sp, #712
	add	x5, sp, #704
	str	x0, [sp, #16]
	bl	imp_objc_msgSend
	cbz	w0, Lfbe1c
	adrp	x19, #3334144
	ldr	x0, [x19, #2784]
	adrp	x8, #3309568
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]
	ldr	x21, [x19, #2784]
	adrp	x8, #3313664
	ldr	x1, [x8, #1304]  // sel subviews
	ldr	x0, [sp, #64]
	str	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3321856
	ldr	x1, [x8, #2152]  // sel arrayWithArray:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	w19, #0
	adrp	x8, #3309568
	ldr	x27, [x8, #3520]  // sel count
	nop
	ldr	x8, [x8, #2776]
	str	x8, [sp, #216]
	str	x27, [sp, #200]
Lfadf4:
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, Lfaf84
	str	w19, [sp, #208]
	adrp	x8, #3334144
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #640]
	stp	q0, q0, [sp, #672]
	mov	x0, x22
	bl	imp_objc_retain
	add	x2, sp, #640
	add	x3, sp, #1536
	str	x0, [sp, #248]
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfaf50
	mov	x25, x0
	ldr	x8, [sp, #656]
	ldr	x21, [x8]
Lfae60:
	mov	x24, #0
	adrp	x8, #3309568
	ldr	x26, [x8, #2928]  // sel class
	adrp	x8, #3313664
	ldr	x27, [x8, #616]  // sel containsString:
	nop
	ldr	x28, [x8, #1504]
	adrp	x8, #3309568
	ldr	x22, [x8, #3936]  // sel addObject:
Lfae84:
	ldr	x8, [sp, #656]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	Lfae9c
	ldr	x0, [sp, #248]
	bl	imp_objc_enumerationMutation
Lfae9c:
	ldr	x8, [sp, #648]
	ldr	x23, [x8, x24, lsl #3]
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x27
	adrp	x2, #3121152  // str "DarkLayer"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w20, Lfaef4
	ldr	x0, [sp, #232]
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	b	Lfaf24
Lfaef4:
	mov	x0, x23
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #240]
	mov	x1, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
Lfaf24:
	add	x24, x24, #1
	cmp	x24, x25
	b.lo	Lfae84
	add	x2, sp, #640
	add	x3, sp, #1536
	ldr	x0, [sp, #248]
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, Lfae60
Lfaf50:
	ldr	x19, [sp, #248]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	w19, [sp, #208]
	add	w19, w19, #1
	ldr	x8, [sp, #240]
	mov	x22, x8
	cmp	w19, #3
	ldr	x27, [sp, #200]
	b.ne	Lfadf4
	b	Lfaf88
Lfaf84:
	mov	x8, x22
Lfaf88:
	str	x8, [sp, #240]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #608]
	stp	q0, q0, [sp, #576]
	ldr	x0, [sp, #232]
	bl	imp_objc_retain
	mov	x23, x0
	add	x2, sp, #576
	add	x3, sp, #1408
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #1761280
	adrp	x10, #3309568
	str	x23, [sp, #136]
	cbz	x0, Lfb54c
	mov	x25, x0
	ldr	x8, [sp, #592]
	ldr	x26, [x8]
	adrp	x28, #3121152  // str "DarkLayer"
	add	x28, x28, #1792
	ldr	d9, [x9, #1840]
	fmov	d10, #1.00000000
	str	x26, [sp, #144]
Lfafe8:
	mov	x21, #0
	adrp	x8, #3309568
	ldr	x20, [x8, #2928]  // sel class
	adrp	x8, #3313664
	ldr	x8, [x8, #616]  // sel containsString:
	str	x8, [sp, #208]
	ldr	x24, [x10, #2984]
	adrp	x8, #3305472
	ldr	x8, [x8, #2936]  // sel isKindOfClass:
	str	x8, [sp, #192]
	adrp	x8, #3317760
	ldr	x8, [x8, #2560]  // sel colors
	str	x8, [sp, #176]
	adrp	x8, #3305472
	ldr	x27, [x8, #3520]  // sel count
	nop
	ldr	x9, [x8, #3632]
	adrp	x8, #3309568
	ldr	x8, [x8, #216]  // sel begin
	stp	x8, x9, [sp, #112]
	adrp	x8, #3309568
	ldr	x9, [x8, #224]  // sel setDisableActions:
	adrp	x8, #3305472
	ldr	x8, [x8, #4064]  // sel setColors:
	stp	x8, x9, [sp, #96]
	adrp	x8, #3309568
	ldr	x8, [x8, #248]  // sel commit
	str	x8, [sp, #88]
	str	x20, [sp, #224]
	str	x27, [sp, #200]
	stp	x25, x24, [sp, #152]
Lfb064:
	ldr	x8, [sp, #592]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	Lfb07c
	mov	x0, x23
	bl	imp_objc_enumerationMutation
Lfb07c:
	ldr	x8, [sp, #584]
	ldr	x19, [x8, x21, lsl #3]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #208]
	mov	x2, x28
	bl	imp_objc_msgSend
	cbz	w0, Lfb50c
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x21, [sp, #232]
	mov	x21, x0
	adrp	x8, #3330048
	ldr	x0, [x8, #2832]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	ldr	x21, [sp, #232]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	w20, Lfb514
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	Lfb504
	adrp	x8, #3330048
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #512]
	stp	q0, q0, [sp, #544]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x28, x0
	add	x2, sp, #512
	add	x3, sp, #1280
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfb4e8
	mov	x19, x0
	str	x22, [sp, #168]
	ldr	x8, [sp, #528]
	ldr	x25, [x8]
	fmov	d11, xzr
Lfb1a4:
	mov	x27, #0
	adrp	x8, #3305472
	ldr	x22, [x8, #2744]  // sel numberWithDouble:
	nop
	ldr	x24, [x8, #3936]
Lfb1b8:
	ldr	x8, [sp, #528]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	Lfb1d0
	mov	x0, x28
	bl	imp_objc_enumerationMutation
Lfb1d0:
	ldr	x8, [sp, #520]
	ldr	x21, [x8, x27, lsl #3]
	mov	x0, x21
	bl	imp_CFGetTypeID
	mov	x23, x0
	bl	imp_CGColorGetTypeID
	fmov	d8, xzr
	cmp	x23, x0
	b.ne	Lfb200
	mov	x0, x21
	bl	imp_CGColorGetAlpha
	mov	v8.16b, v0.16b
Lfb200:
	adrp	x8, #3330048
	ldr	x0, [x8, #2576]
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x26
	mov	x1, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	fcmp	d11, d8
	fcsel	d11, d8, d11, mi
	add	x27, x27, #1
	cmp	x27, x19
	b.lo	Lfb1b8
	add	x2, sp, #512
	add	x3, sp, #1280
	mov	x0, x28
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, Lfb1a4
	mov	x0, x28
	bl	imp_objc_release
	fcmp	d11, d9
	ldr	x27, [sp, #200]
	ldp	x25, x24, [sp, #152]
	ldr	x21, [sp, #232]
	ldr	x22, [sp, #168]
	b.mi	Lfb4f0
	str	x20, [sp, #128]
	adrp	x8, #3330048
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #448]
	stp	q0, q0, [sp, #480]
	mov	x0, x26
	bl	imp_objc_retain
	mov	x24, x0
	add	x2, sp, #448
	add	x3, sp, #1152
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfb3a4
	mov	x22, x0
	ldr	x8, [sp, #464]
	ldr	x20, [x8]
Lfb2f0:
	mov	x25, #0
	adrp	x8, #3309568
	ldr	x21, [x8, #648]  // sel doubleValue
	adrp	x8, #3305472
	ldr	x27, [x8, #3936]  // sel addObject:
Lfb304:
	ldr	x8, [sp, #464]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	Lfb31c
	mov	x0, x24
	bl	imp_objc_enumerationMutation
Lfb31c:
	ldr	x8, [sp, #456]
	ldr	x0, [x8, x25, lsl #3]
	ldr	x8, [sp, #728]
	ldr	x9, [sp, #720]
	str	x8, [sp, #1120]
	str	x9, [sp, #1128]
	ldr	x8, [sp, #712]
	str	x8, [sp, #1136]
	mov	x1, x21
	bl	imp_objc_msgSend
	fdiv	d0, d0, d11
	fmin	d0, d0, d10
	str	d0, [sp, #1144]
	add	x1, sp, #1120
	mov	x0, x19
	bl	imp_CGColorCreate
	mov	x23, x0
	ldr	x0, [sp, #248]
	mov	x1, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	add	x25, x25, #1
	cmp	x25, x22
	b.lo	Lfb304
	add	x2, sp, #448
	add	x3, sp, #1152
	mov	x0, x24
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, Lfb2f0
Lfb3a4:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_CGColorSpaceRelease
	ldr	x25, [sp, #248]
	mov	x0, x25
	ldr	x27, [sp, #200]
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, Lfb468
	mov	x19, #0
	ldr	x24, [sp, #160]
	ldr	x20, [sp, #120]
Lfb3d8:
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_CGColorEqualToColor
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w21, Lfb44c
	add	x19, x19, #1
	cmp	x19, x0
	b.lo	Lfb3d8
Lfb44c:
	ldr	x25, [sp, #152]
	tbz	w21, #0, Lfb47c
	ldr	x21, [sp, #232]
	ldr	x22, [sp, #168]
	ldr	x20, [sp, #128]
	ldr	x28, [sp, #248]
	b	Lfb4e8
Lfb468:
	mov	x28, x25
	ldp	x25, x24, [sp, #152]
	ldr	x21, [sp, #232]
	ldr	x22, [sp, #168]
	b	Lfb4e4
Lfb47c:
	adrp	x0, #3354624
	add	x0, x0, #440
	ldr	x8, [x0]
	blr	x8
	mov	x19, x0
	mov	w8, #1
	strb	w8, [x0]
	adrp	x20, #3330048
	ldr	x0, [x20, #2856]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	ldr	x1, [sp, #104]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x22, [sp, #168]
	mov	x0, x22
	ldr	x1, [sp, #96]
	ldr	x28, [sp, #248]
	mov	x2, x28
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	strb	wzr, [x19]
	ldr	x21, [sp, #232]
Lfb4e4:
	ldr	x20, [sp, #128]
Lfb4e8:
	mov	x0, x28
	bl	imp_objc_release
Lfb4f0:
	mov	x0, x26
	bl	imp_objc_release
	ldp	x23, x26, [sp, #136]
	adrp	x28, #3117056  // str "DarkLayer"
	add	x28, x28, #1792
Lfb504:
	mov	x0, x20
	bl	imp_objc_release
Lfb50c:
	mov	x0, x22
	bl	imp_objc_release
Lfb514:
	add	x21, x21, #1
	cmp	x21, x25
	ldr	x20, [sp, #224]
	b.lo	Lfb064
	add	x2, sp, #576
	add	x3, sp, #1408
	mov	x0, x23
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x10, #3305472
	cbnz	x0, Lfafe8
	b	Lfb550
Lfb54c:
	ldr	x24, [x10, #2984]
Lfb550:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x21, #3330048
	ldr	x19, [x21, #2784]
	ldr	x0, [sp, #64]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3309568
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21, #2784]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]
	str	x19, [sp, #80]
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, Lfb76c
	mov	x20, #0
	adrp	x8, #3305472
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x8, [x8, #2928]
	str	x8, [sp, #248]
	adrp	x8, #3305472
	ldr	x25, [x8, #2936]  // sel isKindOfClass:
	adrp	x8, #3313664
	ldr	x9, [x8, #208]  // sel superlayer
	adrp	x8, #3305472
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #200]
	adrp	x8, #3309568
	ldr	x28, [x8, #184]  // sel sublayers
	nop
	ldr	x8, [x8, #1504]
	stp	x8, x9, [sp, #224]
	adrp	x8, #3305472
	ldr	x19, [x8, #3520]  // sel count
Lfb61c:
	ldr	x0, [sp, #80]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [sp, #64]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x0, x26
	b.eq	Lfb6b4
	adrp	x8, #3330048
	ldr	x0, [x8, #2832]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, Lfb6b4
	mov	x0, x26
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x23, Lfb6bc
	ldp	x1, x0, [sp, #200]
	mov	x2, x26
	bl	imp_objc_msgSend
	b	Lfb6bc
Lfb6b4:
	mov	x0, x22
	bl	imp_objc_release
Lfb6bc:
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, Lfb730
	ldr	x0, [sp, #80]
	mov	x1, x27
	mov	x27, x0
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #199
	b.hi	Lfb73c
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x27
	ldr	x1, [sp, #224]
	mov	x2, x22
	bl	imp_objc_msgSend
	b	Lfb734
Lfb730:
	ldr	x27, [sp, #80]
Lfb734:
	mov	x0, x22
	bl	imp_objc_release
Lfb73c:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x20, #198
	b.hi	Lfb768
	add	x20, x20, #1
	mov	x27, x19
	cmp	x20, x0
	b.lo	Lfb61c
Lfb768:
	mov	x27, x19
Lfb76c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #384]
	ldr	x0, [sp, #208]
	bl	imp_objc_retain
	mov	x22, x0
	add	x2, sp, #384
	add	x3, sp, #992
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfbdf4
	mov	x25, x0
	ldr	x8, [sp, #400]
	ldr	x23, [x8]
	adrp	x26, #3117056  // str "DarkLayer"
	add	x26, x26, #1792
	adrp	x8, #1462272
	ldr	d10, [x8, #1880]
	adrp	x8, #1757184
	ldr	d11, [x8, #1840]
	adrp	x8, #1462272
	ldr	d12, [x8, #1648]
	nop
	ldr	d13, [x8, #1624]
	str	x27, [sp, #200]
	stp	x23, x22, [sp, #112]
Lfb7d8:
	mov	x24, #0
	adrp	x8, #3317760
	ldr	x9, [x8, #2496]  // sel delegate
	adrp	x8, #3305472
	ldr	x8, [x8, #2928]  // sel class
	stp	x8, x9, [sp, #224]
	adrp	x8, #3309568
	ldr	x8, [x8, #616]  // sel containsString:
	str	x8, [sp, #208]
	adrp	x8, #3317760
	ldr	x8, [x8, #2560]  // sel colors
	str	x8, [sp, #192]
	adrp	x8, #3321856
	ldr	x9, [x8, #832]  // sel endPoint
	nop
	ldr	x8, [x8, #840]
	stp	x8, x9, [sp, #168]
	adrp	x8, #3305472
	ldr	x9, [x8, #3560]  // sel firstObject
	adrp	x8, #3309568
	ldr	x8, [x8, #648]  // sel doubleValue
	stp	x8, x9, [sp, #96]
	adrp	x8, #3309568
	ldr	x8, [x8, #1448]  // sel lastObject
	str	x8, [sp, #88]
	adrp	x8, #3305472
	ldr	x8, [x8, #3632]  // sel objectAtIndexedSubscript:
	str	x8, [sp, #72]
	adrp	x8, #3309568
	ldr	x9, [x8, #216]  // sel begin
	nop
	ldr	x8, [x8, #224]
	stp	x8, x9, [sp, #48]
	adrp	x8, #3305472
	ldr	x9, [x8, #4064]  // sel setColors:
	adrp	x8, #3309568
	ldr	x8, [x8, #248]  // sel commit
	stp	x8, x9, [sp, #32]
	adrp	x8, #3305472
	ldr	x8, [x8, #2712]  // sel log:
	str	x8, [sp, #24]
	str	x25, [sp, #144]
Lfb880:
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	Lfb898
	mov	x0, x22
	bl	imp_objc_enumerationMutation
Lfb898:
	ldr	x8, [sp, #392]
	ldr	x28, [x8, x24, lsl #3]
	mov	x0, x28
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #208]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w21, #0, Lfbdc8
	mov	x0, x28
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	Lfbdc0
	mov	x0, x28
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	mov	x0, x28
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	fabd	d0, d8, d1
	fcmp	d0, d10
	b.mi	Lfbdc0
	str	x24, [sp, #160]
	adrp	x8, #3330048
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #352]
	str	x19, [sp, #152]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #320
	add	x3, sp, #864
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfbdac
	mov	x20, x0
	str	x28, [sp, #128]
	ldr	x8, [sp, #336]
	ldr	x26, [x8]
	fmov	d14, xzr
Lfb9ac:
	mov	x27, #0
	adrp	x8, #3305472
	ldr	x21, [x8, #2744]  // sel numberWithDouble:
	nop
	ldr	x22, [x8, #3936]
Lfb9c0:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	Lfb9d8
	mov	x0, x19
	bl	imp_objc_enumerationMutation
Lfb9d8:
	ldr	x8, [sp, #328]
	ldr	x23, [x8, x27, lsl #3]
	mov	x0, x23
	bl	imp_CFGetTypeID
	mov	x25, x0
	bl	imp_CGColorGetTypeID
	fmov	d8, xzr
	cmp	x25, x0
	b.ne	Lfba08
	mov	x0, x23
	bl	imp_CGColorGetAlpha
	mov	v8.16b, v0.16b
Lfba08:
	adrp	x8, #3330048
	ldr	x0, [x8, #2576]
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	fcmp	d14, d8
	fcsel	d14, d8, d14, mi
	add	x27, x27, #1
	cmp	x27, x20
	b.lo	Lfb9c0
	add	x2, sp, #320
	add	x3, sp, #864
	mov	x0, x19
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, Lfb9ac
	mov	x0, x19
	bl	imp_objc_release
	fcmp	d14, d11
	ldr	x27, [sp, #200]
	ldp	x23, x22, [sp, #112]
	ldr	x25, [sp, #144]
	adrp	x26, #3117056  // str "DarkLayer"
	add	x26, x26, #1792
	b.mi	Lfbdb4
	ldr	x20, [sp, #128]
	mov	x0, x20
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	mov	x0, x20
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	fcmp	d8, d1
	ldr	x8, [sp, #104]
	ldr	x9, [sp, #88]
	csel	x1, x9, x8, gt
	csel	x20, x8, x9, gt
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x28, [sp, #96]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	fadd	d0, d9, d12
	fmul	d1, d14, d13
	fcmp	d8, d1
	fccmp	d8, d0, #8, pl
	b.mi	Lfbdb4
	adrp	x8, #3330048
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #288]
	mov	x0, x24
	bl	imp_objc_retain
	add	x2, sp, #256
	add	x3, sp, #736
	str	x0, [sp, #248]
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfbc44
	mov	x22, x0
	ldr	x8, [sp, #272]
	ldr	x28, [x8]
Lfbb98:
	mov	x27, #0
	adrp	x8, #3309568
	ldr	x26, [x8, #648]  // sel doubleValue
	adrp	x8, #3305472
	ldr	x25, [x8, #3936]  // sel addObject:
Lfbbac:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	Lfbbc4
	ldr	x0, [sp, #248]
	bl	imp_objc_enumerationMutation
Lfbbc4:
	ldr	x8, [sp, #264]
	ldr	x0, [x8, x27, lsl #3]
	ldr	x8, [sp, #728]
	ldr	x9, [sp, #720]
	str	x8, [sp, #1120]
	str	x9, [sp, #1128]
	ldr	x8, [sp, #712]
	str	x8, [sp, #1136]
	mov	x1, x26
	bl	imp_objc_msgSend
	str	d0, [sp, #1144]
	add	x1, sp, #1120
	mov	x0, x20
	bl	imp_CGColorCreate
	mov	x23, x0
	mov	x0, x21
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	add	x27, x27, #1
	cmp	x27, x22
	b.lo	Lfbbac
	add	x2, sp, #256
	add	x3, sp, #736
	ldr	x0, [sp, #248]
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, Lfbb98
Lfbc44:
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_CGColorSpaceRelease
	mov	x23, x21
	mov	x0, x21
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	ldr	x25, [sp, #144]
	adrp	x26, #3117056  // str "DarkLayer"
	add	x26, x26, #1792
	ldr	x28, [sp, #72]
	cbz	x0, Lfbd98
	mov	x20, #0
Lfbc7c:
	mov	x0, x19
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_CGColorEqualToColor
	mov	x27, x0
	mov	x0, x23
	mov	x23, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	cbz	w27, Lfbcf4
	add	x20, x20, #1
	cmp	x20, x0
	b.lo	Lfbc7c
Lfbcf4:
	tbnz	w27, #0, Lfbd98
	adrp	x0, #3354624
	add	x0, x0, #440
	ldr	x8, [x0]
	blr	x8
	mov	x19, x0
	mov	w8, #1
	strb	w8, [x0]
	adrp	x20, #3330048
	ldr	x0, [x20, #2856]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	ldr	x1, [sp, #48]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #128]
	ldr	x1, [sp, #40]
	mov	x2, x23
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	strb	wzr, [x19]
	adrp	x10, #3371008
	ldr	w8, [x10, #3608]
	add	w9, w8, #1
	str	w9, [x10, #3608]
	cmp	w8, #2
	b.gt	Lfbd98
	adrp	x8, #3330048
	ldr	x19, [x8, #2560]
	mov	x0, x23
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	str	x0, [sp]
	mov	x0, x19
	ldr	x1, [sp, #24]
	adrp	x2, #3117056  // str "banner: page fade recoloured (%lu stops)"
	add	x2, x2, #2976
	bl	imp_objc_msgSend
Lfbd98:
	mov	x0, x23
	bl	imp_objc_release
	ldp	x23, x22, [sp, #112]
	ldr	x27, [sp, #200]
	b	Lfbdb4
Lfbdac:
	mov	x0, x19
	bl	imp_objc_release
Lfbdb4:
	mov	x0, x24
	bl	imp_objc_release
	ldp	x19, x24, [sp, #152]
Lfbdc0:
	mov	x0, x19
	bl	imp_objc_release
Lfbdc8:
	add	x24, x24, #1
	cmp	x24, x25
	b.lo	Lfb880
	add	x2, sp, #384
	add	x3, sp, #992
	mov	x0, x22
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, Lfb7d8
Lfbdf4:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
Lfbe1c:
	ldr	x0, [sp, #16]
Lfbe20:
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2953216
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lfbe74
	add	sp, sp, #1680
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
Lfbe74:
	bl	imp___stack_chk_fail

// @function fbe78   
sub_fbe78:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x3
	mov	x21, x2
	mov	x22, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3330048
	ldr	x0, [x8, #2696]
	adrp	x8, #3305472
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3305472
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Lfbf50
	mov	x0, x19
	bl	sub_fa2cc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, x19
	b.eq	Lfbf48
	ldr	x8, [x22, #40]
	ldr	x0, [x8]
	cbnz	x0, Lfbf24
	ldr	x0, [x22, #32]
	adrp	x8, #3309568
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	ldr	x9, [x22, #40]
	ldr	x8, [x9]
	str	x0, [x9]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x8, [x22, #40]
	ldr	x0, [x8]
Lfbf24:
	adrp	x8, #2953216
	ldr	x8, [x8, #216]
	ldr	x2, [x8]
	adrp	x8, #3317760
	ldr	x1, [x8, #3184]  // sel addAttribute:value:range:
	mov	x3, x23
	mov	x4, x21
	mov	x5, x20
	bl	imp_objc_msgSend
Lfbf48:
	mov	x0, x23
	bl	imp_objc_release
Lfbf50:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function fc078   
sub_fc078:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	mov	x0, x1
	adrp	x8, #3309568
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	mov	x8, x0
	adrp	x9, #3325952
	ldr	x0, [x9, #2696]
	adrp	x9, #3305472
	ldr	x1, [x9, #24]  // sel colorWithWhite:alpha:
	cmp	x8, #2
	b.ne	Lfc0bc
	adrp	x8, #1458176
	ldr	d1, [x8, #2976]
	fmov	d0, #1.00000000
	b	Lfc0c8
Lfc0bc:
	adrp	x8, #1458176
	ldr	d1, [x8, #1648]
	fmov	d0, xzr
Lfc0c8:
	bl	imp_objc_msgSend
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function fc3e0   
sub_fc3e0:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x20, x1
	adrp	x8, #2949120
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_101140
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, Lfc53c
	adrp	x1, #3112960  // str "translationController"
	add	x1, x1, #3648
	mov	x0, x19
	bl	sub_101284
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbnz	x0, Lfc618
	adrp	x8, #3325952
	ldr	x0, [x8, #3064]
	adrp	x8, #3301376
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3301376
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, Lfc604
	adrp	x8, #3305472
	ldr	x23, [x8, #1408]  // sel superview
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, Lfc4f8
	adrp	x25, #3330048
Lfc4b0:
	ldr	x0, [x25, #40]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lfc4f8
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x24
	cbnz	x24, Lfc4b0
Lfc4f8:
	adrp	x8, #3313664
	ldr	x1, [x8, #2496]  // sel delegate
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x1, #3112960  // str "translationController"
	add	x1, x1, #3648
	bl	sub_101284
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	b	Lfc614
Lfc53c:
	subs	w20, w20, #1
	b.lt	Lfc604
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #3305472
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3301376
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfc5fc
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
Lfc594:
	mov	x25, #0
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
Lfc5a0:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Lfc5b8
	mov	x0, x21
	bl	imp_objc_enumerationMutation
Lfc5b8:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x20
	bl	sub_fc3e0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbnz	x0, Lfc60c
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	Lfc5a0
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lfc594
Lfc5fc:
	mov	x0, x21
	bl	imp_objc_release
Lfc604:
	mov	x23, #0
	b	Lfc618
Lfc60c:
	mov	x23, x0
	mov	x0, x21
Lfc614:
	bl	imp_objc_release
Lfc618:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2949120
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lfc65c
	mov	x0, x23
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	b	imp_objc_autoreleaseReturnValue
Lfc65c:
	bl	imp___stack_chk_fail

// @function fc660   
sub_fc660:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, Lfc780
	adrp	x8, #3317760
	ldr	x1, [x8, #992]  // sel methodSignatureForSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3305472
	ldr	x1, [x8, #1912]  // sel numberOfArguments
	bl	imp_objc_msgSend
	cmp	x0, #6
	b.ne	Lfc788
	mov	x0, x20
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3305472
	ldr	x23, [x8, #1920]  // sel getArgumentTypeAtIndex:
	mov	x1, x23
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	mov	x1, x23
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	mov	x1, x23
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_retainAutorelease
	mov	x1, x23
	mov	w2, #5
	bl	imp_objc_msgSend
	ldrb	w8, [x24]
	cmp	w8, #64
	b.ne	Lfc788
	ldrb	w8, [x21]
	cmp	w8, #99
	b.eq	Lfc75c
	cmp	w8, #66
	b.ne	Lfc788
Lfc75c:
	ldrb	w8, [x22]
	cmp	w8, #99
	b.eq	Lfc770
	cmp	w8, #66
	b.ne	Lfc788
Lfc770:
	ldrb	w8, [x0]
	cmp	w8, #64
	cset	w21, eq
	b	Lfc78c
Lfc780:
	mov	w21, #0
	b	Lfc794
Lfc788:
	mov	w21, #0
Lfc78c:
	mov	x0, x20
	bl	imp_objc_release
Lfc794:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function fc7b8   
sub_fc7b8:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #640
	adrp	x8, #2949120
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	imp_objc_retain
	mov	x23, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #336]
	adrp	x8, #3325952
	ldr	x0, [x8, #2992]
	adrp	x8, #3305472
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3305472
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3301376
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #304
	sub	x3, x29, #256
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfcd10
	mov	x25, x0
	mov	x20, #0
	ldr	x8, [sp, #320]
	ldr	x24, [x8]
	adrp	x27, #3325952
	adrp	x26, #3305472
	str	x21, [sp, #24]
	stp	x23, x24, [sp, #8]
Lfc888:
	mov	x23, #0
	adrp	x8, #3301376
	ldr	x28, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x25, x8, [sp, #48]
	adrp	x8, #3305472
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x28, [sp, #32]
Lfc8ac:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Lfc8c4
	mov	x0, x21
	bl	imp_objc_enumerationMutation
Lfc8c4:
	ldr	x8, [sp, #312]
	ldr	x19, [x8, x23, lsl #3]
	ldr	x0, [x27, #3000]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	cbz	w0, Lfc9c4
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #240]
	mov	x0, x19
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	add	x2, sp, #240
	add	x3, sp, #368
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfc9b0
	mov	x28, x0
	ldr	x8, [sp, #256]
	ldr	x24, [x8]
Lfc934:
	mov	x25, #0
	ldr	x19, [x26, #968]
Lfc93c:
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Lfc954
	mov	x0, x27
	bl	imp_objc_enumerationMutation
Lfc954:
	ldr	x8, [sp, #248]
	ldr	x21, [x8, x25, lsl #3]
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, Lfc984
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x21
Lfc984:
	add	x25, x25, #1
	cmp	x25, x28
	b.lo	Lfc93c
	add	x2, sp, #240
	add	x3, sp, #368
	mov	x0, x27
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, Lfc934
Lfc9b0:
	mov	x0, x27
	bl	imp_objc_release
	ldp	x24, x21, [sp, #16]
	ldp	x28, x25, [sp, #40]
	adrp	x27, #3325952
Lfc9c4:
	add	x23, x23, #1
	cmp	x23, x25
	b.lo	Lfc8ac
	add	x2, sp, #304
	sub	x3, x29, #256
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, Lfc888
	mov	x0, x21
	bl	imp_objc_release
	ldr	x23, [sp, #8]
	cbz	x20, Lfcd18
	adrp	x8, #3325952
	ldr	x0, [x8, #2656]
	adrp	x8, #3301376
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #3325952
	ldr	x0, [x8, #3112]
	adrp	x8, #2949120
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #3305472
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #14.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x22, #3325952
	ldr	x0, [x22, #2696]
	adrp	x8, #3305472
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x22, #2696]
	adrp	x8, #3305472
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1458176
	ldr	d0, [x8, #1912]
	adrp	x8, #1462272
	ldr	d1, [x8, #792]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3301376
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3301376
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #18.00000000
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3301376
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3301376
	ldr	x19, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x8, #-4589168020290535424
	fmov	d0, x8
	fadd	d0, d2, d0
	adrp	x8, #3305472
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #4630263366890291200
	fmov	d8, x8
	mov	x0, x21
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	fsub	d0, d2, d9
	mov	x8, #-4593671619917905920
	fmov	d1, x8
	fadd	d0, d0, d1
	fmov	d1, #0.50000000
	fmul	d10, d0, d1
	adrp	x8, #3305472
	ldr	x1, [x8, #144]  // sel safeAreaInsets
	mov	x0, x20
	bl	imp_objc_msgSend
	fmov	d1, #12.00000000
	fadd	d1, d0, d1
	mov	x8, #4629700416936869888
	fmov	d0, x8
	fadd	d2, d9, d0
	adrp	x8, #3301376
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x21
	mov	v0.16b, v10.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #3305472
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x0, x21
	bl	imp_objc_msgSend
	fmov	d1, #-12.00000000
	add	x8, sp, #192
	fmov	d0, xzr
	bl	imp_CGAffineTransformMakeTranslation
	ldp	q0, q1, [sp, #192]
	stp	q0, q1, [sp, #144]
	ldr	q0, [sp, #224]
	str	q0, [sp, #176]
	adrp	x8, #3301376
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #144
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3301376
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #3325952
	ldr	x19, [x8, #2744]
	adrp	x22, #2949120
	ldr	x22, [x22, #768]
	str	x22, [sp, #104]
	adrp	x8, #1458176
	ldr	d8, [x8, #1600]
	str	d8, [sp, #112]
	adr	x8, #18940
	nop
	adrp	x9, #2949120
	add	x9, x9, #2368
	stp	x8, x9, [sp, #120]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #136]
	str	x22, [sp, #64]
	adr	x8, #19004
	nop
	adrp	x9, #2949120
	add	x9, x9, #3584
	str	d8, [sp, #72]
	stp	x8, x9, [sp, #80]
	str	x0, [sp, #96]
	adrp	x8, #3301376
	ldr	x21, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #1458176
	ldr	d0, [x8, #1632]
	nop
	ldr	d2, [x8, #1568]
	nop
	ldr	d3, [x8, #1576]
	fmov	d1, xzr
	add	x3, sp, #104
	add	x4, sp, #64
	mov	x0, x19
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x21, x20
Lfcd10:
	mov	x0, x21
	bl	imp_objc_release
Lfcd18:
	mov	x0, x23
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2949120
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lfcd60
	add	sp, sp, #640
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
Lfcd60:
	bl	imp___stack_chk_fail

// @function fcd64   
sub_fcd64:
	sub	sp, sp, #176
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x19, x0
	fmov	d0, #7.00000000
	add	x8, sp, #48
	fmov	d1, xzr
	bl	imp_CGAffineTransformMakeTranslation
	adrp	x8, #1458176
	ldr	d0, [x8, #1992]
	sub	x8, x29, #64
	add	x0, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformScale
	ldr	x0, [x19, #32]
	ldp	q0, q1, [x29, #-64]
	stp	q0, q1, [sp]
	ldur	q0, [x29, #-32]
	str	q0, [sp, #32]
	adrp	x8, #3301376
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	add	sp, sp, #176
	ret

// @function fcdd4   
sub_fcdd4:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #3325952
	ldr	x8, [x8, #2744]
	adrp	x9, #2949120
	ldr	x9, [x9, #768]
	str	x9, [sp, #8]
	adrp	x9, #1458176
	ldr	d0, [x9, #1600]
	str	d0, [sp, #16]
	adr	x9, #96
	nop
	adrp	x10, #2949120
	add	x10, x10, #2368
	stp	x9, x10, [sp, #24]
	ldr	x9, [x0, #32]
	str	x9, [sp, #40]
	adrp	x9, #3301376
	ldr	x1, [x9, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x9, #1458176
	ldr	d0, [x9, #1576]
	nop
	ldr	d2, [x9, #1616]
	nop
	ldr	d3, [x9, #1568]
	fmov	d1, xzr
	add	x3, sp, #8
	mov	x0, x8
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function fce60   
sub_fce60:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	fmov	d0, #7.00000000
	add	x8, sp, #48
	fmov	d1, xzr
	bl	imp_CGAffineTransformMakeTranslation
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #3301376
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #3317760
	ldr	x1, [x8, #872]  // sel cldRestyle
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function fcec8   
sub_fcec8:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x21, x1
	adrp	x8, #2949120
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_101140
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, Lfcf50
	adrp	x8, #3325952
	ldr	x0, [x8, #3320]
	adrp	x8, #3305472
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cmp	x20, x21
	b.eq	Lfd00c
	mov	x0, x20
	bl	sub_1017b8
	b	Lfd00c
Lfcf50:
	subs	w21, w21, #1
	b.lt	Lfd00c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #3305472
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3301376
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfd004
	mov	x24, x0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
Lfcfac:
	mov	x26, #0
Lfcfb0:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	Lfcfc8
	mov	x0, x22
	bl	imp_objc_enumerationMutation
Lfcfc8:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x26, lsl #3]
	mov	x1, x21
	bl	sub_fcec8
	add	x26, x26, #1
	cmp	x26, x24
	b.lo	Lfcfb0
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, Lfcfac
Lfd004:
	mov	x0, x22
	bl	imp_objc_release
Lfd00c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2945024
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lfd054
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
Lfd054:
	bl	imp___stack_chk_fail

// @function fd098   
sub_fd098:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3325952
	ldr	x0, [x8, #16]
	adrp	x8, #3297280
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x9, #3362816
	ldr	x8, [x9, #3640]
	str	x0, [x9, #3640]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function fe674   
sub_fe674:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #544
	str	x1, [sp, #104]
	adrp	x8, #2940928
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x2, x0
	adrp	x19, #3317760
	ldr	x0, [x19, #2784]
	adrp	x8, #3297280
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	str	x2, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w21, #0
	adrp	x8, #3293184
	ldr	x22, [x8, #3520]  // sel count
	nop
	ldr	x23, [x8, #3920]
	nop
	ldr	x8, [x8, #2776]
	str	x8, [sp, #96]
	str	x23, [sp, #8]
Lfe6f8:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, Lfea4c
	str	w21, [sp, #28]
	ldr	x0, [x19, #2784]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	add	x2, sp, #112
	add	x3, sp, #248
	ldr	x1, [sp, #96]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfe9b8
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	stp	x24, x20, [sp, #32]
Lfe764:
	mov	x21, #0
	adrp	x8, #3293184
	ldr	x8, [x8, #2768]  // sel arrayWithObjects:count:
	str	x8, [sp, #80]
	adrp	x8, #3297280
	ldr	x9, [x8, #1304]  // sel subviews
	nop
	ldr	x8, [x8, #1504]
	stp	x8, x9, [sp, #56]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #48]
Lfe794:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	ldr	x9, [sp, #72]
	cmp	x8, x9
	b.eq	Lfe7b0
	mov	x0, x20
	bl	imp_objc_enumerationMutation
Lfe7b0:
	ldr	x8, [sp, #120]
	ldr	x0, [x8, x21, lsl #3]
	bl	imp_objc_retain
	mov	x23, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #208]
	adrp	x8, #3104768  // str "animateImage"
	add	x9, x8, #3936
	nop
	add	x8, x8, #3968
	stp	x9, x8, [x29, #-248]
	adrp	x8, #3104768  // str "image"
	add	x8, x8, #4000
	stur	x8, [x29, #-232]
	adrp	x8, #3317760
	ldr	x0, [x8, #2592]
	sub	x2, x29, #248
	ldr	x1, [sp, #80]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x2, sp, #176
	sub	x3, x29, #224
	ldr	x1, [sp, #96]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfe93c
	str	x21, [sp, #88]
	ldr	x8, [sp, #192]
	ldr	x24, [x8]
Lfe834:
	mov	x26, #0
	adrp	x8, #3293184
	ldr	x21, [x8, #2832]  // sel respondsToSelector:
	adrp	x8, #3297280
	ldr	x25, [x8, #1664]  // sel valueForKey:
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
Lfe850:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Lfe868
	mov	x0, x19
	bl	imp_objc_enumerationMutation
Lfe868:
	ldr	x8, [sp, #184]
	ldr	x27, [x8, x26, lsl #3]
	mov	x0, x27
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, Lfe8bc
	mov	x0, x23
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	b	Lfe8c0
	cmp	w1, #1
	b.ne	Lfea58
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
Lfe8bc:
	mov	x28, #0
Lfe8c0:
	mov	x0, x28
	ldr	x1, [sp, #104]
	bl	sub_1fb0ac
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.hi	Lfe928
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x20, x26
	b.ne	Lfe850
	add	x2, sp, #176
	sub	x3, x29, #224
	mov	x0, x19
	ldr	x1, [sp, #96]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lfe834
	mov	x27, #0
	b	Lfe930
Lfe928:
	mov	x0, x28
	bl	imp_objc_release
Lfe930:
	ldp	x24, x20, [sp, #32]
	ldr	x21, [sp, #88]
	b	Lfe940
Lfe93c:
	mov	x27, #0
Lfe940:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbnz	x27, Lfe9f0
	mov	x0, x23
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	ldr	x1, [sp, #56]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	add	x21, x21, #1
	ldr	x8, [sp, #48]
	cmp	x21, x8
	b.ne	Lfe794
	add	x2, sp, #112
	add	x3, sp, #248
	mov	x0, x20
	ldr	x1, [sp, #96]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lfe764
Lfe9b8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	w21, [sp, #28]
	add	w21, w21, #1
	mov	x20, x24
	cmp	w21, #4
	adrp	x19, #3317760
	ldr	x23, [sp, #8]
	b.ne	Lfe6f8
	mov	x27, #0
	mov	x20, x24
	b	Lfea00
Lfe9f0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
Lfea00:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2940928
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lfea54
	mov	x0, x27
	add	sp, sp, #544
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
Lfea4c:
	mov	x27, #0
	b	Lfea00
Lfea54:
	bl	imp___stack_chk_fail
Lfea58:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function fea60   
sub_fea60:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x20, x1
	adrp	x8, #2940928
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3321856
	ldr	x0, [x8, #48]
	adrp	x8, #3293184
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3293184
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, Lfeb7c
	adrp	x8, #3309568
	ldr	x1, [x8, #1016]  // sel player
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3309568
	ldr	x1, [x8, #1024]  // sel currentItem
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3309568
	ldr	x1, [x8, #1032]  // sel asset
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3317760
	ldr	x0, [x8, #3984]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, Lfeb74
	adrp	x8, #3305472
	ldr	x1, [x8, #4056]  // sel URL
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	b	Lfec5c
Lfeb74:
	mov	x0, x23
	bl	imp_objc_release
Lfeb7c:
	subs	w20, w20, #1
	b.lt	Lfec50
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #3297280
	ldr	x1, [x8, #184]  // sel sublayers
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3293184
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfec48
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
Lfebd4:
	mov	x25, #0
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
Lfebe0:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	Lfebf8
	mov	x0, x21
	bl	imp_objc_enumerationMutation
Lfebf8:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x20
	bl	sub_fea60
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbnz	x0, Lfec58
	mov	x0, x24
	bl	imp_objc_release
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	Lfebe0
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lfebd4
Lfec48:
	mov	x0, x21
	bl	imp_objc_release
Lfec50:
	mov	x24, #0
	b	Lfec60
Lfec58:
	mov	x0, x21
Lfec5c:
	bl	imp_objc_release
Lfec60:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2940928
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lfeca4
	mov	x0, x24
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	b	imp_objc_autoreleaseReturnValue
Lfeca4:
	bl	imp___stack_chk_fail

// @function feca8   
sub_feca8:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x0, #3100672  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u044f\u044e\u2026"
	add	x0, x0, #2464
	bl	sub_fc7b8
	ldp	x20, x21, [x19, #32]
	ldr	x0, [x19, #48]
	adrp	x8, #3297280
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2940928
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1449984
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #64
	nop
	adrp	x9, #2940928
	add	x9, x9, #3584
	stp	x8, x9, [sp, #24]
	ldr	x8, [x19, #48]
	str	x8, [sp, #40]
	add	x3, sp, #8
	mov	x0, x20
	mov	x1, x21
	bl	sub_1fd8f8
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function fed3c   
sub_fed3c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	cbz	w1, Lfed78
	ldr	x0, [x0, #32]
	adrp	x8, #3297280
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	adrp	x8, #3104768  // str "GIF \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d"
	add	x8, x8, #3360
	adrp	x9, #3104768  // str "\u0412\u0438\u0434\u0435\u043e \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e"
	add	x9, x9, #3328
	cmp	w0, #0
	csel	x0, x9, x8, ne
	b	Lfed80
Lfed78:
	adrp	x0, #3104768  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c"
	add	x0, x0, #3392
Lfed80:
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_fc7b8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function feda4   
sub_feda4:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x0, #3100672  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u044f\u044e\u2026"
	add	x0, x0, #2464
	bl	sub_fc7b8
	ldp	x20, x0, [x19, #32]
	adrp	x8, #3297280
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x1, x0
	adrp	x8, #2940928
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1449984
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #56
	nop
	adrp	x9, #2940928
	add	x9, x9, #3584
	stp	x8, x9, [sp, #24]
	ldr	x8, [x19, #40]
	str	x8, [sp, #40]
	add	x2, sp, #8
	mov	x0, x20
	bl	sub_1fb710
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function fee28   
sub_fee28:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	cbz	w1, Lfee64
	ldr	x0, [x0, #32]
	adrp	x8, #3297280
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	adrp	x8, #3104768  // str "GIF \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d"
	add	x8, x8, #3360
	adrp	x9, #3104768  // str "\u0412\u0438\u0434\u0435\u043e \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e"
	add	x9, x9, #3328
	cmp	w0, #0
	csel	x0, x9, x8, ne
	b	Lfee6c
Lfee64:
	adrp	x0, #3104768  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c"
	add	x0, x0, #3392
Lfee6c:
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_fc7b8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function fee90   
sub_fee90:
	ldp	x8, x2, [x0, #32]
	adrp	x9, #3309568
	ldr	x1, [x9, #912]  // sel saveFrom:
	mov	x0, x8
	b	imp_objc_msgSend

// @function fef4c   
sub_fef4c:
	sub	x8, x1, #3
	cmp	x8, #2
	b.lo	Lfef6c
	adrp	x0, #2940928
	ldr	x0, [x0, #808]
	adrp	x1, #3014656
	add	x1, x1, #2536
	b	imp_dispatch_async
Lfef6c:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #3317760
	ldr	x0, [x8, #3968]
	adrp	x8, #3305472
	ldr	x1, [x8, #2824]  // sel sharedPhotoLibrary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2940928
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1449984
	ldr	d0, [x8, #1600]
	adr	x8, #108
	nop
	str	d0, [sp, #16]
	adrp	x9, #2940928
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #3305472
	ldr	x1, [x8, #2848]  // sel performChanges:completionHandler:
	adrp	x3, #3014656
	add	x3, x3, #2600
	add	x2, sp, #8
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function ff014   
sub_ff014:
	adrp	x0, #3100672  // str "\u041d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u0424\u043e\u0442\u043e"
	add	x0, x0, #3488
	b	sub_fc7b8

// @function ff020   
sub_ff020:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3313664
	ldr	x8, [x8, #3976]
	ldr	x2, [x0, #32]
	adrp	x9, #3301376
	ldr	x1, [x9, #2832]  // sel creationRequestForAssetFromImage:
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	ldp	x29, x30, [sp], #16
	b	imp_objc_unsafeClaimAutoreleasedReturnValue

// @function ff050   
sub_ff050:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #2936832
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1445888
	ldr	d0, [x8, #1808]
	adr	x8, #56
	nop
	str	d0, [sp, #16]
	adrp	x9, #3002368
	add	x9, x9, #936
	stp	x8, x9, [sp, #24]
	strb	w1, [sp, #40]
	adrp	x0, #2936832
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function ff0a8   
sub_ff0a8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldrb	w8, [x0, #32]
	adrp	x9, #3100672  // str "\u0424\u043e\u0442\u043e \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e"
	add	x9, x9, #3520
	adrp	x10, #3100672  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c"
	add	x10, x10, #3392
	cmp	w8, #0
	csel	x0, x10, x9, eq
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_fc7b8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function ff384   
sub_ff384:
	sub	sp, sp, #128
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3289088
	ldr	x22, [x8, #2944]  // sel length
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, Lff3e4
	adrp	x8, #3313664
	ldr	x0, [x8, #2664]
	adrp	x8, #3289088
	ldr	x1, [x8, #3968]  // sel imageWithData:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	Lff3e8
Lff3e4:
	mov	x21, #0
Lff3e8:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #5
	b.lo	Lff434
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	adrp	x8, #3301376
	ldr	x1, [x8, #2448]  // sel bytes
	bl	imp_objc_msgSend
	cbz	x0, Lff434
	ldrb	w8, [x0]
	cmp	w8, #255
	b.ne	Lff43c
	ldrb	w8, [x0, #1]
	cmp	w8, #216
	b.ne	Lff43c
	mov	w8, #1
	b	Lff450
Lff434:
	mov	w8, #0
	b	Lff450
Lff43c:
	ldr	w8, [x0]
	mov	w9, #20617
	movk	w9, #18254, lsl #16
	cmp	w8, w9
	cset	w8, eq
Lff450:
	adrp	x9, #2936832
	ldr	x9, [x9, #768]
	str	x9, [sp, #8]
	adrp	x9, #1445888
	ldr	d0, [x9, #1600]
	str	d0, [sp, #16]
	adr	x9, #148
	nop
	adrp	x10, #3010560
	add	x10, x10, #2632
	stp	x9, x10, [sp, #24]
	strb	w8, [sp, #72]
	ldr	x8, [x20, #32]
	stp	x21, x8, [sp, #40]
	str	x19, [sp, #56]
	ldr	x0, [x20, #40]
	bl	imp_objc_retain
	str	x0, [sp, #64]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #2936832
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	add	sp, sp, #128
	ret

// @function ff4fc   
sub_ff4fc:
	mov	x8, x0
	ldr	x3, [x0, #32]
	cbz	x3, Lff524
	ldrb	w9, [x8, #64]
	ldr	x0, [x8, #40]
	cbz	w9, Lff52c
	ldr	x2, [x8, #48]
	adrp	x8, #3305472
	ldr	x1, [x8, #928]  // sel saveData:fallback:
	b	imp_objc_msgSend
Lff524:
	ldr	x0, [x8, #40]
	ldr	x3, [x8, #56]
Lff52c:
	adrp	x8, #3305472
	ldr	x1, [x8, #920]  // sel saveImage:
	mov	x2, x3
	b	imp_objc_msgSend

// @function ff60c   
sub_ff60c:
	sub	x8, x1, #3
	cmp	x8, #2
	b.lo	Lff62c
	adrp	x0, #2936832
	ldr	x0, [x0, #808]
	adrp	x1, #3010560
	add	x1, x1, #2728
	b	imp_dispatch_async
Lff62c:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x19, x0
	adrp	x8, #3313664
	ldr	x0, [x8, #3968]
	adrp	x8, #3301376
	ldr	x1, [x8, #2824]  // sel sharedPhotoLibrary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x21, #2936832
	ldr	x21, [x21, #768]
	str	x21, [sp, #56]
	adrp	x8, #1445888
	ldr	d8, [x8, #1600]
	adr	x8, #164
	nop
	str	d8, [sp, #64]
	adrp	x9, #2936832
	add	x9, x9, #2368
	stp	x8, x9, [sp, #72]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #88]
	str	x21, [sp, #8]
	adr	x8, #212
	nop
	adrp	x9, #3010560
	add	x9, x9, #2760
	str	d8, [sp, #16]
	stp	x8, x9, [sp, #24]
	ldp	x8, x0, [x19, #40]
	str	x8, [sp, #40]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	adrp	x8, #3301376
	ldr	x1, [x8, #2848]  // sel performChanges:completionHandler:
	add	x2, sp, #56
	add	x3, sp, #8
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #160
	ret

// @function ff714   
sub_ff714:
	adrp	x0, #3100672  // str "\u041d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u0424\u043e\u0442\u043e"
	add	x0, x0, #3488
	b	sub_fc7b8

// @function ff720   
sub_ff720:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3313664
	ldr	x0, [x8, #3992]
	adrp	x8, #3305472
	ldr	x1, [x8, #936]  // sel creationRequestForAsset
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x3, [x19, #32]
	adrp	x8, #3305472
	ldr	x1, [x8, #944]  // sel addResourceWithType:data:options:
	mov	w2, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function ff778   
sub_ff778:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2936832
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1445888
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #76
	nop
	adrp	x9, #3002368
	add	x9, x9, #1152
	stp	x8, x9, [sp, #24]
	strb	w1, [sp, #56]
	ldp	x8, x0, [x0, #32]
	str	x8, [sp, #40]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	adrp	x0, #2936832
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

// @function ff7e8   
sub_ff7e8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldrb	w8, [x0, #48]
	cbz	w8, Lff828
	adrp	x0, #3100672  // str "\u0424\u043e\u0442\u043e \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e"
	add	x0, x0, #3520
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_fc7b8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
Lff828:
	ldp	x8, x2, [x0, #32]
	adrp	x9, #3305472
	ldr	x1, [x9, #920]  // sel saveImage:
	mov	x0, x8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function ff844   
sub_ff844:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #720
	adrp	x8, #2936832
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	sub_3df60
	tbnz	w0, #0, Lfff90
	adrp	x0, #2748416
	add	x0, x0, #3565
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #3305472
	ldr	x1, [x8, #952]  // sel initWithCommentPanelStyle:referString:awemeModel:
	adr	x2, #1848
	nop
	adrp	x3, #3354624
	add	x3, x3, #3656
	bl	imp_MSHookMessageEx
	adrp	x8, #3305472
	ldr	x1, [x8, #960]  // sel initWithCommentPanelStyle:referString:
	adr	x2, #1908
	nop
	adrp	x3, #3354624
	add	x3, x3, #3664
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2748416
	add	x0, x0, #3598
	bl	imp_objc_getClass
	adrp	x8, #3293184
	ldr	x20, [x8, #1272]  // sel didMoveToWindow
	adr	x2, #1952
	nop
	adrp	x3, #3354624
	add	x3, x3, #3672
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #2748416
	add	x0, x0, #3628
	bl	imp_objc_getClass
	mov	x21, x0
	bl	imp_object_getClass
	mov	x22, x0
	adrp	x8, #3293184
	ldr	x19, [x8, #1192]  // sel layoutSubviews
	adr	x2, #2928
	nop
	adrp	x3, #3354624
	add	x3, x3, #3680
	mov	x0, x21
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3305472
	ldr	x1, [x8, #968]  // sel isCommentTruncatedWhenCollapsed:commentModel:attributedContent:
	adr	x2, #3048
	nop
	adrp	x3, #3354624
	add	x3, x3, #3688
	mov	x0, x22
	bl	imp_MSHookMessageEx
	adrp	x0, #2744320
	add	x0, x0, #3289
	bl	imp_objc_getClass
	adrp	x8, #3305472
	ldr	x1, [x8, #976]  // sel ui_hasUnFold
	adr	x2, #3224
	nop
	adrp	x3, #3354624
	add	x3, x3, #3696
	bl	imp_MSHookMessageEx
	adrp	x0, #2748416
	add	x0, x0, #3652
	bl	imp_objc_getClass
	adr	x2, #3336
	nop
	adrp	x3, #3354624
	add	x3, x3, #3704
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2748416
	add	x0, x0, #3696
	bl	imp_objc_getClass
	mov	x21, x0
	adrp	x8, #3293184
	ldr	x1, [x8, #2848]  // sel setString:
	adr	x2, #4260
	nop
	adrp	x3, #3354624
	add	x3, x3, #3712
	bl	imp_MSHookMessageEx
	adrp	x8, #3289088
	ldr	x1, [x8, #3440]  // sel setItems:
	adr	x2, #4732
	nop
	adrp	x3, #3354624
	add	x3, x3, #3720
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #2748416
	add	x0, x0, #346
	bl	imp_objc_getClass
	mov	x21, x0
	adr	x2, #5564
	nop
	adrp	x3, #3354624
	add	x3, x3, #3728
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #3305472
	ldr	x1, [x8, #984]  // sel didMoveToSuperview
	adr	x2, #5696
	nop
	adrp	x3, #3354624
	add	x3, x3, #3736
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #2748416
	add	x0, x0, #3709
	bl	imp_objc_getClass
	adr	x2, #5824
	nop
	adrp	x3, #3354624
	add	x3, x3, #3744
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #3104768  // str "TTKCommentCopyOperation"
	add	x0, x0, #608
	bl	imp_NSClassFromString
	bl	imp_object_getClass
	adrp	x22, #3289088
	adrp	x23, #3313664
	cbz	x0, Lffb20
	mov	x19, x0
	adrp	x0, #3104768  // str "copyContent:identifier:"
	add	x0, x0, #672
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x19
	bl	imp_class_getInstanceMethod
	mov	x20, x0
	adrp	x0, #3104768  // str "copyContent:tokenText:identifier:"
	add	x0, x0, #704
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x19
	bl	imp_class_getInstanceMethod
	mov	x19, x0
	adrp	x0, #3010560
	add	x0, x0, #2952
	mov	x1, x20
	mov	w2, #4
	bl	sub_102a6c
	adrp	x21, #3354624
	cbz	w0, Lffae4
	adrp	x0, #3010560
	add	x0, x0, #3016
	bl	imp_imp_implementationWithBlock
	mov	x1, x0
	mov	x0, x20
	bl	imp_method_setImplementation
	str	x0, [x21, #3816]
Lffae4:
	adrp	x0, #3010560
	add	x0, x0, #2952
	mov	x1, x19
	mov	w2, #5
	bl	sub_102a6c
	adrp	x20, #3354624
	tbz	w0, #0, Lffb34
	adrp	x0, #3010560
	add	x0, x0, #3080
	bl	imp_imp_implementationWithBlock
	mov	x1, x0
	mov	x0, x19
	bl	imp_method_setImplementation
	str	x0, [x20, #3824]
	b	Lffb38
Lffb20:
	ldr	x0, [x23, #2560]
	ldr	x1, [x22, #2712]
	adrp	x2, #3104768  // str "copy-no-at: TTKCommentCopyOperation not found"
	add	x2, x2, #640
	b	Lffb64
Lffb34:
	ldr	x0, [x20, #3824]
Lffb38:
	ldr	x8, [x23, #2560]
	ldr	x9, [x21, #3816]
	cmp	x9, #0
	cset	w9, ne
	cmp	x0, #0
	cset	w10, ne
	ldr	x1, [x22, #2712]
	stp	x9, x10, [sp]
	adrp	x2, #3104768  // str "copy-no-at: hooks %d/%d"
	add	x2, x2, #800
	mov	x0, x8
Lffb64:
	bl	imp_objc_msgSend
	adrp	x8, #3313664
	ldr	x0, [x8, #2784]
	adrp	x8, #3289088
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x0, #3104768  // str "TTKABTest"
	add	x0, x0, #832
	bl	imp_NSClassFromString
	bl	imp_object_getClass
	adrp	x21, #3289088
	cbz	x0, Lffbb0
	mov	x2, x0
	ldr	x1, [x21, #3936]
	mov	x0, x25
	bl	imp_objc_msgSend
Lffbb0:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	adrp	x8, #3104768  // str "ABTestCodeGen"
	add	x8, x8, #864
	stp	q0, q0, [sp, #208]
	adrp	x9, #3104768  // str "TikTokUserProfileImplGeneratedABTestKeys"
	add	x9, x9, #896
	adrp	x10, #3104768  // str "TikTokProfilePlatformImplGeneratedABTestKeys"
	add	x10, x10, #928
	stp	x8, x9, [x29, #-248]
	stur	x10, [x29, #-232]
	adrp	x8, #3313664
	ldr	x0, [x8, #2592]
	adrp	x8, #3289088
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #248
	str	x1, [sp, #48]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3289088
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #208
	sub	x3, x29, #224
	str	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lffca0
	mov	x22, x0
	ldr	x8, [sp, #224]
	ldr	x23, [x8]
Lffc34:
	mov	x24, #0
	ldr	x20, [x21, #3936]
Lffc3c:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	Lffc54
	mov	x0, x19
	bl	imp_objc_enumerationMutation
Lffc54:
	ldr	x8, [sp, #216]
	ldr	x0, [x8, x24, lsl #3]
	bl	imp_NSClassFromString
	cbz	x0, Lffc74
	mov	x2, x0
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
Lffc74:
	add	x24, x24, #1
	cmp	x24, x22
	b.lo	Lffc3c
	add	x2, sp, #208
	sub	x3, x29, #224
	mov	x0, x19
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, Lffc34
Lffca0:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3313664
	ldr	x0, [x8, #2568]
	adrp	x8, #3289088
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3289088
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3031040  // str "feature.profileBanner"
	add	x2, x2, #960
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, Lffd14
	adrp	x8, #3293184
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w20, Lfff88
Lffd14:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	str	x25, [sp, #24]
	mov	x0, x25
	bl	imp_objc_retain
	add	x2, sp, #144
	add	x3, sp, #424
	str	x0, [sp, #32]
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #56]
	cbz	x0, Lfff7c
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	mov	w21, #1
	mov	x24, #32768
	movk	x24, #33920, lsl #32
Lffd64:
	mov	x19, #0
Lffd68:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	ldr	x9, [sp, #40]
	cmp	x8, x9
	b.eq	Lffd84
	ldr	x0, [sp, #32]
	bl	imp_objc_enumerationMutation
Lffd84:
	ldr	x8, [sp, #152]
	str	x19, [sp, #64]
	ldr	x26, [x8, x19, lsl #3]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	adrp	x8, #3100672  // str "profileEnableBg"
	add	x9, x8, #3552
	nop
	add	x8, x8, #3584
	stp	x9, x8, [sp, #272]
	adrp	x8, #3100672  // str "profileBgEnableConsumptionGroup"
	add	x8, x8, #3616
	str	x8, [sp, #288]
	adrp	x8, #3313664
	ldr	x0, [x8, #2592]
	add	x2, sp, #272
	ldr	x1, [sp, #48]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	add	x2, sp, #80
	add	x3, sp, #296
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfff44
	mov	x28, x0
	ldr	x8, [sp, #96]
	ldr	x23, [x8]
Lffe04:
	mov	x25, #0
	adrp	x8, #3289088
	ldr	x19, [x8, #2712]  // sel log:
Lffe10:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	Lffe28
	mov	x0, x27
	bl	imp_objc_enumerationMutation
Lffe28:
	ldr	x8, [sp, #88]
	ldr	x0, [x8, x25, lsl #3]
	bl	imp_objc_retain
	mov	x22, x0
	cbz	x26, Lffee8
	mov	x0, x22
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x26
	bl	imp_class_getInstanceMethod
	cbz	x0, Lffee8
	mov	x20, x0
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	Lffee8
	stur	xzr, [x29, #-224]
	sub	x1, x29, #224
	mov	x0, x20
	mov	w2, #8
	bl	imp_method_getReturnType
	ldurb	w8, [x29, #-224]
	sub	w8, w8, #66
	cmp	w8, #47
	b.hi	Lfff00
	lsl	x9, x21, x8
	tst	x9, x24
	b.eq	Lffea0
	adrp	x0, #3010560
	add	x0, x0, #3208
	b	Lffebc
Lffea0:
	lsl	x8, x21, x8
	adrp	x0, #3010560
	add	x0, x0, #3144
	mov	x9, #1
	movk	x9, #2, lsl #32
	tst	x8, x9
	b.eq	Lfff00
Lffebc:
	bl	imp_imp_implementationWithBlock
	mov	x1, x0
	mov	x0, x20
	bl	imp_method_setImplementation
	adrp	x8, #3313664
	ldr	x0, [x8, #2560]
	stp	x26, x22, [sp]
	mov	x1, x19
	adrp	x2, #3104768  // str "ab force: %@ %@ \u2192 on"
	add	x2, x2, #992
Lffee4:
	bl	imp_objc_msgSend
Lffee8:
	mov	x0, x22
	bl	imp_objc_release
	add	x25, x25, #1
	cmp	x25, x28
	b.lo	Lffe10
	b	Lfff24
Lfff00:
	adrp	x8, #3313664
	ldr	x0, [x8, #2560]
	sub	x8, x29, #224
	stp	x22, x8, [sp, #8]
	str	x26, [sp]
	mov	x1, x19
	adrp	x2, #3104768  // str "ab force: %@ %@ returns '%s', left alone"
	add	x2, x2, #960
	b	Lffee4
Lfff24:
	add	x2, sp, #80
	add	x3, sp, #296
	mov	x0, x27
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, Lffe04
Lfff44:
	mov	x0, x27
	bl	imp_objc_release
	ldp	x8, x19, [sp, #56]
	add	x19, x19, #1
	cmp	x19, x8
	b.lo	Lffd68
	add	x2, sp, #144
	add	x3, sp, #424
	ldr	x0, [sp, #32]
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #56]
	cbnz	x0, Lffd64
Lfff7c:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x25, [sp, #24]
Lfff88:
	mov	x0, x25
	bl	imp_objc_release
Lfff90:
	ldur	x8, [x29, #-96]
	adrp	x9, #2936832
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lfffc8
	add	sp, sp, #720
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
Lfffc8:
	bl	imp___stack_chk_fail

// @function fffcc   
sub_fffcc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3354624
	ldr	x8, [x8, #3656]
	blr	x8
	mov	x19, x0
	adrp	x0, #3354624
	add	x0, x0, #3616
	mov	x1, x19
	bl	imp_objc_storeWeak
	adrp	x8, #3354624
	strb	wzr, [x8, #3624]
	nop
	ldr	x0, [x8, #3632]
	adrp	x8, #3289088
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
