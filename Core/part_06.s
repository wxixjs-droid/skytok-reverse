// @function 6041c   
sub_6041c:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x22, x2
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3964928
	ldr	x0, [x8, #3232]
	adrp	x8, #3940352
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [x21, #32]
	adrp	x8, #3940352
	ldr	x23, [x8, #3520]  // sel count
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x25, #3940352
	cmp	x0, x22
	b.ls	L604cc
	ldr	x0, [x21, #32]
	ldr	x1, [x25, #3632]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3944448
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3944448
	ldr	x1, [x8, #2696]  // sel setOn:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	b	L604e0
L604cc:
	adrp	x8, #3944448
	ldr	x1, [x8, #2696]  // sel setOn:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
L604e0:
	ldr	x0, [x21, #40]
	adrp	x8, #3944448
	ldr	x1, [x8, #88]  // sel controlOn
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3944448
	ldr	x1, [x8, #2688]  // sel setOnTintColor:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3964928
	ldr	x0, [x8, #3624]
	bl	imp_objc_alloc
	mov	x24, x0
	ldr	x0, [x21, #48]
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, x22
	b.ls	L60584
	ldr	x0, [x21, #48]
	ldr	x1, [x25, #3632]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3948544
	ldr	x1, [x8, #2104]  // sel initWithTitle:lead:trailing:
	mov	x0, x24
	mov	x2, x19
	mov	x3, x25
	mov	x4, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	b	L605a4
L60584:
	adrp	x8, #3948544
	ldr	x1, [x8, #2104]  // sel initWithTitle:lead:trailing:
	mov	x0, x24
	mov	x2, x19
	mov	x3, #0
	mov	x4, x20
	bl	imp_objc_msgSend
	mov	x23, x0
L605a4:
	adrp	x8, #3940352
	ldr	x1, [x8, #4000]  // sel setTag:
	mov	x0, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #3944448
	ldr	x1, [x8, #2792]  // sel isOn
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3706880  // str "\u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e"
	add	x8, x8, #2496
	adrp	x9, #3706880  // str "\u0432\u043a\u043b\u044e\u0447\u0435\u043d\u043e"
	add	x9, x9, #2464
	cmp	w0, #0
	csel	x0, x9, x8, ne
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3948544
	ldr	x1, [x8, #2224]  // sel setAccessibilityValue:
	mov	x0, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3588096
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2097152
	ldr	d0, [x8, #1600]
	adr	x8, #188
	nop
	adrp	x9, #3653632
	add	x9, x9, #1792
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #40
	add	x1, x21, #72
	mov	x0, x22
	bl	imp_objc_copyWeak
	ldr	x0, [x21, #56]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	mov	x2, sp
	mov	x0, x23
	mov	w1, #64
	bl	sub_5e28c
	ldr	x0, [x21, #64]
	adrp	x8, #3948544
	ldr	x1, [x8, #2112]  // sel addArrangedSubview:
	mov	x2, x23
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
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
	b	L606c4
L606c4:
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 606dc   
sub_606dc:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	add	x0, x20, #40
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L60800
	adrp	x8, #3948544
	ldr	x1, [x8, #2232]  // sel trailing
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3944448
	ldr	x1, [x8, #2792]  // sel isOn
	bl	imp_objc_msgSend
	mov	x23, x0
	eor	w22, w0, #0x1
	adrp	x8, #3948544
	ldr	x1, [x8, #1176]  // sel setOn:animated:
	mov	x0, x21
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	adrp	x8, #3706880  // str "\u0432\u043a\u043b\u044e\u0447\u0435\u043d\u043e"
	add	x8, x8, #2464
	adrp	x9, #3706880  // str "\u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e"
	add	x9, x9, #2496
	cmp	w23, #0
	csel	x0, x9, x8, ne
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3948544
	ldr	x1, [x8, #2224]  // sel setAccessibilityValue:
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3964928
	ldr	x0, [x8, #2720]
	adrp	x8, #3940352
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #3940352
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x20, [x20, #32]
	cbz	x20, L607f8
	adrp	x8, #3944448
	ldr	x1, [x8, #256]  // sel tag
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x1, x0
	ldr	x8, [x20, #16]
	mov	x0, x20
	mov	x2, x22
	blr	x8
L607f8:
	mov	x0, x21
	bl	imp_objc_release
L60800:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 60818   
sub_60818:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x2, [x19, #32]
	adrp	x8, #3948544
	ldr	x1, [x8, #2064]  // sel closeThen:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 60854   
sub_60854:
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
	ldr	x0, [x19, #56]
	bl	imp_objc_retain
	add	x0, x20, #64
	ldr	x1, [x19, #64]
	mov	w2, #7
	bl	imp__Block_object_assign
	ldr	x0, [x19, #72]
	bl	imp_objc_retain
	add	x0, x20, #80
	ldr	x1, [x19, #80]
	mov	w2, #7
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function 608b8   
sub_608b8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #80]
	bl	imp_objc_release
	ldr	x0, [x19, #72]
	bl	imp_objc_release
	ldr	x0, [x19, #64]
	bl	imp_objc_release
	ldr	x0, [x19, #56]
	bl	imp_objc_release
	ldr	x0, [x19, #48]
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 60a8c   
sub_60a8c:
	sub	sp, sp, #336
	stp	d9, d8, [sp, #224]
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x20, x2
	mov	x23, x0
	adrp	x8, #3588096
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3964928
	ldr	x0, [x8, #2640]
	adrp	x8, #3940352
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	sub	x0, x29, #136
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #3964928
	ldr	x0, [x8, #3088]
	adrp	x8, #3940352
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x22, x0
	ldr	x2, [x23, #32]
	adrp	x8, #3940352
	ldr	x1, [x8, #3192]  // sel setText:
	bl	imp_objc_msgSend
	ldr	x8, [x23, #40]
	cbz	x8, L60bf4
	adrp	x8, #3964928
	ldr	x0, [x8, #3120]
	bl	imp_objc_alloc
	mov	x25, x0
	ldr	x26, [x23, #40]
	adrp	x8, #3588096
	ldr	x8, [x8, #216]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	adrp	x8, #3940352
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stur	x0, [x29, #-120]
	adrp	x8, #3964928
	ldr	x0, [x8, #2584]
	adrp	x8, #3940352
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #120
	sub	x3, x29, #128
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3948544
	ldr	x1, [x8, #2240]  // sel initWithString:attributes:
	mov	x0, x25
	mov	x2, x26
	mov	x3, x27
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #3948544
	ldr	x1, [x8, #2248]  // sel setAttributedPlaceholder:
	mov	x0, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L60bf4:
	adrp	x8, #3588096
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #3940352
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #17.00000000
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3940352
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3940352
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3940352
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3940352
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3940352
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3964928
	ldr	x0, [x8, #2696]
	adrp	x8, #3944448
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2097152
	ldr	d1, [x8, #3048]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3940352
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3940352
	ldr	x24, [x8, #2984]  // sel layer
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3940352
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #14.00000000
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #3588096
	ldr	x8, [x8, #840]
	ldr	x25, [x8]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3940352
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3964928
	ldr	x0, [x8, #2744]
	bl	imp_objc_alloc
	adrp	x8, #3940352
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	fmov	d2, #14.00000000
	fmov	d3, #1.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #3948544
	ldr	x1, [x8, #2256]  // sel setLeftView:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3948544
	ldr	x1, [x8, #2264]  // sel setLeftViewMode:
	mov	x0, x22
	mov	w2, #3
	bl	imp_objc_msgSend
	adrp	x8, #3948544
	ldr	x1, [x8, #2272]  // sel setClearButtonMode:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3948544
	ldr	x1, [x8, #2280]  // sel setReturnKeyType:
	mov	x0, x22
	mov	w2, #9
	bl	imp_objc_msgSend
	adrp	x8, #3944448
	ldr	x1, [x8, #3032]  // sel setAutocapitalizationType:
	mov	x0, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3944448
	ldr	x1, [x8, #3040]  // sel setAutocorrectionType:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3948544
	ldr	x1, [x8, #2288]  // sel setSpellCheckingType:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3948544
	ldr	x1, [x8, #2296]  // sel setKeyboardAppearance:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x2, [x23, #48]
	adrp	x8, #3940352
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #3940352
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3940352
	ldr	x1, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4632515166703976448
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
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	sub	x0, x29, #144
	mov	x1, x22
	bl	imp_objc_initWeak
	adrp	x28, #3588096
	ldr	x28, [x28, #768]
	str	x28, [sp, #120]
	adrp	x8, #2097152
	ldr	d8, [x8, #1600]
	str	d8, [sp, #128]
	adr	x8, #556
	nop
	adrp	x9, #3653632
	add	x9, x9, #1920
	stp	x8, x9, [sp, #136]
	add	x25, sp, #120
	add	x24, x25, #40
	sub	x1, x29, #136
	mov	x0, x24
	bl	imp_objc_copyWeak
	add	x25, x25, #48
	sub	x1, x29, #144
	mov	x0, x25
	bl	imp_objc_copyWeak
	ldr	x0, [x23, #56]
	bl	imp_objc_retain
	str	x0, [sp, #152]
	str	x28, [sp, #80]
	str	d8, [sp, #88]
	adr	x8, #960
	nop
	adrp	x27, #3653632
	add	x27, x27, #1600
	stp	x8, x27, [sp, #96]
	add	x0, sp, #120
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #112]
	add	x2, sp, #80
	mov	x0, x22
	mov	w1, #524288
	bl	sub_5e28c
	adrp	x0, #3686400  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_5f6f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x28, [sp, #40]
	str	d8, [sp, #48]
	adr	x8, #888
	nop
	stp	x8, x27, [sp, #56]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #72]
	add	x2, sp, #40
	mov	x0, x26
	mov	w1, #64
	bl	sub_5e28c
	adrp	x8, #3969024
	ldrsw	x8, [x8, #2428]
	ldr	x27, [x19, x8]
	str	x26, [x19, x8]
	mov	x0, x26
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_release
	str	x28, [sp]
	str	d8, [sp, #8]
	adr	x8, #812
	nop
	adrp	x9, #3588096
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x27, x8, #32
	sub	x1, x29, #144
	mov	x0, x27
	bl	imp_objc_copyWeak
	mov	x0, sp
	bl	imp_objc_retainBlock
	adrp	x8, #3964928
	ldrsw	x9, [x8, #2440]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_destroyWeak
	mov	x0, x24
	bl	imp_objc_destroyWeak
	sub	x0, x29, #144
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_release
	sub	x0, x29, #136
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3584000
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L610d0
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	ldp	d9, d8, [sp, #224]
	add	sp, sp, #336
	ret
L610d0:
	bl	imp___stack_chk_fail
	b	L610d8
L610d8:
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_destroyWeak
	mov	x0, x24
	bl	imp_objc_destroyWeak
	sub	x0, x29, #144
	bl	imp_objc_destroyWeak
	b	L610fc
	mov	x19, x0
L610fc:
	sub	x0, x29, #136
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 61110   
sub_61110:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L6123c
	add	x0, x20, #48
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3936256
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3678208  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x23, x8, x0, eq
	adrp	x8, #3960832
	ldr	x0, [x8, #2736]
	adrp	x8, #3936256
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3936256
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3584000
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2093056
	ldr	d0, [x8, #1600]
	adr	x8, #128
	nop
	str	d0, [sp, #8]
	adrp	x9, #3584000
	add	x9, x9, #2560
	stp	x8, x9, [sp, #16]
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	stp	x0, x23, [sp, #32]
	adrp	x8, #3944448
	ldr	x20, [x8, #2064]  // sel closeThen:
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	mov	x2, sp
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L6123c:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret

// @function 6125c   
sub_6125c:
	mov	x8, x0
	ldr	x0, [x0, #32]
	cbz	x0, L61274
	ldr	x1, [x8, #40]
	ldr	x2, [x0, #16]
	br	x2
L61274:
	ret

// @function 61278   
sub_61278:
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
	bl	imp_objc_copyWeak
	add	x1, x19, #48
	add	x0, x20, #48
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 612bc   
sub_612bc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x20, x0, #40
	add	x0, x0, #48
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 612f0   
sub_612f0:
	ldr	x0, [x0, #32]
	ldr	x1, [x0, #16]
	br	x1

// @function 612fc   
sub_612fc:
	ldr	x0, [x0, #32]
	ldr	x1, [x0, #16]
	br	x1

// @function 61308   
sub_61308:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3944448
	ldr	x1, [x8, #2304]  // sel becomeFirstResponder
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 614cc   
sub_614cc:
	sub	sp, sp, #176
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x21, x2
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3960832
	ldr	x0, [x8, #2640]
	adrp	x8, #3936256
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	sub	x0, x29, #72
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #3960832
	ldr	x0, [x8, #2840]
	adrp	x8, #3940352
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #17.00000000
	mov	w2, #6
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x23, x0
	ldp	x25, x0, [x20, #32]
	adrp	x8, #3584000
	ldr	x8, [x8, #760]
	str	x8, [sp]
	adrp	x8, #2093056
	ldr	d0, [x8, #1776]
	adr	x8, #296
	nop
	adrp	x9, #3649536
	add	x9, x9, #2064
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	ldr	x8, [x20, #56]
	str	x8, [sp, #80]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #40]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #48]
	mov	x8, sp
	add	x24, x8, #72
	sub	x1, x29, #72
	mov	x0, x24
	bl	imp_objc_copyWeak
	ldr	x0, [x20, #48]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #64]
	adrp	x8, #3944448
	ldr	x1, [x8, #2120]  // sel enumerateObjectsUsingBlock:
	mov	x2, sp
	mov	x0, x25
	bl	imp_objc_msgSend
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	sub	x0, x29, #72
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	add	sp, sp, #176
	ret
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	b	L61684
	mov	x19, x0
L61684:
	sub	x0, x29, #72
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 61698   
sub_61698:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x22, x2
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x27, [x20, #80]
	ldr	x0, [x20, #32]
	adrp	x8, #3936256
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, x22
	b.ls	L618d4
	ldr	x0, [x20, #32]
	adrp	x8, #3936256
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3936256
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x24, L618d4
	adrp	x8, #3960832
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x23, x0
	adrp	x8, #3960832
	ldr	x24, [x8, #2664]
	ldr	x0, [x20, #32]
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x3, [x20, #40]
	adrp	x8, #3940352
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3936256
	ldr	x1, [x8, #3088]  // sel initWithImage:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	add	x8, x20, #48
	adrp	x9, #3960832
	add	x9, x9, #2696
	cmp	x27, x22
	csel	x8, x9, x8, eq
	ldr	x0, [x8]
	adrp	x8, #3940352
	add	x8, x8, #2760
	adrp	x9, #3936256
	add	x9, x9, #3096
	csel	x8, x8, x9, eq
	ldr	x1, [x8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3936256
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3936256
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3936256
	ldr	x1, [x8, #3400]  // sel widthAnchor
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3936256
	ldr	x24, [x8, #3376]  // sel constraintEqualToConstant:
	fmov	d8, #24.00000000
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3940352
	ldr	x26, [x8, #1184]  // sel setActive:
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3936256
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	L618d8
L618d4:
	mov	x21, #0
L618d8:
	adrp	x8, #3960832
	ldr	x0, [x8, #3624]
	bl	imp_objc_alloc
	adrp	x8, #3944448
	ldr	x1, [x8, #2104]  // sel initWithTitle:lead:trailing:
	mov	x2, x19
	mov	x3, x21
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #3936256
	ldr	x1, [x8, #4000]  // sel setTag:
	mov	x2, x22
	bl	imp_objc_msgSend
	cmp	x27, x22
	b.ne	L61974
	adrp	x8, #3960832
	ldr	x0, [x8, #2696]
	adrp	x8, #3940352
	ldr	x1, [x8, #2760]  // sel systemRedColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3944448
	ldr	x1, [x8, #2312]  // sel label
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3936256
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L61974:
	adrp	x8, #3584000
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2093056
	ldr	d0, [x8, #1600]
	adr	x8, #196
	nop
	adrp	x9, #3649536
	add	x9, x9, #1792
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #40
	add	x1, x20, #72
	mov	x0, x22
	bl	imp_objc_copyWeak
	ldr	x0, [x20, #56]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	mov	x2, sp
	mov	x0, x23
	mov	w1, #64
	bl	sub_5e28c
	ldr	x0, [x20, #64]
	adrp	x8, #3944448
	ldr	x1, [x8, #2112]  // sel addArrangedSubview:
	mov	x2, x23
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #160
	ret
	b	L61a34
L61a34:
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 61a4c   
sub_61a4c:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	add	x0, x21, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	cbz	x0, L61b2c
	adrp	x8, #3964928
	ldrsw	x8, [x8, #2404]
	ldrb	w8, [x20, x8]
	cbnz	w8, L61b2c
	adrp	x8, #3960832
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #3940352
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #3940352
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3940352
	ldr	x1, [x8, #256]  // sel tag
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #3584000
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2093056
	ldr	d0, [x8, #1600]
	adr	x8, #100
	nop
	str	d0, [sp, #8]
	adrp	x9, #3649536
	add	x9, x9, #2016
	stp	x8, x9, [sp, #16]
	ldr	x0, [x21, #32]
	bl	imp_objc_retain
	stp	x0, x22, [sp, #32]
	adrp	x8, #3944448
	ldr	x1, [x8, #2064]  // sel closeThen:
	mov	x2, sp
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_release
L61b2c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 61b50   
sub_61b50:
	mov	x8, x0
	ldr	x0, [x0, #32]
	cbz	x0, L61b68
	ldr	x1, [x8, #40]
	ldr	x2, [x0, #16]
	br	x2
L61b68:
	ret

// @function 61d00   
sub_61d00:
	sub	sp, sp, #224
	stp	d9, d8, [sp, #128]
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x20, x2
	mov	x23, x0
	adrp	x8, #3584000
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	add	x0, sp, #96
	mov	x1, x19
	bl	imp_objc_initWeak
	ldr	x0, [x23, #32]
	bl	sub_5f6f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x24, #3584000
	ldr	x24, [x24, #768]
	str	x24, [sp, #48]
	adrp	x8, #2093056
	ldr	d8, [x8, #1600]
	str	d8, [sp, #56]
	adr	x8, #492
	nop
	adrp	x9, #3649536
	add	x9, x9, #1648
	stp	x8, x9, [sp, #64]
	add	x8, sp, #48
	add	x21, x8, #40
	add	x1, sp, #96
	mov	x0, x21
	bl	imp_objc_copyWeak
	ldr	x0, [x23, #40]
	bl	imp_objc_retain
	str	x0, [sp, #80]
	add	x2, sp, #48
	mov	x0, x22
	mov	w1, #64
	bl	sub_5e28c
	ldr	x0, [x23, #48]
	bl	sub_61fe4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x24, [sp, #8]
	str	d8, [sp, #16]
	adr	x8, #1092
	nop
	adrp	x9, #3649536
	add	x9, x9, #2144
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x24, x8, #32
	add	x1, sp, #96
	mov	x0, x24
	bl	imp_objc_copyWeak
	add	x2, sp, #8
	mov	x0, x23
	mov	w1, #64
	bl	sub_5e28c
	adrp	x8, #3960832
	ldr	x0, [x8, #3040]
	bl	imp_objc_alloc
	mov	x25, x0
	stp	x22, x23, [sp, #104]
	adrp	x8, #3960832
	ldr	x0, [x8, #2592]
	adrp	x8, #3936256
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #104
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3940352
	ldr	x1, [x8, #1136]  // sel initWithArrangedSubviews:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3940352
	ldr	x1, [x8, #1144]  // sel setAxis:
	mov	x0, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3940352
	ldr	x1, [x8, #1152]  // sel setSpacing:
	fmov	d0, #10.00000000
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #3964928
	ldrsw	x8, [x8, #2428]
	ldr	x0, [x19, x8]
	str	x25, [x19, x8]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_release
	add	x0, sp, #96
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #3584000
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L61f30
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	d9, d8, [sp, #128]
	add	sp, sp, #224
	ret
L61f30:
	bl	imp___stack_chk_fail
	b	L61f4c
	b	L61f3c
L61f3c:
	mov	x19, x0
	b	L61f58
	mov	x19, x0
	b	L61f60
L61f4c:
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
L61f58:
	mov	x0, x21
	bl	imp_objc_destroyWeak
L61f60:
	add	x0, sp, #96
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 61f74   
sub_61f74:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3960832
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #3940352
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3940352
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x2, [x19, #32]
	adrp	x8, #3944448
	ldr	x1, [x8, #2064]  // sel closeThen:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 61fe4   
sub_61fe4:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #3960832
	ldr	x19, [x8, #2640]
	adrp	x8, #3932160
	ldr	x20, [x8, #2720]  // sel shared
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3956736
	ldr	x0, [x8, #2848]
	adrp	x8, #3936256
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3936256
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3932160
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3936256
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x20
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3579904
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #3932160
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d8, #16.00000000
	mov	x0, x19
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3936256
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3932160
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	bl	sub_58c6c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3932160
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3932160
	ldr	x21, [x8, #2984]  // sel layer
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3932160
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3579904
	ldr	x8, [x8, #840]
	ldr	x22, [x8]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3932160
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3932160
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3932160
	ldr	x1, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4632515166703976448
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3936256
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

// @function 6222c   
sub_6222c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3940352
	ldr	x1, [x8, #2064]  // sel closeThen:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 62264   
sub_62264:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	add	x0, x20, #40
	ldr	x1, [x19, #40]
	mov	w2, #7
	bl	imp__Block_object_assign
	ldr	x0, [x19, #48]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_retain

// @function 62470   
sub_62470:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #576
	mov	x19, x2
	mov	x24, x0
	adrp	x8, #3579904
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #64]
	sub	x0, x29, #192
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #3956736
	ldr	x0, [x8, #3640]
	adrp	x8, #3940352
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [x24, #32]
	adrp	x8, #3932160
	ldr	x1, [x8, #3520]  // sel count
	str	x1, [sp, #224]
	bl	imp_objc_msgSend
	str	x0, [sp, #32]
	ldr	x0, [x24, #40]
	bl	sub_5f6f8
	str	x20, [sp, #8]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3698688  // str "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0432\u0441\u0435"
	add	x0, x0, #2528
	bl	sub_61fe4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	sub	x0, x29, #200
	str	x20, [sp, #16]
	mov	x1, x20
	bl	imp_objc_initWeak
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3579904
	ldr	x8, [x8, #768]
	str	x8, [sp, #400]
	adrp	x8, #2088960
	ldr	d9, [x8, #1600]
	adr	x8, #1884
	nop
	str	d9, [sp, #408]
	adrp	x9, #3645440
	add	x9, x9, #2240
	stp	x8, x9, [sp, #416]
	ldr	x0, [x24, #48]
	bl	imp_objc_retain
	str	x0, [sp, #432]
	add	x8, sp, #400
	add	x0, x8, #56
	sub	x1, x29, #200
	str	x0, [sp, #24]
	bl	imp_objc_copyWeak
	ldr	x0, [x24, #40]
	bl	imp_objc_retain
	str	x0, [sp, #440]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, #0
	mov	x19, #0
	adrp	x8, #3932160
	str	x0, [sp, #40]
	str	x0, [sp, #448]
	ldr	x9, [sp, #32]
	str	x9, [sp, #464]
	adrp	x9, #3936256
	adrp	x10, #3936256
	ldr	x8, [x8, #3184]
	str	x8, [sp, #208]
	adrp	x8, #3940352
	adrp	x11, #3936256
	ldr	x12, [x9, #1144]
	sub	x9, x29, #184
	add	x9, x9, #40
	str	x9, [sp, #136]
	ldr	x9, [x10, #1152]
	stp	x9, x12, [sp, #80]
	adrp	x9, #3940352
	ldr	x8, [x8, #2184]
	str	x8, [sp, #72]
	ldr	x10, [x11, #1160]
	ldr	x8, [x9, #2112]
	stp	x8, x10, [sp, #48]
	fmov	d8, #8.00000000
	str	x28, [sp, #104]
L62620:
	ldr	x0, [x24, #32]
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	add	x8, x19, x19, lsl #1
	cmp	x8, x0
	b.hs	L629f4
	str	x19, [sp, #96]
	adrp	x8, #3956736
	ldr	x0, [x8, #3040]
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x25, x0
	ldr	x1, [sp, #88]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #80]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #72]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #56]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x26, #0
	adrp	x8, #3940352
	ldr	x8, [x8, #2112]  // sel addArrangedSubview:
	str	x8, [sp, #216]
	adrp	x8, #3940352
	ldr	x9, [x8, #2336]  // sel initWithNumber:
	adrp	x8, #3932160
	ldr	x8, [x8, #4000]  // sel setTag:
	stp	x8, x9, [sp, #192]
	adrp	x8, #3932160
	ldr	x9, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x8, [x8, #3592]
	stp	x8, x9, [sp, #176]
	adrp	x8, #3932160
	ldr	x9, [x8, #2800]  // sel objectForKey:
	nop
	ldr	x8, [x8, #3536]
	stp	x8, x9, [sp, #152]
	adrp	x8, #3932160
	ldr	x8, [x8, #3944]  // sel URLWithString:
	str	x8, [sp, #144]
	adrp	x8, #3932160
	ldr	x9, [x8, #3952]  // sel sharedSession
	nop
	ldr	x8, [x8, #3976]
	stp	x8, x9, [sp, #120]
	adrp	x8, #3932160
	ldr	x8, [x8, #3984]  // sel resume
	str	x8, [sp, #112]
	adrp	x8, #3932160
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #168]
L62710:
	ldr	x0, [x24, #32]
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	add	x20, x21, x26
	cmp	x20, x0
	b.hs	L627f4
	adrp	x8, #3956736
	ldr	x0, [x8, #3648]
	bl	imp_objc_alloc
	add	x8, x21, x26
	add	x2, x8, #1
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x19, x0
	ldr	x1, [sp, #192]
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x0, [x24, #32]
	ldr	x1, [sp, #184]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x23, x0
	cbz	x27, L62900
	adrp	x8, #3993600
	ldr	x8, [x8, #3840]
	cmn	x8, #1
	b.ne	L629b4
L627b4:
	adrp	x8, #3993600
	ldr	x0, [x8, #3832]
	ldr	x1, [sp, #160]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L6281c
	mov	x20, x0
	mov	x0, x23
	ldr	x1, [sp, #152]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	L62900
L627f4:
	adrp	x8, #3956736
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x25
	ldr	x1, [sp, #216]
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L6299c
L6281c:
	adrp	x8, #3956736
	ldr	x0, [x8, #2792]
	ldr	x1, [sp, #144]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L62900
	mov	x20, x0
	sub	x0, x29, #136
	mov	x1, x23
	bl	imp_objc_initWeak
	adrp	x8, #3956736
	ldr	x0, [x8, #2800]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3579904
	ldr	x8, [x8, #768]
	stur	x8, [x29, #-184]
	stur	d9, [x29, #-176]
	adr	x9, #3552
	nop
	adrp	x8, #3645440
	add	x8, x8, #2432
	stp	x9, x8, [x29, #-168]
	mov	x0, x27
	bl	imp_objc_retain
	stur	x0, [x29, #-152]
	sub	x1, x29, #136
	ldr	x0, [sp, #136]
	bl	imp_objc_copyWeak
	sub	x3, x29, #184
	mov	x0, x22
	ldr	x1, [sp, #120]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_destroyWeak
	ldur	x0, [x29, #-152]
	bl	imp_objc_release
	sub	x0, x29, #136
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_release
	ldr	x28, [sp, #104]
L62900:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3579904
	ldr	x8, [x8, #768]
	str	x8, [sp, #352]
	str	d9, [sp, #360]
	adr	x9, #1432
	nop
	adrp	x8, #3645440
	add	x8, x8, #2288
	stp	x9, x8, [sp, #368]
	ldr	x0, [x24, #48]
	bl	imp_objc_retain
	str	x0, [sp, #384]
	add	x0, sp, #400
	bl	imp_objc_retain
	str	x0, [sp, #392]
	add	x2, sp, #352
	mov	x0, x19
	mov	w1, #64
	bl	sub_5e28c
	mov	x0, x28
	ldr	x1, [sp, #168]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #216]
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x0, [sp, #392]
	bl	imp_objc_release
	ldr	x0, [sp, #384]
	bl	imp_objc_release
L6299c:
	mov	x0, x19
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x26, #3
	b.ne	L62710
	b	L629cc
L629b4:
	adrp	x0, #3993600
	add	x0, x0, #3840
	adrp	x1, #3645440
	add	x1, x1, #2480
	bl	imp_dispatch_once
	b	L627b4
L629cc:
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #48]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x19, [sp, #96]
	add	x19, x19, #1
	add	x21, x21, #3
	b	L62620
L629f4:
	adrp	x21, #3579904
	ldr	x21, [x21, #768]
	str	x21, [sp, #288]
	adr	x8, #1456
	nop
	str	d9, [sp, #296]
	adrp	x9, #3645440
	add	x9, x9, #2336
	stp	x8, x9, [sp, #304]
	ldr	x0, [x24, #48]
	bl	imp_objc_retain
	str	x0, [sp, #320]
	ldr	x8, [sp, #32]
	str	x8, [sp, #344]
	mov	x0, x28
	bl	imp_objc_retain
	mov	x19, x0
	str	x0, [sp, #328]
	add	x0, sp, #400
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #336]
	add	x2, sp, #288
	ldr	x0, [sp, #40]
	mov	w1, #64
	bl	sub_5e28c
	str	x21, [sp, #232]
	adr	x8, #1840
	nop
	str	d9, [sp, #240]
	adrp	x9, #3645440
	add	x9, x9, #2384
	stp	x8, x9, [sp, #248]
	ldr	x0, [x24, #48]
	bl	imp_objc_retain
	str	x0, [sp, #264]
	add	x8, sp, #232
	add	x21, x8, #48
	sub	x1, x29, #192
	mov	x0, x21
	bl	imp_objc_copyWeak
	ldr	x0, [x24, #56]
	bl	imp_objc_retain
	str	x0, [sp, #272]
	add	x2, sp, #232
	ldr	x24, [sp, #16]
	mov	x0, x24
	mov	w1, #64
	bl	sub_5e28c
	adrp	x8, #3956736
	ldr	x0, [x8, #3040]
	bl	imp_objc_alloc
	mov	x22, x0
	ldr	x8, [sp, #40]
	stp	x8, x24, [x29, #-128]
	adrp	x8, #3956736
	ldr	x0, [x8, #2592]
	adrp	x8, #3932160
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #128
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3936256
	ldr	x1, [x8, #1136]  // sel initWithArrangedSubviews:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #88]
	mov	x2, #0
	bl	imp_objc_msgSend
	fmov	d0, #10.00000000
	mov	x0, x22
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #72]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x8, [x20, #16]
	mov	x0, x20
	blr	x8
	adrp	x8, #3960832
	ldrsw	x8, [x8, #2428]
	ldr	x23, [sp, #8]
	ldr	x0, [x23, x8]
	str	x22, [x23, x8]
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	ldr	x0, [sp, #336]
	bl	imp_objc_release
	ldr	x0, [sp, #328]
	bl	imp_objc_release
	ldr	x0, [sp, #320]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #448]
	bl	imp_objc_release
	ldr	x0, [sp, #440]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #432]
	bl	imp_objc_release
	ldr	x20, [sp, #40]
	mov	x0, x20
	bl	imp_objc_release
	sub	x0, x29, #200
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	sub	x0, x29, #192
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3579904
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L62c44
	add	sp, sp, #576
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L62c44:
	bl	imp___stack_chk_fail
	b	L62c64
	b	L62c9c
	b	L62c5c
	b	L62c5c
	b	L62c5c
L62c5c:
	mov	x19, x0
	b	L62cb0
L62c64:
	mov	x19, x0
	mov	x0, x21
	b	L62c8c
	b	L62c9c
	mov	x19, x0
	b	L62c88
	mov	x19, x0
	ldr	x0, [sp, #136]
	bl	imp_objc_destroyWeak
L62c88:
	sub	x0, x29, #136
L62c8c:
	bl	imp_objc_destroyWeak
	b	L62ca0
	b	L62c9c
	b	L62c9c
L62c9c:
	mov	x19, x0
L62ca0:
	ldr	x0, [sp, #24]
	bl	imp_objc_destroyWeak
	sub	x0, x29, #200
	bl	imp_objc_destroyWeak
L62cb0:
	sub	x0, x29, #192
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 62cc4   
sub_62cc4:
	sub	sp, sp, #96
	stp	d9, d8, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3932160
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x20, x0
	add	x21, x19, #56
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x23, x0
	cbz	x20, L62d68
	adrp	x8, #3956736
	ldr	x0, [x8, #2632]
	ldr	x8, [x19, #40]
	adrp	x9, #3936256
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	stp	x8, x20, [sp]
	adrp	x2, #3698688  // str "%@ (%lu)"
	add	x2, x2, #2560
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3936256
	ldr	x22, [x8, #56]  // sel setTitle:forState:
	mov	x0, x23
	mov	x1, x22
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	fmov	d8, #1.00000000
	b	L62d8c
L62d68:
	ldr	x2, [x19, #40]
	adrp	x8, #3936256
	ldr	x22, [x8, #56]  // sel setTitle:forState:
	mov	x0, x23
	mov	x1, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	adrp	x8, #2088960
	ldr	d8, [x8, #1576]
L62d8c:
	cmp	x20, #0
	cset	w24, ne
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x23, x0
	adrp	x8, #3936256
	ldr	x1, [x8, #2744]  // sel setEnabled:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3936256
	ldr	x1, [x8, #32]  // sel setAlpha:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x21, [x19, #48]
	ldr	x8, [x19, #64]
	cmp	x20, x8
	cset	w8, eq
	adrp	x9, #3698688  // str "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0432\u0441\u0435"
	add	x9, x9, #2528
	adrp	x10, #3698688  // str "\u0421\u043d\u044f\u0442\u044c \u0432\u0441\u0435"
	add	x10, x10, #2592
	tst	w24, w8
	csel	x0, x10, x9, ne
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #96
	b	imp_objc_release

// @function 62e50   
sub_62e50:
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
	add	x1, x19, #56
	add	x0, x20, #56
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 62e90   
sub_62e90:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #56
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #48]
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 62ec8   
sub_62ec8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	mov	x19, x0
	adrp	x8, #3940352
	ldr	x21, [x8, #2344]  // sel picked
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	eor	w2, w0, #0x1
	adrp	x8, #3940352
	ldr	x1, [x8, #1840]  // sel applyPicked:animated:
	mov	x0, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	ldr	x23, [x19, #32]
	adrp	x8, #3936256
	ldr	x1, [x8, #256]  // sel tag
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3940352
	add	x8, x8, #2360
	adrp	x9, #3940352
	add	x9, x9, #2352
	cmp	w21, #0
	csel	x8, x8, x9, ne
	ldr	x1, [x8]
	mov	x0, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #3956736
	ldr	x0, [x8, #2720]
	adrp	x8, #3932160
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3932160
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	ldr	x1, [x0, #16]
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	br	x1

// @function 62fb0   
sub_62fb0:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x19, x0
	adrp	x8, #3579904
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	ldr	x0, [x0, #32]
	adrp	x8, #3932160
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x22, [x19, #56]
	ldr	x0, [x19, #32]
	adrp	x8, #3936256
	ldr	x1, [x8, #2368]  // sel removeAllIndexes
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	str	x19, [sp, #16]
	ldr	x0, [x19, #40]
	adrp	x8, #3932160
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3928064
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	str	x0, [sp, #24]
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L63110
	mov	x23, x0
	ldr	x8, [sp, #48]
	ldr	x19, [x8]
L63064:
	mov	x21, #0
	adrp	x8, #3936256
	ldr	x24, [x8, #1840]  // sel applyPicked:animated:
	adrp	x8, #3932160
	ldr	x25, [x8, #256]  // sel tag
	adrp	x8, #3936256
	ldr	x26, [x8, #2352]  // sel addIndex:
L63080:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L63098
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
L63098:
	cmp	x20, x22
	cset	w2, ne
	ldr	x8, [sp, #40]
	ldr	x27, [x8, x21, lsl #3]
	mov	x0, x27
	mov	x1, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	cmp	x20, x22
	b.eq	L630e4
	ldr	x8, [sp, #16]
	ldr	x28, [x8, #32]
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
L630e4:
	add	x21, x21, #1
	cmp	x21, x23
	b.lo	L63080
	add	x2, sp, #32
	add	x3, sp, #96
	ldr	x0, [sp, #24]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L63064
L63110:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	adrp	x8, #3952640
	ldr	x0, [x8, #2720]
	adrp	x8, #3928064
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #16]
	ldr	x0, [x8, #48]
	ldr	x8, [x0, #16]
	blr	x8
	ldur	x8, [x29, #-96]
	adrp	x9, #3575808
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L6318c
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
L6318c:
	bl	imp___stack_chk_fail

// @function 63190   
sub_63190:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3928064
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L63258
	ldr	x0, [x19, #32]
	adrp	x8, #3928064
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x20, x0
	add	x0, x19, #48
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3575808
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2084864
	ldr	d0, [x8, #1600]
	adr	x8, #124
	nop
	str	d0, [sp, #8]
	adrp	x9, #3575808
	add	x9, x9, #2560
	stp	x8, x9, [sp, #16]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	stp	x0, x20, [sp, #32]
	adrp	x8, #3936256
	ldr	x19, [x8, #2064]  // sel closeThen:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x2, sp
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L63258:
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 6326c   
sub_6326c:
	mov	x8, x0
	ldr	x0, [x0, #32]
	cbz	x0, L63284
	ldr	x1, [x8, #40]
	ldr	x2, [x0, #16]
	br	x2
L63284:
	ret

// @function 63288   
sub_63288:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	add	x0, x20, #40
	ldr	x1, [x19, #40]
	mov	w2, #7
	bl	imp__Block_object_assign
	add	x1, x19, #48
	add	x0, x20, #48
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 633a8   
sub_633a8:
	sub	sp, sp, #192
	stp	d9, d8, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x19, x0
	ldrb	w8, [x0, #48]
	cbz	w8, L63434
	ldr	x0, [x19, #40]
	adrp	x8, #3932160
	ldr	x1, [x8, #88]  // sel controlOn
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, #40]
	adrp	x8, #3932160
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	cmp	x0, #2
	cset	w8, eq
	adrp	x9, #2088960
	add	x9, x9, #624
	ldr	d0, [x9, w8, uxtw #3]
	adrp	x8, #3928064
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	w24, #0
	mov	w25, #1
	b	L63444
L63434:
	mov	w24, #1
	bl	sub_58c6c
	mov	x21, x0
	mov	w25, #0
L63444:
	mov	x0, x21
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, #32]
	adrp	x8, #3932160
	ldr	x1, [x8, #2264]  // sel fill
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	cbz	w24, L63490
	mov	x0, x21
	bl	imp_objc_release
L63490:
	cbz	w25, L634a4
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L634a4:
	ldr	b0, [x19, #48]
	ucvtf	d8, d0
	ldr	x0, [x19, #32]
	adrp	x8, #3936256
	ldr	x20, [x8, #2232]  // sel trailing
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3932160
	ldr	x1, [x8, #32]  // sel setAlpha:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldrb	w8, [x19, #48]
	cbz	w8, L6350c
	add	x21, sp, #48
	adrp	x8, #3575808
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #48]
	ldr	q0, [x8, #32]
	str	q0, [sp, #80]
	b	L63524
L6350c:
	adrp	x8, #2084864
	ldr	d0, [x8, #1576]
	add	x21, sp, #48
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
L63524:
	ldr	x0, [x19, #32]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldp	q1, q0, [x21, #16]
	ldr	q2, [x21]
	stp	q2, q1, [sp]
	str	q0, [sp, #32]
	adrp	x8, #3928064
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #192
	ret

// @function 63584   
sub_63584:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	ldrb	w8, [x0, #48]
	ldr	x0, [x0, #40]
	cbz	w8, L635c4
	adrp	x8, #3932160
	ldr	x1, [x8, #88]  // sel controlOn
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	w23, #0
	mov	w22, #1
	b	L635dc
L635c4:
	adrp	x8, #3928064
	ldr	x1, [x8, #3064]  // sel textPrimary
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	w22, #0
	mov	w23, #1
L635dc:
	mov	x0, x19
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x20, #32]
	adrp	x8, #3936256
	ldr	x1, [x8, #2312]  // sel label
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	cbz	w23, L63628
	mov	x0, x19
	bl	imp_objc_release
L63628:
	cbz	w22, L63644
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
L63644:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 63658   
sub_63658:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x21, x3
	mov	x20, x2
	mov	x22, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	cbz	x19, L63838
	adrp	x8, #3952640
	ldr	x0, [x8, #2664]
	adrp	x8, #3928064
	ldr	x1, [x8, #3968]  // sel imageWithData:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L63838
	mov	x23, x0
	adrp	x8, #3932160
	ldr	x24, [x8, #696]  // sel size
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #2084864
	ldr	d9, [x8, #1680]
	fcmp	d0, d9
	b.gt	L63708
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d1, d9
	b.le	L63794
L63708:
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d8, d1
	fcsel	d0, d1, d8, mi
	fdiv	d9, d9, d0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	fmul	d8, d0, d9
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	fmul	d1, d1, d9
	adrp	x8, #3936256
	ldr	x1, [x8, #2400]  // sel imageByPreparingThumbnailOfSize:
	mov	x0, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cmp	x0, #0
	csel	x0, x23, x0, eq
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x23, x25
L63794:
	adrp	x8, #3989504
	ldr	x8, [x8, #3840]
	cmn	x8, #1
	b.ne	L63870
L637a4:
	adrp	x8, #3989504
	ldr	x0, [x8, #3832]
	ldr	x3, [x22, #32]
	adrp	x8, #3928064
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #3575808
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2084864
	ldr	d0, [x8, #1600]
	adr	x8, #180
	nop
	adrp	x9, #3579904
	add	x9, x9, #1152
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x24, x8, #40
	add	x1, x22, #40
	mov	x0, x24
	bl	imp_objc_copyWeak
	str	x23, [sp, #32]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x0, #3575808
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
L63838:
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
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #144
	ret
L63870:
	adrp	x0, #3989504
	add	x0, x0, #3840
	adrp	x1, #3641344
	add	x1, x1, #2480
	bl	imp_dispatch_once
	b	L637a4

// @function 63888   
sub_63888:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L63934
	adrp	x8, #3932160
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x2, [x20, #32]
	adrp	x8, #3928064
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3952640
	ldr	x20, [x8, #2744]
	adrp	x8, #3575808
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2084864
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #88
	nop
	adrp	x9, #3575808
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #3932160
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	fmov	d0, #0.25000000
	add	x2, sp, #8
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L63934:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 6394c   
sub_6394c:
	ldr	x0, [x0, #32]
	adrp	x8, #3932160
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	b	imp_objc_msgSend

// @function 63960   
sub_63960:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3952640
	ldr	x0, [x8, #2768]
	adrp	x8, #3928064
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x19, #3989504
	ldr	x8, [x19, #3832]
	str	x0, [x19, #3832]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #3832]
	adrp	x8, #3928064
	ldr	x1, [x8, #3832]  // sel setCountLimit:
	mov	w2, #60
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 63a6c   
sub_63a6c:
	ldp	x8, x2, [x0, #32]
	ldr	x3, [x0, #48]
	adrp	x9, #3936256
	ldr	x1, [x9, #2408]  // sel present:from:attempt:
	mov	x0, x8
	mov	x4, #0
	b	imp_objc_msgSend

// @function 63a88   
sub_63a88:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	ldr	x0, [x1, #40]
	bl	imp_objc_retain
	ldr	x0, [x19, #48]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_retain

// @function 63ab0   
sub_63ab0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #48]
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 63f8c   
sub_63f8c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldp	x20, x21, [x0, #32]
	add	x0, x0, #48
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	ldr	x8, [x19, #56]
	add	x4, x8, #1
	adrp	x8, #3936256
	ldr	x1, [x8, #2408]  // sel present:from:attempt:
	mov	x0, x20
	mov	x2, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 63fe4   
sub_63fe4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #40]
	bl	imp_objc_retain
	add	x1, x19, #48
	add	x0, x20, #48
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 64014   
sub_64014:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #48
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #40]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 6403c   
sub_6403c:
	sub	sp, sp, #432
	stp	x28, x27, [sp, #336]
	stp	x26, x25, [sp, #352]
	stp	x24, x23, [sp, #368]
	stp	x22, x21, [sp, #384]
	stp	x20, x19, [sp, #400]
	stp	x29, x30, [sp, #416]
	add	x29, sp, #416
	mov	x22, x4
	mov	x23, x3
	mov	x21, x2
	mov	x20, x1
	adrp	x8, #3571712
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #32]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #24]
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #16]
	adrp	x0, #3674112  // str "import"
	add	x0, x0, #2784
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	adrp	x19, #3948544
	ldr	x0, [x19, #2784]
	adrp	x8, #3923968
	ldr	x22, [x8, #3920]  // sel array
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, #0
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x20, [sp, #48]
	mov	x1, x20
	mov	x2, x25
	mov	w3, #2
	bl	sub_645a4
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3928064
	ldr	x1, [x8, #560]  // sel sortUsingComparator:
	adrp	x2, #3637248
	add	x2, x2, #2640
	mov	x0, x25
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2784]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #3923968
	ldr	x26, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	add	x3, sp, #192
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L6421c
	mov	x27, x0
	ldr	x8, [sp, #128]
	ldr	x23, [x8]
	adrp	x21, #3928064
L64194:
	mov	x20, #0
	ldr	x28, [x21, #416]
	adrp	x8, #3923968
	ldr	x22, [x8, #3936]  // sel addObject:
L641a4:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L641bc
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L641bc:
	ldr	x8, [sp, #120]
	ldr	x0, [x8, x20, lsl #3]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x20, x27
	b.lo	L641a4
	add	x2, sp, #112
	add	x3, sp, #192
	mov	x0, x25
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, L64194
L6421c:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x23, [sp, #16]
	cbz	x23, L64260
	adrp	x0, #3690496  // str "\u0421\u0438\u0441\u0442\u0435\u043c\u043d\u043e\u0435 \u043e\u043a\u043d\u043e \u00ab\u0424\u0430\u0439\u043b\u044b\u00bb\u2026"
	add	x0, x0, #2624
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3923968
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L64260:
	adrp	x8, #3948544
	ldr	x0, [x8, #2624]
	adrp	x8, #3923968
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #448]  // sel infoDictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3690496  // str "CFBundleDisplayName"
	add	x2, x2, #2656
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3690496  // str "TikTok"
	add	x8, x8, #2688
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3948544
	ldr	x19, [x8, #2632]
	adrp	x0, #3690496  // str "\u041f\u043e\u043b\u043e\u0436\u0438 \u0444\u0430\u0439\u043b (%@) \u0432 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0438 \u00ab\u0424\u0430\u0439\u043b\u044b\u00bb \u2192 \u041d\u0430 iPhone \u2192 %@ \u2192 skytok \u2192 import, \u0438 \u043e\u043d \u043f\u043e\u044f\u0432\u0438\u0442\u0441\u044f \u0437\u0434\u0435\u0441\u044c."
	add	x0, x0, #2720
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3923968
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #3690496  // str ", ."
	add	x2, x2, #2784
	ldr	x0, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3923968
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3690496  // str "."
	add	x0, x0, #2752
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x0, x27, [sp]
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3923968
	ldr	x22, [x8, #3520]  // sel count
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #3948544
	ldr	x27, [x8, #2728]
	cbz	x0, L64460
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #3571712
	ldr	x8, [x8, #768]
	str	x8, [sp, #56]
	adrp	x8, #2080768
	ldr	d0, [x8, #1600]
	str	d0, [sp, #64]
	adr	x8, #1416
	nop
	adrp	x9, #3637248
	add	x9, x9, #2704
	stp	x8, x9, [sp, #72]
	mov	x0, x25
	bl	imp_objc_retain
	str	x0, [sp, #88]
	ldr	x19, [sp, #24]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #96]
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #104]
	adrp	x8, #3928064
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	add	x8, sp, #56
	str	x8, [sp]
	mov	x0, x27
	ldp	x22, x21, [sp, #32]
	mov	x2, x21
	mov	x3, x22
	mov	x4, x26
	mov	x5, x24
	mov	x6, #0
	mov	x7, #-1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x28, [sp, #88]
	b	L64520
L64460:
	adrp	x0, #3678208  // str "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #184]
	adrp	x21, #3948544
	ldr	x0, [x21, #2592]
	adrp	x8, #3923968
	ldr	x19, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #184
	mov	x1, x19
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3690496  // str "folder"
	add	x8, x8, #2816
	str	x8, [sp, #176]
	ldr	x0, [x21, #2592]
	add	x2, sp, #176
	mov	x1, x19
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #3637248
	add	x8, x8, #2672
	str	x8, [sp]
	mov	x0, x27
	ldp	x22, x21, [sp, #32]
	mov	x2, x21
	mov	x3, x22
	mov	x4, x26
	mov	x5, x20
	mov	x6, x19
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x19, [sp, #24]
L64520:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3571712
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L645a0
	ldp	x29, x30, [sp, #416]
	ldp	x20, x19, [sp, #400]
	ldp	x22, x21, [sp, #384]
	ldp	x24, x23, [sp, #368]
	ldp	x26, x25, [sp, #352]
	ldp	x28, x27, [sp, #336]
	add	sp, sp, #432
	ret
L645a0:
	bl	imp___stack_chk_fail

// @function 645a4   
sub_645a4:
	sub	sp, sp, #416
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	str	w3, [sp, #28]
	mov	x19, x2
	mov	x20, x1
	adrp	x8, #3571712
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #80]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #72]
	adrp	x8, #3948544
	ldr	x0, [x8, #2776]
	adrp	x8, #3923968
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3571712
	ldr	x8, [x8, #280]
	ldr	x25, [x8]
	stur	x25, [x29, #-104]
	adrp	x8, #3948544
	ldr	x0, [x8, #2592]
	adrp	x8, #3923968
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #104
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3932160
	ldr	x1, [x8, #2488]  // sel contentsOfDirectoryAtURL:includingPropertiesForKeys:options:error:
	mov	x0, x19
	str	x21, [sp]
	mov	x2, x21
	mov	x3, x20
	mov	w4, #4
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	mov	x0, x22
	bl	imp_objc_retain
	adrp	x8, #3923968
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	add	x3, sp, #168
	str	x0, [sp, #64]
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L64854
	mov	x26, x0
	ldr	x8, [sp, #112]
	ldr	w9, [sp, #28]
	sub	w9, w9, #1
	str	w9, [sp, #24]
	ldr	x21, [x8]
L646e8:
	mov	x23, #0
	adrp	x8, #3932160
	ldr	x27, [x8, #2496]  // sel getResourceValue:forKey:error:
	adrp	x8, #3928064
	ldr	x19, [x8, #856]  // sel boolValue
	adrp	x8, #3932160
	ldr	x9, [x8, #2504]  // sel pathExtension
	adrp	x8, #3928064
	ldr	x8, [x8, #608]  // sel lowercaseString
	stp	x8, x9, [sp, #40]
	adrp	x8, #3923968
	ldr	x8, [x8, #3928]  // sel containsObject:
	str	x8, [sp, #32]
	adrp	x8, #3923968
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #16]
	str	x27, [sp, #56]
L6472c:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L64744
	ldr	x0, [sp, #64]
	bl	imp_objc_enumerationMutation
L64744:
	ldr	x8, [sp, #104]
	ldr	x22, [x8, x23, lsl #3]
	str	xzr, [sp, #88]
	add	x2, sp, #88
	mov	x0, x22
	mov	x1, x27
	mov	x3, x25
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #88]
	bl	imp_objc_retain
	mov	x24, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L647a0
	ldr	w8, [sp, #28]
	cmp	w8, #1
	b.lt	L64820
	mov	x0, x22
	ldp	x2, x1, [sp, #72]
	ldr	w3, [sp, #24]
	bl	sub_645a4
	b	L64820
L647a0:
	mov	x0, x22
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x21
	mov	x21, x0
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x26
	mov	x26, x25
	mov	x25, x0
	ldr	x0, [sp, #80]
	ldr	x1, [sp, #32]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x25
	mov	x25, x26
	mov	x26, x28
	bl	imp_objc_release
	mov	x0, x21
	mov	x21, x27
	ldr	x27, [sp, #56]
	bl	imp_objc_release
	cbz	w20, L64820
	ldr	x0, [sp, #72]
	ldr	x1, [sp, #16]
	mov	x2, x22
	bl	imp_objc_msgSend
L64820:
	mov	x0, x24
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x23, x26
	b.lo	L6472c
	add	x2, sp, #96
	add	x3, sp, #168
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L646e8
L64854:
	ldr	x19, [sp, #64]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3571712
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L648b8
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	add	sp, sp, #416
	ret
L648b8:
	bl	imp___stack_chk_fail

// @function 648bc   
sub_648bc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	mov	x20, x1
	adrp	x8, #3928064
	ldr	x21, [x8, #416]  // sel lastPathComponent
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3928064
	ldr	x1, [x8, #504]  // sel compare:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 6495c   
sub_6495c:
	ret

// @function 64960   
sub_64960:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	tbnz	x1, #63, L649fc
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3923968
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, x19
	b.le	L649e0
	ldr	x21, [x20, #40]
	cbz	x21, L649fc
	ldr	x0, [x20, #32]
	adrp	x8, #3923968
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [x21, #16]
	mov	x0, x21
	mov	x1, x19
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
L649e0:
	ldr	x0, [x20, #48]
	cbz	x0, L649fc
	ldr	x1, [x0, #16]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x1
L649fc:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 64a0c   
sub_64a0c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	add	x0, x20, #40
	ldr	x1, [x19, #40]
	mov	w2, #7
	bl	imp__Block_object_assign
	add	x0, x20, #48
	ldr	x1, [x19, #48]
	mov	w2, #7
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function 64b10   
sub_64b10:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldrb	w8, [x0, #40]
	cbz	w8, L64b48
	adrp	x8, #2084864
	ldr	d0, [x8, #72]
	add	x20, sp, #48
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	b	L64b64
L64b48:
	add	x20, sp, #48
	adrp	x8, #3571712
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #48]
	ldr	q0, [x8, #32]
	str	q0, [sp, #80]
L64b64:
	ldr	x0, [x19, #32]
	ldp	q0, q1, [x20]
	ldr	q2, [x20, #32]
	stp	q1, q2, [sp, #16]
	str	q0, [sp]
	adrp	x8, #3923968
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 6659c   
sub_6659c:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3923968
	ldr	x1, [x8, #2536]  // sel any
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3919872
	ldr	x1, [x8, #2792]  // sel isOn
	bl	imp_objc_msgSend
	cmp	w0, #0
	adrp	x8, #2072576
	ldr	d0, [x8, #1880]
	fmov	d1, #1.00000000
	fcsel	d8, d0, d1, ne
	ldr	x0, [x19, #32]
	adrp	x8, #3923968
	ldr	x1, [x8, #2568]  // sel picker
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3919872
	ldr	x1, [x8, #32]  // sel setAlpha:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_objc_release

// @function 66864   
sub_66864:
	ldr	x0, [x0, #32]
	cbz	x0, L66874
	ldr	x1, [x0, #16]
	br	x1
L66874:
	ret

// @function 67c70   
sub_67c70:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3915776
	ldr	x1, [x8, #2264]  // sel fill
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #3915776
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 6817c   
sub_6817c:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #3936256
	ldrsw	x9, [x9, #2468]
	ldr	x0, [x8, x9]
	adrp	x8, #3911680
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d8, #1.00000000
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #3936256
	ldrsw	x9, [x9, #2472]
	ldr	x0, [x8, x9]
	mov	x1, x20
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_objc_msgSend

// @function 681e0   
sub_681e0:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x8, [x0, #32]
	adrp	x9, #3936256
	ldrsw	x9, [x9, #2472]
	ldr	x0, [x8, x9]
	adrp	x8, #3555328
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #3907584
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 68490   
sub_68490:
	sub	sp, sp, #144
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #3936256
	ldrsw	x9, [x9, #2468]
	ldr	x0, [x8, x9]
	adrp	x8, #3911680
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #3936256
	ldrsw	x21, [x9, #2472]
	ldr	x0, [x8, x21]
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2068480
	ldr	d0, [x8, #600]
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x8, [x19, #32]
	ldr	x0, [x8, x21]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #3907584
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	add	sp, sp, #144
	ret

// @function 68538   
sub_68538:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3911680
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	ldr	x0, [x19, #40]
	cbz	x0, L68574
	ldr	x1, [x19, #48]
	ldr	x2, [x0, #16]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2
L68574:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 69798   
sub_69798:
	stp	d11, d10, [sp, #-80]!
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x1
	mov	x20, x0
	ucvtf	d0, x2
	mov	x8, #4632515166703976448
	fmov	d8, x8
	fmul	d9, d0, d8
	ldr	d10, [x0, #40]
	adrp	x8, #3903488
	ldr	x21, [x8, #3120]  // sel setFrame:
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	fmov	d0, xzr
	mov	x0, x19
	mov	x1, x21
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x20, #32]
	ldr	d0, [x20, #40]
	adrp	x8, #3911680
	ldr	x1, [x8, #2848]  // sel layoutLine:width:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #80
	b	imp_objc_release

// @function 69898   
sub_69898:
	stp	d9, d8, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x2
	mov	x22, x1
	mov	x21, x0
	adrp	x8, #3907584
	ldr	x23, [x8, #152]  // sel viewWithTag:
	mov	x0, x1
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x22
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	mov	x1, x23
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	cmp	x20, #0
	cset	w2, ne
	adrp	x8, #3907584
	ldr	x23, [x8, #2744]  // sel setEnabled:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #3907584
	ldr	x24, [x8, #1392]  // sel isEnabled
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	w0, #0
	adrp	x8, #2060288
	ldr	d8, [x8, #1880]
	fmov	d9, #1.00000000
	fcsel	d0, d9, d8, ne
	adrp	x8, #3907584
	ldr	x25, [x8, #32]  // sel setAlpha:
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	add	x20, x20, #1
	ldr	x8, [x21, #32]
	adrp	x9, #3932160
	ldrsw	x9, [x9, #2496]
	ldr	x0, [x8, x9]
	adrp	x8, #3903488
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x20, x0
	cset	w2, lo
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	w0, #0
	fcsel	d0, d9, d8, ne
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	d9, d8, [sp], #96
	b	imp_objc_release

// @function 69d84   
sub_69d84:
	ldr	x0, [x0, #32]
	adrp	x8, #3907584
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	b	imp_objc_msgSend

// @function 6c070   
sub_6c070:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L6c1e8
	adrp	x8, #3891200
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3895296
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x21, L6c1e8
	adrp	x8, #3915776
	ldr	x0, [x8, #2928]
	adrp	x8, #3891200
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3895296
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_218e3c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3895296
	ldr	x1, [x8, #1904]  // sel description
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x25, #3633152  // str ""
	add	x25, x25, #2368
	cmp	x0, #0
	csel	x0, x25, x0, eq
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3891200
	ldr	x21, [x8, #3168]  // sel viewDidLoad
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x0, #0
	csel	x2, x25, x0, eq
	adrp	x8, #3891200
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w23, #0, L6c1e0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3899392
	ldr	x1, [x8, #2912]  // sel rebuildAfterEntrance
	mov	x0, x19
	bl	imp_objc_msgSend
L6c1e0:
	mov	x0, x20
	bl	imp_objc_release
L6c1e8:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 6c6f4   
sub_6c6f4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L6c774
	adrp	x8, #3919872
	ldrsw	x8, [x8, #2536]
	strb	wzr, [x19, x8]
	adrp	x8, #3891200
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3895296
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x21, L6c774
	adrp	x8, #3899392
	ldr	x1, [x8, #3032]  // sel rebuild
	mov	x0, x19
	bl	imp_objc_msgSend
L6c774:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 6ce84   
sub_6ce84:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3899392
	ldr	x1, [x8, #3072]  // sel runEntrance
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 6ceb8   
sub_6ceb8:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #3915776
	ldr	x0, [x8, #3368]
	adrp	x8, #3895296
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3895296
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3690496  // str "_displayCornerRadius"
	add	x2, x2, #3360
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3895296
	ldr	x20, [x8, #648]  // sel doubleValue
	adrp	x8, #3891200
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L6cf58
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	fcmp	d8, #0.0
	b.lt	L6cf60
	b	L6cfec
L6cf58:
	mov	x0, x19
	bl	imp_objc_release
L6cf60:
	adrp	x8, #3915776
	ldr	x0, [x8, #2992]
	adrp	x8, #3895296
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3895296
	ldr	x1, [x8, #960]  // sel windows
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3891200
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3895296
	ldr	x1, [x8, #144]  // sel safeAreaInsets
	mov	x0, x21
	bl	imp_objc_msgSend
	fcmp	d2, #0.0
	adrp	x8, #2048000
	ldr	d0, [x8, #3776]
	fmov	d1, xzr
	fcsel	d8, d0, d1, gt
	mov	x0, x21
	bl	imp_objc_release
L6cfec:
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret
	cmp	w1, #1
	b.ne	L6d018
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L6cf60
L6d018:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 6d020   
sub_6d020:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3891200
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #3534848
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #3887104
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 6d084   
sub_6d084:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3887104
	ldr	x20, [x8, #2984]  // sel layer
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3887104
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3895296
	ldr	x1, [x8, #1752]  // sel setMasksToBounds:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 6d3b4   
sub_6d3b4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L6d430
	adrp	x8, #3887104
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3891200
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbnz	x0, L6d424
	adrp	x8, #3887104
	ldr	x1, [x8, #3816]  // sel presentedViewController
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L6d444
L6d424:
	bl	imp_objc_release
L6d428:
	mov	x0, x20
	bl	imp_objc_release
L6d430:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
L6d444:
	adrp	x8, #3895296
	ldr	x21, [x8, #2424]  // sel presentingViewController
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x22, L6d430
	adrp	x8, #3911680
	ldr	x0, [x8, #2560]
	adrp	x8, #3887104
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3653632  // str "settings: the menu was hidden by a tab switch, closing it"
	add	x2, x2, #3360
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3891200
	ldr	x1, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	mov	w2, #0
	mov	x3, #0
	bl	imp_objc_msgSend
	b	L6d428

// @function 6d6e4   
sub_6d6e4:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x21, x1
	add	x20, x0, #32
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	w21, L6d7e0
	adrp	x8, #3887104
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3891200
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L6d7d8
	mov	x22, x0
	adrp	x8, #3887104
	ldr	x1, [x8, #3816]  // sel presentedViewController
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbnz	x23, L6d7e0
	adrp	x8, #3534848
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2043904
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #128
	nop
	adrp	x9, #3600384
	add	x9, x9, #2960
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x21, x8, #32
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_copyWeak
	add	x1, sp, #8
	mov	x0, x19
	bl	sub_227460
	mov	x0, x21
	bl	imp_objc_destroyWeak
	b	L6d7e0
L6d7d8:
	mov	x0, x21
	bl	imp_objc_release
L6d7e0:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 6d818   
sub_6d818:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3895296
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 6d99c   
sub_6d99c:
	sub	sp, sp, #128
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x2
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	adrp	x8, #3911680
	ldr	x21, [x8, #2744]
	ldrb	w8, [x20, #32]
	cmp	w8, #0
	cset	w8, eq
	adrp	x9, #2043904
	ldr	d0, [x9, #3448]
	fmov	d1, #0.50000000
	ucvtf	d2, x19
	fcsel	d8, d1, d0, eq
	adrp	x9, #2048000
	add	x9, x9, #800
	ldr	d0, [x9, w8, uxtw #3]
	fmul	d0, d0, d2
	adrp	x9, #2043904
	ldr	d2, [x9, #1840]
	fcsel	d1, d1, d2, eq
	fcmp	d0, d1
	adrp	x9, #2048000
	add	x9, x9, #816
	fcsel	d9, d0, d1, mi
	ldr	d10, [x9, w8, uxtw #3]
	adrp	x8, #3534848
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2043904
	ldr	d0, [x8, #1600]
	adr	x8, #132
	nop
	adrp	x9, #3534848
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	adrp	x8, #3887104
	ldr	x19, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2043904
	ldr	d3, [x8, #1792]
	add	x3, sp, #8
	mov	x0, x21
	mov	x1, x19
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	w2, #131074
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	add	sp, sp, #128
	ret

// @function 6dab8   
sub_6dab8:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3891200
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #3534848
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #3887104
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 6e550   
sub_6e550:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	cbz	x0, L6e5a8
	mov	x20, x0
	adrp	x8, #3891200
	ldr	x1, [x8, #3136]  // sel setPickedColor:
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3891200
	ldr	x1, [x8, #3144]  // sel savePickedColor:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L6e5a8:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 6e5b8   
sub_6e5b8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3891200
	ldr	x1, [x8, #3128]  // sel setPickingColorKey:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 6f448   
sub_6f448:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3645440  // str "\u0412\u0442\u043e\u0440\u043e\u0439 \u0446\u0432\u0435\u0442 \u0433\u0440\u0430\u0434\u0438\u0435\u043d\u0442\u0430"
	add	x0, x0, #3872
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3887104
	ldr	x1, [x8, #3248]  // sel pickColorForKey:title:
	adrp	x2, #3645440  // str "_ownerGrad"
	add	x2, x2, #3840
	mov	x0, x19
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 6f4ac   
sub_6f4ac:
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
	adrp	x8, #3887104
	ldr	x1, [x8, #3256]  // sel socialDone:msg:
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

// @function 6f50c   
sub_6f50c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3645440  // str "\u0412\u0442\u043e\u0440\u043e\u0439 \u0446\u0432\u0435\u0442 \u0433\u0440\u0430\u0434\u0438\u0435\u043d\u0442\u0430"
	add	x0, x0, #3872
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3887104
	ldr	x1, [x8, #3248]  // sel pickColorForKey:title:
	adrp	x2, #3645440  // str "_badgeGrad"
	add	x2, x2, #3936
	mov	x0, x19
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 6f570   
sub_6f570:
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
	adrp	x8, #3887104
	ldr	x1, [x8, #3256]  // sel socialDone:msg:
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

// @function 6f5d0   
sub_6f5d0:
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
	adrp	x8, #3887104
	ldr	x1, [x8, #3256]  // sel socialDone:msg:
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
