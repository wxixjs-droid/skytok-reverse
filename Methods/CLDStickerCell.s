// @function 85b8 CLDStickerCell -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDStickerCell_initWithFrame__85b8:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	v8.16b, v2.16b
	adrp	x8, #4329472
	ldr	x8, [x8, #1160]
	stp	x0, x8, [sp, #16]
	adrp	x8, #4300800
	ldr	x26, [x8, #2952]  // sel initWithFrame:
	add	x0, sp, #16
	mov	x1, x26
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L8a90
	adrp	x8, #4325376
	ldr	x0, [x8, #2640]
	adrp	x8, #4300800
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #2960]  // sel surface2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4300800
	ldr	x21, [x8, #2968]  // sel contentView
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	str	x1, [sp, #8]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4300800
	ldr	x23, [x8, #2984]  // sel layer
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	str	x1, [sp]
	fmov	d0, #18.00000000
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3948544
	ldr	x8, [x8, #840]
	ldr	x25, [x8]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #4325376
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x25, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4300800
	ldr	x27, [x8, #3008]  // sel bounds
	mov	x1, x27
	bl	imp_objc_msgSend
	fmov	d9, #10.00000000
	mov	v4.16b, v9.16b
	mov	v5.16b, v9.16b
	bl	imp_CGRectInset
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #4329472
	ldrsw	x24, [x8, #1736]
	ldr	x8, [x19, x24]
	str	x0, [x19, x24]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [x19, x24]
	adrp	x8, #4300800
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x24]
	adrp	x8, #4300800
	ldr	x28, [x8, #3024]  // sel setAutoresizingMask:
	mov	x1, x28
	mov	w2, #18
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x2, [x19, x24]
	adrp	x8, #4300800
	ldr	x25, [x8, #3032]  // sel addSubview:
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4325376
	ldr	x0, [x8, #2656]
	bl	imp_objc_alloc
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #4329472
	ldrsw	x26, [x8, #1740]
	ldr	x8, [x19, x26]
	str	x0, [x19, x26]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x19, x26]
	mov	x1, x28
	mov	w2, #18
	bl	imp_objc_msgSend
	ldr	x0, [x19, x26]
	adrp	x8, #4300800
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3948544
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	adrp	x8, #4300800
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	fmov	d0, #22.00000000
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x26]
	adrp	x8, #4300800
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4300800
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x26]
	adrp	x8, #4300800
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x2, [x19, x26]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4325376
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x22, x0
	adrp	x8, #4325376
	ldr	x0, [x8, #2664]
	adrp	x8, #4300800
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	adrp	x2, #4046848  // str "checkmark.circle.fill"
	add	x2, x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #3088]  // sel initWithImage:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x8, #4329472
	ldrsw	x26, [x8, #1744]
	ldr	x8, [x19, x26]
	str	x0, [x19, x26]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4300800
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x26]
	adrp	x8, #4300800
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4300800
	ldr	x1, [x8, #3112]  // sel bg
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x26]
	ldr	x1, [sp, #8]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x26]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	fmov	d0, #-24.00000000
	fadd	d0, d8, d0
	ldr	x0, [x19, x26]
	adrp	x8, #4300800
	ldr	x1, [x8, #3120]  // sel setFrame:
	fmov	d1, #4.00000000
	fmov	d2, #20.00000000
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x19, x26]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L8a90:
	mov	x0, x19
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #144
	ret

// @function 8ab8 CLDStickerCell -setPicked: v20@0:8B16
CLDStickerCell_setPicked__8ab8:
	stp	d9, d8, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x2
	mov	x19, x0
	cmp	w2, #0
	fmov	d0, xzr
	fmov	d1, #2.50000000
	fcsel	d8, d1, d0, ne
	adrp	x8, #4300800
	ldr	x21, [x8, #2968]  // sel contentView
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4300800
	ldr	x22, [x8, #2984]  // sel layer
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4325376
	ldr	x0, [x8, #2640]
	adrp	x8, #4300800
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	eor	w20, w20, #0x1
	adrp	x8, #4300800
	ldr	x1, [x8, #3152]  // sel tick
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	d9, d8, [sp], #96
	b	imp_objc_release

// @function 8cc4 CLDStickerCell -.cxx_destruct v16@0:8
CLDStickerCell__cxx_destruct_8cc4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4329472
	ldrsw	x8, [x8, #1748]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4329472
	ldrsw	x8, [x8, #1744]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4329472
	ldrsw	x8, [x8, #1740]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4329472
	ldrsw	x8, [x8, #1736]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
