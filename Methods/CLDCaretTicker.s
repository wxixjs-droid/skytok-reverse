// @function ca94c CLDCaretTicker +tick: v24@0:8@16
CLDCaretTicker_class_tick__ca94c:
	stp	d15, d14, [sp, #-160]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	sub	sp, sp, #352
	mov	x0, x2
	adrp	x8, #3153920
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #3567616
	ldr	x0, [x8, #3936]
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #3518464
	ldr	x1, [x8, #3344]  // sel input
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3518464
	ldr	x1, [x8, #3352]  // sel native
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cmp	x28, #0
	ccmp	x20, #0, #4, ne
	ccmp	x0, #0, #4, ne
	b.eq	Lcaaa4
	adrp	x8, #3510272
	ldr	x22, [x8, #1280]  // sel window
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, Lcaa9c
	adrp	x8, #3518464
	ldr	x1, [x8, #3360]  // sel isFirstResponder
	mov	x0, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, Lcaa9c
	adrp	x8, #3510272
	ldr	x26, [x8, #1408]  // sel superview
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x21, Lcaaa4
	adrp	x8, #3514368
	ldr	x1, [x8, #184]  // sel timestamp
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	v14.16b, v0.16b
	adrp	x8, #3567616
	ldr	d0, [x8, #3944]
	fcmp	d0, #0.0
	adrp	x9, #1957888
	str	x22, [sp, #48]
	b.le	Lcab10
	fsub	d0, d14, d0
	ldr	d1, [x9, #1744]
	fmaxnm	d0, d0, d1
	adrp	x9, #1662976
	ldr	d1, [x9, #1648]
	fmin	d12, d0, d1
	b	Lcab18
Lcaa9c:
	mov	x0, x19
	bl	imp_objc_release
Lcaaa4:
	bl	sub_cbe2c
Lcaaa8:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #3153920
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lcbe28
	add	sp, sp, #352
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #160
	ret
Lcab10:
	adrp	x9, #1667072
	ldr	d12, [x9, #224]
Lcab18:
	str	d14, [x8, #3944]
	adrp	x8, #3518464
	ldr	x1, [x8, #3368]  // sel bar
	mov	x0, x28
	str	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3514368
	ldr	x1, [x8, #208]  // sel superlayer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3506176
	ldr	x24, [x8, #2984]  // sel layer
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cmp	x21, x23
	b.eq	Lcac84
	mov	x0, x28
	ldr	x22, [sp, #104]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3514368
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3518464
	ldr	x1, [x8, #3376]  // sel insertSublayer:above:
	mov	x0, x21
	mov	x2, x22
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3518464
	ldr	x1, [x8, #3384]  // sel setPlaced:
	mov	x0, x28
	mov	w2, #0
	bl	imp_objc_msgSend
Lcac84:
	str	x26, [sp, #24]
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3510272
	ldr	x1, [x8, #4040]  // sel mask
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3518464
	ldr	x19, [x8, #3392]  // sel emptyMask
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x26, #3510272
	cmp	x22, x23
	b.eq	Lcad48
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [x26, #4064]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
Lcad48:
	adrp	x8, #3518464
	ldr	x1, [x8, #3400]  // sel floatLook
	mov	x0, x28
	bl	imp_objc_msgSend
	fsub	d0, d14, d0
	adrp	x8, #1662976
	ldr	d1, [x8, #2976]
	fcmp	d0, d1
	adrp	x8, #3518464
	str	x28, [sp, #112]
	str	x27, [sp, #96]
	str	x25, [sp, #64]
	str	x20, [sp, #80]
	str	x24, [sp, #40]
	b.le	Lcafd8
	adrp	x8, #3518464
	ldr	x1, [x8, #3408]  // sel setFloatLook:
	mov	x0, x28
	mov	v0.16b, v14.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x19, #3530752
	ldr	x0, [x19, #2784]
	adrp	x8, #3510272
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w22, #0
	adrp	x8, #3506176
	ldr	x23, [x8, #3520]  // sel count
	nop
	ldr	x26, [x8, #3920]
	nop
	ldr	x8, [x8, #2776]
	str	x8, [sp, #88]
	stp	x26, x23, [sp]
Lcadec:
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, Lcbe20
	str	w22, [sp, #16]
	ldr	x0, [x19, #2784]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #144
	add	x3, sp, #208
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lcaf90
	ldr	x8, [sp, #160]
	ldr	x20, [x8]
	str	x19, [sp, #120]
Lcae54:
	mov	x23, #0
	adrp	x8, #3506176
	ldr	x27, [x8, #2928]  // sel class
	adrp	x8, #3510272
	ldr	x9, [x8, #1552]  // sel isDescendantOfView:
	nop
	ldr	x8, [x8, #616]
	stp	x8, x9, [sp, #128]
	adrp	x8, #3510272
	ldr	x22, [x8, #1304]  // sel subviews
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
	nop
	ldr	x21, [x8, #1504]
Lcae8c:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	Lcaea4
	ldr	x0, [sp, #120]
	bl	imp_objc_enumerationMutation
Lcaea4:
	ldr	x8, [sp, #152]
	ldr	x28, [x8, x23, lsl #3]
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cmp	x24, x28
	b.eq	Lcaf2c
	mov	x0, x28
	ldr	x1, [sp, #136]
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lcaf2c
	mov	x0, x25
	ldr	x1, [sp, #128]
	adrp	x2, #3256320  // str "CLD"
	add	x2, x2, #768
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lcaf2c
	mov	x0, x25
	ldr	x1, [sp, #128]
	adrp	x2, #3309568  // str "Floating"
	add	x2, x2, #3040
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lcafe0
	mov	x0, x25
	ldr	x1, [sp, #128]
	adrp	x2, #3309568  // str "CursorView"
	add	x2, x2, #3072
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lcafe0
Lcaf2c:
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x26
	mov	x1, x21
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x19, x23
	b.ne	Lcae8c
	add	x2, sp, #144
	add	x3, sp, #208
	ldr	x19, [sp, #120]
	mov	x0, x19
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lcae54
Lcaf90:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	w22, [sp, #16]
	add	w22, w22, #1
	mov	x0, x26
	mov	x21, x26
	cmp	w22, #7
	ldr	x28, [sp, #112]
	ldr	x20, [sp, #80]
	ldr	x27, [sp, #96]
	adrp	x19, #3530752
	ldp	x26, x23, [sp]
	b.ne	Lcadec
	mov	x19, #0
	mov	x21, x0
	b	Lcb014
Lcafd8:
	ldr	x21, [x8, #3416]
	b	Lcb06c
Lcafe0:
	mov	x0, x28
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
	ldr	x21, [sp, #120]
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x28, [sp, #112]
	ldr	x20, [sp, #80]
	ldr	x27, [sp, #96]
Lcb014:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3514368
	ldr	x21, [x8, #3416]  // sel floating
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cmp	x19, x22
	b.eq	Lcb064
	adrp	x8, #3514368
	ldr	x1, [x8, #3424]  // sel setFloating:
	mov	x0, x28
	mov	x2, x19
	bl	imp_objc_msgSend
Lcb064:
	mov	x0, x19
	bl	imp_objc_release
Lcb06c:
	ldr	x19, [sp, #48]
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x23, #3506176
	cbz	x0, Lcb2c4
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, Lcb0fc
	ldr	x1, [x23, #1464]
	mov	x0, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lcb0fc
	adrp	x8, #3506176
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #1658880
	ldr	d1, [x8, #1856]
	fcmp	d0, d1
	b.le	Lcb0fc
	adrp	x8, #3502080
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x26
	bl	imp_objc_msgSend
	fmov	d0, #4.00000000
	fcmp	d3, d0
	cset	w25, ge
	b	Lcb100
Lcb0fc:
	mov	w25, #0
Lcb100:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3514368
	ldr	x19, [x8, #3432]  // sel floatMask
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbnz	x21, Lcb168
	adrp	x8, #3526656
	ldr	x0, [x8, #3496]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3514368
	ldr	x1, [x8, #3440]  // sel setFloatMask:
	mov	x0, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
Lcb168:
	mov	x0, x26
	ldr	x24, [sp, #40]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cmp	x22, x23
	b.eq	Lcb2bc
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3506176
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x23, #3506176
	tbz	w25, #0, Lcb2c4
Lcb224:
	adrp	x8, #3502080
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v8.16b, v12.16b
	mov	v12.16b, v3.16b
	mov	x0, x27
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3506176
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x26
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	mov	v12.16b, v8.16b
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3514368
	ldr	x1, [x8, #3448]  // sel setLastNativeShown:
	mov	x0, x28
	mov	v0.16b, v14.16b
	bl	imp_objc_msgSend
	mov	w21, #1
	b	Lcb33c
Lcb2bc:
	adrp	x23, #3506176
	cbnz	w25, Lcb224
Lcb2c4:
	adrp	x8, #3506176
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	adrp	x8, #3526656
	ldr	x2, [x8, #2552]
	adrp	x8, #3514368
	ldr	x1, [x8, #3456]  // sel conformsToProtocol:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, Lcb338
	adrp	x8, #3514368
	ldr	x1, [x8, #3464]  // sel selectedTextRange
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, Lcb344
	adrp	x8, #3514368
	ldr	x1, [x8, #3472]  // sel isEmpty
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x19, x0
	b	Lcb348
Lcb338:
	mov	w21, #0
Lcb33c:
	mov	w19, #1
	b	Lcb354
Lcb344:
	mov	w19, #1
Lcb348:
	mov	x0, x21
	bl	imp_objc_release
	mov	w21, #0
Lcb354:
	str	x26, [sp, #120]
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectIsNull
	tbz	w0, #0, Lcb378
	mov	w22, #0
	b	Lcb3a0
Lcb378:
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectIsInfinite
	fmov	d0, #4.00000000
	fcmp	d9, d0
	cset	w8, ge
	eor	w9, w0, #0x1
	and	w22, w8, w9
Lcb3a0:
	ldr	x1, [x23, #1464]
	mov	x0, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lcb3e4
	adrp	x8, #3506176
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x27
	bl	imp_objc_msgSend
	adrp	x8, #1658880
	ldr	d1, [x8, #1856]
	fcmp	d0, d1
	b.le	Lcb3e4
	adrp	x8, #3514368
	ldr	x1, [x8, #3448]  // sel setLastNativeShown:
	mov	x0, x28
	mov	v0.16b, v14.16b
	bl	imp_objc_msgSend
Lcb3e4:
	and	w8, w19, w22
	cmp	w8, #1
	adrp	x23, #3514368
	b.ne	Lcb41c
	adrp	x8, #3514368
	ldr	x1, [x8, #3480]  // sel lastNativeShown
	mov	x0, x28
	bl	imp_objc_msgSend
	fsub	d0, d14, d0
	adrp	x8, #1658880
	ldr	d1, [x8, #1568]
	fcmp	d0, d1
	cset	w19, mi
	b	Lcb420
Lcb41c:
	mov	w19, #0
Lcb420:
	adrp	x8, #1658880
	ldr	d15, [x8, #1792]
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMidX
	mov	v13.16b, v0.16b
	adrp	x8, #3514368
	ldr	x1, [x8, #3488]  // sel placed
	mov	x0, x28
	bl	imp_objc_msgSend
	eor	w8, w19, #0x1
	adrp	x24, #3514368
	str	w8, [sp, #136]
	tbnz	w8, #0, Lcb464
	cbnz	w0, Lcb4fc
Lcb464:
	cbz	w22, Lcb4ec
	adrp	x8, #3514368
	ldr	x1, [x8, #3496]  // sel setBack:
	mov	x0, x28
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	adrp	x8, #3514368
	ldr	x1, [x8, #3504]  // sel setFront:
	mov	x0, x28
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	adrp	x8, #3514368
	ldr	x1, [x8, #3512]  // sel setVb:
	fmov	d0, xzr
	mov	x0, x28
	bl	imp_objc_msgSend
	adrp	x8, #3514368
	ldr	x1, [x8, #3520]  // sel setVf:
	fmov	d0, xzr
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMidY
	ldr	x1, [x24, #3528]
	mov	x0, x28
	bl	imp_objc_msgSend
	adrp	x8, #3514368
	ldr	x1, [x8, #3536]  // sel setH:
	mov	x0, x28
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
Lcb4ec:
	ldr	x1, [x23, #3384]
	mov	x0, x28
	mov	x2, x19
	bl	imp_objc_msgSend
Lcb4fc:
	str	d8, [sp, #128]
	str	d15, [sp, #32]
	fmul	d8, d9, d15
	fmov	d15, #5.00000000
	str	d14, [sp, #72]
	cbz	w22, Lcb660
	adrp	x8, #3506176
	ldr	x19, [x8, #1760]  // sel target
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	ldr	d2, [sp, #128]
	mov	v3.16b, v9.16b
	bl	imp_CGRectEqualToRect
	tbnz	w0, #0, Lcb660
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_CGRectIsNull
	tbnz	w0, #0, Lcb5f0
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	ldr	d2, [sp, #128]
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMidY
	mov	v14.16b, v0.16b
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidY
	fabd	d0, d14, d0
	ldr	d14, [sp, #72]
	fmov	d1, #2.00000000
	fcmp	d0, d1
	b.le	Lcb5f0
	adrp	x8, #3514368
	ldr	x1, [x8, #3496]  // sel setBack:
	mov	x0, x28
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	adrp	x8, #3514368
	ldr	x1, [x8, #3504]  // sel setFront:
	mov	x0, x28
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	adrp	x8, #3514368
	ldr	x1, [x8, #3512]  // sel setVb:
	fmov	d0, xzr
	mov	x0, x28
	bl	imp_objc_msgSend
	adrp	x8, #3514368
	ldr	x1, [x8, #3520]  // sel setVf:
	fmov	d0, xzr
	mov	x0, x28
	bl	imp_objc_msgSend
Lcb5f0:
	adrp	x8, #3506176
	ldr	x1, [x8, #1792]  // sel setTarget:
	mov	x0, x28
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	ldr	d2, [sp, #128]
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #3514368
	ldr	x1, [x8, #3544]  // sel setLastMove:
	mov	x0, x28
	mov	v0.16b, v14.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	w1, #0
	bl	sub_cc088
	mov	x0, x28
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3514368
	ldr	x1, [x8, #3552]  // sel setOpacity:
	fmov	s0, #1.00000000
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
Lcb660:
	str	d9, [sp, #88]
	fmin	d8, d8, d15
	fmov	d9, #3.00000000
	adrp	x8, #3514368
	ldr	x1, [x8, #3560]  // sel lastKey
	mov	x0, x28
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	fsub	d0, d14, d0
	adrp	x8, #1658880
	ldr	d1, [x8, #1984]
	fcmp	d0, d1
	stp	d11, d10, [sp, #40]
	b.le	Lcb6d8
	adrp	x8, #1662976
	ldr	d0, [x8, #64]
	fdiv	d0, d12, d0
	bl	imp_exp
	mov	v14.16b, v0.16b
	adrp	x8, #3514368
	ldr	x19, [x8, #3568]  // sel tempo
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	fmul	d0, d14, d0
	adrp	x8, #3514368
	ldr	x1, [x8, #3576]  // sel setTempo:
	mov	x0, x28
	bl	imp_objc_msgSend
	b	Lcb6e0
Lcb6d8:
	adrp	x8, #3514368
	ldr	x19, [x8, #3568]  // sel tempo
Lcb6e0:
	fmaxnm	d0, d8, d9
	str	d0, [sp, #16]
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	fmov	d1, #-2.00000000
	fadd	d0, d0, d1
	fmov	d1, #7.00000000
	fdiv	d0, d0, d1
	fmov	d1, #1.00000000
	fmin	d0, d0, d1
	fmov	d1, xzr
	fmaxnm	d15, d0, d1
	adrp	x8, #1953792
	ldr	d0, [x8, #1752]
	fmul	d0, d15, d0
	nop
	ldr	d1, [x8, #1760]
	fadd	d0, d0, d1
	adrp	x8, #1658880
	ldr	d1, [x8, #2952]
	fmul	d1, d15, d1
	adrp	x8, #1953792
	ldr	d2, [x8, #1768]
	fadd	d1, d1, d2
	cmp	w21, #0
	nop
	ldr	d2, [x8, #1776]
	fcsel	d10, d2, d1, ne
	nop
	ldr	d1, [x8, #1784]
	fcsel	d11, d1, d0, ne
	adrp	x8, #1658880
	ldr	d1, [x8, #2384]
	adrp	x8, #1953792
	ldr	d0, [x8, #1744]
	fdiv	d0, d12, d0
	fcvtps	w25, d0
	adrp	x8, #3514368
	ldr	x27, [x8, #3584]  // sel front
	cmp	w25, #0
	str	d12, [sp, #56]
	str	d1, [sp, #24]
	b.le	Lcb8fc
	mov	v2.16b, v12.16b
	fsqrt	d0, d11
	fadd	d0, d0, d0
	fmul	d12, d0, d1
	fsqrt	d0, d10
	fadd	d0, d0, d0
	adrp	x8, #1658880
	ldr	d1, [x8, #1864]
	fmul	d9, d0, d1
	scvtf	d0, w25
	adrp	x8, #3514368
	ldr	x19, [x8, #3592]  // sel vf
	nop
	ldr	x26, [x8, #3520]
	nop
	ldr	x24, [x8, #3504]
	nop
	ldr	x28, [x8, #3600]
	nop
	ldr	x23, [x8, #3608]
	nop
	ldr	x22, [x8, #3512]
	nop
	ldr	x21, [x8, #3496]
	fdiv	d8, d2, d0
	ldr	x20, [sp, #112]
Lcb7f8:
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	fsub	d0, d0, d13
	fneg	d0, d0
	fmul	d14, d11, d0
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	fmul	d0, d12, d0
	fsub	d0, d14, d0
	fmul	d14, d8, d0
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	fadd	d0, d0, d14
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	fmul	d14, d8, d0
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	fadd	d0, d0, d14
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	fsub	d0, d0, d13
	fneg	d0, d0
	fmul	d14, d10, d0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	fmul	d0, d9, d0
	fsub	d0, d14, d0
	fmul	d14, d8, d0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	fadd	d0, d0, d14
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	fmul	d14, d8, d0
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	fadd	d0, d0, d14
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	subs	w25, w25, #1
	b.ne	Lcb7f8
	ldr	x20, [sp, #80]
	adrp	x24, #3514368
	b	Lcb914
Lcb8fc:
	adrp	x8, #3514368
	ldr	x28, [x8, #3600]  // sel back
	nop
	ldr	x19, [x8, #3592]
	nop
	ldr	x23, [x8, #3608]
Lcb914:
	ldp	d1, d0, [sp, #40]
	ldr	d2, [sp, #128]
	ldr	d14, [sp, #88]
	mov	v3.16b, v14.16b
	bl	imp_CGRectGetMidY
	ldr	x1, [x24, #3528]
	ldr	x22, [sp, #112]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	fabd	d0, d10, d0
	str	d0, [sp, #128]
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	fabs	d8, d0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	fabs	d0, d0
	fcmp	d8, d0
	fcsel	d2, d0, d8, mi
	adrp	x8, #1662976
	ldr	d0, [x8, #104]
	fmul	d0, d15, d0
	mov	x8, #4644337115725824000
	fmov	d1, x8
	fadd	d0, d0, d1
	str	d2, [sp, #48]
	fdiv	d0, d2, d0
	fmov	d11, #1.00000000
	fmin	d0, d0, d11
	fmov	d1, xzr
	fmaxnm	d9, d0, d1
	adrp	x8, #1953792
	ldr	d0, [x8, #1792]
	ldr	d1, [sp, #56]
	fdiv	d0, d1, d0
	bl	imp_exp
	mov	v10.16b, v0.16b
	adrp	x8, #3514368
	ldr	x19, [x8, #3616]  // sel pulse
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	fmul	d0, d10, d0
	adrp	x8, #3514368
	ldr	x1, [x8, #3624]  // sel setPulse:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	fmov	d12, #0.50000000
	fmul	d1, d15, d12
	mov	v15.16b, v11.16b
	fsub	d1, d11, d1
	fmul	d10, d1, d0
	adrp	x8, #3514368
	ldr	x21, [x8, #3632]  // sel pulseDelete
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	w0, #0
	adrp	x8, #1658880
	ldr	d0, [x8, #1912]
	adrp	x8, #1953792
	ldr	d1, [x8, #1800]
	fcsel	d0, d1, d0, ne
	fmul	d11, d10, d0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	w0, #0
	adrp	x8, #1658880
	ldr	d0, [x8, #3160]
	adrp	x8, #1953792
	ldr	d1, [x8, #1808]
	fcsel	d0, d1, d0, ne
	fmul	d0, d10, d0
	nop
	ldr	d1, [x8, #1816]
	fmul	d1, d9, d1
	fadd	d1, d1, d15
	fmul	d1, d14, d1
	fadd	d2, d11, d15
	fmul	d1, d2, d1
	ldr	d2, [sp, #16]
	fcmp	d2, d1
	fcsel	d10, d1, d2, mi
	fadd	d0, d0, d15
	fmul	d0, d2, d0
	ldr	d8, [sp, #128]
	fadd	d11, d8, d0
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	fadd	d0, d9, d0
	fmul	d9, d0, d12
	mov	w24, #1
	ldr	d14, [sp, #32]
	fcmp	d8, d14
	ldr	x25, [sp, #64]
	b.pl	Lcbb5c
	ldr	d0, [sp, #48]
	fcmp	d0, d15
	ldp	x21, x28, [sp, #104]
	ldr	d12, [sp, #72]
	b.pl	Lcbb64
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	fabd	d0, d0, d13
	fcmp	d0, d14
	b.pl	Lcbb54
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #1658880
	ldr	d1, [x8, #1856]
	fcmp	d0, d1
	b.pl	Lcbb54
	adrp	x8, #3514368
	ldr	x1, [x8, #3496]  // sel setBack:
	mov	x0, x28
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	adrp	x8, #3514368
	ldr	x1, [x8, #3504]  // sel setFront:
	mov	x0, x28
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	mov	w24, #0
	b	Lcbb64
Lcbb54:
	mov	w24, #1
	b	Lcbb64
Lcbb5c:
	ldp	x21, x28, [sp, #104]
	ldr	d12, [sp, #72]
Lcbb64:
	adrp	x26, #3526656
	ldr	x0, [x26, #2856]
	adrp	x8, #3506176
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2856]
	adrp	x8, #3506176
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3502080
	ldr	x1, [x8, #3160]  // sel setHidden:
	ldr	w2, [sp, #136]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3510272
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	fcmp	d11, d10
	fcsel	d0, d11, d10, mi
	fmov	d1, #0.50000000
	fmul	d10, d0, d1
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3502080
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3514368
	ldr	x1, [x8, #3640]  // sel y
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3514368
	ldr	x1, [x8, #3648]  // sel setPosition:
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3514368
	ldr	x19, [x8, #208]  // sel tintColor
	ldr	x27, [sp, #96]
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, Lcbcb8
	mov	x0, x21
	bl	imp_objc_retain
	mov	x19, x0
	b	Lcbd08
Lcbcb8:
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, Lcbce0
	mov	x0, x22
	bl	imp_objc_retain
	b	Lcbcfc
Lcbce0:
	adrp	x8, #3526656
	ldr	x0, [x8, #2696]
	adrp	x8, #3514368
	ldr	x1, [x8, #3656]  // sel systemBlueColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
Lcbcfc:
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
Lcbd08:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3502080
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	mov	x0, x19
	ldr	d0, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3502080
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x28
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3502080
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #2856]
	adrp	x8, #3506176
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	ldr	w8, [sp, #136]
	orr	w8, w24, w8
	cmp	w24, #0
	mov	w9, #60
	csel	x2, xzr, x9, ne
	tbz	w8, #0, Lcbdac
	ldr	x21, [sp, #120]
	b	Lcbdfc
Lcbdac:
	adrp	x8, #3514368
	ldr	x1, [x8, #3664]  // sel lastMove
	mov	x0, x28
	bl	imp_objc_msgSend
	fsub	d0, d12, d0
	adrp	x8, #1658880
	ldr	d8, [x8, #1616]
	fcmp	d0, d8
	ldr	x21, [sp, #120]
	b.le	Lcbdf8
	mov	x0, x28
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	fsub	d0, d12, d0
	fcmp	d0, d8
	b.le	Lcbdf8
	mov	x0, x28
	mov	w1, #1
	bl	sub_cc088
Lcbdf8:
	mov	w2, #60
Lcbdfc:
	adrp	x8, #3514368
	ldr	x1, [x8, #3672]  // sel setPreferredFramesPerSecond:
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	Lcaaa8
Lcbe20:
	mov	x19, #0
	b	Lcb014
Lcbe28:
	bl	imp___stack_chk_fail
