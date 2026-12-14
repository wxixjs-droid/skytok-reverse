// @function 23b868 CLDOwnButton -init @16@0:8
CLDOwnButton_init_23b868:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2023424
	ldr	x8, [x8, #1704]
	stp	x0, x8, [sp]
	adrp	x8, #1994752
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #1642496
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L23ba38
	adrp	x8, #2019328
	ldr	x0, [x8, #2656]
	adrp	x8, #1994752
	ldr	x20, [x8, #3184]  // sel new
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2027520
	ldrsw	x23, [x8, #892]
	ldr	x8, [x19, x23]
	str	x0, [x19, x23]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2019328
	ldr	x0, [x8, #2640]
	adrp	x8, #1994752
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1642496
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #1994752
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #15.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x23]
	adrp	x8, #1994752
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, x23]
	adrp	x8, #1994752
	ldr	x1, [x8, #3216]  // sel setAdjustsFontSizeToFitWidth:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	adrp	x8, #1994752
	ldr	x1, [x8, #3224]  // sel setMinimumScaleFactor:
	nop
	ldr	d0, #150700
	bl	imp_objc_msgSend
	adrp	x8, #2019328
	ldr	x0, [x8, #2648]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2027520
	ldrsw	x20, [x8, #896]
	ldr	x8, [x19, x20]
	str	x0, [x19, x20]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x20]
	adrp	x8, #1994752
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x2, [x19, x20]
	adrp	x8, #1994752
	ldr	x20, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x2, [x19, x23]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #1642496
	ldr	x8, [x8, #840]
	ldr	x20, [x8]
	adrp	x8, #1994752
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1994752
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2023424
	ldr	x0, [x8, #1080]
	adrp	x8, #2019328
	ldr	x1, [x8, #1936]  // sel arm:
	mov	x2, x19
	bl	imp_objc_msgSend
L23ba38:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	ret

// @function 23ba54 CLDOwnButton -layoutSubviews v16@0:8
CLDOwnButton_layoutSubviews_23ba54:
	sub	sp, sp, #112
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	adrp	x8, #2023424
	ldr	x8, [x8, #1704]
	stp	x0, x8, [sp]
	adrp	x8, #1998848
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #1994752
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	mov	v8.16b, v3.16b
	fmov	d11, #0.50000000
	fmul	d10, d3, d11
	adrp	x8, #1994752
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1994752
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x8, #-4590293920197378048
	fmov	d0, x8
	fadd	d10, d9, d0
	adrp	x8, #2027520
	ldrsw	x21, [x8, #892]
	ldr	x0, [x19, x21]
	adrp	x8, #1998848
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #4645744490609377280
	fmov	d0, x8
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	frintp	d0, d0
	fcmp	d10, d0
	fcsel	d10, d10, d0, mi
	fmov	d12, #26.00000000
	fadd	d0, d10, d12
	fsub	d0, d9, d0
	fmul	d9, d0, d11
	fmov	d0, #-18.00000000
	fadd	d0, d8, d0
	fmul	d1, d0, d11
	adrp	x8, #2027520
	ldrsw	x8, [x8, #896]
	ldr	x0, [x19, x8]
	adrp	x8, #1994752
	ldr	x20, [x8, #3120]  // sel setFrame:
	fmov	d2, #18.00000000
	mov	x1, x20
	mov	v0.16b, v9.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	fadd	d0, d9, d12
	ldr	x0, [x19, x21]
	fmov	d1, xzr
	mov	x1, x20
	mov	v2.16b, v10.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	add	sp, sp, #112
	ret

// @function 23bba4 CLDOwnButton -setHighlighted: v20@0:8B16
CLDOwnButton_setHighlighted__23bba4:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #2023424
	ldr	x8, [x8, #1704]
	stp	x0, x8, [x29, #-32]
	adrp	x8, #1998848
	ldr	x1, [x8, #1584]  // sel setHighlighted:
	sub	x0, x29, #32
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2019328
	ldr	x0, [x8, #2744]
	adrp	x8, #1642496
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #150096
	str	d0, [sp, #8]
	adr	x8, #68
	nop
	adrp	x9, #1642496
	add	x9, x9, #3824
	stp	x8, x9, [sp, #16]
	str	x20, [sp, #32]
	strb	w19, [sp, #40]
	adrp	x8, #1998848
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	nop
	ldr	d0, #150336
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret

// @function 23bd2c CLDOwnButton -.cxx_destruct v16@0:8
CLDOwnButton__cxx_destruct_23bd2c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2027520
	ldrsw	x8, [x8, #896]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2027520
	ldrsw	x8, [x8, #892]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
