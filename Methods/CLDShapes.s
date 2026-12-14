// @function 44e8c CLDShapes +sparkPathInRect:lobes:amplitude: @64@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16q48d56
CLDShapes_class_sparkPathInRect_lobes_amplitude__44e8c:
	sub	sp, sp, #128
	stp	d15, d14, [sp, #16]
	stp	d13, d12, [sp, #32]
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	str	d4, [sp, #8]
	mov	x20, x2
	mov	v11.16b, v3.16b
	mov	v12.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v13.16b, v0.16b
	bl	imp_CGRectGetMidX
	mov	v9.16b, v0.16b
	mov	v0.16b, v13.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidY
	mov	v10.16b, v0.16b
	fcmp	d12, d11
	fcsel	d0, d12, d11, mi
	fmov	d1, #0.50000000
	fmul	d12, d0, d1
	adrp	x8, #4079616
	ldr	x0, [x8, #3200]
	adrp	x8, #4059136
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x21, #0
	scvtf	d13, x20
	adrp	x8, #4059136
	ldr	x20, [x8, #2280]  // sel addLineToPoint:
	nop
	ldr	x22, [x8, #2240]
	adrp	x8, #2211840
	ldr	d14, [x8, #3336]
	nop
	ldr	d15, [x8, #2032]
L44f40:
	scvtf	d0, x21
	fdiv	d0, d0, d14
	fadd	d0, d0, d0
	fmul	d11, d0, d15
	fmul	d0, d11, d13
	bl	imp_cos
	ldr	d1, [sp, #8]
	fmul	d0, d0, d1
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	fmul	d8, d12, d0
	mov	v0.16b, v11.16b
	bl	imp___sincos_stret
	fmul	d1, d1, d8
	fadd	d2, d9, d1
	fmul	d0, d0, d8
	fadd	d1, d10, d0
	cmp	x21, #0
	csel	x1, x22, x20, eq
	mov	x0, x19
	mov	v0.16b, v2.16b
	bl	imp_objc_msgSend
	add	x21, x21, #1
	cmp	x21, #181
	b.ne	L44f40
	adrp	x8, #4063232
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

// @function 44fdc CLDShapes +chipSparkInRect: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDShapes_class_chipSparkInRect__44fdc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2211840
	ldr	d5, [x8, #3344]
	fmul	d4, d2, d5
	fmul	d5, d3, d5
	bl	imp_CGRectInset
	adrp	x8, #4059136
	ldr	x1, [x8, #688]  // sel sparkPathInRect:lobes:amplitude:
	adrp	x8, #2207744
	ldr	d4, [x8, #3136]
	mov	x0, x19
	mov	w2, #8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 45024 CLDShapes +squirclePathInRect: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDShapes_class_squirclePathInRect__45024:
	sub	sp, sp, #176
	stp	d15, d14, [sp, #48]
	stp	d13, d12, [sp, #64]
	stp	d11, d10, [sp, #80]
	stp	d9, d8, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	v10.16b, v3.16b
	mov	v11.16b, v2.16b
	mov	v9.16b, v1.16b
	mov	v12.16b, v0.16b
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
	mov	v0.16b, v12.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMidY
	mov	v9.16b, v0.16b
	fmov	d0, #0.50000000
	fmul	d12, d11, d0
	fmul	d13, d10, d0
	adrp	x8, #4075520
	ldr	x0, [x8, #3200]
	adrp	x8, #4055040
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x20, #0
	adrp	x8, #4055040
	ldr	x21, [x8, #2280]  // sel addLineToPoint:
	nop
	ldr	x22, [x8, #2240]
	mov	x23, #4638144666238189568
	adrp	x8, #2207744
	ldr	d14, [x8, #2032]
	nop
	ldr	d10, [x8, #1576]
	movi	v0.16b, #0
	fneg	v0.2d, v0.2d
	str	q0, [sp, #16]
L450dc:
	scvtf	d0, x20
	fmov	d1, x23
	fdiv	d0, d0, d1
	fadd	d0, d0, d0
	fmul	d0, d0, d14
	bl	imp___sincos_stret
	str	q0, [sp, #32]
	str	q1, [sp]
	fabs	d0, d1
	mov	v1.16b, v10.16b
	bl	imp_pow
	ldp	q2, q1, [sp]
	bit	v0.16b, v2.16b, v1.16b
	fmul	d0, d12, d0
	fadd	d11, d8, d0
	ldr	q0, [sp, #32]
	fabs	d0, d0
	mov	v1.16b, v10.16b
	bl	imp_pow
	ldp	q2, q1, [sp, #16]
	bit	v0.16b, v1.16b, v2.16b
	fmul	d0, d13, d0
	fadd	d1, d9, d0
	cmp	x20, #0
	csel	x1, x22, x21, eq
	mov	x0, x19
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	add	x20, x20, #1
	cmp	x20, #121
	b.ne	L450dc
	adrp	x8, #4059136
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	d9, d8, [sp, #96]
	ldp	d11, d10, [sp, #80]
	ldp	d13, d12, [sp, #64]
	ldp	d15, d14, [sp, #48]
	add	sp, sp, #176
	b	imp_objc_autoreleaseReturnValue

// @function 45194 CLDShapes +hexagonPathInRect: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDShapes_class_hexagonPathInRect__45194:
	stp	d13, d12, [sp, #-112]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	v10.16b, v3.16b
	mov	v11.16b, v2.16b
	mov	v9.16b, v1.16b
	mov	v12.16b, v0.16b
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
	mov	v0.16b, v12.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMidY
	mov	v9.16b, v0.16b
	fcmp	d11, d10
	fcsel	d0, d11, d10, mi
	fmov	d1, #0.50000000
	fmul	d10, d0, d1
	adrp	x8, #4075520
	ldr	x0, [x8, #3200]
	adrp	x8, #4055040
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x20, #0
	adrp	x8, #4055040
	ldr	x21, [x8, #2280]  // sel addLineToPoint:
	nop
	ldr	x22, [x8, #2240]
	mov	x23, #4633641066610819072
	adrp	x8, #2207744
	ldr	d11, [x8, #3352]
	nop
	ldr	d12, [x8, #2032]
	nop
	ldr	d13, [x8, #3336]
L45244:
	scvtf	d0, x20
	fmov	d1, x23
	fmul	d0, d0, d1
	fadd	d0, d0, d11
	fmul	d0, d0, d12
	fdiv	d0, d0, d13
	bl	imp___sincos_stret
	fmul	d1, d10, d1
	fadd	d2, d8, d1
	fmul	d0, d10, d0
	fadd	d1, d9, d0
	cmp	x20, #0
	csel	x1, x22, x21, eq
	mov	x0, x19
	mov	v0.16b, v2.16b
	bl	imp_objc_msgSend
	add	x20, x20, #1
	cmp	x20, #6
	b.ne	L45244
	adrp	x8, #4059136
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #112
	b	imp_objc_autoreleaseReturnValue

// @function 452c4 CLDShapes +avatarPreviewForShape:side:color: @40@0:8q16d24@32
CLDShapes_class_avatarPreviewForShape_side_color__452c4:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	v8.16b, v0.16b
	mov	x19, x2
	mov	x20, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #4075520
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #4055040
	ldr	x1, [x8, #3672]  // sel initWithSize:
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #3698688
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	adrp	x8, #2207744
	ldr	d0, [x8, #1776]
	adr	x8, #140
	nop
	adrp	x9, #3764224
	add	x9, x9, #1072
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	stp	xzr, xzr, [sp, #64]
	stp	x21, x19, [sp, #48]
	stp	d8, d8, [sp, #80]
	str	x20, [sp, #40]
	adrp	x8, #4055040
	ldr	x19, [x8, #744]  // sel imageWithActions:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	add	x2, sp, #8
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #160
	b	imp_objc_autoreleaseReturnValue

// @function 45470 CLDShapes +lobedIn:lobes:amplitude:phase: @72@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16q48d56d64
CLDShapes_class_lobedIn_lobes_amplitude_phase__45470:
	sub	sp, sp, #160
	stp	d15, d14, [sp, #32]
	stp	d13, d12, [sp, #48]
	stp	d11, d10, [sp, #64]
	stp	d9, d8, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	str	d5, [sp, #24]
	mov	v8.16b, v4.16b
	mov	x20, x2
	mov	v11.16b, v3.16b
	mov	v12.16b, v2.16b
	mov	v13.16b, v1.16b
	mov	v14.16b, v0.16b
	bl	imp_CGRectGetMidX
	str	d0, [sp, #16]
	mov	v0.16b, v14.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidY
	str	d0, [sp, #8]
	fmov	d0, #0.50000000
	fmul	d0, d12, d0
	fmov	d13, #1.00000000
	mov	v11.16b, v8.16b
	fadd	d1, d8, d13
	adrp	x8, #4075520
	ldr	x0, [x8, #3200]
	adrp	x8, #4055040
	ldr	x1, [x8, #2232]  // sel bezierPath
	fdiv	d14, d0, d1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	scvtf	d15, x20
	adrp	x8, #4055040
	ldr	x20, [x8, #2280]  // sel addLineToPoint:
	nop
	ldr	x21, [x8, #2240]
	fmov	d8, xzr
	mov	w22, #241
	mov	x23, #4642648265865560064
	adrp	x8, #2207744
	ldr	d9, [x8, #2032]
L45534:
	fmov	d0, x23
	fdiv	d0, d8, d0
	fadd	d0, d0, d0
	fmul	d12, d0, d9
	ldr	d0, [sp, #24]
	fsub	d0, d12, d0
	fmul	d0, d0, d15
	bl	imp_cos
	fmul	d0, d0, d11
	fadd	d0, d0, d13
	fmul	d10, d14, d0
	mov	v0.16b, v12.16b
	bl	imp___sincos_stret
	fmul	d1, d1, d10
	ldr	d2, [sp, #16]
	fadd	d2, d2, d1
	fmul	d0, d0, d10
	ldr	d1, [sp, #8]
	fadd	d1, d1, d0
	cmp	w22, #241
	csel	x1, x21, x20, eq
	mov	x0, x19
	mov	v0.16b, v2.16b
	bl	imp_objc_msgSend
	fadd	d8, d8, d13
	subs	w22, w22, #1
	b.ne	L45534
	adrp	x8, #4059136
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	ldp	d13, d12, [sp, #48]
	ldp	d15, d14, [sp, #32]
	add	sp, sp, #160
	b	imp_objc_autoreleaseReturnValue

// @function 455dc CLDShapes +heartPathInRect: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDShapes_class_heartPathInRect__455dc:
	stp	d15, d14, [sp, #-128]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	v9.16b, v3.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v1.16b
	mov	v12.16b, v0.16b
	mov	x8, #4629981891913580544
	fmov	d0, x8
	fdiv	d13, d2, d0
	mov	v0.16b, v12.16b
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMidY
	fadd	d1, d13, d13
	fsub	d10, d0, d1
	adrp	x8, #4075520
	ldr	x0, [x8, #3200]
	adrp	x8, #4055040
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4055040
	ldr	x20, [x8, #2280]  // sel addLineToPoint:
	nop
	ldr	x21, [x8, #2240]
	fmov	d11, xzr
	mov	w22, #241
	mov	x23, #4642648265865560064
	adrp	x8, #2207744
	ldr	d12, [x8, #2032]
L45688:
	fmov	d0, x23
	fdiv	d0, d11, d0
	fadd	d0, d0, d0
	fmul	d9, d0, d12
	mov	v0.16b, v9.16b
	bl	imp___sincos_stret
	fmov	d2, #16.00000000
	fmul	d2, d0, d2
	fmul	d2, d0, d2
	fmul	d14, d0, d2
	fmov	d0, #13.00000000
	fmul	d15, d1, d0
	fadd	d0, d9, d9
	bl	imp_cos
	fmov	d1, #-5.00000000
	fmul	d0, d0, d1
	fadd	d15, d15, d0
	fmov	d0, #3.00000000
	fmul	d0, d9, d0
	bl	imp_cos
	fadd	d0, d0, d0
	fsub	d15, d15, d0
	fmov	d0, #4.00000000
	fmul	d0, d9, d0
	bl	imp_cos
	fsub	d1, d15, d0
	fmul	d0, d13, d14
	fadd	d0, d8, d0
	fmul	d1, d13, d1
	fsub	d1, d10, d1
	cmp	w22, #241
	csel	x1, x21, x20, eq
	mov	x0, x19
	bl	imp_objc_msgSend
	fmov	d0, #1.00000000
	fadd	d11, d11, d0
	subs	w22, w22, #1
	b.ne	L45688
	adrp	x8, #4059136
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #128
	b	imp_objc_autoreleaseReturnValue

// @function 45758 CLDShapes +superellipseIn:power: @56@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16d48
CLDShapes_class_superellipseIn_power__45758:
	sub	sp, sp, #176
	stp	d15, d14, [sp, #48]
	stp	d13, d12, [sp, #64]
	stp	d11, d10, [sp, #80]
	stp	d9, d8, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	v10.16b, v4.16b
	mov	v9.16b, v3.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v1.16b
	mov	v13.16b, v0.16b
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMidY
	mov	v9.16b, v0.16b
	fmov	d0, #0.50000000
	fmul	d11, d11, d0
	adrp	x8, #4075520
	ldr	x0, [x8, #3200]
	adrp	x8, #4055040
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	d0, #2.00000000
	adrp	x8, #4055040
	ldr	x20, [x8, #2280]  // sel addLineToPoint:
	nop
	ldr	x21, [x8, #2240]
	fmov	d12, xzr
	mov	w22, #241
	mov	x23, #4642648265865560064
	adrp	x8, #2207744
	ldr	d13, [x8, #2032]
	movi	v1.16b, #0
	fneg	v1.2d, v1.2d
	str	q1, [sp, #16]
	fdiv	d10, d0, d10
	fmov	d14, #1.00000000
L45818:
	fmov	d0, x23
	fdiv	d0, d12, d0
	fadd	d0, d0, d0
	fmul	d0, d0, d13
	bl	imp___sincos_stret
	str	q0, [sp, #32]
	str	q1, [sp]
	fabs	d0, d1
	mov	v1.16b, v10.16b
	bl	imp_pow
	ldp	q2, q1, [sp]
	bit	v0.16b, v2.16b, v1.16b
	fmul	d15, d11, d0
	ldr	q0, [sp, #32]
	fabs	d0, d0
	mov	v1.16b, v10.16b
	bl	imp_pow
	ldp	q2, q1, [sp, #16]
	bit	v0.16b, v1.16b, v2.16b
	fmul	d1, d11, d0
	fadd	d0, d8, d15
	fadd	d1, d9, d1
	cmp	w22, #241
	csel	x1, x21, x20, eq
	mov	x0, x19
	bl	imp_objc_msgSend
	fadd	d12, d12, d14
	subs	w22, w22, #1
	b.ne	L45818
	adrp	x8, #4059136
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	d9, d8, [sp, #96]
	ldp	d11, d10, [sp, #80]
	ldp	d13, d12, [sp, #64]
	ldp	d15, d14, [sp, #48]
	add	sp, sp, #176
	b	imp_objc_autoreleaseReturnValue

// @function 458c8 CLDShapes +spinPathForShape:inRect: @56@0:8q16{CGRect={CGPoint=dd}{CGSize=dd}}24
CLDShapes_class_spinPathForShape_inRect__458c8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x2
	mov	x20, x0
	fmov	d4, #1.00000000
	cmp	x2, #1
	b.eq	L458fc
	cmp	x19, #4
	b.ne	L45908
	adrp	x8, #2207744
	ldr	d5, [x8, #3368]
	b	L45918
L458fc:
	adrp	x8, #2207744
	ldr	d5, [x8, #3360]
	b	L45918
L45908:
	cmp	x19, #6
	adrp	x8, #2207744
	ldr	d5, [x8, #3376]
	fcsel	d5, d5, d4, eq
L45918:
	fcmp	d2, d3
	fcsel	d6, d2, d3, mi
	fdiv	d5, d4, d5
	fsub	d4, d4, d5
	fmul	d4, d6, d4
	fmov	d5, #0.50000000
	fmul	d4, d4, d5
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	adrp	x8, #4059136
	ldr	x1, [x8, #696]  // sel avatarPathForShape:inRect:
	mov	x0, x20
	mov	x2, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 45958 CLDShapes +spinLayer:seconds:on: v36@0:8@16d24B32
CLDShapes_class_spinLayer_seconds_on__45958:
	adrp	x8, #4059136
	ldr	x1, [x8, #704]  // sel spinLayer:seconds:on:base:
	mov	x4, #0
	b	imp_objc_msgSend

// @function 45968 CLDShapes +spinLayer:seconds:on:base: v44@0:8@16d24B32@36
CLDShapes_class_spinLayer_seconds_on_base__45968:
	stp	d13, d12, [sp, #-128]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x4
	mov	x22, x3
	mov	v8.16b, v0.16b
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L45ce8
	adrp	x8, #4055040
	ldr	x1, [x8, #4080]  // sel animationForKey:
	adrp	x2, #3817472  // str "cld.spin"
	add	x2, x2, #768
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	tbz	w22, #0, L459f8
	cbz	x20, L45a18
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	bl	imp_CACurrentMediaTime
	mov	v10.16b, v0.16b
	b	L45a5c
L459f8:
	cbz	x21, L45ce0
	adrp	x8, #4055040
	ldr	x1, [x8, #4072]  // sel removeAnimationForKey:
	adrp	x2, #3817472  // str "cld.spin"
	add	x2, x2, #768
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L45ce0
L45a18:
	adrp	x8, #4059136
	ldr	x1, [x8, #208]  // sel superlayer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, #0
	csel	x0, xzr, x19, eq
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	bl	imp_CACurrentMediaTime
	mov	v10.16b, v0.16b
	mov	v11.16b, v0.16b
	cbz	x23, L45a78
L45a5c:
	adrp	x8, #4059136
	ldr	x1, [x8, #712]  // sel convertTime:fromLayer:
	mov	x0, x22
	mov	v0.16b, v10.16b
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
L45a78:
	fsub	d9, d11, d10
	cbz	x21, L45af0
	adrp	x8, #4059136
	ldr	x1, [x8, #720]  // sel duration
	mov	x0, x21
	bl	imp_objc_msgSend
	fabd	d0, d0, d8
	adrp	x8, #2207744
	ldr	d1, [x8, #1856]
	fcmp	d0, d1
	b.pl	L45af0
	adrp	x8, #4055040
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3817472  // str "cld.off"
	add	x2, x2, #800
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4055040
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	fabd	d12, d0, d9
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2207744
	ldr	d0, [x8, #3384]
	fcmp	d12, d0
	b.mi	L45cd8
L45af0:
	adrp	x8, #4075520
	ldr	x0, [x8, #3480]
	adrp	x8, #4055040
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #3809280  // str "transform.rotation.z"
	add	x2, x2, #2816
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x26, #4075520
	ldr	x0, [x26, #2576]
	adrp	x8, #4050944
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4059136
	ldr	x1, [x8, #728]  // sel setFromValue:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x26, #2576]
	adrp	x8, #4050944
	ldr	x24, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #2207744
	ldr	d0, [x8, #3392]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4059136
	ldr	x1, [x8, #736]  // sel setToValue:
	mov	x0, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #4059136
	ldr	x1, [x8, #8]  // sel setDuration:
	mov	x0, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #4059136
	ldr	x1, [x8, #16]  // sel setRepeatCount:
	mov	w8, #2139095040
	fmov	s0, w8
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #4059136
	ldr	x1, [x8, #744]  // sel setRemovedOnCompletion:
	mov	x0, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	bl	imp_fmod
	fsub	d0, d11, d0
	adrp	x8, #4055040
	ldr	x1, [x8, #2040]  // sel setBeginTime:
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #3698688
	ldr	x8, [x8, #888]
	ldr	x2, [x8]
	adrp	x8, #4059136
	ldr	x1, [x8, #752]  // sel setFillMode:
	mov	x0, x23
	bl	imp_objc_msgSend
	fmov	d0, #3.00000000
	fcmp	d8, d0
	mov	w8, #1123024896
	fmov	s0, w8
	mov	w8, #1114636288
	fmov	s1, w8
	fcsel	s8, s1, s0, ge
	cbz	x23, L45c74
	fmov	s0, #0.50000000
	fmul	s10, s8, s0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x25, x0
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v8.16b
	bl	imp_CAFrameRateRangeMake
	adrp	x8, #4059136
	ldr	x1, [x8, #816]  // sel setPreferredFrameRateRange:
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
L45c74:
	ldr	x0, [x26, #2576]
	mov	x1, x24
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4059136
	ldr	x1, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #3817472  // str "cld.off"
	add	x3, x3, #800
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4059136
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3817472  // str "cld.spin"
	add	x3, x3, #768
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L45cd8:
	mov	x0, x22
	bl	imp_objc_release
L45ce0:
	mov	x0, x21
	bl	imp_objc_release
L45ce8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #128
	b	imp_objc_release

// @function 45d18 CLDShapes +avatarPathForShape:inRect: @56@0:8q16{CGRect={CGPoint=dd}{CGSize=dd}}24
CLDShapes_class_avatarPathForShape_inRect__45d18:
	stp	d15, d14, [sp, #-96]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	v10.16b, v3.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v1.16b
	mov	v13.16b, v0.16b
	mov	x20, x2
	mov	x19, x0
	fcmp	d2, d3
	fcsel	d8, d2, d3, mi
	bl	imp_CGRectGetMidX
	fmov	d14, #0.50000000
	fmul	d15, d8, d14
	fsub	d9, d0, d15
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMidY
	fsub	d1, d0, d15
	cmp	x20, #9
	b.hi	L45dc4
	adrp	x8, #2207744
	add	x8, x8, #3424
	adr	x9, #16
	ldrb	w10, [x8, x20]
	add	x9, x9, x10, lsl #2
	br	x9
	adrp	x8, #4075520
	ldr	x0, [x8, #3200]
	adrp	x8, #4055040
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	mov	v0.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L45f78
L45dc4:
	adrp	x8, #4059136
	ldr	x1, [x8, #808]  // sel squirclePathInRect:
	mov	x0, x19
	mov	v0.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L45f78
	adrp	x8, #2207744
	ldr	d0, [x8, #3416]
	fmul	d0, d8, d0
	fmul	d4, d0, d14
	mov	v0.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	adrp	x8, #4059136
	ldr	x1, [x8, #688]  // sel sparkPathInRect:lobes:amplitude:
	adrp	x8, #2207744
	ldr	d4, [x8, #3048]
	mov	x0, x19
	mov	w2, #9
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L45f78
	adrp	x8, #4059136
	ldr	x1, [x8, #768]  // sel hexagonPathInRect:
	mov	x0, x19
	mov	v0.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L45f78
	adrp	x8, #4075520
	ldr	x0, [x8, #3200]
	adrp	x8, #2207744
	ldr	d0, [x8, #1880]
	fmul	d4, d8, d0
	adrp	x8, #4059136
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	v0.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L45f78
	adrp	x8, #4059136
	ldr	x1, [x8, #784]  // sel lobedIn:lobes:amplitude:phase:
	adrp	x8, #2207744
	ldr	d4, [x8, #3160]
	fmov	d5, xzr
	mov	x0, x19
	mov	v0.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L45f78
	adrp	x8, #4059136
	ldr	x1, [x8, #792]  // sel heartPathInRect:
	mov	x0, x19
	mov	v0.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L45f78
	adrp	x8, #4059136
	ldr	x1, [x8, #784]  // sel lobedIn:lobes:amplitude:phase:
	adrp	x8, #2207744
	ldr	d4, [x8, #1792]
	nop
	ldr	d5, [x8, #1704]
	mov	x0, x19
	mov	v0.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	mov	w2, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L45f78
	adrp	x8, #4059136
	ldr	x1, [x8, #784]  // sel lobedIn:lobes:amplitude:phase:
	adrp	x8, #2207744
	ldr	d4, [x8, #3072]
	nop
	ldr	d5, [x8, #3408]
	mov	x0, x19
	mov	v0.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L45f78
	adrp	x8, #4059136
	ldr	x1, [x8, #800]  // sel superellipseIn:power:
	adrp	x8, #2207744
	ldr	d4, [x8, #3400]
	mov	x0, x19
	mov	v0.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
L45f78:
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #96
	b	imp_objc_autoreleaseReturnValue
