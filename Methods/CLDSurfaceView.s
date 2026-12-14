// @function 49df4 CLDSurfaceView -initWithRadius: @24@0:8d16
CLDSurfaceView_initWithRadius__49df4:
	sub	sp, sp, #208
	stp	d9, d8, [sp, #96]
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	v8.16b, v0.16b
	adrp	x8, #3682304
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #88]
	adrp	x8, #4063232
	ldr	x8, [x8, #1272]
	stp	x0, x8, [sp, #40]
	adrp	x8, #4034560
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #3682304
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	add	x0, sp, #40
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L4a134
	adrp	x8, #4063232
	ldrsw	x8, [x8, #2040]
	str	d8, [x19, x8]
	adrp	x8, #4063232
	ldrsw	x8, [x8, #2044]
	mov	x9, #-1
	str	x9, [x19, x8]
	adrp	x8, #4059136
	ldr	x0, [x8, #2744]
	bl	imp_objc_alloc_init
	adrp	x8, #4063232
	ldrsw	x21, [x8, #2048]
	ldr	x8, [x19, x21]
	str	x0, [x19, x21]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4059136
	ldr	x0, [x8, #2696]
	adrp	x8, #4034560
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, x21]
	adrp	x8, #4034560
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	adrp	x8, #4034560
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x19, x21]
	adrp	x8, #4034560
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4059136
	ldr	x8, [x8, #2712]
	str	x8, [sp, #8]
	ldr	x0, [x19, x21]
	adrp	x8, #4034560
	ldr	x20, [x8, #3328]  // sel topAnchor
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #32]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #24]
	adrp	x8, #4034560
	ldr	x27, [x8, #3392]  // sel constraintEqualToAnchor:
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	str	x0, [sp, #56]
	ldr	x0, [x19, x21]
	adrp	x8, #4034560
	ldr	x20, [x8, #3352]  // sel bottomAnchor
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	mov	x1, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #64]
	ldr	x0, [x19, x21]
	adrp	x8, #4034560
	ldr	x20, [x8, #3344]  // sel leadingAnchor
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	mov	x1, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #72]
	ldr	x0, [x19, x21]
	adrp	x8, #4030464
	ldr	x22, [x8, #3360]  // sel trailingAnchor
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #80]
	adrp	x8, #4055040
	ldr	x0, [x8, #2592]
	adrp	x8, #4030464
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #56
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #8]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	adrp	x8, #4038656
	ldr	x1, [x8, #832]  // sel applyTheme
	mov	x0, x19
	bl	imp_objc_msgSend
L4a134:
	ldr	x8, [sp, #88]
	adrp	x9, #3678208
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L4a174
	mov	x0, x19
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #208
	ret
L4a174:
	bl	imp___stack_chk_fail

// @function 4a178 CLDSurfaceView -setRadius: v24@0:8d16
CLDSurfaceView_setRadius__4a178:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4059136
	ldrsw	x8, [x8, #2040]
	str	d0, [x0, x8]
	adrp	x8, #4038656
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	bl	imp_objc_msgSend
	adrp	x8, #4038656
	ldr	x1, [x8, #832]  // sel applyTheme
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 4a1b8 CLDSurfaceView -setElevated: v20@0:8B16
CLDSurfaceView_setElevated__4a1b8:
	adrp	x8, #4059136
	ldrsw	x8, [x8, #2052]
	strb	w2, [x0, x8]
	adrp	x8, #4038656
	ldr	x1, [x8, #832]  // sel applyTheme
	b	imp_objc_msgSend

// @function 4a1d0 CLDSurfaceView -setLight: v20@0:8B16
CLDSurfaceView_setLight__4a1d0:
	adrp	x8, #4059136
	ldrsw	x8, [x8, #2056]
	strb	w2, [x0, x8]
	adrp	x8, #4038656
	ldr	x1, [x8, #832]  // sel applyTheme
	b	imp_objc_msgSend

// @function 4a1e8 CLDSurfaceView -setBare: v20@0:8B16
CLDSurfaceView_setBare__4a1e8:
	adrp	x8, #4059136
	ldrsw	x8, [x8, #2060]
	strb	w2, [x0, x8]
	adrp	x8, #4038656
	ldr	x1, [x8, #832]  // sel applyTheme
	b	imp_objc_msgSend

// @function 4a200 CLDSurfaceView -dropGlass v16@0:8
CLDSurfaceView_dropGlass_4a200:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4059136
	ldrsw	x21, [x8, #2064]
	ldr	x0, [x0, x21]
	adrp	x8, #4034560
	ldr	x20, [x8, #1248]  // sel removeFromSuperview
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	str	xzr, [x19, x21]
	bl	imp_objc_release
	adrp	x8, #4059136
	ldrsw	x22, [x8, #2068]
	ldr	x0, [x19, x22]
	adrp	x8, #4038656
	ldr	x21, [x8, #192]  // sel removeFromSuperlayer
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	str	xzr, [x19, x22]
	bl	imp_objc_release
	adrp	x8, #4059136
	ldrsw	x22, [x8, #2072]
	ldr	x0, [x19, x22]
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	str	xzr, [x19, x22]
	bl	imp_objc_release
	adrp	x8, #4059136
	ldrsw	x20, [x8, #2076]
	ldr	x0, [x19, x20]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	str	xzr, [x19, x20]
	bl	imp_objc_release
	adrp	x8, #4059136
	ldrsw	x8, [x8, #2080]
	ldr	x0, [x19, x8]
	str	xzr, [x19, x8]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 4a2c4 CLDSurfaceView -shownRadius d16@0:8
CLDSurfaceView_shownRadius_4a2c4:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #4055040
	ldr	x0, [x8, #2640]
	adrp	x8, #4030464
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4059136
	ldrsw	x8, [x8, #2040]
	ldr	d0, [x19, x8]
	cmp	x21, #1
	b.ne	L4a368
	fmov	d1, #10.00000000
	fadd	d1, d0, d1
	fcmp	d0, #0.0
	fmov	d0, xzr
	fcsel	d8, d1, d0, gt
	adrp	x8, #4030464
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	fmov	d0, #0.50000000
	fmul	d0, d3, d0
	fcmp	d8, d0
	fcsel	d0, d8, d0, mi
	fmov	d1, #1.00000000
	fcmp	d3, d1
	fcsel	d0, d0, d8, gt
L4a368:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret

// @function 4a37c CLDSurfaceView -applyTheme v16@0:8
CLDSurfaceView_applyTheme_4a37c:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	adrp	x8, #4055040
	ldr	x0, [x8, #2640]
	adrp	x8, #4030464
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #4038656
	ldr	x23, [x8, #992]  // sel shownRadius
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #4030464
	ldr	x22, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4030464
	ldr	x24, [x8, #2992]  // sel setCornerRadius:
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3678208
	ldr	x8, [x8, #840]
	ldr	x25, [x8]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4030464
	ldr	x26, [x8, #3000]  // sel setCornerCurve:
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x27, x20
	bl	imp_objc_release
	cmp	x20, #1
	b.ne	L4a698
	adrp	x8, #4059136
	ldrsw	x8, [x8, #2056]
	ldrb	w8, [x19, x8]
	cbz	w8, L4a988
	adrp	x8, #4059136
	ldrsw	x20, [x8, #2072]
	ldr	x0, [x19, x20]
	adrp	x8, #4034560
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	str	xzr, [x19, x20]
	bl	imp_objc_release
	adrp	x8, #4055040
	ldr	x0, [x8, #2696]
	adrp	x8, #4030464
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	fmov	s0, wzr
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x8, #4607182418800017408
	str	x8, [sp, #24]
	adrp	x8, #4030464
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1800]  // sel getWhite:alpha:
	add	x2, sp, #24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	d8, [sp, #24]
	adrp	x8, #4059136
	ldrsw	x20, [x8, #2068]
	ldr	x0, [x19, x20]
	adrp	x8, #4038656
	ldr	x22, [x8, #192]  // sel removeFromSuperlayer
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	str	xzr, [x19, x20]
	bl	imp_objc_release
	adrp	x8, #4059136
	ldrsw	x8, [x8, #2064]
	add	x20, x19, x8
	ldr	x0, [x20]
	cbnz	x0, L4a610
	adrp	x8, #4055040
	ldr	x0, [x8, #3512]
	bl	imp_objc_alloc
	adrp	x8, #4038656
	ldr	x1, [x8, #1008]  // sel initWithGroup:
	adrp	x2, #3796992  // str "cld.menu.glass"
	add	x2, x2, #1472
	bl	imp_objc_msgSend
	ldr	x8, [x20]
	str	x0, [x20]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x2, [x20]
	adrp	x8, #4038656
	ldr	x1, [x8, #1016]  // sel insertSubview:atIndex:
	mov	x0, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	ldr	x0, [x20]
L4a610:
	fmov	d0, #0.50000000
	fcmp	d8, d0
	cset	w21, mi
	adrp	x8, #4038656
	ldr	x1, [x8, #1024]  // sel setLightUI:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2191360
	add	x8, x8, #16
	ldr	d0, [x8, w21, uxtw #3]
	ldr	x0, [x20]
	adrp	x8, #4038656
	ldr	x1, [x8, #1032]  // sel setTintAlpha:
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x0, [x20]
	adrp	x8, #4038656
	ldr	x1, [x8, #1040]  // sel setRadius:
	bl	imp_objc_msgSend
	adrp	x8, #4059136
	ldrsw	x20, [x8, #2076]
	ldr	x0, [x19, x20]
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	str	xzr, [x19, x20]
	bl	imp_objc_release
	adrp	x8, #4059136
	ldrsw	x8, [x8, #2080]
	ldr	x0, [x19, x8]
	str	xzr, [x19, x8]
	b	L4af78
L4a698:
	adrp	x8, #4038656
	ldr	x1, [x8, #1000]  // sel dropGlass
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x27, #2
	b.ne	L4a8e0
	adrp	x8, #4030464
	ldr	x1, [x8, #3208]  // sel surface
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4055040
	ldr	x0, [x8, #3368]
	adrp	x8, #4034560
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1968]  // sel scale
	bl	imp_objc_msgSend
	fmov	d1, #1.00000000
	fdiv	d0, d1, d0
	fmov	d1, #1.50000000
	fmul	d8, d0, d1
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4034560
	ldr	x1, [x8, #2392]  // sel hairline
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #4030464
	ldr	x23, [x8, #3136]  // sel CGColor
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4059136
	ldrsw	x20, [x8, #2052]
	ldrb	w8, [x19, x20]
	cmp	w8, #0
	adrp	x8, #2191360
	ldr	s0, [x8]
	fmov	s1, wzr
	fcsel	s8, s1, s0, eq
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldrb	w8, [x19, x20]
	cbz	w8, L4af7c
	adrp	x8, #4055040
	ldr	x0, [x8, #2696]
	adrp	x8, #4030464
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	fmov	d0, #10.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	fmov	d1, #4.00000000
	b	L4af6c
L4a8e0:
	adrp	x8, #4059136
	ldrsw	x8, [x8, #2060]
	ldrb	w8, [x19, x8]
	cbz	w8, L4abe8
	adrp	x8, #4055040
	ldr	x0, [x8, #2696]
	adrp	x8, #4030464
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	fmov	s0, wzr
	bl	imp_objc_msgSend
	b	L4af74
L4a988:
	str	x28, [sp, #16]
	adrp	x8, #4059136
	ldrsw	x20, [x8, #2068]
	ldr	x0, [x19, x20]
	adrp	x8, #4038656
	ldr	x21, [x8, #192]  // sel removeFromSuperlayer
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	str	xzr, [x19, x20]
	bl	imp_objc_release
	adrp	x8, #4055040
	ldr	x0, [x8, #2696]
	adrp	x8, #4030464
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #4059136
	ldrsw	x28, [x8, #2072]
	ldr	x8, [x19, x28]
	cbnz	x8, L4ab14
	adrp	x8, #4055040
	ldr	x0, [x8, #3520]
	bl	imp_objc_alloc
	mov	x20, x27
	mov	x27, x0
	adrp	x8, #4055040
	ldr	x0, [x8, #2640]
	adrp	x8, #4038656
	ldr	x1, [x8, #1048]  // sel glassEffectTint:clear:interactive:
	mov	x2, #0
	mov	w3, #0
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x21, [sp]
	mov	x21, x0
	adrp	x8, #4038656
	ldr	x1, [x8, #1056]  // sel initWithEffect:
	mov	x0, x27
	mov	x27, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x8, [x19, x28]
	str	x0, [x19, x28]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, x28]
	adrp	x8, #4034560
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x28]
	adrp	x8, #4030464
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x28]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x21, [sp]
	bl	imp_objc_release
	ldr	x2, [x19, x28]
	adrp	x8, #4038656
	ldr	x1, [x8, #1016]  // sel insertSubview:atIndex:
	mov	x0, x19
	mov	x3, #0
	bl	imp_objc_msgSend
L4ab14:
	adrp	x8, #4059136
	ldrsw	x20, [x8, #2076]
	ldr	x0, [x19, x20]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	str	xzr, [x19, x20]
	bl	imp_objc_release
	adrp	x8, #4059136
	ldrsw	x8, [x8, #2080]
	ldr	x0, [x19, x8]
	str	xzr, [x19, x8]
	bl	imp_objc_release
	mov	x8, #4607182418800017408
	str	x8, [sp, #24]
	adrp	x8, #4030464
	ldr	x1, [x8, #3064]  // sel textPrimary
	ldr	x0, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1800]  // sel getWhite:alpha:
	add	x2, sp, #24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4059136
	ldrsw	x20, [x8, #2052]
	ldrb	w8, [x19, x20]
	str	x27, [sp, #8]
	cbz	w8, L4ad6c
	ldr	d0, [sp, #24]
	fmov	d1, #0.50000000
	fcmp	d0, d1
	cset	w8, mi
	adrp	x9, #4055040
	ldr	x0, [x9, #2696]
	adrp	x9, #2191360
	add	x9, x9, #32
	ldr	d0, [x9, w8, uxtw #3]
	adrp	x9, #2191360
	add	x9, x9, #48
	ldr	d1, [x9, w8, uxtw #3]
	adrp	x8, #4034560
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	L4ad70
L4abe8:
	adrp	x8, #4030464
	ldr	x1, [x8, #3208]  // sel surface
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4059136
	ldrsw	x20, [x8, #2052]
	ldrb	w8, [x19, x20]
	cmp	w8, #0
	adrp	x8, #2187264
	ldr	s0, [x8, #2416]
	fmov	s1, wzr
	fcsel	s8, s1, s0, eq
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldrb	w8, [x19, x20]
	cbz	w8, L4af7c
	adrp	x8, #4055040
	ldr	x0, [x8, #2696]
	adrp	x8, #4030464
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	fmov	d0, #16.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	fmov	d1, #8.00000000
	b	L4af6c
L4ad6c:
	mov	x25, #0
L4ad70:
	adrp	x21, #4055040
	ldr	x0, [x19, x28]
	adrp	x8, #4038656
	ldr	x26, [x8, #1064]  // sel effect
	mov	x1, x26
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cmp	x25, x0
	b.eq	L4ae0c
	adrp	x8, #4034560
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x0, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L4ae0c
	ldr	x0, [x21, #2640]
	adrp	x8, #4038656
	ldr	x1, [x8, #1048]  // sel glassEffectTint:clear:interactive:
	mov	x2, x25
	mov	w3, #0
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, x28]
	adrp	x8, #4038656
	ldr	x1, [x8, #1072]  // sel setEffect:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, x28]
	mov	x1, x26
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L4ae0c:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	ldr	x0, [x19, x28]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldrb	w8, [x19, x20]
	cmp	w8, #0
	adrp	x8, #2191360
	ldr	s0, [x8, #4]
	fmov	s1, wzr
	fcsel	s8, s1, s0, eq
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldrb	w8, [x19, x20]
	ldp	x27, x28, [sp, #8]
	cbz	w8, L4af7c
	adrp	x8, #4055040
	ldr	x0, [x8, #2696]
	adrp	x8, #4030464
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	fmov	d0, #22.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	fmov	d1, #10.00000000
L4af6c:
	fmov	d0, xzr
	bl	imp_objc_msgSend
L4af74:
	mov	x0, x21
L4af78:
	bl	imp_objc_release
L4af7c:
	adrp	x8, #4059136
	ldrsw	x8, [x8, #2044]
	str	x27, [x19, x8]
	adrp	x8, #4038656
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #144
	ret

// @function 4afc4 CLDSurfaceView -layoutSubviews v16@0:8
CLDSurfaceView_layoutSubviews_4afc4:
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
	adrp	x8, #4059136
	ldr	x8, [x8, #1272]
	stp	x0, x8, [sp]
	adrp	x8, #4030464
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4055040
	ldrsw	x8, [x8, #2044]
	ldr	x22, [x19, x8]
	adrp	x8, #4050944
	ldr	x0, [x8, #2640]
	adrp	x8, #4026368
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x22, x21
	b.eq	L4b06c
	adrp	x8, #4034560
	ldr	x1, [x8, #832]  // sel applyTheme
	mov	x0, x19
	bl	imp_objc_msgSend
L4b06c:
	adrp	x8, #4034560
	ldr	x1, [x8, #992]  // sel shownRadius
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #4026368
	ldr	x20, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1080]  // sel cornerRadius
	bl	imp_objc_msgSend
	fabd	d9, d0, d8
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2183168
	ldr	d13, [x8, #1912]
	fcmp	d9, d13
	adrp	x24, #4055040
	adrp	x23, #4055040
	b.le	L4b148
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4026368
	ldr	x22, [x8, #2992]  // sel setCornerRadius:
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldrsw	x8, [x24, #2072]
	ldr	x0, [x19, x8]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldrsw	x8, [x23, #2068]
	ldr	x0, [x19, x8]
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
L4b148:
	adrp	x8, #4055040
	ldrsw	x8, [x8, #2064]
	add	x22, x19, x8
	ldr	x0, [x22]
	adrp	x27, #4026368
	cbz	x0, L4b200
	adrp	x8, #4030464
	ldr	x1, [x8, #160]  // sel frame
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	ldr	x21, [x27, #3008]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectEqualToRect
	cbnz	w0, L4b1d0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x22]
	adrp	x8, #4026368
	ldr	x1, [x8, #3120]  // sel setFrame:
	bl	imp_objc_msgSend
L4b1d0:
	ldr	x0, [x22]
	adrp	x8, #4034560
	ldr	x1, [x8, #1088]  // sel radius
	bl	imp_objc_msgSend
	fabd	d0, d0, d8
	fcmp	d0, d13
	b.le	L4b200
	ldr	x0, [x22]
	adrp	x8, #4034560
	ldr	x1, [x8, #1040]  // sel setRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
L4b200:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1096]  // sel shadowOpacity
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	fcmp	s9, #0.0
	b.le	L4b2b8
	adrp	x8, #4050944
	ldr	x21, [x8, #3200]
	ldr	x1, [x27, #3008]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4034560
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	x0, x21
	mov	v4.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #1104]  // sel setShadowPath:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L4b2b8:
	ldrsw	x21, [x23, #2068]
	ldr	x8, [x19, x21]
	adrp	x20, #4050944
	adrp	x9, #4030464
	adrp	x10, #4030464
	adrp	x22, #4055040
	adrp	x23, #4055040
	adrp	x28, #2183168
	adrp	x25, #2187264
	adrp	x26, #4030464
	cbz	x8, L4b404
	ldr	x0, [x20, #2856]
	ldr	x1, [x9, #216]
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	adrp	x8, #4030464
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x20, [x27, #3008]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	adrp	x8, #4026368
	ldr	x21, [x8, #3120]  // sel setFrame:
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	ldrsw	x8, [x22, #2076]
	ldr	x0, [x19, x8]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x26, x27
	mov	x27, x24
	ldrsw	x24, [x23, #2080]
	ldr	x0, [x19, x24]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4050944
	ldr	x21, [x8, #3200]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	d4, [x28, #1624]
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	ldr	d4, [x25, #64]
	fadd	d4, d8, d4
	fmov	d5, xzr
	fmaxnm	d4, d4, d5
	adrp	x8, #4034560
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x24]
	mov	x24, x27
	mov	x27, x26
	adrp	x8, #4030464
	ldr	x1, [x8, #4056]  // sel setPath:
	bl	imp_objc_msgSend
	mov	x0, x20
	adrp	x20, #4050944
	adrp	x26, #4030464
	bl	imp_objc_release
	ldr	x0, [x20, #2856]
	ldr	x1, [x26, #248]
	bl	imp_objc_msgSend
	adrp	x10, #4030464
	adrp	x9, #4030464
L4b404:
	ldrsw	x24, [x24, #2072]
	ldr	x8, [x19, x24]
	cbz	x8, L4b534
	mov	x28, x10
	mov	x25, x20
	ldr	x20, [x27, #3008]
	mov	x0, x19
	mov	x1, x20
	mov	x27, x9
	bl	imp_objc_msgSend
	ldr	x0, [x19, x24]
	adrp	x8, #4026368
	ldr	x21, [x8, #3120]  // sel setFrame:
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x25, #2856]
	ldr	x1, [x27, #216]
	bl	imp_objc_msgSend
	ldr	x0, [x25, #2856]
	ldr	x1, [x28, #224]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	ldrsw	x8, [x22, #2076]
	ldr	x0, [x19, x8]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	ldrsw	x23, [x23, #2080]
	ldr	x0, [x19, x23]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4050944
	ldr	x21, [x8, #3200]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2183168
	ldr	d4, [x8, #1624]
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	adrp	x8, #2187264
	ldr	d4, [x8, #64]
	fadd	d4, d8, d4
	fmov	d5, xzr
	fmaxnm	d4, d4, d5
	adrp	x8, #4034560
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x23]
	adrp	x8, #4030464
	ldr	x1, [x8, #4056]  // sel setPath:
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, #2856]
	ldr	x1, [x26, #248]
	bl	imp_objc_msgSend
	ldr	x2, [x19, x24]
	adrp	x8, #4034560
	ldr	x1, [x8, #1112]  // sel sendSubviewToBack:
	mov	x0, x19
	bl	imp_objc_msgSend
L4b534:
	adrp	x8, #4055040
	ldrsw	x8, [x8, #2048]
	ldr	x2, [x19, x8]
	adrp	x8, #4030464
	ldr	x1, [x8, #1848]  // sel bringSubviewToFront:
	mov	x0, x19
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

// @function 4b5cc CLDSurfaceView -.cxx_destruct v16@0:8
CLDSurfaceView__cxx_destruct_4b5cc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4055040
	ldrsw	x8, [x8, #2080]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4055040
	ldrsw	x8, [x8, #2076]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4055040
	ldrsw	x8, [x8, #2064]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4055040
	ldrsw	x8, [x8, #2068]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4055040
	ldrsw	x8, [x8, #2072]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4055040
	ldrsw	x8, [x8, #2048]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
