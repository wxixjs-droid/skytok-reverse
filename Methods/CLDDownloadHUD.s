// @function d1134 CLDDownloadHUD +showInKeyWindow @16@0:8
CLDDownloadHUD_class_showInKeyWindow_d1134:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3502080
	ldr	x0, [x8, #3872]
	adrp	x8, #3477504
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #3489792
	ldr	x1, [x8, #4080]  // sel build
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function d1174 CLDDownloadHUD -build v16@0:8
CLDDownloadHUD_build_d1174:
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
	mov	x19, x0
	add	x9, sp, #272
	adrp	x8, #3125248
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-136]
	movi	v0.16b, #0
	stp	q0, q0, [x9, #64]
	stp	q0, q0, [x9, #96]
	adrp	x8, #3502080
	ldr	x0, [x8, #2992]
	adrp	x8, #3481600
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3477504
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #336
	add	x3, sp, #552
	mov	x0, x21
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ld1e18
	mov	x20, x0
	str	x19, [sp, #80]
	str	xzr, [sp, #48]
	ldr	x8, [sp, #352]
	ldr	x26, [x8]
	adrp	x19, #3481600
	adrp	x27, #3502080
Ld1240:
	mov	x28, #0
	adrp	x8, #3477504
	ldr	x22, [x8, #2928]  // sel class
	nop
	ldr	x23, [x8, #2936]
	ldr	x24, [x19, #1520]
Ld1258:
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	Ld1270
	mov	x0, x21
	bl	imp_objc_enumerationMutation
Ld1270:
	ldr	x8, [sp, #344]
	ldr	x25, [x8, x28, lsl #3]
	ldr	x0, [x27, #3000]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, Ld12c0
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	cbnz	x0, Ld12c0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	str	x25, [sp, #48]
Ld12c0:
	add	x28, x28, #1
	cmp	x28, x20
	b.lo	Ld1258
	add	x2, sp, #336
	add	x3, sp, #552
	mov	x0, x21
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, Ld1240
	mov	x0, x21
	bl	imp_objc_release
	ldr	x19, [sp, #48]
	cbz	x19, Ld1e20
	adrp	x8, #3502080
	ldr	x0, [x8, #3424]
	bl	imp_objc_alloc
	adrp	x8, #3485696
	ldr	x1, [x8, #384]  // sel initWithWindowScene:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #3125248
	ldr	x8, [x8, #712]
	ldr	d0, [x8]
	fmov	d1, #5.00000000
	fadd	d0, d0, d1
	adrp	x8, #3485696
	ldr	x1, [x8, #392]  // sel setWindowLevel:
	bl	imp_objc_msgSend
	adrp	x8, #3481600
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3502080
	ldr	x0, [x8, #2696]
	mov	x22, x8
	adrp	x8, #3477504
	ldr	x1, [x8, #3280]  // sel clearColor
	str	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3477504
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3477504
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3489792
	ldr	x1, [x8, #4088]  // sel setWindow:
	ldr	x24, [sp, #80]
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #3477504
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	adrp	x8, #3481600
	ldr	x1, [x8, #144]  // sel safeAreaInsets
	mov	x0, x19
	bl	imp_objc_msgSend
	fmov	d1, #20.00000000
	fmax	d10, d0, d1
	mov	x8, #-4589168020290535424
	fmov	d0, x8
	fadd	d0, d8, d0
	adrp	x8, #1634304
	ldr	d1, [x8, #1936]
	fmin	d0, d0, d1
	str	d0, [x24, #104]
	mov	x8, #4633078116657397760
	str	x8, [x24, #112]
	adrp	x8, #3502080
	ldr	x0, [x8, #2744]
	bl	imp_objc_alloc
	ldp	d2, d3, [x24, #104]
	fsub	d0, d8, d2
	fmov	d9, #0.50000000
	fmul	d0, d0, d9
	fmov	d1, #6.00000000
	fadd	d1, d10, d1
	adrp	x8, #3477504
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	bl	imp_objc_msgSend
	ldr	x8, [x24, #8]
	str	x0, [x24, #8]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x2, [x24, #8]
	adrp	x8, #3477504
	ldr	x1, [x8, #3032]  // sel addSubview:
	str	x1, [sp, #24]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3502080
	ldr	x0, [x8, #3376]
	adrp	x8, #3477504
	ldr	x23, [x8, #2984]  // sel layer
	mov	x1, x23
	str	x23, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x24, #16]
	str	x0, [x24, #16]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x22, #2696]
	adrp	x8, #3481600
	ldr	x26, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	adrp	x8, #1634304
	ldr	d0, [x8, #3136]
	nop
	ldr	d2, [x8, #3056]
	adrp	x8, #1638400
	ldr	d8, [x8, #72]
	mov	x1, x26
	mov	v1.16b, v0.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #3477504
	ldr	x21, [x8, #3136]  // sel CGColor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x24, #16]
	adrp	x8, #3485696
	ldr	x1, [x8, #824]  // sel setFillColor:
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x22, #2696]
	adrp	x8, #3477504
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	mov	x27, x21
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x24, #16]
	adrp	x8, #3481600
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x24, #16]
	adrp	x8, #3481600
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	adrp	x8, #1634304
	ldr	s0, [x8, #2416]
	bl	imp_objc_msgSend
	ldr	x0, [x24, #16]
	adrp	x8, #3481600
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	fmov	d0, #10.00000000
	bl	imp_objc_msgSend
	ldr	x0, [x24, #16]
	adrp	x8, #3481600
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	fmov	d1, #4.00000000
	fmov	d0, xzr
	bl	imp_objc_msgSend
	ldp	d2, d3, [x24, #104]
	fmul	d0, d2, d9
	fmul	d1, d3, d9
	mov	x8, #4629981891913580544
	fmov	d4, x8
	fmov	d5, xzr
	bl	sub_d1e84
	mov	x20, x0
	ldr	x0, [x24, #16]
	adrp	x8, #3481600
	ldr	x1, [x8, #4056]  // sel setPath:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_CGPathRelease
	ldr	x0, [x24, #8]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x24, #16]
	adrp	x8, #3481600
	ldr	x1, [x8]  // sel addSublayer:
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3502080
	ldr	x0, [x8, #2656]
	adrp	x8, #3477504
	ldr	x25, [x8, #3184]  // sel new
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	x8, [x24, #48]
	str	x0, [x24, #48]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3502080
	ldr	x0, [x8, #2640]
	adrp	x8, #3477504
	ldr	x28, [x8, #2720]  // sel shared
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3125248
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #3477504
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	str	x1, [sp, #32]
	fmov	d0, #14.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x24, #48]
	adrp	x8, #3477504
	ldr	x23, [x8, #3056]  // sel setFont:
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x22, #2696]
	adrp	x8, #1634304
	ldr	d0, [x8, #1864]
	adrp	x8, #1638400
	ldr	d1, [x8, #600]
	fmov	d9, #1.00000000
	mov	x1, x26
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x24, #48]
	adrp	x8, #3477504
	ldr	x22, [x8, #3072]  // sel setTextColor:
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x24, #48]
	adrp	x8, #3477504
	ldr	x21, [x8, #3040]  // sel setTextAlignment:
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	d0, [x24, #104]
	mov	x8, #-4593671619917905920
	fmov	d1, x8
	fadd	d2, d0, d1
	ldr	x0, [x24, #48]
	adrp	x8, #3477504
	ldr	x1, [x8, #3120]  // sel setFrame:
	fmov	d0, #16.00000000
	fmov	d1, #9.00000000
	fmov	d3, #18.00000000
	bl	imp_objc_msgSend
	ldr	x0, [x24, #8]
	ldr	x2, [x24, #48]
	ldr	x26, [sp, #24]
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #3502080
	ldr	x0, [x8, #2656]
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	x8, [x24, #56]
	str	x0, [x24, #56]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3502080
	ldr	x0, [x8, #2640]
	mov	x1, x28
	mov	x25, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3125248
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	fmov	d0, #12.00000000
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [x24, #56]
	mov	x1, x23
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3502080
	ldr	x0, [x8, #2696]
	adrp	x8, #3481600
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	fmov	d1, #0.75000000
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x24, #56]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x24, #56]
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x24, #56]
	adrp	x8, #3481600
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	ldr	x0, [x24, #8]
	ldr	x2, [x24, #56]
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #3502080
	ldr	x0, [x8, #2640]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3477504
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x20, #3502080
	ldr	x0, [x20, #3376]
	ldr	x21, [sp, #16]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x24, #24]
	str	x0, [x24, #24]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #3376]
	mov	x26, x21
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x24, #32]
	str	x0, [x24, #32]
	mov	x0, x8
	bl	imp_objc_release
	movi	v0.16b, #0
	add	x8, sp, #272
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [x8]
	ldr	x9, [x24, #32]
	ldr	x8, [x24, #24]
	stp	x9, x8, [sp, #408]
	adrp	x8, #3502080
	ldr	x0, [x8, #2592]
	adrp	x8, #3477504
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #408
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	add	x2, sp, #272
	add	x3, sp, #424
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ld1a48
	mov	x20, x0
	str	x23, [sp, #8]
	str	x19, [sp, #24]
	ldr	x8, [sp, #288]
	ldr	x24, [x8]
	adrp	x8, #3125248
	ldr	x8, [x8, #960]
	ldr	x28, [x8]
Ld1960:
	mov	x25, #0
	adrp	x8, #3493888
	ldr	x21, [x8]  // sel setLineCap:
Ld196c:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Ld1984
	mov	x0, x22
	bl	imp_objc_enumerationMutation
Ld1984:
	ldr	x8, [sp, #280]
	ldr	x19, [x8, x25, lsl #3]
	adrp	x8, #3502080
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	mov	x2, x28
	bl	imp_objc_msgSend
	ldr	x8, [sp, #80]
	ldr	x0, [x8, #8]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #56]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	add	x25, x25, #1
	cmp	x25, x20
	b.lo	Ld196c
	add	x2, sp, #272
	add	x3, sp, #424
	mov	x0, x22
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, Ld1960
	ldr	x24, [sp, #80]
	ldr	x25, [sp, #24]
	ldr	x23, [sp, #8]
	b	Ld1a60
Ld1a48:
	adrp	x8, #3125248
	ldr	x8, [x8, #960]
	ldr	x28, [x8]
	adrp	x8, #3493888
	ldr	x21, [x8]  // sel setLineCap:
	mov	x25, x19
Ld1a60:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x24, #24]
	adrp	x8, #3485696
	ldr	x22, [x8, #856]  // sel setStrokeColor:
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [x24, #24]
	adrp	x8, #3481600
	ldr	x23, [x8, #2288]  // sel setLineWidth:
	fmov	d0, #3.00000000
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #3477504
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #1634304
	ldr	d0, [x8, #1880]
	str	x19, [sp, #80]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x24, #32]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x24, #32]
	fmov	d0, #2.00000000
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #3502080
	ldr	x0, [x8, #3376]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x24, #40]
	str	x0, [x24, #40]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x20, #3502080
	ldr	x0, [x20, #2696]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x24, #40]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x20, #2696]
	adrp	x8, #3481600
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x24, #40]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x24, #40]
	fmov	d0, #3.50000000
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x0, [x24, #40]
	mov	x1, x21
	mov	x2, x28
	bl	imp_objc_msgSend
	adrp	x8, #3125248
	ldr	x8, [x8, #968]
	ldr	x2, [x8]
	ldr	x0, [x24, #40]
	adrp	x8, #3493888
	ldr	x1, [x8, #8]  // sel setLineJoin:
	bl	imp_objc_msgSend
	ldr	x0, [x24, #40]
	adrp	x8, #3493888
	ldr	x1, [x8, #16]  // sel setStrokeEnd:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	ldr	x0, [x24, #8]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x2, [x24, #40]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x8, #-4616189618054758400
	str	x8, [x24, #72]
	str	xzr, [x24, #96]
	adrp	x8, #3502080
	ldr	x0, [x8, #3576]
	adrp	x8, #3477504
	ldr	x3, [x8, #3152]  // sel tick
	adrp	x8, #3485696
	ldr	x1, [x8, #1592]  // sel displayLinkWithTarget:selector:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x24, #64]
	str	x0, [x24, #64]
	mov	x0, x8
	bl	imp_objc_release
	mov	w8, #1114636288
	fmov	s1, w8
	fmov	s0, #30.00000000
	mov	v2.16b, v1.16b
	bl	imp_CAFrameRateRangeMake
	ldr	x0, [x24, #64]
	adrp	x8, #3485696
	ldr	x1, [x8, #816]  // sel setPreferredFrameRateRange:
	bl	imp_objc_msgSend
	ldr	x19, [x24, #64]
	adrp	x8, #3502080
	ldr	x0, [x8, #3584]
	adrp	x8, #3485696
	ldr	x1, [x8, #1600]  // sel mainRunLoop
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3125248
	ldr	x8, [x8, #264]
	ldr	x3, [x8]
	adrp	x8, #3485696
	ldr	x1, [x8, #1608]  // sel addToRunLoop:forMode:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x0, sp, #264
	mov	x1, x24
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	x1, #24576
	movk	x1, #57629, lsl #16
	movk	x1, #55, lsl #32
	bl	imp_dispatch_time
	mov	x19, x0
	adrp	x21, #3125248
	ldr	x21, [x21, #768]
	str	x21, [sp, #224]
	adrp	x8, #1634304
	ldr	d8, [x8, #1600]
	str	d8, [sp, #232]
	adr	x8, #864
	nop
	adrp	x9, #3125248
	add	x9, x9, #2176
	stp	x8, x9, [sp, #240]
	add	x8, sp, #224
	add	x20, x8, #32
	add	x1, sp, #264
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x1, #3125248
	ldr	x1, [x1, #808]
	add	x2, sp, #224
	mov	x0, x19
	bl	imp_dispatch_after
	ldr	x0, [x24, #8]
	fmov	d0, xzr
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	adrp	x8, #1634304
	ldr	d0, [x8, #1624]
	add	x8, sp, #176
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x24, #8]
	ldp	q0, q1, [sp, #176]
	stp	q0, q1, [sp, #128]
	ldr	q0, [sp, #208]
	str	q0, [sp, #160]
	adrp	x8, #3477504
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #128
	bl	imp_objc_msgSend
	adrp	x8, #3502080
	ldr	x0, [x8, #2744]
	str	x21, [sp, #88]
	adr	x8, #796
	nop
	adrp	x9, #3125248
	add	x9, x9, #2368
	str	d8, [sp, #96]
	stp	x8, x9, [sp, #104]
	str	x24, [sp, #120]
	adrp	x8, #3477504
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #1634304
	ldr	d0, [x8, #1656]
	fmov	d2, #0.75000000
	fmov	d3, #0.50000000
	fmov	d1, xzr
	add	x3, sp, #88
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #264
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x21, [sp, #48]
Ld1e18:
	mov	x0, x21
	bl	imp_objc_release
Ld1e20:
	ldur	x8, [x29, #-136]
	adrp	x9, #3125248
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ld1e60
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
Ld1e60:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #264
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function d2134 CLDDownloadHUD -tick v16@0:8
CLDDownloadHUD_tick_d2134:
	sub	sp, sp, #160
	stp	d15, d14, [sp, #16]
	stp	d13, d12, [sp, #32]
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	ldrb	w8, [x0, #120]
	cbz	w8, Ld2194
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	ldp	d13, d12, [sp, #32]
	ldp	d15, d14, [sp, #16]
	add	sp, sp, #160
	ret
Ld2194:
	mov	x19, x0
	ldr	d0, [x0, #72]
	fcmp	d0, #0.0
	fmov	d1, #1.00000000
	fcsel	d0, d1, d0, mi
	ldr	q2, [x0, #80]
	fsub	d0, d0, d2
	adrp	x8, #1630208
	ldr	d3, [x8, #1888]
	fmul	d0, d0, d3
	adrp	x8, #1925120
	add	x8, x8, #1952
	ld1r	{ v3.2d }, [x8]
	mov	v3.d[0], v0.d[0]
	fadd	v0.2d, v2.2d, v3.2d
	str	q0, [x0, #80]
	b.mi	Ld2224
	fcmp	d0, #0.0
	b.mi	Ld2224
	adrp	x8, #1634304
	ldr	d1, [x8, #408]
	fadd	d1, d0, d1
	adrp	x8, #1630208
	ldr	d2, [x8, #1712]
	fdiv	d1, d1, d2
	fmov	d3, #1.00000000
	fmin	d1, d1, d3
	fmov	d4, xzr
	fmaxnm	d1, d1, d4
	nop
	ldr	d5, [x8, #1864]
	fsub	d5, d5, d0
	fdiv	d2, d5, d2
	fmin	d2, d2, d3
	fmaxnm	d2, d2, d4
	fmul	d1, d1, d2
Ld2224:
	ldp	d2, d3, [x19, #96]
	fsub	d1, d1, d2
	adrp	x8, #1630208
	ldr	d4, [x8, #1792]
	fmul	d1, d1, d4
	fadd	d1, d2, d1
	str	d1, [x19, #96]
	fmov	d12, #-22.00000000
	fadd	d8, d3, d12
	ldr	d1, [x19, #112]
	fmov	d2, #-16.00000000
	fadd	d9, d1, d2
	fadd	d1, d8, d12
	fmul	d0, d0, d1
	fmov	d13, #22.00000000
	fadd	d11, d0, d13
	adrp	x24, #3497984
	ldr	x0, [x24, #3200]
	adrp	x8, #3477504
	ldr	x21, [x8, #2232]  // sel bezierPath
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fcmp	d11, d13
	b.ge	Ld22a4
	adrp	x8, #3477504
	ldr	x23, [x8, #2240]  // sel moveToPoint:
	nop
	ldr	x22, [x8, #2280]
	b	Ld2324
Ld22a4:
	str	d8, [sp, #8]
	adrp	x8, #3477504
	ldr	x22, [x8, #2280]  // sel addLineToPoint:
	nop
	ldr	x23, [x8, #2240]
	mov	x25, #4630826316843712512
	adrp	x8, #1630208
	ldr	d14, [x8, #2032]
	fmov	d15, #3.00000000
	fmov	d8, #1.50000000
	mov	v10.16b, v13.16b
Ld22d0:
	fadd	d0, d10, d12
	fmov	d1, x25
	fdiv	d0, d0, d1
	ldr	d1, [x19, #88]
	fsub	d0, d0, d1
	fmul	d0, d0, d14
	fadd	d0, d0, d0
	bl	imp_sin
	fmul	d0, d0, d15
	ldr	d1, [x19, #96]
	fmul	d0, d1, d0
	fadd	d1, d9, d0
	fcmp	d10, d13
	csel	x1, x23, x22, eq
	mov	x0, x20
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	fadd	d10, d10, d8
	fcmp	d10, d11
	b.ls	Ld22d0
	ldr	d8, [sp, #8]
Ld2324:
	ldr	x0, [x24, #3200]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	fmov	d0, #6.00000000
	fadd	d10, d11, d0
	fcmp	d8, d10
	fcsel	d0, d8, d10, mi
	mov	x1, x23
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x22
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x23, #3497984
	ldr	x0, [x23, #2856]
	adrp	x8, #3477504
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2856]
	adrp	x8, #3477504
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	fmov	d0, #24.00000000
	fcmp	d11, d0
	adrp	x24, #3477504
	b.le	Ld23bc
	mov	x0, x20
	bl	imp_objc_retainAutorelease
	ldr	x1, [x24, #4048]
	bl	imp_objc_msgSend
	mov	x2, x0
	b	Ld23c0
Ld23bc:
	mov	x2, #0
Ld23c0:
	ldr	x0, [x19, #24]
	adrp	x8, #3477504
	ldr	x22, [x8, #4056]  // sel setPath:
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d10, d8
	b.pl	Ld23f4
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	ldr	x1, [x24, #4048]
	bl	imp_objc_msgSend
	mov	x2, x0
	b	Ld23f8
Ld23f4:
	mov	x2, #0
Ld23f8:
	ldr	x0, [x19, #32]
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2856]
	adrp	x8, #3477504
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	ldp	d13, d12, [sp, #32]
	ldp	d15, d14, [sp, #16]
	add	sp, sp, #160
	b	imp_objc_release

// @function d244c CLDDownloadHUD -setTitle:subtitle: v32@0:8@16@24
CLDDownloadHUD_setTitle_subtitle__d244c:
	ldr	x0, [x0, #48]
	adrp	x8, #3473408
	ldr	x1, [x8, #3192]  // sel setText:
	b	imp_objc_msgSend

// @function d245c CLDDownloadHUD -setProgress: v24@0:8d16
CLDDownloadHUD_setProgress__d245c:
	fmov	d1, #1.00000000
	fmin	d0, d0, d1
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	str	d0, [x0, #72]
	ret

// @function d2474 CLDDownloadHUD -endWithColor:words:ok: v36@0:8@16@24B32
CLDDownloadHUD_endWithColor_words_ok__d2474:
	sub	sp, sp, #400
	stp	d11, d10, [sp, #272]
	stp	d9, d8, [sp, #288]
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	mov	x22, x4
	mov	x21, x3
	mov	x20, x0
	adrp	x8, #3121152
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	ldrb	w8, [x20, #120]
	cbnz	w8, Ld2f20
	mov	w8, #1
	strb	w8, [x20, #120]
	ldr	x0, [x20, #64]
	adrp	x8, #3477504
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	ldr	x0, [x20, #64]
	str	xzr, [x20, #64]
	bl	imp_objc_release
	adrp	x19, #3497984
	ldr	x0, [x19, #2856]
	adrp	x8, #3477504
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2856]
	adrp	x8, #3477504
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x20, #24]
	adrp	x8, #3477504
	ldr	x23, [x8, #4056]  // sel setPath:
	mov	x1, x23
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x20, #32]
	mov	x1, x23
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2856]
	adrp	x8, #3477504
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	stp	x24, x21, [sp, #64]
	cbz	w22, Ld2894
	fmov	d0, #0.50000000
	ldp	d2, d3, [x20, #104]
	fmul	d10, d2, d0
	fmul	d0, d3, d0
	fmov	d1, #2.00000000
	fadd	d8, d0, d1
	fmov	d9, #29.00000000
	fmov	d5, #1.00000000
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	mov	v4.16b, v9.16b
	bl	sub_d1e84
	str	x23, [sp, #56]
	mov	x23, x0
	adrp	x8, #3497984
	ldr	x0, [x8, #3480]
	adrp	x8, #3477504
	ldr	x22, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #3239936  // str "path"
	add	x2, x2, #1632
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x20, #16]
	adrp	x8, #3477504
	ldr	x1, [x8, #2000]  // sel path
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3481600
	ldr	x28, [x8, #728]  // sel setFromValue:
	mov	x0, x27
	mov	x1, x28
	bl	imp_objc_msgSend
	adrp	x8, #3481600
	ldr	x19, [x8, #736]  // sel setToValue:
	mov	x0, x27
	mov	x1, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #3481600
	ldr	x26, [x8, #8]  // sel setDuration:
	adrp	x8, #1630208
	ldr	d11, [x8, #3448]
	mov	x0, x27
	mov	x1, x26
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #3497984
	ldr	x0, [x8, #3704]
	adrp	x8, #3485696
	ldr	x1, [x8, #3256]  // sel functionWithControlPoints::::
	adrp	x8, #1925120
	ldr	s0, [x8, #1728]
	fmov	s3, #1.00000000
	fmov	s1, wzr
	fmov	s2, wzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #3088]  // sel setTimingFunction:
	mov	x0, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x20, #16]
	ldr	x1, [sp, #56]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_CGPathRelease
	ldr	x0, [x20, #16]
	adrp	x8, #3481600
	ldr	x25, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3280896  // str "morph"
	add	x3, x3, #128
	mov	x1, x25
	str	x27, [sp]
	mov	x2, x27
	bl	imp_objc_msgSend
	adrp	x8, #3497984
	ldr	x0, [x8, #3480]
	adrp	x2, #3239936  // str "fillColor"
	add	x2, x2, #1696
	str	x22, [sp, #8]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x20, #16]
	adrp	x8, #3481600
	ldr	x1, [x8, #1424]  // sel fillColor
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	str	x28, [sp, #16]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_retainAutorelease
	mov	x28, x0
	adrp	x8, #3473408
	ldr	x24, [x8, #3136]  // sel CGColor
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	str	x19, [sp, #32]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	str	x26, [sp, #40]
	mov	x1, x26
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_retainAutorelease
	mov	x28, x0
	mov	x19, x24
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x20, #16]
	adrp	x8, #3481600
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	ldr	x0, [x20, #16]
	adrp	x3, #3280896  // str "colour"
	add	x3, x3, #160
	str	x25, [sp, #24]
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #3497984
	ldr	x0, [x8, #3200]
	adrp	x8, #3477504
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	fmov	d0, #-10.00000000
	fadd	d0, d10, d0
	adrp	x8, #3477504
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	fmov	d0, #-3.00000000
	fadd	d0, d10, d0
	fmov	d1, #6.00000000
	fadd	d1, d8, d1
	adrp	x8, #3477504
	ldr	x26, [x8, #2280]  // sel addLineToPoint:
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	fmov	d0, #11.00000000
	fadd	d0, d10, d0
	fmov	d1, #-8.00000000
	fadd	d1, d8, d1
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_retainAutorelease
	adrp	x8, #3477504
	ldr	x1, [x8, #4048]  // sel CGPath
	str	x0, [sp, #48]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x20, #40]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	stur	xzr, [x29, #-184]
	adrp	x8, #3477504
	ldr	x1, [x8, #1800]  // sel getWhite:alpha:
	sub	x2, x29, #184
	mov	x0, x28
	mov	x3, #0
	bl	imp_objc_msgSend
	ldur	d0, [x29, #-184]
	adrp	x8, #3497984
	ldr	x0, [x8, #2696]
	adrp	x8, #1634304
	ldr	d1, [x8, #568]
	fcmp	d0, d1
	adrp	x8, #3477504
	b.le	Ld2ae8
	mov	x28, x8
	adrp	x8, #3477504
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1630208
	ldr	d0, [x8, #1712]
	fmov	d1, #1.00000000
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	w26, #0
	mov	w24, #1
	b	Ld2b00
Ld2894:
	mov	x0, x24
	bl	imp_objc_retainAutorelease
	adrp	x8, #3473408
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x20, #16]
	adrp	x8, #3481600
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	ldr	x0, [x20, #48]
	adrp	x8, #3473408
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #3497984
	ldr	x0, [x8, #3384]
	adrp	x8, #3477504
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #3280896  // str "position.x"
	add	x2, x2, #256
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x19, #3497984
	ldr	x0, [x19, #2576]
	adrp	x8, #3473408
	ldr	x26, [x8, #2736]  // sel numberWithInt:
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-176]
	ldr	x0, [x19, #2576]
	mov	x1, x26
	mov	w2, #-10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stur	x0, [x29, #-168]
	ldr	x0, [x19, #2576]
	mov	x1, x26
	mov	w2, #9
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-160]
	ldr	x0, [x19, #2576]
	mov	x1, x26
	mov	w2, #-6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	stur	x0, [x29, #-152]
	ldr	x0, [x19, #2576]
	mov	x1, x26
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	stur	x0, [x29, #-144]
	ldr	x0, [x19, #2576]
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-136]
	adrp	x8, #3497984
	ldr	x0, [x8, #2592]
	adrp	x8, #3473408
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #176
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3481600
	ldr	x1, [x8]  // sel setValues:
	mov	x0, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3489792
	ldr	x1, [x8, #24]  // sel setAdditive:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3481600
	ldr	x1, [x8, #8]  // sel setDuration:
	adrp	x8, #1630208
	ldr	d0, [x8, #1576]
	mov	x0, x22
	bl	imp_objc_msgSend
	ldr	x0, [x20, #8]
	adrp	x8, #3473408
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3248128  // str "shake"
	add	x3, x3, #3104
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3497984
	ldr	x0, [x8, #3240]
	adrp	x8, #3473408
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #3477504
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	w24, #4096
	movk	w24, #24414, lsl #16
	adrp	x19, #3121152
	add	x19, x19, #2368
	adrp	x25, #3121152
	ldr	x25, [x25, #768]
	adrp	x21, #1630208
	b	Ld2ed4
Ld2ae8:
	mov	x28, x8
	ldr	x1, [x8, #104]
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	w24, #0
	mov	w26, #1
Ld2b00:
	mov	x0, x27
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x25, x19
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x20, #40]
	adrp	x8, #3481600
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	bl	imp_objc_msgSend
	ldr	x22, [sp]
	cbz	w26, Ld2b3c
	mov	x0, x27
	bl	imp_objc_release
Ld2b3c:
	cbz	w24, Ld2b48
	mov	x0, x27
	bl	imp_objc_release
Ld2b48:
	adrp	x8, #3497984
	ldr	x0, [x8, #3480]
	adrp	x2, #3280896  // str "strokeEnd"
	add	x2, x2, #192
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x19, #3497984
	ldr	x0, [x19, #2576]
	adrp	x8, #3473408
	ldr	x24, [x8, #2736]  // sel numberWithInt:
	mov	x1, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x26
	ldr	x1, [sp, #16]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x19, #2576]
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	ldr	x1, [sp, #32]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	bl	imp_CACurrentMediaTime
	adrp	x8, #1630208
	ldr	d10, [x8, #1880]
	fadd	d0, d0, d10
	adrp	x8, #3477504
	ldr	x1, [x8, #2040]  // sel setBeginTime:
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #1634304
	ldr	d0, [x8, #584]
	mov	x0, x26
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	adrp	x8, #3121152
	ldr	x8, [x8, #888]
	ldr	x2, [x8]
	adrp	x8, #3481600
	ldr	x1, [x8, #752]  // sel setFillMode:
	mov	x0, x26
	bl	imp_objc_msgSend
	ldr	x0, [x20, #40]
	adrp	x8, #3489792
	ldr	x1, [x8, #16]  // sel setStrokeEnd:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	ldr	x0, [x20, #40]
	adrp	x3, #3280896  // str "draw"
	add	x3, x3, #224
	ldr	x1, [sp, #24]
	mov	x2, x26
	bl	imp_objc_msgSend
	adrp	x8, #3497984
	ldr	x0, [x8, #2744]
	adrp	x8, #3121152
	ldr	x8, [x8, #768]
	str	x8, [sp, #160]
	adrp	x21, #1630208
	ldr	d11, [x21, #1600]
	adr	x8, #764
	nop
	str	d11, [sp, #168]
	adrp	x19, #3121152
	add	x19, x19, #2368
	stp	x8, x19, [sp, #176]
	str	x20, [sp, #192]
	adrp	x8, #3477504
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	adrp	x8, #1630208
	ldr	d0, [x8, #1792]
	add	x2, sp, #160
	bl	imp_objc_msgSend
	ldr	x0, [x20, #56]
	adrp	x8, #3473408
	ldr	x1, [x8, #3192]  // sel setText:
	ldr	x2, [sp, #72]
	bl	imp_objc_msgSend
	fadd	d0, d8, d9
	fmov	d1, #8.00000000
	fadd	d1, d0, d1
	ldr	d0, [x20, #104]
	mov	x8, #4635329916471083008
	fmov	d2, x8
	fadd	d2, d0, d2
	ldr	x0, [x20, #56]
	adrp	x8, #3473408
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x8, #-4592545720011063296
	fmov	d0, x8
	fmov	d3, #18.00000000
	bl	imp_objc_msgSend
	adrp	x27, #3497984
	ldr	x0, [x27, #2696]
	ldr	x1, [x28, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x20, #56]
	adrp	x8, #3473408
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x27, #2696]
	adrp	x8, #3473408
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x25, x0
	ldr	x0, [x20, #56]
	adrp	x8, #3473408
	ldr	x24, [x8, #2984]  // sel layer
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3477504
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x20, #56]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3477504
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	adrp	x8, #1630208
	ldr	s0, [x8, #2056]
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x20, #56]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3477504
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	fmov	d0, #4.00000000
	bl	imp_objc_msgSend
	mov	x0, x25
	adrp	x25, #3121152
	ldr	x25, [x25, #768]
	bl	imp_objc_release
	adrp	x8, #3121152
	ldr	x8, [x8, #176]
	ldp	d8, d9, [x8]
	ldr	x0, [x20, #56]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3477504
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3497984
	ldr	x0, [x8, #2744]
	str	x25, [sp, #120]
	adr	x8, #312
	nop
	str	d11, [sp, #128]
	stp	x8, x19, [sp, #136]
	str	x20, [sp, #152]
	adrp	x8, #3477504
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	adrp	x8, #1630208
	ldr	d1, [x8, #1632]
	add	x3, sp, #120
	mov	v0.16b, v10.16b
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	adrp	x8, #3497984
	ldr	x0, [x8, #3240]
	adrp	x8, #3473408
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #3477504
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	w24, #45824
	movk	w24, #28991, lsl #16
Ld2ed4:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, #0
	mov	x1, x24
	bl	imp_dispatch_time
	str	x25, [sp, #80]
	ldr	d0, [x21, #1600]
	str	d0, [sp, #88]
	adr	x8, #168
	nop
	stp	x8, x19, [sp, #96]
	str	x20, [sp, #112]
	adrp	x1, #3121152
	ldr	x1, [x1, #808]
	add	x2, sp, #80
	bl	imp_dispatch_after
	ldp	x24, x21, [sp, #64]
Ld2f20:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #3121152
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ld2f70
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	ldp	d9, d8, [sp, #288]
	ldp	d11, d10, [sp, #272]
	add	sp, sp, #400
	ret
Ld2f70:
	bl	imp___stack_chk_fail

// @function d3110 CLDDownloadHUD -finishWithTitle:subtitle: v32@0:8@16@24
CLDDownloadHUD_finishWithTitle_subtitle__d3110:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x3
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, Ld3194
	adrp	x8, #3493888
	ldr	x0, [x8, #2632]
	adrp	x8, #3211264  // str ""
	add	x8, x8, #2368
	cmp	x19, #0
	csel	x8, x8, x19, eq
	adrp	x9, #3473408
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	stp	x8, x20, [sp]
	adrp	x2, #3223552  // str "%@ \u00b7 %@"
	add	x2, x2, #2816
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	Ld31a8
Ld3194:
	adrp	x8, #3211264  // str ""
	add	x8, x8, #2368
	cmp	x19, #0
	csel	x0, x8, x19, eq
	bl	imp_objc_retain
Ld31a8:
	mov	x22, x0
	adrp	x8, #3493888
	ldr	x0, [x8, #2640]
	adrp	x8, #3469312
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3485696
	ldr	x1, [x8, #32]  // sel endWithColor:words:ok:
	mov	x0, x21
	mov	x2, x24
	mov	x3, x22
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release

// @function d323c CLDDownloadHUD -failWithTitle: v24@0:8@16
CLDDownloadHUD_failWithTitle__d323c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3493888
	ldr	x20, [x8, #2696]
	adrp	x8, #3473408
	ldr	x21, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #1630208
	ldr	d0, [x8, #88]
	adrp	x8, #1626112
	ldr	d1, [x8, #1888]
	nop
	ldr	d2, [x8, #1792]
	adrp	x8, #1630208
	ldr	d3, [x8, #72]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3211264  // str ""
	add	x8, x8, #2368
	cmp	x22, #0
	csel	x3, x8, x22, eq
	adrp	x8, #3485696
	ldr	x1, [x8, #32]  // sel endWithColor:words:ok:
	mov	x0, x19
	mov	x2, x20
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function d32fc CLDDownloadHUD -.cxx_destruct v16@0:8
CLDDownloadHUD__cxx_destruct_d32fc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #128
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #64
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #56
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #48
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #40
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #32
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #24
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #16
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
