// @function 52c6c   
sub_52c6c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #4005888
	ldr	x1, [x8, #1136]  // sel paint
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #4001792
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 53d10   
sub_53d10:
	ldr	x0, [x0, #32]
	adrp	x8, #3997696
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	b	imp_objc_msgSend

// @function 54170   
sub_54170:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x19, [x0, #32]
	adrp	x8, #3993600
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x0, #0
	cset	w2, ne
	adrp	x8, #3997696
	ldr	x1, [x8, #1552]  // sel readSettings:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 556bc   
sub_556bc:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	v8.16b, v0.16b
	mov	x19, x1
	mov	x20, x0
	stp	xzr, xzr, [sp, #48]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp, #32]
	stp	xzr, xzr, [sp, #16]
	stp	x8, xzr, [sp]
	adrp	x8, #3989504
	ldr	x21, [x8, #1808]  // sel getRed:green:blue:alpha:
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	add	x2, sp, #56
	add	x3, sp, #48
	add	x4, sp, #40
	add	x5, sp, #32
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	add	x2, sp, #24
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x5, sp
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	fmov	d0, #1.00000000
	fmin	d0, d8, d0
	fmov	d1, xzr
	fmaxnm	d3, d0, d1
	adrp	x8, #4009984
	ldr	x0, [x8, #2696]
	ldr	d0, [sp, #56]
	ldp	d2, d1, [sp, #16]
	fsub	d1, d1, d0
	fmul	d1, d3, d1
	fadd	d0, d0, d1
	ldr	d1, [sp, #48]
	fsub	d2, d2, d1
	fmul	d2, d3, d2
	fadd	d1, d1, d2
	ldr	d2, [sp, #40]
	ldp	d5, d4, [sp]
	fsub	d4, d4, d2
	fmul	d4, d3, d4
	fadd	d2, d2, d4
	ldr	d4, [sp, #32]
	fsub	d5, d5, d4
	fmul	d3, d3, d5
	fadd	d3, d4, d3
	adrp	x8, #3989504
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	d9, d8, [sp, #64]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue

// @function 57b68   
sub_57b68:
	ldr	x0, [x0, #32]
	adrp	x8, #3985408
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	b	imp_objc_msgSend

// @function 58c6c   
sub_58c6c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3997696
	ldr	x0, [x8, #2640]
	adrp	x8, #3973120
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3981312
	ldr	x1, [x8, #2376]  // sel usesBlur
	bl	imp_objc_msgSend
	tbz	w0, #0, L58ccc
	adrp	x8, #3997696
	ldr	x0, [x8, #2696]
	adrp	x8, #3977216
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2129920
	ldr	d1, [x8, #3048]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	b	L58cdc
L58ccc:
	adrp	x8, #3973120
	ldr	x1, [x8, #2960]  // sel surface2
	mov	x0, x19
	bl	imp_objc_msgSend
L58cdc:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 58dbc   
sub_58dbc:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldrb	w8, [x0, #40]
	cbz	w8, L58df4
	adrp	x8, #2134016
	ldr	d0, [x8, #560]
	add	x20, sp, #48
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	b	L58e10
L58df4:
	add	x20, sp, #48
	adrp	x8, #3620864
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #48]
	ldr	q0, [x8, #32]
	str	q0, [sp, #80]
L58e10:
	ldr	x0, [x19, #32]
	ldp	q0, q1, [x20]
	ldr	q2, [x20, #32]
	stp	q1, q2, [sp, #16]
	str	q0, [sp]
	adrp	x8, #3973120
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldrb	w8, [x19, #40]
	cmp	w8, #0
	adrp	x8, #2134016
	ldr	d0, [x8, #568]
	fmov	d1, #1.00000000
	fcsel	d0, d1, d0, eq
	ldr	x8, [x19, #32]
	adrp	x9, #4001792
	ldrsw	x9, [x9, #2360]
	ldr	x0, [x8, x9]
	adrp	x8, #3977216
	ldr	x1, [x8, #32]  // sel setAlpha:
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 59d20   
sub_59d20:
	sub	sp, sp, #208
	stp	d9, d8, [sp, #96]
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x19, x0
	ldrb	w8, [x0, #48]
	adrp	x26, #3969024
	cbz	w8, L59d70
	ldr	x0, [x19, #40]
	ldr	x1, [x26, #3096]
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	w23, #0
	mov	w22, #1
	b	L59d9c
L59d70:
	adrp	x8, #3993600
	ldr	x0, [x8, #2696]
	adrp	x8, #3973120
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2129920
	ldr	d1, [x8, #584]
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	w22, #0
	mov	w23, #1
L59d9c:
	mov	x0, x20
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	ldr	x8, [x19, #32]
	adrp	x9, #3997696
	ldrsw	x21, [x9, #2376]
	ldr	x0, [x8, x21]
	adrp	x8, #3969024
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	bl	imp_objc_msgSend
	cbz	w23, L59dd0
	mov	x0, x20
	bl	imp_objc_release
L59dd0:
	cbz	w22, L59ddc
	mov	x0, x20
	bl	imp_objc_release
L59ddc:
	ldrb	w8, [x19, #48]
	cbz	w8, L59e00
	ldr	x0, [x19, #40]
	ldr	x1, [x26, #3096]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	w28, #0
	mov	w27, #1
	b	L59e20
L59e00:
	adrp	x8, #3993600
	ldr	x0, [x8, #2696]
	adrp	x8, #3973120
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	w27, #0
	mov	w28, #1
L59e20:
	mov	x0, x23
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	adrp	x8, #3969024
	ldr	x20, [x8, #3136]  // sel CGColor
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x24, x0
	ldr	x8, [x19, #32]
	ldr	x0, [x8, x21]
	adrp	x8, #3969024
	ldr	x21, [x8, #2984]  // sel layer
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3969024
	ldr	x22, [x8, #3144]  // sel setBorderColor:
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	cbz	w28, L59e8c
	mov	x0, x23
	bl	imp_objc_release
L59e8c:
	cbz	w27, L59e98
	mov	x0, x23
	bl	imp_objc_release
L59e98:
	ldr	b0, [x19, #48]
	ucvtf	d0, d0
	ldr	x8, [x19, #32]
	adrp	x9, #3997696
	ldrsw	x9, [x9, #2380]
	ldr	x0, [x8, x9]
	adrp	x8, #3973120
	ldr	x23, [x8, #32]  // sel setAlpha:
	mov	x1, x23
	bl	imp_objc_msgSend
	ldrb	w8, [x19, #48]
	cmp	w8, #0
	adrp	x8, #2125824
	ldr	d0, [x8, #3016]
	fmov	d1, #1.00000000
	fcsel	d0, d0, d1, eq
	ldr	x8, [x19, #32]
	adrp	x9, #3997696
	ldrsw	x9, [x9, #2372]
	ldr	x0, [x8, x9]
	mov	x1, x23
	bl	imp_objc_msgSend
	ldrb	w8, [x19, #48]
	cmp	w8, #0
	fmov	d0, #3.00000000
	fmov	d1, xzr
	fcsel	d8, d1, d0, eq
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3969024
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	ldr	x1, [x26, #3096]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldrb	w8, [x19, #48]
	cbz	w8, L59fb4
	adrp	x8, #2129920
	ldr	d0, [x8, #72]
	add	x20, sp, #48
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	b	L59fd0
L59fb4:
	add	x20, sp, #48
	adrp	x8, #3616768
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #48]
	ldr	q0, [x8, #32]
	str	q0, [sp, #80]
L59fd0:
	ldr	x0, [x19, #32]
	ldp	q0, q1, [x20]
	ldr	q2, [x20, #32]
	stp	q1, q2, [sp, #16]
	str	q0, [sp]
	adrp	x8, #3969024
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #208
	ret

// @function 5a4e4   
sub_5a4e4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L5a520
	ldr	x0, [x20, #32]
	ldr	w8, [x20, #48]
	add	w3, w8, #1
	adrp	x8, #3973120
	ldr	x1, [x8, #1848]  // sel presentFrom:attempt:
	mov	x2, x19
	bl	imp_objc_msgSend
L5a520:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 5c30c   
sub_5c30c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x0, [x0, #32]
	adrp	x8, #3956736
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3960832
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 5c598   
sub_5c598:
	ldr	x8, [x0, #32]
	adrp	x9, #3985408
	ldrsw	x9, [x9, #2408]
	ldr	x0, [x8, x9]
	adrp	x8, #3960832
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	b	imp_objc_msgSend

// @function 5c5b8   
sub_5c5b8:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3960832
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #3604480
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #3956736
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 5cae4   
sub_5cae4:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x8, [x0, #32]
	adrp	x9, #3985408
	ldrsw	x9, [x9, #2412]
	ldr	x0, [x8, x9]
	adrp	x8, #3604480
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #3956736
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 5cb34   
sub_5cb34:
	ldr	x8, [x0, #32]
	adrp	x9, #3985408
	ldrsw	x9, [x9, #2412]
	ldr	x0, [x8, x9]
	adrp	x8, #3960832
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	b	imp_objc_msgSend

// @function 5cc90   
sub_5cc90:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldrb	w8, [x0, #48]
	cbz	w8, L5ccc0
	ldr	x8, [x19, #32]!
	adrp	x9, #3985408
	ldrsw	x9, [x9, #2412]
	ldr	x0, [x8, x9]
	b	L5cd0c
L5ccc0:
	adrp	x8, #2117632
	ldr	d0, [x8, #600]
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x8, [x19, #32]!
	adrp	x9, #3985408
	ldrsw	x20, [x9, #2412]
	ldr	x0, [x8, x20]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #3956736
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldr	x8, [x19]
	ldr	x0, [x8, x20]
L5cd0c:
	adrp	x8, #3960832
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x8, [x19]
	adrp	x9, #3985408
	ldrsw	x9, [x9, #2408]
	ldr	x0, [x8, x9]
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 5cd4c   
sub_5cd4c:
	ldp	x8, x2, [x0, #32]
	adrp	x9, #3964928
	ldr	x1, [x9, #2056]  // sel dismissWhenFree:attempt:
	mov	x0, x8
	mov	w3, #0
	b	imp_objc_msgSend

// @function 5cefc   
sub_5cefc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x2, [x19, #32]
	ldr	w8, [x19, #48]
	add	w3, w8, #1
	adrp	x8, #3964928
	ldr	x1, [x8, #2056]  // sel dismissWhenFree:attempt:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 5d1e0   
sub_5d1e0:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #3981312
	ldrsw	x9, [x9, #2412]
	ldr	x0, [x8, x9]
	adrp	x8, #3600384
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #3952640
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #3981312
	ldrsw	x9, [x9, #2408]
	ldr	x0, [x8, x9]
	adrp	x8, #3956736
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 5d6ec   
sub_5d6ec:
	sub	sp, sp, #256
	stp	x28, x27, [sp, #160]
	stp	x26, x25, [sp, #176]
	stp	x24, x23, [sp, #192]
	stp	x22, x21, [sp, #208]
	stp	x20, x19, [sp, #224]
	stp	x29, x30, [sp, #240]
	add	x29, sp, #240
	mov	x21, x2
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3977216
	ldr	x0, [x8, #2640]
	adrp	x8, #3952640
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	sub	x0, x29, #88
	mov	x1, x19
	bl	imp_objc_initWeak
	sub	x0, x29, #96
	mov	x1, x21
	bl	imp_objc_initWeak
	add	x27, sp, #112
	stp	xzr, x27, [sp, #112]
	adrp	x8, #2109440
	ldr	d0, [x8, #2280]
	str	d0, [sp, #128]
	ldr	x8, [x20, #64]
	str	x8, [sp, #136]
	adrp	x8, #3977216
	ldr	x0, [x8, #2840]
	adrp	x8, #3956736
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #20.00000000
	mov	w2, #6
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #3600384
	ldr	x8, [x8, #760]
	ldp	x24, x0, [x20, #32]
	str	x8, [sp]
	adrp	x8, #2109440
	ldr	d0, [x8, #1776]
	adr	x8, #396
	nop
	str	d0, [sp, #8]
	adrp	x9, #3665920
	add	x9, x9, #1392
	stp	x8, x9, [sp, #16]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	ldr	x0, [x20, #48]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #48]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #56]
	ldr	x8, [x20, #64]
	str	x8, [sp, #104]
	mov	x26, sp
	add	x25, x26, #88
	sub	x1, x29, #88
	mov	x0, x25
	bl	imp_objc_copyWeak
	add	x26, x26, #96
	sub	x1, x29, #96
	mov	x0, x26
	bl	imp_objc_copyWeak
	str	x27, [sp, #80]
	ldr	x0, [x20, #56]
	bl	imp_objc_retain
	str	x0, [sp, #64]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #72]
	adrp	x8, #3960832
	ldr	x1, [x8, #2120]  // sel enumerateObjectsUsingBlock:
	mov	x2, sp
	mov	x0, x24
	bl	imp_objc_msgSend
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_destroyWeak
	mov	x0, x25
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	add	x0, sp, #112
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #96
	bl	imp_objc_destroyWeak
	sub	x0, x29, #88
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #240]
	ldp	x20, x19, [sp, #224]
	ldp	x22, x21, [sp, #208]
	ldp	x24, x23, [sp, #192]
	ldp	x26, x25, [sp, #176]
	ldp	x28, x27, [sp, #160]
	add	sp, sp, #256
	ret
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_destroyWeak
	mov	x0, x25
	bl	imp_objc_destroyWeak
	b	L5d920
	mov	x19, x0
L5d920:
	add	x0, sp, #112
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #96
	bl	imp_objc_destroyWeak
	sub	x0, x29, #88
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 5d948   
sub_5d948:
	sub	sp, sp, #192
	stp	d9, d8, [sp, #80]
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x21, x2
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	str	x0, [sp, #8]
	ldr	x0, [x20, #32]
	adrp	x8, #3952640
	ldr	x22, [x8, #3520]  // sel count
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x28, #3977216
	adrp	x27, #3977216
	adrp	x19, #3952640
	adrp	x26, #3952640
	cmp	x0, x21
	b.ls	L5daf4
	ldr	x0, [x20, #32]
	adrp	x8, #3952640
	ldr	x23, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x28, #2664]
	adrp	x8, #3952640
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3952640
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w25, L5daf4
	ldr	x0, [x27, #2648]
	bl	imp_objc_alloc
	mov	x22, x0
	ldr	x0, [x20, #32]
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [x19, #3088]
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	ldr	x1, [x26, #3016]
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3952640
	ldr	x24, [x8, #3400]  // sel widthAnchor
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3952640
	ldr	x23, [x8, #3376]  // sel constraintEqualToConstant:
	fmov	d8, #30.00000000
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3956736
	ldr	x25, [x8, #1184]  // sel setActive:
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3952640
	ldr	x27, [x8, #3368]  // sel heightAnchor
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L5dd08
L5daf4:
	ldr	x0, [x20, #40]
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, x21
	b.ls	L5dd38
	adrp	x8, #3977216
	ldr	x0, [x8, #2744]
	adrp	x8, #3952640
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #3952640
	ldr	x23, [x8, #2984]  // sel layer
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3952640
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #3719168  // str "cld.swatch"
	add	x2, x2, #2368
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x20, #40]
	adrp	x8, #3952640
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3952640
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3952640
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #12.00000000
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3952640
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	fmov	d8, #1.00000000
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3977216
	ldr	x0, [x8, #2696]
	adrp	x8, #3956736
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2109440
	ldr	d1, [x8, #1792]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	adrp	x8, #3952640
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3952640
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3952640
	ldr	x24, [x8, #3400]  // sel widthAnchor
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3952640
	ldr	x23, [x8, #3376]  // sel constraintEqualToConstant:
	fmov	d8, #24.00000000
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3956736
	ldr	x25, [x8, #1184]  // sel setActive:
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3952640
	ldr	x27, [x8, #3368]  // sel heightAnchor
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
L5dd08:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x28
	mov	x28, x0
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x28, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	b	L5dd5c
L5dd38:
	mov	x22, #0
	adrp	x8, #3952640
	ldr	x24, [x8, #3400]  // sel widthAnchor
	nop
	ldr	x23, [x8, #3376]
	adrp	x8, #3956736
	ldr	x25, [x8, #1184]  // sel setActive:
	adrp	x8, #3952640
	ldr	x27, [x8, #3368]  // sel heightAnchor
L5dd5c:
	adrp	x8, #3977216
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x26, x0
	ldr	x0, [x28, #2664]
	ldr	x3, [x20, #48]
	adrp	x8, #3956736
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	adrp	x2, #3698688  // str "checkmark.circle.fill"
	add	x2, x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3952640
	ldr	x1, [x8, #3088]  // sel initWithImage:
	mov	x0, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [x20, #56]
	adrp	x8, #3956736
	ldr	x1, [x8, #88]  // sel controlOn
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3952640
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #3952640
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	x0, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	fmov	d8, #24.00000000
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3977216
	ldr	x0, [x8, #3624]
	bl	imp_objc_alloc
	adrp	x8, #3960832
	ldr	x1, [x8, #2104]  // sel initWithTitle:lead:trailing:
	ldr	x19, [sp, #8]
	mov	x2, x19
	mov	x3, x22
	mov	x4, x26
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #3952640
	ldr	x1, [x8, #4000]  // sel setTag:
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x8, [x20, #104]
	cmp	x8, x21
	cset	w1, eq
	mov	x0, x23
	mov	w2, #0
	bl	sub_5dff8
	adrp	x8, #3600384
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	adrp	x8, #2109440
	ldr	d0, [x8, #1600]
	adr	x8, #1188
	nop
	adrp	x9, #3665920
	add	x9, x9, #1344
	str	d0, [sp, #24]
	stp	x8, x9, [sp, #32]
	add	x24, sp, #16
	add	x21, x24, #48
	add	x1, x20, #88
	mov	x0, x21
	bl	imp_objc_copyWeak
	add	x24, x24, #56
	add	x1, x20, #96
	mov	x0, x24
	bl	imp_objc_copyWeak
	ldr	x8, [x20, #80]
	str	x8, [sp, #56]
	ldr	x0, [x20, #64]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	add	x2, sp, #16
	mov	x0, x23
	mov	w1, #64
	bl	sub_5e28c
	ldr	x0, [x20, #72]
	adrp	x8, #3960832
	ldr	x1, [x8, #2112]  // sel addArrangedSubview:
	mov	x2, x23
	bl	imp_objc_msgSend
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #192
	ret
	b	L5dfd8
L5dfd8:
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 5dff8   
sub_5dff8:
	sub	sp, sp, #208
	stp	d9, d8, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x22, x2
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3973120
	ldr	x0, [x8, #2640]
	adrp	x8, #3948544
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x25, #3596288
	ldr	x25, [x25, #768]
	str	x25, [sp, #56]
	adrp	x8, #2105344
	ldr	d8, [x8, #1600]
	str	d8, [sp, #64]
	adr	x8, #21320
	nop
	adrp	x26, #3661824
	add	x26, x26, #1152
	stp	x8, x26, [sp, #72]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	str	x0, [sp, #88]
	strb	w21, [sp, #104]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #96]
	adrp	x8, #3596288
	ldr	x8, [x8, #352]
	ldr	x8, [x8]
	adrp	x9, #3596288
	ldr	x9, [x9, #368]
	ldr	x9, [x9]
	cmp	w21, #0
	csel	x9, x9, xzr, ne
	orr	x2, x9, x8
	adrp	x8, #3956736
	ldr	x1, [x8, #1824]  // sel setAccessibilityTraits:
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w22, #0, L5e1a0
	adrp	x23, #3973120
	ldr	x0, [x23, #2744]
	adrp	x8, #3948544
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2105344
	ldr	d0, [x8, #1656]
	nop
	ldr	d2, [x8, #1624]
	nop
	ldr	d3, [x8, #1576]
	add	x22, sp, #56
	fmov	d1, xzr
	add	x3, sp, #56
	mov	w2, #6
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x23, [x23, #2744]
	adrp	x8, #3956736
	ldr	x1, [x8, #2312]  // sel label
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x25, [sp]
	str	d8, [sp, #8]
	adr	x8, #21580
	nop
	stp	x8, x26, [sp, #16]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #32]
	strb	w21, [sp, #48]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #3956736
	ldr	x1, [x8, #1336]  // sel transitionWithView:duration:options:animations:completion:
	adrp	x8, #2105344
	ldr	d0, [x8, #1792]
	mov	x4, sp
	mov	x0, x23
	mov	x2, x24
	mov	w3, #5242880
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	b	L5e240
L5e1a0:
	add	x0, sp, #56
	bl	sub_633a8
	cbz	w21, L5e1cc
	adrp	x8, #3952640
	ldr	x1, [x8, #88]  // sel controlOn
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	w25, #0
	mov	w24, #1
	b	L5e1e8
L5e1cc:
	adrp	x8, #3948544
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	w24, #0
	mov	w25, #1
L5e1e8:
	mov	x0, x21
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3956736
	ldr	x1, [x8, #2312]  // sel label
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3948544
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	cbz	w25, L5e234
	mov	x0, x21
	bl	imp_objc_release
L5e234:
	add	x22, sp, #56
	cbz	w24, L5e244
	mov	x0, x21
L5e240:
	bl	imp_objc_release
L5e244:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	d9, d8, [sp, #112]
	add	sp, sp, #208
	ret

// @function 5e28c   
sub_5e28c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x2
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3973120
	ldr	x22, [x8, #3656]
	adrp	x8, #3948544
	ldr	x23, [x8, #3184]  // sel new
	mov	x0, x21
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3956736
	ldr	x1, [x8, #2384]  // sel setBlock:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x1, #4009984
	add	x1, x1, #3824
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbnz	x0, L5e34c
	adrp	x8, #3973120
	ldr	x0, [x8, #2784]
	adrp	x8, #3948544
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x1, #4009984
	add	x1, x1, #3824
	mov	x0, x19
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L5e34c:
	adrp	x8, #3948544
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #3956736
	ldr	x3, [x8, #2392]  // sel fire:
	adrp	x8, #3952640
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x19
	mov	x2, x21
	mov	x4, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 5e3a8   
sub_5e3a8:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x23, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	add	x22, x23, #48
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	add	x0, x23, #56
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	cbz	x20, L5e5c4
	adrp	x8, #3977216
	ldrsw	x8, [x8, #2404]
	ldrb	w8, [x20, x8]
	cbnz	w8, L5e5c4
	adrp	x8, #3952640
	ldr	x1, [x8, #256]  // sel tag
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x24, x0
	ldr	x8, [x23, #40]
	ldr	x8, [x8, #8]
	ldr	x28, [x8, #24]
	cmp	x0, x28
	b.ne	L5e45c
	ldr	x0, [x23, #32]
	cbz	x0, L5e444
	ldr	x8, [x0, #16]
	mov	x1, x24
	blr	x8
L5e444:
	adrp	x8, #3956736
	ldr	x1, [x8, #2064]  // sel closeThen:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	b	L5e5c4
L5e45c:
	tbnz	x28, #63, L5e4f8
	adrp	x8, #3956736
	ldr	x25, [x8, #2024]  // sel arrangedSubviews
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3948544
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	cmp	x28, x27
	b.ge	L5e4f8
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x8, [x23, #40]
	ldr	x8, [x8, #8]
	ldr	x2, [x8, #24]
	adrp	x8, #3948544
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	w1, #0
	mov	w2, #1
	bl	sub_5dff8
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L5e4f8:
	mov	x0, x19
	mov	w1, #1
	mov	w2, #1
	bl	sub_5dff8
	ldr	x8, [x23, #40]
	ldr	x8, [x8, #8]
	str	x24, [x8, #24]
	adrp	x8, #3973120
	ldr	x0, [x8, #2720]
	adrp	x8, #3948544
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #3948544
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x23, #32]
	cbz	x0, L5e554
	ldr	x8, [x0, #16]
	mov	x1, x24
	blr	x8
L5e554:
	mov	x0, #0
	mov	w1, #53248
	movk	w1, #4882, lsl #16
	bl	imp_dispatch_time
	mov	x23, x0
	adrp	x8, #3596288
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2105344
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #124
	nop
	adrp	x9, #3596288
	add	x9, x9, #2176
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x24, x8, #32
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_copyWeak
	adrp	x1, #3596288
	ldr	x1, [x1, #808]
	add	x2, sp, #8
	mov	x0, x23
	bl	imp_dispatch_after
	mov	x0, x24
	bl	imp_objc_destroyWeak
L5e5c4:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	ret

// @function 5e5fc   
sub_5e5fc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3956736
	ldr	x1, [x8, #2064]  // sel closeThen:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 5e634   
sub_5e634:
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
	mov	w2, #8
	bl	imp__Block_object_assign
	add	x1, x19, #48
	add	x0, x20, #48
	bl	imp_objc_copyWeak
	add	x1, x19, #56
	add	x0, x20, #56
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 5e688   
sub_5e688:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x20, x0, #48
	add	x0, x0, #56
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #40]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 5e6c8   
sub_5e6c8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	add	x0, x20, #56
	ldr	x1, [x19, #56]
	mov	w2, #7
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function 5e8a4   
sub_5e8a4:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #688
	mov	x19, x2
	mov	x27, x0
	adrp	x8, #3596288
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3973120
	ldr	x0, [x8, #2640]
	adrp	x8, #3948544
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	add	x0, sp, #480
	mov	x1, x26
	bl	imp_objc_initWeak
	adrp	x8, #3596288
	ldr	x8, [x8, #768]
	str	x8, [sp, #432]
	adrp	x8, #2105344
	ldr	d0, [x8, #1808]
	str	d0, [sp, #440]
	adr	x8, #2508
	nop
	adrp	x9, #3661824
	add	x9, x9, #1472
	stp	x8, x9, [sp, #448]
	ldp	w8, w9, [x27, #56]
	str	w8, [sp, #464]
	str	w9, [sp, #468]
	ldr	w10, [x27, #64]
	str	w10, [sp, #472]
	add	x11, sp, #400
	stp	xzr, x11, [sp, #400]
	adrp	x11, #2105344
	ldr	d0, [x11, #2280]
	str	d0, [sp, #416]
	ldr	s3, [x27, #68]
	fmov	s4, w8
	fmov	s2, w9
	fmov	s1, w10
	fcmp	s4, #0.0
	str	x19, [sp, #24]
	b.le	L5e9a8
	fsub	s3, s3, s2
	fdiv	s3, s3, s4
	frinta	s3, s3
	fmul	s3, s3, s4
	fadd	s3, s3, s2
L5e9a8:
	fcmp	s3, s2
	fcsel	s2, s3, s2, gt
	fcmp	s2, s1
	fcsel	s1, s1, s2, gt
	str	s1, [sp, #424]
	add	x8, sp, #368
	stp	xzr, x8, [sp, #368]
	str	d0, [sp, #384]
	str	s1, [sp, #392]
	adrp	x24, #3973120
	ldr	x0, [x24, #2656]
	adrp	x8, #3948544
	ldr	x1, [x8, #3184]  // sel new
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	str	x0, [sp, #72]
	ldr	x0, [x27, #32]
	cbz	x0, L5ea18
	ldr	x8, [sp, #408]
	ldr	s0, [x8, #24]
	ldr	x8, [x0, #16]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w22, #0
	mov	w21, #1
	b	L5ea58
L5ea18:
	adrp	x8, #3973120
	ldr	x0, [x8, #2632]
	ldr	x8, [sp, #408]
	ldr	s0, [x8, #24]
	fcvt	d0, s0
	adrp	x8, #3952640
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp]
	adrp	x2, #3715072  // str "%g"
	add	x2, x2, #2400
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w21, #0
	mov	w22, #1
L5ea58:
	adrp	x8, #3948544
	ldr	x20, [x8, #3192]  // sel setText:
	ldr	x0, [sp, #72]
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w22, L5ea7c
	mov	x0, x19
	bl	imp_objc_release
L5ea7c:
	cbz	w21, L5ea88
	mov	x0, x19
	bl	imp_objc_release
L5ea88:
	adrp	x8, #3596288
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	adrp	x8, #3948544
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	mov	x8, #4630826316843712512
	fmov	d0, x8
	ldr	x0, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3948544
	ldr	x28, [x8, #3056]  // sel setFont:
	ldr	x0, [sp, #72]
	mov	x1, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3952640
	ldr	x25, [x8, #88]  // sel controlOn
	ldr	x0, [sp, #88]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3948544
	ldr	x19, [x8, #3072]  // sel setTextColor:
	ldr	x0, [sp, #72]
	mov	x1, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3948544
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	ldr	x0, [sp, #72]
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3973120
	ldr	x0, [x8, #3592]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x21, x0
	ldr	s0, [x27, #60]
	adrp	x8, #3956736
	ldr	x1, [x8, #2144]  // sel setMinimumValue:
	bl	imp_objc_msgSend
	ldr	s0, [x27, #64]
	adrp	x8, #3956736
	ldr	x1, [x8, #2152]  // sel setMaximumValue:
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x8, [sp, #408]
	ldr	s0, [x8, #24]
	adrp	x8, #3956736
	ldr	x1, [x8, #2160]  // sel setValue:
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x0, [sp, #88]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3956736
	ldr	x1, [x8, #2168]  // sel setMinimumTrackTintColor:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3973120
	ldr	x0, [x8, #2696]
	adrp	x8, #3952640
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2105344
	ldr	d1, [x8, #2976]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3956736
	ldr	x1, [x8, #2176]  // sel setMaximumTrackTintColor:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x2, [x27, #40]
	adrp	x8, #3948544
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x0, x21
	bl	imp_objc_msgSend
	str	x21, [sp, #64]
	ldr	x0, [x24, #2656]
	ldr	x21, [sp, #56]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x25, x0
	ldr	x0, [x24, #2656]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x24, x0
	ldr	x0, [x27, #32]
	cbz	x0, L5ec60
	ldr	s0, [x27, #60]
	ldr	x8, [x0, #16]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w22, #0
	mov	w21, #1
	b	L5ec9c
L5ec60:
	adrp	x8, #3973120
	ldr	x0, [x8, #2632]
	ldr	s0, [x27, #60]
	fcvt	d0, s0
	adrp	x8, #3952640
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp]
	adrp	x2, #3715072  // str "%g"
	add	x2, x2, #2400
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w21, #0
	mov	w22, #1
L5ec9c:
	mov	x0, x25
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w22, L5ecb8
	mov	x0, x23
	bl	imp_objc_release
L5ecb8:
	cbz	w21, L5ecc4
	mov	x0, x23
	bl	imp_objc_release
L5ecc4:
	ldr	x0, [x27, #32]
	cbz	x0, L5ecf0
	ldr	s0, [x27, #64]
	ldr	x8, [x0, #16]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w22, #0
	mov	w21, #1
	b	L5ed2c
L5ecf0:
	adrp	x8, #3973120
	ldr	x0, [x8, #2632]
	ldr	s0, [x27, #64]
	fcvt	d0, s0
	adrp	x8, #3952640
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp]
	adrp	x2, #3715072  // str "%g"
	add	x2, x2, #2400
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w21, #0
	mov	w22, #1
L5ed2c:
	mov	x0, x24
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w22, L5ed48
	mov	x0, x23
	bl	imp_objc_release
L5ed48:
	cbz	w21, L5ed54
	mov	x0, x23
	bl	imp_objc_release
L5ed54:
	str	x27, [sp, #32]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #336]
	stp	q0, q0, [sp, #304]
	str	x25, [sp, #48]
	stp	x25, x24, [x29, #-256]
	adrp	x8, #3973120
	ldr	x0, [x8, #2592]
	adrp	x8, #3948544
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #256
	stp	x26, x1, [sp, #8]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3948544
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #304
	sub	x3, x29, #240
	str	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x24, [sp, #40]
	cbz	x0, L5eea0
	ldr	x8, [sp, #320]
	ldr	x22, [x8]
	adrp	x8, #3596288
	ldr	x8, [x8, #520]
	ldr	d8, [x8]
	fmov	d9, #12.00000000
L5edd4:
	mov	x26, #0
	adrp	x8, #3948544
	ldr	x24, [x8, #3232]  // sel bodyFontOfSize:weight:
	nop
	ldr	x27, [x8, #3240]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L5edf0:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L5ee08
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L5ee08:
	ldr	x8, [sp, #312]
	ldr	x23, [x8, x26, lsl #3]
	ldr	x0, [sp, #88]
	mov	x1, x24
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x21, x26
	b.ne	L5edf0
	add	x2, sp, #304
	sub	x3, x29, #240
	mov	x0, x25
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L5edd4
L5eea0:
	mov	x0, x25
	bl	imp_objc_release
	adrp	x20, #3973120
	ldr	x0, [x20, #3040]
	bl	imp_objc_alloc
	ldr	x21, [sp, #16]
	adrp	x22, #3973120
	mov	x19, x0
	ldp	x8, x1, [sp, #48]
	str	x8, [sp, #504]
	adrp	x8, #3973120
	ldr	x0, [x8, #2744]
	bl	imp_objc_msgSend
	mov	x23, x0
	str	x0, [sp, #512]
	ldr	x8, [sp, #40]
	str	x8, [sp, #520]
	ldr	x0, [x22, #2592]
	add	x2, sp, #504
	mov	x1, x21
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3952640
	ldr	x24, [x8, #1136]  // sel initWithArrangedSubviews:
	mov	x0, x19
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3956736
	ldr	x1, [x8, #2184]  // sel setDistribution:
	mov	x0, x19
	mov	w2, #3
	bl	imp_objc_msgSend
	ldr	x0, [x20, #3040]
	bl	imp_objc_alloc
	ldr	x28, [sp, #24]
	adrp	x26, #3596288
	ldr	x26, [x26, #768]
	mov	x23, x0
	ldr	x8, [sp, #64]
	stp	x8, x19, [sp, #488]
	ldr	x0, [x22, #2592]
	add	x2, sp, #488
	mov	x1, x21
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3952640
	ldr	x1, [x8, #1144]  // sel setAxis:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3952640
	ldr	x1, [x8, #1152]  // sel setSpacing:
	fmov	d0, #6.00000000
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3956736
	ldr	x1, [x8, #2192]  // sel setLayoutMarginsRelativeArrangement:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3956736
	ldr	x1, [x8, #2200]  // sel setDirectionalLayoutMargins:
	fmov	d2, #4.00000000
	fmov	d1, #10.00000000
	fmov	d0, xzr
	mov	x0, x20
	mov	v3.16b, v1.16b
	bl	imp_objc_msgSend
	str	x26, [sp, #240]
	adrp	x8, #2101248
	ldr	d8, [x8, #1600]
	str	d8, [sp, #248]
	adr	x8, #820
	nop
	adrp	x9, #3657728
	add	x9, x9, #1504
	stp	x8, x9, [sp, #256]
	add	x0, sp, #432
	bl	imp_objc_retain
	mov	x27, x0
	add	x21, sp, #400
	str	x0, [sp, #272]
	str	x21, [sp, #296]
	ldr	x0, [sp, #72]
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #280]
	ldr	x8, [sp, #32]
	ldr	x0, [x8, #32]
	bl	imp_objc_retain
	str	x0, [sp, #288]
	add	x2, sp, #240
	ldr	x0, [sp, #64]
	mov	w1, #4096
	bl	sub_5e28c
	str	x26, [sp, #184]
	str	d8, [sp, #192]
	adr	x8, #1460
	nop
	adrp	x9, #3657728
	add	x9, x9, #1552
	stp	x8, x9, [sp, #200]
	add	x8, sp, #368
	stp	x21, x8, [sp, #224]
	ldr	x8, [sp, #32]
	ldr	x0, [x8, #48]
	bl	imp_objc_retain
	str	x0, [sp, #216]
	str	x26, [sp, #144]
	str	d8, [sp, #152]
	adr	x8, #1608
	nop
	adrp	x9, #3657728
	add	x9, x9, #1600
	stp	x8, x9, [sp, #160]
	add	x0, sp, #184
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #176]
	add	x2, sp, #144
	ldr	x0, [sp, #64]
	mov	w1, #448
	bl	sub_5e28c
	adrp	x8, #3952640
	ldr	x23, [x8, #2112]  // sel addArrangedSubview:
	mov	x0, x28
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #3948544
	ldr	x1, [x8, #1168]  // sel setCustomSpacing:afterView:
	fmov	d0, #14.00000000
	mov	x0, x28
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x0, #3690496  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_5f6f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x26, [sp, #96]
	str	d8, [sp, #104]
	adr	x8, #2128
	nop
	adrp	x9, #3657728
	add	x9, x9, #1648
	stp	x8, x9, [sp, #112]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #128]
	add	x8, sp, #96
	add	x23, x8, #40
	add	x1, sp, #480
	mov	x0, x23
	bl	imp_objc_copyWeak
	add	x2, sp, #96
	mov	x0, x25
	mov	w1, #64
	bl	sub_5e28c
	adrp	x8, #3973120
	ldrsw	x8, [x8, #2428]
	ldr	x21, [sp, #8]
	ldr	x26, [x21, x8]
	str	x25, [x21, x8]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	add	x0, sp, #368
	mov	w1, #8
	bl	imp__Block_object_dispose
	add	x0, sp, #400
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x27
	bl	imp_objc_release
	add	x0, sp, #480
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3592192
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L5f29c
	add	sp, sp, #688
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L5f29c:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_destroyWeak
	b	L5f2dc
	b	L5f2d8
	b	L5f2d8
	b	L5f2d8
	b	L5f2d8
	b	L5f2d8
	b	L5f2d8
	b	L5f2d8
	b	L5f2d8
	b	L5f2d8
	b	L5f2d8
L5f2d8:
	mov	x19, x0
L5f2dc:
	add	x0, sp, #368
	mov	w1, #8
	bl	imp__Block_object_dispose
	add	x0, sp, #400
	mov	w1, #8
	bl	imp__Block_object_dispose
	add	x0, sp, #480
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 5f308   
sub_5f308:
	ldp	s2, s1, [x0, #32]
	fcmp	s2, #0.0
	b.le	L5f328
	fsub	s0, s0, s1
	fdiv	s0, s0, s2
	frinta	s0, s0
	fmul	s0, s2, s0
	fadd	s0, s1, s0
L5f328:
	ldr	s2, [x0, #40]
	fcmp	s1, s0
	fcsel	s0, s0, s1, mi
	fcmp	s2, s0
	fcsel	s0, s2, s0, mi
	ret

// @function 5f340   
sub_5f340:
	sub	sp, sp, #224
	stp	d9, d8, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x20, x1
	mov	x19, x0
	ldr	x21, [x0, #32]
	adrp	x8, #3952640
	ldr	x22, [x8, #2208]  // sel value
	mov	x0, x1
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x8, [x21, #16]
	mov	x0, x21
	blr	x8
	mov	v8.16b, v0.16b
	adrp	x8, #3952640
	ldr	x1, [x8, #2160]  // sel setValue:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x8, [x19, #56]
	ldr	x8, [x8, #8]
	ldr	s0, [x8, #24]
	fcmp	s8, s0
	b.eq	L5f534
	str	s8, [x8, #24]
	adrp	x8, #3969024
	ldr	x0, [x8, #2720]
	adrp	x8, #3944448
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3944448
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #48]
	cbz	x0, L5f420
	ldr	x8, [x0, #16]
	mov	v0.16b, v8.16b
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w22, #0
	mov	w21, #1
	b	L5f458
L5f420:
	adrp	x8, #3969024
	ldr	x0, [x8, #2632]
	fcvt	d0, s8
	adrp	x8, #3948544
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp]
	adrp	x2, #3710976  // str "%g"
	add	x2, x2, #2400
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w21, #0
	mov	w22, #1
L5f458:
	ldr	x0, [x19, #40]
	adrp	x8, #3944448
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w22, L5f478
	mov	x0, x20
	bl	imp_objc_release
L5f478:
	cbz	w21, L5f484
	mov	x0, x20
	bl	imp_objc_release
L5f484:
	adrp	x8, #2101248
	ldr	d0, [x8, #2376]
	add	x8, sp, #96
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, #40]
	ldp	q0, q1, [sp, #96]
	stp	q0, q1, [sp, #48]
	ldr	q0, [sp, #128]
	str	q0, [sp, #80]
	adrp	x8, #3944448
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #48
	bl	imp_objc_msgSend
	adrp	x8, #3969024
	adrp	x9, #3592192
	ldr	x9, [x9, #768]
	ldr	x20, [x8, #2744]
	str	x9, [sp, #8]
	adrp	x8, #2101248
	ldr	d0, [x8, #1600]
	adr	x8, #120
	nop
	str	d0, [sp, #16]
	adrp	x9, #3592192
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #3944448
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2101248
	ldr	d0, [x8, #1632]
	fmov	d2, #0.50000000
	fmov	d1, xzr
	fmov	d3, xzr
	add	x3, sp, #8
	mov	x0, x20
	mov	w2, #6
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L5f534:
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	d9, d8, [sp, #144]
	add	sp, sp, #224
	ret

// @function 5f550   
sub_5f550:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x0, [x0, #32]
	adrp	x8, #3592192
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #3944448
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 5f594   
sub_5f594:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	add	x0, x0, #32
	ldr	x1, [x1, #32]
	mov	w2, #7
	bl	imp__Block_object_assign
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	add	x0, x20, #48
	ldr	x1, [x19, #48]
	mov	w2, #7
	bl	imp__Block_object_assign
	add	x0, x20, #56
	ldr	x1, [x19, #56]
	mov	w2, #8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function 5f5e8   
sub_5f5e8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #56]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #48]
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 5f624   
sub_5f624:
	ldp	x8, x9, [x0, #40]
	ldr	x8, [x8, #8]
	ldr	s0, [x8, #24]
	ldr	x8, [x9, #8]
	ldr	s1, [x8, #24]
	fcmp	s0, s1
	b.ne	L5f644
L5f640:
	ret
L5f644:
	str	s0, [x8, #24]
	ldr	x8, [x0, #32]
	cbz	x8, L5f640
	ldr	x9, [x0, #40]
	ldr	x9, [x9, #8]
	ldr	s0, [x9, #24]
	ldr	x1, [x8, #16]
	mov	x0, x8
	br	x1

// @function 5f668   
sub_5f668:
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
	mov	w2, #8
	bl	imp__Block_object_assign
	add	x0, x20, #48
	ldr	x1, [x19, #48]
	mov	w2, #8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function 5f6b4   
sub_5f6b4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #48]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #40]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 5f6ec   
sub_5f6ec:
	ldr	x0, [x0, #32]
	ldr	x1, [x0, #16]
	br	x1

// @function 5f6f8   
sub_5f6f8:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #3969024
	ldr	x19, [x8, #2640]
	adrp	x8, #3944448
	ldr	x20, [x8, #2720]  // sel shared
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3969024
	ldr	x0, [x8, #2848]
	adrp	x8, #3948544
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3948544
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3948544
	ldr	x1, [x8, #96]  // sel controlOnFg
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3948544
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x20
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3592192
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #3944448
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d8, #16.00000000
	mov	x0, x19
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3948544
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3944448
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3948544
	ldr	x1, [x8, #88]  // sel controlOn
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3944448
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3948544
	ldr	x21, [x8, #4032]  // sel design
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L5f880
	fmov	d8, #12.00000000
	b	L5f898
L5f880:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #1
	fmov	d0, #26.00000000
	fcsel	d8, d0, d8, eq
L5f898:
	adrp	x8, #3944448
	ldr	x21, [x8, #2984]  // sel layer
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3944448
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3592192
	ldr	x8, [x8, #840]
	ldr	x22, [x8]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3944448
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3944448
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3944448
	ldr	x1, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4632515166703976448
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3948544
	ldr	x1, [x8, #1184]  // sel setActive:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 5f988   
sub_5f988:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	ldr	x8, [x0, #16]
	blr	x8
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3952640
	ldr	x1, [x8, #2064]  // sel closeThen:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 5f9d0   
sub_5f9d0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	add	x0, x0, #32
	ldr	x1, [x1, #32]
	mov	w2, #7
	bl	imp__Block_object_assign
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	add	x0, x20, #48
	ldr	x1, [x19, #48]
	mov	w2, #7
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function 5fcd4   
sub_5fcd4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3969024
	ldr	x0, [x8, #2576]
	adrp	x8, #3944448
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x20, #32]
	adrp	x8, #3948544
	ldr	x1, [x8, #3848]  // sel setObject:atIndexedSubscript:
	mov	x2, x21
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 5fd38   
sub_5fd38:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x19, [x0, #32]
	cbz	x19, L5fd80
	ldr	x0, [x0, #40]
	adrp	x8, #3944448
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
L5fd80:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 5fff0   
sub_5fff0:
	sub	sp, sp, #224
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x21, x2
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3964928
	ldr	x0, [x8, #2640]
	adrp	x8, #3940352
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	sub	x0, x29, #72
	mov	x1, x19
	bl	imp_objc_initWeak
	ldr	x0, [x20, #32]
	adrp	x8, #3940352
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbnz	x0, L601f0
	adrp	x8, #3964928
	ldr	x0, [x8, #2656]
	adrp	x8, #3940352
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x23, x0
	ldr	x24, [x20, #40]
	cbz	x24, L60094
	mov	w25, #0
	b	L600b0
L60094:
	adrp	x0, #3706880  // str "\u041f\u0443\u0441\u0442\u043e"
	add	x0, x0, #2432
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w25, #1
L600b0:
	adrp	x8, #3940352
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w25, L600d0
	mov	x0, x24
	bl	imp_objc_release
L600d0:
	adrp	x8, #3588096
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #3940352
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #14.00000000
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3940352
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3940352
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3940352
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3940352
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	x0, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3940352
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x0, x23
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3940352
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3948544
	ldr	x1, [x8, #1816]  // sel constraintGreaterThanOrEqualToConstant:
	mov	x8, #4634766966517661696
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3944448
	ldr	x1, [x8, #1184]  // sel setActive:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3948544
	ldr	x1, [x8, #2112]  // sel addArrangedSubview:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L601f0:
	adrp	x8, #3588096
	ldr	x8, [x8, #760]
	ldr	x24, [x20, #32]
	str	x8, [sp, #56]
	adrp	x8, #2097152
	ldr	d0, [x8, #1776]
	adr	x8, #532
	nop
	str	d0, [sp, #64]
	adrp	x9, #3653632
	add	x9, x9, #1840
	stp	x8, x9, [sp, #72]
	ldr	x0, [x20, #48]
	bl	imp_objc_retain
	str	x0, [sp, #88]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #96]
	ldr	x0, [x20, #56]
	bl	imp_objc_retain
	str	x0, [sp, #104]
	add	x8, sp, #56
	add	x23, x8, #72
	sub	x1, x29, #72
	mov	x0, x23
	bl	imp_objc_copyWeak
	ldr	x0, [x20, #64]
	bl	imp_objc_retain
	str	x0, [sp, #112]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #120]
	adrp	x8, #3948544
	ldr	x1, [x8, #2120]  // sel enumerateObjectsUsingBlock:
	add	x2, sp, #56
	mov	x0, x24
	bl	imp_objc_msgSend
	ldr	x24, [x20, #72]
	cbz	x24, L6029c
	mov	w26, #0
	b	L602b8
L6029c:
	adrp	x0, #3686400  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w26, #1
L602b8:
	mov	x0, x24
	bl	sub_5f6f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	w26, L602d8
	mov	x0, x24
	bl	imp_objc_release
L602d8:
	adrp	x8, #3588096
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2097152
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #1320
	nop
	adrp	x9, #3653632
	add	x9, x9, #1648
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x24, x8, #40
	sub	x1, x29, #72
	mov	x0, x24
	bl	imp_objc_copyWeak
	ldr	x0, [x20, #80]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	add	x2, sp, #8
	mov	x0, x25
	mov	w1, #64
	bl	sub_5e28c
	adrp	x8, #3969024
	ldrsw	x8, [x8, #2428]
	ldr	x20, [x19, x8]
	str	x25, [x19, x8]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	sub	x0, x29, #72
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	add	sp, sp, #224
	ret
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	b	L603f8
	b	L603f4
	b	L60404
L603f4:
	mov	x19, x0
L603f8:
	mov	x0, x23
	bl	imp_objc_destroyWeak
	b	L60408
L60404:
	mov	x19, x0
L60408:
	sub	x0, x29, #72
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1
