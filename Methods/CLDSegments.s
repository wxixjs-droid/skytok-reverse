// @function 51e7c CLDSegments -initWithLabels:chosen: @32@0:8@16q24
CLDSegments_initWithLabels_chosen__51e7c:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x3
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #4030464
	ldr	x8, [x8, #1296]
	stp	x20, x8, [sp, #32]
	adrp	x8, #4001792
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #3649536
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	add	x0, sp, #32
	bl	imp_objc_msgSendSuper2
	mov	x20, x0
	cbz	x0, L5220c
	adrp	x8, #4001792
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x28
	bl	imp_objc_msgSend
	adrp	x8, #4030464
	ldrsw	x9, [x8, #2244]
	ldr	x8, [x20, x9]
	str	x0, [x20, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2248]
	str	x21, [x20, x8]
	adrp	x8, #4026368
	ldr	x0, [x8, #2744]
	adrp	x8, #4001792
	ldr	x1, [x8, #3184]  // sel new
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	adrp	x8, #4030464
	ldrsw	x19, [x8, #2252]
	ldr	x8, [x20, x19]
	str	x0, [x20, x19]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x19]
	adrp	x8, #4005888
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x20, x19]
	adrp	x8, #4001792
	ldr	x22, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x19, #4026368
	ldr	x0, [x19, #2784]
	adrp	x8, #4001792
	ldr	x23, [x8, #3920]  // sel array
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4030464
	ldrsw	x9, [x8, #2256]
	ldr	x8, [x20, x9]
	str	x9, [sp, #16]
	str	x0, [x20, x9]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #2784]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4030464
	ldrsw	x9, [x8, #2260]
	ldr	x8, [x20, x9]
	str	x9, [sp]
	str	x0, [x20, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x19, #4001792
	ldr	x1, [x19, #3520]  // sel count
	mov	x0, x28
	bl	imp_objc_msgSend
	cbz	x0, L52100
	mov	x21, #0
	adrp	x8, #4001792
	ldr	x8, [x8, #3040]  // sel setTextAlignment:
	str	x8, [sp, #8]
	adrp	x8, #3997696
	ldr	x24, [x8, #3216]  // sel setAdjustsFontSizeToFitWidth:
	nop
	ldr	x25, [x8, #3224]
	nop
	ldr	x26, [x8, #3936]
	ldr	x27, [x19, #3520]
	adrp	x8, #2154496
	ldr	d8, [x8, #2008]
L5202c:
	mov	x23, x28
	adrp	x8, #4022272
	ldr	x0, [x8, #2656]
	ldr	x19, [sp, #24]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x28, x0
	ldr	x1, [sp, #8]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x22
	mov	x2, x28
	bl	imp_objc_msgSend
	ldr	x8, [sp, #16]
	ldr	x0, [x20, x8]
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	cbz	x21, L520dc
	adrp	x8, #4022272
	ldr	x0, [x8, #2744]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x8, [sp]
	ldr	x0, [x20, x8]
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L520dc:
	mov	x0, x28
	bl	imp_objc_release
	add	x21, x21, #1
	mov	x28, x23
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x21, x0
	b.lo	L5202c
L52100:
	adrp	x8, #4022272
	ldr	x0, [x8, #3376]
	adrp	x8, #3997696
	ldr	x21, [x8, #2984]  // sel layer
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4026368
	ldrsw	x19, [x8, #2264]
	ldr	x8, [x20, x19]
	str	x0, [x20, x19]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4022272
	ldr	x0, [x8, #2696]
	adrp	x8, #3997696
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #3997696
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x20, x19]
	adrp	x8, #4005888
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x20, x19]
	adrp	x8, #4001792
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x20, x19]
	adrp	x8, #4001792
	ldr	x1, [x8]  // sel addSublayer:
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3997696
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4005888
	ldr	x3, [x8, #1496]  // sel tapped:forEvent:
	adrp	x8, #4001792
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x20
	mov	x2, x20
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x8, #4005888
	ldr	x1, [x8, #1136]  // sel paint
	mov	x0, x20
	bl	imp_objc_msgSend
L5220c:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #160
	ret

// @function 5223c CLDSegments -setChosen: v24@0:8q16
CLDSegments_setChosen__5223c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4026368
	ldrsw	x8, [x8, #2248]
	str	x2, [x0, x8]
	adrp	x8, #4005888
	ldr	x1, [x8, #1136]  // sel paint
	bl	imp_objc_msgSend
	adrp	x8, #4005888
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 5227c CLDSegments -paint v16@0:8
CLDSegments_paint_5227c:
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
	adrp	x8, #3645440
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #4022272
	ldr	x0, [x8, #2640]
	adrp	x8, #3997696
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3997696
	ldr	x21, [x8, #3240]  // sel textMuted
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3997696
	ldr	x22, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2154496
	ldr	d8, [x8, #1624]
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	adrp	x8, #3997696
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4026368
	ldrsw	x8, [x8, #2264]
	ldr	x0, [x19, x8]
	adrp	x8, #4005888
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3997696
	ldr	x1, [x8, #3208]  // sel surface
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3997696
	ldr	x1, [x8, #3096]  // sel accentBright
	str	x20, [sp, #88]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2154496
	ldr	d0, [x8, #1664]
	mov	x0, x24
	mov	x1, x25
	bl	sub_4fa4c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4026368
	ldrsw	x8, [x8, #2252]
	ldr	x0, [x19, x8]
	adrp	x8, #3997696
	ldr	x23, [x8, #2976]  // sel setBackgroundColor:
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	adrp	x8, #4026368
	ldrsw	x8, [x8, #2260]
	str	x19, [sp, #80]
	ldr	x0, [x19, x8]
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #3997696
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	add	x3, sp, #160
	str	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L524d8
	mov	x26, x0
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
L52438:
	mov	x20, #0
L5243c:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L52454
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L52454:
	ldr	x8, [sp, #104]
	ldr	x27, [x8, x20, lsl #3]
	ldr	x0, [sp, #88]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x27
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x20, x26
	b.lo	L5243c
	add	x2, sp, #96
	add	x3, sp, #160
	mov	x0, x24
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L52438
L524d8:
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4026368
	ldrsw	x23, [x8, #2256]
	ldr	x20, [sp, #80]
	ldr	x0, [x20, x23]
	adrp	x19, #3997696
	ldr	x1, [x19, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L52704
	mov	x21, #0
	adrp	x8, #4026368
	ldrsw	x9, [x8, #2248]
	nop
	ldrsw	x8, [x8, #2244]
	stp	x8, x9, [sp, #64]
	adrp	x8, #3997696
	ldr	x22, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x8, [x8, #3912]
	str	x8, [sp, #8]
	adrp	x8, #3997696
	ldr	x8, [x8, #3192]  // sel setText:
	str	x8, [sp, #56]
	adrp	x8, #3645440
	ldr	x8, [x8, #520]
	ldr	d8, [x8]
	adrp	x8, #3997696
	ldr	x9, [x8, #3232]  // sel bodyFontOfSize:weight:
	nop
	ldr	x8, [x8, #3056]
	stp	x8, x9, [sp, #40]
	adrp	x8, #3997696
	ldr	x9, [x8, #3064]  // sel textPrimary
	nop
	ldr	x8, [x8, #3072]
	stp	x8, x9, [sp, #24]
	ldr	x8, [x19, #3520]
	str	x8, [sp, #16]
	fmov	d9, #14.00000000
L52578:
	ldr	x8, [sp, #72]
	ldr	x19, [x20, x8]
	ldr	x8, [sp, #64]
	ldr	x0, [x20, x8]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cmp	x21, x19
	b.ne	L525dc
	adrp	x0, #3764224  // str "\u2713 "
	add	x0, x0, #1792
	ldr	x1, [sp, #8]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	w20, #0
	mov	w19, #1
	mov	x26, x24
	mov	x24, x0
	b	L525e8
L525dc:
	mov	w19, #0
	mov	w20, #1
	mov	x27, x24
L525e8:
	ldr	x8, [sp, #80]
	ldr	x0, [x8, x23]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #56]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	cbz	w20, L52628
	mov	x0, x27
	bl	imp_objc_release
L52628:
	cbz	w19, L5263c
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L5263c:
	ldr	x19, [sp, #88]
	mov	x0, x19
	ldr	x1, [sp, #48]
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x20, [sp, #80]
	ldr	x0, [x20, x23]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #40]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x20, x23]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #24]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	add	x21, x21, #1
	ldr	x0, [x20, x23]
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	cmp	x21, x0
	b.lo	L52578
L52704:
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3645440
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L52748
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	add	sp, sp, #416
	ret
L52748:
	bl	imp___stack_chk_fail

// @function 5274c CLDSegments -layoutSubviews v16@0:8
CLDSegments_layoutSubviews_5274c:
	sub	sp, sp, #144
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	adrp	x8, #4026368
	ldr	x8, [x8, #1296]
	stp	x0, x8, [sp]
	adrp	x8, #4001792
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3997696
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	adrp	x8, #4026368
	ldrsw	x25, [x8, #2256]
	ldr	x0, [x19, x25]
	adrp	x8, #3997696
	ldr	x20, [x8, #3520]  // sel count
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	ucvtf	d0, x8
	fdiv	d9, d9, d0
	fmov	d11, #0.50000000
	fmul	d10, d8, d11
	adrp	x8, #3997696
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3997696
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #4026368
	ldrsw	x24, [x8, #2264]
	ldr	x0, [x19, x24]
	adrp	x8, #3997696
	ldr	x21, [x8, #3120]  // sel setFrame:
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4022272
	ldr	x23, [x8, #3200]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v4.16b, v11.16b
	mov	v5.16b, v11.16b
	bl	imp_CGRectInset
	fmov	d12, #-0.50000000
	fadd	d4, d10, d12
	adrp	x8, #4005888
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #4001792
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x24]
	adrp	x8, #4001792
	ldr	x1, [x8, #4056]  // sel setPath:
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x25]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x26, #3997696
	cbz	x0, L52944
	mov	x22, #0
	fmov	d0, #-12.00000000
	fadd	d10, d9, d0
	ldr	x23, [x26, #3632]
	fmov	d13, #6.00000000
L528e4:
	ucvtf	d0, x22
	fmul	d0, d9, d0
	fadd	d11, d0, d13
	ldr	x0, [x19, x25]
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	fmov	d1, xzr
	mov	x1, x21
	mov	v0.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	add	x22, x22, #1
	ldr	x0, [x19, x25]
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.lo	L528e4
L52944:
	adrp	x8, #4026368
	ldrsw	x24, [x8, #2260]
	ldr	x0, [x19, x24]
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L529c8
	mov	x2, #0
	ldr	x22, [x26, #3632]
	fmov	d10, #1.00000000
L52968:
	add	x26, x2, #1
	ucvtf	d0, x26
	fmul	d0, d9, d0
	fadd	d11, d0, d12
	ldr	x0, [x19, x24]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	fmov	d1, xzr
	mov	x1, x21
	mov	v0.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x19, x24]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x26
	cmp	x26, x0
	b.lo	L52968
L529c8:
	adrp	x8, #4026368
	ldrsw	x23, [x8, #2248]
	ldr	x24, [x19, x23]
	adrp	x22, #4026368
	tbnz	x24, #63, L52a38
	ldr	x0, [x19, x25]
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x24, x0
	b.ge	L52a18
	ldr	d0, [x19, x23]
	scvtf	d0, d0
	fmul	d0, d9, d0
	ldrsw	x8, [x22, #2252]
	ldr	x0, [x19, x8]
	fmov	d1, xzr
	mov	x1, x21
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
L52a18:
	ldr	x21, [x19, x23]
	tbnz	x21, #63, L52a38
	ldr	x0, [x19, x25]
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x21, x0
	cset	w2, ge
	b	L52a3c
L52a38:
	mov	w2, #1
L52a3c:
	ldrsw	x8, [x22, #2252]
	ldr	x0, [x19, x8]
	adrp	x8, #3997696
	ldr	x1, [x8, #3160]  // sel setHidden:
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	add	sp, sp, #144
	ret

// @function 52a78 CLDSegments -tapped:forEvent: v32@0:8@16@24
CLDSegments_tapped_forEvent__52a78:
	sub	sp, sp, #112
	stp	d9, d8, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	adrp	x8, #4001792
	ldr	x1, [x8, #1336]  // sel allTouches
	mov	x0, x3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4001792
	ldr	x1, [x8, #1344]  // sel anyObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4001792
	ldr	x1, [x8, #1368]  // sel locationInView:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3997696
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	adrp	x8, #4026368
	ldrsw	x22, [x8, #2256]
	ldr	x0, [x19, x22]
	adrp	x8, #3997696
	ldr	x21, [x8, #3520]  // sel count
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	ucvtf	d0, x8
	fdiv	d0, d9, d0
	fmov	d1, #1.00000000
	fmaxnm	d0, d0, d1
	fdiv	d0, d8, d0
	fcvtms	x20, d0
	tbnz	x20, #63, L52c54
	ldr	x0, [x19, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, x20
	b.le	L52c54
	adrp	x8, #4026368
	ldrsw	x22, [x8, #2248]
	ldr	x8, [x19, x22]
	cmp	x8, x20
	b.eq	L52c54
	adrp	x8, #4022272
	ldr	x0, [x8, #2720]
	adrp	x8, #3997696
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3997696
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	str	x20, [x19, x22]
	adrp	x8, #4022272
	ldr	x0, [x8, #2744]
	adrp	x8, #3645440
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2154496
	ldr	d0, [x8, #1600]
	adr	x8, #184
	nop
	adrp	x9, #3645440
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #3997696
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2154496
	ldr	d2, [x8, #1568]
	nop
	ldr	d0, [x8, #1880]
	fmov	d1, xzr
	add	x3, sp, #8
	mov	v3.16b, v0.16b
	mov	w2, #4
	mov	x4, #0
	bl	imp_objc_msgSend
	adrp	x8, #4005888
	ldr	x21, [x8, #1504]  // sel onPick
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L52c54
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [x0, #16]
	mov	x1, x20
	blr	x8
	mov	x0, x19
	bl	imp_objc_release
L52c54:
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #112
	ret

// @function 52cd0 CLDSegments -.cxx_destruct v16@0:8
CLDSegments__cxx_destruct_52cd0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4026368
	ldrsw	x8, [x8, #2268]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4026368
	ldrsw	x8, [x8, #2252]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4026368
	ldrsw	x8, [x8, #2264]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4026368
	ldrsw	x8, [x8, #2260]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4026368
	ldrsw	x8, [x8, #2256]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4026368
	ldrsw	x8, [x8, #2244]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
