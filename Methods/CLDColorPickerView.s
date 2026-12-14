// @function 1e5c80 CLDColorPickerView -initWithFrame:title:initial: @64@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16@48@56
CLDColorPickerView_initWithFrame_title_initial__1e5c80:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #496
	mov	x19, x3
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v0.16b
	mov	x20, x0
	adrp	x8, #1994752
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	mov	x0, x2
	bl	imp_objc_retain
	str	x0, [sp, #88]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #2375680
	ldr	x8, [x8, #1624]
	stp	x20, x8, [sp, #304]
	adrp	x8, #2347008
	ldr	x19, [x8, #2952]  // sel initWithFrame:
	add	x0, sp, #304
	mov	x1, x19
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSendSuper2
	mov	x25, x0
	cbz	x0, L1e6efc
	adrp	x8, #2371584
	ldr	x0, [x8, #2640]
	adrp	x8, #2347008
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	adrp	x8, #2355200
	ldr	x1, [x8, #560]  // sel traitCollection
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2355200
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2347008
	ldr	x20, [x8, #3024]  // sel setAutoresizingMask:
	mov	x0, x25
	mov	x1, x20
	mov	w2, #18
	bl	imp_objc_msgSend
	fmov	d8, #1.00000000
	fmov	d9, xzr
	adrp	x27, #2347008
	fmov	d2, xzr
	fmov	d1, xzr
	mov	v0.16b, v8.16b
	str	x25, [sp, #192]
	cbz	x26, L1e5e18
	mov	x0, x26
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	ldr	x25, [x27, #3136]
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	imp_CGColorGetComponents
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_retainAutorelease
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	imp_CGColorGetNumberOfComponents
	cmp	x0, #3
	b.lo	L1e5df8
	ldp	d0, d1, [x23]
	ldr	d2, [x23, #16]
	ldr	x25, [sp, #192]
	b	L1e5e18
L1e5df8:
	fmov	d2, xzr
	fmov	d1, xzr
	mov	v0.16b, v8.16b
	ldr	x25, [sp, #192]
	cbz	x0, L1e5e18
	ldr	d2, [x23]
	mov	v1.16b, v2.16b
	mov	v0.16b, v2.16b
L1e5e18:
	fmax	d0, d0, d9
	fminnm	d0, d0, d8
	fmax	d1, d1, d9
	fminnm	d1, d1, d8
	fmax	d2, d2, d9
	fminnm	d2, d2, d8
	adrp	x8, #2379776
	ldrsw	x8, [x8, #408]
	add	x0, x25, x8
	adrp	x8, #2379776
	ldrsw	x8, [x8, #412]
	add	x1, x25, x8
	adrp	x8, #2379776
	ldrsw	x8, [x8, #416]
	add	x2, x25, x8
	bl	sub_1e6f54
	adrp	x21, #2371584
	ldr	x0, [x21, #2744]
	bl	imp_objc_alloc
	mov	x23, x0
	adrp	x8, #2347008
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2379776
	ldrsw	x25, [x8, #420]
	ldr	x8, [sp, #192]
	ldr	x8, [x8, x25]
	ldr	x9, [sp, #192]
	str	x0, [x9, x25]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2355200
	ldr	x1, [x8, #2696]  // sel autoresizingMask
	ldr	x0, [sp, #192]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x8, [sp, #192]
	ldr	x0, [x8, x25]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x23, #2371584
	ldr	x0, [x23, #2696]
	adrp	x8, #2351104
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d1, #501628
	fmov	d0, xzr
	str	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [sp, #192]
	ldr	x0, [x8, x25]
	adrp	x8, #2347008
	ldr	x28, [x8, #2976]  // sel setBackgroundColor:
	mov	x1, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #192]
	ldr	x20, [x8, x25]
	adrp	x8, #2371584
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	adrp	x8, #2363392
	ldr	x3, [x8, #2976]  // sel cancel
	adrp	x8, #2351104
	ldr	x1, [x8, #3880]  // sel initWithTarget:action:
	str	x1, [sp, #184]
	ldr	x2, [sp, #192]
	str	x3, [sp, #64]
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #2351104
	ldr	x19, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x20
	mov	x20, x21
	mov	x1, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x8, [sp, #192]
	ldr	x2, [x8, x25]
	ldr	x25, [sp, #192]
	adrp	x8, #2347008
	ldr	x21, [x8, #3032]  // sel addSubview:
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2744]
	adrp	x8, #2347008
	ldr	x1, [x8, #3184]  // sel new
	str	x1, [sp, #152]
	bl	imp_objc_msgSend
	adrp	x8, #2379776
	ldrsw	x9, [x8, #424]
	ldr	x8, [x25, x9]
	str	x9, [sp, #168]
	str	x0, [x25, x9]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, #2696]
	adrp	x8, #2351104
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	adrp	x8, #503808
	cmp	x22, #1
	str	x1, [sp]
	b.ne	L1e6000
	nop
	ldr	d0, #502720
	nop
	ldr	d1, #503896
	nop
	ldr	d2, #504376
	b	L1e6014
L1e6000:
	ldr	d0, [x8, #3072]
	nop
	ldr	d1, #502856
	adrp	x8, #1175552
	ldr	d2, [x8, #3224]
L1e6014:
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x22, [sp, #168]
	ldr	x0, [x25, x22]
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, x22]
	adrp	x8, #2342912
	ldr	x24, [x8, #2984]  // sel layer
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2342912
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #28.00000000
	str	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1990656
	ldr	x8, [x8, #840]
	ldr	x23, [x8]
	ldr	x0, [x25, x22]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2342912
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	str	x1, [sp, #48]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x2, [x25, x22]
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2367488
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	adrp	x8, #2375680
	ldrsw	x22, [x8, #428]
	ldr	x8, [x25, x22]
	str	x0, [x25, x22]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2342912
	ldr	x1, [x8, #2944]  // sel length
	ldr	x20, [sp, #88]
	mov	x0, x20
	bl	imp_objc_msgSend
	str	x21, [sp, #160]
	str	x26, [sp, #72]
	str	x28, [sp, #144]
	str	x23, [sp, #56]
	cbz	x0, L1e6138
	ldr	x0, [x25, x22]
	adrp	x8, #2342912
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x20
	bl	imp_objc_msgSend
	b	L1e616c
L1e6138:
	adrp	x0, #2215936  // str "\u0426\u0432\u0435\u0442"
	add	x0, x0, #2272
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x25, x22]
	adrp	x8, #2342912
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1e616c:
	adrp	x8, #1990656
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #2342912
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	fmov	d0, #22.00000000
	ldr	x26, [sp, #104]
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x25, x22]
	adrp	x8, #2342912
	ldr	x1, [x8, #3056]  // sel setFont:
	str	x1, [sp, #80]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2342912
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x25, x22]
	adrp	x8, #2342912
	ldr	x1, [x8, #3072]  // sel setTextColor:
	str	x1, [sp, #136]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, x22]
	adrp	x8, #2342912
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	w2, #2
	bl	imp_objc_msgSend
	ldp	x23, x8, [sp, #160]
	ldr	x0, [x25, x8]
	ldr	x2, [x25, x22]
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2367488
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #152]
	mov	x21, x1
	bl	imp_objc_msgSend
	adrp	x8, #2375680
	ldrsw	x22, [x8, #432]
	ldr	x8, [x25, x22]
	str	x0, [x25, x22]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x25, x22]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, #14.00000000
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, x22]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2342912
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	fmov	d9, #1.00000000
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2342912
	ldr	x20, [x8, #3240]  // sel textMuted
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x24, [sp, #112]
	mov	x24, x0
	adrp	x8, #2342912
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	nop
	ldr	d0, #500612
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x26, x0
	ldr	x1, [x27, #3136]
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x27, x0
	ldr	x0, [x25, x22]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2342912
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x26, [sp, #168]
	ldr	x0, [x25, x26]
	ldr	x2, [x25, x22]
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2367488
	ldr	x0, [x8, #2656]
	mov	x22, x21
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2375680
	ldrsw	x21, [x8, #436]
	ldr	x8, [x25, x21]
	str	x0, [x25, x21]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2367488
	ldr	x0, [x8, #3112]
	adrp	x8, #1990656
	ldr	x8, [x8, #520]
	ldr	d8, [x8]
	adrp	x8, #2347008
	ldr	x1, [x8, #3736]  // sel monospacedSystemFontOfSize:weight:
	fmov	d0, #15.00000000
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x25, x21]
	ldr	x1, [sp, #80]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x25, x21]
	ldr	x1, [sp, #136]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, x26]
	ldr	x2, [x25, x21]
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2367488
	ldr	x0, [x8, #2744]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2375680
	ldrsw	x27, [x8, #440]
	ldr	x8, [x25, x27]
	str	x0, [x25, x27]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x25, x27]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, #12.00000000
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, x27]
	adrp	x8, #2342912
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	str	x1, [sp, #136]
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2367488
	ldr	x0, [x8, #2832]
	mov	x20, x8
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2375680
	ldrsw	x28, [x8, #444]
	ldr	x8, [x25, x28]
	str	x0, [x25, x28]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x25, x28]
	adrp	x8, #2342912
	ldr	x1, [x8, #4072]  // sel setStartPoint:
	str	x1, [sp, #128]
	fmov	d11, xzr
	fmov	d10, #0.50000000
	fmov	d0, xzr
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	ldr	x0, [x25, x28]
	adrp	x8, #2342912
	ldr	x1, [x8, #4080]  // sel setEndPoint:
	str	x1, [sp, #120]
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2832]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2375680
	ldrsw	x26, [x8, #448]
	ldr	x8, [x25, x26]
	str	x0, [x25, x26]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x21, #2367488
	ldr	x0, [x21, #2696]
	fmov	d0, xzr
	fmov	d1, xzr
	ldr	x22, [sp, #176]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	ldr	x23, [sp, #40]
	mov	x1, x23
	bl	imp_objc_msgSend
	stur	x0, [x29, #-144]
	ldr	x0, [x21, #2696]
	fmov	d0, xzr
	mov	x1, x22
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	mov	x1, x23
	ldr	x23, [sp, #160]
	bl	imp_objc_msgSend
	stur	x0, [x29, #-136]
	adrp	x8, #2367488
	ldr	x0, [x8, #2592]
	adrp	x8, #2342912
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #144
	str	x1, [sp, #176]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x25, x26]
	adrp	x8, #2342912
	ldr	x1, [x8, #4064]  // sel setColors:
	str	x1, [sp, #40]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	ldr	x24, [sp, #112]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, x27]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x25, x28]
	adrp	x8, #2347008
	ldr	x21, [x8]  // sel addSublayer:
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, x27]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x25, x26]
	str	x21, [sp, #16]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x21, [sp, #168]
	ldr	x0, [x25, x21]
	ldr	x2, [x25, x27]
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2367488
	ldr	x1, [x8, #152]  // sel ring:inner:
	fmov	d0, #16.00000000
	mov	x0, x25
	str	x1, [sp, #8]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2375680
	ldrsw	x20, [x8, #452]
	ldr	x8, [x25, x20]
	str	x0, [x25, x20]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x25, x21]
	ldr	x2, [x25, x20]
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2367488
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #2342912
	ldr	x1, [x8, #4000]  // sel setTag:
	str	x1, [sp, #24]
	mov	w2, #77
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, #11.00000000
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	ldr	x1, [sp, #136]
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2367488
	ldr	x0, [x8, #2832]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2375680
	ldrsw	x22, [x8, #456]
	ldr	x8, [x25, x22]
	str	x0, [x25, x22]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x25, x22]
	fmov	d0, xzr
	ldr	x1, [sp, #128]
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	ldr	x0, [x25, x22]
	ldr	x1, [sp, #120]
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #2367488
	ldr	x0, [x8, #2784]
	adrp	x8, #2342912
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2342912
	ldr	x20, [x8, #3936]  // sel addObject:
	mov	w21, #7
	fmov	d10, #6.00000000
L1e67a0:
	fdiv	d0, d11, d10
	add	x0, sp, #296
	add	x1, sp, #288
	add	x2, sp, #280
	mov	v1.16b, v9.16b
	mov	v2.16b, v9.16b
	bl	sub_1e7014
	ldp	d1, d0, [sp, #288]
	ldr	d2, [sp, #280]
	bl	sub_1e7128
	mov	x2, x0
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	fadd	d11, d11, d9
	subs	w21, w21, #1
	b.ne	L1e67a0
	ldr	x0, [x25, x22]
	ldr	x1, [sp, #40]
	str	x28, [sp, #32]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x25, x22]
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x21, [sp, #168]
	ldr	x0, [x25, x21]
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	fmov	d0, #18.00000000
	mov	x0, x25
	ldr	x1, [sp, #8]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2375680
	ldrsw	x20, [x8, #460]
	ldr	x8, [x25, x20]
	str	x0, [x25, x20]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x25, x21]
	ldr	x2, [x25, x20]
	mov	x1, x23
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	ldr	x8, [x25, x27]
	stp	x8, x26, [sp, #320]
	str	x26, [sp, #40]
	adrp	x8, #2367488
	ldr	x0, [x8, #2592]
	add	x2, sp, #320
	ldr	x1, [sp, #176]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2342912
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #208
	add	x3, sp, #336
	str	x0, [sp, #176]
	str	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1e69b0
	mov	x26, x0
	ldr	x8, [sp, #224]
	ldr	x24, [x8]
	adrp	x25, #2367488
	ldp	x20, x23, [sp, #184]
L1e68ec:
	mov	x21, #0
	adrp	x8, #2367488
	ldr	x27, [x8, #160]  // sel drag:
L1e68f8:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1e6910
	ldr	x0, [sp, #176]
	bl	imp_objc_enumerationMutation
L1e6910:
	ldr	x8, [sp, #216]
	ldr	x28, [x8, x21, lsl #3]
	ldr	x0, [x25, #3616]
	bl	imp_objc_alloc
	mov	x1, x20
	mov	x2, x23
	mov	x3, x27
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x28
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2367488
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	mov	x1, x20
	mov	x2, x23
	mov	x3, x27
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x28
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x21, x26
	b.lo	L1e68f8
	add	x2, sp, #208
	add	x3, sp, #336
	ldr	x0, [sp, #176]
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L1e68ec
L1e69b0:
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	adrp	x8, #2367488
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2375680
	ldrsw	x9, [x8, #464]
	ldr	x21, [sp, #192]
	ldr	x8, [x21, x9]
	str	x9, [sp, #176]
	str	x0, [x21, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x24, #0
	adrp	x8, #2355200
	ldr	x9, [x8, #2568]  // sel colorWithCGColor:
	adrp	x8, #2367488
	ldr	x8, [x8, #168]  // sel ready:
	stp	x8, x9, [sp, #128]
	adrp	x8, #2342912
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #120]
	nop
	ldr	d9, #500296
	ldr	x26, [sp, #112]
	ldr	x28, [sp, #184]
	ldp	x25, x23, [sp, #48]
	ldr	x20, [sp, #24]
L1e6a2c:
	adrp	x8, #2367488
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x1, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x8, #1212416
	add	x8, x8, #952
	ldr	w8, [x8, x24, lsl #2]
	adrp	x9, #2367488
	ldr	x22, [x9, #2696]
	ubfx	w9, w8, #16, #8
	ucvtf	d0, w9
	ubfx	w9, w8, #8, #8
	ucvtf	d1, w9
	fdiv	d0, d0, d9
	fdiv	d1, d1, d9
	and	w8, w8, #0xff
	ucvtf	d2, w8
	fdiv	d2, d2, d9
	bl	sub_1e7128
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x27
	ldr	x1, [sp, #144]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2367488
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	mov	x1, x28
	mov	x2, x21
	ldr	x3, [sp, #128]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x27
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldp	x1, x8, [sp, #160]
	ldr	x0, [x21, x8]
	mov	x2, x27
	bl	imp_objc_msgSend
	ldr	x8, [sp, #176]
	ldr	x0, [x21, x8]
	ldr	x1, [sp, #120]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x24, #7
	b.ne	L1e6a2c
	adrp	x8, #2342912
	ldr	x1, [x8, #3096]  // sel accentBright
	ldr	x26, [sp, #104]
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2367488
	ldr	x0, [x8, #2848]
	adrp	x8, #2347008
	ldr	x20, [x8, #48]  // sel buttonWithType:
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2375680
	ldrsw	x27, [x8, #468]
	ldr	x8, [x21, x27]
	str	x0, [x21, x27]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x22, [x21, x27]
	adrp	x0, #2088960  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2347008
	ldr	x23, [x8, #56]  // sel setTitle:forState:
	mov	x0, x22
	mov	x1, x23
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2342912
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #14.00000000
	mov	x0, x26
	str	x1, [sp, #184]
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x21, x27]
	adrp	x8, #2347008
	ldr	x1, [x8, #64]  // sel titleLabel
	str	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #80]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x21, x27]
	ldr	x1, [sp, #144]
	mov	x2, x19
	bl	imp_objc_msgSend
	stp	xzr, xzr, [sp, #288]
	str	xzr, [sp, #280]
	mov	x8, #4607182418800017408
	str	x8, [sp, #200]
	adrp	x8, #2347008
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	add	x2, sp, #296
	add	x3, sp, #288
	add	x4, sp, #280
	add	x5, sp, #200
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x24, [x21, x27]
	ldr	d0, [sp, #296]
	nop
	ldr	d1, #501292
	fmul	d0, d0, d1
	ldr	d1, [sp, #288]
	nop
	ldr	d2, #501284
	fmul	d1, d1, d2
	fadd	d0, d0, d1
	ldr	d1, [sp, #280]
	nop
	ldr	d2, #501272
	fmul	d1, d1, d2
	fadd	d0, d0, d1
	nop
	ldr	d1, #498768
	fdiv	d0, d0, d1
	adrp	x8, #2367488
	ldr	x0, [x8, #2696]
	nop
	ldr	d1, #501244
	fcmp	d0, d1
	b.le	L1e6d24
	nop
	ldr	d0, #499524
	nop
	ldr	d1, #499452
	nop
	ldr	d2, #499532
	fmov	d3, #1.00000000
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L1e6d34
L1e6d24:
	adrp	x8, #2347008
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
L1e6d34:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2347008
	ldr	x28, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x24
	mov	x1, x28
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x25, [sp, #192]
	ldr	x0, [x25, x27]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	fmov	d0, #20.00000000
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x25, x27]
	adrp	x8, #2347008
	ldr	x3, [x8, #120]  // sel done
	nop
	ldr	x24, [x8, #80]
	mov	x1, x24
	mov	x2, x25
	mov	w4, #64
	bl	imp_objc_msgSend
	ldp	x21, x26, [sp, #160]
	ldr	x0, [x25, x26]
	ldr	x2, [x25, x27]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2367488
	ldr	x0, [x8, #2848]
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2375680
	ldrsw	x27, [x8, #472]
	ldr	x8, [x25, x27]
	str	x0, [x25, x27]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x20, [x25, x27]
	adrp	x0, #2097152  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	fmov	d0, #14.00000000
	ldr	x23, [sp, #104]
	mov	x0, x23
	ldr	x1, [sp, #184]
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x25, x27]
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #80]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, x27]
	mov	x1, x28
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	ldr	x0, [x25, x27]
	mov	x1, x24
	mov	x2, x25
	ldr	x3, [sp, #64]
	mov	w4, #64
	bl	imp_objc_msgSend
	ldr	x0, [x25, x26]
	ldr	x2, [x25, x27]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2351104
	ldr	x1, [x8, #1136]  // sel paint
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x26, [sp, #72]
L1e6efc:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #1990656
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1e6f50
	mov	x0, x25
	add	sp, sp, #496
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L1e6f50:
	bl	imp___stack_chk_fail

// @function 1e71c0 CLDColorPickerView -ring:inner: @28@0:8d16B24
CLDColorPickerView_ring_inner__1e71c0:
	stp	d9, d8, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x2
	mov	v8.16b, v0.16b
	adrp	x8, #2363392
	ldr	x0, [x8, #2744]
	bl	imp_objc_alloc
	adrp	x8, #2338816
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2342912
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	fmov	d0, #0.50000000
	fmul	d8, d8, d0
	adrp	x8, #2338816
	ldr	x20, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2338816
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	cmp	w21, #0
	fmov	d0, #3.00000000
	fmov	d8, #2.00000000
	fcsel	d9, d8, d0, ne
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2338816
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x25, #2363392
	ldr	x0, [x25, #2696]
	adrp	x8, #2342912
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #2338816
	ldr	x22, [x8, #3136]  // sel CGColor
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2338816
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x25, #2696]
	adrp	x8, #2338816
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2342912
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2342912
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	nop
	ldr	s0, #876928
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2342912
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1986560
	ldr	x8, [x8, #176]
	ldp	d8, d9, [x8]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2342912
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	d9, d8, [sp], #96
	b	imp_objc_autoreleaseReturnValue

// @function 1e7438 CLDColorPickerView -color @16@0:8
CLDColorPickerView_color_1e7438:
	sub	sp, sp, #64
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #2371584
	ldrsw	x8, [x8, #408]
	ldr	d0, [x0, x8]
	adrp	x8, #2371584
	ldrsw	x8, [x8, #412]
	ldr	d1, [x0, x8]
	adrp	x8, #2371584
	ldrsw	x8, [x8, #416]
	ldr	d2, [x0, x8]
	add	x0, sp, #24
	add	x1, sp, #16
	add	x2, sp, #8
	bl	sub_1e7014
	adrp	x8, #2363392
	ldr	x19, [x8, #2696]
	ldp	d1, d0, [sp, #16]
	ldr	d2, [sp, #8]
	bl	sub_1e7128
	mov	x2, x0
	adrp	x8, #2351104
	ldr	x1, [x8, #2568]  // sel colorWithCGColor:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	add	sp, sp, #64
	b	imp_objc_msgSend

// @function 1e74b0 CLDColorPickerView -paint v16@0:8
CLDColorPickerView_paint_1e74b0:
	stp	d13, d12, [sp, #-144]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	sub	sp, sp, #384
	mov	x24, x0
	adrp	x8, #1986560
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	adrp	x8, #2371584
	ldrsw	x19, [x8, #408]
	ldr	d0, [x0, x19]
	nop
	ldrsw	x8, [x8, #412]
	ldr	d1, [x0, x8]
	adrp	x8, #2371584
	ldrsw	x8, [x8, #416]
	ldr	d2, [x0, x8]
	add	x0, sp, #216
	add	x1, sp, #208
	add	x2, sp, #200
	bl	sub_1e7014
	ldr	d0, [x24, x19]
	fmov	d8, #1.00000000
	add	x0, sp, #192
	add	x1, sp, #184
	add	x2, sp, #176
	mov	v1.16b, v8.16b
	mov	v2.16b, v8.16b
	bl	sub_1e7014
	adrp	x22, #2363392
	ldr	x0, [x22, #2856]
	adrp	x8, #2342912
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x22, #2856]
	adrp	x8, #2342912
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v8.16b
	bl	sub_1e7128
	stur	x0, [x29, #-160]
	ldp	d1, d0, [sp, #184]
	ldr	d2, [sp, #176]
	bl	sub_1e7128
	stur	x0, [x29, #-152]
	adrp	x8, #2363392
	ldr	x0, [x8, #2592]
	adrp	x8, #2338816
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #160
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2371584
	ldrsw	x8, [x8, #444]
	ldr	x0, [x24, x8]
	adrp	x8, #2338816
	ldr	x1, [x8, #4064]  // sel setColors:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x23, #2363392
	ldr	x19, [x23, #2696]
	ldp	d9, d10, [sp, #208]
	ldr	d8, [sp, #200]
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v8.16b
	bl	sub_1e7128
	mov	x2, x0
	adrp	x8, #2351104
	ldr	x20, [x8, #2568]  // sel colorWithCGColor:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2371584
	ldrsw	x8, [x8, #432]
	ldr	x0, [x24, x8]
	adrp	x8, #2338816
	ldr	x21, [x8, #2976]  // sel setBackgroundColor:
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [x23, #2696]
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v8.16b
	bl	sub_1e7128
	mov	x2, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2371584
	ldrsw	x8, [x8, #452]
	ldr	x0, [x24, x8]
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x22, #2856]
	adrp	x8, #2342912
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	adrp	x8, #2363392
	nop
	ldr	d0, #497072
	fmul	d1, d10, d0
	fcvtas	x20, d1
	fmul	d1, d9, d0
	fcvtas	x22, d1
	ldr	x0, [x8, #2632]
	fmul	d0, d8, d0
	fcvtas	x21, d0
	adrp	x8, #2342912
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x22, x21, [sp, #8]
	str	x20, [sp]
	adrp	x2, #2211840  // str "#%02lX%02lX%02lX"
	add	x2, x2, #2304
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2371584
	ldrsw	x8, [x8, #436]
	ldr	x0, [x24, x8]
	adrp	x8, #2338816
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	adrp	x8, #2371584
	ldrsw	x8, [x8, #464]
	str	x24, [sp, #32]
	ldr	x0, [x24, x8]
	bl	imp_objc_retain
	adrp	x8, #2338816
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	add	x3, sp, #224
	str	x0, [sp, #56]
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #104]
	cbz	x0, L1e794c
	lsl	w8, w22, #8
	orr	w8, w8, w20, lsl #16
	orr	w8, w8, w21
	str	w8, [sp, #76]
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	str	x8, [sp, #64]
	fmov	d10, #10.00000000
	fmov	d11, #2.00000000
	fmov	d12, #0.50000000
L1e778c:
	mov	x27, #0
	adrp	x8, #2342912
	ldr	x9, [x8, #256]  // sel tag
	adrp	x8, #2338816
	ldr	x8, [x8, #3008]  // sel bounds
	str	x8, [sp, #48]
	adrp	x8, #2338816
	ldr	x25, [x8, #2984]  // sel layer
	nop
	ldr	x8, [x8, #2992]
	stp	x8, x9, [sp, #88]
	adrp	x8, #2338816
	ldr	x8, [x8, #3128]  // sel setBorderWidth:
	str	x8, [sp, #80]
	adrp	x8, #2338816
	ldr	x28, [x8, #2720]  // sel shared
	nop
	ldr	x19, [x8, #3064]
	nop
	ldr	x21, [x8, #3136]
	nop
	ldr	x20, [x8, #3144]
L1e77e4:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	ldr	x9, [sp, #64]
	cmp	x8, x9
	b.eq	L1e7800
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
L1e7800:
	ldr	x8, [sp, #120]
	ldr	x24, [x8, x27, lsl #3]
	mov	x0, x24
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	adrp	x8, #1208320
	add	x8, x8, #952
	ldr	w8, [x8, x0, lsl #2]
	mov	v8.16b, v11.16b
	mov	v9.16b, v10.16b
	ldr	w9, [sp, #76]
	cmp	w8, w9
	b.eq	L1e7848
	mov	x0, x24
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	fmul	d9, d2, d12
	fmov	d8, xzr
L1e7848:
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #88]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #80]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2363392
	ldr	x0, [x8, #2640]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x20
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	add	x27, x27, #1
	ldr	x8, [sp, #104]
	cmp	x27, x8
	b.lo	L1e77e4
	add	x2, sp, #112
	add	x3, sp, #224
	ldr	x0, [sp, #56]
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #104]
	cbnz	x0, L1e778c
L1e794c:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	adrp	x8, #2363392
	ldr	x1, [x8, #176]  // sel placeMarks
	ldr	x0, [sp, #32]
	bl	imp_objc_msgSend
	ldur	x8, [x29, #-144]
	adrp	x9, #1986560
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1e79a8
	add	sp, sp, #384
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #144
	ret
L1e79a8:
	bl	imp___stack_chk_fail

// @function 1e79ac CLDColorPickerView -placeMarks v16@0:8
CLDColorPickerView_placeMarks_1e79ac:
	sub	sp, sp, #128
	stp	d15, d14, [sp, #16]
	stp	d13, d12, [sp, #32]
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	adrp	x8, #2371584
	ldrsw	x8, [x8, #440]
	ldr	x0, [x0, x8]
	adrp	x8, #2342912
	ldr	x20, [x8, #160]  // sel frame
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x8, #2371584
	ldrsw	x8, [x8, #424]
	ldr	x0, [x19, x8]
	adrp	x8, #2342912
	ldr	x1, [x8, #152]  // sel viewWithTag:
	mov	w2, #77
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	str	d0, [sp, #8]
	mov	v13.16b, v1.16b
	mov	v14.16b, v2.16b
	mov	v15.16b, v3.16b
	mov	x0, x21
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinX
	adrp	x8, #2371584
	ldrsw	x8, [x8, #412]
	ldr	d1, [x19, x8]
	fmul	d1, d10, d1
	fadd	d12, d0, d1
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinY
	adrp	x8, #2371584
	ldrsw	x8, [x8, #416]
	ldr	d1, [x19, x8]
	fmov	d2, #1.00000000
	fsub	d1, d2, d1
	fmul	d1, d11, d1
	fadd	d1, d0, d1
	adrp	x8, #2371584
	ldrsw	x8, [x8, #452]
	ldr	x0, [x19, x8]
	adrp	x8, #2342912
	ldr	x20, [x8, #200]  // sel setCenter:
	mov	x1, x20
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	ldr	d9, [sp, #8]
	mov	v0.16b, v9.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v15.16b
	bl	imp_CGRectGetMinX
	adrp	x8, #2371584
	ldrsw	x8, [x8, #408]
	ldr	d1, [x19, x8]
	fmul	d1, d14, d1
	fadd	d8, d0, d1
	mov	v0.16b, v9.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v15.16b
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	adrp	x8, #2371584
	ldrsw	x8, [x8, #460]
	ldr	x0, [x19, x8]
	mov	x1, x20
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	ldp	d13, d12, [sp, #32]
	ldp	d15, d14, [sp, #16]
	add	sp, sp, #128
	b	imp_objc_msgSend

// @function 1e7b3c CLDColorPickerView -layoutSubviews v16@0:8
CLDColorPickerView_layoutSubviews_1e7b3c:
	sub	sp, sp, #416
	stp	d13, d12, [sp, #272]
	stp	d11, d10, [sp, #288]
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x20, x0
	adrp	x8, #1986560
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	adrp	x8, #2367488
	ldr	x8, [x8, #1624]
	stp	x0, x8, [sp, #112]
	adrp	x8, #2342912
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	add	x0, sp, #112
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2338816
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	nop
	ldr	d0, #494296
	fmul	d0, d2, d0
	nop
	ldr	d1, #871364
	fmin	d8, d0, d1
	mov	x8, #-4591419820104220672
	fmov	d0, x8
	fadd	d10, d8, d0
	adrp	x8, #2371584
	ldrsw	x19, [x8, #428]
	ldr	x0, [x20, x19]
	adrp	x8, #2342912
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #9218868437227405311
	fmov	d1, x8
	str	x1, [sp, #24]
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	frintp	d11, d1
	ldr	x0, [x20, x19]
	adrp	x8, #2338816
	ldr	x21, [x8, #3120]  // sel setFrame:
	fmov	d9, #24.00000000
	mov	x1, x21
	mov	v0.16b, v9.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	fmov	d0, #16.00000000
	fadd	d0, d11, d0
	fadd	d11, d0, d9
	adrp	x8, #2371584
	ldrsw	x8, [x8, #432]
	ldr	x0, [x20, x8]
	mov	x8, #4633078116657397760
	fmov	d2, x8
	fmov	d12, #28.00000000
	mov	x1, x21
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x8, #-4588886545313824768
	fmov	d0, x8
	fadd	d2, d10, d0
	adrp	x8, #2371584
	ldrsw	x8, [x8, #436]
	ldr	x0, [x20, x8]
	mov	x8, #4636174341401214976
	fmov	d0, x8
	mov	x1, x21
	mov	v1.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x8, #4631107791820423168
	fmov	d0, x8
	fadd	d11, d11, d0
	adrp	x8, #2371584
	ldrsw	x19, [x8, #440]
	ldr	x0, [x20, x19]
	nop
	ldr	d3, #495712
	mov	x1, x21
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #1208320
	ldr	d0, [x8, #920]
	fadd	d11, d11, d0
	ldr	x0, [x20, x19]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2371584
	ldrsw	x8, [x8, #444]
	ldr	x0, [x20, x8]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x20, x19]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2371584
	ldrsw	x8, [x8, #448]
	ldr	x0, [x20, x8]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2371584
	ldrsw	x8, [x8, #424]
	str	x8, [sp, #16]
	ldr	x0, [x20, x8]
	adrp	x8, #2342912
	ldr	x1, [x8, #152]  // sel viewWithTag:
	mov	w2, #77
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	d3, #22.00000000
	mov	x1, x21
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x8, #4630544841867001856
	fmov	d0, x8
	fadd	d11, d11, d0
	str	x19, [sp, #8]
	mov	x0, x19
	str	x22, [sp, #32]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2371584
	ldrsw	x8, [x8, #456]
	ldr	x0, [x20, x8]
	mov	x1, x21
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	adrp	x8, #2371584
	ldrsw	x8, [x8, #464]
	str	x20, [sp, #40]
	ldr	x0, [x20, x8]
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #2338816
	ldr	x25, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #128
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1e7e7c
	mov	x26, x0
	adrp	x8, #1208320
	ldr	d0, [x8, #928]
	fadd	d0, d10, d0
	fmov	d1, #6.00000000
	fdiv	d0, d0, d1
	ldr	x8, [sp, #64]
	ldr	x22, [x8]
	mov	x23, #4629981891913580544
	fmov	d1, x23
	fadd	d10, d0, d1
	adrp	x20, #2342912
L1e7df8:
	mov	x19, #0
	ldr	x27, [x20, #256]
L1e7e00:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L1e7e18
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L1e7e18:
	ldr	x8, [sp, #56]
	ldr	x28, [x8, x19, lsl #3]
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	scvtf	d0, x0
	fmul	d0, d10, d0
	fadd	d0, d0, d9
	fmov	d2, x23
	mov	x0, x28
	mov	x1, x21
	mov	v1.16b, v11.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	add	x19, x19, #1
	cmp	x19, x26
	b.lo	L1e7e00
	add	x2, sp, #48
	add	x3, sp, #128
	mov	x0, x24
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L1e7df8
L1e7e7c:
	mov	x0, x24
	bl	imp_objc_release
	mov	x8, #4632796641680687104
	fmov	d0, x8
	fadd	d10, d11, d0
	adrp	x8, #2371584
	ldrsw	x19, [x8, #468]
	ldr	x22, [sp, #40]
	ldr	x0, [x22, x19]
	mov	x8, #4641240890982006784
	fmov	d12, x8
	mov	x8, #4630826316843712512
	fmov	d11, x8
	ldr	x23, [sp, #24]
	mov	x1, x23
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	frintp	d0, d0
	mov	x8, #4629700416936869888
	fmov	d1, x8
	fadd	d0, d0, d1
	mov	x8, #4636455816377925632
	fmov	d1, x8
	fmaxnm	d2, d0, d1
	fmov	d13, #-24.00000000
	fadd	d0, d8, d13
	fsub	d0, d0, d2
	ldr	x0, [x22, x19]
	mov	x1, x21
	mov	v1.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #2371584
	ldrsw	x20, [x8, #472]
	ldr	x0, [x22, x20]
	mov	x1, x23
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	frintp	d0, d0
	fadd	d9, d0, d9
	ldr	x0, [x22, x19]
	adrp	x8, #2342912
	ldr	x1, [x8, #160]  // sel frame
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinX
	fmov	d1, #-8.00000000
	fadd	d0, d0, d1
	fsub	d0, d0, d9
	ldr	x0, [x22, x20]
	mov	x1, x21
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x8, #4633641066610819072
	fmov	d0, x8
	fadd	d11, d10, d0
	adrp	x8, #2342912
	ldr	x1, [x8, #144]  // sel safeAreaInsets
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v2.16b
	mov	x0, x22
	ldr	x19, [sp, #32]
	mov	x1, x19
	bl	imp_objc_msgSend
	fsub	d0, d3, d9
	fsub	d10, d0, d10
	fadd	d0, d10, d13
	fcmp	d11, d0
	fcsel	d3, d11, d0, mi
	ldr	x20, [sp, #16]
	ldr	x0, [x22, x20]
	adrp	x8, #2347008
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	fmov	d1, #0.50000000
	fmul	d0, d2, d1
	fmul	d1, d10, d1
	fadd	d1, d9, d1
	ldr	x0, [x22, x20]
	adrp	x8, #2342912
	ldr	x1, [x8, #200]  // sel setCenter:
	bl	imp_objc_msgSend
	adrp	x8, #2347008
	ldr	x1, [x8, #1136]  // sel paint
	mov	x0, x22
	bl	imp_objc_msgSend
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #1982464
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1e804c
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	ldp	d11, d10, [sp, #288]
	ldp	d13, d12, [sp, #272]
	add	sp, sp, #416
	ret
L1e804c:
	bl	imp___stack_chk_fail

// @function 1e8050 CLDColorPickerView -drag: v24@0:8@16
CLDColorPickerView_drag__1e8050:
	stp	d11, d10, [sp, #-80]!
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2334720
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2338816
	ldr	x1, [x8, #1368]  // sel locationInView:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v8.16b, v1.16b
	adrp	x8, #2334720
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	fmov	d10, #1.00000000
	fmaxnm	d11, d2, d10
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2367488
	ldrsw	x8, [x8, #440]
	ldr	x8, [x20, x8]
	cmp	x21, x8
	b.eq	L1e810c
	fdiv	d0, d9, d11
	fmov	d1, xzr
	fmax	d0, d0, d1
	adrp	x8, #1204224
	ldr	d1, [x8, #936]
	fminnm	d0, d0, d1
	adrp	x8, #2367488
	add	x8, x8, #408
	b	L1e8144
L1e810c:
	fmaxnm	d0, d3, d10
	fdiv	d1, d9, d11
	fmov	d2, xzr
	fmax	d1, d1, d2
	fminnm	d1, d1, d10
	adrp	x8, #2367488
	ldrsw	x8, [x8, #412]
	str	d1, [x20, x8]
	fdiv	d0, d8, d0
	fmax	d0, d0, d2
	fminnm	d0, d0, d10
	fsub	d0, d10, d0
	adrp	x8, #2367488
	add	x8, x8, #416
L1e8144:
	ldrsw	x8, [x8]
	str	d0, [x20, x8]
	adrp	x8, #2338816
	ldr	x1, [x8, #1400]  // sel state
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.eq	L1e8190
	adrp	x8, #2359296
	ldr	x0, [x8, #3352]
	adrp	x8, #2334720
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2334720
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1e81bc
L1e8190:
	adrp	x8, #2359296
	ldr	x0, [x8, #2720]
	adrp	x8, #2334720
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2334720
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L1e81bc:
	adrp	x8, #2342912
	ldr	x1, [x8, #1136]  // sel paint
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #80
	b	imp_objc_release

// @function 1e81f0 CLDColorPickerView -ready: v24@0:8@16
CLDColorPickerView_ready__1e81f0:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #2334720
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2338816
	ldr	x1, [x8, #256]  // sel tag
	bl	imp_objc_msgSend
	adrp	x8, #1204224
	add	x8, x8, #952
	ldr	w21, [x8, x0, lsl #2]
	mov	x0, x20
	bl	imp_objc_release
	ubfx	w8, w21, #16, #8
	ucvtf	d0, w8
	nop
	ldr	d2, #494096
	fdiv	d0, d0, d2
	ubfx	w8, w21, #8, #8
	ucvtf	d1, w8
	fdiv	d1, d1, d2
	and	w8, w21, #0xff
	ucvtf	d3, w8
	adrp	x8, #2367488
	ldrsw	x8, [x8, #408]
	add	x0, x19, x8
	adrp	x8, #2367488
	ldrsw	x8, [x8, #412]
	add	x1, x19, x8
	adrp	x8, #2367488
	ldrsw	x8, [x8, #416]
	add	x2, x19, x8
	fdiv	d2, d3, d2
	bl	sub_1e6f54
	adrp	x8, #2359296
	ldr	x0, [x8, #2720]
	adrp	x8, #2334720
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2334720
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2359296
	ldr	x0, [x8, #2744]
	adrp	x8, #1982464
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #492388
	adr	x8, #68
	nop
	adrp	x9, #1982464
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #2338816
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	fmov	d0, #0.25000000
	add	x2, sp, #8
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 1e8334 CLDColorPickerView -present v16@0:8
CLDColorPickerView_present_1e8334:
	sub	sp, sp, #240
	stp	d9, d8, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x19, x0
	adrp	x8, #2338816
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	bl	imp_objc_msgSend
	adrp	x8, #2367488
	ldrsw	x8, [x8, #420]
	ldr	x0, [x19, x8]
	adrp	x8, #2338816
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2367488
	ldrsw	x21, [x8, #424]
	ldr	x0, [x19, x21]
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	nop
	ldr	d0, #492984
	sub	x8, x29, #96
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, x21]
	ldp	q0, q1, [x29, #-96]
	stp	q0, q1, [sp, #80]
	ldur	q0, [x29, #-64]
	str	q0, [sp, #112]
	adrp	x8, #2334720
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #80
	bl	imp_objc_msgSend
	adrp	x20, #2359296
	ldr	x0, [x20, #2744]
	adrp	x21, #1982464
	ldr	x21, [x21, #768]
	str	x21, [sp, #40]
	nop
	ldr	d8, #492124
	adr	x8, #156
	nop
	adrp	x22, #1982464
	add	x22, x22, #2368
	str	d8, [sp, #48]
	stp	x8, x22, [sp, #56]
	str	x19, [sp, #72]
	adrp	x8, #2338816
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	nop
	ldr	d0, #492320
	add	x2, sp, #40
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2744]
	str	x21, [sp]
	adr	x8, #196
	nop
	str	d8, [sp, #8]
	stp	x8, x22, [sp, #16]
	str	x19, [sp, #32]
	adrp	x8, #2334720
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	nop
	ldr	d0, #492004
	nop
	ldr	d2, #493436
	nop
	ldr	d3, #492292
	fmov	d1, xzr
	mov	x3, sp
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	d9, d8, [sp, #176]
	add	sp, sp, #240
	ret

// @function 1e8538 CLDColorPickerView -closeThen: v24@0:8@?16
CLDColorPickerView_closeThen__1e8538:
	sub	sp, sp, #144
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2367488
	ldrsw	x8, [x8, #476]
	ldrb	w9, [x20, x8]
	cbnz	w9, L1e861c
	mov	w9, #1
	strb	w9, [x20, x8]
	adrp	x8, #2338816
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2359296
	ldr	x21, [x8, #2744]
	adrp	x8, #1982464
	ldr	x8, [x8, #768]
	str	x8, [sp, #56]
	nop
	ldr	d0, #491680
	str	d0, [sp, #64]
	adr	x9, #144
	nop
	adrp	x10, #1982464
	add	x10, x10, #2368
	stp	x9, x10, [sp, #72]
	str	x20, [sp, #88]
	str	x8, [sp, #8]
	adr	x8, #284
	nop
	str	d0, [sp, #16]
	adrp	x9, #2048000
	add	x9, x9, #1248
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #48]
	adrp	x8, #2338816
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	nop
	ldr	d0, #491832
	fmov	d1, xzr
	add	x3, sp, #56
	add	x4, sp, #8
	mov	x0, x21
	mov	w2, #65536
	bl	imp_objc_msgSend
	ldr	x0, [sp, #48]
	bl	imp_objc_release
L1e861c:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	add	sp, sp, #144
	ret

// @function 1e8724 CLDColorPickerView -done v16@0:8
CLDColorPickerView_done_1e8724:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #2359296
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2338816
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2338816
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2359296
	ldr	x1, [x8, #184]  // sel color
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2342912
	ldr	x1, [x8, #1504]  // sel onPick
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1982464
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #491144
	str	d0, [sp, #8]
	adr	x8, #124
	nop
	adrp	x9, #1982464
	add	x9, x9, #2560
	stp	x8, x9, [sp, #16]
	stp	x0, x20, [sp, #32]
	adrp	x8, #2342912
	ldr	x22, [x8, #2064]  // sel closeThen:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x2, sp
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 1e8858 CLDColorPickerView -cancel v16@0:8
CLDColorPickerView_cancel_1e8858:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #2359296
	ldr	x1, [x8, #192]  // sel onCancel
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #1982464
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #490924
	adr	x8, #96
	nop
	adrp	x9, #2048000
	add	x9, x9, #2752
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	adrp	x8, #2342912
	ldr	x20, [x8, #2064]  // sel closeThen:
	bl	imp_objc_retain
	mov	x21, x0
	add	x2, sp, #8
	mov	x0, x19
	mov	x1, x20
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

// @function 1e8944 CLDColorPickerView -.cxx_destruct v16@0:8
CLDColorPickerView__cxx_destruct_1e8944:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2367488
	ldrsw	x8, [x8, #484]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2367488
	ldrsw	x8, [x8, #480]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2367488
	ldrsw	x8, [x8, #464]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2367488
	ldrsw	x8, [x8, #472]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2367488
	ldrsw	x8, [x8, #468]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2367488
	ldrsw	x8, [x8, #436]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2367488
	ldrsw	x8, [x8, #428]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2367488
	ldrsw	x8, [x8, #456]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2367488
	ldrsw	x8, [x8, #448]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2367488
	ldrsw	x8, [x8, #444]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2367488
	ldrsw	x8, [x8, #460]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2367488
	ldrsw	x8, [x8, #452]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2367488
	ldrsw	x8, [x8, #440]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2367488
	ldrsw	x8, [x8, #432]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2367488
	ldrsw	x8, [x8, #424]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2367488
	ldrsw	x8, [x8, #420]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
