// @function 200e8   
sub_200e8:
	stp	d13, d12, [sp, #-96]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v0.16b
	mov	x20, x1
	adrp	x8, #4227072
	ldr	x19, [x8, #3192]
	adrp	x8, #4206592
	ldr	x21, [x8, #2128]  // sel emitterCell
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #4206592
	ldr	x1, [x8, #2136]  // sel CGImage
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4206592
	ldr	x1, [x8, #2144]  // sel setContents:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x1, [x8, #1968]  // sel scale
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4206592
	ldr	x1, [x8, #2152]  // sel setContentsScale:
	mov	x0, x19
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x1, [x8, #2072]  // sel setBirthRate:
	mov	x0, x19
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x1, [x8, #2088]  // sel setLifetime:
	fmov	s0, #14.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
	fcvt	d10, s10
	adrp	x8, #4206592
	ldr	x1, [x8, #2080]  // sel setVelocity:
	mov	x0, x19
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #2359296
	ldr	d0, [x8, #1632]
	fmul	d0, d10, d0
	adrp	x8, #4206592
	ldr	x1, [x8, #2160]  // sel setVelocityRange:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x1, [x8, #2168]  // sel setEmissionLongitude:
	adrp	x8, #2359296
	ldr	d0, [x8, #2032]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x1, [x8, #2176]  // sel setEmissionRange:
	adrp	x8, #2359296
	ldr	d0, [x8, #2040]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2359296
	ldr	d0, [x8, #1712]
	fmul	d0, d10, d0
	adrp	x8, #4206592
	ldr	x1, [x8, #2184]  // sel setYAcceleration:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x1, [x8, #712]  // sel setScale:
	mov	x0, x19
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #2359296
	ldr	d0, [x8, #1576]
	fmul	d0, d9, d0
	adrp	x8, #4206592
	ldr	x1, [x8, #2192]  // sel setScaleRange:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x1, [x8, #2200]  // sel setSpin:
	mov	x0, x19
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	fadd	d0, d8, d8
	adrp	x8, #4206592
	ldr	x1, [x8, #2208]  // sel setSpinRange:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x1, [x8, #2216]  // sel setAlphaSpeed:
	adrp	x8, #2359296
	ldr	s0, [x8, #2060]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #96
	b	imp_objc_autoreleaseReturnValue

// @function 202e0   
sub_202e0:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	adrp	x8, #3850240
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2359296
	ldr	d0, [x8, #1600]
	adr	x8, #656
	nop
	str	d0, [sp, #16]
	adrp	x9, #3854336
	add	x9, x9, #112
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	bl	imp_objc_retain
	mov	x19, x0
	fmov	d0, #14.00000000
	add	x0, sp, #8
	mov	v1.16b, v0.16b
	bl	sub_2036c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue

// @function 2036c   
sub_2036c:
	sub	sp, sp, #112
	stp	d9, d8, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4227072
	ldr	x0, [x8, #2936]
	adrp	x8, #4206592
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4206592
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4227072
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #4206592
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3850240
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	adrp	x8, #2359296
	ldr	d0, [x8, #1776]
	adr	x8, #348
	nop
	adrp	x9, #3854336
	add	x9, x9, #80
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	adrp	x8, #4206592
	ldr	x22, [x8, #744]  // sel imageWithActions:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	add	x2, sp, #8
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #112
	b	imp_objc_autoreleaseReturnValue

// @function 20488   
sub_20488:
	sub	sp, sp, #144
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x1
	adrp	x8, #3850240
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x20, x0
	adrp	x8, #2359296
	add	x8, x8, #2072
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #16]
	ldp	q0, q1, [x8, #32]
	stp	q0, q1, [sp, #48]
	adrp	x8, #2359296
	nop
	ldr	q0, [x8, #2208]
	str	q0, [sp]
	add	x1, sp, #16
	mov	x2, sp
	mov	w3, #2
	bl	imp_CGGradientCreateWithColorComponents
	mov	x21, x0
	fmov	d0, #5.00000000
	fmov	d2, xzr
	mov	x0, x19
	mov	x1, x21
	mov	v1.16b, v0.16b
	mov	v3.16b, v0.16b
	mov	v4.16b, v0.16b
	mov	v5.16b, v0.16b
	mov	w2, #0
	bl	imp_CGContextDrawRadialGradient
	mov	x0, x21
	bl	imp_CGGradientRelease
	mov	x0, x20
	bl	imp_CGColorSpaceRelease
	ldur	x8, [x29, #-40]
	adrp	x9, #3850240
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L20558
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	add	sp, sp, #144
	ret
L20558:
	bl	imp___stack_chk_fail

// @function 2055c   
sub_2055c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x8, x1
	ldr	x19, [x0, #32]
	adrp	x9, #4206592
	ldr	x1, [x9, #2224]  // sel CGContext
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x1, x0
	ldr	x2, [x19, #16]
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2

// @function 20598   
sub_20598:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x22, x0
	adrp	x24, #4227072
	ldr	x0, [x24, #3200]
	adrp	x8, #4206592
	ldr	x20, [x8, #2232]  // sel bezierPath
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4206592
	ldr	x21, [x8, #2240]  // sel moveToPoint:
	fmov	d8, #2.00000000
	fmov	d9, #12.00000000
	mov	x1, x21
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x23, [x8, #2248]  // sel addCurveToPoint:controlPoint1:controlPoint2:
	fmov	d3, #5.00000000
	fmov	d4, #6.00000000
	mov	x0, x19
	mov	x1, x23
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v8.16b
	mov	v5.16b, v8.16b
	bl	imp_objc_msgSend
	fmov	d3, #8.00000000
	mov	x0, x19
	mov	x1, x23
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v9.16b
	mov	v4.16b, v3.16b
	mov	v5.16b, v9.16b
	bl	imp_objc_msgSend
	ldr	x0, [x22, #32]
	adrp	x8, #4206592
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x1, [x8, #2264]  // sel fill
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4227072
	ldr	x0, [x8, #2696]
	adrp	x8, #4206592
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2359296
	ldr	d1, [x8, #1840]
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4206592
	ldr	x1, [x8, #2272]  // sel setStroke
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x24, #3200]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, #3.00000000
	fmov	d1, #11.00000000
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x1, [x8, #2280]  // sel addLineToPoint:
	fmov	d0, #10.00000000
	fmov	d1, #4.00000000
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	adrp	x8, #2359296
	ldr	d0, [x8, #1568]
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x1, [x8, #2296]  // sel stroke
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release

// @function 20734   
sub_20734:
	sub	sp, sp, #144
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x1
	adrp	x8, #3850240
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x20, x0
	adrp	x8, #2359296
	add	x8, x8, #2136
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #16]
	ldp	q0, q1, [x8, #32]
	stp	q0, q1, [sp, #48]
	adrp	x8, #2359296
	nop
	ldr	q0, [x8, #2224]
	str	q0, [sp]
	add	x1, sp, #16
	mov	x2, sp
	mov	w3, #2
	bl	imp_CGGradientCreateWithColorComponents
	mov	x21, x0
	fmov	d0, #1.00000000
	fmov	d3, #14.00000000
	fmov	d1, xzr
	mov	x0, x19
	mov	x1, x21
	mov	v2.16b, v0.16b
	mov	w2, #0
	bl	imp_CGContextDrawLinearGradient
	mov	x0, x21
	bl	imp_CGGradientRelease
	mov	x0, x20
	bl	imp_CGColorSpaceRelease
	ldur	x8, [x29, #-40]
	adrp	x9, #3850240
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L207fc
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	add	sp, sp, #144
	ret
L207fc:
	bl	imp___stack_chk_fail

// @function 20800   
sub_20800:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x23, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x27, #4247552
	ldr	x1, [x27, #1096]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x28, #4227072
	ldr	x0, [x28, #2568]
	adrp	x8, #4202496
	ldr	x24, [x8, #2720]  // sel shared
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4202496
	ldr	x25, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3952640  // str "particles.kind"
	add	x2, x2, #2400
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x26, #5
	csel	x22, x26, xzr, lo
	ldr	x0, [x28, #2568]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x2, #3952640  // str "particles.where"
	add	x2, x2, #2432
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	cmp	x25, #4
	csel	x24, x25, xzr, lo
	cmp	x22, #1
	b.lt	L209cc
	adrp	x8, #4206592
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L209cc
	cbz	x24, L20924
	cmp	x24, #1
	b.ne	L2092c
	cbz	w23, L20924
	bl	imp_objc_release
	b	L209cc
L20924:
	bl	imp_objc_release
	b	L2093c
L2092c:
	bl	imp_objc_release
	cmp	x24, #2
	b.ne	L209cc
	tbz	w23, #0, L209cc
L2093c:
	cbnz	x21, L20998
	adrp	x8, #4227072
	ldr	x0, [x8, #3208]
	bl	imp_objc_alloc
	mov	x21, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #4202496
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #3024]  // sel setAutoresizingMask:
	mov	w2, #18
	bl	imp_objc_msgSend
	ldr	x1, [x27, #1096]
	mov	x0, x19
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L20998:
	adrp	x8, #4206592
	ldr	x1, [x8, #2304]  // sel kind
	mov	x0, x21
	bl	imp_objc_msgSend
	cmp	x22, #4
	b.eq	L209f4
	cmp	x0, x22
	b.ne	L209f4
	adrp	x8, #4206592
	ldr	x1, [x8, #2056]  // sel applyTuning
	mov	x0, x21
	bl	imp_objc_msgSend
	b	L20a08
L209cc:
	adrp	x8, #4206592
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x1, [x27, #1096]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L20a98
L209f4:
	adrp	x8, #4206592
	ldr	x1, [x8, #2312]  // sel setKind:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
L20a08:
	adrp	x8, #4206592
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cmp	x22, x20
	b.eq	L20a3c
	adrp	x8, #4202496
	ldr	x1, [x8, #3032]  // sel addSubview:
	b	L20a8c
L20a3c:
	adrp	x8, #4206592
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4206592
	ldr	x1, [x8, #1448]  // sel lastObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, x21
	b.eq	L20a98
	adrp	x8, #4206592
	ldr	x1, [x8, #1848]  // sel bringSubviewToFront:
L20a8c:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
L20a98:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_release

// @function 20ac8   
sub_20ac8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x22, #4247552
	ldr	x20, [x22, #1096]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4206592
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	ldr	x1, [x22, #1096]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 20b40   
sub_20b40:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x19, #4206592
	ldr	x26, [x19, #1600]  // sel parentViewController
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L20c8c
	adrp	x8, #4202496
	ldr	x22, [x8, #2928]  // sel class
	nop
	ldr	x23, [x8, #2936]
	ldr	x25, [x19, #1600]
	mov	x21, x27
	str	x27, [sp, #8]
	mov	x20, x27
L20bac:
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4227072
	ldr	x0, [x8, #3008]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	cbnz	w0, L20c98
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4227072
	ldr	x0, [x8, #3016]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w19, #0, L20cb0
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x21, x20
	mov	x26, x25
	cbnz	x0, L20bac
	mov	x21, x20
	b	L20ca0
L20c8c:
	mov	x20, x27
	mov	x21, x27
	b	L20ca4
L20c98:
	mov	x0, x27
	bl	imp_objc_release
L20ca0:
	ldr	x27, [sp, #8]
L20ca4:
	mov	x0, x24
	bl	imp_objc_release
	b	L20cb4
L20cb0:
	ldr	x27, [sp, #8]
L20cb4:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_autorelease
	mov	x0, x20
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	ret

// @function 20ce8   
sub_20ce8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4263936
	ldr	x8, [x8, #3464]
	cmn	x8, #1
	b.ne	L20df8
L20d10:
	bl	sub_21344
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4206592
	ldr	x21, [x8, #2320]  // sel URLByAppendingPathComponent:isDirectory:
	adrp	x2, #3952640  // str "skytok"
	add	x2, x2, #2496
	mov	x1, x21
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4202496
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L20d84
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L20d8c
L20d84:
	mov	x0, x20
	bl	imp_objc_retain
L20d8c:
	mov	x21, x0
	adrp	x8, #4227072
	ldr	x0, [x8, #2776]
	adrp	x8, #4202496
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4206592
	ldr	x1, [x8, #2336]  // sel createDirectoryAtURL:withIntermediateDirectories:attributes:error:
	mov	x2, x21
	mov	w3, #1
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
L20df8:
	adrp	x0, #4263936
	add	x0, x0, #3464
	adrp	x1, #3854336
	add	x1, x1, #192
	bl	imp_dispatch_once
	b	L20d10

// @function 20e10   
sub_20e10:
	sub	sp, sp, #448
	stp	x28, x27, [sp, #352]
	stp	x26, x25, [sp, #368]
	stp	x24, x23, [sp, #384]
	stp	x22, x21, [sp, #400]
	stp	x20, x19, [sp, #416]
	stp	x29, x30, [sp, #432]
	add	x29, sp, #432
	adrp	x8, #3850240
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #4227072
	ldr	x0, [x8, #2776]
	adrp	x8, #4202496
	ldr	x1, [x8, #3864]  // sel defaultManager
	str	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_21344
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4206592
	ldr	x22, [x8, #2320]  // sel URLByAppendingPathComponent:isDirectory:
	adrp	x2, #3952640  // str "skytok"
	add	x2, x2, #2496
	mov	x1, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4206592
	ldr	x1, [x8, #2336]  // sel createDirectoryAtURL:withIntermediateDirectories:attributes:error:
	mov	x0, x21
	mov	x2, x23
	mov	w3, #1
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x28, [x8, #1960]  // sel URLByAppendingPathComponent:
	adrp	x2, #3952640  // str ".layout2"
	add	x2, x2, #2528
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4206592
	ldr	x1, [x8, #2000]  // sel path
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4206592
	ldr	x1, [x8, #2008]  // sel fileExistsAtPath:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w24, #0, L21244
	adrp	x2, #3952640  // str "CLDFonts"
	add	x2, x2, #2560
	mov	x0, x20
	mov	x1, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x2, #3952640  // str "fonts"
	add	x2, x2, #2592
	mov	x0, x23
	mov	x1, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	mov	x1, x19
	mov	x2, #0
	bl	sub_213d0
	str	x0, [sp, #56]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	sub_21734
	adrp	x2, #3952640  // str "CLDKonata"
	add	x2, x2, #2624
	mov	x0, x20
	mov	x1, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	adrp	x2, #3952640  // str "konata"
	add	x2, x2, #2656
	mov	x0, x23
	mov	x1, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #64]
	mov	x1, x19
	mov	x2, #0
	bl	sub_213d0
	str	x0, [sp, #8]
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	sub_21734
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	adrp	x8, #3948544  // str "skytok-report.txt"
	add	x8, x8, #2688
	stp	q0, q0, [sp, #80]
	adrp	x9, #3948544  // str "skytok-log.txt"
	add	x9, x9, #2720
	adrp	x10, #3948544  // str "skytok-ui.txt"
	add	x10, x10, #2752
	stp	x8, x9, [sp, #184]
	str	x10, [sp, #200]
	adrp	x8, #4222976
	ldr	x0, [x8, #2592]
	adrp	x8, #4198400
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #184
	str	x1, [sp, #48]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4198400
	ldr	x19, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #208
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	stp	x24, x26, [sp, #16]
	stp	x20, x22, [sp, #32]
	cbz	x0, L21110
	ldr	x8, [sp, #96]
	ldr	x22, [x8]
L21080:
	mov	x20, #0
	adrp	x8, #4202496
	ldr	x27, [x8, #2328]  // sel removeItemAtURL:error:
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L21094:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L210ac
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L210ac:
	ldr	x8, [sp, #88]
	ldr	x2, [x8, x20, lsl #3]
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	mov	x1, x27
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x26, x20
	b.ne	L21094
	add	x2, sp, #80
	add	x3, sp, #208
	mov	x0, x25
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L21080
L21110:
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #4222976
	ldr	x19, [x8, #3216]
	adrp	x8, #3948544  // str "fonts"
	add	x9, x8, #2592
	nop
	add	x8, x8, #2656
	stp	x9, x8, [sp, #152]
	adrp	x8, #3948544  // str "import"
	add	x9, x8, #2784
	nop
	add	x8, x8, #2528
	stp	x9, x8, [sp, #168]
	adrp	x8, #4222976
	ldr	x0, [x8, #2592]
	add	x2, sp, #152
	ldr	x1, [sp, #48]
	mov	w3, #4
	bl	imp_objc_msgSend
	ldp	x20, x22, [sp, #32]
	ldp	x27, x26, [sp, #16]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #2344]  // sel setWithArray:
	mov	x0, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x2, #3948544  // str "import"
	add	x2, x2, #2784
	mov	x0, x23
	mov	x1, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x23
	mov	x1, x24
	mov	x2, x19
	bl	sub_213d0
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4202496
	ldr	x1, [x8, #2352]  // sel writeToURL:atomically:encoding:error:
	adrp	x0, #3948544  // str "2"
	add	x0, x0, #2816
	mov	x2, x26
	mov	w3, #1
	mov	w4, #4
	mov	x5, #0
	bl	imp_objc_msgSend
	ldr	x8, [sp, #56]
	ldr	x9, [sp, #8]
	add	x8, x9, x8
	add	x8, x8, x25
	adrp	x9, #4222976
	ldr	x0, [x9, #2560]
	adrp	x9, #4198400
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #3948544  // str "files: tidied Documents/skytok (moved %lu item(s))"
	add	x2, x2, #2848
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L21244:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x19, [sp, #72]
	adrp	x20, #4222976
L2126c:
	ldr	x0, [x20, #2776]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_21344
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #3948544  // str "skytok/hangs"
	add	x2, x2, #2464
	mov	x1, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #2328]  // sel removeItemAtURL:error:
	mov	x0, x19
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3846144
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2131c
	ldp	x29, x30, [sp, #432]
	ldp	x20, x19, [sp, #416]
	ldp	x22, x21, [sp, #400]
	ldp	x24, x23, [sp, #384]
	ldp	x26, x25, [sp, #368]
	ldp	x28, x27, [sp, #352]
	add	sp, sp, #448
	ret
L2131c:
	bl	imp___stack_chk_fail
	b	L21328
	b	L21328
L21328:
	ldr	x19, [sp, #72]
	adrp	x20, #4222976
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	adrp	x8, #4202496
	ldr	x22, [x8, #2320]  // sel URLByAppendingPathComponent:isDirectory:
	b	L2126c

// @function 21344   
sub_21344:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #4222976
	ldr	x0, [x8, #2776]
	adrp	x8, #4198400
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #2368]  // sel URLsForDirectory:inDomains:
	mov	w2, #9
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4198400
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 213d0   
sub_213d0:
	sub	sp, sp, #416
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x19, x2
	mov	x20, x1
	adrp	x8, #3846144
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #72]
	adrp	x8, #4222976
	ldr	x0, [x8, #2776]
	adrp	x8, #4198400
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #2000]  // sel path
	str	x21, [sp, #24]
	mov	x0, x21
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #512]  // sel contentsOfDirectoryAtPath:error:
	mov	x0, x20
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4198400
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L216a4
	adrp	x8, #4202496
	ldr	x1, [x8, #2336]  // sel createDirectoryAtURL:withIntermediateDirectories:attributes:error:
	str	x20, [sp, #64]
	mov	x0, x20
	str	x22, [sp, #48]
	mov	x2, x22
	mov	w3, #1
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	str	x21, [sp, #8]
	mov	x0, x21
	bl	imp_objc_retain
	adrp	x8, #4198400
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	add	x3, sp, #176
	str	x0, [sp, #104]
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L216b0
	mov	x28, x0
	str	xzr, [sp, #56]
	ldr	x8, [sp, #128]
	ldr	x21, [x8]
	ldr	x19, [sp, #72]
L21524:
	mov	x20, #0
	adrp	x8, #4202496
	ldr	x24, [x8, #608]  // sel lowercaseString
	adrp	x8, #4198400
	ldr	x22, [x8, #3928]  // sel containsObject:
	adrp	x8, #4202496
	ldr	x27, [x8, #1960]  // sel URLByAppendingPathComponent:
	nop
	ldr	x8, [x8, #2008]
	stp	x8, x24, [sp, #80]
	adrp	x8, #4202496
	ldr	x8, [x8, #2360]  // sel moveItemAtURL:toURL:error:
	str	x8, [sp, #32]
	str	x22, [sp, #96]
L2155c:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L21574
	ldr	x0, [sp, #104]
	bl	imp_objc_enumerationMutation
L21574:
	ldr	x8, [sp, #120]
	ldr	x23, [x8, x20, lsl #3]
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	tbnz	w26, #0, L21674
	mov	x24, x28
	mov	x28, x21
	ldr	x0, [sp, #48]
	mov	x1, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x21, [sp, #64]
	mov	x0, x21
	ldr	x1, [sp, #80]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
	tbnz	w22, #0, L2165c
	ldr	x0, [sp, #24]
	mov	x1, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	ldr	x1, [sp, #32]
	mov	x2, x22
	mov	x3, x25
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	x8, [sp, #56]
	add	x8, x8, x23
	str	x8, [sp, #56]
L2165c:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x19, [sp, #72]
	mov	x21, x28
	mov	x28, x24
	ldp	x24, x22, [sp, #88]
L21674:
	add	x20, x20, #1
	cmp	x20, x28
	b.lo	L2155c
	add	x2, sp, #112
	add	x3, sp, #176
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, L21524
	b	L216b8
L216a4:
	mov	x23, #0
	ldr	x19, [sp, #72]
	b	L216cc
L216b0:
	str	xzr, [sp, #56]
	ldr	x19, [sp, #72]
L216b8:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldp	x23, x20, [sp, #56]
	ldr	x21, [sp, #8]
	ldr	x22, [sp, #48]
L216cc:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3846144
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L21730
	mov	x0, x23
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	add	sp, sp, #416
	ret
L21730:
	bl	imp___stack_chk_fail

// @function 21734   
sub_21734:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #4222976
	ldr	x0, [x24, #2776]
	adrp	x8, #4198400
	ldr	x20, [x8, #3864]  // sel defaultManager
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #2000]  // sel path
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #512]  // sel contentsOfDirectoryAtPath:error:
	mov	x0, x22
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x21, L21810
	adrp	x8, #4198400
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x21
	bl	imp_objc_msgSend
	cbnz	x0, L21810
	ldr	x0, [x24, #2776]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #2328]  // sel removeItemAtURL:error:
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L21810:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 22690   
sub_22690:
	sub	sp, sp, #240
	stp	x28, x27, [sp, #144]
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	adrp	x8, #3842048
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	adrp	x8, #3948544  // str "frame:catears"
	add	x8, x8, #3488
	str	x8, [sp, #80]
	adrp	x0, #3948544  // str "\u0420\u0430\u043c\u043a\u0430 \u00ab\u041a\u043e\u0448\u0430\u0447\u044c\u0438 \u0443\u0448\u043a\u0438\u00bb"
	add	x0, x0, #3520
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	str	x0, [sp, #88]
	adrp	x20, #4218880
	ldr	x0, [x20, #2592]
	adrp	x8, #4194304
	ldr	x22, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	x1, x22
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp]
	str	x0, [sp, #96]
	adrp	x8, #3948544  // str "frame:catears2"
	add	x8, x8, #3552
	str	x8, [sp, #64]
	adrp	x0, #3948544  // str "\u0420\u0430\u043c\u043a\u0430 \u00ab\u041a\u043e\u0448\u0430\u0447\u044c\u0438 \u0443\u0448\u043a\u0438 \u00b7 \u0442\u0451\u043c\u043d\u044b\u0435\u00bb"
	add	x0, x0, #3584
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #72]
	ldr	x0, [x20, #2592]
	add	x2, sp, #64
	mov	x1, x22
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #104]
	adrp	x8, #3948544  // str "frame:tilkayo"
	add	x8, x8, #3616
	str	x8, [sp, #48]
	adrp	x0, #3948544  // str "\u0420\u0430\u043c\u043a\u0430 \u00ab\u0422\u0438\u043b\u044c\u043a\u0430\u0439\u043e-\u043a\u043e\u043d\u0430\u0442\u0430\u00bb"
	add	x0, x0, #3648
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #56]
	ldr	x0, [x20, #2592]
	add	x2, sp, #48
	mov	x1, x22
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #112]
	adrp	x8, #3948544  // str "frame:lace"
	add	x8, x8, #3680
	str	x8, [sp, #32]
	adrp	x0, #3948544  // str "\u0420\u0430\u043c\u043a\u0430 \u00ab\u041a\u0440\u0443\u0436\u0435\u0432\u043e\u00bb"
	add	x0, x0, #3712
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #40]
	ldr	x0, [x20, #2592]
	add	x2, sp, #32
	mov	x1, x22
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #120]
	adrp	x8, #3944448  // str "nickgrad"
	add	x8, x8, #3680
	str	x8, [sp, #16]
	adrp	x0, #3948544  // str "\u0421\u0432\u043e\u0439 \u0433\u0440\u0430\u0434\u0438\u0435\u043d\u0442 \u043d\u0438\u043a\u0430 \u0431\u0435\u0437 \u0437\u043d\u0430\u0447\u043a\u0430"
	add	x0, x0, #3744
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #24]
	ldr	x0, [x20, #2592]
	add	x2, sp, #16
	mov	x1, x22
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #128]
	ldr	x0, [x20, #2592]
	add	x2, sp, #96
	mov	x1, x22
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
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
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #3842048
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L228f4
	mov	x0, x22
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	add	sp, sp, #240
	b	imp_objc_autoreleaseReturnValue
L228f4:
	bl	imp___stack_chk_fail

// @function 24774   
sub_24774:
	sub	sp, sp, #80
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	cbz	x0, L247f0
	adrp	x8, #4190208
	ldr	x1, [x8, #3640]  // sel timeIntervalSinceNow
	bl	imp_objc_msgSend
	fneg	d0, d0
	fmov	d1, xzr
	fmaxnm	d8, d0, d1
	adrp	x8, #2342912
	ldr	d10, [x8, #2256]
	fcmp	d8, d10
	b.pl	L247f8
	adrp	x8, #4210688
	ldr	x20, [x8, #2632]
	adrp	x0, #3940352  // str "%ld \u043c\u0438\u043d."
	add	x0, x0, #3776
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x8, #4633641066610819072
	fmov	d0, x8
	fdiv	d0, d8, d0
	fmov	d1, #1.00000000
	fmaxnm	d0, d0, d1
	b	L24888
L247f0:
	mov	x20, #0
	b	L248b4
L247f8:
	adrp	x8, #2342912
	ldr	d9, [x8, #1816]
	adrp	x8, #4210688
	fcmp	d8, d9
	b.pl	L24830
	ldr	x20, [x8, #2632]
	adrp	x0, #3940352  // str "%ld \u0447."
	add	x0, x0, #3808
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fdiv	d0, d8, d10
	b	L24888
L24830:
	ldr	x20, [x8, #2632]
	adrp	x8, #2342912
	ldr	d0, [x8, #2264]
	fcmp	d8, d0
	b.pl	L24864
	adrp	x0, #3940352  // str "%ld \u0434\u043d."
	add	x0, x0, #3840
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fdiv	d0, d8, d9
	b	L24888
L24864:
	adrp	x0, #3940352  // str "%ld \u043c\u0435\u0441."
	add	x0, x0, #3872
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2342912
	ldr	d0, [x8, #2272]
	fdiv	d0, d8, d0
L24888:
	fcvtzs	x8, d0
	adrp	x9, #4190208
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
L248b4:
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue

// @function 24aec   
sub_24aec:
	ret

// @function 25070   
sub_25070:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #4206592
	ldr	x21, [x8, #2736]
	adrp	x8, #4182016
	ldr	x22, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	mov	x0, x1
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4182016
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4182016
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L251fc
	add	x20, x20, #32
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L251fc
	adrp	x8, #4206592
	ldr	x0, [x8, #2928]
	adrp	x8, #4182016
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2408]  // sel uid
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x24, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #192]  // sel name
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2816]  // sel setBadge:granted:forUID:name:nick:note:
	adrp	x2, #3936256  // str "idea"
	add	x2, x2, #320
	mov	x0, x21
	mov	w3, #1
	mov	x4, x23
	mov	x5, x25
	mov	x6, #0
	mov	x7, x19
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2784]  // sel notify
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L251fc:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 25a04   
sub_25a04:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x1
	mov	x20, x0
	cmp	x1, #1
	b.hi	L25a50
	add	x0, x20, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	ldr	x2, [x20, #32]
	adrp	x8, #4186112
	ldr	x1, [x8, #2856]  // sel editCustom:field:
	mov	x3, x21
	bl	imp_objc_msgSend
	b	L25b9c
L25a50:
	cmp	x21, #3
	b.eq	L25aa8
	cmp	x21, #2
	b.ne	L25bb8
	add	x0, x20, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	ldr	x0, [x20, #32]
	adrp	x8, #4186112
	ldr	x1, [x8, #2464]  // sel bid
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2864]  // sel pickPictureFor:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	L25b9c
L25aa8:
	adrp	x8, #4206592
	ldr	x0, [x8, #2928]
	adrp	x8, #4182016
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, #32]
	adrp	x8, #4186112
	ldr	x1, [x8, #2464]  // sel bid
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x20, x20, #40
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2408]  // sel uid
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x24, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #192]  // sel name
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2808]  // sel setBadge:granted:forUID:name:nick:
	mov	x0, x19
	mov	x2, x21
	mov	w3, #0
	mov	x4, x23
	mov	x5, x25
	mov	x6, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2784]  // sel notify
	bl	imp_objc_msgSend
L25b9c:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release
L25bb8:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function 25bd0   
sub_25bd0:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	add	x22, x0, #32
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2408]  // sel uid
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3829760
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2338816
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #120
	nop
	adrp	x9, #3833856
	add	x9, x9, #384
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x20, x8, #32
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_copyWeak
	add	x1, sp, #8
	mov	x0, x21
	bl	sub_21c37c
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 25c9c   
sub_25c9c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	add	x20, x0, #32
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2896]  // sel report:msg:
	mov	x2, x19
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 25cfc   
sub_25cfc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4206592
	ldr	x0, [x8, #2928]
	adrp	x8, #4182016
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x19, x19, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2408]  // sel uid
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2912]  // sel removeUID:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #4186112
	ldr	x20, [x8, #2528]  // sel changed
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, L25df4
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x0, #16]
	blr	x8
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L25df4:
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2920]  // sel navigationController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2928]  // sel popViewControllerAnimated:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 26108   
sub_26108:
	sub	sp, sp, #128
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x21, x1
	mov	x20, x0
	adrp	x8, #3825664
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4202496
	ldr	x0, [x8, #3240]
	adrp	x8, #4177920
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x22, x0
	cmp	w21, #0
	mov	w8, #2
	csel	x2, xzr, x8, ne
	adrp	x8, #4182016
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w21, #0, L26284
	adrp	x8, #4202496
	ldr	x23, [x8, #2728]
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x0, #3932160  // str "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c"
	add	x0, x0, #192
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3932160  // str "\u041e\u043a"
	add	x0, x0, #224
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #16]
	adrp	x27, #4202496
	ldr	x0, [x27, #2592]
	adrp	x8, #4177920
	ldr	x25, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #16
	mov	x1, x25
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3932160  // str "xmark"
	add	x8, x8, #288
	str	x8, [sp, #8]
	ldr	x0, [x27, #2592]
	add	x2, sp, #8
	mov	x1, x25
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4182016
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #3829760
	add	x8, x8, #432
	str	x8, [sp]
	mov	x0, x23
	mov	x2, x21
	mov	x3, x22
	mov	x4, x19
	mov	x5, x26
	mov	x6, x25
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L26284:
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #4182016
	ldr	x1, [x8, #2784]  // sel notify
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3825664
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L262e4
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	add	sp, sp, #128
	ret
L262e4:
	bl	imp___stack_chk_fail

// @function 262e8   
sub_262e8:
	ret

// @function 262ec   
sub_262ec:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	add	x20, x0, #40
	mov	x0, x1
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #4182016
	ldr	x1, [x8, #2408]  // sel uid
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldrb	w3, [x19, #48]
	ldr	x4, [x19, #32]
	mov	w1, #1
	mov	x2, x21
	bl	sub_21b8a8
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 2636c   
sub_2636c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	add	x0, x0, #32
	ldr	x1, [x1, #32]
	mov	w2, #7
	bl	imp__Block_object_assign
	add	x1, x19, #40
	add	x0, x20, #40
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 265dc   
sub_265dc:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4202496
	ldr	x0, [x8, #2736]
	adrp	x8, #4177920
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	add	x22, x21, #40
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	cbz	x0, L266e0
	mov	x23, x0
	ldr	x8, [x21, #48]
	cbz	x8, L2667c
	mov	x0, x23
	bl	imp_objc_release
	b	L2669c
L2667c:
	adrp	x8, #4177920
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x24, L266e0
L2669c:
	ldr	x8, [x21, #48]
	stp	x20, x19, [sp, #8]
	cbz	x8, L266ec
	ldr	x0, [x21, #32]
	adrp	x8, #4182016
	ldr	x1, [x8, #2504]  // sel title
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x8, [x21, #48]
	cmp	x8, #1
	b.ne	L266f8
	mov	x0, x20
	bl	imp_objc_retain
	mov	x24, x0
	b	L26734
L266e0:
	mov	x0, x20
	bl	imp_objc_release
	b	L268ac
L266ec:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
L266f8:
	ldr	x0, [x21, #32]
	adrp	x8, #4182016
	ldr	x1, [x8, #2664]  // sel desc
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3919872  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
L26734:
	adrp	x8, #4202496
	ldr	x0, [x8, #2928]
	adrp	x8, #4177920
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [x21, #32]
	adrp	x8, #4182016
	ldr	x25, [x8, #2464]  // sel bid
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x28, x0
	adrp	x8, #4182016
	ldr	x20, [x8, #2408]  // sel uid
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4182016
	ldr	x1, [x8, #2936]  // sel setCustomBadge:title:desc:forUID:
	mov	x0, x26
	mov	x2, x27
	mov	x3, x23
	mov	x4, x24
	mov	x5, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x26, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x21, #32]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3825664
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	adrp	x8, #2334720
	ldr	d0, [x8, #1600]
	str	d0, [sp, #32]
	adr	x8, #192
	nop
	adrp	x9, #3829760
	add	x9, x9, #384
	stp	x8, x9, [sp, #40]
	add	x8, sp, #24
	add	x21, x8, #32
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_copyWeak
	add	x5, sp, #24
	mov	x0, x27
	mov	x1, x25
	mov	x2, x23
	mov	x3, x24
	mov	x4, #0
	bl	sub_21c028
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x19, [sp, #16]
L268ac:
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
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 268ec   
sub_268ec:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	add	x20, x0, #32
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #4182016
	ldr	x1, [x8, #2896]  // sel report:msg:
	mov	x2, x19
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 26b48   
sub_26b48:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x1
	add	x19, x0, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L26b9c
	cbz	x20, L26bb4
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #4182016
	ldr	x1, [x8, #2952]  // sel createCustomFilled
	bl	imp_objc_msgSend
	b	L26cec
L26b9c:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret
L26bb4:
	adrp	x8, #4202496
	ldr	x0, [x8, #2928]
	adrp	x8, #4177920
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3932160  // str "\u0421\u0432\u043e\u0439 \u0431\u0435\u0439\u0434\u0436"
	add	x0, x0, #1152
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x23, x0
	adrp	x8, #4182016
	ldr	x1, [x8, #2408]  // sel uid
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x25, x0
	adrp	x8, #4182016
	ldr	x1, [x8, #192]  // sel name
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4182016
	ldr	x1, [x8, #2944]  // sel createCustomBadgeTitled:desc:forUID:name:nick:
	adrp	x3, #3919872  // str ""
	add	x3, x3, #2368
	mov	x0, x20
	mov	x2, x21
	mov	x4, x24
	mov	x5, x26
	mov	x6, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cmp	x22, #0
	cset	w20, ne
	adrp	x0, #3932160  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0432\u044b\u0434\u0430\u0442\u044c \u0431\u0435\u0439\u0434\u0436"
	add	x0, x0, #1184
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4182016
	ldr	x1, [x8, #2896]  // sel report:msg:
	mov	x0, x19
	mov	x2, x20
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L26cec:
	mov	x0, x22
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 26e2c   
sub_26e2c:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4202496
	ldr	x0, [x8, #2736]
	adrp	x8, #4177920
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4177920
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L26fac
	add	x22, x20, #32
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L26fac
	adrp	x8, #4202496
	ldr	x26, [x8, #2728]
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x0, #3932160  // str "\u041e\u043f\u0438\u0441\u0430\u043d\u0438\u0435"
	add	x0, x0, #448
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #3932160  // str "\u0437\u0430 \u0447\u0442\u043e \u0432\u044b\u0434\u0430\u043d"
	add	x0, x0, #960
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3825664
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2334720
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #200
	nop
	adrp	x9, #3829760
	add	x9, x9, #608
	stp	x8, x9, [sp, #16]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #32]
	mov	x8, sp
	add	x25, x8, #40
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_copyWeak
	adrp	x8, #4177920
	ldr	x1, [x8, #3696]  // sel showTextFieldFrom:title:placeholder:text:onDone:
	mov	x6, sp
	mov	x0, x26
	mov	x2, x20
	mov	x3, x23
	mov	x4, x24
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #32]
	bl	imp_objc_release
L26fac:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 26ff0   
sub_26ff0:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #4198400
	ldr	x20, [x8, #2928]
	adrp	x8, #4173824
	ldr	x22, [x8, #2720]  // sel shared
	mov	x0, x1
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x23, [x19, #32]
	add	x19, x19, #40
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #2408]  // sel uid
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x25, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #192]  // sel name
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #2944]  // sel createCustomBadgeTitled:desc:forUID:name:nick:
	mov	x0, x20
	mov	x2, x23
	mov	x3, x21
	mov	x4, x24
	mov	x5, x26
	mov	x6, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #2784]  // sel notify
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	cbz	x23, L27138
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #2864]  // sel pickPictureFor:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L27138:
	mov	x0, x23
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 27234   
sub_27234:
	sub	sp, sp, #144
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L2736c
	add	x24, x21, #40
	mov	x0, x24
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L2736c
	adrp	x8, #4198400
	ldr	x0, [x8, #2928]
	adrp	x8, #4173824
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x26, [x21, #32]
	mov	x0, x24
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #2408]  // sel uid
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3821568
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2330624
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #204
	nop
	adrp	x9, #3825664
	add	x9, x9, #688
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x23, x8, #48
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_copyWeak
	ldr	x0, [x21, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x2, x0
	str	x0, [sp, #48]
	adrp	x8, #4177920
	ldr	x1, [x8, #2976]  // sel setImage:forCustomBadge:uid:done:
	add	x5, sp, #8
	mov	x0, x20
	mov	x3, x26
	mov	x4, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
L2736c:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	add	sp, sp, #144
	ret
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 273a8   
sub_273a8:
	sub	sp, sp, #416
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x24, x1
	mov	x21, x0
	adrp	x8, #3821568
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	str	x0, [sp, #32]
	cbz	w24, L27570
	str	w24, [sp, #28]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	adrp	x8, #4198400
	ldr	x0, [x8, #2928]
	adrp	x8, #4173824
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x21, [sp, #48]
	add	x0, x21, #48
	str	x0, [sp, #16]
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #2408]  // sel uid
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #2960]  // sel customDefsForUID:
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4173824
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	add	x3, sp, #176
	mov	x0, x25
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L27578
	mov	x27, x0
	mov	x22, #0
	ldr	x8, [sp, #112]
	ldr	x26, [x8]
L274bc:
	mov	x21, #0
	adrp	x8, #4177920
	ldr	x28, [x8, #2464]  // sel bid
	adrp	x8, #4173824
	ldr	x19, [x8, #3512]  // sel isEqualToString:
L274d0:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L274e8
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L274e8:
	ldr	x8, [sp, #104]
	ldr	x23, [x8, x21, lsl #3]
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x8, [sp, #48]
	ldr	x2, [x8, #32]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w20, L27540
	mov	x0, x23
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x20
L27540:
	add	x21, x21, #1
	cmp	x21, x27
	b.lo	L274d0
	add	x2, sp, #96
	add	x3, sp, #176
	mov	x0, x25
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, L274bc
	b	L2757c
L27570:
	mov	w19, #2
	b	L27744
L27578:
	mov	x22, #0
L2757c:
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #4198400
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x8, #4198400
	ldr	x0, [x8, #2936]
	adrp	x8, #4177920
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	x8, #4636455816377925632
	fmov	d0, x8
	mov	x0, x19
	mov	v1.16b, v0.16b
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3821568
	ldr	x8, [x8, #760]
	str	x8, [sp, #56]
	adrp	x8, #2330624
	ldr	d0, [x8, #1776]
	adr	x8, #812
	nop
	str	d0, [sp, #64]
	adrp	x9, #3825664
	add	x9, x9, #80
	stp	x8, x9, [sp, #72]
	ldr	x19, [sp, #48]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	str	x0, [sp, #88]
	adrp	x8, #4177920
	ldr	x1, [x8, #2968]  // sel PNGDataWithActions:
	add	x2, sp, #56
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [sp, #16]
	bl	imp_objc_loadWeakRetained
	mov	x23, x0
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x19, [x19, #32]
	adrp	x8, #4177920
	ldr	x1, [x8, #2504]  // sel title
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L2768c
	mov	w21, #0
	mov	x28, x27
	b	L276a8
L2768c:
	adrp	x0, #3928064  // str "\u0421\u0432\u043e\u0439 \u0431\u0435\u0439\u0434\u0436"
	add	x0, x0, #1152
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	w21, #1
L276a8:
	adrp	x8, #4177920
	ldr	x1, [x8, #2664]  // sel desc
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3915776  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x3, x8, x0, eq
	mov	x0, x24
	mov	x1, x19
	mov	x2, x28
	mov	x4, x26
	mov	x5, #0
	bl	sub_21c028
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L27700
	mov	x0, x28
	bl	imp_objc_release
L27700:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x19, #0
	ldr	w24, [sp, #28]
	ldr	x21, [sp, #48]
L27744:
	adrp	x8, #4198400
	ldr	x0, [x8, #3240]
	adrp	x8, #4173824
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4198400
	ldr	x23, [x8, #2728]
	add	x21, x21, #48
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	cbz	w24, L277b0
	adrp	x0, #3919872  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x20, x0
	mov	w28, #0
	mov	w8, #1
	str	w8, [sp, #48]
	b	L277c8
L277b0:
	adrp	x0, #3928064  // str "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c"
	add	x0, x0, #192
	bl	sub_38ac0
	mov	x20, x0
	str	wzr, [sp, #48]
	mov	w28, #1
L277c8:
	mov	x0, x20
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #3928064  // str "\u041e\u043a"
	add	x0, x0, #224
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #168]
	adrp	x27, #4198400
	ldr	x0, [x27, #2592]
	adrp	x8, #4173824
	ldr	x25, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #168
	mov	x1, x25
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3928064  // str "checkmark"
	add	x8, x8, #256
	str	x8, [sp, #160]
	ldr	x0, [x27, #2592]
	add	x2, sp, #160
	mov	x1, x25
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #3825664
	add	x8, x8, #656
	str	x8, [sp]
	mov	x0, x23
	mov	x2, x22
	mov	x3, x24
	ldr	x23, [sp, #32]
	mov	x4, x23
	mov	x5, x26
	mov	x6, x25
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	w28, L278a4
	mov	x0, x20
	bl	imp_objc_release
L278a4:
	ldr	w8, [sp, #48]
	cbz	w8, L278b4
	mov	x0, x20
	bl	imp_objc_release
L278b4:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #2784]  // sel notify
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3821568
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2791c
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	add	sp, sp, #416
	ret
L2791c:
	bl	imp___stack_chk_fail

// @function 27920   
sub_27920:
	ldr	x0, [x0, #32]
	adrp	x8, #4177920
	ldr	x1, [x8, #736]  // sel drawInRect:
	mov	x8, #4636455816377925632
	fmov	d2, x8
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v3.16b, v2.16b
	b	imp_objc_msgSend

// @function 27944   
sub_27944:
	ret

// @function 28124   
sub_28124:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	add	x19, x0, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #3096]  // sel refreshControl
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #3152]  // sel endRefreshing
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #4169728
	ldr	x1, [x8, #3448]  // sel reload
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 28758   
sub_28758:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	cbz	x0, L28830
	mov	x19, x0
	ldr	x8, [x20, #40]
	adrp	x9, #4198400
	ldrsw	x9, [x9, #1880]
	str	x8, [x0, x9]
	adrp	x8, #4194304
	ldr	x0, [x8, #2568]
	adrp	x8, #4169728
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4194304
	ldr	x0, [x8, #2576]
	ldr	x2, [x20, #40]
	adrp	x8, #4173824
	ldr	x1, [x8, #3160]  // sel numberWithUnsignedInteger:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4169728
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3923968  // str "admin.sort"
	add	x3, x3, #1280
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4173824
	ldr	x1, [x8, #3080]  // sel updateBarButtons
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4169728
	ldr	x1, [x8, #3448]  // sel reload
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
L28830:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 2969c   
sub_2969c:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x1
	mov	x21, x0
	ldr	x22, [x0, #32]
	adrp	x8, #4169728
	ldr	x23, [x8, #2632]  // sel nameForUID:
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x0, #0
	csel	x24, x20, x0, eq
	mov	x0, x24
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x21, #32]
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	csel	x0, x19, x0, eq
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4169728
	ldr	x1, [x8, #3304]  // sel localizedCaseInsensitiveCompare:
	mov	x0, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function 297a0   
sub_297a0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x1
	mov	x20, x0
	ldr	x21, [x0, #32]
	adrp	x8, #4169728
	ldr	x22, [x8, #3288]  // sel badgesForUID:
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4165632
	ldr	x21, [x8, #3520]  // sel count
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x20, #32]
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x24, x20
	mov	x8, #-1
	cneg	x8, x8, ls
	csel	x0, xzr, x8, eq
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 2c738   
sub_2c738:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x3
	mov	x20, x0
	adrp	x8, #4177920
	ldr	x21, [x8, #2928]
	adrp	x8, #4153344
	ldr	x22, [x8, #2720]  // sel shared
	mov	x0, x3
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x20, #32]
	adrp	x8, #4157440
	ldr	x1, [x8, #2912]  // sel removeUID:
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x20, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #3448]  // sel reload
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [x23, #16]
	mov	x0, x19
	mov	w1, #1
	blr	x8
	mov	x0, x23
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 2cd34   
sub_2cd34:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #3448]  // sel reload
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 2ce8c   
sub_2ce8c:
	sub	sp, sp, #208
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x21, x0
	adrp	x8, #3801088
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #4177920
	ldr	x0, [x24, #2928]
	adrp	x8, #4153344
	ldr	x22, [x8, #2720]  // sel shared
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3552]  // sel uidForUsername:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x20, L2cf78
	add	x0, x21, #32
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	ldr	x0, [x24, #2928]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #2632]  // sel nameForUID:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L2d110
	adrp	x8, #4157440
	ldr	x1, [x8, #3496]  // sel openUID:name:
	mov	x0, x21
	mov	x2, x20
	mov	x3, x23
	bl	imp_objc_msgSend
	b	L2d150
L2cf78:
	adrp	x8, #4177920
	ldr	x8, [x8, #2728]
	str	x8, [sp, #24]
	add	x26, x21, #32
	mov	x0, x26
	bl	imp_objc_loadWeakRetained
	str	x0, [sp, #16]
	adrp	x0, #3907584  // str "\u041d\u0435 \u043d\u0430\u0448\u0451\u043b \u0442\u0430\u043a\u043e\u0433\u043e \u044e\u0437\u0435\u0440\u043d\u0435\u0439\u043c\u0430"
	add	x0, x0, #2976
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	adrp	x0, #3907584  // str "\u0415\u0433\u043e \u0437\u043d\u0430\u0435\u0442 \u0442\u043e\u043b\u044c\u043a\u043e \u0442\u043e\u0442, \u0443 \u043a\u043e\u0433\u043e \u0441\u0442\u043e\u0438\u0442 SkyTok \u0438 \u043a\u0442\u043e \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u043b \u0435\u0433\u043e \u043d\u0435\u0434\u0430\u0432\u043d\u043e, \u0438\u043b\u0438 \u0442\u043e\u0442, \u0447\u0435\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0442\u044b \u043e\u0442\u043a\u0440\u044b\u043b \u0432 TikTok. \u041e\u0442\u043a\u0440\u043e\u0439 \u0435\u0433\u043e \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0438 \u0432\u0435\u0440\u043d\u0438\u0441\u044c \u0441\u044e\u0434\u0430 \u2014 \u043e\u043d \u0431\u0443\u0434\u0435\u0442 \u0432 \u00ab\u041f"
	add	x0, x0, #3008
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #3907584  // str "\u0412\u0432\u0435\u0441\u0442\u0438 UID"
	add	x0, x0, #3040
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #88]
	adrp	x0, #3907584  // str "\u041e\u043a"
	add	x0, x0, #224
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #96]
	adrp	x24, #4177920
	ldr	x0, [x24, #2592]
	adrp	x8, #4149248
	ldr	x21, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #88
	mov	x1, x21
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3899392  // str "number"
	add	x8, x8, #3360
	adrp	x9, #3903488  // str "checkmark"
	add	x9, x9, #256
	stp	x8, x9, [sp, #72]
	ldr	x0, [x24, #2592]
	add	x2, sp, #72
	mov	x1, x21
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3796992
	ldr	x8, [x8, #768]
	str	x8, [sp, #32]
	adrp	x8, #2306048
	ldr	d0, [x8, #1600]
	str	d0, [sp, #40]
	adr	x8, #344
	nop
	adrp	x9, #3801088
	add	x9, x9, #560
	stp	x8, x9, [sp, #48]
	add	x22, sp, #32
	add	x24, x22, #32
	mov	x0, x24
	mov	x1, x26
	ldr	x26, [sp, #8]
	bl	imp_objc_copyWeak
	adrp	x8, #4153344
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	str	x22, [sp]
	ldp	x22, x0, [sp, #16]
	mov	x2, x22
	mov	x3, x26
	mov	x4, x23
	mov	x5, x28
	mov	x6, x21
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	b	L2d168
L2d110:
	ldr	x0, [x24, #2928]
	adrp	x8, #4153344
	ldr	x1, [x8, #3560]  // sel normalizeUsername:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #3496]  // sel openUID:name:
	mov	x0, x21
	mov	x2, x20
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L2d150:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L2d168:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #3796992
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2d1b0
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	add	sp, sp, #208
	ret
L2d1b0:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2d1cc   
sub_2d1cc:
	cbz	x1, L2d1d4
	ret
L2d1d4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #3520]  // sel askUID
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 2d32c   
sub_2d32c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x2, x1
	mov	x20, x0
	adrp	x21, #4173824
	ldr	x0, [x21, #2928]
	adrp	x8, #4153344
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L2d3dc
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x0, [x21, #2928]
	adrp	x8, #4149248
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #2632]  // sel nameForUID:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #3496]  // sel openUID:name:
	mov	x0, x20
	mov	x2, x19
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L2d3dc:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 2d8cc   
sub_2d8cc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4173824
	ldr	x20, [x8, #2928]
	adrp	x8, #4149248
	ldr	x21, [x8, #2720]  // sel shared
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #3576]  // sel setServerURL:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #4149248
	ldr	x1, [x8, #3448]  // sel reload
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 2d960   
sub_2d960:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4173824
	ldr	x20, [x8, #2928]
	adrp	x8, #4149248
	ldr	x21, [x8, #2720]  // sel shared
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #3584]  // sel setPublishToken:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #4149248
	ldr	x1, [x8, #3448]  // sel reload
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 2d9f4   
sub_2d9f4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #4149248
	ldr	x1, [x8, #3448]  // sel reload
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 2da28   
sub_2da28:
	ret

// @function 2e19c   
sub_2e19c:
	ret

// @function 2e1a0   
sub_2e1a0:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	adrp	x8, #3792896
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	tbnz	x1, #63, L2e3d0
	mov	x27, x1
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #4145152
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, x27
	b.le	L2e3d0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	adrp	x8, #4145152
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #128
	stp	x1, x0, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #56]
	cbz	x0, L2e360
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	str	x8, [sp, #24]
L2e238:
	mov	x26, #0
	adrp	x8, #4145152
	ldr	x24, [x8, #2720]  // sel shared
	nop
	ldr	x9, [x8, #3632]
	adrp	x8, #4149248
	ldr	x8, [x8, #2632]  // sel nameForUID:
	stp	x8, x9, [sp, #40]
	adrp	x8, #4149248
	ldr	x8, [x8, #2808]  // sel setBadge:granted:forUID:name:nick:
	str	x8, [sp, #32]
L2e264:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	ldr	x9, [sp, #24]
	cmp	x8, x9
	b.eq	L2e280
	ldr	x0, [sp, #16]
	bl	imp_objc_enumerationMutation
L2e280:
	ldr	x8, [sp, #72]
	ldr	x28, [x8, x26, lsl #3]
	adrp	x23, #4169728
	ldr	x0, [x23, #2928]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, #32]
	ldr	x1, [sp, #48]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldrb	w20, [x19, #56]
	ldr	x0, [x23, #2928]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #40]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	ldr	x1, [sp, #32]
	mov	x2, x21
	mov	x3, x20
	mov	x4, x28
	mov	x5, x25
	mov	x6, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	add	x26, x26, #1
	ldr	x8, [sp, #56]
	cmp	x26, x8
	b.lo	L2e264
	add	x2, sp, #64
	add	x3, sp, #128
	ldp	x1, x0, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #56]
	cbnz	x0, L2e238
L2e360:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	adrp	x8, #4169728
	ldr	x0, [x8, #3240]
	adrp	x8, #4145152
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #4149248
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #48
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L2e3c8
	adrp	x8, #4149248
	ldr	x1, [x8, #3200]  // sel toggleSelect
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4145152
	ldr	x1, [x8, #3448]  // sel reload
	mov	x0, x19
	bl	imp_objc_msgSend
L2e3c8:
	mov	x0, x19
	bl	imp_objc_release
L2e3d0:
	ldur	x8, [x29, #-96]
	adrp	x9, #3792896
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2e408
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	ret
L2e408:
	bl	imp___stack_chk_fail

// @function 2e4bc   
sub_2e4bc:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #3792896
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	ldr	x0, [x0, #32]
	adrp	x8, #4149248
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	adrp	x8, #4169728
	ldr	x0, [x8, #3200]
	ldr	d2, [x19, #48]
	adrp	x8, #4149248
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4149248
	ldr	x1, [x8, #2264]  // sel fill
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3792896
	ldr	x8, [x8, #208]
	ldr	x8, [x8]
	str	x8, [sp, #8]
	adrp	x8, #4169728
	ldr	x0, [x8, #3112]
	adrp	x8, #3792896
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	adrp	x8, #4149248
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #18.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #24]
	adrp	x8, #3792896
	ldr	x8, [x8, #216]
	ldr	x8, [x8]
	str	x8, [sp, #16]
	adrp	x8, #4169728
	ldr	x0, [x8, #2696]
	adrp	x8, #4149248
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #32]
	adrp	x8, #4169728
	ldr	x0, [x8, #2584]
	adrp	x8, #4145152
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #24
	add	x3, sp, #8
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	adrp	x8, #4149248
	ldr	x1, [x8, #3688]  // sel sizeWithAttributes:
	mov	x2, x22
	bl	imp_objc_msgSend
	ldr	x0, [x19, #40]
	ldr	d2, [x19, #48]
	fsub	d0, d2, d0
	fmov	d3, #0.50000000
	fmul	d0, d0, d3
	fsub	d1, d2, d1
	fmul	d1, d1, d3
	adrp	x8, #4149248
	ldr	x1, [x8, #3696]  // sel drawAtPoint:withAttributes:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #3792896
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2e660
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret
L2e660:
	bl	imp___stack_chk_fail

// @function 2ea38   
sub_2ea38:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x22, x2
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	cbz	x0, L2ed0c
	mov	x20, x0
	adrp	x8, #4149248
	ldr	x1, [x8, #3096]  // sel refreshControl
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4149248
	ldr	x1, [x8, #3152]  // sel endRefreshing
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	cmp	x21, #200
	b.ne	L2eb9c
	adrp	x8, #4169728
	ldr	x0, [x8, #2584]
	adrp	x8, #4145152
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4145152
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L2ebcc
	adrp	x8, #4173824
	ldrsw	x8, [x8, #1912]
	add	x0, x20, x8
	mov	x1, x22
	bl	imp_objc_storeStrong
	adrp	x8, #4149248
	ldr	x1, [x8, #3728]  // sel allKeys
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3792896
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	adrp	x8, #2301952
	ldr	d0, [x8, #1776]
	str	d0, [sp, #16]
	adr	x8, #520
	nop
	adrp	x9, #3796992
	add	x9, x9, #784
	stp	x8, x9, [sp, #24]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #4149248
	ldr	x1, [x8, #1072]  // sel sortedArrayUsingComparator:
	add	x2, sp, #8
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4173824
	ldrsw	x22, [x8, #1908]
	ldr	x8, [x20, x22]
	str	x0, [x20, x22]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x20, x22]
	adrp	x8, #4145152
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L2ec90
	mov	w22, #0
	mov	x21, #0
	b	L2ecac
L2eb9c:
	and	x8, x21, #0xfffffffffffffffd
	cmp	x8, #401
	b.ne	L2ebcc
	adrp	x0, #3899392  // str "\u043d\u0435\u0442 \u043f\u0440\u0430\u0432: \u0437\u0430\u0434\u0430\u0439 \u0442\u043e\u043a\u0435\u043d \u0430\u0434\u043c\u0438\u043d\u0430 \u0432 \u00ab\u041c\u043e\u0438 \u0431\u0435\u0439\u0434\u0436\u0438\u00bb"
	add	x0, x0, #4032
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w24, #0
	mov	w23, #1
	b	L2ec18
L2ebcc:
	adrp	x8, #4169728
	ldr	x23, [x8, #2632]
	adrp	x0, #3899392  // str "\u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u043b\u043e\u0441\u044c (%ld)"
	add	x0, x0, #4064
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4149248
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x21, [sp]
	mov	x0, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w23, #0
	mov	w24, #1
L2ec18:
	adrp	x8, #4173824
	ldrsw	x8, [x8, #1904]
	add	x0, x20, x8
	mov	x1, x21
	bl	imp_objc_storeStrong
	cbz	w24, L2ec40
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L2ec40:
	cbz	w23, L2ec4c
	mov	x0, x21
	bl	imp_objc_release
L2ec4c:
	adrp	x8, #3792896
	ldr	x8, [x8, #776]
	ldr	x1, [x8]
	adrp	x8, #4173824
	ldrsw	x8, [x8, #1908]
	add	x0, x20, x8
	bl	imp_objc_storeStrong
	adrp	x8, #3792896
	ldr	x8, [x8, #784]
	ldr	x0, [x8]
	adrp	x8, #4173824
	ldrsw	x21, [x8, #1912]
	bl	imp_objc_retain
	mov	x8, x0
	ldr	x0, [x20, x21]
	str	x8, [x20, x21]
	b	L2ecd0
L2ec90:
	adrp	x0, #3903488  // str "\u043a\u043e\u0434\u043e\u0432 \u043f\u043e\u043a\u0430 \u043d\u0435\u0442"
	add	x0, x0, #32
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w22, #1
L2ecac:
	adrp	x8, #4173824
	ldrsw	x8, [x8, #1904]
	add	x0, x20, x8
	mov	x1, x21
	bl	imp_objc_storeStrong
	cbz	w22, L2eccc
	mov	x0, x21
	bl	imp_objc_release
L2eccc:
	ldr	x0, [sp, #40]
L2ecd0:
	bl	imp_objc_release
	adrp	x8, #4149248
	ldr	x1, [x8, #2384]  // sel tableView
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4145152
	ldr	x1, [x8, #3464]  // sel reloadData
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L2ed0c:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	b	imp_objc_release

// @function 2ed28   
sub_2ed28:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x2
	mov	x23, x1
	mov	x25, x0
	adrp	x26, #4169728
	ldr	x22, [x26, #2576]
	ldr	x20, [x0, #32]
	adrp	x8, #4149248
	ldr	x21, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x1
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x2, #3903488  // str "created"
	add	x2, x2, #0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4149248
	ldr	x27, [x8, #648]  // sel doubleValue
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #4145152
	ldr	x28, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x26, [x26, #2576]
	ldr	x0, [x25, #32]
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x21
	adrp	x2, #3903488  // str "created"
	add	x2, x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4149248
	ldr	x1, [x8, #504]  // sel compare:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret

// @function 2fde4   
sub_2fde4:
	sub	sp, sp, #144
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x0
	adrp	x8, #3788800
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	cbz	x1, L2ff54
	mov	x21, x1
	adrp	x8, #4165632
	ldr	x0, [x8, #2632]
	ldr	x8, [x20, #32]
	adrp	x9, #4145152
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	adrp	x2, #3899392  // str "/promo/%@/revoke"
	add	x2, x2, #736
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3899392  // str "takeBack"
	add	x8, x8, #768
	str	x8, [sp, #56]
	adrp	x8, #4165632
	ldr	x0, [x8, #2576]
	cmp	x21, #2
	cset	w2, eq
	adrp	x8, #4141056
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #64]
	adrp	x8, #4165632
	ldr	x0, [x8, #2584]
	adrp	x8, #4141056
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #64
	add	x3, sp, #56
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3788800
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	adrp	x8, #2297856
	ldr	d0, [x8, #1600]
	adr	x8, #328
	nop
	adrp	x9, #3792896
	add	x9, x9, #1008
	str	d0, [sp, #24]
	stp	x8, x9, [sp, #32]
	add	x8, sp, #16
	add	x22, x8, #32
	add	x1, x20, #40
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x0, #3887104  // str "POST"
	add	x0, x0, #2144
	add	x3, sp, #16
	mov	x1, x19
	mov	x2, x23
	bl	sub_21a9d8
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	ldur	x8, [x29, #-56]
	adrp	x9, #3788800
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2ffec
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	add	sp, sp, #144
	ret
L2ff54:
	ldr	x19, [x20, #32]
	adrp	x8, #4165632
	ldr	x0, [x8, #3248]
	adrp	x8, #4145152
	ldr	x1, [x8, #2840]  // sel generalPasteboard
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4145152
	ldr	x1, [x8, #2848]  // sel setString:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4165632
	ldr	x0, [x8, #3240]
	adrp	x8, #4141056
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #4145152
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, #0
	bl	imp_objc_msgSend
	ldur	x8, [x29, #-56]
	adrp	x9, #3788800
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2ffec
	mov	x0, x19
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	add	sp, sp, #144
	b	imp_objc_release
L2ffec:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1
