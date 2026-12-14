// @function 21d2f0 CLDOrderChipCell -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDOrderChipCell_initWithFrame__21d2f0:
	sub	sp, sp, #112
	stp	d9, d8, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	v8.16b, v2.16b
	adrp	x8, #2146304
	ldr	x8, [x8, #1656]
	stp	x0, x8, [sp]
	adrp	x8, #2117632
	ldr	x21, [x8, #2952]  // sel initWithFrame:
	mov	x0, sp
	mov	x1, x21
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L21d6b0
	adrp	x8, #2142208
	ldr	x0, [x8, #2640]
	adrp	x8, #2117632
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2142208
	ldr	x0, [x8, #2744]
	bl	imp_objc_alloc
	mov	x8, #-4590012445220667392
	fmov	d0, x8
	fadd	d0, d8, d0
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	mov	x8, #4633359591634108416
	fmov	d2, x8
	fmov	d1, #4.00000000
	mov	x1, x21
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	adrp	x8, #2150400
	ldrsw	x25, [x8, #724]
	ldr	x8, [x19, x25]
	str	x0, [x19, x25]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x25]
	adrp	x8, #2117632
	ldr	x22, [x8, #2984]  // sel layer
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2117632
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #29.00000000
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x19, x25]
	adrp	x8, #2117632
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2142208
	ldr	x0, [x8, #2832]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2150400
	ldrsw	x24, [x8, #728]
	ldr	x8, [x19, x24]
	str	x0, [x19, x24]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x25]
	adrp	x8, #2117632
	ldr	x23, [x8, #3008]  // sel bounds
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x0, [x19, x24]
	adrp	x8, #2117632
	ldr	x1, [x8, #3120]  // sel setFrame:
	bl	imp_objc_msgSend
	ldr	x0, [x19, x24]
	adrp	x8, #2117632
	ldr	x1, [x8, #4072]  // sel setStartPoint:
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSend
	ldr	x0, [x19, x24]
	adrp	x8, #2117632
	ldr	x1, [x8, #4080]  // sel setEndPoint:
	fmov	d0, #1.00000000
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x25]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x2, [x19, x24]
	adrp	x8, #2121728
	ldr	x1, [x8]  // sel addSublayer:
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2142208
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x22, x0
	ldr	x0, [x19, x25]
	mov	x1, x23
	bl	imp_objc_msgSend
	fmov	d4, #14.00000000
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2150400
	ldrsw	x23, [x8, #732]
	ldr	x8, [x19, x23]
	str	x0, [x19, x23]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x23]
	adrp	x8, #2117632
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2142208
	ldr	x0, [x8, #2696]
	adrp	x8, #2121728
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x23]
	adrp	x8, #2117632
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x25]
	ldr	x2, [x19, x23]
	adrp	x8, #2117632
	ldr	x22, [x8, #3032]  // sel addSubview:
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2117632
	ldr	x23, [x8, #2968]  // sel contentView
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x2, [x19, x25]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2142208
	ldr	x0, [x8, #2656]
	bl	imp_objc_alloc
	nop
	ldr	d1, #277380
	fmov	d3, #30.00000000
	fmov	d0, xzr
	mov	x1, x21
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2150400
	ldrsw	x24, [x8, #736]
	ldr	x8, [x19, x24]
	str	x0, [x19, x24]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #1765376
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2117632
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #11.00000000
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, x24]
	adrp	x8, #2117632
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2117632
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, x24]
	adrp	x8, #2117632
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, x24]
	adrp	x8, #2117632
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x24]
	adrp	x8, #2117632
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x19, x24]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L21d6b0:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #112
	ret

// @function 21d780 CLDOrderChipCell -.cxx_destruct v16@0:8
CLDOrderChipCell__cxx_destruct_21d780:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2150400
	ldrsw	x8, [x8, #740]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2150400
	ldrsw	x8, [x8, #736]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2150400
	ldrsw	x8, [x8, #732]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2150400
	ldrsw	x8, [x8, #728]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2150400
	ldrsw	x8, [x8, #724]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
