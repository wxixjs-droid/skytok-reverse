// @function f1a60 CLDSeekWaveView -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDSeekWaveView_initWithFrame__f1a60:
	sub	sp, sp, #400
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	adrp	x8, #2994176
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3375104
	ldr	x8, [x8, #1424]
	stp	x0, x8, [sp, #128]
	adrp	x8, #3346432
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	add	x0, sp, #128
	bl	imp_objc_msgSendSuper2
	mov	x22, x0
	cbz	x0, Lf1e10
	adrp	x8, #3350528
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x19, #3371008
	ldr	x0, [x19, #3376]
	adrp	x8, #3346432
	ldr	x20, [x8, #2984]  // sel layer
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3375104
	ldrsw	x23, [x8, #2912]
	ldr	x8, [x22, x23]
	str	x0, [x22, x23]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x24, #3371008
	ldr	x0, [x24, #3496]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3375104
	ldrsw	x21, [x8, #2916]
	ldr	x8, [x22, x21]
	str	x0, [x22, x21]
	mov	x0, x8
	bl	imp_objc_release
	str	x21, [sp, #24]
	ldr	x0, [x22, x21]
	adrp	x8, #3354624
	ldr	x21, [x8, #1752]  // sel setMasksToBounds:
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x24, #3496]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3375104
	ldrsw	x24, [x8, #2920]
	ldr	x8, [x22, x24]
	str	x0, [x22, x24]
	mov	x0, x8
	bl	imp_objc_release
	str	x24, [sp]
	ldr	x0, [x22, x24]
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, #3376]
	str	x20, [sp, #32]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3375104
	ldrsw	x19, [x8, #2924]
	ldr	x8, [x22, x19]
	str	x0, [x22, x19]
	mov	x0, x8
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	stp	x19, x23, [sp, #8]
	ldr	x8, [x22, x23]
	str	x8, [sp, #144]
	str	x22, [sp, #40]
	ldr	x8, [x22, x19]
	str	x8, [sp, #152]
	adrp	x8, #3371008
	ldr	x0, [x8, #2592]
	adrp	x8, #3346432
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #144
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3346432
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #160
	stp	x1, x0, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lf1cf8
	mov	x23, x0
	ldr	x8, [sp, #80]
	ldr	x22, [x8]
	adrp	x8, #2994176
	ldr	x8, [x8, #960]
	ldr	x24, [x8]
Lf1c3c:
	mov	x21, #0
	adrp	x8, #3346432
	ldr	x25, [x8, #3280]  // sel clearColor
	nop
	ldr	x26, [x8, #3136]
	adrp	x8, #3354624
	ldr	x27, [x8, #824]  // sel setFillColor:
	adrp	x8, #3362816
	ldr	x28, [x8]  // sel setLineCap:
Lf1c60:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	Lf1c78
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
Lf1c78:
	ldr	x8, [sp, #72]
	ldr	x20, [x8, x21, lsl #3]
	adrp	x8, #3371008
	ldr	x0, [x8, #2696]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x28
	mov	x2, x24
	bl	imp_objc_msgSend
	add	x21, x21, #1
	cmp	x21, x23
	b.lo	Lf1c60
	add	x2, sp, #64
	add	x3, sp, #160
	ldp	x1, x0, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, Lf1c3c
Lf1cf8:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	adrp	x8, #3371008
	ldr	x0, [x8, #3496]
	ldr	x23, [sp, #32]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3375104
	ldrsw	x20, [x8, #2928]
	ldr	x22, [sp, #40]
	ldr	x8, [x22, x20]
	str	x0, [x22, x20]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2994176
	ldr	x8, [x8, #840]
	ldr	x2, [x8]
	ldr	x0, [x22, x20]
	adrp	x8, #3346432
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	bl	imp_objc_msgSend
	ldr	x24, [sp]
	ldr	x0, [x22, x24]
	ldr	x8, [sp, #16]
	ldr	x2, [x22, x8]
	adrp	x8, #3350528
	ldr	x21, [x8]  // sel addSublayer:
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x2, [x22, x24]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x24, [sp, #24]
	ldr	x2, [x22, x24]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x22, x24]
	ldr	x8, [sp, #8]
	ldr	x2, [x22, x8]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x2, [x22, x20]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
Lf1e10:
	ldur	x8, [x29, #-96]
	adrp	x9, #2994176
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf1e4c
	mov	x0, x22
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	add	sp, sp, #400
	ret
Lf1e4c:
	bl	imp___stack_chk_fail

// @function f1e50 CLDSeekWaveView -rebuild v16@0:8
CLDSeekWaveView_rebuild_f1e50:
	sub	sp, sp, #208
	stp	d15, d14, [sp, #48]
	stp	d13, d12, [sp, #64]
	stp	d11, d10, [sp, #80]
	stp	d9, d8, [sp, #96]
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x19, x0
	adrp	x8, #3346432
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	fmov	d0, #4.00000000
	fcmp	d2, d0
	b.mi	Lf2420
	mov	v9.16b, v2.16b
	mov	v8.16b, v3.16b
	adrp	x8, #3375104
	ldrsw	x8, [x8, #2932]
	add	x8, x19, x8
	ldp	d0, d1, [x8]
	fcmp	d2, d0
	fccmp	d3, d1, #0, eq
	b.eq	Lf2420
	stp	d9, d8, [x8]
	adrp	x8, #3371008
	ldr	x0, [x8, #2640]
	adrp	x8, #3346432
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3346432
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	fmov	d0, #0.50000000
	fmul	d10, d8, d0
	adrp	x8, #1503232
	ldr	d0, [x8, #3944]
	fdiv	d0, d8, d0
	fmov	d1, #5.50000000
	fmin	d0, d0, d1
	fmov	d1, #3.00000000
	fmaxnm	d11, d0, d1
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3346432
	ldr	x20, [x8, #3136]  // sel CGColor
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3375104
	ldrsw	x27, [x8, #2924]
	ldr	x0, [x19, x27]
	adrp	x8, #3354624
	ldr	x22, [x8, #856]  // sel setStrokeColor:
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	adrp	x8, #3350528
	ldr	x23, [x8, #2288]  // sel setLineWidth:
	mov	x1, x23
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #3346432
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #1503232
	ldr	d0, [x8, #1880]
	str	x21, [sp, #32]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	str	x20, [sp, #40]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3375104
	ldrsw	x26, [x8, #2912]
	ldr	x0, [x19, x26]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #1507328
	ldr	d0, [x8, #384]
	fadd	d0, d11, d0
	fmov	d1, #2.00000000
	fmaxnm	d0, d0, d1
	ldr	x0, [x19, x26]
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #3371008
	ldr	x0, [x8, #3200]
	adrp	x8, #3350528
	ldr	x1, [x8, #2232]  // sel bezierPath
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3346432
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	fmov	d0, xzr
	str	x1, [sp, #8]
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x8, #4629981891913580544
	fmov	d0, x8
	fadd	d12, d9, d0
	fcmp	d12, #0.0
	adrp	x9, #3346432
	b.lt	Lf20b4
	fmov	d0, #-0.50000000
	fmul	d1, d11, d0
	fadd	d1, d10, d1
	fadd	d0, d1, d0
	adrp	x8, #1499136
	ldr	d1, [x8, #1984]
	fmaxnm	d14, d0, d1
	ldr	x25, [x9, #2280]
	mov	x20, #4629981891913580544
	nop
	ldr	d15, [x8, #2032]
	fmov	d13, #1.00000000
	fmov	d11, xzr
Lf207c:
	fmov	d0, x20
	fdiv	d0, d11, d0
	fadd	d0, d0, d0
	fmul	d0, d0, d15
	bl	imp_sin
	fmul	d0, d14, d0
	fadd	d1, d10, d0
	mov	x0, x22
	mov	x1, x25
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	fadd	d11, d11, d13
	fcmp	d11, d12
	b.ls	Lf207c
Lf20b4:
	adrp	x20, #3366912
	ldr	x0, [x20, #2856]
	adrp	x8, #3346432
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	adrp	x8, #3346432
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	adrp	x8, #3342336
	ldr	x1, [x8, #3120]  // sel setFrame:
	fmov	d0, xzr
	fmov	d1, xzr
	str	x1, [sp]
	mov	v2.16b, v12.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_retainAutorelease
	adrp	x8, #3346432
	ldr	x24, [x8, #4048]  // sel CGPath
	str	x0, [sp, #24]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x27]
	adrp	x8, #3346432
	ldr	x28, [x8, #4056]  // sel setPath:
	mov	x1, x28
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	adrp	x8, #3346432
	ldr	x1, [x8, #4072]  // sel removeAnimationForKey:
	adrp	x2, #3153920  // str "cld.flow"
	add	x2, x2, #1280
	bl	imp_objc_msgSend
	adrp	x8, #3366912
	ldr	x0, [x8, #3480]
	adrp	x8, #3346432
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #3149824  // str "position.x"
	add	x2, x2, #256
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x23, #3366912
	ldr	x20, [x23, #2576]
	ldr	x0, [x19, x27]
	adrp	x8, #3354624
	ldr	x21, [x8, #3792]  // sel position
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3342336
	ldr	x22, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3350528
	ldr	x1, [x8, #728]  // sel setFromValue:
	mov	x0, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [x23, #2576]
	ldr	x0, [x19, x27]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x8, #-4593390144941195264
	fmov	d1, x8
	fadd	d0, d0, d1
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3350528
	ldr	x1, [x8, #736]  // sel setToValue:
	mov	x0, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3350528
	ldr	x1, [x8, #8]  // sel setDuration:
	adrp	x8, #1794048
	ldr	d0, [x8, #1856]
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #3350528
	ldr	x1, [x8, #16]  // sel setRepeatCount:
	mov	w8, #2139095040
	fmov	s0, w8
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #3350528
	ldr	x1, [x8, #744]  // sel setRemovedOnCompletion:
	mov	x0, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	cbz	x25, Lf229c
	mov	x0, x25
	bl	imp_objc_retain
	mov	x20, x0
	mov	w8, #1114636288
	fmov	s1, w8
	fmov	s0, #30.00000000
	mov	v2.16b, v1.16b
	bl	imp_CAFrameRateRangeMake
	adrp	x8, #3350528
	ldr	x1, [x8, #816]  // sel setPreferredFrameRateRange:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
Lf229c:
	ldr	x0, [x19, x27]
	adrp	x8, #3350528
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3153920  // str "cld.flow"
	add	x3, x3, #1280
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #3366912
	ldr	x0, [x8, #3200]
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, xzr
	ldr	x1, [sp, #8]
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #3346432
	ldr	x1, [x8, #2280]  // sel addLineToPoint:
	mov	x0, x20
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x26]
	fmov	d0, xzr
	fmov	d1, xzr
	ldr	x1, [sp]
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x26]
	mov	x1, x28
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3371008
	ldrsw	x20, [x8, #2928]
	ldr	x0, [x19, x20]
	adrp	x8, #3342336
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	bl	imp_objc_msgSend
	fmov	d0, #4.00000000
	fadd	d0, d8, d0
	fmov	d1, #14.00000000
	fmaxnm	d3, d0, d1
	ldr	x0, [x19, x20]
	adrp	x8, #3350528
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d2, #3.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	adrp	x8, #3342336
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #1.50000000
	bl	imp_objc_msgSend
	adrp	x8, #3366912
	ldr	x0, [x8, #2856]
	adrp	x8, #3346432
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	adrp	x8, #3358720
	ldr	x1, [x8, #600]  // sel placeOver:
	fmov	d0, xzr
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	ldp	d11, d10, [sp, #80]
	ldp	d13, d12, [sp, #64]
	ldp	d15, d14, [sp, #48]
	add	sp, sp, #208
	b	imp_objc_release
Lf2420:
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	ldp	d11, d10, [sp, #80]
	ldp	d13, d12, [sp, #64]
	ldp	d15, d14, [sp, #48]
	add	sp, sp, #208
	ret

// @function f2450 CLDSeekWaveView -placeOver: v24@0:8d16
CLDSeekWaveView_placeOver__f2450:
	stp	d13, d12, [sp, #-96]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	v12.16b, v0.16b
	mov	x19, x0
	adrp	x8, #3342336
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	mov	v8.16b, v3.16b
	adrp	x8, #3371008
	ldrsw	x8, [x8, #2936]
	ldr	d0, [x19, x8]
	fmov	d1, #1.00000000
	fmin	d0, d0, d1
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	fmul	d10, d2, d0
	fmov	d0, #4.00000000
	fadd	d0, d10, d0
	fcmp	d2, d0
	fcsel	d11, d2, d0, mi
	adrp	x22, #3366912
	ldr	x0, [x22, #2856]
	adrp	x8, #3346432
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x22, #2856]
	fcmp	d12, #0.0
	b.le	Lf2538
	adrp	x8, #3350528
	ldr	x1, [x8, #1184]  // sel setAnimationDuration:
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	ldr	x20, [x22, #2856]
	adrp	x8, #3366912
	ldr	x0, [x8, #3704]
	adrp	x8, #2990080
	ldr	x8, [x8, #1000]
	ldr	x2, [x8]
	adrp	x8, #3350528
	ldr	x1, [x8, #3080]  // sel functionWithName:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3358720
	ldr	x1, [x8, #608]  // sel setAnimationTimingFunction:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	Lf2548
Lf2538:
	adrp	x8, #3346432
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
Lf2548:
	adrp	x8, #3371008
	ldrsw	x8, [x8, #2916]
	ldr	x0, [x19, x8]
	adrp	x8, #3342336
	ldr	x20, [x8, #3120]  // sel setFrame:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x1, x20
	mov	v2.16b, v10.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	fsub	d2, d9, d11
	adrp	x8, #3371008
	ldrsw	x8, [x8, #2920]
	ldr	x0, [x19, x8]
	fmov	d1, xzr
	mov	x1, x20
	mov	v0.16b, v11.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	fneg	d0, d11
	adrp	x8, #3371008
	ldrsw	x8, [x8, #2912]
	ldr	x0, [x19, x8]
	fmov	d1, xzr
	mov	x1, x20
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	fmov	d0, #-1.50000000
	fadd	d0, d9, d0
	fmov	d1, #1.50000000
	fmaxnm	d1, d10, d1
	fcmp	d0, d1
	fcsel	d0, d0, d1, mi
	fmov	d1, #0.50000000
	fmul	d1, d8, d1
	adrp	x8, #3371008
	ldrsw	x8, [x8, #2928]
	ldr	x0, [x19, x8]
	adrp	x8, #3354624
	ldr	x1, [x8, #3648]  // sel setPosition:
	bl	imp_objc_msgSend
	ldr	x0, [x22, #2856]
	adrp	x8, #3346432
	ldr	x1, [x8, #248]  // sel commit
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #96
	b	imp_objc_msgSend

// @function f261c CLDSeekWaveView -place v16@0:8
CLDSeekWaveView_place_f261c:
	adrp	x8, #3358720
	ldr	x1, [x8, #600]  // sel placeOver:
	fmov	d0, xzr
	b	imp_objc_msgSend

// @function f262c CLDSeekWaveView -setFraction: v24@0:8d16
CLDSeekWaveView_setFraction__f262c:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	v8.16b, v0.16b
	adrp	x8, #3371008
	ldrsw	x8, [x8, #2936]
	ldr	d9, [x0, x8]
	fabd	d0, d0, d9
	adrp	x9, #1875968
	ldr	d1, [x9, #1424]
	fcmp	d0, d1
	b.pl	Lf2670
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret
Lf2670:
	mov	x19, x0
	str	d8, [x0, x8]
	bl	imp_CACurrentMediaTime
	mov	v1.16b, v0.16b
	adrp	x8, #3371008
	ldrsw	x8, [x8, #2940]
	ldr	d2, [x19, x8]
	str	d0, [x19, x8]
	fmov	d0, xzr
	fcmp	d9, d8
	b.pl	Lf26d0
	fsub	d3, d8, d9
	fmov	d4, #0.25000000
	fcmp	d3, d4
	b.pl	Lf26d0
	fsub	d1, d1, d2
	adrp	x8, #1794048
	ldr	d2, [x8, #1840]
	fcmp	d1, d2
	b.le	Lf26d0
	fmov	d0, #2.00000000
	fcmp	d1, d0
	fmov	d0, xzr
	fcsel	d0, d1, d0, mi
Lf26d0:
	adrp	x8, #3358720
	ldr	x1, [x8, #600]  // sel placeOver:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_objc_msgSend

// @function f26ec CLDSeekWaveView -layoutSubviews v16@0:8
CLDSeekWaveView_layoutSubviews_f26ec:
	sub	sp, sp, #64
	stp	d9, d8, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #3371008
	ldr	x8, [x8, #1424]
	stp	x0, x8, [sp]
	adrp	x8, #3346432
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3371008
	ldrsw	x8, [x8, #2932]
	add	x20, x19, x8
	ldp	d8, d9, [x20]
	adrp	x8, #3350528
	ldr	x1, [x8, #3032]  // sel rebuild
	mov	x0, x19
	bl	imp_objc_msgSend
	ldp	d0, d1, [x20]
	fcmp	d8, d0
	fccmp	d9, d1, #0, eq
	b.eq	Lf2760
	adrp	x8, #3358720
	ldr	x1, [x8, #616]  // sel place
	mov	x0, x19
	bl	imp_objc_msgSend
Lf2760:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #64
	ret

// @function f2794 CLDSeekWaveView -setValueAt: v24@0:8d16
CLDSeekWaveView_setValueAt__f2794:
	adrp	x8, #3371008
	ldrsw	x8, [x8, #2944]
	str	d0, [x0, x8]
	ret

// @function f27c4 CLDSeekWaveView -.cxx_destruct v16@0:8
CLDSeekWaveView__cxx_destruct_f27c4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3371008
	ldrsw	x8, [x8, #2928]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3371008
	ldrsw	x8, [x8, #2920]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3371008
	ldrsw	x8, [x8, #2916]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3371008
	ldrsw	x8, [x8, #2924]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3371008
	ldrsw	x8, [x8, #2912]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
