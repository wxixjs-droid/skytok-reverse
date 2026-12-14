// @function 246c68 CLDFlexWindow -hitTest:withEvent: @40@0:8{CGPoint=dd}16@32
CLDFlexWindow_hitTest_withEvent__246c68:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #1978368
	ldr	x8, [x8, #1720]
	stp	x0, x8, [sp]
	adrp	x8, #1953792
	ldr	x1, [x8, #1376]  // sel hitTest:withEvent:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L246d48
	adrp	x8, #1974272
	ldr	x1, [x8, #2056]  // sel dot
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1953792
	ldr	x23, [x8, #1552]  // sel isDescendantOfView:
	mov	x0, x20
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1970176
	ldr	x25, [x8, #1856]  // sel card
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L246d54
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1953792
	ldr	x1, [x8, #1464]  // sel isHidden
	bl	imp_objc_msgSend
	tbz	w0, #0, L246d5c
	mov	w23, #0
	b	L246d90
L246d48:
	mov	w23, #0
	mov	w21, #0
	b	L246da0
L246d54:
	mov	w23, #0
	b	L246d98
L246d5c:
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
L246d90:
	mov	x0, x24
	bl	imp_objc_release
L246d98:
	mov	x0, x22
	bl	imp_objc_release
L246da0:
	mov	x0, x20
	tbnz	w23, #0, L246dc8
	mov	x0, x20
	tbnz	w21, #0, L246dc8
	adrp	x8, #1974272
	ldr	x1, [x8, #2064]  // sel inspecting
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x19, xzr, ne
L246dc8:
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	add	sp, sp, #96
	ret

// @function 246df8 CLDFlexWindow -touchesEnded:withEvent: v32@0:8@16@24
CLDFlexWindow_touchesEnded_withEvent__246df8:
	sub	sp, sp, #112
	stp	d9, d8, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x3
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #1974272
	ldr	x1, [x8, #2064]  // sel inspecting
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L246fb8
	adrp	x8, #1953792
	ldr	x1, [x8, #1344]  // sel anyObject
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1953792
	ldr	x1, [x8, #1368]  // sel locationInView:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1974272
	ldr	x1, [x8, #2056]  // sel dot
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1953792
	ldr	x1, [x8, #160]  // sel frame
	bl	imp_objc_msgSend
	mov	v4.16b, v8.16b
	mov	v5.16b, v9.16b
	bl	imp_CGRectContainsPoint
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w23, #0, L246fb8
	bl	sub_247008
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L246fb0
	adrp	x8, #1974272
	ldr	x1, [x8, #2072]  // sel convertPoint:fromWindow:
	mov	x0, x22
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	adrp	x8, #1953792
	ldr	x1, [x8, #1480]  // sel convertPoint:toView:
	mov	x0, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	str	xzr, [sp, #8]
	add	x2, sp, #8
	mov	x0, x22
	mov	w1, #0
	bl	sub_2473a0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [sp, #8]
	bl	imp_objc_retain
	mov	x23, x0
	cmp	x25, #0
	csel	x0, x0, x25, eq
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	cbnz	x24, L246f8c
L246f60:
	adrp	x8, #1953792
	ldr	x1, [x8, #1376]  // sel hitTest:withEvent:
	mov	x0, x22
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L246fa0
L246f8c:
	adrp	x8, #1974272
	ldr	x1, [x8, #2080]  // sel pick:
	mov	x0, x21
	mov	x2, x24
	bl	imp_objc_msgSend
L246fa0:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L246fb0:
	mov	x0, x22
	bl	imp_objc_release
L246fb8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #112
	ret
	cmp	w1, #1
	b.ne	L247000
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x23, #0
	b	L246f60
L247000:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2479dc CLDFlexWindow -pick: v24@0:8@16
CLDFlexWindow_pick__2479dc:
	sub	sp, sp, #480
	stp	d11, d10, [sp, #352]
	stp	d9, d8, [sp, #368]
	stp	x28, x27, [sp, #384]
	stp	x26, x25, [sp, #400]
	stp	x24, x23, [sp, #416]
	stp	x22, x21, [sp, #432]
	stp	x20, x19, [sp, #448]
	stp	x29, x30, [sp, #464]
	add	x29, sp, #464
	mov	x24, x0
	adrp	x8, #1593344
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #3616]  // sel setPicked:
	mov	x0, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #1945600
	ldr	x19, [x8, #3008]  // sel bounds
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #1949696
	ldr	x20, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x21
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	fmov	d4, #-1.00000000
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x8, #1970176
	ldr	x22, [x8, #2088]  // sel outline
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	str	x24, [sp, #40]
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #3160]  // sel setHidden:
	str	x1, [sp, #48]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #1970176
	ldr	x0, [x8, #2880]
	adrp	x8, #1949696
	ldr	x1, [x8, #384]  // sel string
	str	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x21
	bl	sub_24a93c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1949696
	ldr	x1, [x8, #424]  // sel appendFormat:
	stp	d10, d11, [sp, #24]
	stp	d8, d9, [sp, #8]
	str	x0, [sp]
	adrp	x2, #1839104  // str "%@  (%.0f,%.0f %.0f\u00d7%.0f)"
	add	x2, x2, #2272
	stp	x22, x1, [sp, #64]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_retain
	mov	x23, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	adrp	x8, #1691648  // str "text"
	add	x8, x8, #1984
	stp	q0, q0, [sp, #144]
	adrp	x9, #1712128  // str "title"
	add	x9, x9, #4000
	adrp	x10, #1695744  // str "attributedText"
	add	x10, x10, #1248
	stp	x8, x9, [sp, #184]
	str	x10, [sp, #200]
	adrp	x8, #1970176
	ldr	x0, [x8, #2592]
	adrp	x8, #1945600
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #184
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #1945600
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	add	x3, sp, #208
	str	x0, [sp, #104]
	str	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x19, #1945600
	adrp	x9, #1945600
	cbz	x0, L247df8
	ldr	x8, [sp, #128]
	adrp	x10, #1945600
	ldr	x25, [x8]
	adrp	x8, #1949696
	adrp	x11, #1945600
	adrp	x27, #1970176
L247c3c:
	mov	x26, #0
	ldr	x20, [x10, #2832]
	ldr	x10, [x8, #1664]
	ldr	x24, [x11, #2928]
	ldr	x28, [x9, #2936]
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
	ldr	x8, [x19, #2944]
	stp	x10, x8, [sp, #88]
L247c60:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L247c78
	ldr	x0, [sp, #104]
	bl	imp_objc_enumerationMutation
L247c78:
	ldr	x8, [sp, #120]
	ldr	x21, [x8, x26, lsl #3]
	mov	x0, x21
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L247ccc
	mov	x0, x23
	ldr	x1, [sp, #88]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L247cd0
	cmp	w1, #1
	b.ne	L248358
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L247ccc:
	mov	x21, #0
L247cd0:
	ldr	x0, [x27, #3120]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L247d1c
	mov	x0, x21
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x27
	mov	x27, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x27
	mov	x27, x19
L247d1c:
	adrp	x8, #1970176
	ldr	x0, [x8, #2632]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L247d50
	mov	x0, x21
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	cbnz	x0, L247d98
L247d50:
	mov	x0, x21
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x22, x26
	b.ne	L247c60
	add	x2, sp, #112
	add	x3, sp, #208
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #1945600
	adrp	x19, #1945600
	adrp	x10, #1945600
	adrp	x8, #1949696
	adrp	x11, #1945600
	cbnz	x0, L247c3c
	b	L247e04
L247d98:
	mov	x0, x21
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	cmp	x0, #60
	b.ls	L247e54
	adrp	x8, #1949696
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x21
	mov	w2, #60
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x2, #1769472  // str "\u2026"
	add	x2, x2, #2688
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	b	L247e60
L247df8:
	adrp	x8, #1945600
	ldr	x24, [x8, #2928]  // sel class
	ldr	x28, [x9, #2936]
L247e04:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	adrp	x8, #1970176
	ldr	x0, [x8, #2848]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L247e80
	adrp	x8, #1949696
	ldr	x1, [x8, #1560]  // sel titleForState:
	mov	x0, x23
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	L247e84
L247e54:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x25, x0
L247e60:
	ldr	x28, [sp, #40]
	ldr	x26, [sp, #64]
	adrp	x19, #1945600
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	b	L247e8c
L247e80:
	mov	x25, #0
L247e84:
	ldr	x28, [sp, #40]
	ldr	x26, [sp, #64]
L247e8c:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x19, [x19, #2944]
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L247ec0
	str	x25, [sp]
	adrp	x2, #1839104  // str "\n\u0442\u0435\u043a\u0441\u0442: \u00ab%@\u00bb"
	add	x2, x2, #2304
	mov	x0, x26
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
L247ec0:
	adrp	x8, #1949696
	ldr	x20, [x8, #1856]  // sel accessibilityLabel
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, L247f30
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp]
	adrp	x2, #1839104  // str "\nax: %@"
	add	x2, x2, #2336
	mov	x0, x26
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L247f30:
	adrp	x8, #1949696
	ldr	x20, [x8, #1864]  // sel accessibilityIdentifier
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x19, L247fa0
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp]
	adrp	x2, #1839104  // str "\naxid: %@"
	add	x2, x2, #2368
	mov	x0, x26
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L247fa0:
	mov	x0, x23
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x23, x0
	cbz	x0, L248020
	adrp	x8, #1945600
	ldr	x19, [x8, #2936]  // sel isKindOfClass:
	adrp	x8, #1949696
	ldr	x21, [x8, #1592]  // sel nextResponder
	adrp	x26, #1970176
	mov	x20, x23
L247fcc:
	ldr	x0, [x26, #3104]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L248034
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x22
	cbnz	x22, L247fcc
	mov	x0, #0
	ldr	x26, [sp, #64]
	b	L248024
L248020:
	mov	x0, x23
L248024:
	bl	imp_objc_release
	mov	x24, #0
	mov	x19, x23
	b	L248080
L248034:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	x24, L24834c
	mov	x0, x24
	bl	sub_24a93c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp]
	adrp	x2, #1835008  // str "\n\u044d\u043a\u0440\u0430\u043d: %@"
	add	x2, x2, #2400
	ldp	x26, x1, [sp, #64]
	mov	x0, x26
	bl	imp_objc_msgSend
L248080:
	mov	x0, x19
	bl	imp_objc_release
L248088:
	adrp	x8, #1966080
	ldr	x0, [x8, #2784]
	adrp	x8, #1941504
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1945600
	ldr	x21, [x8, #1408]  // sel superview
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #1941504
	ldr	x20, [x8, #3520]  // sel count
	cbz	x0, L248150
	mov	x22, x0
	adrp	x8, #1941504
	ldr	x26, [x8, #3936]  // sel addObject:
L2480dc:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #9
	b.hs	L248144
	mov	x0, x22
	bl	sub_24a93c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x19
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x27
	cbnz	x27, L2480dc
L248144:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x26, [sp, #64]
L248150:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L2481a4
	adrp	x8, #1941504
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #1835008  // str " \u2039 "
	add	x2, x2, #2464
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp]
	adrp	x2, #1835008  // str "\n\u043f\u0443\u0442\u044c: %@"
	add	x2, x2, #2432
	mov	x0, x26
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L2481a4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1966080
	ldr	x19, [x8, #2096]  // sel info
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #1966080
	ldr	x20, [x8, #2560]
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1949696
	ldr	x1, [x8, #496]  // sel stringByReplacingOccurrencesOfString:withString:
	adrp	x2, #1687552  // str "\n"
	add	x2, x2, #1024
	adrp	x3, #1691648  // str " | "
	add	x3, x3, #1888
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #1835008  // str "flex: %@"
	add	x2, x2, #1760
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1966080
	ldr	x1, [x8, #2104]  // sel layoutCard
	mov	x0, x28
	bl	imp_objc_msgSend
	adrp	x8, #1961984
	ldr	x1, [x8, #1856]  // sel card
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #48]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1966080
	ldr	x0, [x8, #2720]
	adrp	x8, #1941504
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #1589248
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L248354
	ldp	x29, x30, [sp, #464]
	ldp	x20, x19, [sp, #448]
	ldp	x22, x21, [sp, #432]
	ldp	x24, x23, [sp, #416]
	ldp	x26, x25, [sp, #400]
	ldp	x28, x27, [sp, #384]
	ldp	d9, d8, [sp, #368]
	ldp	d11, d10, [sp, #352]
	add	sp, sp, #480
	ret
L24834c:
	ldr	x26, [sp, #64]
	b	L248088
L248354:
	bl	imp___stack_chk_fail
L248358:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 248360 CLDFlexWindow -layoutCard v16@0:8
CLDFlexWindow_layoutCard_248360:
	sub	sp, sp, #144
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	adrp	x8, #1941504
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d8, #-24.00000000
	fadd	d0, d2, d8
	nop
	ldr	d1, #101576
	fminnm	d10, d0, d1
	adrp	x8, #1966080
	ldr	x21, [x8, #2096]  // sel info
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	fadd	d8, d10, d8
	adrp	x8, #1945600
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #9218868437227405311
	fmov	d1, x8
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	v11.16b, v1.16b
	mov	x0, x22
	bl	imp_objc_release
	fmov	d0, #24.00000000
	fadd	d0, d11, d0
	mov	x8, #4631389266797133824
	fmov	d1, x8
	fadd	d9, d0, d1
	adrp	x8, #1966080
	ldr	x22, [x8, #2088]  // sel outline
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1945600
	ldr	x23, [x8, #160]  // sel frame
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxY
	fmov	d1, #10.00000000
	fadd	d12, d0, d1
	mov	x0, x24
	bl	imp_objc_release
	fadd	d13, d9, d12
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #-30.00000000
	fadd	d0, d3, d0
	fcmp	d13, d0
	b.le	L2484b4
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	fsub	d0, d0, d9
	fmov	d1, #-10.00000000
	fadd	d12, d0, d1
	mov	x0, x22
	bl	imp_objc_release
	mov	x8, #4632233691727265792
	fmov	d0, x8
	fmaxnm	d12, d12, d0
L2484b4:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fsub	d0, d2, d10
	fmov	d1, #0.50000000
	fmul	d13, d0, d1
	adrp	x8, #1961984
	ldr	x22, [x8, #1856]  // sel card
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1941504
	ldr	x20, [x8, #3120]  // sel setFrame:
	mov	x1, x20
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	fmov	d10, #12.00000000
	mov	x1, x20
	mov	v0.16b, v10.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #1304]  // sel subviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1966080
	ldr	x19, [x8, #3032]
	nop
	ldr	x0, [x8, #2848]
	adrp	x8, #1941504
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	adrp	x8, #1945600
	ldr	x1, [x8, #1056]  // sel predicateWithFormat:
	str	x0, [sp]
	adrp	x2, #1835008  // str "self isKindOfClass: %@"
	add	x2, x2, #1792
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #1064]  // sel filteredArrayUsingPredicate:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x23, #1941504
	ldr	x1, [x23, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L2486a8
	mov	x21, #0
	fmov	d0, #-16.00000000
	fadd	d0, d8, d0
	fmov	d1, #3.00000000
	fdiv	d8, d0, d1
	fmov	d0, #8.00000000
	fadd	d12, d8, d0
	mov	x8, #-4591982770057641984
	fmov	d0, x8
	fadd	d9, d9, d0
	adrp	x8, #1941504
	ldr	x22, [x8, #3632]  // sel objectAtIndexedSubscript:
	ldr	x23, [x23, #3520]
	mov	x25, #4629981891913580544
L248648:
	ucvtf	d0, x21
	fmul	d0, d12, d0
	fadd	d11, d0, d10
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	fmov	d3, x25
	mov	x1, x20
	mov	v0.16b, v11.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	add	x21, x21, #1
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x21, x0
	b.lo	L248648
L2486a8:
	mov	x0, x19
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	add	sp, sp, #144
	b	imp_objc_release

// @function 2486d4 CLDFlexWindow -restyleDot v16@0:8
CLDFlexWindow_restyleDot_2486d4:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #1966080
	ldr	x20, [x8, #2064]  // sel inspecting
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L248744
	adrp	x8, #1966080
	ldr	x0, [x8, #2640]
	adrp	x8, #1941504
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w27, #0
	mov	w26, #1
	b	L248770
L248744:
	adrp	x8, #1966080
	ldr	x0, [x8, #2696]
	adrp	x8, #1945600
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d0, #98336
	fmov	d1, #0.75000000
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w26, #0
	mov	w27, #1
L248770:
	mov	x0, x22
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1966080
	ldr	x23, [x8, #2056]  // sel dot
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	cbz	w27, L2487c0
	mov	x0, x22
	bl	imp_objc_release
L2487c0:
	cbz	w26, L2487d4
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L2487d4:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1966080
	ldr	x22, [x8, #2664]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #1835008  // str "hand.point.up.left"
	add	x8, x8, #1824
	adrp	x9, #1736704  // str "scope"
	add	x9, x9, #1696
	cmp	w0, #0
	csel	x2, x9, x8, ne
	adrp	x8, #1941504
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #1688]  // sel setImage:forState:
	mov	x0, x21
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_release

// @function 248874 CLDFlexWindow -dotTapped v16@0:8
CLDFlexWindow_dotTapped_248874:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #1966080
	ldr	x20, [x8, #2064]  // sel inspecting
	mov	x1, x20
	bl	imp_objc_msgSend
	eor	w2, w0, #0x1
	adrp	x8, #1966080
	ldr	x1, [x8, #2112]  // sel setInspecting:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #1961984
	ldr	x1, [x8, #1856]  // sel card
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1941504
	ldr	x22, [x8, #3160]  // sel setHidden:
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1966080
	ldr	x1, [x8, #2088]  // sel outline
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1966080
	ldr	x1, [x8, #2120]  // sel restyleDot
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #1835008  // str "\u041e\u0441\u043c\u043e\u0442\u0440 \u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d"
	add	x8, x8, #1888
	adrp	x9, #1835008  // str "\u041e\u0441\u043c\u043e\u0442\u0440 \u0432\u043a\u043b\u044e\u0447\u0451\u043d: \u043a\u0430\u0441\u0430\u043d\u0438\u0435 \u0432\u044b\u0434\u0435\u043b\u044f\u0435\u0442 \u044d\u043b\u0435\u043c\u0435\u043d\u0442. \u041a\u0440\u0443\u0436\u043e\u043a \u2014 \u0432\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u044c"
	add	x9, x9, #1856
	cmp	w0, #0
	csel	x2, x9, x8, ne
	adrp	x8, #1966080
	ldr	x1, [x8, #2128]  // sel showHint:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #1966080
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #1945600
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 248998 CLDFlexWindow -showHint: v24@0:8@16
CLDFlexWindow_showHint__248998:
	sub	sp, sp, #160
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1945600
	ldr	x22, [x8, #976]  // sel rootViewController
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1941504
	ldr	x23, [x8, #3176]  // sel view
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #152]  // sel viewWithTag:
	mov	w2, #4711
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cbz	x20, L248a44
	adrp	x8, #1941504
	ldr	x24, [x8, #2984]  // sel layer
	b	L248c10
L248a44:
	adrp	x8, #1966080
	ldr	x0, [x8, #2656]
	adrp	x8, #1941504
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #4000]  // sel setTag:
	mov	w2, #4711
	bl	imp_objc_msgSend
	adrp	x8, #1941504
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #1941504
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #1966080
	ldr	x0, [x8, #3112]
	adrp	x8, #1589248
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #1945600
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #13.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x25, #1966080
	ldr	x0, [x25, #2696]
	adrp	x8, #1945600
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x25, #2696]
	adrp	x8, #1945600
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d0, #97156
	nop
	ldr	d1, #97108
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #1941504
	ldr	x24, [x8, #2984]  // sel layer
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #12.00000000
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #1941504
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #1945600
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L248c10:
	adrp	x8, #1941504
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #1941504
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x8, #-4592545720011063296
	fmov	d0, x8
	fadd	d0, d2, d0
	nop
	ldr	d1, #96840
	fminnm	d8, d0, d1
	fmov	d0, #-24.00000000
	fadd	d0, d8, d0
	adrp	x8, #1945600
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #9218868437227405311
	fmov	d1, x8
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v9.16b, v1.16b
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	fsub	d0, d2, d8
	fmov	d1, #0.50000000
	fmul	d10, d0, d1
	adrp	x8, #1945600
	ldr	x1, [x8, #144]  // sel safeAreaInsets
	mov	x0, x21
	bl	imp_objc_msgSend
	fmov	d1, #8.00000000
	fadd	d1, d0, d1
	fmov	d0, #16.00000000
	fadd	d3, d9, d0
	adrp	x8, #1941504
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x20
	mov	v0.16b, v10.16b
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #1945600
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1953792
	ldr	x1, [x8, #3024]  // sel removeAllAnimations
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1966080
	ldr	x21, [x8, #2744]
	adrp	x8, #1589248
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #96548
	adr	x8, #148
	nop
	adrp	x9, #1589248
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	adrp	x8, #1945600
	ldr	x22, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	nop
	ldr	d0, #96524
	nop
	ldr	d1, #96572
	add	x3, sp, #8
	mov	x0, x21
	mov	x1, x22
	mov	w2, #4
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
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
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	add	sp, sp, #160
	ret

// @function 248dc8 CLDFlexWindow -copyTapped v16@0:8
CLDFlexWindow_copyTapped_248dc8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #1966080
	ldr	x1, [x8, #2096]  // sel info
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1966080
	ldr	x0, [x8, #3248]
	adrp	x8, #1945600
	ldr	x1, [x8, #2840]  // sel generalPasteboard
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #2848]  // sel setString:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1966080
	ldr	x0, [x8, #3240]
	bl	imp_objc_alloc_init
	mov	x19, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 248e84 CLDFlexWindow -upTapped v16@0:8
CLDFlexWindow_upTapped_248e84:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #1949696
	ldr	x20, [x8, #2344]  // sel picked
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1945600
	ldr	x21, [x8, #1408]  // sel superview
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x23, L248f44
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1966080
	ldr	x1, [x8, #2080]  // sel pick:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
L248f44:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 248f58 CLDFlexWindow -closeTapped v16@0:8
CLDFlexWindow_closeTapped_248f58:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #1961984
	ldr	x1, [x8, #1856]  // sel card
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1941504
	ldr	x21, [x8, #3160]  // sel setHidden:
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1966080
	ldr	x1, [x8, #2088]  // sel outline
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 248fdc CLDFlexWindow -dragged: v24@0:8@16
CLDFlexWindow_dragged__248fdc:
	stp	d9, d8, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #1945600
	ldr	x22, [x8, #2072]  // sel translationInView:
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	adrp	x8, #1961984
	ldr	x22, [x8, #2056]  // sel dot
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1945600
	ldr	x24, [x8, #56]  // sel center
	mov	x1, x24
	bl	imp_objc_msgSend
	fadd	d8, d8, d0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	fadd	d9, d9, d1
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #200]  // sel setCenter:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1961984
	ldr	x1, [x8, #2136]  // sel setTranslation:inView:
	adrp	x8, #1585152
	ldr	x8, [x8, #152]
	ldp	d0, d1, [x8]
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	d9, d8, [sp], #96
	b	imp_objc_release

// @function 249108 CLDFlexWindow -held: v24@0:8@16
CLDFlexWindow_held__249108:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #1400]  // sel state
	mov	x0, x2
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L2493cc
	bl	sub_247008
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #976]  // sel rootViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x23, #1937408
	ldr	x22, [x23, #3816]  // sel presentedViewController
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L2491e0
	ldr	x21, [x23, #3816]
L249198:
	mov	x23, x19
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x22, x21
	cbnz	x23, L249198
L2491e0:
	adrp	x8, #1966080
	ldr	x0, [x8, #24]
	adrp	x8, #1953792
	ldr	x1, [x8, #888]  // sel alertControllerWithTitle:message:preferredStyle:
	adrp	x2, #1830912  // str "\u0424\u043b\u0435\u043a\u0441 \u00b7 \u043b\u043e\u0433\u0438"
	add	x2, x2, #1920
	adrp	x3, #1830912  // str "\u0416\u0443\u0440\u043d\u0430\u043b SkyTok (\u0445\u0443\u043a\u0438, \u0444\u0443\u043d\u043a\u0446\u0438\u0438) \u0438 \u0437\u0430\u043f\u0440\u043e\u0441\u044b NSURLSession (\u043c\u0435\u0442\u043e\u0434, \u0445\u043e\u0441\u0442, \u043f\u0443\u0442\u044c)."
	add	x3, x3, #1952
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x25, #1966080
	ldr	x0, [x25, #32]
	adrp	x8, #1953792
	ldr	x22, [x8, #896]  // sel actionWithTitle:style:handler:
	adrp	x2, #1830912  // str "\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0436\u0443\u0440\u043d\u0430\u043b SkyTok"
	add	x2, x2, #1984
	adrp	x4, #1675264
	add	x4, x4, #3824
	mov	x1, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1953792
	ldr	x23, [x8, #904]  // sel addAction:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x25, #32]
	adrp	x2, #1830912  // str "\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0441\u0435\u0442\u044c"
	add	x2, x2, #2016
	adrp	x4, #1675264
	add	x4, x4, #3856
	mov	x1, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x25, #32]
	adrp	x2, #1830912  // str "\u0416\u0443\u0440\u043d\u0430\u043b \u043f\u0440\u043e\u0448\u043b\u043e\u0433\u043e \u0437\u0430\u043f\u0443\u0441\u043a\u0430"
	add	x2, x2, #2048
	adrp	x4, #1675264
	add	x4, x4, #3888
	mov	x1, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x25, #32]
	adrp	x2, #1691648  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x2, x2, #672
	mov	x1, x22
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1961984
	ldr	x1, [x8, #2056]  // sel dot
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #2448]  // sel popoverPresentationController
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #2472]  // sel setSourceView:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1937408
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x19
	mov	x2, x21
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release
L2493cc:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function 2496c0 CLDFlexWindow -picked @16@0:8
CLDFlexWindow_picked_2496c0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #1970176
	ldrsw	x8, [x8, #944]
	add	x0, x0, x8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 2496e0 CLDFlexWindow -setPicked: v24@0:8@16
CLDFlexWindow_setPicked__2496e0:
	mov	x1, x2
	adrp	x8, #1970176
	ldrsw	x8, [x8, #944]
	add	x0, x0, x8
	b	imp_objc_storeWeak

// @function 2496f4 CLDFlexWindow -.cxx_destruct v16@0:8
CLDFlexWindow__cxx_destruct_2496f4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #1970176
	ldrsw	x8, [x8, #944]
	add	x0, x0, x8
	bl	imp_objc_destroyWeak
	adrp	x8, #1970176
	ldrsw	x8, [x8, #936]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #1970176
	ldrsw	x8, [x8, #932]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #1970176
	ldrsw	x8, [x8, #928]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #1970176
	ldrsw	x8, [x8, #924]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
