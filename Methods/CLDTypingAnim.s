// @function c5ea4 CLDTypingAnim +style q16@0:8
CLDTypingAnim_class_style_c5ea4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3551232
	ldr	x0, [x8, #2568]
	adrp	x8, #3526656
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3526656
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3268608  // str "typing.style"
	add	x2, x2, #704
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function c5f00 CLDTypingAnim +dust B16@0:8
CLDTypingAnim_class_dust_c5f00:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3551232
	ldr	x0, [x8, #2568]
	adrp	x8, #3526656
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3526656
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3268608  // str "typing.delete"
	add	x2, x2, #928
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, Lc5f70
	adrp	x8, #3530752
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	b	Lc5f74
Lc5f70:
	mov	w20, #1
Lc5f74:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function c5f8c CLDTypingAnim +speed d16@0:8
CLDTypingAnim_class_speed_c5f8c:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #3551232
	ldr	x0, [x8, #2568]
	adrp	x8, #3526656
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3526656
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3268608  // str "typing.speed"
	add	x2, x2, #736
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3530752
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1683456
	ldr	d0, [x8, #1792]
	fcmp	d8, d0
	fmov	d0, #1.00000000
	fcsel	d0, d8, d0, gt
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function c6020 CLDTypingAnim +canvasOf: @24@0:8@16
CLDTypingAnim_class_canvasOf__c6020:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #544
	mov	x0, x2
	adrp	x8, #3170304
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	adrp	x8, #3325952  // str "TextLayoutCanvasView"
	add	x8, x8, #2464
	stp	q0, q0, [sp, #208]
	adrp	x9, #3325952  // str "TextContainerView"
	add	x9, x9, #2496
	adrp	x10, #3325952  // str "TextFieldCanvasView"
	add	x10, x10, #2528
	stp	x8, x9, [x29, #-248]
	stur	x10, [x29, #-232]
	adrp	x8, #3547136
	ldr	x0, [x8, #2592]
	adrp	x8, #3522560
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #248
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3522560
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #176
	sub	x3, x29, #224
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lc6374
	ldr	x8, [sp, #192]
	adrp	x9, #3526656
	adrp	x10, #3522560
	adrp	x23, #3547136
	ldr	x11, [x8]
	adrp	x25, #3522560
	adrp	x26, #3526656
	stp	x21, x20, [sp, #72]
	str	x22, [sp, #48]
	str	x11, [sp, #16]
Lc60f8:
	mov	x19, #0
	ldr	x8, [x9, #1440]
	str	x8, [sp, #56]
	ldr	x24, [x10, #3520]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #8]
	str	x24, [sp, #32]
Lc6118:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x11
	b.eq	Lc6130
	mov	x0, x21
	bl	imp_objc_enumerationMutation
Lc6130:
	ldr	x8, [sp, #184]
	str	x19, [sp, #24]
	ldr	x8, [x8, x19, lsl #3]
	str	x8, [sp, #104]
	ldr	x0, [x23, #2784]
	ldr	x1, [sp, #56]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w27, #0
	adrp	x8, #3522560
	ldr	x28, [x8, #3920]  // sel array
	str	x28, [sp, #40]
Lc616c:
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, Lc62fc
	str	w27, [sp, #68]
	ldr	x0, [x23, #2784]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	mov	x0, x19
	bl	imp_objc_retain
	add	x2, sp, #112
	add	x3, sp, #248
	str	x0, [sp, #88]
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lc62c0
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	str	x8, [sp, #96]
Lc61d4:
	mov	x24, #0
	ldr	x28, [x25, #2928]
	ldr	x22, [x26, #616]
	adrp	x8, #3526656
	ldr	x23, [x8, #1304]  // sel subviews
	nop
	ldr	x19, [x8, #1504]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
Lc61f8:
	mov	x27, x21
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	ldr	x9, [sp, #96]
	cmp	x8, x9
	b.eq	Lc6218
	ldr	x0, [sp, #88]
	bl	imp_objc_enumerationMutation
Lc6218:
	ldr	x8, [sp, #120]
	ldr	x25, [x8, x24, lsl #3]
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	ldr	x2, [sp, #104]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	tbnz	w21, #0, Lc6348
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x21, x27
	mov	x0, x27
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x26, x24
	b.ne	Lc61f8
	add	x2, sp, #112
	add	x3, sp, #248
	ldr	x0, [sp, #88]
	ldr	x22, [sp, #48]
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x25, #3522560
	adrp	x26, #3526656
	cbnz	x0, Lc61d4
Lc62c0:
	ldr	x19, [sp, #88]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	w27, [sp, #68]
	add	w27, w27, #1
	mov	x19, x21
	cmp	w27, #5
	mov	x0, x21
	ldp	x21, x20, [sp, #72]
	adrp	x23, #3547136
	ldp	x24, x28, [sp, #32]
	b.ne	Lc616c
	b	Lc6300
Lc62fc:
	mov	x0, x19
Lc6300:
	bl	imp_objc_release
	ldp	x11, x19, [sp, #16]
	add	x19, x19, #1
	ldr	x8, [sp, #8]
	cmp	x19, x8
	b.ne	Lc6118
	add	x2, sp, #176
	sub	x3, x29, #224
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x11, [sp, #16]
	mov	x19, #0
	adrp	x9, #3526656
	adrp	x10, #3522560
	cbnz	x0, Lc60f8
	b	Lc6378
Lc6348:
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x20, [sp, #88]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x21, x20, [sp, #72]
	b	Lc6378
Lc6374:
	mov	x19, #0
Lc6378:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3170304
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lc63c4
	mov	x0, x19
	add	sp, sp, #544
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
Lc63c4:
	bl	imp___stack_chk_fail

// @function c63c8 CLDTypingAnim +textOf: @24@0:8@16
CLDTypingAnim_class_textOf__c63c8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x22, x2
	adrp	x8, #3547136
	ldr	x20, [x8, #3088]
	adrp	x8, #3522560
	ldr	x19, [x8, #2928]  // sel class
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3522560
	ldr	x20, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3522560
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3547136
	ldr	x0, [x8, #2632]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3264512  // str ""
	add	x8, x8, #2368
	cmp	w0, #0
	csel	x0, x22, x8, ne
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function c6494 CLDTypingAnim +attributedOf: @24@0:8@16
CLDTypingAnim_class_attributedOf__c6494:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x2
	adrp	x8, #3547136
	ldr	x21, [x8, #3088]
	adrp	x8, #3522560
	ldr	x22, [x8, #2928]  // sel class
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3522560
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3526656
	ldr	x1, [x8, #1656]  // sel attributedText
	mov	x0, x19
	bl	imp_objc_msgSend
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function c6518 CLDTypingAnim +updateMaskOf:anims: v32@0:8@16@24
CLDTypingAnim_class_updateMaskOf_anims__c6518:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #448
	mov	x20, x3
	mov	x0, x2
	adrp	x8, #3170304
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3522560
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	adrp	x8, #3547136
	ldr	x0, [x8, #2784]
	adrp	x8, #3522560
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	mov	x0, x20
	bl	imp_objc_retain
	adrp	x8, #3522560
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	sub	x3, x29, #256
	str	x0, [sp, #40]
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lc66c8
	mov	x24, x0
	ldr	x8, [sp, #128]
	ldr	x21, [x8]
Lc65f0:
	mov	x22, #0
	adrp	x8, #3534848
	ldr	x26, [x8, #2984]  // sel canvas
	nop
	ldr	x27, [x8, #2992]
	adrp	x8, #3526656
	ldr	x28, [x8, #3952]  // sel valueWithCGRect:
	adrp	x8, #3522560
	ldr	x20, [x8, #3936]  // sel addObject:
Lc6614:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	Lc662c
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
Lc662c:
	ldr	x8, [sp, #120]
	ldr	x25, [x8, x22, lsl #3]
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cmp	x23, x19
	b.ne	Lc669c
	adrp	x8, #3547136
	ldr	x23, [x8, #3360]
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [sp, #32]
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
Lc669c:
	add	x22, x22, #1
	cmp	x22, x24
	b.lo	Lc6614
	add	x2, sp, #112
	sub	x3, x29, #256
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, Lc65f0
Lc66c8:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	adrp	x8, #3522560
	ldr	x1, [x8, #3520]  // sel count
	ldr	x0, [sp, #32]
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x21, #3567616
	ldr	x1, [x21, #1912]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x20, Lc69d8
	ldr	x22, [sp, #16]
	cbnz	x23, Lc67a0
	adrp	x8, #3547136
	ldr	x0, [x8, #3376]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3170304
	ldr	x8, [x8, #912]
	ldr	x2, [x8]
	adrp	x8, #3534848
	ldr	x1, [x8, #3000]  // sel setFillRule:
	bl	imp_objc_msgSend
	adrp	x8, #3547136
	ldr	x0, [x8, #2696]
	adrp	x8, #3522560
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #3522560
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3530752
	ldr	x1, [x8, #824]  // sel setFillColor:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x1, [x21, #1912]
	mov	x0, x19
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
Lc67a0:
	str	x19, [sp, #8]
	adrp	x19, #3547136
	ldr	x0, [x19, #2856]
	adrp	x8, #3526656
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2856]
	adrp	x8, #3526656
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3522560
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x8, #3522560
	ldr	x1, [x8, #3120]  // sel setFrame:
	str	x23, [sp]
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x21, #3547136
	ldr	x20, [x21, #3200]
	adrp	x8, #1974272
	ldr	d4, [x8, #1664]
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	adrp	x8, #3530752
	ldr	x25, [x8, #1672]  // sel bezierPathWithRect:
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	ldr	x0, [sp, #32]
	bl	imp_objc_retain
	mov	x27, x0
	add	x2, sp, #48
	add	x3, sp, #176
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lc6934
	mov	x28, x0
	ldr	x8, [sp, #64]
	ldr	x22, [x8]
	fneg	d8, d8
	fneg	d9, d9
Lc688c:
	mov	x19, #0
	adrp	x8, #3526656
	ldr	x20, [x8, #4008]  // sel CGRectValue
	adrp	x8, #3530752
	ldr	x24, [x8, #928]  // sel appendPath:
Lc68a0:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	Lc68b8
	mov	x0, x27
	bl	imp_objc_enumerationMutation
Lc68b8:
	ldr	x8, [sp, #56]
	ldr	x0, [x8, x19, lsl #3]
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x23, [x21, #3200]
	mov	v4.16b, v8.16b
	mov	v5.16b, v9.16b
	bl	imp_CGRectOffset
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	add	x19, x19, #1
	cmp	x19, x28
	b.lo	Lc68a0
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x0, x27
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, Lc688c
Lc6934:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #3526656
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3526656
	ldr	x1, [x8, #4056]  // sel setPath:
	ldr	x19, [sp]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3526656
	ldr	x1, [x8, #4040]  // sel mask
	ldr	x22, [sp, #16]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cmp	x23, x19
	b.eq	Lc69ac
	adrp	x8, #3526656
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x0, x22
	mov	x2, x19
	bl	imp_objc_msgSend
Lc69ac:
	adrp	x8, #3547136
	ldr	x0, [x8, #2856]
	adrp	x8, #3526656
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [sp, #8]
	b	Lc6a10
Lc69d8:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x22, [sp, #16]
	cbz	x23, Lc6a10
	adrp	x8, #3526656
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x0, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x1, [x21, #1912]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
Lc6a10:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #3170304
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lc6a70
	add	sp, sp, #448
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
Lc6a70:
	bl	imp___stack_chk_fail

// @function c6a74 CLDTypingAnim +finish:of: v32@0:8@16@24
CLDTypingAnim_class_finish_of__c6a74:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x3
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3567616
	ldr	x1, [x8, #1920]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3534848
	ldr	x1, [x8, #3008]  // sel ghost
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3526656
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3526656
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #3534848
	ldr	x22, [x8, #2984]  // sel canvas
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbz	x23, Lc6b5c
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3534848
	ldr	x1, [x8, #3016]  // sel updateMaskOf:anims:
	mov	x0, x20
	mov	x2, x22
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
Lc6b5c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function c6b7c CLDTypingAnim +cancelAllOf: v24@0:8@16
CLDTypingAnim_class_cancelAllOf__c6b7c:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	str	x0, [sp, #16]
	adrp	x8, #3170304
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	adrp	x8, #3567616
	ldr	x1, [x8, #1920]
	str	x0, [sp, #24]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3522560
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	mov	x0, x22
	bl	imp_objc_retain
	adrp	x8, #3522560
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	stp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lc6cec
	mov	x23, x0
	ldr	x8, [sp, #48]
	ldr	x19, [x8]
Lc6c2c:
	mov	x20, #0
	adrp	x8, #3534848
	ldr	x24, [x8, #3008]  // sel ghost
	adrp	x8, #3522560
	ldr	x25, [x8, #2984]  // sel layer
	adrp	x8, #3534848
	ldr	x26, [x8, #3024]  // sel removeAllAnimations
	nop
	ldr	x27, [x8, #3032]
Lc6c50:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	Lc6c68
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
Lc6c68:
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x20, lsl #3]
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldp	x0, x3, [sp, #16]
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	add	x20, x20, #1
	cmp	x20, x23
	b.lo	Lc6c50
	add	x2, sp, #32
	add	x3, sp, #96
	ldp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, Lc6c2c
Lc6cec:
	ldr	x19, [sp, #8]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3170304
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lc6d40
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
Lc6d40:
	bl	imp___stack_chk_fail

// @function c6ec8 CLDTypingAnim +changed: v24@0:8@16
CLDTypingAnim_class_changed__c6ec8:
	sub	sp, sp, #464
	stp	d15, d14, [sp, #304]
	stp	d13, d12, [sp, #320]
	stp	d11, d10, [sp, #336]
	stp	d9, d8, [sp, #352]
	stp	x28, x27, [sp, #368]
	stp	x26, x25, [sp, #384]
	stp	x24, x23, [sp, #400]
	stp	x22, x21, [sp, #416]
	stp	x20, x19, [sp, #432]
	stp	x29, x30, [sp, #448]
	add	x29, sp, #448
	mov	x19, x0
	adrp	x8, #3170304
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #3534848
	ldr	x1, [x8, #3040]  // sel object
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3547136
	ldr	x0, [x8, #2744]
	adrp	x8, #3522560
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3522560
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, Lc72ec
	adrp	x8, #3526656
	ldr	x27, [x8, #1280]  // sel window
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, Lc72ec
	mov	x0, x20
	bl	sub_c6d44
	tbnz	w0, #0, Lc72ec
	adrp	x8, #3534848
	ldr	x1, [x8, #3048]  // sel textOf:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x22, #3567616
	ldr	x1, [x22, #1928]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3264512  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	str	x0, [sp, #200]
	mov	x0, x21
	bl	imp_objc_release
	adrp	x21, #3567616
	ldr	x1, [x21, #1936]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]
	ldr	x1, [x22, #1928]
	mov	x0, x20
	mov	x2, x28
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	ldr	x21, [x21, #1936]
	adrp	x8, #3530752
	ldr	x26, [x8, #3056]  // sel attributedOf:
	mov	x0, x19
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3530752
	ldr	x1, [x8, #3064]  // sel style
	str	x19, [sp, #168]
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	Lc72d4
	str	x0, [sp, #152]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3530752
	ldr	x21, [x8, #3072]  // sel isSecureTextEntry
	adrp	x8, #3518464
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	str	x1, [sp, #144]
	mov	x2, x21
	bl	imp_objc_msgSend
	str	x19, [sp, #176]
	str	x26, [sp, #136]
	cbz	w0, Lc70d0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	b	Lc70d4
Lc70d0:
	mov	w21, #0
Lc70d4:
	adrp	x8, #3518464
	ldr	x26, [x8, #2944]  // sel length
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x22, x0
	ldr	x19, [sp, #200]
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x22, x0
	str	x26, [sp, #160]
	str	x28, [sp, #184]
	b.hs	Lc7130
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	sub	x19, x22, x0
	b	Lc7134
Lc7130:
	mov	x19, #0
Lc7134:
	ldr	x26, [sp, #160]
	tbnz	w21, #0, Lc71ac
	adrp	x8, #3530752
	ldr	x1, [x8, #3080]  // sel markedTextRange
	ldr	x0, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x19, Lc71a8
	cbnz	x0, Lc71a8
	cmp	x19, #5
	b.lo	Lc7180
	adrp	x8, #3530752
	ldr	x1, [x8, #3088]  // sel dust
	ldr	x0, [sp, #168]
	bl	imp_objc_msgSend
	cmp	x19, #400
	b.hi	Lc71ac
	cbz	w0, Lc71ac
Lc7180:
	adrp	x8, #3530752
	ldr	x1, [x8, #3096]  // sel deleted:was:wasAttr:now:style:
	ldp	x0, x26, [sp, #168]
	mov	x2, x26
	ldp	x4, x3, [sp, #192]
	ldr	x28, [sp, #184]
	mov	x5, x28
	ldr	x6, [sp, #152]
	bl	imp_objc_msgSend
	b	Lc72cc
Lc71a8:
	bl	imp_objc_release
Lc71ac:
	ldr	x28, [sp, #184]
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x22, x0
	ldr	x19, [sp, #200]
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.ls	Lc7200
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	sub	x28, x22, x0
	tbz	w21, #0, Lc7208
	b	Lc72b4
Lc7200:
	mov	x28, #0
	tbnz	w21, #0, Lc72b4
Lc7208:
	adrp	x8, #3530752
	ldr	x1, [x8, #3080]  // sel markedTextRange
	ldr	x0, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w8, ne
	cmp	x28, #0
	cset	w9, eq
	orr	w19, w9, w8
	cmp	w19, #0
	csel	x0, x0, xzr, ne
	bl	imp_objc_release
	cmp	x28, #4
	b.hi	Lc72b4
	cbnz	w19, Lc72b4
	str	x24, [sp, #128]
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	cbz	x0, Lc7344
	mov	x24, x0
	ldr	x22, [sp, #184]
	mov	x21, #0
	adrp	x8, #3526656
	ldr	x26, [x8, #600]  // sel characterAtIndex:
Lc7274:
	mov	x0, x22
	mov	x1, x26
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x19, x0
	ldr	x0, [sp, #200]
	mov	x1, x26
	mov	x2, x21
	bl	imp_objc_msgSend
	cmp	w19, w0
	b.ne	Lc734c
	add	x21, x21, #1
	cmp	x24, x21
	b.ne	Lc7274
	mov	x21, x24
	b	Lc734c
Lc72b4:
	adrp	x8, #3530752
	ldr	x1, [x8, #3104]  // sel cancelAllOf:
	ldp	x0, x26, [sp, #168]
	mov	x2, x26
	bl	imp_objc_msgSend
Lc72c8:
	ldr	x28, [sp, #184]
Lc72cc:
	mov	x0, x26
	bl	imp_objc_release
Lc72d4:
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
Lc72ec:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #3166208
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lc81f4
	ldp	x29, x30, [sp, #448]
	ldp	x20, x19, [sp, #432]
	ldp	x22, x21, [sp, #416]
	ldp	x24, x23, [sp, #400]
	ldp	x26, x25, [sp, #384]
	ldp	x28, x27, [sp, #368]
	ldp	d9, d8, [sp, #352]
	ldp	d11, d10, [sp, #336]
	ldp	d13, d12, [sp, #320]
	ldp	d15, d14, [sp, #304]
	add	sp, sp, #464
	ret
Lc7344:
	mov	x21, #0
	ldr	x22, [sp, #184]
Lc734c:
	add	x2, x21, x28
	adrp	x8, #3522560
	ldr	x19, [x8, #544]  // sel substringFromIndex:
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [sp, #200]
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3518464
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	tbz	w26, #0, Lc759c
	adrp	x8, #3530752
	ldr	x1, [x8, #3112]  // sel rangeOfComposedCharacterSequencesForRange:
	mov	x0, x22
	mov	x2, x21
	mov	x3, x28
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x3, x1
	adrp	x8, #3530752
	ldr	x1, [x8, #3120]  // sel substringWithRange:
	mov	x0, x22
	mov	x2, x28
	str	x3, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3543040
	ldr	x0, [x8, #2736]
	adrp	x8, #3518464
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3518464
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	str	x21, [sp, #120]
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x24, [sp, #128]
	ldr	x26, [sp, #176]
	cbz	x22, Lc8530
	adrp	x8, #3530752
	ldr	x1, [x8, #3128]  // sel beginningOfDocument
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3530752
	ldr	x22, [x8, #3136]  // sel positionFromPosition:offset:
	mov	x0, x26
	mov	x1, x22
	mov	x2, x19
	mov	x3, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x21, Lc75bc
	mov	x0, x26
	mov	x1, x22
	mov	x2, x21
	ldr	x3, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, Lc75c0
	adrp	x8, #3530752
	ldr	x1, [x8, #3144]  // sel textRangeFromPosition:toPosition:
	mov	x0, x26
	mov	x2, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x9, x0
	cbz	x0, Lc8518
	adrp	x8, #3530752
	ldr	x1, [x8, #3152]  // sel firstRectForRange:
	mov	x0, x26
	str	x9, [sp, #104]
	mov	x2, x9
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	v8.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v3.16b
	bl	imp_CGRectIsNull
	tbnz	w0, #0, Lc8514
	mov	v0.16b, v11.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectIsInfinite
	fmov	d12, #1.00000000
	fcmp	d10, d12
	b.mi	Lc8514
	fcmp	d9, d12
	b.mi	Lc8514
	tbnz	w0, #0, Lc8514
	stp	x21, x22, [sp, #88]
	adrp	x8, #3530752
	ldr	x21, [x8, #3160]  // sel textInputView
	mov	x0, x26
	ldr	x1, [sp, #144]
	mov	x2, x21
	bl	imp_objc_msgSend
	str	x28, [sp, #80]
	tbz	w0, #0, Lc75c8
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	Lc75d0
Lc759c:
	adrp	x8, #3530752
	ldr	x1, [x8, #3104]  // sel cancelAllOf:
	ldp	x0, x26, [sp, #168]
	mov	x2, x26
	bl	imp_objc_msgSend
	ldr	x24, [sp, #128]
	mov	x28, x22
	b	Lc72cc
Lc75bc:
	mov	x22, #0
Lc75c0:
	mov	x9, #0
	b	Lc8518
Lc75c8:
	mov	x0, x26
	bl	imp_objc_retain
Lc75d0:
	mov	x28, x0
	adrp	x8, #3543040
	ldr	x0, [x8, #2744]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, Lc8508
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3522560
	ldr	x21, [x8, #1552]  // sel isDescendantOfView:
	mov	x0, x28
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	ldr	x26, [sp, #176]
	bl	imp_objc_release
	cbz	w22, Lc8508
	adrp	x8, #3530752
	ldr	x1, [x8, #3168]  // sel canvasOf:
	ldr	x0, [sp, #168]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x28, [sp, #72]
	mov	x0, x28
	bl	imp_objc_retain
	mov	x27, x0
	cbz	x26, Lc7730
	cmp	x27, x26
	b.eq	Lc7690
	mov	x0, x27
	mov	x1, x21
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x19, x27
	cbz	w0, Lc76b4
Lc7690:
	adrp	x8, #3522560
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x27
	bl	imp_objc_release
Lc76b4:
	str	x19, [sp, #64]
	cbz	x19, Lc7738
	adrp	x8, #3518464
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x26
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3522560
	ldr	x1, [x8, #4040]  // sel mask
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, Lc7740
	adrp	x8, #3563520
	ldr	x1, [x8, #1912]
	mov	x0, x26
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbnz	x19, Lc7750
	b	Lc84ec
Lc7730:
	mov	x0, x27
	b	Lc84f0
Lc7738:
	mov	x0, #0
	b	Lc84f0
Lc7740:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
Lc7750:
	ldp	x0, x2, [sp, #168]
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [sp, #80]
	ldr	x9, [sp, #112]
	add	x19, x8, x9
	str	x0, [sp, #56]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.ls	Lc778c
	str	xzr, [sp, #112]
	b	Lc77b0
Lc778c:
	adrp	x8, #3530752
	ldr	x1, [x8, #3176]  // sel attributedSubstringFromRange:
	ldr	x0, [sp, #56]
	ldr	x2, [sp, #80]
	ldr	x3, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
Lc77b0:
	ldr	x0, [sp, #112]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	cbz	x0, Lc77f4
	adrp	x8, #3166208
	ldr	x8, [x8, #208]
	ldr	x2, [x8]
	adrp	x8, #3530752
	ldr	x1, [x8, #2464]  // sel attribute:atIndex:effectiveRange:
	ldr	x0, [sp, #112]
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	b	Lc77f8
Lc77f4:
	str	xzr, [sp, #136]
Lc77f8:
	adrp	x8, #3543040
	ldr	x0, [x8, #3112]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #136]
	mov	x1, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, Lc84d4
	ldr	x0, [sp, #136]
	bl	sub_d4160
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	cbz	x0, Lc78b8
	ldr	x8, [sp, #136]
	ldr	x9, [sp, #32]
	cmp	x9, x8
	b.eq	Lc78b8
	adrp	x8, #3522560
	ldr	x1, [x8, #680]  // sel mutableCopy
	ldr	x22, [sp, #112]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #3166208
	ldr	x8, [x8, #208]
	ldr	x21, [x8]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x5, x0
	adrp	x8, #3530752
	ldr	x1, [x8, #3184]  // sel addAttribute:value:range:
	mov	x0, x19
	mov	x2, x21
	ldr	x21, [sp, #32]
	mov	x3, x21
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	str	x21, [sp, #136]
	str	x19, [sp, #112]
Lc78b8:
	adrp	x8, #3543040
	ldr	x0, [x8, #2656]
	adrp	x8, #3518464
	ldr	x24, [x8, #3184]  // sel new
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #3526656
	ldr	x1, [x8, #3328]  // sel setAttributedText:
	ldr	x2, [sp, #112]
	bl	imp_objc_msgSend
	adrp	x8, #3522560
	ldr	x1, [x8, #3336]  // sel sizeToFit
	str	x19, [sp, #80]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3530752
	ldr	x1, [x8, #3192]  // sel caretRectForPosition:
	ldr	x0, [sp, #176]
	ldr	x2, [sp, #96]
	bl	imp_objc_msgSend
	mov	v13.16b, v1.16b
	mov	v14.16b, v2.16b
	mov	v15.16b, v3.16b
	str	d0, [sp, #160]
	bl	imp_CGRectIsNull
	adrp	x19, #3530752
	adrp	x22, #3530752
	tbnz	w0, #0, Lc7964
	fcmp	d15, d12
	b.mi	Lc7964
	ldr	d0, [sp, #160]
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v15.16b
	bl	imp_CGRectGetMaxY
	mov	v12.16b, v0.16b
	ldr	x1, [x22, #3208]
	ldr	x0, [sp, #136]
	bl	imp_objc_msgSend
	fadd	d13, d12, d0
	ldr	x21, [x19, #3200]
	b	Lc79b0
Lc7964:
	mov	v0.16b, v11.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMidY
	mov	v12.16b, v0.16b
	ldr	x21, [x19, #3200]
	ldr	x19, [sp, #136]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v13.16b, v0.16b
	ldr	x1, [x22, #3208]
	mov	x0, x19
	bl	imp_objc_msgSend
	fadd	d0, d13, d0
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	fadd	d13, d12, d0
Lc79b0:
	adrp	x8, #3518464
	ldr	x19, [x8, #3008]  // sel bounds
	ldr	x25, [sp, #80]
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v12.16b, v3.16b
	adrp	x8, #3526656
	ldr	x23, [x8, #480]  // sel lineHeight
	ldr	x22, [sp, #136]
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	fsub	d0, d12, d0
	fmov	d12, #-0.50000000
	fmul	d14, d0, d12
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	fsub	d0, d13, d0
	fadd	d13, d0, d14
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v14.16b, v2.16b
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3522560
	ldr	x19, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x27
	mov	x1, x19
	mov	v0.16b, v11.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	ldr	x21, [sp, #64]
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #3518464
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #3522560
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3518464
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x21
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #3543040
	ldr	x0, [x8, #4000]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #3530752
	ldr	x1, [x8, #3216]  // sel setCanvas:
	mov	x21, x26
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x19
	mov	v0.16b, v11.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	mov	x2, x26
	bl	imp_objc_msgSend
	fmov	d5, xzr
	mov	v4.16b, v12.16b
	bl	imp_CGRectInset
	adrp	x8, #3530752
	ldr	x1, [x8, #3224]  // sel setHole:
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #3530752
	ldr	x1, [x8, #3232]  // sel setGhost:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x19, #3563520
	ldr	x1, [x19, #1920]
	ldr	x0, [sp, #176]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	cbnz	x0, Lc7b4c
	adrp	x8, #3543040
	ldr	x0, [x8, #2784]
	adrp	x8, #3518464
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	ldr	x1, [x19, #1920]
	ldr	x0, [sp, #176]
	str	x2, [sp, #40]
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
Lc7b4c:
	adrp	x8, #3518464
	ldr	x1, [x8, #3936]  // sel addObject:
	ldr	x21, [sp, #40]
	mov	x0, x21
	str	x1, [sp, #8]
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x8, #3530752
	ldr	x1, [x8, #3016]  // sel updateMaskOf:anims:
	ldr	x19, [sp, #168]
	mov	x0, x19
	mov	x2, x26
	mov	x3, x21
	bl	imp_objc_msgSend
	ldr	x8, [sp, #152]
	cmp	x8, #2
	cset	w21, eq
	adrp	x8, #3530752
	ldr	x1, [x8, #3240]  // sel speed
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	sub	x0, x29, #192
	ldr	x1, [sp, #176]
	bl	imp_objc_initWeak
	adrp	x8, #3543040
	ldr	x0, [x8, #2856]
	adrp	x8, #3522560
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	adrp	x8, #3543040
	ldr	x19, [x8, #2856]
	adrp	x8, #3166208
	ldr	x8, [x8, #768]
	str	x8, [sp, #208]
	adrp	x8, #1675264
	ldr	d0, [x8, #1600]
	str	d0, [sp, #216]
	adr	x8, #2464
	nop
	adrp	x9, #3170304
	add	x9, x9, #1152
	stp	x8, x9, [sp, #224]
	add	x8, sp, #208
	add	x0, x8, #40
	sub	x1, x29, #192
	str	x0, [sp, #24]
	bl	imp_objc_copyWeak
	mov	x0, x24
	bl	imp_objc_retain
	str	x0, [sp, #16]
	str	x0, [sp, #240]
	adrp	x8, #3530752
	ldr	x1, [x8, #3248]  // sel setCompletionBlock:
	add	x2, sp, #208
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #1970176
	add	x8, x8, #1712
	ldr	d0, [x8, w21, uxtw #3]
	fdiv	d8, d0, d8
	ldr	x8, [sp, #152]
	cmp	x8, #1
	b.ne	Lc7f00
	adrp	x8, #3543040
	ldr	x0, [x8, #3480]
	adrp	x8, #3522560
	ldr	x24, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #3321856  // str "transform.translation.y"
	add	x2, x2, #2752
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	adrp	x19, #3543040
	ldr	x21, [x19, #2576]
	ldr	x0, [sp, #136]
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #1675264
	ldr	d1, [x8, #1616]
	fmul	d0, d0, d1
	adrp	x8, #3518464
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3526656
	ldr	x25, [x8, #728]  // sel setFromValue:
	ldr	x0, [sp, #160]
	mov	x1, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, #2576]
	adrp	x8, #3518464
	ldr	x22, [x8, #2736]  // sel numberWithInt:
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3526656
	ldr	x27, [x8, #736]  // sel setToValue:
	ldr	x0, [sp, #160]
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3543040
	ldr	x0, [x8, #3704]
	adrp	x8, #3530752
	ldr	x1, [x8, #3256]  // sel functionWithControlPoints::::
	adrp	x8, #1970176
	ldr	s0, [x8, #1728]
	adrp	x8, #1675264
	ldr	s1, [x8, #2052]
	fmov	s2, #0.25000000
	fmov	s3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3526656
	ldr	x28, [x8, #3088]  // sel setTimingFunction:
	ldr	x0, [sp, #160]
	mov	x1, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3543040
	ldr	x0, [x8, #3480]
	adrp	x2, #3321856  // str "opacity"
	add	x2, x2, #2784
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x19, #2576]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	mov	x1, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, #2576]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3543040
	ldr	x0, [x8, #3704]
	adrp	x8, #3166208
	ldr	x8, [x8, #992]
	ldr	x2, [x8]
	adrp	x8, #3526656
	ldr	x1, [x8, #3080]  // sel functionWithName:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	mov	x1, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3543040
	ldr	x0, [x8, #4016]
	adrp	x8, #3530752
	ldr	x1, [x8, #3264]  // sel animation
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [sp, #160]
	stp	x8, x23, [x29, #-176]
	adrp	x8, #3543040
	ldr	x0, [x8, #2592]
	adrp	x8, #3518464
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #176
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3530752
	ldr	x1, [x8, #3272]  // sel setAnimations:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3526656
	ldr	x1, [x8, #8]  // sel setDuration:
	mov	x0, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [sp, #80]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3526656
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3321856  // str "cld.type"
	add	x3, x3, #2816
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	b	Lc8474
Lc7f00:
	ldr	x8, [sp, #152]
	cmp	x8, #3
	b.lt	Lc7f70
	ldr	x0, [sp, #80]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	adrp	x8, #3530752
	ldr	x1, [x8, #3280]  // sel extraStyle:font:duration:appear:
	ldr	x0, [sp, #168]
	ldr	x2, [sp, #152]
	ldr	x3, [sp, #136]
	mov	v0.16b, v8.16b
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3526656
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3321856  // str "cld.type"
	add	x3, x3, #2816
	ldr	x0, [sp, #160]
	mov	x2, x23
	bl	imp_objc_msgSend
	b	Lc8478
Lc7f70:
	adrp	x0, #3284992  // str "CAFilter"
	add	x0, x0, #1248
	bl	imp_NSClassFromString
	mov	x21, x0
	adrp	x0, #3284992  // str "filterWithType:"
	add	x0, x0, #1280
	bl	imp_NSSelectorFromString
	mov	x22, x0
	mov	x0, x21
	ldr	x1, [sp, #144]
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, Lc7fc8
	adrp	x2, #3284992  // str "gaussianBlur"
	add	x2, x2, #1312
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	b	Lc7fcc
Lc7fc8:
	str	xzr, [sp, #160]
Lc7fcc:
	adrp	x8, #3543040
	ldr	x0, [x8, #2784]
	adrp	x8, #3518464
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3543040
	ldr	x0, [x8, #2576]
	adrp	x8, #3518464
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	str	x1, [sp, #168]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3522560
	ldr	x21, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #3280896  // str "inputRadius"
	add	x3, x3, #1344
	ldr	x0, [sp, #160]
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x2, #3317760  // str "cldBlur"
	add	x2, x2, #2848
	adrp	x3, #3268608  // str "name"
	add	x3, x3, #1792
	ldr	x0, [sp, #160]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x8, [sp, #160]
	cbz	x8, Lc822c
	ldr	x8, [sp, #160]
	stur	x8, [x29, #-184]
	adrp	x8, #3538944
	ldr	x0, [x8, #2592]
	adrp	x8, #3514368
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #184
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #80]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3522560
	ldr	x1, [x8, #968]  // sel setFilters:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3538944
	ldr	x0, [x8, #3480]
	adrp	x8, #3518464
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #3317760  // str "filters.cldBlur.inputRadius"
	add	x2, x2, #2880
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3538944
	ldr	x21, [x8, #2576]
	adrp	x8, #3518464
	ldr	x1, [x8, #1616]  // sel pointSize
	ldr	x0, [sp, #136]
	bl	imp_objc_msgSend
	adrp	x8, #1966080
	ldr	d1, [x8, #1672]
	fmul	d0, d0, d1
	fmov	d1, #4.00000000
	fmaxnm	d0, d0, d1
	adrp	x8, #3514368
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3522560
	ldr	x1, [x8, #728]  // sel setFromValue:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3538944
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #168]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3522560
	ldr	x1, [x8, #736]  // sel setToValue:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3538944
	ldr	x0, [x8, #3704]
	adrp	x8, #3162112
	ldr	x8, [x8, #992]
	ldr	x2, [x8]
	adrp	x8, #3522560
	ldr	x1, [x8, #3080]  // sel functionWithName:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3522560
	ldr	x1, [x8, #3088]  // sel setTimingFunction:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	ldr	x1, [sp, #8]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	b	Lc8230
Lc81f4:
	bl	imp___stack_chk_fail
	b	Lc8564
	b	Lc8564
	b	Lc8564
	b	Lc8564
	b	Lc8564
	mov	x21, x0
	cmp	w1, #1
	b.ne	Lc8568
	mov	x0, x21
	bl	imp_objc_begin_catch
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	bl	imp_objc_end_catch
Lc822c:
	str	xzr, [sp, #160]
Lc8230:
	adrp	x19, #3538944
	ldr	x0, [x19, #3480]
	adrp	x8, #3518464
	ldr	x21, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #3317760  // str "opacity"
	add	x2, x2, #2784
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3538944
	ldr	x0, [x8, #2576]
	adrp	x8, #3514368
	ldr	x22, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1671168
	ldr	d0, [x8, #1888]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3522560
	ldr	x24, [x8, #728]  // sel setFromValue:
	mov	x0, x27
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3538944
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #168]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3522560
	ldr	x25, [x8, #736]  // sel setToValue:
	mov	x0, x27
	mov	x1, x25
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	ldr	x1, [sp, #8]
	mov	x2, x27
	bl	imp_objc_msgSend
	ldr	x0, [x19, #3480]
	adrp	x2, #3317760  // str "transform.scale"
	add	x2, x2, #2912
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3538944
	ldr	x0, [x8, #2576]
	adrp	x8, #1671168
	ldr	d0, [x8, #3376]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x28
	mov	x1, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3538944
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #168]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x28
	mov	x1, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3538944
	ldr	x0, [x8, #3704]
	adrp	x8, #3162112
	ldr	x8, [x8, #992]
	ldr	x2, [x8]
	adrp	x8, #3522560
	ldr	x1, [x8, #3080]  // sel functionWithName:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3522560
	ldr	x1, [x8, #3088]  // sel setTimingFunction:
	mov	x0, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	ldr	x1, [sp, #8]
	mov	x2, x28
	bl	imp_objc_msgSend
	adrp	x8, #3538944
	ldr	x0, [x8, #4016]
	adrp	x8, #3526656
	ldr	x1, [x8, #3264]  // sel animation
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3526656
	ldr	x1, [x8, #3272]  // sel setAnimations:
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #3522560
	ldr	x1, [x8, #8]  // sel setDuration:
	mov	x0, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [sp, #80]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3522560
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3317760  // str "cld.type"
	add	x3, x3, #2816
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
Lc8474:
	bl	imp_objc_release
Lc8478:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	adrp	x8, #3538944
	ldr	x0, [x8, #2856]
	adrp	x8, #3518464
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_destroyWeak
	sub	x0, x29, #192
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
Lc84d4:
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
Lc84ec:
	ldr	x0, [sp, #64]
Lc84f0:
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x24, [sp, #128]
	ldr	x26, [sp, #176]
	ldr	x28, [sp, #72]
Lc8508:
	mov	x0, x28
	bl	imp_objc_release
	ldp	x21, x22, [sp, #88]
Lc8514:
	ldr	x9, [sp, #104]
Lc8518:
	mov	x0, x9
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
Lc8530:
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	b	Lc72c8
	b	Lc8564
	mov	x21, x0
	b	Lc8570
	b	Lc8564
	b	Lc8564
	b	Lc8564
	b	Lc8564
	b	Lc8564
	b	Lc8564
	b	Lc8564
Lc8564:
	mov	x21, x0
Lc8568:
	ldr	x0, [sp, #24]
	bl	imp_objc_destroyWeak
Lc8570:
	sub	x0, x29, #192
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp__Unwind_Resume
	brk	#0x1

// @function c8604 CLDTypingAnim +deleted:was:wasAttr:now:style: v56@0:8@16@24@32@40q48
CLDTypingAnim_class_deleted_was_wasAttr_now_style__c8604:
	sub	sp, sp, #384
	stp	d11, d10, [sp, #256]
	stp	d9, d8, [sp, #272]
	stp	x28, x27, [sp, #288]
	stp	x26, x25, [sp, #304]
	stp	x24, x23, [sp, #320]
	stp	x22, x21, [sp, #336]
	stp	x20, x19, [sp, #352]
	stp	x29, x30, [sp, #368]
	add	x29, sp, #368
	str	x6, [sp, #128]
	mov	x22, x5
	mov	x21, x4
	mov	x20, x3
	mov	x19, x0
	adrp	x8, #3162112
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	mov	x0, x2
	bl	imp_objc_retain
	str	x0, [sp, #144]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3514368
	ldr	x26, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	sub	x23, x23, x0
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	str	x19, [sp, #136]
	cbz	x0, Lc870c
	mov	x25, x0
	mov	x24, #0
	adrp	x8, #3522560
	ldr	x28, [x8, #600]  // sel characterAtIndex:
Lc86cc:
	mov	x0, x22
	mov	x1, x28
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x20
	mov	x1, x28
	mov	x2, x24
	bl	imp_objc_msgSend
	cmp	w27, w0
	b.ne	Lc8710
	add	x24, x24, #1
	cmp	x25, x24
	b.ne	Lc86cc
	mov	x24, x25
	b	Lc8710
Lc870c:
	mov	x24, #0
Lc8710:
	add	x2, x24, x23
	adrp	x8, #3518464
	ldr	x25, [x8, #544]  // sel substringFromIndex:
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x22
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3514368
	ldr	x25, [x8, #3512]  // sel isEqualToString:
	mov	x0, x27
	mov	x1, x25
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	cbz	w19, Lc956c
	adrp	x8, #3526656
	ldr	x1, [x8, #3112]  // sel rangeOfComposedCharacterSequencesForRange:
	mov	x0, x20
	mov	x2, x24
	mov	x3, x23
	bl	imp_objc_msgSend
	cbz	x21, Lc956c
	mov	x23, x0
	mov	x24, x1
	add	x19, x0, x1
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.hi	Lc956c
	adrp	x8, #3518464
	ldr	x1, [x8, #384]  // sel string
	mov	x0, x21
	str	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w25, Lc956c
	adrp	x8, #3526656
	ldr	x1, [x8, #3120]  // sel substringWithRange:
	mov	x0, x20
	mov	x2, x23
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3538944
	ldr	x0, [x8, #2736]
	adrp	x8, #3514368
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3514368
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x28, Lc956c
	adrp	x8, #3526656
	ldr	x1, [x8, #3176]  // sel attributedSubstringFromRange:
	mov	x0, x21
	mov	x2, x23
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3162112
	ldr	x8, [x8, #208]
	ldr	x2, [x8]
	adrp	x8, #3526656
	ldr	x1, [x8, #2464]  // sel attribute:atIndex:effectiveRange:
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3538944
	ldr	x0, [x8, #3112]
	adrp	x8, #3514368
	ldr	x19, [x8, #2928]  // sel class
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3514368
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Lc955c
	str	x19, [sp, #112]
	ldr	x0, [sp, #144]
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #3526656
	ldr	x1, [x8, #3128]  // sel beginningOfDocument
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x23, x0
	csel	x3, x23, x0, lo
	adrp	x8, #3526656
	ldr	x1, [x8, #3136]  // sel positionFromPosition:offset:
	mov	x0, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x23, Lc954c
	adrp	x8, #3526656
	ldr	x1, [x8, #3192]  // sel caretRectForPosition:
	mov	x0, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	bl	imp_CGRectIsNull
	tbnz	w0, #0, Lc954c
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectIsInfinite
	fmov	d0, #1.00000000
	fcmp	d11, d0
	b.mi	Lc954c
	tbnz	w0, #0, Lc954c
	str	x23, [sp, #104]
	adrp	x8, #3526656
	ldr	x23, [x8, #3160]  // sel textInputView
	adrp	x8, #3514368
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x25
	str	x1, [sp, #96]
	mov	x2, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, Lc8a00
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	Lc8a08
Lc8a00:
	mov	x0, x25
	bl	imp_objc_retain
Lc8a08:
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3538944
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	mov	x24, x19
	bl	imp_objc_msgSend
	cbz	x19, Lc9538
	cbz	w0, Lc9538
	adrp	x8, #3518464
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3518464
	ldr	x1, [x8, #1552]  // sel isDescendantOfView:
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w23, Lc9538
	adrp	x8, #3538944
	ldr	x0, [x8, #2656]
	adrp	x8, #3514368
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #3522560
	ldr	x1, [x8, #3328]  // sel setAttributedText:
	mov	x2, x27
	bl	imp_objc_msgSend
	adrp	x8, #3526656
	ldr	x1, [x8, #3088]  // sel dust
	ldr	x0, [sp, #136]
	bl	imp_objc_msgSend
	str	w0, [sp, #112]
	str	x25, [sp, #88]
	cbz	w0, Lc8b50
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.hi	Lc8b6c
	mov	x0, x27
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x19, [sp, #120]
	mov	x19, x0
	adrp	x8, #3538944
	ldr	x0, [x8, #2736]
	adrp	x8, #3526656
	ldr	x1, [x8, #3288]  // sel newlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3522560
	ldr	x1, [x8, #592]  // sel rangeOfCharacterFromSet:
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x26, x24
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	ldr	x19, [sp, #120]
	bl	imp_objc_release
	mov	x8, #9223372036854775807
	cmp	x24, x8
	mov	x24, x26
	b.ne	Lc8b6c
Lc8b50:
	adrp	x8, #3518464
	ldr	x1, [x8, #3336]  // sel sizeToFit
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3514368
	ldr	x23, [x8, #3008]  // sel bounds
	b	Lc8c04
Lc8b6c:
	adrp	x8, #3514368
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3514368
	ldr	x23, [x8, #3008]  // sel bounds
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	fsub	d0, d2, d8
	fmov	d1, #-4.00000000
	fadd	d0, d0, d1
	mov	x8, #4630826316843712512
	fmov	d1, x8
	fmaxnm	d0, d0, d1
	adrp	x8, #3526656
	ldr	x1, [x8, #3296]  // sel setPreferredMaxLayoutWidth:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3526656
	ldr	x1, [x8, #3304]  // sel preferredMaxLayoutWidth
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3518464
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #9218868437227405311
	fmov	d1, x8
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v2.16b, v0.16b
	mov	v3.16b, v1.16b
	adrp	x8, #3522560
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x19
	bl	imp_objc_msgSend
Lc8c04:
	adrp	x8, #3518464
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMaxY
	mov	v9.16b, v0.16b
	adrp	x8, #3526656
	ldr	x1, [x8, #3208]  // sel descender
	mov	x0, x28
	bl	imp_objc_msgSend
	fadd	d10, d9, d0
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v9.16b, v3.16b
	adrp	x8, #3522560
	ldr	x25, [x8, #480]  // sel lineHeight
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #1675264
	ldr	d1, [x8, #360]
	fmul	d0, d0, d1
	fcmp	d9, d0
	fcsel	d9, d9, d0, mi
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	fsub	d0, d9, d0
	fmov	d1, #-0.50000000
	fmul	d9, d0, d1
	adrp	x8, #3526656
	ldr	x1, [x8, #3200]  // sel ascender
	mov	x0, x28
	bl	imp_objc_msgSend
	fsub	d0, d10, d0
	fadd	d9, d0, d9
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v10.16b, v2.16b
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #3514368
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x19
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #3514368
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	w8, [sp, #112]
	cbz	w8, Lc8d30
	adrp	x8, #3526656
	ldr	x1, [x8, #3240]  // sel speed
	ldr	x0, [sp, #136]
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x19
	bl	sub_cd3b4
	adrp	x8, #3518464
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x19
	bl	imp_objc_msgSend
	b	Lc952c
Lc8d30:
	str	x25, [sp, #8]
	str	x19, [sp, #120]
	stp	x27, x28, [sp, #72]
	ldp	x23, x0, [sp, #128]
	cmp	x23, #2
	cset	w8, eq
	adrp	x9, #1966080
	add	x9, x9, #1712
	ldr	d8, [x9, w8, uxtw #3]
	adrp	x8, #3526656
	ldr	x1, [x8, #3240]  // sel speed
	bl	imp_objc_msgSend
	adrp	x8, #3538944
	ldr	x0, [x8, #2784]
	adrp	x8, #3514368
	ldr	x1, [x8, #3920]  // sel array
	fdiv	d8, d8, d0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3538944
	ldr	x0, [x8, #3480]
	adrp	x8, #3518464
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #3317760  // str "opacity"
	add	x2, x2, #2784
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x27, #3538944
	ldr	x0, [x27, #2576]
	adrp	x8, #3514368
	ldr	x25, [x8, #2736]  // sel numberWithInt:
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3522560
	ldr	x1, [x8, #728]  // sel setFromValue:
	mov	x0, x26
	str	x1, [sp, #32]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x27, #2576]
	str	x25, [sp, #48]
	mov	x1, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3522560
	ldr	x1, [x8, #736]  // sel setToValue:
	mov	x0, x26
	str	x1, [sp, #40]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3538944
	ldr	x0, [x8, #3704]
	adrp	x8, #3162112
	ldr	x8, [x8, #976]
	ldr	x25, [x8]
	adrp	x8, #3522560
	ldr	x27, [x8, #3080]  // sel functionWithName:
	mov	x1, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3522560
	ldr	x1, [x8, #3088]  // sel setTimingFunction:
	mov	x0, x26
	str	x1, [sp, #24]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3514368
	ldr	x19, [x8, #3936]  // sel addObject:
	str	x28, [sp, #112]
	mov	x0, x28
	mov	x1, x19
	str	x26, [sp, #56]
	mov	x2, x26
	bl	imp_objc_msgSend
	adrp	x26, #3538944
	cmp	x23, #3
	str	x24, [sp, #64]
	b.lt	Lc8f48
	adrp	x8, #3526656
	ldr	x1, [x8, #3280]  // sel extraStyle:font:duration:appear:
	ldr	x0, [sp, #136]
	mov	x2, x23
	ldr	x28, [sp, #80]
	mov	x3, x28
	mov	v0.16b, v8.16b
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3162112
	ldr	x8, [x8, #904]
	ldr	x2, [x8]
	adrp	x8, #3522560
	ldr	x1, [x8, #752]  // sel setFillMode:
	bl	imp_objc_msgSend
	adrp	x8, #3522560
	ldr	x1, [x8, #744]  // sel setRemovedOnCompletion:
	mov	x0, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2856]
	adrp	x8, #3518464
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x25, [x26, #2856]
	adrp	x8, #3162112
	ldr	x8, [x8, #768]
	stur	x8, [x29, #-176]
	adr	x8, #1696
	nop
	sub	x24, x29, #176
	b	Lc9478
Lc8f48:
	str	x19, [sp, #136]
	cmp	x23, #1
	b.ne	Lc9074
	adrp	x8, #3538944
	ldr	x0, [x8, #3480]
	adrp	x2, #3317760  // str "transform.translation.y"
	add	x2, x2, #2752
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x24, #3538944
	ldr	x0, [x24, #2576]
	ldr	x1, [sp, #48]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	ldr	x1, [sp, #32]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [x24, #2576]
	ldr	x28, [sp, #80]
	mov	x0, x28
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	adrp	x8, #1671168
	ldr	d1, [x8, #1616]
	fmul	d0, d0, d1
	adrp	x8, #3514368
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	ldr	x1, [sp, #40]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3534848
	ldr	x0, [x8, #3704]
	adrp	x8, #3522560
	ldr	x1, [x8, #3256]  // sel functionWithControlPoints::::
	adrp	x8, #1961984
	ldr	s2, [x8, #1732]
	nop
	ldr	s3, [x8, #1736]
	fmov	s0, #0.75000000
	fmov	s1, wzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	ldr	x1, [sp, #24]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [sp, #112]
	mov	x0, x19
	ldr	x1, [sp, #136]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	b	Lc93d4
Lc9074:
	mov	x26, x27
	str	x25, [sp, #128]
	adrp	x0, #3276800  // str "CAFilter"
	add	x0, x0, #1248
	bl	imp_NSClassFromString
	mov	x23, x0
	adrp	x0, #3276800  // str "filterWithType:"
	add	x0, x0, #1280
	bl	imp_NSSelectorFromString
	mov	x24, x0
	mov	x0, x23
	ldr	x1, [sp, #96]
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, Lc90d4
	adrp	x2, #3276800  // str "gaussianBlur"
	add	x2, x2, #1312
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	Lc90d8
Lc90d4:
	mov	x25, #0
Lc90d8:
	adrp	x8, #3534848
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #48]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3518464
	ldr	x23, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #3276800  // str "inputRadius"
	add	x3, x3, #1344
	mov	x0, x25
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x2, #3313664  // str "cldBlur"
	add	x2, x2, #2848
	adrp	x3, #3264512  // str "name"
	add	x3, x3, #1792
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x25, Lc92d8
	stur	x25, [x29, #-136]
	adrp	x8, #3534848
	ldr	x0, [x8, #2592]
	adrp	x8, #3510272
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #136
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3510272
	ldr	x1, [x8, #2984]  // sel layer
	ldr	x0, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3518464
	ldr	x1, [x8, #968]  // sel setFilters:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3534848
	ldr	x0, [x8, #3480]
	adrp	x2, #3313664  // str "filters.cldBlur.inputRadius"
	add	x2, x2, #2880
	ldr	x27, [sp, #16]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x24, #3534848
	ldr	x0, [x24, #2576]
	ldr	x1, [sp, #48]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	ldr	x1, [sp, #32]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [x24, #2576]
	adrp	x8, #3514368
	ldr	x1, [x8, #1616]  // sel pointSize
	ldr	x0, [sp, #80]
	bl	imp_objc_msgSend
	adrp	x8, #1961984
	ldr	d1, [x8, #1672]
	fmul	d0, d0, d1
	fmov	d1, #4.00000000
	fmaxnm	d0, d0, d1
	adrp	x8, #3510272
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	ldr	x1, [sp, #40]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x28, #3534848
	ldr	x0, [x28, #3704]
	mov	x1, x26
	ldr	x2, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	ldr	x24, [sp, #24]
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	ldr	x1, [sp, #136]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	b	Lc92e0
	cmp	w1, #1
	b.ne	Lc95d0
	bl	imp_objc_begin_catch
	mov	x0, x25
	bl	imp_objc_release
	bl	imp_objc_end_catch
	mov	x25, #0
Lc92d8:
	ldp	x27, x24, [sp, #16]
	adrp	x28, #3534848
Lc92e0:
	adrp	x8, #3534848
	ldr	x0, [x8, #3480]
	adrp	x2, #3313664  // str "transform.scale"
	add	x2, x2, #2912
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x27, #3534848
	ldr	x0, [x27, #2576]
	ldr	x1, [sp, #48]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	ldr	x1, [sp, #32]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x27, #2576]
	adrp	x8, #3510272
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1667072
	ldr	d0, [x8, #3376]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	ldr	x1, [sp, #40]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x28, #3704]
	mov	x1, x26
	ldr	x2, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [sp, #112]
	mov	x0, x19
	ldr	x1, [sp, #136]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x28, [sp, #80]
Lc93d4:
	adrp	x8, #3534848
	ldr	x0, [x8, #4016]
	adrp	x8, #3522560
	ldr	x1, [x8, #3264]  // sel animation
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3522560
	ldr	x1, [x8, #3272]  // sel setAnimations:
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #3518464
	ldr	x1, [x8, #8]  // sel setDuration:
	mov	x0, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #3158016
	ldr	x8, [x8, #904]
	ldr	x2, [x8]
	adrp	x8, #3518464
	ldr	x1, [x8, #752]  // sel setFillMode:
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #3518464
	ldr	x1, [x8, #744]  // sel setRemovedOnCompletion:
	mov	x0, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x26, #3534848
	ldr	x0, [x26, #2856]
	adrp	x8, #3514368
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x25, [x26, #2856]
	adrp	x8, #3158016
	ldr	x8, [x8, #768]
	str	x8, [sp, #152]
	adr	x8, #380
	nop
	add	x24, sp, #152
Lc9478:
	ldr	x27, [sp, #72]
	ldr	x0, [sp, #120]
	adrp	x9, #1667072
	ldr	d0, [x9, #1600]
	str	d0, [x24, #8]
	adrp	x9, #3158016
	add	x9, x9, #2368
	stp	x8, x9, [x24, #16]
	bl	imp_objc_retain
	mov	x19, x0
	str	x0, [x24, #32]
	adrp	x8, #3522560
	ldr	x1, [x8, #3248]  // sel setCompletionBlock:
	mov	x0, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x8, #3510272
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3518464
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3313664  // str "cld.type"
	add	x3, x3, #2816
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x19, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [x26, #2856]
	adrp	x8, #3514368
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	ldr	x0, [x24, #32]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x24, [sp, #64]
Lc952c:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x25, [sp, #88]
Lc9538:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x23, [sp, #104]
Lc954c:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
Lc955c:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
Lc956c:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #3158016
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lc95cc
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	ldp	d9, d8, [sp, #272]
	ldp	d11, d10, [sp, #256]
	add	sp, sp, #384
	ret
Lc95cc:
	bl	imp___stack_chk_fail
Lc95d0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function c95f8 CLDTypingAnim +extraStyle:font:duration:appear: @44@0:8q16@24d32B40
CLDTypingAnim_class_extraStyle_font_duration_appear__c95f8:
	sub	sp, sp, #448
	stp	d9, d8, [sp, #336]
	stp	x28, x27, [sp, #352]
	stp	x26, x25, [sp, #368]
	stp	x24, x23, [sp, #384]
	stp	x22, x21, [sp, #400]
	stp	x20, x19, [sp, #416]
	stp	x29, x30, [sp, #432]
	add	x29, sp, #432
	mov	x26, x4
	mov	v8.16b, v0.16b
	mov	x0, x3
	mov	x23, x2
	adrp	x8, #3158016
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	adrp	x8, #3534848
	ldr	x0, [x8, #2784]
	adrp	x8, #3510272
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3534848
	ldr	x0, [x8, #3480]
	adrp	x8, #3514368
	ldr	x27, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #3313664  // str "opacity"
	add	x2, x2, #2784
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x22, #3534848
	ldr	x0, [x22, #2576]
	adrp	x8, #3510272
	ldr	x25, [x8, #2736]  // sel numberWithInt:
	mov	x1, x25
	tbz	w26, #0, Lc971c
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3518464
	ldr	x28, [x8, #728]  // sel setFromValue:
	mov	x0, x21
	mov	x1, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x20, x22
	ldr	x0, [x22, #2576]
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3518464
	ldr	x19, [x8, #736]  // sel setToValue:
	mov	x0, x21
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	fmov	d9, #0.50000000
	b	Lc978c
Lc971c:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3518464
	ldr	x28, [x8, #728]  // sel setFromValue:
	mov	x0, x21
	mov	x1, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x20, x22
	ldr	x0, [x22, #2576]
	mov	x1, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3518464
	ldr	x19, [x8, #736]  // sel setToValue:
	mov	x0, x21
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	fmov	d9, #1.00000000
Lc978c:
	mov	x0, x22
	bl	imp_objc_release
	fmul	d0, d9, d8
	adrp	x8, #3518464
	ldr	x1, [x8, #8]  // sel setDuration:
	mov	x0, x21
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	adrp	x8, #3510272
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x24
	str	x1, [sp, #32]
	mov	x2, x21
	bl	imp_objc_msgSend
	cmp	x23, #4
	str	x24, [sp, #56]
	b.eq	Lc9924
	cmp	x23, #3
	mov	x22, x20
	adrp	x8, #3534848
	b.ne	Lc9aac
	ldr	x0, [x8, #3384]
	adrp	x2, #3313664  // str "transform.scale"
	add	x2, x2, #2912
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x22, #2576]
	adrp	x8, #3510272
	ldr	x23, [x8, #2744]  // sel numberWithDouble:
	tbz	w26, #0, Lc9b9c
	adrp	x8, #1667072
	ldr	d0, [x8, #1792]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-152]
	ldr	x0, [x22, #2576]
	adrp	x8, #1671168
	ldr	d0, [x8, #360]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-144]
	ldr	x0, [x22, #2576]
	adrp	x8, #1667072
	ldr	d0, [x8, #1672]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-136]
	ldr	x0, [x22, #2576]
	adrp	x8, #1961984
	ldr	d0, [x8, #1696]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x8, x22
	mov	x22, x0
	stur	x0, [x29, #-128]
	ldr	x0, [x8, #2576]
	fmov	d0, #1.00000000
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-120]
	adrp	x8, #3534848
	ldr	x0, [x8, #2592]
	adrp	x8, #3510272
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #152
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3518464
	ldr	x1, [x8]  // sel setValues:
	mov	x0, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	b	Lc9c54
Lc9924:
	adrp	x8, #3534848
	ldr	x0, [x8, #3384]
	adrp	x2, #3313664  // str "transform.translation.y"
	add	x2, x2, #2752
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3518464
	ldr	x1, [x8, #480]  // sel lineHeight
	ldr	x28, [sp, #48]
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	ldr	x0, [x20, #2576]
	tbz	w26, #0, Lc9c6c
	adrp	x8, #1671168
	ldr	d0, [x8, #400]
	fmul	d0, d9, d0
	adrp	x8, #3510272
	ldr	x28, [x8, #2744]  // sel numberWithDouble:
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #208]
	ldr	x0, [x20, #2576]
	mov	x1, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #216]
	ldr	x0, [x20, #2576]
	adrp	x8, #1961984
	ldr	d0, [x8, #1680]
	fmul	d0, d9, d0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #224]
	ldr	x0, [x20, #2576]
	mov	x1, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #232]
	ldr	x0, [x20, #2576]
	adrp	x8, #1667072
	ldr	d0, [x8, #1896]
	fmul	d0, d9, d0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #240]
	ldr	x0, [x20, #2576]
	mov	x1, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #248]
	adrp	x8, #3534848
	ldr	x0, [x8, #2592]
	adrp	x8, #3510272
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #208
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3518464
	ldr	x1, [x8]  // sel setValues:
	mov	x0, x24
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x28, [sp, #48]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	b	Lc9d28
Lc9aac:
	ldr	x0, [x8, #3384]
	cmp	x23, #5
	b.ne	Lc9d44
	str	x21, [sp, #24]
	adrp	x2, #3268608  // str "transform.rotation.z"
	add	x2, x2, #2816
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x22, #2576]
	tbz	w26, #0, Lc9e28
	adrp	x8, #3510272
	ldr	x20, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1667072
	ldr	d0, [x8, #1704]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	str	x0, [sp, #160]
	ldr	x0, [x22, #2576]
	adrp	x8, #1667072
	ldr	d0, [x8, #1888]
	str	x20, [sp, #8]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #168]
	ldr	x0, [x22, #2576]
	mov	x1, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x22
	mov	x22, x0
	str	x0, [sp, #176]
	adrp	x8, #3534848
	ldr	x0, [x8, #2592]
	adrp	x8, #3510272
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #160
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3518464
	ldr	x1, [x8]  // sel setValues:
	mov	x0, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	Lc9eb0
Lc9b9c:
	fmov	d0, #1.00000000
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-176]
	ldr	x0, [x22, #2576]
	adrp	x8, #1961984
	ldr	d0, [x8, #1688]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x8, x22
	mov	x22, x0
	stur	x0, [x29, #-168]
	ldr	x0, [x8, #2576]
	adrp	x8, #1667072
	ldr	d0, [x8, #1792]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-160]
	adrp	x8, #3534848
	ldr	x0, [x8, #2592]
	adrp	x8, #3510272
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #176
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3518464
	ldr	x1, [x8]  // sel setValues:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
Lc9c54:
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x26, x25, [sp, #32]
	ldr	x28, [sp, #48]
	b	Lca1b0
Lc9c6c:
	mov	x1, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #184]
	ldr	x0, [x20, #2576]
	adrp	x8, #1671168
	ldr	d0, [x8, #376]
	fmul	d0, d9, d0
	adrp	x8, #3510272
	ldr	x22, [x8, #2744]  // sel numberWithDouble:
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #192]
	ldr	x0, [x20, #2576]
	adrp	x8, #1667072
	ldr	d0, [x8, #1672]
	fmul	d0, d9, d0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #200]
	adrp	x8, #3534848
	ldr	x0, [x8, #2592]
	adrp	x8, #3510272
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #184
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3518464
	ldr	x1, [x8]  // sel setValues:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
Lc9d28:
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x25, [sp, #40]
	b	Lca1ac
Lc9d44:
	adrp	x2, #3313664  // str "transform.scale"
	add	x2, x2, #2912
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x22, #2576]
	adrp	x8, #3510272
	ldr	x19, [x8, #2744]  // sel numberWithDouble:
	str	x19, [sp, #24]
	tbz	w26, #0, Lc9f3c
	adrp	x8, #1667072
	ldr	d0, [x8, #4080]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #120]
	ldr	x0, [x22, #2576]
	adrp	x8, #1667072
	ldr	d0, [x8, #2384]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #128]
	ldr	x0, [x22, #2576]
	fmov	d0, #1.00000000
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #136]
	adrp	x8, #3534848
	ldr	x0, [x8, #2592]
	adrp	x8, #3510272
	ldr	x19, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #120
	mov	x1, x19
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3518464
	ldr	x1, [x8]  // sel setValues:
	mov	x0, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x20, x19
	bl	imp_objc_release
	b	Lc9fb8
Lc9e28:
	mov	x1, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	str	x0, [sp, #144]
	ldr	x0, [x22, #2576]
	adrp	x8, #3510272
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1667072
	ldr	d0, [x8, #2312]
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #152]
	adrp	x8, #3534848
	ldr	x0, [x8, #2592]
	adrp	x8, #3510272
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #144
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x22
	mov	x22, x0
	adrp	x8, #3518464
	ldr	x1, [x8]  // sel setValues:
	mov	x0, x24
	mov	x2, x22
	bl	imp_objc_msgSend
Lc9eb0:
	adrp	x20, #3534848
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [x20, #3480]
	adrp	x2, #3313664  // str "transform.scale"
	add	x2, x2, #2912
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x21, #2576]
	tbz	w26, #0, Lca07c
	adrp	x8, #1667072
	ldr	d0, [x8, #1576]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21, #2576]
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	b	Lca0c0
Lc9f3c:
	fmov	d0, #1.00000000
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #104]
	ldr	x0, [x22, #2576]
	fmov	d0, #1.50000000
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #112]
	adrp	x8, #3534848
	ldr	x0, [x8, #2592]
	adrp	x8, #3510272
	ldr	x20, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #104
	mov	x1, x20
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3518464
	ldr	x1, [x8]  // sel setValues:
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
Lc9fb8:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x22, #2576]
	mov	x1, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	tbz	w26, #0, Lca11c
	str	x27, [sp, #80]
	ldr	x0, [x22, #2576]
	adrp	x8, #1667072
	ldr	d0, [x8, #1656]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #88]
	ldr	x0, [x22, #2576]
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #96]
	adrp	x8, #3530752
	ldr	x0, [x8, #2592]
	add	x2, sp, #80
	mov	x1, x20
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3518464
	ldr	x1, [x8, #3312]  // sel setKeyTimes:
	mov	x0, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	Lca178
Lca07c:
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21, #2576]
	adrp	x8, #1662976
	ldr	d0, [x8, #1576]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
Lca0c0:
	ldp	x26, x25, [sp, #32]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [sp, #56]
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x28, [sp, #48]
	ldr	x21, [sp, #24]
	b	Lca1b0
Lca11c:
	str	x27, [sp, #64]
	ldr	x0, [x22, #2576]
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #72]
	adrp	x8, #3530752
	ldr	x0, [x8, #2592]
	add	x2, sp, #64
	mov	x1, x20
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3518464
	ldr	x1, [x8, #3312]  // sel setKeyTimes:
	mov	x0, x24
	mov	x2, x22
	bl	imp_objc_msgSend
Lca178:
	ldr	x28, [sp, #48]
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	fmov	d0, #0.25000000
	fmul	d0, d8, d0
	mov	x0, x21
	ldr	x25, [sp, #40]
	mov	x1, x25
	bl	imp_objc_msgSend
Lca1ac:
	ldr	x26, [sp, #32]
Lca1b0:
	mov	x0, x24
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #3530752
	ldr	x0, [x8, #3704]
	adrp	x8, #3153920
	ldr	x8, [x8, #992]
	ldr	x2, [x8]
	adrp	x8, #3514368
	ldr	x1, [x8, #3080]  // sel functionWithName:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3514368
	ldr	x1, [x8, #3088]  // sel setTimingFunction:
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x22, [sp, #56]
	mov	x0, x22
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x8, #3530752
	ldr	x0, [x8, #4016]
	adrp	x8, #3518464
	ldr	x1, [x8, #3264]  // sel animation
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3518464
	ldr	x1, [x8, #3272]  // sel setAnimations:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3153920
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lca2bc
	mov	x0, x19
	ldp	x29, x30, [sp, #432]
	ldp	x20, x19, [sp, #416]
	ldp	x22, x21, [sp, #400]
	ldp	x24, x23, [sp, #384]
	ldp	x26, x25, [sp, #368]
	ldp	x28, x27, [sp, #352]
	ldp	d9, d8, [sp, #336]
	add	sp, sp, #448
	b	imp_objc_autoreleaseReturnValue
Lca2bc:
	bl	imp___stack_chk_fail

// @function ca2c0 CLDTypingAnim +began: v24@0:8@16
CLDTypingAnim_class_began__ca2c0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3518464
	ldr	x1, [x8, #3040]  // sel object
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3530752
	ldr	x0, [x8, #2744]
	adrp	x8, #3506176
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3506176
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, Lca41c
	adrp	x8, #3518464
	ldr	x1, [x8, #3064]  // sel style
	mov	x0, x21
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	Lca394
	adrp	x8, #3530752
	ldr	x0, [x8, #3080]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, Lca394
	mov	x0, x20
	bl	sub_c6d44
	tbnz	w0, #0, Lca394
	adrp	x8, #3518464
	ldr	x1, [x8, #3320]  // sel layoutManager
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
Lca394:
	adrp	x8, #3551232
	ldr	x22, [x8, #1928]
	adrp	x8, #3518464
	ldr	x1, [x8, #3048]  // sel textOf:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x23
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3551232
	ldr	x22, [x8, #1936]
	adrp	x8, #3518464
	ldr	x1, [x8, #3056]  // sel attributedOf:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	bl	imp_objc_release
Lca41c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	cmp	w1, #1
	b.ne	Lca450
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lca394
Lca450:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function ca458 CLDTypingAnim +ended: v24@0:8@16
CLDTypingAnim_class_ended__ca458:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3518464
	ldr	x21, [x8, #3040]  // sel object
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3530752
	ldr	x0, [x8, #2744]
	adrp	x8, #3506176
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3506176
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, Lca504
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3518464
	ldr	x1, [x8, #3104]  // sel cancelAllOf:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
Lca504:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function ca51c CLDTypingAnim +load v16@0:8
CLDTypingAnim_class_load_ca51c:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #3153920
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1662976
	ldr	d0, [x8, #1600]
	adr	x8, #56
	nop
	str	d0, [sp, #16]
	adrp	x9, #3227648
	add	x9, x9, #608
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	adrp	x0, #3153920
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret
