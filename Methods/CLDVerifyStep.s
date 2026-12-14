// @function 221ce4 CLDVerifyStep -initWithTitle: @24@0:8@16
CLDVerifyStep_initWithTitle__221ce4:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	mov	x20, x0
	adrp	x8, #1748992
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #2129920
	ldr	x8, [x8, #1672]
	stp	x20, x8, [sp, #80]
	adrp	x8, #2101248
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #1748992
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	add	x0, sp, #80
	bl	imp_objc_msgSendSuper2
	mov	x20, x0
	cbz	x0, L2220c4
	adrp	x8, #2125824
	ldr	x0, [x8, #2640]
	adrp	x8, #2101248
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2125824
	ldr	x0, [x8, #2648]
	adrp	x8, #2101248
	ldr	x22, [x8, #3184]  // sel new
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2134016
	ldrsw	x27, [x8, #764]
	ldr	x8, [x20, x27]
	str	x0, [x20, x27]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x27]
	adrp	x8, #2101248
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2129920
	ldr	x0, [x8, #976]
	bl	imp_objc_alloc
	adrp	x8, #2125824
	ldr	x1, [x8, #1544]  // sel initWithActivityIndicatorStyle:
	mov	w2, #100
	bl	imp_objc_msgSend
	adrp	x8, #2134016
	ldrsw	x28, [x8, #768]
	ldr	x8, [x20, x28]
	str	x0, [x20, x28]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2101248
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x20, x28]
	adrp	x8, #2125824
	ldr	x1, [x8, #1552]  // sel setColor:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x20, x28]
	adrp	x8, #2125824
	ldr	x1, [x8, #1560]  // sel setHidesWhenStopped:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2125824
	ldr	x0, [x8, #2656]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2134016
	ldrsw	x19, [x8, #772]
	ldr	x8, [x20, x19]
	str	x0, [x20, x19]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x19]
	adrp	x8, #2101248
	ldr	x1, [x8, #3192]  // sel setText:
	str	x24, [sp, #8]
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x8, #1748992
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2101248
	ldr	x23, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #16.00000000
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x20, x19]
	adrp	x8, #2101248
	ldr	x24, [x8, #3056]  // sel setFont:
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2101248
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [x20, x19]
	adrp	x8, #2101248
	ldr	x25, [x8, #3072]  // sel setTextColor:
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2125824
	ldr	x0, [x8, #2656]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2134016
	ldrsw	x26, [x8, #776]
	ldr	x8, [x20, x26]
	str	x0, [x20, x26]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #1748992
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	fmov	d0, #13.00000000
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x20, x26]
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2101248
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x20, x26]
	mov	x1, x25
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x20, x26]
	adrp	x8, #2101248
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	w2, #2
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	ldr	x8, [x20, x27]
	str	x8, [sp, #96]
	ldr	x8, [x20, x28]
	str	x8, [sp, #104]
	ldr	x8, [x20, x19]
	str	x8, [sp, #112]
	ldr	x8, [x20, x26]
	str	x8, [sp, #120]
	adrp	x8, #2125824
	ldr	x0, [x8, #2592]
	adrp	x8, #2101248
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #96
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2097152
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #128
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L22209c
	mov	x24, x0
	ldr	x8, [sp, #32]
	ldr	x19, [x8]
	adrp	x26, #2097152
L22203c:
	mov	x27, #0
	ldr	x25, [x26, #3032]
L222044:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L22205c
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L22205c:
	ldr	x8, [sp, #24]
	ldr	x2, [x8, x27, lsl #3]
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	add	x27, x27, #1
	cmp	x27, x24
	b.lo	L222044
	add	x2, sp, #16
	add	x3, sp, #128
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L22203c
L22209c:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2101248
	ldr	x1, [x8, #3176]  // sel setState:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x24, [sp, #8]
L2220c4:
	mov	x0, x24
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1744896
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L222108
	mov	x0, x20
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	ret
L222108:
	bl	imp___stack_chk_fail

// @function 22210c CLDVerifyStep -setState: v24@0:8q16
CLDVerifyStep_setState__22210c:
	sub	sp, sp, #240
	stp	d9, d8, [sp, #144]
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x22, x2
	mov	x20, x0
	adrp	x8, #2129920
	ldrsw	x8, [x8, #780]
	str	x2, [x0, x8]
	adrp	x8, #2121728
	ldr	x0, [x8, #2640]
	adrp	x8, #2097152
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2121728
	ldr	x0, [x8, #2840]
	adrp	x8, #2101248
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #20.00000000
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1863680  // str "circle"
	add	x8, x8, #864
	adrp	x9, #1867776  // str "xmark.circle.fill"
	add	x9, x9, #1344
	cmp	x22, #3
	csel	x8, x9, x8, eq
	adrp	x9, #1843200  // str "checkmark.circle.fill"
	add	x9, x9, #0
	cmp	x22, #2
	csel	x2, x9, x8, eq
	adrp	x8, #2121728
	ldr	x0, [x8, #2664]
	adrp	x8, #2101248
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2129920
	ldrsw	x25, [x8, #764]
	ldr	x0, [x20, x25]
	adrp	x8, #2097152
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	fmov	d8, #0.50000000
	cmp	x22, #2
	b.ne	L22221c
	adrp	x8, #2097152
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L22223c
L22221c:
	cmp	x22, #3
	b.ne	L22225c
	adrp	x8, #2121728
	ldr	x0, [x8, #2696]
	adrp	x8, #2101248
	ldr	x1, [x8, #2760]  // sel systemRedColor
	bl	imp_objc_msgSend
	mov	x29, x29
L22223c:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x20, x25]
	adrp	x8, #2097152
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x23
	bl	imp_objc_msgSend
	b	L2222b0
L22225c:
	adrp	x8, #2097152
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2097152
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	fmov	d0, #0.50000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x20, x25]
	adrp	x8, #2097152
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L2222b0:
	mov	x0, x23
	bl	imp_objc_release
	cmp	x22, #1
	cset	w2, eq
	ldr	x0, [x20, x25]
	adrp	x8, #2097152
	ldr	x1, [x8, #3160]  // sel setHidden:
	adrp	x8, #2113536
	add	x8, x8, #1880
	adrp	x9, #2113536
	add	x9, x9, #1872
	csel	x23, x8, x9, eq
	bl	imp_objc_msgSend
	adrp	x8, #2129920
	ldrsw	x8, [x8, #768]
	ldr	x0, [x20, x8]
	ldr	x1, [x23]
	bl	imp_objc_msgSend
	cmp	x22, #0
	fmov	d0, #1.00000000
	fcsel	d0, d8, d0, eq
	adrp	x8, #2129920
	ldrsw	x8, [x8, #772]
	ldr	x0, [x20, x8]
	adrp	x8, #2101248
	ldr	x1, [x8, #32]  // sel setAlpha:
	bl	imp_objc_msgSend
	cmp	x22, #2
	b.ne	L2223c8
	nop
	ldr	d0, #254768
	add	x8, sp, #96
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x20, x25]
	ldp	q0, q1, [sp, #96]
	stp	q0, q1, [sp, #48]
	ldr	q0, [sp, #128]
	str	q0, [sp, #80]
	adrp	x8, #2097152
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #48
	bl	imp_objc_msgSend
	adrp	x8, #2121728
	ldr	x0, [x8, #2744]
	adrp	x8, #1744896
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #254668
	adr	x8, #128
	nop
	adrp	x9, #1744896
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	adrp	x8, #2097152
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	nop
	ldr	d0, #254656
	nop
	ldr	d2, #254632
	nop
	ldr	d3, #254576
	fmov	d1, xzr
	add	x3, sp, #8
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
L2223c8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	d9, d8, [sp, #144]
	add	sp, sp, #240
	ret

// @function 222448 CLDVerifyStep -sizeThatFits: {CGSize=dd}32@0:8{CGSize=dd}16
CLDVerifyStep_sizeThatFits__222448:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	mov	x20, x0
	adrp	x8, #2129920
	ldrsw	x21, [x8, #776]
	ldr	x0, [x0, x21]
	adrp	x8, #2097152
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2097152
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L2224d0
	mov	x8, #-4592545720011063296
	fmov	d0, x8
	fadd	d0, d8, d0
	ldr	x0, [x20, x21]
	adrp	x8, #2101248
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #4633641066610819072
	fmov	d1, x8
	bl	imp_objc_msgSend
	fmov	d0, #22.00000000
	fadd	d0, d1, d0
	fmov	d1, #12.00000000
	fadd	d9, d0, d1
	b	L2224d8
L2224d0:
	mov	x8, #4629981891913580544
	fmov	d9, x8
L2224d8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x8, #4631389266797133824
	fmov	d0, x8
	fmaxnm	d1, d9, d0
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret

// @function 222504 CLDVerifyStep -layoutSubviews v16@0:8
CLDVerifyStep_layoutSubviews_222504:
	sub	sp, sp, #80
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #2125824
	ldr	x8, [x8, #1672]
	stp	x0, x8, [sp]
	adrp	x8, #2101248
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2097152
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	adrp	x8, #2129920
	ldrsw	x21, [x8, #764]
	ldr	x0, [x19, x21]
	adrp	x8, #2097152
	ldr	x20, [x8, #3120]  // sel setFrame:
	fmov	d8, xzr
	fmov	d1, #6.00000000
	fmov	d2, #24.00000000
	fmov	d0, xzr
	mov	x1, x20
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	adrp	x8, #2105344
	ldr	x1, [x8, #56]  // sel center
	bl	imp_objc_msgSend
	adrp	x8, #2129920
	ldrsw	x8, [x8, #768]
	ldr	x0, [x19, x8]
	adrp	x8, #2101248
	ldr	x1, [x8, #200]  // sel setCenter:
	bl	imp_objc_msgSend
	mov	x8, #-4593108669964484608
	fmov	d0, x8
	fadd	d9, d9, d0
	adrp	x8, #2129920
	ldrsw	x8, [x8, #772]
	ldr	x0, [x19, x8]
	mov	x8, #4630263366890291200
	fmov	d0, x8
	fmov	d1, #4.00000000
	fmov	d3, #22.00000000
	mov	x1, x20
	mov	v2.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #2129920
	ldrsw	x22, [x8, #776]
	ldr	x0, [x19, x22]
	adrp	x8, #2097152
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2097152
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L222630
	ldr	x0, [x19, x22]
	adrp	x8, #2101248
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #4633641066610819072
	fmov	d1, x8
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
L222630:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, x22]
	mov	x8, #4630263366890291200
	fmov	d0, x8
	fmov	d1, #26.00000000
	mov	x1, x20
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #80
	ret

// @function 222710 CLDVerifyStep -.cxx_destruct v16@0:8
CLDVerifyStep__cxx_destruct_222710:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2129920
	ldrsw	x8, [x8, #768]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2129920
	ldrsw	x8, [x8, #764]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2129920
	ldrsw	x8, [x8, #776]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2129920
	ldrsw	x8, [x8, #772]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
