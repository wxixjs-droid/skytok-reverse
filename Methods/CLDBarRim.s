// @function 10f9cc CLDBarRim -setPlain: v20@0:8B16
CLDBarRim_setPlain__10f9cc:
	sub	sp, sp, #144
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #2871296
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x8, #3252224
	ldrsw	x22, [x8, #3024]
	ldrb	w8, [x0, x22]
	adrp	x24, #3252224
	cmp	w8, w2
	b.ne	L10fa48
	ldrsw	x8, [x24, #3028]
	ldr	x0, [x19, x8]
	adrp	x8, #3235840
	ldr	x1, [x8, #2560]  // sel colors
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbnz	x21, L10fbc0
L10fa48:
	strb	w20, [x19, x22]
	adrp	x25, #3248128
	ldr	x0, [x25, #2696]
	cmp	w20, #0
	adrp	x8, #1757184
	ldr	d0, [x8, #1616]
	nop
	ldr	d1, [x8, #1624]
	fcsel	d1, d1, d0, ne
	adrp	x8, #3227648
	ldr	x21, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1757184
	ldr	d0, [x8, #1632]
	nop
	ldr	d2, [x8, #1640]
	fcsel	d10, d2, d0, ne
	nop
	ldr	d0, [x8, #1648]
	nop
	ldr	d2, [x8, #1656]
	fcsel	d9, d2, d0, ne
	adrp	x8, #1380352
	ldr	d0, [x8, #1568]
	adrp	x8, #1384448
	ldr	d2, [x8, #568]
	fcsel	d8, d2, d0, ne
	fmov	d11, #1.00000000
	mov	x1, x21
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #3223552
	ldr	x23, [x8, #3136]  // sel CGColor
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x0, [sp]
	ldr	x0, [x25, #2696]
	mov	x1, x21
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x0, [sp, #8]
	ldr	x0, [x25, #2696]
	mov	x1, x21
	mov	v0.16b, v11.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x0, [sp, #16]
	adrp	x8, #3248128
	ldr	x0, [x8, #2592]
	adrp	x8, #3223552
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldrsw	x8, [x24, #3028]
	ldr	x0, [x19, x8]
	adrp	x8, #3223552
	ldr	x1, [x8, #4064]  // sel setColors:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3252224
	ldrsw	x8, [x8, #3032]
	ldr	x0, [x19, x8]
	adrp	x8, #3227648
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
L10fbc0:
	ldr	x8, [sp, #24]
	adrp	x9, #2871296
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10fbfc
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	add	sp, sp, #144
	ret
L10fbfc:
	bl	imp___stack_chk_fail

// @function 10fc00 CLDBarRim -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDBarRim_initWithFrame__10fc00:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	adrp	x8, #2871296
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	adrp	x8, #3252224
	ldr	x8, [x8, #1456]
	stp	x0, x8, [sp]
	adrp	x8, #3223552
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L10fef8
	adrp	x8, #3227648
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3248128
	ldr	x0, [x8, #2832]
	adrp	x8, #3223552
	ldr	x20, [x8, #2984]  // sel layer
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3252224
	ldrsw	x26, [x8, #3028]
	ldr	x8, [x19, x26]
	str	x0, [x19, x26]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x26]
	adrp	x8, #3223552
	ldr	x1, [x8, #4072]  // sel setStartPoint:
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSend
	ldr	x0, [x19, x26]
	adrp	x8, #3223552
	ldr	x1, [x8, #4080]  // sel setEndPoint:
	fmov	d8, #1.00000000
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x27, #3248128
	ldr	x0, [x27, #2696]
	adrp	x8, #3227648
	ldr	x24, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1757184
	ldr	d1, [x8, #1616]
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #3223552
	ldr	x21, [x8, #3136]  // sel CGColor
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x0, [sp, #16]
	ldr	x0, [x27, #2696]
	adrp	x8, #1757184
	ldr	d1, [x8, #1632]
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x0, [sp, #24]
	ldr	x0, [x27, #2696]
	adrp	x8, #1757184
	ldr	d1, [x8, #1648]
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x0, [sp, #32]
	adrp	x8, #3248128
	ldr	x0, [x8, #2592]
	adrp	x8, #3223552
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #16
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x19, x26]
	adrp	x8, #3223552
	ldr	x1, [x8, #4064]  // sel setColors:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3248128
	ldr	x0, [x8, #3376]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3252224
	ldrsw	x23, [x8, #3032]
	ldr	x8, [x19, x23]
	str	x0, [x19, x23]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x27, #2696]
	adrp	x8, #3223552
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x23]
	adrp	x8, #3231744
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x27, #2696]
	adrp	x8, #3223552
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x23]
	adrp	x8, #3231744
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x23]
	adrp	x8, #3227648
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	adrp	x8, #1380352
	ldr	d0, [x8, #1568]
	bl	imp_objc_msgSend
	ldr	x2, [x19, x23]
	ldr	x0, [x19, x26]
	adrp	x8, #3227648
	ldr	x1, [x8, #4064]  // sel setMask:
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, x26]
	adrp	x8, #3227648
	ldr	x1, [x8]  // sel addSublayer:
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L10fef8:
	ldr	x8, [sp, #40]
	adrp	x9, #2871296
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10ff38
	mov	x0, x19
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #160
	ret
L10ff38:
	bl	imp___stack_chk_fail

// @function 10ff3c CLDBarRim -layoutSubviews v16@0:8
CLDBarRim_layoutSubviews_10ff3c:
	sub	sp, sp, #112
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	adrp	x8, #3252224
	ldr	x8, [x8, #1456]
	stp	x0, x8, [sp]
	adrp	x8, #3227648
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3248128
	ldr	x0, [x8, #2640]
	adrp	x8, #3231744
	ldr	x1, [x8, #976]  // sel hasNativeGlass
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3252224
	ldrsw	x20, [x8, #3028]
	ldr	x0, [x19, x20]
	adrp	x8, #3223552
	ldr	x1, [x8, #3160]  // sel setHidden:
	bl	imp_objc_msgSend
	adrp	x8, #3223552
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	adrp	x8, #3252224
	ldrsw	x8, [x8, #3036]
	add	x8, x19, x8
	ldp	d0, d1, [x8]
	fcmp	d2, d0
	fccmp	d3, d1, #0, eq
	b.eq	L1100f8
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	stp	d2, d3, [x8]
	adrp	x21, #3248128
	ldr	x0, [x21, #2856]
	adrp	x8, #3227648
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #3223552
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	adrp	x8, #3219456
	ldr	x20, [x8, #3120]  // sel setFrame:
	mov	x1, x20
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #3248128
	ldrsw	x22, [x8, #3032]
	ldr	x0, [x19, x22]
	mov	x1, x20
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	fmov	d0, #0.50000000
	fmul	d12, d11, d0
	adrp	x8, #3244032
	ldr	x20, [x8, #3200]
	adrp	x8, #1376256
	ldr	d4, [x8, #1576]
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	adrp	x8, #1376256
	ldr	d4, [x8, #4088]
	fadd	d4, d12, d4
	fmov	d5, xzr
	fmaxnm	d4, d4, d5
	adrp	x8, #3227648
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #3223552
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x22]
	adrp	x8, #3223552
	ldr	x1, [x8, #4056]  // sel setPath:
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21, #2856]
	adrp	x8, #3223552
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
L1100f8:
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	add	sp, sp, #112
	ret

// @function 110128 CLDBarRim -.cxx_destruct v16@0:8
CLDBarRim__cxx_destruct_110128:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3248128
	ldrsw	x8, [x8, #3032]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3248128
	ldrsw	x8, [x8, #3028]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
