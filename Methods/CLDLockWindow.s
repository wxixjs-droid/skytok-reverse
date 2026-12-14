// @function 15cc58 CLDLockWindow -keyFor:letters: @32@0:8@16@24
CLDLockWindow_keyFor_letters__15cc58:
	sub	sp, sp, #224
	stp	d9, d8, [sp, #112]
	stp	x28, x27, [sp, #128]
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x21, x3
	stp	x3, x0, [sp, #32]
	adrp	x8, #2555904
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #104]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #2932736
	ldr	x19, [x8, #2848]
	adrp	x8, #2912256
	ldr	x20, [x8, #48]  // sel buttonWithType:
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #8]
	mov	x0, x19
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x25, #2932736
	ldr	x0, [x25, #2696]
	adrp	x8, #2912256
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	str	x1, [sp, #24]
	adrp	x8, #1064960
	ldr	d1, [x8, #2976]
	fmov	d8, #1.00000000
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2908160
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	adrp	x8, #1064960
	ldr	d0, [x8, #3776]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2908160
	ldr	x1, [x8, #3400]  // sel widthAnchor
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2908160
	ldr	x20, [x8, #3376]  // sel constraintEqualToConstant:
	adrp	x8, #1064960
	ldr	d9, [x8, #2288]
	mov	x1, x20
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2912256
	ldr	x23, [x8, #1184]  // sel setActive:
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2908160
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x20
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x22, #2932736
	ldr	x0, [x22, #2656]
	adrp	x8, #2908160
	ldr	x19, [x8, #3184]  // sel new
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #2908160
	ldr	x27, [x8, #3192]  // sel setText:
	mov	x1, x27
	str	x24, [sp, #48]
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x8, #2932736
	ldr	x0, [x8, #3112]
	adrp	x8, #2555904
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #2912256
	ldr	x28, [x8, #1632]  // sel systemFontOfSize:weight:
	mov	x8, #4629981891913580544
	fmov	d0, x8
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2908160
	ldr	x20, [x8, #3056]  // sel setFont:
	mov	x0, x26
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x25, #2696]
	adrp	x8, #2912256
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2908160
	ldr	x24, [x8, #3072]  // sel setTextColor:
	str	x26, [sp, #56]
	mov	x0, x26
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x22, #2656]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x1, x27
	ldr	x23, [sp, #8]
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #2932736
	ldr	x0, [x8, #3112]
	adrp	x8, #2555904
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	fmov	d0, #10.00000000
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x25, #2696]
	fmov	d1, #0.75000000
	ldr	x1, [sp, #24]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2932736
	ldr	x0, [x8, #3040]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #2944]  // sel length
	ldr	x0, [sp, #32]
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x9, #2932736
	str	x22, [sp, #16]
	cbz	x20, L15cfe4
	ldr	x8, [sp, #56]
	stp	x8, x22, [sp, #88]
	ldr	x0, [x9, #2592]
	adrp	x8, #2908160
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #88
	mov	x23, x1
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L15d00c
L15cfe4:
	ldr	x8, [sp, #56]
	str	x8, [sp, #80]
	ldr	x0, [x9, #2592]
	adrp	x8, #2908160
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	x23, x1
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
L15d00c:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #1136]  // sel initWithArrangedSubviews:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2908160
	ldr	x1, [x8, #1144]  // sel setAxis:
	mov	x0, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2908160
	ldr	x1, [x8, #1160]  // sel setAlignment:
	mov	x0, x24
	mov	w2, #3
	bl	imp_objc_msgSend
	adrp	x8, #2908160
	ldr	x1, [x8, #1152]  // sel setSpacing:
	fmov	d0, #-2.00000000
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #2908160
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2904064
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x0, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2904064
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x8, #2928640
	ldr	x27, [x8, #2712]
	adrp	x8, #2904064
	ldr	x19, [x8, #3384]  // sel centerXAnchor
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2904064
	ldr	x20, [x8, #3392]  // sel constraintEqualToAnchor:
	mov	x0, x26
	mov	x1, x20
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #64]
	adrp	x8, #2904064
	ldr	x22, [x8, #3408]  // sel centerYAnchor
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #72]
	adrp	x8, #2928640
	ldr	x0, [x8, #2592]
	add	x2, sp, #64
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	mov	x0, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2904064
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x0, x21
	ldr	x20, [sp, #48]
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #2920448
	ldr	x3, [x8, #2848]  // sel keyDown:
	adrp	x8, #2908160
	ldr	x19, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x21
	mov	x1, x19
	ldr	x22, [sp, #40]
	mov	x2, x22
	mov	w4, #1
	bl	imp_objc_msgSend
	adrp	x8, #2920448
	ldr	x3, [x8, #2856]  // sel keyUp:
	mov	x0, x21
	mov	x1, x19
	mov	x2, x22
	mov	w4, #448
	bl	imp_objc_msgSend
	adrp	x8, #2920448
	ldr	x3, [x8, #2864]  // sel keyTapped:
	mov	x0, x21
	mov	x1, x19
	mov	x2, x22
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #104]
	adrp	x9, #2551808
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L15d2b4
	mov	x0, x21
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	x28, x27, [sp, #128]
	ldp	d9, d8, [sp, #112]
	add	sp, sp, #224
	b	imp_objc_autoreleaseReturnValue
L15d2b4:
	bl	imp___stack_chk_fail

// @function 15d2b8 CLDLockWindow -keyDown: v24@0:8@16
CLDLockWindow_keyDown__15d2b8:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2928640
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2908160
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2928640
	ldr	x20, [x8, #2744]
	adrp	x8, #2551808
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1060864
	ldr	d0, [x8, #1600]
	adr	x8, #108
	nop
	adrp	x9, #2551808
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #2908160
	ldr	x21, [x8, #1216]  // sel animateWithDuration:animations:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1060864
	ldr	d0, [x8, #2968]
	add	x2, sp, #8
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 15d3f4 CLDLockWindow -keyUp: v24@0:8@16
CLDLockWindow_keyUp__15d3f4:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x0, x2
	bl	imp_objc_retain
	adrp	x8, #2928640
	ldr	x19, [x8, #2744]
	adrp	x8, #2551808
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1060864
	ldr	d0, [x8, #1600]
	adr	x8, #116
	nop
	adrp	x9, #2551808
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	adrp	x8, #2908160
	ldr	x20, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #1060864
	ldr	d0, [x8, #1576]
	fmov	d1, xzr
	add	x3, sp, #8
	mov	x0, x19
	mov	x1, x20
	mov	w2, #2
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 15d500 CLDLockWindow -build v16@0:8
CLDLockWindow_build_15d500:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #1520
	mov	x28, x0
	adrp	x8, #2551808
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	adrp	x8, #2928640
	ldr	x0, [x8, #2640]
	adrp	x8, #2904064
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #744]
	adrp	x8, #2928640
	ldr	x0, [x8, #3104]
	adrp	x8, #2904064
	ldr	x26, [x8, #3184]  // sel new
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #2912256
	ldr	x1, [x8, #400]  // sel setRootViewController:
	mov	x0, x28
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #2928640
	ldr	x0, [x8, #2696]
	mov	x23, x8
	adrp	x8, #2908160
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	str	x1, [sp, #880]
	adrp	x8, #1060864
	ldr	d0, [x8, #4064]
	fmov	d10, #1.00000000
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2904064
	ldr	x24, [x8, #3176]  // sel view
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	str	x1, [sp, #920]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2928640
	ldr	x0, [x8, #2832]
	adrp	x8, #2904064
	ldr	x19, [x8, #2984]  // sel layer
	mov	x1, x19
	str	x19, [sp, #904]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2551808
	ldr	x8, [x8, #920]
	ldr	x2, [x8]
	adrp	x8, #2920448
	ldr	x1, [x8, #1240]  // sel setType:
	bl	imp_objc_msgSend
	adrp	x8, #2904064
	ldr	x1, [x8, #4072]  // sel setStartPoint:
	fmov	d0, #0.50000000
	fmov	d1, xzr
	mov	x0, x27
	bl	imp_objc_msgSend
	adrp	x8, #2904064
	ldr	x1, [x8, #4080]  // sel setEndPoint:
	adrp	x8, #1064960
	ldr	d0, [x8, #360]
	fmov	d1, #0.75000000
	mov	x0, x27
	bl	imp_objc_msgSend
	adrp	x8, #2904064
	ldr	x1, [x8, #3096]  // sel accentBright
	str	x1, [sp, #688]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #1064960
	ldr	d0, [x8, #584]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #2904064
	ldr	x22, [x8, #3136]  // sel CGColor
	mov	x1, x22
	bl	imp_objc_msgSend
	stur	x0, [x29, #-144]
	ldr	x0, [x23, #2696]
	adrp	x8, #2904064
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	stur	x0, [x29, #-136]
	adrp	x8, #2928640
	ldr	x0, [x8, #2592]
	adrp	x8, #2904064
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	str	x1, [sp, #728]
	sub	x2, x29, #144
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #4064]  // sel setColors:
	mov	x0, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2928640
	ldr	x0, [x8, #3368]
	adrp	x8, #2908160
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	adrp	x8, #2904064
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	str	x25, [sp, #896]
	mov	x0, x25
	str	x24, [sp, #888]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2908160
	ldr	x1, [x8]  // sel addSublayer:
	str	x27, [sp, #664]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2928640
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x20, x0
	adrp	x8, #2928640
	ldr	x21, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	adrp	x8, #2908160
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d8, #26.00000000
	str	x1, [sp, #784]
	mov	v0.16b, v8.16b
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	adrp	x2, #2678784  // str "lock.fill"
	add	x2, x2, #3072
	mov	x0, x21
	str	x1, [sp, #776]
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #3088]  // sel initWithImage:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x22, #2928640
	ldr	x0, [x22, #2696]
	adrp	x8, #2908160
	ldr	x27, [x8, #104]  // sel whiteColor
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #3104]  // sel setTintColor:
	str	x1, [sp, #800]
	str	x23, [sp, #736]
	mov	x0, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2928640
	ldr	x0, [x8, #2656]
	mov	x19, x26
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #2416]  // sel setTitle:
	mov	x0, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2928640
	ldr	x0, [x8, #3112]
	mov	x25, x8
	adrp	x8, #2551808
	ldr	x8, [x8, #536]
	ldr	d11, [x8]
	adrp	x8, #2908160
	ldr	x23, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #20.00000000
	mov	x1, x23
	str	x23, [sp, #672]
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2908160
	ldr	x24, [x8, #2504]  // sel title
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2904064
	ldr	x26, [x8, #3056]  // sel setFont:
	mov	x1, x26
	str	x26, [sp, #680]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x22, #2696]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2904064
	ldr	x21, [x8, #3072]  // sel setTextColor:
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	str	x24, [sp, #696]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2904064
	ldr	x22, [x8, #3040]  // sel setTextAlignment:
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2928640
	ldr	x0, [x8, #2656]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2920448
	ldr	x1, [x8, #2872]  // sel setHint:
	mov	x0, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, #3112]
	adrp	x8, #2551808
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	fmov	d0, #14.00000000
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2920448
	ldr	x25, [x8, #2880]  // sel hint
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2928640
	ldr	x0, [x8, #2696]
	adrp	x8, #1060864
	ldr	d1, [x8, #1624]
	ldr	x24, [sp, #880]
	mov	x1, x24
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	str	x25, [sp, #704]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2928640
	ldr	x0, [x8, #3040]
	str	x19, [sp, #848]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2912256
	ldr	x1, [x8, #3968]  // sel setDots:
	mov	x0, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2920448
	ldr	x23, [x8, #2888]  // sel dots
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2908160
	ldr	x26, [x8, #1152]  // sel setSpacing:
	fmov	d9, #22.00000000
	mov	x1, x26
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	str	x23, [sp, #712]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #1160]  // sel setAlignment:
	str	x1, [sp, #872]
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2928640
	ldr	x0, [x8, #3088]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2920448
	ldr	x1, [x8, #2896]  // sel setField:
	mov	x0, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x19, #2928640
	ldr	x0, [x19, #2696]
	adrp	x8, #1060864
	ldr	d1, [x8, #2976]
	mov	x1, x24
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2920448
	ldr	x25, [x8, #2904]  // sel field
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #920]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #2696]
	str	x27, [sp, #792]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #744]
	ldr	x1, [sp, #688]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #800]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x19, [sp, #904]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2551808
	ldr	x8, [x8, #840]
	ldr	x20, [x8]
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2928640
	ldr	x0, [x8, #3112]
	ldr	x1, [sp, #672]
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #680]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2912256
	ldr	x1, [x8, #2280]  // sel setReturnKeyType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #3040]  // sel setAutocorrectionType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #3032]  // sel setAutocapitalizationType:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	str	x25, [sp, #720]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #3296]  // sel setDelegate:
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x9, #2646016  // str ""
	add	x9, x9, #2368
	adrp	x8, #2736128  // str "ABC"
	add	x8, x8, #2432
	stp	x9, x8, [x29, #-216]
	adrp	x8, #2736128  // str "DEF"
	add	x8, x8, #2464
	adrp	x9, #2736128  // str "GHI"
	add	x9, x9, #2496
	stp	x8, x9, [x29, #-200]
	adrp	x8, #2736128  // str "JKL"
	add	x8, x8, #2528
	adrp	x9, #2736128  // str "MNO"
	add	x9, x9, #2560
	stp	x8, x9, [x29, #-184]
	adrp	x8, #2736128  // str "PQRS"
	add	x8, x8, #2592
	adrp	x9, #2736128  // str "TUV"
	add	x9, x9, #2624
	stp	x8, x9, [x29, #-168]
	adrp	x8, #2736128  // str "WXYZ"
	add	x8, x8, #2656
	stur	x8, [x29, #-152]
	adrp	x8, #2928640
	ldr	x0, [x8, #2592]
	sub	x2, x29, #216
	ldr	x1, [sp, #728]
	mov	w3, #9
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #856]
	adrp	x8, #2928640
	ldr	x0, [x8, #3040]
	ldr	x1, [sp, #848]
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2920448
	ldr	x1, [x8, #2912]  // sel setPad:
	mov	x0, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2920448
	ldr	x20, [x8, #2920]  // sel pad
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #1144]  // sel setAxis:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	d0, #16.00000000
	str	x26, [sp, #760]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	str	x20, [sp, #768]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #872]
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	str	xzr, [sp, #880]
	str	xzr, [sp, #920]
	adrp	x8, #2908160
	ldr	x8, [x8, #2112]  // sel addArrangedSubview:
	str	x8, [sp, #752]
	adrp	x8, #1056768
	ldr	d10, [x8, #2288]
	str	x28, [sp, #912]
L15e0b4:
	adrp	x8, #2924544
	ldr	x0, [x8, #3040]
	ldr	x1, [sp, #848]
	bl	imp_objc_msgSend
	mov	x26, x0
	ldr	x1, [sp, #760]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x28, #0
	adrp	x8, #2904064
	ldr	x8, [x8, #48]  // sel buttonWithType:
	str	x8, [sp, #832]
	adrp	x8, #2904064
	ldr	x8, [x8, #1688]  // sel setImage:forState:
	str	x8, [sp, #824]
	adrp	x8, #2899968
	ldr	x8, [x8, #3624]  // sel setAccessibilityLabel:
	str	x8, [sp, #816]
	adrp	x8, #2916352
	ldr	x8, [x8, #2936]  // sel deleteTapped
	str	x8, [sp, #808]
	adrp	x8, #2904064
	ldr	x8, [x8, #80]  // sel addTarget:action:forControlEvents:
	str	x8, [sp, #840]
	adrp	x8, #2916352
	ldr	x8, [x8, #2928]  // sel keyFor:letters:
	str	x8, [sp, #904]
	adrp	x8, #2904064
	ldr	x8, [x8, #352]  // sel stringWithFormat:
	str	x8, [sp, #872]
	adrp	x8, #2899968
	ldr	x8, [x8, #3632]  // sel objectAtIndexedSubscript:
	str	x8, [sp, #864]
	adrp	x8, #2899968
	ldr	x19, [x8, #3400]  // sel widthAnchor
	nop
	ldr	x24, [x8, #3376]
	adrp	x8, #2904064
	ldr	x22, [x8, #1184]  // sel setActive:
	adrp	x8, #2899968
	ldr	x27, [x8, #3368]  // sel heightAnchor
	adrp	x8, #2908160
	ldr	x20, [x8, #2112]  // sel addArrangedSubview:
L15e160:
	ldr	x8, [sp, #920]
	cmp	x8, #2
	b.hi	L15e1f0
	adrp	x8, #2924544
	ldr	x0, [x8, #2632]
	ldr	x8, [sp, #880]
	add	x23, x8, x28
	add	x8, x23, #1
	str	x8, [sp]
	ldr	x1, [sp, #872]
	adrp	x2, #2732032  // str "%d"
	add	x2, x2, #2688
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [sp, #856]
	ldr	x1, [sp, #864]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #912]
	ldr	x1, [sp, #904]
	mov	x2, x25
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	b	L15e350
L15e1f0:
	cmp	w28, #2
	b.eq	L15e228
	cmp	w28, #1
	b.ne	L15e33c
	ldr	x0, [sp, #912]
	ldr	x1, [sp, #904]
	adrp	x2, #2732032  // str "0"
	add	x2, x2, #1024
	adrp	x3, #2641920  // str ""
	add	x3, x3, #2368
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L15e34c
L15e228:
	adrp	x8, #2924544
	ldr	x0, [x8, #2848]
	ldr	x1, [sp, #832]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2924544
	ldr	x21, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	ldr	x1, [sp, #784]
	mov	v0.16b, v9.16b
	mov	w2, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	ldr	x1, [sp, #776]
	adrp	x2, #2732032  // str "delete.left"
	add	x2, x2, #2720
	mov	x3, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	ldr	x1, [sp, #824]
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2924544
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #792]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	ldr	x1, [sp, #800]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x0, #2732032  // str "\u0421\u0442\u0435\u0440\u0435\u0442\u044c"
	add	x0, x0, #2752
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	ldr	x1, [sp, #816]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	ldr	x1, [sp, #840]
	ldr	x2, [sp, #912]
	ldr	x3, [sp, #808]
	mov	w4, #64
	bl	imp_objc_msgSend
	b	L15e350
L15e33c:
	adrp	x8, #2924544
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #848]
	bl	imp_objc_msgSend
L15e34c:
	mov	x23, x0
L15e350:
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x24
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x24
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x28, #3
	b.ne	L15e160
	ldr	x28, [sp, #912]
	mov	x0, x28
	ldr	x1, [sp, #768]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #752]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x9, [sp, #920]
	add	x9, x9, #1
	ldr	x8, [sp, #880]
	add	x8, x8, #3
	str	x8, [sp, #880]
	str	x9, [sp, #920]
	cmp	x9, #4
	b.ne	L15e0b4
	adrp	x8, #2924544
	ldr	x0, [x8, #2848]
	ldr	x1, [sp, #832]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2916352
	ldr	x1, [x8, #2944]  // sel setForgot:
	mov	x0, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2916352
	ldr	x27, [x8, #2952]  // sel forgot
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #2732032  // str "\u0417\u0430\u0431\u044b\u043b\u0438 \u043f\u0430\u0440\u043e\u043b\u044c?"
	add	x0, x0, #2784
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2904064
	ldr	x19, [x8, #56]  // sel setTitle:forState:
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2924544
	ldr	x0, [x8, #2696]
	ldr	x21, [sp, #792]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	str	x1, [sp, #920]
	mov	x0, x20
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x26, #2924544
	ldr	x0, [x26, #3112]
	adrp	x8, #2547712
	ldr	x8, [x8, #520]
	ldr	d8, [x8]
	fmov	d9, #16.00000000
	ldr	x26, [sp, #672]
	mov	x1, x26
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x28
	str	x27, [sp, #904]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2904064
	ldr	x22, [x8, #64]  // sel titleLabel
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x25, [sp, #680]
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2916352
	ldr	x3, [x8, #2960]  // sel forgotTapped
	ldr	x1, [sp, #840]
	mov	x2, x28
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2924544
	ldr	x0, [x8, #2848]
	ldr	x27, [sp, #832]
	mov	x1, x27
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2916352
	ldr	x1, [x8, #2968]  // sel setCancel:
	mov	x0, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2916352
	ldr	x1, [x8, #2976]  // sel cancel
	mov	x0, x28
	mov	x24, x1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #2654208  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2924544
	ldr	x0, [x8, #2696]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	ldr	x21, [sp, #920]
	mov	x1, x21
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2924544
	ldr	x0, [x8, #3112]
	mov	x1, x26
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x28
	mov	x1, x24
	str	x24, [sp, #880]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2916352
	ldr	x3, [x8, #2984]  // sel cancelTapped
	ldr	x23, [sp, #840]
	mov	x1, x23
	mov	x2, x28
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2924544
	ldr	x0, [x8, #2848]
	mov	x1, x27
	mov	x24, x27
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2916352
	ldr	x1, [x8, #2992]  // sel setSwitchKind:
	mov	x0, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2916352
	ldr	x27, [x8, #3000]  // sel switchKind
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #744]
	ldr	x1, [sp, #688]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2924544
	ldr	x0, [x8, #3112]
	fmov	d0, #15.00000000
	mov	x1, x26
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2916352
	ldr	x3, [x8, #3008]  // sel switchKindTapped
	mov	x1, x23
	mov	x2, x28
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2924544
	ldr	x0, [x8, #2848]
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2916352
	ldr	x1, [x8, #3016]  // sel setBio:
	mov	x0, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2928640
	ldr	x0, [x8, #240]
	ldr	x26, [sp, #848]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2916352
	ldr	x19, [x8, #2832]  // sel canEvaluatePolicy:error:
	mov	x1, x19
	mov	w2, #1
	mov	x3, #0
	bl	imp_objc_msgSend
	adrp	x8, #2916352
	ldr	x25, [x8, #3024]  // sel bio
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2924544
	ldr	x22, [x8, #2664]
	adrp	x8, #2916352
	ldr	x20, [x8, #2840]  // sel biometryType
	str	x23, [sp, #832]
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2674688  // str "faceid"
	add	x8, x8, #3232
	adrp	x9, #2674688  // str "touchid"
	add	x9, x9, #3200
	cmp	x0, #1
	csel	x23, x9, x8, eq
	adrp	x8, #2924544
	ldr	x0, [x8, #2840]
	fmov	d0, #30.00000000
	ldr	x1, [sp, #784]
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	ldr	x1, [sp, #776]
	mov	x2, x23
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #1688]  // sel setImage:forState:
	mov	x0, x21
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2924544
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #792]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #800]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2928640
	ldr	x0, [x8, #240]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x1, x19
	mov	w2, #1
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2732032  // str "Face ID"
	add	x8, x8, #2400
	adrp	x9, #2674688  // str "Touch ID"
	add	x9, x9, #3168
	cmp	x0, #1
	csel	x0, x9, x8, eq
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2899968
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x25
	mov	x20, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2916352
	ldr	x3, [x8, #3032]  // sel bioTapped
	ldr	x1, [sp, #840]
	mov	x2, x28
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #960]
	stp	q0, q0, [sp, #928]
	ldr	x8, [sp, #736]
	str	x8, [sp, #1208]
	mov	x0, x28
	ldr	x1, [sp, #696]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #1216]
	mov	x0, x28
	ldr	x1, [sp, #704]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #1224]
	mov	x0, x28
	ldr	x1, [sp, #712]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #1232]
	mov	x0, x28
	ldr	x1, [sp, #720]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #1240]
	mov	x0, x28
	ldr	x1, [sp, #768]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #1248]
	mov	x0, x28
	ldr	x1, [sp, #904]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #1256]
	mov	x0, x28
	ldr	x1, [sp, #880]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #1264]
	mov	x0, x28
	str	x27, [sp, #920]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #1272]
	mov	x0, x28
	mov	x1, x20
	str	x20, [sp, #824]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #1280]
	adrp	x8, #2924544
	ldr	x0, [x8, #2592]
	add	x2, sp, #1208
	ldr	x1, [sp, #728]
	mov	w3, #10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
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
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2899968
	ldr	x19, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #928
	add	x3, sp, #1288
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L15edd0
	mov	x21, x0
	ldr	x8, [sp, #944]
	ldr	x26, [x8]
	adrp	x28, #2899968
L15ed38:
	mov	x27, #0
	adrp	x8, #2899968
	ldr	x22, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	ldr	x23, [x28, #3032]
L15ed48:
	ldr	x8, [sp, #944]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L15ed60
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L15ed60:
	ldr	x8, [sp, #936]
	ldr	x24, [x8, x27, lsl #3]
	mov	x0, x24
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #896]
	ldr	x1, [sp, #888]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	add	x27, x27, #1
	cmp	x27, x21
	b.lo	L15ed48
	add	x2, sp, #928
	add	x3, sp, #1288
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L15ed38
L15edd0:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #896]
	ldr	x1, [sp, #888]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2899968
	ldr	x1, [x8, #3320]  // sel safeAreaLayoutGuide
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2924544
	ldr	x8, [x8, #2712]
	str	x8, [sp, #568]
	adrp	x8, #2899968
	ldr	x21, [x8, #3384]  // sel centerXAnchor
	ldr	x19, [sp, #736]
	mov	x0, x19
	mov	x1, x21
	str	x21, [sp, #864]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #816]
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #808]
	adrp	x8, #2899968
	ldr	x1, [x8, #3392]  // sel constraintEqualToAnchor:
	str	x1, [sp, #888]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #800]
	str	x0, [sp, #1000]
	adrp	x8, #2899968
	ldr	x26, [x8, #3328]  // sel topAnchor
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #792]
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #784]
	adrp	x8, #2899968
	ldr	x25, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	mov	x8, #4630826316843712512
	fmov	d9, x8
	mov	x0, x21
	mov	x1, x25
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #776]
	str	x0, [sp, #1008]
	ldr	x20, [sp, #912]
	mov	x0, x20
	ldr	x23, [sp, #696]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #760]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #752]
	adrp	x8, #2899968
	ldr	x27, [x8, #3352]  // sel bottomAnchor
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #688]
	fmov	d8, #14.00000000
	mov	x0, x22
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #680]
	str	x0, [sp, #1016]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #672]
	adrp	x8, #2899968
	ldr	x22, [x8, #3344]  // sel leadingAnchor
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #656]
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #648]
	fmov	d0, #24.00000000
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #640]
	str	x0, [sp, #1024]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #632]
	adrp	x8, #2895872
	ldr	x28, [x8, #3360]  // sel trailingAnchor
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #624]
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #616]
	fmov	d0, #-24.00000000
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #608]
	str	x0, [sp, #1032]
	mov	x0, x20
	ldr	x21, [sp, #704]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #600]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #592]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #696]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #584]
	fmov	d0, #6.00000000
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #576]
	str	x0, [sp, #1040]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #560]
	str	x22, [sp, #144]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #552]
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #544]
	mov	x8, #4629700416936869888
	fmov	d0, x8
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #536]
	str	x0, [sp, #1048]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #528]
	str	x28, [sp, #840]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #520]
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #512]
	mov	x8, #-4593671619917905920
	fmov	d0, x8
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #504]
	str	x0, [sp, #1056]
	mov	x0, x20
	ldr	x19, [sp, #712]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #496]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #480]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #488]
	mov	x1, x27
	str	x27, [sp, #872]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #472]
	fmov	d0, #26.00000000
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #464]
	str	x0, [sp, #1064]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #456]
	ldr	x22, [sp, #864]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #448]
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #440]
	mov	x0, x23
	ldr	x1, [sp, #888]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #432]
	str	x0, [sp, #1072]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #424]
	adrp	x8, #2895872
	ldr	x22, [x8, #3368]  // sel heightAnchor
	mov	x1, x22
	str	x22, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #416]
	adrp	x8, #2895872
	ldr	x1, [x8, #3376]  // sel constraintEqualToConstant:
	str	x1, [sp, #848]
	fmov	d0, #16.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #408]
	str	x0, [sp, #1080]
	mov	x0, x20
	ldr	x23, [sp, #720]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #400]
	mov	x1, x26
	str	x26, [sp, #368]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #392]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #704]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #384]
	fmov	d0, #22.00000000
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #376]
	str	x0, [sp, #1088]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]
	ldr	x27, [sp, #144]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #352]
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #344]
	mov	x0, x21
	mov	x1, x25
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]
	str	x0, [sp, #1096]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]
	ldr	x28, [sp, #840]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #320]
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #312]
	mov	x8, #-4592545720011063296
	fmov	d0, x8
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]
	str	x0, [sp, #1104]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]
	mov	x8, #4632796641680687104
	fmov	d0, x8
	ldr	x1, [sp, #848]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]
	str	x0, [sp, #1112]
	mov	x0, x20
	ldr	x23, [sp, #768]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]
	ldr	x28, [sp, #864]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #264]
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #256]
	mov	x0, x21
	ldr	x21, [sp, #888]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]
	str	x0, [sp, #1120]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #224]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #712]
	ldr	x23, [sp, #872]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #216]
	mov	x8, #4631389266797133824
	fmov	d0, x8
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]
	str	x0, [sp, #1128]
	mov	x0, x20
	ldr	x1, [sp, #920]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #192]
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #184]
	mov	x0, x19
	mov	x1, x21
	mov	x26, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]
	str	x0, [sp, #1136]
	mov	x0, x20
	ldr	x21, [sp, #904]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #152]
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #144]
	mov	x8, #4630263366890291200
	fmov	d0, x8
	mov	x0, x19
	mov	x1, x25
	mov	x19, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	str	x0, [sp, #1144]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #120]
	mov	x0, x24
	mov	x1, x23
	mov	x25, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #112]
	fmov	d9, #-14.00000000
	mov	x0, x22
	mov	x1, x19
	mov	x22, x19
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	str	x0, [sp, #1152]
	mov	x0, x20
	ldr	x19, [sp, #880]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	ldr	x27, [sp, #840]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #88]
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #840]
	mov	x8, #-4593108669964484608
	fmov	d0, x8
	mov	x0, x23
	mov	x1, x22
	str	x22, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	str	x0, [sp, #1160]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	mov	x19, x25
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #64]
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #56]
	mov	x0, x23
	mov	x1, x22
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	str	x0, [sp, #1168]
	mov	x0, x20
	ldr	x23, [sp, #824]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #32]
	str	x24, [sp, #880]
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #864]
	mov	x0, x19
	mov	x24, x26
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	str	x0, [sp, #1176]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	adrp	x8, #2895872
	ldr	x19, [x8, #3408]  // sel centerYAnchor
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #8]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #904]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #1184]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2895872
	ldr	x1, [x8, #3400]  // sel widthAnchor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x8, #4632515166703976448
	fmov	d9, x8
	ldr	x24, [sp, #848]
	mov	x1, x24
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #1192]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x24
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #1200]
	adrp	x8, #2920448
	ldr	x0, [x8, #2592]
	add	x2, sp, #1000
	ldr	x1, [sp, #728]
	mov	w3, #26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2895872
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #568]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	mov	x27, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #904]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #864]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #840]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x0, [sp, #712]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x0, [sp, #256]
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	ldr	x0, [sp, #296]
	bl	imp_objc_release
	ldr	x0, [sp, #304]
	bl	imp_objc_release
	ldr	x0, [sp, #312]
	bl	imp_objc_release
	ldr	x0, [sp, #320]
	bl	imp_objc_release
	ldr	x0, [sp, #328]
	bl	imp_objc_release
	ldr	x0, [sp, #336]
	bl	imp_objc_release
	ldr	x0, [sp, #344]
	bl	imp_objc_release
	ldr	x0, [sp, #352]
	bl	imp_objc_release
	ldr	x0, [sp, #360]
	bl	imp_objc_release
	ldr	x0, [sp, #376]
	bl	imp_objc_release
	ldr	x0, [sp, #384]
	bl	imp_objc_release
	ldr	x0, [sp, #704]
	bl	imp_objc_release
	ldr	x0, [sp, #392]
	bl	imp_objc_release
	ldr	x0, [sp, #400]
	bl	imp_objc_release
	ldr	x0, [sp, #408]
	bl	imp_objc_release
	ldr	x0, [sp, #416]
	bl	imp_objc_release
	ldr	x0, [sp, #424]
	bl	imp_objc_release
	ldr	x0, [sp, #432]
	bl	imp_objc_release
	ldr	x0, [sp, #440]
	bl	imp_objc_release
	ldr	x0, [sp, #448]
	bl	imp_objc_release
	ldr	x0, [sp, #456]
	bl	imp_objc_release
	ldr	x0, [sp, #464]
	bl	imp_objc_release
	ldr	x0, [sp, #472]
	bl	imp_objc_release
	ldr	x0, [sp, #488]
	bl	imp_objc_release
	ldr	x0, [sp, #480]
	bl	imp_objc_release
	ldr	x0, [sp, #496]
	bl	imp_objc_release
	ldr	x0, [sp, #504]
	bl	imp_objc_release
	ldr	x0, [sp, #512]
	bl	imp_objc_release
	ldr	x0, [sp, #520]
	bl	imp_objc_release
	ldr	x0, [sp, #528]
	bl	imp_objc_release
	ldr	x0, [sp, #536]
	bl	imp_objc_release
	ldr	x0, [sp, #544]
	bl	imp_objc_release
	ldr	x0, [sp, #552]
	bl	imp_objc_release
	ldr	x0, [sp, #560]
	bl	imp_objc_release
	ldr	x0, [sp, #576]
	bl	imp_objc_release
	ldr	x0, [sp, #584]
	bl	imp_objc_release
	ldr	x0, [sp, #696]
	bl	imp_objc_release
	ldr	x0, [sp, #592]
	bl	imp_objc_release
	ldr	x0, [sp, #600]
	bl	imp_objc_release
	ldr	x0, [sp, #608]
	bl	imp_objc_release
	ldr	x0, [sp, #616]
	bl	imp_objc_release
	ldr	x0, [sp, #624]
	bl	imp_objc_release
	ldr	x0, [sp, #632]
	bl	imp_objc_release
	ldr	x0, [sp, #640]
	bl	imp_objc_release
	ldr	x0, [sp, #648]
	bl	imp_objc_release
	ldr	x0, [sp, #656]
	bl	imp_objc_release
	ldr	x0, [sp, #672]
	bl	imp_objc_release
	ldr	x0, [sp, #680]
	bl	imp_objc_release
	ldr	x0, [sp, #688]
	bl	imp_objc_release
	ldr	x0, [sp, #752]
	bl	imp_objc_release
	ldr	x0, [sp, #760]
	bl	imp_objc_release
	ldr	x0, [sp, #776]
	bl	imp_objc_release
	ldr	x0, [sp, #784]
	bl	imp_objc_release
	ldr	x0, [sp, #792]
	bl	imp_objc_release
	ldr	x0, [sp, #800]
	bl	imp_objc_release
	ldr	x0, [sp, #808]
	bl	imp_objc_release
	ldr	x0, [sp, #816]
	bl	imp_objc_release
	mov	x0, x20
	ldr	x25, [sp, #920]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x24, [sp, #368]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	ldr	x1, [sp, #768]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x26, [sp, #872]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	fmov	d0, #18.00000000
	mov	x0, x20
	ldr	x28, [sp, #240]
	mov	x1, x28
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2912256
	ldr	x1, [x8, #3040]  // sel setKindUnderPad:
	mov	x0, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	ldr	x1, [sp, #720]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x28
	mov	x2, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2912256
	ldr	x1, [x8, #3048]  // sel setKindUnderField:
	mov	x0, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2895872
	ldr	x19, [x8, #2864]  // sel mode
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L15fedc
	adrp	x8, #2912256
	ldr	x1, [x8, #3056]  // sel setDigits:
	mov	x0, x27
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	w2, #6
	b	L15ffa4
L15fedc:
	adrp	x24, #2920448
	ldr	x0, [x24, #2904]
	adrp	x8, #2899968
	ldr	x20, [x8, #496]  // sel standardUserDefaults
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2899968
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2727936  // str "cld.lock.kind"
	add	x2, x2, #2336
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2895872
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2727936  // str "digits"
	add	x2, x2, #2304
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2912256
	ldr	x1, [x8, #3056]  // sel setDigits:
	mov	x0, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	ldr	x0, [x24, #2904]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2895872
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2727936  // str "cld.lock.len"
	add	x2, x2, #2368
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	sub	x8, x21, #4
	cmp	x8, #5
	mov	w8, #6
	csel	x2, x21, x8, lo
L15ffa4:
	adrp	x8, #2912256
	ldr	x1, [x8, #3064]  // sel setLength:
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2912256
	ldr	x1, [x8, #3072]  // sel showMode:
	mov	x0, x27
	bl	imp_objc_msgSend
	ldr	x0, [sp, #880]
	bl	imp_objc_release
	ldr	x0, [sp, #832]
	bl	imp_objc_release
	ldr	x0, [sp, #856]
	bl	imp_objc_release
	ldr	x0, [sp, #736]
	bl	imp_objc_release
	ldr	x0, [sp, #664]
	bl	imp_objc_release
	ldr	x0, [sp, #896]
	bl	imp_objc_release
	ldr	x0, [sp, #744]
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2539520
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L16004c
	add	sp, sp, #1520
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L16004c:
	bl	imp___stack_chk_fail

// @function 160050 CLDLockWindow -layoutDots v16@0:8
CLDLockWindow_layoutDots_160050:
	sub	sp, sp, #416
	stp	d11, d10, [sp, #288]
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x19, x0
	adrp	x8, #2539520
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	adrp	x8, #2908160
	ldr	x20, [x8, #2888]  // sel dots
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2899968
	ldr	x1, [x8, #2024]  // sel arrangedSubviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2891776
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #144
	mov	x0, x21
	str	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L16019c
	mov	x23, x0
	ldr	x8, [sp, #96]
	ldr	x28, [x8]
L160104:
	mov	x22, #0
	adrp	x8, #2904064
	ldr	x24, [x8, #512]  // sel removeArrangedSubview:
	adrp	x8, #2895872
	ldr	x25, [x8, #1248]  // sel removeFromSuperview
L160118:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L160130
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L160130:
	ldr	x8, [sp, #88]
	ldr	x26, [x8, x22, lsl #3]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	add	x22, x22, #1
	cmp	x22, x23
	b.lo	L160118
	add	x2, sp, #80
	add	x3, sp, #144
	mov	x0, x21
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L160104
L16019c:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x24, #2891776
	ldr	x1, [x24, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L1603ec
	mov	x26, #0
	adrp	x8, #2891776
	ldr	x9, [x8, #3184]  // sel new
	nop
	ldr	x22, [x8, #2984]
	nop
	ldr	x8, [x8, #2992]
	stp	x8, x9, [sp, #64]
	adrp	x8, #2891776
	ldr	x9, [x8, #3128]  // sel setBorderWidth:
	adrp	x8, #2895872
	ldr	x8, [x8, #104]  // sel whiteColor
	stp	x8, x9, [sp, #48]
	adrp	x8, #2891776
	ldr	x9, [x8, #3136]  // sel CGColor
	nop
	ldr	x8, [x8, #3144]
	stp	x8, x9, [sp, #32]
	adrp	x8, #2891776
	ldr	x9, [x8, #3400]  // sel widthAnchor
	nop
	ldr	x21, [x8, #3376]
	adrp	x8, #2895872
	ldr	x23, [x8, #1184]  // sel setActive:
	adrp	x8, #2891776
	ldr	x8, [x8, #3368]  // sel heightAnchor
	stp	x8, x9, [sp, #16]
	adrp	x8, #2899968
	fmov	d8, #7.00000000
	ldr	x9, [x8, #2112]
	fmov	d9, #1.50000000
	fmov	d10, #14.00000000
	ldr	x8, [x24, #2944]
	stp	x8, x9, [sp]
L160240:
	adrp	x8, #2916352
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #64]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #56]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2916352
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x28, x0
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #32]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x21
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x21
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #8]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	add	x26, x26, #1
	mov	x0, x19
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	cmp	x26, x0
	b.lo	L160240
L1603ec:
	ldur	x8, [x29, #-128]
	adrp	x9, #2539520
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L16042c
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	ldp	d11, d10, [sp, #288]
	add	sp, sp, #416
	ret
L16042c:
	bl	imp___stack_chk_fail

// @function 160430 CLDLockWindow -fillDots v16@0:8
CLDLockWindow_fillDots_160430:
	sub	sp, sp, #352
	stp	d11, d10, [sp, #224]
	stp	d9, d8, [sp, #240]
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x19, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #3080]  // sel typed
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2891776
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	str	x0, [sp, #56]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2908160
	ldr	x21, [x8, #2888]  // sel dots
	adrp	x8, #2899968
	ldr	x22, [x8, #2024]  // sel arrangedSubviews
	adrp	x8, #2891776
	ldr	x23, [x8, #3520]  // sel count
	nop
	ldr	x9, [x8, #3632]
	adrp	x8, #2895872
	ldr	x25, [x8, #1536]  // sel backgroundColor
	adrp	x8, #2891776
	ldr	x8, [x8, #3280]  // sel clearColor
	str	x8, [sp, #64]
	adrp	x8, #2895872
	ldr	x10, [x8, #904]  // sel isEqual:
	adrp	x8, #2891776
	ldr	x8, [x8, #2976]  // sel setBackgroundColor:
	stp	x8, x9, [sp, #32]
	adrp	x8, #2895872
	ldr	x8, [x8, #104]  // sel whiteColor
	stp	x8, x10, [sp, #16]
	adrp	x8, #2891776
	ldr	x9, [x8, #3712]  // sel setTransform:
	nop
	ldr	x8, [x8, #3728]
	stp	x8, x9, [sp]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x23, [sp, #48]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x27, L1607a4
	mov	x27, #0
	adrp	x23, #2916352
	adrp	x8, #1052672
	ldr	d8, [x8, #640]
	adrp	x8, #1048576
	ldr	d11, [x8, #1600]
	fmov	d9, #0.25000000
	fmov	d10, #0.50000000
L160564:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #40]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L160630
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [x23, #2696]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	ldr	x1, [sp, #24]
	mov	x2, x23
	bl	imp_objc_msgSend
	eor	w26, w0, #0x1
	mov	x0, x23
	adrp	x23, #2916352
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	b	L160634
L160630:
	mov	w26, #0
L160634:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x23, #2696]
	ldr	x8, [sp, #56]
	cmp	x27, x8
	b.hs	L160718
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	ldr	x1, [sp, #32]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w26, #0, L160744
	add	x8, sp, #168
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	bl	imp_CGAffineTransformMakeScale
	ldur	q0, [sp, #168]
	ldur	q1, [sp, #184]
	stp	q0, q1, [sp, #112]
	ldur	q0, [sp, #200]
	str	q0, [sp, #144]
	add	x2, sp, #112
	mov	x0, x20
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	adrp	x8, #2916352
	ldr	x23, [x8, #2744]
	adrp	x8, #2539520
	ldr	x8, [x8, #768]
	str	x8, [sp, #72]
	str	d11, [sp, #80]
	adr	x9, #260
	nop
	adrp	x8, #2539520
	add	x8, x8, #2368
	stp	x9, x8, [sp, #88]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #104]
	fmov	d1, xzr
	add	x3, sp, #72
	mov	x0, x23
	ldr	x1, [sp]
	mov	v0.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v10.16b
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x24, [sp, #104]
	b	L16073c
L160718:
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	ldr	x1, [sp, #32]
	mov	x2, x24
	bl	imp_objc_msgSend
L16073c:
	mov	x0, x24
	bl	imp_objc_release
L160744:
	mov	x0, x20
	bl	imp_objc_release
	add	x27, x27, #1
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cmp	x27, x24
	adrp	x23, #2916352
	b.lo	L160564
L1607a4:
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	ldp	d9, d8, [sp, #240]
	ldp	d11, d10, [sp, #224]
	add	sp, sp, #352
	ret

// @function 160810 CLDLockWindow -showMode: v24@0:8q16
CLDLockWindow_showMode__160810:
	sub	sp, sp, #128
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x22, x2
	mov	x19, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #3088]  // sel setMode:
	bl	imp_objc_msgSend
	adrp	x8, #2916352
	ldr	x0, [x8, #2880]
	adrp	x8, #2895872
	ldr	x1, [x8, #384]  // sel string
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #3096]  // sel setTyped:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2908160
	ldr	x21, [x8, #3104]  // sel digits
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x22, #3
	cset	w23, ne
	and	w20, w0, w23
	str	x21, [sp, #16]
	b.hi	L160a7c
	adrp	x8, #1429504
	add	x8, x8, #1376
	adr	x9, #16
	ldrb	w10, [x8, x22]
	add	x9, x9, x10, lsl #2
	br	x9
	adrp	x0, #2723840  // str "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u043f\u0430\u0440\u043e\u043b\u044c"
	add	x0, x0, #2816
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2895872
	ldr	x1, [x8, #2504]  // sel title
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2891776
	ldr	x26, [x8, #3192]  // sel setText:
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x0, #2723840  // str "TikTok \u0437\u0430\u0449\u0438\u0449\u0451\u043d \u043f\u0430\u0440\u043e\u043b\u0435\u043c SkyTok"
	add	x0, x0, #2848
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #2880]  // sel hint
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L160a54
	adrp	x0, #2723840  // str "\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435 \u043a\u043e\u0434"
	add	x0, x0, #2976
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2895872
	ldr	x1, [x8, #2504]  // sel title
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2891776
	ldr	x26, [x8, #3192]  // sel setText:
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x0, #2723840  // str "\u0435\u0449\u0451 \u0440\u0430\u0437, \u0447\u0442\u043e\u0431\u044b \u043d\u0435 \u043e\u0448\u0438\u0431\u0438\u0442\u044c\u0441\u044f"
	add	x0, x0, #3008
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #2880]  // sel hint
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L160a54
	adrp	x0, #2723840  // str "\u041a\u043e\u0434\u043e\u0432\u043e\u0435 \u0441\u043b\u043e\u0432\u043e"
	add	x0, x0, #3040
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2895872
	ldr	x1, [x8, #2504]  // sel title
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2891776
	ldr	x26, [x8, #3192]  // sel setText:
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x0, #2723840  // str "\u041f\u0440\u0430\u0432\u0438\u043b\u044c\u043d\u043e\u0435 \u043a\u043e\u0434\u043e\u0432\u043e\u0435 \u0441\u043b\u043e\u0432\u043e \u0441\u043d\u0438\u043c\u0435\u0442 \u043f\u0430\u0440\u043e\u043b\u044c \u0441 TikTok"
	add	x0, x0, #3072
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #2880]  // sel hint
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
L160a54:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
L160a68:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	b	L160bac
L160a7c:
	adrp	x8, #2891776
	ldr	x26, [x8, #3192]  // sel setText:
	b	L160bac
	adrp	x0, #2723840  // str "\u041f\u0440\u0438\u0434\u0443\u043c\u0430\u0439\u0442\u0435 \u043a\u043e\u0434"
	add	x0, x0, #2880
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2895872
	ldr	x1, [x8, #2504]  // sel title
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2891776
	ldr	x26, [x8, #3192]  // sel setText:
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x28, x20
	cbz	w20, L160b48
	adrp	x8, #2916352
	ldr	x25, [x8, #2632]
	adrp	x0, #2723840  // str "%lu \u0446\u0438\u0444\u0440, \u0435\u0433\u043e \u0441\u043f\u0440\u043e\u0441\u044f\u0442 \u043f\u0440\u0438 \u043a\u0430\u0436\u0434\u043e\u043c \u0432\u0445\u043e\u0434\u0435 \u0432 TikTok"
	add	x0, x0, #2912
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2891776
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2895872
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	mov	x0, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	w20, #0
	mov	w21, #1
	b	L160b68
L160b48:
	adrp	x0, #2723840  // str "\u043d\u0435 \u043c\u0435\u043d\u044c\u0448\u0435 4 \u0441\u0438\u043c\u0432\u043e\u043b\u043e\u0432"
	add	x0, x0, #2944
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	w21, #0
	mov	w20, #1
L160b68:
	adrp	x8, #2908160
	ldr	x1, [x8, #2880]  // sel hint
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	cbz	w20, L160ba4
	mov	x0, x25
	bl	imp_objc_release
L160ba4:
	mov	x20, x28
	cbnz	w21, L160a68
L160bac:
	eor	w21, w20, #0x1
	adrp	x8, #2908160
	ldr	x1, [x8, #2888]  // sel dots
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2891776
	ldr	x27, [x8, #3160]  // sel setHidden:
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2908160
	ldr	x1, [x8, #2920]  // sel pad
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2908160
	ldr	x25, [x8, #2904]  // sel field
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x2, #2633728  // str ""
	add	x2, x2, #2368
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #3112]  // sel setSecureTextEntry:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	cmp	x22, #3
	str	w21, [sp, #28]
	mov	x24, x20
	b.ne	L160cd8
	adrp	x0, #2723840  // str "\u043a\u043e\u0434\u043e\u0432\u043e\u0435 \u0441\u043b\u043e\u0432\u043e"
	add	x0, x0, #3104
	bl	sub_38ac0
	mov	x23, x0
	mov	w20, #0
	mov	w21, #1
	b	L160cf0
L160cd8:
	adrp	x0, #2723840  // str "\u043f\u0430\u0440\u043e\u043b\u044c"
	add	x0, x0, #3136
	bl	sub_38ac0
	mov	x23, x0
	mov	w21, #0
	mov	w20, #1
L160cf0:
	mov	x0, x23
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2895872
	ldr	x1, [x8, #2424]  // sel setPlaceholder:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	cbnz	w20, L160d44
	cbnz	w21, L160d50
L160d34:
	cbz	x22, L160d5c
L160d38:
	mov	w20, #0
	mov	w28, #1
	b	L160db4
L160d44:
	mov	x0, x23
	bl	imp_objc_release
	cbz	w21, L160d34
L160d50:
	mov	x0, x23
	bl	imp_objc_release
	cbnz	x22, L160d38
L160d5c:
	adrp	x8, #2916352
	ldr	x0, [x8, #2904]
	adrp	x8, #2895872
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2895872
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2723840  // str "cld.lock.word"
	add	x2, x2, #2240
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2891776
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w28, eq
	mov	w20, #1
L160db4:
	adrp	x8, #2908160
	ldr	x1, [x8, #2952]  // sel forgot
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	cbz	w20, L160df8
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L160df8:
	cmp	x22, #0
	cset	w20, eq
	adrp	x8, #2908160
	ldr	x1, [x8, #3120]  // sel cancellable
	mov	x0, x19
	bl	imp_objc_msgSend
	eor	w8, w0, #0x1
	and	w21, w20, w8
	adrp	x8, #2908160
	ldr	x1, [x8, #2976]  // sel cancel
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	cbz	x22, L160e54
	mov	w23, #1
	b	L160e5c
L160e54:
	bl	sub_161028
	eor	w23, w0, #0x1
L160e5c:
	mov	x20, x24
	ldr	x24, [sp, #16]
	adrp	x8, #2908160
	ldr	x1, [x8, #3024]  // sel bio
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	cmp	x22, #1
	cset	w21, ne
	adrp	x8, #2908160
	ldr	x22, [x8, #3000]  // sel switchKind
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #2723840  // str "\u041a\u043e\u0434 \u0438\u0437 6 \u0446\u0438\u0444\u0440"
	add	x8, x8, #3200
	adrp	x9, #2723840  // str "\u041f\u0430\u0440\u043e\u043b\u044c \u0438\u0437 \u0431\u0443\u043a\u0432 \u0438 \u0446\u0438\u0444\u0440"
	add	x9, x9, #3168
	cmp	w0, #0
	csel	x0, x9, x8, ne
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2895872
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x21
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2908160
	ldr	x1, [x8, #3128]  // sel kindUnderPad
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2895872
	ldr	x22, [x8, #1184]  // sel setActive:
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2908160
	ldr	x1, [x8, #3136]  // sel kindUnderField
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	ldr	w2, [sp, #28]
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	cbz	w20, L160fdc
	adrp	x8, #2908160
	ldr	x1, [x8, #3144]  // sel layoutDots
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2908160
	ldr	x1, [x8, #3152]  // sel fillDots
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x20, #2904064
	add	x20, x20, #1376
	b	L160fe4
L160fdc:
	adrp	x20, #2899968
	add	x20, x20, #2304
L160fe4:
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x20]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	add	sp, sp, #128
	b	imp_objc_release

// @function 161100 CLDLockWindow -switchKindTapped v16@0:8
CLDLockWindow_switchKindTapped_161100:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #3104]  // sel digits
	bl	imp_objc_msgSend
	eor	w2, w0, #0x1
	adrp	x8, #2904064
	ldr	x1, [x8, #3056]  // sel setDigits:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2904064
	ldr	x1, [x8, #3072]  // sel showMode:
	mov	x0, x19
	mov	w2, #1
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 16114c CLDLockWindow -keyTapped: v24@0:8@16
CLDLockWindow_keyTapped__16114c:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2904064
	ldr	x21, [x8, #3080]  // sel typed
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2887680
	ldr	x22, [x8, #2944]  // sel length
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_release
	cmp	x24, x25
	b.hs	L161328
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2891776
	ldr	x1, [x8, #1856]  // sel accessibilityLabel
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2629632  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x2, x8, x0, eq
	adrp	x8, #2891776
	ldr	x1, [x8, #1424]  // sel appendString:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2904064
	ldr	x1, [x8, #3152]  // sel fillDots
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	cmp	x24, x22
	b.ne	L161328
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2887680
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, #0
	mov	w1, #3584
	movk	w1, #1831, lsl #16
	bl	imp_dispatch_time
	mov	x21, x0
	adrp	x8, #2535424
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #1045352
	str	d0, [sp, #8]
	adr	x8, #108
	nop
	adrp	x9, #2535424
	add	x9, x9, #2944
	stp	x8, x9, [sp, #16]
	stp	x20, x22, [sp, #32]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x1, #2535424
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x21
	bl	imp_dispatch_after
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L161328:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret

// @function 161360 CLDLockWindow -deleteTapped v16@0:8
CLDLockWindow_deleteTapped_161360:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #2904064
	ldr	x20, [x8, #3080]  // sel typed
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2887680
	ldr	x21, [x8, #2944]  // sel length
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x23, L161460
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	sub	x2, x0, #1
	adrp	x8, #2904064
	ldr	x1, [x8, #3168]  // sel deleteCharactersInRange:
	mov	x0, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2912256
	ldr	x0, [x8, #2720]
	adrp	x8, #2887680
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2887680
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2904064
	ldr	x1, [x8, #3152]  // sel fillDots
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_msgSend
L161460:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 161474 CLDLockWindow -submit: v24@0:8@16
CLDLockWindow_submit__161474:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2887680
	ldr	x1, [x8, #2864]  // sel mode
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.hi	L161820
	adrp	x8, #1425408
	add	x8, x8, #1380
	adr	x9, #16
	ldrb	w10, [x8, x0]
	add	x9, x9, x10, lsl #2
	br	x9
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	bl	sub_15bf20
	adrp	x8, #2887680
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L161808
	mov	x0, x21
	bl	sub_15c91c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2912256
	ldr	x0, [x8, #2904]
	adrp	x8, #2891776
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2891776
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2719744  // str "cld.lock.pass"
	add	x2, x2, #2208
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2887680
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbnz	w25, L1617e8
	b	L161810
	adrp	x8, #2887680
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ls	L161810
	adrp	x8, #2904064
	ldr	x1, [x8, #3192]  // sel setFirst:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2904064
	ldr	x1, [x8, #3072]  // sel showMode:
	mov	x0, x20
	mov	w2, #2
	bl	imp_objc_msgSend
	b	L161820
	adrp	x8, #2904064
	ldr	x1, [x8, #3200]  // sel first
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2887680
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L161844
	adrp	x8, #2912256
	ldr	x0, [x8, #3240]
	adrp	x8, #2887680
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2891776
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2904064
	ldr	x1, [x8, #3208]  // sel created
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #3216]  // sel setCreated:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2904064
	ldr	x1, [x8, #3176]  // sel closeUnlocked:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	cbz	x21, L161694
	ldr	x8, [x21, #16]
	mov	x0, x21
	mov	x1, x19
	blr	x8
L161694:
	mov	x0, x21
	bl	imp_objc_release
	b	L161820
	adrp	x8, #2891776
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2912256
	ldr	x0, [x8, #2736]
	adrp	x8, #2887680
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2887680
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2912256
	ldr	x0, [x8, #2904]
	adrp	x8, #2891776
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2891776
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2719744  // str "cld.lock.word"
	add	x2, x2, #2240
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2887680
	ldr	x23, [x8, #2944]  // sel length
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L161800
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L161800
	mov	x0, x21
	bl	sub_15c91c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2887680
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	w24, L161810
	mov	x0, #0
	mov	x1, #0
	bl	sub_15c2f0
	adrp	x8, #2912256
	ldr	x0, [x8, #2560]
	adrp	x8, #2887680
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2719744  // str "lock: reset by the code word"
	add	x2, x2, #3232
	bl	imp_objc_msgSend
L1617e8:
	adrp	x8, #2904064
	ldr	x1, [x8, #3176]  // sel closeUnlocked:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L161820
L161800:
	mov	x0, x22
	bl	imp_objc_release
L161808:
	mov	x0, x21
	bl	imp_objc_release
L161810:
	adrp	x8, #2904064
	ldr	x1, [x8, #3184]  // sel shake
	mov	x0, x20
	bl	imp_objc_msgSend
L161820:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret
L161844:
	adrp	x8, #2904064
	ldr	x1, [x8, #3184]  // sel shake
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2904064
	ldr	x1, [x8, #3192]  // sel setFirst:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, #0
	mov	w1, #29824
	movk	w1, #6866, lsl #16
	bl	imp_dispatch_time
	adrp	x8, #2535424
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #1043896
	adr	x8, #48
	nop
	str	d0, [sp, #16]
	adrp	x9, #2535424
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	adrp	x1, #2535424
	ldr	x1, [x1, #808]
	add	x2, sp, #8
	bl	imp_dispatch_after
	b	L161820

// @function 1618d0 CLDLockWindow -bioTapped v16@0:8
CLDLockWindow_bioTapped_1618d0:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x0
	adrp	x8, #2887680
	ldr	x1, [x8, #2864]  // sel mode
	bl	imp_objc_msgSend
	cbnz	x0, L161a14
	bl	sub_161028
	cbz	w0, L161a14
	adrp	x8, #2904064
	ldr	x1, [x8, #3224]  // sel bioAsking
	mov	x0, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L161a14
	adrp	x8, #2904064
	ldr	x1, [x8, #3232]  // sel setBioAsking:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2916352
	ldr	x0, [x8, #240]
	adrp	x8, #2887680
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x0, #2719744  // str "\u0412\u0432\u0435\u0441\u0442\u0438 \u043f\u0430\u0440\u043e\u043b\u044c"
	add	x0, x0, #3264
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #3240]  // sel setLocalizedFallbackTitle:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x0, sp, #40
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x0, #2719744  // str "\u041e\u0442\u043a\u0440\u044b\u0442\u044c TikTok \u0431\u0435\u0437 \u043f\u0430\u0440\u043e\u043b\u044f SkyTok"
	add	x0, x0, #3296
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2535424
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #1043608
	str	d0, [sp, #8]
	adr	x8, #160
	nop
	adrp	x9, #2613248
	add	x9, x9, #3776
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x21, x8, #32
	add	x1, sp, #40
	mov	x0, x21
	bl	imp_objc_copyWeak
	adrp	x8, #2904064
	ldr	x1, [x8, #3248]  // sel evaluatePolicy:localizedReason:reply:
	mov	x4, sp
	mov	x0, x19
	mov	w2, #1
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
L161a14:
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	b	L161a3c
	mov	x19, x0
L161a3c:
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 161d4c CLDLockWindow -forgotTapped v16@0:8
CLDLockWindow_forgotTapped_161d4c:
	adrp	x8, #2904064
	ldr	x1, [x8, #3072]  // sel showMode:
	mov	w2, #3
	b	imp_objc_msgSend

// @function 161d5c CLDLockWindow -cancelTapped v16@0:8
CLDLockWindow_cancelTapped_161d5c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2887680
	ldr	x1, [x8, #2864]  // sel mode
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ne	L161d9c
	adrp	x8, #2904064
	ldr	x1, [x8, #3072]  // sel showMode:
	mov	x0, x19
	mov	x2, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend
L161d9c:
	adrp	x8, #2904064
	ldr	x1, [x8, #3176]  // sel closeUnlocked:
	mov	x0, x19
	mov	w2, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 161db8 CLDLockWindow -shake v16@0:8
CLDLockWindow_shake_161db8:
	sub	sp, sp, #192
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x19, x0
	adrp	x8, #2535424
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #88]
	adrp	x8, #2912256
	ldr	x0, [x8, #3240]
	adrp	x8, #2887680
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2891776
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2912256
	ldr	x0, [x8, #3384]
	adrp	x8, #2891776
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #2662400  // str "transform.translation.x"
	add	x2, x2, #1760
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x27, #2912256
	ldr	x0, [x27, #2576]
	adrp	x8, #2887680
	ldr	x24, [x8, #2736]  // sel numberWithInt:
	mov	x1, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #40]
	ldr	x0, [x27, #2576]
	mov	x1, x24
	mov	w2, #-18
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #48]
	ldr	x0, [x27, #2576]
	mov	x1, x24
	mov	w2, #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #56]
	ldr	x0, [x27, #2576]
	mov	x1, x24
	mov	w2, #-10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #64]
	ldr	x0, [x27, #2576]
	mov	x1, x24
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #72]
	ldr	x0, [x27, #2576]
	mov	x1, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #80]
	adrp	x8, #2912256
	ldr	x0, [x8, #2592]
	adrp	x8, #2887680
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #40
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2895872
	ldr	x1, [x8]  // sel setValues:
	mov	x0, x20
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2895872
	ldr	x1, [x8, #8]  // sel setDuration:
	nop
	ldr	d0, #1043944
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2904064
	ldr	x22, [x8, #2888]  // sel dots
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2891776
	ldr	x1, [x8, #1464]  // sel isHidden
	bl	imp_objc_msgSend
	adrp	x24, #2904064
	cbz	w0, L161ff4
	ldr	x1, [x24, #2904]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w26, #0
	mov	w25, #1
	b	L162014
L161ff4:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w25, #0
	mov	w26, #1
L162014:
	adrp	x8, #2883584
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2891776
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #2658304  // str "shake"
	add	x3, x3, #3104
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	cbz	w26, L16205c
	mov	x0, x22
	bl	imp_objc_release
L16205c:
	cbz	w25, L162068
	mov	x0, x22
	bl	imp_objc_release
L162068:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x1, [x24, #2904]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2883584
	ldr	x1, [x8, #3192]  // sel setText:
	adrp	x2, #2625536  // str ""
	add	x2, x2, #2368
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2908160
	ldr	x0, [x8, #2880]
	adrp	x8, #2887680
	ldr	x1, [x8, #384]  // sel string
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2899968
	ldr	x1, [x8, #3096]  // sel setTyped:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, #0
	mov	w1, #41728
	movk	w1, #4577, lsl #16
	bl	imp_dispatch_time
	adrp	x8, #2531328
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #1041728
	adr	x8, #112
	nop
	str	d0, [sp, #8]
	adrp	x9, #2531328
	add	x9, x9, #2368
	stp	x8, x9, [sp, #16]
	str	x19, [sp, #32]
	adrp	x1, #2531328
	ldr	x1, [x1, #808]
	mov	x2, sp
	bl	imp_dispatch_after
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #88]
	adrp	x9, #2531328
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L162170
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	add	sp, sp, #192
	ret
L162170:
	bl	imp___stack_chk_fail

// @function 162184 CLDLockWindow -textFieldShouldReturn: B24@0:8@16
CLDLockWindow_textFieldShouldReturn__162184:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2883584
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2625536  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x2, x8, x0, eq
	adrp	x8, #2899968
	ldr	x1, [x8, #3160]  // sel submit:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	w0, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1621e8 CLDLockWindow -closeUnlocked: v20@0:8B16
CLDLockWindow_closeUnlocked__1621e8:
	sub	sp, sp, #144
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #2899968
	ldr	x1, [x8, #2904]  // sel field
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2895872
	ldr	x1, [x8, #1376]  // sel resignFirstResponder
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	cbz	w20, L162258
	adrp	x8, #2899968
	ldr	x1, [x8, #3256]  // sel unlocked
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_retainBlock
	b	L1622b8
L162258:
	adrp	x8, #2899968
	ldr	x21, [x8, #3264]  // sel cancelled
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_retainBlock
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2883584
	ldr	x1, [x8, #2864]  // sel mode
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1622c4
	mov	x22, x20
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1622b8:
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
L1622c4:
	adrp	x8, #2531328
	ldr	x8, [x8, #768]
	adrp	x9, #2908160
	ldr	x21, [x9, #2744]
	stp	x20, x8, [sp, #48]
	nop
	ldr	d0, #1041252
	adr	x9, #140
	nop
	str	d0, [sp, #64]
	adrp	x10, #2531328
	add	x10, x10, #2368
	stp	x9, x10, [sp, #72]
	str	x19, [sp, #88]
	str	x8, [sp, #8]
	str	d0, [sp, #16]
	adr	x8, #216
	nop
	adrp	x9, #2596864
	add	x9, x9, #1248
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #2887680
	ldr	x19, [x8, #1256]  // sel animateWithDuration:animations:completion:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	fmov	d0, #0.25000000
	add	x2, sp, #56
	add	x3, sp, #8
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	add	sp, sp, #144
	ret

// @function 16285c CLDLockWindow -.cxx_destruct v16@0:8
CLDLockWindow__cxx_destruct_16285c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2912256
	ldrsw	x8, [x8, #3640]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2912256
	ldrsw	x8, [x8, #3636]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2912256
	ldrsw	x8, [x8, #3632]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2912256
	ldrsw	x8, [x8, #3628]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2912256
	ldrsw	x8, [x8, #3612]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2912256
	ldrsw	x8, [x8, #3608]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2912256
	ldrsw	x8, [x8, #3604]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2912256
	ldrsw	x8, [x8, #3600]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2912256
	ldrsw	x8, [x8, #3596]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2912256
	ldrsw	x8, [x8, #3592]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2912256
	ldrsw	x8, [x8, #3588]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2912256
	ldrsw	x8, [x8, #3584]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2912256
	ldrsw	x8, [x8, #3580]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2912256
	ldrsw	x8, [x8, #3576]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2912256
	ldrsw	x8, [x8, #3572]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2912256
	ldrsw	x8, [x8, #3568]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
