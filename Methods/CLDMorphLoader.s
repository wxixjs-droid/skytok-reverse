// @function 12a718 CLDMorphLoader -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDMorphLoader_initWithFrame__12a718:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	adrp	x8, #3141632
	ldr	x8, [x8, #1480]
	stp	x0, x8, [sp, #48]
	adrp	x8, #3112960
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	add	x0, sp, #48
	bl	imp_objc_msgSendSuper2
	str	x0, [sp, #40]
	cbz	x0, L12a9a0
	adrp	x8, #3117056
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	ldr	x22, [sp, #40]
	mov	x0, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3137536
	ldr	x0, [x8, #2696]
	adrp	x8, #3112960
	ldr	x1, [x8, #3280]  // sel clearColor
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3112960
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3137536
	ldr	x0, [x8, #3376]
	adrp	x8, #3112960
	ldr	x21, [x8, #2984]  // sel layer
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3141632
	ldrsw	x20, [x8, #3292]
	ldr	x8, [x22, x20]
	str	x0, [x22, x20]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x22, x20]
	adrp	x8, #3117056
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x2, [x22, x20]
	adrp	x8, #3117056
	ldr	x1, [x8]  // sel addSublayer:
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3137536
	ldr	x0, [x8, #2784]
	adrp	x8, #3112960
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	adrp	x8, #3112960
	ldr	x9, [x8, #3136]  // sel CGColor
	adrp	x8, #3121152
	ldr	x8, [x8, #824]  // sel setFillColor:
	stp	x8, x9, [sp]
	adrp	x8, #2760704
	ldr	x8, [x8, #960]
	ldr	x26, [x8]
	adrp	x8, #3129344
	ldr	x27, [x8]  // sel setLineCap:
	nop
	ldr	x28, [x8, #1864]
	nop
	ldr	x20, [x8, #16]
	adrp	x8, #3112960
	ldr	x19, [x8, #3160]  // sel setHidden:
	nop
	ldr	x22, [x8, #3936]
	mov	w25, #3
L12a8a0:
	adrp	x8, #3137536
	ldr	x0, [x8, #3376]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3137536
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x27
	mov	x2, x26
	bl	imp_objc_msgSend
	fmov	d0, xzr
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	fmov	d0, xzr
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #16]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	subs	w25, w25, #1
	b.ne	L12a8a0
	adrp	x8, #3141632
	ldrsw	x8, [x8, #3296]
	ldp	x10, x9, [sp, #32]
	ldr	x0, [x9, x8]
	str	x10, [x9, x8]
	bl	imp_objc_release
L12a9a0:
	ldr	x0, [sp, #40]
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret

// @function 12a9c4 CLDMorphLoader -layoutSubviews v16@0:8
CLDMorphLoader_layoutSubviews_12a9c4:
	sub	sp, sp, #320
	stp	d15, d14, [sp, #160]
	stp	d13, d12, [sp, #176]
	stp	d11, d10, [sp, #192]
	stp	d9, d8, [sp, #208]
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x19, x0
	adrp	x8, #3141632
	ldr	x8, [x8, #1480]
	stp	x0, x8, [sp, #136]
	adrp	x8, #3117056
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	add	x0, sp, #136
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3112960
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	fcmp	d2, d3
	fcsel	d0, d2, d3, mi
	fmov	d1, #8.00000000
	fmaxnm	d0, d0, d1
	fmov	d13, #0.50000000
	fmul	d0, d0, d13
	frintm	d15, d0
	fmul	d0, d2, d13
	fmul	d1, d3, d13
	adrp	x8, #3141632
	ldrsw	x27, [x8, #3292]
	ldr	x0, [x19, x27]
	adrp	x8, #3112960
	ldr	x23, [x8, #3120]  // sel setFrame:
	fmov	d2, xzr
	fmov	d3, xzr
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #3137536
	ldr	x0, [x8, #2568]
	adrp	x8, #3112960
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3112960
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2899968  // str "loader.style"
	add	x2, x2, #3232
	bl	imp_objc_msgSend
	mov	x21, x0
	cmp	x0, #1
	cset	w22, eq
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3141632
	ldrsw	x8, [x8, #3300]
	ldr	d0, [x19, x8]
	fabd	d0, d15, d0
	adrp	x9, #3141632
	ldrsw	x9, [x9, #3304]
	fcmp	d0, d13
	b.gt	L12aae0
	ldr	x10, [x19, x9]
	cmp	x10, x22
	b.eq	L12afc4
L12aae0:
	str	d15, [x19, x8]
	str	x22, [x19, x9]
	adrp	x25, #3117056
	adrp	x28, #3137536
	adrp	x9, #3117056
	adrp	x26, #1269760
	cmp	x21, #1
	str	x23, [sp, #128]
	b.ne	L12ad10
	adrp	x8, #1269760
	ldr	d0, [x8, #1568]
	fmul	d0, d15, d0
	adrp	x8, #1273856
	ldr	d1, [x8, #344]
	fmul	d9, d0, d1
	adrp	x8, #1564672
	ldr	d1, [x8, #1688]
	fmul	d8, d0, d1
	fmov	d1, #-0.50000000
	fmul	d10, d9, d1
	fmul	d1, d8, d1
	adrp	x8, #1269760
	ldr	d2, [x8, #1712]
	fmul	d0, d0, d2
	fadd	d11, d0, d1
	ldr	x0, [x28, #3200]
	ldr	x1, [x9, #2232]
	mov	x25, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x28, #3200]
	adrp	x8, #1269760
	ldr	d0, [x8, #1656]
	fmul	d0, d8, d0
	fadd	d1, d0, d11
	nop
	ldr	d0, [x8, #1616]
	fmul	d3, d8, d0
	adrp	x8, #1646592
	ldr	d0, [x8, #1856]
	fmul	d4, d8, d0
	adrp	x8, #3121152
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	v0.16b, v10.16b
	mov	v2.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3121152
	ldr	x20, [x8, #928]  // sel appendPath:
	mov	x0, x22
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	adrp	x8, #1269760
	ldr	d0, [x8, #1912]
	fmul	d0, d9, d0
	fadd	d0, d10, d0
	nop
	ldr	d1, [x8, #3144]
	fmul	d1, d8, d1
	fadd	d1, d1, d11
	nop
	ldr	d2, [x8, #2296]
	fmul	d2, d9, d2
	adrp	x8, #3117056
	ldr	x23, [x8, #3680]  // sel bezierPathWithOvalInRect:
	mov	x1, x23
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	mov	x1, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	adrp	x8, #1269760
	ldr	d0, [x8, #1664]
	fmul	d0, d9, d0
	fadd	d0, d10, d0
	adrp	x8, #1646592
	ldr	d1, [x8, #1864]
	fmul	d1, d8, d1
	fadd	d1, d11, d1
	nop
	ldr	d2, [x8, #1872]
	fmul	d2, d9, d2
	mov	x1, x23
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	mov	x1, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	adrp	x25, #3117056
	ldr	d0, [x26, #1624]
	fmul	d0, d9, d0
	fadd	d0, d10, d0
	adrp	x8, #1273856
	ldr	d1, [x8, #584]
	fmul	d1, d8, d1
	fadd	d1, d1, d11
	adrp	x8, #1269760
	ldr	d2, [x8, #1880]
	fmul	d2, d9, d2
	mov	x1, x23
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3121152
	ldr	x1, [x8, #1680]  // sel setUsesEvenOddFillRule:
	mov	x0, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	b	L12ad28
L12ad10:
	adr	x0, #1124
	nop
	mov	v0.16b, v15.16b
	bl	sub_12b004
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L12ad28:
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	ldr	x1, [x25, #4048]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x22, x27
	ldr	x0, [x19, x27]
	adrp	x8, #3117056
	ldr	x1, [x8, #4056]  // sel setPath:
	mov	x23, x1
	bl	imp_objc_msgSend
	str	x23, [sp, #120]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3141632
	ldrsw	x27, [x8, #3296]
	ldr	x0, [x19, x27]
	adrp	x24, #3112960
	ldr	x1, [x24, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L12af94
	mov	x26, x22
	mov	x20, x28
	mov	x23, #0
	cmp	x21, #1
	cset	w8, ne
	str	w8, [sp, #116]
	adrp	x8, #3112960
	ldr	x9, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x8, [x8, #3160]
	stp	x8, x9, [sp, #96]
	adrp	x8, #3117056
	ldr	x9, [x8, #160]  // sel frame
	nop
	ldr	x8, [x8, #2232]
	stp	x8, x9, [sp, #80]
	fmov	d0, #1.25000000
	fmul	d9, d15, d0
	adrp	x8, #3117056
	ldr	x8, [x8, #2240]  // sel moveToPoint:
	str	x8, [sp, #72]
	adrp	x8, #1269760
	ldr	d0, [x8, #1648]
	fmul	d0, d15, d0
	str	d0, [sp, #64]
	nop
	ldr	d0, [x8, #1624]
	fmul	d0, d15, d0
	str	d0, [sp, #56]
	nop
	ldr	d0, [x8, #2976]
	fmul	d0, d15, d0
	str	d0, [sp, #48]
	adrp	x8, #1273856
	ldr	d0, [x8, #376]
	str	d0, [sp, #40]
	fmul	d0, d15, d0
	str	d0, [sp, #32]
	adrp	x8, #1269760
	ldr	d0, [x8, #3160]
	fmul	d0, d15, d0
	str	d0, [sp, #24]
	adrp	x8, #3117056
	ldr	x8, [x8, #2248]  // sel addCurveToPoint:controlPoint1:controlPoint2:
	str	x8, [sp, #16]
	ldr	x22, [x25, #4048]
	adrp	x8, #1269760
	ldr	d0, [x8, #1640]
	fmul	d0, d15, d0
	fmov	d1, #1.00000000
	fmaxnm	d0, d0, d1
	str	d0, [sp, #8]
	nop
	ldr	d10, [x8, #1720]
	nop
	ldr	d14, [x8, #2016]
	adrp	x8, #1273856
	ldr	d11, [x8, #256]
	adrp	x8, #3117056
	ldr	x21, [x8, #2288]  // sel setLineWidth:
	ldr	x24, [x24, #3520]
L12ae70:
	ldr	x0, [x19, x27]
	ldr	x1, [sp, #104]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #96]
	ldr	w2, [sp, #116]
	bl	imp_objc_msgSend
	ldr	x0, [x19, x26]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	ldr	x0, [x20, #3200]
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x26
	mov	x26, x0
	ucvtf	d0, x23
	fmul	d1, d0, d13
	fadd	d1, d1, d10
	mov	v8.16b, v13.16b
	fmul	d13, d15, d1
	ldr	d1, [sp, #40]
	fmul	d0, d0, d1
	fadd	d0, d0, d14
	fmul	d12, d15, d0
	ldr	x1, [sp, #72]
	mov	v0.16b, v9.16b
	mov	v1.16b, v13.16b
	bl	imp_objc_msgSend
	fmul	d0, d12, d11
	fadd	d0, d9, d0
	ldr	d1, [sp, #64]
	fadd	d1, d1, d13
	ldr	d2, [sp, #48]
	fsub	d3, d13, d2
	ldp	d2, d4, [sp, #24]
	fadd	d5, d2, d13
	mov	v13.16b, v8.16b
	mov	x0, x26
	ldr	x1, [sp, #16]
	ldr	d2, [sp, #56]
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_retainAutorelease
	mov	x26, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x21
	ldr	d0, [sp, #8]
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x26, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	add	x23, x23, #1
	ldr	x0, [x19, x27]
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.lo	L12ae70
L12af94:
	adrp	x8, #3141632
	ldrsw	x8, [x8, #3308]
	ldrb	w8, [x19, x8]
	cbz	w8, L12afc4
	adrp	x8, #3129344
	ldr	x1, [x8, #1872]  // sel stopAnimating
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3129344
	ldr	x1, [x8, #1880]  // sel startAnimating
	mov	x0, x19
	bl	imp_objc_msgSend
L12afc4:
	adrp	x8, #3129344
	ldr	x1, [x8, #1888]  // sel refreshColor
	mov	x0, x19
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	ldp	d9, d8, [sp, #208]
	ldp	d11, d10, [sp, #192]
	ldp	d13, d12, [sp, #176]
	ldp	d15, d14, [sp, #160]
	add	sp, sp, #320
	ret

// @function 12b1a4 CLDMorphLoader -didMoveToWindow v16@0:8
CLDMorphLoader_didMoveToWindow_12b1a4:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3137536
	ldr	x8, [x8, #1480]
	stp	x0, x8, [sp]
	adrp	x8, #3112960
	ldr	x1, [x8, #1272]  // sel didMoveToWindow
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3112960
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L12b208
	adrp	x8, #3125248
	ldr	x1, [x8, #1888]  // sel refreshColor
	mov	x0, x19
	bl	imp_objc_msgSend
L12b208:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 12b218 CLDMorphLoader -traitCollectionDidChange: v24@0:8@16
CLDMorphLoader_traitCollectionDidChange__12b218:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3137536
	ldr	x8, [x8, #1480]
	stp	x0, x8, [sp]
	adrp	x8, #3117056
	ldr	x1, [x8, #904]  // sel traitCollectionDidChange:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3125248
	ldr	x1, [x8, #1888]  // sel refreshColor
	mov	x0, x19
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 12b268 CLDMorphLoader -backdrop @16@0:8
CLDMorphLoader_backdrop_12b268:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x19, x0
	adrp	x8, #3112960
	ldr	x20, [x8, #1408]  // sel superview
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L12b3c0
	mov	x22, x0
	adrp	x8, #3112960
	ldr	x23, [x8, #1536]  // sel backgroundColor
	adrp	x8, #3117056
	ldr	x21, [x8, #560]  // sel traitCollection
	nop
	ldr	x24, [x8, #912]
	adrp	x8, #3112960
	ldr	x26, [x8, #1808]  // sel getRed:green:blue:alpha:
	adrp	x8, #1265664
	ldr	d8, [x8, #1576]
L12b2d8:
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x28
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	stp	xzr, xzr, [sp, #32]
	stp	xzr, xzr, [sp, #16]
	cbz	x27, L12b384
	add	x2, sp, #40
	add	x3, sp, #32
	add	x4, sp, #24
	add	x5, sp, #16
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	w25, #1
	cbz	w0, L12b388
	ldr	d0, [sp, #16]
	fcmp	d0, d8
	b.le	L12b388
	mov	x0, x27
	bl	imp_objc_retain
	str	x0, [sp, #8]
	mov	w25, #0
	b	L12b388
L12b384:
	mov	w25, #1
L12b388:
	mov	x0, x27
	bl	imp_objc_release
	cbz	w25, L12b430
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x25
	cbnz	x25, L12b2d8
	b	L12b3c8
L12b3c0:
	adrp	x8, #3117056
	ldr	x21, [x8, #560]  // sel traitCollection
L12b3c8:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3117056
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	adrp	x8, #3133440
	adrp	x9, #3112960
	add	x9, x9, #104
	ldr	x8, [x8, #2696]
	adrp	x10, #3108864
	add	x10, x10, #4008
	cmp	x0, #2
	csel	x9, x10, x9, eq
	ldr	x1, [x9]
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	b	L12b43c
L12b430:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x20, [sp, #8]
L12b43c:
	mov	x0, x20
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #160
	b	imp_objc_autoreleaseReturnValue

// @function 12b464 CLDMorphLoader -refreshColor v16@0:8
CLDMorphLoader_refreshColor_12b464:
	sub	sp, sp, #400
	stp	d9, d8, [sp, #288]
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	mov	x19, x0
	adrp	x8, #2756608
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	stp	xzr, xzr, [sp, #128]
	stp	xzr, xzr, [sp, #112]
	adrp	x8, #3125248
	ldr	x1, [x8, #1896]  // sel backdrop
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3117056
	ldr	x1, [x8, #560]  // sel traitCollection
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3117056
	ldr	x1, [x8, #912]  // sel resolvedColorWithTraitCollection:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3112960
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	add	x2, sp, #136
	add	x3, sp, #128
	add	x4, sp, #120
	add	x5, sp, #112
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	d0, [sp, #136]
	adrp	x8, #1642496
	ldr	d1, [x8, #1880]
	fmul	d0, d0, d1
	ldr	d1, [sp, #128]
	nop
	ldr	d2, [x8, #1888]
	fmul	d1, d1, d2
	fadd	d0, d0, d1
	ldr	d1, [sp, #120]
	nop
	ldr	d2, [x8, #1896]
	fmul	d1, d1, d2
	fadd	d8, d0, d1
	stp	xzr, xzr, [sp, #96]
	str	xzr, [sp, #88]
	adrp	x8, #3133440
	ldr	x0, [x8, #2640]
	adrp	x8, #3108864
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3108864
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3108864
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #104
	add	x3, sp, #96
	add	x4, sp, #88
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	fmov	d0, #0.50000000
	fcmp	d8, d0
	cset	w8, mi
	ldp	d1, d0, [sp, #96]
	adrp	x9, #3133440
	ldr	x0, [x9, #2696]
	fmov	d2, #0.75000000
	fmax	d2, d1, d2
	adrp	x9, #1265664
	ldr	d3, [x9, #1616]
	fminnm	d3, d1, d3
	fcsel	d3, d3, d2, mi
	adrp	x9, #1642496
	add	x9, x9, #1904
	ldr	d2, [x9, w8, uxtw #3]
	adrp	x8, #1265664
	ldr	d4, [x8, #1712]
	fcmp	d1, d4
	fmov	d1, xzr
	fcsel	d1, d1, d3, mi
	adrp	x8, #3108864
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x21, #3133440
	ldr	x0, [x21, #2856]
	adrp	x8, #3112960
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #3112960
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #3108864
	ldr	x21, [x8, #3136]  // sel CGColor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3137536
	ldrsw	x8, [x8, #3292]
	ldr	x0, [x19, x8]
	adrp	x8, #3117056
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #3137536
	ldrsw	x8, [x8, #3296]
	ldr	x0, [x19, x8]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3108864
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #144
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L12b790
	mov	x23, x0
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	adrp	x8, #1265664
	ldr	d8, [x8, #2008]
L12b6f0:
	mov	x22, #0
	adrp	x8, #3108864
	ldr	x24, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #3117056
	ldr	x25, [x8, #856]  // sel setStrokeColor:
L12b704:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L12b71c
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L12b71c:
	ldr	x8, [sp, #24]
	ldr	x26, [x8, x22, lsl #3]
	mov	x0, x20
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x22, x23
	b.lo	L12b704
	add	x2, sp, #16
	add	x3, sp, #144
	mov	x0, x19
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L12b6f0
L12b790:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3133440
	ldr	x0, [x8, #2856]
	adrp	x8, #3112960
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2756608
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L12b7f0
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	ldp	d9, d8, [sp, #288]
	add	sp, sp, #400
	ret
L12b7f0:
	bl	imp___stack_chk_fail

// @function 12b7f4 CLDMorphLoader -startCloud v16@0:8
CLDMorphLoader_startCloud_12b7f4:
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
	sub	sp, sp, #368
	mov	x20, x0
	adrp	x8, #2756608
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	adrp	x8, #3137536
	ldrsw	x21, [x8, #3292]
	ldr	x0, [x0, x21]
	adrp	x8, #3112960
	ldr	x1, [x8, #4080]  // sel animationForKey:
	adrp	x2, #2928640  // str "bob"
	add	x2, x2, #1344
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbnz	x19, L12c2ac
	adrp	x8, #3133440
	ldr	x0, [x8, #3384]
	adrp	x8, #3112960
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	str	x1, [sp, #136]
	adrp	x2, #2916352  // str "position.y"
	add	x2, x2, #2880
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x20, x21]
	adrp	x8, #3121152
	ldr	x1, [x8, #3792]  // sel position
	str	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	adrp	x8, #3137536
	ldrsw	x8, [x8, #3300]
	ldr	d12, [x20, x8]
	adrp	x25, #3133440
	ldr	x0, [x25, #2576]
	adrp	x8, #3108864
	str	x21, [sp, #168]
	ldr	x21, [x8, #2744]
	mov	x1, x21
	mov	v0.16b, v1.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-176]
	ldr	x0, [x25, #2576]
	adrp	x8, #1642496
	ldr	d0, [x8, #1560]
	fmul	d0, d12, d0
	fadd	d0, d8, d0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x20, [sp, #152]
	mov	x20, x0
	stur	x0, [x29, #-168]
	ldr	x0, [x25, #2576]
	adrp	x8, #1265664
	ldr	d0, [x8, #2968]
	fmul	d0, d12, d0
	fadd	d0, d8, d0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stur	x0, [x29, #-160]
	ldr	x0, [x25, #2576]
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-152]
	adrp	x8, #3133440
	ldr	x0, [x8, #2592]
	mov	x26, x8
	adrp	x8, #3108864
	ldr	x28, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #176
	mov	x1, x28
	str	x28, [sp, #144]
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3117056
	ldr	x1, [x8]  // sel setValues:
	str	x1, [sp, #160]
	mov	x0, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	mov	x23, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x25, #2576]
	adrp	x8, #3108864
	ldr	x22, [x8, #2736]  // sel numberWithInt:
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-208]
	ldr	x0, [x25, #2576]
	adrp	x8, #1265664
	ldr	d0, [x8, #1632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stur	x0, [x29, #-200]
	ldr	x0, [x25, #2576]
	fmov	d0, #0.75000000
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stur	x0, [x29, #-192]
	ldr	x0, [x25, #2576]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-184]
	ldr	x0, [x26, #2592]
	sub	x2, x29, #208
	mov	x1, x28
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3121152
	ldr	x1, [x8, #3312]  // sel setKeyTimes:
	str	x1, [sp, #80]
	mov	x0, x27
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3117056
	ldr	x1, [x8, #8]  // sel setDuration:
	str	x1, [sp, #128]
	adrp	x8, #1265664
	ldr	d0, [x8, #2016]
	mov	x0, x27
	bl	imp_objc_msgSend
	adrp	x8, #3117056
	ldr	x1, [x8, #16]  // sel setRepeatCount:
	str	x1, [sp, #112]
	mov	w8, #2139095040
	fmov	s8, w8
	mov	x0, x27
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #3117056
	ldr	x1, [x8, #744]  // sel setRemovedOnCompletion:
	str	x1, [sp, #104]
	mov	x0, x27
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3133440
	ldr	x0, [x8, #3704]
	adrp	x8, #2756608
	ldr	x8, [x8, #984]
	ldr	x2, [x8]
	adrp	x8, #3117056
	ldr	x1, [x8, #3080]  // sel functionWithName:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3117056
	ldr	x1, [x8, #3088]  // sel setTimingFunction:
	mov	x0, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #152]
	ldr	x9, [sp, #168]
	ldr	x0, [x8, x9]
	adrp	x8, #3117056
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	str	x1, [sp, #120]
	adrp	x3, #2928640  // str "bob"
	add	x3, x3, #1344
	str	x27, [sp, #24]
	mov	x2, x27
	bl	imp_objc_msgSend
	adrp	x8, #3133440
	ldr	x0, [x8, #3384]
	adrp	x2, #2867200  // str "transform.rotation.z"
	add	x2, x2, #2816
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [x23, #2576]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-240]
	ldr	x0, [x23, #2576]
	adrp	x8, #1269760
	ldr	d9, [x8, #408]
	mov	x24, x21
	mov	x1, x21
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stur	x0, [x29, #-232]
	ldr	x0, [x23, #2576]
	adrp	x8, #1265664
	ldr	d10, [x8, #2960]
	mov	x1, x21
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-224]
	ldr	x0, [x23, #2576]
	mov	x1, x22
	mov	x21, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-216]
	adrp	x8, #3133440
	ldr	x0, [x8, #2592]
	sub	x2, x29, #240
	ldr	x22, [sp, #144]
	mov	x1, x22
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x28
	ldr	x1, [sp, #160]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x23, #2576]
	mov	x1, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #224]
	ldr	x0, [x23, #2576]
	adrp	x8, #1265664
	ldr	d0, [x8, #1576]
	str	x24, [sp, #72]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #232]
	ldr	x0, [x23, #2576]
	adrp	x8, #1265664
	ldr	d0, [x8, #1568]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #240]
	ldr	x0, [x23, #2576]
	str	x21, [sp, #96]
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #248]
	adrp	x8, #3133440
	ldr	x0, [x8, #2592]
	add	x2, sp, #224
	mov	x1, x22
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x28
	ldr	x1, [sp, #80]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x27, [sp, #104]
	bl	imp_objc_release
	mov	x0, x26
	ldr	x26, [sp, #112]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1265664
	ldr	d0, [x8, #4080]
	mov	x0, x28
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x27
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x8, [sp, #152]
	ldr	x19, [sp, #168]
	ldr	x0, [x8, x19]
	adrp	x3, #2928640  // str "lean"
	add	x3, x3, #1376
	ldr	x1, [sp, #120]
	str	x28, [sp, #16]
	mov	x2, x28
	bl	imp_objc_msgSend
	adrp	x8, #3133440
	ldr	x0, [x8, #3384]
	adrp	x2, #2916352  // str "position.x"
	add	x2, x2, #256
	ldr	x1, [sp, #136]
	mov	x24, x1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x8, [sp, #152]
	ldr	x0, [x8, x19]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	ldr	x0, [x23, #2576]
	ldr	x21, [sp, #72]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #192]
	ldr	x0, [x23, #2576]
	fmul	d0, d12, d9
	fadd	d0, d11, d0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #200]
	ldr	x0, [x23, #2576]
	fmul	d0, d12, d10
	fadd	d0, d0, d11
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #208]
	ldr	x0, [x23, #2576]
	mov	x1, x21
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #216]
	adrp	x8, #3133440
	ldr	x0, [x8, #2592]
	add	x2, sp, #192
	ldr	x1, [sp, #144]
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	ldr	x1, [sp, #160]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	ldr	x20, [sp, #152]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1265664
	ldr	d0, [x8, #1688]
	mov	x0, x22
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x27
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x8, [sp, #168]
	ldr	x0, [x20, x8]
	adrp	x3, #2928640  // str "push"
	add	x3, x3, #1408
	ldr	x1, [sp, #120]
	str	x22, [sp, #8]
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #3137536
	ldrsw	x22, [x8, #3296]
	ldr	x0, [x20, x22]
	adrp	x19, #3108864
	ldr	x1, [x19, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L12c294
	mov	x10, #0
	adrp	x8, #3108864
	ldr	x9, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #3121152
	ldr	x8, [x8, #3264]  // sel animation
	stp	x8, x9, [sp, #72]
	adrp	x8, #3117056
	ldr	x9, [x8, #728]  // sel setFromValue:
	nop
	ldr	x8, [x8, #736]
	stp	x8, x9, [sp, #56]
	adrp	x8, #3112960
	adrp	x9, #3121152
	ldr	x11, [x8, #2040]
	ldr	x8, [x9, #3272]
	stp	x8, x11, [sp, #40]
	adrp	x8, #1265664
	ldr	x9, [x19, #3520]
	str	x9, [sp, #32]
	fmov	d8, #0.25000000
	ldr	d9, [x8, #1616]
	nop
	adrp	x9, #1265664
	ldr	d10, [x8, #1984]
	ldr	d11, [x9, #1880]
	str	x22, [sp, #88]
	ldr	x25, [sp, #128]
L12bff8:
	str	x10, [sp, #168]
	ldr	x0, [x20, x22]
	ldr	x1, [sp, #80]
	mov	x2, x10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	adrp	x8, #3129344
	ldr	x0, [x8, #4016]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x28, #3129344
	ldr	x0, [x28, #3480]
	mov	x1, x24
	adrp	x2, #2912256  // str "strokeEnd"
	add	x2, x2, #192
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x23, #2576]
	ldr	x26, [sp, #96]
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	ldr	x21, [sp, #64]
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	ldr	x27, [sp, #56]
	mov	x1, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x25
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	ldr	x0, [x28, #3480]
	mov	x1, x24
	adrp	x2, #2924544  // str "strokeStart"
	add	x2, x2, #1440
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x23, #2576]
	mov	x1, x26
	ldr	x26, [sp, #112]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	mov	x1, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	ldr	x28, [sp, #48]
	mov	x1, x28
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x25
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	stp	x20, x19, [sp, #176]
	adrp	x8, #3129344
	ldr	x0, [x8, #2592]
	add	x2, sp, #176
	ldr	x1, [sp, #144]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	ldr	x1, [sp, #40]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x24, [sp, #136]
	ldr	x27, [sp, #120]
	ldr	x21, [sp, #104]
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x25
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	bl	imp_CACurrentMediaTime
	ldr	x8, [sp, #168]
	ucvtf	d1, x8
	fmul	d1, d1, d11
	fadd	d0, d1, d0
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	w8, #2139095040
	fmov	s0, w8
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x21, [sp, #160]
	mov	x0, x21
	mov	x1, x27
	mov	x2, x22
	adrp	x3, #2924544  // str "gust"
	add	x3, x3, #1472
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldr	x20, [sp, #152]
	bl	imp_objc_release
	mov	x0, x22
	ldr	x22, [sp, #88]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [sp, #168]
	add	x8, x8, #1
	str	x8, [sp, #168]
	ldr	x0, [x20, x22]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	ldr	x10, [sp, #168]
	cmp	x10, x0
	b.lo	L12bff8
L12c294:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
L12c2ac:
	ldur	x8, [x29, #-144]
	adrp	x9, #2752512
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L12c2f0
	add	sp, sp, #368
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
L12c2f0:
	bl	imp___stack_chk_fail

// @function 12c2f4 CLDMorphLoader -startAnimating v16@0:8
CLDMorphLoader_startAnimating_12c2f4:
	sub	sp, sp, #208
	stp	d13, d12, [sp, #64]
	stp	d11, d10, [sp, #80]
	stp	d9, d8, [sp, #96]
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x23, x0
	adrp	x8, #3133440
	ldrsw	x19, [x8, #3308]
	ldrb	w8, [x0, x19]
	cbz	w8, L12c38c
	adrp	x8, #3133440
	ldrsw	x21, [x8, #3292]
	ldr	x0, [x23, x21]
	adrp	x8, #3108864
	ldr	x20, [x8, #4080]  // sel animationForKey:
	adrp	x2, #2912256  // str "morph"
	add	x2, x2, #128
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbnz	x0, L12c850
	ldr	x0, [x23, x21]
	adrp	x2, #2924544  // str "bob"
	add	x2, x2, #1344
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbnz	x20, L12c3f4
L12c38c:
	mov	w8, #1
	strb	w8, [x23, x19]
	adrp	x8, #3133440
	ldrsw	x28, [x8, #3300]
	ldr	d0, [x23, x28]
	fcmp	d0, #0.0
	b.ls	L12c3f4
	adrp	x8, #3133440
	ldrsw	x8, [x8, #3304]
	ldr	x8, [x23, x8]
	cmp	x8, #1
	b.ne	L12c420
	adrp	x8, #3121152
	ldr	x1, [x8, #1904]  // sel startCloud
	mov	x0, x23
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	ldp	d11, d10, [sp, #80]
	ldp	d13, d12, [sp, #64]
	add	sp, sp, #208
	b	imp_objc_msgSend
L12c3f4:
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	ldp	d11, d10, [sp, #80]
	ldp	d13, d12, [sp, #64]
	add	sp, sp, #208
	ret
L12c420:
	adrp	x19, #3129344
	ldr	x0, [x19, #2784]
	adrp	x8, #3104768
	ldr	x20, [x8, #3920]  // sel array
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, #2784]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, #2784]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	nop
	ldr	x0, [x19, #3704]
	adrp	x8, #3117056
	ldr	x1, [x8, #3256]  // sel functionWithControlPoints::::
	adrp	x8, #1261568
	ldr	s0, [x8, #2416]
	adrp	x8, #1556480
	ldr	s2, [x8, #1728]
	fmov	s3, #1.00000000
	fmov	s1, wzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	ldr	x0, [x19, #3704]
	adrp	x8, #2752512
	ldr	x8, [x8, #1000]
	ldr	x2, [x8]
	adrp	x8, #3112960
	ldr	x1, [x8, #3080]  // sel functionWithName:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	mov	w19, #0
	adrp	x8, #3108864
	ldr	x26, [x8, #4048]  // sel CGPath
	adrp	x8, #3104768
	ldr	x27, [x8, #3936]  // sel addObject:
	nop
	ldr	x25, [x8, #2744]
	fmov	d9, xzr
	fmov	d10, #5.00000000
	adrp	x8, #1261568
	ldr	d11, [x8, #2968]
	fmov	d12, #1.00000000
L12c504:
	and	w8, w19, #0xff
	mov	w9, #52429
	movk	w9, #52428, lsl #16
	umull	x9, w8, w9
	lsr	x9, x9, #34
	add	w9, w9, w9, lsl #2
	sub	w8, w8, w9
	adrp	x9, #2830336
	add	x9, x9, #136
	ldr	x0, [x9, w8, uxtw #3]
	mov	x24, x23
	mov	x20, x28
	ldr	d0, [x23, x28]
	bl	sub_12b004
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x23
	bl	imp_objc_release
	fdiv	d8, d9, d10
	mov	x0, x21
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	adrp	x8, #3129344
	ldr	x0, [x8, #2576]
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	cmp	w19, #5
	b.eq	L12c640
	mov	x0, x21
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	adrp	x8, #3129344
	ldr	x0, [x8, #2576]
	fadd	d0, d8, d11
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldp	x23, x2, [sp, #40]
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x27
	ldr	x2, [sp, #56]
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	fadd	d9, d9, d12
	add	w19, w19, #1
	mov	x23, x24
	mov	x28, x20
	b	L12c504
L12c640:
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #3129344
	ldr	x0, [x8, #3384]
	adrp	x8, #3108864
	ldr	x27, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #2871296  // str "path"
	add	x2, x2, #1632
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3112960
	ldr	x1, [x8]  // sel setValues:
	str	x21, [sp, #32]
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #3117056
	ldr	x1, [x8, #3312]  // sel setKeyTimes:
	mov	x0, x26
	str	x22, [sp, #16]
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #3117056
	ldr	x1, [x8, #3704]  // sel setTimingFunctions:
	mov	x0, x26
	ldr	x20, [sp, #40]
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #3112960
	ldr	x1, [x8, #8]  // sel setDuration:
	str	x1, [sp, #24]
	fmov	d0, #3.25000000
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #3112960
	ldr	x1, [x8, #16]  // sel setRepeatCount:
	str	x1, [sp, #8]
	mov	w8, #2139095040
	fmov	s8, w8
	mov	x0, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #3112960
	ldr	x22, [x8, #744]  // sel setRemovedOnCompletion:
	mov	x0, x26
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3133440
	ldrsw	x19, [x8, #3292]
	ldr	x0, [x24, x19]
	adrp	x8, #3112960
	ldr	x21, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #2912256  // str "morph"
	add	x3, x3, #128
	mov	x1, x21
	mov	x2, x26
	bl	imp_objc_msgSend
	adrp	x8, #3129344
	ldr	x0, [x8, #3480]
	adrp	x2, #2863104  // str "transform.rotation.z"
	add	x2, x2, #2816
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x23, #3129344
	ldr	x0, [x23, #2576]
	adrp	x8, #3104768
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3112960
	ldr	x1, [x8, #728]  // sel setFromValue:
	mov	x0, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [x23, #2576]
	adrp	x8, #1261568
	ldr	d0, [x8, #3392]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3112960
	ldr	x1, [x8, #736]  // sel setToValue:
	mov	x0, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #1261568
	ldr	d0, [x8, #3944]
	mov	x0, x27
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #8]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x24, x19]
	adrp	x3, #2924544  // str "spin"
	add	x3, x3, #1504
	mov	x1, x21
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
L12c850:
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	ldp	d11, d10, [sp, #80]
	ldp	d13, d12, [sp, #64]
	add	sp, sp, #208
	b	imp_objc_release

// @function 12c96c CLDMorphLoader -stopAnimating v16@0:8
CLDMorphLoader_stopAnimating_12c96c:
	sub	sp, sp, #288
	stp	x28, x27, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x20, x0
	adrp	x8, #2752512
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	adrp	x8, #3133440
	ldrsw	x8, [x8, #3308]
	strb	wzr, [x0, x8]
	adrp	x8, #3133440
	ldrsw	x8, [x8, #3292]
	ldr	x0, [x0, x8]
	adrp	x8, #3117056
	ldr	x19, [x8, #3024]  // sel removeAllAnimations
	mov	x1, x19
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #3133440
	ldrsw	x8, [x8, #3296]
	ldr	x0, [x20, x8]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3104768
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L12ca68
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
L12ca10:
	mov	x24, #0
L12ca14:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L12ca2c
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L12ca2c:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x24, lsl #3]
	mov	x1, x19
	bl	imp_objc_msgSend
	add	x24, x24, #1
	cmp	x24, x22
	b.lo	L12ca14
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L12ca10
L12ca68:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #2752512
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L12caa4
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #288
	ret
L12caa4:
	bl	imp___stack_chk_fail

// @function 12caa8 CLDMorphLoader -.cxx_destruct v16@0:8
CLDMorphLoader__cxx_destruct_12caa8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3133440
	ldrsw	x8, [x8, #3296]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3133440
	ldrsw	x8, [x8, #3292]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
