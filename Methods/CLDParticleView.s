// @function 1ecf4 CLDParticleView +layerClass #16@0:8
CLDParticleView_class_layerClass_1ecf4:
	adrp	x8, #4235264
	ldr	x0, [x8, #3184]
	adrp	x8, #4210688
	ldr	x1, [x8, #2928]  // sel class
	b	imp_objc_msgSend

// @function 1ed08 CLDParticleView -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDParticleView_initWithFrame__1ed08:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #4239360
	ldr	x8, [x8, #1200]
	stp	x0, x8, [sp]
	adrp	x8, #4210688
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L1ee14
	adrp	x8, #4214784
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4235264
	ldr	x0, [x8, #2696]
	adrp	x8, #4210688
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4210688
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4210688
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3858432
	ldr	x8, [x8, #848]
	ldr	x2, [x8]
	adrp	x8, #4214784
	ldr	x1, [x8, #2016]  // sel setEmitterShape:
	bl	imp_objc_msgSend
	adrp	x8, #3858432
	ldr	x8, [x8, #856]
	ldr	x2, [x8]
	adrp	x8, #4214784
	ldr	x1, [x8, #2024]  // sel setEmitterMode:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3858432
	ldr	x8, [x8, #880]
	ldr	x2, [x8]
	adrp	x8, #4214784
	ldr	x1, [x8, #2032]  // sel setRenderMode:
	mov	x0, x20
	bl	imp_objc_msgSend
	bl	imp_CACurrentMediaTime
	adrp	x8, #4214784
	ldr	x1, [x8, #2040]  // sel setBeginTime:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1ee14:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 1ee28 CLDParticleView -setKind: v24@0:8q16
CLDParticleView_setKind__1ee28:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x21, x2
	mov	x19, x0
	adrp	x8, #4239360
	ldrsw	x8, [x8, #1848]
	str	x2, [x0, x8]
	adrp	x8, #4235264
	ldr	x0, [x8, #2784]
	adrp	x8, #4210688
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	sub	x8, x21, #1
	cmp	x8, #3
	b.hi	L1f3e4
	adrp	x9, #2367488
	add	x9, x9, #2064
	adr	x10, #16
	ldrb	w11, [x9, x8]
	add	x10, x10, x11, lsl #2
	br	x10
	adrp	x0, #3862528
	add	x0, x0, #48
	fmov	d0, #10.00000000
	mov	v1.16b, v0.16b
	bl	sub_2036c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3858432
	add	x0, x0, #4080
	mov	w8, #1107820544
	fmov	s1, w8
	adrp	x8, #2367488
	ldr	d2, [x8, #1616]
	fmov	s0, #4.50000000
	fmov	d3, xzr
	mov	x1, x21
	bl	sub_200e8
	mov	x29, x29
	b	L1f3b8
	adrp	x27, #4235264
	ldr	x0, [x27, #2696]
	adrp	x8, #4214784
	ldr	x21, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	adrp	x8, #2367488
	ldr	d0, [x8, #1864]
	nop
	ldr	d1, [x8, #1616]
	nop
	ldr	d2, [x8, #1792]
	fmov	d8, #1.00000000
	mov	x1, x21
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	sub_202e0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x22, #3858432
	add	x22, x22, #4080
	adrp	x8, #2367488
	ldr	s0, [x8, #2052]
	mov	w8, #1109393408
	fmov	s1, w8
	adrp	x8, #2367488
	ldr	d2, [x8, #1608]
	nop
	ldr	d3, [x8, #1984]
	mov	x0, x22
	mov	x1, x25
	bl	sub_200e8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4210688
	ldr	x23, [x8, #3936]  // sel addObject:
	mov	x0, x20
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x27, #2696]
	adrp	x8, #2367488
	ldr	d0, [x8, #1992]
	nop
	ldr	d1, [x8, #1664]
	nop
	ldr	d2, [x8, #1840]
	mov	x1, x21
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	sub_202e0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2367488
	ldr	s0, [x8, #2056]
	mov	w8, #1110441984
	fmov	s1, w8
	adrp	x8, #2363392
	ldr	d9, [x8, #1568]
	nop
	ldr	d3, [x8, #2000]
	mov	x0, x22
	mov	x1, x25
	mov	v2.16b, v9.16b
	bl	sub_200e8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x27, #2696]
	adrp	x8, #2363392
	ldr	d0, [x8, #1904]
	nop
	ldr	d1, [x8, #2008]
	fmov	d2, #0.25000000
	mov	x1, x21
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_202e0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w8, #1108869120
	fmov	s1, w8
	fmov	s0, #0.50000000
	mov	x0, x22
	mov	x1, x24
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	sub_200e8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	b	L1f3d8
	adrp	x0, #3858432
	add	x0, x0, #160
	fmov	d0, #2.00000000
	fmov	d1, #14.00000000
	bl	sub_2036c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3854336
	add	x0, x0, #4080
	mov	w8, #1137836032
	fmov	s1, w8
	fmov	s0, #22.00000000
	fmov	d2, #1.00000000
	fmov	d3, xzr
	mov	x1, x22
	bl	sub_200e8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4210688
	ldr	x1, [x8, #2176]  // sel setEmissionRange:
	fmov	d0, xzr
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #4210688
	ldr	x1, [x8, #2160]  // sel setVelocityRange:
	mov	x8, #4633641066610819072
	fmov	d0, x8
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #4210688
	ldr	x1, [x8, #2088]  // sel setLifetime:
	fmov	s0, #3.00000000
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #4210688
	ldr	x1, [x8, #2216]  // sel setAlphaSpeed:
	fmov	s0, wzr
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #4210688
	ldr	x1, [x8, #2192]  // sel setScaleRange:
	adrp	x8, #2363392
	ldr	d0, [x8, #1792]
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	b	L1f3dc
	adrp	x0, #3956736  // str "particles"
	add	x0, x0, #2272
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4210688
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	adrp	x2, #3956736  // str "own.png"
	add	x2, x2, #2304
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4231168
	ldr	x0, [x8, #2776]
	adrp	x8, #4206592
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4210688
	ldr	x21, [x8, #2000]  // sel path
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4210688
	ldr	x1, [x8, #480]  // sel attributesOfItemAtPath:error:
	mov	x0, x25
	mov	x2, x26
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4210688
	ldr	x1, [x8, #488]  // sel fileModificationDate
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x25, #4268032
	ldr	x8, [x25, #3448]
	cbz	x8, L1f2c4
	adrp	x8, #4268032
	ldr	x2, [x8, #3456]
	adrp	x8, #4210688
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x0, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1f338
L1f2c4:
	adrp	x0, #4268032
	add	x0, x0, #3456
	mov	x1, x24
	bl	imp_objc_storeStrong
	cbz	x23, L1f328
	adrp	x8, #4231168
	ldr	x24, [x8, #2664]
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4206592
	ldr	x1, [x8, #3840]  // sel imageWithContentsOfFile:
	mov	x0, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x25, #3448]
	str	x0, [x25, #3448]
	mov	x0, x8
	bl	imp_objc_release
	b	L1f330
L1f328:
	ldr	x21, [x25, #3448]
	str	xzr, [x25, #3448]
L1f330:
	mov	x0, x21
	bl	imp_objc_release
L1f338:
	ldr	x0, [x25, #3448]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x21, L1f3dc
	adrp	x8, #4210688
	ldr	x22, [x8, #696]  // sel size
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d8, d1
	fcsel	d0, d1, d8, mi
	fmov	d1, #16.00000000
	fdiv	d2, d1, d0
	adrp	x0, #3854336
	add	x0, x0, #4080
	adrp	x8, #2363392
	ldr	s0, [x8, #2048]
	mov	w8, #1109393408
	fmov	s1, w8
	adrp	x8, #2363392
	ldr	d3, [x8, #1624]
	mov	x1, x21
	bl	sub_200e8
	mov	x29, x29
L1f3b8:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4206592
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
L1f3d8:
	bl	imp_objc_release
L1f3dc:
	mov	x0, x21
	bl	imp_objc_release
L1f3e4:
	adrp	x8, #4206592
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4210688
	ldr	x1, [x8, #2048]  // sel setEmitterCells:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4210688
	ldr	x1, [x8, #2056]  // sel applyTuning
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	b	imp_objc_msgSend

// @function 1f44c CLDParticleView -applyTuning v16@0:8
CLDParticleView_applyTuning_1f44c:
	stp	d11, d10, [sp, #-64]!
	stp	d9, d8, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #4206592
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #3956736  // str "particles.density"
	add	x0, x0, #2336
	fmov	d0, #0.25000000
	bl	sub_1f544
	mov	v8.16b, v0.16b
	adrp	x0, #3956736  // str "particles.speed"
	add	x0, x0, #2368
	adrp	x8, #2363392
	ldr	d0, [x8, #1880]
	bl	sub_1f544
	mov	v9.16b, v0.16b
	adrp	x8, #4231168
	ldr	x0, [x8, #2568]
	adrp	x8, #4206592
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4210688
	ldr	x1, [x8, #2064]  // sel perfMode
	bl	imp_objc_msgSend
	cmp	w0, #0
	fmov	d10, #1.00000000
	fmov	d0, #0.50000000
	fcsel	d0, d0, d10, ne
	fmul	d0, d8, d0
	fcvt	s0, d0
	adrp	x8, #4210688
	ldr	x1, [x8, #2072]  // sel setBirthRate:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	fcvt	s0, d9
	adrp	x8, #4210688
	ldr	x1, [x8, #2080]  // sel setVelocity:
	mov	x0, x19
	bl	imp_objc_msgSend
	fdiv	d0, d10, d9
	fcvt	s0, d0
	adrp	x8, #4210688
	ldr	x1, [x8, #2088]  // sel setLifetime:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #64
	b	imp_objc_release

// @function 1f61c CLDParticleView -layoutSubviews v16@0:8
CLDParticleView_layoutSubviews_1f61c:
	sub	sp, sp, #64
	stp	d9, d8, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #4235264
	ldr	x8, [x8, #1200]
	stp	x0, x8, [sp]
	adrp	x8, #4210688
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4206592
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4206592
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	bl	imp_CGRectGetMidX
	adrp	x8, #4210688
	ldr	x1, [x8, #2096]  // sel setEmitterPosition:
	fmov	d1, #-12.00000000
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2363392
	ldr	d0, [x8, #2016]
	fmul	d0, d8, d0
	adrp	x8, #4210688
	ldr	x1, [x8, #2104]  // sel setEmitterSize:
	fmov	d1, #1.00000000
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #64
	ret
