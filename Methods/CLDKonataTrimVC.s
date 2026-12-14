// @function 1cc5e8 CLDKonataTrimVC -caption: @24@0:8@16
CLDKonataTrimVC_caption__1cc5e8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x0, x2
	adrp	x8, #2473984
	ldr	x19, [x8, #2656]
	adrp	x8, #2449408
	ldr	x20, [x8, #3184]  // sel new
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x23, #2473984
	ldr	x0, [x23, #2640]
	adrp	x8, #2449408
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2097152
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	adrp	x8, #2449408
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #13.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2640]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #3240]  // sel textMuted
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2449408
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 1cc730 CLDKonataTrimVC -button:filled:action: @36@0:8@16B24:28
CLDKonataTrimVC_button_filled_action__1cc730:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x4
	mov	x23, x3
	mov	x20, x0
	adrp	x8, #2473984
	ldr	x21, [x8, #2640]
	adrp	x8, #2449408
	ldr	x22, [x8, #2720]  // sel shared
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2473984
	ldr	x0, [x8, #2848]
	adrp	x8, #2453504
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2449408
	add	x8, x8, #3112
	adrp	x9, #2449408
	add	x9, x9, #3064
	cmp	w23, #0
	csel	x8, x8, x9, ne
	ldr	x1, [x8]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x22
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2097152
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2449408
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #16.00000000
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	tbz	w23, #0, L1cc8b8
	adrp	x8, #2449408
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	b	L1cc910
L1cc8b8:
	adrp	x8, #2449408
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	nop
	ldr	d0, #607096
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L1cc910:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2449408
	ldr	x23, [x8, #2984]  // sel layer
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #16.00000000
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2097152
	ldr	x8, [x8, #840]
	ldr	x24, [x8]
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2449408
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4632233691727265792
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #1184]  // sel setActive:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2453504
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x22
	mov	x2, x20
	mov	x3, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 1cca28 CLDKonataTrimVC -viewDidLoad v16@0:8
CLDKonataTrimVC_viewDidLoad_1cca28:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #432
	mov	x20, x0
	adrp	x8, #2097152
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #2478080
	ldr	x8, [x8, #1576]
	stp	x0, x8, [sp, #160]
	adrp	x8, #2449408
	ldr	x1, [x8, #3168]  // sel viewDidLoad
	add	x0, sp, #160
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2473984
	ldr	x0, [x8, #2640]
	adrp	x8, #2449408
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #3112]  // sel bg
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x20
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2473984
	ldr	x0, [x8, #2656]
	adrp	x8, #2449408
	ldr	x25, [x8, #3184]  // sel new
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x0, #2318336  // str "\u041e\u0431\u0440\u0435\u0437\u0430\u0442\u044c \u0437\u0432\u0443\u043a"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2097152
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	adrp	x8, #2449408
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	fmov	d0, #22.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x22
	str	x1, [sp, #16]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2449408
	ldr	x1, [x8, #3064]  // sel textPrimary
	str	x19, [sp, #88]
	mov	x0, x19
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #3072]  // sel setTextColor:
	str	x22, [sp, #64]
	mov	x0, x22
	str	x1, [sp]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x19, #2473984
	ldr	x0, [x19, #3592]
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #2482176
	ldrsw	x24, [x8, #204]
	ldr	x8, [x20, x24]
	str	x0, [x20, x24]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x24]
	adrp	x8, #2457600
	ldr	x21, [x8, #2144]  // sel setMinimumValue:
	fmov	s0, wzr
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2469888
	ldr	x22, [x8, #3328]  // sel total
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	fmov	d1, #-0.50000000
	fadd	d0, d0, d1
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	fcvt	s0, d0
	ldr	x0, [x20, x24]
	adrp	x8, #2457600
	ldr	x23, [x8, #2152]  // sel setMaximumValue:
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x0, [x19, #3592]
	str	x25, [sp, #24]
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #2482176
	ldrsw	x19, [x8, #208]
	ldr	x8, [x20, x19]
	str	x0, [x20, x19]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x19]
	fmov	s0, #0.50000000
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	fmov	d1, #4.00000000
	fmin	d0, d0, d1
	fcvt	s0, d0
	ldr	x0, [x20, x19]
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x0, [x20, x19]
	adrp	x8, #2465792
	ldr	x1, [x8, #680]  // sel maximumValue
	bl	imp_objc_msgSend
	ldr	x0, [x20, x19]
	adrp	x8, #2457600
	ldr	x1, [x8, #2160]  // sel setValue:
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	stp	x19, x24, [sp, #32]
	ldr	x9, [x20, x24]
	mov	x21, x20
	ldr	x8, [x20, x19]
	stp	x9, x8, [x29, #-256]
	adrp	x8, #2473984
	ldr	x0, [x8, #2592]
	adrp	x8, #2449408
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #256
	str	x1, [sp, #56]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2449408
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	sub	x3, x29, #240
	stp	x1, x0, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1ccdf8
	mov	x23, x0
	ldr	x8, [sp, #112]
	ldr	x20, [x8]
L1ccd44:
	mov	x19, #0
	adrp	x8, #2449408
	ldr	x28, [x8, #3096]  // sel accentBright
	adrp	x8, #2457600
	ldr	x25, [x8, #2168]  // sel setMinimumTrackTintColor:
	adrp	x8, #2453504
	ldr	x26, [x8, #2528]  // sel changed
	nop
	ldr	x27, [x8, #80]
L1ccd68:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L1ccd80
	ldr	x0, [sp, #80]
	bl	imp_objc_enumerationMutation
L1ccd80:
	ldr	x8, [sp, #104]
	ldr	x24, [x8, x19, lsl #3]
	ldr	x0, [sp, #88]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	mov	x1, x25
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x27
	mov	x2, x21
	mov	x3, x26
	mov	w4, #4096
	bl	imp_objc_msgSend
	add	x19, x19, #1
	cmp	x19, x23
	b.lo	L1ccd68
	add	x2, sp, #96
	sub	x3, x29, #240
	ldp	x1, x0, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L1ccd44
L1ccdf8:
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	adrp	x8, #2473984
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	adrp	x8, #2482176
	ldrsw	x27, [x8, #212]
	mov	x19, x21
	ldr	x8, [x21, x27]
	str	x0, [x21, x27]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2097152
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2449408
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #15.00000000
	ldr	x20, [sp, #88]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, x27]
	ldr	x1, [sp, #16]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, x27]
	ldr	x1, [sp]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, x27]
	adrp	x8, #2449408
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2473984
	ldr	x0, [x8, #3040]
	bl	imp_objc_alloc
	str	x0, [sp, #24]
	ldr	x8, [sp, #64]
	str	x8, [sp, #200]
	adrp	x0, #2318336  // str "\u0417\u0432\u0443\u043a \u0434\u043b\u0438\u043d\u043d\u0435\u0435 4 \u0441\u0435\u043a\u0443\u043d\u0434 \u2014 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043a\u0443\u0441\u043e\u0447\u0435\u043a"
	add	x0, x0, #704
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #80]
	adrp	x8, #2469888
	ldr	x25, [x8, #3336]  // sel caption:
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	str	x0, [sp, #208]
	adrp	x0, #2318336  // str "\u041d\u0430\u0447\u0430\u043b\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #16]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	ldr	x8, [sp, #40]
	ldr	x8, [x19, x8]
	stp	x0, x8, [sp, #216]
	adrp	x0, #2318336  // str "\u0414\u043b\u0438\u043d\u0430 (\u0434\u043e 4 \u0441)"
	add	x0, x0, #768
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [sp, #32]
	ldr	x8, [x19, x8]
	stp	x0, x8, [sp, #232]
	ldr	x8, [x19, x27]
	str	x8, [sp, #248]
	adrp	x0, #2318336  // str "\u041f\u043e\u0441\u043b\u0443\u0448\u0430\u0442\u044c"
	add	x0, x0, #800
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2469888
	ldr	x4, [x8, #3344]  // sel listen
	adrp	x8, #2453504
	ldr	x24, [x8, #1120]  // sel button:filled:action:
	mov	x0, x19
	mov	x1, x24
	mov	x2, x28
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #256]
	adrp	x0, #2289664  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c"
	add	x0, x0, #256
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2469888
	ldr	x4, [x8, #3352]  // sel save
	mov	x0, x19
	mov	x1, x24
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #264]
	adrp	x8, #2469888
	ldr	x0, [x8, #2592]
	add	x2, sp, #200
	ldr	x1, [sp, #56]
	mov	w3, #9
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #1136]  // sel initWithArrangedSubviews:
	ldr	x0, [sp, #24]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	adrp	x8, #2449408
	ldr	x1, [x8, #1144]  // sel setAxis:
	mov	x0, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2449408
	ldr	x1, [x8, #1152]  // sel setSpacing:
	fmov	d0, #12.00000000
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #2449408
	ldr	x21, [x8, #1168]  // sel setCustomSpacing:afterView:
	fmov	d8, #20.00000000
	mov	x0, x24
	mov	x1, x21
	mov	v0.16b, v8.16b
	ldr	x2, [sp, #64]
	bl	imp_objc_msgSend
	ldr	x2, [x19, x27]
	mov	x0, x24
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2445312
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x0, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x28, [sp, #48]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2469888
	ldr	x8, [x8, #2712]
	str	x8, [sp, #40]
	adrp	x8, #2445312
	ldr	x21, [x8, #3328]  // sel topAnchor
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #32]
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	adrp	x8, #2445312
	ldr	x1, [x8, #3320]  // sel safeAreaLayoutGuide
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #24]
	adrp	x8, #2445312
	ldr	x26, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	fmov	d0, #24.00000000
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	str	x0, [sp, #176]
	adrp	x8, #2445312
	ldr	x22, [x8, #3344]  // sel leadingAnchor
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	mov	x1, x26
	mov	x2, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #184]
	adrp	x8, #2445312
	ldr	x21, [x8, #3360]  // sel trailingAnchor
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	fmov	d0, #-20.00000000
	mov	x0, x23
	mov	x1, x26
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #192]
	adrp	x8, #2469888
	ldr	x0, [x8, #2592]
	add	x2, sp, #176
	ldr	x1, [sp, #56]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #40]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	adrp	x8, #2449408
	ldr	x1, [x8, #2528]  // sel changed
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2093056
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1cd3ec
	add	sp, sp, #432
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L1cd3ec:
	bl	imp___stack_chk_fail

// @function 1cd3f0 CLDKonataTrimVC -range {?={?=qiIq}{?=qiIq}}16@0:8
CLDKonataTrimVC_range_1cd3f0:
	sub	sp, sp, #112
	stp	d9, d8, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	mov	x20, x8
	adrp	x8, #2478080
	ldrsw	x8, [x8, #204]
	ldr	x0, [x0, x8]
	adrp	x8, #2453504
	ldr	x21, [x8, #2208]  // sel value
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #2465792
	ldr	x1, [x8, #3328]  // sel total
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	adrp	x8, #2478080
	ldrsw	x22, [x8, #208]
	ldr	x0, [x19, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	fcvt	d0, s0
	fsub	d0, d9, d0
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	fcvt	d1, s8
	fcmp	d0, d1
	fcsel	d0, d1, d0, gt
	add	x8, sp, #24
	mov	w0, #600
	bl	imp_CMTimeMakeWithSeconds
	ldr	x0, [x19, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	fcvt	d0, s0
	mov	x8, sp
	mov	w0, #600
	bl	imp_CMTimeMakeWithSeconds
	add	x0, sp, #24
	mov	x1, sp
	mov	x8, x20
	bl	imp_CMTimeRangeMake
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #112
	ret

// @function 1cd4c4 CLDKonataTrimVC -changed v16@0:8
CLDKonataTrimVC_changed_1cd4c4:
	sub	sp, sp, #176
	stp	d9, d8, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x19, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #168]  // sel range
	add	x8, sp, #64
	bl	imp_objc_msgSend
	ldr	q0, [sp, #64]
	str	q0, [sp, #32]
	ldr	x8, [sp, #80]
	str	x8, [sp, #48]
	add	x0, sp, #32
	bl	imp_CMTimeGetSeconds
	mov	v8.16b, v0.16b
	ldur	q0, [sp, #88]
	str	q0, [sp, #32]
	ldr	x8, [sp, #104]
	str	x8, [sp, #48]
	add	x0, sp, #32
	bl	imp_CMTimeGetSeconds
	fadd	d9, d8, d0
	adrp	x8, #2469888
	ldr	x20, [x8, #2632]
	adrp	x0, #2314240  // str "%.1f \u2013 %.1f \u0441 \u0438\u0437 %.1f"
	add	x0, x0, #832
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2465792
	ldr	x1, [x8, #3328]  // sel total
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2449408
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp, #16]
	str	d9, [sp, #8]
	str	d8, [sp]
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2478080
	ldrsw	x8, [x8, #212]
	ldr	x0, [x19, x8]
	adrp	x8, #2445312
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	d9, d8, [sp, #112]
	add	sp, sp, #176
	ret

// @function 1cd5c8 CLDKonataTrimVC -listen v16@0:8
CLDKonataTrimVC_listen_1cd5c8:
	sub	sp, sp, #240
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x19, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #168]  // sel range
	sub	x8, x29, #80
	bl	imp_objc_msgSend
	adrp	x8, #2478080
	ldrsw	x8, [x8, #216]
	add	x22, x19, x8
	ldr	x0, [x22]
	cbnz	x0, L1cd690
	adrp	x8, #2473984
	ldr	x20, [x8, #600]
	nop
	ldr	x21, [x8, #248]
	adrp	x8, #2461696
	ldr	x1, [x8, #1032]  // sel asset
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2465792
	ldr	x1, [x8, #3360]  // sel playerItemWithAsset:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2465792
	ldr	x1, [x8, #3368]  // sel playerWithPlayerItem:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x22]
	str	x0, [x22]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x22]
L1cd690:
	adrp	x8, #2461696
	ldr	x1, [x8, #3376]  // sel pause
	bl	imp_objc_msgSend
	ldr	x0, [x22]
	adrp	x8, #2465792
	ldr	x1, [x8, #3376]  // sel seekToTime:toleranceBefore:toleranceAfter:
	ldur	q0, [x29, #-80]
	str	q0, [sp, #112]
	ldur	x8, [x29, #-64]
	str	x8, [sp, #128]
	adrp	x8, #2093056
	ldr	x8, [x8, #1104]
	ldr	q0, [x8]
	str	q0, [sp, #80]
	ldr	x8, [x8, #16]
	str	x8, [sp, #96]
	str	q0, [sp, #48]
	str	x8, [sp, #64]
	add	x2, sp, #112
	add	x3, sp, #80
	add	x4, sp, #48
	bl	imp_objc_msgSend
	ldur	q0, [x29, #-80]
	str	q0, [sp, #112]
	ldur	x8, [x29, #-64]
	str	x8, [sp, #128]
	ldur	q0, [x29, #-56]
	str	q0, [sp, #80]
	ldur	x8, [x29, #-40]
	str	x8, [sp, #96]
	add	x8, sp, #24
	add	x0, sp, #112
	add	x1, sp, #80
	bl	imp_CMTimeAdd
	ldr	x0, [x22]
	adrp	x8, #2461696
	ldr	x1, [x8, #1024]  // sel currentItem
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldur	q0, [sp, #24]
	str	q0, [sp]
	ldr	x8, [sp, #40]
	str	x8, [sp, #16]
	adrp	x8, #2465792
	ldr	x1, [x8, #3384]  // sel setForwardPlaybackEndTime:
	mov	x2, sp
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x22]
	adrp	x8, #2453504
	ldr	x1, [x8, #3400]  // sel play
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	add	sp, sp, #240
	ret

// @function 1cd780 CLDKonataTrimVC -save v16@0:8
CLDKonataTrimVC_save_1cd780:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	adrp	x8, #2478080
	ldrsw	x8, [x8, #220]
	ldrb	w9, [x0, x8]
	cbnz	w9, L1cd868
	mov	x19, x0
	mov	w9, #1
	strb	w9, [x0, x8]
	adrp	x8, #2478080
	ldrsw	x8, [x8, #216]
	ldr	x0, [x0, x8]
	adrp	x8, #2461696
	ldr	x1, [x8, #3376]  // sel pause
	bl	imp_objc_msgSend
	sub	x0, x29, #24
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #2461696
	ldr	x1, [x8, #1032]  // sel asset
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #168]  // sel range
	add	x8, sp, #40
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2093056
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #601648
	str	d0, [sp, #8]
	adr	x8, #728
	nop
	adrp	x9, #2179072
	add	x9, x9, #2224
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x19, x8, #32
	sub	x1, x29, #24
	mov	x0, x19
	bl	imp_objc_copyWeak
	add	x1, sp, #40
	mov	x2, sp
	mov	x0, x20
	bl	sub_1cd8a0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #24
	bl	imp_objc_destroyWeak
L1cd868:
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_destroyWeak
	b	L1cd88c
	mov	x20, x0
L1cd88c:
	sub	x0, x29, #24
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1cdcd0 CLDKonataTrimVC -setTotal: v24@0:8d16
CLDKonataTrimVC_setTotal__1cdcd0:
	adrp	x8, #2478080
	ldrsw	x8, [x8, #228]
	str	d0, [x0, x8]
	ret

// @function 1cdcfc CLDKonataTrimVC -.cxx_destruct v16@0:8
CLDKonataTrimVC__cxx_destruct_1cdcfc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2478080
	ldrsw	x8, [x8, #232]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2478080
	ldrsw	x8, [x8, #224]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2478080
	ldrsw	x8, [x8, #216]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2478080
	ldrsw	x8, [x8, #212]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2478080
	ldrsw	x8, [x8, #208]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2478080
	ldrsw	x8, [x8, #204]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
