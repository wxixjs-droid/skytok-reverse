// @function 2390ac CLDRecPlate -init @16@0:8
CLDRecPlate_init_2390ac:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #2031616
	ldr	x8, [x8, #1688]
	stp	x0, x8, [sp]
	adrp	x8, #2002944
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #1650688
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L239268
	adrp	x8, #2002944
	ldr	x20, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2002944
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #17.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1650688
	ldr	x8, [x8, #840]
	ldr	x21, [x8]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2002944
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2027520
	ldr	x0, [x8, #2648]
	adrp	x8, #2002944
	ldr	x20, [x8, #3184]  // sel new
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2035712
	ldrsw	x21, [x8, #860]
	ldr	x8, [x19, x21]
	str	x0, [x19, x21]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	adrp	x8, #2002944
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2027520
	ldr	x0, [x8, #2656]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2035712
	ldrsw	x22, [x8, #864]
	ldr	x8, [x19, x22]
	str	x0, [x19, x22]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x22]
	adrp	x8, #2002944
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	adrp	x8, #2011136
	ldr	x1, [x8, #1528]  // sel setLineBreakMode:
	mov	w2, #4
	bl	imp_objc_msgSend
	ldr	x2, [x19, x21]
	adrp	x8, #2002944
	ldr	x20, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x2, [x19, x22]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2027520
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	adrp	x8, #2027520
	ldr	x3, [x8, #64]  // sel tap
	adrp	x8, #2007040
	ldr	x1, [x8, #3880]  // sel initWithTarget:action:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2007040
	ldr	x1, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L239268:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 239280 CLDRecPlate -fill: v24@0:8@16
CLDRecPlate_fill__239280:
	sub	sp, sp, #208
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x21, x0
	adrp	x8, #1650688
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	adrp	x8, #2027520
	ldr	x20, [x8, #1912]  // sel setRec:
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x26, #2027520
	ldr	x0, [x26, #2640]
	adrp	x8, #2002944
	ldr	x25, [x8, #2720]  // sel shared
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2002944
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2002944
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	nop
	ldr	d0, #162088
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2002944
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2027520
	ldr	x23, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	adrp	x8, #2007040
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #15.00000000
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2007040
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	adrp	x2, #1757184  // str "checkmark.seal.fill"
	add	x2, x2, #0
	mov	x0, x23
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2035712
	ldrsw	x19, [x8, #860]
	ldr	x0, [x21, x19]
	adrp	x8, #2002944
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	stp	x20, x21, [sp, #24]
	ldr	x0, [x21, x19]
	adrp	x8, #2002944
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #2031616
	ldr	x0, [x8, #1056]
	bl	imp_objc_alloc
	mov	x23, x0
	adrp	x0, #1826816  // str "\u0420\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u0443\u0435\u043c\u044b\u0439"
	add	x0, x0, #3008
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1650688
	ldr	x8, [x8, #208]
	ldr	x8, [x8]
	stp	x8, x25, [sp, #8]
	str	x8, [sp, #72]
	ldr	x0, [x26, #2640]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #1650688
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2002944
	ldr	x25, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #14.00000000
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x26
	bl	imp_objc_release
	str	x28, [sp, #88]
	adrp	x8, #1650688
	ldr	x8, [x8, #216]
	ldr	x19, [x8]
	str	x19, [sp, #80]
	adrp	x8, #2027520
	ldr	x0, [x8, #2696]
	adrp	x8, #2019328
	ldr	x1, [x8, #856]  // sel labelColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #96]
	adrp	x8, #2027520
	ldr	x0, [x8, #2584]
	adrp	x8, #2002944
	ldr	x26, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #88
	add	x3, sp, #72
	mov	x1, x26
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2011136
	ldr	x27, [x8, #2240]  // sel initWithString:attributes:
	mov	x0, x23
	mov	x1, x27
	mov	x2, x24
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	sub_2396f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2002944
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	x0, L23967c
	adrp	x8, #2027520
	ldr	x0, [x8, #3120]
	bl	imp_objc_alloc
	mov	x28, x0
	adrp	x8, #2002944
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #1892352  // str "  \u00b7  "
	add	x0, x0, #3968
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldp	x8, x1, [sp, #8]
	str	x8, [sp, #40]
	adrp	x8, #2027520
	ldr	x0, [x8, #2640]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1650688
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	fmov	d0, #14.00000000
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	stp	x19, x21, [sp, #48]
	adrp	x8, #2027520
	ldr	x0, [x8, #2696]
	adrp	x8, #2023424
	ldr	x1, [x8, #1848]  // sel secondaryLabelColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #64]
	adrp	x8, #2027520
	ldr	x0, [x8, #2584]
	add	x2, sp, #56
	add	x3, sp, #40
	mov	x1, x26
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x28
	mov	x1, x27
	mov	x2, x22
	mov	x3, x25
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #2027520
	ldr	x1, [x8, #1848]  // sel appendAttributedString:
	mov	x0, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L23967c:
	adrp	x8, #2035712
	ldrsw	x8, [x8, #864]
	ldr	x9, [sp, #32]
	ldr	x0, [x9, x8]
	adrp	x8, #2011136
	ldr	x1, [x8, #3328]  // sel setAttributedText:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #1650688
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2396ec
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	add	sp, sp, #208
	ret
L2396ec:
	bl	imp___stack_chk_fail

// @function 2397f8 CLDRecPlate -fitWidth d16@0:8
CLDRecPlate_fitWidth_2397f8:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #2035712
	ldrsw	x8, [x8, #864]
	ldr	x0, [x0, x8]
	adrp	x8, #2007040
	ldr	x1, [x8, #1656]  // sel attributedText
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2027520
	ldr	x1, [x8, #1376]  // sel boundingRectWithSize:options:context:
	nop
	ldr	d0, #159980
	mov	x8, #4629981891913580544
	fmov	d1, x8
	mov	w2, #1
	mov	x3, #0
	bl	imp_objc_msgSend
	frintp	d8, d2
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2027520
	ldr	x1, [x8, #1920]  // sel maxW
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x8, #4630544841867001856
	fmov	d1, x8
	fadd	d1, d8, d1
	fmov	d2, #14.00000000
	fadd	d1, d1, d2
	fcmp	d0, d1
	fcsel	d0, d0, d1, mi
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 23989c CLDRecPlate -layoutSubviews v16@0:8
CLDRecPlate_layoutSubviews_23989c:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #2031616
	ldr	x8, [x8, #1688]
	stp	x0, x8, [sp]
	adrp	x8, #2007040
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2002944
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	nop
	ldr	d0, #161088
	fcmp	d3, d0
	b.mi	L239970
	adrp	x8, #2035712
	ldrsw	x8, [x8, #860]
	ldr	x0, [x19, x8]
	adrp	x8, #2002944
	ldr	x21, [x8, #3120]  // sel setFrame:
	fmov	d0, #12.00000000
	fmov	d1, #8.00000000
	fmov	d2, #18.00000000
	mov	x1, x21
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x8, #-4592827194987773952
	fmov	d0, x8
	fadd	d0, d2, d0
	fmov	d1, #-14.00000000
	fadd	d0, d0, d1
	fmov	d1, xzr
	fmaxnm	d2, d0, d1
	adrp	x8, #2035712
	ldrsw	x8, [x8, #864]
	ldr	x0, [x19, x8]
	mov	x8, #4630544841867001856
	fmov	d0, x8
	mov	x8, #4629981891913580544
	fmov	d3, x8
	fmov	d1, xzr
	mov	x1, x21
	bl	imp_objc_msgSend
L239970:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 239984 CLDRecPlate -tap v16@0:8
CLDRecPlate_tap_239984:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x0
	adrp	x8, #2027520
	ldr	x19, [x8, #2880]
	adrp	x0, #1826816  // str "\u0410\u0434\u043c\u0438\u043d\u0438\u0441\u0442\u0440\u0430\u0446\u0438\u044f SkyTok \u043e\u0442\u043c\u0435\u0442\u0438\u043b\u0430 \u044d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u043a\u0430\u043a \u0445\u043e\u0440\u043e\u0448\u0438\u0439."
	add	x0, x0, #3168
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2007040
	ldr	x1, [x8, #1936]  // sel stringWithString:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2027520
	ldr	x1, [x8, #1928]  // sel rec
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_2396f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2002944
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L239a6c
	adrp	x0, #1892352  // str " \u041f\u0440\u0438\u0447\u0438\u043d\u0430: \u00ab%@\u00bb."
	add	x0, x0, #4000
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2007040
	ldr	x1, [x8, #424]  // sel appendFormat:
	str	x20, [sp]
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L239a6c:
	adrp	x8, #2031616
	ldr	x22, [x8, #24]
	adrp	x0, #1826816  // str "\u0420\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u0443\u0435\u043c\u044b\u0439"
	add	x0, x0, #3008
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2019328
	ldr	x1, [x8, #888]  // sel alertControllerWithTitle:message:preferredStyle:
	mov	x0, x22
	mov	x2, x23
	mov	x3, x19
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2031616
	ldr	x0, [x8, #32]
	adrp	x8, #2019328
	ldr	x1, [x8, #896]  // sel actionWithTitle:style:handler:
	adrp	x2, #1892352  // str "OK"
	add	x2, x2, #4032
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2019328
	ldr	x1, [x8, #904]  // sel addAction:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2007040
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2007040
	ldr	x1, [x8, #976]  // sel rootViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x25, #2002944
	ldr	x24, [x25, #3816]  // sel presentedViewController
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbz	x23, L239bb8
	ldr	x23, [x25, #3816]
L239b70:
	mov	x25, x21
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	mov	x24, x23
	cbnz	x25, L239b70
L239bb8:
	adrp	x8, #2002944
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x21
	mov	x2, x22
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	add	sp, sp, #96
	b	imp_objc_release

// @function 239c80 CLDRecPlate -setMaxW: v24@0:8d16
CLDRecPlate_setMaxW__239c80:
	adrp	x8, #2035712
	ldrsw	x8, [x8, #872]
	str	d0, [x0, x8]
	ret

// @function 239c90 CLDRecPlate -.cxx_destruct v16@0:8
CLDRecPlate__cxx_destruct_239c90:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2035712
	ldrsw	x8, [x8, #868]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2035712
	ldrsw	x8, [x8, #864]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2035712
	ldrsw	x8, [x8, #860]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
