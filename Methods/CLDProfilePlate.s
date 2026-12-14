// @function 23d224 CLDProfilePlate -init @16@0:8
CLDProfilePlate_init_23d224:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	adrp	x8, #1634304
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2015232
	ldr	x8, [x8, #1712]
	stp	x0, x8, [sp, #72]
	adrp	x8, #1986560
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #1634304
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	add	x0, sp, #72
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L23d5d8
	adrp	x8, #1986560
	ldr	x20, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1986560
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #16.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1634304
	ldr	x8, [x8, #840]
	ldr	x21, [x8]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1986560
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1986560
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2011136
	ldr	x0, [x8, #2648]
	adrp	x8, #1986560
	ldr	x20, [x8, #3184]  // sel new
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2019328
	ldrsw	x25, [x8, #904]
	ldr	x8, [x19, x25]
	str	x0, [x19, x25]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x25]
	adrp	x8, #1986560
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x27, #2011136
	ldr	x0, [x27, #2656]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2019328
	ldrsw	x26, [x8, #908]
	ldr	x8, [x19, x26]
	str	x0, [x19, x26]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x28, #2011136
	ldr	x0, [x28, #2640]
	adrp	x8, #1986560
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1634304
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	adrp	x8, #1986560
	ldr	x22, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #15.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x19, x26]
	adrp	x8, #1986560
	ldr	x23, [x8, #3056]  // sel setFont:
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2011136
	ldr	x0, [x8, #2696]
	adrp	x8, #2002944
	ldr	x1, [x8, #856]  // sel labelColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x19, x26]
	adrp	x8, #1986560
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x27, #2656]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2019328
	ldrsw	x24, [x8, #912]
	ldr	x8, [x19, x24]
	str	x0, [x19, x24]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x28, #2640]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1634304
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	fmov	d0, #13.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x24]
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, x24]
	adrp	x8, #1986560
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	w2, #4
	bl	imp_objc_msgSend
	ldr	x0, [x19, x24]
	adrp	x8, #1994752
	ldr	x1, [x8, #1528]  // sel setLineBreakMode:
	mov	w2, #4
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	ldr	x8, [x19, x25]
	str	x8, [sp, #88]
	ldr	x8, [x19, x26]
	str	x8, [sp, #96]
	ldr	x8, [x19, x24]
	str	x8, [sp, #104]
	adrp	x8, #2011136
	ldr	x0, [x8, #2592]
	adrp	x8, #1986560
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #88
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1986560
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #112
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L23d5d0
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
	adrp	x25, #1986560
L23d570:
	mov	x26, #0
	ldr	x23, [x25, #3032]
L23d578:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L23d590
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L23d590:
	ldr	x8, [sp, #8]
	ldr	x2, [x8, x26, lsl #3]
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	add	x26, x26, #1
	cmp	x26, x22
	b.lo	L23d578
	mov	x2, sp
	add	x3, sp, #112
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L23d570
L23d5d0:
	mov	x0, x20
	bl	imp_objc_release
L23d5d8:
	ldur	x8, [x29, #-96]
	adrp	x9, #1634304
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L23d614
	mov	x0, x19
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	ret
L23d614:
	bl	imp___stack_chk_fail

// @function 23d618 CLDProfilePlate -fillKind:uid: v32@0:8@16@24
CLDProfilePlate_fillKind_uid__23d618:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x3
	mov	x19, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #1990656
	ldr	x1, [x8, #2312]  // sel setKind:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #1990656
	ldr	x1, [x8, #3536]  // sel setUid:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #1986560
	ldr	x20, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #1871872  // str "bad"
	add	x2, x2, #768
	mov	x1, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L23d6b8
	mov	w23, #18509
	movk	w23, #229, lsl #16
	b	L23d6e4
L23d6b8:
	adrp	x2, #1794048  // str "frame"
	add	x2, x2, #2208
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	w0, #0
	mov	w8, #44379
	movk	w8, #46, lsl #16
	mov	w9, #42049
	movk	w9, #217, lsl #16
	csel	w23, w9, w8, ne
L23d6e4:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x25, #2011136
	ldr	x0, [x25, #2696]
	lsr	w8, w23, #16
	ucvtf	d0, w8
	nop
	ldr	d1, #144736
	fdiv	d8, d0, d1
	mov	w8, #237
	and	w8, w8, w23, lsr #8
	ucvtf	d0, w8
	fdiv	d9, d0, d1
	mov	w8, #95
	and	w8, w23, w8
	ucvtf	d0, w8
	adrp	x8, #1990656
	ldr	x23, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	fdiv	d10, d0, d1
	nop
	ldr	d3, #144668
	mov	x1, x23
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1986560
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x25, #2696]
	nop
	ldr	d3, #143740
	mov	x1, x23
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	adrp	x8, #1986560
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #1986560
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #1986560
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x2, #1794048  // str "frame"
	add	x2, x2, #2208
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2011136
	adrp	x9, #1986560
	adrp	x25, #1994752
	cbz	w0, L23d860
	ldr	x0, [x8, #2928]
	ldr	x1, [x9, #2720]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [x25, #3952]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_23db44
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	w28, #1
	b	L23d868
L23d860:
	mov	w28, #0
	mov	x26, #0
L23d868:
	adrp	x8, #2019328
	ldrsw	x27, [x8, #904]
	ldr	x0, [x19, x27]
	adrp	x8, #1986560
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x26
	bl	imp_objc_msgSend
	cbz	w28, L23d8a0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L23d8a0:
	ldr	x0, [x19, x27]
	tbz	w23, #0, L23d8e4
	adrp	x8, #1986560
	ldr	x1, [x8, #3592]  // sel image
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cmp	x0, #0
	cset	w2, eq
	ldr	x0, [x19, x27]
	adrp	x8, #1986560
	ldr	x1, [x8, #3160]  // sel setHidden:
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	b	L23d8f4
L23d8e4:
	adrp	x8, #1986560
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
L23d8f4:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x2, #1794048  // str "frame"
	add	x2, x2, #2208
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L23d984
	adrp	x8, #2011136
	ldr	x0, [x8, #2928]
	adrp	x8, #1986560
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #1994752
	ldr	x1, [x8, #3952]  // sel frameIDForUID:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	sub_23b650
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	b	L23d9c8
L23d984:
	adrp	x2, #1871872  // str "bad"
	add	x2, x2, #768
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L23d9b0
	adrp	x0, #1810432  // str "\u041d\u0435 \u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u0443\u0435\u043c\u044b\u0439"
	add	x0, x0, #2976
	bl	sub_38ac0
	mov	x29, x29
	b	L23d9c0
L23d9b0:
	adrp	x0, #1810432  // str "\u0420\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u0443\u0435\u043c\u044b\u0439"
	add	x0, x0, #3008
	bl	sub_38ac0
	mov	x29, x29
L23d9c0:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
L23d9c8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	tbz	w23, #0, L23d9e8
	mov	w25, #0
	mov	x23, x24
	b	L23da34
L23d9e8:
	adrp	x2, #1871872  // str "bad"
	add	x2, x2, #768
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #1880064  // str "\u2705 "
	add	x8, x8, #768
	adrp	x9, #1880064  // str "\u26d4 "
	add	x9, x9, #736
	cmp	w0, #0
	csel	x0, x9, x8, ne
	adrp	x8, #1986560
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w25, #1
L23da34:
	adrp	x8, #2019328
	ldrsw	x8, [x8, #908]
	ldr	x0, [x19, x8]
	adrp	x8, #1986560
	ldr	x20, [x8, #3192]  // sel setText:
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w25, L23da60
	mov	x0, x23
	bl	imp_objc_release
L23da60:
	mov	x0, x22
	mov	x1, x21
	bl	sub_23db9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2019328
	ldrsw	x25, [x8, #912]
	ldr	x0, [x19, x25]
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2011136
	ldr	x0, [x8, #2696]
	adrp	x8, #2002944
	ldr	x1, [x8, #856]  // sel labelColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1986560
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	nop
	ldr	d0, #142172
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x19, x25]
	adrp	x8, #1986560
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1994752
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	b	imp_objc_release

// @function 23dd54 CLDProfilePlate -layoutSubviews v16@0:8
CLDProfilePlate_layoutSubviews_23dd54:
	sub	sp, sp, #144
	stp	d15, d14, [sp, #16]
	stp	d13, d12, [sp, #32]
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	adrp	x8, #2015232
	ldr	x8, [x8, #1712]
	stp	x0, x8, [sp]
	adrp	x8, #1990656
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #1986560
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	adrp	x8, #2019328
	ldrsw	x22, [x8, #904]
	ldr	x0, [x19, x22]
	adrp	x8, #1990656
	ldr	x1, [x8, #1464]  // sel isHidden
	bl	imp_objc_msgSend
	adrp	x8, #2019328
	ldrsw	x23, [x8, #916]
	fmov	d8, #14.00000000
	tbz	w0, #0, L23de00
	ldr	x0, [x19, x23]
	adrp	x8, #1986560
	ldr	x21, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #1794048  // str "frame"
	add	x2, x2, #2208
	mov	x1, x21
	bl	imp_objc_msgSend
	cbnz	w0, L23de08
	b	L23de2c
L23de00:
	adrp	x8, #1986560
	ldr	x21, [x8, #3512]  // sel isEqualToString:
L23de08:
	ldr	x0, [x19, x23]
	adrp	x2, #1794048  // str "frame"
	add	x2, x2, #2208
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	w0, #0
	nop
	ldr	d0, #144132
	fcsel	d8, d0, d8, ne
L23de2c:
	fsub	d0, d9, d8
	fmov	d1, #-14.00000000
	fadd	d9, d0, d1
	adrp	x8, #2019328
	ldrsw	x23, [x8, #908]
	ldr	x0, [x19, x23]
	adrp	x8, #1990656
	ldr	x1, [x8, #1608]  // sel font
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1994752
	ldr	x1, [x8, #480]  // sel lineHeight
	bl	imp_objc_msgSend
	frintp	d10, d0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2019328
	ldrsw	x24, [x8, #912]
	ldr	x0, [x19, x24]
	adrp	x8, #1986560
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1728512  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	mov	v0.16b, v9.16b
	bl	sub_23df8c
	mov	v11.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	fmov	d13, #3.00000000
	fadd	d0, d10, d13
	fadd	d12, d0, d11
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fsub	d0, d3, d12
	fmov	d14, #0.50000000
	fmul	d0, d0, d14
	fmov	d1, #11.00000000
	fmaxnm	d12, d0, d1
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x8, #-4592545720011063296
	fmov	d0, x8
	fadd	d0, d3, d0
	fmul	d1, d0, d14
	ldr	x0, [x19, x22]
	adrp	x8, #1986560
	ldr	x20, [x8, #3120]  // sel setFrame:
	mov	x8, #4630826316843712512
	fmov	d2, x8
	fmov	d0, #14.00000000
	mov	x1, x20
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	mov	x1, x20
	mov	v0.16b, v8.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	fadd	d0, d10, d12
	fadd	d1, d0, d13
	ldr	x0, [x19, x24]
	mov	x1, x20
	mov	v0.16b, v8.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	ldp	d13, d12, [sp, #32]
	ldp	d15, d14, [sp, #16]
	add	sp, sp, #144
	ret

// @function 23e1a8 CLDProfilePlate -.cxx_destruct v16@0:8
CLDProfilePlate__cxx_destruct_23e1a8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2015232
	ldrsw	x8, [x8, #912]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2015232
	ldrsw	x8, [x8, #908]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2015232
	ldrsw	x8, [x8, #904]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2015232
	ldrsw	x8, [x8, #920]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2015232
	ldrsw	x8, [x8, #916]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
