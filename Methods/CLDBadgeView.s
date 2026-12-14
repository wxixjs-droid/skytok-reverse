// @function 13d754 CLDBadgeView -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDBadgeView_initWithFrame__13d754:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #3063808
	ldr	x8, [x8, #1496]
	stp	x0, x8, [sp]
	adrp	x8, #3035136
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L13da24
	adrp	x8, #3059712
	ldr	x0, [x8, #2784]
	adrp	x8, #3035136
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3063808
	ldrsw	x9, [x8, #3440]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3059712
	ldr	x0, [x8, #2656]
	adrp	x8, #3035136
	ldr	x20, [x8, #3184]  // sel new
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3063808
	ldrsw	x24, [x8, #3444]
	ldr	x8, [x19, x24]
	str	x0, [x19, x24]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x24]
	adrp	x8, #3035136
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x22, #3059712
	ldr	x0, [x22, #2696]
	adrp	x8, #3039232
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, x24]
	adrp	x8, #3035136
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x22, #2696]
	adrp	x8, #3039232
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1191936
	ldr	d0, [x8, #1656]
	nop
	ldr	d1, [x8, #1672]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, x24]
	adrp	x8, #3035136
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, x24]
	adrp	x8, #3035136
	ldr	x22, [x8, #4016]  // sel setClipsToBounds:
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x24]
	adrp	x8, #3035136
	ldr	x21, [x8, #3160]  // sel setHidden:
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x25, #3059712
	ldr	x0, [x25, #2744]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3063808
	ldrsw	x23, [x8, #3448]
	ldr	x8, [x19, x23]
	str	x0, [x19, x23]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x23]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	adrp	x8, #3039232
	ldr	x22, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x19, x23]
	adrp	x8, #3035136
	ldr	x23, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x2, [x19, x24]
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x0, [x25, #2744]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3063808
	ldrsw	x20, [x8, #3452]
	ldr	x8, [x19, x20]
	str	x0, [x19, x20]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x20]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x2, [x19, x20]
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #3059712
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	adrp	x8, #3051520
	ldr	x3, [x8, #2304]  // sel cldTap:
	adrp	x8, #3039232
	ldr	x20, [x8, #3880]  // sel initWithTarget:action:
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3039232
	ldr	x22, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3059712
	ldr	x0, [x8, #3616]
	bl	imp_objc_alloc
	adrp	x8, #3051520
	ldr	x3, [x8, #2312]  // sel cldPan:
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3035136
	ldr	x1, [x8, #3296]  // sel setDelegate:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L13da24:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	add	sp, sp, #96
	ret

// @function 13da44 CLDBadgeView -applyBadges: v24@0:8@16
CLDBadgeView_applyBadges__13da44:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #656
	mov	x24, x0
	adrp	x8, #2682880
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3035136
	ldr	x22, [x8, #3520]  // sel count
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #3063808
	ldrsw	x20, [x8, #3456]
	ldr	x0, [x24, x20]
	str	x22, [sp, #224]
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x19, x0
	str	x24, [sp, #56]
	b.ne	L13dd98
	str	x20, [sp, #208]
	mov	x20, #0
	adrp	x8, #3035136
	ldr	x22, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #3039232
	ldr	x19, [x8, #2464]  // sel bid
	adrp	x8, #3035136
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	str	x8, [sp, #216]
	adrp	x8, #3039232
	ldr	x9, [x8, #2672]  // sel c1
	nop
	ldr	x8, [x8, #2712]
	stp	x8, x9, [sp, #160]
	str	x19, [sp, #176]
L13dafc:
	mov	x0, x21
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	cmp	x20, x0
	b.hs	L13dda0
	mov	x0, x21
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x23, [sp, #208]
	ldr	x0, [x24, x23]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x26, [sp, #232]
	mov	x0, x26
	ldr	x1, [sp, #216]
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, L13dd10
	str	x27, [sp, #200]
	ldr	x27, [sp, #160]
	mov	x0, x21
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]
	mov	x26, x24
	ldr	x24, [sp, #168]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x19, x21
	mov	x21, x0
	ldr	x0, [x26, x23]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	w21, w0
	b.ne	L13dd18
	mov	x0, x19
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x26, x23]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x21, [sp, #144]
	cmp	x21, x0
	mov	x21, x19
	mov	x24, x26
	b.eq	L13dd30
	str	x0, [sp, #128]
	mov	x0, x21
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [x24, x23]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x21
	mov	x21, x0
	mov	x0, x26
	ldr	x1, [sp, #216]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	mov	x21, x19
	bl	imp_objc_release
	mov	x0, x24
	ldr	x24, [sp, #56]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	b	L13dd34
L13dd10:
	mov	w23, #0
	b	L13dd68
L13dd18:
	mov	w23, #0
	mov	x21, x19
	ldr	x19, [sp, #176]
	mov	x24, x26
	ldp	x26, x27, [sp, #192]
	b	L13dd58
L13dd30:
	mov	w23, #1
L13dd34:
	ldr	x19, [sp, #176]
	ldp	x26, x27, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
L13dd58:
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L13dd68:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	add	x20, x20, #1
	tbnz	w23, #0, L13dafc
	mov	w19, #0
	b	L13dda4
L13dd98:
	mov	w19, #0
	b	L13dda8
L13dda0:
	mov	w19, #1
L13dda4:
	ldr	x20, [sp, #208]
L13dda8:
	adrp	x8, #3035136
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x8, [x24, x20]
	str	x0, [x24, x20]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w2, eq
	adrp	x8, #3035136
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x24
	bl	imp_objc_msgSend
	ldr	x1, [x24, x20]
	mov	x0, x24
	bl	sub_147f68
	tbnz	w19, #0, L13e308
L13ddfc:
	str	x21, [sp, #8]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #336]
	stp	q0, q0, [sp, #304]
	adrp	x8, #3063808
	ldrsw	x8, [x8, #3440]
	str	x8, [sp, #48]
	ldr	x0, [x24, x8]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3035136
	ldr	x25, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #304
	sub	x3, x29, #256
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L13deb0
	mov	x20, x0
	ldr	x8, [sp, #320]
	ldr	x22, [x8]
	adrp	x23, #3039232
L13de54:
	mov	x24, #0
	ldr	x21, [x23, #1248]
L13de5c:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L13de74
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L13de74:
	ldr	x8, [sp, #312]
	ldr	x0, [x8, x24, lsl #3]
	mov	x1, x21
	bl	imp_objc_msgSend
	add	x24, x24, #1
	cmp	x24, x20
	b.lo	L13de5c
	add	x2, sp, #304
	sub	x3, x29, #256
	mov	x0, x19
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L13de54
L13deb0:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x8, x19, [sp, #48]
	ldr	x0, [x19, x8]
	adrp	x8, #3039232
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #240]
	ldr	x0, [sp, #8]
	bl	imp_objc_retain
	add	x2, sp, #240
	add	x3, sp, #368
	str	x0, [sp, #24]
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #216]
	cbz	x0, L13e2ec
	ldr	x8, [sp, #256]
	ldr	x9, [x8]
	fmov	d8, #1.00000000
	adrp	x8, #3063808
	ldrsw	x8, [x8, #3448]
	stp	x8, x9, [sp, #32]
	str	x25, [sp, #16]
L13df1c:
	mov	x28, #0
	adrp	x8, #3035136
	ldr	x9, [x8, #3184]  // sel new
	nop
	ldr	x8, [x8, #4016]
	stp	x8, x9, [sp, #224]
	adrp	x8, #3035136
	ldr	x9, [x8, #2984]  // sel layer
	adrp	x8, #3039232
	ldr	x8, [x8, #2672]  // sel c1
	stp	x8, x9, [sp, #200]
	adrp	x8, #3039232
	ldr	x9, [x8, #2680]  // sel colorFromHex:
	adrp	x8, #3035136
	ldr	x8, [x8, #3136]  // sel CGColor
	stp	x8, x9, [sp, #184]
	adrp	x8, #3047424
	ldr	x9, [x8, #1800]  // sel c2
	adrp	x8, #3035136
	ldr	x8, [x8, #2768]  // sel arrayWithObjects:count:
	stp	x8, x9, [sp, #168]
	adrp	x8, #3035136
	ldr	x9, [x8, #4064]  // sel setColors:
	nop
	ldr	x8, [x8, #4072]
	stp	x8, x9, [sp, #152]
	adrp	x8, #3035136
	ldr	x9, [x8, #4080]  // sel setEndPoint:
	adrp	x8, #3039232
	ldr	x8, [x8]  // sel addSublayer:
	stp	x8, x9, [sp, #136]
	adrp	x8, #3039232
	ldr	x9, [x8, #104]  // sel whiteColor
	adrp	x8, #3035136
	ldr	x8, [x8, #3104]  // sel setTintColor:
	stp	x8, x9, [sp, #120]
	adrp	x8, #3035136
	ldr	x9, [x8, #3016]  // sel setContentMode:
	nop
	ldr	x8, [x8, #3032]
	stp	x8, x9, [sp, #104]
	adrp	x8, #3043328
	ldr	x9, [x8, #1560]  // sel setIsAccessibilityElement:
	adrp	x8, #3039232
	ldr	x8, [x8, #2504]  // sel title
	stp	x8, x9, [sp, #88]
	adrp	x8, #3035136
	ldr	x9, [x8, #3624]  // sel setAccessibilityLabel:
	adrp	x8, #3043328
	ldr	x8, [x8, #1824]  // sel setAccessibilityTraits:
	stp	x8, x9, [sp, #72]
	adrp	x8, #3035136
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #64]
L13dff4:
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	ldr	x9, [sp, #40]
	cmp	x8, x9
	b.eq	L13e010
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
L13e010:
	ldr	x8, [sp, #248]
	ldr	x19, [x8, x28, lsl #3]
	adrp	x8, #3055616
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x22, x0
	ldr	x1, [sp, #224]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x24, [sp, #208]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3055616
	ldr	x21, [x8, #2832]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x25, #3055616
	ldr	x24, [x25, #2640]
	mov	x0, x19
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x27, [sp, #192]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	ldr	x20, [sp, #184]
	mov	x1, x20
	bl	imp_objc_msgSend
	stur	x0, [x29, #-128]
	ldr	x25, [x25, #2640]
	mov	x0, x19
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x27
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	stur	x0, [x29, #-120]
	adrp	x8, #3055616
	ldr	x0, [x8, #2592]
	sub	x2, x29, #128
	ldr	x1, [sp, #168]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x21
	ldr	x1, [sp, #160]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x21
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #144]
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	ldr	x1, [sp, #136]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3055616
	ldr	x0, [x8, #2648]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3055616
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	ldr	x1, [sp, #120]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #112]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #224]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x19
	bl	sub_13e374
	mov	x0, x22
	ldr	x20, [sp, #104]
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #96]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	ldr	x1, [sp, #80]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2678784
	ldr	x8, [x8, #352]
	ldr	x2, [x8]
	mov	x0, x22
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	ldr	x19, [sp, #56]
	ldr	x8, [sp, #32]
	ldr	x0, [x19, x8]
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	ldr	x8, [sp, #48]
	ldr	x0, [x19, x8]
	ldr	x1, [sp, #64]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	add	x28, x28, #1
	ldr	x8, [sp, #216]
	cmp	x28, x8
	b.lo	L13dff4
	add	x2, sp, #240
	add	x3, sp, #368
	ldp	x1, x0, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #216]
	cbnz	x0, L13df1c
L13e2ec:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	adrp	x8, #3039232
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x21, [sp, #8]
L13e308:
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2678784
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L13e34c
	add	sp, sp, #656
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L13e34c:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L13e36c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	ldr	x24, [sp, #56]
	tbz	w19, #0, L13ddfc
	b	L13e308
L13e36c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 13e51c CLDBadgeView -folds B16@0:8
CLDBadgeView_folds_13e51c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3059712
	ldrsw	x8, [x8, #3456]
	ldr	x0, [x0, x8]
	adrp	x8, #3031040
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.lo	L13e590
	adrp	x8, #3055616
	ldr	x0, [x8, #2568]
	adrp	x8, #3031040
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3031040
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2809856  // str "badges.fold"
	add	x2, x2, #928
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	b	L13e594
L13e590:
	mov	w0, #0
L13e594:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 13e5a0 CLDBadgeView -fitCount:maxWidth: Q32@0:8d16d24
CLDBadgeView_fitCount_maxWidth__13e5a0:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	mov	x19, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #2320]  // sel folds
	bl	imp_objc_msgSend
	cbz	w0, L13e604
	fmov	d0, #0.25000000
	fmul	d0, d9, d0
	frintm	d0, d0
	fadd	d1, d0, d9
	fmov	d2, #3.00000000
	fmul	d2, d1, d2
	fsub	d2, d2, d0
	fcmp	d2, d8
	b.ls	L13e660
	fadd	d1, d1, d1
	fsub	d0, d1, d0
	fcmp	d0, d8
	cset	w0, ls
	b	L13e664
L13e604:
	adrp	x8, #3059712
	ldrsw	x8, [x8, #3456]
	ldr	x0, [x19, x8]
	adrp	x8, #3031040
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	fmov	d0, #0.25000000
	fmul	d0, d9, d0
	frintm	d0, d0
	fadd	d1, d0, d9
	ucvtf	d2, x0
	fmul	d2, d1, d2
	fsub	d2, d2, d0
	cmp	x0, #0
	fmov	d3, xzr
	fcsel	d2, d3, d2, eq
	fcmp	d2, d8
	b.ls	L13e664
	fadd	d1, d1, d1
	fsub	d0, d1, d0
	fcmp	d0, d8
	csel	x0, x0, xzr, ls
	b	L13e664
L13e660:
	mov	w0, #2
L13e664:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 13e674 CLDBadgeView -widthForHeight:maxWidth: d32@0:8d16d24
CLDBadgeView_widthForHeight_maxWidth__13e674:
	stp	d11, d10, [sp, #-80]!
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	v9.16b, v1.16b
	mov	v8.16b, v0.16b
	mov	x20, x0
	adrp	x8, #3059712
	ldrsw	x8, [x8, #3456]
	ldr	x0, [x0, x8]
	adrp	x8, #3031040
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	fmov	d10, xzr
	fcmp	d8, #0.0
	ccmp	x0, #0, #4, hi
	b.eq	L13e760
	mov	x19, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #2320]  // sel folds
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #2328]  // sel fitCount:maxWidth:
	mov	x0, x20
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	cbz	w21, L13e720
	fcmp	d9, d8
	b.lt	L13e760
	add	x8, x0, #1
	ucvtf	d0, x8
	fmov	d1, #0.25000000
	fmul	d1, d8, d1
	frintm	d1, d1
	fadd	d2, d1, d8
	fmul	d0, d2, d0
	fsub	d10, d0, d1
	b	L13e760
L13e720:
	cmp	x0, x19
	b.ne	L13e754
	ucvtf	d0, x19
	fmov	d1, #0.25000000
	fmul	d1, d8, d1
	frintm	d1, d1
	fadd	d2, d1, d8
	fmul	d0, d2, d0
	fsub	d0, d0, d1
	frintm	d1, d9
	fcmp	d0, d1
	fcsel	d10, d0, d1, mi
	b	L13e760
L13e754:
	fcmp	d9, d8
	fmov	d0, xzr
	fcsel	d10, d8, d0, ge
L13e760:
	mov	v0.16b, v10.16b
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #80
	ret

// @function 13e77c CLDBadgeView -widthForHeight: d24@0:8d16
CLDBadgeView_widthForHeight__13e77c:
	adrp	x8, #3035136
	ldr	x1, [x8, #3472]  // sel widthForHeight:maxWidth:
	mov	x8, #9218868437227405311
	fmov	d1, x8
	b	imp_objc_msgSend

// @function 13e790 CLDBadgeView -layoutSubviews v16@0:8
CLDBadgeView_layoutSubviews_13e790:
	sub	sp, sp, #416
	stp	d15, d14, [sp, #256]
	stp	d13, d12, [sp, #272]
	stp	d11, d10, [sp, #288]
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x19, x0
	adrp	x8, #3059712
	ldr	x8, [x8, #1496]
	stp	x0, x8, [x29, #-168]
	adrp	x8, #3035136
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	sub	x0, x29, #168
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3031040
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fcmp	d3, #0.0
	b.ls	L13f490
	mov	v8.16b, v3.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fmov	d13, #0.50000000
	fadd	d1, d2, d13
	adrp	x8, #3047424
	ldr	x1, [x8, #2328]  // sel fitCount:maxWidth:
	mov	x0, x19
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #3059712
	ldrsw	x25, [x8, #3460]
	str	x0, [x19, x25]
	nop
	ldrsw	x23, [x8, #3456]
	ldr	x0, [x19, x23]
	adrp	x8, #3031040
	ldr	x27, [x8, #3520]  // sel count
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x20, x0
	fmov	d0, #0.25000000
	fmul	d0, d8, d0
	frintm	d9, d0
	fadd	d15, d8, d9
	ldr	x22, [x19, x25]
	ldr	x0, [x19, x23]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x1, x21
	adrp	x21, #3059712
	cmp	x22, x0
	str	x1, [sp, #192]
	b.ne	L13e8fc
	ucvtf	d0, x20
	fmul	d0, d15, d0
	fsub	d9, d0, d9
	mov	x0, x19
	bl	imp_objc_msgSend
	fadd	d0, d2, d13
	fcmp	d9, d0
	cset	w8, gt
	adrp	x9, #3059712
	ldrsw	x9, [x9, #3464]
	add	x20, x19, x9
	strb	w8, [x20]
	b.le	L13e90c
	adrp	x8, #3059712
	ldrsw	x8, [x8, #3472]
	ldrb	w8, [x19, x8]
	cbnz	w8, L13e914
	ldrsw	x22, [x21, #3468]
	ldr	d10, [x19, x22]
	mov	x0, x19
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	fsub	d0, d9, d2
	fcmp	d10, d0
	fcsel	d0, d10, d0, mi
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	str	d0, [x19, x22]
	b	L13e914
L13e8fc:
	adrp	x8, #3059712
	ldrsw	x8, [x8, #3464]
	add	x20, x19, x8
	strb	wzr, [x20]
L13e90c:
	ldrsw	x8, [x21, #3468]
	str	xzr, [x19, x8]
L13e914:
	adrp	x8, #1187840
	ldr	d0, [x8, #1792]
	fmul	d0, d8, d0
	frinta	d10, d0
	mov	x0, x19
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	fneg	d5, d10
	fmov	d4, xzr
	bl	imp_CGRectInset
	adrp	x8, #3059712
	ldrsw	x22, [x8, #3448]
	ldr	x0, [x19, x22]
	adrp	x8, #3031040
	ldr	x1, [x8, #3120]  // sel setFrame:
	stur	x1, [x29, #-192]
	bl	imp_objc_msgSend
	ldrb	w2, [x20]
	ldr	x0, [x19, x22]
	adrp	x8, #3031040
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	str	x1, [sp, #160]
	bl	imp_objc_msgSend
	ldrsw	x8, [x21, #3468]
	ldr	d0, [x19, x8]
	fneg	d9, d0
	adrp	x20, #3055616
	ldr	x0, [x20, #2856]
	adrp	x8, #3035136
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	adrp	x8, #3035136
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3059712
	ldrsw	x28, [x8, #3440]
	ldr	x0, [x19, x28]
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x13, #3031040
	adrp	x12, #3035136
	adrp	x11, #3031040
	adrp	x10, #3031040
	adrp	x9, #3031040
	str	x23, [sp, #184]
	str	x27, [sp, #168]
	cbz	x0, L13ef8c
	mov	x24, #0
	adrp	x8, #1482752
	ldr	d0, [x8, #1824]
	fmul	d0, d8, d0
	frintm	d12, d0
	ldr	x8, [x11, #3632]
	stur	x8, [x29, #-184]
	ldr	x26, [x13, #3160]
	adrp	x8, #3035136
	ldr	x20, [x8, #1464]  // sel isHidden
	ldr	x8, [x10, #2984]
	str	x8, [sp, #200]
	ldr	x8, [x9, #2992]
	str	x8, [sp, #176]
	adrp	x8, #3035136
	ldr	x9, [x8, #184]  // sel sublayers
	adrp	x8, #3031040
	ldr	x8, [x8, #3560]  // sel firstObject
	stp	x8, x9, [sp, #128]
	ldr	x8, [x12, #1304]
	str	x8, [sp, #120]
	adrp	x8, #3035136
	ldr	x8, [x8, #256]  // sel tag
	stur	x8, [x29, #-176]
	adrp	x8, #3031040
	ldr	x9, [x8, #3592]  // sel image
	adrp	x8, #3035136
	ldr	x8, [x8, #2136]  // sel CGImage
	stp	x8, x9, [sp, #96]
	adrp	x8, #3035136
	ldr	x8, [x8, #4040]  // sel mask
	str	x8, [sp, #72]
	adrp	x8, #3035136
	adrp	x9, #2678784
	ldr	x9, [x9, #944]
	ldr	x10, [x8, #2144]
	ldr	x8, [x9]
	stp	x8, x10, [sp, #56]
	adrp	x8, #3039232
	ldr	x9, [x8, #1744]  // sel setContentsGravity:
	adrp	x8, #3035136
	ldr	x8, [x8, #1968]  // sel scale
	stp	x8, x9, [sp, #40]
	adrp	x8, #3035136
	ldr	x9, [x8, #2152]  // sel setContentsScale:
	nop
	ldr	x8, [x8, #4064]
	stp	x8, x9, [sp, #24]
	fmul	d11, d8, d13
	fsub	d0, d8, d12
	fmul	d14, d0, d13
	adrp	x8, #1187840
	ldr	d0, [x8, #3144]
	fmul	d0, d8, d0
	str	d0, [sp, #88]
	adrp	x8, #3043328
	ldr	x8, [x8, #712]  // sel external
	str	x8, [sp, #16]
	adrp	x8, #1187840
	ldr	d0, [x8, #1888]
	fmul	d0, d8, d0
	frinta	d0, d0
	fneg	d0, d0
	str	d0, [sp, #8]
	ldur	x23, [x29, #-192]
	str	x26, [sp, #80]
	stp	x20, x25, [sp, #144]
	str	x28, [sp, #112]
L13eae8:
	ldr	x0, [x19, x28]
	ldur	x1, [x29, #-184]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x8, [x19, x25]
	cmp	x24, x8
	cset	w2, hs
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L13ef68
	mov	x0, x22
	mov	x1, x23
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x21, [sp, #200]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, xzr
	ldr	x28, [sp, #176]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #160]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x23
	mov	x23, x0
	ldr	x25, [sp, #128]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	ldur	x1, [x29, #-176]
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.eq	L13ecbc
	mov	x0, x25
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x23, L13ecbc
	mov	x0, x20
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	fmov	d0, xzr
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L13ee5c
	mov	x0, x23
	bl	imp_objc_retain
	b	L13ee74
L13ecbc:
	mov	x0, x25
	ldur	x23, [x29, #-176]
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #2
	cset	w2, eq
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x21, [sp, #192]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x28
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v0.16b, v14.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v12.16b
	cmp	x0, #2
	b.ne	L13ed4c
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
L13ed4c:
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x25
	ldur	x23, [x29, #-176]
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #2
	fmov	d0, xzr
	ldr	d1, [sp, #88]
	fcsel	d13, d1, d0, eq
	mov	x0, x25
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x28
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #2
	ldr	x27, [sp, #168]
	ldr	x28, [sp, #112]
	b.ne	L13ef4c
	ldr	x8, [sp, #184]
	ldr	x0, [x19, x8]
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x24, x0
	b.hs	L13ef4c
	ldr	x8, [sp, #184]
	ldr	x0, [x19, x8]
	ldur	x1, [x29, #-184]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w23, L13ef4c
	mov	x0, x22
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	ldr	d4, [sp, #8]
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	mov	x0, x25
	ldur	x1, [x29, #-192]
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	fmov	d0, xzr
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	b	L13ef44
L13ee5c:
	adrp	x8, #3055616
	ldr	x0, [x8, #3496]
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L13ee74:
	mov	x21, x0
	ldr	x27, [sp, #168]
	ldr	x28, [sp, #112]
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x0, x21
	ldur	x1, [x29, #-192]
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x26, [sp, #104]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	ldp	x1, x2, [sp, #48]
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	ldr	x1, [sp, #24]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x26, [sp, #80]
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
L13ef44:
	mov	x0, x21
	bl	imp_objc_release
L13ef4c:
	fadd	d9, d15, d9
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x23, [x29, #-192]
	ldp	x20, x25, [sp, #144]
L13ef68:
	mov	x0, x22
	bl	imp_objc_release
	add	x24, x24, #1
	ldr	x0, [x19, x28]
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x24, x0
	b.lo	L13eae8
	b	L13ef90
L13ef8c:
	ldur	x23, [x29, #-192]
L13ef90:
	adrp	x8, #3055616
	ldr	x0, [x8, #2856]
	adrp	x8, #3035136
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	ldr	x26, [sp, #184]
	ldr	x0, [x19, x26]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x21, [x19, x25]
	adrp	x8, #3047424
	ldr	x1, [x8, #2320]  // sel folds
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L13f330
	adrp	x8, #3059712
	ldrsw	x8, [x8, #3444]
	ldr	x0, [x19, x8]
	adrp	x8, #3031040
	ldr	x21, [x8, #3160]  // sel setHidden:
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3059712
	mov	x20, x27
	ldrsw	x27, [x8, #3452]
	ldr	x0, [x19, x27]
	str	x21, [sp, #144]
	mov	x1, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	fmov	d1, xzr
	mov	x1, x23
	mov	v0.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x26]
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #9
	mov	w8, #9
	csel	x28, x0, x8, lo
	cmp	x28, #4
	mov	w8, #2
	cinc	x8, x8, hi
	stur	x8, [x29, #-176]
	ldr	x0, [x19, x27]
	adrp	x24, #3031040
	ldr	x22, [x24, #1304]  // sel subviews
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	x23, #8
	fmov	d12, #0.50000000
	b.hi	L13f114
	adrp	x8, #3026944
	ldr	x21, [x8, #3184]  // sel new
	nop
	ldr	x23, [x8, #3032]
	ldr	x22, [x24, #1304]
	adrp	x26, #3051520
	ldr	x20, [sp, #168]
L13f0b0:
	ldr	x24, [x19, x27]
	ldr	x0, [x26, #2744]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x19, x27]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	cmp	x25, #9
	b.lo	L13f0b0
	ldr	x26, [sp, #184]
L13f114:
	mov	x21, #0
	cmp	x28, #4
	cset	w8, hi
	adrp	x9, #1187840
	add	x9, x9, #144
	ldr	d0, [x9, w8, uxtw #3]
	fmul	d0, d8, d0
	frintm	d0, d0
	ldur	x9, [x29, #-176]
	sub	x8, x9, #1
	ucvtf	d1, x8
	fmul	d1, d0, d1
	ucvtf	d2, x9
	fsub	d3, d8, d1
	fdiv	d3, d3, d2
	frintm	d9, d3
	fmul	d2, d9, d2
	fadd	d1, d1, d2
	fsub	d1, d8, d1
	fmul	d1, d1, d12
	frintm	d10, d1
	adrp	x8, #3026944
	ldr	x23, [x8, #3632]  // sel objectAtIndexedSubscript:
	fadd	d11, d0, d9
	fmul	d8, d9, d12
	nop
	ldr	x8, [x8, #2984]
	stur	x8, [x29, #-184]
	adrp	x8, #3026944
	ldr	x9, [x8, #2992]  // sel setCornerRadius:
	adrp	x8, #3043328
	ldr	x8, [x8, #2336]  // sel hasTint
	stp	x8, x9, [sp, #192]
	adrp	x8, #3031040
	ldr	x9, [x8, #2672]  // sel c1
	adrp	x8, #3043328
	ldr	x8, [x8, #2344]  // sel tintHex
	stp	x8, x9, [sp, #168]
	adrp	x8, #3031040
	ldr	x9, [x8, #2680]  // sel colorFromHex:
	adrp	x8, #3026944
	ldr	x8, [x8, #2976]  // sel setBackgroundColor:
	stp	x8, x9, [sp, #152]
	ldr	x20, [sp, #144]
L13f1c4:
	ldr	x0, [x19, x27]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	cmp	x21, x28
	b.hs	L13f308
	ldr	x0, [x19, x26]
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cmp	x0, #0
	cset	w2, eq
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x25, L13f318
	ldur	x9, [x29, #-176]
	udiv	x8, x21, x9
	msub	x9, x8, x9, x21
	ucvtf	d0, x9
	fmul	d0, d11, d0
	fadd	d0, d10, d0
	ucvtf	d1, x8
	fmul	d1, d11, d1
	fadd	d1, d10, d1
	mov	x0, x24
	ldur	x1, [x29, #-192]
	mov	v2.16b, v9.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	ldur	x1, [x29, #-184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #200]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3051520
	ldr	x26, [x8, #2640]
	mov	x0, x25
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	cmp	w0, #0
	ldp	x9, x8, [sp, #168]
	csel	x1, x9, x8, ne
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	ldr	x1, [sp, #152]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	ldr	x26, [sp, #184]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	b	L13f318
L13f308:
	mov	x0, x24
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
L13f318:
	mov	x0, x24
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x21, #9
	b.ne	L13f1c4
	b	L13f490
L13f330:
	sub	x22, x20, x21
	adrp	x8, #3055616
	ldrsw	x8, [x8, #3452]
	ldr	x0, [x19, x8]
	adrp	x8, #3026944
	ldr	x20, [x8, #3160]  // sel setHidden:
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	cmp	x22, #0
	cset	w2, eq
	adrp	x8, #3055616
	ldrsw	x21, [x8, #3444]
	ldr	x0, [x19, x21]
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x22, L13f490
	adrp	x8, #3051520
	ldr	x0, [x8, #2632]
	adrp	x8, #3031040
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x22, [sp]
	adrp	x2, #2850816  // str "%lu+"
	add	x2, x2, #2112
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, x21]
	adrp	x8, #3026944
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3051520
	ldr	x0, [x8, #3112]
	fmov	d0, #0.50000000
	fmul	d10, d8, d0
	adrp	x8, #2674688
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	adrp	x8, #3031040
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, x21]
	adrp	x8, #3026944
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	adrp	x8, #3031040
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #9218868437227405311
	fmov	d0, x8
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #1183744
	ldr	d1, [x8, #1576]
	fmul	d1, d8, d1
	fadd	d0, d1, d0
	fcmp	d8, d0
	fcsel	d2, d0, d8, mi
	ldr	x0, [x19, x21]
	fmov	d1, xzr
	ldur	x1, [x29, #-192]
	mov	v0.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	adrp	x8, #3026944
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3026944
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L13f490:
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	ldp	d11, d10, [sp, #288]
	ldp	d13, d12, [sp, #272]
	ldp	d15, d14, [sp, #256]
	add	sp, sp, #416
	ret

// @function 13f4c0 CLDBadgeView -gestureRecognizerShouldBegin: B24@0:8@16
CLDBadgeView_gestureRecognizerShouldBegin__13f4c0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3051520
	ldr	x0, [x8, #3616]
	adrp	x8, #3026944
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3026944
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L13f54c
	adrp	x8, #3055616
	ldrsw	x8, [x8, #3464]
	ldrb	w8, [x20, x8]
	cbz	w8, L13f554
	adrp	x8, #3035136
	ldr	x1, [x8, #2080]  // sel velocityInView:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	fabs	d0, d0
	fabs	d1, d1
	adrp	x8, #1183744
	ldr	d2, [x8, #1984]
	fmul	d1, d1, d2
	fcmp	d0, d1
	cset	w20, gt
	b	L13f558
L13f54c:
	mov	w20, #1
	b	L13f558
L13f554:
	mov	w20, #0
L13f558:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 13f570 CLDBadgeView -cldPan: v24@0:8@16
CLDBadgeView_cldPan__13f570:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3026944
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	adrp	x8, #3055616
	ldrsw	x8, [x8, #3456]
	ldr	x0, [x20, x8]
	adrp	x8, #3026944
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	ucvtf	d0, x0
	fmov	d1, #0.25000000
	fmul	d1, d8, d1
	frintm	d1, d1
	fadd	d2, d8, d1
	fmul	d0, d2, d0
	fsub	d8, d0, d1
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	fsub	d8, d8, d2
	fmov	d9, xzr
	adrp	x8, #3031040
	ldr	x21, [x8, #1400]  // sel state
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x23, #3055616
	adrp	x22, #3055616
	cmp	x0, #1
	b.ne	L13f644
	ldrsw	x8, [x23, #3468]
	ldr	x9, [x20, x8]
	adrp	x8, #3055616
	ldrsw	x8, [x8, #3476]
	str	x9, [x20, x8]
	ldrsw	x9, [x22, #3472]
	mov	w10, #1
	strb	w10, [x20, x9]
	b	L13f64c
L13f644:
	adrp	x8, #3055616
	ldrsw	x8, [x8, #3476]
L13f64c:
	fmaxnm	d8, d8, d9
	ldr	d9, [x20, x8]
	adrp	x8, #3035136
	ldr	x1, [x8, #2072]  // sel translationInView:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	fsub	d9, d9, d0
	fcmp	d9, #0.0
	b.pl	L13f688
	fneg	d0, d9
	fsqrt	d0, d0
	fmov	d1, #-2.00000000
	fmul	d9, d0, d1
	b	L13f6a0
L13f688:
	fcmp	d9, d8
	b.le	L13f6a0
	fsub	d0, d9, d8
	fsqrt	d0, d0
	fadd	d0, d0, d0
	fadd	d9, d8, d0
L13f6a0:
	ldrsw	x23, [x23, #3468]
	str	d9, [x20, x23]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.eq	L13f6d0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.ne	L13f758
L13f6d0:
	fcmp	d8, d9
	fcsel	d0, d8, d9, mi
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	str	d0, [x20, x23]
	ldrsw	x8, [x22, #3472]
	strb	wzr, [x20, x8]
	adrp	x8, #3051520
	ldr	x0, [x8, #2744]
	adrp	x8, #2674688
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1183744
	ldr	d0, [x8, #1600]
	adr	x8, #132
	nop
	adrp	x9, #2674688
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	adrp	x8, #3026944
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #1183744
	ldr	d0, [x8, #1880]
	nop
	ldr	d2, [x8, #1608]
	fmov	d1, xzr
	fmov	d3, xzr
	add	x3, sp, #8
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	b	L13f768
L13f758:
	adrp	x8, #3031040
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, x20
	bl	imp_objc_msgSend
L13f768:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #128
	ret

// @function 13f79c CLDBadgeView -pointInside:withEvent: B40@0:8{CGPoint=dd}16@32
CLDBadgeView_pointInside_withEvent__13f79c:
	stp	d11, d10, [sp, #-64]!
	stp	d9, d8, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	mov	x19, x0
	adrp	x8, #3026944
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x8, #4629700416936869888
	fmov	d0, x8
	fsub	d0, d0, d3
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	fmov	d1, xzr
	fmaxnm	d10, d0, d1
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fneg	d5, d10
	fmov	d4, #-4.00000000
	bl	imp_CGRectInset
	mov	v4.16b, v9.16b
	mov	v5.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #64
	b	imp_CGRectContainsPoint

// @function 13f81c CLDBadgeView -cldTap: v24@0:8@16
CLDBadgeView_cldTap__13f81c:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3055616
	ldrsw	x23, [x8, #3456]
	ldr	x0, [x20, x23]
	adrp	x8, #3026944
	ldr	x21, [x8, #3520]  // sel count
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L13f93c
	adrp	x8, #3031040
	ldr	x1, [x8, #1368]  // sel locationInView:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #3026944
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3055616
	ldrsw	x8, [x8, #3468]
	ldr	d0, [x20, x8]
	fadd	d0, d8, d0
	fmov	d1, #0.25000000
	fmul	d1, d3, d1
	frintm	d1, d1
	fadd	d1, d3, d1
	fdiv	d0, d0, d1
	frintm	d0, d0
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	fcvtzu	x24, d0
	adrp	x8, #3043328
	ldr	x1, [x8, #2320]  // sel folds
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L13f8e8
	adrp	x8, #3055616
	ldrsw	x8, [x8, #3460]
	ldr	x8, [x20, x8]
	cmp	x8, x24
	b.ls	L13f924
L13f8e8:
	adrp	x8, #3051520
	ldr	x22, [x8, #3848]
	ldr	x20, [x20, x23]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	sub	x8, x0, #1
	cmp	x8, x24
	csel	x3, x24, x8, hi
	adrp	x8, #3039232
	ldr	x1, [x8, #776]  // sel showBadges:startingAt:
	mov	x0, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	b	L13f93c
L13f924:
	adrp	x8, #3051520
	ldr	x0, [x8, #3848]
	ldr	x2, [x20, x23]
	adrp	x8, #3043328
	ldr	x1, [x8, #2352]  // sel showList:
	bl	imp_objc_msgSend
L13f93c:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release

// @function 13f958 CLDBadgeView -.cxx_destruct v16@0:8
CLDBadgeView__cxx_destruct_13f958:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3055616
	ldrsw	x8, [x8, #3448]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3055616
	ldrsw	x8, [x8, #3452]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3055616
	ldrsw	x8, [x8, #3444]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3055616
	ldrsw	x8, [x8, #3440]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3055616
	ldrsw	x8, [x8, #3456]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
