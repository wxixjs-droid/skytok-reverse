// @function 1af6d0 CLDEntryRow -init @16@0:8
CLDEntryRow_init_1af6d0:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	adrp	x8, #2215936
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2596864
	ldr	x8, [x8, #1568]
	stp	x0, x8, [sp, #88]
	adrp	x8, #2568192
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #2215936
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	add	x0, sp, #88
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L1afb00
	adrp	x8, #2592768
	ldr	x0, [x8, #2744]
	adrp	x8, #2568192
	ldr	x21, [x8, #3184]  // sel new
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2596864
	ldrsw	x28, [x8, #4000]
	ldr	x8, [x19, x28]
	str	x0, [x19, x28]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x28]
	adrp	x8, #2572288
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2215936
	ldr	x8, [x8, #840]
	ldr	x20, [x8]
	ldr	x0, [x19, x28]
	adrp	x8, #2568192
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2568192
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x2, [x19, x28]
	adrp	x8, #2568192
	ldr	x20, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2592768
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x25, x0
	adrp	x8, #2592768
	ldr	x24, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	adrp	x8, #2572288
	ldr	x22, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #15.00000000
	mov	x1, x22
	mov	w2, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2572288
	ldr	x23, [x8, #16]  // sel systemImageNamed:withConfiguration:
	adrp	x2, #2355200  // str "cloud"
	add	x2, x2, #3104
	mov	x0, x24
	mov	x1, x23
	mov	x3, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2568192
	ldr	x1, [x8, #3088]  // sel initWithImage:
	str	x1, [sp, #8]
	mov	x0, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	adrp	x8, #2596864
	ldrsw	x24, [x8, #4004]
	ldr	x8, [x19, x24]
	str	x0, [x19, x24]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x19, x24]
	adrp	x8, #2568192
	ldr	x25, [x8, #3016]  // sel setContentMode:
	mov	x1, x25
	mov	w2, #4
	bl	imp_objc_msgSend
	adrp	x8, #2592768
	ldr	x0, [x8, #2656]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2596864
	ldrsw	x27, [x8, #4008]
	ldr	x8, [x19, x27]
	str	x0, [x19, x27]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x0, #2428928  // str "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 SkyTok"
	add	x0, x0, #3616
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, x27]
	adrp	x8, #2568192
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2592768
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x21, x0
	adrp	x8, #2592768
	ldr	x26, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	fmov	d0, #12.00000000
	mov	x1, x22
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #2334720  // str "chevron.right"
	add	x2, x2, #1536
	mov	x0, x26
	mov	x1, x23
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	ldr	x1, [sp, #8]
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #2596864
	ldrsw	x21, [x8, #4012]
	ldr	x8, [x19, x21]
	str	x0, [x19, x21]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	mov	x1, x25
	mov	w2, #4
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	ldr	x8, [x19, x24]
	str	x8, [sp, #104]
	ldr	x8, [x19, x27]
	str	x8, [sp, #112]
	ldr	x8, [x19, x21]
	str	x8, [sp, #120]
	adrp	x8, #2592768
	ldr	x0, [x8, #2592]
	adrp	x8, #2568192
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #104
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2568192
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #128
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1afa70
	mov	x23, x0
	ldr	x8, [sp, #32]
	ldr	x24, [x8]
L1afa14:
	mov	x25, #0
L1afa18:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1afa30
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1afa30:
	ldr	x8, [sp, #24]
	ldr	x2, [x8, x25, lsl #3]
	ldr	x0, [x19, x28]
	mov	x1, x20
	bl	imp_objc_msgSend
	add	x25, x25, #1
	cmp	x25, x23
	b.lo	L1afa18
	add	x2, sp, #16
	add	x3, sp, #128
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L1afa14
L1afa70:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2576384
	ldr	x1, [x8, #1560]  // sel setIsAccessibilityElement:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	adrp	x8, #2568192
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2568192
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2215936
	ldr	x8, [x8, #352]
	ldr	x2, [x8]
	adrp	x8, #2576384
	ldr	x1, [x8, #1824]  // sel setAccessibilityTraits:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2584576
	ldr	x3, [x8, #1048]  // sel cldTap
	adrp	x8, #2572288
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x19
	mov	x2, x19
	mov	w4, #64
	bl	imp_objc_msgSend
L1afb00:
	ldur	x8, [x29, #-96]
	adrp	x9, #2215936
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1afb3c
	mov	x0, x19
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	ret
L1afb3c:
	bl	imp___stack_chk_fail

// @function 1afb40 CLDEntryRow -copyLookFrom: v24@0:8@16
CLDEntryRow_copyLookFrom__1afb40:
	sub	sp, sp, #272
	stp	d9, d8, [sp, #160]
	stp	x28, x27, [sp, #176]
	stp	x26, x25, [sp, #192]
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2592768
	ldr	x0, [x8, #2784]
	adrp	x8, #2572288
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x19, #2568192
	ldr	x1, [x19, #3520]  // sel count
	bl	imp_objc_msgSend
	stp	x21, x20, [sp, #8]
	cbz	x0, L1afee4
	mov	x27, #0
	mov	x26, #0
	str	xzr, [sp, #56]
	mov	x20, #0
	mov	w21, #0
	adrp	x8, #2568192
	ldr	x22, [x8, #3560]  // sel firstObject
	adrp	x8, #2572288
	ldr	x8, [x8, #1032]  // sel removeObjectAtIndex:
	stur	x8, [x29, #-120]
	adrp	x8, #2568192
	ldr	x28, [x8, #2928]  // sel class
	adrp	x8, #2572288
	ldr	x8, [x8, #616]  // sel containsString:
	str	x8, [sp, #96]
	adrp	x8, #2568192
	ldr	x8, [x8, #2936]  // sel isKindOfClass:
	stur	x8, [x29, #-112]
	adrp	x8, #2568192
	ldr	x9, [x8, #3600]  // sel text
	nop
	ldr	x8, [x8, #2944]
	stp	x8, x9, [sp, #32]
	adrp	x8, #2572288
	ldr	x8, [x8, #1464]  // sel isHidden
	str	x8, [sp, #80]
	adrp	x8, #2572288
	adrp	x9, #2572288
	adrp	x10, #2572288
	ldr	x11, [x8, #1408]
	ldr	x8, [x9, #1304]
	stp	x8, x11, [sp, #120]
	ldr	x9, [x10, #1504]
	ldr	x8, [x19, #3520]
	stp	x8, x9, [sp, #104]
	str	x22, [sp, #64]
	str	x23, [sp, #24]
L1afc40:
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	ldur	x1, [x29, #-120]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x19, [sp, #128]
	cbnz	x27, L1afcb0
	mov	x0, x25
	ldr	x1, [sp, #96]
	adrp	x2, #2428928  // str "CellContentView"
	add	x2, x2, #3648
	bl	imp_objc_msgSend
	cbz	w0, L1afd1c
	mov	x0, x24
	bl	imp_objc_retain
	mov	x27, x0
L1afcb0:
	cbnz	x26, L1afd2c
L1afcb4:
	adrp	x8, #2592768
	ldr	x0, [x8, #2656]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldur	x1, [x29, #-112]
	bl	imp_objc_msgSend
	cbz	w0, L1afd28
	mov	x0, x24
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x26, L1afd14
	mov	x0, x24
	bl	imp_objc_retain
	mov	x26, x0
L1afd14:
	ldr	x22, [sp, #64]
	b	L1afd2c
L1afd1c:
	mov	x27, #0
	cbnz	x26, L1afd2c
	b	L1afcb4
L1afd28:
	mov	x26, #0
L1afd2c:
	adrp	x8, #2592768
	ldr	x0, [x8, #2648]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldur	x1, [x29, #-112]
	bl	imp_objc_msgSend
	cbz	w0, L1afe84
	mov	x0, x24
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1afe84
	str	x26, [sp, #72]
	str	x27, [sp, #88]
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x22, [sp, #96]
	mov	x1, x22
	adrp	x2, #2428928  // str "Disclosure"
	add	x2, x2, #3680
	bl	imp_objc_msgSend
	tbz	w0, #0, L1afdb8
	mov	w22, #1
	b	L1afe34
L1afdb8:
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x20
	mov	x20, x0
	mov	x1, x22
	adrp	x2, #2428928  // str "Disclosure"
	add	x2, x2, #3680
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	mov	x20, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	ldr	x23, [sp, #24]
	bl	imp_objc_release
L1afe34:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	cbnz	x20, L1afe5c
	cbz	w22, L1afe5c
	mov	x0, x24
	bl	imp_objc_retain
	mov	x20, x0
	b	L1afe7c
L1afe5c:
	ldr	x8, [sp, #56]
	cmp	x8, #0
	cset	w8, ne
	orr	w8, w8, w22
	tbnz	w8, #0, L1afe7c
	mov	x0, x24
	bl	imp_objc_retain
	str	x0, [sp, #56]
L1afe7c:
	ldr	x27, [sp, #88]
	ldp	x22, x26, [sp, #64]
L1afe84:
	mov	x0, x24
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	ldr	x1, [sp, #112]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	cmp	w21, #78
	b.hi	L1afef4
	add	w21, w21, #1
	cbnz	x0, L1afc40
	b	L1afef4
L1afee4:
	mov	x20, #0
	str	xzr, [sp, #56]
	mov	x26, #0
	mov	x27, #0
L1afef4:
	adrp	x8, #2572288
	ldr	x1, [x8, #1536]  // sel backgroundColor
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x27, [sp, #88]
	stur	x20, [x29, #-112]
	cbz	x0, L1aff28
	mov	w22, #0
	mov	x20, x19
	b	L1aff4c
L1aff28:
	adrp	x8, #2592768
	ldr	x0, [x8, #2696]
	adrp	x8, #2588672
	ldr	x1, [x8, #1840]  // sel secondarySystemBackgroundColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w22, #1
L1aff4c:
	ldr	x25, [sp, #8]
	ldr	x27, [sp, #56]
	adrp	x8, #2596864
	ldrsw	x21, [x8, #4000]
	ldr	x0, [x25, x21]
	adrp	x8, #2568192
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w22, L1aff7c
	mov	x0, x20
	bl	imp_objc_release
L1aff7c:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2568192
	ldr	x19, [x8, #2984]  // sel layer
	ldr	x0, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #1080]  // sel cornerRadius
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	fmov	d0, #1.00000000
	fcmp	d8, d0
	fmov	d0, #12.00000000
	fcsel	d8, d8, d0, gt
	ldr	x0, [x25, x21]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2568192
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x20, #2572288
	cbz	x26, L1b0054
	adrp	x8, #2568192
	ldr	x1, [x8, #1608]  // sel font
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2592768
	ldrsw	x21, [x8, #4008]
	add	x22, x25, x21
	ldr	x0, [x22]
	adrp	x8, #2564096
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x1, [x20, #1648]
	mov	x0, x26
	b	L1b00b0
L1b0054:
	adrp	x8, #2588672
	ldr	x0, [x8, #3112]
	adrp	x8, #2572288
	ldr	x1, [x8, #408]  // sel systemFontOfSize:
	fmov	d0, #16.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2592768
	ldrsw	x21, [x8, #4008]
	add	x22, x25, x21
	ldr	x0, [x22]
	adrp	x8, #2564096
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2588672
	ldr	x0, [x8, #2696]
	adrp	x8, #2580480
	ldr	x1, [x8, #856]  // sel labelColor
L1b00b0:
	bl	imp_objc_msgSend
	ldr	x24, [sp, #16]
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x22]
	adrp	x8, #2564096
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2576384
	ldr	x19, [x8, #208]  // sel tintColor
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x28, x26
	mov	x26, x23
	cbz	x0, L1b0114
	mov	w21, #0
	mov	x23, x22
	b	L1b0130
L1b0114:
	ldr	x0, [x25, w21, sxtw]
	ldr	x1, [x20, #1648]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w21, #1
L1b0130:
	adrp	x8, #2592768
	ldrsw	x8, [x8, #4004]
	ldr	x0, [x25, x8]
	adrp	x8, #2564096
	ldr	x20, [x8, #3104]  // sel setTintColor:
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w21, L1b015c
	mov	x0, x23
	bl	imp_objc_release
L1b015c:
	mov	x0, x22
	bl	imp_objc_release
	ldur	x0, [x29, #-112]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1b018c
	mov	w21, #0
	mov	x22, x19
	b	L1b01b0
L1b018c:
	adrp	x8, #2588672
	ldr	x0, [x8, #2696]
	adrp	x8, #2584576
	ldr	x1, [x8, #1848]  // sel secondaryLabelColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w21, #1
L1b01b0:
	mov	x23, x26
	adrp	x8, #2592768
	ldrsw	x8, [x8, #4012]
	ldr	x0, [x25, x8]
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w21, L1b01d8
	mov	x0, x22
	bl	imp_objc_release
L1b01d8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldur	x0, [x29, #-112]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x24
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	ldp	x26, x25, [sp, #192]
	ldp	x28, x27, [sp, #176]
	ldp	d9, d8, [sp, #160]
	add	sp, sp, #272
	b	imp_objc_release

// @function 1b0230 CLDEntryRow -layoutSubviews v16@0:8
CLDEntryRow_layoutSubviews_1b0230:
	sub	sp, sp, #96
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #2592768
	ldr	x8, [x8, #1568]
	stp	x0, x8, [sp]
	adrp	x8, #2568192
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2564096
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	fmov	d10, #-16.00000000
	fadd	d2, d9, d10
	adrp	x8, #2592768
	ldrsw	x22, [x8, #4000]
	ldr	x0, [x19, x22]
	adrp	x8, #2564096
	ldr	x20, [x8, #3120]  // sel setFrame:
	fmov	d0, #8.00000000
	fmov	d1, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #-18.00000000
	fadd	d0, d8, d0
	fmov	d11, #0.50000000
	fmul	d1, d0, d11
	adrp	x8, #2592768
	ldrsw	x8, [x8, #4004]
	ldr	x0, [x19, x8]
	fmov	d9, #16.00000000
	fmov	d2, #18.00000000
	mov	x1, x20
	mov	v0.16b, v9.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x8, #-4593671619917905920
	fmov	d0, x8
	fadd	d0, d2, d0
	fadd	d1, d8, d10
	fmul	d1, d1, d11
	adrp	x8, #2592768
	ldrsw	x8, [x8, #4012]
	ldr	x0, [x19, x8]
	mov	x1, x20
	mov	v2.16b, v9.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x8, #-4592264245034352640
	fmov	d0, x8
	fadd	d0, d2, d0
	mov	x8, #-4592545720011063296
	fmov	d1, x8
	fadd	d2, d0, d1
	adrp	x8, #2592768
	ldrsw	x8, [x8, #4008]
	ldr	x0, [x19, x8]
	mov	x8, #4631107791820423168
	fmov	d0, x8
	fmov	d1, xzr
	mov	x1, x20
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	add	sp, sp, #96
	ret

// @function 1b0394 CLDEntryRow -setHighlighted: v20@0:8B16
CLDEntryRow_setHighlighted__1b0394:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #2592768
	ldr	x8, [x8, #1568]
	stp	x0, x8, [x29, #-32]
	adrp	x8, #2568192
	ldr	x1, [x8, #1584]  // sel setHighlighted:
	sub	x0, x29, #32
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2588672
	ldr	x0, [x8, #2744]
	adrp	x8, #2211840
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #721504
	str	d0, [sp, #8]
	adr	x8, #68
	nop
	adrp	x9, #2211840
	add	x9, x9, #3824
	stp	x8, x9, [sp, #16]
	str	x20, [sp, #32]
	strb	w19, [sp, #40]
	adrp	x8, #2568192
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	nop
	ldr	d0, #721744
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret

// @function 1b0494 CLDEntryRow -cldTap v16@0:8
CLDEntryRow_cldTap_1b0494:
	b	sub_1af098

// @function 1b0528 CLDEntryRow -.cxx_destruct v16@0:8
CLDEntryRow__cxx_destruct_1b0528:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2592768
	ldrsw	x8, [x8, #4008]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2592768
	ldrsw	x8, [x8, #4012]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2592768
	ldrsw	x8, [x8, #4004]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2592768
	ldrsw	x8, [x8, #4000]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
