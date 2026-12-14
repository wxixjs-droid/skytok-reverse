// @function 45f98 CLDSparkChip -initWithSymbol:soft: @28@0:8@16B24
CLDSparkChip_initWithSymbol_soft__45f98:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x3
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4079616
	ldr	x8, [x8, #1248]
	stp	x20, x8, [sp]
	adrp	x8, #4050944
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #3698688
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x20, x0
	cbz	x0, L4626c
	adrp	x8, #4079616
	ldrsw	x8, [x8, #1964]
	strb	w21, [x20, x8]
	adrp	x24, #4071424
	ldr	x0, [x24, #3376]
	adrp	x8, #4046848
	ldr	x21, [x8, #2984]  // sel layer
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4075520
	ldrsw	x22, [x8, #1968]
	ldr	x8, [x20, x22]
	str	x0, [x20, x22]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x22, [x20, x22]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4050944
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x24, #3376]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4075520
	ldrsw	x23, [x8, #1972]
	ldr	x8, [x20, x23]
	str	x0, [x20, x23]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4071424
	ldr	x0, [x8, #2696]
	adrp	x8, #4046848
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #4046848
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x20, x23]
	adrp	x8, #4055040
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x20, x23]
	adrp	x8, #4046848
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #3813376  // str "cld.chipRing"
	add	x2, x2, #832
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x20, x23]
	adrp	x8, #4050944
	ldr	x1, [x8]  // sel addSublayer:
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4071424
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc_init
	adrp	x8, #4075520
	ldrsw	x22, [x8, #1976]
	ldr	x8, [x20, x22]
	str	x0, [x20, x22]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x22]
	adrp	x8, #4046848
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4071424
	ldr	x0, [x8, #2664]
	adrp	x8, #3813376  // str "circle"
	add	x8, x8, #864
	cmp	x19, #0
	csel	x2, x8, x19, eq
	adrp	x8, #4046848
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x20, x22]
	adrp	x8, #4046848
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x2, [x20, x22]
	adrp	x8, #4046848
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #4055040
	ldr	x21, [x8, #832]  // sel applyTheme
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x25, #4071424
	ldr	x0, [x25, #2616]
	adrp	x8, #4046848
	ldr	x22, [x8, #2888]  // sel defaultCenter
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4055040
	ldr	x24, [x8, #840]  // sel addObserver:selector:name:object:
	adrp	x4, #3805184  // str "CLDSettingsDidChangeNotification"
	add	x4, x4, #3680
	mov	x1, x24
	mov	x2, x20
	mov	x3, x21
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x25, #2616]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x4, #3805184  // str "CLDAdaptiveDidChangeNotification"
	add	x4, x4, #3520
	mov	x1, x24
	mov	x2, x20
	mov	x3, x21
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L4626c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	add	sp, sp, #96
	ret

// @function 46294 CLDSparkChip -setSoft: v20@0:8B16
CLDSparkChip_setSoft__46294:
	adrp	x8, #4075520
	ldrsw	x8, [x8, #1964]
	strb	w2, [x0, x8]
	adrp	x8, #4055040
	ldr	x1, [x8, #832]  // sel applyTheme
	b	imp_objc_msgSend

// @function 462ac CLDSparkChip -setShapeKind: v24@0:8q16
CLDSparkChip_setShapeKind__462ac:
	adrp	x8, #4075520
	ldrsw	x8, [x8, #1980]
	str	x2, [x0, x8]
	adrp	x8, #4055040
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	b	imp_objc_msgSend

// @function 462c4 CLDSparkChip -applyTheme v16@0:8
CLDSparkChip_applyTheme_462c4:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #4071424
	ldr	x0, [x8, #2640]
	adrp	x8, #4046848
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4050944
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.eq	L4644c
	cmp	x0, #1
	b.ne	L464a4
	adrp	x8, #4046848
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4075520
	ldrsw	x8, [x8, #1964]
	ldrb	w8, [x19, x8]
	cmp	w8, #0
	cset	w8, eq
	adrp	x9, #2203648
	add	x9, x9, #3472
	ldr	d0, [x9, w8, uxtw #3]
	adrp	x8, #4046848
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4046848
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x22, #4071424
	ldr	x0, [x22, #2696]
	adrp	x8, #4050944
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4075520
	ldrsw	x8, [x8, #1976]
	ldr	x0, [x19, x8]
	adrp	x8, #4046848
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x22, #2696]
	adrp	x8, #4050944
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2203648
	ldr	d1, [x8, #1632]
	fmov	d8, #1.00000000
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #4046848
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4075520
	ldrsw	x22, [x8, #1972]
	ldr	x0, [x19, x22]
	adrp	x8, #4055040
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, x22]
	adrp	x8, #4050944
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	mov	v0.16b, v8.16b
	b	L4661c
L4644c:
	adrp	x8, #4075520
	ldrsw	x8, [x8, #1964]
	ldrb	w8, [x19, x8]
	cbz	w8, L46518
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
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4046848
	ldr	x21, [x8, #3064]  // sel textPrimary
	b	L4657c
L464a4:
	adrp	x8, #4075520
	ldrsw	x24, [x8, #1964]
	ldrb	w23, [x19, x24]
	adrp	x8, #4046848
	ldr	x21, [x8, #3096]  // sel accentBright
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	w23, L46624
	adrp	x8, #4046848
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2203648
	ldr	d0, [x8, #1664]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4046848
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	b	L46638
L46518:
	adrp	x8, #4046848
	ldr	x21, [x8, #3064]  // sel textPrimary
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4046848
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2203648
	ldr	d0, [x8, #2968]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4046848
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L4657c:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4075520
	ldrsw	x8, [x8, #1976]
	ldr	x0, [x19, x8]
	adrp	x8, #4046848
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4050944
	ldr	x1, [x8, #2392]  // sel hairline
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #4046848
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4075520
	ldrsw	x22, [x8, #1972]
	ldr	x0, [x19, x22]
	adrp	x8, #4055040
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, x22]
	adrp	x8, #4050944
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	adrp	x8, #2203648
	ldr	d0, [x8, #1984]
L4661c:
	bl	imp_objc_msgSend
	b	L46724
L46624:
	adrp	x8, #4046848
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
L46638:
	mov	x0, x22
	bl	imp_objc_release
	ldrb	w8, [x19, x24]
	cbz	w8, L46664
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	w23, #0
	mov	w22, #1
	b	L46680
L46664:
	adrp	x8, #4050944
	ldr	x1, [x8, #1176]  // sel accentPillFg
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	w22, #0
	mov	w23, #1
L46680:
	mov	x0, x21
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #4075520
	ldrsw	x8, [x8, #1976]
	ldr	x0, [x19, x8]
	adrp	x8, #4046848
	ldr	x1, [x8, #3104]  // sel setTintColor:
	bl	imp_objc_msgSend
	cbz	w23, L466b0
	mov	x0, x21
	bl	imp_objc_release
L466b0:
	cbz	w22, L466bc
	mov	x0, x21
	bl	imp_objc_release
L466bc:
	adrp	x8, #4075520
	ldrsw	x22, [x8, #1972]
	ldr	x0, [x19, x22]
	adrp	x8, #4050944
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	adrp	x8, #4071424
	ldr	x0, [x8, #2696]
	adrp	x8, #4046848
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #4046848
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x22]
	adrp	x8, #4055040
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L46724:
	adrp	x8, #4055040
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release

// @function 46750 CLDSparkChip -didMoveToWindow v16@0:8
CLDSparkChip_didMoveToWindow_46750:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4075520
	ldr	x8, [x8, #1248]
	stp	x0, x8, [sp]
	adrp	x8, #4050944
	ldr	x1, [x8, #1272]  // sel didMoveToWindow
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4050944
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L467b4
	adrp	x8, #4055040
	ldr	x1, [x8, #832]  // sel applyTheme
	mov	x0, x19
	bl	imp_objc_msgSend
L467b4:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 467c4 CLDSparkChip -layoutSubviews v16@0:8
CLDSparkChip_layoutSubviews_467c4:
	sub	sp, sp, #144
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	adrp	x8, #4075520
	ldr	x8, [x8, #1248]
	stp	x0, x8, [sp]
	adrp	x8, #4050944
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4071424
	ldr	x0, [x8, #2640]
	adrp	x8, #4046848
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4050944
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x27, #4071424
	ldr	x23, [x27, #3200]
	adrp	x8, #4046848
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d4, #2.00000000
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	adrp	x8, #4050944
	ldr	x22, [x8, #3680]  // sel bezierPathWithOvalInRect:
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbnz	x21, L46918
	adrp	x8, #4075520
	ldrsw	x8, [x8, #1980]
	ldr	x24, [x19, x8]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d4, #1.50000000
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	sub	x8, x24, #1
	adrp	x9, #4071424
	ldr	x0, [x9, #3488]
	cmp	x8, #4
	b.ls	L468dc
	adrp	x8, #4055040
	ldr	x1, [x8, #864]  // sel chipSparkInRect:
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L46904
L468dc:
	adrp	x8, #2203648
	add	x8, x8, #3488
	ldr	x2, [x8, x24, lsl #3]
	adrp	x8, #2203648
	add	x8, x8, #3536
	ldr	d4, [x8, x24, lsl #3]
	adrp	x8, #4055040
	ldr	x1, [x8, #688]  // sel sparkPathInRect:lobes:amplitude:
	bl	imp_objc_msgSend
	mov	x29, x29
L46904:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x23, x24
L46918:
	mov	x0, x23
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	adrp	x8, #4050944
	ldr	x26, [x8, #4048]  // sel CGPath
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4075520
	ldrsw	x8, [x8, #1968]
	ldr	x0, [x19, x8]
	adrp	x8, #4050944
	ldr	x25, [x8, #4056]  // sel setPath:
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #4075520
	ldrsw	x28, [x8, #1972]
	ldr	x0, [x19, x28]
	adrp	x8, #4046848
	ldr	x24, [x8, #3120]  // sel setFrame:
	mov	x1, x24
	bl	imp_objc_msgSend
	fmov	d10, #0.50000000
	cbz	x21, L469e8
	ldr	x27, [x27, #3200]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2203648
	ldr	d4, [x8, #3440]
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x28]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	v8.16b, v10.16b
	b	L46a00
L469e8:
	ldr	x0, [x19, x28]
	mov	x1, x25
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2203648
	ldr	d8, [x8, #3448]
L46a00:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x21, #2
	adrp	x8, #2203648
	ldr	d0, [x8, #3456]
	fcsel	d0, d0, d8, eq
	fmul	d8, d0, d2
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fsub	d0, d2, d8
	fmul	d9, d0, d10
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fsub	d0, d3, d8
	fmul	d1, d0, d10
	adrp	x8, #4075520
	ldrsw	x8, [x8, #1976]
	ldr	x0, [x19, x8]
	mov	x1, x24
	mov	v0.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	add	sp, sp, #144
	ret

// @function 46ac8 CLDSparkChip -.cxx_destruct v16@0:8
CLDSparkChip__cxx_destruct_46ac8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4075520
	ldrsw	x8, [x8, #1976]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4075520
	ldrsw	x8, [x8, #1972]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4075520
	ldrsw	x8, [x8, #1968]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
