// @function 46b1c CLDSectionArtView -initWithSection: @24@0:8@16
CLDSectionArtView_initWithSection__46b1c:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4075520
	ldr	x8, [x8, #1256]
	stp	x20, x8, [sp]
	adrp	x8, #4046848
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #3694592
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x20, x0
	cbz	x0, L46c64
	adrp	x8, #4046848
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4075520
	ldrsw	x9, [x8, #1984]
	ldr	x8, [x20, x9]
	str	x0, [x20, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4050944
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4071424
	ldr	x0, [x8, #2696]
	adrp	x8, #4046848
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4046848
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4050944
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	x0, x20
	mov	w2, #3
	bl	imp_objc_msgSend
	adrp	x8, #4071424
	ldr	x0, [x8, #2616]
	adrp	x8, #4046848
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4055040
	ldr	x3, [x8, #872]  // sel themeChanged
	adrp	x8, #3760128
	nop
	ldr	x4, [x8, #160]
	adrp	x8, #4055040
	ldr	x1, [x8, #840]  // sel addObserver:selector:name:object:
	mov	x2, x20
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L46c64:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 46c84 CLDSectionArtView -dealloc v16@0:8
CLDSectionArtView_dealloc_46c84:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4071424
	ldr	x0, [x8, #2616]
	adrp	x8, #4046848
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4055040
	ldr	x1, [x8, #880]  // sel removeObserver:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4075520
	ldr	x8, [x8, #1256]
	stp	x19, x8, [sp]
	adrp	x8, #4055040
	ldr	x1, [x8, #888]  // sel dealloc
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 46cfc CLDSectionArtView -themeChanged v16@0:8
CLDSectionArtView_themeChanged_46cfc:
	adrp	x8, #4055040
	ldr	x1, [x8, #896]  // sel setNeedsDisplay
	b	imp_objc_msgSend

// @function 46d08 CLDSectionArtView -traitCollectionDidChange: v24@0:8@16
CLDSectionArtView_traitCollectionDidChange__46d08:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4075520
	ldr	x8, [x8, #1256]
	stp	x0, x8, [sp]
	adrp	x8, #4055040
	ldr	x1, [x8, #904]  // sel traitCollectionDidChange:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4055040
	ldr	x1, [x8, #896]  // sel setNeedsDisplay
	mov	x0, x19
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 46d58 CLDSectionArtView -drawRect: v48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDSectionArtView_drawRect__46d58:
	sub	sp, sp, #288
	stp	d15, d14, [sp, #128]
	stp	d13, d12, [sp, #144]
	stp	d11, d10, [sp, #160]
	stp	d9, d8, [sp, #176]
	stp	x28, x27, [sp, #192]
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x19, x0
	adrp	x8, #4071424
	ldr	x0, [x8, #2640]
	adrp	x8, #4046848
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4055040
	ldr	x1, [x8, #560]  // sel traitCollection
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4046848
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4055040
	ldr	x21, [x8, #912]  // sel resolvedColorWithTraitCollection:
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4046848
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4055040
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	mov	x0, x24
	bl	imp_objc_msgSend
	cmp	x0, #2
	cset	w8, eq
	adrp	x9, #2203648
	add	x9, x9, #3584
	ldr	d0, [x9, w8, uxtw #3]
	adrp	x8, #4046848
	ldr	x20, [x8, #4024]  // sel colorWithAlphaComponent:
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #72]
	adrp	x8, #2203648
	ldr	d0, [x8, #1672]
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	bl	imp_UIGraphicsGetCurrentContext
	mov	x25, x0
	adrp	x8, #4046848
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fcmp	d8, d3
	fcsel	d8, d8, d3, mi
	mov	x0, x25
	bl	imp_CGContextSaveGState
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x8, #4631952216750555136
	fmov	d0, x8
	fdiv	d8, d8, d0
	mov	x8, #4631952216750555136
	fmov	d0, x8
	fmul	d1, d8, d0
	fsub	d0, d9, d1
	fmov	d2, #0.50000000
	fmul	d0, d0, d2
	fsub	d1, d3, d1
	fmul	d1, d1, d2
	mov	x0, x25
	bl	imp_CGContextTranslateCTM
	mov	x0, x25
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	bl	imp_CGContextScaleCTM
	stp	x21, x24, [sp, #40]
	str	x23, [sp, #56]
	adrp	x8, #4075520
	ldrsw	x8, [x8, #1984]
	ldr	x19, [x19, x8]
	ldr	x0, [sp, #80]
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #112]
	ldr	x0, [sp, #72]
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #104]
	ldr	x0, [sp, #64]
	bl	imp_objc_retain
	str	x0, [sp, #96]
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #4046848
	ldr	x19, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3813376  // str "\u041e\u0444\u043e\u0440\u043c\u043b\u0435\u043d\u0438\u0435"
	add	x2, x2, #896
	mov	x26, x24
	mov	x27, x21
	str	x0, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L472c0
	adrp	x27, #4071424
	ldr	x0, [x27, #3200]
	adrp	x8, #4050944
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4050944
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	fmov	d0, #24.00000000
	fmov	d1, #6.00000000
	bl	imp_objc_msgSend
	adrp	x8, #4050944
	ldr	x19, [x8, #2248]  // sel addCurveToPoint:controlPoint1:controlPoint2:
	mov	x8, #4629981891913580544
	fmov	d2, x8
	mov	x8, #4631107791820423168
	fmov	d0, x8
	fmov	d1, #24.00000000
	fmov	d3, #6.00000000
	fmov	d5, #13.00000000
	mov	v4.16b, v0.16b
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2199552
	ldr	d8, [x8, #3624]
	mov	x8, #4631107791820423168
	fmov	d2, x8
	adrp	x8, #2199552
	ldr	d9, [x8, #3976]
	fmov	d3, #30.00000000
	fmov	d1, #31.00000000
	mov	x0, x20
	mov	x1, x19
	mov	v0.16b, v8.16b
	mov	v5.16b, v1.16b
	mov	v4.16b, v9.16b
	bl	imp_objc_msgSend
	fmov	d0, #28.00000000
	fmov	d2, #29.00000000
	fmov	d3, #31.00000000
	fmov	d4, #26.00000000
	mov	x0, x20
	mov	x1, x19
	mov	v1.16b, v9.16b
	mov	v5.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2199552
	ldr	d3, [x8, #3904]
	mov	x8, #4631107791820423168
	fmov	d1, x8
	fmov	d0, #24.00000000
	fmov	d2, #30.00000000
	fmov	d4, #28.00000000
	mov	v5.16b, v1.16b
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x8, #4631107791820423168
	fmov	d3, x8
	mov	x8, #4629981891913580544
	fmov	d5, x8
	fmov	d1, #24.00000000
	fmov	d2, #14.00000000
	fmov	d0, #6.00000000
	mov	v4.16b, v0.16b
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	fmov	d0, #24.00000000
	fmov	d3, #14.00000000
	fmov	d1, #6.00000000
	mov	x0, x20
	mov	x1, x19
	mov	v2.16b, v1.16b
	mov	v4.16b, v3.16b
	mov	v5.16b, v1.16b
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x19, [x8, #2256]  // sel setFill
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x22, [x8, #2264]  // sel fill
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x27, #3200]
	adrp	x8, #4046848
	ldr	x26, [x8, #3680]  // sel bezierPathWithOvalInRect:
	adrp	x8, #2199552
	ldr	d0, [x8, #3984]
	nop
	ldr	d1, [x8, #3992]
	nop
	ldr	d8, [x8, #4000]
	mov	x1, x26
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x27, #3200]
	adrp	x8, #2199552
	ldr	d0, [x8, #4008]
	nop
	ldr	d1, [x8, #4016]
	mov	x1, x26
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [sp, #96]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x27, #3200]
	adrp	x8, #2199552
	ldr	d0, [x8, #4024]
	nop
	ldr	d1, [x8, #4032]
	mov	x1, x26
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x27, #3200]
	adrp	x8, #2199552
	ldr	d0, [x8, #4040]
	nop
	ldr	d1, [x8, #4048]
	mov	x1, x26
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [sp, #96]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	b	L48158
L472c0:
	adrp	x2, #3809280  // str "\u041f\u0440\u043e\u0444\u0438\u043b\u044c"
	add	x2, x2, #928
	mov	x26, x24
	mov	x27, x21
	ldr	x0, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L474dc
	adrp	x23, #4067328
	ldr	x0, [x23, #3200]
	adrp	x8, #4050944
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	x8, #4630263366890291200
	fmov	d2, x8
	fmov	d0, #6.00000000
	fmov	d3, #30.00000000
	fmov	d1, #9.00000000
	mov	x26, x24
	mov	x27, x21
	mov	v4.16b, v1.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4046848
	ldr	x19, [x8, #2256]  // sel setFill
	bl	imp_objc_retain
	mov	x22, x0
	mov	x26, x24
	mov	x27, x21
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x20, [x8, #2264]  // sel fill
	mov	x26, x24
	mov	x27, x21
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x23, #3200]
	adrp	x8, #4046848
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	fmov	d0, #11.50000000
	fmov	d1, #15.50000000
	fmov	d2, #11.00000000
	mov	x26, x24
	mov	x27, x21
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x22, x0
	mov	x26, x24
	mov	x27, x21
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x26, x24
	mov	x27, x21
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x23, #3200]
	adrp	x8, #4050944
	ldr	x1, [x8, #920]  // sel bezierPathWithArcCenter:radius:startAngle:endAngle:clockwise:
	adrp	x8, #2199552
	ldr	d1, [x8, #3952]
	nop
	ldr	d3, [x8, #3960]
	nop
	ldr	d4, [x8, #3968]
	fmov	d0, #17.00000000
	fmov	d2, #8.00000000
	mov	x26, x24
	mov	x27, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	d0, #3.00000000
	mov	x26, x24
	mov	x27, x21
	mov	x1, x24
	bl	sub_48e28
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x23, #3200]
	adrp	x8, #4046848
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4046848
	ldr	x19, [x8, #2240]  // sel moveToPoint:
	fmov	d0, #27.00000000
	fmov	d1, #19.00000000
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x20, [x8, #2280]  // sel addLineToPoint:
	mov	x8, #4630263366890291200
	fmov	d0, x8
	fmov	d1, #19.00000000
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #27.00000000
	mov	x0, x23
	mov	x1, x19
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	adrp	x8, #2199552
	ldr	d0, [x8, #3624]
	fmov	d1, #27.00000000
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #3.00000000
	mov	x0, x23
	ldr	x1, [sp, #96]
	bl	sub_48e28
	mov	x26, x24
	mov	x27, x21
	b	L48164
L474dc:
	adrp	x2, #3809280  // str "\u041b\u0435\u043d\u0442\u0430 \u0438 \u0432\u0438\u0434\u0435\u043e"
	add	x2, x2, #960
	mov	x26, x24
	mov	x27, x21
	ldr	x0, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L4767c
	adrp	x28, #4067328
	ldr	x0, [x28, #3200]
	adrp	x8, #4050944
	ldr	x19, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	x8, #4630826316843712512
	fmov	d3, x8
	fmov	d0, #12.00000000
	fmov	d1, #4.00000000
	fmov	d2, #24.00000000
	fmov	d4, #7.00000000
	mov	x26, x24
	mov	x27, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4046848
	ldr	x20, [x8, #2256]  // sel setFill
	bl	imp_objc_retain
	mov	x23, x0
	mov	x26, x24
	mov	x27, x21
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x22, [x8, #2264]  // sel fill
	mov	x26, x24
	mov	x27, x21
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	adrp	x8, #4046848
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4046848
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	adrp	x8, #2199552
	ldr	d8, [x8, #3880]
	fmov	d1, #17.00000000
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x26, [x8, #2280]  // sel addLineToPoint:
	fmov	d0, #31.00000000
	fmov	d1, #24.00000000
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	fmov	d1, #31.00000000
	mov	x0, x23
	mov	x1, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #4050944
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	mov	x8, #4630544841867001856
	fmov	d1, x8
	adrp	x8, #2199552
	ldr	d3, [x8, #1856]
	fmov	d0, #18.00000000
	fmov	d2, #12.00000000
	fmov	d4, xzr
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2199552
	ldr	d0, [x8, #3944]
	ldr	x1, [sp, #96]
	bl	sub_48e28
L47674:
	mov	x0, x19
	b	L48158
L4767c:
	adrp	x2, #3809280  // str "\u0427\u0430\u0442\u044b"
	add	x2, x2, #992
	mov	x26, x24
	mov	x27, x21
	ldr	x0, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L479c0
	adrp	x28, #4067328
	ldr	x0, [x28, #3200]
	adrp	x8, #4050944
	ldr	x20, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	fmov	d0, #5.00000000
	fmov	d1, #8.00000000
	fmov	d2, #26.00000000
	fmov	d3, #19.00000000
	fmov	d4, #9.50000000
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x28, #3200]
	adrp	x8, #4046848
	ldr	x22, [x8, #2232]  // sel bezierPath
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4046848
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	fmov	d0, #10.00000000
	fmov	d1, #24.00000000
	stp	x1, x0, [sp, #24]
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x26, [x8, #2280]  // sel addLineToPoint:
	mov	x8, #4629700416936869888
	fmov	d1, x8
	fmov	d0, #8.00000000
	ldr	x0, [sp, #32]
	mov	x1, x26
	bl	imp_objc_msgSend
	fmov	d0, #17.00000000
	fmov	d1, #26.00000000
	ldr	x0, [sp, #32]
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #4050944
	ldr	x1, [x8, #88]  // sel closePath
	ldr	x0, [sp, #32]
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	adrp	x8, #4050944
	ldr	x1, [x8, #928]  // sel appendPath:
	mov	x0, x19
	str	x1, [sp, #8]
	ldr	x2, [sp, #32]
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x27, [x8, #2256]  // sel setFill
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x19, [x8, #2264]  // sel fill
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	fmov	d0, #18.00000000
	fmov	d1, #22.00000000
	fmov	d2, #25.00000000
	fmov	d3, #17.00000000
	fmov	d4, #8.50000000
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x28, #3200]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x8, #4630544841867001856
	fmov	d0, x8
	mov	x8, #4630263366890291200
	fmov	d1, x8
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	adrp	x8, #2199552
	ldr	d0, [x8, #3904]
	nop
	ldr	d1, [x8, #3640]
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x8, #4629700416936869888
	fmov	d0, x8
	mov	x8, #4630544841867001856
	fmov	d1, x8
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #8]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #4067328
	ldr	x0, [x8, #3200]
	adrp	x8, #4046848
	ldr	x20, [x8, #3680]  // sel bezierPathWithOvalInRect:
	adrp	x8, #2199552
	ldr	d0, [x8, #3912]
	nop
	ldr	d8, [x8, #3920]
	nop
	ldr	d9, [x8, #3928]
	mov	x1, x20
	mov	v1.16b, v8.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #4067328
	ldr	x0, [x8, #3200]
	mov	x1, x20
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #4067328
	ldr	x0, [x8, #3200]
	adrp	x8, #2199552
	ldr	d0, [x8, #3936]
	mov	x1, x20
	mov	v1.16b, v8.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	b	L48158
L479c0:
	adrp	x2, #3809280  // str "\u041e\u0433\u043e\u043d\u0451\u043a"
	add	x2, x2, #1024
	mov	x26, x24
	mov	x27, x21
	ldr	x0, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L47c50
	adrp	x8, #4067328
	ldr	x0, [x8, #3200]
	adrp	x8, #4046848
	ldr	x22, [x8, #2232]  // sel bezierPath
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4046848
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	fmov	d0, #24.00000000
	fmov	d1, #4.00000000
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x19, [x8, #2248]  // sel addCurveToPoint:controlPoint1:controlPoint2:
	mov	x8, #4630544841867001856
	fmov	d0, x8
	fmov	d1, #29.00000000
	fmov	d2, #30.00000000
	fmov	d3, #12.00000000
	fmov	d5, #18.00000000
	mov	x0, x20
	mov	x1, x19
	mov	v4.16b, v0.16b
	bl	imp_objc_msgSend
	mov	x8, #4630544841867001856
	fmov	d2, x8
	mov	x8, #4629700416936869888
	fmov	d4, x8
	mov	x8, #4631389266797133824
	fmov	d1, x8
	fmov	d0, #24.00000000
	mov	v3.16b, v2.16b
	mov	v5.16b, v1.16b
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x8, #4631389266797133824
	fmov	d3, x8
	mov	x8, #4630544841867001856
	fmov	d5, x8
	fmov	d1, #29.00000000
	fmov	d2, #16.00000000
	fmov	d0, #10.00000000
	mov	v4.16b, v0.16b
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	fmov	d0, #17.00000000
	fmov	d1, #15.00000000
	fmov	d2, #10.00000000
	fmov	d3, #22.00000000
	fmov	d4, #14.00000000
	fmov	d5, #18.00000000
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	fmov	d0, #24.00000000
	fmov	d1, #4.00000000
	fmov	d2, #18.00000000
	fmov	d3, #20.00000000
	fmov	d4, #22.00000000
	fmov	d5, #12.00000000
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #4050944
	ldr	x28, [x8, #88]  // sel closePath
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x27, [x8, #2256]  // sel setFill
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x26, [x8, #2264]  // sel fill
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4067328
	ldr	x0, [x8, #3200]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, #24.00000000
	ldr	x1, [sp, #32]
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	adrp	x8, #2199552
	ldr	d8, [x8, #3896]
	fmov	d2, #28.00000000
	fmov	d0, #31.00000000
	mov	x0, x20
	mov	x1, x19
	mov	v1.16b, v8.16b
	mov	v3.16b, v2.16b
	mov	v4.16b, v0.16b
	mov	v5.16b, v0.16b
	bl	imp_objc_msgSend
	adrp	x8, #2199552
	ldr	d9, [x8, #3776]
	nop
	ldr	d10, [x8, #3904]
	fmov	d0, #24.00000000
	fmov	d2, #31.00000000
	fmov	d4, #28.00000000
	mov	x0, x20
	mov	x1, x19
	mov	v1.16b, v10.16b
	mov	v3.16b, v9.16b
	mov	v5.16b, v10.16b
	bl	imp_objc_msgSend
	fmov	d2, #20.00000000
	fmov	d0, #17.00000000
	mov	x0, x20
	mov	x1, x19
	mov	v1.16b, v8.16b
	mov	v3.16b, v10.16b
	mov	v4.16b, v0.16b
	mov	v5.16b, v9.16b
	bl	imp_objc_msgSend
	fmov	d0, #24.00000000
	fmov	d2, #17.00000000
	fmov	d3, #30.00000000
	fmov	d4, #21.00000000
	fmov	d5, #28.00000000
	mov	x0, x20
	mov	x1, x19
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	b	L47674
L47c50:
	adrp	x2, #3809280  // str "\u041f\u0440\u0438\u0432\u0430\u0442\u043d\u043e\u0441\u0442\u044c"
	add	x2, x2, #1056
	mov	x26, x24
	mov	x27, x21
	ldr	x0, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L47f60
	adrp	x8, #4067328
	ldr	x0, [x8, #3200]
	adrp	x8, #4046848
	ldr	x1, [x8, #2232]  // sel bezierPath
	mov	x26, x24
	mov	x27, x21
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4046848
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	fmov	d0, #24.00000000
	fmov	d1, #5.00000000
	mov	x26, x24
	mov	x27, x21
	mov	x28, x1
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x19, [x8, #2248]  // sel addCurveToPoint:controlPoint1:controlPoint2:
	adrp	x8, #2199552
	ldr	d11, [x8, #3776]
	nop
	ldr	d10, [x8, #3784]
	nop
	ldr	d2, [x8, #3792]
	nop
	ldr	d8, [x8, #3800]
	nop
	ldr	d4, [x8, #3808]
	nop
	ldr	d9, [x8, #3816]
	mov	x26, x24
	mov	x27, x21
	mov	x0, x20
	mov	x1, x19
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v3.16b, v8.16b
	mov	v5.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #2199552
	ldr	d1, [x8, #3640]
	nop
	ldr	d12, [x8, #3824]
	nop
	ldr	d4, [x8, #3832]
	nop
	ldr	d13, [x8, #3840]
	fmov	d0, #24.00000000
	mov	x26, x24
	mov	x27, x21
	mov	x0, x20
	mov	x1, x19
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	mov	v5.16b, v13.16b
	bl	imp_objc_msgSend
	adrp	x8, #2199552
	ldr	d2, [x8, #3848]
	fmov	d0, #9.00000000
	mov	x26, x24
	mov	x27, x21
	mov	x0, x20
	mov	x1, x19
	mov	v1.16b, v10.16b
	mov	v3.16b, v13.16b
	mov	v4.16b, v0.16b
	mov	v5.16b, v12.16b
	bl	imp_objc_msgSend
	adrp	x8, #2199552
	ldr	d2, [x8, #3856]
	nop
	ldr	d4, [x8, #3864]
	fmov	d0, #24.00000000
	fmov	d1, #5.00000000
	mov	x26, x24
	mov	x27, x21
	mov	v3.16b, v9.16b
	mov	v5.16b, v8.16b
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #4050944
	ldr	x23, [x8, #88]  // sel closePath
	mov	x26, x24
	mov	x27, x21
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x19, [x8, #2256]  // sel setFill
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x26, x24
	mov	x27, x21
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x22, [x8, #2264]  // sel fill
	mov	x26, x24
	mov	x27, x21
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4067328
	ldr	x0, [x8, #3200]
	adrp	x8, #4046848
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	adrp	x8, #2199552
	ldr	d0, [x8, #3872]
	fmov	d1, #15.50000000
	fmov	d2, #9.00000000
	mov	x26, x24
	mov	x27, x21
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	mov	x26, x24
	mov	x27, x21
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x26, x24
	mov	x27, x21
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4067328
	ldr	x0, [x8, #3200]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, #22.00000000
	mov	x1, x28
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x26, [x8, #2280]  // sel addLineToPoint:
	adrp	x8, #2199552
	ldr	d0, [x8, #3880]
	mov	x8, #4629700416936869888
	fmov	d1, x8
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #2199552
	ldr	d0, [x8, #3888]
	mov	x8, #4629700416936869888
	fmov	d1, x8
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	fmov	d0, #26.00000000
	fmov	d1, #22.00000000
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	b	L48158
L47f60:
	adrp	x2, #3809280  // str "\u041c\u043e\u0438 \u0431\u0435\u0439\u0434\u0436\u0438"
	add	x2, x2, #1088
	mov	x26, x24
	mov	x27, x21
	ldr	x0, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L48200
	adrp	x27, #4067328
	ldr	x0, [x27, #3200]
	adrp	x8, #4046848
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4046848
	ldr	x22, [x8, #2240]  // sel moveToPoint:
	fmov	d0, #15.00000000
	fmov	d1, #4.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x20, [x8, #2280]  // sel addLineToPoint:
	fmov	d0, #22.00000000
	fmov	d1, #4.00000000
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #27.00000000
	fmov	d1, #18.00000000
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #20.00000000
	fmov	d1, #19.00000000
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #4050944
	ldr	x23, [x8, #88]  // sel closePath
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2195456
	ldr	d0, [x8, #3624]
	fmov	d1, #4.00000000
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fmov	d0, #26.00000000
	fmov	d1, #4.00000000
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #21.00000000
	fmov	d1, #18.00000000
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #28.00000000
	fmov	d1, #19.00000000
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldr	x20, [x8, #2256]  // sel setFill
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldr	x19, [x8, #2264]  // sel fill
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x27, #3200]
	adrp	x8, #4042752
	ldr	x22, [x8, #3680]  // sel bezierPathWithOvalInRect:
	fmov	d0, #12.00000000
	fmov	d1, #18.00000000
	fmov	d2, #24.00000000
	mov	x1, x22
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x27, #3200]
	fmov	d0, #18.00000000
	fmov	d1, #24.00000000
	fmov	d2, #12.00000000
	mov	x1, x22
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x22
L48158:
	bl	imp_objc_release
	mov	x26, x24
L48160:
	mov	x27, x21
L48164:
	mov	x0, x23
	bl	imp_objc_release
L4816c:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
L4818c:
	mov	x0, x25
	bl	imp_CGContextRestoreGState
	ldp	x20, x19, [sp, #48]
	ldr	x22, [sp, #40]
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	ldp	x28, x27, [sp, #192]
	ldp	d9, d8, [sp, #176]
	ldp	d11, d10, [sp, #160]
	ldp	d13, d12, [sp, #144]
	ldp	d15, d14, [sp, #128]
	add	sp, sp, #288
	b	imp_objc_release
L48200:
	adrp	x2, #3796992  // str "\u0421\u043c\u0438\u0444\u043d\u043e"
	add	x2, x2, #2560
	mov	x26, x24
	mov	x27, x21
	ldr	x0, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L48240
	adrp	x2, #3796992  // str "\u0421\u043c\u0438\u0444\u043d\u044f\u0444\u043a\u0438"
	add	x2, x2, #2592
	mov	x26, x24
	mov	x27, x21
	ldr	x0, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L48428
L48240:
	adrp	x8, #4063232
	ldr	x0, [x8, #3200]
	adrp	x8, #4042752
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	mov	x8, #4630263366890291200
	fmov	d2, x8
	fmov	d0, #6.00000000
	mov	x26, x24
	mov	x27, x21
	mov	v1.16b, v0.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4042752
	ldr	x19, [x8, #2256]  // sel setFill
	bl	imp_objc_retain
	mov	x20, x0
	mov	x26, x24
	mov	x27, x21
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldr	x22, [x8, #2264]  // sel fill
	mov	x26, x24
	mov	x27, x21
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4063232
	ldr	x0, [x8, #3200]
	adrp	x8, #4042752
	ldr	x28, [x8, #2232]  // sel bezierPath
	mov	x26, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4042752
	ldr	x27, [x8, #2240]  // sel moveToPoint:
	fmov	d0, #14.00000000
	fmov	d1, #21.00000000
	mov	x26, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x20, [x8, #936]  // sel addQuadCurveToPoint:controlPoint:
	adrp	x8, #2195456
	ldr	d2, [x8, #3768]
	fmov	d0, #21.00000000
	fmov	d3, #16.00000000
	mov	x26, x24
	mov	x0, x23
	mov	x1, x20
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	fmov	d0, #27.00000000
	fmov	d1, #21.00000000
	mov	x26, x24
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x8, #4629981891913580544
	fmov	d0, x8
	adrp	x8, #2195456
	ldr	d2, [x8, #3648]
	fmov	d1, #21.00000000
	fmov	d3, #16.00000000
	mov	x26, x24
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x26, [sp, #104]
	fmov	d0, #3.00000000
	mov	x0, x23
	mov	x1, x26
	bl	sub_48e28
	adrp	x8, #4063232
	ldr	x0, [x8, #3200]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	fmov	d0, #15.00000000
	fmov	d1, #27.00000000
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #2195456
	ldr	d0, [x8, #3624]
	mov	x8, #4630826316843712512
	fmov	d3, x8
	fmov	d1, #27.00000000
	fmov	d2, #24.00000000
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x28
	bl	imp_objc_msgSend
	ldr	x26, [sp, #104]
	mov	x0, x28
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
L48420:
	bl	imp_objc_release
	b	L48160
L48428:
	adrp	x2, #3805184  // str "\u041f\u043e\u0436\u0435\u0440\u0442\u0432\u043e\u0432\u0430\u043d\u0438\u044f"
	add	x2, x2, #1120
	mov	x26, x24
	mov	x27, x21
	ldr	x0, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L486b4
	adrp	x28, #4063232
	ldr	x0, [x28, #3200]
	adrp	x8, #4042752
	ldr	x20, [x8, #3680]  // sel bezierPathWithOvalInRect:
	fmov	d0, #22.00000000
	fmov	d2, #20.00000000
	mov	x26, x24
	mov	x27, x21
	mov	x1, x20
	mov	v1.16b, v0.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4042752
	ldr	x19, [x8, #2256]  // sel setFill
	bl	imp_objc_retain
	mov	x23, x0
	mov	x26, x24
	mov	x27, x21
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldr	x22, [x8, #2264]  // sel fill
	mov	x26, x24
	mov	x27, x21
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	fmov	d0, #27.00000000
	fmov	d2, #10.00000000
	mov	x26, x24
	mov	x27, x21
	mov	x1, x20
	mov	v1.16b, v0.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2195456
	ldr	d0, [x8, #1688]
	mov	x26, x24
	mov	x27, x21
	ldr	x1, [sp, #96]
	bl	sub_48e28
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	adrp	x8, #4042752
	ldr	x1, [x8, #2232]  // sel bezierPath
	mov	x26, x24
	mov	x27, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4042752
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	adrp	x8, #2195456
	ldr	d8, [x8, #3680]
	fmov	d0, #19.00000000
	mov	x26, x24
	mov	x27, x21
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldr	x23, [x8, #2248]  // sel addCurveToPoint:controlPoint1:controlPoint2:
	adrp	x8, #2195456
	ldr	d11, [x8, #3688]
	nop
	ldr	d2, [x8, #3696]
	nop
	ldr	d9, [x8, #3704]
	nop
	ldr	d10, [x8, #3712]
	fmov	d0, #6.00000000
	mov	x26, x24
	mov	x27, x21
	mov	x0, x20
	mov	x1, x23
	mov	v1.16b, v11.16b
	mov	v3.16b, v9.16b
	mov	v4.16b, v0.16b
	mov	v5.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #2195456
	ldr	d1, [x8, #3720]
	nop
	ldr	d12, [x8, #3728]
	nop
	ldr	d4, [x8, #3736]
	nop
	ldr	d13, [x8, #3744]
	fmov	d0, #19.00000000
	fmov	d2, #6.00000000
	mov	x26, x24
	mov	x27, x21
	mov	x0, x20
	mov	x1, x23
	mov	v3.16b, v12.16b
	mov	v5.16b, v13.16b
	bl	imp_objc_msgSend
	adrp	x8, #2195456
	ldr	d2, [x8, #3752]
	mov	x8, #4629700416936869888
	fmov	d0, x8
	mov	x26, x24
	mov	x27, x21
	mov	x0, x20
	mov	x1, x23
	mov	v1.16b, v11.16b
	mov	v3.16b, v13.16b
	mov	v4.16b, v0.16b
	mov	v5.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x8, #4629700416936869888
	fmov	d2, x8
	adrp	x8, #2195456
	ldr	d4, [x8, #3760]
	fmov	d0, #19.00000000
	mov	x26, x24
	mov	x27, x21
	mov	v1.16b, v8.16b
	mov	v3.16b, v10.16b
	mov	v5.16b, v9.16b
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x1, [x8, #88]  // sel closePath
	mov	x26, x24
	mov	x27, x21
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x26, [sp, #104]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	mov	x27, x21
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x27, x21
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	b	L48420
L486b4:
	adrp	x2, #3805184  // str "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043c\u043e\u0434\u0430"
	add	x2, x2, #1152
	mov	x26, x24
	mov	x27, x21
	ldr	x0, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L488c0
	adrp	x28, #4063232
	ldr	x0, [x28, #3200]
	adrp	x8, #4046848
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	adrp	x8, #2195456
	ldr	d3, [x8, #3624]
	fmov	d0, #8.00000000
	fmov	d1, #5.00000000
	fmov	d2, #25.00000000
	fmov	d4, #6.00000000
	mov	x26, x24
	mov	x27, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4042752
	ldr	x20, [x8, #2256]  // sel setFill
	bl	imp_objc_retain
	mov	x19, x0
	mov	x26, x24
	mov	x27, x21
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldr	x1, [x8, #2264]  // sel fill
	mov	x26, x24
	mov	x27, x21
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	adrp	x8, #4042752
	ldr	x22, [x8, #2232]  // sel bezierPath
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4042752
	ldr	x20, [x8, #2240]  // sel moveToPoint:
	fmov	d0, #14.00000000
	fmov	d1, #15.00000000
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldr	x19, [x8, #2280]  // sel addLineToPoint:
	fmov	d0, #26.00000000
	fmov	d1, #15.00000000
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	fmov	d0, #14.00000000
	fmov	d1, #22.00000000
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #22.00000000
	mov	x0, x23
	mov	x1, x19
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	adrp	x8, #2195456
	ldr	d0, [x8, #3632]
	mov	x0, x23
	ldr	x1, [sp, #96]
	bl	sub_48e28
	ldr	x0, [x28, #3200]
	mov	x26, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x8, #4630263366890291200
	fmov	d0, x8
	fmov	d1, #25.00000000
	mov	x26, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x8, #4630263366890291200
	fmov	d0, x8
	adrp	x8, #2195456
	ldr	d8, [x8, #3640]
	mov	x26, x24
	mov	x0, x22
	mov	x1, x19
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2195456
	ldr	d0, [x8, #3648]
	nop
	ldr	d9, [x8, #3656]
	mov	x26, x24
	mov	x0, x22
	mov	x1, x20
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x8, #4630263366890291200
	fmov	d0, x8
	mov	x26, x24
	mov	x0, x22
	mov	x1, x19
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2195456
	ldr	d0, [x8, #3664]
	mov	x26, x24
	mov	x0, x22
	mov	x1, x19
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	ldr	x26, [sp, #104]
	adrp	x8, #2195456
	ldr	d0, [x8, #3672]
	mov	x0, x22
	mov	x1, x26
	bl	sub_48e28
	mov	x0, x22
	b	L48420
L488c0:
	adrp	x2, #3792896  // str "\u0410\u0434\u043c\u0438\u043d-\u043f\u0430\u043d\u0435\u043b\u044c"
	add	x2, x2, #1216
	mov	x26, x24
	mov	x27, x21
	ldr	x0, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L48a38
	adrp	x28, #4063232
	ldr	x0, [x28, #3200]
	adrp	x8, #4042752
	ldr	x19, [x8, #3680]  // sel bezierPathWithOvalInRect:
	fmov	d0, #11.50000000
	fmov	d1, #8.50000000
	fmov	d2, #15.00000000
	mov	x26, x24
	mov	x27, x21
	mov	x1, x19
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4042752
	ldr	x20, [x8, #2256]  // sel setFill
	bl	imp_objc_retain
	mov	x23, x0
	mov	x26, x24
	mov	x27, x21
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldr	x22, [x8, #2264]  // sel fill
	mov	x26, x24
	mov	x27, x21
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	adrp	x8, #4046848
	ldr	x1, [x8, #944]  // sel bezierPathWithRoundedRect:byRoundingCorners:cornerRadii:
	fmov	d0, #5.00000000
	fmov	d1, #27.00000000
	fmov	d2, #28.00000000
	fmov	d3, #16.00000000
	fmov	d4, #13.00000000
	mov	x26, x24
	mov	x27, x21
	mov	v5.16b, v4.16b
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x23, x0
	mov	x26, x24
	mov	x27, x21
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x26, x24
	mov	x27, x21
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	adrp	x8, #2195456
	ldr	d0, [x8, #3600]
	nop
	ldr	d1, [x8, #3608]
	fmov	d2, #13.00000000
	mov	x26, x24
	mov	x27, x21
	mov	x1, x19
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x26, [sp, #104]
	adrp	x8, #2195456
	ldr	d0, [x8, #3616]
	mov	x27, x21
	mov	x1, x26
	bl	sub_48e28
	b	L48164
L48a38:
	adrp	x2, #3805184  // str "\u0420\u0430\u0437\u0434\u0435\u043b\u044b"
	add	x2, x2, #1184
	mov	x26, x24
	mov	x27, x21
	ldr	x0, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L48b94
	adrp	x8, #4042752
	ldr	x9, [x8, #3680]  // sel bezierPathWithOvalInRect:
	nop
	ldr	x8, [x8, #2256]
	stp	x9, x8, [sp, #24]
	adrp	x8, #4042752
	ldr	x20, [x8, #2264]  // sel fill
	adrp	x8, #4046848
	ldr	x8, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	str	x8, [sp, #16]
	mov	w19, #13
	adrp	x22, #4063232
	fmov	d14, #-3.50000000
	fmov	d8, #7.50000000
	fmov	d9, #7.00000000
	ldr	x27, [sp, #112]
	fmov	d10, #18.00000000
	fmov	d11, #24.00000000
	fmov	d12, #6.50000000
	fmov	d13, #3.25000000
	mov	x23, x21
L48aac:
	scvtf	d0, w19
	ldr	x0, [x22, #3200]
	fadd	d1, d0, d14
	ldr	x1, [sp, #24]
	mov	v0.16b, v8.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	w19, #13
	add	x8, sp, #112
	add	x9, sp, #104
	csel	x8, x9, x8, eq
	ldr	x28, [x8]
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x28
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	sub	w8, w19, #3
	scvtf	d1, w8
	ldr	x0, [x22, #3200]
	ldr	x1, [sp, #16]
	mov	v0.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	mov	v4.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x26, x0
	mov	x23, x27
	mov	x0, x27
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x23, x27
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	add	w19, w19, #11
	mov	x23, x27
	cmp	w19, #46
	b.ne	L48aac
	mov	x26, x24
	b	L4816c
L48b94:
	adrp	x28, #4063232
	ldr	x0, [x28, #3200]
	adrp	x8, #4046848
	ldr	x23, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	fmov	d0, #7.00000000
	fmov	d2, #15.00000000
	fmov	d4, #5.00000000
	mov	x26, x24
	mov	x27, x21
	mov	x1, x23
	mov	v1.16b, v0.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x26, [sp, #104]
	adrp	x8, #4042752
	ldr	x22, [x8, #2256]  // sel setFill
	bl	imp_objc_retain
	mov	x20, x0
	mov	x27, x21
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldr	x19, [x8, #2264]  // sel fill
	mov	x27, x21
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	fmov	d0, #26.00000000
	fmov	d1, #7.00000000
	fmov	d2, #15.00000000
	fmov	d4, #5.00000000
	mov	x27, x21
	mov	x1, x23
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	mov	x27, x21
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x27, x21
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	fmov	d0, #7.00000000
	fmov	d1, #26.00000000
	fmov	d2, #15.00000000
	fmov	d4, #5.00000000
	mov	x27, x21
	mov	x1, x23
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	mov	x27, x21
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x27, x21
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	fmov	d0, #26.00000000
	fmov	d2, #15.00000000
	fmov	d4, #5.00000000
	mov	x27, x21
	mov	x1, x23
	mov	v1.16b, v0.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x27, [sp, #112]
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	b	L48164
	b	L48dd4
	b	L48d60
	mov	x22, x1
	mov	x19, x0
	mov	x26, x24
	mov	x27, x23
	b	L48de4
	b	L48d60
L48d60:
	mov	x22, x1
	mov	x19, x0
	b	L48de0
	b	L48dd4
	b	L48dd4
	b	L48dd4
	b	L48dd4
	b	L48dd4
	b	L48dd4
	b	L48dd4
	b	L48dac
	b	L48dac
	b	L48dac
	b	L48dd4
	b	L48dd4
	b	L48dd4
	mov	x22, x1
	mov	x19, x0
	b	L48de4
L48dac:
	mov	x19, x0
L48db0:
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1
L48dd4:
	mov	x22, x1
	mov	x19, x0
	mov	x26, x24
L48de0:
	mov	x27, x21
L48de4:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	cmp	w22, #1
	b.ne	L48db0
	mov	x0, x19
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L4818c

// @function 48e14 CLDSectionArtView -.cxx_destruct v16@0:8
CLDSectionArtView__cxx_destruct_48e14:
	adrp	x8, #4067328
	ldrsw	x8, [x8, #1984]
	add	x0, x0, x8
	mov	x1, #0
	b	imp_objc_storeStrong
