// @function 110168 CLDBarLens -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDBarLens_initWithFrame__110168:
	sub	sp, sp, #208
	stp	d9, d8, [sp, #96]
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	adrp	x8, #2867200
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #88]
	adrp	x8, #3248128
	ldr	x8, [x8, #1464]
	stp	x0, x8, [sp, #48]
	adrp	x8, #3219456
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	add	x0, sp, #48
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L1107b4
	adrp	x8, #3223552
	ldr	x23, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x19
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3248128
	ldrsw	x8, [x8, #3040]
	mov	x9, #4607182418800017408
	str	x9, [x19, x8]
	adrp	x8, #3244032
	ldr	x0, [x8, #2744]
	mov	x25, x8
	adrp	x8, #3219456
	ldr	x24, [x8, #3184]  // sel new
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #3248128
	ldrsw	x26, [x8, #3044]
	ldr	x8, [x19, x26]
	str	x0, [x19, x26]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x26]
	adrp	x8, #3219456
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	str	x1, [sp, #24]
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2867200
	ldr	x8, [x8, #840]
	ldr	x21, [x8]
	ldr	x0, [x19, x26]
	adrp	x8, #3219456
	ldr	x20, [x8, #2984]  // sel layer
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3219456
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x26]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x19, x26]
	adrp	x8, #3219456
	ldr	x27, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	ldr	x0, [x25, #2744]
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #3248128
	ldrsw	x25, [x8, #3048]
	ldr	x8, [x19, x25]
	str	x0, [x19, x25]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3244032
	ldr	x0, [x8, #2696]
	adrp	x8, #3223552
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	str	x1, [sp, #40]
	adrp	x8, #1671168
	ldr	d1, [x8, #2664]
	fmov	d8, #1.00000000
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, x25]
	adrp	x8, #3219456
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3244032
	ldr	x0, [x8, #3376]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3248128
	ldrsw	x21, [x8, #3052]
	ldr	x8, [x19, x21]
	str	x0, [x19, x21]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2867200
	ldr	x8, [x8, #912]
	ldr	x2, [x8]
	ldr	x0, [x19, x21]
	adrp	x8, #3231744
	ldr	x1, [x8, #3000]  // sel setFillRule:
	stp	x1, x2, [sp, #8]
	bl	imp_objc_msgSend
	ldr	x21, [x19, x21]
	ldr	x0, [x19, x25]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3223552
	ldr	x28, [x8, #4064]  // sel setMask:
	mov	x1, x28
	str	x28, [sp, #32]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x26]
	ldr	x2, [x19, x25]
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x22, #3244032
	ldr	x0, [x22, #2744]
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #3248128
	ldrsw	x21, [x8, #3056]
	ldr	x8, [x19, x21]
	str	x0, [x19, x21]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	ldr	x1, [sp, #24]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x26]
	ldr	x2, [x19, x21]
	mov	x1, x27
	bl	imp_objc_msgSend
	ldr	x0, [x22, #2744]
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #3248128
	ldrsw	x22, [x8, #3060]
	ldr	x8, [x19, x22]
	str	x0, [x19, x22]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x22]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	ldr	x2, [x19, x22]
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x22, #3244032
	ldr	x0, [x22, #2832]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3248128
	ldrsw	x23, [x8, #3064]
	ldr	x8, [x19, x23]
	str	x0, [x19, x23]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2867200
	ldr	x8, [x8, #920]
	ldr	x2, [x8]
	ldr	x0, [x19, x23]
	adrp	x8, #3235840
	ldr	x1, [x8, #1240]  // sel setType:
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	adrp	x8, #3219456
	ldr	x24, [x8, #4072]  // sel setStartPoint:
	fmov	d0, #0.50000000
	mov	x1, x24
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	adrp	x8, #3219456
	ldr	x25, [x8, #4080]  // sel setEndPoint:
	mov	x1, x25
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #3244032
	ldr	x0, [x8, #3376]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3248128
	ldrsw	x21, [x8, #3068]
	ldr	x8, [x19, x21]
	str	x0, [x19, x21]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	ldp	x1, x2, [sp, #8]
	bl	imp_objc_msgSend
	ldr	x2, [x19, x21]
	ldr	x0, [x19, x23]
	mov	x1, x28
	bl	imp_objc_msgSend
	ldr	x0, [x19, x26]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x19, x23]
	adrp	x8, #3223552
	ldr	x23, [x8]  // sel addSublayer:
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x22, #2832]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3248128
	ldrsw	x27, [x8, #3072]
	ldr	x8, [x19, x27]
	str	x0, [x19, x27]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x27]
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	mov	x1, x25
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x28, #3244032
	ldr	x0, [x28, #2696]
	adrp	x8, #1376256
	ldr	d1, [x8, #1792]
	ldr	x21, [sp, #40]
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	adrp	x8, #3219456
	ldr	x24, [x8, #3136]  // sel CGColor
	mov	x1, x24
	bl	imp_objc_msgSend
	str	x0, [sp, #64]
	ldr	x0, [x28, #2696]
	adrp	x8, #1376256
	ldr	d1, [x8, #1648]
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x26, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	str	x0, [sp, #72]
	ldr	x0, [x28, #2696]
	adrp	x8, #1376256
	ldr	d1, [x8, #3160]
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	str	x0, [sp, #80]
	adrp	x8, #3244032
	ldr	x0, [x8, #2592]
	adrp	x8, #3219456
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x27]
	adrp	x8, #3219456
	ldr	x1, [x8, #4064]  // sel setColors:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3244032
	ldr	x0, [x8, #3376]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3248128
	ldrsw	x22, [x8, #3076]
	ldr	x8, [x19, x22]
	str	x0, [x19, x22]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x28, #2696]
	adrp	x8, #3219456
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x22]
	adrp	x8, #3227648
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x28, #2696]
	adrp	x8, #3219456
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x22]
	adrp	x8, #3227648
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, x22]
	adrp	x8, #3223552
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	fmov	d0, #0.75000000
	bl	imp_objc_msgSend
	ldr	x2, [x19, x22]
	ldr	x0, [x19, x27]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, x27]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1107b4:
	ldr	x8, [sp, #88]
	adrp	x9, #2867200
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1107f4
	mov	x0, x19
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #208
	ret
L1107f4:
	bl	imp___stack_chk_fail

// @function 1107f8 CLDBarLens -twinHost @16@0:8
CLDBarLens_twinHost_1107f8:
	adrp	x8, #3248128
	ldrsw	x8, [x8, #3060]
	ldr	x0, [x0, x8]
	b	imp_objc_retainAutoreleaseReturnValue

// @function 110808 CLDBarLens -placeOverBar:rect:magnify:strength: v72@0:8@16{CGRect={CGPoint=dd}{CGSize=dd}}24d56d64
CLDBarLens_placeOverBar_rect_magnify_strength__110808:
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
	mov	v13.16b, v5.16b
	mov	v12.16b, v4.16b
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v0.16b
	mov	x20, x0
	adrp	x8, #2867200
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #3223552
	ldr	x22, [x8, #1408]  // sel superview
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L1116a4
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cmp	x22, x28
	str	d12, [sp, #88]
	b.eq	L1108cc
	adrp	x8, #3223552
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L110944
L1108cc:
	adrp	x8, #3223552
	ldr	x22, [x8, #1304]  // sel subviews
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3223552
	ldr	x24, [x8, #3840]  // sel indexOfObject:
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cmp	x25, x24
	b.hs	L11095c
L110944:
	adrp	x8, #3235840
	ldr	x1, [x8, #1192]  // sel insertSubview:aboveSubview:
	mov	x0, x28
	mov	x2, x20
	mov	x3, x27
	bl	imp_objc_msgSend
L11095c:
	adrp	x26, #3244032
	ldr	x0, [x26, #2856]
	adrp	x8, #3223552
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2856]
	adrp	x8, #3223552
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3227648
	ldr	x1, [x8, #2008]  // sel convertRect:fromView:
	str	x28, [sp, #56]
	mov	x0, x28
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v8.16b, v3.16b
	adrp	x19, #3244032
	ldr	x0, [x19, #3368]
	adrp	x8, #3223552
	ldr	x22, [x8, #3960]  // sel mainScreen
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3223552
	ldr	x23, [x8, #1968]  // sel scale
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	x0, x24
	bl	imp_objc_release
	fmul	d0, d10, d12
	frinta	d0, d0
	ldr	x0, [x19, #3368]
	fdiv	d10, d0, d12
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	x0, x24
	bl	imp_objc_release
	fmul	d0, d11, d12
	frinta	d0, d0
	ldr	x0, [x19, #3368]
	fdiv	d11, d0, d12
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	x0, x24
	bl	imp_objc_release
	fmul	d0, d9, d12
	frinta	d0, d0
	ldr	x0, [x19, #3368]
	fdiv	d9, d0, d12
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	x0, x24
	bl	imp_objc_release
	fmul	d0, d8, d12
	frinta	d0, d0
	adrp	x8, #3219456
	ldr	x25, [x8, #3120]  // sel setFrame:
	fdiv	d3, d0, d12
	mov	x0, x20
	mov	x1, x25
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #3219456
	ldr	x19, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v14.16b, v2.16b
	mov	v11.16b, v3.16b
	fmov	d2, #0.50000000
	fmul	d10, d3, d2
	fmov	d5, #5.00000000
	fmov	d2, #8.00000000
	fmov	d3, #2.00000000
	adrp	x8, #3248128
	ldrsw	x8, [x8, #3080]
	add	x8, x20, x8
	ldr	d4, [x8]
	fcmp	d4, d14
	adrp	x28, #3244032
	adrp	x21, #3227648
	adrp	x24, #3248128
	fmov	d12, #1.00000000
	stp	d13, d10, [sp, #64]
	str	d1, [sp, #96]
	str	d0, [sp, #80]
	b.ne	L110b4c
	ldr	d4, [x8, #8]
	fcmp	d4, d11
	b.ne	L110b4c
	mov	x24, x28
	ldr	x28, [sp, #56]
	b	L110fe8
L110b4c:
	fdiv	d4, d11, d5
	fminnm	d2, d4, d2
	fmaxnm	d9, d2, d3
	stp	d14, d11, [x8]
	adrp	x8, #3248128
	str	x19, [sp, #104]
	ldrsw	x19, [x8, #3044]
	ldr	x0, [x20, x19]
	mov	x1, x25
	mov	v2.16b, v14.16b
	mov	v3.16b, v11.16b
	mov	v15.16b, v0.16b
	mov	v13.16b, v1.16b
	bl	imp_objc_msgSend
	ldr	x0, [x20, x19]
	adrp	x8, #3219456
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3219456
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3248128
	ldrsw	x8, [x8, #3048]
	ldr	x0, [x20, x8]
	mov	x1, x25
	mov	v0.16b, v15.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	ldrsw	x8, [x24, #3052]
	ldr	x0, [x20, x8]
	mov	x1, x25
	mov	v0.16b, v15.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #3248128
	ldrsw	x8, [x8, #3056]
	ldr	x0, [x20, x8]
	mov	x1, x25
	mov	v0.16b, v15.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	ldr	x0, [x28, #3200]
	ldr	x19, [x21, #776]
	mov	x1, x19
	str	x19, [sp, #40]
	mov	v0.16b, v15.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v11.16b
	mov	v4.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x27, [sp, #48]
	ldr	x27, [x28, #3200]
	mov	v0.16b, v15.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v11.16b
	mov	v4.16b, v9.16b
	mov	v5.16b, v9.16b
	bl	imp_CGRectInset
	fsub	d4, d10, d9
	fmov	d5, xzr
	fmaxnm	d4, d4, d5
	fmov	d8, xzr
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3227648
	ldr	x1, [x8, #928]  // sel appendPath:
	mov	x0, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3248128
	ldrsw	x8, [x8, #3064]
	ldr	x0, [x20, x8]
	mov	x24, x8
	str	x8, [sp, #8]
	mov	x1, x25
	mov	v0.16b, v15.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #3248128
	ldrsw	x19, [x8, #3068]
	ldr	x0, [x20, x19]
	mov	x1, x25
	mov	v0.16b, v15.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_retainAutorelease
	adrp	x8, #3223552
	ldr	x1, [x8, #4048]  // sel CGPath
	stp	x1, x0, [sp, #24]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x20, x19]
	adrp	x8, #3223552
	ldr	x1, [x8, #4056]  // sel setPath:
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	fmaxnm	d0, d10, d12
	fdiv	d0, d9, d0
	fsub	d0, d12, d0
	fmin	d0, d0, d12
	fmaxnm	d8, d0, d8
	fmov	d9, xzr
	adrp	x19, #3244032
	ldr	x0, [x19, #2576]
	adrp	x8, #3219456
	ldr	x26, [x8, #2736]  // sel numberWithInt:
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	stur	x0, [x29, #-184]
	ldr	x0, [x19, #2576]
	adrp	x8, #3219456
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stur	x0, [x29, #-176]
	ldr	x0, [x19, #2576]
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-168]
	adrp	x8, #3244032
	ldr	x0, [x8, #2592]
	adrp	x8, #3219456
	ldr	x28, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #184
	mov	x1, x28
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, x24]
	adrp	x8, #3227648
	ldr	x1, [x8, #200]  // sel setLocations:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	adrp	x24, #3244032
	ldr	x0, [x24, #2696]
	adrp	x8, #3219456
	ldr	x19, [x8, #3280]  // sel clearColor
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	adrp	x8, #3219456
	ldr	x21, [x8, #3136]  // sel CGColor
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x0, [sp, #208]
	ldr	x0, [x24, #2696]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x26, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x0, [sp, #216]
	ldr	x0, [x24, #2696]
	nop
	adrp	x8, #3223552
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1671168
	ldr	d1, [x8, #2664]
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x0, [sp, #224]
	adrp	x8, #3244032
	ldr	x0, [x8, #2592]
	add	x2, sp, #208
	mov	x1, x28
	ldr	x28, [sp, #56]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [sp, #8]
	ldr	x0, [x20, x8]
	adrp	x8, #3219456
	ldr	x1, [x8, #4064]  // sel setColors:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	adrp	x26, #3244032
	bl	imp_objc_release
	mov	x0, x27
	ldr	x27, [sp, #48]
	bl	imp_objc_release
	adrp	x8, #3248128
	ldrsw	x8, [x8, #3072]
	ldr	x0, [x20, x8]
	mov	x1, x25
	mov	v0.16b, v15.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #3248128
	ldrsw	x21, [x8, #3076]
	ldr	x0, [x20, x21]
	mov	x1, x25
	mov	v0.16b, v15.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	ldr	x19, [x24, #3200]
	fmov	d4, #0.37500000
	mov	v0.16b, v15.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v11.16b
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	fmov	d4, #-0.37500000
	fadd	d4, d10, d4
	fmaxnm	d4, d4, d9
	mov	x0, x19
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x20, x21]
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x19, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
L110fe8:
	fmov	d1, #0.50000000
	str	d14, [sp, #104]
	ldr	d0, [sp, #104]
	fmul	d14, d0, d1
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3219456
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v8.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v12.16b, v3.16b
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v13.16b, v2.16b
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3244032
	ldrsw	x21, [x8, #3060]
	ldr	x0, [x20, x21]
	adrp	x8, #3223552
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v13.16b
	bl	imp_objc_msgSend
	add	x8, sp, #160
	ldr	d15, [sp, #88]
	mov	v0.16b, v15.16b
	mov	v1.16b, v15.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x20, x21]
	ldp	q0, q1, [sp, #160]
	stp	q0, q1, [sp, #112]
	ldr	q0, [sp, #192]
	str	q0, [sp, #144]
	adrp	x8, #3215360
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #112
	bl	imp_objc_msgSend
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMidX
	fsub	d0, d0, d14
	fmul	d0, d0, d15
	fadd	d14, d14, d0
	adrp	x25, #3239936
	ldr	x0, [x25, #3368]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v13.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	fmul	d0, d14, d13
	frinta	d0, d0
	fdiv	d13, d0, d13
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMidY
	ldr	d1, [sp, #72]
	fsub	d0, d0, d1
	fmul	d0, d0, d15
	fadd	d15, d1, d0
	ldr	x0, [x25, #3368]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v14.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	fmul	d0, d15, d14
	frinta	d0, d0
	ldr	x0, [x20, x21]
	adrp	x8, #3219456
	ldr	x1, [x8, #200]  // sel setCenter:
	fdiv	d1, d0, d14
	ldr	d14, [sp, #104]
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	ldr	x0, [x24, #3200]
	adrp	x8, #3223552
	ldr	x1, [x8, #1672]  // sel bezierPathWithRect:
	ldr	d0, [sp, #80]
	ldr	d1, [sp, #96]
	mov	v2.16b, v14.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x24, #3200]
	fmov	d0, #0.50000000
	fmul	d4, d12, d0
	adrp	x8, #3223552
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3223552
	ldr	x1, [x8, #928]  // sel appendPath:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #3219456
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3052]
	ldr	x0, [x20, x8]
	adrp	x8, #3219456
	ldr	x1, [x8, #4056]  // sel setPath:
	bl	imp_objc_msgSend
	bl	sub_3a974
	mov	x23, x0
	ldr	d8, [sp, #64]
	adrp	x24, #3244032
	cbz	w0, L1112a0
	adrp	x8, #3244032
	ldrsw	x19, [x8, #3084]
	ldrb	w8, [x20, x19]
	cbz	w8, L1112a0
	mov	x21, x24
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3056]
	ldr	x0, [x20, x8]
	adrp	x8, #3215360
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3223552
	ldr	x1, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #3031040  // str "meshTransform"
	add	x3, x3, #2176
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L11128c:
	strb	wzr, [x20, x19]
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3088]
	strb	wzr, [x20, x8]
	mov	x24, x21
L1112a0:
	fmov	d9, #1.00000000
	tbnz	w23, #0, L111604
	fmov	d0, #0.25000000
	fmul	d1, d14, d0
	frinta	d1, d1
	fmov	d2, #4.00000000
	fmul	d1, d1, d2
	fmul	d0, d11, d0
	frinta	d0, d0
	fmul	d0, d0, d2
	stp	d1, d0, [sp, #88]
	adrp	x8, #3244032
	ldrsw	x21, [x8, #3088]
	ldrb	w8, [x20, x21]
	adrp	x19, #3244032
	cbz	w8, L111318
	ldrsw	x8, [x19, #3084]
	ldrb	w8, [x20, x8]
	cbz	w8, L111604
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3092]
	add	x8, x20, x8
	ldr	d0, [x8]
	ldr	d1, [sp, #88]
	fcmp	d0, d1
	b.ne	L111318
	ldr	d0, [x8, #8]
	ldr	d1, [sp, #96]
	fcmp	d0, d1
	b.eq	L111604
L111318:
	adrp	x8, #3284992
	ldr	x8, [x8, #312]
	cmn	x8, #1
	b.ne	L1116fc
L111328:
	fmov	d11, #8.00000000
	mov	x26, #0
	ldr	d0, [sp, #96]
	fcmp	d0, d11
	b.mi	L111540
	ldr	d0, [sp, #88]
	fcmp	d0, d11
	b.mi	L111540
	adrp	x8, #3284992
	ldr	x25, [x8, #296]
	cbz	x25, L111540
	mov	w0, #621
	mov	w1, #40
	bl	imp_calloc
	mov	x23, x0
	mov	w0, #572
	mov	w1, #32
	bl	imp_calloc
	mov	x24, x0
	cbz	x23, L111528
	cbz	x24, L111528
	str	x27, [sp, #48]
	mov	x26, #0
	fmov	d0, #5.00000000
	ldp	d8, d1, [sp, #88]
	fdiv	d0, d1, d0
	fminnm	d0, d0, d11
	fmov	d1, #2.00000000
	fmaxnm	d0, d0, d1
	str	d0, [sp, #80]
	add	x19, x23, #16
	adrp	x8, #1372160
	ldr	d0, [x8, #2032]
	str	d0, [sp, #104]
	nop
	ldr	d0, [x8, #2976]
	str	d0, [sp, #72]
	fmov	d14, #0.50000000
	ldr	d10, [sp, #96]
	ldp	d9, d13, [sp, #72]
L1113c8:
	scvtf	d0, w26
	ldr	d1, [sp, #104]
	fmul	d0, d0, d1
	fmov	d1, #22.00000000
	fdiv	d0, d0, d1
	bl	imp_cos
	mov	x28, #0
	fmul	d0, d0, d14
	fsub	d15, d14, d0
	fmul	d12, d10, d15
	mov	x27, x19
L1113f4:
	scvtf	d0, w28
	ldr	d1, [sp, #104]
	fmul	d0, d0, d1
	fmov	d1, #26.00000000
	fdiv	d0, d0, d1
	bl	imp_cos
	fmul	d0, d0, d14
	fsub	d11, d14, d0
	fmul	d0, d8, d11
	mov	v1.16b, v12.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v10.16b
	mov	v4.16b, v13.16b
	mov	v5.16b, v9.16b
	bl	sub_1262f8
	stp	d11, d15, [x27]
	str	xzr, [x27, #16]
	fdiv	d0, d0, d8
	fadd	d0, d0, d11
	fdiv	d1, d1, d10
	fadd	d1, d15, d1
	stp	d0, d1, [x27, #-16]
	add	x28, x28, #1
	add	x27, x27, #40
	cmp	x28, #27
	b.ne	L1113f4
	add	x26, x26, #1
	add	x19, x19, #1080
	cmp	x26, #23
	b.ne	L1113c8
	mov	x8, #0
	mov	x9, #0
	mov	x10, #0
	adrp	x11, #1748992
	ldr	d0, [x11, #1664]
	ldr	d8, [sp, #64]
	adrp	x19, #3244032
L111488:
	mov	x11, #0
	mov	x12, x9
L111490:
	add	x13, x24, x12
	add	w14, w8, w11
	str	w14, [x13]
	dup	v1.2s, w14
	add	v1.2s, v1.2s, v0.2s
	stur	d1, [x13, #4]
	add	w14, w14, #27
	str	w14, [x13, #12]
	add	x11, x11, #1
	stp	xzr, xzr, [x13, #16]
	add	x12, x12, #32
	cmp	x11, #26
	b.ne	L111490
	add	x10, x10, #1
	add	x9, x9, #832
	add	x8, x8, #27
	cmp	x10, #22
	b.ne	L111488
	adrp	x8, #3284992
	ldr	x1, [x8, #304]
	adrp	x6, #3002368  // str "none"
	add	x6, x6, #1120
	mov	x0, x25
	mov	w2, #621
	mov	x3, x23
	mov	w4, #572
	mov	x5, x24
	ldp	x27, x28, [sp, #48]
	fmov	d9, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
L111514:
	mov	x0, x23
	bl	imp_free
	mov	x0, x24
	bl	imp_free
	b	L11153c
L111528:
	mov	x0, x23
	bl	imp_free
	mov	x0, x24
	bl	imp_free
	mov	x26, #0
L11153c:
	adrp	x24, #3244032
L111540:
	ldrb	w8, [x20, x21]
	cbnz	w8, L111580
	adrp	x8, #3239936
	ldr	x0, [x8, #2560]
	adrp	x8, #3031040  // str "mesh (bubble)"
	add	x8, x8, #2464
	adrp	x9, #3031040  // str "no mesh, magnified only"
	add	x9, x9, #2496
	cmp	x26, #0
	csel	x8, x9, x8, eq
	adrp	x9, #3215360
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #3031040  // str "lg lens: %@"
	add	x2, x2, #2432
	bl	imp_objc_msgSend
L111580:
	mov	w8, #1
	strb	w8, [x20, x21]
	cmp	x26, #0
	cset	w8, ne
	ldrsw	x19, [x19, #3084]
	strb	w8, [x20, x19]
	cbz	x26, L1115e0
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3056]
	ldr	x0, [x20, x8]
	adrp	x8, #3215360
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3223552
	ldr	x1, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #3031040  // str "meshTransform"
	add	x3, x3, #2176
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L1115e0:
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3092]
	add	x8, x20, x8
	ldr	d1, [sp, #88]
	ldr	d0, [sp, #96]
	stp	d1, d0, [x8]
	mov	x0, x26
	bl	imp_objc_release
	adrp	x26, #3239936
L111604:
	fmov	d0, #3.00000000
	fmul	d0, d8, d0
	fmin	d0, d0, d9
	fcvt	s0, d0
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3064]
	ldr	x0, [x20, x8]
	adrp	x8, #3227648
	ldr	x19, [x8, #3552]  // sel setOpacity:
	mov	x1, x19
	bl	imp_objc_msgSend
	fadd	d0, d8, d8
	fmin	d0, d0, d9
	fcvt	s0, d0
	ldrsw	x8, [x24, #3072]
	ldr	x0, [x20, x8]
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3244032
	ldrsw	x19, [x8, #3040]
	ldr	d0, [x20, x19]
	adrp	x8, #3219456
	ldr	x1, [x8, #32]  // sel setAlpha:
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	d0, [x20, x19]
	adrp	x8, #1372160
	ldr	d1, [x8, #1856]
	fcmp	d0, d1
	cset	w2, mi
	adrp	x8, #3215360
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2856]
	adrp	x8, #3219456
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L1116a4:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2863104
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L111714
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
	ret
L1116fc:
	adrp	x0, #3284992
	add	x0, x0, #312
	adrp	x1, #2936832
	add	x1, x1, #3816
	bl	imp_dispatch_once
	b	L111328
L111714:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L111778
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x26, #0
	ldp	x27, x28, [sp, #48]
	ldr	d8, [sp, #64]
	fmov	d9, #1.00000000
	adrp	x19, #3244032
	b	L111514
	cmp	w1, #1
	b.ne	L111778
	bl	imp_objc_begin_catch
	strb	wzr, [x20, x19]
	bl	imp_objc_end_catch
	ldr	d8, [sp, #64]
	b	L1115e0
	cmp	w1, #1
	b.ne	L111778
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	ldr	d8, [sp, #64]
	ldr	d14, [sp, #104]
	b	L11128c
L111778:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 111790 CLDBarLens -setFade: v24@0:8d16
CLDBarLens_setFade__111790:
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3040]
	str	d0, [x0, x8]
	ret

// @function 1117a0 CLDBarLens -.cxx_destruct v16@0:8
CLDBarLens__cxx_destruct_1117a0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3072]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3064]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3076]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3068]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3052]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3060]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3056]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3048]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3044]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
