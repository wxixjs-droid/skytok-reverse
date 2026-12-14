// @function 66930 CLDBadgeArrangeView -initWithDefs:frame: @56@0:8@16{CGRect={CGPoint=dd}{CGSize=dd}}24
CLDBadgeArrangeView_initWithDefs_frame__66930:
	sub	sp, sp, #208
	stp	d11, d10, [sp, #80]
	stp	d9, d8, [sp, #96]
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v0.16b
	mov	x19, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3944448
	ldr	x8, [x8, #1376]
	stp	x19, x8, [sp, #64]
	adrp	x8, #3915776
	ldr	x19, [x8, #2952]  // sel initWithFrame:
	add	x0, sp, #64
	mov	x1, x19
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSendSuper2
	mov	x20, x0
	cbz	x0, L6701c
	adrp	x8, #3919872
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3944448
	ldrsw	x9, [x8, #2464]
	ldr	x8, [x20, x9]
	str	x0, [x20, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3940352
	ldr	x0, [x8, #2640]
	adrp	x8, #3915776
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x21, [sp, #48]
	mov	x21, x0
	adrp	x8, #3915776
	ldr	x22, [x8, #3024]  // sel setAutoresizingMask:
	mov	x0, x20
	mov	x1, x22
	mov	w2, #18
	bl	imp_objc_msgSend
	adrp	x24, #3940352
	ldr	x0, [x24, #2744]
	bl	imp_objc_alloc
	mov	x23, x0
	adrp	x8, #3915776
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3944448
	ldrsw	x23, [x8, #2468]
	ldr	x8, [x20, x23]
	str	x0, [x20, x23]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3923968
	ldr	x1, [x8, #2696]  // sel autoresizingMask
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x20, x23]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #3940352
	ldr	x0, [x8, #2696]
	adrp	x8, #3919872
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2072576
	ldr	d1, [x8, #1656]
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, x23]
	adrp	x8, #3915776
	ldr	x25, [x8, #2976]  // sel setBackgroundColor:
	mov	x1, x25
	str	x25, [sp, #8]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [x20, x23]
	adrp	x8, #3940352
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	adrp	x8, #3923968
	ldr	x3, [x8, #448]  // sel close
	str	x3, [sp, #40]
	adrp	x8, #3919872
	ldr	x1, [x8, #3880]  // sel initWithTarget:action:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #3919872
	ldr	x1, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x2, [x20, x23]
	adrp	x8, #3915776
	ldr	x23, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x0, [x24, #2744]
	adrp	x8, #3915776
	ldr	x19, [x8, #3184]  // sel new
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3944448
	ldrsw	x24, [x8, #2472]
	ldr	x8, [x20, x24]
	str	x0, [x20, x24]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3915776
	ldr	x1, [x8, #3208]  // sel surface
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x20, x24]
	mov	x1, x25
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x20, x24]
	adrp	x8, #3915776
	ldr	x25, [x8, #2984]  // sel layer
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3915776
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	str	x1, [sp, #32]
	fmov	d0, #28.00000000
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3563520
	ldr	x8, [x8, #840]
	ldr	x22, [x8]
	str	x22, [sp, #24]
	ldr	x0, [x20, x24]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3915776
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	str	x1, [sp, #16]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x20, x24]
	adrp	x8, #3915776
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x2, [x20, x24]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #3940352
	ldr	x0, [x8, #2656]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x27, x0
	adrp	x0, #3682304  // str "\u041f\u043e\u0440\u044f\u0434\u043e\u043a \u0438 \u043f\u043e\u043a\u0430\u0437"
	add	x0, x0, #3072
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3915776
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x27
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3563520
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #3915776
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	fmov	d8, #24.00000000
	mov	x0, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3915776
	ldr	x26, [x8, #3056]  // sel setFont:
	mov	x0, x27
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #3915776
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3915776
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #3915776
	ldr	x1, [x8, #3120]  // sel setFrame:
	adrp	x8, #2072576
	ldr	d2, [x8, #1832]
	fmov	d3, #30.00000000
	mov	x0, x27
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x20, x24]
	mov	x1, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	adrp	x8, #3940352
	ldr	x0, [x8, #2824]
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3944448
	ldrsw	x22, [x8, #2476]
	ldr	x8, [x20, x22]
	str	x0, [x20, x22]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x24]
	ldr	x2, [x20, x22]
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #3940352
	ldr	x0, [x8, #3040]
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3944448
	ldrsw	x19, [x8, #2480]
	ldr	x8, [x20, x19]
	str	x0, [x20, x19]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x19]
	adrp	x8, #3919872
	ldr	x1, [x8, #1144]  // sel setAxis:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x20, x19]
	adrp	x8, #3919872
	ldr	x1, [x8, #1152]  // sel setSpacing:
	fmov	d0, #4.00000000
	bl	imp_objc_msgSend
	ldr	x0, [x20, x22]
	ldr	x2, [x20, x19]
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #3940352
	ldr	x0, [x8, #2848]
	adrp	x8, #3919872
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #3661824  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3919872
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x19
	mov	x2, x28
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #3563520
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	adrp	x8, #3915776
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #15.00000000
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3919872
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #3915776
	ldr	x22, [x8, #3096]  // sel accentBright
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x19
	ldr	x1, [sp, #8]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	str	xzr, [sp, #56]
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3919872
	ldr	x1, [x8, #1800]  // sel getWhite:alpha:
	add	x2, sp, #56
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	d0, [sp, #56]
	adrp	x8, #3915776
	add	x8, x8, #4008
	adrp	x9, #3919872
	add	x9, x9, #104
	adrp	x10, #3940352
	ldr	x0, [x10, #2696]
	adrp	x10, #2072576
	ldr	d1, [x10, #1624]
	fcmp	d0, d1
	csel	x8, x8, x9, gt
	ldr	x1, [x8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3919872
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x19
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	fmov	d0, #22.00000000
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldp	x1, x2, [sp, #16]
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3915776
	ldr	x1, [x8, #4000]  // sel setTag:
	mov	x0, x19
	mov	w2, #77
	bl	imp_objc_msgSend
	adrp	x8, #3919872
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x19
	mov	x2, x20
	ldr	x3, [sp, #40]
	mov	w4, #64
	bl	imp_objc_msgSend
	ldr	x0, [x20, x24]
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #3919872
	ldr	x1, [x8, #2264]  // sel fill
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	ldr	x21, [sp, #48]
	bl	imp_objc_release
L6701c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	ldp	d11, d10, [sp, #80]
	add	sp, sp, #208
	ret

// @function 67050 CLDBadgeArrangeView -arrow:tag:enabled: @36@0:8@16q24B32
CLDBadgeArrangeView_arrow_tag_enabled__67050:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x22, x4
	mov	x21, x3
	mov	x19, x0
	adrp	x8, #3936256
	ldr	x20, [x8, #2848]
	adrp	x8, #3915776
	ldr	x23, [x8, #48]  // sel buttonWithType:
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3936256
	ldr	x23, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	adrp	x8, #3915776
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #15.00000000
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3915776
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	mov	x0, x23
	mov	x2, x24
	mov	x3, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3915776
	ldr	x1, [x8, #1688]  // sel setImage:forState:
	mov	x0, x20
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3936256
	ldr	x0, [x8, #2640]
	adrp	x8, #3911680
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3911680
	ldr	x1, [x8, #3064]  // sel textPrimary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3911680
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3915776
	ldr	x1, [x8, #2744]  // sel setEnabled:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	cmp	w22, #0
	adrp	x8, #2068480
	ldr	d0, [x8, #1880]
	fmov	d1, #1.00000000
	fcsel	d0, d1, d0, ne
	adrp	x8, #3915776
	ldr	x1, [x8, #32]  // sel setAlpha:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3911680
	ldr	x1, [x8, #4000]  // sel setTag:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #3911680
	ldr	x1, [x8, #3400]  // sel widthAnchor
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3911680
	ldr	x22, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4630826316843712512
	fmov	d0, x8
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3915776
	ldr	x24, [x8, #1184]  // sel setActive:
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3911680
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x8, #4631389266797133824
	fmov	d0, x8
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3919872
	ldr	x3, [x8, #2704]  // sel move:
	adrp	x8, #3915776
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x20
	mov	x2, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 672cc CLDBadgeArrangeView -fill v16@0:8
CLDBadgeArrangeView_fill_672cc:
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
	sub	sp, sp, #624
	mov	x19, x0
	adrp	x8, #3559424
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	adrp	x8, #3936256
	ldr	x0, [x8, #2640]
	adrp	x8, #3911680
	ldr	x27, [x8, #2720]  // sel shared
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #368]
	stp	q0, q0, [sp, #400]
	adrp	x8, #3940352
	ldrsw	x8, [x8, #2480]
	mov	x28, x8
	str	x19, [sp, #296]
	ldr	x0, [x19, x8]
	adrp	x8, #3919872
	ldr	x1, [x8, #2024]  // sel arrangedSubviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3911680
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #368
	add	x3, sp, #480
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L673f4
	mov	x23, x0
	ldr	x8, [sp, #384]
	ldr	x19, [x8]
	adrp	x21, #3915776
L67398:
	mov	x25, #0
	ldr	x24, [x21, #1248]
L673a0:
	ldr	x8, [sp, #384]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L673b8
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L673b8:
	ldr	x8, [sp, #376]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x24
	bl	imp_objc_msgSend
	add	x25, x25, #1
	cmp	x25, x23
	b.lo	L673a0
	add	x2, sp, #368
	add	x3, sp, #480
	mov	x0, x20
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L67398
L673f4:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3940352
	ldrsw	x21, [x8, #2464]
	ldr	x8, [sp, #296]
	add	x19, x8, x21
	ldr	x0, [x19]
	adrp	x20, #3911680
	ldr	x25, [x20, #3520]  // sel count
	mov	x1, x25
	bl	imp_objc_msgSend
	stp	x27, x26, [sp, #280]
	cbz	x0, L67abc
	mov	x23, x28
	mov	x11, #0
	adrp	x8, #3911680
	ldr	x9, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x8, [x8, #2952]
	stp	x8, x9, [sp, #248]
	adrp	x8, #3911680
	ldr	x9, [x8, #2768]  // sel arrayWithObjects:count:
	adrp	x8, #3915776
	ldr	x10, [x8, #3464]  // sel applyBadges:
	nop
	ldr	x8, [x8, #40]
	stp	x8, x10, [sp, #232]
	adrp	x8, #3911680
	ldr	x10, [x8, #3400]  // sel widthAnchor
	nop
	ldr	x8, [x8, #3376]
	stp	x8, x10, [sp, #216]
	adrp	x8, #3915776
	ldr	x8, [x8, #1184]  // sel setActive:
	stp	x8, x9, [sp, #344]
	adrp	x8, #3911680
	ldr	x8, [x8, #3368]  // sel heightAnchor
	str	x8, [sp, #336]
	adrp	x8, #3911680
	ldr	x9, [x8, #3184]  // sel new
	adrp	x8, #3915776
	ldr	x8, [x8, #2504]  // sel title
	stp	x8, x9, [sp, #200]
	adrp	x8, #3911680
	ldr	x8, [x8, #3192]  // sel setText:
	str	x8, [sp, #192]
	adrp	x8, #3559424
	ldr	x8, [x8, #536]
	ldr	d8, [x8]
	adrp	x8, #3911680
	ldr	x9, [x8, #3232]  // sel bodyFontOfSize:weight:
	nop
	ldr	x8, [x8, #3056]
	stp	x8, x9, [sp, #176]
	adrp	x8, #3911680
	ldr	x9, [x8, #3064]  // sel textPrimary
	nop
	ldr	x8, [x8, #3072]
	stp	x8, x9, [sp, #160]
	adrp	x8, #3911680
	ldr	x9, [x8, #3312]  // sel setNumberOfLines:
	adrp	x8, #3919872
	ldr	x8, [x8, #1808]  // sel setContentHuggingPriority:forAxis:
	stp	x8, x9, [sp, #144]
	adrp	x8, #3915776
	ldr	x9, [x8, #2464]  // sel bid
	adrp	x8, #3919872
	ldr	x8, [x8, #2712]  // sel isBadgeHidden:
	stp	x8, x9, [sp, #128]
	adrp	x8, #3915776
	ldr	x9, [x8, #2696]  // sel setOn:
	adrp	x8, #3911680
	ldr	x8, [x8, #3096]  // sel accentBright
	stp	x8, x9, [sp, #112]
	adrp	x8, #3915776
	ldr	x9, [x8, #2688]  // sel setOnTintColor:
	adrp	x8, #3911680
	ldr	x8, [x8, #4000]  // sel setTag:
	stp	x8, x9, [sp, #96]
	adrp	x8, #3911680
	adrp	x9, #3919872
	adrp	x10, #3915776
	fmov	d9, #28.00000000
	fmov	d10, #16.00000000
	fmov	d11, #8.00000000
	fmov	d12, #14.00000000
	ldr	x12, [x8, #3624]
	ldr	x8, [x9, #2720]
	stp	x8, x12, [sp, #80]
	ldr	x9, [x10, #80]
	adrp	x8, #3919872
	ldr	x8, [x8, #2728]  // sel arrow:tag:enabled:
	stp	x8, x9, [sp, #64]
	adrp	x8, #3915776
	ldr	x9, [x8, #1136]  // sel initWithArrangedSubviews:
	nop
	ldr	x8, [x8, #1152]
	stp	x8, x9, [sp, #48]
	adrp	x8, #3915776
	ldr	x9, [x8, #1160]  // sel setAlignment:
	nop
	ldr	x8, [x8, #1168]
	stp	x8, x9, [sp, #32]
	adrp	x8, #3919872
	ldr	x9, [x8, #1816]  // sel constraintGreaterThanOrEqualToConstant:
	nop
	ldr	x8, [x8, #2112]
	stp	x8, x9, [sp, #16]
	ldr	x8, [x20, #3520]
	str	x8, [sp, #8]
	mov	w27, #1
	stp	x28, x21, [sp, #264]
L675b4:
	str	x25, [sp, #320]
	str	x11, [sp, #360]
	ldr	x0, [x19]
	ldr	x1, [sp, #256]
	mov	x2, x11
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3936256
	ldr	x0, [x8, #3288]
	bl	imp_objc_alloc
	fmov	d0, xzr
	fmov	d1, xzr
	ldr	x1, [sp, #248]
	mov	v2.16b, v9.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x25, x0
	str	x23, [sp, #472]
	adrp	x8, #3936256
	ldr	x0, [x8, #2592]
	add	x2, sp, #472
	ldr	x1, [sp, #352]
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	ldr	x1, [sp, #240]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	ldr	x1, [sp, #232]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	str	x25, [sp, #328]
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x21, [sp, #216]
	mov	x1, x21
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x24, [sp, #344]
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3936256
	ldr	x0, [x8, #2656]
	ldr	x21, [sp, #208]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x23
	ldr	x22, [sp, #200]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	ldr	x1, [sp, #192]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x24, [sp, #288]
	mov	x0, x24
	ldr	x1, [sp, #184]
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	ldr	x1, [sp, #176]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	ldr	x1, [sp, #160]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	ldr	x1, [sp, #152]
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	w8, #1132068864
	fmov	s0, w8
	mov	x0, x25
	mov	x26, x19
	mov	x19, x25
	str	x25, [sp, #304]
	ldr	x1, [sp, #144]
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3936256
	ldr	x0, [x8, #3232]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3936256
	ldr	x0, [x8, #2928]
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x25, x23
	str	x23, [sp, #312]
	mov	x0, x23
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	ldr	x1, [sp, #128]
	mov	x2, x23
	bl	imp_objc_msgSend
	eor	w2, w0, #0x1
	mov	x0, x20
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	ldr	x1, [sp, #104]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldr	x1, [sp, #96]
	ldr	x2, [sp, #360]
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	ldr	x1, [sp, #88]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x1, x3, [sp, #72]
	ldr	x24, [sp, #296]
	mov	x2, x24
	mov	w4, #4096
	bl	imp_objc_msgSend
	adrp	x8, #3936256
	ldr	x0, [x8, #3040]
	bl	imp_objc_alloc
	mov	x21, x0
	ldr	x28, [sp, #328]
	stp	x28, x19, [sp, #432]
	sub	x3, x27, #1
	ldr	x8, [sp, #360]
	cmp	x8, #0
	cset	w4, ne
	mov	x0, x24
	ldr	x22, [sp, #64]
	mov	x1, x22
	adrp	x2, #3678208  // str "chevron.up"
	add	x2, x2, #3104
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #448]
	ldr	x8, [sp, #360]
	add	x8, x8, #1
	str	x8, [sp, #360]
	ldr	x0, [x26]
	ldr	x1, [sp, #320]
	bl	imp_objc_msgSend
	ldr	x8, [sp, #360]
	cmp	x8, x0
	cset	w4, lo
	mov	x0, x24
	mov	x1, x22
	adrp	x2, #3678208  // str "chevron.down"
	add	x2, x2, #1600
	mov	x3, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stp	x0, x20, [sp, #456]
	adrp	x8, #3936256
	ldr	x0, [x8, #2592]
	add	x2, sp, #432
	ldr	x1, [sp, #352]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x21
	ldr	x1, [sp, #56]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldr	x23, [sp, #264]
	bl	imp_objc_release
	mov	x0, x25
	ldr	x1, [sp, #48]
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #40]
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #32]
	mov	v0.16b, v12.16b
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x8, #4632515166703976448
	fmov	d0, x8
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #344]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x21, [sp, #272]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x24, x23]
	ldr	x1, [sp, #16]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #304]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #312]
	bl	imp_objc_release
	add	x19, x24, x21
	ldr	x0, [x19]
	ldr	x25, [sp, #8]
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	x11, [sp, #360]
	add	x27, x27, #2
	cmp	x11, x0
	b.lo	L675b4
L67abc:
	adrp	x8, #3919872
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	ldr	x0, [sp, #296]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #3559424
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L67b18
	add	sp, sp, #624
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
L67b18:
	bl	imp___stack_chk_fail

// @function 67b1c CLDBadgeArrangeView -move: v24@0:8@16
CLDBadgeArrangeView_move__67b1c:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x22, x2
	mov	x19, x0
	adrp	x8, #3915776
	ldr	x23, [x8, #256]  // sel tag
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	lsr	x20, x0, #1
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	tst	x22, #0x1
	mov	x8, #-1
	cneg	x24, x8, ne
	adrp	x8, #3940352
	ldrsw	x23, [x8, #2464]
	ldr	x0, [x19, x23]
	adrp	x8, #3911680
	ldr	x22, [x8, #3520]  // sel count
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x20, x0
	b.hs	L67c58
	ldr	x0, [x19, x23]
	add	x21, x24, x21, lsr #1
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x21, x0
	b.hs	L67c58
	ldr	x0, [x19, x23]
	adrp	x8, #3919872
	ldr	x1, [x8, #2736]  // sel exchangeObjectAtIndex:withObjectAtIndex:
	mov	x2, x20
	mov	x3, x21
	bl	imp_objc_msgSend
	adrp	x8, #3936256
	ldr	x0, [x8, #2720]
	adrp	x8, #3911680
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3911680
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3936256
	ldr	x0, [x8, #2744]
	adrp	x8, #3559424
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2068480
	ldr	d0, [x8, #1600]
	adr	x8, #76
	nop
	adrp	x9, #3559424
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #3915776
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	adrp	x8, #2068480
	ldr	d0, [x8, #1792]
	add	x2, sp, #8
	bl	imp_objc_msgSend
L67c58:
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret

// @function 67ca8 CLDBadgeArrangeView -toggled: v24@0:8@16
CLDBadgeArrangeView_toggled__67ca8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3915776
	ldr	x21, [x8, #256]  // sel tag
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #3940352
	ldrsw	x23, [x8, #2464]
	ldr	x0, [x20, x23]
	adrp	x8, #3911680
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.hs	L67da8
	adrp	x8, #3936256
	ldr	x0, [x8, #2928]
	adrp	x8, #3911680
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x20, [x20, x23]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3911680
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3915776
	ldr	x1, [x8, #2464]  // sel bid
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3915776
	ldr	x1, [x8, #2792]  // sel isOn
	mov	x0, x19
	bl	imp_objc_msgSend
	eor	w3, w0, #0x1
	adrp	x8, #3919872
	ldr	x1, [x8, #2744]  // sel setBadge:hidden:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L67da8:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 67dc0 CLDBadgeArrangeView -layoutSubviews v16@0:8
CLDBadgeArrangeView_layoutSubviews_67dc0:
	sub	sp, sp, #160
	stp	d15, d14, [sp, #32]
	stp	d13, d12, [sp, #48]
	stp	d11, d10, [sp, #64]
	stp	d9, d8, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x19, x0
	adrp	x8, #3940352
	ldr	x8, [x8, #1376]
	stp	x0, x8, [sp, #16]
	adrp	x8, #3915776
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	add	x0, sp, #16
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3911680
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x8, #-4591419820104220672
	fmov	d10, x8
	fadd	d0, d2, d10
	adrp	x8, #2072576
	ldr	d1, [x8, #112]
	fminnm	d8, d0, d1
	mov	x8, #-4593671619917905920
	fmov	d0, x8
	adrp	x8, #3940352
	ldrsw	x21, [x8, #2480]
	ldr	x0, [x19, x21]
	fadd	d9, d8, d0
	adrp	x8, #3559424
	ldr	x8, [x8, #624]
	ldr	d1, [x8, #8]
	adrp	x8, #3915776
	ldr	x1, [x8, #1200]  // sel systemLayoutSizeFittingSize:withHorizontalFittingPriority:verticalFittingPriority:
	mov	w8, #1148846080
	fmov	s2, w8
	mov	w8, #1112014848
	fmov	s3, w8
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	v11.16b, v1.16b
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2068480
	ldr	d0, [x8, #1568]
	fmul	d0, d3, d0
	fmov	d1, #-24.00000000
	fadd	d0, d0, d1
	fmov	d1, #-30.00000000
	fadd	d0, d0, d1
	fmov	d1, #-12.00000000
	fadd	d0, d0, d1
	fadd	d0, d0, d10
	mov	x8, #-4592545720011063296
	fmov	d1, x8
	fadd	d0, d0, d1
	mov	x8, #4638144666238189568
	fmov	d1, x8
	fmaxnm	d0, d0, d1
	fcmp	d11, d0
	fcsel	d13, d11, d0, mi
	adrp	x8, #2072576
	ldr	d14, [x8, #296]
	fadd	d0, d13, d14
	fmov	d1, #16.00000000
	fadd	d0, d0, d1
	mov	x8, #4631952216750555136
	fmov	d1, x8
	str	d1, [sp, #8]
	fadd	d0, d0, d1
	fmov	d1, #20.00000000
	fadd	d12, d0, d1
	adrp	x8, #3940352
	ldrsw	x22, [x8, #2472]
	ldr	x0, [x19, x22]
	adrp	x8, #3919872
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v8.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v15.16b, v0.16b
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	ldr	x0, [x19, x22]
	adrp	x8, #3915776
	ldr	x1, [x8, #200]  // sel setCenter:
	mov	v0.16b, v15.16b
	bl	imp_objc_msgSend
	adrp	x8, #3940352
	ldrsw	x23, [x8, #2476]
	ldr	x0, [x19, x23]
	adrp	x8, #3911680
	ldr	x20, [x8, #3120]  // sel setFrame:
	mov	x1, x20
	fmov	d0, #16.00000000
	mov	v1.16b, v14.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v13.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x1, x20
	mov	v2.16b, v9.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	adrp	x8, #3915776
	ldr	x1, [x8, #176]  // sel setContentSize:
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	fmov	d0, #-20.00000000
	fadd	d0, d12, d0
	fadd	d9, d0, d10
	fadd	d8, d8, d10
	ldr	x0, [x19, x22]
	adrp	x8, #3915776
	ldr	x1, [x8, #152]  // sel viewWithTag:
	mov	w2, #77
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	d0, #24.00000000
	mov	x1, x20
	mov	v1.16b, v9.16b
	mov	v2.16b, v8.16b
	ldr	d3, [sp, #8]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	ldp	d13, d12, [sp, #48]
	ldp	d15, d14, [sp, #32]
	add	sp, sp, #160
	ret

// @function 68038 CLDBadgeArrangeView -present v16@0:8
CLDBadgeArrangeView_present_68038:
	sub	sp, sp, #240
	stp	d9, d8, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x19, x0
	adrp	x8, #3936256
	ldrsw	x8, [x8, #2468]
	ldr	x0, [x0, x8]
	adrp	x8, #3911680
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3936256
	ldrsw	x21, [x8, #2472]
	ldr	x0, [x19, x21]
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2064384
	ldr	d0, [x8, #1672]
	sub	x8, x29, #96
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, x21]
	ldp	q0, q1, [x29, #-96]
	stp	q0, q1, [sp, #80]
	ldur	q0, [x29, #-64]
	str	q0, [sp, #112]
	adrp	x8, #3907584
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #80
	bl	imp_objc_msgSend
	adrp	x20, #3932160
	ldr	x0, [x20, #2744]
	adrp	x21, #3555328
	ldr	x21, [x21, #768]
	str	x21, [sp, #40]
	adrp	x8, #2064384
	ldr	d8, [x8, #1600]
	adr	x8, #156
	nop
	adrp	x22, #3555328
	add	x22, x22, #2368
	str	d8, [sp, #48]
	stp	x8, x22, [sp, #56]
	str	x19, [sp, #72]
	adrp	x8, #3911680
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	adrp	x8, #2064384
	ldr	d0, [x8, #3144]
	add	x2, sp, #40
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2744]
	str	x21, [sp]
	adr	x8, #196
	nop
	str	d8, [sp, #8]
	stp	x8, x22, [sp, #16]
	str	x19, [sp, #32]
	adrp	x8, #3907584
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2064384
	ldr	d0, [x8, #2296]
	nop
	ldr	d2, [x8, #3016]
	nop
	ldr	d3, [x8, #1880]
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

// @function 68230 CLDBadgeArrangeView -close v16@0:8
CLDBadgeArrangeView_close_68230:
	sub	sp, sp, #416
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x19, x0
	adrp	x8, #3555328
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3932160
	ldr	x0, [x8, #2784]
	adrp	x8, #3907584
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	adrp	x8, #3936256
	ldrsw	x8, [x8, #2464]
	str	x19, [sp, #8]
	ldr	x0, [x19, x8]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3907584
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L68360
	mov	x23, x0
	ldr	x8, [sp, #128]
	ldr	x27, [x8]
	adrp	x19, #3907584
L682d8:
	mov	x28, #0
	adrp	x8, #3911680
	ldr	x24, [x8, #2464]  // sel bid
	ldr	x25, [x19, #3936]
L682e8:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L68300
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L68300:
	ldr	x8, [sp, #120]
	ldr	x0, [x8, x28, lsl #3]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x20
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x28, x23
	b.lo	L682e8
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L682d8
L68360:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3915776
	ldr	x1, [x8, #2752]  // sel onClose
	ldr	x19, [sp, #8]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3915776
	ldr	x1, [x8, #2760]  // sel setOnClose:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3932160
	ldr	x22, [x8, #2744]
	adrp	x8, #3555328
	ldr	x8, [x8, #768]
	str	x8, [sp, #72]
	adrp	x9, #2064384
	ldr	d0, [x9, #1600]
	str	d0, [sp, #80]
	adr	x9, #212
	nop
	adrp	x10, #3555328
	add	x10, x10, #2368
	stp	x9, x10, [sp, #88]
	str	x19, [sp, #104]
	str	x8, [sp, #16]
	str	d0, [sp, #24]
	adr	x8, #348
	nop
	adrp	x9, #3620864
	add	x9, x9, #2800
	stp	x8, x9, [sp, #32]
	stp	x19, x21, [sp, #48]
	str	x20, [sp, #64]
	adrp	x8, #3911680
	ldr	x19, [x8, #1256]  // sel animateWithDuration:animations:completion:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2064384
	ldr	d0, [x8, #1840]
	add	x2, sp, #72
	add	x3, sp, #16
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3555328
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L6848c
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	add	sp, sp, #416
	ret
L6848c:
	bl	imp___stack_chk_fail

// @function 68580 CLDBadgeArrangeView -accessibilityPerformEscape B16@0:8
CLDBadgeArrangeView_accessibilityPerformEscape_68580:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3915776
	ldr	x1, [x8, #448]  // sel close
	bl	imp_objc_msgSend
	mov	w0, #1
	ldp	x29, x30, [sp], #16
	ret

// @function 685bc CLDBadgeArrangeView -.cxx_destruct v16@0:8
CLDBadgeArrangeView__cxx_destruct_685bc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3936256
	ldrsw	x8, [x8, #2484]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3936256
	ldrsw	x8, [x8, #2476]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3936256
	ldrsw	x8, [x8, #2480]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3936256
	ldrsw	x8, [x8, #2472]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3936256
	ldrsw	x8, [x8, #2468]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3936256
	ldrsw	x8, [x8, #2464]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
