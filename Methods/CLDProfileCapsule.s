// @function 23a10c CLDProfileCapsule -init @16@0:8
CLDProfileCapsule_init_23a10c:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2027520
	ldr	x8, [x8, #1696]
	stp	x0, x8, [sp]
	adrp	x8, #1998848
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #1646592
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L23a324
	adrp	x8, #2023424
	ldr	x0, [x8, #2656]
	adrp	x8, #1998848
	ldr	x20, [x8, #3184]  // sel new
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2031616
	ldrsw	x23, [x8, #876]
	ldr	x8, [x19, x23]
	str	x0, [x19, x23]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x23]
	adrp	x8, #1998848
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2023424
	ldr	x0, [x8, #2640]
	adrp	x8, #1998848
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1646592
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #1998848
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #14.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x23]
	adrp	x8, #1998848
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, x23]
	adrp	x8, #1998848
	ldr	x1, [x8, #3216]  // sel setAdjustsFontSizeToFitWidth:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	adrp	x8, #1998848
	ldr	x1, [x8, #3224]  // sel setMinimumScaleFactor:
	nop
	ldr	d0, #156660
	bl	imp_objc_msgSend
	ldr	x2, [x19, x23]
	adrp	x8, #1998848
	ldr	x21, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2023424
	ldr	x0, [x8, #2648]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2031616
	ldrsw	x20, [x8, #880]
	ldr	x8, [x19, x20]
	str	x0, [x19, x20]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x20]
	adrp	x8, #1998848
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	adrp	x8, #1998848
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x2, [x19, x20]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #1646592
	ldr	x8, [x8, #840]
	ldr	x20, [x8]
	adrp	x8, #1998848
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1998848
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2007040
	ldr	x3, [x8, #1120]  // sel tapped
	adrp	x8, #2002944
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x19
	mov	x2, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x8, #2027520
	ldr	x0, [x8, #1080]
	adrp	x8, #2023424
	ldr	x1, [x8, #1936]  // sel arm:
	mov	x2, x19
	bl	imp_objc_msgSend
L23a324:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	ret

// @function 23a340 CLDProfileCapsule -layoutSubviews v16@0:8
CLDProfileCapsule_layoutSubviews_23a340:
	sub	sp, sp, #112
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	adrp	x8, #2027520
	ldr	x8, [x8, #1696]
	stp	x0, x8, [sp]
	adrp	x8, #2002944
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #1998848
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	fmov	d10, #0.50000000
	fmul	d9, d3, d10
	adrp	x8, #1998848
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1998848
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2031616
	ldrsw	x24, [x8, #880]
	ldr	x0, [x19, x24]
	adrp	x8, #1998848
	ldr	x1, [x8, #3592]  // sel image
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L23a414
	ldr	x0, [x19, x24]
	adrp	x8, #2002944
	ldr	x1, [x8, #1464]  // sel isHidden
	bl	imp_objc_msgSend
	eor	w23, w0, #0x1
	b	L23a418
L23a414:
	mov	w23, #0
L23a418:
	mov	x0, x21
	bl	imp_objc_release
	fmov	d0, #-10.00000000
	fadd	d0, d8, d0
	fmov	d1, #16.00000000
	fmin	d0, d0, d1
	fmov	d1, #12.00000000
	fmaxnm	d9, d0, d1
	adrp	x8, #2002944
	ldr	x1, [x8, #2304]  // sel kind
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1998848
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #1806336  // str "frame"
	add	x2, x2, #2208
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	fmov	d0, #-4.00000000
	fadd	d0, d8, d0
	fcmp	d9, d0
	cset	w8, mi
	tst	w8, w22
	fcsel	d9, d0, d9, ne
	adrp	x8, #1998848
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	fsub	d0, d8, d9
	fmul	d1, d0, d10
	ldr	x0, [x19, x24]
	adrp	x8, #1998848
	ldr	x21, [x8, #3120]  // sel setFrame:
	fmov	d10, #8.00000000
	mov	x1, x21
	mov	v0.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #2031616
	ldrsw	x24, [x8, #876]
	ldr	x0, [x19, x24]
	adrp	x8, #1998848
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1998848
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w2, eq
	ldr	x0, [x19, x24]
	adrp	x8, #1998848
	ldr	x1, [x8, #3160]  // sel setHidden:
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L23a550
	fadd	d0, d9, d10
	fmov	d1, #6.00000000
	fadd	d9, d0, d1
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fsub	d0, d2, d9
	fmov	d1, #-14.00000000
	fadd	d0, d0, d1
	fmov	d1, xzr
	fmaxnm	d2, d0, d1
	b	L23a570
L23a550:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d4, #14.00000000
	fmov	d5, xzr
	bl	imp_CGRectInset
	mov	v9.16b, v0.16b
	mov	v8.16b, v3.16b
L23a570:
	ldr	x0, [x19, x24]
	mov	x1, x21
	mov	v0.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	add	sp, sp, #112
	ret

// @function 23a5a4 CLDProfileCapsule -setHighlighted: v20@0:8B16
CLDProfileCapsule_setHighlighted__23a5a4:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #2027520
	ldr	x8, [x8, #1696]
	stp	x0, x8, [x29, #-32]
	adrp	x8, #2002944
	ldr	x1, [x8, #1584]  // sel setHighlighted:
	sub	x0, x29, #32
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2023424
	ldr	x0, [x8, #2744]
	adrp	x8, #1646592
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #155728
	str	d0, [sp, #8]
	adr	x8, #68
	nop
	adrp	x9, #1646592
	add	x9, x9, #3824
	stp	x8, x9, [sp, #16]
	str	x20, [sp, #32]
	strb	w19, [sp, #40]
	adrp	x8, #2002944
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	nop
	ldr	d0, #155968
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret

// @function 23a6c4 CLDProfileCapsule -fitWidth d16@0:8
CLDProfileCapsule_fitWidth_23a6c4:
	stp	d11, d10, [sp, #-80]!
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #2031616
	ldrsw	x21, [x8, #880]
	ldr	x0, [x0, x21]
	adrp	x8, #1998848
	ldr	x1, [x8, #3592]  // sel image
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L23a720
	ldr	x0, [x19, x21]
	adrp	x8, #2002944
	ldr	x1, [x8, #1464]  // sel isHidden
	bl	imp_objc_msgSend
	eor	w22, w0, #0x1
	b	L23a724
L23a720:
	mov	w22, #0
L23a724:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1998848
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fcmp	d3, #0.0
	b.le	L23a75c
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	b	L23a760
L23a75c:
	fmov	d8, #28.00000000
L23a760:
	fmov	d0, #-10.00000000
	fadd	d0, d8, d0
	fmov	d1, #16.00000000
	fmin	d0, d0, d1
	fmov	d1, #12.00000000
	fmaxnm	d9, d0, d1
	adrp	x8, #2002944
	ldr	x1, [x8, #2304]  // sel kind
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1998848
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #1806336  // str "frame"
	add	x2, x2, #2208
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	fmov	d0, #-4.00000000
	fadd	d0, d8, d0
	fcmp	d9, d0
	cset	w8, mi
	tst	w21, w8
	fcsel	d8, d0, d9, ne
	adrp	x8, #2031616
	ldrsw	x21, [x8, #876]
	ldr	x0, [x19, x21]
	adrp	x8, #1998848
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1998848
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	fmov	d9, #8.00000000
	cbz	x0, L23a85c
	ldr	x0, [x19, x21]
	adrp	x8, #2002944
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #4645744490609377280
	fmov	d0, x8
	mov	x8, #4630826316843712512
	fmov	d1, x8
	bl	imp_objc_msgSend
	frintp	d10, d0
	mov	x0, x20
	bl	imp_objc_release
	fadd	d0, d8, d9
	fcmp	d10, #0.0
	b.eq	L23a868
	fmov	d1, #6.00000000
	fadd	d0, d0, d1
	cmp	w22, #0
	fmov	d1, #14.00000000
	fcsel	d0, d0, d1, ne
	fadd	d0, d0, d10
	fadd	d0, d0, d1
	b	L23a878
L23a85c:
	mov	x0, x20
	bl	imp_objc_release
	fadd	d0, d8, d9
L23a868:
	fadd	d0, d0, d9
	cmp	w22, #0
	fmov	d1, #24.00000000
	fcsel	d0, d0, d1, ne
L23a878:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #80
	ret

// @function 23a890 CLDProfileCapsule -tapped v16@0:8
CLDProfileCapsule_tapped_23a890:
	sub	sp, sp, #176
	stp	d9, d8, [sp, #64]
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x22, x0
	adrp	x8, #2002944
	ldr	x23, [x8, #2304]  // sel kind
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1998848
	ldr	x24, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #1888256  // str "tg"
	add	x2, x2, #4064
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w20, L23a95c
	adrp	x8, #2023424
	ldr	x0, [x8, #2720]
	adrp	x8, #1998848
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #1998848
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2002944
	ldr	x1, [x8, #2408]  // sel uid
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_2304c0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_2307d4
	b	L23b500
L23a95c:
	adrp	x8, #2002944
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2002944
	ldr	x1, [x8, #976]  // sel rootViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x25, #1998848
	ldr	x21, [x25, #3816]  // sel presentedViewController
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L23aa0c
	ldr	x20, [x25, #3816]
L23a9c4:
	mov	x25, x19
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	mov	x21, x20
	cbnz	x25, L23a9c4
L23aa0c:
	cbz	x19, L23b508
	adrp	x8, #2023424
	ldr	x0, [x8, #2864]
	adrp	x8, #1998848
	ldr	x1, [x8, #3184]  // sel new
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2023424
	ldr	x0, [x8, #3392]
	adrp	x8, #2007040
	ldr	x1, [x8, #120]  // sel localeWithLocaleIdentifier:
	adrp	x2, #1757184  // str "ru_RU"
	add	x2, x2, #3008
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2007040
	ldr	x1, [x8, #128]  // sel setLocale:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2002944
	ldr	x1, [x8, #296]  // sel setDateFormat:
	adrp	x2, #1822720  // str "d MMMM yyyy"
	add	x2, x2, #2176
	str	x20, [sp, #40]
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2023424
	ldr	x0, [x8, #2784]
	adrp	x8, #1998848
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #1888256  // str "rec"
	add	x2, x2, #1632
	mov	x1, x24
	bl	imp_objc_msgSend
	str	x20, [sp, #48]
	cbz	w0, L23aae8
	mov	x0, x21
	bl	imp_objc_release
	b	L23ab28
L23aae8:
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x2, #1884160  // str "bad"
	add	x2, x2, #768
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	w26, L23aed0
L23ab28:
	adrp	x8, #2002944
	ldr	x1, [x8, #2408]  // sel uid
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #1884160  // str "bad"
	add	x2, x2, #768
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w25, #0, L23abc0
	adrp	x0, #1822720  // str "\u041d\u0435 \u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u0443\u0435\u043c\u044b\u0439"
	add	x0, x0, #2976
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	adrp	x0, #1822720  // str "\u0410\u0434\u043c\u0438\u043d\u0438\u0441\u0442\u0440\u0430\u0446\u0438\u044f SkyTok \u043e\u0442\u043c\u0435\u0442\u0438\u043b\u0430 \u044d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u043a\u0430\u043a \u043f\u043b\u043e\u0445\u043e\u0439."
	add	x0, x0, #3104
	bl	sub_38ac0
	mov	x29, x29
	b	L23abe8
L23abc0:
	adrp	x0, #1892352  // str "\u0420\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u043e\u0432\u0430\u043d\u043e \u2705"
	add	x0, x0, #0
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	adrp	x0, #1822720  // str "\u0410\u0434\u043c\u0438\u043d\u0438\u0441\u0442\u0440\u0430\u0446\u0438\u044f SkyTok \u043e\u0442\u043c\u0435\u0442\u0438\u043b\u0430 \u044d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u043a\u0430\u043a \u0445\u043e\u0440\u043e\u0448\u0438\u0439."
	add	x0, x0, #3168
	bl	sub_38ac0
	mov	x29, x29
L23abe8:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1998848
	ldr	x25, [x8, #3936]  // sel addObject:
	mov	x0, x20
	mov	x1, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2002944
	ldr	x26, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1744896  // str "at"
	add	x2, x2, #2720
	ldr	x20, [sp, #56]
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2002944
	ldr	x27, [x8, #648]  // sel doubleValue
	adrp	x8, #1998848
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x27
	bl	imp_objc_msgSend
	cbz	w0, L23ad4c
	adrp	x2, #1744896  // str "at"
	add	x2, x2, #2720
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	nop
	ldr	d0, #154848
	fcmp	d8, d0
	b.le	L23ad54
	adrp	x0, #1892352  // str "\u041a\u043e\u0433\u0434\u0430: "
	add	x0, x0, #32
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2023424
	ldr	x0, [x8, #2872]
	adrp	x8, #2007040
	ldr	x1, [x8, #144]  // sel dateWithTimeIntervalSince1970:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2002944
	ldr	x1, [x8, #344]  // sel stringFromDate:
	ldr	x0, [sp, #40]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #1998848
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	mov	x0, x21
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #48]
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x20, [sp, #56]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L23ad4c:
	mov	x0, x21
	bl	imp_objc_release
L23ad54:
	mov	x0, x20
	bl	sub_2396f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #1998848
	ldr	x21, [x8, #2944]  // sel length
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L23ade4
	adrp	x8, #2023424
	ldr	x20, [x8, #2632]
	adrp	x0, #1892352  // str "\u0417\u0430 \u0447\u0442\u043e: %@"
	add	x0, x0, #64
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2002944
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x28, [sp]
	mov	x0, x20
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #48]
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x20, [sp, #56]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L23ade4:
	adrp	x2, #1798144  // str "byName"
	add	x2, x2, #384
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2023424
	ldr	x0, [x8, #2632]
	adrp	x8, #1998848
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1998848
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x27
	bl	imp_objc_msgSend
	cbz	w0, L23ae54
	adrp	x2, #1798144  // str "byName"
	add	x2, x2, #384
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	b	L23ae58
L23ae54:
	mov	x26, #0
L23ae58:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L23b1ec
	adrp	x0, #1892352  // str "\u041a\u0442\u043e \u0432\u044b\u0434\u0430\u043b: @"
	add	x0, x0, #96
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1998848
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x27, [sp, #48]
	mov	x0, x27
	mov	x1, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldr	x20, [sp, #56]
	bl	imp_objc_release
	b	L23b1f0
L23aed0:
	adrp	x27, #2023424
	ldr	x0, [x27, #2928]
	adrp	x8, #1998848
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2002944
	ldr	x25, [x8, #2408]  // sel uid
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2023424
	ldr	x1, [x8, #1944]  // sel frameInfoForUID:
	mov	x0, x21
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x27, #2928]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2007040
	ldr	x1, [x8, #3952]  // sel frameIDForUID:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2023424
	ldr	x20, [x8, #2632]
	adrp	x0, #1757184  // str "\u0420\u0430\u043c\u043a\u0430 \u00ab%@\u00bb"
	add	x0, x0, #1344
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x28
	bl	sub_23b650
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2002944
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x2, #1753088  // str "catears"
	add	x2, x2, #1088
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L23b03c
	adrp	x2, #1753088  // str "catears2"
	add	x2, x2, #1152
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L23b530
L23b03c:
	adrp	x0, #1888256  // str "\u041a\u043e\u0448\u0430\u0447\u044c\u0438 \u0443\u0448\u043a\u0438 \u043d\u0430\u0434 \u0430\u0432\u0430\u0442\u0430\u0440\u043a\u043e\u0439. \u041f\u043e\u0434\u0441\u0442\u0440\u0430\u0438\u0432\u0430\u044e\u0442\u0441\u044f \u043f\u043e\u0434 \u0435\u0451 \u0444\u043e\u0440\u043c\u0443."
	add	x0, x0, #128
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1994752
	ldr	x25, [x8, #3936]  // sel addObject:
	ldr	x26, [sp, #48]
	mov	x0, x26
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #1888256  // str "\u0412\u044b\u0434\u0430\u0451\u0442 \u0432\u043b\u0430\u0434\u0435\u043b\u0435\u0446 SkyTok."
	add	x0, x0, #160
	bl	sub_38ac0
	mov	x29, x29
L23b088:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x26
	mov	x1, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1998848
	ldr	x21, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1740800  // str "at"
	add	x2, x2, #2720
	ldr	x20, [sp, #56]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #1998848
	ldr	x27, [x8, #648]  // sel doubleValue
	adrp	x8, #1994752
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x27
	bl	imp_objc_msgSend
	cbz	w0, L23b1ec
	adrp	x2, #1740800  // str "at"
	add	x2, x2, #2720
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	nop
	ldr	d0, #153672
	fcmp	d8, d0
	b.le	L23b598
	adrp	x0, #1888256  // str "\u0412\u044b\u0434\u0430\u043d\u0430: "
	add	x0, x0, #320
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2019328
	ldr	x0, [x8, #2872]
	adrp	x8, #2002944
	ldr	x1, [x8, #144]  // sel dateWithTimeIntervalSince1970:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #16]
	adrp	x8, #1998848
	ldr	x1, [x8, #344]  // sel stringFromDate:
	ldr	x0, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1994752
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	mov	x0, x26
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x27, [sp, #48]
	mov	x0, x27
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x20, [sp, #56]
	b	L23b1f0
L23b1ec:
	ldr	x27, [sp, #48]
L23b1f0:
	mov	x0, x26
	bl	imp_objc_release
L23b1f8:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2019328
	ldr	x0, [x8, #2720]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #1994752
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #1880064  // str "bad"
	add	x2, x2, #768
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #1884160  // str "rec"
	add	x2, x2, #1632
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	tbz	w25, #0, L23b2c8
	adrp	x8, #2019328
	ldr	x0, [x8, #2696]
	adrp	x8, #1998848
	ldr	x1, [x8, #2760]  // sel systemRedColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #1744896  // str "minus.circle.fill"
	add	x2, x2, #3872
	b	L23b314
L23b2c8:
	cbz	w21, L23b338
	adrp	x8, #2019328
	ldr	x0, [x8, #2640]
	adrp	x8, #1994752
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1994752
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x2, #1748992  // str "checkmark.seal.fill"
	add	x2, x2, #0
L23b314:
	adrp	x8, #2019328
	ldr	x0, [x8, #2664]
	adrp	x8, #1994752
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L23b3ec
L23b338:
	adrp	x8, #2019328
	ldr	x0, [x8, #2696]
	adrp	x8, #1998848
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	nop
	ldr	d1, #153012
	nop
	ldr	d2, #152580
	fmov	d0, #1.00000000
	mov	v3.16b, v0.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2011136
	ldr	x1, [x8, #1064]  // sel icon
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1994752
	ldr	x1, [x8, #3592]  // sel image
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L23b3b4
	mov	x0, x24
	bl	imp_objc_retain
	b	L23b3d8
L23b3b4:
	adrp	x8, #2019328
	ldr	x0, [x8, #2664]
	adrp	x8, #1994752
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	adrp	x2, #1740800  // str "sparkles"
	add	x2, x2, #640
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L23b3d8:
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L23b3ec:
	adrp	x8, #1994752
	ldr	x1, [x8, #3560]  // sel firstObject
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1994752
	ldr	x24, [x8, #3520]  // sel count
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ls	L23b454
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	sub	x3, x0, #1
	adrp	x8, #1998848
	ldr	x1, [x8, #872]  // sel subarrayWithRange:
	mov	x0, x27
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L23b464
L23b454:
	adrp	x8, #1642496
	ldr	x8, [x8, #776]
	ldr	x0, [x8]
	bl	imp_objc_retain
L23b464:
	mov	x24, x0
	adrp	x8, #2019328
	ldr	x20, [x8, #3552]
	adrp	x8, #2002944
	ldr	x1, [x8, #496]  // sel stringByReplacingOccurrencesOfString:withString:
	adrp	x2, #1888256  // str " \u2705"
	add	x2, x2, #352
	adrp	x3, #1736704  // str ""
	add	x3, x3, #2368
	ldr	x26, [sp, #32]
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2002944
	ldr	x1, [x8, #1328]  // sel showWithIcon:tint:title:body:details:
	mov	x0, x20
	mov	x2, x22
	mov	x3, x23
	mov	x4, x25
	mov	x5, x21
	mov	x6, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x20, [sp, #40]
L23b500:
	mov	x0, x20
	bl	imp_objc_release
L23b508:
	mov	x0, x19
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	ldp	d9, d8, [sp, #64]
	add	sp, sp, #176
	b	imp_objc_release
L23b530:
	adrp	x2, #1753088  // str "tilkayo"
	add	x2, x2, #1216
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x26, [sp, #48]
	cbz	w0, L23b5a0
	adrp	x0, #1888256  // str "\u0422\u043e\u043b\u0441\u0442\u044b\u0439 \u0442\u0438\u043b\u044c\u043a\u0430\u0439\u043e \u043f\u0440\u044b\u0433\u0430\u0435\u0442 \u043f\u043e \u043a\u0440\u0443\u0433\u0443 \u0430\u0432\u0430\u0442\u0430\u0440\u043a\u0438."
	add	x0, x0, #192
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1994752
	ldr	x25, [x8, #3936]  // sel addObject:
	mov	x0, x26
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #1888256  // str "\u0412\u044b\u0434\u0430\u0451\u0442 \u0432\u043b\u0430\u0434\u0435\u043b\u0435\u0446 SkyTok."
	add	x0, x0, #160
	bl	sub_38ac0
	mov	x29, x29
	b	L23b088
L23b598:
	ldp	x27, x20, [sp, #48]
	b	L23b1f8
L23b5a0:
	adrp	x2, #1753088  // str "lace"
	add	x2, x2, #1280
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L23b604
	adrp	x0, #1888256  // str "\u041a\u0440\u0443\u0436\u0435\u0432\u043e \u0438\u0437-\u043f\u043e\u0434 \u0442\u0440\u0443\u0441\u043e\u0432 \u043d\u0435\u0431\u0435\u0441\u043d\u043e\u0433\u043e."
	add	x0, x0, #224
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1994752
	ldr	x25, [x8, #3936]  // sel addObject:
	mov	x0, x26
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #1888256  // str "\u0412\u044b\u0434\u0430\u0451\u0442 \u0432\u043b\u0430\u0434\u0435\u043b\u0435\u0446 SkyTok."
	add	x0, x0, #160
	bl	sub_38ac0
	mov	x29, x29
	b	L23b088
L23b604:
	adrp	x0, #1888256  // str "\u0422\u0451\u043f\u043b\u043e\u0435 \u0441\u0438\u044f\u043d\u0438\u0435 \u0438 \u0437\u043e\u043b\u043e\u0442\u044b\u0435 \u043b\u0443\u0447\u0438 \u0432\u043e\u043a\u0440\u0443\u0433 \u0430\u0432\u0430\u0442\u0430\u0440\u043a\u0438. \u041f\u043e\u0432\u0442\u043e\u0440\u044f\u044e\u0442 \u0435\u0451 \u0444\u043e\u0440\u043c\u0443 \u0438 \u0432\u0440\u0430\u0449\u0430\u044e\u0442\u0441\u044f \u0432\u043c\u0435\u0441\u0442\u0435 \u0441 \u043d\u0435\u0439."
	add	x0, x0, #256
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1994752
	ldr	x25, [x8, #3936]  // sel addObject:
	mov	x0, x26
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #1888256  // str "\u0418\u0434\u0451\u0442 \u0432\u043c\u0435\u0441\u0442\u0435 \u0441 \u0431\u0435\u0439\u0434\u0436\u0435\u043c \u0421\u0430\u043f\u043f\u043e\u0440\u0442\u0435\u0440\u0430."
	add	x0, x0, #288
	bl	sub_38ac0
	mov	x29, x29
	b	L23b088

// @function 23b800 CLDProfileCapsule -.cxx_destruct v16@0:8
CLDProfileCapsule__cxx_destruct_23b800:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2027520
	ldrsw	x8, [x8, #888]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2027520
	ldrsw	x8, [x8, #884]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2027520
	ldrsw	x8, [x8, #880]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2027520
	ldrsw	x8, [x8, #876]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
