// @function 1e4674 CLDInfoCardView -initWithFrame:icon:tint:title:body:details: @88@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16@48@56@64@72@80
CLDInfoCardView_initWithFrame_icon_tint_title_body_details__1e4674:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #448
	mov	x19, x6
	mov	x20, x5
	mov	x21, x4
	mov	x22, x3
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v0.16b
	mov	x23, x0
	adrp	x8, #1998848
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #136]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2379776
	ldr	x8, [x8, #1616]
	stp	x23, x8, [sp, #216]
	adrp	x8, #2351104
	ldr	x20, [x8, #2952]  // sel initWithFrame:
	add	x0, sp, #216
	mov	x1, x20
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSendSuper2
	mov	x23, x0
	cbz	x0, L1e50b0
	stp	x19, x21, [sp, #104]
	adrp	x8, #2375680
	ldr	x0, [x8, #2640]
	adrp	x8, #2351104
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	adrp	x8, #2359296
	ldr	x1, [x8, #560]  // sel traitCollection
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2359296
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2351104
	ldr	x21, [x8, #3024]  // sel setAutoresizingMask:
	mov	x0, x23
	mov	x1, x21
	mov	w2, #18
	bl	imp_objc_msgSend
	adrp	x24, #2375680
	ldr	x0, [x24, #2744]
	bl	imp_objc_alloc
	mov	x22, x0
	adrp	x8, #2351104
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2383872
	ldrsw	x22, [x8, #376]
	ldr	x8, [x23, x22]
	str	x0, [x23, x22]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2359296
	ldr	x1, [x8, #2696]  // sel autoresizingMask
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x23, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x19, #2375680
	ldr	x0, [x19, #2696]
	adrp	x8, #2355200
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d1, #507436
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x23, x22]
	adrp	x8, #2351104
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	str	x1, [sp, #96]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [x23, x22]
	adrp	x8, #2375680
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	adrp	x8, #2367488
	ldr	x3, [x8, #2360]  // sel dismiss
	adrp	x8, #2355200
	ldr	x1, [x8, #3880]  // sel initWithTarget:action:
	mov	x2, x23
	str	x3, [sp, #72]
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2355200
	ldr	x1, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x2, [x23, x22]
	adrp	x8, #2351104
	ldr	x26, [x8, #3032]  // sel addSubview:
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	ldr	x0, [x24, #2744]
	adrp	x8, #2351104
	ldr	x20, [x8, #3184]  // sel new
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2383872
	ldrsw	x24, [x8, #380]
	ldr	x8, [x23, x24]
	str	x0, [x23, x24]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #2696]
	adrp	x8, #2355200
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	cmp	x27, #1
	str	x28, [sp, #120]
	str	x1, [sp]
	b.ne	L1e492c
	nop
	ldr	d0, #508564
	nop
	ldr	d1, #509740
	nop
	ldr	d2, #510220
	b	L1e4944
L1e492c:
	nop
	ldr	d0, #508624
	nop
	ldr	d1, #508696
	adrp	x8, #1183744
	ldr	d2, [x8, #3224]
L1e4944:
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x23, x24]
	ldr	x1, [sp, #96]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x23, x24]
	adrp	x8, #2351104
	ldr	x21, [x8, #2984]  // sel layer
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2351104
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #28.00000000
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1998848
	ldr	x8, [x8, #840]
	ldr	x22, [x8]
	ldr	x0, [x23, x24]
	str	x21, [sp, #64]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2351104
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	stp	x1, x22, [sp, #48]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x2, [x23, x24]
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #2375680
	ldr	x0, [x8, #2656]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2383872
	ldrsw	x28, [x8, #384]
	ldr	x8, [x23, x28]
	str	x0, [x23, x28]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, x28]
	adrp	x8, #2351104
	ldr	x27, [x8, #3192]  // sel setText:
	mov	x1, x27
	str	x27, [sp, #24]
	str	x25, [sp, #80]
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #1998848
	ldr	x8, [x8, #528]
	ldr	d8, [x8]
	adrp	x8, #2351104
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	fmov	d0, #24.00000000
	ldr	x21, [sp, #128]
	mov	x0, x21
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x23, x28]
	adrp	x8, #2351104
	ldr	x25, [x8, #3056]  // sel setFont:
	mov	x1, x25
	str	x25, [sp, #88]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2351104
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x23, x28]
	adrp	x8, #2351104
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x22, x20
	mov	x20, x1
	str	x1, [sp, #16]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	str	x28, [sp, #40]
	ldr	x0, [x23, x28]
	adrp	x8, #2351104
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	str	x1, [sp, #8]
	mov	w2, #2
	bl	imp_objc_msgSend
	adrp	x8, #2375680
	ldr	x0, [x8, #2656]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2383872
	ldrsw	x19, [x8, #388]
	ldr	x8, [x23, x19]
	str	x0, [x23, x19]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, x19]
	mov	x1, x27
	ldr	x2, [sp, #112]
	bl	imp_objc_msgSend
	adrp	x8, #2351104
	ldr	x28, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #14.00000000
	mov	x0, x21
	mov	x1, x28
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x23, x19]
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2351104
	ldr	x27, [x8, #3240]  // sel textMuted
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x23, x19]
	mov	x1, x20
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	str	x19, [sp, #32]
	ldr	x0, [x23, x19]
	ldr	x19, [sp, #8]
	mov	x1, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2375680
	ldr	x0, [x8, #2656]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2383872
	ldrsw	x25, [x8, #392]
	ldr	x8, [x23, x25]
	str	x0, [x23, x25]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2351104
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2097152  // str "\n"
	add	x2, x2, #1024
	ldr	x0, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x23, x25]
	ldr	x1, [sp, #24]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	fmov	d0, #13.00000000
	mov	x0, x21
	str	x28, [sp, #24]
	mov	x1, x28
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x23, x25]
	ldr	x1, [sp, #88]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x23, x25]
	ldr	x1, [sp, #16]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x23, x25]
	mov	x1, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2375680
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	adrp	x8, #2351104
	ldr	x1, [x8, #3088]  // sel initWithImage:
	ldr	x22, [sp, #120]
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #2383872
	ldrsw	x27, [x8, #396]
	ldr	x8, [x23, x27]
	str	x0, [x23, x27]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, x27]
	adrp	x8, #2351104
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x2, [sp, #136]
	cbz	x2, L1e4d14
	ldr	x0, [x23, x27]
	adrp	x8, #2351104
	ldr	x1, [x8, #3104]  // sel setTintColor:
	bl	imp_objc_msgSend
	adrp	x8, #2351104
	ldr	x20, [x8, #3096]  // sel accentBright
	b	L1e4d54
L1e4d14:
	adrp	x8, #2351104
	ldr	x20, [x8, #3096]  // sel accentBright
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x23, x27]
	adrp	x8, #2351104
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x21, [sp, #128]
	bl	imp_objc_release
L1e4d54:
	cmp	x22, #0
	cset	w2, eq
	ldr	x0, [x23, x27]
	adrp	x8, #2351104
	ldr	x1, [x8, #3160]  // sel setHidden:
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2375680
	ldr	x0, [x8, #2848]
	adrp	x8, #2355200
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2383872
	ldrsw	x28, [x8, #400]
	ldr	x8, [x23, x28]
	str	x0, [x23, x28]
	mov	x0, x8
	bl	imp_objc_release
	mov	x20, x21
	ldr	x21, [x23, x28]
	adrp	x0, #2105344  // str "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2355200
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x21
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1998848
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	fmov	d0, #14.00000000
	mov	x0, x20
	mov	x20, x19
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x23, x28]
	adrp	x8, #2355200
	ldr	x1, [x8, #64]  // sel titleLabel
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #88]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [x23, x28]
	stp	xzr, xzr, [sp, #248]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp, #232]
	adrp	x8, #2355200
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	add	x2, sp, #256
	add	x3, sp, #248
	add	x4, sp, #240
	add	x5, sp, #232
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	d0, [sp, #256]
	nop
	ldr	d1, #508984
	fmul	d0, d0, d1
	ldr	d1, [sp, #248]
	nop
	ldr	d2, #508976
	fmul	d1, d1, d2
	fadd	d0, d0, d1
	ldr	d1, [sp, #240]
	nop
	ldr	d2, #508964
	fmul	d1, d1, d2
	fadd	d0, d0, d1
	nop
	ldr	d1, #506460
	fdiv	d0, d0, d1
	adrp	x8, #2375680
	ldr	x0, [x8, #2696]
	nop
	ldr	d1, #508936
	fcmp	d0, d1
	b.le	L1e4f14
	adrp	x8, #1220608
	ldr	d0, [x8, #896]
	nop
	ldr	d1, [x8, #904]
	nop
	ldr	d2, [x8, #912]
	fmov	d3, #1.00000000
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	b	L1e4f20
L1e4f14:
	adrp	x8, #2355200
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
L1e4f20:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2355200
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x19
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, x28]
	ldr	x1, [sp, #96]
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x0, [x23, x28]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldp	x1, x2, [sp, #48]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x23, x28]
	adrp	x8, #2355200
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x2, x23
	ldr	x3, [sp, #72]
	mov	w4, #64
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	ldr	x8, [sp, #40]
	ldr	x8, [x23, x8]
	str	x8, [sp, #264]
	ldr	x8, [sp, #32]
	ldr	x8, [x23, x8]
	str	x8, [sp, #272]
	ldr	x8, [x23, x25]
	str	x8, [sp, #280]
	ldr	x8, [x23, x27]
	str	x8, [sp, #288]
	ldr	x8, [x23, x28]
	str	x8, [sp, #296]
	adrp	x8, #2375680
	ldr	x0, [x8, #2592]
	adrp	x8, #2351104
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #264
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2347008
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #144
	sub	x3, x29, #256
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x28, [sp, #120]
	cbz	x0, L1e5090
	mov	x22, x0
	ldr	x8, [sp, #160]
	ldr	x25, [x8]
L1e5034:
	mov	x27, #0
L1e5038:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1e5050
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1e5050:
	ldr	x8, [sp, #152]
	ldr	x2, [x8, x27, lsl #3]
	ldr	x0, [x23, x24]
	mov	x1, x26
	bl	imp_objc_msgSend
	add	x27, x27, #1
	cmp	x27, x22
	b.lo	L1e5038
	add	x2, sp, #144
	sub	x3, x29, #256
	mov	x0, x19
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L1e5034
L1e5090:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x25, [sp, #80]
	ldp	x19, x21, [sp, #104]
L1e50b0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #1994752
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1e511c
	mov	x0, x23
	add	sp, sp, #448
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L1e511c:
	bl	imp___stack_chk_fail

// @function 1e5120 CLDInfoCardView -layoutSubviews v16@0:8
CLDInfoCardView_layoutSubviews_1e5120:
	sub	sp, sp, #160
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
	mov	x19, x0
	adrp	x8, #2375680
	ldr	x8, [x8, #1616]
	stp	x0, x8, [sp]
	adrp	x8, #2351104
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2347008
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	nop
	ldr	d0, #505412
	fmul	d0, d2, d0
	mov	x8, #4644337115725824000
	fmov	d1, x8
	fmin	d8, d0, d1
	mov	x8, #-4591419820104220672
	fmov	d0, x8
	fadd	d9, d8, d0
	adrp	x8, #2379776
	ldrsw	x21, [x8, #384]
	ldr	x0, [x19, x21]
	adrp	x8, #2351104
	ldr	x22, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #9218868437227405311
	fmov	d11, x8
	mov	x1, x22
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	frintp	d10, d1
	ldr	x0, [x19, x21]
	adrp	x8, #2347008
	ldr	x21, [x8, #3120]  // sel setFrame:
	fmov	d12, #24.00000000
	mov	x1, x21
	mov	v0.16b, v12.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	fmov	d0, #8.00000000
	fadd	d0, d10, d0
	fadd	d10, d0, d12
	adrp	x8, #2379776
	ldrsw	x27, [x8, #388]
	ldr	x0, [x19, x27]
	adrp	x8, #2347008
	ldr	x23, [x8, #3600]  // sel text
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2347008
	ldr	x24, [x8, #2944]  // sel length
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	fmov	d13, #6.00000000
	cbz	x26, L1e5290
	ldr	x0, [x19, x27]
	mov	x1, x22
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	frintp	d12, d1
	ldr	x0, [x19, x27]
	fmov	d0, #24.00000000
	mov	x1, x21
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	fadd	d0, d12, d13
	fadd	d10, d10, d0
L1e5290:
	adrp	x8, #2379776
	ldrsw	x25, [x8, #392]
	ldr	x0, [x19, x25]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x24, L1e5304
	ldr	x0, [x19, x25]
	mov	x1, x22
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	frintp	d11, d1
	ldr	x0, [x19, x25]
	fmov	d0, #24.00000000
	mov	x1, x21
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	fadd	d0, d11, d13
	fadd	d10, d10, d0
L1e5304:
	adrp	x8, #2379776
	ldrsw	x22, [x8, #396]
	ldr	x0, [x19, x22]
	adrp	x8, #2351104
	ldr	x1, [x8, #1464]  // sel isHidden
	bl	imp_objc_msgSend
	fmov	d12, #0.50000000
	tbnz	w0, #0, L1e5360
	fmov	d0, #10.00000000
	fadd	d10, d10, d0
	mov	x8, #-4586916220476850176
	fmov	d0, x8
	fadd	d0, d8, d0
	fmul	d0, d0, d12
	ldr	x0, [x19, x22]
	mov	x8, #4636455816377925632
	fmov	d11, x8
	mov	x1, x21
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	fadd	d10, d10, d11
L1e5360:
	fmov	d0, #16.00000000
	fadd	d10, d10, d0
	adrp	x8, #2379776
	ldrsw	x22, [x8, #400]
	ldr	x0, [x19, x22]
	mov	x8, #4631389266797133824
	fmov	d3, x8
	fmov	d0, #24.00000000
	mov	x1, x21
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	adrp	x8, #2347008
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2347008
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #22.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x8, #4634204016564240384
	fmov	d0, x8
	fadd	d11, d10, d0
	adrp	x8, #2351104
	ldr	x1, [x8, #144]  // sel safeAreaInsets
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v2.16b
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fsub	d0, d3, d9
	fsub	d10, d0, d10
	fmov	d0, #-24.00000000
	fadd	d0, d10, d0
	fcmp	d11, d0
	fcsel	d3, d11, d0, mi
	adrp	x8, #2379776
	ldrsw	x21, [x8, #380]
	ldr	x0, [x19, x21]
	adrp	x8, #2355200
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmul	d0, d2, d12
	fmul	d1, d10, d12
	fadd	d1, d9, d1
	ldr	x0, [x19, x21]
	adrp	x8, #2351104
	ldr	x1, [x8, #200]  // sel setCenter:
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	add	sp, sp, #160
	ret

// @function 1e5484 CLDInfoCardView -present v16@0:8
CLDInfoCardView_present_1e5484:
	sub	sp, sp, #240
	stp	d9, d8, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x19, x0
	adrp	x8, #2351104
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	bl	imp_objc_msgSend
	adrp	x8, #2379776
	ldrsw	x8, [x8, #376]
	ldr	x0, [x19, x8]
	adrp	x8, #2351104
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2379776
	ldrsw	x21, [x8, #380]
	ldr	x0, [x19, x21]
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	nop
	ldr	d0, #504936
	sub	x8, x29, #96
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, x21]
	ldp	q0, q1, [x29, #-96]
	stp	q0, q1, [sp, #80]
	ldur	q0, [x29, #-64]
	str	q0, [sp, #112]
	adrp	x8, #2347008
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #80
	bl	imp_objc_msgSend
	adrp	x8, #2371584
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2351104
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2351104
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x20, #2371584
	ldr	x0, [x20, #2744]
	adrp	x21, #1994752
	ldr	x21, [x21, #768]
	str	x21, [sp, #40]
	nop
	ldr	d8, #504024
	adr	x8, #168
	nop
	adrp	x22, #1994752
	add	x22, x22, #2368
	str	d8, [sp, #48]
	stp	x8, x22, [sp, #56]
	str	x19, [sp, #72]
	adrp	x8, #2351104
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	nop
	ldr	d0, #504220
	fmov	d1, xzr
	add	x3, sp, #40
	mov	w2, #131072
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2744]
	str	x21, [sp]
	adr	x8, #196
	nop
	str	d8, [sp, #8]
	stp	x8, x22, [sp, #16]
	str	x19, [sp, #32]
	adrp	x8, #2347008
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	nop
	ldr	d0, #503892
	nop
	ldr	d2, #505324
	nop
	ldr	d3, #504180
	fmov	d1, xzr
	mov	x3, sp
	mov	w2, #2
	mov	x4, #0
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	d9, d8, [sp, #176]
	add	sp, sp, #240
	ret

// @function 1e56c8 CLDInfoCardView -dismiss v16@0:8
CLDInfoCardView_dismiss_1e56c8:
	sub	sp, sp, #112
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x8, #2379776
	ldrsw	x8, [x8, #404]
	ldrb	w9, [x0, x8]
	cbnz	w9, L1e5780
	mov	x19, x0
	mov	w9, #1
	strb	w9, [x0, x8]
	adrp	x8, #2351104
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2371584
	ldr	x0, [x8, #2744]
	adrp	x8, #1994752
	ldr	x8, [x8, #768]
	stp	x19, x8, [sp, #32]
	nop
	ldr	d0, #503588
	str	d0, [sp, #48]
	adr	x9, #108
	nop
	adrp	x10, #1994752
	add	x10, x10, #2368
	stp	x9, x10, [sp, #56]
	str	x19, [sp, #72]
	str	x8, [sp]
	adr	x8, #248
	nop
	adrp	x9, #1994752
	add	x9, x9, #3584
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	adrp	x8, #2351104
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	nop
	ldr	d0, #503756
	fmov	d1, xzr
	add	x3, sp, #40
	mov	x4, sp
	mov	w2, #4
	movk	w2, #1, lsl #16
	bl	imp_objc_msgSend
L1e5780:
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	add	sp, sp, #112
	ret

// @function 1e5848 CLDInfoCardView -.cxx_destruct v16@0:8
CLDInfoCardView__cxx_destruct_1e5848:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2379776
	ldrsw	x8, [x8, #400]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2379776
	ldrsw	x8, [x8, #392]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2379776
	ldrsw	x8, [x8, #388]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2379776
	ldrsw	x8, [x8, #384]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2379776
	ldrsw	x8, [x8, #396]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2379776
	ldrsw	x8, [x8, #380]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2379776
	ldrsw	x8, [x8, #376]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
