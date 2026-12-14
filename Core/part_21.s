// @function 210018   
sub_210018:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #4423680
	ldr	x22, [x8, #3688]
	mov	x1, x2
	bl	sub_213354
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x22
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 210070   
sub_210070:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #4423680
	ldr	x22, [x8, #3696]
	mov	x1, x2
	bl	sub_213354
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x22
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 2100c8   
sub_2100c8:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_213478
	tbz	w0, #0, L21030c
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	bl	sub_213704
	tbz	w0, #0, L210330
	adrp	x8, #2174976
	ldr	x1, [x8, #1608]  // sel font
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2174976
	ldr	x1, [x8, #1648]  // sel textColor
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2187264
	ldr	x1, [x8, #1760]  // sel textAlignment
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x28, x0
	adrp	x8, #2187264
	ldr	x1, [x8, #2504]  // sel lineBreakMode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2170880
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x26, #0
	cbz	x24, L2102c0
	cbz	x0, L2102c0
	str	x27, [sp, #40]
	adrp	x8, #2199552
	ldr	x0, [x8, #944]
	adrp	x8, #2170880
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x27, x0
	adrp	x8, #2174976
	ldr	x1, [x8, #1160]  // sel setAlignment:
	mov	x2, x28
	bl	imp_objc_msgSend
	adrp	x8, #2179072
	ldr	x1, [x8, #1528]  // sel setLineBreakMode:
	mov	x0, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #2195456
	ldr	x0, [x8, #2912]
	adrp	x8, #1818624
	ldr	x8, [x8, #208]
	ldr	x8, [x8]
	adrp	x9, #1818624
	ldr	x9, [x9, #248]
	ldr	x9, [x9]
	adrp	x10, #2195456
	ldr	x1, [x10, #1336]  // sel dictionaryWithObjectsAndKeys:
	stp	x9, xzr, [sp, #16]
	stp	x8, x27, [sp]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x25, L210270
	adrp	x8, #1818624
	ldr	x8, [x8, #216]
	ldr	x3, [x8]
	adrp	x8, #2174976
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x22
	mov	x2, x25
	bl	imp_objc_msgSend
L210270:
	adrp	x8, #2195456
	ldr	x0, [x8, #3120]
	bl	imp_objc_alloc
	adrp	x8, #2179072
	ldr	x1, [x8, #2240]  // sel initWithString:attributes:
	mov	x2, x23
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x28, x0
	bl	sub_21386c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x27, [sp, #40]
L2102c0:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	cbz	x26, L2103a0
	adrp	x8, #2179072
	ldr	x1, [x8, #3328]  // sel setAttributedText:
	mov	x0, x20
	mov	x2, x26
	bl	imp_objc_msgSend
	b	L2103b8
L21030c:
	mov	x0, x20
	bl	sub_2135a4
L210314:
	adrp	x8, #4423680
	ldr	x8, [x8, #3704]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
	b	L2103c8
L210330:
	adrp	x8, #4423680
	ldr	x8, [x8, #3704]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
	adrp	x8, #2174976
	ldr	x1, [x8, #1608]  // sel font
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	ccmp	x0, x26, #4, ne
	b.eq	L210394
	adrp	x8, #2170880
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
L210394:
	mov	x0, x21
	bl	imp_objc_release
	b	L2103b8
L2103a0:
	adrp	x8, #4423680
	ldr	x8, [x8, #3704]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x23
	blr	x8
L2103b8:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L2103c8:
	mov	x0, x19
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L210314

// @function 2103f8   
sub_2103f8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x22, x1
	mov	x19, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x21, L210528
	adrp	x8, #2170880
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_213478
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w23, L210528
	mov	x0, x21
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4423680
	ldr	x8, [x8, #3712]
	mov	x0, x19
	mov	x1, x22
	mov	x2, x20
	blr	x8
	adrp	x8, #2174976
	ldr	x21, [x8, #1656]  // sel attributedText
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2170880
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L210544
	mov	x0, x19
	bl	sub_213704
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L21054c
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_21386c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2179072
	ldr	x1, [x8, #3328]  // sel setAttributedText:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	b	L210548
L210528:
	adrp	x8, #4423680
	ldr	x8, [x8, #3712]
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	blr	x8
	b	L210550
L210544:
	mov	x0, x22
L210548:
	bl	imp_objc_release
L21054c:
	mov	x21, x20
L210550:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 210570   
sub_210570:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x22, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_21386c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x0, x19
	b.eq	L2106e8
	adrp	x8, #2170880
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L2106ac
	adrp	x8, #1818624
	ldr	x8, [x8, #208]
	ldr	x2, [x8]
	adrp	x8, #2183168
	ldr	x1, [x8, #2464]  // sel attribute:atIndex:effectiveRange:
	mov	x0, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2195456
	ldr	x0, [x8, #3112]
	adrp	x8, #2170880
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2170880
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	w0, L2106a4
	adrp	x8, #2183168
	ldr	x1, [x8, #2472]  // sel fontName
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4423680
	ldr	x0, [x8, #3656]
	adrp	x8, #2195456
	ldr	x1, [x8, #1080]  // sel postscriptName
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2170880
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w26, #0, L2106a4
	adrp	x8, #2220032
	ldr	x1, [x8, #8]
	mov	x0, x21
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L2106a4:
	mov	x0, x23
	bl	imp_objc_release
L2106ac:
	adrp	x8, #4423680
	ldr	x8, [x8, #3720]
	mov	x0, x21
	mov	x1, x22
	mov	x2, x20
	blr	x8
L2106c4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release
L2106e8:
	adrp	x8, #4423680
	ldr	x8, [x8, #3720]
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	blr	x8
	adrp	x8, #2170880
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L2106c4
	adrp	x8, #2174976
	ldr	x1, [x8, #384]  // sel string
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_213478
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w23, #0, L2106c4
	mov	x0, x21
	bl	sub_2135a4
	b	L2106c4
	cmp	w1, #1
	b.ne	L210764
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L2106c4
L210764:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 21076c   
sub_21076c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	cbz	x0, L2107e8
	adrp	x8, #2170880
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_213478
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L2107e8
	mov	x0, x21
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x22
L2107e8:
	adrp	x8, #4423680
	ldr	x8, [x8, #3728]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x8
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 210818   
sub_210818:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x19, x0
	adrp	x8, #4423680
	ldr	x22, [x8, #3736]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	blr	x22
	mov	x0, x21
	bl	sub_213478
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w20, L2108d4
	adrp	x8, #2174976
	ldr	x1, [x8, #1608]  // sel font
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	ccmp	x0, x20, #4, ne
	b.eq	L2108b8
	adrp	x8, #2170880
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
L2108b8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
L2108d4:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 2108e4   
sub_2108e4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	sub_21386c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4423680
	ldr	x8, [x8, #3744]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x8
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 21093c   
sub_21093c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x3
	mov	x21, x1
	mov	x19, x0
	adrp	x8, #4423680
	ldr	x23, [x8, #3752]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	x3, x20
	blr	x23
	mov	x0, x22
	bl	sub_213478
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w20, L210a28
	adrp	x8, #2174976
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2174976
	ldr	x1, [x8, #1608]  // sel font
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	ccmp	x0, x20, #4, ne
	b.eq	L210a00
	adrp	x8, #2170880
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
L210a00:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
L210a28:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 210a3c   
sub_210a3c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x3
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	sub_21386c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4423680
	ldr	x8, [x8, #3760]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	mov	x3, x19
	blr	x8
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 210a9c   
sub_210a9c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4423680
	ldr	x8, [x8, #3768]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x8
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 210af4   
sub_210af4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	sub_21386c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4423680
	ldr	x8, [x8, #3776]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x8
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 210b4c   
sub_210b4c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x19, x0
	adrp	x8, #4423680
	ldr	x22, [x8, #3784]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	blr	x22
	mov	x0, x21
	bl	sub_213478
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w20, L210be4
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2174976
	ldr	x20, [x8, #1656]  // sel attributedText
	adrp	x8, #2170880
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L210bf4
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L210bf8
L210be4:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L210bf4:
	mov	x20, #0
L210bf8:
	mov	x0, x20
	bl	sub_21386c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L210c2c
	cmp	x21, x20
	b.eq	L210c2c
	adrp	x8, #2179072
	ldr	x1, [x8, #3328]  // sel setAttributedText:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
L210c2c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 210c50   
sub_210c50:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4423680
	ldr	x8, [x8, #3792]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x8
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 210ca8   
sub_210ca8:
	adrp	x8, #1818624
	ldr	x8, [x8, #784]
	ldr	x0, [x8]
	b	imp_objc_retainAutoreleaseReturnValue

// @function 210cb8   
sub_210cb8:
	adrp	x8, #1818624
	ldr	x8, [x8, #784]
	ldr	x0, [x8]
	b	imp_objc_retainAutoreleaseReturnValue

// @function 210cc8   
sub_210cc8:
	mov	w0, #0
	ret

// @function 210cd0   
sub_210cd0:
	mov	w0, #0
	ret

// @function 210cd8   
sub_210cd8:
	mov	w0, #0
	ret

// @function 210ce0   
sub_210ce0:
	adrp	x8, #4423680
	ldr	x3, [x8, #3840]
	mov	w2, #0
	br	x3

// @function 210cf0   
sub_210cf0:
	adrp	x8, #4423680
	ldr	x3, [x8, #3848]
	mov	w2, #0
	br	x3

// @function 210d00   
sub_210d00:
	mov	w0, #0
	ret

// @function 210d08   
sub_210d08:
	sub	sp, sp, #176
	stp	d9, d8, [sp, #64]
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x19, x3
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x2, x0
	adrp	x8, #4423680
	ldr	x8, [x8, #3864]
	mov	x0, x21
	mov	x1, x20
	str	x2, [sp, #8]
	mov	x3, x19
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2195456
	ldr	x20, [x8, #2784]
	str	x0, [sp]
	cbz	x0, L210d84
	mov	w22, #0
	mov	x19, x0
	b	L210da0
L210d84:
	adrp	x8, #2195456
	ldr	x0, [x8, #2744]
	adrp	x8, #2170880
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	w22, #1
L210da0:
	adrp	x8, #2174976
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	w22, L210dcc
	mov	x0, x19
	bl	imp_objc_release
L210dcc:
	mov	w24, #0
	adrp	x8, #2170880
	ldr	x22, [x8, #3520]  // sel count
	nop
	ldr	x9, [x8, #3560]
	adrp	x8, #2174976
	ldr	x8, [x8, #1032]  // sel removeObjectAtIndex:
	stp	x8, x9, [sp, #48]
	adrp	x8, #2170880
	ldr	x25, [x8, #2928]  // sel class
	nop
	ldr	x26, [x8, #2936]
	nop
	ldr	x9, [x8, #3600]
	adrp	x8, #2174976
	ldr	x8, [x8, #1608]  // sel font
	stp	x8, x9, [sp, #32]
	adrp	x8, #2174976
	ldr	x9, [x8, #1616]  // sel pointSize
	adrp	x8, #2170880
	ldr	x8, [x8, #3056]  // sel setFont:
	stp	x8, x9, [sp, #16]
	adrp	x8, #2174976
	ldr	x20, [x8, #1304]  // sel subviews
	nop
	fmov	d8, #24.00000000
	ldr	x28, [x8, #1504]
L210e38:
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	w24, #39
	b.hi	L210f64
	cbz	x0, L210f64
	mov	x0, x21
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	ldr	x1, [sp, #48]
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2195456
	ldr	x0, [x8, #2656]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L210f24
	mov	x0, x19
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_213478
	mov	x27, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w27, L210f24
	mov	x0, x19
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	fcsel	d0, d0, d8, ne
	bl	sub_213fe0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x27
	bl	imp_objc_release
	cbz	x23, L210f1c
	mov	x0, x19
	ldr	x1, [sp, #16]
	mov	x2, x23
	bl	imp_objc_msgSend
L210f1c:
	mov	x0, x23
	bl	imp_objc_release
L210f24:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	mov	x1, x28
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	w24, w24, #1
	b	L210e38
L210f64:
	mov	x0, x21
	bl	imp_objc_release
L210f6c:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp]
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	ldp	d9, d8, [sp, #64]
	add	sp, sp, #176
	b	imp_objc_autoreleaseReturnValue
	b	L210fa8
	b	L210fa8
	b	L210fa8
L210fa8:
	cmp	w1, #1
	b.ne	L210fbc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L210f6c
L210fbc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 210fc4   
sub_210fc4:
	mov	w0, #0
	ret

// @function 210fcc   
sub_210fcc:
	mov	w0, #0
	ret

// @function 210fd4   
sub_210fd4:
	mov	w0, #0
	ret

// @function 210fdc   
sub_210fdc:
	mov	w0, #0
	ret

// @function 210fe4   
sub_210fe4:
	mov	w0, #0
	ret

// @function 210fec   
sub_210fec:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4423680
	ldr	x8, [x8, #80]
	cmn	x8, #1
	b.ne	L21117c
L211024:
	adrp	x8, #4423680
	ldr	x0, [x8, #72]
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x19
	bl	sub_2141a8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1908736  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x2, x8, x0, eq
	adrp	x8, #2170880
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2166784
	ldr	x23, [x8, #2944]  // sel length
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cbnz	x0, L2110bc
	mov	x0, x19
	bl	sub_214290
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x24
L2110bc:
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L211144
	adrp	x8, #2166784
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2191360
	ldr	x21, [x8, #1224]  // sel configureWithSystemEmoji:font:officialEmojiEnabled:
	nop
	ldr	x0, [x8, #3112]
	nop
	ldr	d0, #324912
	fmul	d0, d3, d0
	fmov	d1, #4.00000000
	fcmp	d3, d1
	fmov	d1, #17.00000000
	fcsel	d0, d0, d1, gt
	adrp	x8, #2174976
	ldr	x1, [x8, #408]  // sel systemFontOfSize:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	mov	x3, x23
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	b	L21115c
L211144:
	adrp	x8, #4419584
	ldr	x8, [x8, #3912]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
L21115c:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
L21117c:
	adrp	x0, #4423680
	add	x0, x0, #80
	adrp	x1, #1904640
	add	x1, x1, #704
	bl	imp_dispatch_once
	b	L211024

// @function 211194   
sub_211194:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x3
	mov	x22, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4423680
	ldr	x8, [x8, #80]
	cmn	x8, #1
	b.ne	L211348
L2111e0:
	adrp	x8, #4423680
	ldr	x0, [x8, #72]
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x19
	bl	sub_2141a8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #1908736  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x2, x8, x0, eq
	adrp	x8, #2170880
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2166784
	ldr	x24, [x8, #2944]  // sel length
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbnz	x0, L211278
	mov	x0, x19
	bl	sub_214290
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x23, x25
L211278:
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L211300
	adrp	x8, #2166784
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2191360
	ldr	x22, [x8, #1224]  // sel configureWithSystemEmoji:font:officialEmojiEnabled:
	nop
	ldr	x0, [x8, #3112]
	nop
	ldr	d0, #324468
	fmul	d0, d3, d0
	fmov	d1, #4.00000000
	fcmp	d3, d1
	fmov	d1, #17.00000000
	fcsel	d0, d0, d1, gt
	adrp	x8, #2174976
	ldr	x1, [x8, #408]  // sel systemFontOfSize:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	mov	x1, x22
	mov	x2, x23
	mov	x3, x24
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	b	L21131c
L211300:
	adrp	x8, #4419584
	ldr	x8, [x8, #3920]
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	mov	x3, x20
	blr	x8
L21131c:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release
L211348:
	adrp	x0, #4423680
	add	x0, x0, #80
	adrp	x1, #1904640
	add	x1, x1, #704
	bl	imp_dispatch_once
	b	L2111e0

// @function 211360   
sub_211360:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2191360
	ldr	x0, [x8, #2632]
	adrp	x8, #2166784
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2166784
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L211404
	mov	x0, x19
	bl	sub_213ee4
	cbz	w0, L211404
	adrp	x8, #2170880
	ldr	x23, [x8, #1616]  // sel pointSize
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	fmov	d1, #4.00000000
	fcmp	d0, d1
	b.le	L211470
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	b	L211474
L211404:
	mov	x23, #0
	adrp	x8, #4419584
	ldr	x25, [x8, #3928]
L211410:
	mov	x0, x20
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x24
	mov	w4, #0
	blr	x25
	mov	x0, x24
	bl	imp_objc_release
L211444:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release
L211470:
	fmov	d0, #20.00000000
L211474:
	bl	sub_213fe0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4419584
	ldr	x25, [x8, #3928]
	cbz	x0, L211410
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x23
	mov	w4, #0
	blr	x25
	b	L211444

// @function 2114ac   
sub_2114ac:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x3
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #4419584
	ldr	x23, [x8, #3936]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	mov	x3, x19
	mov	w4, #0
	blr	x23
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 21152c   
sub_21152c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x3
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #4419584
	ldr	x23, [x8, #3944]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	mov	x3, x19
	blr	x23
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 2115a8   
sub_2115a8:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x4
	mov	x23, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	bl	sub_2141a8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L2116f4
	mov	x0, x20
	bl	sub_213ee4
	cbz	w0, L2116f4
	adrp	x8, #4423680
	ldr	x8, [x8, #80]
	cmn	x8, #1
	b.ne	L211758
L211620:
	adrp	x8, #4423680
	ldr	x0, [x8, #72]
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2170880
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2166784
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	tbnz	w27, #0, L2116ec
	adrp	x8, #2170880
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x25
	mov	x2, x20
	mov	x3, x24
	bl	imp_objc_msgSend
	adrp	x8, #2166784
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x25
	bl	imp_objc_msgSend
	cmp	x0, #601
	b.lo	L2116ac
	adrp	x8, #2170880
	ldr	x1, [x8, #376]  // sel removeAllObjects
	mov	x0, x25
	bl	imp_objc_msgSend
L2116ac:
	adrp	x8, #2191360
	ldr	x0, [x8, #2904]
	adrp	x8, #2170880
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2166784
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2052096  // str "cld.emoji.urlMap"
	add	x3, x3, #0
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
L2116ec:
	mov	x0, x25
	bl	imp_objc_release
L2116f4:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4419584
	ldr	x8, [x8, #3952]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	mov	x3, x23
	mov	x4, x19
	blr	x8
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L211758:
	adrp	x0, #4423680
	add	x0, x0, #80
	adrp	x1, #1904640
	add	x1, x1, #704
	bl	imp_dispatch_once
	b	L211620

// @function 211770   
sub_211770:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4419584
	ldr	x8, [x8, #3960]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	adrp	x8, #2191360
	ldr	x2, [x8, #1360]  // sel emoji
	adrp	x8, #2166784
	ldr	x22, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2170880
	ldr	x23, [x8, #1664]  // sel valueForKey:
	cbz	w0, L2117fc
	adrp	x2, #1974272  // str "emoji"
	add	x2, x2, #768
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L211800
L2117fc:
	mov	x20, #0
L211800:
	adrp	x2, #2052096  // str "emojiView"
	add	x2, x2, #96
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	sub_213ee4
	cbz	w0, L2118b4
	adrp	x8, #2191360
	ldr	x23, [x8, #1224]  // sel configureWithSystemEmoji:font:officialEmojiEnabled:
	mov	x0, x21
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L2118b4
	adrp	x8, #2166784
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2191360
	ldr	x0, [x8, #3112]
	nop
	ldr	d0, #323004
	fmul	d0, d3, d0
	fmov	d1, #4.00000000
	fcmp	d3, d1
	fmov	d1, #24.00000000
	fcsel	d0, d0, d1, gt
	adrp	x8, #2174976
	ldr	x1, [x8, #408]  // sel systemFontOfSize:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x23
	mov	x2, x20
	mov	x3, x22
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L2118b4:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L2118c4:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	b	L2118e4
	b	L2118e4
L2118e4:
	cmp	w1, #1
	b.ne	L2118f8
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L2118c4
L2118f8:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 211900   
sub_211900:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x25, x6
	mov	x21, x5
	mov	x22, x4
	mov	x20, x3
	mov	x23, x1
	mov	x24, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #2170880
	ldr	x25, [x8, #696]  // sel size
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	fmov	d1, #4.00000000
	fcmp	d0, d1
	b.le	L21198c
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	b	L211998
L21198c:
	mov	x8, #4634204016564240384
	fmov	d0, x8
	mov	v1.16b, v0.16b
L211998:
	mov	x0, x19
	bl	sub_2147dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_retain
	mov	x26, x0
	mov	x27, x0
	cbz	x0, L211a90
	adrp	x8, #4419584
	ldr	x8, [x8, #3656]
	mov	x27, x26
	cbz	x8, L211a90
	mov	x0, x19
	bl	sub_213ee4
	mov	x27, x26
	cbz	w0, L211a90
	adrp	x8, #2166784
	ldr	x27, [x8, #3992]  // sel copy
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	str	w21, [sp, #12]
	mov	x21, x0
	adrp	x8, #1814528
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	nop
	ldr	d0, #322596
	str	d0, [sp, #24]
	adr	x8, #12564
	nop
	adrp	x9, #1904640
	add	x9, x9, #768
	stp	x8, x9, [sp, #32]
	stp	x0, x28, [sp, #48]
	mov	x0, x28
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	add	x0, sp, #16
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	ldr	w21, [sp, #12]
	bl	imp_objc_release
L211a90:
	adrp	x8, #4419584
	ldr	x8, [x8, #3968]
	cmp	x25, #0
	csel	x3, x20, x25, eq
	mov	x0, x24
	mov	x1, x23
	mov	x2, x19
	mov	x4, x22
	mov	x5, x21
	mov	x6, x27
	blr	x8
	mov	x21, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret

// @function 211b0c   
sub_211b0c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4419584
	ldr	x8, [x8, #3976]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_215244

// @function 211b38   
sub_211b38:
	sub	sp, sp, #176
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x19, x0
	adrp	x8, #4419584
	ldr	x8, [x8, #3984]
	blr	x8
	mov	x0, x19
	bl	sub_215244
	adrp	x8, #2170880
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2052096  // str "emojiView"
	add	x2, x2, #96
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2191360
	ldr	x0, [x8, #2744]
	adrp	x8, #2166784
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2166784
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L211c18
	cbz	x19, L211bcc
	adrp	x8, #2166784
	ldr	x1, [x8, #3720]  // sel transform
	sub	x8, x29, #64
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L211bd8
L211bcc:
	movi	v0.16b, #0
	stp	q0, q0, [x29, #-48]
	stur	q0, [x29, #-64]
L211bd8:
	sub	x0, x29, #64
	bl	imp_CGAffineTransformIsIdentity
	cbz	w0, L211c18
	fmov	d0, #1.25000000
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #2166784
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	mov	x0, x19
	bl	imp_objc_msgSend
L211c18:
	mov	x0, x19
	bl	imp_objc_release
L211c20:
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	add	sp, sp, #176
	ret
	cmp	w1, #1
	b.ne	L211c44
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L211c20
L211c44:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 211c4c   
sub_211c4c:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x22, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2170880
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #1974272  // str "emoji"
	add	x2, x2, #768
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L211ca0:
	adrp	x8, #4419584
	ldr	x8, [x8, #3656]
	cbz	x8, L211e1c
	adrp	x8, #2191360
	ldr	x0, [x8, #2632]
	adrp	x8, #2166784
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2166784
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L211e1c
	mov	x0, x20
	bl	sub_213ee4
	cbz	w0, L211e1c
	bl	sub_214c44
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L211e1c
	mov	x23, x0
	adrp	x8, #2191360
	ldr	x1, [x8, #1368]  // sel insertText:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	sub_215024
L211d10:
	mov	x0, x21
	bl	imp_objc_retain
	adrp	x8, #2191360
	ldr	x21, [x8, #2744]
	adrp	x22, #1814528
	ldr	x22, [x22, #768]
	str	x22, [sp, #40]
	nop
	ldr	d8, #321808
	str	d8, [sp, #48]
	adr	x8, #14532
	nop
	adrp	x9, #1814528
	add	x9, x9, #2368
	stp	x8, x9, [sp, #56]
	bl	imp_objc_retain
	str	x0, [sp, #72]
	str	x22, [sp]
	adr	x8, #14592
	nop
	adrp	x9, #1814528
	add	x9, x9, #3584
	str	d8, [sp, #8]
	stp	x8, x9, [sp, #16]
	str	x0, [sp, #32]
	adrp	x8, #2170880
	ldr	x22, [x8, #1256]  // sel animateWithDuration:animations:completion:
	bl	imp_objc_retain
	mov	x24, x0
	nop
	ldr	d0, #322032
	add	x2, sp, #40
	mov	x3, sp
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2191360
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2170880
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2170880
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	L211e34
	cmp	w1, #1
	b.ne	L211e78
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L211d10
	cmp	w1, #1
	b.ne	L211e78
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L211e1c:
	adrp	x8, #4419584
	ldr	x8, [x8, #3992]
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	blr	x8
L211e34:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #160
	ret
	cmp	w1, #1
	b.ne	L211e78
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x20, #0
	b	L211ca0
L211e78:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 211e80   
sub_211e80:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	bl	sub_213ee4
	tbz	w0, #0, L211ec4
	mov	w21, #0
	b	L211ee4
L211ec4:
	adrp	x8, #4419584
	ldr	x8, [x8, #4000]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	blr	x8
	mov	x21, x0
L211ee4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 211f08   
sub_211f08:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x25, x6
	mov	x22, x5
	mov	x21, x4
	mov	x20, x3
	mov	x23, x1
	mov	x24, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2191360
	ldr	x0, [x8, #2648]
	adrp	x8, #2166784
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2166784
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L212030
	mov	x0, x21
	bl	sub_213ee4
	cbz	w0, L212030
	adrp	x8, #2166784
	ldr	x26, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	fmov	d0, #4.00000000
	fcmp	d2, d0
	b.le	L211fe4
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v0.16b, v2.16b
	mov	v1.16b, v3.16b
	b	L211ff0
L211fe4:
	mov	x8, #4634204016564240384
	fmov	d0, x8
	mov	v1.16b, v0.16b
L211ff0:
	mov	x0, x21
	bl	sub_2147dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L212028
	adrp	x8, #2162688
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x0, x19
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	b	L212058
L212028:
	mov	x0, x26
	bl	imp_objc_release
L212030:
	adrp	x8, #4415488
	ldr	x8, [x8, #4008]
	mov	x0, x24
	mov	x1, x23
	mov	x2, x19
	mov	x3, x20
	mov	x4, x21
	mov	x5, x22
	mov	x6, x25
	blr	x8
L212058:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 212094   
sub_212094:
	sub	sp, sp, #224
	stp	d9, d8, [sp, #112]
	stp	x28, x27, [sp, #128]
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x23, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2191360
	ldr	x0, [x8, #952]
	adrp	x8, #2162688
	ldr	x27, [x8, #2928]  // sel class
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2162688
	ldr	x28, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	tbz	w0, #0, L21211c
	adrp	x8, #2162688
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L212148
L21211c:
	adrp	x8, #2187264
	ldr	x0, [x8, #2744]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x19, xzr, ne
	bl	imp_objc_retain
L212148:
	mov	x20, x0
	cbz	x0, L212298
	mov	x0, x22
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2166784
	ldr	x21, [x8, #1664]  // sel valueForKey:
	adrp	x2, #1978368  // str "buttons"
	add	x2, x2, #3776
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
L212190:
	adrp	x8, #2187264
	ldr	x0, [x8, #2592]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x27, #9223372036854775807
	mov	x28, #9223372036854775807
	tbz	w0, #0, L212278
	mov	x0, x25
	bl	imp_objc_retain
	mov	x27, x0
	mov	x28, #9223372036854775807
	cmp	x0, x24
	b.eq	L21226c
	stp	x21, x25, [sp, #16]
	adrp	x8, #2187264
	ldr	x25, [x8, #1408]  // sel indexOfObjectIdenticalTo:
	adrp	x8, #2166784
	ldr	x21, [x8, #1408]  // sel superview
	mov	x0, x26
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	cmp	x0, x28
	b.ne	L212258
	str	x23, [sp, #8]
	mov	x23, #9223372036854775807
L212208:
	mov	x28, x27
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x28
	bl	imp_objc_release
	cbz	x27, L212260
	cmp	x27, x24
	b.eq	L212260
	mov	x0, x26
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	cmp	x0, x23
	b.eq	L212208
	mov	x28, x0
	b	L212264
L212258:
	mov	x28, x0
	b	L212268
L212260:
	mov	x28, #9223372036854775807
L212264:
	ldr	x23, [sp, #8]
L212268:
	ldp	x21, x25, [sp, #16]
L21226c:
	mov	x0, x27
	bl	imp_objc_release
	mov	x27, #9223372036854775807
L212278:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cmp	x28, x27
	b.ne	L2122f0
L212298:
	mov	x26, #0
L21229c:
	adrp	x8, #4415488
	ldr	x8, [x8, #4016]
	mov	x0, x22
	mov	x1, x23
	mov	x2, x19
	blr	x8
L2122b4:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	x28, x27, [sp, #128]
	ldp	d9, d8, [sp, #112]
	add	sp, sp, #224
	ret
L2122f0:
	mov	x0, x24
	mov	x1, x28
	bl	sub_215738
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L21229c
	bl	sub_214c44
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L21229c
	mov	x27, x0
	adrp	x8, #2187264
	ldr	x1, [x8, #1368]  // sel insertText:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	sub_215024
L212338:
	adrp	x2, #1978368  // str "buttons"
	add	x2, x2, #3776
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2162688
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x28, x0
	b.hs	L21238c
	adrp	x8, #2162688
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x21
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L212394
L21238c:
	mov	x0, x25
	bl	imp_objc_retain
L212394:
	adrp	x8, #2187264
	ldr	x22, [x8, #2744]
	adrp	x23, #1810432
	ldr	x23, [x23, #768]
	str	x23, [sp, #72]
	nop
	ldr	d8, #320148
	str	d8, [sp, #80]
	adr	x8, #14004
	nop
	adrp	x9, #1810432
	add	x9, x9, #2368
	stp	x8, x9, [sp, #88]
	bl	imp_objc_retain
	str	x0, [sp, #104]
	str	x23, [sp, #32]
	adr	x8, #14064
	nop
	adrp	x9, #1810432
	add	x9, x9, #3584
	str	d8, [sp, #40]
	stp	x8, x9, [sp, #48]
	str	x0, [sp, #64]
	adrp	x8, #2166784
	ldr	x23, [x8, #1256]  // sel animateWithDuration:animations:completion:
	bl	imp_objc_retain
	mov	x24, x0
	nop
	ldr	d0, #320372
	add	x2, sp, #72
	add	x3, sp, #32
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2187264
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2166784
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2166784
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	b	L2122b4
	cmp	w1, #1
	b.ne	L2124bc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L212338
	cmp	w1, #1
	b.ne	L2124bc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L21229c
	cmp	w1, #1
	b.ne	L2124bc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x26, #0
	b	L212190
L2124bc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2124c4   
sub_2124c4:
	sub	sp, sp, #208
	stp	d9, d8, [sp, #96]
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x19, x0
	adrp	x8, #4415488
	ldr	x8, [x8, #4024]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2166784
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #1978368  // str "buttons"
	add	x2, x2, #3776
	str	x0, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L212528:
	adrp	x8, #2187264
	ldr	x0, [x8, #2592]
	adrp	x8, #2162688
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2162688
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	str	x1, [sp, #80]
	bl	imp_objc_msgSend
	cbz	w0, L212840
	adrp	x8, #2162688
	ldr	x23, [x8, #3520]  // sel count
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L212840
	mov	x24, #0
	adrp	x8, #2162688
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2166784
	ldr	x8, [x8, #1440]  // sel arrayWithObject:
	stp	x20, x8, [sp, #32]
	adrp	x8, #2162688
	ldr	x8, [x8, #3560]  // sel firstObject
	str	x8, [sp, #72]
	adrp	x8, #2162688
	ldr	x9, [x8, #3592]  // sel image
	nop
	ldr	x8, [x8, #3536]
	stp	x8, x9, [sp, #8]
	fmov	d8, #4.00000000
	str	x21, [sp, #24]
L2125b4:
	mov	x0, x19
	mov	x1, x24
	bl	sub_215738
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	cbz	x28, L212818
	adrp	x8, #2187264
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	cbz	w0, L212818
	adrp	x8, #2187264
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #40]
	ldr	x2, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L212808
	mov	w22, #0
	adrp	x8, #2166784
	ldr	x20, [x8, #1032]  // sel removeObjectAtIndex:
	adrp	x8, #2162688
	ldr	x8, [x8, #3008]  // sel bounds
	str	x8, [sp, #56]
	adrp	x8, #2166784
	ldr	x26, [x8, #1304]  // sel subviews
	nop
	ldr	x27, [x8, #1504]
L212664:
	mov	x0, x25
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2187264
	ldr	x0, [x8, #2648]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	cbz	w0, L2126c4
	mov	x0, x19
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	fcmp	d2, d8
	b.gt	L21271c
L2126c4:
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	w22, #10
	b.hi	L212808
	add	w22, w22, #1
	cbnz	x0, L212664
	b	L212808
L21271c:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2211840
	ldr	x1, [x8, #16]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x19, x0
	b.eq	L2127c8
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L212768:
	mov	x0, x21
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	v0.16b, v2.16b
	mov	v1.16b, v3.16b
	bl	sub_2147dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L2127bc
	mov	x0, x21
	ldr	x1, [sp, #8]
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2211840
	ldr	x1, [x8, #16]
	mov	x0, x21
	mov	x2, x19
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L2127bc:
	mov	x0, x19
	bl	imp_objc_release
	b	L2127f8
L2127c8:
	mov	x0, x21
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x20, L212768
L2127f8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L212808:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x19, [sp, #48]
	ldp	x21, x20, [sp, #24]
L212818:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	add	x24, x24, #1
	cmp	x24, x0
	b.lo	L2125b4
L212840:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #208
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L212894
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x20, #0
	ldr	x19, [sp, #48]
	b	L212528
	b	L212894
	b	L212894
L212894:
	cmp	w1, #1
	b.ne	L2128c4
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #208
	b	imp_objc_end_catch
L2128c4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2128cc   
sub_2128cc:
	stp	d11, d10, [sp, #-80]!
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v0.16b
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	bl	sub_2147dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L212930
	mov	x0, x20
	bl	imp_objc_retain
	b	L212960
L212930:
	adrp	x8, #4415488
	ldr	x8, [x8, #4032]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L212960:
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 212990   
sub_212990:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x5
	mov	x20, x4
	mov	x21, x3
	mov	x22, x1
	mov	x23, x0
	adrp	x8, #4415488
	ldr	x25, [x8, #4040]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x21
	bl	sub_21386c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	mov	x1, x22
	mov	x2, x24
	mov	x3, x21
	mov	x4, x20
	mov	x5, x19
	blr	x25
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 212a38   
sub_212a38:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x5
	mov	x20, x4
	mov	x21, x3
	mov	x22, x1
	mov	x23, x0
	adrp	x8, #4415488
	ldr	x25, [x8, #4048]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x21
	bl	sub_21386c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	mov	x1, x22
	mov	x2, x24
	mov	x3, x21
	mov	x4, x20
	mov	x5, x19
	blr	x25
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 212ae0   
sub_212ae0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4415488
	ldr	x8, [x8, #4056]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 212b2c   
sub_212b2c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4415488
	ldr	x8, [x8, #4064]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 212b78   
sub_212b78:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4415488
	ldr	x8, [x8, #4072]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 212bc4   
sub_212bc4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4415488
	ldr	x8, [x8, #4080]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 212c10   
sub_212c10:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4415488
	ldr	x8, [x8, #4088]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 212c5c   
sub_212c5c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4419584
	ldr	x8, [x8]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 212ca8   
sub_212ca8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4419584
	ldr	x8, [x8, #8]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 212cf4   
sub_212cf4:
	sub	sp, sp, #192
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	adrp	x8, #2187264
	ldr	x0, [x8, #2568]
	adrp	x8, #2162688
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2162688
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1904640  // str "emoji.font"
	add	x2, x2, #2336
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2187264
	ldr	x0, [x8, #2632]
	adrp	x8, #2162688
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2162688
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L213258
	adrp	x8, #2162688
	ldr	x24, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L213258
	mov	x0, x19
	bl	sub_20e720
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L213250
	adrp	x8, #2187264
	ldr	x0, [x8, #2888]
	adrp	x8, #2174976
	ldr	x1, [x8, #2368]  // sel dataWithContentsOfURL:options:error:
	mov	x2, x20
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #80]
	cbz	x0, L212e7c
	mov	x0, x21
	bl	sub_215cb4
	cbz	w0, L212e84
	adrp	x8, #2187264
	ldr	x0, [x8, #2776]
	adrp	x8, #2162688
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2166784
	ldr	x1, [x8, #2328]  // sel removeItemAtURL:error:
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2187264
	ldr	x21, [x8, #2560]
	adrp	x8, #2166784
	ldr	x1, [x8, #416]  // sel lastPathComponent
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2162688
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2043904  // str "emoji font: %@ was made by the old converter \u2014 removed, pick it again"
	add	x2, x2, #3936
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	b	L213244
L212e7c:
	str	xzr, [sp, #48]
	b	L212f04
L212e84:
	mov	x0, x21
	bl	sub_217b08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	cbz	x0, L212f04
	adrp	x8, #2166784
	ldr	x1, [x8, #1992]  // sel writeToURL:atomically:
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	cbz	w0, L212f04
	adrp	x8, #2187264
	mov	x23, x21
	ldr	x21, [x8, #2560]
	adrp	x8, #2166784
	ldr	x1, [x8, #416]  // sel lastPathComponent
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2162688
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2043904  // str "emoji font: %@ \u2014 joiner / space widths fixed"
	add	x2, x2, #3968
	mov	x0, x21
	mov	x21, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L212f04:
	str	xzr, [sp, #88]
	add	x2, sp, #88
	mov	x0, x20
	mov	w1, #1
	bl	imp_CTFontManagerRegisterFontsForURL
	str	x0, [sp, #64]
	ldr	x0, [sp, #88]
	cbz	x0, L212f50
	adrp	x8, #2166784
	ldr	x1, [x8, #808]  // sel localizedDescription
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [sp, #88]
	str	x28, [sp, #72]
	cbz	x0, L212f58
	bl	imp_CFRelease
	b	L212f58
L212f50:
	mov	x28, #0
	str	xzr, [sp, #72]
L212f58:
	mov	x0, x20
	bl	imp_CTFontManagerCreateFontDescriptorsFromURL
	adrp	x25, #2187264
	cbz	x0, L212fe4
	mov	x22, x0
	bl	imp_CFArrayGetCount
	cbz	x0, L212fdc
	mov	x0, x22
	mov	x1, #0
	bl	imp_CFArrayGetValueAtIndex
	mov	x1, x0
	mov	x23, x21
	adrp	x21, #4415488
	add	x21, x21, #3656
	mov	x0, x21
	bl	imp_objc_storeStrong
	ldr	x0, [x21]
	ldr	x1, [x25, #1080]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2162688
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	adrp	x9, #4415488
	ldr	x8, [x9, #3648]
	str	x0, [x9, #3648]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x21
	mov	x21, x23
	bl	imp_objc_release
L212fdc:
	mov	x0, x22
	bl	imp_CFRelease
L212fe4:
	adrp	x8, #4415488
	ldr	x2, [x8, #3656]
	cbz	x2, L213018
	adrp	x8, #2187264
	ldr	x0, [x8, #3112]
	adrp	x8, #2170880
	ldr	x1, [x8, #544]  // sel fontWithDescriptor:size:
	fmov	d0, #17.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	L21301c
L213018:
	mov	x25, #0
L21301c:
	adrp	x8, #2183168
	ldr	x23, [x8, #2560]
	adrp	x8, #2170880
	ldr	x1, [x8, #2472]  // sel fontName
	mov	x0, x25
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2039808  // str "NOT LOADED"
	add	x8, x8, #4032
	cmp	x0, #0
	csel	x27, x8, x0, eq
	adrp	x8, #2162688
	ldr	x1, [x8, #416]  // sel lastPathComponent
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x21, x0
	cbz	x28, L2130e0
	adrp	x8, #2158592
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2011136  // str " \u2014 "
	add	x0, x0, #992
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2158592
	ldr	x24, [x8, #2712]  // sel log:
	ldr	x8, [sp, #64]
	stp	x8, x0, [sp, #32]
	stp	x26, x21, [sp, #16]
	stp	x19, x27, [sp]
	adrp	x2, #2039808  // str "emoji font: %@ \u2192 %@ (file %@, %llu B, registered %d%@)"
	add	x2, x2, #4000
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	b	L213114
L2130e0:
	adrp	x8, #2158592
	ldr	x24, [x8, #2712]  // sel log:
	adrp	x8, #1900544  // str ""
	add	x9, x8, #2368
	ldr	x8, [sp, #64]
	stp	x8, x9, [sp, #32]
	stp	x26, x21, [sp, #16]
	stp	x19, x27, [sp]
	adrp	x2, #2039808  // str "emoji font: %@ \u2192 %@ (file %@, %llu B, registered %d%@)"
	add	x2, x2, #4000
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
L213114:
	ldr	x27, [sp, #72]
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x28, [sp, #56]
	cbz	x25, L213230
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4411392
	ldr	x0, [x8, #3656]
	adrp	x8, #2183168
	ldr	x22, [x8, #1080]  // sel postscriptName
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbnz	x0, L213180
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L213180:
	mov	x21, x0
	adrp	x8, #2158592
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w26, #0, L213230
	adrp	x8, #2183168
	ldr	x21, [x8, #2560]
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x26, #4411392
	ldr	x0, [x26, #3656]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stp	x23, x0, [sp]
	adrp	x2, #2039808  // str "emoji font: made %@ instead of %@ \u2014 not used"
	add	x2, x2, #4064
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x26, #3656]
	str	xzr, [x26, #3656]
	bl	imp_objc_release
	adrp	x8, #4411392
	ldr	x0, [x8, #3648]
	str	xzr, [x8, #3648]
	bl	imp_objc_release
L213230:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #48]
L213244:
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
L213250:
	mov	x0, x20
	bl	imp_objc_release
L213258:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	add	sp, sp, #192
	ret

// @function 213280   
sub_213280:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x20, #4411392
	ldr	x8, [x20, #3656]
	cbz	x8, L213334
	adrp	x8, #2183168
	ldr	x0, [x8, #3112]
	adrp	x8, #2158592
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2158592
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L213334
	adrp	x8, #2170880
	ldr	x1, [x8, #2472]  // sel fontName
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x20, #3656]
	adrp	x8, #2183168
	ldr	x1, [x8, #1080]  // sel postscriptName
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2158592
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L213338
L213334:
	mov	w20, #0
L213338:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 213354   
sub_213354:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	bl	sub_213280
	tbz	w0, #0, L2133b0
	adrp	x8, #2207744
	ldr	x1, [x8, #8]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L213404
	mov	x0, x21
	bl	imp_objc_retain
	b	L213440
L2133b0:
	adrp	x8, #2183168
	ldr	x0, [x8, #3112]
	adrp	x8, #2158592
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2158592
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L2133f4
	adrp	x8, #2207744
	ldr	x1, [x8, #8]
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L2133f4:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	b	L21344c
L213404:
	adrp	x8, #2183168
	ldr	x22, [x8, #3112]
	adrp	x8, #2162688
	ldr	x1, [x8, #1616]  // sel pointSize
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #1806336
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2162688
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L213440:
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
L21344c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_autorelease
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 213478   
sub_213478:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	sub	sp, sp, #816
	adrp	x8, #1806336
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2183168
	ldr	x0, [x8, #2632]
	adrp	x8, #2158592
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2158592
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L21355c
	adrp	x8, #2158592
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #400
	mov	w8, #400
	csel	x21, x0, x8, lt
	cbz	x21, L21355c
	mov	x20, x0
	add	x3, sp, #8
	mov	x0, x19
	mov	x1, #0
	mov	x2, x21
	bl	imp_CFStringGetCharacters
	cmp	x20, #1
	b.lt	L21355c
	cmp	x21, #1
	csinc	x8, x21, xzr, gt
	add	x9, sp, #8
	mov	w10, #-55356
	mov	w11, #65039
L213524:
	ldrh	w12, [x9]
	lsr	w13, w12, #9
	cmp	w13, #19
	b.lo	L213550
	lsr	w13, w12, #6
	cmp	w13, #159
	b.lo	L213598
	add	w13, w12, w10
	cmp	w13, #3
	ccmp	w12, w11, #4, hs
	b.eq	L213598
L213550:
	add	x9, x9, #2
	subs	x8, x8, #1
	b.ne	L213524
L21355c:
	mov	w20, #0
L213560:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-40]
	adrp	x9, #1806336
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2135a0
	mov	x0, x20
	add	sp, sp, #816
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L213598:
	mov	w20, #1
	b	L213560
L2135a0:
	bl	imp___stack_chk_fail

// @function 2135a4   
sub_2135a4:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2162688
	ldr	x1, [x8, #1608]  // sel font
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x22, #4411392
	ldr	x8, [x22, #3656]
	cbz	x8, L2136e4
	adrp	x8, #2170880
	ldr	x1, [x8, #2472]  // sel fontName
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x22, #3656]
	adrp	x8, #2183168
	ldr	x1, [x8, #1080]  // sel postscriptName
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2158592
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	w23, L2136e4
	adrp	x8, #2207744
	ldr	x1, [x8, #8]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L213680
	adrp	x8, #2158592
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	b	L2136dc
L213680:
	adrp	x8, #2183168
	ldr	x22, [x8, #3112]
	adrp	x8, #2162688
	ldr	x1, [x8, #1616]  // sel pointSize
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #1806336
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2162688
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2158592
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L2136dc:
	mov	x0, x21
	bl	imp_objc_release
L2136e4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 213704   
sub_213704:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4415488
	ldr	x8, [x8, #32]
	cmn	x8, #1
	b.ne	L2137d4
L21372c:
	mov	x0, x19
	bl	imp_object_getClass
	mov	x20, x0
	adrp	x22, #4415488
	ldr	x0, [x22, #24]
	mov	x1, x20
	bl	imp_CFDictionaryGetValue
	cbz	x0, L213758
	cmp	x0, #2
	cset	w21, eq
	b	L2137b8
L213758:
	adrp	x8, #2158592
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x20
	bl	imp_class_getMethodImplementation
	adrp	x8, #4415488
	ldr	x8, [x8, #40]
	cmp	x0, x8
	b.eq	L213784
	mov	w21, #0
	mov	w2, #1
	b	L2137ac
L213784:
	adrp	x8, #2166784
	ldr	x1, [x8, #3328]  // sel setAttributedText:
	mov	x0, x20
	bl	imp_class_getMethodImplementation
	adrp	x8, #4415488
	ldr	x8, [x8, #48]
	cmp	x0, x8
	cset	w21, eq
	mov	w8, #1
	cinc	x2, x8, eq
L2137ac:
	ldr	x0, [x22, #24]
	mov	x1, x20
	bl	imp_CFDictionarySetValue
L2137b8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L2137d4:
	adrp	x0, #4415488
	add	x0, x0, #32
	adrp	x1, #1896448
	add	x1, x1, #592
	bl	imp_dispatch_once
	b	L21372c

// @function 2137ec   
sub_2137ec:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x0, #0
	mov	x1, #0
	mov	x2, #0
	mov	x3, #0
	bl	imp_CFDictionaryCreateMutable
	adrp	x8, #4415488
	str	x0, [x8, #24]
	adrp	x20, #2183168
	ldr	x0, [x20, #2656]
	adrp	x8, #2158592
	ldr	x19, [x8, #2928]  // sel class
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2158592
	ldr	x1, [x8, #3192]  // sel setText:
	bl	imp_class_getMethodImplementation
	adrp	x8, #4415488
	str	x0, [x8, #40]
	ldr	x0, [x20, #2656]
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2166784
	ldr	x1, [x8, #3328]  // sel setAttributedText:
	bl	imp_class_getMethodImplementation
	adrp	x8, #4415488
	str	x0, [x8, #48]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 21386c   
sub_21386c:
	sub	sp, sp, #224
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2183168
	ldr	x0, [x8, #3120]
	adrp	x8, #2158592
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2158592
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L213aa0
	adrp	x8, #2162688
	ldr	x20, [x8, #384]  // sel string
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_213478
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L213aa0
	sub	x22, x29, #96
	stp	xzr, x22, [x29, #-96]
	nop
	ldr	d0, #314920
	adr	x8, #500
	nop
	adr	x9, #508
	nop
	stur	d0, [x29, #-80]
	stp	x8, x9, [x29, #-72]
	stur	xzr, [x29, #-56]
	adrp	x8, #2158592
	ldr	x21, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #1806336
	ldr	x8, [x8, #208]
	adrp	x9, #1806336
	ldr	x9, [x9, #760]
	ldr	x24, [x8]
	str	x9, [sp, #64]
	nop
	ldr	d0, #314788
	adr	x8, #440
	nop
	str	d0, [sp, #72]
	adrp	x9, #1880064
	add	x9, x9, #1000
	stp	x8, x9, [sp, #80]
	str	x22, [sp, #104]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #96]
	adrp	x8, #2174976
	ldr	x1, [x8, #160]  // sel enumerateAttribute:inRange:options:usingBlock:
	add	x6, sp, #64
	mov	x2, x24
	mov	x3, #0
	mov	x4, x23
	mov	x5, #0
	bl	imp_objc_msgSend
	ldur	x8, [x29, #-88]
	ldr	x8, [x8, #40]
	cmp	x8, #0
	csel	x0, x22, x8, eq
	bl	imp_objc_retain
	mov	x24, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #1806336
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #314460
	str	d0, [sp, #16]
	adr	x8, #548
	nop
	adrp	x9, #1896448
	add	x9, x9, #624
	stp	x8, x9, [sp, #24]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x21, x0
	sub	x8, x29, #96
	str	x0, [sp, #40]
	str	x8, [sp, #56]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #48]
	adrp	x8, #2174976
	ldr	x1, [x8, #2416]  // sel enumerateSubstringsInRange:options:usingBlock:
	add	x5, sp, #8
	mov	x0, x20
	mov	x2, #0
	mov	x3, x23
	mov	w4, #2
	bl	imp_objc_msgSend
	ldur	x8, [x29, #-88]
	ldr	x8, [x8, #40]
	cmp	x8, #0
	csel	x0, x22, x8, eq
	bl	imp_objc_retain
	mov	x22, x0
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	sub	x0, x29, #96
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldur	x0, [x29, #-56]
	bl	imp_objc_release
	b	L213aac
L213aa0:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
L213aac:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	add	sp, sp, #224
	b	imp_objc_autoreleaseReturnValue
	b	L213ad4
L213ad4:
	mov	x19, x0
	sub	x0, x29, #96
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 213af0   
sub_213af0:
	ldr	x8, [x1, #40]
	str	x8, [x0, #40]
	str	xzr, [x1, #40]
	ret

// @function 213b00   
sub_213b00:
	ldr	x0, [x0, #40]
	b	imp_objc_release

// @function 213b08   
sub_213b08:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x3
	mov	x21, x2
	mov	x22, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2183168
	ldr	x0, [x8, #3112]
	adrp	x8, #2158592
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2158592
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L213bec
	mov	x0, x19
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L213bf0
	cmp	x23, x19
	b.eq	L213bf0
	ldr	x8, [x22, #40]
	ldr	x8, [x8, #8]
	ldr	x9, [x8, #40]
	cbnz	x9, L213bc0
	ldr	x0, [x22, #32]
	adrp	x8, #2162688
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	ldr	x8, [x22, #40]
	ldr	x9, [x8, #8]
	ldr	x8, [x9, #40]
	str	x0, [x9, #40]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x8, [x22, #40]
	ldr	x8, [x8, #8]
L213bc0:
	ldr	x0, [x8, #40]
	adrp	x8, #1806336
	ldr	x8, [x8, #208]
	ldr	x2, [x8]
	adrp	x8, #2170880
	ldr	x1, [x8, #3184]  // sel addAttribute:value:range:
	mov	x3, x23
	mov	x4, x21
	mov	x5, x20
	bl	imp_objc_msgSend
	b	L213bf0
L213bec:
	mov	x23, #0
L213bf0:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 213c10   
sub_213c10:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x21, x3
	mov	x20, x2
	mov	x22, x0
	mov	x0, x1
	bl	sub_213ee4
	cbz	w0, L213ccc
	ldr	x0, [x22, #32]
	adrp	x8, #1806336
	ldr	x8, [x8, #208]
	ldr	x2, [x8]
	adrp	x8, #2170880
	ldr	x1, [x8, #2464]  // sel attribute:atIndex:effectiveRange:
	str	x2, [sp, #8]
	mov	x3, x20
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x19, #2183168
	ldr	x0, [x19, #3112]
	adrp	x8, #2158592
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2158592
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L213cf0
	adrp	x8, #2162688
	ldr	x1, [x8, #1616]  // sel pointSize
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	b	L213cf4
L213ccc:
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #128
	ret
L213cf0:
	fmov	d8, #17.00000000
L213cf4:
	ldr	x0, [x19, #3112]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L213d7c
	adrp	x8, #2170880
	ldr	x1, [x8, #2472]  // sel fontName
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4411392
	ldr	x0, [x8, #3656]
	adrp	x8, #2183168
	ldr	x1, [x8, #1080]  // sel postscriptName
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2158592
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w28, #0, L213ebc
L213d7c:
	mov	v0.16b, v8.16b
	bl	sub_213fe0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L213ebc
	mov	x24, x0
	ldr	x0, [x19, #3112]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L213e54
	adrp	x8, #2166784
	ldr	x25, [x8, #480]  // sel lineHeight
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	nop
	ldr	d1, #1025716
	fmul	d0, d0, d1
	fcmp	d9, d0
	b.le	L213e54
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.le	L213e54
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	fmul	d8, d8, d0
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	fdiv	d0, d8, d0
	bl	sub_213fe0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L213e4c
	mov	x0, x25
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x24, x26
L213e4c:
	mov	x0, x25
	bl	imp_objc_release
L213e54:
	ldr	x8, [x22, #48]
	ldr	x8, [x8, #8]
	ldr	x9, [x8, #40]
	cbnz	x9, L213e94
	ldr	x0, [x22, #40]
	adrp	x8, #2162688
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	ldr	x8, [x22, #48]
	ldr	x9, [x8, #8]
	ldr	x8, [x9, #40]
	str	x0, [x9, #40]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x8, [x22, #48]
	ldr	x8, [x8, #8]
L213e94:
	ldr	x0, [x8, #40]
	adrp	x8, #2170880
	ldr	x1, [x8, #3184]  // sel addAttribute:value:range:
	ldr	x2, [sp, #8]
	mov	x3, x24
	mov	x4, x20
	mov	x5, x21
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L213ebc:
	mov	x0, x23
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #128
	b	imp_objc_release

// @function 213ee4   
sub_213ee4:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2158592
	ldr	x20, [x8, #2944]  // sel length
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L213fbc
	adrp	x8, #2166784
	ldr	x22, [x8, #600]  // sel characterAtIndex:
	mov	x0, x19
	mov	x1, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	w8, #10180
	add	w8, w0, w8
	and	w8, w8, #0xffff
	cmp	w8, #3
	b.hs	L213f48
L213f40:
	mov	w20, #1
	b	L213fc0
L213f48:
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	L213f98
	mov	w23, #1
	mov	w24, #65039
L213f68:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	cmp	w0, w24
	b.eq	L213f40
	add	x23, x23, #1
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.lo	L213f68
L213f98:
	mov	x8, #0
	adr	x9, #1025300
	nop
L213fa4:
	ldrh	w10, [x9, x8]
	cmp	w21, w10
	b.eq	L213f40
	add	x8, x8, #2
	cmp	x8, #120
	b.ne	L213fa4
L213fbc:
	mov	w20, #0
L213fc0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 213fe0   
sub_213fe0:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	v8.16b, v0.16b
	adrp	x8, #4415488
	ldr	x8, [x8, #64]
	cmn	x8, #1
	b.ne	L214120
L21400c:
	adrp	x22, #4407296
	ldr	x8, [x22, #3656]
	fcmp	d8, #0.0
	ccmp	x8, #0, #4, hi
	b.ne	L214028
	mov	x20, #0
	b	L214104
L214028:
	adrp	x8, #2179072
	ldr	x0, [x8, #2576]
	fmov	d0, #4.00000000
	fmul	d0, d8, d0
	frinta	d0, d0
	fmov	d1, #0.25000000
	fmul	d0, d0, d1
	adrp	x8, #2154496
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x23, #4411392
	ldr	x0, [x23, #56]
	adrp	x8, #2154496
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbnz	x0, L2140fc
	adrp	x0, #2203648
	add	x0, x0, #536
	ldr	x8, [x0]
	blr	x8
	mov	x21, x0
	mov	w8, #1
	strb	w8, [x0]
	adrp	x8, #2179072
	ldr	x20, [x8, #3112]
	ldr	x22, [x22, #3656]
	adrp	x8, #2158592
	ldr	x1, [x8, #648]  // sel doubleValue
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2162688
	ldr	x1, [x8, #544]  // sel fontWithDescriptor:size:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	strb	wzr, [x21]
	cbz	x0, L2140fc
	ldr	x0, [x23, #56]
	adrp	x8, #2154496
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x20
	mov	x3, x19
	bl	imp_objc_msgSend
L2140fc:
	mov	x0, x19
	bl	imp_objc_release
L214104:
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_autoreleaseReturnValue
L214120:
	adrp	x0, #4411392
	add	x0, x0, #64
	adrp	x1, #1892352
	add	x1, x1, #672
	bl	imp_dispatch_once
	b	L21400c

// @function 214138   
sub_214138:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	add	x0, x20, #48
	ldr	x1, [x19, #48]
	mov	w2, #8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function 214174   
sub_214174:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2179072
	ldr	x0, [x8, #2768]
	adrp	x8, #2154496
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x9, #4411392
	ldr	x8, [x9, #56]
	str	x0, [x9, #56]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 2141a8   
sub_2141a8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2179072
	ldr	x0, [x8, #2792]
	adrp	x8, #2154496
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2154496
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L214248
	adrp	x8, #2158592
	ldr	x1, [x8, #2000]  // sel path
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2158592
	ldr	x1, [x8, #416]  // sel lastPathComponent
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2154496
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L214250
	mov	x0, x20
	bl	imp_objc_retain
	b	L214268
L214248:
	mov	x21, #0
	b	L214274
L214250:
	adrp	x8, #2166784
	ldr	x1, [x8, #4064]  // sel absoluteString
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L214268:
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
L214274:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 214290   
sub_214290:
	sub	sp, sp, #384
	stp	x28, x27, [sp, #288]
	stp	x26, x25, [sp, #304]
	stp	x24, x23, [sp, #320]
	stp	x22, x21, [sp, #336]
	stp	x20, x19, [sp, #352]
	stp	x29, x30, [sp, #368]
	add	x29, sp, #368
	adrp	x8, #1802240
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2158592
	ldr	x20, [x8, #2000]  // sel path
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2158592
	ldr	x23, [x8, #416]  // sel lastPathComponent
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2179072
	ldr	x1, [x8, #1344]  // sel stringByRemovingPercentEncoding
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L21432c
	mov	x0, x22
	bl	imp_objc_retain
	mov	x20, x0
	b	L214360
L21432c:
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
L214360:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2154496
	ldr	x19, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L2143e0
	adrp	x8, #2162688
	ldr	x21, [x8, #3304]  // sel stringByDeletingPathExtension
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_213ee4
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L2143e8
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L2146e0
L2143e0:
	mov	x19, #0
	b	L2146e0
L2143e8:
	adrp	x8, #2179072
	ldr	x0, [x8, #3128]
	adrp	x8, #2158592
	ldr	x1, [x8, #1672]  // sel regularExpressionWithPattern:options:error:
	adrp	x2, #2039808  // str "(?<![0-9a-fA-F])(1f[0-9a-fA-F]{3}|2[0-9a-fA-F]{3}|fe0f|200d)(?![0-9a-fA-F])"
	add	x2, x2, #32
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2179072
	ldr	x0, [x8, #2880]
	adrp	x8, #2158592
	ldr	x1, [x8, #384]  // sel string
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x5, x0
	adrp	x8, #2179072
	ldr	x1, [x8, #1352]  // sel matchesInString:options:range:
	mov	x0, x21
	mov	x2, x20
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2154496
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #144
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #64]
	cbz	x0, L21468c
	stp	x21, x25, [sp, #8]
	mov	w22, #0
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	stp	x19, x8, [sp, #32]
L2144b4:
	mov	x25, #0
	adrp	x8, #2162688
	ldr	x8, [x8, #168]  // sel range
	str	x8, [sp, #56]
	adrp	x8, #2166784
	ldr	x27, [x8, #3120]  // sel substringWithRange:
	adrp	x8, #2162688
	ldr	x28, [x8, #576]  // sel scannerWithString:
	nop
	ldr	x21, [x8, #584]
	adrp	x8, #2170880
	ldr	x19, [x8, #2800]  // sel stringWithCharacters:length:
	adrp	x8, #2158592
	ldr	x24, [x8, #1424]  // sel appendString:
L2144ec:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	ldr	x9, [sp, #40]
	cmp	x8, x9
	b.eq	L214508
	ldr	x0, [sp, #32]
	bl	imp_objc_enumerationMutation
L214508:
	ldr	x8, [sp, #88]
	ldr	x0, [x8, x25, lsl #3]
	str	wzr, [sp, #76]
	adrp	x8, #2179072
	ldr	x23, [x8, #3448]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x3, x1
	mov	x26, x20
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	add	x2, sp, #76
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	w8, [sp, #76]
	lsr	w9, w8, #12
	cmp	w9, #30
	cset	w9, hi
	mov	w10, #-8592
	add	w10, w8, w10
	cmp	w10, #2672
	cset	w10, lo
	orr	w23, w9, w10
	subs	w9, w8, #16, lsl #12
	b.lo	L2145e8
	str	w9, [sp, #76]
	mov	w8, #-10240
	add	w8, w8, w9, lsr #10
	strh	w8, [sp, #72]
	mov	w8, #56320
	bfxil	w8, w9, #0, #10
	strh	w8, [sp, #74]
	adrp	x8, #2179072
	ldr	x0, [x8, #2632]
	add	x2, sp, #72
	mov	x1, x19
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L214608
L2145e8:
	strh	w8, [sp, #72]
	adrp	x8, #2179072
	ldr	x0, [x8, #2632]
	add	x2, sp, #72
	mov	x1, x19
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
L214608:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #48]
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	orr	w22, w22, w23
	add	x25, x25, #1
	ldr	x8, [sp, #64]
	cmp	x25, x8
	mov	x20, x26
	b.lo	L2144ec
	add	x2, sp, #80
	add	x3, sp, #144
	ldp	x1, x19, [sp, #24]
	mov	x0, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #64]
	cbnz	x0, L2144b4
	mov	x0, x19
	bl	imp_objc_release
	ldp	x21, x25, [sp, #8]
	tbz	w22, #0, L214694
	ldr	x0, [sp, #48]
	bl	sub_213ee4
	cbz	w0, L214694
	ldr	x0, [sp, #48]
	bl	imp_objc_retain
	mov	x19, x0
	b	L2146d0
L21468c:
	mov	x0, x19
	bl	imp_objc_release
L214694:
	adrp	x8, #4411392
	ldr	w9, [x8, #88]
	add	w10, w9, #1
	str	w10, [x8, #88]
	cmp	w9, #5
	b.gt	L2146cc
	adrp	x8, #2179072
	ldr	x0, [x8, #2560]
	adrp	x8, #2154496
	ldr	x1, [x8, #2712]  // sel log:
	str	x20, [sp]
	adrp	x2, #2039808  // str "emoji font: reaction picture not mapped: %@"
	add	x2, x2, #64
	bl	imp_objc_msgSend
L2146cc:
	mov	x19, #0
L2146d0:
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L2146e0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1802240
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L21472c
	mov	x0, x19
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	add	sp, sp, #384
	b	imp_objc_autoreleaseReturnValue
L21472c:
	bl	imp___stack_chk_fail

// @function 214730   
sub_214730:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2179072
	ldr	x0, [x8, #2904]
	adrp	x8, #2158592
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2170880
	ldr	x1, [x8, #1936]  // sel dictionaryForKey:
	adrp	x2, #2039808  // str "cld.emoji.urlMap"
	add	x2, x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L21479c
	adrp	x8, #2158592
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L2147b8
L21479c:
	adrp	x8, #2179072
	ldr	x0, [x8, #2912]
	adrp	x8, #2158592
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L2147b8:
	adrp	x9, #4411392
	ldr	x8, [x9, #72]
	str	x0, [x9, #72]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 2147dc   
sub_2147dc:
	sub	sp, sp, #288
	stp	d13, d12, [sp, #144]
	stp	d11, d10, [sp, #160]
	stp	d9, d8, [sp, #176]
	stp	x28, x27, [sp, #192]
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	adrp	x8, #1802240
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #136]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4407296
	ldr	x8, [x8, #3656]
	cbz	x8, L214864
	mov	x0, x19
	bl	sub_213ee4
	cbz	w0, L214864
	adrp	x8, #2154496
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	fmov	d0, #4.00000000
	fcmp	d8, d0
	fccmp	d9, d0, #8, pl
	ccmp	x0, #16, #2, pl
	b.ls	L2148b8
L214864:
	mov	x24, #0
L214868:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #136]
	adrp	x9, #1802240
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L214b34
	mov	x0, x24
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	ldp	x28, x27, [sp, #192]
	ldp	d9, d8, [sp, #176]
	ldp	d11, d10, [sp, #160]
	ldp	d13, d12, [sp, #144]
	add	sp, sp, #288
	b	imp_objc_autoreleaseReturnValue
L2148b8:
	adrp	x8, #4411392
	ldr	x8, [x8, #104]
	cmn	x8, #1
	b.ne	L214b1c
L2148c8:
	adrp	x8, #2179072
	ldr	x0, [x8, #2632]
	adrp	x8, #2158592
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	d9, d8, [sp, #8]
	str	x19, [sp]
	adrp	x2, #1978368  // str "%@|%.0fx%.0f"
	add	x2, x2, #2656
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x27, #4411392
	ldr	x0, [x27, #96]
	adrp	x8, #2154496
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L214930
	mov	x0, x21
	bl	imp_objc_retain
	mov	x24, x0
	b	L214b08
L214930:
	fcmp	d9, d8
	fcsel	d0, d9, d8, mi
	nop
	ldr	d1, #605676
	fmul	d0, d0, d1
	bl	sub_213fe0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L214afc
	adrp	x8, #2179072
	ldr	x0, [x8, #3120]
	bl	imp_objc_alloc
	mov	x23, x0
	adrp	x8, #1802240
	ldr	x8, [x8, #208]
	ldr	x8, [x8]
	stp	x8, x22, [sp, #120]
	adrp	x8, #2179072
	ldr	x0, [x8, #2584]
	adrp	x8, #2154496
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #128
	add	x3, sp, #120
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2162688
	ldr	x1, [x8, #2240]  // sel initWithString:attributes:
	mov	x0, x23
	mov	x2, x19
	mov	x3, x25
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2179072
	ldr	x1, [x8, #1376]  // sel boundingRectWithSize:options:context:
	mov	x8, #9218868437227405311
	fmov	d0, x8
	mov	x0, x24
	mov	v1.16b, v0.16b
	mov	w2, #1
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	v12.16b, v2.16b
	mov	v13.16b, v3.16b
	adrp	x8, #2179072
	ldr	x0, [x8, #2936]
	adrp	x8, #2158592
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2158592
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2179072
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #2158592
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #1802240
	ldr	x8, [x8, #760]
	str	x8, [sp, #32]
	nop
	ldr	d0, #310412
	str	d0, [sp, #40]
	adr	x8, #1964
	nop
	adrp	x9, #1884160
	add	x9, x9, #1936
	stp	x8, x9, [sp, #48]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #64]
	stp	d9, d8, [sp, #72]
	stp	d10, d11, [sp, #88]
	stp	d12, d13, [sp, #104]
	adrp	x8, #2158592
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #32
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	cbz	x24, L214ae0
	ldr	x0, [x27, #96]
	adrp	x8, #2154496
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x24
	mov	x3, x20
	bl	imp_objc_msgSend
L214ae0:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	b	L214b00
L214afc:
	mov	x24, #0
L214b00:
	mov	x0, x22
	bl	imp_objc_release
L214b08:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	L214868
L214b1c:
	adrp	x0, #4411392
	add	x0, x0, #104
	adrp	x1, #1892352
	add	x1, x1, #816
	bl	imp_dispatch_once
	b	L2148c8
L214b34:
	bl	imp___stack_chk_fail

// @function 214b38   
sub_214b38:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x3
	mov	x20, x2
	mov	x22, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	bl	sub_214c44
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L214bd8
	mov	x23, x0
	ldr	x2, [x22, #32]
	adrp	x8, #2179072
	ldr	x1, [x8, #1368]  // sel insertText:
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	sub_215024
L214ba8:
	mov	x0, x23
	bl	imp_objc_release
	b	L214c14
	cmp	w1, #1
	b.ne	L214c3c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L214ba8
	cmp	w1, #1
	b.ne	L214c3c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L214bd8:
	ldr	x0, [x22, #40]
	ldr	x8, [x0, #16]
	mov	x1, x19
	mov	x2, x20
	mov	x3, x21
	blr	x8
	mov	x0, #0
	mov	w1, #37760
	movk	w1, #5340, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #1802240
	ldr	x1, [x1, #808]
	adrp	x2, #1892352
	add	x2, x2, #736
	bl	imp_dispatch_after
L214c14:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
L214c3c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 214c44   
sub_214c44:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #528
	adrp	x8, #1802240
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #224]
	adrp	x8, #2179072
	ldr	x0, [x8, #2992]
	adrp	x8, #2158592
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2158592
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2154496
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #192
	sub	x3, x29, #224
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L214fd8
	ldr	x8, [sp, #208]
	adrp	x9, #2154496
	adrp	x10, #2154496
	adrp	x11, #2158592
	adrp	x22, #2179072
	ldr	x8, [x8]
	str	x8, [sp, #40]
	str	x20, [sp, #16]
	str	x21, [sp]
L214d08:
	mov	x19, #0
	ldr	x12, [x9, #2928]
	ldr	x8, [x10, #2936]
	stp	x8, x12, [sp, #48]
	ldr	x9, [x11, #960]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x9, x8, [sp, #24]
L214d28:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	ldr	x9, [sp, #40]
	cmp	x8, x9
	b.eq	L214d44
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L214d44:
	ldr	x8, [sp, #200]
	mov	x23, x19
	ldr	x19, [x8, x19, lsl #3]
	ldr	x0, [x22, #3000]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbz	w0, L214f7c
	str	x23, [sp, #8]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	mov	x0, x19
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #128
	add	x3, sp, #256
	str	x0, [sp, #104]
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L214f70
	ldr	x8, [sp, #144]
	ldr	x23, [x8]
	str	x23, [sp, #64]
L214dbc:
	mov	x22, #0
	adrp	x8, #2158592
	ldr	x20, [x8, #968]  // sel isKeyWindow
	nop
	ldr	x9, [x8, #1440]
	adrp	x8, #2154496
	ldr	x8, [x8, #3520]  // sel count
	stp	x8, x9, [sp, #88]
	adrp	x8, #2154496
	ldr	x8, [x8, #3560]  // sel firstObject
	str	x8, [sp, #120]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
	stp	x21, x20, [sp, #72]
L214df4:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L214e0c
	ldr	x0, [sp, #104]
	bl	imp_objc_enumerationMutation
L214e0c:
	ldr	x8, [sp, #136]
	ldr	x19, [x8, x22, lsl #3]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L214f3c
	adrp	x8, #2179072
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #96]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	cbz	x0, L214f2c
	mov	w28, #0
	adrp	x8, #2158592
	ldr	x20, [x8, #1032]  // sel removeObjectAtIndex:
	adrp	x8, #2166784
	ldr	x21, [x8, #3360]  // sel isFirstResponder
	nop
	ldr	x8, [x8, #3456]
	str	x8, [sp, #112]
	adrp	x8, #2158592
	ldr	x19, [x8, #1304]  // sel subviews
	nop
	ldr	x26, [x8, #1504]
	adrp	x8, #2154496
	ldr	x27, [x8, #3520]  // sel count
L214e88:
	mov	x0, x23
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L214ed8
	adrp	x8, #2179072
	ldr	x2, [x8, #2552]
	mov	x0, x24
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L214fc0
L214ed8:
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	w28, #2998
	b.hi	L214f2c
	add	w28, w28, #1
	cbnz	x0, L214e88
L214f2c:
	mov	x0, x23
	bl	imp_objc_release
	ldp	x23, x21, [sp, #64]
	ldr	x20, [sp, #80]
L214f3c:
	add	x22, x22, #1
	cmp	x22, x21
	b.ne	L214df4
	add	x2, sp, #128
	add	x3, sp, #256
	ldr	x0, [sp, #104]
	ldr	x21, [sp]
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x20, [sp, #16]
	adrp	x22, #2179072
	cbnz	x0, L214dbc
L214f70:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x23, [sp, #8]
L214f7c:
	add	x23, x23, #1
	ldr	x8, [sp, #32]
	cmp	x23, x8
	mov	x19, x23
	b.ne	L214d28
	add	x2, sp, #192
	sub	x3, x29, #224
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, #0
	adrp	x9, #2154496
	adrp	x10, #2154496
	adrp	x11, #2158592
	cbnz	x0, L214d08
	b	L214fdc
L214fc0:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x20, [sp, #16]
	b	L214fdc
L214fd8:
	mov	x24, #0
L214fdc:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1802240
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L215020
	mov	x0, x24
	add	sp, sp, #528
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L215020:
	bl	imp___stack_chk_fail

// @function 215024   
sub_215024:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2154496
	ldr	x21, [x8, #1656]  // sel attributedText
	adrp	x8, #2150400
	ldr	x20, [x8, #2832]  // sel respondsToSelector:
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L215154
	adrp	x8, #2158592
	ldr	x23, [x8, #3328]  // sel setAttributedText:
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L215154
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_21386c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x0, #0
	ccmp	x0, x21, #4, ne
	b.eq	L215144
	adrp	x8, #2174976
	ldr	x24, [x8, #1392]  // sel selectedRange
	mov	x0, x19
	mov	x1, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L215134
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x25, x1
	mov	x0, x19
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x24, x8
	b.eq	L215144
	adrp	x8, #2174976
	ldr	x23, [x8, #1400]  // sel setSelectedRange:
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L215144
	mov	x0, x19
	mov	x1, x23
	mov	x2, x24
	mov	x3, x25
	bl	imp_objc_msgSend
	b	L215144
L215134:
	mov	x0, x19
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
L215144:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L215154:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 215170   
sub_215170:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_214c44
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L215198
	mov	x0, x19
	bl	sub_215024
L215198:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L2151c0
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch
L2151c0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2151c8   
sub_2151c8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2174976
	ldr	x0, [x8, #2768]
	adrp	x8, #2150400
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x19, #4407296
	ldr	x8, [x19, #96]
	str	x0, [x19, #96]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #96]
	adrp	x8, #2150400
	ldr	x1, [x8, #3832]  // sel setCountLimit:
	mov	w2, #300
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 215218   
sub_215218:
	ldr	x8, [x0, #32]
	ldur	q0, [x0, #40]
	ldur	q1, [x0, #72]
	fsub	v0.2d, v0.2d, v1.2d
	fmov	v1.2d, #0.50000000
	fmul	v0.2d, v0.2d, v1.2d
	adrp	x9, #2174976
	ldr	x1, [x9, #1384]  // sel drawAtPoint:
	mov	d1, v0.d[1]
	mov	x0, x8
	b	imp_objc_msgSend

// @function 215244   
sub_215244:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2154496
	ldr	x25, [x8, #1664]  // sel valueForKey:
	adrp	x2, #1957888  // str "emoji"
	add	x2, x2, #768
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_213ee4
	tbz	w0, #0, L215594
	adrp	x2, #1961984  // str "imageView"
	add	x2, x2, #544
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2174976
	ldr	x22, [x8, #2632]
	adrp	x8, #2150400
	ldr	x1, [x8, #3008]  // sel bounds
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	adrp	x8, #2154496
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d2, [sp, #8]
	str	x20, [sp]
	adrp	x2, #1974272  // str "%@|%.0f"
	add	x2, x2, #2464
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x27, #2199552
	ldr	x1, [x27, #16]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #2150400
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L215384
	cbz	x21, L21557c
	adrp	x8, #2150400
	ldr	x1, [x8, #3592]  // sel image
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [x27, #16]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cmp	x23, x26
	b.ne	L21538c
	b	L215584
L215384:
	mov	x0, x24
	bl	imp_objc_release
L21538c:
	ldr	x1, [x27, #16]
	mov	x0, x19
	mov	x2, x22
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	adrp	x2, #2035712  // str "emojiLabel"
	add	x2, x2, #128
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2174976
	ldr	x0, [x8, #2656]
	adrp	x8, #2150400
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2150400
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L2154d4
	str	x22, [sp, #32]
	adrp	x8, #2154496
	ldr	x27, [x8, #1608]  // sel font
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2154496
	ldr	x23, [x8, #1616]  // sel pointSize
	mov	x1, x23
	bl	imp_objc_msgSend
	fmov	d1, #4.00000000
	fcmp	d0, d1
	b.le	L21545c
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	w22, #1
	b	L215464
L21545c:
	mov	w22, #0
	fmov	d0, #28.00000000
L215464:
	bl	sub_213fe0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	w22, L215480
	ldr	x0, [sp, #24]
	bl	imp_objc_release
L215480:
	mov	x0, x28
	bl	imp_objc_release
	cbz	x23, L2154c4
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	imp_objc_release
	cmp	x27, x23
	b.eq	L2154c4
	adrp	x8, #2150400
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
L2154c4:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x22, [sp, #32]
	adrp	x27, #2199552
L2154d4:
	adrp	x8, #2174976
	ldr	x0, [x8, #2648]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L21557c
	mov	x0, x21
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	fmov	d0, #4.00000000
	fcmp	d2, d0
	b.le	L215528
	mov	x0, x21
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	v0.16b, v2.16b
	mov	v1.16b, v3.16b
	b	L215534
L215528:
	mov	x8, #4634204016564240384
	fmov	d1, x8
	mov	v0.16b, v1.16b
L215534:
	mov	x0, x20
	bl	sub_2147dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L215574
	adrp	x8, #2150400
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	ldr	x1, [x27, #16]
	mov	x0, x21
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L215574:
	mov	x0, x23
	bl	imp_objc_release
L21557c:
	mov	x0, x24
	bl	imp_objc_release
L215584:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L215594:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L2155a4:
	mov	x0, x19
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	b	imp_objc_release
	b	L2155e0
	b	L2155e0
	b	L2155e0
	b	L2155e0
	b	L2155e0
	b	L2155e0
L2155e0:
	cmp	w1, #1
	b.ne	L2155f4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L2155a4
L2155f4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2155fc   
sub_2155fc:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	nop
	ldr	d0, #307252
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #2150400
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 215658   
sub_215658:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2174976
	adrp	x9, #1798144
	ldr	x9, [x9, #768]
	ldr	x19, [x8, #2744]
	str	x9, [sp, #8]
	nop
	ldr	d0, #307136
	adr	x8, #112
	nop
	str	d0, [sp, #16]
	adrp	x9, #1798144
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #2150400
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	nop
	ldr	d0, #307116
	nop
	ldr	d3, #307044
	fmov	d2, #0.50000000
	fmov	d1, xzr
	add	x3, sp, #8
	mov	x0, x19
	mov	w2, #2
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 2156f4   
sub_2156f4:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x0, [x0, #32]
	adrp	x8, #1798144
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #2150400
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 215738   
sub_215738:
	sub	sp, sp, #384
	stp	x28, x27, [sp, #288]
	stp	x26, x25, [sp, #304]
	stp	x24, x23, [sp, #320]
	stp	x22, x21, [sp, #336]
	stp	x20, x19, [sp, #352]
	stp	x29, x30, [sp, #368]
	add	x29, sp, #368
	mov	x24, x1
	adrp	x8, #1798144
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2154496
	ldr	x21, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2035712  // str "elements"
	add	x2, x2, #160
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
L215798:
	adrp	x19, #2174976
	ldr	x0, [x19, #2592]
	adrp	x8, #2150400
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2150400
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L21583c
	adrp	x8, #2150400
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x25
	bl	imp_objc_msgSend
	cmp	x0, x24
	b.ls	L21583c
	adrp	x8, #2150400
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #2174976
	ldr	x0, [x8, #2632]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L215844
	mov	x0, x24
	bl	imp_objc_retain
	mov	x28, x0
	b	L2159bc
L21583c:
	mov	x21, #0
	b	L2159f8
L215844:
	stp	x25, x20, [sp, #8]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	adrp	x8, #1957888  // str "emoji"
	add	x8, x8, #768
	adrp	x9, #1896448  // str "text"
	add	x9, x9, #1984
	stp	x8, x9, [sp, #104]
	adrp	x8, #2035712  // str "emojiText"
	add	x8, x8, #192
	adrp	x9, #1953792  // str "content"
	add	x9, x9, #3648
	stp	x8, x9, [sp, #120]
	adrp	x8, #2035712  // str "systemEmoji"
	add	x8, x8, #224
	str	x8, [sp, #136]
	ldr	x0, [x19, #2592]
	adrp	x8, #2150400
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #104
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2150400
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #144
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L2159a0
	ldr	x8, [sp, #48]
	ldr	x19, [x8]
	adrp	x8, #2150400
L2158d8:
	mov	x20, #0
	ldr	x27, [x8, #2944]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L2158e8:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L215900
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L215900:
	ldr	x8, [sp, #40]
	ldr	x2, [x8, x20, lsl #3]
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2174976
	ldr	x0, [x8, #2632]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L215954
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	cbnz	x0, L2159b0
L215954:
	mov	x0, x28
	bl	imp_objc_release
L21595c:
	add	x20, x20, #1
	cmp	x26, x20
	b.ne	L2158e8
	b	L215980
	cmp	w1, #1
	b.ne	L215a60
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L21595c
L215980:
	add	x2, sp, #32
	add	x3, sp, #144
	mov	x0, x25
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2150400
	cbnz	x0, L2158d8
L2159a0:
	mov	x0, x25
	bl	imp_objc_release
	mov	x28, #0
	b	L2159b8
L2159b0:
	mov	x0, x25
	bl	imp_objc_release
L2159b8:
	ldp	x25, x20, [sp, #8]
L2159bc:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cbz	x28, L2159e4
	mov	x0, x28
	bl	sub_213ee4
	cmp	w0, #0
	csel	x0, x28, xzr, ne
	b	L2159e8
L2159e4:
	mov	x0, #0
L2159e8:
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x28
	bl	imp_objc_release
L2159f8:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1798144
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L215a44
	mov	x0, x21
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	add	sp, sp, #384
	b	imp_objc_autoreleaseReturnValue
L215a44:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L215a60
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x25, #0
	b	L215798
L215a60:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 215a68   
sub_215a68:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	nop
	ldr	d0, #306120
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #2150400
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 215ac4   
sub_215ac4:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2174976
	adrp	x9, #1798144
	ldr	x9, [x9, #768]
	ldr	x19, [x8, #2744]
	str	x9, [sp, #8]
	nop
	ldr	d0, #306004
	adr	x8, #112
	nop
	str	d0, [sp, #16]
	adrp	x9, #1798144
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #2150400
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	nop
	ldr	d0, #305984
	nop
	ldr	d3, #305912
	fmov	d2, #0.50000000
	fmov	d1, xzr
	add	x3, sp, #8
	mov	x0, x19
	mov	w2, #2
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 215b60   
sub_215b60:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x0, [x0, #32]
	adrp	x8, #1798144
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #2150400
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 215ba4   
sub_215ba4:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #2162688
	ldr	x1, [x8, #2448]  // sel bytes
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2150400
	ldr	x20, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #12
	b.hs	L215c00
	mov	w20, #0
	b	L215c8c
L215c00:
	ldrh	w8, [x21, #4]
	lsl	x8, x8, #48
	rev	x8, x8
	cbz	w8, L215c7c
	mov	x24, #0
	mov	w23, #0
	mov	w22, #0
	add	x21, x21, #12
	lsl	x25, x8, #4
	mov	w26, #17492
	movk	w26, #17218, lsl #16
	mov	w27, #27000
	movk	w27, #29538, lsl #16
L215c34:
	add	x28, x24, #28
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x28, w0, sxtw
	b.gt	L215c84
	ldr	w8, [x21, x24]
	rev	w8, w8
	cmp	w8, w26
	cset	w9, eq
	orr	w22, w22, w9
	cmp	w8, w27
	cset	w8, eq
	orr	w23, w23, w8
	add	x24, x24, #16
	cmp	x25, x24
	b.ne	L215c34
	b	L215c84
L215c7c:
	mov	w22, #0
	mov	w23, #0
L215c84:
	eor	w8, w23, #0x1
	and	w20, w22, w8
L215c8c:
	mov	x0, x19
	bl	imp_objc_release
	and	w0, w20, #0x1
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret

// @function 215cb4   
sub_215cb4:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #2162688
	ldr	x1, [x8, #2448]  // sel bytes
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2150400
	ldr	x20, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #12
	b.lo	L215dbc
	ldrh	w8, [x21, #4]
	lsl	x8, x8, #48
	rev	x8, x8
	cbz	w8, L215dbc
	mov	x24, #0
	mov	w23, #0
	mov	w22, #0
	lsl	x25, x8, #4
	add	x26, x21, #27
	mov	w21, #-1
	mov	w27, #31078
	movk	w27, #26476, lsl #16
L215d38:
	add	x28, x24, #28
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x28, w0, sxtw
	b.gt	L215da0
	add	x8, x26, x24
	ldur	w9, [x8, #-15]
	rev	w9, w9
	mov	w10, #27000
	movk	w10, #29538, lsl #16
	cmp	w9, w10
	cset	w10, eq
	orr	w22, w22, w10
	mov	w10, #17492
	movk	w10, #17218, lsl #16
	cmp	w9, w10
	cset	w10, eq
	orr	w23, w23, w10
	cmp	w9, w27
	b.ne	L215d94
	ldur	w8, [x8, #-3]
	rev	w21, w8
L215d94:
	add	x24, x24, #16
	cmp	x25, x24
	b.ne	L215d38
L215da0:
	cmp	w21, #5
	cset	w8, lo
	eor	w9, w23, #0x1
	and	w8, w8, w9
	tst	w22, #0x1
	csel	w20, w8, wzr, ne
	b	L215dc0
L215dbc:
	mov	w20, #0
L215dc0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret

// @function 215de8   
sub_215de8:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #1424
	adrp	x8, #1798144
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #2162688
	ldr	x1, [x8, #2448]  // sel bytes
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2150400
	ldr	x27, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x0, #12
	b.lo	L215fd8
	mov	x23, x0
	mov	x0, x19
	bl	sub_215ba4
	cbz	w0, L215fd8
	ldrh	w8, [x21, #4]
	lsl	x8, x8, #48
	rev	x22, x8
	mov	w8, #12
	bfi	w8, w22, #4, #16
	cmp	w8, w23
	b.gt	L215fd8
	mov	w20, #12
	mov	x0, x22
	mov	w1, #12
	bl	imp_calloc
	mov	x25, x0
	cbz	w22, L215eec
	mov	x8, #0
	umull	x9, w22, w20
	add	x10, x21, #27
L215ea4:
	ldur	w11, [x10, #-15]
	rev	w11, w11
	ldur	w12, [x10, #-7]
	lsl	x12, x12, #32
	rev	x12, x12
	ldur	w13, [x10, #-3]
	lsl	x13, x13, #32
	rev	x13, x13
	add	x14, x25, x8
	stp	w11, w12, [x14]
	str	w13, [x14, #8]
	add	x11, x13, x12
	cmp	x11, x23
	b.hi	L215fd0
	add	x8, x8, #12
	add	x10, x10, #16
	cmp	x9, x8
	b.ne	L215ea4
L215eec:
	adrp	x2, #1646592
	add	x2, x2, #2241
	mov	x0, x25
	mov	x1, x22
	bl	sub_2174f8
	mov	x24, x0
	adrp	x2, #1646592
	add	x2, x2, #2236
	mov	x0, x25
	mov	x1, x22
	bl	sub_2174f8
	mov	x23, x0
	adrp	x2, #1646592
	add	x2, x2, #2246
	mov	x0, x25
	mov	x1, x22
	bl	sub_2174f8
	mov	x20, x0
	adrp	x2, #1646592
	add	x2, x2, #2251
	mov	x0, x25
	mov	x1, x22
	bl	sub_2174f8
	mov	x28, x0
	adrp	x2, #1646592
	add	x2, x2, #2256
	mov	x0, x25
	mov	x1, x22
	bl	sub_2174f8
	str	x0, [sp, #280]
	adrp	x2, #1646592
	add	x2, x2, #2261
	mov	x0, x25
	mov	x1, x22
	bl	sub_2174f8
	mov	x26, x0
	adrp	x2, #1646592
	add	x2, x2, #2266
	mov	x0, x25
	mov	x1, x22
	bl	sub_2174f8
	cbz	x24, L215fd0
	cbz	x23, L215fd0
	cbz	x20, L215fd0
	cbz	x28, L215fd0
	ldr	x8, [sp, #280]
	cbz	x8, L215fd0
	cbz	x26, L215fd0
	ldr	w8, [x20, #8]
	cmp	w8, #54
	b.lo	L215fd0
	ldr	w8, [x28, #8]
	cmp	w8, #36
	b.lo	L215fd0
	ldr	w8, [x26, #8]
	cmp	w8, #5
	b.hi	L216024
L215fd0:
	mov	x0, x25
L215fd4:
	bl	imp_free
L215fd8:
	mov	x21, #0
L215fdc:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1798144
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2174f4
	mov	x0, x21
	add	sp, sp, #1424
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	b	imp_objc_autoreleaseReturnValue
L216024:
	ldr	w8, [x26, #4]
	add	x8, x21, x8
	ldrb	w11, [x8, #4]
	ldrb	w12, [x8, #5]
	mov	x8, x12
	bfi	w8, w11, #8, #8
	str	x8, [sp, #264]
	cbz	w8, L215fd0
	ldr	w8, [x20, #4]
	add	x8, x21, x8
	ldrh	w8, [x8, #18]
	rev	w8, w8
	lsr	w8, w8, #16
	str	w8, [sp, #256]
	cbz	w8, L215fd0
	ldr	w13, [x24, #4]
	add	x26, x21, x13
	ldr	w8, [x26, #4]
	lsl	x8, x8, #32
	rev	x8, x8
	cbz	w8, L215fd0
	add	w9, w8, w8, lsl #1
	mov	w10, #8
	bfi	w10, w9, #4, #28
	ldr	w24, [x24, #8]
	cmp	w10, w24
	b.hi	L215fd0
	stp	x20, x0, [sp, #80]
	stp	w12, w11, [sp, #108]
	ldr	w9, [x23, #4]
	stp	x9, x13, [sp, #208]
	cmp	w8, #2
	str	x28, [sp, #232]
	mov	w9, #0
	b.lo	L2160ec
	mov	w10, #1
	mov	w11, #101
	mov	w12, #-11
	mov	w13, #48
L2160c0:
	and	x14, x11, x12
	ldrb	w14, [x26, x14]
	mul	w15, w9, w13
	add	w15, w15, #53
	ldrb	w15, [x26, w15, uxtw]
	cmp	w14, w15
	csel	w9, w10, w9, hi
	add	x10, x10, #1
	add	x11, x11, #48
	cmp	x8, x10
	b.ne	L2160c0
L2160ec:
	add	w8, w9, w9, lsl #1
	lsl	w8, w8, #4
	add	x8, x26, x8
	ldr	w9, [x8, #8]
	str	x9, [sp, #200]
	ldr	w8, [x8, #16]
	lsl	x8, x8, #32
	rev	x20, x8
	ldr	x28, [sp, #264]
	mov	x0, x28
	mov	w1, #4
	bl	imp_calloc
	str	x0, [sp, #184]
	mov	x0, x28
	mov	w1, #4
	bl	imp_calloc
	str	x0, [sp, #272]
	mov	x0, x28
	mov	w1, #1
	bl	imp_calloc
	str	x0, [sp, #248]
	mov	x0, x28
	mov	w1, #1
	bl	imp_calloc
	str	x0, [sp, #168]
	str	x20, [sp, #224]
	cbz	w20, L216518
	mov	x8, #0
	ldr	x13, [sp, #208]
	add	x9, x21, x13
	str	x9, [sp, #240]
	ldr	x9, [sp, #200]
	lsl	x10, x9, #32
	rev	x12, x10
	add	x10, x26, x12
	add	x11, x26, x24
	add	w9, w13, #4
	str	w9, [sp, #136]
	ldr	x9, [sp, #216]
	add	x12, x12, x9
	add	x12, x12, x21
	add	x14, x12, #11
	add	x9, x12, #15
	stp	x9, x14, [sp, #120]
	adr	x16, #1016716
	nop
L2161a4:
	lsl	w12, w8, #3
	add	x12, x10, x12
	add	x13, x12, #8
	cmp	x13, x11
	b.hi	L216518
	ldrh	w13, [x12]
	lsl	x13, x13, #48
	rev	x3, x13
	ldrh	w13, [x12, #2]
	lsl	x13, x13, #48
	rev	x4, x13
	ldr	w12, [x12, #4]
	lsl	x12, x12, #32
	rev	x12, x12
	add	x1, x10, x12
	add	x13, x1, #8
	cmp	x13, x11
	ccmp	w4, w3, #0, ls
	b.lo	L216508
	ldrh	w13, [x1]
	lsl	w13, w13, #16
	rev	w2, w13
	ldrh	w13, [x1, #2]
	rev	w13, w13
	lsr	w15, w13, #16
	ldr	w13, [x1, #4]
	rev	w17, w13
	ldr	x9, [sp, #264]
	cmp	w3, w9
	str	w15, [sp, #208]
	b.hs	L2163a8
	mov	x5, #0
	mov	w24, #0
	mov	w13, #0
	cmp	w15, #18
	cset	w14, eq
	lsl	w14, w14, #3
	subs	w7, w15, #17
	mov	w9, #5
	csel	w26, w9, w14, eq
	add	w9, w26, #4
	str	w9, [sp, #216]
	ldr	w9, [sp, #136]
	add	w9, w9, w26
	str	w9, [sp, #200]
	ldr	x9, [sp, #184]
	add	x9, x9, x3, lsl #2
	str	x9, [sp, #192]
	ldr	x9, [sp, #272]
	add	x9, x9, x3, lsl #2
	str	x9, [sp, #176]
	ldr	x9, [sp, #248]
	add	x9, x9, x3
	str	x9, [sp, #160]
	add	x9, x0, x3
	str	x9, [sp, #152]
	ldr	x9, [sp, #128]
	add	x14, x9, x12
	ldr	x9, [sp, #120]
	add	x12, x9, x12
L216294:
	sub	w15, w2, #1
	cmp	w15, #4
	b.hi	L216508
	adr	x6, #16
	ldrb	w20, [x16, x15]
	add	x6, x6, x20, lsl #2
	br	x6
	ldur	w15, [x12, #-7]
	rev	w28, w15
	ldur	w15, [x12, #-3]
	b	L2162f0
	ldr	w13, [x1, #8]
	rev	w20, w13
	ldrb	w24, [x1, #12]
	ldrb	w13, [x1, #13]
	cbz	w20, L216378
	mul	w28, w20, w5
	b	L2162fc
	ldurh	w15, [x14, #-3]
	lsl	w15, w15, #16
	rev	w28, w15
	ldurh	w15, [x14, #-1]
	lsl	w15, w15, #16
L2162f0:
	rev	w15, w15
	subs	w20, w15, w28
	b.ls	L216378
L2162fc:
	add	w28, w28, w17
	add	w15, w20, w28
	ldr	w6, [x23, #8]
	cmp	w15, w6
	and	w15, w7, #0xffff
	ccmp	w15, #2, #2, ls
	b.hi	L216378
	ldr	x9, [sp, #240]
	add	x15, x9, w28, uxtw
	mov	x6, x24
	mov	x30, x13
	cbz	w26, L216334
	ldrb	w6, [x15]
	ldrb	w30, [x15, #1]
L216334:
	ldr	w15, [x15, x26]
	rev	w15, w15
	ldr	w9, [sp, #216]
	add	w9, w9, w15
	cmp	w9, w20
	b.hi	L216374
	ldr	w9, [sp, #200]
	add	w9, w9, w28
	ldr	x0, [sp, #192]
	str	w9, [x0, x5, lsl #2]
	ldr	x9, [sp, #176]
	str	w15, [x9, x5, lsl #2]
	ldr	x9, [sp, #160]
	strb	w30, [x9, x5]
	ldr	x9, [sp, #152]
	strb	w6, [x9, x5]
L216374:
	ldr	x0, [sp, #168]
L216378:
	add	x9, x3, x5
	cmp	x9, x4
	b.hs	L216508
	add	x9, x3, x5
	add	x9, x9, #1
	add	x5, x5, #1
	add	x14, x14, #2
	add	x12, x12, #4
	ldr	x15, [sp, #264]
	cmp	x9, x15
	b.lo	L216294
	b	L216508
L2163a8:
	cmp	w2, #4
	b.eq	L2163c4
	cmp	w2, #5
	b.ne	L216508
	mov	w12, #0
	mov	w13, #20
	b	L2163cc
L2163c4:
	mov	w12, #1
	mov	w13, #8
L2163cc:
	ldr	w9, [x1, x13]
	lsl	x9, x9, #32
	rev	x13, x9
	cmp	w2, #5
	b.ne	L2163f4
	ldr	w9, [x1, #8]
	rev	w14, w9
	ldrb	w15, [x1, #12]
	ldrb	w2, [x1, #13]
	b	L216400
L2163f4:
	mov	w14, #0
	mov	w2, #0
	mov	w15, #0
L216400:
	cbz	w13, L216508
	mov	x3, #0
	add	x4, x1, #24
	add	x30, x1, #12
	ldr	w1, [sp, #208]
	cmp	w1, #18
	cset	w9, eq
	lsl	w9, w9, #3
	cmp	w1, #17
	mov	w1, #5
	csel	w1, w1, w9, eq
	add	w5, w1, #4
	ldr	w9, [sp, #136]
	add	w6, w9, w1
L216438:
	cbz	w12, L216470
	lsl	w9, w3, #2
	add	x9, x30, x9
	ldrh	w7, [x9]
	rev	w7, w7
	lsr	w7, w7, #16
	ldrh	w20, [x9, #2]
	lsl	w20, w20, #16
	rev	w24, w20
	ldrh	w9, [x9, #6]
	lsl	w9, w9, #16
	rev	w9, w9
	sub	w20, w9, w24
	b	L216488
L216470:
	lsl	w9, w3, #1
	ldrh	w9, [x4, w9, uxtw]
	rev	w9, w9
	lsr	w7, w9, #16
	mul	w24, w14, w3
	mov	x20, x14
L216488:
	cbz	w20, L2164fc
	ldr	x9, [sp, #264]
	cmp	w7, w9
	b.hs	L2164fc
	add	w26, w24, w17
	add	w9, w26, w20
	ldr	w24, [x23, #8]
	cmp	w9, w24
	b.hi	L2164fc
	ldr	x9, [sp, #240]
	add	x24, x9, w26, uxtw
	ldr	w9, [x24, x1]
	rev	w28, w9
	add	w9, w5, w28
	cmp	w9, w20
	b.hi	L2164fc
	add	w9, w6, w26
	ldr	x20, [sp, #184]
	str	w9, [x20, w7, uxtw #2]
	ldr	x9, [sp, #272]
	str	w28, [x9, w7, uxtw #2]
	mov	x20, x2
	mov	x26, x15
	cbz	w1, L2164f0
	ldrb	w20, [x24, #1]
	ldrb	w26, [x24]
L2164f0:
	ldr	x9, [sp, #248]
	strb	w20, [x9, x7]
	strb	w26, [x0, x7]
L2164fc:
	add	x3, x3, #1
	cmp	x3, x13
	b.ne	L216438
L216508:
	add	x8, x8, #1
	ldr	x9, [sp, #224]
	cmp	x8, x9
	b.ne	L2161a4
L216518:
	add	x20, sp, #384
	add	x0, sp, #384
	mov	w1, #1024
	bl	imp_bzero
	ldr	x11, [sp, #168]
	mov	x8, #0
	mov	w12, #0
	ldr	x9, [sp, #264]
	cmp	w9, #1
	csinc	w13, w9, wzr, hi
L216540:
	ldr	x9, [sp, #272]
	ldr	w9, [x9, x8, lsl #2]
	cbz	w9, L216560
	ldrb	w9, [x11, x8]
	ldr	w10, [x20, x9, lsl #2]
	add	w10, w10, #1
	str	w10, [x20, x9, lsl #2]
	add	w12, w12, #1
L216560:
	add	x8, x8, #1
	cmp	x13, x8
	b.ne	L216540
	cbz	w12, L2165a8
	mov	x8, #0
	mov	w9, #0
	add	x10, sp, #384
	str	x13, [sp, #240]
	str	x12, [sp, #64]
L216584:
	ldr	w11, [x10, x8, lsl #2]
	add	w9, w11, w9
	cmp	w12, w9, lsl #1
	b.ls	L2165d4
	add	x8, x8, #1
	cmp	x8, #256
	b.ne	L216584
	fmov	d0, xzr
	b	L2165d8
L2165a8:
	mov	x0, x25
	mov	x20, x11
	bl	imp_free
	ldr	x0, [sp, #184]
	bl	imp_free
	ldr	x0, [sp, #272]
	bl	imp_free
	ldr	x0, [sp, #248]
	bl	imp_free
	mov	x0, x20
	b	L215fd4
L2165d4:
	ucvtf	d0, w8
L2165d8:
	nop
	ldr	d1, #303988
	fdiv	d0, d0, d1
	fcvtas	x8, d0
	cmp	x8, #1
	csinc	x20, x8, xzr, gt
	and	w8, w20, #0xffff
	str	x8, [sp, #56]
	scvtf	d8, w8
	nop
	ldr	d0, #303480
	fmul	d0, d8, d0
	fcvtas	x8, d0
	str	x8, [sp, #224]
	adrp	x8, #2170880
	ldr	x0, [x8, #3944]
	adrp	x8, #2158592
	ldr	x24, [x8, #2400]  // sel data
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	w26, #256
	strh	w26, [sp, #292]
	adrp	x8, #2158592
	ldr	x23, [x8, #2408]  // sel appendBytes:length:
	add	x2, sp, #292
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	strh	w26, [sp, #292]
	add	x2, sp, #292
	mov	x0, x28
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	w8, #16777216
	str	w8, [sp, #292]
	add	x2, sp, #292
	mov	x0, x28
	mov	x1, x23
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	w8, #201326592
	str	w8, [sp, #292]
	add	x2, sp, #292
	str	x28, [sp, #120]
	mov	x0, x28
	mov	x1, x23
	mov	w3, #4
	bl	imp_objc_msgSend
	adrp	x8, #2170880
	ldr	x0, [x8, #3944]
	str	x24, [sp, #128]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	rev	w8, w20
	lsr	w8, w8, #16
	strh	w8, [sp, #292]
	add	x2, sp, #292
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	w8, #18432
	strh	w8, [sp, #292]
	add	x2, sp, #292
	mov	x0, x28
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x20, #0
	ldr	x9, [sp, #264]
	lsl	w8, w9, #2
	add	w26, w8, #8
	add	w8, w9, #1
	str	x8, [sp, #176]
	ldr	x24, [sp, #240]
L21671c:
	rev	w8, w26
	str	w8, [sp, #292]
	add	x2, sp, #292
	mov	x0, x28
	mov	x1, x23
	mov	w3, #4
	bl	imp_objc_msgSend
	ldr	x8, [sp, #264]
	cmp	x20, x8
	b.hs	L21675c
	ldr	x8, [sp, #272]
	ldr	w8, [x8, x20, lsl #2]
	add	w9, w26, w8
	add	w9, w9, #8
	cmp	w8, #0
	csel	w26, w26, w9, eq
L21675c:
	add	x20, x20, #1
	ldr	x8, [sp, #176]
	cmp	x8, x20
	b.ne	L21671c
	str	x28, [sp, #160]
	mov	x20, #0
	ldp	x8, x28, [sp, #224]
	neg	w8, w8
	lsl	x26, x24, #2
	str	w8, [sp, #216]
	rev	w8, w8
	lsr	w8, w8, #16
	str	w8, [sp, #224]
L216790:
	ldr	x8, [sp, #272]
	ldr	w24, [x8, x20]
	cbz	w24, L216814
	strh	wzr, [sp, #292]
	add	x2, sp, #292
	ldr	x28, [sp, #160]
	mov	x0, x28
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	ldr	w8, [sp, #224]
	strh	w8, [sp, #292]
	add	x2, sp, #292
	mov	x0, x28
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	w8, #28272
	movk	w8, #8295, lsl #16
	str	w8, [sp, #292]
	add	x2, sp, #292
	mov	x0, x28
	mov	x1, x23
	mov	w3, #4
	bl	imp_objc_msgSend
	ldr	x8, [sp, #184]
	ldr	w8, [x8, x20]
	add	x2, x21, x8
	mov	x0, x28
	ldr	x28, [sp, #232]
	mov	x1, x23
	mov	x3, x24
	bl	imp_objc_msgSend
L216814:
	add	x20, x20, #4
	cmp	x26, x20
	b.ne	L216790
	adrp	x8, #2158592
	ldr	x1, [x8, #2416]  // sel appendData:
	ldr	x0, [sp, #120]
	ldr	x2, [sp, #160]
	bl	imp_objc_msgSend
	ldr	w8, [x28, #4]
	add	x8, x21, x8
	ldrh	w8, [x8, #34]
	lsl	x8, x8, #48
	rev	x26, x8
	adrp	x8, #2170880
	ldr	x0, [x8, #3944]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x20, #0
	mov	w24, #0
	mov	w8, #1073741823
	add	w8, w26, w8
	str	w8, [sp, #224]
	ldr	w8, [sp, #256]
	ucvtf	d9, w8
L216880:
	ldr	w8, [sp, #256]
	cbz	w26, L2168cc
	cmp	x20, x26
	ldr	w8, [sp, #224]
	csel	w9, w20, w8, lo
	mov	w10, #2
	bfi	w10, w9, #2, #30
	ldr	x8, [sp, #280]
	ldr	w11, [x8, #8]
	ldr	w8, [sp, #256]
	cmp	w10, w11
	b.hi	L2168cc
	lsl	w8, w9, #2
	ldr	x9, [sp, #280]
	ldr	w9, [x9, #4]
	add	x9, x21, x9
	ldrh	w8, [x9, w8, uxtw]
	rev	w8, w8
	lsr	w8, w8, #16
L2168cc:
	ldr	x9, [sp, #272]
	ldr	w9, [x9, x20, lsl #2]
	cbz	w9, L2168f0
	ldr	x8, [sp, #248]
	ldr	b0, [x8, x20]
	ucvtf	d0, d0
	fmul	d0, d9, d0
	fdiv	d0, d0, d8
	fcvtas	x8, d0
L2168f0:
	and	w9, w24, #0xffff
	cmp	w9, w8, uxth
	csel	w24, w8, w24, lo
	rev	w8, w8
	lsr	w8, w8, #16
	strh	w8, [sp, #292]
	add	x2, sp, #292
	mov	x0, x28
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	strh	wzr, [sp, #292]
	add	x2, sp, #292
	mov	x0, x28
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	add	x20, x20, #1
	ldr	x8, [sp, #240]
	cmp	x8, x20
	b.ne	L216880
	str	x28, [sp, #96]
	nop
	ldr	d0, #302588
	fmul	d0, d9, d0
	fcvtas	x26, d0
	nop
	ldr	d0, #679468
	fmul	d0, d9, d0
	fcvtas	x8, d0
	str	x8, [sp, #32]
	neg	w28, w8
	adrp	x20, #2170880
	ldr	x0, [x20, #3944]
	ldr	x9, [sp, #232]
	ldp	w8, w3, [x9, #4]
	add	x2, x21, x8
	adrp	x8, #2154496
	ldr	x1, [x8, #376]  // sel dataWithBytes:length:
	str	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	adrp	x8, #2158592
	ldr	x1, [x8, #2392]  // sel mutableBytes
	str	x0, [sp, #48]
	str	x1, [sp, #72]
	bl	imp_objc_msgSend
	ubfx	x8, x26, #8, #24
	strb	w8, [x0, #4]
	str	x26, [sp, #40]
	strb	w26, [x0, #5]
	lsr	w8, w28, #8
	stp	w8, w28, [sp, #24]
	strb	w8, [x0, #6]
	strb	w28, [x0, #7]
	strh	wzr, [x0, #8]
	lsr	w8, w24, #8
	strb	w8, [x0, #10]
	strb	w24, [x0, #11]
	ldr	w8, [sp, #112]
	strb	w8, [x0, #34]
	ldr	w8, [sp, #108]
	strb	w8, [x0, #35]
	ldr	x0, [x20, #3944]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x8, [sp, #264]
	add	x0, x8, #1
	mov	w1, #4
	bl	imp_calloc
	str	x0, [sp, #256]
	ldr	w8, [sp, #216]
	sxth	w8, w8
	scvtf	d0, w8
	fmul	d0, d9, d0
	fdiv	d0, d0, d8
	fcvtas	x8, d0
	str	x8, [sp, #152]
	sxth	w8, w8
	str	w8, [sp, #208]
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x28, #0
	str	wzr, [sp, #232]
	str	wzr, [sp, #216]
	str	wzr, [sp, #224]
	str	x26, [sp, #280]
	ldr	x20, [sp, #240]
	str	x21, [sp, #144]
L216a6c:
	ldr	x8, [sp, #256]
	str	w0, [x8, x28, lsl #2]
	ldr	x8, [sp, #272]
	ldr	w8, [x8, x28, lsl #2]
	cbz	w8, L216c74
	ldr	w8, [sp, #208]
	ubfx	w20, w8, #8, #8
	ldr	x8, [sp, #248]
	ldr	b0, [x8, x28]
	ucvtf	d0, d0
	fmul	d0, d9, d0
	fdiv	d0, d0, d8
	fcvtas	x24, d0
	str	x24, [sp, #200]
	ldr	x8, [sp, #168]
	ldr	b0, [x8, x28]
	ucvtf	d0, d0
	fmul	d0, d9, d0
	fdiv	d0, d0, d8
	fcvtas	x8, d0
	ldr	x9, [sp, #152]
	add	w8, w8, w9
	str	w8, [sp, #192]
	mov	x21, x9
	mov	w8, #256
	strh	w8, [sp, #292]
	add	x2, sp, #292
	mov	x0, x26
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	strh	wzr, [sp, #292]
	add	x2, sp, #292
	mov	x0, x26
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	strb	w20, [sp, #292]
	strb	w21, [sp, #293]
	add	x2, sp, #292
	mov	x0, x26
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	rev	w8, w24
	lsr	w26, w8, #16
	strh	w26, [sp, #292]
	add	x2, sp, #292
	ldr	x0, [sp, #280]
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	ldr	w24, [sp, #192]
	rev	w8, w24
	lsr	w8, w8, #16
	strh	w8, [sp, #292]
	add	x2, sp, #292
	ldr	x0, [sp, #280]
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	w8, #256
	strh	w8, [sp, #292]
	add	x2, sp, #292
	ldr	x0, [sp, #280]
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	strh	wzr, [sp, #292]
	add	x2, sp, #292
	ldr	x0, [sp, #280]
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	w8, #257
	strh	w8, [sp, #290]
	add	x2, sp, #290
	ldr	x0, [sp, #280]
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	strh	wzr, [sp, #292]
	add	x2, sp, #292
	ldr	x0, [sp, #280]
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	strh	w26, [sp, #292]
	ldr	x26, [sp, #280]
	add	x2, sp, #292
	mov	x0, x26
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	strb	w20, [sp, #292]
	strb	w21, [sp, #293]
	ldr	x21, [sp, #144]
	add	x2, sp, #292
	mov	x0, x26
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	ldr	w20, [sp, #208]
	sub	w8, w24, w20
	rev	w8, w8
	lsr	w8, w8, #16
	strh	w8, [sp, #292]
	add	x2, sp, #292
	mov	x0, x26
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	ldr	w9, [sp, #224]
	sxth	w8, w9
	ldr	x10, [sp, #200]
	cmp	w8, w10, sxth
	csel	w9, w10, w9, lt
	str	w9, [sp, #224]
	ldr	w8, [sp, #216]
	mov	x9, x20
	cmp	w20, w8, sxth
	csel	w8, w8, w20, gt
	str	w8, [sp, #216]
	ldr	w9, [sp, #232]
	sxth	w8, w9
	mov	x10, x24
	cmp	w8, w24, sxth
	csel	w9, w24, w9, lt
	str	w9, [sp, #232]
	ldr	x20, [sp, #240]
L216c74:
	add	x28, x28, #1
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x20, x28
	b.ne	L216a6c
	ldp	x9, x8, [sp, #256]
	str	w0, [x9, x8, lsl #2]
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #2170880
	ldr	x0, [x8, #3944]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]
	mov	x20, #0
	ldr	x8, [sp, #176]
	lsl	x26, x8, #2
	mov	w28, #65533
	movk	w28, #1, lsl #16
L216cd4:
	ldr	x8, [sp, #256]
	ldr	w8, [x8, x20]
	cmp	x24, x28
	b.lo	L216d00
	rev	w8, w8
	str	w8, [sp, #292]
	add	x2, sp, #292
	ldr	x0, [sp, #264]
	mov	x1, x23
	mov	w3, #4
	b	L216d20
L216d00:
	lsr	w9, w8, #1
	lsr	w8, w8, #9
	strb	w8, [sp, #292]
	strb	w9, [sp, #293]
	add	x2, sp, #292
	ldr	x0, [sp, #264]
	mov	x1, x23
	mov	w3, #2
L216d20:
	bl	imp_objc_msgSend
	add	x20, x20, #4
	cmp	x26, x20
	b.ne	L216cd4
	mov	w8, #131068
	cmp	x24, x8
	cset	w20, hi
	ldr	x0, [sp, #256]
	bl	imp_free
	adrp	x28, #2170880
	ldr	x0, [x28, #3944]
	ldr	x9, [sp, #80]
	ldp	w8, w3, [x9, #4]
	add	x2, x21, x8
	ldr	x24, [sp, #136]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x26, x0
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	str	wzr, [x0, #8]
	strb	wzr, [x0, #50]
	strb	w20, [x0, #51]
	strh	wzr, [x0, #36]
	ldr	w9, [sp, #216]
	lsr	w8, w9, #8
	strb	w8, [x0, #38]
	strb	w9, [x0, #39]
	ldr	w9, [sp, #224]
	lsr	w8, w9, #8
	strb	w8, [x0, #40]
	strb	w9, [x0, #41]
	ldr	w9, [sp, #232]
	lsr	w8, w9, #8
	strb	w8, [x0, #42]
	strb	w9, [x0, #43]
	ldr	x9, [sp, #88]
	cbz	x9, L216de4
	ldr	x0, [x28, #3944]
	ldp	w8, w3, [x9, #4]
	add	x2, x21, x8
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L216de8
L216de4:
	mov	x0, #0
L216de8:
	str	x0, [sp, #224]
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x0, #78
	b.lo	L216e48
	ldr	x24, [sp, #40]
	lsr	w20, w24, #8
	ldr	x0, [sp, #224]
	bl	imp_objc_retainAutorelease
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	strb	w20, [x0, #68]
	strb	w24, [x0, #69]
	ldr	w8, [sp, #24]
	strb	w8, [x0, #70]
	ldr	w8, [sp, #28]
	strb	w8, [x0, #71]
	strh	wzr, [x0, #72]
	strb	w20, [x0, #74]
	strb	w24, [x0, #75]
	ldr	x9, [sp, #32]
	lsr	w8, w9, #8
	strb	w8, [x0, #76]
	strb	w9, [x0, #77]
L216e48:
	str	x26, [sp, #216]
	ldr	x0, [x28, #3944]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	w8, #256
	str	w8, [sp, #292]
	add	x2, sp, #292
	mov	x1, x23
	mov	w3, #4
	bl	imp_objc_msgSend
	ldr	w8, [sp, #112]
	strb	w8, [sp, #292]
	ldr	w8, [sp, #108]
	strb	w8, [sp, #293]
	add	x2, sp, #292
	mov	x0, x26
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x20, #0
	adr	x24, #1013386
	nop
L216eac:
	ldrh	w8, [x24, x20]
	rev	w8, w8
	lsr	w8, w8, #16
	strh	w8, [sp, #292]
	add	x2, sp, #292
	mov	x0, x26
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	add	x20, x20, #2
	cmp	x20, #26
	b.ne	L216eac
	str	x26, [sp, #232]
	adrp	x8, #2170880
	ldr	x0, [x8, #2912]
	adrp	x8, #2150400
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2170880
	ldr	x8, [x8, #3216]
	str	x8, [sp, #256]
	adrp	x23, #2170880
	ldr	x0, [x23, #2576]
	adrp	x8, #2158592
	ldr	x26, [x8, #448]  // sel numberWithUnsignedInt:
	mov	w20, #17492
	movk	w20, #17218, lsl #16
	mov	x1, x26
	mov	w2, #17492
	movk	w2, #17218, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]
	str	x0, [sp, #296]
	ldr	x0, [x23, #2576]
	add	w2, w20, #2031
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]
	str	x0, [sp, #304]
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #24932
	movk	w2, #26725, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]
	str	x0, [sp, #312]
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #25953
	movk	w2, #26728, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	str	x0, [sp, #320]
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #29816
	movk	w2, #26733, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]
	str	x0, [sp, #328]
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #30832
	movk	w2, #28001, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]
	str	x0, [sp, #336]
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #12082
	movk	w2, #20307, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	str	x0, [sp, #344]
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #31078
	movk	w2, #26476, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	str	x0, [sp, #352]
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #25441
	movk	w2, #27759, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #360]
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #27000
	movk	w2, #29538, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #368]
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #18759
	movk	w2, #17491, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #376]
	adrp	x8, #2166784
	ldr	x0, [x8, #2592]
	adrp	x8, #2142208
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #296
	mov	w3, #11
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2146304
	ldr	x1, [x8, #2344]  // sel setWithArray:
	ldr	x0, [sp, #256]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	cbz	w22, L21722c
	str	x27, [sp, #240]
	adrp	x8, #2142208
	ldr	x24, [x8, #3928]  // sel containsObject:
	adrp	x8, #2146304
	ldr	x23, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x20, x25
L21716c:
	adrp	x8, #2166784
	ldr	x0, [x8, #2576]
	ldr	w2, [x20]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [sp, #256]
	mov	x1, x24
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x28
	bl	imp_objc_release
	tbnz	w27, #0, L217214
	adrp	x8, #2166784
	ldr	x0, [x8, #2888]
	ldp	w8, w3, [x20, #4]
	add	x2, x21, x8
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2166784
	ldr	x0, [x8, #2576]
	ldr	w2, [x20]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [sp, #240]
	mov	x1, x23
	mov	x2, x27
	mov	x3, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L217214:
	add	x20, x20, #12
	subs	x22, x22, #1
	b.ne	L21716c
	ldr	x27, [sp, #240]
	mov	x20, x23
	b	L217234
L21722c:
	adrp	x8, #2146304
	ldr	x20, [x8, #656]  // sel setObject:forKeyedSubscript:
L217234:
	adrp	x23, #2166784
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #27000
	movk	w2, #29538, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	mov	x1, x20
	ldr	x2, [sp, #120]
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #29816
	movk	w2, #26733, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	mov	x1, x20
	ldr	x2, [sp, #96]
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #25953
	movk	w2, #26728, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	mov	x1, x20
	ldr	x24, [sp, #48]
	mov	x2, x24
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #24932
	movk	w2, #26725, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	mov	x1, x20
	ldr	x22, [sp, #216]
	mov	x2, x22
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #30832
	movk	w2, #28001, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	mov	x1, x20
	ldr	x2, [sp, #232]
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #25441
	movk	w2, #27759, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	mov	x1, x20
	ldr	x2, [sp, #264]
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2576]
	mov	x1, x26
	mov	w2, #31078
	movk	w2, #26476, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	mov	x1, x20
	ldr	x2, [sp, #280]
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x1, x26
	mov	x26, x20
	ldr	x20, [sp, #160]
	ldr	x28, [sp, #224]
	cbz	x28, L217430
	ldr	x0, [x23, #2576]
	mov	w2, #12082
	movk	w2, #20307, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	mov	x1, x26
	mov	x2, x28
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L217430:
	mov	x0, x27
	mov	w1, #65536
	bl	sub_217544
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	bl	imp_free
	ldr	x0, [sp, #184]
	bl	imp_free
	ldr	x0, [sp, #272]
	bl	imp_free
	ldr	x0, [sp, #248]
	bl	imp_free
	ldr	x0, [sp, #168]
	bl	imp_free
	adrp	x8, #2166784
	ldr	x0, [x8, #2560]
	adrp	x8, #2142208
	ldr	x1, [x8, #2712]  // sel log:
	ldr	x9, [sp, #56]
	ldr	x8, [sp, #64]
	stp	x8, x9, [sp]
	adrp	x2, #2027520  // str "emoji font: CBDT \u2192 sbix, %u pictures, ppem %u"
	add	x2, x2, #256
	bl	imp_objc_msgSend
	ldr	x0, [sp, #256]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	b	L215fdc
L2174f4:
	bl	imp___stack_chk_fail

// @function 2174f8   
sub_2174f8:
	cmp	w1, #1
	b.lt	L21753c
	ldrb	w8, [x2]
	ldrsb	w9, [x2, #1]
	lsl	w9, w9, #16
	orr	w8, w9, w8, lsl #24
	ldrsb	w9, [x2, #2]
	orr	w8, w8, w9, lsl #8
	ldrsb	w9, [x2, #3]
	orr	w8, w8, w9
	mov	w9, w1
L217524:
	ldr	w10, [x0]
	cmp	w10, w8
	b.eq	L217540
	add	x0, x0, #12
	subs	x9, x9, #1
	b.ne	L217524
L21753c:
	mov	x0, #0
L217540:
	ret

// @function 217544   
sub_217544:
	sub	sp, sp, #448
	stp	x28, x27, [sp, #352]
	stp	x26, x25, [sp, #368]
	stp	x24, x23, [sp, #384]
	stp	x22, x21, [sp, #400]
	stp	x20, x19, [sp, #416]
	stp	x29, x30, [sp, #432]
	add	x29, sp, #432
	mov	x23, x1
	adrp	x8, #1789952
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2166784
	ldr	x0, [x8, #2784]
	adrp	x8, #2142208
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2146304
	ldr	x1, [x8, #3728]  // sel allKeys
	str	x20, [sp, #40]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2146304
	ldr	x2, [x8, #504]  // sel compare:
	adrp	x8, #2154496
	ldr	x1, [x8, #2040]  // sel sortedArrayUsingSelector:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2146304
	ldr	x1, [x8, #1504]  // sel addObjectsFromArray:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2142208
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	w8, #0
	and	w20, w24, #0xffff
	mov	w9, #1
L217624:
	mov	x28, x9
	mov	x27, x8
	and	w25, w9, #0xffff
	lsl	w9, w25, #1
	add	w8, w8, #1
	cmp	w9, w20
	b.ls	L217624
	adrp	x26, #2166784
	ldr	x0, [x26, #3944]
	adrp	x8, #2154496
	ldr	x22, [x8, #2400]  // sel data
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	rev	w8, w23
	str	w8, [sp, #204]
	adrp	x8, #2154496
	ldr	x23, [x8, #2408]  // sel appendBytes:length:
	add	x2, sp, #204
	mov	x1, x23
	mov	w3, #4
	bl	imp_objc_msgSend
	rev	w8, w24
	lsr	w8, w8, #16
	strh	w8, [sp, #204]
	add	x2, sp, #204
	mov	x0, x21
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	lsl	w8, w25, #4
	lsr	w9, w28, #4
	strb	w9, [sp, #204]
	strb	w8, [sp, #205]
	add	x2, sp, #204
	mov	x0, x21
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	rev	w8, w27
	lsr	w8, w8, #16
	strh	w8, [sp, #204]
	add	x2, sp, #204
	mov	x0, x21
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	lsl	w8, w20, #4
	sub	w8, w8, w25, lsl #4
	rev	w8, w8
	lsr	w8, w8, #16
	strh	w8, [sp, #204]
	add	x2, sp, #204
	str	x21, [sp, #48]
	mov	x0, x21
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	ldr	x0, [x26, #3944]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #2142208
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #128
	add	x3, sp, #208
	str	x0, [sp, #24]
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #88]
	cbz	x0, L2179e8
	str	wzr, [sp, #20]
	mov	w8, #12
	bfi	w8, w20, #4, #16
	str	w8, [sp, #108]
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	str	x8, [sp, #32]
	adr	x26, #1011160
	nop
L21778c:
	mov	x20, #0
	adrp	x8, #2146304
	ldr	x9, [x8, #456]  // sel objectForKeyedSubscript:
	nop
	ldr	x8, [x8, #680]
	stp	x8, x9, [sp, #72]
	adrp	x8, #2142208
	ldr	x9, [x8, #2944]  // sel length
	adrp	x8, #2154496
	ldr	x8, [x8, #2448]  // sel bytes
	stp	x8, x9, [sp, #56]
	adrp	x8, #2154496
	ldr	x27, [x8, #472]  // sel unsignedIntValue
	nop
	ldr	x8, [x8, #2416]
	str	x8, [sp, #96]
L2177cc:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	ldr	x9, [sp, #32]
	cmp	x8, x9
	b.eq	L2177e8
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
L2177e8:
	ldr	x8, [sp, #136]
	ldr	x19, [x8, x20, lsl #3]
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #80]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x21, x0
	ldr	x22, [sp, #64]
	mov	x1, x22
	bl	imp_objc_msgSend
	tst	x0, #0x3
	b.eq	L21785c
	adrp	x8, #2142208
	ldr	x22, [x8, #2944]  // sel length
L217834:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x26
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	tst	x0, #0x3
	b.ne	L217834
L21785c:
	mov	x25, x27
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	w28, #0
	cbz	x0, L2178b4
	mov	x27, #0
L217890:
	ldr	w8, [x21, x27]
	rev	w8, w8
	add	w28, w8, w28
	add	x27, x27, #4
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x27, x0
	b.lo	L217890
L2178b4:
	mov	x0, x19
	mov	x27, x25
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	w8, #24932
	movk	w8, #26725, lsl #16
	cmp	w0, w8
	b.ne	L2178ec
	ldr	x0, [sp, #112]
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	w8, [sp, #108]
	add	w8, w8, w0
	str	w8, [sp, #20]
L2178ec:
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	rev	w8, w0
	str	w8, [sp, #204]
	add	x2, sp, #204
	ldr	x19, [sp, #48]
	mov	x0, x19
	mov	x1, x23
	mov	w3, #4
	bl	imp_objc_msgSend
	rev	w8, w28
	str	w8, [sp, #204]
	add	x2, sp, #204
	mov	x0, x19
	mov	x1, x23
	mov	w3, #4
	bl	imp_objc_msgSend
	ldr	x21, [sp, #112]
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	w8, [sp, #108]
	add	w8, w8, w0
	rev	w8, w8
	str	w8, [sp, #204]
	add	x2, sp, #204
	mov	x0, x19
	mov	x1, x23
	mov	w3, #4
	bl	imp_objc_msgSend
	ldr	x25, [sp, #120]
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	rev	w8, w0
	str	w8, [sp, #204]
	add	x2, sp, #204
	mov	x0, x19
	mov	x1, x23
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #96]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	add	x20, x20, #1
	ldr	x8, [sp, #88]
	cmp	x20, x8
	b.lo	L2177cc
	add	x2, sp, #128
	add	x3, sp, #208
	ldr	x0, [sp, #24]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #88]
	cbnz	x0, L21778c
	b	L2179f8
L2179e8:
	str	wzr, [sp, #20]
	adrp	x8, #2154496
	ldr	x8, [x8, #2416]  // sel appendData:
	str	x8, [sp, #96]
L2179f8:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	ldr	x1, [sp, #96]
	ldr	x2, [sp, #112]
	bl	imp_objc_msgSend
	ldr	w25, [sp, #20]
	cbz	w25, L217ab0
	mov	w20, #44986
	movk	w20, #45488, lsl #16
	ldr	x0, [sp, #48]
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #2154496
	ldr	x1, [x8, #2448]  // sel bytes
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2142208
	ldr	x23, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.lo	L217a8c
	mov	x24, #0
	mov	w21, #0
L217a60:
	ldr	w8, [x22, x24]
	rev	w8, w8
	add	w21, w8, w21
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	add	x8, x24, #8
	add	x24, x24, #4
	cmp	x8, x0
	b.ls	L217a60
	sub	w20, w20, w21
L217a8c:
	rev	w8, w20
	str	w8, [sp, #204]
	add	w2, w25, #8
	adrp	x8, #2166784
	ldr	x1, [x8, #1424]  // sel replaceBytesInRange:withBytes:
	add	x4, sp, #204
	mov	x0, x19
	mov	w3, #4
	bl	imp_objc_msgSend
L217ab0:
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1789952
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L217b04
	ldr	x0, [sp, #48]
	ldp	x29, x30, [sp, #432]
	ldp	x20, x19, [sp, #416]
	ldp	x22, x21, [sp, #400]
	ldp	x24, x23, [sp, #384]
	ldp	x26, x25, [sp, #368]
	ldp	x28, x27, [sp, #352]
	add	sp, sp, #448
	b	imp_objc_autoreleaseReturnValue
L217b04:
	bl	imp___stack_chk_fail

// @function 217b08   
sub_217b08:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #848
	adrp	x8, #1789952
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #2154496
	ldr	x1, [x8, #2448]  // sel bytes
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2142208
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #12
	b.lo	L217bbc
	ldr	w8, [x21]
	rev	w20, w8
	cmp	w20, #16, lsl #12
	mov	w8, #30053
	movk	w8, #29810, lsl #16
	ccmp	w20, w8, #4, ne
	mov	w8, #21583
	movk	w8, #20308, lsl #16
	ccmp	w20, w8, #4, ne
	b.ne	L217bbc
	ldrh	w8, [x21, #4]
	lsl	x8, x8, #48
	rev	x22, x8
	cmp	w22, #64
	b.hi	L217bbc
	mov	x24, x0
	mov	w8, #12
	bfi	w8, w22, #4, #16
	cmp	w8, w24
	b.le	L217c04
L217bbc:
	mov	x27, #0
L217bc0:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1789952
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L218264
	mov	x0, x27
	add	sp, sp, #848
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L217c04:
	cbz	w22, L217c5c
	add	x8, sp, #64
	orr	x8, x8, #0x4
	add	x9, x21, #27
	mov	x10, x22
L217c18:
	ldur	w11, [x9, #-15]
	rev	w11, w11
	ldur	w12, [x9, #-7]
	lsl	x12, x12, #32
	rev	x12, x12
	ldur	w13, [x9, #-3]
	lsl	x13, x13, #32
	rev	x13, x13
	stp	w11, w12, [x8, #-4]
	str	w13, [x8, #4]
	add	x11, x13, x12
	cmp	x11, x24
	b.hi	L217bbc
	add	x8, x8, #12
	add	x9, x9, #16
	subs	x10, x10, #1
	b.ne	L217c18
L217c5c:
	adrp	x2, #1638400
	add	x2, x2, #2271
	add	x0, sp, #64
	mov	x1, x22
	bl	sub_2174f8
	mov	x26, x0
	adrp	x2, #1638400
	add	x2, x2, #2256
	add	x0, sp, #64
	mov	x1, x22
	bl	sub_2174f8
	mov	x28, x0
	adrp	x2, #1638400
	add	x2, x2, #2251
	add	x0, sp, #64
	mov	x1, x22
	bl	sub_2174f8
	mov	x25, x0
	adrp	x2, #1638400
	add	x2, x2, #2246
	add	x0, sp, #64
	mov	x1, x22
	bl	sub_2174f8
	mov	x23, x0
	adrp	x2, #1638400
	add	x2, x2, #2261
	add	x0, sp, #64
	mov	x1, x22
	bl	sub_2174f8
	mov	x27, #0
	cbz	x26, L217bc0
	cbz	x28, L217bc0
	cbz	x25, L217bc0
	cbz	x23, L217bc0
	cbz	x0, L217bc0
	ldr	w8, [x25, #8]
	cmp	w8, #36
	b.lo	L217bbc
	ldr	w8, [x23, #8]
	cmp	w8, #54
	b.lo	L217bbc
	ldr	w8, [x0, #8]
	cmp	w8, #6
	b.lo	L217bbc
	mov	x27, #0
	ldr	w8, [x23, #4]
	add	x8, x21, x8
	ldrh	w8, [x8, #18]
	rev	w8, w8
	lsr	w8, w8, #16
	cbz	w8, L217bc0
	str	w8, [sp, #16]
	ldr	w8, [x25, #4]
	add	x8, x21, x8
	ldrh	w8, [x8, #34]
	lsl	x8, x8, #48
	rev	x13, x8
	ldr	w8, [x0, #4]
	add	x8, x21, x8
	ldrb	w10, [x8, #4]
	ldrb	w11, [x8, #5]
	mov	x12, x11
	bfi	w12, w10, #8, #8
	sub	w14, w13, #1
	cmp	w12, w14, uxth
	b.ls	L217bc0
	lsl	x8, x13, #2
	sub	w9, w12, w13
	add	x8, x8, w9, uxtw #1
	ldr	w9, [x28, #8]
	cmp	x8, x9
	b.hi	L217bbc
	stp	x14, x13, [sp, #32]
	stp	w11, w10, [sp, #8]
	mov	x27, x12
	mov	x0, x12
	mov	w1, #2
	bl	imp_calloc
	str	x0, [sp, #48]
	mov	x0, x27
	mov	w1, #2
	bl	imp_calloc
	ldr	x8, [sp, #48]
	cbz	x8, L217f40
	cbz	x0, L217f40
	mov	x8, #0
	ldr	w9, [x28, #4]
	add	x9, x21, x9
	ldp	x16, x15, [sp, #40]
	lsl	w10, w16, #2
	add	x10, x9, x10
	add	x11, x9, #2
	neg	w12, w16, lsl #1
	mov	x14, x27
	ldr	x17, [sp, #32]
L217dd8:
	cmp	x8, x17
	csel	w13, w8, w17, lo
	lsl	w13, w13, #2
	ldrh	w13, [x9, w13, uxtw]
	rev	w13, w13
	lsr	w13, w13, #16
	strh	w13, [x15, x8, lsl #1]
	add	x13, x10, w12, uxtw
	cmp	x8, x16
	csel	x13, x11, x13, lo
	ldrh	w13, [x13]
	rev	w13, w13
	lsr	w13, w13, #16
	strh	w13, [x0, x8, lsl #1]
	add	x8, x8, #1
	add	x11, x11, #4
	add	w12, w12, #2
	cmp	x14, x8
	b.ne	L217dd8
	str	x0, [sp, #40]
	str	wzr, [sp, #24]
	mov	x28, #0
L217e30:
	cmp	x28, #4
	b.hi	L217e48
	adr	x8, #1009424
	nop
	ldr	w3, [x8, x28, lsl #2]
	b	L217e60
L217e48:
	cmp	x28, #21
	mov	w8, #11
	movk	w8, #14, lsl #16
	mov	w9, #65019
	csel	x8, x9, x8, lo
	add	w3, w28, w8
L217e60:
	mov	x0, x21
	mov	x1, x24
	mov	x2, x26
	bl	sub_218268
	cmp	w0, #0
	ccmp	w0, w27, #2, ne
	b.hs	L217e9c
	ldr	x8, [sp, #48]
	ldrh	w8, [x8, w0, uxtw #1]
	cbz	w8, L217e9c
	mov	w8, w0
	ldr	x9, [sp, #48]
	strh	wzr, [x9, x8, lsl #1]
	mov	w8, #1
	str	w8, [sp, #24]
L217e9c:
	add	x28, x28, #1
	cmp	x28, #117
	b.ne	L217e30
	mov	w8, #0
	ldr	w9, [sp, #16]
	lsr	w10, w9, #1
	str	w10, [sp, #32]
	ucvtf	d0, w9
	nop
	ldr	d1, #297112
	fmul	d0, d0, d1
	fcvtas	x9, d0
	str	x9, [sp, #16]
L217ed0:
	mov	x28, x8
	cmp	w8, #0
	mov	w8, #160
	mov	w9, #32
	csel	w3, w9, w8, eq
	mov	x0, x21
	mov	x1, x24
	mov	x2, x26
	bl	sub_218268
	cmp	w0, #0
	ccmp	w0, w27, #2, ne
	b.hs	L217f14
	ldr	x8, [sp, #48]
	ldrh	w8, [x8, w0, uxtw #1]
	ldr	w9, [sp, #32]
	cmp	w9, w8
	b.lo	L217f20
L217f14:
	mov	w8, #1
	cbz	w28, L217ed0
	b	L217f54
L217f20:
	ldr	x8, [sp, #48]
	ldr	x9, [sp, #16]
	strh	w9, [x8, w0, uxtw #1]
	mov	w8, #1
	str	w8, [sp, #24]
	mov	w8, #1
	cbz	w28, L217ed0
	b	L217f5c
L217f40:
	mov	x20, x0
	ldr	x0, [sp, #48]
	bl	imp_free
	mov	x0, x20
	b	L21825c
L217f54:
	ldr	w8, [sp, #24]
	tbz	w8, #0, L218250
L217f5c:
	adrp	x8, #2166784
	ldr	x0, [x8, #3944]
	str	x27, [sp, #24]
	lsl	w2, w27, #2
	nop
	ldr	x1, [x8, #1416]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	mov	x28, #0
	adrp	x8, #2154496
	ldr	x26, [x8, #2408]  // sel appendBytes:length:
	ldr	x24, [sp, #48]
	mov	x27, x0
L217f98:
	ldrh	w8, [x24, x28, lsl #1]
	rev	w8, w8
	lsr	w8, w8, #16
	strh	w8, [sp, #62]
	add	x2, sp, #62
	mov	x0, x27
	mov	x1, x26
	mov	w3, #2
	bl	imp_objc_msgSend
	ldr	x8, [sp, #40]
	ldrh	w8, [x8, x28, lsl #1]
	rev	w8, w8
	lsr	w8, w8, #16
	strh	w8, [sp, #62]
	add	x2, sp, #62
	mov	x0, x27
	mov	x1, x26
	mov	w3, #2
	bl	imp_objc_msgSend
	add	x28, x28, #1
	ldr	x8, [sp, #24]
	cmp	x8, x28
	b.ne	L217f98
	mov	x0, x24
	bl	imp_free
	ldr	x0, [sp, #40]
	bl	imp_free
	adrp	x26, #2162688
	ldr	x0, [x26, #3944]
	ldp	w8, w3, [x25, #4]
	add	x2, x21, x8
	adrp	x8, #2146304
	ldr	x24, [x8, #376]  // sel dataWithBytes:length:
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	adrp	x8, #2150400
	ldr	x25, [x8, #2392]  // sel mutableBytes
	str	x0, [sp, #24]
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	w8, [sp, #12]
	strb	w8, [x0, #34]
	ldr	w8, [sp, #8]
	strb	w8, [x0, #35]
	ldr	x0, [x26, #3944]
	ldp	w8, w3, [x23, #4]
	add	x2, x21, x8
	str	x24, [sp, #40]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	str	x0, [sp, #16]
	mov	x1, x25
	bl	imp_objc_msgSend
	str	wzr, [x0, #8]
	adrp	x8, #2162688
	ldr	x0, [x8, #2912]
	adrp	x8, #2142208
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	adrp	x8, #2150400
	ldr	x24, [x8, #448]  // sel numberWithUnsignedInt:
	adrp	x8, #2142208
	ldr	x25, [x8, #656]  // sel setObject:forKeyedSubscript:
	cbz	w22, L218148
	add	x26, sp, #64
	mov	w28, #18759
	movk	w28, #17491, lsl #16
L2180c8:
	ldr	w8, [x26]
	cmp	w8, w28
	b.eq	L21813c
	adrp	x8, #2162688
	ldr	x0, [x8, #2888]
	ldp	w8, w3, [x26, #4]
	add	x2, x21, x8
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2162688
	ldr	x0, [x8, #2576]
	ldr	w2, [x26]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [sp, #48]
	mov	x1, x25
	mov	x2, x23
	mov	x3, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L21813c:
	add	x26, x26, #12
	subs	x22, x22, #1
	b.ne	L2180c8
L218148:
	adrp	x27, #2162688
	ldr	x0, [x27, #2576]
	mov	x23, x24
	mov	x1, x24
	mov	w2, #29816
	movk	w2, #26733, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x24, [sp, #48]
	mov	x0, x24
	mov	x1, x25
	ldr	x26, [sp, #32]
	mov	x2, x26
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #25953
	movk	w2, #26728, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	mov	x1, x25
	ldr	x22, [sp, #24]
	mov	x2, x22
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #24932
	movk	w2, #26725, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	mov	x1, x25
	ldr	x23, [sp, #16]
	mov	x2, x23
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x20
	bl	sub_217544
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	b	L217bc0
L218250:
	ldr	x0, [sp, #48]
	bl	imp_free
	ldr	x0, [sp, #40]
L21825c:
	bl	imp_free
	b	L217bbc
L218264:
	bl	imp___stack_chk_fail

// @function 218268   
sub_218268:
	cbz	x2, L2184a8
	ldr	w8, [x2, #4]
	add	w9, w8, #4
	cmp	x9, x1
	b.hi	L2184a8
	add	x9, x0, x8
	ldrh	w10, [x9, #2]
	lsl	x10, x10, #48
	rev	x15, x10
	cbz	w15, L2184a8
	mov	x12, #0
	mov	w11, #0
	mov	w10, #0
	ldrsw	x13, [x2, #8]
	add	x14, x8, #16
	lsl	x15, x15, #3
L2182a8:
	add	x16, x12, #12
	cmp	x16, x13
	b.gt	L21833c
	add	x0, x9, x12
	ldr	w16, [x0, #8]
	lsl	x16, x16, #32
	rev	x16, x16
	add	x17, x14, x16
	cmp	x17, x1
	b.hi	L218330
	ldrh	w17, [x0, #4]
	rev	w17, w17
	lsr	w17, w17, #16
	ldrh	w0, [x0, #6]
	rev	w0, w0
	lsr	w0, w0, #16
	ldrh	w2, [x9, x16]
	lsl	w2, w2, #16
	rev	w2, w2
	cmp	w2, #4
	b.eq	L21831c
	cmp	w2, #12
	b.ne	L218330
	cmp	w0, #10
	ccmp	w17, #3, #0, eq
	ccmp	w17, #0, #4, ne
	ccmp	w11, #0, #0, eq
	csel	w11, w16, w11, eq
	b	L218330
L21831c:
	cmp	w0, #1
	ccmp	w17, #3, #0, eq
	ccmp	w17, #0, #4, ne
	ccmp	w10, #0, #0, eq
	csel	w10, w16, w10, eq
L218330:
	add	x12, x12, #8
	cmp	x15, x12
	b.ne	L2182a8
L21833c:
	cbz	w11, L2183ac
	add	x10, x9, w11, uxtw
	ldr	w9, [x10, #12]
	lsl	x9, x9, #32
	rev	x12, x9
	add	x9, x12, x12, lsl #1
	add	x8, x8, w11, uxtw
	add	x8, x8, x9, lsl #2
	add	x8, x8, #16
	cmp	x8, x1
	ccmp	w12, #0, #4, ls
	b.eq	L2184a8
	mov	x8, #0
	lsl	x9, x9, #2
	add	x10, x10, #16
L218378:
	and	x11, x8, #0xfffffffc
	add	x11, x10, x11
	ldp	w12, w13, [x11]
	rev	w12, w12
	rev	w13, w13
	cmp	w12, w3
	ccmp	w13, w3, #0, ls
	b.hs	L218434
	mov	w0, #0
	add	x8, x8, #12
	cmp	x9, x8
	b.ne	L218378
L2183a8:
	ret
L2183ac:
	mov	w0, #0
	lsr	w11, w3, #16
	cbnz	w11, L2183a8
	cbz	w10, L2183a8
	add	x9, x9, w10, uxtw
	ldrh	w11, [x9, #2]
	lsl	x11, x11, #48
	rev	x11, x11
	add	x8, x8, w10, uxtw
	add	x8, x8, x11
	cmp	x8, x1
	b.hi	L2184a8
	ldrh	w8, [x9, #6]
	lsl	x8, x8, #48
	rev	x10, x8
	lsl	w8, w10, #2
	add	w8, w8, #16
	cmp	w8, w11
	b.hi	L2184a8
	lsr	x12, x10, #1
	cbz	w12, L2184a8
	mov	x8, #0
	lsl	x12, x12, #1
L218408:
	add	x13, x9, x8
	ldrh	w13, [x13, #14]
	lsl	w13, w13, #16
	rev	w13, w13
	cmp	w13, w3
	b.hs	L218448
	mov	w0, #0
	add	x8, x8, #2
	cmp	x12, x8
	b.ne	L218408
	b	L2183a8
L218434:
	ldr	w8, [x11, #8]
	rev	w8, w8
	sub	w9, w3, w12
	add	w0, w9, w8
	ret
L218448:
	add	x14, x9, #16
	add	x12, x14, x10
	ldrh	w12, [x12, x8]
	lsl	w12, w12, #16
	rev	w13, w12
	cmp	w13, w3
	b.hi	L2184a8
	add	x12, x14, w10, uxtw #1
	ldrh	w12, [x12, x8]
	rev	w12, w12
	lsr	w12, w12, #16
	add	x10, x10, w10, uxtw #1
	add	x14, x14, x10
	ldrh	w14, [x14, x8]
	lsl	w14, w14, #16
	rev	w14, w14
	cbz	w14, L2184b0
	sub	w13, w14, w13, lsl #1
	add	w10, w10, w3, lsl #1
	add	x10, x13, x10
	add	x8, x10, x8
	add	w10, w8, #18
	cmp	w10, w11
	b.ls	L2184b8
L2184a8:
	mov	w0, #0
	ret
L2184b0:
	add	w8, w12, w3
	b	L2184d4
L2184b8:
	add	x8, x8, #16
	ldrh	w8, [x9, w8, uxtw]
	rev	w8, w8
	lsr	w9, w8, #16
	add	w8, w12, w8, lsr #16
	cmp	w9, #0
	csel	w8, wzr, w8, eq
L2184d4:
	and	w0, w8, #0xffff
	ret

// @function 2184dc   
sub_2184dc:
	b	sub_2184e0

// @function 2184e0   
sub_2184e0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2162688
	ldr	x0, [x8, #2568]
	adrp	x8, #2138112
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2138112
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1957888  // str "badges.serverURL"
	add	x2, x2, #1600
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2162688
	ldr	x0, [x8, #2632]
	adrp	x8, #2138112
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2138112
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L21859c
	adrp	x8, #2138112
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L21859c
	adrp	x8, #2142208
	ldr	x1, [x8, #616]  // sel containsString:
	adrp	x2, #1961984  // str ".workers.dev"
	add	x2, x2, #1312
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x8, x0
	mov	x0, x19
	cbz	w8, L2185a8
L21859c:
	adrp	x8, #1863680
	nop
	ldr	x0, [x8, #176]
L2185a8:
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2142208
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #1896448  // str "https://"
	add	x2, x2, #1760
	bl	imp_objc_msgSend
	cbz	w0, L2185f4
	adrp	x8, #2154496
	ldr	x1, [x8, #2752]  // sel rangeOfString:options:
	adrp	x2, #2023424  // str "/"
	add	x2, x2, #992
	mov	x0, x20
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x0, x8
	ccmp	x0, #9, #0, ne
	b.hs	L2185fc
L2185f4:
	mov	x21, #0
	b	L21861c
L2185fc:
	mov	x2, x0
	adrp	x8, #2142208
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
L21861c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 218640   
sub_218640:
	adrp	x8, #4395008
	ldrb	w0, [x8, #112]
	ret

// @function 21864c   
sub_21864c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x0, #2023424  // str "/me.json"
	add	x0, x0, #288
	adrp	x1, #1875968
	add	x1, x1, #880
	bl	sub_218680
	adrp	x0, #2023424  // str "/rec.json"
	add	x0, x0, #320
	adrp	x1, #1875968
	add	x1, x1, #912
	ldp	x29, x30, [sp], #16
	b	sub_218680

// @function 218680   
sub_218680:
	sub	sp, sp, #160
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	bl	sub_2184e0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L21885c
	adrp	x8, #2162688
	ldr	x22, [x8, #2632]
	nop
	ldr	x0, [x8, #2872]
	adrp	x8, #2142208
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2142208
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	fmov	d1, #20.00000000
	fdiv	d0, d0, d1
	fcvtzs	x8, d0
	adrp	x9, #2142208
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	stp	x19, x8, [sp, #8]
	str	x21, [sp]
	adrp	x2, #2023424  // str "%@%@?t=%lld"
	add	x2, x2, #1024
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2162688
	ldr	x23, [x8, #3408]
	nop
	ldr	x0, [x8, #2792]
	adrp	x8, #2138112
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2146304
	ldr	x1, [x8, #336]  // sel requestWithURL:cachePolicy:timeoutInterval:
	fmov	d0, #15.00000000
	mov	x0, x23
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2162688
	ldr	x0, [x8, #2800]
	adrp	x8, #2138112
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1785856
	ldr	x8, [x8, #768]
	str	x8, [sp, #32]
	nop
	ldr	d0, #294520
	str	d0, [sp, #40]
	adr	x8, #31572
	nop
	adrp	x9, #1875968
	add	x9, x9, #1360
	stp	x8, x9, [sp, #48]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #64]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #72]
	adrp	x8, #2142208
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	add	x3, sp, #32
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2138112
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L21885c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	add	sp, sp, #160
	ret

// @function 218890   
sub_218890:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x23, #4395008
	ldr	x21, [x23, #120]
	cbz	x21, L2188dc
	adrp	x8, #2162688
	ldr	x1, [x8, #1432]  // sel isEqualToDictionary:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2189bc
	ldr	x21, [x23, #120]
L2188dc:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [x23, #120]
	mov	x0, x21
	bl	imp_objc_release
	adrp	x0, #4395008
	add	x0, x0, #128
	mov	x1, x20
	bl	imp_objc_storeStrong
	adrp	x8, #2162688
	ldr	x0, [x8, #2568]
	adrp	x8, #2138112
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2142208
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	adrp	x3, #1945600  // str "social.meCache"
	add	x3, x3, #2176
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2162688
	ldr	x0, [x8, #2928]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2154496
	ldr	x1, [x8, #2216]  // sel indexHandlesFrom:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2162688
	ldr	x0, [x8, #2616]
	adrp	x8, #2138112
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2146304
	ldr	x1, [x8, #224]  // sel postNotificationName:object:
	adrp	x2, #1904640  // str "CLDSocialChanged"
	add	x2, x2, #3232
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L2189bc:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 2189d4   
sub_2189d4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x1
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4395008
	ldr	x0, [x8, #136]
	cbz	x0, L218a28
	adrp	x8, #2162688
	ldr	x1, [x8, #1432]  // sel isEqualToDictionary:
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L218a28
	adrp	x8, #4395008
	ldr	x0, [x8, #144]
	adrp	x8, #2138112
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L218adc
L218a28:
	adrp	x0, #4395008
	add	x0, x0, #136
	mov	x1, x20
	bl	imp_objc_storeStrong
	mov	x0, x19
	bl	sub_218aec
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4395008
	ldr	x8, [x9, #152]
	str	x0, [x9, #152]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2162688
	ldr	x0, [x8, #2568]
	adrp	x8, #2138112
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2142208
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	adrp	x3, #2023424  // str "social.recCache"
	add	x3, x3, #352
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2162688
	ldr	x0, [x8, #2616]
	adrp	x8, #2138112
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2146304
	ldr	x1, [x8, #224]  // sel postNotificationName:object:
	adrp	x2, #1904640  // str "CLDSocialChanged"
	add	x2, x2, #3232
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L218adc:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 218aec   
sub_218aec:
	sub	sp, sp, #384
	stp	d9, d8, [sp, #272]
	stp	x28, x27, [sp, #288]
	stp	x26, x25, [sp, #304]
	stp	x24, x23, [sp, #320]
	stp	x22, x21, [sp, #336]
	stp	x20, x19, [sp, #352]
	stp	x29, x30, [sp, #368]
	add	x29, sp, #368
	adrp	x8, #1785856
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x21, #4395008
	ldr	x0, [x21, #144]
	adrp	x8, #2138112
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L218b68
	adrp	x8, #2142208
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x19, x0
	str	x20, [sp]
	cbz	x0, L218b78
	mov	x0, x19
	bl	imp_objc_retain
	b	L218b94
L218b68:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	b	L218df0
L218b78:
	adrp	x8, #2162688
	ldr	x0, [x8, #2912]
	adrp	x8, #2142208
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L218b94:
	str	x0, [sp, #24]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2162688
	ldr	x0, [x8, #2872]
	adrp	x8, #2142208
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2142208
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	ldr	x0, [x21, #144]
	adrp	x8, #2142208
	ldr	x1, [x8, #3728]  // sel allKeys
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2138112
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #128
	str	x0, [sp, #48]
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L218dd4
	mov	x23, x0
	ldr	x8, [sp, #80]
	ldr	x27, [x8]
L218c2c:
	mov	x19, #0
	adrp	x8, #2142208
	ldr	x24, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #2138112
	ldr	x25, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2142208
	ldr	x26, [x8, #648]  // sel doubleValue
	nop
	ldr	x8, [x8, #3832]
	stp	x8, x24, [sp, #32]
	adrp	x8, #2142208
	ldr	x8, [x8, #656]  // sel setObject:forKeyedSubscript:
	str	x8, [sp, #16]
	adrp	x8, #2142208
	ldr	x8, [x8, #1048]  // sel removeObjectForKey:
	str	x8, [sp, #56]
L218c6c:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L218c84
	ldr	x0, [sp, #48]
	bl	imp_objc_enumerationMutation
L218c84:
	ldr	x8, [sp, #72]
	ldr	x20, [x8, x19, lsl #3]
	ldr	x0, [x21, #144]
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x28
	bl	imp_objc_release
	fcmp	d9, d8
	b.pl	L218cf0
	ldr	x0, [x21, #144]
	ldr	x1, [sp, #56]
	mov	x2, x20
	bl	imp_objc_msgSend
	b	L218da0
L218cf0:
	mov	x24, x23
	mov	x23, x27
	mov	x27, x21
	mov	x0, x22
	mov	x1, x25
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2162688
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	cmp	x28, x21
	b.eq	L218d80
	mov	x0, x22
	mov	x1, x25
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldp	x1, x0, [sp, #16]
	mov	x2, x21
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	L218d90
L218d80:
	ldr	x0, [sp, #24]
	ldr	x1, [sp, #56]
	mov	x2, x20
	bl	imp_objc_msgSend
L218d90:
	mov	x21, x27
	mov	x27, x23
	mov	x23, x24
	ldr	x24, [sp, #40]
L218da0:
	mov	x0, x22
	bl	imp_objc_release
	add	x19, x19, #1
	cmp	x19, x23
	b.lo	L218c6c
	add	x2, sp, #64
	add	x3, sp, #128
	ldr	x0, [sp, #48]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L218c2c
L218dd4:
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	ldr	x20, [sp]
L218df0:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1785856
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L218e38
	mov	x0, x19
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	ldp	d9, d8, [sp, #272]
	add	sp, sp, #384
	b	imp_objc_autoreleaseReturnValue
L218e38:
	bl	imp___stack_chk_fail

// @function 218e3c   
sub_218e3c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4395008
	ldr	x8, [x8, #192]
	cmn	x8, #1
	b.ne	L218e90
	cbz	x19, L218ea8
L218e68:
	adrp	x8, #4395008
	ldr	x0, [x8, #128]
	adrp	x8, #2142208
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L218eac
L218e90:
	adrp	x0, #4395008
	add	x0, x0, #192
	adrp	x1, #1875968
	add	x1, x1, #1408
	bl	imp_dispatch_once
	cbnz	x19, L218e68
L218ea8:
	mov	x20, #0
L218eac:
	adrp	x8, #2162688
	ldr	x0, [x8, #2584]
	adrp	x8, #2138112
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2138112
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x20, xzr, ne
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 218f08   
sub_218f08:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4395008
	ldr	x8, [x8, #192]
	cmn	x8, #1
	b.ne	L218f5c
	cbz	x19, L218f74
L218f34:
	adrp	x8, #4395008
	ldr	x0, [x8, #152]
	adrp	x8, #2142208
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L218f78
L218f5c:
	adrp	x0, #4395008
	add	x0, x0, #192
	adrp	x1, #1875968
	add	x1, x1, #1408
	bl	imp_dispatch_once
	cbnz	x19, L218f34
L218f74:
	mov	x20, #0
L218f78:
	adrp	x8, #2162688
	ldr	x0, [x8, #2584]
	adrp	x8, #2138112
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2138112
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x20, xzr, ne
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 218fd4   
sub_218fd4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4395008
	ldr	x8, [x8, #192]
	cmn	x8, #1
	b.ne	L219044
L218ff0:
	adrp	x8, #4395008
	ldr	x0, [x8, #152]
	adrp	x8, #2142208
	ldr	x1, [x8, #3728]  // sel allKeys
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1781760
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L219044:
	adrp	x0, #4390912
	add	x0, x0, #192
	adrp	x1, #1871872
	add	x1, x1, #1408
	bl	imp_dispatch_once
	b	L218ff0

// @function 21905c   
sub_21905c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_218e3c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L219090
	mov	w21, #1
	b	L2190ac
L219090:
	mov	x0, x19
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w21, ne
	bl	imp_objc_release
L2190ac:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 2190d0   
sub_2190d0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_2184e0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L219140
	adrp	x8, #2138112
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2019328  // str "/img/"
	add	x2, x2, #384
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L219140
	adrp	x8, #2134016
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_autorelease
	mov	x21, x0
	b	L219144
L219140:
	mov	x21, #0
L219144:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 219168   
sub_219168:
	adrp	x8, #4390912
	ldrb	w0, [x8, #160]
	ret

// @function 219174   
sub_219174:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2158592
	ldr	x0, [x8, #2928]
	adrp	x8, #2134016
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2138112
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L2191e0
	mov	x0, x19
	bl	sub_2191fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_autorelease
	mov	x20, x0
	b	L2191e4
L2191e0:
	mov	x20, #0
L2191e4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 2191fc   
sub_2191fc:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	adrp	x8, #1781760
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #1929216  // str "social.secret."
	add	x0, x0, #2176
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x27, #2158592
	ldr	x0, [x27, #2568]
	adrp	x8, #2134016
	ldr	x22, [x8, #2720]  // sel shared
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	sub_220704
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2138112
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2158592
	ldr	x0, [x8, #2576]
	adrp	x8, #2134016
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1781760
	ldr	x8, [x8, #1296]
	ldr	x3, [x8]
	adrp	x8, #2138112
	ldr	x25, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x24
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1781760
	ldr	x8, [x8, #1280]
	ldr	x2, [x8]
	adrp	x8, #1781760
	ldr	x8, [x8, #1272]
	ldr	x3, [x8]
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	str	xzr, [sp, #16]
	add	x1, sp, #16
	mov	x0, x24
	bl	imp_SecItemCopyMatching
	mov	x23, #0
	adrp	x28, #2158592
	cbnz	w0, L2193b0
	ldr	x25, [sp, #16]
	cbz	x25, L2193b0
	ldr	x0, [x28, #2632]
	bl	imp_objc_alloc
	adrp	x8, #2138112
	ldr	x1, [x8, #408]  // sel initWithData:encoding:
	mov	x2, x25
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cmp	x0, #15
	csel	x0, x26, xzr, hi
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L2193b0:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x28, #2632]
	adrp	x8, #2134016
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L219424
	adrp	x8, #2134016
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cmp	x0, #16
	b.lo	L219424
	adrp	x8, #2134016
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L21941c
	mov	x0, x19
	mov	x1, x21
	bl	sub_2197ac
L21941c:
	mov	x0, x21
	b	L219460
L219424:
	cbz	x23, L21946c
	ldr	x0, [x27, #2568]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x23
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
L219460:
	bl	imp_objc_retain
	mov	x24, x0
	b	L219518
L21946c:
	add	x28, sp, #16
	add	x0, sp, #16
	mov	w1, #24
	bl	imp_arc4random_buf
	adrp	x8, #2158592
	ldr	x0, [x8, #2880]
	adrp	x8, #2138112
	ldr	x1, [x8, #384]  // sel string
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x27, #0
	adrp	x8, #2138112
	ldr	x25, [x8, #424]  // sel appendFormat:
	adrp	x26, #1966080  // str "%02x"
	add	x26, x26, #3648
L2194b0:
	ldrb	w8, [x28, x27]
	str	x8, [sp]
	mov	x0, x24
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	add	x27, x27, #1
	cmp	x27, #24
	b.ne	L2194b0
	adrp	x8, #2158592
	ldr	x0, [x8, #2568]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x24
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x24
	bl	sub_2197ac
L219518:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #1781760
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L219574
	mov	x0, x24
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	b	imp_objc_autoreleaseReturnValue
L219574:
	bl	imp___stack_chk_fail

// @function 219578   
sub_219578:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x0
	adrp	x8, #2158592
	ldr	x19, [x8, #2928]
	adrp	x8, #2134016
	ldr	x20, [x8, #2720]  // sel shared
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2138112
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x25, #2158592
	ldr	x0, [x25, #2736]
	adrp	x8, #2134016
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2138112
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	x19, L21968c
	adrp	x8, #2134016
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #16
	b.lo	L21968c
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #200
	b.ls	L2196bc
L21968c:
	mov	w20, #0
L219690:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret
L2196bc:
	ldr	x0, [x25, #2736]
	adrp	x8, #2142208
	ldr	x1, [x8, #176]  // sel characterSetWithCharactersInString:
	adrp	x2, #2019328  // str "0123456789abcdef"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #3888]  // sel invertedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2142208
	ldr	x1, [x8, #592]  // sel rangeOfCharacterFromSet:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x0, x8
	b.ne	L21979c
	adrp	x8, #2158592
	ldr	x0, [x8, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #1929216  // str "social.secret."
	add	x0, x0, #2176
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x0, x20
	mov	x2, x21
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	sub_2197ac
	mov	w20, #1
	b	L2197a0
L21979c:
	mov	w20, #0
L2197a0:
	mov	x0, x22
	bl	imp_objc_release
	b	L219690

// @function 2197ac   
sub_2197ac:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	bl	sub_220704
	bl	imp_SecItemDelete
	mov	x0, x20
	bl	sub_220704
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2138112
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2146304
	ldr	x1, [x8, #2440]  // sel dataUsingEncoding:
	mov	x0, x19
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1781760
	ldr	x8, [x8, #1304]
	ldr	x3, [x8]
	adrp	x8, #2138112
	ldr	x21, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1781760
	ldr	x8, [x8, #1176]
	ldr	x2, [x8]
	adrp	x8, #1781760
	ldr	x8, [x8, #1168]
	ldr	x3, [x8]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, #0
	bl	imp_SecItemAdd
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 2198b4   
sub_2198b4:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x8, #1781760
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x23, #2158592
	ldr	x0, [x23, #2928]
	adrp	x8, #2134016
	ldr	x22, [x8, #2720]  // sel shared
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2138112
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, L219a30
	adrp	x8, #2019328  // str "secret"
	add	x8, x8, #448
	str	x8, [sp, #8]
	mov	x0, x20
	bl	sub_2191fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1888256  // str "name"
	add	x8, x8, #1792
	stp	x8, x0, [sp, #16]
	ldr	x0, [x23, #2928]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2138112
	ldr	x1, [x8, #3504]  // sel currentUsername
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1875968  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x8, x8, x0, eq
	str	x8, [sp, #32]
	adrp	x8, #2158592
	ldr	x0, [x8, #2584]
	adrp	x8, #2134016
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #24
	add	x3, sp, #8
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2134016
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2019328  // str "/rebind/"
	add	x0, x0, #480
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #1880064  // str "POST"
	add	x0, x0, #2144
	mov	x1, x21
	mov	x2, x24
	mov	x3, #0
	mov	x4, x19
	bl	sub_219aac
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	b	L219a64
L219a30:
	cbz	x19, L219a68
	adrp	x0, #1933312  // str "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0432\u043e\u0439\u0434\u0438 \u0432 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 TikTok."
	add	x0, x0, #608
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	w1, #0
	mov	x2, x21
	blr	x8
	mov	x0, x21
L219a64:
	bl	imp_objc_release
L219a68:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #1781760
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L219aa8
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret
L219aa8:
	bl	imp___stack_chk_fail

// @function 219aac   
sub_219aac:
	sub	sp, sp, #192
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x23, x4
	mov	x22, x3
	mov	x21, x2
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	bl	sub_2184e0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L219cc4
	adrp	x8, #2158592
	ldr	x25, [x8, #2952]
	nop
	ldr	x27, [x8, #2792]
	adrp	x8, #2134016
	ldr	x26, [x8, #3912]  // sel stringByAppendingString:
	mov	x0, x24
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2138112
	ldr	x1, [x8, #760]  // sel requestWithURL:
	mov	x0, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2138112
	ldr	x1, [x8, #768]  // sel setHTTPMethod:
	mov	x0, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2138112
	ldr	x28, [x8, #784]  // sel setValue:forHTTPHeaderField:
	adrp	x2, #1880064  // str "application/json"
	add	x2, x2, #2176
	adrp	x3, #1880064  // str "Content-Type"
	add	x3, x3, #2208
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	adrp	x8, #2134016
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	x0, L219c38
	adrp	x0, #1957888  // str "Bearer "
	add	x0, x0, #1056
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x3, #1957888  // str "Authorization"
	add	x3, x3, #1088
	mov	x0, x25
	mov	x1, x28
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
L219c38:
	adrp	x8, #2138112
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2019328  // str "/me/"
	add	x2, x2, #576
	mov	x0, x20
	bl	imp_objc_msgSend
	stp	x22, x19, [sp, #8]
	str	x23, [sp]
	cbz	w0, L219ce4
	adrp	x8, #2138112
	ldr	x1, [x8, #544]  // sel substringFromIndex:
	mov	x0, x20
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x23, x21
	cbz	x0, L219cf4
	mov	x0, x26
	bl	sub_220f7c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L219ec0
	adrp	x3, #1896448  // str "x-skytok-verify"
	add	x3, x3, #3136
	mov	x0, x25
	mov	x1, x28
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x21, x26
	mov	x22, x27
	cbnz	x23, L219d04
	b	L219d4c
L219cc4:
	cbz	x23, L219e70
	ldr	x8, [x23, #16]
	adrp	x2, #1880064  // str "no server"
	add	x2, x2, #1856
	mov	x0, x23
	mov	w1, #0
	blr	x8
	b	L219e70
L219ce4:
	mov	x23, x21
	mov	x21, #0
	mov	x26, #0
	b	L219cf8
L219cf4:
	mov	x21, #0
L219cf8:
	mov	x22, #0
	mov	x27, #0
	cbz	x23, L219d4c
L219d04:
	adrp	x8, #2158592
	ldr	x0, [x8, #2960]
	adrp	x8, #2138112
	ldr	x1, [x8, #792]  // sel dataWithJSONObject:options:error:
	mov	x2, x23
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2138112
	ldr	x1, [x8, #800]  // sel setHTTPBody:
	mov	x0, x25
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
L219d4c:
	adrp	x8, #2158592
	ldr	x0, [x8, #2800]
	adrp	x8, #2134016
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #1781760
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	nop
	ldr	d0, #288964
	str	d0, [sp, #32]
	adr	x8, #27236
	nop
	adrp	x9, #1871872
	add	x9, x9, #1488
	stp	x8, x9, [sp, #40]
	ldr	x19, [sp, #16]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #56]
	mov	x0, x20
	bl	imp_objc_retain
	stp	x0, x21, [sp, #64]
	str	x22, [sp, #80]
	ldr	x22, [sp]
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #88]
	adrp	x8, #2138112
	ldr	x21, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_retain
	mov	x26, x0
	add	x3, sp, #24
	mov	x0, x28
	mov	x1, x21
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x21, x23
	mov	x23, x22
	ldr	x22, [sp, #8]
L219e70:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	add	sp, sp, #192
	ret
L219ec0:
	mov	x22, #0
	mov	x21, x26
	cbnz	x23, L219d04
	b	L219d4c

// @function 219ed0   
sub_219ed0:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x20, x1
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #2158592
	ldr	x0, [x8, #2928]
	adrp	x8, #2134016
	ldr	x22, [x8, #2720]  // sel shared
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2138112
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x21, L219fa0
	adrp	x8, #4390912
	strb	wzr, [x8, #112]
	mov	x0, x21
	bl	sub_220f7c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x20, #2158592
	adrp	x28, #2158592
	str	x24, [sp, #16]
	cbz	x0, L219fc0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2134016
	ldr	x24, [x8, #2800]  // sel objectForKey:
	nop
	ldr	x25, [x8, #2928]
	nop
	ldr	x26, [x8, #2936]
	b	L21a058
L219fa0:
	cbz	x24, L21a1d0
	ldr	x8, [x24, #16]
	adrp	x2, #2019328  // str "not logged in"
	add	x2, x2, #512
	mov	x0, x24
	mov	w1, #0
	blr	x8
	b	L21a1d0
L219fc0:
	str	x27, [sp, #8]
	ldr	x0, [x20, #2568]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2134016
	ldr	x24, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1953792  // str "badges.ghToken"
	add	x2, x2, #1792
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x8, x28
	mov	x28, x0
	ldr	x0, [x8, #2632]
	adrp	x8, #2129920
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2129920
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	tbz	w19, #0, L21a208
	ldr	x27, [sp, #8]
	adrp	x28, #2154496
L21a058:
	adrp	x8, #2134016
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	sub_2191fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #2015232  // str "secret"
	add	x3, x3, #448
	mov	x0, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x20, #2568]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x2, #1949696  // str "badges.ghToken"
	add	x2, x2, #1792
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x28, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L21a10c
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, #0
L21a10c:
	adrp	x8, #2129920
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2015232  // str "/me/"
	add	x0, x0, #576
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1777664
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	nop
	ldr	d0, #288000
	str	d0, [sp, #32]
	adr	x8, #264
	nop
	adrp	x9, #1867776
	add	x9, x9, #944
	stp	x8, x9, [sp, #40]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #56]
	mov	x0, x27
	bl	imp_objc_retain
	str	x0, [sp, #64]
	ldr	x24, [sp, #16]
	mov	x0, x24
	bl	imp_objc_retain
	str	x0, [sp, #72]
	adrp	x0, #1953792  // str "PUT"
	add	x0, x0, #992
	add	x4, sp, #24
	mov	x1, x19
	mov	x2, x23
	mov	x3, x22
	bl	sub_219aac
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
L21a1cc:
	bl	imp_objc_release
L21a1d0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	add	sp, sp, #176
	ret
L21a208:
	mov	w8, #1
	adrp	x9, #4386816
	strb	w8, [x9, #112]
	ldp	x27, x24, [sp, #8]
	cbz	x24, L21a1d0
	adrp	x0, #2015232  // str "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438 \u0430\u043a\u043a\u0430\u0443\u043d\u0442."
	add	x0, x0, #544
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [x24, #16]
	mov	x0, x24
	mov	w1, #0
	mov	x2, x19
	blr	x8
	mov	x0, x19
	b	L21a1cc

// @function 21a250   
sub_21a250:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	cbz	w19, L21a46c
	adrp	x8, #4386816
	ldr	x8, [x8, #192]
	cmn	x8, #1
	b.ne	L21a4a4
L21a294:
	adrp	x8, #4386816
	ldr	x0, [x8, #128]
	adrp	x8, #2134016
	ldr	x23, [x8, #680]  // sel mutableCopy
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	cbz	x0, L21a2c0
	mov	x0, x24
	bl	imp_objc_retain
	b	L21a2dc
L21a2c0:
	adrp	x8, #2154496
	ldr	x0, [x8, #2912]
	adrp	x8, #2134016
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L21a2dc:
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	ldr	x2, [x21, #32]
	adrp	x8, #2134016
	ldr	x25, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2154496
	ldr	x0, [x8, #2584]
	adrp	x8, #2129920
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2129920
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L21a36c
	ldr	x2, [x21, #32]
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	b	L21a38c
L21a36c:
	adrp	x8, #2154496
	ldr	x0, [x8, #2912]
	adrp	x8, #2134016
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
L21a38c:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x24, [x21, #40]
	adrp	x8, #1777664
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	nop
	ldr	d0, #287560
	adr	x8, #272
	nop
	adrp	x9, #1855488
	add	x9, x9, #280
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x23, [sp, #40]
	adrp	x8, #2146304
	ldr	x25, [x8, #2040]  // sel enumerateKeysAndObjectsUsingBlock:
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	add	x2, sp, #8
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	x3, [x21, #32]
	adrp	x8, #2134016
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x0, #4386816
	add	x0, x0, #128
	mov	x1, x22
	bl	imp_objc_storeStrong
	adrp	x8, #2154496
	ldr	x0, [x8, #2616]
	adrp	x8, #2129920
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2138112
	ldr	x1, [x8, #224]  // sel postNotificationName:object:
	adrp	x2, #1896448  // str "CLDSocialChanged"
	add	x2, x2, #3232
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L21a46c:
	ldr	x0, [x21, #48]
	cbz	x0, L21a484
	ldr	x8, [x0, #16]
	mov	x1, x19
	mov	x2, x20
	blr	x8
L21a484:
	mov	x0, x20
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	b	imp_objc_release
L21a4a4:
	adrp	x0, #4386816
	add	x0, x0, #192
	adrp	x1, #1867776
	add	x1, x1, #1408
	bl	imp_dispatch_once
	b	L21a294

// @function 21a4bc   
sub_21a4bc:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x2
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #904]  // sel isEqual:
	adrp	x2, #1896448  // str "custom"
	add	x2, x2, #3968
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L21a5cc
	adrp	x26, #2154496
	ldr	x0, [x26, #2584]
	adrp	x8, #2129920
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2129920
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L21a6d0
	ldr	x0, [x21, #32]
	adrp	x8, #2134016
	ldr	x25, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1896448  // str "custom"
	add	x2, x2, #3968
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x26, #2584]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L21a628
	ldr	x0, [x21, #32]
	adrp	x2, #1896448  // str "custom"
	add	x2, x2, #3968
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	b	L21a648
L21a5cc:
	adrp	x8, #2154496
	ldr	x0, [x8, #3320]
	adrp	x8, #2134016
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	ldr	x0, [x21, #32]
	cmp	x22, x20
	b.eq	L21a614
	adrp	x8, #2134016
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x20
	mov	x3, x19
	bl	imp_objc_msgSend
	b	L21a6d0
L21a614:
	adrp	x8, #2134016
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L21a6d0
L21a628:
	adrp	x8, #2154496
	ldr	x0, [x8, #2912]
	adrp	x8, #2134016
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
L21a648:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1777664
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	nop
	ldr	d0, #286864
	adr	x8, #148
	nop
	adrp	x9, #1855488
	add	x9, x9, #280
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x23, [sp, #40]
	adrp	x8, #2146304
	ldr	x22, [x8, #2040]  // sel enumerateKeysAndObjectsUsingBlock:
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	add	x2, sp, #8
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [x21, #32]
	adrp	x8, #2134016
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #1896448  // str "custom"
	add	x3, x3, #3968
	mov	x2, x23
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L21a6d0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	b	imp_objc_release

// @function 21a6f8   
sub_21a6f8:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	mov	x20, x2
	mov	x26, x0
	adrp	x8, #1777664
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x19, #2154496
	ldr	x0, [x19, #2584]
	adrp	x8, #2129920
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2129920
	ldr	x25, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L21a98c
	ldr	x0, [x26, #32]
	adrp	x8, #2134016
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x19, #2584]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, L21a7f8
	ldr	x0, [x26, #32]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	b	L21a818
L21a7f8:
	adrp	x8, #2154496
	ldr	x0, [x8, #2912]
	adrp	x8, #2134016
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
L21a818:
	stp	x26, x21, [sp, #8]
	mov	x0, x24
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	adrp	x8, #1896448  // str "title"
	add	x8, x8, #4000
	stp	q0, q0, [sp, #32]
	adrp	x9, #1896448  // str "desc"
	add	x9, x9, #4032
	adrp	x10, #1896448  // str "grad"
	add	x10, x10, #4064
	stp	x8, x9, [sp, #104]
	str	x10, [sp, #120]
	adrp	x8, #2154496
	ldr	x0, [x8, #2592]
	adrp	x8, #2129920
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #104
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2129920
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #128
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L21a95c
	mov	x27, x0
	ldr	x8, [sp, #48]
	ldr	x19, [x8]
L21a8a4:
	mov	x25, #0
	adrp	x8, #2134016
	ldr	x26, [x8, #656]  // sel setObject:forKeyedSubscript:
L21a8b0:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L21a8c8
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L21a8c8:
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x25, lsl #3]
	mov	x0, x20
	mov	x1, x22
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L21a92c
	mov	x0, x20
	mov	x1, x22
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	mov	x1, x26
	mov	x2, x21
	mov	x3, x28
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L21a92c:
	add	x25, x25, #1
	cmp	x25, x27
	b.lo	L21a8b0
	add	x2, sp, #32
	add	x3, sp, #128
	mov	x0, x24
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, L21a8a4
	b	L21a964
L21a95c:
	adrp	x8, #2134016
	ldr	x26, [x8, #656]  // sel setObject:forKeyedSubscript:
L21a964:
	mov	x0, x24
	bl	imp_objc_release
	ldp	x8, x21, [sp, #8]
	ldr	x0, [x8, #32]
	mov	x1, x26
	mov	x2, x23
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L21a98c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1777664
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L21a9d4
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	ret
L21a9d4:
	bl	imp___stack_chk_fail

// @function 21a9d8   
sub_21a9d8:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x22, x3
	mov	x21, x2
	mov	x20, x1
	adrp	x8, #1777664
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	bl	sub_2184e0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2154496
	ldr	x0, [x8, #2568]
	adrp	x8, #2129920
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2129920
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1949696  // str "badges.ghToken"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	x23, L21ad04
	adrp	x8, #2154496
	ldr	x0, [x8, #2632]
	adrp	x8, #2129920
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2129920
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	w0, L21ad04
	adrp	x8, #2129920
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	x0, L21ad04
	adrp	x8, #2154496
	ldr	x25, [x8, #2952]
	nop
	ldr	x27, [x8, #2792]
	adrp	x8, #2129920
	ldr	x26, [x8, #3912]  // sel stringByAppendingString:
	mov	x0, x23
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2129920
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #760]  // sel requestWithURL:
	mov	x0, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2134016
	ldr	x1, [x8, #768]  // sel setHTTPMethod:
	mov	x0, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2134016
	ldr	x1, [x8, #776]  // sel setTimeoutInterval:
	fmov	d0, #20.00000000
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #2134016
	ldr	x27, [x8, #784]  // sel setValue:forHTTPHeaderField:
	adrp	x2, #1875968  // str "application/json"
	add	x2, x2, #2176
	adrp	x3, #1875968  // str "Content-Type"
	add	x3, x3, #2208
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x0, #1953792  // str "Bearer "
	add	x0, x0, #1056
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x3, #1953792  // str "Authorization"
	add	x3, x3, #1088
	mov	x0, x25
	mov	x1, x27
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	cbz	x21, L21ac38
	adrp	x8, #2154496
	ldr	x0, [x8, #2960]
	adrp	x8, #2134016
	ldr	x1, [x8, #792]  // sel dataWithJSONObject:options:error:
	mov	x2, x21
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #800]  // sel setHTTPBody:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
L21ac38:
	adrp	x8, #2154496
	ldr	x0, [x8, #2800]
	adrp	x8, #2129920
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #1777664
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #285144
	str	d0, [sp, #8]
	adr	x8, #352
	nop
	adrp	x9, #1867776
	add	x9, x9, #992
	stp	x8, x9, [sp, #16]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #32]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #40]
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #48]
	adrp	x8, #2134016
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	mov	x3, sp
	mov	x0, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2129920
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	b	L21ad5c
L21ad04:
	cbz	x22, L21ad64
	adrp	x8, #1875968  // str "error"
	add	x8, x8, #1568
	adrp	x9, #1888256  // str "no admin token"
	add	x9, x9, #2368
	stp	x8, x9, [sp, #56]
	adrp	x8, #2154496
	ldr	x0, [x8, #2584]
	adrp	x8, #2129920
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #64
	add	x3, sp, #56
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x8, [x22, #16]
	mov	x0, x22
	mov	x1, #0
	mov	x2, x25
	blr	x8
L21ad5c:
	mov	x0, x25
	bl	imp_objc_release
L21ad64:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #72]
	adrp	x9, #1777664
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L21adcc
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	add	sp, sp, #176
	ret
L21adcc:
	bl	imp___stack_chk_fail

// @function 21add0   
sub_21add0:
	sub	sp, sp, #144
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x2
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2154496
	ldr	x0, [x8, #2808]
	adrp	x8, #2129920
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2129920
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L21ae7c
	adrp	x8, #2129920
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	cbz	x19, L21ae84
L21ae4c:
	adrp	x8, #2154496
	ldr	x0, [x8, #2960]
	adrp	x8, #2138112
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L21ae88
L21ae7c:
	mov	x22, #0
	cbnz	x19, L21ae4c
L21ae84:
	mov	x23, #0
L21ae88:
	adrp	x8, #2154496
	ldr	x0, [x8, #2560]
	ldp	x8, x9, [x21, #32]
	adrp	x10, #2129920
	ldr	x1, [x10, #2712]  // sel log:
	stp	x9, x22, [sp, #8]
	str	x8, [sp]
	adrp	x2, #2015232  // str "social: admin %@ %@ \u2192 %ld"
	add	x2, x2, #608
	bl	imp_objc_msgSend
	adrp	x8, #1777664
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	nop
	ldr	d0, #284544
	adr	x8, #132
	nop
	str	d0, [sp, #32]
	adrp	x9, #1777664
	add	x9, x9, #3024
	stp	x8, x9, [sp, #40]
	ldr	x0, [x21, #48]
	bl	imp_objc_retain
	stp	x23, x22, [sp, #64]
	str	x0, [sp, #56]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x0, #1777664
	ldr	x0, [x0, #808]
	add	x1, sp, #24
	bl	imp_dispatch_async
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	add	sp, sp, #144
	ret

// @function 21af48   
sub_21af48:
	mov	x8, x0
	ldr	x0, [x0, #32]
	cbz	x0, L21af60
	ldp	x2, x1, [x8, #40]
	ldr	x3, [x0, #16]
	br	x3
L21af60:
	ret

// @function 21af64   
sub_21af64:
	sub	sp, sp, #224
	stp	d11, d10, [sp, #96]
	stp	d9, d8, [sp, #112]
	stp	x28, x27, [sp, #128]
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	bl	sub_2184e0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2154496
	ldr	x0, [x8, #2568]
	adrp	x8, #2129920
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2129920
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1949696  // str "badges.ghToken"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x21, L21b400
	adrp	x8, #2150400
	ldr	x0, [x8, #2632]
	adrp	x8, #2125824
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L21b400
	adrp	x8, #2125824
	ldr	x26, [x8, #2944]  // sel length
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	x0, L21b400
	mov	w27, #33920
	movk	w27, #30, lsl #16
	adrp	x8, #2129920
	ldr	x24, [x8, #696]  // sel size
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d8, d1
	fcsel	d0, d1, d8, mi
	mov	x8, #4654751689864118272
	fmov	d1, x8
	fdiv	d0, d1, d0
	fmov	d8, #1.00000000
	fmin	d9, d0, d8
	adrp	x8, #2150400
	ldr	x0, [x8, #2936]
	adrp	x8, #2129920
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2129920
	ldr	x1, [x8, #712]  // sel setScale:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2129920
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	x0, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2150400
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	mov	x25, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	fmul	d8, d9, d0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	fmul	d1, d9, d1
	adrp	x8, #2129920
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	x0, x25
	mov	v0.16b, v8.16b
	str	x23, [sp]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #1773568
	ldr	x8, [x8, #760]
	str	x8, [sp, #48]
	nop
	ldr	d0, #284096
	str	d0, [sp, #56]
	adr	x8, #836
	nop
	adrp	x9, #1773568
	add	x9, x9, #2992
	stp	x8, x9, [sp, #64]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #80]
	str	d9, [sp, #88]
	adrp	x8, #2129920
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #48
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	nop
	ldr	d0, #285248
	mov	x0, x24
	bl	imp_UIImageJPEGRepresentation
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, x27
	b.ls	L21b208
	nop
	ldr	d8, #284196
	nop
	ldr	d9, #283964
	nop
	ldr	d10, #283964
L21b1c8:
	mov	x23, x25
	mov	x0, x24
	mov	v0.16b, v8.16b
	bl	imp_UIImageJPEGRepresentation
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_release
	fadd	d8, d8, d9
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	fcmp	d8, d10
	ccmp	x0, x27, #0, gt
	b.hi	L21b1c8
L21b208:
	adrp	x8, #2150400
	ldr	x26, [x8, #2952]
	nop
	ldr	x28, [x8, #2792]
	adrp	x8, #2125824
	ldr	x27, [x8, #3912]  // sel stringByAppendingString:
	adrp	x2, #2011136  // str "/promo/img"
	add	x2, x2, #640
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x28
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2129920
	ldr	x1, [x8, #760]  // sel requestWithURL:
	mov	x0, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2129920
	ldr	x1, [x8, #768]  // sel setHTTPMethod:
	adrp	x2, #1871872  // str "POST"
	add	x2, x2, #2144
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #2129920
	ldr	x1, [x8, #776]  // sel setTimeoutInterval:
	mov	x8, #4630826316843712512
	fmov	d0, x8
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #2129920
	ldr	x23, [x8, #784]  // sel setValue:forHTTPHeaderField:
	adrp	x2, #2011136  // str "image/jpeg"
	add	x2, x2, #672
	adrp	x3, #1871872  // str "Content-Type"
	add	x3, x3, #2208
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x0, #1949696  // str "Bearer "
	add	x0, x0, #1056
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x3, #1949696  // str "Authorization"
	add	x3, x3, #1088
	mov	x0, x26
	mov	x1, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2129920
	ldr	x1, [x8, #800]  // sel setHTTPBody:
	mov	x0, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #2150400
	ldr	x0, [x8, #2800]
	adrp	x8, #2125824
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1773568
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #283352
	str	d0, [sp, #16]
	adr	x8, #388
	nop
	adrp	x9, #1773568
	add	x9, x9, #3072
	stp	x8, x9, [sp, #24]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #2129920
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	add	x3, sp, #8
	mov	x0, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp]
	b	L21b430
L21b400:
	adrp	x0, #1884160  // str "\u041d\u0435\u0442 \u0442\u043e\u043a\u0435\u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0430"
	add	x0, x0, #2400
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x8, [x20, #16]
	mov	x0, x20
	mov	x1, #0
	mov	x2, x23
	blr	x8
	mov	x0, x23
L21b430:
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	x28, x27, [sp, #128]
	ldp	d9, d8, [sp, #112]
	ldp	d11, d10, [sp, #96]
	add	sp, sp, #224
	ret

// @function 21b47c   
sub_21b47c:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x20, [x0, #32]
	adrp	x8, #2129920
	ldr	x21, [x8, #696]  // sel size
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d1, [x19, #40]
	fmul	d8, d0, d1
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d0, [x19, #40]
	fmul	d3, d1, d0
	adrp	x8, #2129920
	ldr	x1, [x8, #736]  // sel drawInRect:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	mov	v2.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_msgSend

// @function 21b4f4   
sub_21b4f4:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x22, x3
	mov	x20, x2
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2150400
	ldr	x0, [x8, #2808]
	adrp	x8, #2125824
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2125824
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L21b5c0
	adrp	x8, #2125824
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x24, x0
	cbz	x19, L21b5c8
L21b590:
	adrp	x8, #2150400
	ldr	x0, [x8, #2960]
	adrp	x8, #2134016
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L21b5cc
L21b5c0:
	mov	x24, #0
	cbnz	x19, L21b590
L21b5c8:
	mov	x23, #0
L21b5cc:
	adrp	x8, #2150400
	ldr	x0, [x8, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L21b660
	adrp	x8, #2129920
	ldr	x28, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1961984  // str "url"
	add	x2, x2, #1856
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2150400
	ldr	x0, [x8, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L21b668
	adrp	x2, #1961984  // str "url"
	add	x2, x2, #1856
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	L21b66c
L21b660:
	mov	x25, #0
	b	L21b674
L21b668:
	mov	x25, #0
L21b66c:
	mov	x0, x27
	bl	imp_objc_release
L21b674:
	adrp	x8, #2150400
	ldr	x0, [x8, #2560]
	adrp	x8, #2125824
	ldr	x1, [x8, #2712]  // sel log:
	str	x24, [sp]
	adrp	x2, #2011136  // str "social: promo picture \u2192 %ld"
	add	x2, x2, #704
	bl	imp_objc_msgSend
	adrp	x8, #1773568
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	nop
	ldr	d0, #282524
	adr	x8, #180
	nop
	adrp	x9, #1863680
	add	x9, x9, #1040
	str	d0, [sp, #24]
	stp	x8, x9, [sp, #32]
	str	x24, [sp, #72]
	str	x25, [sp, #48]
	ldr	x0, [x21, #32]
	bl	imp_objc_retain
	stp	x0, x22, [sp, #56]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x0, #1773568
	ldr	x0, [x0, #808]
	add	x1, sp, #16
	bl	imp_dispatch_async
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	add	sp, sp, #176
	ret

// @function 21b75c   
sub_21b75c:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	ldr	x8, [x0, #56]
	cmp	x8, #200
	b.ne	L21b7c0
	ldr	x0, [x20, #32]
	adrp	x8, #2129920
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #1884160  // str "https://"
	add	x2, x2, #1760
	bl	imp_objc_msgSend
	cbz	w0, L21b7bc
	ldp	x1, x0, [x20, #32]
	ldr	x3, [x0, #16]
	mov	x2, #0
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	br	x3
L21b7bc:
	ldr	x8, [x20, #56]
L21b7c0:
	ldr	x19, [x20, #40]
	cmp	x8, #413
	b.ne	L21b800
	adrp	x0, #2011136  // str "\u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u0441\u043b\u0438\u0448\u043a\u043e\u043c \u0431\u043e\u043b\u044c\u0448\u0430\u044f"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, #0
	mov	x2, x20
	blr	x8
	mov	x0, x20
	b	L21b888
L21b800:
	ldr	x0, [x20, #48]
	adrp	x8, #2129920
	ldr	x1, [x8, #808]  // sel localizedDescription
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L21b838
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, #0
	mov	x2, x21
	blr	x8
	b	L21b884
L21b838:
	adrp	x8, #2150400
	ldr	x0, [x8, #2632]
	ldr	x8, [x20, #56]
	adrp	x9, #2129920
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	adrp	x2, #1871872  // str "%ld"
	add	x2, x2, #2336
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, #0
	mov	x2, x20
	blr	x8
	mov	x0, x20
	bl	imp_objc_release
L21b884:
	mov	x0, x21
L21b888:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release

// @function 21b89c   
sub_21b89c:
	mov	x4, x3
	mov	w3, #0
	b	sub_21b8a8

// @function 21b8a8   
sub_21b8a8:
	sub	sp, sp, #240
	stp	x28, x27, [sp, #144]
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x21, x4
	mov	x24, x3
	mov	x20, x2
	mov	x23, x1
	adrp	x8, #1773568
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2150400
	ldr	x0, [x8, #2568]
	adrp	x8, #2125824
	ldr	x25, [x8, #2720]  // sel shared
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1945600  // str "badges.ghToken"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2150400
	ldr	x0, [x8, #2632]
	adrp	x8, #2125824
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L21bac4
	adrp	x8, #2125824
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	x0, L21bac4
	cbz	w23, L21bae4
	adrp	x8, #1949696  // str "reason"
	add	x8, x8, #3040
	adrp	x26, #1867776  // str ""
	add	x26, x26, #2368
	cmp	x20, #0
	csel	x9, x26, x20, eq
	str	x9, [sp, #104]
	adrp	x9, #1925120  // str "byName"
	add	x9, x9, #384
	stp	x8, x9, [sp, #72]
	adrp	x28, #2150400
	ldr	x0, [x28, #2928]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp]
	adrp	x8, #2129920
	ldr	x1, [x8, #3504]  // sel currentUsername
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cmp	x0, #0
	csel	x8, x26, x0, eq
	str	x8, [sp, #112]
	adrp	x8, #1949696  // str "by"
	add	x8, x8, #64
	str	x8, [sp, #88]
	ldr	x0, [x28, #2928]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2129920
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cmp	x0, #0
	csel	x8, x26, x0, eq
	adrp	x9, #1871872  // str "kind"
	add	x9, x9, #2688
	str	x9, [sp, #96]
	adrp	x9, #2011136  // str "good"
	add	x9, x9, #832
	cmp	w24, #0
	adrp	x10, #2011136  // str "bad"
	add	x10, x10, #768
	csel	x9, x10, x9, ne
	stp	x8, x9, [sp, #120]
	adrp	x8, #2150400
	ldr	x0, [x8, #2584]
	adrp	x8, #2125824
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #104
	add	x3, sp, #72
	mov	w4, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	adrp	x25, #1949696  // str "PUT"
	add	x25, x25, #992
	b	L21baf0
L21bac4:
	cbz	x21, L21bbac
	ldr	x8, [x21, #16]
	adrp	x2, #2011136  // str "no token"
	add	x2, x2, #800
	mov	x0, x21
	mov	w1, #0
	blr	x8
	b	L21bbac
L21bae4:
	mov	x24, #0
	adrp	x25, #2011136  // str "DELETE"
	add	x25, x25, #864
L21baf0:
	adrp	x8, #2125824
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2011136  // str "/rec/"
	add	x0, x0, #896
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #1773568
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #281372
	adr	x8, #396
	nop
	str	d0, [sp, #16]
	adrp	x9, #1863680
	add	x9, x9, #1088
	stp	x8, x9, [sp, #24]
	str	x24, [sp, #40]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #48]
	strb	w23, [sp, #64]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #56]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x23, x0
	add	x4, sp, #8
	mov	x0, x25
	mov	x1, x26
	mov	x2, x24
	mov	x3, x22
	bl	sub_219aac
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L21bbac:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #1773568
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L21bc04
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	add	sp, sp, #240
	ret
L21bc04:
	bl	imp___stack_chk_fail

// @function 21bc08   
sub_21bc08:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2150400
	ldr	x0, [x8, #2584]
	adrp	x8, #2125824
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L21bc94
	adrp	x8, #2129920
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1871872  // str "kind"
	add	x2, x2, #2688
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2129920
	ldr	x1, [x8, #904]  // sel isEqual:
	adrp	x2, #2011136  // str "bad"
	add	x2, x2, #768
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	b	L21bc98
L21bc94:
	mov	w20, #0
L21bc98:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 21bcb4   
sub_21bcb4:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x1
	mov	x21, x0
	adrp	x8, #1773568
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	cbz	w19, L21bfcc
	ldr	x0, [x21, #32]
	adrp	x8, #2129920
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2150400
	ldr	x23, [x8, #2576]
	nop
	ldr	x0, [x8, #2872]
	adrp	x8, #2129920
	ldr	x26, [x8, #336]  // sel date
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2129920
	ldr	x27, [x8, #640]  // sel timeIntervalSince1970
	mov	x1, x27
	bl	imp_objc_msgSend
	fcvtzs	x2, d0
	adrp	x8, #2129920
	ldr	x1, [x8, #880]  // sel numberWithLongLong:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2129920
	ldr	x25, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #1871872  // str "at"
	add	x3, x3, #2720
	mov	x0, x22
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x21, #40]
	ldrb	w8, [x21, #56]
	cmp	w8, #0
	csel	x24, xzr, x22, eq
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	x0, L21bfb4
	adrp	x28, #4382720
	ldr	x8, [x28, #144]
	cbnz	x8, L21be0c
	adrp	x8, #2150400
	ldr	x0, [x8, #2912]
	adrp	x8, #2129920
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x28, #144]
	str	x0, [x28, #144]
	mov	x0, x8
	bl	imp_objc_release
L21be0c:
	str	x24, [sp, #16]
	cbz	x24, L21be20
	str	wzr, [sp, #12]
	mov	x28, x24
	b	L21be48
L21be20:
	adrp	x8, #2150400
	ldr	x0, [x8, #3320]
	adrp	x8, #2129920
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	w8, #1
	str	w8, [sp, #12]
L21be48:
	str	x28, [sp, #24]
	adrp	x8, #2150400
	ldr	x24, [x8, #2576]
	nop
	ldr	x0, [x8, #2872]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	nop
	ldr	d1, #282252
	fadd	d0, d0, d1
	adrp	x8, #2125824
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #32]
	adrp	x8, #2150400
	ldr	x0, [x8, #2592]
	adrp	x8, #2125824
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #24
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4382720
	ldr	x0, [x8, #144]
	mov	x1, x25
	mov	x2, x27
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	w8, [sp, #12]
	cbz	w8, L21bf0c
	mov	x0, x28
	bl	imp_objc_release
L21bf0c:
	adrp	x25, #4382720
	ldr	x0, [x25, #152]
	bl	sub_218aec
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x25, #152]
	str	x0, [x25, #152]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2150400
	ldr	x0, [x8, #2568]
	adrp	x8, #2125824
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x2, [x25, #152]
	adrp	x8, #2125824
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2011136  // str "social.recCache"
	add	x3, x3, #352
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2150400
	ldr	x0, [x8, #2616]
	adrp	x8, #2125824
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #224]  // sel postNotificationName:object:
	adrp	x2, #1892352  // str "CLDSocialChanged"
	add	x2, x2, #3232
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x24, [sp, #16]
L21bfb4:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L21bfcc:
	ldr	x0, [x21, #48]
	cbz	x0, L21bfe4
	ldr	x8, [x0, #16]
	mov	x1, x19
	mov	x2, x20
	blr	x8
L21bfe4:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #1773568
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L21c024
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	ret
L21c024:
	bl	imp___stack_chk_fail

// @function 21c028   
sub_21c028:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x24, x5
	mov	x23, x4
	mov	x22, x3
	mov	x21, x2
	mov	x20, x1
	adrp	x8, #1769472
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #2146304
	ldr	x0, [x8, #2568]
	adrp	x8, #2121728
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2121728
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1941504  // str "badges.ghToken"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2146304
	ldr	x0, [x8, #2632]
	adrp	x8, #2121728
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2121728
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x25
	bl	imp_objc_msgSend
	cbz	w0, L21c2d0
	adrp	x8, #2121728
	ldr	x27, [x8, #2944]  // sel length
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L21c2d0
	mov	x21, x19
	adrp	x8, #2146304
	ldr	x0, [x8, #2912]
	adrp	x8, #2125824
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x19, #1863680  // str ""
	add	x19, x19, #2368
	cmp	x28, #0
	str	x28, [sp, #16]
	csel	x2, x19, x28, eq
	adrp	x8, #2125824
	ldr	x28, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #1888256  // str "title"
	add	x3, x3, #4000
	mov	x1, x28
	bl	imp_objc_msgSend
	cmp	x22, #0
	str	x22, [sp, #8]
	csel	x2, x19, x22, eq
	adrp	x3, #1888256  // str "desc"
	add	x3, x3, #4032
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L21c1fc
	adrp	x8, #2125824
	ldr	x1, [x8, #752]  // sel base64EncodedStringWithOptions:
	mov	x0, x23
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x3, #1916928  // str "png"
	add	x3, x3, #4032
	mov	x0, x26
	mov	x1, x28
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
L21c1fc:
	adrp	x8, #2121728
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2007040  // str "/me/"
	add	x0, x0, #576
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #1888256  // str "custom"
	add	x8, x8, #3968
	stp	x26, x8, [sp, #32]
	str	x20, [sp, #24]
	adrp	x22, #2146304
	ldr	x0, [x22, #2584]
	adrp	x8, #2121728
	ldr	x28, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #32
	add	x3, sp, #24
	mov	x1, x28
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #48]
	ldr	x0, [x22, #2584]
	add	x2, sp, #48
	add	x3, sp, #40
	mov	x1, x28
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x0, #1945600  // str "PUT"
	add	x0, x0, #992
	mov	x1, x27
	mov	x2, x28
	mov	x3, x25
	mov	x4, x24
	bl	sub_219aac
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	mov	x19, x21
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldp	x22, x28, [sp, #8]
	b	L21c308
L21c2d0:
	cbz	x24, L21c308
	adrp	x0, #1880064  // str "\u041d\u0435\u0442 \u0442\u043e\u043a\u0435\u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0430"
	add	x0, x0, #2400
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x8, [x24, #16]
	mov	x0, x24
	mov	w1, #0
	mov	x2, x26
	blr	x8
	mov	x0, x26
	bl	imp_objc_release
L21c308:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #56]
	adrp	x9, #1769472
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L21c378
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret
L21c378:
	bl	imp___stack_chk_fail

// @function 21c37c   
sub_21c37c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2146304
	ldr	x0, [x8, #2568]
	adrp	x8, #2121728
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2121728
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1941504  // str "badges.ghToken"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2146304
	ldr	x0, [x8, #2632]
	adrp	x8, #2121728
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2121728
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L21c470
	adrp	x8, #2121728
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L21c470
	adrp	x8, #2121728
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2007040  // str "/sec/"
	add	x0, x0, #928
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #2007040  // str "DELETE"
	add	x0, x0, #864
	mov	x1, x22
	mov	x2, #0
	mov	x3, x21
	mov	x4, x20
	bl	sub_219aac
	b	L21c4a0
L21c470:
	cbz	x20, L21c4a8
	adrp	x0, #1880064  // str "\u041d\u0435\u0442 \u0442\u043e\u043a\u0435\u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0430"
	add	x0, x0, #2400
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x8, [x20, #16]
	mov	x0, x20
	mov	w1, #0
	mov	x2, x22
	blr	x8
L21c4a0:
	mov	x0, x22
	bl	imp_objc_release
L21c4a8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 21c4cc   
sub_21c4cc:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	mov	x0, #0
	mov	w1, #25856
	movk	w1, #7629, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #1769472
	ldr	x1, [x1, #808]
	adrp	x2, #1859584
	add	x2, x2, #1136
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_after

// @function 21c4fc   
sub_21c4fc:
	b	sub_21c500

// @function 21c500   
sub_21c500:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	adrp	x24, #2146304
	ldr	x0, [x24, #2928]
	adrp	x8, #2121728
	ldr	x26, [x8, #2720]  // sel shared
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2121728
	ldr	x28, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L21cf10
	mov	x0, x19
	bl	sub_220f7c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x25, #2146304
	adrp	x21, #2121728
	adrp	x22, #2146304
	adrp	x27, #2121728
	adrp	x8, #2121728
	cbz	x0, L21c5b0
	bl	imp_objc_release
	ldr	x23, [x21, #2800]
	b	L21c624
L21c5b0:
	ldr	x0, [x25, #2568]
	mov	x1, x26
	mov	x24, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x23, [x21, #2800]
	adrp	x2, #1941504  // str "badges.ghToken"
	add	x2, x2, #1792
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x22, #2632]
	ldr	x1, [x27, #2928]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x1, [x24, #2936]
	adrp	x24, #2146304
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	w22, L21cf10
L21c624:
	adrp	x8, #2146304
	ldr	x0, [x8, #2912]
	adrp	x8, #2125824
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	bl	sub_1577dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1863680  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, #2568]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #2007040  // str "social.jcSent"
	add	x2, x2, #1632
	str	x23, [sp, #136]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2146304
	ldr	x0, [x8, #2632]
	adrp	x8, #2125824
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x19, x21, [sp]
	adrp	x2, #1937408  // str "%@:%@"
	add	x2, x2, #3904
	str	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x0, x22
	str	x1, [sp, #120]
	str	x2, [sp, #80]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L21c788
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	cbnz	x22, L21c714
	cbz	x0, L21c788
L21c714:
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L21c744
	adrp	x8, #2125824
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #1994752  // str "jc"
	add	x3, x3, #3680
	ldr	x0, [sp, #128]
	mov	x2, x21
	bl	imp_objc_msgSend
	b	L21c788
L21c744:
	adrp	x8, #2146304
	ldr	x0, [x8, #3320]
	adrp	x8, #2125824
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #1994752  // str "jc"
	add	x3, x3, #3680
	ldr	x0, [sp, #128]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L21c788:
	stp	x22, x21, [sp, #88]
	ldr	x0, [x25, #2568]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2121728
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #1863680  // str "avatar.frame"
	add	x2, x2, #3680
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x25, #2568]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #2007040  // str "social.frameSent"
	add	x2, x2, #1664
	ldr	x27, [sp, #136]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x25
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x24, #2928]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #3504]  // sel currentUsername
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x22, #2568]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #2007040  // str "social.nameSent"
	add	x2, x2, #1696
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	mov	x0, x21
	bl	imp_objc_release
	adrp	x22, #2146304
	ldr	x0, [x22, #2632]
	stp	x19, x20, [sp]
	adrp	x2, #2007040  // str "%@:%ld"
	add	x2, x2, #1728
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x25, [sp, #104]
	mov	x0, x25
	ldr	x1, [sp, #120]
	str	x2, [sp, #56]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L21c914
	cmp	x20, #0
	b.gt	L21c8cc
	ldr	x8, [sp, #104]
	cbz	x8, L21c914
L21c8cc:
	adrp	x8, #2146304
	ldr	x0, [x8, #2576]
	adrp	x8, #2125824
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #1929216  // str "frame"
	add	x3, x3, #2208
	ldr	x0, [sp, #128]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L21c914:
	ldr	x0, [x24, #2928]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #1792]  // sel pickedGradient
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	adrp	x25, #1863680  // str ""
	add	x25, x25, #2368
	csel	x0, x25, x0, eq
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	sub_218e3c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2125824
	ldr	x21, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1945600  // str "gp"
	add	x2, x2, #1856
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x24
	mov	x24, x0
	mov	x0, x20
	mov	x20, x27
	bl	imp_objc_release
	ldr	x0, [x22, #2632]
	adrp	x8, #2121728
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2121728
	ldr	x27, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	w0, #0
	str	x24, [sp, #40]
	csel	x0, x24, x25, ne
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #2121728
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x20
	str	x1, [sp, #24]
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L21ca84
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L21ca40
	adrp	x8, #2125824
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #1945600  // str "gp"
	add	x3, x3, #1856
	ldr	x0, [sp, #128]
	mov	x2, x20
	bl	imp_objc_msgSend
	b	L21ca84
L21ca40:
	adrp	x8, #2146304
	ldr	x0, [x8, #3320]
	adrp	x8, #2125824
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #1945600  // str "gp"
	add	x3, x3, #1856
	ldr	x0, [sp, #128]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
L21ca84:
	str	x20, [sp, #48]
	str	x28, [sp, #72]
	ldr	x20, [sp, #128]
	ldr	x0, [x23, #2928]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #2736]  // sel mayGradientUID:
	mov	x2, x19
	bl	imp_objc_msgSend
	str	x24, [sp, #32]
	cbz	w0, L21cb04
	ldr	x0, [x23, #2928]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #1760]  // sel myOwnGradient
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	cmp	x25, #0
	cset	w23, eq
	b	L21cb0c
L21cb04:
	mov	x25, #0
	mov	w23, #1
L21cb0c:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	bl	sub_218e3c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x2, #1912832  // str "ng"
	add	x2, x2, #2784
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x24
	bl	imp_objc_release
	tbz	w23, #0, L21cba0
	ldr	x23, [sp, #136]
	cbz	x28, L21cbd4
	adrp	x8, #2146304
	ldr	x0, [x8, #3320]
	adrp	x8, #2125824
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #1912832  // str "ng"
	add	x3, x3, #2784
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	b	L21cbd4
L21cba0:
	mov	x0, x25
	ldr	x1, [sp, #120]
	mov	x2, x28
	bl	imp_objc_msgSend
	ldr	x23, [sp, #136]
	tbnz	w0, #0, L21cbd4
	adrp	x8, #2125824
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #1912832  // str "ng"
	add	x3, x3, #2784
	mov	x0, x20
	mov	x2, x25
	bl	imp_objc_msgSend
L21cbd4:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2146304
	ldr	x0, [x8, #2568]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x2, #1908736  // str "avatar.frameID"
	add	x2, x2, #1152
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x25, #2146304
	ldr	x0, [x25, #2632]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	w0, #0
	adrp	x28, #1863680  // str ""
	add	x28, x28, #2368
	str	x23, [sp, #136]
	csel	x0, x23, x28, ne
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x19
	bl	sub_218e3c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x2, #1945600  // str "fr"
	add	x2, x2, #320
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x25, #2632]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x2, x21, x28, ne
	mov	x0, x26
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x24, x20
	ldp	x22, x25, [sp, #72]
	ldr	x27, [sp, #64]
	ldr	x23, [sp, #144]
	tbnz	w0, #0, L21cd50
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L21cd0c
	adrp	x8, #2125824
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #1945600  // str "fr"
	add	x3, x3, #320
	mov	x0, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	b	L21cd50
L21cd0c:
	adrp	x8, #2146304
	ldr	x0, [x8, #3320]
	adrp	x8, #2125824
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #1945600  // str "fr"
	add	x3, x3, #320
	mov	x0, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L21cd50:
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x22, #2121728
	cbz	x0, L21cdc0
	adrp	x8, #2146304
	ldr	x0, [x8, #2632]
	stp	x19, x27, [sp]
	adrp	x2, #1937408  // str "%@:%@"
	add	x2, x2, #3904
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L21cdf4
	mov	x0, x23
	ldr	x1, [sp, #120]
	mov	x2, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L21cdf4
	mov	x0, x19
	bl	sub_218e3c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L21cdc8
	bl	imp_objc_release
	b	L21cdd8
L21cdc0:
	mov	x20, #0
	b	L21cdf4
L21cdc8:
	ldr	x1, [x22, #3520]
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	x0, L21cdf4
L21cdd8:
	adrp	x8, #2125824
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #1875968  // str "name"
	add	x3, x3, #1792
	mov	x0, x24
	mov	x2, x27
	bl	imp_objc_msgSend
L21cdf4:
	ldr	x23, [sp, #136]
	ldr	x1, [x22, #3520]
	mov	x0, x24
	bl	imp_objc_msgSend
	ldr	x28, [sp, #56]
	cbz	x0, L21ce98
	adrp	x8, #1769472
	ldr	x8, [x8, #768]
	str	x8, [sp, #152]
	nop
	ldr	d0, #276516
	str	d0, [sp, #160]
	adr	x8, #16368
	nop
	adrp	x9, #1859584
	add	x9, x9, #1536
	stp	x8, x9, [sp, #168]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #184]
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #192]
	mov	x0, x25
	bl	imp_objc_retain
	str	x0, [sp, #200]
	mov	x0, x20
	bl	imp_objc_retain
	str	x20, [sp, #208]
	add	x1, sp, #152
	mov	x0, x22
	bl	sub_219ed0
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
L21ce98:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L21cf10:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	ret

// @function 21cf38   
sub_21cf38:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbz	w0, #0, L21cf50
	ldp	x29, x30, [sp], #16
	ret
L21cf50:
	mov	x0, #0
	mov	x1, #61952
	movk	x1, #10757, lsl #16
	movk	x1, #1, lsl #32
	bl	imp_dispatch_time
	adrp	x1, #1769472
	ldr	x1, [x1, #808]
	adrp	x2, #1859584
	add	x2, x2, #1168
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_after

// @function 21cf7c   
sub_21cf7c:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x0, #2007040  // str "/me.json"
	add	x0, x0, #288
	adrp	x1, #1859584
	add	x1, x1, #880
	bl	sub_218680
	adrp	x0, #2007040  // str "/rec.json"
	add	x0, x0, #320
	adrp	x1, #1859584
	add	x1, x1, #912
	bl	sub_218680
	adrp	x8, #2146304
	ldr	x0, [x8, #2976]
	adrp	x8, #2125824
	ldr	x1, [x8, #832]  // sel scheduledTimerWithTimeInterval:repeats:block:
	adrp	x3, #1859584
	add	x3, x3, #1200
	nop
	ldr	d0, #656712
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #840]  // sel setTolerance:
	fmov	d0, #15.00000000
	bl	imp_objc_msgSend
	mov	x0, #0
	mov	w1, #10240
	movk	w1, #61035, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #1765376
	ldr	x1, [x1, #808]
	adrp	x2, #1855488
	add	x2, x2, #1232
	bl	imp_dispatch_after
	adrp	x25, #2142208
	ldr	x0, [x25, #2616]
	adrp	x8, #2117632
	ldr	x20, [x8, #2888]  // sel defaultCenter
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x26, #2142208
	ldr	x0, [x26, #2984]
	adrp	x8, #2121728
	ldr	x22, [x8, #848]  // sel mainQueue
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2117632
	ldr	x24, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x2, #1880064  // str "CLDVerifyChanged"
	add	x2, x2, #2848
	adrp	x5, #1855488
	add	x5, x5, #1264
	mov	x0, x21
	mov	x1, x24
	mov	x3, #0
	mov	x4, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x25, #2616]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1830912
	nop
	ldr	x21, [x8, #160]
	ldr	x0, [x26, #2984]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x5, #1855488
	add	x5, x5, #1296
	mov	x0, x20
	mov	x1, x24
	mov	x2, x21
	mov	x3, #0
	mov	x4, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 21d140   
sub_21d140:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2142208
	ldr	x0, [x8, #2992]
	adrp	x8, #2121728
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2121728
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x20, L21d194
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L21d194:
	adrp	x0, #2002944  // str "/me.json"
	add	x0, x0, #288
	adrp	x1, #1855488
	add	x1, x1, #880
	bl	sub_218680
	adrp	x0, #2002944  // str "/rec.json"
	add	x0, x0, #320
	adrp	x1, #1855488
	add	x1, x1, #912
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_218680

// @function 21d1c4   
sub_21d1c4:
	b	sub_21c500

// @function 21d1c8   
sub_21d1c8:
	b	sub_21c500

// @function 21d1cc   
sub_21d1cc:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #2142208
	ldr	x0, [x8, #2568]
	adrp	x8, #2117632
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2117632
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #1859584  // str "avatar.frame"
	add	x2, x2, #3680
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2142208
	ldr	x0, [x8, #2928]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2129920
	ldr	x1, [x8, #1792]  // sel pickedGradient
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x23, #1859584  // str ""
	add	x23, x23, #2368
	cmp	x0, #0
	csel	x0, x23, x0, eq
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x21, #2166784
	ldr	x8, [x21, #24]
	adrp	x22, #4374528
	cmp	x19, x8
	b.ne	L21d2cc
	ldr	x8, [x22, #168]
	cmp	x8, #0
	csel	x2, x23, x8, eq
	adrp	x8, #2117632
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L21d2cc
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
L21d2cc:
	str	x19, [x21, #24]
	ldr	x0, [x22, #168]
	str	x20, [x22, #168]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	sub_21c500

// @function 21eeb0   
sub_21eeb0:
	cbz	x1, L21ef14
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	add	x20, x0, #40
	mov	x0, x1
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x3, [x19, #32]
	adrp	x8, #2138112
	ldr	x1, [x8, #1464]  // sel picture:for:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
L21ef14:
	ret

// @function 21fde8   
sub_21fde8:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	nop
	ldr	d0, #559256
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #2109440
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 21ffe8   
sub_21ffe8:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x0, [x0, #32]
	adrp	x8, #1757184
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #2105344
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret
