// @function 1ee6a0 CLDPanelRow -init @16@0:8
CLDPanelRow_init_1ee6a0:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #2338816
	ldr	x8, [x8, #1640]
	stp	x0, x8, [sp]
	adrp	x8, #2310144
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #1957888
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L1ee794
	adrp	x8, #2334720
	ldr	x0, [x8, #3376]
	adrp	x8, #2310144
	ldr	x20, [x8, #2984]  // sel layer
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2342912
	ldrsw	x21, [x8, #604]
	ldr	x8, [x19, x21]
	str	x0, [x19, x21]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, x21]
	adrp	x8, #2318336
	ldr	x1, [x8, #216]  // sel insertSublayer:atIndex:
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2334720
	ldr	x3, [x8, #400]  // sel down
	adrp	x8, #2314240
	ldr	x20, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x19
	mov	x1, x20
	mov	x2, x19
	mov	w4, #1
	bl	imp_objc_msgSend
	adrp	x8, #2334720
	ldr	x3, [x8, #408]  // sel up
	mov	x0, x19
	mov	x1, x20
	mov	x2, x19
	mov	w4, #448
	bl	imp_objc_msgSend
L1ee794:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 1ee7ac CLDPanelRow -layoutSubviews v16@0:8
CLDPanelRow_layoutSubviews_1ee7ac:
	sub	sp, sp, #144
	stp	d15, d14, [sp, #32]
	stp	d13, d12, [sp, #48]
	stp	d11, d10, [sp, #64]
	stp	d9, d8, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	adrp	x8, #2338816
	ldr	x8, [x8, #1640]
	stp	x0, x8, [sp, #16]
	adrp	x8, #2314240
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	add	x0, sp, #16
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2310144
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2342912
	ldrsw	x22, [x8, #604]
	ldr	x0, [x19, x22]
	adrp	x8, #2310144
	ldr	x1, [x8, #3120]  // sel setFrame:
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	v12.16b, v2.16b
	mov	v13.16b, v3.16b
	adrp	x8, #2342912
	ldrsw	x8, [x8, #608]
	ldr	d8, [x19, x8]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d9, #0.50000000
	fmul	d0, d3, d9
	fcmp	d8, d0
	fcsel	d0, d8, d0, mi
	str	d0, [sp, #8]
	adrp	x8, #2342912
	ldrsw	x8, [x8, #612]
	ldr	d14, [x19, x8]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmul	d0, d3, d9
	fcmp	d14, d0
	fcsel	d9, d14, d0, mi
	adrp	x8, #2334720
	ldr	x0, [x8, #3200]
	adrp	x8, #2314240
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMinX
	mov	v8.16b, v0.16b
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMaxX
	mov	v15.16b, v0.16b
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMinY
	mov	v14.16b, v0.16b
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMaxY
	mov	v10.16b, v0.16b
	ldr	d11, [sp, #8]
	fadd	d0, d11, d8
	str	d0, [sp]
	adrp	x8, #2314240
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	mov	x0, x20
	mov	v1.16b, v14.16b
	bl	imp_objc_msgSend
	fsub	d0, d15, d11
	fadd	d12, d11, d14
	adrp	x8, #2318336
	ldr	x21, [x8, #80]  // sel addArcWithCenter:radius:startAngle:endAngle:clockwise:
	nop
	ldr	d3, #466284
	fmov	d4, xzr
	mov	x0, x20
	mov	x1, x21
	mov	v1.16b, v12.16b
	mov	v2.16b, v11.16b
	mov	w2, #1
	bl	imp_objc_msgSend
	fsub	d0, d15, d9
	fsub	d10, d10, d9
	nop
	ldr	d13, #466848
	fmov	d3, xzr
	mov	x0, x20
	mov	x1, x21
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v4.16b, v13.16b
	mov	w2, #1
	bl	imp_objc_msgSend
	fadd	d0, d8, d9
	nop
	ldr	d14, #466524
	mov	x0, x20
	mov	x1, x21
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v13.16b
	mov	v4.16b, v14.16b
	mov	w2, #1
	bl	imp_objc_msgSend
	nop
	ldr	d4, #466772
	mov	x0, x20
	mov	x1, x21
	ldr	d0, [sp]
	mov	v1.16b, v12.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v14.16b
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2318336
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #2314240
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x22]
	adrp	x8, #2314240
	ldr	x1, [x8, #4056]  // sel setPath:
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2342912
	ldrsw	x8, [x8, #616]
	ldr	x0, [x19, x8]
	adrp	x8, #2310144
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x22]
	adrp	x8, #2318336
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	ldp	d13, d12, [sp, #48]
	ldp	d15, d14, [sp, #32]
	add	sp, sp, #144
	ret

// @function 1eea74 CLDPanelRow -down v16@0:8
CLDPanelRow_down_1eea74:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #2342912
	ldrsw	x8, [x8, #616]
	ldr	x20, [x0, x8]
	adrp	x8, #2334720
	ldr	x0, [x8, #2640]
	adrp	x8, #2310144
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2310144
	ldr	x1, [x8, #3064]  // sel textPrimary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	nop
	ldr	d0, #465888
	mov	x0, x20
	mov	x1, x22
	bl	sub_1eeb3c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #2310144
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2342912
	ldrsw	x8, [x8, #604]
	ldr	x0, [x19, x8]
	adrp	x8, #2318336
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1eec38 CLDPanelRow -up v16@0:8
CLDPanelRow_up_1eec38:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2342912
	ldrsw	x8, [x8, #616]
	ldr	x0, [x0, x8]
	adrp	x8, #2310144
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2342912
	ldrsw	x8, [x8, #604]
	ldr	x0, [x19, x8]
	adrp	x8, #2318336
	ldr	x1, [x8, #824]  // sel setFillColor:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 1eec94 CLDPanelRow -setTop: v24@0:8d16
CLDPanelRow_setTop__1eec94:
	adrp	x8, #2342912
	ldrsw	x8, [x8, #608]
	str	d0, [x0, x8]
	ret

// @function 1eecb4 CLDPanelRow -setBottom: v24@0:8d16
CLDPanelRow_setBottom__1eecb4:
	adrp	x8, #2342912
	ldrsw	x8, [x8, #612]
	str	d0, [x0, x8]
	ret

// @function 1eed24 CLDPanelRow -.cxx_destruct v16@0:8
CLDPanelRow__cxx_destruct_1eed24:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2342912
	ldrsw	x8, [x8, #620]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #616]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #604]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
